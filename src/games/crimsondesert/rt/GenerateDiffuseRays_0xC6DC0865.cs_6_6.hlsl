// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Read the RenoDX graphics settings and include the sampling helpers shared by the diffuse-lighting shaders.
#include "../shared.h"
#include "rr_ladder_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float2> __3__36__0__0__g_FASTNoise3D : register(t231, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav : register(t238, space36);

Texture3D<float> __3__36__0__1__g_indirectCacheVisibilityVoxelsTexturesLikeUav : register(t239, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheRadianceVoxelsTexturesLikeUav : register(t240, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t81, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<float4> __3__36__0__0__g_tiledRadianceCachePlanePrev : register(t88, space36);

Texture2D<float> __3__36__0__0__g_tiledRadianceCachePDFPrev : register(t89, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u39, space38);

RWTexture2D<float> __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV : register(u40, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u13, space38);

RWTexture3D<uint> __3__38__0__1__g_indirectCacheUpdateMaskVoxelClipmapsUAV : register(u51, space38);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b39, space35) {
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
  int _28;
  int _29;
  float _66;
  float _68;
  uint2 _70;
  int _73;
  float _76;
  int _77;
  float _92;
  float _93;
  float _94;
  float _96;
  float _97;
  float _98;
  float _99;
  float _100;
  float _101;
  float _104;
  float _105;
  float _106;
  float _107;
  float _111;
  float _113;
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
  float _155;
  float _156;
  int _310;
  int _312;
  int _370;
  int _378;
  int _436;
  bool _509;
  int _766;
  int _981;
  int _1193;
  int _1405;
  int _1764;
  int _1978;
  float _1986;
  int _1987;
  float _2199;
  int _2200;
  float _2201;
  int _2202;
  int _2203;
  int _2206;
  float _2207;
  bool _2243;
  int _2244;
  int _2245;
  float _2246;
  int _2433;
  float _2474;
  float _2475;
  float _2476;
  float _2512;
  float _2513;
  float _2514;
  float _2515;
  float _2538;
  float _2539;
  float _2584;
  float _2724;
  float _2725;
  float _2726;
  float _2727;
  float _2728;
  int _2729;
  float _2730;
  float _2731;
  float _2797;
  bool _2800;
  float _2801;
  bool _2822;
  float _2826;
  int _2848;
  float _2866;
  int _2867;
  float _2871;
  int _2872;
  float _2898;
  float _2899;
  float _2907;
  float _2921;
  float _2937;
  float _2938;
  float _2965;
  float _2974;
  float _2975;
  float _2976;
  float _2977;
  int _2978;
  float _3036;
  int _3052;
  float _3053;
  float _3054;
  float _3055;
  float _3056;
  float _3057;
  float _3058;
  float _3059;
  int _3064;
  float _3065;
  float _3066;
  float _3067;
  float _3068;
  float _3069;
  float _3070;
  float _3071;
  int _3076;
  float _3077;
  float _3078;
  float _3079;
  float _3080;
  float _3081;
  float _3082;
  float _3083;
  int _3096;
  int _3171;
  int _3172;
  int _3173;
  int _3174;
  float _3216;
  float _3217;
  float _3218;
  float _3261;
  float _3262;
  float _3334;
  float _3335;
  float _3336;
  float _3337;
  int _3338;
  float _3419;
  float _3428;
  float _3502;
  float _3503;
  float _3504;
  float _3505;
  float _3506;
  float _3507;
  float _3508;
  float _3512;
  float _3513;
  float _3514;
  float _3515;
  float _3516;
  float _3517;
  float _3518;
  float _3519;
  float _3540;
  float _3541;
  float _3542;
  float _3543;
  int _3551;
  int _3626;
  float _3632;
  float _3633;
  float _3634;
  float _3635;
  int _3636;
  int _166;
  float _167;
  int _174;
  int _176;
  uint _177;
  uint _185;
  uint _193;
  uint _201;
  uint _209;
  uint _217;
  uint _225;
  uint _233;
  uint _241;
  uint _249;
  uint _257;
  uint _265;
  uint _273;
  uint _281;
  uint _289;
  uint _297;
  float4 _314;
  float _315;
  float _316;
  float _317;
  float _318;
  float _332;
  float _333;
  float _334;
  float4 _342;
  float _343;
  float _344;
  float _345;
  int _352;
  int _353;
  int _354;
  int _367;
  float _372;
  float _376;
  float4 _380;
  float _381;
  float _382;
  float _383;
  float _384;
  float _398;
  float _399;
  float _400;
  float4 _408;
  float _409;
  float _410;
  float _411;
  int _418;
  int _419;
  int _420;
  int _433;
  float _437;
  float _443;
  float _449;
  float _455;
  float _456;
  float _460;
  float _471;
  float _472;
  float _477;
  float2 _492;
  float _496;
  bool _497;
  float _511;
  float _512;
  float _513;
  float _515;
  float _516;
  float _517;
  float _519;
  float _520;
  float _521;
  float _523;
  float _524;
  float _525;
  float _537;
  float _543;
  float _544;
  float _545;
  float _546;
  float _547;
  float _548;
  float _557;
  uint _560;
  uint _561;
  int _563;
  float _584;
  float _585;
  int _588;
  int _589;
  float _592;
  float _593;
  float _594;
  float _595;
  int _600;
  int _601;
  int _602;
  int _603;
  float _604;
  float _605;
  float _606;
  float _607;
  float _617;
  float _618;
  float _619;
  float _620;
  uint _621;
  int _631;
  uint _632;
  uint _633;
  uint _641;
  uint _649;
  uint _657;
  uint _665;
  uint _673;
  uint _681;
  uint _689;
  uint _697;
  uint _705;
  uint _713;
  uint _721;
  uint _729;
  uint _737;
  uint _745;
  uint _753;
  int _773;
  int _786;
  int _787;
  float _795;
  float _796;
  float _799;
  float _802;
  float _803;
  float _805;
  float _806;
  float _807;
  float _808;
  float _810;
  float _811;
  float _812;
  float _813;
  float _815;
  float _816;
  float _817;
  float _818;
  float _820;
  float _821;
  float _822;
  float _823;
  float _839;
  float _843;
  uint _847;
  uint _848;
  uint _856;
  uint _864;
  uint _872;
  uint _880;
  uint _888;
  uint _896;
  uint _904;
  uint _912;
  uint _920;
  uint _928;
  uint _936;
  uint _944;
  uint _952;
  uint _960;
  uint _968;
  int _988;
  int _1000;
  float _1008;
  float _1009;
  float _1012;
  float _1015;
  float _1016;
  float _1018;
  float _1019;
  float _1020;
  float _1021;
  float _1023;
  float _1024;
  float _1025;
  float _1026;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1052;
  float _1056;
  uint _1060;
  uint _1068;
  uint _1076;
  uint _1084;
  uint _1092;
  uint _1100;
  uint _1108;
  uint _1116;
  uint _1124;
  uint _1132;
  uint _1140;
  uint _1148;
  uint _1156;
  uint _1164;
  uint _1172;
  uint _1180;
  int _1200;
  float _1220;
  float _1221;
  float _1224;
  float _1227;
  float _1228;
  float _1230;
  float _1231;
  float _1232;
  float _1233;
  float _1235;
  float _1236;
  float _1237;
  float _1238;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1245;
  float _1246;
  float _1247;
  float _1248;
  float _1264;
  float _1268;
  uint _1272;
  uint _1280;
  uint _1288;
  uint _1296;
  uint _1304;
  uint _1312;
  uint _1320;
  uint _1328;
  uint _1336;
  uint _1344;
  uint _1352;
  uint _1360;
  uint _1368;
  uint _1376;
  uint _1384;
  uint _1392;
  int _1412;
  float _1432;
  float _1433;
  float _1436;
  float _1439;
  float _1440;
  float _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1452;
  float _1453;
  float _1454;
  float _1455;
  float _1457;
  float _1458;
  float _1459;
  float _1460;
  float _1476;
  float _1480;
  float _1483;
  float _1485;
  float _1486;
  float _1487;
  float _1491;
  float _1492;
  float _1493;
  float _1500;
  float _1501;
  float _1502;
  float _1509;
  float _1510;
  float _1511;
  float _1518;
  float _1519;
  float _1520;
  bool _1528;
  bool _1529;
  bool _1534;
  float _1547;
  float _1552;
  float _1553;
  float _1554;
  float _1555;
  float _1564;
  float _1565;
  float _1566;
  float _1567;
  float _1568;
  float _1569;
  float _1570;
  float _1571;
  float _1592;
  float _1621;
  float _1622;
  float _1623;
  float _1624;
  float _1627;
  uint _1639;
  uint _1647;
  uint _1655;
  uint _1663;
  uint _1671;
  uint _1679;
  uint _1687;
  uint _1695;
  uint _1703;
  uint _1711;
  uint _1719;
  uint _1727;
  uint _1735;
  uint _1743;
  uint _1751;
  float _1771;
  float _1772;
  float _1773;
  float _1774;
  int _1777;
  uint _1778;
  int _1783;
  float _1800;
  float _1801;
  float _1805;
  float _1807;
  float _1808;
  float _1813;
  float _1814;
  float _1816;
  float _1817;
  float _1818;
  float _1819;
  float _1822;
  float _1825;
  float _1827;
  float _1834;
  bool _1835;
  float _1836;
  float _1837;
  float _1838;
  float _1839;
  uint _1845;
  uint _1853;
  uint _1861;
  uint _1869;
  uint _1877;
  uint _1885;
  uint _1893;
  uint _1901;
  uint _1909;
  uint _1917;
  uint _1925;
  uint _1933;
  uint _1941;
  uint _1949;
  uint _1957;
  uint _1965;
  float _2195;
  int _2196;
  float _2232;
  float _2233;
  int _2236;
  int _2247;
  uint _2255;
  int _2275;
  uint _2276;
  float _2279;
  float _2280;
  float _2284;
  float _2286;
  float _2287;
  float _2292;
  float _2293;
  int _2300;
  uint _2308;
  uint _2316;
  uint _2324;
  uint _2332;
  uint _2340;
  uint _2348;
  uint _2356;
  uint _2364;
  uint _2372;
  uint _2380;
  uint _2388;
  uint _2396;
  uint _2404;
  uint _2412;
  uint _2420;
  float _2440;
  float _2441;
  float _2442;
  float _2443;
  float _2445;
  float _2446;
  float _2447;
  float _2448;
  float _2451;
  float _2454;
  float _2456;
  float _2462;
  float _2467;
  float _2471;
  float _2478;
  float _2479;
  float _2480;
  float _2482;
  float _2485;
  float _2486;
  float _2487;
  float _2488;
  float _2497;
  float _2501;
  float _2505;
  float _2507;
  float _2521;
  float _2522;
  float _2524;
  float _2552;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2569;
  float _2571;
  float _2586;
  float _2588;
  float _2590;
  float _2592;
  float _2596;
  float _2599;
  float _2603;
  float _2607;
  float _2609;
  float _2610;
  float _2611;
  float _2612;
  float _2614;
  float _2615;
  float _2616;
  float _2617;
  float _2619;
  float _2620;
  float _2621;
  float _2622;
  float _2624;
  float _2625;
  float _2626;
  float _2627;
  float _2639;
  float _2643;
  float _2647;
  float _2648;
  float _2649;
  float _2665;
  float _2666;
  float _2667;
  float _2668;
  float _2672;
  float _2673;
  float _2685;
  float _2686;
  float _2692;
  float _2693;
  float _2703;
  float _2705;
  float _2707;
  float _2708;
  float _2715;
  float _2722;
  uint _2740;
  int _2742;
  float _2745;
  int _2746;
  float _2748;
  float _2750;
  float _2751;
  bool _2756;
  float _2757;
  float _2760;
  bool _2845;
  int _2846;
  float _2858;
  float _2901;
  bool _2952;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  float _2961;
  int _2962;
  float _2983;
  float _2984;
  float _2986;
  float _2987;
  float _2988;
  float _2989;
  float _2991;
  float _2992;
  float _2993;
  float _2994;
  float _2996;
  float _2997;
  float _2998;
  float _2999;
  float _3001;
  float _3002;
  float _3003;
  float _3004;
  float _3020;
  float _3024;
  float _3025;
  float _3026;
  float _3033;
  float _3041;
  float _3046;
  float _3047;
  int _3061;
  int _3073;
  float4 _3098;
  float _3099;
  float _3100;
  float _3101;
  float _3102;
  float _3116;
  float _3117;
  float _3118;
  float4 _3135;
  float _3136;
  float _3137;
  float _3138;
  int _3145;
  int _3146;
  int _3147;
  int _3160;
  float _3181;
  float _3182;
  float4 _3184;
  float _3185;
  float _3186;
  float _3187;
  float _3220;
  float _3221;
  float _3222;
  float _3223;
  float _3224;
  float _3225;
  float _3226;
  float _3227;
  float _3228;
  float _3230;
  float _3231;
  float _3232;
  float _3233;
  uint _3236;
  float _3237;
  float _3238;
  float _3239;
  float _3244;
  float _3245;
  float _3247;
  float _3271;
  float _3272;
  float _3279;
  float _3282;
  float _3324;
  float _3330;
  float _3342;
  float _3343;
  float _3344;
  float _3346;
  float _3347;
  float _3348;
  float _3350;
  float _3351;
  float _3352;
  float _3354;
  float _3355;
  float _3356;
  float _3358;
  float _3359;
  float _3360;
  float _3372;
  float _3373;
  float _3374;
  float _3378;
  float _3379;
  float _3394;
  float _3396;
  int _3420;
  float _3432;
  float _3442;
  float _3443;
  float _3446;
  float4 _3449;
  float _3455;
  float _3456;
  float _3457;
  float _3458;
  float _3459;
  float _3460;
  float _3461;
  float _3462;
  float _3463;
  float _3465;
  float _3466;
  float _3467;
  float _3468;
  float _3474;
  float _3482;
  int _3509;
  float _3524;
  float _3525;
  float _3526;
  float _3528;
  bool _3548;
  int _3549;
  float _3555;
  float _3556;
  float _3557;
  float _3560;
  float _3561;
  float _3571;
  float _3572;
  float2 _3580;
  float _3586;
  float _3587;
  float _3588;
  float _3590;
  float _3591;
  float _3592;
  float _3594;
  float _3595;
  float _3596;
  float _3598;
  float _3599;
  float _3600;
  float _3612;
  float _3617;
  float _3618;
  float _3638;
  float _3642;
  int __loop_jump_target = -1;
  _28 = (int)(SV_GroupIndex) & 7;
  _29 = (uint)(SV_GroupIndex) >> 3;
  _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  GroupMemoryBarrierWithGroupSync();
  _66 = _bufferSizeAndInvSize.x;
  _68 = g_screenSpaceScale.x;
  _70 = __3__36__0__0__g_normalDepth.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));  // [sem: _3__36__0__0__g_normalDepth_load]
  _73 = (uint)((uint)(_70.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _76 = ((float)((uint)((uint)(_70.y & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _77 = _73 & 127;
  _92 = min(1.0f, ((((float)((uint)((uint)(_70.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _93 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_70.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _94 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_70.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _96 = rsqrt(dot(float3(_92, _93, _94), float3(_92, _93, _94)));  // [sem: invLength]
  _97 = _96 * _92;
  _98 = _96 * _93;
  _99 = _96 * _94;
  _100 = (float)((uint)(SV_DispatchThreadID.x));
  _101 = (float)((uint)(SV_DispatchThreadID.y));
  _104 = _bufferSizeAndInvSize.z;
  _105 = _bufferSizeAndInvSize.w;
  _106 = _104 * (_100 + 0.5f);
  _107 = _105 * (_101 + 0.5f);
  _111 = (_106 * 4.0f) + -1.0f;
  _113 = 1.0f - (_107 * 4.0f);
  _114 = max(1e-07f, _76);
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
  _150 = mad(_129, _114, mad(_124, _113, (_119 * _111))) + _134;
  _151 = (mad(_126, _114, mad(_121, _113, (_116 * _111))) + _131) / _150;
  _152 = (mad(_127, _114, mad(_122, _113, (_117 * _111))) + _132) / _150;
  _153 = (mad(_128, _114, mad(_123, _113, (_118 * _111))) + _133) / _150;
  _155 = _nearFarProj.x;
  _156 = _155 / _114;
  if (or((_76 < 1e-07f), (_76 == 1.0f))) {
    __3__38__0__1__g_diffuseResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = 0.0f;
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(-1.0f, -1.0f, -1.0f, -1.0f);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = 0.0f;
  } else {
    _166 = _frameNumber.x;
    _167 = _66 * _101;
    _174 = (uint)((uint)(_166)) >> 5;
    _176 = (((int)((uint)((uint)((uint)(_166)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_166)) + (uint)(-1640531527)))) ^ ((int)(_174) + (int)(-939442524));
    _177 = (uint)((uint)(_176)) + (uint)((uint)(_167 + _100));
    _185 = (uint)((uint)((((int)((uint)((uint)((uint)(_177)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_177)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_177)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_166));
    _193 = (uint)((uint)((((int)((uint)((uint)((uint)(_185)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_185)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_185)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_177));
    _201 = (uint)((uint)((((int)((uint)((uint)((uint)(_193)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_193)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_193)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_185));
    _209 = (uint)((uint)((((int)((uint)((uint)((uint)(_201)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_201)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_201)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_193));
    _217 = (uint)((uint)((((int)((uint)((uint)((uint)(_209)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_209)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_209)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_201));
    _225 = (uint)((uint)((((int)((uint)((uint)((uint)(_217)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_217)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_217)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_209));
    _233 = (uint)((uint)((((int)((uint)((uint)((uint)(_225)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_225)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_225)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_217));
    _241 = (uint)((uint)((((int)((uint)((uint)((uint)(_233)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_233)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_233)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_225));
    _249 = (uint)((uint)((((int)((uint)((uint)((uint)(_241)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_241)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_241)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_233));
    _257 = (uint)((uint)((((int)((uint)((uint)((uint)(_249)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_249)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_249)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_241));
    _265 = (uint)((uint)((((int)((uint)((uint)((uint)(_257)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_257)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_257)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_249));
    _273 = (uint)((uint)((((int)((uint)((uint)((uint)(_265)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_265)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_265)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_257));
    _281 = (uint)((uint)((((int)((uint)((uint)((uint)(_273)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_273)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_273)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_265));
    _289 = (uint)((uint)((((int)((uint)((uint)((uint)(_281)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_281)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_281)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_273));
    _297 = (uint)((uint)((((int)((uint)((uint)((uint)(_289)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_289)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_289)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_281));
    if ((_289 & 16777215) == 0) {
      _310 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_297)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_297)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_297)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_289))));
    } else {
      _310 = _289;
    }
    _312 = 0;
    while(true) {
      _314 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_312) + (int)(20)))];
      _315 = _314.x;
      _316 = _314.y;
      _317 = _314.z;
      _318 = _314.w;
      _332 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _333 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _334 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _342 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_312) + (int)(36)))];
      _343 = _342.x;
      _344 = _342.y;
      _345 = _342.z;
      _352 = (int)(floor(((_332 + _151) * _318) + _343));
      _353 = (int)(floor(((_333 + _152) * _318) + _344));
      _354 = (int)(floor(((_334 + _153) * _318) + _345));
      if (!and(and(and(((int)_352 >= (int)((int)(_315 + -63.0f))), ((int)_352 < (int)((int)(_315 + 63.0f)))), and(((int)_353 >= (int)((int)(_316 + -31.0f))), ((int)_353 < (int)((int)(_316 + 31.0f))))), and(((int)_354 >= (int)((int)(_317 + -63.0f))), ((int)_354 < (int)((int)(_317 + 63.0f)))))) {
        _367 = (int)(_312) + (int)(1);
        if ((uint)_367 < (uint)8) {
          _312 = _367;
          continue;
        } else {
          _370 = -10000;
        }
      } else {
        _370 = _312;
      }
      break;
      break;
    }
    _372 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _376 = ((float)((int)((int)((uint)(2) << (_370 & 31))))) * _372;
    _378 = 0;
    while(true) {
      _380 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_378) + (int)(20)))];
      _381 = _380.x;
      _382 = _380.y;
      _383 = _380.z;
      _384 = _380.w;
      _398 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _399 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _400 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _408 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_378) + (int)(36)))];
      _409 = _408.x;
      _410 = _408.y;
      _411 = _408.z;
      _418 = (int)(floor(((_398 + _151) * _384) + _409));
      _419 = (int)(floor(((_399 + _152) * _384) + _410));
      _420 = (int)(floor(((_400 + _153) * _384) + _411));
      if (!and(and(and(((int)_418 >= (int)((int)(_381 + -63.0f))), ((int)_418 < (int)((int)(_381 + 63.0f)))), and(((int)_419 >= (int)((int)(_382 + -31.0f))), ((int)_419 < (int)((int)(_382 + 31.0f))))), and(((int)_420 >= (int)((int)(_383 + -63.0f))), ((int)_420 < (int)((int)(_383 + 63.0f)))))) {
        _433 = (int)(_378) + (int)(1);
        if ((uint)_433 < (uint)8) {
          _378 = _433;
          continue;
        } else {
          _436 = -10000;
        }
      } else {
        _436 = _378;
      }
      break;
      break;
    }
    _437 = _376 * 2.0f;
    _443 = _437 * ((((float)((uint)((uint)(((int)((uint)((uint)(_310)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f);
    _449 = _437 * ((((float)((uint)((uint)(((int)((uint)((uint)(_310)) * (uint)(-1964877855))) & 16777215)))) * 1.1920929e-07f) + -1.0f);
    _455 = _437 * ((((float)((uint)((uint)(((int)((uint)((uint)(_310)) * (uint)(-856141137))) & 16777215)))) * 1.1920929e-07f) + -1.0f);
    _456 = dot(float3(_97, _98, _99), float3(_443, _449, _455));
    _460 = (float)((uint)((uint)(_166)));
    _471 = (frac(((_460 * 92.0f) + _100) * 0.0078125f) * 128.0f) + -64.34062f;
    _472 = (frac(((_460 * 71.0f) + _101) * 0.0078125f) * 128.0f) + -72.46562f;
    _477 = frac(dot(float3((_471 * _471), (_472 * _472), (_472 * _471)), float3(20.390625f, 60.703125f, 2.4281209f)));
    // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 2.07.00]
    // Description: Use independent per-pixel, per-frame scramble keys for the two Hammersley dimensions on the ray reconstruction quality tiers.
    uint2 scrambleKeys = uint2((uint)(_477 * 5.1540816e+07f), (uint)(_477 * 2.8747837e+08f));
    if (RR_ENABLED == 1.f && (RT_QUALITY == 1.f || RT_QUALITY == 2.f || RT_QUALITY == 3.f)) {
      scrambleKeys = RRLadder_TeaSecondExtraction(uint(_bufferSizeAndInvSize.x * float(SV_DispatchThreadID.y) + float(SV_DispatchThreadID.x)), _frameNumber.x, 0u);
    }
    // RenoDX: <<< [Patch: SPMISDecorrelation]
    // [sem: _3__36__0__0__g_FASTNoise3D_load]
    _492 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_174)) * (uint)(-1052792407)) >> 25)) + (uint)(SV_DispatchThreadID.x))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_174)) * (uint)(-1847521883)) >> 25)) + (uint)(SV_DispatchThreadID.y))) & 127), (_166 & 31), 0));
    _496 = _renderParams.x;
    _497 = (_496 > 0.0f);
    bool __defer_435_506 = false;
    if ((uint)_77 > (uint)11) {
      if (!or(((uint)_77 < (uint)21), (_77 == 107))) {
        __defer_435_506 = true;
      } else {
        _509 = true;
      }
    } else {
      if (!((_73 & 126) == 6)) {
        __defer_435_506 = true;
      } else {
        _509 = true;
      }
    }
    if (__defer_435_506) {
      _509 = (_77 == 40);
    }
    _511 = _projToPrevProj[0].x;
    _512 = _projToPrevProj[1].x;
    _513 = _projToPrevProj[3].x;
    _515 = _projToPrevProj[0].y;
    _516 = _projToPrevProj[1].y;
    _517 = _projToPrevProj[3].y;
    _519 = _projToPrevProj[0].z;
    _520 = _projToPrevProj[1].z;
    _521 = _projToPrevProj[3].z;
    _523 = _projToPrevProj[0].w;
    _524 = _projToPrevProj[1].w;
    _525 = _projToPrevProj[3].w;
    _537 = mad(_521, _76, mad(_517, _113, (_513 * _111))) + _525;
    _543 = _tiledRadianceCacheParams.z;
    _544 = _tiledRadianceCacheParams.w;
    _545 = (((mad(_519, _76, mad(_515, _113, (_511 * _111))) + _523) / _537) - _111) * 0.5f;
    _546 = (((mad(_520, _76, mad(_516, _113, (_512 * _111))) + _524) / _537) - _113) * 0.5f;
    _547 = _545 + (_106 * 2.0f);
    _548 = (_107 * 2.0f) - _546;
    bool __defer_508_2460 = false;
    if (and(and((_547 >= 0.0f), (_547 <= 1.0f)), and((_548 >= 0.0f), (_548 <= 1.0f)))) {
      _557 = _tiledRadianceCacheParams.y;
      _560 = (uint)((uint)((int)(_543))) + (uint)(-1);
      _561 = (uint)((uint)((int)(_544))) + (uint)(-1);
      _563 = ((int)((uint)(_557))) & 31;
      _584 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.x) >> _563)), (int)(0))), (int)(_560)))) << 5)) | (int)(16))))) + 0.5f) * _104) + _545) * _543) + -0.5f;
      _585 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.y) >> _563)), (int)(0))), (int)(_561)))) << 5)) | (int)(16))))) + 0.5f) * _105) - _546) * _544) + -0.5f;
      _588 = (int)(floor(_584));
      _589 = (int)(floor(_585));
      _592 = _584 - ((float)((int)(_588)));
      _593 = _585 - ((float)((int)(_589)));
      _594 = 1.0f - _592;
      _595 = 1.0f - _593;
      _600 = min((int)(max((int)(((int)((uint)((uint)(_588)) + (uint)(1)))), (int)(0))), (int)(_560));
      _601 = min((int)(max((int)(((int)((uint)((uint)(_589)) + (uint)(1)))), (int)(0))), (int)(_561));
      _602 = max((int)(0), (int)(_588));
      _603 = max((int)(0), (int)(_589));
      _604 = _595 * _594;
      _605 = _595 * _592;
      _606 = _594 * _593;
      _607 = _593 * _592;
      _617 = _155 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_602, _601, 0)))).w);
      _618 = _155 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_600, _601, 0)))).w);
      _619 = _155 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_600, _589, 0)))).w);
      _620 = _155 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_602, _603, 0)))).w);
      _621 = (uint)((uint)(_166)) + (uint)(-1);
      _631 = (((int)((uint)((uint)((uint)(_621)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_166)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_621)) >> 5) + (int)(-939442524));
      _632 = (uint)((uint)(_602)) + (uint)((uint)(_631));
      _633 = (uint)((uint)(_632)) + (uint)((uint)((uint)(_601)) * (uint)((uint)((uint)((uint)(_66)) >> 5)));
      _641 = (uint)((uint)((((int)((uint)((uint)((uint)(_633)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_633)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_633)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_621));
      _649 = (uint)((uint)((((int)((uint)((uint)((uint)(_641)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_641)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_641)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_633));
      _657 = (uint)((uint)((((int)((uint)((uint)((uint)(_649)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_649)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_649)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_641));
      _665 = (uint)((uint)((((int)((uint)((uint)((uint)(_657)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_657)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_657)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_649));
      _673 = (uint)((uint)((((int)((uint)((uint)((uint)(_665)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_665)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_665)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_657));
      _681 = (uint)((uint)((((int)((uint)((uint)((uint)(_673)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_673)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_673)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_665));
      _689 = (uint)((uint)((((int)((uint)((uint)((uint)(_681)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_681)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_681)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_673));
      _697 = (uint)((uint)((((int)((uint)((uint)((uint)(_689)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_689)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_689)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_681));
      _705 = (uint)((uint)((((int)((uint)((uint)((uint)(_697)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_697)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_697)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_689));
      _713 = (uint)((uint)((((int)((uint)((uint)((uint)(_705)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_705)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_705)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_697));
      _721 = (uint)((uint)((((int)((uint)((uint)((uint)(_713)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_713)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_713)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_705));
      _729 = (uint)((uint)((((int)((uint)((uint)((uint)(_721)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_721)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_721)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_713));
      _737 = (uint)((uint)((((int)((uint)((uint)((uint)(_729)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_729)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_729)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_721));
      _745 = (uint)((uint)((((int)((uint)((uint)((uint)(_737)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_737)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_737)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_729));
      _753 = (uint)((uint)((((int)((uint)((uint)((uint)(_745)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_745)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_745)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_737));
      if ((_745 & 16777215) == 0) {
        _766 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_753)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_753)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_753)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_745))));
      } else {
        _766 = _745;
      }
      _773 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_766)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _786 = (int)((int)((uint)((uint)(_602)) << 5)) | (int)(16);
      _787 = (int)((int)((uint)((uint)(_601)) << 5)) | (int)(16);
      _795 = _bufferSizeAndInvSize.z;
      _796 = _bufferSizeAndInvSize.w;
      _799 = ((_795 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_773)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_786))))) + 0.5f)) + -1.0f;
      _802 = 1.0f - ((_796 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_773)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_787))))) + 0.5f));
      _803 = max(1e-07f, _617);
      _805 = _invViewProjRelative[0].x;
      _806 = _invViewProjRelative[1].x;
      _807 = _invViewProjRelative[2].x;
      _808 = _invViewProjRelative[3].x;
      _810 = _invViewProjRelative[0].y;
      _811 = _invViewProjRelative[1].y;
      _812 = _invViewProjRelative[2].y;
      _813 = _invViewProjRelative[3].y;
      _815 = _invViewProjRelative[0].z;
      _816 = _invViewProjRelative[1].z;
      _817 = _invViewProjRelative[2].z;
      _818 = _invViewProjRelative[3].z;
      _820 = _invViewProjRelative[0].w;
      _821 = _invViewProjRelative[1].w;
      _822 = _invViewProjRelative[2].w;
      _823 = _invViewProjRelative[3].w;
      _839 = mad(_818, _803, mad(_813, _802, (_799 * _808))) + _823;
      _843 = _bufferSizeAndInvSize.x;
      _847 = (uint)((uint)(_600)) + (uint)((uint)(_631));
      _848 = (uint)((uint)((uint)((uint)((uint)(_843)) >> 5)) * (uint)((uint)(_601))) + (uint)((uint)(_847));
      _856 = (uint)((uint)((((int)((uint)((uint)((uint)(_848)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_848)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_848)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_621));
      _864 = (uint)((uint)((((int)((uint)((uint)((uint)(_856)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_856)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_856)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_848));
      _872 = (uint)((uint)((((int)((uint)((uint)((uint)(_864)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_864)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_864)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_856));
      _880 = (uint)((uint)((((int)((uint)((uint)((uint)(_872)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_872)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_872)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_864));
      _888 = (uint)((uint)((((int)((uint)((uint)((uint)(_880)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_880)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_880)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_872));
      _896 = (uint)((uint)((((int)((uint)((uint)((uint)(_888)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_888)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_888)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_880));
      _904 = (uint)((uint)((((int)((uint)((uint)((uint)(_896)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_896)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_896)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_888));
      _912 = (uint)((uint)((((int)((uint)((uint)((uint)(_904)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_904)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_904)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_896));
      _920 = (uint)((uint)((((int)((uint)((uint)((uint)(_912)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_912)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_912)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_904));
      _928 = (uint)((uint)((((int)((uint)((uint)((uint)(_920)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_920)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_920)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_912));
      _936 = (uint)((uint)((((int)((uint)((uint)((uint)(_928)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_928)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_928)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_920));
      _944 = (uint)((uint)((((int)((uint)((uint)((uint)(_936)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_936)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_936)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_928));
      _952 = (uint)((uint)((((int)((uint)((uint)((uint)(_944)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_944)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_944)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_936));
      _960 = (uint)((uint)((((int)((uint)((uint)((uint)(_952)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_952)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_952)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_944));
      _968 = (uint)((uint)((((int)((uint)((uint)((uint)(_960)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_960)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_960)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_952));
      if ((_960 & 16777215) == 0) {
        _981 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_968)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_968)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_968)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_960))));
      } else {
        _981 = _960;
      }
      _988 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_981)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1000 = (int)((int)((uint)((uint)(_600)) << 5)) | (int)(16);
      _1008 = _bufferSizeAndInvSize.z;
      _1009 = _bufferSizeAndInvSize.w;
      _1012 = ((_1008 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_988)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_1000))))) + 0.5f)) + -1.0f;
      _1015 = 1.0f - ((_1009 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_988)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_787))))) + 0.5f));
      _1016 = max(1e-07f, _618);
      _1018 = _invViewProjRelative[0].x;
      _1019 = _invViewProjRelative[1].x;
      _1020 = _invViewProjRelative[2].x;
      _1021 = _invViewProjRelative[3].x;
      _1023 = _invViewProjRelative[0].y;
      _1024 = _invViewProjRelative[1].y;
      _1025 = _invViewProjRelative[2].y;
      _1026 = _invViewProjRelative[3].y;
      _1028 = _invViewProjRelative[0].z;
      _1029 = _invViewProjRelative[1].z;
      _1030 = _invViewProjRelative[2].z;
      _1031 = _invViewProjRelative[3].z;
      _1033 = _invViewProjRelative[0].w;
      _1034 = _invViewProjRelative[1].w;
      _1035 = _invViewProjRelative[2].w;
      _1036 = _invViewProjRelative[3].w;
      _1052 = mad(_1031, _1016, mad(_1026, _1015, (_1012 * _1021))) + _1036;
      _1056 = _bufferSizeAndInvSize.x;
      _1060 = (uint)((uint)((uint)((uint)((uint)(_1056)) >> 5)) * (uint)((uint)(_589))) + (uint)((uint)(_847));
      _1068 = (uint)((uint)((((int)((uint)((uint)((uint)(_1060)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1060)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1060)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_621));
      _1076 = (uint)((uint)((((int)((uint)((uint)((uint)(_1068)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1068)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1068)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1060));
      _1084 = (uint)((uint)((((int)((uint)((uint)((uint)(_1076)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1076)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1076)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1068));
      _1092 = (uint)((uint)((((int)((uint)((uint)((uint)(_1084)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1084)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1084)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1076));
      _1100 = (uint)((uint)((((int)((uint)((uint)((uint)(_1092)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1092)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1092)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1084));
      _1108 = (uint)((uint)((((int)((uint)((uint)((uint)(_1100)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1100)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1100)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1092));
      _1116 = (uint)((uint)((((int)((uint)((uint)((uint)(_1108)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1108)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1108)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1100));
      _1124 = (uint)((uint)((((int)((uint)((uint)((uint)(_1116)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1116)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1116)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1108));
      _1132 = (uint)((uint)((((int)((uint)((uint)((uint)(_1124)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1124)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1124)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1116));
      _1140 = (uint)((uint)((((int)((uint)((uint)((uint)(_1132)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1132)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1132)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1124));
      _1148 = (uint)((uint)((((int)((uint)((uint)((uint)(_1140)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1140)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1140)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1132));
      _1156 = (uint)((uint)((((int)((uint)((uint)((uint)(_1148)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1148)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1148)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1140));
      _1164 = (uint)((uint)((((int)((uint)((uint)((uint)(_1156)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1156)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1156)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1148));
      _1172 = (uint)((uint)((((int)((uint)((uint)((uint)(_1164)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1164)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1164)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1156));
      _1180 = (uint)((uint)((((int)((uint)((uint)((uint)(_1172)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1172)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1172)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1164));
      if ((_1172 & 16777215) == 0) {
        _1193 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1180)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1180)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1180)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1172))));
      } else {
        _1193 = _1172;
      }
      _1200 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_1193)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1220 = _bufferSizeAndInvSize.z;
      _1221 = _bufferSizeAndInvSize.w;
      _1224 = ((_1220 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1200)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_1000))))) + 0.5f)) + -1.0f;
      _1227 = 1.0f - ((_1221 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1200)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_589)) << 5)) | (int)(16)))))) + 0.5f));
      _1228 = max(1e-07f, _619);
      _1230 = _invViewProjRelative[0].x;
      _1231 = _invViewProjRelative[1].x;
      _1232 = _invViewProjRelative[2].x;
      _1233 = _invViewProjRelative[3].x;
      _1235 = _invViewProjRelative[0].y;
      _1236 = _invViewProjRelative[1].y;
      _1237 = _invViewProjRelative[2].y;
      _1238 = _invViewProjRelative[3].y;
      _1240 = _invViewProjRelative[0].z;
      _1241 = _invViewProjRelative[1].z;
      _1242 = _invViewProjRelative[2].z;
      _1243 = _invViewProjRelative[3].z;
      _1245 = _invViewProjRelative[0].w;
      _1246 = _invViewProjRelative[1].w;
      _1247 = _invViewProjRelative[2].w;
      _1248 = _invViewProjRelative[3].w;
      _1264 = mad(_1243, _1228, mad(_1238, _1227, (_1224 * _1233))) + _1248;
      _1268 = _bufferSizeAndInvSize.x;
      _1272 = (uint)((uint)((uint)((uint)((uint)(_1268)) >> 5)) * (uint)((uint)(_603))) + (uint)((uint)(_632));
      _1280 = (uint)((uint)((((int)((uint)((uint)((uint)(_1272)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1272)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1272)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_621));
      _1288 = (uint)((uint)((((int)((uint)((uint)((uint)(_1280)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1280)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1280)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1272));
      _1296 = (uint)((uint)((((int)((uint)((uint)((uint)(_1288)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1288)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1288)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1280));
      _1304 = (uint)((uint)((((int)((uint)((uint)((uint)(_1296)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1296)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1296)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1288));
      _1312 = (uint)((uint)((((int)((uint)((uint)((uint)(_1304)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1304)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1304)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1296));
      _1320 = (uint)((uint)((((int)((uint)((uint)((uint)(_1312)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1312)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1312)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1304));
      _1328 = (uint)((uint)((((int)((uint)((uint)((uint)(_1320)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1320)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1320)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1312));
      _1336 = (uint)((uint)((((int)((uint)((uint)((uint)(_1328)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1328)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1328)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1320));
      _1344 = (uint)((uint)((((int)((uint)((uint)((uint)(_1336)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1336)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1336)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1328));
      _1352 = (uint)((uint)((((int)((uint)((uint)((uint)(_1344)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1344)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1344)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1336));
      _1360 = (uint)((uint)((((int)((uint)((uint)((uint)(_1352)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1352)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1352)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1344));
      _1368 = (uint)((uint)((((int)((uint)((uint)((uint)(_1360)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1360)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1360)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1352));
      _1376 = (uint)((uint)((((int)((uint)((uint)((uint)(_1368)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1368)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1368)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1360));
      _1384 = (uint)((uint)((((int)((uint)((uint)((uint)(_1376)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1376)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1376)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1368));
      _1392 = (uint)((uint)((((int)((uint)((uint)((uint)(_1384)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1384)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1384)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1376));
      if ((_1384 & 16777215) == 0) {
        _1405 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1392)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1392)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1392)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1384))));
      } else {
        _1405 = _1384;
      }
      _1412 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_1405)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1432 = _bufferSizeAndInvSize.z;
      _1433 = _bufferSizeAndInvSize.w;
      _1436 = ((_1432 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1412)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_786))))) + 0.5f)) + -1.0f;
      _1439 = 1.0f - ((_1433 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1412)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_603)) << 5)) | (int)(16)))))) + 0.5f));
      _1440 = max(1e-07f, _620);
      _1442 = _invViewProjRelative[0].x;
      _1443 = _invViewProjRelative[1].x;
      _1444 = _invViewProjRelative[2].x;
      _1445 = _invViewProjRelative[3].x;
      _1447 = _invViewProjRelative[0].y;
      _1448 = _invViewProjRelative[1].y;
      _1449 = _invViewProjRelative[2].y;
      _1450 = _invViewProjRelative[3].y;
      _1452 = _invViewProjRelative[0].z;
      _1453 = _invViewProjRelative[1].z;
      _1454 = _invViewProjRelative[2].z;
      _1455 = _invViewProjRelative[3].z;
      _1457 = _invViewProjRelative[0].w;
      _1458 = _invViewProjRelative[1].w;
      _1459 = _invViewProjRelative[2].w;
      _1460 = _invViewProjRelative[3].w;
      _1476 = mad(_1455, _1440, mad(_1450, _1439, (_1436 * _1445))) + _1460;
      _1480 = _156 * _156;
      _1483 = (_1480 * 0.01f) + 0.25f;
      _1485 = _diffViewPosAccurate.x;
      _1486 = _diffViewPosAccurate.y;
      _1487 = _diffViewPosAccurate.z;
      _1491 = _1485 + (_151 - ((mad(_815, _803, mad(_810, _802, (_799 * _805))) + _820) / _839));
      _1492 = _1486 + (_152 - ((mad(_816, _803, mad(_811, _802, (_799 * _806))) + _821) / _839));
      _1493 = _1487 + (_153 - ((mad(_817, _803, mad(_812, _802, (_799 * _807))) + _822) / _839));
      _1500 = _1485 + (_151 - ((mad(_1028, _1016, mad(_1023, _1015, (_1012 * _1018))) + _1033) / _1052));
      _1501 = _1486 + (_152 - ((mad(_1029, _1016, mad(_1024, _1015, (_1012 * _1019))) + _1034) / _1052));
      _1502 = _1487 + (_153 - ((mad(_1030, _1016, mad(_1025, _1015, (_1012 * _1020))) + _1035) / _1052));
      _1509 = _1485 + (_151 - ((mad(_1240, _1228, mad(_1235, _1227, (_1224 * _1230))) + _1245) / _1264));
      _1510 = _1486 + (_152 - ((mad(_1241, _1228, mad(_1236, _1227, (_1224 * _1231))) + _1246) / _1264));
      _1511 = _1487 + (_153 - ((mad(_1242, _1228, mad(_1237, _1227, (_1224 * _1232))) + _1247) / _1264));
      _1518 = _1485 + (_151 - ((mad(_1452, _1440, mad(_1447, _1439, (_1436 * _1442))) + _1457) / _1476));
      _1519 = _1486 + (_152 - ((mad(_1453, _1440, mad(_1448, _1439, (_1436 * _1443))) + _1458) / _1476));
      _1520 = _1487 + (_153 - ((mad(_1454, _1440, mad(_1449, _1439, (_1436 * _1444))) + _1459) / _1476));
      _1528 = or(((int)_602 < (int)0), ((int)_602 >= (int)_560));
      _1529 = or(((int)_601 < (int)0), ((int)_601 >= (int)_561));
      _1534 = or(((int)_600 < (int)0), ((int)_600 >= (int)_560));
      _1547 = _156 * 0.05f;
      _1552 = max(0.0f, (select(or(_1529, _1528), 0.0f, dot(float3(_1491, _1492, _1493), float3(_1491, _1492, _1493))) - _1547));
      _1553 = max(0.0f, (select(or(_1534, _1529), 0.0f, dot(float3(_1500, _1501, _1502), float3(_1500, _1501, _1502))) - _1547));
      _1554 = max(0.0f, (select(or(or(((int)_589 < (int)0), ((int)_589 >= (int)_561)), _1534), 0.0f, dot(float3(_1509, _1510, _1511), float3(_1509, _1510, _1511))) - _1547));
      _1555 = max(0.0f, (select(or(_1528, or(((int)_603 < (int)0), ((int)_603 >= (int)_561))), 0.0f, dot(float3(_1518, _1519, _1520), float3(_1518, _1519, _1520))) - _1547));
      _1564 = min(0.0f, (-0.0f - (abs(dot(float3(_97, _98, _99), float3(_1491, _1492, _1493))) - _1547)));
      _1565 = min(0.0f, (-0.0f - (abs(dot(float3(_97, _98, _99), float3(_1500, _1501, _1502))) - _1547)));
      _1566 = min(0.0f, (-0.0f - (abs(dot(float3(_97, _98, _99), float3(_1509, _1510, _1511))) - _1547)));
      _1567 = min(0.0f, (-0.0f - (abs(dot(float3(_97, _98, _99), float3(_1518, _1519, _1520))) - _1547)));
      _1568 = _1564 * _1564;
      _1569 = _1565 * _1565;
      _1570 = _1566 * _1566;
      _1571 = _1567 * _1567;
      _1592 = 1.442695f / (_1480 + 1.0f);
      _1621 = min((select((_1552 > _1483), 0.0f, exp2(((max(0.0f, (_1552 - _1568)) * -5.0f) - (_1568 * 50.0f)) * _1592)) * ((float)((bool)(_617 > 4e-07f)))), _606);
      _1622 = min((select((_1553 > _1483), 0.0f, exp2(((max(0.0f, (_1553 - _1569)) * -5.0f) - (_1569 * 50.0f)) * _1592)) * ((float)((bool)(_618 > 4e-07f)))), _607);
      _1623 = min((select((_1554 > _1483), 0.0f, exp2(((max(0.0f, (_1554 - _1570)) * -5.0f) - (_1570 * 50.0f)) * _1592)) * ((float)((bool)(_619 > 4e-07f)))), _605);
      _1624 = min((select((_1555 > _1483), 0.0f, exp2(((max(0.0f, (_1555 - _1571)) * -5.0f) - (_1571 * 50.0f)) * _1592)) * ((float)((bool)(_620 > 4e-07f)))), _604);
      _1627 = 1.0f / max(1e-06f, dot(float4(_1621, _1622, _1623, _1624), float4(1.0f, 1.0f, 1.0f, 1.0f)));
      _1639 = (uint)((uint)((((int)((uint)((uint)((uint)(_176)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_176)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_176)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_166));
      _1647 = (uint)((uint)((((int)((uint)((uint)((uint)(_1639)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1639)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1639)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_176));
      _1655 = (uint)((uint)((((int)((uint)((uint)((uint)(_1647)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1647)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1647)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1639));
      _1663 = (uint)((uint)((((int)((uint)((uint)((uint)(_1655)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1655)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1655)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1647));
      _1671 = (uint)((uint)((((int)((uint)((uint)((uint)(_1663)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1663)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1663)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1655));
      _1679 = (uint)((uint)((((int)((uint)((uint)((uint)(_1671)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1671)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1671)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1663));
      _1687 = (uint)((uint)((((int)((uint)((uint)((uint)(_1679)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1679)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1679)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1671));
      _1695 = (uint)((uint)((((int)((uint)((uint)((uint)(_1687)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1687)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1687)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1679));
      _1703 = (uint)((uint)((((int)((uint)((uint)((uint)(_1695)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1695)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1695)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1687));
      _1711 = (uint)((uint)((((int)((uint)((uint)((uint)(_1703)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1703)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1703)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1695));
      _1719 = (uint)((uint)((((int)((uint)((uint)((uint)(_1711)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1711)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1711)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1703));
      _1727 = (uint)((uint)((((int)((uint)((uint)((uint)(_1719)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1719)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1719)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1711));
      _1735 = (uint)((uint)((((int)((uint)((uint)((uint)(_1727)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1727)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1727)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1719));
      _1743 = (uint)((uint)((((int)((uint)((uint)((uint)(_1735)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1735)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1735)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1727));
      _1751 = (uint)((uint)((((int)((uint)((uint)((uint)(_1743)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1743)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1743)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1735));
      if ((_1743 & 16777215) == 0) {
        _1764 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1751)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1751)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1751)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1743))));
      } else {
        _1764 = _1743;
      }
      _1771 = _terrainNormalParams.z;
      _1772 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1764)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _1771;
      _1773 = sin(_1772);
      _1774 = cos(_1772);
      _1777 = (int)((int)((uint)((uint)(_602)) << 3)) | (int)(_28);
      _1778 = (uint)((uint)((uint)(_601)) << 3) + (uint)((uint)(_29));
      _1783 = (int)((int)((uint)((uint)(_600)) << 3)) | (int)(_28);
      _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1777, _1778, 0))).x);
      _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1783, _1778, 0))).x);
      _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1783, ((int)((uint)((uint)((uint)(_589)) << 3) + (uint)((uint)(_29)))), 0))).x);
      _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1777, ((int)((uint)((uint)((uint)(_603)) << 3) + (uint)((uint)(_29)))), 0))).x);
      _1800 = ((((float)((uint)((uint)(_28)))) + 0.5f) * 0.25f) + -1.0f;
      _1801 = ((((float)((uint)((uint)(_29)))) + 0.5f) * 0.25f) + -1.0f;
      _1805 = (1.0f - abs(_1800)) - abs(_1801);
      _1807 = saturate(-0.0f - _1805);  // [sem: expr_sat]
      _1808 = -0.0f - _1807;
      _1813 = select((_1800 >= 0.0f), _1808, _1807) + _1800;
      _1814 = select((_1801 >= 0.0f), _1808, _1807) + _1801;
      _1816 = rsqrt(dot(float3(_1813, _1805, _1814), float3(_1813, _1805, _1814)));  // [sem: invLength]
      _1817 = _1813 * _1816;
      _1818 = _1816 * _1805;
      _1819 = _1814 * _1816;
      _1822 = (_1817 * _1774) + (_1819 * _1773);
      _1825 = (_1819 * _1774) - (_1817 * _1773);
      _1827 = rsqrt(dot(float3(_1822, _1818, _1825), float3(_1822, _1818, _1825)));  // [sem: invLength]
      _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1822 * _1827);
      _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1827 * _1818);
      _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_28)) + (uint)((uint)((uint)(_29)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1825 * _1827);
      GroupMemoryBarrierWithGroupSync();
      _1834 = _1627 * (((_1622 + _1621) + _1623) + _1624);
      _1835 = (_1834 > 1.0f);
      _1836 = select(_1835, _606, (_1627 * _1621));
      _1837 = select(_1835, _607, (_1627 * _1622));
      _1838 = select(_1835, _605, (_1627 * _1623));
      _1839 = select(_1835, _604, (_1627 * _1624));
      if (!(_1834 >= 0.03125f)) {
        __defer_508_2460 = true;
      } else {
        _1845 = (uint)((uint)(_176)) + (uint)((uint)((_167 * _68) + _100));
        _1853 = (uint)((uint)((((int)((uint)((uint)((uint)(_1845)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1845)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1845)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_166));
        _1861 = (uint)((uint)((((int)((uint)((uint)((uint)(_1853)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1853)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1853)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1845));
        _1869 = (uint)((uint)((((int)((uint)((uint)((uint)(_1861)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1861)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1861)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1853));
        _1877 = (uint)((uint)((((int)((uint)((uint)((uint)(_1869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1869)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1861));
        _1885 = (uint)((uint)((((int)((uint)((uint)((uint)(_1877)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1877)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1877)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1869));
        _1893 = (uint)((uint)((((int)((uint)((uint)((uint)(_1885)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1885)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1885)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1877));
        _1901 = (uint)((uint)((((int)((uint)((uint)((uint)(_1893)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1893)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1893)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1885));
        _1909 = (uint)((uint)((((int)((uint)((uint)((uint)(_1901)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1901)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1901)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1893));
        _1917 = (uint)((uint)((((int)((uint)((uint)((uint)(_1909)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1909)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1909)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1901));
        _1925 = (uint)((uint)((((int)((uint)((uint)((uint)(_1917)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1917)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1917)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1909));
        _1933 = (uint)((uint)((((int)((uint)((uint)((uint)(_1925)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1925)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1925)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1917));
        _1941 = (uint)((uint)((((int)((uint)((uint)((uint)(_1933)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1933)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1933)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1925));
        _1949 = (uint)((uint)((((int)((uint)((uint)((uint)(_1941)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1941)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1941)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1933));
        _1957 = (uint)((uint)((((int)((uint)((uint)((uint)(_1949)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1949)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1949)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1941));
        _1965 = (uint)((uint)((((int)((uint)((uint)((uint)(_1957)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1957)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1957)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1949));
        if ((_1957 & 16777215) == 0) {
          _1978 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1965)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1965)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1965)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1957))));
        } else {
          _1978 = _1957;
        }
        _1986 = 0.0f;
        _1987 = 0;
        while(true) {
          _2195 = (((((((dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839)) + _1986) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1987)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839));
          _2196 = (int)(_1987) + (int)(1);
          if (!(_2196 == 8)) {
            _1986 = _2195;
            _1987 = _2196;
            continue;
          }
          _2199 = 1.0f;
          _2200 = 0;
          _2201 = 0.0f;
          _2202 = 0;
          _2203 = 0;
          break;
          break;
        }
        while(true) {
          _2206 = 0;
          _2207 = _2201;
          int __loop_exit_2205 = -1;
          while(true) {
            _2232 = dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_2206)) + (uint)((uint)((uint)(_2200)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_2206)) + (uint)((uint)((uint)(_2200)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_2206)) + (uint)((uint)((uint)(_2200)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_2206)) + (uint)((uint)((uint)(_2200)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1836, _1837, _1838, _1839));
            _2233 = _2232 + _2207;
            if (((((float)((uint)((uint)(((int)((uint)((uint)(_1978)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f) * _2195) < _2233) {
              __loop_exit_2205 = 0;
              break;
            } else {
              _2236 = (int)(_2206) + (int)(1);
              if ((uint)_2236 < (uint)8) {
                _2206 = _2236;
                _2207 = _2233;
                continue;
              } else {
                _2243 = true;
                _2244 = _2203;
                _2245 = _2202;
                _2246 = _2199;
              }
            }
            __loop_exit_2205 = 1;
            break;
            break;
          }
          if (__loop_exit_2205 == 0) {
            _2243 = false;
            _2244 = _2206;
            _2245 = _2200;
            _2246 = ((_2232 * 32.0f) / _2195);
          }
          _2247 = (int)(_2200) + (int)(1);
          if (and(((uint)_2247 < (uint)8), _2243)) {
            _2199 = _2246;
            _2200 = _2247;
            _2201 = _2233;
            _2202 = _2245;
            _2203 = _2244;
            continue;
          }
          break;
          break;
        }
        if (_2243) {
          __defer_508_2460 = true;
        } else {
          _2255 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1978)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
          _2275 = _frameNumber.x;
          _2276 = (uint)((uint)(_2275)) + (uint)(-1);
          _2279 = ((frac((((float)((uint)((uint)(_2255)))) * 0.015625f) + (((float)((uint)((uint)(((int)scrambleKeys.x) & 65535)))) * 1.5258789e-05f)) + ((float)((uint)((uint)(_2244))))) * 0.25f) + -1.0f;
          _2280 = (((((((float)((uint)((uint)(_2245)))) + 0.5f) * 0.125f) + -0.0625f) + (((float)((uint)((uint)(reversebits(_2255) ^ ((int)scrambleKeys.y))))) * 2.910383e-11f)) * 2.0f) + -1.0f;
          _2284 = (1.0f - abs(_2279)) - abs(_2280);
          _2286 = saturate(-0.0f - _2284);  // [sem: expr_sat]
          _2287 = -0.0f - _2286;
          _2292 = select((_2279 >= 0.0f), _2287, _2286) + _2279;
          _2293 = select((_2280 >= 0.0f), _2287, _2286) + _2280;
          _2300 = (((int)((uint)((uint)((uint)(_2276)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2275)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_2276)) >> 5) + (int)(-939442524));
          _2308 = (uint)((uint)((((int)((uint)((uint)((uint)(_2300)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2300)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2300)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2276));
          _2316 = (uint)((uint)((((int)((uint)((uint)((uint)(_2308)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2308)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2308)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2300));
          _2324 = (uint)((uint)((((int)((uint)((uint)((uint)(_2316)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2316)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2316)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2308));
          _2332 = (uint)((uint)((((int)((uint)((uint)((uint)(_2324)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2324)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2324)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2316));
          _2340 = (uint)((uint)((((int)((uint)((uint)((uint)(_2332)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2332)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2332)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2324));
          _2348 = (uint)((uint)((((int)((uint)((uint)((uint)(_2340)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2340)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2340)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2332));
          _2356 = (uint)((uint)((((int)((uint)((uint)((uint)(_2348)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2348)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2348)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2340));
          _2364 = (uint)((uint)((((int)((uint)((uint)((uint)(_2356)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2356)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2356)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2348));
          _2372 = (uint)((uint)((((int)((uint)((uint)((uint)(_2364)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2364)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2364)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2356));
          _2380 = (uint)((uint)((((int)((uint)((uint)((uint)(_2372)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2372)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2372)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2364));
          _2388 = (uint)((uint)((((int)((uint)((uint)((uint)(_2380)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2380)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2380)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2372));
          _2396 = (uint)((uint)((((int)((uint)((uint)((uint)(_2388)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2388)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2388)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2380));
          _2404 = (uint)((uint)((((int)((uint)((uint)((uint)(_2396)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2396)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2396)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2388));
          _2412 = (uint)((uint)((((int)((uint)((uint)((uint)(_2404)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2404)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2404)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2396));
          _2420 = (uint)((uint)((((int)((uint)((uint)((uint)(_2412)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2412)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2412)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2404));
          if ((_2412 & 16777215) == 0) {
            _2433 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2420)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2420)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2420)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2412))));
          } else {
            _2433 = _2412;
          }
          _2440 = _terrainNormalParams.z;
          _2441 = ((((float)((uint)((uint)(((int)((uint)((uint)(_2433)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _2440;
          _2442 = sin(_2441);
          _2443 = cos(_2441);
          _2445 = rsqrt(dot(float3(_2292, _2284, _2293), float3(_2292, _2284, _2293)));  // [sem: invLength]
          _2446 = _2445 * _2292;
          _2447 = _2445 * _2284;
          _2448 = _2445 * _2293;
          _2451 = (_2446 * _2443) + (_2448 * _2442);
          _2454 = (_2448 * _2443) - (_2446 * _2442);
          _2456 = rsqrt(dot(float3(_2451, _2447, _2454), float3(_2451, _2447, _2454)));  // [sem: invLength]
          if (_509) {
            __defer_508_2460 = true;
          } else {
            _2512 = (_2451 * _2456);
            _2513 = (_2456 * _2447);
            _2514 = (_2454 * _2456);
            _2515 = _2246;
          }
        }
      }
    } else {
      __defer_508_2460 = true;
    }
    if (__defer_508_2460) {
      _2462 = _492.x * 6.2831855f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
      if (and(_497, _509)) {
        _2467 = 1.0f - (_492.y * 2.0f);  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
        _2474 = (_2467 * _2467);
        _2475 = 0.5f;
        _2476 = _2467;
      } else {
        _2471 = sqrt(_492.y * 0.95f);  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
        _2474 = (_2471 * _2471);
        _2475 = 1.0f;
        _2476 = _2471;
      }
      _2478 = sqrt(1.0f - _2474);
      _2479 = _2478 * sin(_2462);
      _2480 = _2478 * cos(_2462);
      _2482 = select((_99 >= 0.0f), 1.0f, -1.0f);
      _2485 = -0.0f - (1.0f / (_2482 + _99));
      _2486 = _98 * _2485;
      _2487 = _2486 * _97;
      _2488 = _2482 * _97;
      _2497 = mad(_2476, _97, mad(_2479, _2487, ((((_2488 * _97) * _2485) + 1.0f) * _2480)));
      _2501 = mad(_2476, _98, mad(_2479, (_2482 + (_2486 * _98)), ((_2480 * _2482) * _2487)));
      _2505 = mad(_2476, _99, mad(_2479, (-0.0f - _98), (-0.0f - (_2488 * _2480))));
      _2507 = rsqrt(dot(float3(_2497, _2501, _2505), float3(_2497, _2501, _2505)));  // [sem: invLength]
      _2512 = (_2507 * _2497);
      _2513 = (_2507 * _2501);
      _2514 = (_2507 * _2505);
      _2515 = _2475;
    }
    _2521 = (abs(_2513) + abs(_2512)) + abs(_2514);
    _2522 = _2512 / _2521;
    _2524 = _2514 / _2521;
    if (!((_2513 / _2521) >= 0.0f)) {
      _2538 = ((1.0f - abs(_2524)) * select((_2522 >= 0.0f), 1.0f, -1.0f));
      _2539 = ((1.0f - abs(_2522)) * select((_2524 >= 0.0f), 1.0f, -1.0f));
    } else {
      _2538 = _2522;
      _2539 = _2524;
    }
    _2552 = (float)((uint)((uint)(((int)((uint)((uint)(_166)) * (uint)(71))) & 31)));
    _2562 = _bufferSizeAndInvSize.x;
    _2563 = _bufferSizeAndInvSize.y;
    _2564 = _2562 * 0.5f;
    _2565 = _2563 * 0.5f;
    _2569 = ((_156 * 0.0001f) + 0.001f) + (frac(frac(dot(float2(((_2552 * 32.665f) + _100), ((_2552 * 11.815f) + _101)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.5f);
    _2571 = (_156 * 0.02f) + 0.2f;
    if ((_73 & 126) == 64) {
      _2584 = (((saturate(_156 * 0.1f) * 0.9375f) + 0.0625f) * _2569);
    } else {
      _2584 = _2569;
    }
    _2586 = _viewRelative[2].x;
    _2588 = _viewRelative[2].y;
    _2590 = _viewRelative[2].z;
    _2592 = _viewRelative[2].w;
    _2596 = mad(_2590, _153, mad(_2588, _152, (_2586 * _151))) + _2592;
    _2599 = mad(_2590, _2514, mad(_2588, _2513, (_2586 * _2512)));
    _2603 = _nearFarProj.x;
    _2607 = select((((_2599 * _2571) + _2596) < _2603), ((_2603 - _2596) / _2599), _2571);
    _2609 = _viewProjRelative[0].x;
    _2610 = _viewProjRelative[1].x;
    _2611 = _viewProjRelative[2].x;
    _2612 = _viewProjRelative[3].x;
    _2614 = _viewProjRelative[0].y;
    _2615 = _viewProjRelative[1].y;
    _2616 = _viewProjRelative[2].y;
    _2617 = _viewProjRelative[3].y;
    _2619 = _viewProjRelative[0].z;
    _2620 = _viewProjRelative[1].z;
    _2621 = _viewProjRelative[2].z;
    _2622 = _viewProjRelative[3].z;
    _2624 = _viewProjRelative[0].w;
    _2625 = _viewProjRelative[1].w;
    _2626 = _viewProjRelative[2].w;
    _2627 = _viewProjRelative[3].w;
    _2639 = mad(_2621, _153, mad(_2616, _152, (_2611 * _151))) + _2626;
    _2643 = mad(_2622, _153, mad(_2617, _152, (_2612 * _151))) + _2627;
    _2647 = (_2607 * _2512) + _151;
    _2648 = (_2607 * _2513) + _152;
    _2649 = (_2607 * _2514) + _153;
    _2665 = mad(_2622, _2649, mad(_2617, _2648, (_2612 * _2647))) + _2627;
    _2666 = (mad(_2619, _153, mad(_2614, _152, (_2609 * _151))) + _2624) / _2643;
    _2667 = (mad(_2620, _153, mad(_2615, _152, (_2610 * _151))) + _2625) / _2643;
    _2668 = _2639 / _2643;
    _2672 = ((mad(_2619, _2649, mad(_2614, _2648, (_2609 * _2647))) + _2624) / _2665) - _2666;
    _2673 = ((mad(_2620, _2649, mad(_2615, _2648, (_2610 * _2647))) + _2625) / _2665) - _2667;
    _2685 = max(0.0625f, (1.0f / min(1.0f, (max(((_2562 * 0.25f) * abs(_2672)), ((_2563 * 0.25f) * abs(_2673))) * 0.0625f))));
    _2686 = _2685 * (((mad(_2621, _2649, mad(_2616, _2648, (_2611 * _2647))) + _2626) / _2665) - _2668);
    _2692 = _proj[2].z;
    _2693 = _proj[3].z;
    _2703 = ((saturate(_156 * 0.01f) + 8.0f) * 0.0625f) * max(abs(_2686), (_2668 - ((mad(_2692, _156, 0.0f) + _2639) / (mad(_2693, _156, 0.0f) + _2643))));
    _2705 = (_2672 * 0.03125f) * _2685;
    _2707 = (_2673 * -0.03125f) * _2685;
    _2708 = _2686 * 0.0625f;
    _2715 = max(_2584, (1.0f / max((abs(_2705) * _2564), (abs(_2707) * _2565))));
    _2722 = 1.0f / _2562;
    _2724 = (((_2666 * 0.5f) + 0.5f) + (_2715 * _2705));
    _2725 = ((0.5f - (_2667 * 0.5f)) + (_2715 * _2707));
    _2726 = ((_2715 * _2708) + _2668);
    _2727 = _2584;
    _2728 = 0.0f;
    _2729 = 0;
    _2730 = 0.0f;
    _2731 = 0.0f;
    int __loop_exit_2723 = -1;
    while(true) {
      // [sem: _3__36__0__0__g_depthStencil_load]
      _2740 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2724, _2722), (1.0f - _2722)) * _2564)), ((int)(_2725 * _2565)), 0));
      _2742 = (uint)((uint)(_2740.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      _2745 = ((float)((uint)((uint)(_2740.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      _2746 = _2742 & 127;
      _2748 = _nearFarProj.x;
      _2750 = _2748 / max(1e-07f, _2745);
      _2751 = _2726 - _2745;
      _2756 = (_2746 == 5);
      _2757 = select(_2756, 0.2f, min((((_2750 * _2750) * 0.001f) + 0.5f), _2607));
      _2760 = _2750 - (_2748 / max(1e-07f, _2726));
      bool __defer_2723_2870 = false;
      bool __defer_2723_2825 = false;
      bool __defer_2723_2807 = false;
      bool __defer_2723_2799 = false;
      bool __defer_2723_2796 = false;
      bool __defer_2723_2772 = false;
      if ((uint)_2746 > (uint)50) {
        if ((uint)_2746 < (uint)67) {
          _2797 = 0.2f;
          __defer_2723_2796 = true;
        } else {
          __defer_2723_2772 = true;
        }
      } else {
        if (_2746 == 19) {
          __defer_2723_2807 = true;
        } else {
          if (or((_2746 == 18), or((_2746 == 40), (_2746 == 20)))) {
            _2797 = _2757;
            __defer_2723_2796 = true;
          } else {
            __defer_2723_2772 = true;
          }
        }
      }
      if (__defer_2723_2772) {
        if (or(((_2742 & 126) == 66), or(_2756, or((_2746 == 107), or((_2746 == 26), or(((uint)((int)(_2746) + (int)(-27)) < (uint)2), or(((_2742 & 125) == 105), (_2746 == 106)))))))) {
          _2797 = _2757;
          __defer_2723_2796 = true;
        } else {
          if (_2746 == 7) {
            _2826 = _2757;
            __defer_2723_2825 = true;
          } else {
            _2800 = or((_2746 == 33), and((_2746 == 6), (_2750 < 16.0f)));
            _2801 = _2757;
            __defer_2723_2799 = true;
          }
        }
      }
      if (__defer_2723_2796) {
        if (_2746 == 20) {
          __defer_2723_2807 = true;
        } else {
          _2800 = true;
          _2801 = _2797;
          __defer_2723_2799 = true;
        }
      }
      if (__defer_2723_2799) {
        if (or((_2746 == 40), or((_2746 == 12), (_2746 == 107)))) {
          __defer_2723_2807 = true;
        } else {
          if (_2746 == 66) {
            if (_2760 < 0.0f) {
              _2822 = (_2760 > min(max((_2727 * -0.003f), -0.3f), -0.05f));
            } else {
              _2822 = false;
            }
            _2871 = _2728;
            _2872 = ((int)(uint)(_2822));
            __defer_2723_2870 = true;
          } else {
            if (_2800) {
              _2826 = _2801;
              __defer_2723_2825 = true;
            } else {
              if (!and(((uint)(_2742 & 24) > (uint)23), (_2746 != 29))) {
                bool __branch_chain_2839;
                if (!(abs(_2751 + _2703) < _2703)) {
                  _2848 = 0;
                  __branch_chain_2839 = true;
                } else {
                  _2845 = (_2760 > (-0.0f - _2801));
                  _2846 = (int)(uint)(_2845);
                  if (!_2845) {
                    _2848 = _2846;
                    __branch_chain_2839 = true;
                  } else {
                    _2866 = _2728;
                    _2867 = _2846;
                    __branch_chain_2839 = false;
                  }
                }
                if (__branch_chain_2839) {
                  if (and((_2728 == 0.0f), (_2751 < 0.0f))) {
                    _2866 = (-0.0f - _2760);
                    _2867 = _2848;
                  } else {
                    if (_2728 > 0.0f) {
                      _2858 = _2607 * 0.09375f;
                      if (or((_2728 < _2858), (_2751 > 0.0f))) {
                        _2866 = 0.0f;
                        _2867 = ((int)(uint)((int)((_2728 - _2858) < 0.0f)));
                      } else {
                        _2866 = _2728;
                        _2867 = _2848;
                      }
                    } else {
                      _2866 = _2728;
                      _2867 = _2848;
                    }
                  }
                }
                _2871 = _2866;
                _2872 = ((int)(uint)((int)(_2867 != 0)));
                __defer_2723_2870 = true;
              } else {
                _2937 = _2728;
                _2938 = _2730;  // [sem: expr_sat]
              }
            }
          }
        }
      }
      if (__defer_2723_2807) {
        _2871 = _2728;
        _2872 = ((int)(uint)((int)(and((_2760 < 0.0f), (_2760 > -0.05f)))));
        __defer_2723_2870 = true;
      }
      if (__defer_2723_2825) {
        _2871 = _2728;
        _2872 = ((int)(uint)((int)(and((_2760 > (-0.0f - _2826)), (abs(_2751 + _2703) < _2703)))));
        __defer_2723_2870 = true;
      }
      if (__defer_2723_2870) {
        if (!(_2872 == 0)) {
          if (!(_2746 == 16)) {
            if ((uint)_2746 > (uint)11) {
              if (!((uint)_2746 < (uint)16)) {
                if (!(_2746 == 17)) {
                  if (!or((_2746 == 18), or((_2746 == 107), ((uint)((int)(_2746) + (int)(-19)) < (uint)2)))) {
                    if (!(_2746 == 66)) {
                      if (!(_2746 == 40)) {
                        _2898 = 0.0f;
                        _2899 = 1.0f;
                      } else {
                        _2898 = 0.15f;
                        _2899 = 10.0f;
                      }
                    } else {
                      _2898 = 0.1f;
                      _2899 = 1000.0f;
                    }
                  } else {
                    _2898 = 0.15f;
                    _2899 = 10.0f;
                  }
                } else {
                  _2898 = 0.7f;
                  _2899 = 10.0f;
                }
              } else {
                _2898 = 0.9f;
                _2899 = 10.0f;
              }
            } else {
              if (!(_2746 == 11)) {
                _2898 = 0.0f;
                _2899 = 1.0f;
              } else {
                _2898 = 0.1f;
                _2899 = 10.0f;
              }
            }
          } else {
            _2898 = 0.5f;
            _2899 = 10.0f;
          }
          _2901 = _terrainNormalParams.z;
          if (!(_2901 > 0.0f)) {
            _2907 = saturate(_2898 * 8.0f);  // [sem: expr_sat]
          } else {
            _2907 = _2898;  // [sem: expr_sat]
          }
          if ((uint)_2746 > (uint)17) {
            if (or((_2746 == 40), or(((uint)_2746 < (uint)20), (_2746 == 107)))) {
              _2921 = max(0.01f, (1.0f / ((_2750 * 0.1f) + 1.0f)));
            } else {
              _2921 = 1.0f;
            }
          } else {
            _2921 = 1.0f;
          }
          _2937 = _2871;
          // [sem: expr_sat]
          _2938 = saturate((saturate(1.0f - exp2(log2(_2907) * max(_2921, (((_2607 * 0.125f) * _2899) / ((_2750 * 0.2f) + 1.0f))))) * (1.0f - _2730)) + _2730);
        } else {
          _2937 = _2871;
          _2938 = _2730;  // [sem: expr_sat]
        }
      }
      if (and((_2746 != 0), (_2938 > 0.95f))) {
        __loop_exit_2723 = 0;
        break;
      } else {
        _2952 = ((uint)_2729 < (uint)15);
        _2957 = select(_2952, (_2724 + _2705), _2724);
        _2958 = select(_2952, (_2725 + _2707), _2725);
        _2959 = select(_2952, (_2726 + _2708), _2726);
        _2960 = select(_2952, (_2727 + 1.0f), _2727);
        _2961 = select(_2952, _2745, _2731);
        _2962 = (int)(_2729) + (int)(1);
        if ((uint)_2962 < (uint)16) {
          _2724 = _2957;
          _2725 = _2958;
          _2726 = _2959;
          _2727 = _2960;
          _2728 = _2937;
          _2729 = _2962;
          _2730 = _2938;
          _2731 = _2961;
          continue;
        } else {
          _2974 = 0.0f;
          _2975 = 0.0f;
          _2976 = -1.0f;
          _2977 = 0.0f;
          _2978 = 0;
        }
      }
      __loop_exit_2723 = 1;
      break;
      break;
    }
    if (__loop_exit_2723 == 0) {
      if (!(_2729 == 0)) {
        _2965 = (saturate((_2731 - _2745) / (_2731 - _2726)) - min(_2727, 1.0f));
      } else {
        _2965 = 0.0f;
      }
      _2974 = ((_2965 * _2705) + _2724);
      _2975 = ((_2965 * _2707) + _2725);
      _2976 = ((_2965 * _2708) + _2726);
      _2977 = _2745;
      _2978 = _2742;
    }
    bool __branch_chain_2973;
    if (!(_2976 > 0.0f)) {
      _3036 = 0.0f;
      __branch_chain_2973 = true;
    } else {
      _2983 = (_2974 * 2.0f) + -1.0f;
      _2984 = 1.0f - (_2975 * 2.0f);
      _2986 = _invViewProjRelative[0].x;
      _2987 = _invViewProjRelative[1].x;
      _2988 = _invViewProjRelative[2].x;
      _2989 = _invViewProjRelative[3].x;
      _2991 = _invViewProjRelative[0].y;
      _2992 = _invViewProjRelative[1].y;
      _2993 = _invViewProjRelative[2].y;
      _2994 = _invViewProjRelative[3].y;
      _2996 = _invViewProjRelative[0].z;
      _2997 = _invViewProjRelative[1].z;
      _2998 = _invViewProjRelative[2].z;
      _2999 = _invViewProjRelative[3].z;
      _3001 = _invViewProjRelative[0].w;
      _3002 = _invViewProjRelative[1].w;
      _3003 = _invViewProjRelative[2].w;
      _3004 = _invViewProjRelative[3].w;
      _3020 = mad(_2999, _2976, mad(_2994, _2984, (_2989 * _2983))) + _3004;
      _3024 = ((mad(_2996, _2976, mad(_2991, _2984, (_2986 * _2983))) + _3001) / _3020) - _151;
      _3025 = ((mad(_2997, _2976, mad(_2992, _2984, (_2987 * _2983))) + _3002) / _3020) - _152;
      _3026 = ((mad(_2998, _2976, mad(_2993, _2984, (_2988 * _2983))) + _3003) / _3020) - _153;
      _3033 = max(1e-06f, sqrt(((_3025 * _3025) + (_3024 * _3024)) + (_3026 * _3026)));
      if (_3033 == 0.0f) {
        _3036 = _3033;
        __branch_chain_2973 = true;
      } else {
        _3512 = _3033;
        _3513 = 0.0f;
        _3514 = 0.0f;
        _3515 = 0.0f;
        _3516 = 0.0f;
        _3517 = 0.0f;
        _3518 = 0.0f;
        _3519 = 0.0f;
        __branch_chain_2973 = false;
      }
    }
    if (__branch_chain_2973) {
      if ((uint)_436 < (uint)4) {
        _3052 = 0;
        _3053 = 0.0f;
        _3054 = 0.0f;
        _3055 = 0.0f;
        _3056 = 0.0f;
        _3057 = 0.0f;
        _3058 = 0.0f;
        _3059 = 0.0f;
        while(true) {
          _3064 = 0;
          _3065 = _3053;
          _3066 = _3054;
          _3067 = _3055;
          _3068 = _3056;
          _3069 = _3057;
          _3070 = _3058;
          _3071 = _3059;
          while(true) {
            _3076 = 0;
            _3077 = _3065;
            _3078 = _3066;
            _3079 = _3067;
            _3080 = _3068;
            _3081 = _3069;
            _3082 = _3070;
            _3083 = _3071;
            while(true) {
              if ((uint)_436 < (uint)8) {
                _3096 = _436;
                int __loop_exit_3095 = -1;
                while(true) {
                  _3098 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_3096)) + (uint)(20)))];
                  _3099 = _3098.x;
                  _3100 = _3098.y;
                  _3101 = _3098.z;
                  _3102 = _3098.w;
                  _3116 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
                  _3117 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
                  _3118 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
                  _3135 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_3096)) + (uint)(36)))];
                  _3136 = _3135.x;
                  _3137 = _3135.y;
                  _3138 = _3135.z;
                  _3145 = (int)(floor((((((_443 + _151) - (_456 * _97)) + ((((float)((int)(_3076))) + -0.5f) * _376)) + _3116) * _3102) + _3136));
                  _3146 = (int)(floor((((((_449 + _152) - (_456 * _98)) + ((((float)((int)(_3064))) + -0.5f) * _376)) + _3117) * _3102) + _3137));
                  _3147 = (int)(floor((((((_455 + _153) - (_456 * _99)) + ((((float)((int)(_3052))) + -0.5f) * _376)) + _3118) * _3102) + _3138));
                  if (and(and(and(((int)_3145 >= (int)((int)(_3099 + -63.0f))), ((int)_3145 < (int)((int)(_3099 + 63.0f)))), and(((int)_3146 >= (int)((int)(_3100 + -31.0f))), ((int)_3146 < (int)((int)(_3100 + 31.0f))))), and(((int)_3147 >= (int)((int)(_3101 + -63.0f))), ((int)_3147 < (int)((int)(_3101 + 63.0f)))))) {
                    __loop_exit_3095 = 0;
                    break;
                  } else {
                    _3160 = (int)(_3096) + (int)(1);
                    if ((uint)_3160 < (uint)8) {
                      _3096 = _3160;
                      continue;
                    } else {
                      _3171 = -10000;
                      _3172 = -10000;
                      _3173 = -10000;
                      _3174 = -10000;
                    }
                  }
                  break;
                }
                if (__loop_exit_3095 == 0) {
                  _3171 = (((uint)((uint)(_3145)) >> 1) & 63);
                  _3172 = (((uint)((uint)(_3146)) >> 1) & 31);
                  _3173 = (((uint)((uint)(_3147)) >> 1) & 63);
                  _3174 = _3096;
                }
              } else {
                _3171 = -10000;
                _3172 = -10000;
                _3173 = -10000;
                _3174 = -10000;
              }
              if (!((uint)_3174 > (uint)7)) {
                _3181 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                _3182 = _3181 * ((float)((int)((int)((uint)(1) << (_3174 & 31)))));
                _3184 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_3174)) + (uint)(20)))];
                _3185 = _3184.x;
                _3186 = _3184.y;
                _3187 = _3184.z;
                _3216 = (((_3185 + -63.0f) + ((float)((int)(((int)((uint)((uint)((int)((int)(_3171) << 1) + (int)(64))) - (uint)((uint)((int)(_3185))))) & 127)))) * _3182);
                _3217 = (((_3186 + -31.0f) + ((float)((int)(((int)((uint)((uint)((int)((int)(_3172) << 1) + (int)(32))) - (uint)((uint)((int)(_3186))))) & 63)))) * _3182);
                _3218 = (((_3187 + -63.0f) + ((float)((int)(((int)((uint)((uint)((int)((int)(_3173) << 1) + (int)(64))) - (uint)((uint)((int)(_3187))))) & 127)))) * _3182);
              } else {
                _3216 = 0.0f;
                _3217 = 0.0f;
                _3218 = 0.0f;
              }
              _3220 = _viewPos.x;
              _3221 = _viewPos.y;
              _3222 = _viewPos.z;
              _3223 = _3216 - _3220;
              _3224 = _3217 - _3221;
              _3225 = _3218 - _3222;
              _3226 = _3223 - _151;
              _3227 = _3224 - _152;
              _3228 = _3225 - _153;
              _3230 = rsqrt(dot(float3(_3226, _3227, _3228), float3(_3226, _3227, _3228)));  // [sem: invLength]
              _3231 = _3226 * _3230;
              _3232 = _3227 * _3230;
              _3233 = _3228 * _3230;
              _3236 = (uint)((uint)((int)((int)((uint)((uint)(_3174)) * (uint)(66))) | (int)(1))) + (uint)((uint)(_3173));
              _3237 = -0.0f - _3231;
              _3238 = -0.0f - _3232;
              _3239 = -0.0f - _3233;
              _3244 = (abs(_3238) + abs(_3237)) + abs(_3239);
              _3245 = _3237 / _3244;
              _3247 = _3239 / _3244;
              if (!((_3238 / _3244) >= 0.0f)) {
                _3261 = ((1.0f - abs(_3247)) * select((_3245 >= 0.0f), 1.0f, -1.0f));
                _3262 = ((1.0f - abs(_3245)) * select((_3247 >= 0.0f), 1.0f, -1.0f));
              } else {
                _3261 = _3245;
                _3262 = _3247;
              }
              _3271 = (float)((int)(_3171));
              _3272 = (float)((int)(_3172));
              _3279 = (((float)((int)(_3236))) + 0.5f) * 0.003787879f;
              // [sem: _3__36__0__1__g_indirectCacheVisibilityVoxels_sampleLod]
              _3282 = __3__36__0__1__g_indirectCacheVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float3(((min(max(((_3261 * 0.5f) + 0.5f), 0.0625f), 0.9375f) + _3271) * 0.015625f), ((min(max(((_3262 * 0.5f) + 0.5f), 0.0625f), 0.9375f) + _3272) * 0.03125f), _3279), 0.0f);
              __3__38__0__1__g_indirectCacheUpdateMaskVoxelClipmapsUAV[int3(((int)(_3171) >> 1), ((int)(_3172) >> 1), ((int)((uint)((uint)((int)(_3173) >> 1)) + (uint)((uint)((uint)(_436)) << 5))))] = -1;
              if (!(_3282.x == 0.0f)) {
                if (!(dot(float3(_97, _98, _99), float3(_3231, _3232, _3233)) < 0.0f)) {
                  _3324 = sqrt(((_3226 * _3226) + (_3227 * _3227)) + (_3228 * _3228));
                  _3330 = _3324 * 0.25f;
                  _3334 = _151;
                  _3335 = _152;
                  _3336 = _153;
                  _3337 = 1.0f;
                  _3338 = 0;
                  int __loop_exit_3333 = -1;
                  while(true) {
                    _3342 = _3334 + (_3330 * _3231);
                    _3343 = _3335 + (_3330 * _3232);
                    _3344 = _3336 + (_3330 * _3233);
                    _3346 = _viewProjRelative[0].x;
                    _3347 = _viewProjRelative[1].x;
                    _3348 = _viewProjRelative[3].x;
                    _3350 = _viewProjRelative[0].y;
                    _3351 = _viewProjRelative[1].y;
                    _3352 = _viewProjRelative[3].y;
                    _3354 = _viewProjRelative[0].z;
                    _3355 = _viewProjRelative[1].z;
                    _3356 = _viewProjRelative[3].z;
                    _3358 = _viewProjRelative[0].w;
                    _3359 = _viewProjRelative[1].w;
                    _3360 = _viewProjRelative[3].w;
                    _3372 = mad(_3356, _3344, mad(_3352, _3343, (_3348 * _3342))) + _3360;
                    _3373 = (mad(_3354, _3344, mad(_3350, _3343, (_3346 * _3342))) + _3358) / _3372;
                    _3374 = (mad(_3355, _3344, mad(_3351, _3343, (_3347 * _3342))) + _3359) / _3372;
                    _3378 = _bufferSizeAndInvSize.x;
                    _3379 = _bufferSizeAndInvSize.y;
                    _3394 = _nearFarProj.x;
                    _3396 = _3394 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencil.Load(int3(((int)(_3378 * ((_3373 * 0.25f) + 0.25f))), ((int)((_3379 * 0.5f) * (0.5f - (_3374 * 0.5f)))), 0)))).x) & 16777215)))) * 5.960465e-08f));
                    bool __defer_3333_3418 = false;
                    bool __defer_3333_3407 = false;
                    if ((_3396 + 0.01f) < _3372) {
                      __defer_3333_3407 = true;
                    } else {
                      bool __branch_chain_3399;
                      if (!or(or((_3373 < -1.0f), (_3373 > 1.0f)), or((_3374 < -1.0f), (_3374 > 1.0f)))) {
                        _3419 = _3337;
                        __branch_chain_3399 = true;
                      } else {
                        if (!and(and(and((_3373 > -1.0f), (_3373 < 1.0f)), and((_3374 > -1.0f), (_3374 < 1.0f))), (_3396 > (_3372 - max(0.5f, (_156 * 0.2f)))))) {
                          _3419 = 0.0f;
                          __branch_chain_3399 = true;
                        } else {
                          __branch_chain_3399 = false;
                        }
                      }
                      if (__branch_chain_3399) {
                        __defer_3333_3418 = true;
                      } else {
                        _3428 = 0.0f;  // [sem: expr_sat]
                      }
                    }
                    if (__defer_3333_3407) {
                      if (and(and(and((_3373 > -1.0f), (_3373 < 1.0f)), and((_3374 > -1.0f), (_3374 < 1.0f))), (_3396 > (_3372 - max(0.5f, (_156 * 0.2f)))))) {
                        _3428 = 0.0f;  // [sem: expr_sat]
                      } else {
                        _3419 = 0.0f;
                        __defer_3333_3418 = true;
                      }
                    }
                    if (__defer_3333_3418) {
                      _3420 = (int)(_3338) + (int)(1);
                      if (((float)((uint)((uint)(_3420)))) < 4.0f) {
                        _3334 = _3342;
                        _3335 = _3343;
                        _3336 = _3344;
                        _3337 = _3419;
                        _3338 = _3420;
                        continue;
                      } else {
                        __loop_exit_3333 = 0;
                        break;
                      }
                    }
                    __loop_exit_3333 = 1;
                    break;
                    break;
                  }
                  if (__loop_exit_3333 == 0) {
                    if (_3419 > 0.0f) {
                      _3428 = 1.0f;  // [sem: expr_sat]
                    } else {
                      _3428 = saturate(((_3282.x + (_376 * 0.25f)) - _3324) / _376);  // [sem: expr_sat]
                    }
                  }
                  // [sem: expr_sat]
                  _3432 = saturate((((1.0f / ((abs((abs(_152 - _3224) / _376) + -0.5f) * 7.0f) + 1.0f)) * (1.0f / ((abs((abs(_151 - _3223) / _376) + -0.5f) * 7.0f) + 1.0f))) * (1.0f / ((abs((abs(_153 - _3225) / _376) + -0.5f) * 7.0f) + 1.0f))) * _3428);
                  if (!(_3432 == 0.0f)) {
                    if (!((((float4)(__3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.Load(int4(_3171, _3172, _3236, 0)))).w) < 0.75f)) {
                      _3442 = (_3271 + min(max(((_2538 * 0.5f) + 0.5f), 0.0625f), 0.9375f)) * 0.015625f;
                      _3443 = (_3272 + min(max(((_2539 * 0.5f) + 0.5f), 0.0625f), 0.9375f)) * 0.03125f;
                      // [sem: _3__36__0__1__g_indirectCacheVisibilityVoxels_sampleLod]
                      _3446 = __3__36__0__1__g_indirectCacheVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float3(_3442, _3443, _3279), 0.0f);
                      // [sem: _3__36__0__1__g_indirectCacheRadianceVoxels_sampleLod]
                      _3449 = __3__36__0__1__g_indirectCacheRadianceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float3(_3442, _3443, _3279), 0.0f);
                      if (!(_3446.x < 1e-05f)) {
                        _3455 = _3446.x * _2512;
                        _3456 = _3446.x * _2513;
                        _3457 = _3446.x * _2514;
                        _3458 = _3455 + _3223;
                        _3459 = _3456 + _3224;
                        _3460 = _3457 + _3225;
                        _3461 = _3458 - _151;
                        _3462 = _3459 - _152;
                        _3463 = _3460 - _153;
                        _3465 = rsqrt(dot(float3(_3461, _3462, _3463), float3(_3461, _3462, _3463)));  // [sem: invLength]
                        _3466 = _3465 * _3461;
                        _3467 = _3465 * _3462;
                        _3468 = _3465 * _3463;
                        _3474 = rsqrt(dot(float3(_3455, _3456, _3457), float3(_3455, _3456, _3457)));  // [sem: invLength]
                        _3482 = saturate((dot(float3(_3466, _3467, _3468), float3((_3474 * _3455), (_3474 * _3456), (_3474 * _3457))) * 0.5f) + 0.5f) * _3432;
                        if (!((((dot(float3(_3449.x, _3449.y, _3449.z), float3(0.212671f, 0.71516f, 0.072169f)) * 0.31830987f) * max(0.1f, saturate(dot(float3(_97, _98, _99), float3(_3466, _3467, _3468))))) * _3482) == 0.0f)) {
                          _3502 = (_3482 + _3077);
                          _3503 = ((_3482 * _3458) + _3078);
                          _3504 = ((_3482 * _3459) + _3079);
                          _3505 = ((_3482 * _3460) + _3080);
                          _3506 = ((_3482 * _3449.x) + _3081);
                          _3507 = ((_3482 * _3449.y) + _3082);
                          _3508 = ((_3482 * _3449.z) + _3083);
                        } else {
                          _3502 = _3077;
                          _3503 = _3078;
                          _3504 = _3079;
                          _3505 = _3080;
                          _3506 = _3081;
                          _3507 = _3082;
                          _3508 = _3083;
                        }
                      } else {
                        _3502 = _3077;
                        _3503 = _3078;
                        _3504 = _3079;
                        _3505 = _3080;
                        _3506 = _3081;
                        _3507 = _3082;
                        _3508 = _3083;
                      }
                    } else {
                      _3502 = _3077;
                      _3503 = _3078;
                      _3504 = _3079;
                      _3505 = _3080;
                      _3506 = _3081;
                      _3507 = _3082;
                      _3508 = _3083;
                    }
                  } else {
                    _3502 = _3077;
                    _3503 = _3078;
                    _3504 = _3079;
                    _3505 = _3080;
                    _3506 = _3081;
                    _3507 = _3082;
                    _3508 = _3083;
                  }
                } else {
                  _3502 = _3077;
                  _3503 = _3078;
                  _3504 = _3079;
                  _3505 = _3080;
                  _3506 = _3081;
                  _3507 = _3082;
                  _3508 = _3083;
                }
              } else {
                _3502 = _3077;
                _3503 = _3078;
                _3504 = _3079;
                _3505 = _3080;
                _3506 = _3081;
                _3507 = _3082;
                _3508 = _3083;
              }
              _3509 = (int)(_3076) + (int)(1);
              if (!(_3509 == 2)) {
                _3076 = _3509;
                _3077 = _3502;
                _3078 = _3503;
                _3079 = _3504;
                _3080 = _3505;
                _3081 = _3506;
                _3082 = _3507;
                _3083 = _3508;
                continue;
              }
              break;
              break;
            }
            _3073 = (int)(_3064) + (int)(1);
            if (!(_3073 == 2)) {
              _3064 = _3073;
              _3065 = _3502;
              _3066 = _3503;
              _3067 = _3504;
              _3068 = _3505;
              _3069 = _3506;
              _3070 = _3507;
              _3071 = _3508;
              continue;
            }
            break;
            break;
          }
          _3061 = (int)(_3052) + (int)(1);
          if (!(_3061 == 2)) {
            _3052 = _3061;
            _3053 = _3502;
            _3054 = _3503;
            _3055 = _3504;
            _3056 = _3505;
            _3057 = _3506;
            _3058 = _3507;
            _3059 = _3508;
            continue;
          }
          break;
          break;
        }
        _3041 = 1.0f / max(0.001f, _3502);
        _3046 = _renderParams.z;
        _3047 = _3046 * _3041;
        _3512 = _3036;
        _3513 = (_3047 * _3506);
        _3514 = (_3047 * _3507);
        _3515 = (_3047 * _3508);
        _3516 = _3502;
        _3517 = (_3041 * _3503);
        _3518 = (_3041 * _3504);
        _3519 = (_3041 * _3505);
      } else {
        _3512 = _3036;
        _3513 = 0.0f;
        _3514 = 0.0f;
        _3515 = 0.0f;
        _3516 = 0.0f;
        _3517 = 0.0f;
        _3518 = 0.0f;
        _3519 = 0.0f;
      }
    }
    if (and((_3512 <= 0.0f), (_3516 > 0.0f))) {
      _3524 = _3517 - _151;
      _3525 = _3518 - _152;
      _3526 = _3519 - _153;
      _3528 = rsqrt(dot(float3(_3524, _3525, _3526), float3(_3524, _3525, _3526)));  // [sem: invLength]
      _3540 = (_3528 * _3524);
      _3541 = (_3528 * _3525);
      _3542 = (_3528 * _3526);
      _3543 = max(0.001f, sqrt(((_3525 * _3525) + (_3524 * _3524)) + (_3526 * _3526)));
    } else {
      _3540 = _2512;
      _3541 = _2513;
      _3542 = _2514;
      _3543 = _3512;
    }
    [branch]
    if (_3512 > 0.0f) {
      bool __branch_chain_3545;
      if (!((uint)_2978 > (uint)50)) {
        _3551 = 0;
        __branch_chain_3545 = true;
      } else {
        _3548 = ((uint)_2978 < (uint)68);
        _3549 = (int)(uint)(_3548);
        if (!_3548) {
          _3551 = _3549;
          __branch_chain_3545 = true;
        } else {
          _3626 = _3549;
          __branch_chain_3545 = false;
        }
      }
      if (__branch_chain_3545) {
        if (!((_2978 & 128) == 0)) {
          _3555 = _2974 / _2977;
          _3556 = _2975 / _2977;
          _3557 = _2976 / _2977;
          _3560 = (_3555 * 0.5f) + 0.5f;
          _3561 = 0.5f - (_3556 * 0.5f);
          if (and(and((_3560 >= 0.0f), (_3560 <= 1.0f)), and((_3561 >= 0.0f), (_3561 <= 1.0f)))) {
            _3571 = _bufferSizeAndInvSize.x;
            _3572 = _bufferSizeAndInvSize.y;
            // [sem: _3__36__0__0__g_velocity_load]
            _3580 = __3__36__0__0__g_velocity.Load(int3(((int)((uint)((_3571 * _3560) + 0.5f))), ((int)((uint)((_3572 * _3561) + 0.5f))), 0));
            _3586 = _projToPrevProj[0].x;
            _3587 = _projToPrevProj[1].x;
            _3588 = _projToPrevProj[3].x;
            _3590 = _projToPrevProj[0].y;
            _3591 = _projToPrevProj[1].y;
            _3592 = _projToPrevProj[3].y;
            _3594 = _projToPrevProj[0].z;
            _3595 = _projToPrevProj[1].z;
            _3596 = _projToPrevProj[3].z;
            _3598 = _projToPrevProj[0].w;
            _3599 = _projToPrevProj[1].w;
            _3600 = _projToPrevProj[3].w;
            _3612 = mad(_3596, _3557, mad(_3592, _3556, (_3588 * _3555))) + _3600;
            _3617 = (_3580.x * 2.0f) - (((mad(_3594, _3557, mad(_3590, _3556, (_3586 * _3555))) + _3598) / _3612) - _3555);
            _3618 = (_3580.y * 2.0f) - (((mad(_3595, _3557, mad(_3591, _3556, (_3587 * _3555))) + _3599) / _3612) - _3556);
            _3626 = ((int)(uint)((int)(sqrt((_3618 * _3618) + (_3617 * _3617)) > 0.01f)));
          } else {
            _3626 = _3551;
          }
        } else {
          _3626 = _3551;
        }
      }
      _3632 = 0.0f;
      _3633 = 0.0f;
      _3634 = 0.0f;
      _3635 = max(0.001f, select((_2978 == 10), -0.0f, (-0.0f - _3512)));
      _3636 = _3626;
    } else {
      _3632 = _3513;
      _3633 = _3514;
      _3634 = _3515;
      _3635 = _3543;
      _3636 = 0;
    }
    _3638 = _exposure4.x;
    _3642 = abs(_3635);
    __3__38__0__1__g_diffuseResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4((half)(half(_3638 * _3632)), (half)(half(_3638 * _3633)), (half)(half(_3638 * _3634)), (half)(half(select((_3636 != 0), (-0.0f - _3642), _3642))));
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_3540, _3541, _3542, _3635);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = (1.0f / max(0.01f, select(_497, _2515, 1.0f)));
  }
}
