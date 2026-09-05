// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "diffuse_brdf.hlsli"
#include "foliage_common.hlsli"
#include "purkinje_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t130, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t131, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t132, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t183, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t201, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t149, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t162, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t134, space36);

Texture2D<half4> __3__36__0__0__g_sceneDiffuse : register(t57, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t189, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t185, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t58, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t69, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t70, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t72, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t49, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t75, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t76, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t52, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t60, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

Texture2D<float> __3__36__0__0__g_caustic : register(t78, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t16, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t26, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t54, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u41, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u9, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u10, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u11, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u12, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u13, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u18, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b18, space35) {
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
  float2 _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b35, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b49, space35) {
  float _rain : packoffset(c000.x);
  float _windSpeed : packoffset(c000.y);
  float _puddleRate : packoffset(c000.z);
  float _humidity : packoffset(c000.w);
  float _puddleScale : packoffset(c001.x);
  float2 _windDir : packoffset(c001.y);
  float _snowAmount : packoffset(c001.w);
  float _snowDetail : packoffset(c002.x);
  float _iceRate : packoffset(c002.y);
  float _snowRate : packoffset(c002.z);
  uint _weatherCheckFlag : packoffset(c002.w);
  float2 _climateTextureOnePixelMeter : packoffset(c003.x);
  float2 _cloudScroll : packoffset(c003.z);
  int2 _climateTextureSize : packoffset(c004.x);
  float _heightScaleMin : packoffset(c004.z);
  float _heightScaleMax : packoffset(c004.w);
  float _temperatureSnowStart : packoffset(c005.x);
  float _temperatureSnowEnd : packoffset(c005.y);
  float _temperatureDeformableSnowStart : packoffset(c005.z);
  float _tempeartureDeformableSnowEnd : packoffset(c005.w);
  float _rainDropletAmount : packoffset(c006.x);
  float _rainDropletRate : packoffset(c006.y);
  float _puddleCloudAltitude : packoffset(c006.z);
  float _puddleCloudThickenss : packoffset(c006.w);
  float _windSpeedExceptAltitude : packoffset(c007.x);
  float3 _weatherPadding : packoffset(c007.y);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b31, space35) {
  float _sunLightIntensity : packoffset(c000.x);
  float _sunLightPreset : packoffset(c000.y);
  float _sunSizeAngle : packoffset(c000.z);
  float _sunSizeAngleCosine : packoffset(c000.w);
  float _sunDirY : packoffset(c001.x);
  float _moonLightIntensity : packoffset(c001.y);
  float _moonLightPreset : packoffset(c001.z);
  float _moonSizeAngle : packoffset(c001.w);
  float _moonSizeAngleCosine : packoffset(c002.x);
  float _moonDirY : packoffset(c002.y);
  float _earthAxisTilt : packoffset(c002.z);
  float _latitude : packoffset(c002.w);
  float _atmosphereSeaBaseline : packoffset(c003.x);
  float _atmosphereThickness : packoffset(c003.y);
  float _rayleighScaledHeight : packoffset(c003.z);
  uint _rayleighScatteringColor : packoffset(c003.w);
  float _mieScaledHeight : packoffset(c004.x);
  float _mieAerosolDensity : packoffset(c004.y);
  float _mieAerosolAbsorption : packoffset(c004.z);
  float _miePhaseConst : packoffset(c004.w);
  float _ozoneRatio : packoffset(c005.x);
  float _directionalLightLuminanceScale : packoffset(c005.y);
  float _distanceScale : packoffset(c005.z);
  float _heightFogDensity : packoffset(c005.w);
  float _heightFogBaseline : packoffset(c006.x);
  float _heightFogFalloff : packoffset(c006.y);
  float _heightFogScale : packoffset(c006.z);
  float _cloudBaseDensity : packoffset(c006.w);
  float _cloudBaseContrast : packoffset(c007.x);
  float _cloudBaseScale : packoffset(c007.y);
  float _cloudAlpha : packoffset(c007.z);
  float _cloudScrollMultiplier : packoffset(c007.w);
  float _cloudScatteringCoefficient : packoffset(c008.x);
  float _cloudPhaseConstFront : packoffset(c008.y);
  float _cloudPhaseConstBack : packoffset(c008.z);
  float _cloudAltitude : packoffset(c008.w);
  float _cloudThickness : packoffset(c009.x);
  float _cloudVisibleRange : packoffset(c009.y);
  float _cloudNear : packoffset(c009.z);
  float _cloudFadeRange : packoffset(c009.w);
  float _cloudDetailRatio : packoffset(c010.x);
  float _cloudDetailScale : packoffset(c010.y);
  float _cloudMultiRatio : packoffset(c010.z);
  float _cloudBeerPowderRatio : packoffset(c010.w);
  float _cloudCirrusAltitude : packoffset(c011.x);
  float _cloudCirrusDensity : packoffset(c011.y);
  float _cloudCirrusScale : packoffset(c011.z);
  float _cloudCirrusWeightR : packoffset(c011.w);
  float _cloudCirrusWeightG : packoffset(c012.x);
  float _cloudCirrusWeightB : packoffset(c012.y);
  float _cloudFlow : packoffset(c012.z);
  float _cloudSeed : packoffset(c012.w);
  float4 _volumeFogScatterColor : packoffset(c013.x);
  float4 _mieScatterColor : packoffset(c014.x);
};

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b32, space35) {
  float4 _precomputedAmbient0 : packoffset(c000.x);
  float4 _precomputedAmbient1 : packoffset(c001.x);
  float4 _precomputedAmbient2 : packoffset(c002.x);
  float4 _precomputedAmbient3 : packoffset(c003.x);
  float4 _precomputedAmbient4 : packoffset(c004.x);
  float4 _precomputedAmbient5 : packoffset(c005.x);
  float4 _precomputedAmbient6 : packoffset(c006.x);
  float4 _precomputedAmbient7 : packoffset(c007.x);
  float4 _precomputedAmbients[56] : packoffset(c008.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b34, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b27, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
};

cbuffer __3__1__0__0__WeatherShadingConstants : register(b1, space1) {
  int4 _paramWeather : packoffset(c000.x);
  float4 _paramShading : packoffset(c001.x);
  int2 _readBackBufferSize : packoffset(c002.x);
  float _readBackFieldSize : packoffset(c002.z);
  int _enableSandAO : packoffset(c002.w);
  float4 _blurSourceSize : packoffset(c003.x);
  float4 _blurTargetSize : packoffset(c004.x);
  float2 _paramGlobalSand : packoffset(c005.x);
};

cbuffer __3__1__0__0__RenderVoxelConstants : register(b0, space1) {
  float4 _renderParams : packoffset(c000.x);
  float4 _renderParams2 : packoffset(c001.x);
  float4 _cubemapViewPosRelative : packoffset(c002.x);
  float4 _lightingParams : packoffset(c003.x);
  float4 _tiledRadianceCacheParams : packoffset(c004.x);
  float _rtaoIntensity : packoffset(c005.x);
};

SamplerState __3__40__0__0__g_sampler : register(s1, space40);

SamplerState __3__40__0__0__g_samplerPoint : register(s4, space40);

SamplerState __0__4__0__0__g_staticBilinearWrapUWClampV : register(s1, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  // RenoDX: >>> [Patch: FoliageTransmissionState] [Version: 1.16.00]
  // Description: Declares per-invocation foliage transmission accumulators at main-function scope so the structurally consolidated lighting branch can write them and the later clean-decompile output join can consume them. They remain zero when the gated hook does not run.
  float _rndx_foliageTransR = 0.0f;
  float _rndx_foliageTransG = 0.0f;
  float _rndx_foliageTransB = 0.0f;
  // RenoDX: <<< [Patch: FoliageTransmissionState]
  int _63;
  int _64;
  int4 _72;
  int _82;
  int _86;
  uint _92;
  uint _94;
  float _97;
  float _98;
  float _102;
  float _103;
  float _105;
  uint2 _108;
  int _110;
  float _113;
  float _114;
  bool _119;
  float _120;
  float _121;
  bool _122;
  float _123;
  bool _124;
  float _125;
  bool _126;
  float _127;
  bool _128;
  half _269;
  half _270;
  half _271;
  half _272;
  half _273;
  float _331;
  float _332;
  float _333;
  bool _349;
  bool _370;
  half _378;
  float _431;
  float _442;
  float _443;
  float _451;
  float _452;
  half _453;
  half _454;
  half _455;
  half _456;
  half _457;
  bool _490;
  float _499;
  float _540;
  float _541;
  float _632;
  float _710;
  float _884;
  float _885;
  float _886;
  float _887;
  int _888;
  float _1053;
  int _1054;
  float _1111;
  float _1149;
  float _1234;
  float _1235;
  float _1236;
  float _1237;
  float _1242;
  float _1267;
  half _1293;
  bool _1306;
  half _1313;
  float _1339;
  float _1487;
  float _1504;
  float _1508;
  half _1533;
  half _1536;
  half _1537;
  float _1642;
  float _1643;
  float _1676;
  float _1694;
  float _1795;
  int _1796;
  int _1797;
  float _1798;
  float _1799;
  float _1800;
  float _1801;
  float _1951;
  float _1952;
  float _1953;
  float _1954;
  float _2018;
  float _2028;
  float _2029;
  float _2030;
  bool _2105;
  bool _2106;
  float _2144;
  float _2145;
  float _2146;
  float _2147;
  float _2213;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2254;
  float _2255;
  float _2256;
  float _2271;
  float _2272;
  float _2273;
  float _2274;
  float _2303;
  float _2304;
  float _2305;
  float _2306;
  float _2307;
  half _2314;
  half _2315;
  half _2316;
  half _2317;
  half _2318;
  float _2319;
  half _2355;
  half _2356;
  half _2357;
  float _2372;
  float _2373;
  float _2374;
  float _2394;
  float _2459;
  float _2556;
  float _2557;
  float _2558;
  bool _2621;
  bool _2630;
  bool _2633;
  bool _2634;
  int _2648;
  float _2691;
  float _2692;
  float _2693;
  bool _2772;
  float _2780;
  float _2791;
  float _2826;
  float _2833;
  float _2834;
  float _2835;
  float _2884;
  float _2885;
  float _2886;
  float _2895;
  float _2939;
  half _2991;
  half _2992;
  half _2993;
  float _3003;
  float _3132;
  float _3133;
  float _3134;
  bool _3160;
  float _3196;
  float _3197;
  float _3198;
  float _3213;
  float _3214;
  float _3215;
  float _3234;
  float _3235;
  float _3236;
  uint4 _137;
  float4 _143;
  half _152;
  half _156;
  half _161;
  half _170;
  half _174;
  uint _177;
  bool _178;
  bool _179;
  float _189;
  float _190;
  float _191;
  float _193;
  half _197;
  half _198;
  half _199;
  int _200;
  bool _201;
  half _214;
  half _215;
  float _220;
  float _221;
  float _225;
  float _227;
  float _234;
  float _235;
  float _236;
  float _238;
  float _241;
  float _242;
  float _243;
  float _244;
  float _251;
  float _252;
  float _253;
  half _275;
  half _276;
  half _277;
  half _278;
  half _282;
  half _283;
  half _284;
  half _300;
  half _301;
  half _302;
  bool _303;
  bool _304;
  bool _305;
  half4 _308;
  float _312;
  float _313;
  float _314;
  half4 _320;
  float4 _335;
  bool _339;
  float _356;
  float _357;
  float _358;
  half2 _360;
  float _380;
  float _382;
  float _418;
  float _419;
  float _420;
  float _421;
  float _423;
  bool _425;
  uint _433;
  half _444;
  bool _446;
  float _458;
  float _459;
  float _460;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _466;
  float _468;
  int _469;
  bool _470;
  float _527;
  float2 _534;
  float _545;
  float _548;
  float _549;
  float _557;
  float _563;
  float _564;
  int _567;
  int _568;
  float _569;
  float _570;
  float _575;
  float _576;
  int4 _579;
  int _602;
  float _640;
  float _641;
  float _642;
  float _643;
  float _647;
  float _664;
  float _665;
  float _668;
  bool _683;
  float _685;
  float _687;
  int _690;
  bool _691;
  float _718;
  float _723;
  float _724;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _732;
  float _745;
  float _746;
  float _747;
  float _748;
  bool _752;
  int _753;
  int _754;
  int _755;
  int _756;
  bool _778;
  int _780;
  bool _782;
  int _784;
  bool _786;
  int _788;
  bool _790;
  bool _803;
  bool _812;
  bool _834;
  int4 _890;
  float _909;
  float _910;
  float _911;
  float _913;
  float _918;
  float _933;
  float _934;
  float _935;
  float _937;
  float _942;
  float _957;
  float _958;
  float _959;
  float _961;
  float _966;
  float _981;
  float _982;
  float _983;
  float _985;
  float _990;
  bool _991;
  bool _993;
  float _995;
  float _1012;
  float _1013;
  float _1014;
  float _1015;
  float _1020;
  float _1022;
  float _1024;
  float _1026;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  int _1034;
  int _1035;
  int _1043;
  int _1045;
  float _1064;
  uint _1065;
  half4 _1067;
  uint _1072;
  half4 _1073;
  half4 _1078;
  half4 _1083;
  float _1088;
  float _1097;
  float _1102;
  float _1115;
  float _1116;
  float _1118;
  float4 _1121;
  float _1126;
  float _1128;
  float _1130;
  float _1131;
  float _1132;
  float _1133;
  float _1191;
  float _1208;
  float _1209;
  float _1210;
  float _1213;
  float _1229;
  float _1249;
  float _1250;
  float _1251;
  float _1258;
  float _1259;
  float _1260;
  float _1268;
  float _1274;
  float _1284;
  float _1285;
  float _1286;
  float _1288;
  float _1294;
  bool _1295;
  float _1315;
  float _1319;
  float _1320;
  float _1321;
  float _1327;
  float _1340;
  float _1343;
  float _1344;
  float _1345;
  float _1346;
  float _1351;
  float _1356;
  float _1358;
  float _1360;
  float _1384;
  float _1388;
  float _1392;
  float _1396;
  float _1426;
  float _1431;
  float _1432;
  float _1443;
  float _1447;
  float _1452;
  float _1478;
  float _1489;
  float _1495;
  bool _1496;
  float _1514;
  float _1518;
  half _1524;
  half _1530;
  float _1538;
  float _1539;
  float _1540;
  float _1553;
  float _1554;
  float _1555;
  float _1556;
  float _1596;
  float _1601;
  float _1602;
  float _1603;
  float _1604;
  float _1605;
  float _1613;
  float _1615;
  float _1630;
  bool _1632;
  float _1655;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1695;
  float _1706;
  float _1707;
  int _1710;
  int _1711;
  float _1712;
  float _1713;
  int4 _1723;
  int _1730;
  float _1759;
  float _1760;
  float _1761;
  float _1762;
  float _1778;
  float _1779;
  float _1780;
  float _1781;
  bool _1802;
  uint _1803;
  half4 _1805;
  float _1818;
  uint _1824;
  half4 _1825;
  float _1838;
  half4 _1848;
  float _1861;
  half4 _1871;
  float _1884;
  float _1906;
  float _1908;
  float _1910;
  float _1912;
  float _1913;
  float _1920;
  float _1923;
  float _1930;
  float _1955;
  float _1956;
  float _1957;
  float _1970;
  float _1980;
  float _1981;
  float _1982;
  float _1994;
  float _1999;
  bool _2000;
  int _2002;
  bool _2021;
  float _2022;
  float2 _2035;
  float _2046;
  float _2077;
  float4 _2086;
  bool _2116;
  float4 _2138;
  float _2154;
  float _2157;
  float _2170;
  float _2171;
  float _2172;
  float _2177;
  float _2182;
  float _2193;
  float _2211;
  float _2223;
  bool _2224;
  float _2227;
  float _2275;
  float _2276;
  float _2277;
  float _2282;
  float _2285;
  float _2292;
  float _2293;
  half4 _2321;
  uint _2327;
  float _2343;
  float _2344;
  float _2345;
  float _2347;
  bool _2360;
  float _2401;
  float _2403;
  float _2404;
  float _2410;
  float _2415;
  float _2421;
  float _2429;
  float _2436;
  float2 _2463;
  float _2485;
  float _2503;
  float _2504;
  float _2505;
  float _2521;
  float _2529;
  float _2541;
  float _2544;
  float _2550;
  float _2578;
  float _2580;
  float _2587;
  float _2588;
  float _2589;
  float _2590;
  float _2606;
  float _2607;
  float _2608;
  float _2611;
  float _2612;
  float _2613;
  bool _2624;
  float _2635;
  float _2636;
  float _2637;
  float _2653;
  float _2654;
  float _2655;
  float _2656;
  float _2667;
  float _2672;
  float _2673;
  float _2674;
  float _2676;
  float _2677;
  float _2678;
  float _2679;
  float _2694;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2699;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2705;
  float _2706;
  float _2708;
  float _2710;
  float _2713;
  float _2715;
  float _2716;
  float _2717;
  float _2718;
  float _2719;
  float _2720;
  float _2721;
  float _2724;
  float _2725;
  float _2726;
  float _2731;
  float _2732;
  float _2760;
  int _2761;
  bool _2781;
  float _2782;
  float _2783;
  float _2784;
  float _2797;
  float _2807;
  float _2808;
  float _2809;
  float _2810;
  bool _2811;
  bool _2814;
  float _2827;
  float _2838;
  float _2839;
  float _2841;
  float _2844;
  float _2845;
  float _2853;
  float _2854;
  float _2866;
  float _2870;
  float _2902;
  float _2903;
  float _2904;
  uint _2907;
  bool _2922;
  float _2957;
  float _2961;
  float _2962;
  float _2963;
  float _2966;
  half _2973;
  half _2974;
  half _2975;
  float _2994;
  float _2995;
  float _2996;
  float _3004;
  float _3010;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3022;
  float _3026;
  float _3027;
  float _3028;
  float _3030;
  float _3037;
  float _3038;
  float _3039;
  float _3056;
  float _3057;
  float _3058;
  float _3059;
  float _3070;
  half _3080;
  half _3081;
  half _3082;
  float _3087;
  float _3097;
  float _3098;
  float _3099;
  float _3103;
  float _3104;
  float _3105;
  float _3107;
  float _3108;
  float _3109;
  float _3110;
  float _3111;
  float _3112;
  float _3116;
  float _3117;
  float _3118;
  float _3122;
  float _3123;
  float _3124;
  float _3139;
  float _3199;
  float _3200;
  float _3201;
  float _3206;
  float _3207;
  float _3208;
  float _3224;
  float _3225;
  float _3229;
  int _50[4];
  _63 = (int)(SV_GroupID.x) & 15;
  _64 = (uint)((uint)(_63)) >> 2;
  _72 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _50[0] = _72.x;
  _50[1] = _72.y;
  _50[2] = _72.z;
  _50[3] = _72.w;
  _82 = _50[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _86 = select((((int)(SV_GroupID.x) & 16) == 0), _82, ((uint)((uint)(_82)) >> 16));
  _92 = (uint)((uint)((uint)((int)((int)(_63) - (int)((int)(_64) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_86)) << 5)) & 8160));
  _94 = (uint)((uint)((uint)((int)(_64) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_86)) >> 3) & 8160));
  _97 = ((float)((uint)((uint)(_92)))) + 0.5f;
  _98 = ((float)((uint)((uint)(_94)))) + 0.5f;
  _102 = _bufferSizeAndInvSize.z * _97;
  _103 = _98 * _bufferSizeAndInvSize.w;
  _105 = __3__36__0__0__g_depth.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_depth_load]
  _108 = __3__36__0__0__g_stencil.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _110 = _108.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _113 = max(1e-07f, _105.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _114 = _nearFarProj.x / _113;
  _119 = ((_105.x < 1e-07f) || (_105.x == 1.0f)) || (_110 == 10);
  _120 = (float)((bool)(_119));
  _121 = QuadReadLaneAt(_120, 0);
  _122 = !(_121 == 0.0f);
  _123 = QuadReadLaneAt(_120, 1);
  _124 = !(_123 == 0.0f);
  _125 = QuadReadLaneAt(_120, 2);
  _126 = !(_125 == 0.0f);
  _127 = QuadReadLaneAt(_120, 3);
  _128 = !(_127 == 0.0f);
  if (!(((_122 && _124) && _126) && _128)) {
    _137 = __3__36__0__0__g_baseColor.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _143 = __3__36__0__0__g_normal.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_normal_load]
    _152 = half(((float)((uint)((uint)(((uint)((uint)(_137.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _156 = half(((float)((uint)((uint)(_137.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _161 = half(((float)((uint)((uint)(((uint)((uint)(_137.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _170 = half(((float)((uint)((uint)(((uint)((uint)(_137.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _174 = half(((float)((uint)((uint)(_137.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _177 = (uint)((_143.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _178 = (_177 == 1);
    _179 = (_177 == 3);
    _189 = (saturate(_143.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _190 = (saturate(_143.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _191 = (saturate(_143.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _193 = rsqrt(dot(float3(_189, _190, _191), float3(_189, _190, _191)));  // [sem: invLength]
    _197 = half(_193 * _189);
    _198 = half(_193 * _190);
    _199 = half(_191 * _193);
    _200 = _108.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _201 = (_200 == 24);
    if (!_201) {
      _214 = ((half)(_170 * 2.0h)) + -1.0h;
      _215 = ((half)(_174 * 2.0h)) + -1.0h;
      _220 = float(_214 + _215) * 0.5f;
      _221 = float(_214 - _215) * 0.5f;
      _225 = (1.0f - abs(_220)) - abs(_221);
      _227 = rsqrt(dot(float3(_220, _221, _225), float3(_220, _221, _225)));  // [sem: invLength]
      _234 = float(_197);
      _235 = float(_198);
      _236 = float(_199);
      _238 = select((_199 >= 0.0h), 1.0f, -1.0f);
      _241 = -0.0f - (1.0f / (_238 + _236));
      _242 = _235 * _241;
      _243 = _242 * _234;
      _244 = _238 * _234;
      _251 = float(half(_227 * _220));
      _252 = float(half(_227 * _221));
      _253 = float(half(_227 * _225));
      _269 = (half)(half(((float)((uint)((uint)(_137.z & 255)))) * 0.003921569f));
      _270 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_137.z)) >> 8) & 255)))) * 0.003921569f));
      _271 = (half)(half(mad(_253, _234, mad(_252, _243, (_251 * (((_244 * _234) * _241) + 1.0f))))));
      _272 = (half)(half(mad(_253, _235, mad(_252, ((_242 * _235) + _238), ((_251 * _238) * _243)))));
      _273 = (half)(half(mad(_253, _236, mad(_252, (-0.0f - _235), (-0.0f - (_244 * _251))))));
    } else {
      _269 = _174;
      _270 = _170;
      _271 = _197;
      _272 = _198;
      _273 = _199;
    }
    _275 = rsqrt((half)(dot(half3(_271, _272, _273), half3(_271, _272, _273))));  // [sem: invLength]
    _276 = _275 * _271;
    _277 = _275 * _272;
    _278 = _275 * _273;
    _282 = saturate((half)(_152 * _152));  // [sem: expr_sat]
    _283 = saturate((half)(_156 * _156));  // [sem: expr_sat]
    _284 = saturate((half)(_161 * _161));  // [sem: expr_sat]
    // [sem: expr_sat]
    _300 = saturate((half)(((half)(((half)(_283 * 0.3395996h)) + ((half)(_282 * 0.61328125h)))) + ((half)(_284 * 0.04736328h))));
    // [sem: expr_sat]
    _301 = saturate((half)(((half)(((half)(_283 * 0.9165039h)) + ((half)(_282 * 0.07019043h)))) + ((half)(_284 * 0.013450623h))));
    // [sem: expr_sat]
    _302 = saturate((half)(((half)(((half)(_283 * 0.109558105h)) + ((half)(_282 * 0.020614624h)))) + ((half)(_284 * 0.8696289h))));
    _303 = (_110 == 24);
    _304 = (_110 == 29);
    _305 = _303 || _304;
    half4 _308 = __3__36__0__0__g_diffuseResult.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _312 = float(_308.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _313 = float(_308.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _314 = float(_308.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    [branch]
    if (_renderParams2.y > 0.0f) {
      half4 _320 = __3__36__0__0__g_sceneDiffuse.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _331 = (float(_320.x) + _312);
      _332 = (float(_320.y) + _313);
      _333 = (float(_320.z) + _314);
    } else {
      _331 = _312;
      _332 = _313;
      _333 = _314;
    }
    _335 = __3__36__0__0__g_specularResult.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _339 = ((uint)_110 > (uint)11);
    if (_339) {
      if (!(((uint)_110 < (uint)21) || (_110 == 107))) {
        _349 = (_110 == 7);
      } else {
        _349 = true;
      }
    } else {
      if (!(_110 == 6)) {
        _349 = (_110 == 7);
      } else {
        _349 = true;
      }
    }
    _356 = -0.0f - min(0.0f, (-0.0f - _331));
    _357 = -0.0f - min(0.0f, (-0.0f - _332));
    _358 = -0.0f - min(0.0f, (-0.0f - _333));
    half2 _360 = __3__36__0__0__g_sceneAO.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    if (_339) {
      if ((uint)_110 < (uint)20) {
        _378 = 0.0h;
      } else {
        _370 = ((uint)_110 < (uint)19);
        if ((_110 == 65) || (((_110 == 107) || (_110 == 96)) || _370)) {
          _378 = 0.0h;
        } else {
          _378 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_110 > (uint)10) {
        _378 = 0.0h;
      } else {
        _370 = false;
        if ((_110 == 65) || (((_110 == 107) || (_110 == 96)) || _370)) {
          _378 = 0.0h;
        } else {
          _378 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
        }
      }
    }
    _380 = (_102 * 2.0f) + -1.0f;
    _382 = 1.0f - (_103 * 2.0f);
    _418 = mad((_invViewProjRelative[3].z), _113, mad((_invViewProjRelative[3].y), _382, ((_invViewProjRelative[3].x) * _380))) + (_invViewProjRelative[3].w);
    _419 = (mad((_invViewProjRelative[0].z), _113, mad((_invViewProjRelative[0].y), _382, ((_invViewProjRelative[0].x) * _380))) + (_invViewProjRelative[0].w)) / _418;
    _420 = (mad((_invViewProjRelative[1].z), _113, mad((_invViewProjRelative[1].y), _382, ((_invViewProjRelative[1].x) * _380))) + (_invViewProjRelative[1].w)) / _418;
    _421 = (mad((_invViewProjRelative[2].z), _113, mad((_invViewProjRelative[2].y), _382, ((_invViewProjRelative[2].x) * _380))) + (_invViewProjRelative[2].w)) / _418;
    _423 = rsqrt(dot(float3(_419, _420, _421), float3(_419, _420, _421)));  // [sem: invLength]
    _425 = ((uint)(_108.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_425) {
      if (_304) {
        _431 = float(saturate(_270));
      } else {
        _431 = 0.0f;
      }
      _433 = (uint)((half)(_269 * 255.0h));
      if (_178) {
        _442 = select(((_433 & 128) != 0), 1.0f, 0.0f);
        _443 = (((float)((uint)((uint)(_433 & 127)))) * 0.007874016f);
      } else {
        _442 = 0.0f;
        _443 = 0.0f;
      }
      _444 = half(_443);
      _446 = (_444 > 0.99902344h);
      _451 = _442;
      _452 = _431;
      _453 = _444;
      _454 = (half)(select(_305, 0.010002136f, _270));
      _455 = (half)(select(_446, 1.0f, _300));
      _456 = (half)(select(_446, 1.0f, _301));
      _457 = (half)(select(_446, 1.0f, _302));
    } else {
      _451 = 0.0f;
      _452 = 0.0f;
      _453 = _378;
      _454 = _270;
      _455 = _300;
      _456 = _301;
      _457 = _302;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_110 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_455), float(_456), float(_457));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _455 = half(_rndx_fscColor.x);
      _456 = half(_rndx_fscColor.y);
      _457 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _458 = float(_276);
    _459 = float(_277);
    _460 = float(_278);
    _461 = _423 * _419;
    _462 = -0.0f - _461;
    _463 = _423 * _420;
    _464 = -0.0f - _463;
    _465 = _423 * _421;
    _466 = -0.0f - _465;
    _468 = saturate(dot(float3(_462, _464, _466), float3(_458, _459, _460)));  // [sem: expr_sat]
    _469 = _108.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _470 = (_469 == 0);
    if (_470) {
      if ((uint)_110 > (uint)51) {
        if (!(((_108.x & 125) == 105) || ((uint)_110 < (uint)68))) {
          _490 = (_110 == 98);
        } else {
          _490 = true;
        }
      } else {
        if ((uint)_110 > (uint)10) {
          if ((uint)_110 < (uint)20) {
            if (_200 == 14) {
              _490 = (_110 == 98);
            } else {
              _490 = true;
            }
          } else {
            if (!((_108.x & 125) == 105)) {
              _490 = (_110 == 98);
            } else {
              _490 = true;
            }
          }
        } else {
          _490 = (_110 == 98);
        }
      }
    } else {
      _490 = true;
    }
    [branch]
    if (_425) {
      _499 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_92, _94, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _499 = _105.x;
    }
    _527 = mad((_projToPrevProj[3].z), _499, mad((_projToPrevProj[3].y), _382, ((_projToPrevProj[3].x) * _380))) + (_projToPrevProj[3].w);
    if (_490) {
      _534 = __3__36__0__0__g_velocity.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _540 = (_534.x * 2.0f);
      _541 = (_534.y * 2.0f);
    } else {
      _540 = (((mad((_projToPrevProj[0].z), _499, mad((_projToPrevProj[0].y), _382, ((_projToPrevProj[0].x) * _380))) + (_projToPrevProj[0].w)) / _527) - _380);
      _541 = (((mad((_projToPrevProj[1].z), _499, mad((_projToPrevProj[1].y), _382, ((_projToPrevProj[1].x) * _380))) + (_projToPrevProj[1].w)) / _527) - _382);
    }
    _545 = _nearFarProj.x / max(1e-07f, _499);
    _548 = (_540 * 0.5f) + _102;
    _549 = _103 - (_541 * 0.5f);
    _557 = select((((_548 < 0.0f) || (_548 > 1.0f)) || ((_549 < 0.0f) || (_549 > 1.0f))), 1.0f, 0.0f);
    _563 = (_bufferSizeAndInvSize.x * _548) + -0.5f;
    _564 = (_bufferSizeAndInvSize.y * _549) + -0.5f;
    _567 = (int)(floor(_563));
    _568 = (int)(floor(_564));
    _569 = (float)((int)(_567));
    _570 = (float)((int)(_568));
    _575 = (_569 + 0.5f) * _bufferSizeAndInvSize.z;
    _576 = (_570 + 0.5f) * _bufferSizeAndInvSize.w;
    _579 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_575, _576));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _602 = mad(((uint)((uint)(_579.w)) >> 24), 16777216, mad(((uint)((uint)(_579.z)) >> 24), 65536, mad(((uint)((uint)(_579.y)) >> 24), 256, ((uint)((uint)(_579.x)) >> 24))));
    if (_470) {
      if ((uint)_110 > (uint)51) {
        if (!((_110 == 98) || (((_108.x & 125) == 105) || ((uint)_110 < (uint)68)))) {
          _632 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _632 = 0.0f;
        }
      } else {
        if ((uint)_110 > (uint)10) {
          if ((uint)_110 < (uint)20) {
            if (_200 == 14) {
              _632 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _632 = 0.0f;
            }
          } else {
            if (!((_108.x & 125) == 105)) {
              _632 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _632 = 0.0f;
            }
          }
        } else {
          _632 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _632 = 0.0f;
    }
    _640 = _screenPercentage.x * 2.0f;
    _641 = _640 * abs(_102 + -0.5f);
    _642 = _screenPercentage.y * 2.0f;
    _643 = _642 * abs(_103 + -0.5f);
    _647 = sqrt(dot(float2(_641, _643), float2(_641, _643)) + 1.0f) * _545;
    _664 = _640 * abs(_548 + -0.5f);
    _665 = _642 * abs(_549 + -0.5f);
    _668 = sqrt(dot(float2(_664, _665), float2(_664, _665)) + 1.0f);
    _683 = ((uint)((int)(_110) + (int)(-97)) < (uint)2) || _349;
    _685 = _545 * _545;
    _687 = (_685 * select(_683, 0.5f, 0.2f)) + 1.0f;
    _690 = (int)(_110) + (int)(-52);
    _691 = ((uint)_690 < (uint)16);
    if (_691) {
      _710 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _710 = 50.0f;
    }
    _718 = select(_691, 0.0f, ((max(0.0f, (_545 + -1.0f)) * 0.1f) * _temporalReprojectionParams.y));
    _723 = max(0.0f, (abs(_647 - (_668 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_579.x & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _724 = max(0.0f, (abs(_647 - (_668 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_579.y & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _725 = max(0.0f, (abs(_647 - (_668 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_579.z & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _726 = max(0.0f, (abs(_647 - (_668 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_579.w & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _727 = _723 * _723;
    _728 = _724 * _724;
    _729 = _725 * _725;
    _730 = _726 * _726;
    _732 = (-1.442695f / ((_685 * 0.1f) + 1.0f)) * select(_683, 0.2f, _710);
    _745 = select((_727 > _687), 0.0f, exp2(_727 * _732));
    _746 = select((_728 > _687), 0.0f, exp2(_728 * _732));
    _747 = select((_729 > _687), 0.0f, exp2(_729 * _732));
    _748 = select((_730 > _687), 0.0f, exp2(_730 * _732));
    if (!_425) {
      _752 = (_200 == 66) || (_110 == 53);
      _753 = _602 & 127;
      _754 = _602 & 32512;
      _755 = _602 & 8323072;
      _756 = _602 & 2130706432;
      _778 = ((uint)((int)(_753) + (int)(-52)) < (uint)16);
      _780 = ((uint)((uint)(_602)) >> 8) & 127;
      _782 = ((uint)((int)(_780) + (int)(-52)) < (uint)16);
      _784 = ((uint)((uint)(_602)) >> 16) & 127;
      _786 = ((uint)((int)(_784) + (int)(-52)) < (uint)16);
      _788 = ((uint)((uint)(_602)) >> 24) & 127;
      _790 = ((uint)((int)(_788) + (int)(-52)) < (uint)16);
      _803 = (_469 != 0) || _691;
      _812 = (_110 == 6);
      _834 = ((uint)((int)(_110) + (int)(-105)) < (uint)3);
      _884 = (_745 * ((float)((bool)((_752 || ((_753 != 53) && ((_602 & 126) != 66))) && (!((_803 ^ (((_602 & 128) != 0) || _778)) || ((_812 ^ (_753 == 6)) || ((_691 ^ _778) || (_834 ^ ((_753 == 107) || ((uint)((int)(_753) + (int)(-105)) < (uint)2)))))))))));
      _885 = (_746 * ((float)((bool)((_752 || ((_754 != 13568) && ((_602 & 32256) != 16896))) && (!((_803 ^ (((_602 & 32768) != 0) || _782)) || ((_812 ^ (_754 == 1536)) || ((_691 ^ _782) || (_834 ^ (((_602 & 32000) == 26880) || (_754 == 27136)))))))))));
      _886 = (_747 * ((float)((bool)((_752 || ((_755 != 3473408) && ((_602 & 8257536) != 4325376))) && (!((_803 ^ (((_602 & 8388608) != 0) || _786)) || ((_812 ^ (_755 == 393216)) || ((_691 ^ _786) || (_834 ^ (((_602 & 8192000) == 6881280) || (_755 == 6946816)))))))))));
      _887 = (_748 * ((float)((bool)((_752 || ((_756 != 889192448) && ((_602 & 2113929216) != 1107296256))) && (!((_803 ^ (((int)_602 < (int)0) || _790)) || ((_812 ^ (_756 == 100663296)) || ((_691 ^ _790) || (_834 ^ (((_602 & 2097152000) == 1761607680) || (_756 == 1778384896)))))))))));
      _888 = ((int)(uint)((int)(((uint)((int)(_788) + (int)(-12)) < (uint)9) || (((uint)((int)(_784) + (int)(-12)) < (uint)9) || (((uint)((int)(_753) + (int)(-12)) < (uint)9) || ((uint)((int)(_780) + (int)(-12)) < (uint)9))))));
    } else {
      _884 = _745;
      _885 = _746;
      _886 = _747;
      _887 = _748;
      _888 = 0;
    }
    _890 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_575, _576));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _909 = min(1.0f, ((((float)((uint)((uint)(_890.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _910 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _911 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _913 = rsqrt(dot(float3(_909, _910, _911), float3(_909, _910, _911)));  // [sem: invLength]
    _918 = saturate(dot(float3(_458, _459, _460), float3((_913 * _909), (_913 * _910), (_913 * _911))));  // [sem: expr_sat]
    _933 = min(1.0f, ((((float)((uint)((uint)(_890.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _934 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _935 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _937 = rsqrt(dot(float3(_933, _934, _935), float3(_933, _934, _935)));  // [sem: invLength]
    _942 = saturate(dot(float3(_458, _459, _460), float3((_937 * _933), (_937 * _934), (_937 * _935))));  // [sem: expr_sat]
    _957 = min(1.0f, ((((float)((uint)((uint)(_890.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _958 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _959 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _961 = rsqrt(dot(float3(_957, _958, _959), float3(_957, _958, _959)));  // [sem: invLength]
    _966 = saturate(dot(float3(_458, _459, _460), float3((_961 * _957), (_961 * _958), (_961 * _959))));  // [sem: expr_sat]
    _981 = min(1.0f, ((((float)((uint)((uint)(_890.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _982 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _983 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_890.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _985 = rsqrt(dot(float3(_981, _982, _983), float3(_981, _982, _983)));  // [sem: invLength]
    _990 = saturate(dot(float3(_458, _459, _460), float3((_985 * _981), (_985 * _982), (_985 * _983))));  // [sem: expr_sat]
    _991 = (_200 == 66);
    _993 = (_110 == 53);
    _995 = select((_993 || (_991 || _683)), 0.01f, 1.0f);
    _1012 = _563 - _569;
    _1013 = _564 - _570;
    _1014 = 1.0f - _1012;
    _1015 = 1.0f - _1013;
    _1020 = (_1014 * _1013) * _884;
    _1022 = (_1013 * _1012) * _885;
    _1024 = (_1015 * _1012) * _886;
    _1026 = (_1015 * _1014) * _887;
    _1028 = saturate(select(_425, 1.0f, (pow(_966, _995))) * _1020);  // [sem: expr_sat]
    _1029 = saturate(select(_425, 1.0f, (pow(_990, _995))) * _1022);  // [sem: expr_sat]
    _1030 = saturate(select(_425, 1.0f, (pow(_942, _995))) * _1024);  // [sem: expr_sat]
    _1031 = saturate(select(_425, 1.0f, (pow(_918, _995))) * _1026);  // [sem: expr_sat]
    _1034 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1035 = WaveReadLaneFirst(_1034);
    [branch]
    if (!(_1035 == 0)) {
      _1043 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_92) >> 5), ((int)(_94) >> 5), 0)))).x) & 4;
      _1045 = (uint)((uint)(_1043)) >> 2;
      if (!(_1043 == 0)) {
        _1053 = max((saturate(dot(float3(_356, _357, _358), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _557);
        _1054 = _1045;
      } else {
        _1053 = _557;
        _1054 = _1045;
      }
    } else {
      _1053 = _557;
      _1054 = 0;
    }
    // [sem: expr_sat]
    _1064 = saturate(max(_1053, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _1065 = (uint)((uint)(_568)) + (uint)(1);
    half4 _1067 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_567, _1065, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1072 = (uint)((uint)(_567)) + (uint)(1);
    half4 _1073 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1072, _1065, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1078 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1072, _568, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1083 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_567, _568, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1088 = dot(float4(_1028, _1029, _1030, _1031), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1097 = saturate(dot(float4(_1028, _1029, _1030, _1031), float4(float(_1067.w), float(_1073.w), float(_1078.w), float(_1083.w))) * (1.0f / max(1.0f, _1088)));
    _1102 = sqrt((_541 * _541) + (_540 * _540)) * 50.0f;
    if (_691) {
      _1111 = saturate(1.0f - _1102);  // [sem: expr_sat]
    } else {
      _1111 = (1.0f - (saturate(_1102) * 0.5f));  // [sem: expr_sat]
    }
    _1115 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _1116 = select(_303, 1.0f, _1097);
    _1118 = (_1116 * _1116) * 4.0f;
    _1121 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_102, _103), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1126 = saturate(_1121.w);  // [sem: expr_sat]
    _1128 = 1.0f / max(1e-06f, _1088);
    _1130 = _1128 * _1028;
    _1131 = _1128 * _1029;
    _1132 = _1128 * _1030;
    _1133 = _1128 * _1031;
    if (!((_1128 * _1088) == 0.0f)) {
      // [sem: expr_sat]
      _1149 = saturate(saturate(max(_1064, (1.0f / ((min(31.0f, ((_1111 * 15.0f) * _1115)) * saturate(_1118)) + 1.0f))) + _renderParams.z));
    } else {
      _1149 = 1.0f;  // [sem: expr_sat]
    }
    _1191 = 1.0f / _exposure4.x;
    _1208 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1133 * float(_1083.x)) + ((_1132 * float(_1078.x)) + ((_1130 * float(_1067.x)) + (_1131 * float(_1073.x))))))) * _exposure4.y)))));
    _1209 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1133 * float(_1083.y)) + ((_1132 * float(_1078.y)) + ((_1130 * float(_1067.y)) + (_1131 * float(_1073.y))))))) * _exposure4.y)))));
    _1210 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1133 * float(_1083.z)) + ((_1132 * float(_1078.z)) + ((_1130 * float(_1067.z)) + (_1131 * float(_1073.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      _1213 = dot(float3(_1208, _1209, _1210), float3(0.212671f, 0.71516f, 0.072169f));
      _1229 = ((min(_1213, _1121.y) / max(1e-06f, _1213)) * _1126) + saturate(1.0f - _1126);
      _1234 = saturate(((_1126 * 0.5f) * saturate(((_1121.x - _1213) * 2.0f) / max(1e-06f, _1121.x))) + _1149);  // [sem: expr_sat]
      _1235 = (_1229 * _1208);
      _1236 = (_1229 * _1209);
      _1237 = (_1229 * _1210);
    } else {
      _1234 = _1149;  // [sem: expr_sat]
      _1235 = _1208;
      _1236 = _1209;
      _1237 = _1210;
    }
    if (!_303) {
      _1242 = saturate(_1097 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1242 = 0.0f;  // [sem: expr_sat]
    }
    _1249 = ((_356 - _1235) * _1234) + _1235;
    _1250 = ((_357 - _1236) * _1234) + _1236;
    _1251 = ((_358 - _1237) * _1234) + _1237;
    __3__38__0__1__g_diffuseResultUAV[int2(_92, _94)] = float4((half)(half(_1249)), (half)(half(_1250)), (half)(half(_1251)), (half)(half(_1242)));
    _1258 = float(_455);
    _1259 = float(_456);
    _1260 = float(_457);
    if (_110 == 52) {
      _1267 = saturate(((_1259 + _1258) + _1260) * 1.2f);  // [sem: expr_sat]
    } else {
      _1267 = 1.0f;  // [sem: expr_sat]
    }
    _1268 = float(_453);
    _1274 = (0.7f / min(max(max(max(_1258, _1259), _1260), 0.01f), 0.7f)) * _1267;
    _1284 = (((_1274 * _1258) + -0.04f) * _1268) + 0.04f;
    _1285 = (((_1274 * _1259) + -0.04f) * _1268) + 0.04f;
    _1286 = (((_1274 * _1260) + -0.04f) * _1268) + 0.04f;
    _1288 = select(_425, 1.0f, float(_360.y));
    if (!_425) {
      _1293 = (half)(saturate((half)(1.0h - (half)(_360.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1293 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1294 = float(_1293);
    _1295 = (_888 != 0);
    if (!((_200 == 96) || (_110 == 98))) {
      if ((uint)((int)(_110) + (int)(-105)) < (uint)2) {
        _1306 = _178;
        _1313 = (half)(select(((_110 == 65) || ((_110 == 107) || _1306)), 0.0f, _453));
      } else {
        if (!((uint)((int)(_110) + (int)(-11)) < (uint)9)) {
          _1306 = false;
          _1313 = (half)(select(((_110 == 65) || ((_110 == 107) || _1306)), 0.0f, _453));
        } else {
          _1313 = 0.0h;
        }
      }
    } else {
      _1313 = 0.0h;
    }
    _1315 = dot(float3(_461, _463, _465), float3(_458, _459, _460)) * 2.0f;
    _1319 = _461 - (_1315 * _458);
    _1320 = _463 - (_1315 * _459);
    _1321 = _465 - (_1315 * _460);
    _1327 = (_421 * _421) + (_419 * _419);
    [branch]
    if (_454 < 0.099975586h) {
      _1339 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x);
    } else {
      _1339 = min(1000.0f, (sqrt(_1327 + (_420 * _420)) * 2.0f));
    }
    _1340 = float(_454);
    _1343 = select((_1340 < 0.8f), _1339, 0.0f) * rsqrt(dot(float3(_1319, _1320, _1321), float3(_1319, _1320, _1321)));
    _1344 = _1343 * _1319;
    _1345 = _1343 * _1320;
    _1346 = _1343 * _1321;
    _1351 = dot(float3(_1344, _1345, _1346), float3((-0.0f - _458), (-0.0f - _459), (-0.0f - _460))) * 2.0f;
    _1356 = (_1344 + _419) + (_1351 * _458);
    _1358 = (_1345 + _420) + (_1351 * _459);
    _1360 = (_1346 + _421) + (_1351 * _460);
    _1384 = mad((_viewProjRelative[0].z), _1360, mad((_viewProjRelative[0].y), _1358, (_1356 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w);
    _1388 = mad((_viewProjRelative[1].z), _1360, mad((_viewProjRelative[1].y), _1358, (_1356 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w);
    _1392 = mad((_viewProjRelative[2].z), _1360, mad((_viewProjRelative[2].y), _1358, (_1356 * (_viewProjRelative[2].x)))) + (_viewProjRelative[2].w);
    _1396 = mad((_viewProjRelative[3].z), _1360, mad((_viewProjRelative[3].y), _1358, (_1356 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
    _1426 = mad((_projToPrevProj[3].w), _1396, mad((_projToPrevProj[3].z), _1392, mad((_projToPrevProj[3].y), _1388, ((_projToPrevProj[3].x) * _1384))));
    _1431 = ((mad((_projToPrevProj[0].w), _1396, mad((_projToPrevProj[0].z), _1392, mad((_projToPrevProj[0].y), _1388, ((_projToPrevProj[0].x) * _1384)))) / _1426) - (_1384 / _1396)) - _540;
    _1432 = ((mad((_projToPrevProj[1].w), _1396, mad((_projToPrevProj[1].z), _1392, mad((_projToPrevProj[1].y), _1388, ((_projToPrevProj[1].x) * _1384)))) / _1426) - (_1388 / _1396)) - _541;
    _1443 = select((_304 || (_201 || (_renderParams.y > 0.0f))), 1.0f, _1288);
    _1447 = float(_1313);
    _1452 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _1478 = saturate(saturate(1.0f - (((_1447 * _114) / max(0.001f, _468)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1452 * 0.075f)) + max(0.02f, _1340)) + (saturate(_114 * 0.025f) * 0.1f)) * min(max((_114 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1447) * 0.75f)));
    if (_110 == 64) {
      _1487 = ((saturate(_114 * 0.25f) * (_1478 + -0.39990234f)) + 0.39990234f);
    } else {
      _1487 = _1478;
    }
    _1489 = (_1452 * 16.0f) + 16.0f;
    _1495 = select((_1452 > 1.0f), 0.0f, saturate((1.0f / _1489) * (_114 - _1489)));
    _1496 = (_110 == 105);
    if (_1496) {
      _1504 = 1.0f;
      _1508 = select((_110 == 65), 0.0f, _1504);
    } else {
      if (!_425) {
        _1504 = select((_110 == 107), 1.0f, ((_1495 + _1487) - (_1495 * _1487)));
        _1508 = select((_110 == 65), 0.0f, _1504);
      } else {
        _1508 = 0.0f;
      }
    }
    _1514 = saturate(_114 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1518 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _1508) * _1514)) * saturate(sqrt((_1432 * _1432) + (_1431 * _1431)));
    if ((uint)_110 > (uint)51) {
      if ((uint)_110 < (uint)68) {
        if (_110 == 66) {
          _1533 = (half)(max(0.099975586h, _454));
          _1536 = _1533;
          _1537 = (half)(max(0.89990234h, _454));
        } else {
          _1530 = max(0.099975586h, _454);
          if (_991 || _993) {
            _1533 = _1530;
            _1536 = _1533;
            _1537 = (half)(max(0.89990234h, _454));
          } else {
            _1536 = _1530;
            _1537 = _1530;
          }
        }
      } else {
        _1524 = max(0.099975586h, _454);
        _1536 = _1524;
        _1537 = _1524;
      }
    } else {
      _1530 = max(0.099975586h, _454);
      if (_991 || _993) {
        _1533 = _1530;
        _1536 = _1533;
        _1537 = (half)(max(0.89990234h, _454));
      } else {
        _1536 = _1530;
        _1537 = _1530;
      }
    }
    _1538 = float(_1537);
    _1539 = _1538 * _1538;
    _1540 = _1539 * _1539;
    _1553 = (((_1540 * _966) - _966) * _966) + 1.0f;
    _1554 = (((_1540 * _990) - _990) * _990) + 1.0f;
    _1555 = (((_1540 * _942) - _942) * _942) + 1.0f;
    _1556 = (((_1540 * _918) - _918) * _918) + 1.0f;
    _1596 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1072, _1065, 0))).x) * saturate(_1022)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_567, _1065, 0))).x) * saturate(_1020))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1072, _568, 0))).x) * saturate(_1024))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_567, _568, 0))).x) * saturate(_1026));
    _1601 = saturate(select(_304, 1.0f, saturate((_1540 / (_1553 * _1553)) * _966)) * _1020);  // [sem: expr_sat]
    _1602 = saturate(select(_304, 1.0f, saturate((_1540 / (_1554 * _1554)) * _990)) * _1022);  // [sem: expr_sat]
    _1603 = saturate(select(_304, 1.0f, saturate((_1540 / (_1555 * _1555)) * _942)) * _1024);  // [sem: expr_sat]
    _1604 = saturate(select(_304, 1.0f, saturate((_1540 / (_1556 * _1556)) * _918)) * _1026);  // [sem: expr_sat]
    _1605 = float(_1536);
    _1613 = exp2(log2(saturate(max(((1.0f - _1605) * 0.75f), (1.0f - _468)))) * 0.1f);
    _1615 = (_1605 * _1605) + 1.001f;
    _1630 = select(_304, 1.0f, saturate(((_1115 * _1115) * _1118) * exp2((log2(_1605) * 0.5f) * (((_1518 * 25.0f) * ((_1613 + _1615) / (_1615 - _1613))) + 1.0f))));
    _1632 = ((uint)((int)(_110) + (int)(-12)) < (uint)9);
    if (_1632 || _1295) {
      _1642 = ((saturate(_114 * 0.005f) * (_1630 + -1.0f)) + 1.0f);
      _1643 = max(0.25f, _1596);
    } else {
      _1642 = _1630;
      _1643 = _1596;
    }
    _1655 = mad((_projToPrevProj[3].z), _105.x, mad((_projToPrevProj[3].y), _382, ((_projToPrevProj[3].x) * _380))) + (_projToPrevProj[3].w);
    _1658 = ((mad((_projToPrevProj[0].z), _105.x, mad((_projToPrevProj[0].y), _382, ((_projToPrevProj[0].x) * _380))) + (_projToPrevProj[0].w)) / _1655) - _380;
    _1659 = ((mad((_projToPrevProj[1].z), _105.x, mad((_projToPrevProj[1].y), _382, ((_projToPrevProj[1].x) * _380))) + (_projToPrevProj[1].w)) / _1655) - _382;
    _1660 = _540 - _1658;
    _1661 = _541 - _1659;
    if (_691 || (_490 && (!(_1632 || _1295)))) {
      _1676 = (31.0f - (saturate(sqrt((_1661 * _1661) + (_1660 * _1660)) * 500.0f) * 24.0f));
    } else {
      _1676 = 63.0f;
    }
    if (_renderParams.z > 0.0f) {
      _1694 = saturate((_1518 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1694 = 0.0f;  // [sem: expr_sat]
    }
    _1695 = max(max(saturate(_1064), min(0.875f, saturate(max(0.0f, (1.0f / (max(select(_691, 3.0f, 0.0f), ((_1643 * _1642) * _1676)) + 1.0f)))))), _1694);
    [branch]
    if (_425) {
      _1706 = (_bufferSizeAndInvSize.x * ((_1658 * 0.5f) + _102)) + -0.5f;
      _1707 = (_bufferSizeAndInvSize.y * (_103 - (_1659 * 0.5f))) + -0.5f;
      _1710 = (int)(floor(_1706));
      _1711 = (int)(floor(_1707));
      _1712 = (float)((int)(_1710));
      _1713 = (float)((int)(_1711));
      [branch]
      if (_304) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _1723 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1712 + 0.5f) * _bufferSizeAndInvSize.z), ((_1713 + 0.5f) * _bufferSizeAndInvSize.w)));
        _1730 = mad(_1723.w, 16777216, mad(_1723.z, 65536, mad(_1723.y, 256, _1723.x)));
        _1759 = saturate(((float)((bool)(((uint)(_1730 & 24) > (uint)23) && ((_1730 & 127) != 24)))) * _1601);  // [sem: expr_sat]
        _1760 = saturate(((float)((bool)(((uint)(_1730 & 6144) > (uint)5888) && ((_1730 & 32512) != 6144)))) * _1602);  // [sem: expr_sat]
        // [sem: expr_sat]
        _1761 = saturate(((float)((bool)(((uint)(_1730 & 1572864) > (uint)1507328) && ((_1730 & 8323072) != 1572864)))) * _1603);
        // [sem: expr_sat]
        _1762 = saturate(((float)((bool)(((uint)(_1730 & 402653184) > (uint)385875968) && ((_1730 & 2130706432) != 402653184)))) * _1604);
        _1795 = max(saturate(min(max(((_452 / (((_114 * _114) * 0.005f) + 1.0f)) + (_1518 * 500.0f)), 0.03125f), 0.5f) + _1695), saturate(1.0f - dot(float4(_1759, _1760, _1761, _1762), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1796 = _1710;
        _1797 = _1711;
        _1798 = _1759;
        _1799 = _1760;
        _1800 = _1761;
        _1801 = _1762;
      } else {
        _1778 = _1706 - _1712;
        _1779 = _1707 - _1713;
        _1780 = 1.0f - _1778;
        _1781 = 1.0f - _1779;
        _1795 = (saturate((sqrt((_1659 * _1659) + (_1658 * _1658)) * 50.0f) + 0.125f) * 0.875f);
        _1796 = _1710;
        _1797 = _1711;
        _1798 = (_1780 * _1779);
        _1799 = (_1779 * _1778);
        _1800 = (_1781 * _1778);
        _1801 = (_1781 * _1780);
      }
    } else {
      _1795 = _1695;
      _1796 = _567;
      _1797 = _568;
      _1798 = _1601;
      _1799 = _1602;
      _1800 = _1603;
      _1801 = _1604;
    }
    _1802 = (_1447 > 0.2f);
    _1803 = (uint)((uint)(_1797)) + (uint)(1);
    half4 _1805 = __3__36__0__0__g_specularResultPrev.Load(int3(_1796, _1803, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1818 = ((float)((bool)(!(_1802 ^ ((half)(_1805.w) < 0.0h))))) * _1798;
    _1824 = (uint)((uint)(_1796)) + (uint)(1);
    half4 _1825 = __3__36__0__0__g_specularResultPrev.Load(int3(_1824, _1803, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1838 = ((float)((bool)(!(_1802 ^ ((half)(_1825.w) < 0.0h))))) * _1799;
    half4 _1848 = __3__36__0__0__g_specularResultPrev.Load(int3(_1824, _1797, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1861 = ((float)((bool)(!(_1802 ^ ((half)(_1848.w) < 0.0h))))) * _1800;
    half4 _1871 = __3__36__0__0__g_specularResultPrev.Load(int3(_1796, _1797, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1884 = ((float)((bool)(!(_1802 ^ ((half)(_1871.w) < 0.0h))))) * _1801;
    _1906 = 1.0f / max(((_1514 * 0.000999f) + 1e-06f), dot(float4(_1818, _1838, _1861, _1884), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _1908 = -0.0f - (min(0.0f, (-0.0f - ((((_1818 * float(_1805.x)) + (_1838 * float(_1825.x))) + (_1861 * float(_1848.x))) + (_1884 * float(_1871.x))))) * _1906);
    _1910 = -0.0f - (min(0.0f, (-0.0f - ((((_1818 * float(_1805.y)) + (_1838 * float(_1825.y))) + (_1861 * float(_1848.y))) + (_1884 * float(_1871.y))))) * _1906);
    _1912 = -0.0f - (min(0.0f, (-0.0f - ((((_1818 * float(_1805.z)) + (_1838 * float(_1825.z))) + (_1861 * float(_1848.z))) + (_1884 * float(_1871.z))))) * _1906);
    _1913 = _1906 * min(0.0f, (-0.0f - ((((_1818 * abs(float(_1805.w))) + (_1838 * abs(float(_1825.w)))) + (_1861 * abs(float(_1848.w)))) + (_1884 * abs(float(_1871.w))))));
    _1920 = max(_1795, saturate(max(0.0f, saturate(((1.0f - _1288) - _1294) * 2.0f))));
    if (_renderParams.y == 0.0f) {
      _1923 = dot(float3(_1908, _1910, _1912), float3(0.212671f, 0.71516f, 0.072169f));
      _1930 = ((min(_1923, _1121.z) / max(1e-09f, _1923)) * _1126) + saturate(1.0f - _1126);
      // [sem: expr_sat]
      _1951 = saturate(((_1126 * 0.5f) * saturate((((_1340 * 1000.0f) * _1518) * ((float(1.0h / ((half)(8.0h - ((half)(_454 * 7.0h))))) * _1121.z) - _1923)) / max(1e-06f, _1121.z))) + _1920);
      _1952 = (_1930 * _1908);
      _1953 = (_1930 * _1910);
      _1954 = (_1930 * _1912);
    } else {
      _1951 = _1920;  // [sem: expr_sat]
      _1952 = _1908;
      _1953 = _1910;
      _1954 = _1912;
    }
    _1955 = _1952 * _exposure4.y;
    _1956 = _1953 * _exposure4.y;
    _1957 = _1954 * _exposure4.y;
    _1970 = ((max(0.001f, _1294) + _1913) * _1951) - _1913;
    _1980 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_1443 * _335.x) - _1955) * _1951) + _1955))));
    _1981 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_1443 * _335.y) - _1956) * _1951) + _1956))));
    _1982 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_1443 * _335.z) - _1957) * _1951) + _1957))));
    __3__38__0__1__g_specularResultUAV[int2(_92, _94)] = float4((half)(half(_1980)), (half)(half(_1981)), (half)(half(_1982)), (half)(half(select(_1802, (-0.0f - _1970), _1970))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_92, _94)] = saturate((_1643 * 0.984375f) + 0.015625f);
    _1994 = select(_425, 0.0f, _1970);
    _1999 = float(half(lerp(_1994, 1.0f, _1340)));
    _2000 = (_200 == 64);
    _2002 = ((int)(uint)(_179)) ^ 1;
    if ((_2002 & ((int)(uint)(_2000))) == 0) {
      _2018 = saturate(exp2((_1999 * _1999) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2018 = select((_cavityParams.z > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2021 = (_cavityParams.x == 0.0f);
    _2022 = select(_2021, 1.0f, _2018);
    if (_2000) {
      _2028 = (_2022 * _1284);
      _2029 = (_2022 * _1285);
      _2030 = (_2022 * _1286);
    } else {
      _2028 = _1284;
      _2029 = _1285;
      _2030 = _1286;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2035 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _468), (1.0f - _1999)), 0.0f);
    _2046 = select((_2000 || _425), 1.0f, _2022) * _1191;
    if ((uint)_690 > (uint)15) {
      if ((_110 != 7) && (!((_110 == 6) || ((_200 == 106) || (((uint)((int)(_110) + (int)(-27)) < (uint)2) || ((_110 == 26) || (_425 || _1496))))))) {
        _2077 = exp2(log2(_1994) * (saturate(_114 * 0.03125f) + 1.0f));
        _2086 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2071;
        if ((_110 == 15) || ((_200 == 12) || ((_108.x & 124) == 16))) {
          _2105 = false;
          _2106 = true;
          __branch_chain_2071 = true;
        } else {
          if (!((uint)_110 > (uint)10)) {
            _2105 = true;
            _2106 = _1496;
            __branch_chain_2071 = true;
          } else {
            if ((uint)_110 < (uint)20) {
              _2105 = false;
              _2106 = _1496;
              __branch_chain_2071 = true;
            } else {
              if (!(_110 == 97)) {
                _2105 = (_110 != 107);
                _2106 = _1496;
                __branch_chain_2071 = true;
              } else {
                _2303 = _1268;
                _2304 = _1340;
                _2305 = _1258;
                _2306 = _1259;
                _2307 = _1260;
                __branch_chain_2071 = false;
              }
            }
          }
        }
        if (__branch_chain_2071) {
          if (_2086.w < 1.0f) {
            if ((_weatherCheckFlag & 5) == 5) {
              if (_2086.y < 1.0f) {
                _2116 = (_110 == 36);
                if (!_2116) {
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2138 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _419) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _421) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                  _2144 = _2138.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2145 = _2138.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2146 = _2138.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2147 = _2138.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2144 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2145 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2146 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2147 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2154 = 1.0f - saturate(((_viewPos.y + _420) - _paramGlobalSand.x) / _paramGlobalSand.y);
                if (!(_2154 <= 0.0f)) {
                  _2157 = saturate(_2077);  // [sem: _2077_sat]
                  _2170 = ((_2145 * 0.33951f) + (_2144 * 0.61312f)) + (_2146 * 0.04737f);
                  _2171 = ((_2145 * 0.91636f) + (_2144 * 0.0702f)) + (_2146 * 0.01345f);
                  _2172 = ((_2145 * 0.10958f) + (_2144 * 0.02062f)) + (_2146 * 0.8698f);
                  _2177 = select(_2106, 1.0f, ((float)((bool)(saturate(dot(float3(_458, _459, _460), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  if (_enableSandAO == 1) {
                    _2182 = 1.0f - _2086.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2116) {
                      _2213 = ((((_2182 * 10.0f) * _2147) * _2154) * _2157);
                      _2216 = _2170;
                      _2217 = _2171;
                      _2218 = _2172;
                      _2219 = saturate(_2213);  // [sem: _2213_sat]
                    } else {
                      _2193 = saturate(_2147 + -0.5f);  // [sem: expr_sat]
                      _2216 = _2170;
                      _2217 = _2171;
                      _2218 = _2172;
                      // [sem: _2213_sat]
                      _2219 = ((((_2193 * 2.0f) * max((_2177 * _2086.x), min((_2157 * ((_2086.x * 7.0f) + 3.0f)), (_2193 * 40.0f)))) + (((_2182 * 10.0f) * _2157) * saturate((0.5f - _2147) * 2.0f))) * _2154);
                    }
                  } else {
                    _2211 = ((_2154 * _2147) * _2086.x) * _2177;
                    if (_2116) {
                      _2213 = _2211;
                      _2216 = _2170;
                      _2217 = _2171;
                      _2218 = _2172;
                      _2219 = saturate(_2213);  // [sem: _2213_sat]
                    } else {
                      _2216 = _2170;
                      _2217 = _2171;
                      _2218 = _2172;
                      _2219 = _2211;  // [sem: _2213_sat]
                    }
                  }
                } else {
                  _2216 = 0.0f;
                  _2217 = 0.0f;
                  _2218 = 0.0f;
                  _2219 = 0.0f;  // [sem: _2213_sat]
                }
                _2223 = ((1.0f - _2086.w) * (1.0f - _2086.y)) * _2219;
                _2224 = (_2223 > 0.0001f);
                if (_2224) {
                  if (_2106) {
                    _2227 = saturate(_2223);  // [sem: _2223_sat]
                    _2254 = (((sqrt(_2216 * _1258) - _1258) * _2227) + _1258);
                    _2255 = (((sqrt(_2217 * _1259) - _1259) * _2227) + _1259);
                    _2256 = (((sqrt(_2218 * _1260) - _1260) * _2227) + _1260);
                  } else {
                    _2254 = ((_2223 * (_2216 - _1258)) + _1258);
                    _2255 = ((_2223 * (_2217 - _1259)) + _1259);
                    _2256 = ((_2223 * (_2218 - _1260)) + _1260);
                  }
                } else {
                  _2254 = _1258;
                  _2255 = _1259;
                  _2256 = _1260;
                }
                if (_2116 && _2224) {
                  if (_2106) {
                    _2271 = (((sqrt(_1340 * 0.25f) - _1340) * saturate(_2223)) + _1340);
                    _2272 = _2254;
                    _2273 = _2255;
                    _2274 = _2256;
                  } else {
                    _2271 = ((_2223 * (0.25f - _1340)) + _1340);
                    _2272 = _2254;
                    _2273 = _2255;
                    _2274 = _2256;
                  }
                } else {
                  _2271 = _1340;
                  _2272 = _2254;
                  _2273 = _2255;
                  _2274 = _2256;
                }
              } else {
                _2271 = _1340;
                _2272 = _1258;
                _2273 = _1259;
                _2274 = _1260;
              }
              _2275 = saturate(_2272);  // [sem: _2272_sat]
              _2276 = saturate(_2273);  // [sem: _2273_sat]
              _2277 = saturate(_2274);  // [sem: _2274_sat]
              _2282 = (_2271 * (1.0f - _2077)) + _2077;
              _2285 = ((_2271 - _2282) * _2086.y) + _2282;
              _2292 = (((_2077 * _2077) * _2086.z) * ((float)((bool)(_2105)))) * saturate(dot(float3(_458, _459, _460), float3(0.0f, 1.0f, 0.0f)));
              _2293 = _2292 * -0.5f;
              _2303 = (_1268 - (_2077 * _1268));
              _2304 = (_2285 - (_2292 * _2285));
              _2305 = ((_2293 * _2275) + _2275);
              _2306 = ((_2293 * _2276) + _2276);
              _2307 = ((_2293 * _2277) + _2277);
            } else {
              _2303 = _1268;
              _2304 = _1340;
              _2305 = _1258;
              _2306 = _1259;
              _2307 = _1260;
            }
          } else {
            _2303 = _1268;
            _2304 = _1340;
            _2305 = _1258;
            _2306 = _1259;
            _2307 = _1260;
          }
        }
        _2314 = (half)(half(_2303));
        _2315 = (half)(half(_2304));
        _2316 = (half)(half(_2305));
        _2317 = (half)(half(_2306));
        _2318 = (half)(half(_2307));
        _2319 = _2077;
      } else {
        _2314 = _453;
        _2315 = _454;
        _2316 = _455;
        _2317 = _456;
        _2318 = _457;
        _2319 = _1994;
      }
    } else {
      _2314 = _453;
      _2315 = _454;
      _2316 = _455;
      _2317 = _456;
      _2318 = _457;
      _2319 = _1994;
    }
    half4 _2321 = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_425) {
      _2327 = __3__36__0__0__g_sceneNormal.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2343 = min(1.0f, ((((float)((uint)((uint)(_2327.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2344 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2327.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2345 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2327.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2347 = rsqrt(dot(float3(_2343, _2344, _2345), float3(_2343, _2344, _2345)));  // [sem: invLength]
      _2355 = (half)(half(_2347 * _2343));
      _2356 = (half)(half(_2347 * _2344));
      _2357 = (half)(half(_2347 * _2345));
    } else {
      _2355 = _276;
      _2356 = _277;
      _2357 = _278;
    }
    _2360 = (_sunDirection.y > 0.0f);
    if ((_2360) || ((!(_2360)) && (_sunDirection.y > _moonDirection.y))) {
      _2372 = _sunDirection.x;
      _2373 = _sunDirection.y;
      _2374 = _sunDirection.z;
    } else {
      _2372 = _moonDirection.x;
      _2373 = _moonDirection.y;
      _2374 = _moonDirection.z;
    }
    if ((_2360) || ((!(_2360)) && (_sunDirection.y > _moonDirection.y))) {
      _2394 = _precomputedAmbient7.y;
    } else {
      _2394 = ((0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)) * _precomputedAmbient7.w);
    }
    _2401 = _viewPos.x + _419;
    _2403 = (_earthRadius + _420) + _viewPos.y;
    _2404 = _viewPos.z + _421;
    _2410 = sqrt(((_2401 * _2401) + (_2403 * _2403)) + (_2404 * _2404));
    _2415 = dot(float3((_2401 / _2410), (_2403 / _2410), (_2404 / _2410)), float3(_2372, _2373, _2374));
    _2421 = min(max(((_2410 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _2429 = max(_2421, 0.0f);
    _2436 = (-0.0f - sqrt((_2429 + (_earthRadius * 2.0f)) * _2429)) / (_2429 + _earthRadius);
    if (_2415 > _2436) {
      _2459 = ((exp2(log2(saturate((_2415 - _2436) / (1.0f - _2436))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2459 = ((exp2(log2(saturate((_2436 - _2415) / (_2436 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _2463 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2421 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2459), 0.0f);
    _2485 = ((_2463.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _2503 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _2463.x) + _2485) * -1.442695f);
    _2504 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _2463.x) + _2485) * -1.442695f);
    _2505 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _2463.x) + _2485) * -1.442695f);
    _2521 = sqrt(_1327);
    _2529 = (_cloudAltitude - (max(((_2521 * _2521) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _2541 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2373 > 0.0f))) - (int)((int)(uint)((int)(_2373 < 0.0f)))))) * 0.5f))) + _2529;
    if (_420 < _2529) {
      _2544 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2372, _2373, _2374));
      _2550 = select((abs(_2544) < 1e-08f), 1e+08f, ((_2541 - dot(float3(0.0f, 1.0f, 0.0f), float3(_419, _420, _421))) / _2544));
      _2556 = ((_2550 * _2372) + _419);
      _2557 = _2541;
      _2558 = ((_2550 * _2374) + _421);
    } else {
      _2556 = _419;
      _2557 = _420;
      _2558 = _421;
    }
    _2578 = saturate(abs(_2373) * 4.0f);  // [sem: expr_sat]
    _2580 = (_2578 * _2578) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2556 * 5e-05f) + 0.5f), ((_2557 - _2529) / _cloudThickness), ((_2558 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _2587 = ((1.0f - _2580) * saturate(((_420 - _cloudThickness) - _2529) * 0.1f)) + _2580;
    _2588 = _2587 * (((_2504 * 0.33951f) + (_2503 * 0.61312f)) + (_2505 * 0.04737f));
    _2589 = _2587 * (((_2504 * 0.91636f) + (_2503 * 0.0702f)) + (_2505 * 0.01345f));
    _2590 = _2587 * (((_2504 * 0.10958f) + (_2503 * 0.02062f)) + (_2505 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2606 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2588 * _2394)
                : ((((_2588 * 0.61312f) + (_2589 * 0.33951f)) + (_2590 * 0.04737f)) * _2394);
    _2607 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2589 * _2394)
                : ((((_2588 * 0.0702f) + (_2589 * 0.91636f)) + (_2590 * 0.01345f)) * _2394);
    _2608 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2590 * _2394)
                : ((((_2588 * 0.02062f) + (_2589 * 0.10958f)) + (_2590 * 0.8698f)) * _2394);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    // RenoDX: >>> [Patch: DawnDuskDirectLightTint] [Version: 1.16.00]
    // Description: Applies the weather-driven dawn/dusk hue shift to the active sun or moon colour. Vanilla
    //              reddens direct light only through atmospheric transmittance, which leaves twilight
    //              sunlight closer to neutral than the sky it arrives through, so lit surfaces read cool
    //              against a warm horizon. This shifts the direct light in LMS toward the current dawn/dusk
    //              weather preset. The helper attenuates that shift to a tenth of the inscatter shift
    //              because direct light is high energy and feeds the BRDF on every surface, and it clamps
    //              the result to non-negative.
    //              Placed immediately before the Purkinje shift and after the native cloud and atmosphere
    //              transforms, so the ordering is physical: the atmosphere colours the light, then the
    //              scotopic response reacts to the light that actually arrives. It is also before the scene
    //              shadow and ambient-occlusion channels are consumed, matching the Purkinje placement.
    //              Triple-gated and inert by default: DAWN_DUSK_IMPROVEMENTS here, the helper returns its
    //              input unchanged when DawnDuskFactor is 0 (outside the twilight window) or when the
    //              weather preset is identity, and CUSTOM_WEATHER_EDITING additionally requires Ray
    //              Reconstruction (shared.h). Off is bit-exact vanilla.
    if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
      float3 _rndx_dd_direct = WeatherDirectLightCorrection(
          float3(_2606, _2607, _2608), DawnDuskFactor(_sunDirection.y));
      _2606 = _rndx_dd_direct.x;
      _2607 = _rndx_dd_direct.y;
      _2608 = _rndx_dd_direct.z;
    }
    // RenoDX: <<< [Patch: DawnDuskDirectLightTint]
    // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 1.16.00]
    // Description: Applies the scotopic direct-light shift only after the active sun or moon color has
    //              passed through the native cloud and atmosphere transforms and before scene shadow or
    //              ambient-occlusion channels are consumed. The moon predicate reuses the native
    //              sun-above-horizon selector and the shader's sun-versus-moon elevation rule.
    //              The explicit feature gate performs no RGB write when disabled; the helper repeats the
    //              same gate and returns its input for all inactive cases.
    if (PURKINJE_EFFECT == 1.f) {
      bool _rndx_purkinje_is_moon = !_2360 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2606, _2607, _2608), _sunDirection.y, _rndx_purkinje_is_moon);
      _2606 = _rndx_purkinje_light.x;
      _2607 = _rndx_purkinje_light.y;
      _2608 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2611 = float(_2321.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2612 = float(_2321.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2613 = float(_2321.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_339) || !(((uint)_110 < (uint)20) || (_110 == 107))) {
      _2621 = (_110 == 20);
    } else {
      _2621 = true;
    }
    if (_110 == 19) {
      _2630 = true;
      _2633 = _2630;
      _2634 = (_110 == 106);
    } else {
      _2624 = (_110 == 107);
      if (!((_200 == 26) || (_1496 || (_110 == 28)))) {
        _2630 = _2624;
        _2633 = _2630;
        _2634 = (_110 == 106);
      } else {
        _2633 = _2624;
        _2634 = true;
      }
    }
    _2635 = float(_2355);
    _2636 = float(_2356);
    _2637 = float(_2357);
    if (_110 == 97) {
      _2648 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_92, _94, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2648 = _110;
    }
    _2653 = float(saturate(_198));
    _2654 = _2653 * _2653;
    _2655 = _2654 * _2654;
    _2656 = _2655 * _2655;
    _2667 = ((_2656 * _2656) * select((_304 || (_2633 || _2634)), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _97), (_bufferSizeAndInvSize.w * _98)), 0.0f))).y);
    _2672 = _2635 - (_2667 * _2635);
    _2673 = (_2667 * (1.0f - _2636)) + _2636;
    _2674 = _2637 - (_2667 * _2637);
    _2676 = rsqrt(dot(float3(_2672, _2673, _2674), float3(_2672, _2673, _2674)));  // [sem: invLength]
    _2677 = _2672 * _2676;
    _2678 = _2673 * _2676;
    _2679 = _2674 * _2676;
    if ((_2360) || ((!(_2360)) && (_sunDirection.y > _moonDirection.y))) {
      _2691 = _sunDirection.x;
      _2692 = _sunDirection.y;
      _2693 = _sunDirection.z;
    } else {
      _2691 = _moonDirection.x;
      _2692 = _moonDirection.y;
      _2693 = _moonDirection.z;
    }
    _2694 = _2606 * _lightingParams.x;
    _2695 = _2607 * _lightingParams.x;
    _2696 = _2608 * _lightingParams.x;
    _2697 = _2691 - _461;
    _2698 = _2692 - _463;
    _2699 = _2693 - _465;
    _2701 = rsqrt(dot(float3(_2697, _2698, _2699), float3(_2697, _2698, _2699)));  // [sem: invLength]
    _2702 = _2701 * _2697;
    _2703 = _2701 * _2698;
    _2704 = _2701 * _2699;
    _2705 = dot(float3(_2635, _2636, _2637), float3(_2691, _2692, _2693));
    _2706 = dot(float3(_2677, _2678, _2679), float3(_2691, _2692, _2693));
    _2708 = saturate(dot(float3(_2635, _2636, _2637), float3(_462, _464, _466)));  // [sem: expr_sat]
    _2710 = saturate(dot(float3(_2677, _2678, _2679), float3(_2702, _2703, _2704)));  // [sem: expr_sat]
    _2713 = saturate(dot(float3(_2691, _2692, _2693), float3(_2702, _2703, _2704)));  // [sem: expr_sat]
    _2715 = float(max(0.010002136h, _2315));
    _2716 = saturate(_2705);  // [sem: _2705_sat]
    // RenoDX: >>> [Patch: MaterialSpecularAA] [Version: 1.16.00]
    // Description: Squaring the raw material roughness here produces the GGX alpha used by every
    //              direct-light specular branch below. On surfaces whose shading normal varies rapidly
    //              within a pixel, a low roughness leaves the specular lobe narrower than the pixel
    //              footprint, which shimmers and crawls under camera motion. This block widens the
    //              roughness first using a normal-derivative (NDF) filter driven by the current
    //              shading normal, so the lobe covers at least the pixel footprint. Gated by
    //              SPECULAR_AA; at 0 the filtered roughness is the unmodified material roughness and
    //              the squared value below is unchanged. `_rndx_spec_rough` is also reused by the
    //              diffraction hook further down.
    float _rndx_spec_rough = _2715;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2677, _2678, _2679), _2715, SPECULAR_AA);
    }
    _2717 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2718 = _2717 * _2717;
    _2719 = 1.0f - _2718;
    _2720 = 1.0f - _2713;
    _2721 = _2720 * _2720;
    _2724 = ((_2721 * _2721) * _2720) + _2713;
    _2725 = 1.0f - _2716;
    _2726 = _2725 * _2725;
    _2731 = 1.0f - _2708;
    _2732 = _2731 * _2731;
    // [sem: expr_sat]
    // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
    // Description: Replaces the vanilla direct-light diffuse scalar with the RenoDX diffuse BRDF
    //              when a non-default diffuse model is selected. The vanilla expression is a
    //              Lambert term with a fitted multi-scatter/retro-reflection correction; the
    //              replacement is an energy-conserving rough-diffuse model that additionally
    //              depends on the light-view angle, which keeps rough dielectrics from losing
    //              energy at grazing angles. With DIFFUSE_BRDF_MODE below 1 the else branch runs
    //              the vanilla expression unchanged.
    if (DIFFUSE_BRDF_MODE >= 1.0f) {
      float _eon_LdotV = dot(float3(_2691, _2692, _2693), float3(_462, _464, _466));
      _2760 = _2716 * EON_DiffuseScalar(_2716, _2708, _eon_LdotV, _2715);
    } else {
      _2760 = saturate((_2716 * 0.31830987f) * ((((((1.0f - ((_2726 * _2726) * (_2725 * 0.75f))) * (1.0f - ((_2732 * _2732) * (_2731 * 0.75f)))) - _2724) * saturate((_2719 * 2.2f) + -0.5f)) + _2724) + ((exp2(-0.0f - (max(((_2719 * 73.2f) + -21.2f), 8.9f) * sqrt(_2710))) * _2713) * ((((_2719 * 34.5f) + -59.0f) * _2719) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2761 = _2648 & 126;
    bool __branch_chain_2690;
    if ((_2648 == 98) || (_2761 == 96)) {
      _2772 = true;
      __branch_chain_2690 = true;
    } else {
      if ((uint)((int)(_2648) + (int)(-105)) < (uint)2) {
        _2772 = _178;
        __branch_chain_2690 = true;
      } else {
        if (!((uint)((int)(_2648) + (int)(-11)) < (uint)9)) {
          _2772 = false;
          __branch_chain_2690 = true;
        } else {
          __branch_chain_2690 = false;
        }
      }
    }
    if (__branch_chain_2690) {
      if ((_2648 == 65) || ((_2648 == 107) || _2772)) {
        _2780 = 0.0f;
      } else {
        _2780 = float(_2314);
      }
    } else {
      _2780 = 0.0f;
    }
    _2781 = (_2648 == 52);
    _2782 = float(_2316);
    _2783 = float(_2317);
    _2784 = float(_2318);
    if (_2781) {
      _2791 = saturate(((_2783 + _2782) + _2784) * 1.2f);  // [sem: expr_sat]
    } else {
      _2791 = 1.0f;  // [sem: expr_sat]
    }
    _2797 = (0.7f / min(max(max(max(_2782, _2783), _2784), 0.01f), 0.7f)) * _2791;
    _2807 = (((_2797 * _2782) + -0.04f) * _2780) + 0.04f;
    _2808 = (((_2797 * _2783) + -0.04f) * _2780) + 0.04f;
    _2809 = (((_2797 * _2784) + -0.04f) * _2780) + 0.04f;
    _2810 = float(_2315);
    _2811 = (_2761 == 64);
    _2814 = ((((int)(uint)(_2811)) & _2002) == 0);
    if (_2814) {
      _2826 = saturate(exp2((_2810 * _2810) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2826 = select((_cavityParams.z > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2827 = select(_2021, 1.0f, _2826);
    if (_2811) {
      _2833 = (_2827 * _2807);
      _2834 = (_2827 * _2808);
      _2835 = (_2827 * _2809);
    } else {
      _2833 = _2807;
      _2834 = _2808;
      _2835 = _2809;
    }
    _2838 = saturate(1.0f - saturate(dot(float3(_462, _464, _466), float3(_2702, _2703, _2704))));  // [sem: expr_sat]
    _2839 = _2838 * _2838;
    _2841 = (_2839 * _2839) * _2838;
    _2844 = _2841 * saturate(_2834 * 50.0f);
    _2845 = 1.0f - _2841;
    if (!_304) {
      _2853 = saturate(_2706);  // [sem: _2706_sat]
      _2854 = 1.0f - _2717;
      _2866 = (((_2718 * _2710) - _2710) * _2710) + 1.0f;
      _2870 = (_2718 / ((_2866 * _2866) * 3.1415927f)) * (0.5f / ((((_2854 * _2708) + _2717) * _2706) + (((_2854 * _2706) + _2717) * _2708)));
      _2884 = ((_2853 * _2611) * max((_2870 * ((_2845 * _2833) + _2844)), 0.0f));
      _2885 = ((_2853 * _2612) * max((_2870 * ((_2845 * _2834) + _2844)), 0.0f));
      _2886 = ((_2853 * _2613) * max((_2870 * ((_2845 * _2835) + _2844)), 0.0f));
    } else {
      _2884 = 0.0f;
      _2885 = 0.0f;
      _2886 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2780 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2710, _2708, _rndx_spec_rough,
          float2(_102, _103), _114,
          float3(_2702, _2703, _2704),
          float3(_2677, _2678, _2679),
          float3(_2782, _2783, _2784));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2780);
      _2884 *= _rndx_dMod.x;
      _2885 *= _rndx_dMod.y;
      _2886 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2716, _2713, _2710, SMOOTH_TERMINATOR, 0.5f);
      _2760 *= _rndx_c2;
      _2884 *= _rndx_c2;
      _2885 *= _rndx_c2;
      _2886 *= _rndx_c2;
    }
    // RenoDX: <<< [Patch: MaterialSmoothTerminator]
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Vanilla shades foliage stencil materials (stencil ids 12..18) with an opaque
    //              diffuse lobe, so leaves lit from behind go black instead of glowing. This block
    //              adds a back-lit transmission term for those materials during direct diffuse
    //              lighting: the _rndx_foliageTrans* accumulators declared here hold the light that
    //              the helper reports passing through the leaf, which is added into the direct
    //              diffuse output at the [Patch: FoliageTransmission] add-back block below, plus a
    //              replacement scale for the front-facing diffuse lobe so total energy stays
    //              bounded. When the helper reports no scale, a wrapped-diffuse fallback derived
    //              from the raw N.L is used instead. Gated by FOLIAGE_TRANSMISSION; at 0 the
    //              transmission accumulators stay zero and the vanilla diffuse term is untouched.
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_110 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_462, _464, _466),
          float3(_2691, _2692, _2693),
          float3(_2635, _2636, _2637),
          _2705,
          float3(_2782, _2783, _2784),
          float3(_2611, _2612, _2613),
          float3(_2694, _2695, _2696),
          FOLIAGE_TRANSMISSION_THICKNESS);

      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;

      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _2760 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _2760 = max(0.0f, (_2705 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_2621 || (_2761 == 6)) {
      _2895 = ((max(0.0f, (0.3f - _2705)) * 0.23190688f) + _2760);
    } else {
      _2895 = _2760;
    }
    _2902 = ((_2611 * _2895) * _2694) + (_1249 * _1191);
    _2903 = ((_2612 * _2895) * _2695) + (_1250 * _1191);
    _2904 = ((_2613 * _2895) * _2696) + (_1251 * _1191);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _2902 += _rndx_foliageTransR;
    _2903 += _rndx_foliageTransG;
    _2904 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2907 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2907)) + (uint)((uint)(_92)))) | (int)((int)((uint)((uint)(_2907)) + (uint)((uint)(_94))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_92) >> 5), ((int)(_94) >> 5))] = float4((half)(half(_2902)), (half)(half(_2903)), (half)(half(_2904)), 1.0f);
    }
    _2922 = ((uint)(_2648 & 24) > (uint)23);
    if (_2814) {
      _2939 = saturate(exp2((_2810 * _2810) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2939 = select((_cavityParams.z > 0.0f), select(_179, 0.0f, _451), 1.0f);  // [sem: expr_sat]
    }
    _2957 = select(_2811, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _2939) * select((_178 && _2922), (1.0f - _451), 1.0f)));
    _2961 = min(60000.0f, (_2957 * (((((_2035.x * _2028) + _2035.y) * _1980) * _2046) - min(0.0f, (-0.0f - (_2694 * _2884))))));
    _2962 = min(60000.0f, (_2957 * (((((_2035.x * _2029) + _2035.y) * _1981) * _2046) - min(0.0f, (-0.0f - (_2695 * _2885))))));
    _2963 = min(60000.0f, (_2957 * (((((_2035.x * _2030) + _2035.y) * _1982) * _2046) - min(0.0f, (-0.0f - (_2696 * _2886))))));
    _2966 = 1.0f - _renderParams.x;
    _2973 = half((_renderParams.x * _2782) + _2966);
    _2974 = half((_renderParams.x * _2783) + _2966);
    _2975 = half((_renderParams.x * _2784) + _2966);
    if (_2811 && (_renderParams2.x == 0.0f)) {
      _2991 = (half)(exp2((half)((half)(log2(_2973)) * 0.5h)));
      _2992 = (half)(exp2((half)((half)(log2(_2974)) * 0.5h)));
      _2993 = (half)(exp2((half)((half)(log2(_2975)) * 0.5h)));
    } else {
      _2991 = _2973;
      _2992 = _2974;
      _2993 = _2975;
    }
    _2994 = float(_2991);
    _2995 = float(_2992);
    _2996 = float(_2993);
    if (_2781) {
      _3003 = saturate(((_2995 + _2994) + _2996) * 1.2f);  // [sem: expr_sat]
    } else {
      _3003 = 1.0f;  // [sem: expr_sat]
    }
    _3004 = float(_2314);
    _3010 = (0.7f / min(max(max(max(_2994, _2995), _2996), 0.01f), 0.7f)) * _3003;
    _3017 = ((_3010 * _2994) + -0.04f) * _3004;
    _3018 = ((_3010 * _2995) + -0.04f) * _3004;
    _3019 = ((_3010 * _2996) + -0.04f) * _3004;
    _3020 = _3017 + 0.04f;
    _3021 = _3018 + 0.04f;
    _3022 = _3019 + 0.04f;
    _3026 = (_3020 * _2035.x) + _2035.y;
    _3027 = (_3021 * _2035.x) + _2035.y;
    _3028 = (_3022 * _2035.x) + _2035.y;
    _3030 = (1.0f - _2035.y) - _2035.x;
    _3037 = ((0.96f - _3017) * 0.04761905f) + _3020;
    _3038 = ((0.96f - _3018) * 0.04761905f) + _3021;
    _3039 = ((0.96f - _3019) * 0.04761905f) + _3022;
    _3056 = saturate(1.0f - _2319);  // [sem: expr_sat]
    _3057 = (((_3026 * _3037) / (1.0f - (_3037 * _3030))) * _3030) * _3056;
    _3058 = (((_3027 * _3038) / (1.0f - (_3038 * _3030))) * _3030) * _3056;
    _3059 = (((_3028 * _3039) / (1.0f - (_3039 * _3030))) * _3030) * _3056;
    _3070 = float(1.0h - _2314);
    _3080 = half(((_2994 * _3070) * saturate((1.0f - _3057) - _3026)) + _3057);
    _3081 = half(((_2995 * _3070) * saturate((1.0f - _3058) - _3027)) + _3058);
    _3082 = half(((_2996 * _3070) * saturate((1.0f - _3059) - _3028)) + _3059);
    _3087 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x) * 0.31830987f;
    _3097 = ((_3087 * _2606) + _2902) * float(_3080);
    _3098 = ((_3087 * _2607) + _2903) * float(_3081);
    _3099 = ((_3087 * _2608) + _2904) * float(_3082);
    _3103 = _3097 + (_2961 * _3004);
    _3104 = _3098 + (_2962 * _3004);
    _3105 = _3099 + (_2963 * _3004);
    if (!(((_122 || _124) || _126) || _128)) {
      _3107 = QuadReadLaneAt(_3103, 0);
      _3108 = QuadReadLaneAt(_3104, 0);
      _3109 = QuadReadLaneAt(_3105, 0);
      _3110 = QuadReadLaneAt(_3103, 1);
      _3111 = QuadReadLaneAt(_3104, 1);
      _3112 = QuadReadLaneAt(_3105, 1);
      _3116 = QuadReadLaneAt(_3103, 2);
      _3117 = QuadReadLaneAt(_3104, 2);
      _3118 = QuadReadLaneAt(_3105, 2);
      _3122 = QuadReadLaneAt(_3103, 3);
      _3123 = QuadReadLaneAt(_3104, 3);
      _3124 = QuadReadLaneAt(_3105, 3);
      _3132 = ((((_3110 + _3107) + _3116) + _3122) * 0.25f);
      _3133 = ((((_3111 + _3108) + _3117) + _3123) * 0.25f);
      _3134 = ((((_3112 + _3109) + _3118) + _3124) * 0.25f);
    } else {
      _3132 = _3103;
      _3133 = _3104;
      _3134 = _3105;
    }
    [branch]
    if ((((int)(_94) | (int)(_92)) & 1) == 0) {
      _3139 = dot(float3(_3132, _3133, _3134), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_92) >> 1), ((int)(_94) >> 1))] = float4(min(60000.0f, _3132), min(60000.0f, _3133), min(60000.0f, _3134), min(60000.0f, select((_1054 != 0), (-0.0f - _3139), _3139)));
    }
    if (_2922) {
      _3160 = ((_2314 == 0.0h) && (((_3080 < 0.010002136h) && (_3081 < 0.010002136h)) && (_3082 < 0.010002136h)));
    } else {
      _3160 = false;
    }
    if ((_2922 || ((_2648 == 96) || ((_2648 == 53) || ((_2648 & 124) == 64)))) || ((!(_2922 || ((_2648 == 96) || ((_2648 == 53) || ((_2648 & 124) == 64))))) && ((_114 <= 10.0f) && ((uint)((int)(_2648) + (int)(-97)) < (uint)2)))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_92, _94)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2961)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2962)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2963)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1994)))))));
      _3196 = _3097;
      _3197 = _3098;
      _3198 = _3099;
    } else {
      _3196 = (_3097 + _2961);
      _3197 = (_3098 + _2962);
      _3198 = (_3099 + _2963);
    }
    _3199 = min(60000.0f, _3196);
    _3200 = min(60000.0f, _3197);
    _3201 = min(60000.0f, _3198);
    if (!_119) {
      [branch]
      if (_3160) {
        _3206 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].x;
        _3207 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].y;
        _3208 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].z;
        _3213 = (_3206 + _3199);
        _3214 = (_3207 + _3200);
        _3215 = (_3208 + _3201);
      } else {
        _3213 = _3199;
        _3214 = _3200;
        _3215 = _3201;
      }
      if (!(_renderParams.y == 0.0f)) {
        _3224 = dot(float3(_3213, _3214, _3215), float3(0.212671f, 0.71516f, 0.072169f));
        _3225 = min((max(0.01f, _exposure3.w) * 4096.0f), _3224);
        _3229 = max(1e-09f, _3224);
        _3234 = ((_3225 * _3213) / _3229);
        _3235 = ((_3225 * _3214) / _3229);
        _3236 = ((_3225 * _3215) / _3229);
      } else {
        _3234 = _3213;
        _3235 = _3214;
        _3236 = _3215;
      }
      // RenoDX: >>> [Patch: FoliageFinalAO] [Version: 1.16.00]
      // Description: Applies RenoDX foliage ambient-occlusion darkening to the final direct-lit scene
      //              color for foliage stencil materials (stencil ids 12..18). Vanilla leaves the
      //              direct sun contribution on foliage almost entirely unoccluded, so dense canopies
      //              read flat and over-bright. The screen-space AO term is blended in proportionally
      //              to how directly lit the pixel is, taken from the shadow-map colour, so already
      //              shadowed foliage is not darkened twice. Gated by FOLIAGE_AO_STRENGTH; at 0 the
      //              block does not execute, and the lerp keeps the multiplier at exactly 1.0 for
      //              fully shadowed pixels.
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_110 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_360.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _3234 *= _rndx_ao;
        _3235 *= _rndx_ao;
        _3236 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_92, _94)] = float4(_3234, _3235, _3236, 1.0f);
    }
  }
}
