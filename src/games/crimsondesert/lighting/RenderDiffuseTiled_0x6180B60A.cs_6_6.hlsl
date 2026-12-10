// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t140, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t141, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t142, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t40, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t228, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t197, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t61, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t160, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t162, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t72, space36);

Texture2D<half4> __3__36__0__0__g_sceneDiffuse : register(t73, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t74, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t178, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t75, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t77, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t59, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t64, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t80, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t62, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t84, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t85, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t66, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t19, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t86, space36);

Texture2D<float> __3__36__0__0__g_caustic : register(t87, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t21, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t25, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t68, space36);

Texture2D<float3> __3__36__0__0__g_glareSourceSpecularPrev : register(t93, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u12, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u13, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u14, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u15, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u20, space38);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b39, space35) {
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
  float3 _weatherConstantBufferDummy : packoffset(c007.y);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b28, space35) {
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
  float _underwaterExtinctionStartDepth : packoffset(c015.x);
  float _underwaterExtinctionEndDepth : packoffset(c015.y);
  float _underwaterLightExtinction : packoffset(c015.z);
  float _inverseExposureBoostMax : packoffset(c015.w);
  float4 _underwatertExtinctionScale : packoffset(c016.x);
  float4 _heightFogNoiseRange_reserved : packoffset(c017.x);
};

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b29, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b38, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b35, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
};

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b32, space35) {
  struct {
    float4 _clothLightingCategory;
    float4 _clothLightingParameter[8];
    float4 _colorPresetInfo;
    uint4 _colorPresetParameter[16];
    float4 _debugOption;
  } __3__35__0__0__MaterialParameterPresetTableConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[27] : packoffset(c0);
  uint4 __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw_uint[27] : packoffset(c0);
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
  uint _enableSpecularBlur : packoffset(c005.y);
  uint2 _glareSourceSpecularSize : packoffset(c005.z);
  float _glareSourceSpecularHistoryWeight : packoffset(c006.x);
};

SamplerState __3__40__0__0__g_sampler : register(s1, space40);

SamplerState __3__40__0__0__g_samplerClamp : register(s3, space40);

SamplerState __3__40__0__0__g_samplerPoint : register(s4, space40);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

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
  int _73;
  int _74;
  int4 _82;
  int _83;
  int _84;
  int _85;
  int _86;
  int _92;
  int _96;
  uint _102;
  uint _104;
  float _105;
  float _106;
  float _107;
  float _108;
  float _110;
  float _111;
  float _112;
  float _113;
  float _115;
  uint2 _118;
  int _120;
  float _122;
  float _123;
  float _124;
  bool _129;
  float _130;
  float _131;
  bool _132;
  float _133;
  bool _134;
  float _135;
  bool _136;
  float _137;
  bool _138;
  half _279;
  half _280;
  half _281;
  half _282;
  half _283;
  half _321;
  half _322;
  half _323;
  half _324;
  float _349;
  float _350;
  float _351;
  bool _367;
  float _449;
  float _450;
  float _451;
  float _452;
  float _486;
  float _487;
  float _488;
  float _489;
  int _495;
  half _496;
  float _497;
  float _498;
  float _499;
  float _500;
  float _528;
  half _529;
  float _538;
  float _557;
  float _558;
  float _565;
  float _566;
  float _567;
  float _568;
  half _569;
  float _571;
  float _572;
  float _573;
  float _574;
  half _575;
  half _584;
  float _606;
  float _925;
  float _939;
  half _940;
  float _941;
  float _942;
  float _943;
  int _944;
  float _945;
  float _946;
  float _947;
  bool _971;
  bool _972;
  bool _975;
  bool _976;
  bool _977;
  float _995;
  float _1006;
  float _1007;
  half _1017;
  half _1018;
  half _1019;
  half _1020;
  half _1021;
  float _1022;
  float _1023;
  float _1035;
  bool _1058;
  float _1067;
  float _1108;
  float _1109;
  float _1200;
  float _1278;
  float _1459;
  float _1460;
  float _1461;
  float _1462;
  int _1463;
  float _1626;
  int _1627;
  float _1684;
  float _1724;
  float _1811;
  float _1812;
  float _1813;
  float _1814;
  float _1816;
  float _1817;
  float _1818;
  float _1819;
  float _1823;
  float _1824;
  float _1825;
  float _1826;
  float _1827;
  float _1853;
  half _1879;
  bool _1894;
  half _1937;
  int _1938;
  float _1939;
  float _1940;
  float _1941;
  float _1959;
  float _2063;
  float _2082;
  float _2086;
  float _2110;
  float _2216;
  bool _2217;
  float _2218;
  float _2235;
  float _2244;
  float _2261;
  float _2376;
  int _2377;
  int _2378;
  float _2379;
  float _2380;
  float _2381;
  float _2382;
  float _2544;
  float _2545;
  float _2546;
  float _2547;
  float _2628;
  float _2641;
  float _2642;
  float _2643;
  float _2697;
  float _2698;
  float _2762;
  float _2763;
  float _2764;
  float _2833;
  float _2834;
  float _2835;
  float _2850;
  float _2851;
  float _2852;
  float _2853;
  float _2854;
  bool _2916;
  bool _2917;
  float _2955;
  float _2956;
  float _2957;
  float _2958;
  float _3024;
  float _3027;
  float _3028;
  float _3029;
  float _3030;
  float _3065;
  float _3066;
  float _3067;
  float _3082;
  float _3083;
  float _3084;
  float _3085;
  float _3114;
  float _3115;
  float _3116;
  float _3117;
  float _3118;
  half _3125;
  half _3126;
  half _3127;
  half _3128;
  half _3129;
  float _3130;
  float _3136;
  half _3137;
  half _3138;
  half _3139;
  half _3140;
  half _3141;
  float _3142;
  float _3143;
  float _3144;
  float _3145;
  float _3146;
  float _3147;
  half _3184;
  half _3185;
  half _3186;
  float _3201;
  float _3202;
  float _3203;
  float _3227;
  float _3261;
  float _3285;
  float _3350;
  float _3448;
  float _3449;
  float _3450;
  bool _3518;
  bool _3539;
  bool _3541;
  bool _3542;
  float _3565;
  int _3566;
  float _3567;
  float _3568;
  float _3569;
  float _3570;
  float _3617;
  float _3618;
  float _3655;
  float _3662;
  float _3663;
  float _3664;
  bool _3690;
  bool _3693;
  bool _3694;
  float _3711;
  float _3712;
  float _3713;
  float _3753;
  float _3895;
  float _4061;
  float _4062;
  float _4063;
  float _4064;
  float _4065;
  float _4066;
  float _4067;
  float _4068;
  float _4069;
  float _4241;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4249;
  float _4339;
  float _4340;
  float _4341;
  float _4380;
  float _4381;
  float _4382;
  float _4385;
  float _4386;
  float _4387;
  float _4413;
  float _4414;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4486;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4525;
  float _4526;
  float _4527;
  float _4528;
  float _4529;
  float _4530;
  float _4531;
  float _4532;
  float _4533;
  float _4534;
  float _4535;
  float _4547;
  float _4548;
  float _4549;
  float _4561;
  float _4562;
  float _4563;
  float _4877;
  float _4903;
  float _4904;
  float _4905;
  float _4906;
  float _4907;
  float _4908;
  float _4909;
  float _4910;
  float _4911;
  float _4922;
  float _4923;
  float _4924;
  float _4925;
  float _4926;
  float _4927;
  float _4928;
  float _4929;
  float _4930;
  float _4931;
  float _4932;
  float _4933;
  float _4947;
  float _4948;
  float _5063;
  float _5064;
  float _5065;
  float _5066;
  float _5067;
  float _5068;
  float _5069;
  float _5070;
  float _5071;
  float _5115;
  float _5137;
  half _5198;
  float _5199;
  float _5237;
  float _5238;
  float _5333;
  float _5334;
  float _5335;
  bool _5362;
  half _5363;
  half _5364;
  half _5365;
  float _5427;
  float _5428;
  float _5429;
  float _5468;
  float _5469;
  float _5470;
  float _5513;
  float _5514;
  float _5515;
  float _5638;
  float _5639;
  float _5640;
  bool _5652;
  float _5694;
  float _5695;
  float _5696;
  float _5716;
  float _5717;
  float _5718;
  float _5733;
  float _5734;
  float _5735;
  float _5754;
  float _5755;
  float _5756;
  bool _145;
  uint4 _147;
  float4 _153;
  half _162;
  half _166;
  half _171;
  half _175;
  half _180;
  half _184;
  uint _187;
  bool _188;
  bool _189;
  float _199;
  float _200;
  float _201;
  float _203;
  half _207;
  half _208;
  half _209;
  int _210;
  half _224;
  half _225;
  float _230;
  float _231;
  float _235;
  float _237;
  float _244;
  float _245;
  float _246;
  float _248;
  float _251;
  float _252;
  float _253;
  float _254;
  float _261;
  float _262;
  float _263;
  half _285;
  half _289;
  half _290;
  half _291;
  half _307;
  half _308;
  half _309;
  half4 _326;
  float _330;
  float _331;
  float _332;
  float _334;
  bool _335;
  half4 _338;
  float4 _353;
  bool _375;
  float _376;
  float _377;
  float _378;
  float _380;
  float _382;
  float _384;
  float _385;
  float _386;
  float _387;
  float _389;
  float _390;
  float _391;
  float _392;
  float _394;
  float _395;
  float _396;
  float _397;
  float _399;
  float _400;
  float _401;
  float _402;
  float _418;
  float _419;
  float _420;
  float _421;
  float _423;
  float _424;
  float _425;
  float _426;
  bool _429;
  bool _430;
  bool _432;
  bool _436;
  float4 _443;
  uint _471;
  int _473;
  float4 _480;
  float _481;
  float _482;
  float _491;
  bool _502;
  bool _503;
  bool _504;
  int _507;
  float _510;
  float _513;
  float _541;
  float _542;
  float _544;
  float _545;
  float _546;
  float _560;
  float _577;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _590;
  float _591;
  float _593;
  int _597;
  int _601;
  float _607;
  float _611;
  float _612;
  float _613;
  float _614;
  float _618;
  float _624;
  float _626;
  float _628;
  float _630;
  float _631;
  float _633;
  float _634;
  float _635;
  float _636;
  float _640;
  float _641;
  float _652;
  float _657;
  float _658;
  float _662;
  float _663;
  float _667;
  float _679;
  float _683;
  float _705;
  float _715;
  float _716;
  float _717;
  float _726;
  float2 _735;
  float2 _738;
  float2 _741;
  float _746;
  float _747;
  float _748;
  float _749;
  float _750;
  float _751;
  float _752;
  float _753;
  float _754;
  float _755;
  float _756;
  float _757;
  float _758;
  float _759;
  float _760;
  float _761;
  float _762;
  float _763;
  float _773;
  float _774;
  float _775;
  float _776;
  float _777;
  float _778;
  float _786;
  float _787;
  float _788;
  float _789;
  float _791;
  float _792;
  float _793;
  float _794;
  float _795;
  float _796;
  float _797;
  float _798;
  float _808;
  float _831;
  float _835;
  float _839;
  float _857;
  float _864;
  float _865;
  float _866;
  float _875;
  float _882;
  float _889;
  float _917;
  float _918;
  float _919;
  float _920;
  float _954;
  float _955;
  float _956;
  half2 _958;
  bool _963;
  bool _968;
  bool _982;
  bool _983;
  float _986;
  bool _988;
  bool _990;
  uint _997;
  half _1008;
  bool _1012;
  int _1024;
  bool _1025;
  bool _1026;
  bool _1027;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1036;
  int _1037;
  bool _1038;
  float _1069;
  float _1070;
  float _1071;
  float _1073;
  float _1074;
  float _1075;
  float _1077;
  float _1078;
  float _1079;
  float _1081;
  float _1082;
  float _1083;
  float _1095;
  float2 _1102;
  float _1111;
  float _1113;
  float _1114;
  float _1115;
  float _1116;
  float _1117;
  float _1125;
  float _1127;
  float _1128;
  float _1131;
  float _1132;
  int _1135;
  int _1136;
  float _1137;
  float _1138;
  float _1141;
  float _1142;
  float _1143;
  float _1144;
  int4 _1147;
  int _1170;
  float _1191;
  float _1192;
  float _1193;
  float _1195;
  float _1196;
  float _1197;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1215;
  float _1232;
  float _1233;
  float _1236;
  bool _1251;
  float _1253;
  float _1255;
  bool _1259;
  float _1262;
  float _1263;
  float _1264;
  float _1284;
  float _1286;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  float _1298;
  float _1300;
  float _1313;
  float _1314;
  float _1315;
  float _1316;
  int _1318;
  int _1319;
  int _1320;
  int _1321;
  bool _1343;
  int _1345;
  bool _1347;
  int _1349;
  bool _1351;
  int _1353;
  bool _1355;
  bool _1368;
  bool _1370;
  bool _1379;
  bool _1401;
  int4 _1465;
  float _1484;
  float _1485;
  float _1486;
  float _1488;
  float _1493;
  float _1508;
  float _1509;
  float _1510;
  float _1512;
  float _1517;
  float _1532;
  float _1533;
  float _1534;
  float _1536;
  float _1541;
  float _1556;
  float _1557;
  float _1558;
  float _1560;
  float _1565;
  float _1568;
  float _1585;
  float _1586;
  float _1587;
  float _1588;
  float _1593;
  float _1595;
  float _1597;
  float _1599;
  float _1601;
  float _1602;
  float _1603;
  float _1604;
  int _1607;
  int _1608;
  int _1616;
  int _1618;
  float _1629;
  float _1631;
  float _1634;
  float _1637;
  uint _1638;
  half4 _1640;
  uint _1645;
  half4 _1646;
  half4 _1651;
  half4 _1656;
  float _1661;
  float _1670;
  float _1675;
  float _1686;
  float _1688;
  bool _1689;
  float _1690;
  float4 _1693;
  float _1698;
  float _1701;
  float _1703;
  float _1704;
  float _1705;
  float _1706;
  float _1719;
  float _1765;
  float _1766;
  float _1767;
  float _1783;
  float _1784;
  float _1785;
  float _1790;
  float _1806;
  float _1834;
  float _1835;
  float _1836;
  float _1844;
  float _1845;
  float _1846;
  float _1854;
  float _1860;
  float _1870;
  float _1871;
  float _1872;
  float _1874;
  float _1880;
  bool _1886;
  bool _1896;
  half _1899;
  uint _1922;
  int _1924;
  float4 _1931;
  float _1932;
  float _1933;
  float _1942;
  float _1943;
  float _1947;
  float _1950;
  float _1962;
  float _1963;
  float _1965;
  float _1966;
  float _1967;
  float _1969;
  float _1970;
  float _1971;
  float _1973;
  float _1974;
  float _1975;
  float _1977;
  float _1978;
  float _1979;
  float _1981;
  float _1985;
  float _1989;
  float _1991;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2003;
  float _2004;
  float _2005;
  float _2012;
  int _2014;
  bool _2017;
  float _2019;
  float _2020;
  float _2021;
  float _2022;
  float _2023;
  float _2025;
  float _2028;
  float _2054;
  float _2065;
  float _2071;
  float _2088;
  float _2092;
  float _2096;
  float _2111;
  float _2112;
  float _2125;
  float _2126;
  float _2127;
  float _2128;
  float _2145;
  float _2146;
  float _2147;
  float _2148;
  float _2168;
  float _2184;
  float _2186;
  float _2202;
  float _2219;
  float _2220;
  bool _2222;
  float _2240;
  float _2254;
  float _2262;
  int _2263;
  bool _2264;
  float _2271;
  float _2272;
  float _2275;
  float _2276;
  int _2279;
  int _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  float _2290;
  float _2293;
  float _2296;
  int4 _2312;
  int _2319;
  float _2348;
  float _2349;
  float _2350;
  float _2351;
  uint _2383;
  half4 _2385;
  float _2398;
  uint _2404;
  half4 _2405;
  float _2418;
  half4 _2428;
  float _2441;
  half4 _2451;
  float _2464;
  float _2482;
  float _2483;
  float _2484;
  float _2493;
  float _2502;
  float _2503;
  float _2505;
  float _2512;
  float _2550;
  float _2552;
  float _2559;
  float _2563;
  float _2564;
  float _2571;
  float _2579;
  float _2589;
  float _2590;
  float _2591;
  float _2603;
  float _2608;
  bool _2609;
  int _2611;
  float _2618;
  float _2630;
  bool _2631;
  float _2632;
  float _2633;
  float _2634;
  float _2635;
  float _2645;
  float _2646;
  float _2647;
  bool _2649;
  float _2650;
  float _2651;
  float _2652;
  float2 _2667;
  float2 _2673;
  float _2680;
  float _2681;
  float _2683;
  float _2691;
  float _2693;
  float _2700;
  float _2703;
  float _2704;
  float _2706;
  float _2711;
  float _2712;
  float _2713;
  float _2714;
  float _2715;
  float _2716;
  float4 _2721;
  float _2725;
  float _2726;
  float _2727;
  float _2729;
  float _2733;
  float _2734;
  float _2735;
  float _2737;
  float2 _2750;
  float _2757;
  float _2770;
  float2 _2775;
  float2 _2780;
  float _2784;
  float _2786;
  float _2803;
  float _2807;
  float _2808;
  float _2809;
  float _2816;
  float2 _2840;
  float _2857;
  float _2864;
  float _2865;
  float _2866;
  float _2887;
  float _2889;
  float _2890;
  float _2891;
  float4 _2897;
  int _2921;
  bool _2927;
  int _2930;
  int _2931;
  float _2937;
  float _2938;
  float4 _2949;
  float _2960;
  float _2962;
  float _2965;
  float _2968;
  float _2981;
  float _2982;
  float _2983;
  float _2988;
  int _2990;
  float _2993;
  float _3004;
  float _3022;
  float _3034;
  bool _3035;
  float _3038;
  float _3086;
  float _3087;
  float _3088;
  float _3093;
  float _3096;
  float _3103;
  float _3104;
  half4 _3149;
  uint _3156;
  float _3172;
  float _3173;
  float _3174;
  float _3176;
  float _3188;
  bool _3189;
  float _3192;
  float _3195;
  float _3196;
  float _3198;
  float _3199;
  float _3206;
  float _3210;
  float _3212;
  float _3216;
  float _3218;
  float _3219;
  float _3222;
  float _3229;
  float _3234;
  float _3236;
  float _3244;
  float _3246;
  float _3250;
  float _3252;
  float _3253;
  float _3256;
  float _3263;
  float _3268;
  float _3270;
  float _3276;
  float _3277;
  float _3278;
  float _3279;
  float _3287;
  float _3289;
  float _3290;
  float _3291;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3301;
  float _3306;
  float _3308;
  float _3312;
  float _3320;
  float _3327;
  float2 _3355;
  int _3359;
  float _3372;
  float _3373;
  float _3377;
  float _3379;
  float _3395;
  float _3396;
  float _3397;
  float _3413;
  float _3415;
  float _3421;
  float _3429;
  float _3433;
  float _3436;
  float _3442;
  float _3461;
  float _3462;
  float _3470;
  float _3472;
  float _3479;
  float _3480;
  float _3481;
  float _3482;
  float _3498;
  float _3499;
  float _3500;
  float _3502;
  float _3504;
  float _3506;
  float _3507;
  float _3508;
  float _3509;
  float _3510;
  float _3511;
  float _3512;
  float _3520;
  float _3521;
  bool _3524;
  bool _3527;
  bool _3536;
  float _3549;
  float _3550;
  float _3551;
  uint16_t _3553;
  bool _3573;
  float _3577;
  float _3578;
  float _3579;
  float _3580;
  float _3582;
  float _3583;
  float _3591;
  float _3596;
  float _3597;
  float _3598;
  float _3600;
  float _3601;
  float _3602;
  float _3603;
  bool _3604;
  float _3608;
  float _3624;
  float _3634;
  float _3635;
  float _3636;
  float _3637;
  int _3638;
  bool _3639;
  bool _3642;
  float _3645;
  float _3656;
  float _3665;
  float _3666;
  bool _3668;
  float _3670;
  float _3671;
  float _3672;
  bool _3673;
  float _3699;
  float _3702;
  float _3705;
  float _3706;
  float _3708;
  float _3709;
  float _3714;
  float _3715;
  float _3716;
  float _3717;
  float _3718;
  float _3719;
  float _3721;
  float _3722;
  float _3723;
  float _3724;
  float _3725;
  float _3726;
  float _3728;
  float _3730;
  float _3731;
  float _3733;
  bool _3734;
  bool _3735;
  bool _3736;
  float _3738;
  float _3740;
  int _3744;
  int _3748;
  float _3767;
  float _3771;
  float4 _3776;
  float _3783;
  float _3784;
  float _3785;
  float _3786;
  float _3797;
  float _3798;
  float _3804;
  float _3808;
  float _3809;
  float _3810;
  float _3814;
  float _3815;
  float _3816;
  float _3823;
  float _3827;
  float _3832;
  float _3834;
  float _3836;
  int _3838;
  float _3843;
  float _3845;
  float _3846;
  float _3848;
  float _3849;
  float _3850;
  float _3851;
  float _3852;
  float _3856;
  float _3857;
  float _3858;
  float _3859;
  float _3861;
  float _3867;
  float _3873;
  float _3874;
  float _3880;
  float _3883;
  float _3899;
  float _3908;
  float _3913;
  float _3919;
  float _3920;
  float _3924;
  float _3925;
  float _3930;
  float _3942;
  float _3946;
  float _3956;
  float _3957;
  float _3961;
  float _3963;
  float _3964;
  float _3980;
  float _3987;
  float _3997;
  float _4008;
  float _4013;
  float _4032;
  float _4034;
  float _4036;
  float _4038;
  float _4045;
  float _4046;
  float _4047;
  float _4057;
  float _4058;
  float _4059;
  bool _4071;
  bool _4072;
  bool _4073;
  float _4080;
  float _4088;
  float _4094;
  float _4095;
  float _4096;
  float _4097;
  float _4098;
  float _4099;
  float _4100;
  float _4107;
  float _4120;
  float _4123;
  float _4124;
  float _4126;
  float _4129;
  float _4130;
  float _4131;
  float _4135;
  float _4136;
  float _4137;
  float _4138;
  float _4139;
  float _4140;
  float _4152;
  float _4156;
  float _4160;
  float _4161;
  float _4162;
  float _4163;
  float _4175;
  float _4179;
  float _4195;
  float _4200;
  float _4201;
  float _4211;
  float _4236;
  float _4252;
  float _4253;
  float _4254;
  float _4255;
  float _4258;
  float _4259;
  float _4260;
  float _4265;
  float _4266;
  float _4293;
  float _4296;
  float _4297;
  float _4299;
  float _4302;
  float _4303;
  float _4307;
  float _4308;
  float _4309;
  float _4311;
  float _4312;
  float _4324;
  float _4328;
  float _4349;
  float _4361;
  float _4365;
  float _4372;
  float _4389;
  float _4390;
  float _4399;
  float _4423;
  float _4427;
  float _4428;
  float _4429;
  float _4430;
  float _4431;
  float _4432;
  float _4434;
  float _4435;
  float _4436;
  float _4437;
  float _4438;
  float _4439;
  float _4440;
  float _4442;
  float _4444;
  float _4446;
  float _4457;
  float _4460;
  float _4515;
  float _4516;
  float _4517;
  float _4539;
  float _4553;
  float _4565;
  float _4569;
  float _4570;
  float _4572;
  float _4577;
  float _4585;
  float _4591;
  float _4593;
  float _4598;
  float _4613;
  float _4623;
  float _4626;
  float _4628;
  float _4644;
  float _4645;
  float _4646;
  float _4652;
  float2 _4661;
  float2 _4664;
  float2 _4667;
  float _4676;
  float _4677;
  float _4678;
  float _4679;
  float _4680;
  float _4681;
  float _4682;
  float _4683;
  float _4684;
  float _4685;
  float _4686;
  float _4687;
  float _4688;
  float _4689;
  float _4690;
  float _4691;
  float _4692;
  float _4693;
  float _4703;
  float _4704;
  float _4705;
  float _4706;
  float _4707;
  float _4708;
  float _4716;
  float _4717;
  float _4718;
  float _4719;
  float _4721;
  float _4722;
  float _4723;
  float _4724;
  float _4725;
  float _4726;
  float _4730;
  float _4731;
  float _4741;
  float _4764;
  float _4768;
  float _4772;
  float _4790;
  float _4797;
  float _4798;
  float _4799;
  float _4803;
  float _4810;
  float _4817;
  float _4825;
  float _4846;
  float _4878;
  float _4888;
  float _4912;
  float _4913;
  float _4914;
  float _4916;
  float _4918;
  float _4920;
  float _4941;
  float _4943;
  float _4950;
  float _4953;
  float _4954;
  float _4956;
  float4 _4964;
  float _4968;
  float _4969;
  float _4970;
  float _4972;
  float _4976;
  float _4977;
  float _4978;
  float _4980;
  float _4981;
  float _4982;
  float _4983;
  float _4995;
  float _4996;
  float _4999;
  float _5000;
  float _5014;
  float _5016;
  float _5018;
  float _5019;
  float _5021;
  float _5037;
  float _5044;
  float _5049;
  float _5078;
  float _5079;
  float _5080;
  int _5082;
  uint _5083;
  bool _5098;
  float _5105;
  float _5117;
  float _5122;
  float _5126;
  float _5128;
  float _5129;
  float _5132;
  float _5139;
  float _5144;
  float _5146;
  float _5150;
  float _5163;
  float _5167;
  float _5168;
  float _5169;
  float _5171;
  float _5172;
  half _5179;
  half _5180;
  half _5181;
  int _5182;
  float _5200;
  float _5201;
  float _5202;
  float _5203;
  float _5209;
  float _5216;
  float _5217;
  float _5218;
  float _5219;
  float _5220;
  float _5221;
  float2 _5233;
  float _5242;
  float _5243;
  float _5244;
  float _5246;
  float _5253;
  float _5254;
  float _5255;
  float _5272;
  float _5273;
  float _5274;
  float _5275;
  float _5286;
  half _5296;
  half _5297;
  half _5298;
  bool _5299;
  float _5307;
  float _5308;
  float _5316;
  float _5340;
  float _5348;
  float _5366;
  float _5367;
  float _5368;
  float _5372;
  float _5373;
  float _5374;
  float _5403;
  float _5404;
  float _5405;
  float _5406;
  float _5419;
  float _5420;
  float _5421;
  float _5439;
  float _5440;
  float _5441;
  float _5443;
  float _5444;
  float _5445;
  float _5446;
  float _5447;
  float _5448;
  float _5452;
  float _5453;
  float _5454;
  float _5458;
  float _5459;
  float _5460;
  bool _5473;
  float _5475;
  float _5488;
  float _5489;
  float _5490;
  float _5491;
  float _5492;
  float _5493;
  float _5497;
  float _5498;
  float _5499;
  float _5503;
  float _5504;
  float _5505;
  int _5530;
  float _5535;
  float _5538;
  float _5545;
  float _5546;
  float _5547;
  float _5553;
  float _5557;
  float _5558;
  float _5559;
  float _5560;
  float _5561;
  float _5562;
  float _5566;
  float _5567;
  int _5569;
  int _5570;
  float _5571;
  float _5572;
  float _5573;
  float _5575;
  int _5579;
  int _5580;
  float _5600;
  float _5601;
  float _5603;
  float _5613;
  float3 _5618;
  float _5625;
  float _5626;
  float _5627;
  bool _5653;
  int _5679;
  float _5701;
  float _5705;
  float _5719;
  float _5720;
  float _5721;
  float _5726;
  float _5727;
  float _5728;
  float _5737;
  float _5741;
  float _5744;
  float _5745;
  float _5749;
  int _59[4];
  _73 = (int)(SV_GroupID.x) & 15;
  _74 = (uint)((uint)(_73)) >> 2;
  _82 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _83 = _82.x;
  _84 = _82.y;
  _85 = _82.z;
  _86 = _82.w;
  _59[0] = _83;
  _59[1] = _84;
  _59[2] = _85;
  _59[3] = _86;
  _92 = _59[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _96 = select((((int)(SV_GroupID.x) & 16) == 0), _92, ((uint)((uint)(_92)) >> 16));
  _102 = (uint)((uint)((uint)((int)((int)(_73) - (int)((int)(_74) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_96)) << 5)) & 8160));
  _104 = (uint)((uint)((uint)((int)(_74) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_96)) >> 3) & 8160));
  _105 = (float)((uint)((uint)(_102)));
  _106 = (float)((uint)((uint)(_104)));
  _107 = _105 + 0.5f;
  _108 = _106 + 0.5f;
  _110 = _bufferSizeAndInvSize.z;
  _111 = _bufferSizeAndInvSize.w;
  _112 = _107 * _110;
  _113 = _108 * _111;
  _115 = __3__36__0__0__g_depth.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_depth_load]
  _118 = __3__36__0__0__g_stencil.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _120 = _118.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _122 = _nearFarProj.x;
  _123 = max(1e-07f, _115.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _124 = _122 / _123;
  _129 = or(or((_115.x < 1e-07f), (_115.x == 1.0f)), (_120 == 10));
  _130 = (float)((bool)(_129));
  _131 = QuadReadLaneAt(_130, 0);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_130, 1);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_130, 2);
  _136 = !(_135 == 0.0f);
  _137 = QuadReadLaneAt(_130, 3);
  _138 = !(_137 == 0.0f);
  if (!and(and(and(_132, _134), _136), _138)) {
    _145 = or(or(or(_132, _134), _136), _138);
    _147 = __3__36__0__0__g_baseColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _153 = __3__36__0__0__g_normal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_normal_load]
    _162 = half(((float)((uint)((uint)(((uint)((uint)(_147.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _166 = half(((float)((uint)((uint)(_147.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _171 = half(((float)((uint)((uint)(((uint)((uint)(_147.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _175 = half(((float)((uint)((uint)(_147.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _180 = half(((float)((uint)((uint)(((uint)((uint)(_147.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _184 = half(((float)((uint)((uint)(_147.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _187 = (uint)((_153.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _188 = (_187 == 1);
    _189 = (_187 == 3);
    _199 = (saturate(_153.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _200 = (saturate(_153.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _201 = (saturate(_153.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _203 = rsqrt(dot(float3(_199, _200, _201), float3(_199, _200, _201)));  // [sem: invLength]
    _207 = half(_203 * _199);
    _208 = half(_203 * _200);
    _209 = half(_201 * _203);
    _210 = _118.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_210 == 24)) {
      _224 = ((half)(_180 * 2.0h)) + -1.0h;
      _225 = ((half)(_184 * 2.0h)) + -1.0h;
      _230 = float(_224 + _225) * 0.5f;
      _231 = float(_224 - _225) * 0.5f;
      _235 = (1.0f - abs(_230)) - abs(_231);
      _237 = rsqrt(dot(float3(_230, _231, _235), float3(_230, _231, _235)));  // [sem: invLength]
      _244 = float(_207);
      _245 = float(_208);
      _246 = float(_209);
      _248 = select((_209 >= 0.0h), 1.0f, -1.0f);
      _251 = -0.0f - (1.0f / (_248 + _246));
      _252 = _245 * _251;
      _253 = _252 * _244;
      _254 = _248 * _244;
      _261 = float(half(_237 * _230));
      _262 = float(half(_237 * _231));
      _263 = float(half(_237 * _235));
      _279 = (half)(half(((float)((uint)((uint)(_147.z & 255)))) * 0.003921569f));
      _280 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_147.z)) >> 8) & 255)))) * 0.003921569f));
      _281 = (half)(half(mad(_263, _244, mad(_262, _253, (_261 * (((_254 * _244) * _251) + 1.0f))))));
      _282 = (half)(half(mad(_263, _245, mad(_262, ((_252 * _245) + _248), ((_261 * _248) * _253)))));
      _283 = (half)(half(mad(_263, _246, mad(_262, (-0.0f - _245), (-0.0f - (_254 * _261))))));
    } else {
      _279 = _184;
      _280 = _180;
      _281 = _207;
      _282 = _208;
      _283 = _209;
    }
    _285 = rsqrt((half)(dot(half3(_281, _282, _283), half3(_281, _282, _283))));  // [sem: invLength]
    _289 = saturate((half)(_162 * _162));  // [sem: expr_sat]
    _290 = saturate((half)(_166 * _166));  // [sem: expr_sat]
    _291 = saturate((half)(_171 * _171));  // [sem: expr_sat]
    _307 = saturate((half)(((half)(((half)(_290 * 0.3395996h)) + ((half)(_289 * 0.61328125h)))) + ((half)(_291 * 0.04736328h))));
    _308 = saturate((half)(((half)(((half)(_290 * 0.9165039h)) + ((half)(_289 * 0.07019043h)))) + ((half)(_291 * 0.013450623h))));
    _309 = saturate((half)(((half)(((half)(_290 * 0.109558105h)) + ((half)(_289 * 0.020614624h)))) + ((half)(_291 * 0.8696289h))));
    if (!((uint)((int)(_120) + (int)(-65)) < (uint)2)) {
      _321 = ((half)(_285 * _281));
      _322 = ((half)(_285 * _282));
      _323 = ((half)(_285 * _283));
      _324 = (half)(select(or((_120 == 24), (_120 == 29)), 0.0f, _175));
    } else {
      _321 = _207;
      _322 = _208;
      _323 = _209;
      _324 = _175;
    }
    _326 = __3__36__0__0__g_diffuseResult.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _330 = float(_326.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _331 = float(_326.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _332 = float(_326.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _334 = _renderParams2.y;
    _335 = (_334 > 0.0f);
    [branch]
    if (_335) {
      _338 = __3__36__0__0__g_sceneDiffuse.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _349 = (float(_338.x) + _330);
      _350 = (float(_338.y) + _331);
      _351 = (float(_338.z) + _332);
    } else {
      _349 = _330;
      _350 = _331;
      _351 = _332;
    }
    _353 = __3__36__0__0__g_specularResult.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    bool __defer_348_364 = false;
    if ((uint)_120 > (uint)11) {
      if (!or(((uint)_120 < (uint)21), (_120 == 107))) {
        __defer_348_364 = true;
      } else {
        _367 = true;
      }
    } else {
      if (!(_210 == 6)) {
        __defer_348_364 = true;
      } else {
        _367 = true;
      }
    }
    if (__defer_348_364) {
      _367 = (_120 == 40);
    }
    _375 = or(((uint)((int)(_120) + (int)(-27)) < (uint)2), or((_120 == 26), or(((uint)((int)(_120) + (int)(-105)) < (uint)2), _189)));
    _376 = float(_321);
    _377 = float(_322);
    _378 = float(_323);
    _380 = (_112 * 2.0f) + -1.0f;
    _382 = 1.0f - (_113 * 2.0f);
    _384 = _invViewProjRelative[0].x;
    _385 = _invViewProjRelative[1].x;
    _386 = _invViewProjRelative[2].x;
    _387 = _invViewProjRelative[3].x;
    _389 = _invViewProjRelative[0].y;
    _390 = _invViewProjRelative[1].y;
    _391 = _invViewProjRelative[2].y;
    _392 = _invViewProjRelative[3].y;
    _394 = _invViewProjRelative[0].z;
    _395 = _invViewProjRelative[1].z;
    _396 = _invViewProjRelative[2].z;
    _397 = _invViewProjRelative[3].z;
    _399 = _invViewProjRelative[0].w;
    _400 = _invViewProjRelative[1].w;
    _401 = _invViewProjRelative[2].w;
    _402 = _invViewProjRelative[3].w;
    _418 = mad(_397, _123, mad(_392, _382, (_387 * _380))) + _402;
    _419 = (mad(_394, _123, mad(_389, _382, (_384 * _380))) + _399) / _418;
    _420 = (mad(_395, _123, mad(_390, _382, (_385 * _380))) + _400) / _418;
    _421 = (mad(_396, _123, mad(_391, _382, (_386 * _380))) + _401) / _418;
    _423 = rsqrt(dot(float3(_419, _420, _421), float3(_419, _420, _421)));  // [sem: invLength]
    _424 = _423 * _419;
    _425 = _423 * _420;
    _426 = _423 * _421;
    _429 = or((_210 == 66), (_120 == 52));
    _430 = (_120 == 33);
    _432 = (_120 == 53);
    _436 = (_120 == 54);
    if (or(or(_436, or((_210 == 64), or(_432, or(_430, _429)))), or((_120 == 55), _375))) {
      _443 = __3__36__0__0__g_character.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_character_load]
      _449 = _443.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = _443.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _451 = _443.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _452 = _443.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _449 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _451 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _452 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_448_468 = false;
    if (!_430) {
      if (_432) {
        if ((((int)((uint)((_451 * 255.0f) + 0.5f))) & 224) == 0) {
          _495 = 51;
          _496 = _324;
          _497 = 0.0f;
          _498 = 0.0f;
          _499 = 0.0f;
          _500 = 0.0f;
        } else {
          __defer_448_468 = true;
        }
      } else {
        if (_436) {
          if ((((int)((uint)((_451 * 255.0f) + 0.5f))) & 127) == 0) {
            _495 = 51;
            _496 = _324;
            _497 = 0.0f;
            _498 = 0.0f;
            _499 = 0.0f;
            _500 = 0.0f;
          } else {
            _495 = 54;
            _496 = _324;
            _497 = 0.0f;
            _498 = 0.0f;
            _499 = 0.0f;
            _500 = 0.0f;
          }
        } else {
          _495 = _120;
          _496 = _324;
          _497 = 0.0f;
          _498 = 0.0f;
          _499 = 0.0f;
          _500 = 0.0f;
        }
      }
    } else {
      __defer_448_468 = true;
    }
    if (__defer_448_468) {
      _471 = (uint)((_451 * 255.0f) + 0.5f);
      _473 = ((uint)((uint)(_471)) >> 5) & 7;
      if (!(_473 == 0)) {
        _480 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_473) + (int)(1)))];
        _481 = _480.x;
        _482 = _480.y;
        _486 = min((1.0f - _482), _481);
        _487 = (((float)((uint)((uint)(_471 & 31)))) * 0.032258064f);
        _488 = _482;
        _489 = _481;
      } else {
        _486 = 0.0f;
        _487 = 0.0f;
        _488 = 0.0f;
        _489 = 0.0f;
      }
      _491 = _effectiveMetallicForVelvet;
      _495 = _120;
      _496 = (half)(half(_491 * _489));
      _497 = _486;
      _498 = _487;
      _499 = _488;
      _500 = _489;
    }
    _502 = ((_495 & 126) == 66);
    _503 = (_495 == 52);
    _504 = or(_503, _502);
    bool __defer_494_570 = false;
    bool __defer_494_564 = false;
    bool __defer_494_537 = false;
    bool __defer_494_527 = false;
    if (_504) {
      _507 = _frameNumber.x;
      _510 = (float)((uint)((uint)(((int)((uint)((uint)(_507)) * (uint)(73))) & 127)));
      _513 = float(_496);
      bool __defer_505_526 = false;
      if (or(_503, (_495 == 67))) {
        if (!(_513 > (frac(frac(dot(float2(((_510 * 32.665f) + _105), ((_510 * 11.815f) + _106)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_503) {
            _538 = 1.0f;
            __defer_494_537 = true;
          } else {
            __defer_505_526 = true;
          }
        } else {
          _939 = _513;
          _940 = 0.0h;
          _941 = _376;
          _942 = _377;
          _943 = _378;
          _944 = 51;
          _945 = 0.0f;
          _946 = 0.0f;
          _947 = 0.0f;
        }
      } else {
        __defer_505_526 = true;
      }
      if (__defer_505_526) {
        if (_502) {
          _565 = _513;
          _566 = ((_449 * 2.0f) + -1.0f);
          _567 = ((_450 * 2.0f) + -1.0f);
          _568 = ((_451 * 2.0f) + -1.0f);
          _569 = 0.0h;
          __defer_494_564 = true;
        } else {
          _528 = _513;
          _529 = 0.0h;
          __defer_494_527 = true;
        }
      }
    } else {
      _528 = 0.0f;
      _529 = _496;
      __defer_494_527 = true;
    }
    if (__defer_494_527) {
      if (_503) {
        _538 = _528;
        __defer_494_537 = true;
      } else {
        _565 = _528;
        _566 = _376;
        _567 = _377;
        _568 = _378;
        _569 = _529;
        __defer_494_564 = true;
      }
    }
    if (__defer_494_537) {
      _541 = (_449 * 2.0f) + -1.0f;
      _542 = (_450 * 2.0f) + -1.0f;
      _544 = 1.0f - abs(_541);
      _545 = abs(_542);
      _546 = _544 - _545;
      if (!(_546 >= 0.0f)) {
        _557 = ((1.0f - _545) * select((_541 >= 0.0f), 1.0f, -1.0f));
        _558 = (_544 * select((_542 >= 0.0f), 1.0f, -1.0f));
      } else {
        _557 = _541;
        _558 = _542;
      }
      _560 = rsqrt(dot(float3(_557, _558, _546), float3(_557, _558, _546)));  // [sem: invLength]
      _571 = _538;
      _572 = (_560 * _557);
      _573 = (_560 * _558);
      _574 = (_560 * _546);
      _575 = 0.0h;
      __defer_494_570 = true;
    }
    if (__defer_494_564) {
      if (_504) {
        _571 = _565;
        _572 = _566;
        _573 = _567;
        _574 = _568;
        _575 = _569;
        __defer_494_570 = true;
      } else {
        _939 = _565;
        _940 = _569;
        _941 = _566;
        _942 = _567;
        _943 = _568;
        _944 = _495;
        _945 = 0.0f;
        _946 = 0.0f;
        _947 = 0.0f;
      }
    }
    if (__defer_494_570) {
      _577 = _renderParams.z;
      if (!or((_577 > 0.0f), _335)) {
        _584 = (half)(saturate((half)(_280 + 0.15002441h)));
      } else {
        _584 = _280;
      }
      _585 = float(_584);
      _586 = float(_307);
      _587 = float(_308);
      _588 = float(_309);
      _589 = -0.0f - _424;
      _590 = -0.0f - _425;
      _591 = -0.0f - _426;
      _593 = _bevelParams.y;
      if (_503) {
        _597 = _globalLightParams.z;
        _601 = _globalLightParams.w;
        _606 = (((asfloat(_597) * _585) + _593) + (asfloat(_601) * float(_279)));
      } else {
        _606 = _593;
      }
      _607 = dot(float3(_572, _573, _574), float3(_589, _590, _591));
      _611 = _589 - (_607 * _572);
      _612 = _590 - (_607 * _573);
      _613 = _591 - (_607 * _574);
      _614 = dot(float3(_611, _612, _613), float3(_611, _612, _613));
      _618 = rsqrt((_614 * _614) + 0.0001f) * _614;
      _624 = _debugNormal.y;
      _626 = _585 * _585;
      _628 = _variableRateShadingParams.z;
      _630 = saturate(_628 * _626);  // [sem: expr_sat]
      _631 = _variableRateShadingParams.w;
      _633 = saturate(_631 * _626);  // [sem: expr_sat]
      _634 = log2(_586);
      _635 = log2(_587);
      _636 = log2(_588);
      _640 = _607 * 2.0f;
      _641 = _640 - _606;
      _652 = (1.3870968f - (_618 * 0.516129f)) * sqrt(saturate((_618 * 0.5f) + 0.5f));
      _657 = 1.0f - sqrt(saturate(1.0f - (_652 * _652)));
      _658 = _657 * _657;
      _662 = 0.9534794f - ((_658 * _658) * (_657 * 0.9534794f));
      _663 = _652 * 0.6451613f;
      _667 = sqrt(1.0f - (_663 * _663)) * 0.5f;
      _679 = ((_662 * _662) * (exp2((((_641 * _641) * -0.5f) / (_630 * _630)) * 1.442695f) / (_630 * 2.5066283f))) * exp2(-5.741926f - (_618 * 5.265837f));
      _683 = _640 - (_624 * _606);
      _705 = ((exp2((((_683 * _683) * -0.5f) / (_633 * _633)) * 1.442695f) / (_633 * 2.5066283f)) * 0.06511277f) * exp2((_618 * 24.525816f) + -24.208424f);
      _715 = min(0.0f, (-0.0f - ((_679 * exp2(_667 * _634)) + (_705 * exp2(log2(exp2(_634)) * 0.8f)))));
      _716 = min(0.0f, (-0.0f - ((_679 * exp2(_667 * _635)) + (_705 * exp2(log2(exp2(_635)) * 0.8f)))));
      _717 = min(0.0f, (-0.0f - ((_679 * exp2(_667 * _636)) + (_705 * exp2(log2(exp2(_636)) * 0.8f)))));
      _726 = saturate(abs(dot(float3(_589, _590, _591), float3(_572, _573, _574))));  // [sem: expr_sat]
      _735 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_726, _585, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
      _738 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_726, _585, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
      _741 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_726, _585, saturate(sqrt(exp2(_636 * 1.5f)))), 0.0f);
      _746 = min(0.99f, _735.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _747 = min(0.99f, _738.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _748 = min(0.99f, _741.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _749 = min(0.99f, _735.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _750 = min(0.99f, _738.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _751 = min(0.99f, _741.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _752 = _746 * _746;
      _753 = _747 * _747;
      _754 = _748 * _748;
      _755 = _749 * _749;
      _756 = _750 * _750;
      _757 = _751 * _751;
      _758 = _755 * _749;
      _759 = _756 * _750;
      _760 = _757 * _751;
      _761 = 1.0f - _752;
      _762 = 1.0f - _753;
      _763 = 1.0f - _754;
      _773 = _761 * _761;
      _774 = _762 * _762;
      _775 = _763 * _763;
      _776 = _773 * _761;
      _777 = _774 * _762;
      _778 = _775 * _763;
      _786 = min(max(_585, 0.18f), 0.6f);
      _787 = _786 * _786;
      _788 = _787 * 0.25f;
      _789 = _787 * 4.0f;
      _791 = (_747 + _746) + _748;
      _792 = _746 / _791;
      _793 = _747 / _791;
      _794 = _748 / _791;
      _795 = dot(float3(_787, _788, _789), float3(_792, _793, _794));
      _796 = _795 * _795;
      _797 = asin(min(max(_607, -1.0f), 1.0f));
      _798 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_792, _793, _794));
      _808 = _798 * _798;
      _831 = (_750 + _749) + _751;
      _835 = dot(float3(_787, _788, _789), float3((_749 / _831), (_750 / _831), (_751 / _831)));
      _839 = sqrt((_835 * _835) + (_796 * 2.0f));
      _857 = (_835 * 3.0f) + (_795 * 2.0f);
      _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _839) / ((_857 * _758) + _749);
      _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _839) / ((_857 * _759) + _750);
      _866 = (((_760 + _751) * ((_754 * 0.7f) + 1.0f)) * _839) / ((_857 * _760) + _751);
      _875 = _797 - (((_808 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
      _882 = _797 - (((_808 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
      _889 = _797 - (((_808 * (((_754 * 4.0f) * _757) + (_775 * 2.0f))) * (1.0f - ((_757 * 2.0f) / _775))) / _778);
      _917 = exp2((((_797 * _797) * -0.5f) / _796) * 1.442695f) * 0.7f;
      _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_875 * _875) * -0.5f) / ((_864 * _864) + _796)) * 1.442695f)) + ((((_735.x + _715) * 0.25f) - _715) * 6.2831855f)) * _917;
      _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_882 * _882) * -0.5f) / ((_865 * _865) + _796)) * 1.442695f)) + ((((_738.x + _716) * 0.25f) - _716) * 6.2831855f)) * _917;
      _920 = ((((((_760 * _754) / _778) + ((_751 * _754) / _763)) * 4.3982296f) * exp2((((_889 * _889) * -0.5f) / ((_866 * _866) + _796)) * 1.442695f)) + ((((_741.x + _717) * 0.25f) - _717) * 6.2831855f)) * _917;
      if (!(_495 == 67)) {
        _925 = max(0.1f, _571);
      } else {
        _925 = 1.0f;
      }
      _939 = _571;
      _940 = _575;
      _941 = _572;
      _942 = _573;
      _943 = _574;
      _944 = _495;
      _945 = max(0.01f, ((_925 * (_586 - _918)) + _918));
      _946 = max(0.01f, ((_925 * (_587 - _919)) + _919));
      _947 = max(0.01f, ((_925 * (_588 - _920)) + _920));
    }
    _954 = -0.0f - min(0.0f, (-0.0f - _349));
    _955 = -0.0f - min(0.0f, (-0.0f - _350));
    _956 = -0.0f - min(0.0f, (-0.0f - _351));
    _958 = __3__36__0__0__g_sceneAO.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_938_970 = false;
    if (!(_944 == 96)) {
      _963 = (_944 == 108);
      if ((uint)_944 > (uint)11) {
        _968 = ((uint)_944 < (uint)19);
        if (!((uint)_944 < (uint)20)) {
          _971 = _968;
          _972 = _963;
          __defer_938_970 = true;
        } else {
          _975 = _968;
          _976 = _963;
          _977 = true;
        }
      } else {
        if (!((uint)_944 > (uint)10)) {
          _971 = false;
          _972 = _963;
          __defer_938_970 = true;
        } else {
          _975 = false;
          _976 = _963;
          _977 = true;
        }
      }
    } else {
      _971 = false;
      _972 = true;
      __defer_938_970 = true;
    }
    if (__defer_938_970) {
      _975 = _971;
      _976 = _972;
      _977 = (_944 == 107);
    }
    _982 = (_944 == 65);
    _983 = or(_982, or(_975, or(_976, _977)));
    _986 = select(_983, float(_940), 0.0f);
    _988 = ((uint)(_944 & 24) > (uint)23);
    if (_988) {
      _990 = (_944 == 29);
      if (_990) {
        _995 = float(saturate(_280));
      } else {
        _995 = 0.0f;
      }
      _997 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1006 = select(((_997 & 128) != 0), 1.0f, 0.0f);
        _1007 = (((float)((uint)((uint)(_997 & 127)))) * 0.007874016f);
      } else {
        _1006 = 0.0f;
        _1007 = 0.0f;
      }
      _1008 = half(_1007);
      _1012 = (_1008 > 0.99902344h);
      _1017 = _1008;
      _1018 = (half)(select(or((_944 == 24), _990), 0.010002136f, _280));
      _1019 = (half)(select(_1012, 1.0f, _307));
      _1020 = (half)(select(_1012, 1.0f, _308));
      _1021 = (half)(select(_1012, 1.0f, _309));
      _1022 = _1006;
      _1023 = _995;
    } else {
      _1017 = (half)(select(_983, 0.0f, _940));
      _1018 = _280;
      _1019 = _307;
      _1020 = _308;
      _1021 = _309;
      _1022 = 0.0f;
      _1023 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_120 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1019), float(_1020), float(_1021));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1019 = half(_rndx_fscColor.x);
      _1020 = half(_rndx_fscColor.y);
      _1021 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1024 = _944 & -2;
    _1025 = (_1024 == 66);
    _1026 = (_944 == 52);
    _1027 = or(_1026, _1025);
    _1028 = -0.0f - _424;
    _1029 = -0.0f - _425;
    _1030 = -0.0f - _426;
    _1031 = dot(float3(_1028, _1029, _1030), float3(_376, _377, _378));
    if (_1027) {
      _1035 = abs(_1031);
    } else {
      _1035 = _1031;
    }
    _1036 = saturate(_1035);  // [sem: _1035_sat]
    _1037 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1038 = (_1037 == 0);
    if (_1038) {
      bool __defer_1039_1055 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1039_1055 = true;
        } else {
          _1058 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1039_1055 = true;
            } else {
              _1058 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1039_1055 = true;
            } else {
              _1058 = true;
            }
          }
        } else {
          __defer_1039_1055 = true;
        }
      }
      if (__defer_1039_1055) {
        _1058 = (_120 == 98);
      }
    } else {
      _1058 = true;
    }
    [branch]
    if (_988) {
      _1067 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1067 = _115.x;
    }
    _1069 = _projToPrevProj[0].x;
    _1070 = _projToPrevProj[1].x;
    _1071 = _projToPrevProj[3].x;
    _1073 = _projToPrevProj[0].y;
    _1074 = _projToPrevProj[1].y;
    _1075 = _projToPrevProj[3].y;
    _1077 = _projToPrevProj[0].z;
    _1078 = _projToPrevProj[1].z;
    _1079 = _projToPrevProj[3].z;
    _1081 = _projToPrevProj[0].w;
    _1082 = _projToPrevProj[1].w;
    _1083 = _projToPrevProj[3].w;
    _1095 = mad(_1079, _1067, mad(_1075, _382, (_1071 * _380))) + _1083;
    if (_1058) {
      _1102 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1108 = (_1102.x * 2.0f);
      _1109 = (_1102.y * 2.0f);
    } else {
      _1108 = (((mad(_1077, _1067, mad(_1073, _382, (_1069 * _380))) + _1081) / _1095) - _380);
      _1109 = (((mad(_1078, _1067, mad(_1074, _382, (_1070 * _380))) + _1082) / _1095) - _382);
    }
    _1111 = _nearFarProj.x;
    _1113 = _1111 / max(1e-07f, _1067);
    _1114 = _1108 * 0.5f;
    _1115 = _1109 * 0.5f;
    _1116 = _1114 + _112;
    _1117 = _113 - _1115;
    _1125 = select(or(or((_1116 < 0.0f), (_1116 > 1.0f)), or((_1117 < 0.0f), (_1117 > 1.0f))), 1.0f, 0.0f);
    _1127 = _bufferSizeAndInvSize.x;
    _1128 = _bufferSizeAndInvSize.y;
    _1131 = (_1127 * _1116) + -0.5f;
    _1132 = (_1128 * _1117) + -0.5f;
    _1135 = (int)(floor(_1131));
    _1136 = (int)(floor(_1132));
    _1137 = (float)((int)(_1135));
    _1138 = (float)((int)(_1136));
    _1141 = _bufferSizeAndInvSize.z;
    _1142 = _bufferSizeAndInvSize.w;
    _1143 = (_1137 + 0.5f) * _1141;
    _1144 = (_1138 + 0.5f) * _1142;
    _1147 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1143, _1144));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1170 = mad(((uint)((uint)(_1147.w)) >> 24), 16777216, mad(((uint)((uint)(_1147.z)) >> 24), 65536, mad(((uint)((uint)(_1147.y)) >> 24), 256, ((uint)((uint)(_1147.x)) >> 24))));
    if (_1038) {
      bool __defer_1171_1189 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1171_1189 = true;
        } else {
          _1200 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1171_1189 = true;
            } else {
              _1200 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1171_1189 = true;
            } else {
              _1200 = 0.0f;
            }
          }
        } else {
          __defer_1171_1189 = true;
        }
      }
      if (__defer_1171_1189) {
        _1191 = _diffViewPosAccurate.x;
        _1192 = _diffViewPosAccurate.y;
        _1193 = _diffViewPosAccurate.z;
        _1195 = _viewDir.x;
        _1196 = _viewDir.y;
        _1197 = _viewDir.z;
        _1200 = dot(float3(_1195, _1196, _1197), float3(_1191, _1192, _1193));
      }
    } else {
      _1200 = 0.0f;
    }
    _1206 = _screenPercentage.x;
    _1207 = _screenPercentage.y;
    _1208 = _1206 * 2.0f;
    _1209 = _1208 * abs(_112 + -0.5f);
    _1210 = _1207 * 2.0f;
    _1211 = _1210 * abs(_113 + -0.5f);
    _1215 = sqrt(dot(float2(_1209, _1211), float2(_1209, _1211)) + 1.0f) * _1113;
    _1232 = _1208 * abs(_1116 + -0.5f);
    _1233 = _1210 * abs(_1117 + -0.5f);
    _1236 = sqrt(dot(float2(_1232, _1233), float2(_1232, _1233)) + 1.0f);
    _1251 = or(_367, ((uint)((int)(_944) + (int)(-97)) < (uint)2));
    _1253 = _1113 * _1113;
    _1255 = (_1253 * select(_1251, 0.5f, 0.2f)) + 1.0f;
    _1259 = ((uint)((int)(_944) + (int)(-51)) < (uint)17);
    if (_1259) {
      _1262 = _diffViewPosAccurate.x;
      _1263 = _diffViewPosAccurate.y;
      _1264 = _diffViewPosAccurate.z;
      _1278 = (1000.0f - (saturate((float)((bool)((sqrt(((_1262 * _1262) + (_1263 * _1263)) + (_1264 * _1264)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1278 = 50.0f;
    }
    _1284 = _temporalReprojectionParams.y;
    _1286 = select(_1259, 0.0f, ((max(0.0f, (_1113 + -1.0f)) * 0.1f) * _1284));
    _1291 = max(0.0f, (abs(_1215 - (_1236 * ((_1111 / max(1e-07f, (((float)((uint)((uint)(_1147.x & 16777215)))) * 5.960465e-08f))) - _1200))) - _1286));
    _1292 = max(0.0f, (abs(_1215 - (_1236 * ((_1111 / max(1e-07f, (((float)((uint)((uint)(_1147.y & 16777215)))) * 5.960465e-08f))) - _1200))) - _1286));
    _1293 = max(0.0f, (abs(_1215 - (_1236 * ((_1111 / max(1e-07f, (((float)((uint)((uint)(_1147.z & 16777215)))) * 5.960465e-08f))) - _1200))) - _1286));
    _1294 = max(0.0f, (abs(_1215 - (_1236 * ((_1111 / max(1e-07f, (((float)((uint)((uint)(_1147.w & 16777215)))) * 5.960465e-08f))) - _1200))) - _1286));
    _1295 = _1291 * _1291;
    _1296 = _1292 * _1292;
    _1297 = _1293 * _1293;
    _1298 = _1294 * _1294;
    _1300 = (-1.442695f / ((_1253 * 0.1f) + 1.0f)) * select(_1251, 0.2f, _1278);
    _1313 = select((_1295 > _1255), 0.0f, exp2(_1295 * _1300));
    _1314 = select((_1296 > _1255), 0.0f, exp2(_1296 * _1300));
    _1315 = select((_1297 > _1255), 0.0f, exp2(_1297 * _1300));
    _1316 = select((_1298 > _1255), 0.0f, exp2(_1298 * _1300));
    if (!_988) {
      _1318 = _1170 & 127;
      _1319 = _1170 & 32512;
      _1320 = _1170 & 8323072;
      _1321 = _1170 & 2130706432;
      _1343 = ((uint)((int)(_1318) + (int)(-51)) < (uint)17);
      _1345 = ((uint)((uint)(_1170)) >> 8) & 127;
      _1347 = ((uint)((int)(_1345) + (int)(-51)) < (uint)17);
      _1349 = ((uint)((uint)(_1170)) >> 16) & 127;
      _1351 = ((uint)((int)(_1349) + (int)(-51)) < (uint)17);
      _1353 = ((uint)((uint)(_1170)) >> 24) & 127;
      _1355 = ((uint)((int)(_1353) + (int)(-51)) < (uint)17);
      _1368 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _1370 = or((_1037 != 0), _1368);
      _1379 = (_944 == 6);
      _1401 = ((uint)((int)(_944) + (int)(-105)) < (uint)3);
      _1459 = (_1313 * ((float)((bool)(and(or(_429, and((_1318 != 52), ((_1170 & 126) != 66))), (!or((_1370 ^ or(((_1170 & 128) != 0), _1343)), or((_1379 ^ (_1318 == 6)), or((_1368 ^ _1343), (_1401 ^ or((_1318 == 107), ((uint)((int)(_1318) + (int)(-105)) < (uint)2))))))))))));
      _1460 = (_1314 * ((float)((bool)(and(or(_429, and((_1319 != 13312), ((_1170 & 32256) != 16896))), (!or((_1370 ^ or(((_1170 & 32768) != 0), _1347)), or((_1379 ^ (_1319 == 1536)), or((_1368 ^ _1347), (_1401 ^ or(((_1170 & 32000) == 26880), (_1319 == 27136))))))))))));
      _1461 = (_1315 * ((float)((bool)(and(or(_429, and((_1320 != 3407872), ((_1170 & 8257536) != 4325376))), (!or((_1370 ^ or(((_1170 & 8388608) != 0), _1351)), or((_1379 ^ (_1320 == 393216)), or((_1368 ^ _1351), (_1401 ^ or(((_1170 & 8192000) == 6881280), (_1320 == 6946816))))))))))));
      _1462 = (_1316 * ((float)((bool)(and(or(_429, and((_1321 != 872415232), ((_1170 & 2113929216) != 1107296256))), (!or((_1370 ^ or(((int)_1170 < (int)0), _1355)), or((_1379 ^ (_1321 == 100663296)), or((_1368 ^ _1355), (_1401 ^ or(((_1170 & 2097152000) == 1761607680), (_1321 == 1778384896))))))))))));
      _1463 = ((int)(uint)((int)(or(or((_1321 == 671088640), ((uint)((int)(_1353) + (int)(-12)) < (uint)9)), or(or((_1320 == 2621440), ((uint)((int)(_1349) + (int)(-12)) < (uint)9)), or(or((_1318 == 40), ((uint)((int)(_1318) + (int)(-12)) < (uint)9)), or((_1319 == 10240), ((uint)((int)(_1345) + (int)(-12)) < (uint)9))))))));
    } else {
      _1459 = _1313;
      _1460 = _1314;
      _1461 = _1315;
      _1462 = _1316;
      _1463 = 0;
    }
    _1465 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1143, _1144));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1484 = min(1.0f, ((((float)((uint)((uint)(_1465.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1485 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1486 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1488 = rsqrt(dot(float3(_1484, _1485, _1486), float3(_1484, _1485, _1486)));  // [sem: invLength]
    _1493 = saturate(dot(float3(_376, _377, _378), float3((_1488 * _1484), (_1488 * _1485), (_1488 * _1486))));  // [sem: expr_sat]
    _1508 = min(1.0f, ((((float)((uint)((uint)(_1465.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1509 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1510 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1512 = rsqrt(dot(float3(_1508, _1509, _1510), float3(_1508, _1509, _1510)));  // [sem: invLength]
    _1517 = saturate(dot(float3(_376, _377, _378), float3((_1512 * _1508), (_1512 * _1509), (_1512 * _1510))));  // [sem: expr_sat]
    _1532 = min(1.0f, ((((float)((uint)((uint)(_1465.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1533 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1534 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1536 = rsqrt(dot(float3(_1532, _1533, _1534), float3(_1532, _1533, _1534)));  // [sem: invLength]
    _1541 = saturate(dot(float3(_376, _377, _378), float3((_1536 * _1532), (_1536 * _1533), (_1536 * _1534))));  // [sem: expr_sat]
    _1556 = min(1.0f, ((((float)((uint)((uint)(_1465.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1557 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1558 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1465.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1560 = rsqrt(dot(float3(_1556, _1557, _1558), float3(_1556, _1557, _1558)));  // [sem: invLength]
    _1565 = saturate(dot(float3(_376, _377, _378), float3((_1560 * _1556), (_1560 * _1557), (_1560 * _1558))));  // [sem: expr_sat]
    _1568 = select(or(_1026, or(_1025, _1251)), 0.01f, 1.0f);
    _1585 = _1131 - _1137;
    _1586 = _1132 - _1138;
    _1587 = 1.0f - _1585;
    _1588 = 1.0f - _1586;
    _1593 = (_1587 * _1586) * _1459;
    _1595 = (_1586 * _1585) * _1460;
    _1597 = (_1588 * _1585) * _1461;
    _1599 = (_1588 * _1587) * _1462;
    _1601 = saturate(select(_988, 1.0f, (pow(_1541, _1568))) * _1593);  // [sem: expr_sat]
    _1602 = saturate(select(_988, 1.0f, (pow(_1565, _1568))) * _1595);  // [sem: expr_sat]
    _1603 = saturate(select(_988, 1.0f, (pow(_1517, _1568))) * _1597);  // [sem: expr_sat]
    _1604 = saturate(select(_988, 1.0f, (pow(_1493, _1568))) * _1599);  // [sem: expr_sat]
    _1607 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1608 = WaveReadLaneFirst(_1607);
    [branch]
    if (!(_1608 == 0)) {
      _1616 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _1618 = (uint)((uint)(_1616)) >> 2;
      if (!(_1616 == 0)) {
        _1626 = max((saturate(dot(float3(_954, _955, _956), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1125);
        _1627 = _1618;
      } else {
        _1626 = _1125;
        _1627 = _1618;
      }
    } else {
      _1626 = _1125;
      _1627 = 0;
    }
    _1629 = _temporalReprojectionParams.w;
    _1631 = _environmentLightingHistory[1].w;
    _1634 = _renderParams.y;
    _1637 = saturate(max(_1626, ((_1631 + _1629) + _1634)));  // [sem: expr_sat]
    _1638 = (uint)((uint)(_1136)) + (uint)(1);
    _1640 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1135, _1638, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1645 = (uint)((uint)(_1135)) + (uint)(1);
    _1646 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1645, _1638, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1651 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1645, _1136, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1656 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1135, _1136, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1661 = dot(float4(_1601, _1602, _1603, _1604), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1670 = saturate(dot(float4(_1601, _1602, _1603, _1604), float4(float(_1640.w), float(_1646.w), float(_1651.w), float(_1656.w))) * (1.0f / max(1.0f, _1661)));
    _1675 = sqrt((_1109 * _1109) + (_1108 * _1108)) * 50.0f;
    if (_1259) {
      _1684 = saturate(1.0f - _1675);  // [sem: expr_sat]
    } else {
      _1684 = (1.0f - (saturate(_1675) * 0.5f));  // [sem: expr_sat]
    }
    _1686 = _bufferSizeAndInvSize.w;
    _1688 = max(1.0f, (_1686 * 2160.0f));
    _1689 = (_944 == 24);
    _1690 = select(_1689, 1.0f, _1670);
    _1693 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1698 = saturate(_1693.w);  // [sem: expr_sat]
    _1701 = 1.0f / max(1e-06f, _1661);
    _1703 = _1701 * _1601;
    _1704 = _1701 * _1602;
    _1705 = _1701 * _1603;
    _1706 = _1701 * _1604;
    if (!((_1701 * _1661) == 0.0f)) {
      _1719 = _renderParams.z;
      _1724 = saturate(saturate(max(_1637, (1.0f / ((min(31.0f, ((_1684 * 15.0f) * _1688)) * saturate((_1690 * _1690) * 4.0f)) + 1.0f))) + _1719));
    } else {
      _1724 = 1.0f;  // [sem: expr_sat]
    }
    _1765 = _exposure4.x;
    _1766 = 1.0f / _1765;
    _1767 = _exposure4.y;
    _1783 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1706 * float(_1656.x)) + ((_1705 * float(_1651.x)) + ((_1703 * float(_1640.x)) + (_1704 * float(_1646.x))))))) * _1767)))));
    _1784 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1706 * float(_1656.y)) + ((_1705 * float(_1651.y)) + ((_1703 * float(_1640.y)) + (_1704 * float(_1646.y))))))) * _1767)))));
    _1785 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1706 * float(_1656.z)) + ((_1705 * float(_1651.z)) + ((_1703 * float(_1640.z)) + (_1704 * float(_1646.z))))))) * _1767)))));
    bool __defer_1723_1815 = false;
    bool __defer_1723_1810 = false;
    if (_1634 == 0.0f) {
      if (_1025) {
        _1816 = _1783;
        _1817 = _1784;
        _1818 = _1785;
        _1819 = _1724;
        __defer_1723_1815 = true;
      } else {
        if (!_1026) {
          _1790 = dot(float3(_1783, _1784, _1785), float3(0.212671f, 0.71516f, 0.072169f));
          _1806 = ((min(_1790, _1693.y) / max(1e-06f, _1790)) * _1698) + saturate(1.0f - _1698);
          _1811 = saturate(((_1698 * 0.5f) * saturate(((_1693.x - _1790) * 2.0f) / max(1e-06f, _1693.x))) + _1724);  // [sem: expr_sat]
          _1812 = (_1806 * _1783);
          _1813 = (_1806 * _1784);
          _1814 = (_1806 * _1785);
        } else {
          _1811 = _1724;  // [sem: expr_sat]
          _1812 = _1783;
          _1813 = _1784;
          _1814 = _1785;
        }
        __defer_1723_1810 = true;
      }
    } else {
      _1811 = _1724;  // [sem: expr_sat]
      _1812 = _1783;
      _1813 = _1784;
      _1814 = _1785;
      __defer_1723_1810 = true;
    }
    if (__defer_1723_1810) {
      if (!_1689) {
        _1816 = _1812;
        _1817 = _1813;
        _1818 = _1814;
        _1819 = _1811;
        __defer_1723_1815 = true;
      } else {
        _1823 = _1812;
        _1824 = _1813;
        _1825 = _1814;
        _1826 = _1811;
        _1827 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1723_1815) {
      _1823 = _1816;
      _1824 = _1817;
      _1825 = _1818;
      _1826 = _1819;
      _1827 = saturate(_1670 + 0.0625f);  // [sem: expr_sat]
    }
    _1834 = (_1826 * (_954 - _1823)) + _1823;
    _1835 = (_1826 * (_955 - _1824)) + _1824;
    _1836 = (_1826 * (_956 - _1825)) + _1825;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_1834)), (half)(half(_1835)), (half)(half(_1836)), (half)(half(_1827)));
    _1844 = float(_1019);
    _1845 = float(_1020);
    _1846 = float(_1021);
    if ((_944 & -5) == 51) {
      _1853 = saturate(((_1845 + _1844) + _1846) * 1.2f);  // [sem: expr_sat]
    } else {
      _1853 = 1.0f;  // [sem: expr_sat]
    }
    _1854 = float(_1017);
    _1860 = (0.7f / min(max(max(max(_1844, _1845), _1846), 0.01f), 0.7f)) * _1853;
    _1870 = (((_1860 * _1844) + -0.04f) * _1854) + 0.04f;
    _1871 = (((_1860 * _1845) + -0.04f) * _1854) + 0.04f;
    _1872 = (((_1860 * _1846) + -0.04f) * _1854) + 0.04f;
    _1874 = select(_988, 1.0f, float(_958.y));
    if (!_988) {
      _1879 = (half)(saturate((half)(1.0h - (half)(_958.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1879 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1880 = float(_1879);
    _1886 = or((_944 == 98), or((_944 == 108), (_1024 == 96)));
    if (!_1886) {
      bool __branch_chain_1887;
      if ((uint)((int)(_944) + (int)(-105)) < (uint)2) {
        _1894 = _188;
        __branch_chain_1887 = true;
      } else {
        if (!((uint)((int)(_944) + (int)(-11)) < (uint)9)) {
          _1894 = false;
          __branch_chain_1887 = true;
        } else {
          _1937 = 0.0h;
          _1938 = _944;
          _1939 = 0.0f;
          _1940 = 0.0f;
          _1941 = 0.0f;
          __branch_chain_1887 = false;
        }
      }
      if (__branch_chain_1887) {
        _1896 = or((_944 == 107), _1894);
        _1899 = select(_1896, 0.0f, _1017);
        if (or(_1896, (!_982))) {
          bool __defer_1900_1919 = false;
          if (!(_944 == 33)) {
            if (_944 == 53) {
              if (!((((int)((uint)((_451 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1900_1919 = true;
              } else {
                _1937 = _1899;
                _1938 = 51;
                _1939 = 0.0f;
                _1940 = 0.0f;
                _1941 = 0.0f;
              }
            } else {
              if (_944 == 54) {
                _1937 = _1899;
                _1938 = select(((((int)((uint)((_451 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _1939 = 0.0f;
                _1940 = 0.0f;
                _1941 = 0.0f;
              } else {
                _1937 = _1899;
                _1938 = _944;
                _1939 = 0.0f;
                _1940 = 0.0f;
                _1941 = 0.0f;
              }
            }
          } else {
            __defer_1900_1919 = true;
          }
          if (__defer_1900_1919) {
            _1922 = (uint)((_451 * 255.0f) + 0.5f);
            _1924 = ((uint)((uint)(_1922)) >> 5) & 7;
            if (!(_1924 == 0)) {
              _1931 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1924) + (int)(1)))];
              _1932 = _1931.x;
              _1933 = _1931.y;
              _1937 = _1899;
              _1938 = _944;
              _1939 = min((1.0f - _1933), _1932);
              _1940 = (((float)((uint)((uint)(_1922 & 31)))) * 0.032258064f);
              _1941 = _1932;
            } else {
              _1937 = _1899;
              _1938 = _944;
              _1939 = 0.0f;
              _1940 = 0.0f;
              _1941 = 0.0f;
            }
          }
        } else {
          _1937 = 0.0h;
          _1938 = 65;
          _1939 = 0.0f;
          _1940 = 0.0f;
          _1941 = 0.0f;
        }
      }
    } else {
      _1937 = 0.0h;
      _1938 = _944;
      _1939 = 0.0f;
      _1940 = 0.0f;
      _1941 = 0.0f;
    }
    _1942 = float(_1018);
    _1943 = max(0.1f, _1942);
    _1947 = (_421 * _421) + (_419 * _419);
    _1950 = sqrt(_1947 + (_420 * _420)) * 2.0f;
    [branch]
    if (_1018 < 0.099975586h) {
      _1959 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _1959 = min(1000.0f, _1950);
    }
    _1962 = _nearFarProj.x;
    _1963 = _1962 / (_1959 + _124);
    _1965 = _projToPrevProj[0].x;
    _1966 = _projToPrevProj[1].x;
    _1967 = _projToPrevProj[3].x;
    _1969 = _projToPrevProj[0].y;
    _1970 = _projToPrevProj[1].y;
    _1971 = _projToPrevProj[3].y;
    _1973 = _projToPrevProj[0].z;
    _1974 = _projToPrevProj[1].z;
    _1975 = _projToPrevProj[3].z;
    _1977 = _projToPrevProj[0].w;
    _1978 = _projToPrevProj[1].w;
    _1979 = _projToPrevProj[3].w;
    _1981 = mad(_1969, _382, (_1965 * _380));
    _1985 = mad(_1970, _382, (_1966 * _380));
    _1989 = mad(_1971, _382, (_1967 * _380));
    _1991 = mad(_1975, _1963, _1989) + _1979;
    _1999 = mad(_1975, _115.x, _1989) + _1979;
    _2000 = (mad(_1973, _115.x, _1981) + _1977) / _1999;
    _2001 = (mad(_1974, _115.x, _1985) + _1978) / _1999;
    _2002 = _2000 - _380;
    _2003 = _2001 - _382;
    _2004 = ((mad(_1973, _1963, _1981) + _1977) / _1991) - _2000;
    _2005 = ((mad(_1974, _1963, _1985) + _1978) / _1991) - _2001;
    _2012 = _renderParams.y;
    _2014 = _1938 & -2;
    _2017 = (_1938 == 29);
    _2019 = select(or(_2017, or((_2014 == 24), (_2012 > 0.0f))), 1.0f, _1874);
    _2020 = _2019 * _353.x;
    _2021 = _2019 * _353.y;
    _2022 = _2019 * _353.z;
    _2023 = float(_1937);
    _2025 = _cavityParams.y;
    _2028 = min(max((_2025 + -1.0f), 0.0f), 2.0f);
    _2054 = saturate(saturate(1.0f - (((_2023 * _124) / max(0.001f, _1036)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2028 * 0.075f)) + max(0.02f, _1942)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2023) * 0.75f)));
    if (_1938 == 64) {
      _2063 = ((saturate(_124 * 0.25f) * (_2054 + -0.39990234f)) + 0.39990234f);
    } else {
      _2063 = _2054;
    }
    _2065 = (_2028 * 16.0f) + 16.0f;
    _2071 = select((_2028 > 1.0f), 0.0f, saturate((1.0f / _2065) * (_124 - _2065)));
    if (_1938 == 105) {
      _2082 = 1.0f;
      _2086 = select((_1938 == 65), 0.0f, _2082);
    } else {
      if (!((uint)(_1938 & 24) > (uint)23)) {
        _2082 = select((_1938 == 107), 1.0f, ((_2071 + _2063) - (_2071 * _2063)));
        _2086 = select((_1938 == 65), 0.0f, _2082);
      } else {
        _2086 = 0.0f;
      }
    }
    _2088 = _lightingParams.y;
    _2092 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    _2096 = saturate(1.0f - (select((_2088 == 0.0f), 0.0f, _2086) * _2092)) * saturate(sqrt((_2005 * _2005) + (_2004 * _2004)));
    bool __defer_2085_2107 = false;
    if ((uint)_1938 > (uint)50) {
      if ((uint)_1938 < (uint)68) {
        if (or((_1938 == 52), (_2014 == 66))) {
          __defer_2085_2107 = true;
        } else {
          _2110 = _1943;
        }
      } else {
        _2110 = _1943;
      }
    } else {
      if (_2014 == 66) {
        __defer_2085_2107 = true;
      } else {
        _2110 = _1943;
      }
    }
    if (__defer_2085_2107) {
      _2110 = max(0.9f, _1943);
    }
    _2111 = _2110 * _2110;
    _2112 = _2111 * _2111;
    _2125 = (((_2112 * _1541) - _1541) * _1541) + 1.0f;
    _2126 = (((_2112 * _1565) - _1565) * _1565) + 1.0f;
    _2127 = (((_2112 * _1517) - _1517) * _1517) + 1.0f;
    _2128 = (((_2112 * _1493) - _1493) * _1493) + 1.0f;
    _2145 = select(_2017, 1.0f, saturate((_2112 / (_2125 * _2125)) * _1541));
    _2146 = select(_2017, 1.0f, saturate((_2112 / (_2126 * _2126)) * _1565));
    _2147 = select(_2017, 1.0f, saturate((_2112 / (_2127 * _2127)) * _1517));
    _2148 = select(_2017, 1.0f, saturate((_2112 / (_2128 * _2128)) * _1493));
    _2168 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1645, _1638, 0))).x) * saturate(_1595)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1135, _1638, 0))).x) * saturate(_1593))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1645, _1136, 0))).x) * saturate(_1597))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1135, _1136, 0))).x) * saturate(_1599));
    _2184 = exp2(log2(saturate(max(((1.0f - _1943) * 0.75f), (1.0f - _1036)))) * 0.1f);
    _2186 = (_1943 * _1943) + 1.001f;
    _2202 = select(_2017, 1.0f, saturate((_1688 * _1688) * exp2(((((_2096 * 40.0f) * ((_2184 + _2186) / (_2186 - _2184))) + 1.0f) * 0.5f) * log2(saturate(_1943 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_1938)) + (uint)(-12))) < (uint)9), or((_1463 != 0), (_1938 == 40)))) {
      _2216 = ((saturate(_124 * 0.005f) * (_2202 + -1.0f)) + 1.0f);
      _2217 = false;
      _2218 = max(0.25f, _2168);
    } else {
      _2216 = _2202;
      _2217 = true;
      _2218 = _2168;
    }
    _2219 = _1108 - _2002;
    _2220 = _1109 - _2003;
    _2222 = ((uint)((int)((uint)((uint)(_1938)) + (uint)(-51))) < (uint)17);
    if (or(_2222, and(_1058, _2217))) {
      _2235 = (31.0f - (saturate(sqrt((_2220 * _2220) + (_2219 * _2219)) * 200.0f) * 24.0f));
    } else {
      _2235 = 63.0f;
    }
    _2240 = (_1943 * 3.0f) * saturate(1.0f - (_2096 * 20.0f));
    if (_2222) {
      _2244 = max(3.0f, _2240);
    } else {
      _2244 = _2240;
    }
    _2254 = _renderParams.z;
    if (_2254 > 0.0f) {
      _2261 = saturate((_2096 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2261 = 0.0f;  // [sem: expr_sat]
    }
    _2262 = max(max(saturate(_1637), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2244, ((_2218 * _2216) * _2235)) + 1.0f)))))), _2261);
    _2263 = _1938 & 24;
    _2264 = (_2263 == 24);
    [branch]
    if (_2264) {
      _2271 = _bufferSizeAndInvSize.x;
      _2272 = _bufferSizeAndInvSize.y;
      _2275 = (_2271 * ((_2002 * 0.5f) + _112)) + -0.5f;
      _2276 = (_2272 * (_113 - (_2003 * 0.5f))) + -0.5f;
      _2279 = (int)(floor(_2275));
      _2280 = (int)(floor(_2276));
      _2281 = (float)((int)(_2279));
      _2282 = (float)((int)(_2280));
      _2283 = _2275 - _2281;
      _2284 = _2276 - _2282;
      _2285 = 1.0f - _2283;
      _2286 = 1.0f - _2284;
      _2287 = _2286 * _2285;
      _2288 = _2286 * _2283;
      _2289 = _2285 * _2284;
      _2290 = _2284 * _2283;
      [branch]
      if (_2017) {
        _2293 = _bufferSizeAndInvSize.w;
        _2296 = _bufferSizeAndInvSize.z;
        _2312 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2281 + 0.5f) * _2296), ((_2282 + 0.5f) * _2293)));
        _2319 = mad(_2312.w, 16777216, mad(_2312.z, 65536, mad(_2312.y, 256, _2312.x)));
        _2348 = saturate(((float)((bool)(and(((uint)(_2319 & 24) > (uint)23), ((_2319 & 127) != 24))))) * saturate((_2145 * _1459) * _2289));
        _2349 = saturate(((float)((bool)(and(((uint)(_2319 & 6144) > (uint)5888), ((_2319 & 32512) != 6144))))) * saturate((_2146 * _1460) * _2290));
        _2350 = saturate(((float)((bool)(and(((uint)(_2319 & 1572864) > (uint)1507328), ((_2319 & 8323072) != 1572864))))) * saturate((_2147 * _1461) * _2288));
        _2351 = saturate(((float)((bool)(and(((uint)(_2319 & 402653184) > (uint)385875968), ((_2319 & 2130706432) != 402653184))))) * saturate((_2148 * _1462) * _2287));
        _2376 = max(saturate(min(max(((_1023 / (((_124 * _124) * 0.005f) + 1.0f)) + (_2096 * 500.0f)), 0.03125f), 0.5f) + _2262), saturate(1.0f - dot(float4(_2348, _2349, _2350, _2351), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2377 = _2279;
        _2378 = _2280;
        _2379 = _2348;  // [sem: expr_sat]
        _2380 = _2349;  // [sem: expr_sat]
        _2381 = _2350;  // [sem: expr_sat]
        _2382 = _2351;  // [sem: expr_sat]
      } else {
        _2376 = (saturate((sqrt((_2003 * _2003) + (_2002 * _2002)) * 50.0f) + 0.125f) * 0.875f);
        _2377 = _2279;
        _2378 = _2280;
        _2379 = _2289;  // [sem: expr_sat]
        _2380 = _2290;  // [sem: expr_sat]
        _2381 = _2288;  // [sem: expr_sat]
        _2382 = _2287;  // [sem: expr_sat]
      }
    } else {
      _2376 = _2262;
      _2377 = _1135;
      _2378 = _1136;
      _2379 = saturate(_2145 * _1593);  // [sem: expr_sat]
      _2380 = saturate(_2146 * _1595);  // [sem: expr_sat]
      _2381 = saturate(_2147 * _1597);  // [sem: expr_sat]
      _2382 = saturate(_2148 * _1599);  // [sem: expr_sat]
    }
    _2383 = (uint)((uint)(_2378)) + (uint)(1);
    _2385 = __3__36__0__0__g_specularResultPrev.Load(int3(_2377, _2383, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2398 = ((float)((bool)(!(_2264 ^ ((half)(_2385.w) < 0.0h))))) * _2379;
    _2404 = (uint)((uint)(_2377)) + (uint)(1);
    _2405 = __3__36__0__0__g_specularResultPrev.Load(int3(_2404, _2383, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2418 = ((float)((bool)(!(_2264 ^ ((half)(_2405.w) < 0.0h))))) * _2380;
    _2428 = __3__36__0__0__g_specularResultPrev.Load(int3(_2404, _2378, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2441 = ((float)((bool)(!(_2264 ^ ((half)(_2428.w) < 0.0h))))) * _2381;
    _2451 = __3__36__0__0__g_specularResultPrev.Load(int3(_2377, _2378, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2464 = ((float)((bool)(!(_2264 ^ ((half)(_2451.w) < 0.0h))))) * _2382;
    _2482 = -0.0f - min(0.0f, (-0.0f - ((((_2398 * float(_2385.x)) + (_2418 * float(_2405.x))) + (_2441 * float(_2428.x))) + (_2464 * float(_2451.x)))));
    _2483 = -0.0f - min(0.0f, (-0.0f - ((((_2398 * float(_2385.y)) + (_2418 * float(_2405.y))) + (_2441 * float(_2428.y))) + (_2464 * float(_2451.y)))));
    _2484 = -0.0f - min(0.0f, (-0.0f - ((((_2398 * float(_2385.z)) + (_2418 * float(_2405.z))) + (_2441 * float(_2428.z))) + (_2464 * float(_2451.z)))));
    _2493 = max(_2376, select(_2222, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1874) - _1880) * 2.0f))) * 0.25f)));
    if (_2012 == 0.0f) {
      if (and((_1938 != 52), and((_2263 != 24), (_2014 != 66)))) {
        _2502 = dot(float3(_2482, _2483, _2484), float3(0.212671f, 0.71516f, 0.072169f));
        _2503 = dot(float3(_2020, _2021, _2022), float3(0.212671f, 0.71516f, 0.072169f));
        _2505 = 1.0f / max(1e-06f, _2503);
        _2512 = ((min(_2502, _1693.z) / max(1e-09f, _2502)) * _1698) + saturate(1.0f - _1698);
        _2544 = max(max(max(_2493, ((_1698 * 0.5f) * saturate((((_1942 * 1000.0f) * _2096) * ((float(1.0h / ((half)(8.0h - ((half)(_1018 * 7.0h))))) * _1693.z) - _2502)) / max(1e-06f, _1693.z)))), (saturate(((_2502 - _2503) * _2096) * _2505) * 0.875f)), (saturate((_2502 - (_2503 * 4.0f)) * _2505) * 0.25f));
        _2545 = (_2512 * _2482);
        _2546 = (_2512 * _2483);
        _2547 = (_2512 * _2484);
      } else {
        _2544 = _2493;
        _2545 = _2482;
        _2546 = _2483;
        _2547 = _2484;
      }
    } else {
      _2544 = _2493;
      _2545 = _2482;
      _2546 = _2483;
      _2547 = _2484;
    }
    _2550 = _temporalReprojectionParams.w;
    _2552 = _environmentLightingHistory[1].w;
    _2559 = dot(float4(_2398, _2418, _2441, _2464), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2563 = (1.0f / max(((_2092 * 0.000999f) + 1e-06f), _2559)) * (1.0f - saturate(max(min(0.875f, _2544), (_2552 + _2550))));
    _2564 = _2563 * _1767;
    _2571 = saturate(1.0f - (_2563 * _2559));  // [sem: expr_sat]
    _2579 = (_2571 * max(0.001f, _1880)) - (_2563 * min(0.0f, (-0.0f - ((((_2398 * abs(float(_2385.w))) + (_2418 * abs(float(_2405.w)))) + (_2441 * abs(float(_2428.w)))) + (_2464 * abs(float(_2451.w)))))));
    _2589 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2564 * _2545) + (_2571 * _2020)))));
    _2590 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2564 * _2546) + (_2571 * _2021)))));
    _2591 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2564 * _2547) + (_2571 * _2022)))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_2589)), (half)(half(_2590)), (half)(half(_2591)), (half)(half(select(_2264, (-0.0f - _2579), _2579))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2218 * 0.984375f) + 0.015625f);
    _2603 = select(_2264, 0.0f, _2579);
    _2608 = float(half(lerp(_2603, 1.0f, _1942)));
    _2609 = (_2014 == 64);
    _2611 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_2609)) & _2611) == 0) {
      _2628 = saturate(exp2((_2608 * _2608) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2618 = _cavityParams.z;
      _2628 = select((_2618 > 0.0f), select(_189, 0.0f, _450), 1.0f);  // [sem: expr_sat]
    }
    _2630 = _cavityParams.x;
    _2631 = (_2630 == 0.0f);
    _2632 = select(_2631, 1.0f, _2628);
    _2633 = float(_207);
    _2634 = float(_208);
    _2635 = float(_209);
    if (_2609) {
      _2641 = (_2632 * _1870);
      _2642 = (_2632 * _1871);
      _2643 = (_2632 * _1872);
    } else {
      _2641 = _1870;
      _2642 = _1871;
      _2643 = _1872;
    }
    _2645 = _1844 * 0.875f;
    _2646 = _1845 * 0.875f;
    _2647 = _1846 * 0.875f;
    bool __defer_2640_2761 = false;
    if (!(_1938 == 37)) {
      _2649 = (_1938 == 54);
      _2650 = select(_2649, _2645, _2641);
      _2651 = select(_2649, _2646, _2642);
      _2652 = select(_2649, _2647, _2643);
      if (or((_1938 == 52), (_2014 == 66))) {
        _2667 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_941, _942, _943), float3(_424, _425, _426)))))), (1.0f - max(0.75f, (_2608 * 2.0f)))), 0.0f);
        _2673 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1036), (1.0f - _2608)), 0.0f);
        _2680 = ((_2673.x - _2667.x) * _939) + _2667.x;
        _2681 = ((_2673.y - _2667.y) * _939) + _2667.y;
        _2683 = (_2680 * 0.01f) + _2681;
        _2850 = _2680;
        _2851 = _2681;
        _2852 = _2683;
        _2853 = _2683;
        _2854 = _2683;
      } else {
        if ((uint)((int)((uint)((uint)(_1938)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2634) > 0.99f)) {
            _2691 = -0.0f - _2635;
            _2693 = rsqrt(dot(float3(_2691, 0.0f, _2633), float3(_2691, 0.0f, _2633)));  // [sem: invLength]
            _2697 = (_2693 * _2691);
            _2698 = (_2693 * _2633);
          } else {
            _2697 = 1.0f;
            _2698 = 0.0f;
          }
          _2700 = -0.0f - (_2634 * _2698);
          _2703 = (_2698 * _2633) - (_2697 * _2635);
          _2704 = _2697 * _2634;
          _2706 = rsqrt(dot(float3(_2700, _2703, _2704), float3(_2700, _2703, _2704)));  // [sem: invLength]
          _2711 = _viewPos.x;
          _2712 = _viewPos.y;
          _2713 = _viewPos.z;
          _2714 = _2711 + _419;
          _2715 = _2712 + _420;
          _2716 = _2713 + _421;
          _2721 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2697, 0.0f, _2698), float3(_2714, _2715, _2716)), dot(float3((_2706 * _2700), (_2703 * _2706), (_2706 * _2704)), float3(_2714, _2715, _2716))), 0.0f);
          _2725 = _2721.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2726 = _2721.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2727 = _2721.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2729 = rsqrt(dot(float3(_2725, _2726, _2727), float3(_2725, _2726, _2727)));  // [sem: invLength]
          _2733 = (_2725 * _2729) + _376;
          _2734 = (_2726 * _2729) + _377;
          _2735 = (_2727 * _2729) + _378;
          _2737 = rsqrt(dot(float3(_2733, _2734, _2735), float3(_2733, _2734, _2735)));  // [sem: invLength]
          _2750 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1036), (1.0f - _2608)), 0.0f);
          _2757 = _2750.y + (exp2(log2(saturate(dot(float3(_1028, _1029, _1030), float3((_2733 * _2737), (_2734 * _2737), (_2735 * _2737))))) * 32.0f) * 2.5f);
          _2850 = _2750.x;
          _2851 = _2750.y;
          _2852 = (_2757 + (_2750.x * _2650));
          _2853 = (_2757 + (_2750.x * _2651));
          _2854 = (_2757 + (_2750.x * _2652));
        } else {
          _2762 = _2650;
          _2763 = _2651;
          _2764 = _2652;
          __defer_2640_2761 = true;
        }
      }
    } else {
      _2762 = _2645;
      _2763 = _2646;
      _2764 = _2647;
      __defer_2640_2761 = true;
    }
    if (__defer_2640_2761) {
      bool __defer_2761_2832 = false;
      if (_2609) {
        if (_1938 == 65) {
          _2833 = _2762;
          _2834 = _2763;
          _2835 = _2764;
          __defer_2761_2832 = true;
        } else {
          _2770 = min(0.99f, _1036);
          _2775 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2770, saturate(1.0f - (_2608 * 1.33f))), 0.0f);
          _2780 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2770, saturate(1.0f - (_2608 * 0.47998047f))), 0.0f);
          _2784 = (_2780.x + _2775.x) * 0.5f;
          _2786 = (_2780.y + _2775.y) * 0.5f;
          _2850 = _2784;
          _2851 = _2786;
          _2852 = ((_2784 * _2762) + _2786);
          _2853 = ((_2784 * _2763) + _2786);
          _2854 = ((_2784 * _2764) + _2786);
        }
      } else {
        if (or((_1938 == 33), (_1938 == 53))) {
          _2803 = max(dot(float3(_1844, _1845, _1846), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2807 = sqrt(_1844) - _2803;
          _2808 = sqrt(_1845) - _2803;
          _2809 = sqrt(_1846) - _2803;
          _2816 = saturate(1.0f - (pow(_1036, 4.0f)));  // [sem: expr_sat]
          _2833 = ((((_2807 * _1939) + _2803) + (_2816 * (_2807 * (_1941 - _1939)))) * _1940);
          _2834 = ((((_2808 * _1939) + _2803) + ((_2808 * (_1941 - _1939)) * _2816)) * _1940);
          _2835 = ((((_2809 * _1939) + _2803) + ((_2809 * (_1941 - _1939)) * _2816)) * _1940);
        } else {
          _2833 = _2762;
          _2834 = _2763;
          _2835 = _2764;
        }
        __defer_2761_2832 = true;
      }
      if (__defer_2761_2832) {
        _2840 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1036), (1.0f - _2608)), 0.0f);
        _2850 = _2840.x;
        _2851 = _2840.y;
        _2852 = ((_2840.x * _2833) + _2840.y);
        _2853 = ((_2840.x * _2834) + _2840.y);
        _2854 = ((_2840.x * _2835) + _2840.y);
      }
    }
    _2857 = select(or(_2609, _2264), 1.0f, _2632) * _1766;
    _2864 = _1834 * _1766;
    _2865 = _1835 * _1766;
    _2866 = _1836 * _1766;
    bool __defer_2849_3124 = false;
    if (or(_1259, _988)) {
      _3125 = _1017;
      _3126 = _1018;
      _3127 = _1019;
      _3128 = _1020;
      _3129 = _1021;
      _3130 = _2603;
      __defer_2849_3124 = true;
    } else {
      if (!or((_944 == 6), or((_1024 == 106), or(((uint)((int)(_944) + (int)(-27)) < (uint)2), or((_944 == 105), (_944 == 26)))))) {
        if (!(_944 == 7)) {
          _2887 = exp2(log2(_2603) * (saturate(_124 * 0.03125f) + 1.0f));
          _2889 = _viewPos.x;
          _2890 = _viewPos.y;
          _2891 = _viewPos.z;
          _2897 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_2881;
          if (or((_944 == 15), or((_1024 == 12), ((_944 & -4) == 16)))) {
            _2916 = false;
            _2917 = true;
            __branch_chain_2881 = true;
          } else {
            if (!((uint)_944 > (uint)10)) {
              _2916 = true;
              _2917 = false;
              __branch_chain_2881 = true;
            } else {
              if ((uint)_944 < (uint)20) {
                _2916 = false;
                _2917 = false;
                __branch_chain_2881 = true;
              } else {
                if (!(_944 == 97)) {
                  _2916 = (_944 != 107);
                  _2917 = false;
                  __branch_chain_2881 = true;
                } else {
                  _3114 = _1854;
                  _3115 = _1942;
                  _3116 = _1844;
                  _3117 = _1845;
                  _3118 = _1846;
                  __branch_chain_2881 = false;
                }
              }
            }
          }
          if (__branch_chain_2881) {
            if (_2897.w < 1.0f) {
              _2921 = _weatherCheckFlag;
              if ((_2921 & 5) == 5) {
                if (_2897.y < 1.0f) {
                  _2927 = (_944 == 36);
                  if (!_2927) {
                    _2930 = _climateTextureSize.x;
                    _2931 = _climateTextureSize.y;
                    _2937 = _climateTextureOnePixelMeter.x;
                    _2938 = _climateTextureOnePixelMeter.y;
                    _2949 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2930) >> 1))) + ((_2889 + _419) / _2937)) / ((float)((int)(_2930)))), (1.0f - ((((float)((int)((int)(_2931) >> 1))) + ((_2891 + _421) / _2938)) / ((float)((int)(_2931)))))), 0.0f);
                    _2955 = _2949.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2956 = _2949.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2957 = _2949.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2958 = _2949.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2955 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2956 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2957 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2958 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2960 = _paramGlobalSand.x;
                  _2962 = _paramGlobalSand.y;
                  _2965 = 1.0f - saturate(((_2890 + _420) - _2960) / _2962);
                  if (!(_2965 <= 0.0f)) {
                    _2968 = saturate(_2887);  // [sem: _2887_sat]
                    _2981 = ((_2956 * 0.33951f) + (_2955 * 0.61312f)) + (_2957 * 0.04737f);
                    _2982 = ((_2956 * 0.91636f) + (_2955 * 0.0702f)) + (_2957 * 0.01345f);
                    _2983 = ((_2956 * 0.10958f) + (_2955 * 0.02062f)) + (_2957 * 0.8698f);
                    _2988 = select(_2917, 1.0f, ((float)((bool)(saturate(dot(float3(_376, _377, _378), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2990 = _enableSandAO;
                    bool __defer_2967_3023 = false;
                    if (_2990 == 1) {
                      _2993 = 1.0f - _2897.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2927) {
                        _3024 = ((((_2993 * 10.0f) * _2958) * _2965) * _2968);
                        __defer_2967_3023 = true;
                      } else {
                        _3004 = saturate(_2958 + -0.5f);  // [sem: expr_sat]
                        _3027 = _2981;
                        _3028 = _2982;
                        _3029 = _2983;
                        _3030 = ((((_3004 * 2.0f) * max((_2988 * _2897.x), min((_2968 * ((_2897.x * 7.0f) + 3.0f)), (_3004 * 40.0f)))) + (((_2993 * 10.0f) * _2968) * saturate((0.5f - _2958) * 2.0f))) * _2965);
                      }
                    } else {
                      _3022 = ((_2965 * _2958) * _2897.x) * _2988;
                      if (_2927) {
                        _3024 = _3022;
                        __defer_2967_3023 = true;
                      } else {
                        _3027 = _2981;
                        _3028 = _2982;
                        _3029 = _2983;
                        _3030 = _3022;  // [sem: _3024_sat]
                      }
                    }
                    if (__defer_2967_3023) {
                      _3027 = _2981;
                      _3028 = _2982;
                      _3029 = _2983;
                      _3030 = saturate(_3024);  // [sem: _3024_sat]
                    }
                  } else {
                    _3027 = 0.0f;
                    _3028 = 0.0f;
                    _3029 = 0.0f;
                    _3030 = 0.0f;  // [sem: _3024_sat]
                  }
                  _3034 = ((1.0f - _2897.w) * (1.0f - _2897.y)) * _3030;
                  _3035 = (_3034 > 0.0001f);
                  if (_3035) {
                    if (_2917) {
                      _3038 = saturate(_3034);  // [sem: _3034_sat]
                      _3065 = (((sqrt(_3027 * _1844) - _1844) * _3038) + _1844);
                      _3066 = (((sqrt(_3028 * _1845) - _1845) * _3038) + _1845);
                      _3067 = (((sqrt(_3029 * _1846) - _1846) * _3038) + _1846);
                    } else {
                      _3065 = ((_3034 * (_3027 - _1844)) + _1844);
                      _3066 = ((_3034 * (_3028 - _1845)) + _1845);
                      _3067 = ((_3034 * (_3029 - _1846)) + _1846);
                    }
                  } else {
                    _3065 = _1844;
                    _3066 = _1845;
                    _3067 = _1846;
                  }
                  if (and(_2927, _3035)) {
                    if (_2917) {
                      _3082 = (((sqrt(_1942 * 0.25f) - _1942) * saturate(_3034)) + _1942);
                      _3083 = _3065;
                      _3084 = _3066;
                      _3085 = _3067;
                    } else {
                      _3082 = ((_3034 * (0.25f - _1942)) + _1942);
                      _3083 = _3065;
                      _3084 = _3066;
                      _3085 = _3067;
                    }
                  } else {
                    _3082 = _1942;
                    _3083 = _3065;
                    _3084 = _3066;
                    _3085 = _3067;
                  }
                } else {
                  _3082 = _1942;
                  _3083 = _1844;
                  _3084 = _1845;
                  _3085 = _1846;
                }
                _3086 = saturate(_3083);  // [sem: _3083_sat]
                _3087 = saturate(_3084);  // [sem: _3084_sat]
                _3088 = saturate(_3085);  // [sem: _3085_sat]
                _3093 = (_3082 * (1.0f - _2887)) + _2887;
                _3096 = ((_3082 - _3093) * _2897.y) + _3093;
                _3103 = (((_2887 * _2887) * _2897.z) * ((float)((bool)(_2916)))) * saturate(dot(float3(_376, _377, _378), float3(0.0f, 1.0f, 0.0f)));
                _3104 = _3103 * -0.5f;
                _3114 = (_1854 - (_2887 * _1854));
                _3115 = (_3096 - (_3103 * _3096));
                _3116 = ((_3104 * _3086) + _3086);
                _3117 = ((_3104 * _3087) + _3087);
                _3118 = ((_3104 * _3088) + _3088);
              } else {
                _3114 = _1854;
                _3115 = _1942;
                _3116 = _1844;
                _3117 = _1845;
                _3118 = _1846;
              }
            } else {
              _3114 = _1854;
              _3115 = _1942;
              _3116 = _1844;
              _3117 = _1845;
              _3118 = _1846;
            }
          }
          _3125 = (half)(half(_3114));
          _3126 = (half)(half(_3115));
          _3127 = (half)(half(_3116));
          _3128 = (half)(half(_3117));
          _3129 = (half)(half(_3118));
          _3130 = _2887;
        } else {
          _3125 = _1017;
          _3126 = _1018;
          _3127 = _1019;
          _3128 = _1020;
          _3129 = _1021;
          _3130 = _2603;
        }
        __defer_2849_3124 = true;
      } else {
        _3136 = _2603;
        _3137 = _1019;
        _3138 = _1020;
        _3139 = _1021;
        _3140 = _1018;
        _3141 = _1017;
        _3142 = _2864;
        _3143 = _2865;
        _3144 = _2866;
        _3145 = 0.0f;
        _3146 = 0.0f;
        _3147 = 0.0f;
      }
    }
    if (__defer_2849_3124) {
      if (_1027) {
        _3136 = _3130;
        _3137 = _3127;
        _3138 = _3128;
        _3139 = _3129;
        _3140 = _3126;
        _3141 = _3125;
        _3142 = 0.0f;
        _3143 = 0.0f;
        _3144 = 0.0f;
        _3145 = (_2864 * _945);
        _3146 = (_2865 * _946);
        _3147 = (_2866 * _947);
      } else {
        _3136 = _3130;
        _3137 = _3127;
        _3138 = _3128;
        _3139 = _3129;
        _3140 = _3126;
        _3141 = _3125;
        _3142 = _2864;
        _3143 = _2865;
        _3144 = _2866;
        _3145 = 0.0f;
        _3146 = 0.0f;
        _3147 = 0.0f;
      }
    }
    _3149 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_988) {
      _3156 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3172 = min(1.0f, ((((float)((uint)((uint)(_3156.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3173 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3156.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3174 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3156.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3176 = rsqrt(dot(float3(_3172, _3173, _3174), float3(_3172, _3173, _3174)));  // [sem: invLength]
      _3184 = (half)(half(_3176 * _3172));
      _3185 = (half)(half(_3176 * _3173));
      _3186 = (half)(half(_3176 * _3174));
    } else {
      _3184 = _321;
      _3185 = _322;
      _3186 = _323;
    }
    _3188 = _sunDirection.y;
    _3189 = (_3188 > 0.0f);
    bool __branch_chain_3183;
    if (_3189) {
      __branch_chain_3183 = true;
    } else {
      _3192 = _moonDirection.y;
      if (_3188 > _3192) {
        __branch_chain_3183 = true;
      } else {
        __branch_chain_3183 = false;
      }
    }
    if (__branch_chain_3183) {
      _3195 = _sunDirection.x;
      _3196 = _sunDirection.z;
      _3201 = _3195;
      _3202 = _3188;
      _3203 = _3196;
    } else {
      _3198 = _moonDirection.x;
      _3199 = _moonDirection.z;
      _3201 = _3198;
      _3202 = _3192;
      _3203 = _3199;
    }
    bool __defer_3200_3208 = false;
    if (_3189) {
      __defer_3200_3208 = true;
    } else {
      _3206 = _moonDirection.y;
      if (_3188 > _3206) {
        __defer_3200_3208 = true;
      } else {
        _3244 = _precomputedAmbient7.w;
        _3246 = _underwaterLightExtinction;
        if (!(_3246 == 0.0f)) {
          _3250 = _atmosphereSeaBaseline;
          _3252 = _viewPos.y;
          _3253 = _underwaterExtinctionStartDepth;
          _3256 = _underwaterExtinctionEndDepth;
          _3261 = saturate(((_3250 - _3253) - _3252) / (_3256 - _3253));  // [sem: expr_sat]
        } else {
          _3261 = 0.0f;  // [sem: expr_sat]
        }
        _3263 = _underwatertExtinctionScale.x;
        _3268 = _exposure0.x;
        _3270 = _inverseExposureBoostMax;
        _3276 = _moonDirection.x;
        _3277 = _moonDirection.z;
        _3278 = _sunDirection.x;
        _3279 = _sunDirection.z;
        _3285 = ((exp2(((-0.0f - ((_3246 * _3261) * _3263)) / min(_3270, max(1.0f, _3268))) * 1.442695f) * _3244) * (0.5f - (dot(float3(_3278, _3188, _3279), float3(_3276, _3206, _3277)) * 0.5f)));
      }
    }
    if (__defer_3200_3208) {
      _3210 = _precomputedAmbient7.y;
      _3212 = _underwaterLightExtinction;
      if (!(_3212 == 0.0f)) {
        _3216 = _atmosphereSeaBaseline;
        _3218 = _viewPos.y;
        _3219 = _underwaterExtinctionStartDepth;
        _3222 = _underwaterExtinctionEndDepth;
        _3227 = saturate(((_3216 - _3219) - _3218) / (_3222 - _3219));  // [sem: expr_sat]
      } else {
        _3227 = 0.0f;  // [sem: expr_sat]
      }
      _3229 = _underwatertExtinctionScale.x;
      _3234 = _exposure0.x;
      _3236 = _inverseExposureBoostMax;
      _3285 = (exp2(((-0.0f - ((_3212 * _3227) * _3229)) / min(_3236, max(1.0f, _3234))) * 1.442695f) * _3210);
    }
    _3287 = _earthRadius;
    _3289 = _viewPos.x;
    _3290 = _viewPos.y;
    _3291 = _viewPos.z;
    _3292 = _3289 + _419;
    _3293 = _3290 + _420;
    _3294 = _3293 + _3287;
    _3295 = _3291 + _421;
    _3301 = sqrt(((_3292 * _3292) + (_3294 * _3294)) + (_3295 * _3295));
    _3306 = dot(float3((_3292 / _3301), (_3294 / _3301), (_3295 / _3301)), float3(_3201, _3202, _3203));
    _3308 = _atmosphereThickness;
    _3312 = min(max(((_3301 - _3287) / _3308), 16.0f), (_3308 + -16.0f));
    _3320 = max(_3312, 0.0f);
    _3327 = (-0.0f - sqrt((_3320 + (_3287 * 2.0f)) * _3320)) / (_3320 + _3287);
    if (_3306 > _3327) {
      _3350 = ((exp2(log2(saturate((_3306 - _3327) / (1.0f - _3327))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3350 = ((exp2(log2(saturate((_3327 - _3306) / (_3327 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3355 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3312 + -16.0f) / (_3308 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3350), 0.0f);
    _3359 = _rayleighScatteringColor;
    _3372 = _mieAerosolDensity;
    _3373 = _mieAerosolAbsorption;
    _3377 = ((_3355.y * 2e-05f) * _3372) * (_3373 + 1.0f);
    _3379 = _ozoneRatio;
    _3395 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3359)) >> 16) & 255)))) * 1.9607843e-07f) + (_3379 * 2.0556001e-06f)) * _3355.x) + _3377) * -1.442695f);
    _3396 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3359)) >> 8) & 255)))) * 1.9607843e-07f) + (_3379 * 4.9788005e-06f)) * _3355.x) + _3377) * -1.442695f);
    _3397 = exp2(((((_3379 * 2.1360002e-07f) + (((float)((uint)((uint)(_3359 & 255)))) * 1.9607843e-07f)) * _3355.x) + _3377) * -1.442695f);
    _3413 = sqrt(_1947);
    _3415 = _cloudAltitude;
    _3421 = (_3415 - (max(((_3413 * _3413) + -400000.0f), 0.0f) * 1e-06f)) - _3290;
    _3429 = _cloudThickness;
    _3433 = (_3429 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3202 > 0.0f))) - (int)((int)(uint)((int)(_3202 < 0.0f)))))) * 0.5f))) + _3421;
    if (_420 < _3421) {
      _3436 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3201, _3202, _3203));
      _3442 = select((abs(_3436) < 1e-08f), 1e+08f, ((_3433 - dot(float3(0.0f, 1.0f, 0.0f), float3(_419, _420, _421))) / _3436));
      _3448 = ((_3442 * _3201) + _419);
      _3449 = _3433;
      _3450 = ((_3442 * _3203) + _421);
    } else {
      _3448 = _419;
      _3449 = _420;
      _3450 = _421;
    }
    _3461 = _cloudScatteringCoefficient;
    _3462 = _distanceScale;
    _3470 = saturate(abs(_3202) * 4.0f);  // [sem: expr_sat]
    _3472 = (_3470 * _3470) * exp2(((_3462 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3448 * 5e-05f) + 0.5f), ((_3449 - _3421) / _3429), ((_3450 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3461 / _3462));
    _3479 = ((1.0f - _3472) * saturate(((_420 - _3429) - _3421) * 0.1f)) + _3472;
    _3480 = _3479 * (((_3396 * 0.33951f) + (_3395 * 0.61312f)) + (_3397 * 0.04737f));
    _3481 = _3479 * (((_3396 * 0.91636f) + (_3395 * 0.0702f)) + (_3397 * 0.01345f));
    _3482 = _3479 * (((_3396 * 0.10958f) + (_3395 * 0.02062f)) + (_3397 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3498 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3480 * _3285)
                : ((((_3480 * 0.61312f) + (_3481 * 0.33951f)) + (_3482 * 0.04737f)) * _3285);
    _3499 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3481 * _3285)
                : ((((_3480 * 0.0702f) + (_3481 * 0.91636f)) + (_3482 * 0.01345f)) * _3285);
    _3500 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3482 * _3285)
                : ((((_3480 * 0.02062f) + (_3481 * 0.10958f)) + (_3482 * 0.8698f)) * _3285);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3502 = _lightingParams.x;
    _3504 = _renderParams2.w;
    _3506 = float(_958.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3507 = float(_3149.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3508 = float(_3149.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3509 = float(_3149.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3510 = float(_3137);
    _3511 = float(_3138);
    _3512 = float(_3139);
    if (!_1886) {
      _3518 = and(_188, ((uint)((int)(_944) + (int)(-105)) < (uint)2));
    } else {
      _3518 = true;
    }
    _3520 = float(max(0.010002136h, _3140));
    _3521 = float(_3141);
    _3524 = (_944 == 107);
    _3527 = or(_982, or(((uint)((int)(_944) + (int)(-11)) < (uint)9), or(_3524, _3518)));
    if (or((_1024 == 26), or((_944 == 105), (_944 == 28)))) {
      _3539 = true;
      _3541 = _3539;
      _3542 = _3524;
    } else {
      _3536 = (_944 == 106);
      if (!(_944 == 19)) {
        _3539 = _3536;
        _3541 = _3539;
        _3542 = _3524;
      } else {
        _3541 = _3536;
        _3542 = true;
      }
    }
    _3549 = float(_3184);
    _3550 = float(_3185);
    _3551 = float(_3186);
    _3553 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_944 == 97) {
      _3565 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3553.x)) >> 2)))) * 0.015873017f);
      _3566 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3553.x) & 2)))) >> 1) + (int)(97));
      _3567 = 0.0f;
      _3568 = 0.0f;
      _3569 = 0.0f;
      _3570 = 0.0f;
    } else {
      _3565 = select(_3527, _3521, 0.0f);
      _3566 = _944;
      _3567 = _497;
      _3568 = _498;
      _3569 = _499;
      _3570 = _500;
    }
    _3573 = (_3566 == 40);
    _3577 = float(saturate(_208));
    _3578 = _3577 * _3577;
    _3579 = _3578 * _3578;
    _3580 = _3579 * _3579;
    _3582 = _bufferSizeAndInvSize.z;
    _3583 = _bufferSizeAndInvSize.w;
    _3591 = ((_3580 * _3580) * select(or(or((_944 == 29), or(_3541, _3542)), _3573), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3582 * _107), (_3583 * _108)), 0.0f))).y);
    _3596 = _3549 - (_3591 * _3549);
    _3597 = (_3591 * (1.0f - _3550)) + _3550;
    _3598 = _3551 - (_3591 * _3551);
    _3600 = rsqrt(dot(float3(_3596, _3597, _3598), float3(_3596, _3597, _3598)));  // [sem: invLength]
    _3601 = _3596 * _3600;
    _3602 = _3597 * _3600;
    _3603 = _3598 * _3600;
    _3604 = (_3566 == 37);
    if (!_3604) {
      _3608 = select(or(_3527, (_3566 == 54)), 0.0f, _3521);
      if ((_3566 & -5) == 51) {
        _3617 = _3608;
        _3618 = saturate(((_3511 + _3510) + _3512) * 1.2f);  // [sem: expr_sat]
      } else {
        _3617 = _3608;
        _3618 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3617 = 0.0f;
      _3618 = 1.0f;  // [sem: expr_sat]
    }
    _3624 = (0.7f / min(max(max(max(_3510, _3511), _3512), 0.01f), 0.7f)) * _3618;
    _3634 = (((_3624 * _3510) + -0.04f) * _3617) + 0.04f;
    _3635 = (((_3624 * _3511) + -0.04f) * _3617) + 0.04f;
    _3636 = (((_3624 * _3512) + -0.04f) * _3617) + 0.04f;
    _3637 = float(_3140);
    _3638 = _3566 & -2;
    _3639 = (_3638 == 64);
    _3642 = ((((int)(uint)(_3639)) & _2611) == 0);
    if (_3642) {
      _3655 = saturate(exp2((_3637 * _3637) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3645 = _cavityParams.z;
      _3655 = select((_3645 > 0.0f), select(_189, 0.0f, _450), 1.0f);  // [sem: expr_sat]
    }
    _3656 = select(_2631, 1.0f, _3655);
    if (_3639) {
      _3662 = (_3656 * _3634);
      _3663 = (_3656 * _3635);
      _3664 = (_3656 * _3636);
    } else {
      _3662 = _3634;
      _3663 = _3635;
      _3664 = _3636;
    }
    _3665 = _3520 * _3520;
    _3666 = _3665 * _3665;
    _3668 = ((uint)((int)(_3566) + (int)(-97)) < (uint)2);
    _3670 = select(_3668, 0.5f, (_3520 * 0.60009766f));
    _3671 = _3670 * _3670;
    _3672 = _3671 * _3671;
    _3673 = (_3566 == 108);
    bool __defer_3661_3689 = false;
    if (!or((_3566 == 98), or(_3673, (_3638 == 96)))) {
      if ((uint)((int)(_3566) + (int)(-105)) < (uint)2) {
        _3690 = _188;
        __defer_3661_3689 = true;
      } else {
        if ((uint)_3566 > (uint)11) {
          if (!or(((uint)_3566 < (uint)21), (_3566 == 107))) {
            _3690 = false;
            __defer_3661_3689 = true;
          } else {
            _3693 = false;
            _3694 = true;
          }
        } else {
          if (!(_3566 == 6)) {
            _3690 = false;
            __defer_3661_3689 = true;
          } else {
            _3693 = false;
            _3694 = true;
          }
        }
      }
    } else {
      _3690 = true;
      __defer_3661_3689 = true;
    }
    if (__defer_3661_3689) {
      _3693 = _3690;
      _3694 = (_3566 == 7);
    }
    _3699 = exp2(log2(float(_3149.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3692;
    if (_3189) {
      __branch_chain_3692 = true;
    } else {
      _3702 = _moonDirection.y;
      if (_3188 > _3702) {
        __branch_chain_3692 = true;
      } else {
        __branch_chain_3692 = false;
      }
    }
    if (__branch_chain_3692) {
      _3705 = _sunDirection.x;
      _3706 = _sunDirection.z;
      _3711 = _3705;
      _3712 = _3188;
      _3713 = _3706;
    } else {
      _3708 = _moonDirection.x;
      _3709 = _moonDirection.z;
      _3711 = _3708;
      _3712 = _3702;
      _3713 = _3709;
    }
    _3714 = _3498 * _3502;
    _3715 = _3499 * _3502;
    _3716 = _3500 * _3502;
    _3717 = _3711 - _424;
    _3718 = _3712 - _425;
    _3719 = _3713 - _426;
    _3721 = rsqrt(dot(float3(_3717, _3718, _3719), float3(_3717, _3718, _3719)));  // [sem: invLength]
    _3722 = _3721 * _3717;
    _3723 = _3721 * _3718;
    _3724 = _3721 * _3719;
    _3725 = dot(float3(float(select(_982, _207, _3184)), float(select(_982, _208, _3185)), float(select(_982, _209, _3186))), float3(_3711, _3712, _3713));
    _3726 = dot(float3(_3601, _3602, _3603), float3(_3711, _3712, _3713));
    _3728 = saturate(dot(float3(_3601, _3602, _3603), float3(_1028, _1029, _1030)));  // [sem: expr_sat]
    _3730 = saturate(dot(float3(_3601, _3602, _3603), float3(_3722, _3723, _3724)));  // [sem: expr_sat]
    _3731 = dot(float3(_1028, _1029, _1030), float3(_3722, _3723, _3724));
    _3733 = saturate(dot(float3(_3711, _3712, _3713), float3(_3722, _3723, _3724)));  // [sem: expr_sat]
    _3734 = (_3638 == 66);
    _3735 = (_3566 == 52);
    _3736 = or(_3735, _3734);
    bool __defer_3710_4060 = false;
    if (_3736) {
      _3738 = max(0.05f, _3520);
      _3740 = _bevelParams.y;
      if (_3735) {
        _3744 = _globalLightParams.z;
        _3748 = _globalLightParams.w;
        _3753 = (((asfloat(_3744) * _3520) + _3740) + (asfloat(_3748) * float(_279)));
      } else {
        _3753 = _3740;
      }
      _3767 = _1950 + 1.0f;
      _3771 = (_939 * 7.0f) + 1.0f;
      _3776 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_419, _420, _421), float3(((_943 * _2634) - (_942 * _2635)), ((_941 * _2635) - (_943 * _2633)), ((_942 * _2633) - (_941 * _2634)))) * 2.0f) / _3767) * _3771), (((dot(float3(_419, _420, _421), float3(_941, _942, _943)) * 0.5f) / _3767) * _3771)), 0.0f);
      _3783 = saturate((_3520 * 2.0f) + (_939 * 0.5f));  // [sem: expr_sat]
      _3784 = _3776.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3785 = _3776.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3786 = _3776.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3797 = dot(float3(_941, _942, _943), float3(_3711, _3712, _3713));
      _3798 = dot(float3(_941, _942, _943), float3(_1028, _1029, _1030));
      _3804 = cos(abs(asin(_3798) - asin(_3797)) * 0.5f);
      _3808 = _3711 - (_3797 * _941);
      _3809 = _3712 - (_3797 * _942);
      _3810 = _3713 - (_3797 * _943);
      _3814 = _1028 - (_3798 * _941);
      _3815 = _1029 - (_3798 * _942);
      _3816 = _1030 - (_3798 * _943);
      _3823 = rsqrt((dot(float3(_3814, _3815, _3816), float3(_3814, _3815, _3816)) * dot(float3(_3808, _3809, _3810), float3(_3808, _3809, _3810))) + 0.0001f) * dot(float3(_3808, _3809, _3810), float3(_3814, _3815, _3816));
      _3827 = sqrt(saturate((_3823 * 0.5f) + 0.5f));
      _3832 = _debugNormal.x;
      _3834 = _debugNormal.y;
      _3836 = _3738 * _3738;
      _3838 = _globalLightParams.y;
      _3843 = _variableRateShadingParams.z;
      _3845 = saturate(_3843 * _3836);  // [sem: expr_sat]
      _3846 = _variableRateShadingParams.w;
      _3848 = saturate(_3846 * _3836);  // [sem: expr_sat]
      _3849 = _3738 * 0.4f;
      _3850 = log2(_3510);
      _3851 = log2(_3511);
      _3852 = log2(_3512);
      _3856 = _3798 + _3797;
      _3857 = _3856 - (_3832 * _3753);
      _3858 = _3827 * 1.4142135f;
      _3859 = saturate(asfloat(_3838) * _3836) * _3858;
      _3861 = (_3857 * _3857) * -0.5f;
      _3867 = exp2((_3861 / (_3859 * _3859)) * 1.442695f) / (_3859 * 2.5066283f);
      _3873 = 1.0f - sqrt(saturate((dot(float3(_1028, _1029, _1030), float3(_3711, _3712, _3713)) * 0.5f) + 0.5f));
      _3874 = _3873 * _3873;
      _3880 = (_3827 * 0.25f) * (((_3874 * _3874) * (_3873 * 0.9534794f)) + 0.046520565f);
      if (_3566 == 66) {
        _3883 = (_3849 * _3849) * _3858;
        _3895 = (((exp2((_3861 / (_3883 * _3883)) * 1.442695f) / (_3883 * 2.5066283f)) + _3867) * _3880);
      } else {
        _3895 = (_3880 * _3867);
      }
      _3899 = _3856 - _3753;
      _3908 = 1.0f / ((1.19f / _3804) + (_3804 * 0.36f));
      _3913 = ((_3908 * (0.6f - (_3823 * 0.8f))) + 1.0f) * _3827;
      _3919 = 1.0f - (sqrt(saturate(1.0f - (_3913 * _3913))) * _3804);
      _3920 = _3919 * _3919;
      _3924 = 0.9534794f - ((_3920 * _3920) * (_3919 * 0.9534794f));
      _3925 = _3908 * _3913;
      _3930 = (sqrt(1.0f - (_3925 * _3925)) * 0.5f) / _3804;
      _3942 = ((_3924 * _3924) * (exp2((((_3899 * _3899) * -0.5f) / (_3845 * _3845)) * 1.442695f) / (_3845 * 2.5066283f))) * exp2(-5.741926f - (_3823 * 5.265837f));
      _3946 = _3856 - (_3834 * _3753);
      _3956 = 1.0f - (_3804 * 0.5f);
      _3957 = _3956 * _3956;
      _3961 = (_3957 * _3957) * (0.9534794f - (_3804 * 0.4767397f));
      _3963 = 0.9534794f - _3961;
      _3964 = 0.8f / _3804;
      _3980 = (((_3963 * _3963) * (_3961 + 0.046520565f)) * (exp2((((_3946 * _3946) * -0.5f) / (_3848 * _3848)) * 1.442695f) / (_3848 * 2.5066283f))) * exp2((_3823 * 24.525816f) + -24.208424f);
      _3987 = saturate(_3726);  // [sem: _3726_sat]
      _3997 = -0.0f - _3987;
      _4008 = saturate((_3726 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4013 = max(0.001f, dot(float3(_3510, _3511, _3512), float3(0.3f, 0.59f, 0.11f)));
      _4032 = ((((1.0f - abs(_3726)) - _4008) * 0.33f) + _4008) * 0.07957747f;
      _4034 = (exp2(log2(_3510 / _4013) * (1.0f - _3507)) * _4032) * sqrt(_3510);
      _4036 = (exp2(log2(_3511 / _4013) * (1.0f - _3508)) * _4032) * sqrt(_3511);
      _4038 = (exp2(log2(_3512 / _4013) * (1.0f - _3509)) * _4032) * sqrt(_3512);
      _4045 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3980 * exp2(log2(exp2(_3850)) * _3964)) + (_3942 * exp2(_3930 * _3850))) * _3997)))));
      _4046 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3980 * exp2(log2(exp2(_3851)) * _3964)) + (_3942 * exp2(_3930 * _3851))) * _3997)))));
      _4047 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3980 * exp2(log2(exp2(_3852)) * _3964)) + (_3942 * exp2(_3930 * _3852))) * _3997)))));
      _4057 = -0.0f - min(0.0f, ((_3507 * 0.31830987f) * min(0.0f, (-0.0f - ((_3895 * (lerp(_3784, 1.0f, _3783))) * _3987)))));
      _4058 = -0.0f - min(0.0f, ((_3508 * 0.31830987f) * min(0.0f, (-0.0f - ((_3895 * (lerp(_3785, 1.0f, _3783))) * _3987)))));
      _4059 = -0.0f - min(0.0f, ((_3509 * 0.31830987f) * min(0.0f, (-0.0f - ((_3895 * (lerp(_3786, 1.0f, _3783))) * _3987)))));
      if (!_3734) {
        _4061 = _4045;
        _4062 = _4046;
        _4063 = _4047;
        _4064 = _4057;
        _4065 = _4058;
        _4066 = _4059;
        _4067 = _4034;
        _4068 = _4036;
        _4069 = _4038;
        __defer_3710_4060 = true;
      } else {
        _4525 = _3731;
        _4526 = _3730;
        _4527 = _4045;
        _4528 = _4046;
        _4529 = _4047;
        _4530 = _4057;
        _4531 = _4058;
        _4532 = _4059;
        _4533 = _4034;
        _4534 = _4036;
        _4535 = _4038;
      }
    } else {
      _4061 = 0.0f;
      _4062 = 0.0f;
      _4063 = 0.0f;
      _4064 = 0.0f;
      _4065 = 0.0f;
      _4066 = 0.0f;
      _4067 = 0.0f;
      _4068 = 0.0f;
      _4069 = 0.0f;
      __defer_3710_4060 = true;
    }
    if (__defer_3710_4060) {
      if (!_3735) {
        _4071 = (_3566 == 33);
        _4072 = (_3566 == 53);
        _4073 = or(_4071, _4072);
        bool __defer_4070_4240 = false;
        if (_4073) {
          _4080 = _effectiveMetallicForVelvet;
          _4088 = (saturate(_3725) * 0.31830987f) * (((saturate(1.0f - _4080) + -1.0f) * _3570) + 1.0f);
          _4094 = max(dot(float3(_3510, _3511, _3512), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4095 = sqrt(_3510);
          _4096 = sqrt(_3511);
          _4097 = sqrt(_3512);
          _4098 = _4095 - _4094;
          _4099 = _4096 - _4094;
          _4100 = _4097 - _4094;
          _4107 = saturate(1.0f - (pow(_3728, 4.0f)));  // [sem: expr_sat]
          _4120 = (((_4099 * _3567) + _4094) + ((_4099 * (_3570 - _3567)) * _4107)) * _3568;
          _4123 = saturate(1.0f - saturate(_3731));  // [sem: expr_sat]
          _4124 = _4123 * _4123;
          _4126 = (_4124 * _4124) * _4123;
          _4129 = _4126 * saturate(_4120 * 50.0f);
          _4130 = 1.0f - _4126;
          _4131 = _4130 * _3568;
          _4135 = (_4131 * (((_4098 * _3567) + _4094) + (_4107 * (_4098 * (_3570 - _3567))))) + _4129;
          _4136 = (_4130 * _4120) + _4129;
          _4137 = (_4131 * (((_4100 * _3567) + _4094) + ((_4100 * (_3570 - _3567)) * _4107))) + _4129;
          _4138 = min(_3730, 0.9999f);
          _4139 = _4138 * _4138;
          _4140 = 1.0f - _4139;
          _4152 = (((exp2(((-0.0f - _4139) / (_4140 * _3666)) * 1.442695f) * 4.0f) / (_4140 * _4140)) + 1.0f) / ((_3666 * 12.566371f) + 3.1415927f);
          _4156 = ((_3728 + _3726) - (_3728 * _3726)) * 4.0f;
          _4160 = (_4135 * _4152) / _4156;
          _4161 = (_4136 * _4152) / _4156;
          _4162 = (_4137 * _4152) / _4156;
          _4163 = 1.0f - _3665;
          _4175 = (((_3730 * _3666) - _3730) * _3730) + 1.0f;
          _4179 = (_3666 / ((_4175 * _4175) * 3.1415927f)) * (0.5f / ((((_3728 * _4163) + _3665) * _3725) + (_3728 * ((_3725 * _4163) + _3665))));
          _4195 = saturate(_3726);  // [sem: _3726_sat]
          _4200 = (_3569 * 1.5f) + 2.5f;
          _4201 = _4200 * _4200;
          _4211 = (max(0.0f, (0.3f - _3725)) * 0.25f) * ((exp2(_4201 * -0.48089835f) * 3.0f) + exp2(_4201 * -1.442695f));
          _4236 = (((1.0f - _3570) * 0.4774648f) * saturate(_3569)) * saturate((pow(_3730, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3725))) * 3.0f));
          _4241 = (_4236 * _4095);
          _4242 = (_4236 * _4096);
          _4243 = (_4236 * _4097);
          _4244 = ((((max((_4179 * _4135), 0.0f) - _4160) * _3567) + _4160) * _4195);
          _4245 = ((((max((_4179 * _4136), 0.0f) - _4161) * _3567) + _4161) * _4195);
          _4246 = ((((max((_4179 * _4137), 0.0f) - _4162) * _3567) + _4162) * _4195);
          _4247 = (((_4095 * _3507) * _4211) + _4088);
          _4248 = (((_4096 * _3508) * _4211) + _4088);
          _4249 = (((_4097 * _3509) * _4211) + _4088);
          __defer_4070_4240 = true;
        } else {
          if (or((_3725 > 0.0f), (_3726 > 0.0f))) {
            _4241 = 0.0f;
            _4242 = 0.0f;
            _4243 = 0.0f;
            _4244 = 0.0f;
            _4245 = 0.0f;
            _4246 = 0.0f;
            _4247 = 0.0f;
            _4248 = 0.0f;
            _4249 = 0.0f;
            __defer_4070_4240 = true;
          } else {
            _4525 = _3731;
            _4526 = _3730;
            _4527 = _4061;
            _4528 = _4062;
            _4529 = _4063;
            _4530 = _4064;
            _4531 = _4065;
            _4532 = _4066;
            _4533 = _4067;
            _4534 = _4068;
            _4535 = _4069;
          }
        }
        if (__defer_4070_4240) {
          if (!_4071) {
            bool __defer_4250_4412 = false;
            if (_4072) {
              _4413 = _4064;
              _4414 = _4065;
              _4415 = _4066;
              _4416 = _4067;
              _4417 = _4068;
              _4418 = _4069;
              __defer_4250_4412 = true;
            } else {
              _4252 = saturate(_3725);  // [sem: _3725_sat]
              _4253 = 1.0f - _3666;
              _4254 = 1.0f - _3733;
              _4255 = _4254 * _4254;
              _4258 = ((_4255 * _4255) * _4254) + _3733;
              _4259 = 1.0f - _4252;
              _4260 = _4259 * _4259;
              _4265 = 1.0f - _3728;
              _4266 = _4265 * _4265;
              _4293 = (_4252 * 0.31830987f) * ((((_3733 * ((((_4253 * 34.5f) + -59.0f) * _4253) + 24.5f)) * exp2(-0.0f - (max(((_4253 * 73.2f) + -21.2f), 8.9f) * sqrt(_3730)))) + _4258) + ((((1.0f - ((_4260 * _4260) * (_4259 * 0.75f))) * (1.0f - ((_4266 * _4266) * (_4265 * 0.75f)))) - _4258) * saturate((_4253 * 2.2f) + -0.5f)));
              _4296 = saturate(1.0f - saturate(_3731));  // [sem: expr_sat]
              _4297 = _4296 * _4296;
              _4299 = (_4297 * _4297) * _4296;
              _4302 = _4299 * saturate(_3663 * 50.0f);
              _4303 = 1.0f - _4299;
              _4307 = (_4303 * _3662) + _4302;
              _4308 = (_4303 * _3663) + _4302;
              _4309 = (_4303 * _3664) + _4302;
              if (!(_3566 == 29)) {
                _4311 = saturate(_3726);  // [sem: _3726_sat]
                _4312 = 1.0f - _3665;
                _4324 = (((_3730 * _3666) - _3730) * _3730) + 1.0f;
                _4328 = (_3666 / ((_4324 * _4324) * 3.1415927f)) * (0.5f / ((((_3728 * _4312) + _3665) * _3726) + (_3728 * ((_3726 * _4312) + _3665))));
                _4339 = (max((_4328 * _4307), 0.0f) * _4311);
                _4340 = (max((_4328 * _4308), 0.0f) * _4311);
                _4341 = (max((_4328 * _4309), 0.0f) * _4311);
              } else {
                _4339 = 0.0f;
                _4340 = 0.0f;
                _4341 = 0.0f;
              }
              bool __defer_4338_4384 = false;
              bool __defer_4338_4379 = false;
              if (_3639) {
                if (_3566 == 65) {
                  _4385 = _4339;
                  _4386 = _4340;
                  _4387 = _4341;
                  __defer_4338_4384 = true;
                } else {
                  _4349 = 1.0f - _3671;
                  _4361 = (((_3730 * _3672) - _3730) * _3730) + 1.0f;
                  _4365 = (_3672 / ((_4361 * _4361) * 3.1415927f)) * (0.5f / ((((_3728 * _4349) + _3671) * _3726) + (_3728 * ((_3726 * _4349) + _3671))));
                  _4372 = saturate(_3726) * 0.39990234f;
                  _4380 = ((max((_4365 * _4307), 0.0f) * _4372) + (_4339 * 0.60009766f));
                  _4381 = ((max((_4365 * _4308), 0.0f) * _4372) + (_4340 * 0.60009766f));
                  _4382 = ((max((_4365 * _4309), 0.0f) * _4372) + (_4341 * 0.60009766f));
                  __defer_4338_4379 = true;
                }
              } else {
                _4380 = _4339;
                _4381 = _4340;
                _4382 = _4341;
                __defer_4338_4379 = true;
              }
              if (__defer_4338_4379) {
                if (_3566 == 65) {
                  _4385 = _4380;
                  _4386 = _4381;
                  _4387 = _4382;
                  __defer_4338_4384 = true;
                } else {
                  _4413 = _4380;
                  _4414 = _4381;
                  _4415 = _4382;
                  _4416 = _4293;
                  _4417 = _4293;
                  _4418 = _4293;
                  __defer_4250_4412 = true;
                }
              }
              if (__defer_4338_4384) {
                _4389 = _exposure2.x;
                _4390 = max(1e-06f, _4389);
                _4399 = ((_4252 * 50.265484f) * (pow(_3728, 16.0f))) / (((_4390 * _4390) * 1e+06f) + 1.0f);
                _4486 = ((((_4399 * _3510) - _4293) * _3565) + _4293);
                _4487 = ((((_4399 * _3511) - _4293) * _3565) + _4293);
                _4488 = ((((_4399 * _3512) - _4293) * _3565) + _4293);
                _4489 = _3731;
                _4490 = _3730;
                _4491 = _4385;
                _4492 = _4386;
                _4493 = _4387;
              }
            }
            if (__defer_4250_4412) {
              if (or(_3604, (_3566 == 54))) {
                _4423 = dot(float3(_1028, _1029, _1030), float3(_3601, _3602, _3603)) * 2.0f;
                _4427 = _1028 - (_4423 * _3601);
                _4428 = _1029 - (_4423 * _3602);
                _4429 = _1030 - (_4423 * _3603);
                _4430 = _3711 - _4427;
                _4431 = _3712 - _4428;
                _4432 = _3713 - _4429;
                _4434 = rsqrt(dot(float3(_4430, _4431, _4432), float3(_4430, _4431, _4432)));  // [sem: invLength]
                _4435 = _4430 * _4434;
                _4436 = _4431 * _4434;
                _4437 = _4432 * _4434;
                _4438 = -0.0f - _4427;
                _4439 = -0.0f - _4428;
                _4440 = -0.0f - _4429;
                _4442 = saturate(dot(float3(_3601, _3602, _3603), float3(_4438, _4439, _4440)));  // [sem: expr_sat]
                _4444 = saturate(dot(float3(_3601, _3602, _3603), float3(_4435, _4436, _4437)));  // [sem: expr_sat]
                _4446 = saturate(_3726);  // [sem: _3726_sat]
                _4457 = 1.0f - ((_4444 * _4444) * 0.9f);
                _4460 = (0.03183099f / (_4457 * _4457)) * (0.5f / ((((_4442 * 0.9f) + 0.1f) * _3726) + (_4442 * ((_3726 * 0.9f) + 0.1f))));
                _4486 = _4416;
                _4487 = _4417;
                _4488 = _4418;
                _4489 = dot(float3(_4438, _4439, _4440), float3(_4435, _4436, _4437));
                _4490 = _4444;
                _4491 = (((float(half(max((_4460 * _3510), 0.0f) * _4446)) - _4413) * 0.875f) + _4413);
                _4492 = (((float(half(max((_4460 * _3511), 0.0f) * _4446)) - _4414) * 0.875f) + _4414);
                _4493 = (((float(half(max((_4460 * _3512), 0.0f) * _4446)) - _4415) * 0.875f) + _4415);
              } else {
                _4486 = _4416;
                _4487 = _4417;
                _4488 = _4418;
                _4489 = _3731;
                _4490 = _3730;
                _4491 = _4413;
                _4492 = _4414;
                _4493 = _4415;
              }
            }
          } else {
            _4486 = _4067;
            _4487 = _4068;
            _4488 = _4069;
            _4489 = _3731;
            _4490 = _3730;
            _4491 = _4064;
            _4492 = _4065;
            _4493 = _4066;
          }
          _4515 = select(_4073, _4244, _4491) * _3507;
          _4516 = select(_4073, _4245, _4492) * _3508;
          _4517 = select(_4073, _4246, _4493) * _3509;
          _4525 = _4489;
          _4526 = _4490;
          _4527 = select(_4073, 0.0f, _4061);
          _4528 = select(_4073, 0.0f, _4062);
          _4529 = select(_4073, 0.0f, _4063);
          _4530 = select(_4073, (_4515 + _4241), _4515);
          _4531 = select(_4073, (_4516 + _4242), _4516);
          _4532 = select(_4073, (_4517 + _4243), _4517);
          _4533 = (select(_4073, _4247, (-0.0f - min(-0.0f, (-0.0f - _4486)))) * _3507);
          _4534 = (select(_4073, _4248, (-0.0f - min(-0.0f, (-0.0f - _4487)))) * _3508);
          _4535 = (select(_4073, _4249, (-0.0f - min(-0.0f, (-0.0f - _4488)))) * _3509);
        }
      } else {
        _4525 = _3731;
        _4526 = _3730;
        _4527 = _4061;
        _4528 = _4062;
        _4529 = _4063;
        _4530 = _4064;
        _4531 = _4065;
        _4532 = _4066;
        _4533 = _4067;
        _4534 = _4068;
        _4535 = _4069;
      }
    }
    if (_3694) {
      _4539 = max(0.0f, (0.3f - _3725)) * 0.23190688f;
      _4547 = ((_4539 * _3507) + _4533);
      _4548 = ((_4539 * _3508) + _4534);
      _4549 = ((_4539 * _3509) + _4535);
    } else {
      _4547 = _4533;
      _4548 = _4534;
      _4549 = _4535;
    }
    if (_3573) {
      _4553 = max(0.0f, (0.3f - _3725)) * 0.23190688f;
      _4561 = ((_4553 * _3507) + _4547);
      _4562 = ((_4553 * _3508) + _4548);
      _4563 = ((_4553 * _3509) + _4549);
    } else {
      _4561 = _4547;
      _4562 = _4548;
      _4563 = _4549;
    }
    _4565 = 1.0f - (_4525 * 0.85f);
    bool __defer_4560_4921 = false;
    bool __defer_4560_4902 = false;
    if (_3639) {
      _4569 = max(4.0f, _3699);
      _4570 = _4569 * _4569;
      _4572 = exp2(_4570 * -225.4211f);
      _4577 = exp2(_4570 * -29.807749f);
      _4585 = exp2(_4570 * -7.7149463f);
      _4591 = exp2(_4570 * -2.5444357f);
      _4593 = _4591 * 0.007f;
      _4598 = exp2(_4570 * -0.72497237f);
      _4613 = saturate(dot(float3(_3711, _3712, _3713), float3((-0.0f - _2633), (-0.0f - _2634), (-0.0f - _2635))) + 0.3f) * 0.31830987f;
      _4903 = _3507;
      _4904 = _3508;
      _4905 = _3509;
      _4906 = _4527;
      _4907 = _4528;
      _4908 = _4529;
      _4909 = ((_4613 * ((((((_4577 * 0.1f) + (_4572 * 0.233f)) + (_4585 * 0.118f)) + (_4591 * 0.113f)) + (_4598 * 0.358f)) + (exp2(_4570 * -0.19469568f) * 0.078f))) + _4561);
      _4910 = ((_4613 * (((((_4577 * 0.336f) + (_4572 * 0.455f)) + (_4585 * 0.198f)) + _4593) + (_4598 * 0.004f))) + _4562);
      _4911 = ((_4613 * (((_4577 * 0.344f) + (_4572 * 0.649f)) + _4593)) + _4563);
      __defer_4560_4902 = true;
    } else {
      if (_3736) {
        _4623 = dot(float3(_3510, _3511, _3512), float3(0.212671f, 0.71516f, 0.072169f)) * _3504;
        _4626 = _4623 + (_3506 - (_4623 * _3506));
        _4628 = saturate(_124 + -7.0f);  // [sem: expr_sat]
        _4644 = (((pow(_3507, 1.2f)) - _3507) * _4628) + _3507;
        _4645 = (((pow(_3508, 1.2f)) - _3508) * _4628) + _3508;
        _4646 = (((pow(_3509, 1.2f)) - _3509) * _4628) + _3509;
        _4652 = saturate(abs(dot(float3(_3711, _3712, _3713), float3(_941, _942, _943))));  // [sem: expr_sat]
        _4661 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4652, _3520, saturate(sqrt(sqrt(_3510)))), 0.0f);
        _4664 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4652, _3520, saturate(sqrt(sqrt(_3511)))), 0.0f);
        _4667 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4652, _3520, saturate(sqrt(sqrt(_3512)))), 0.0f);
        _4676 = min(0.99f, _4661.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4677 = min(0.99f, _4664.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4678 = min(0.99f, _4667.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4679 = min(0.99f, _4661.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4680 = min(0.99f, _4664.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4681 = min(0.99f, _4667.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4682 = _4676 * _4676;
        _4683 = _4677 * _4677;
        _4684 = _4678 * _4678;
        _4685 = _4679 * _4679;
        _4686 = _4680 * _4680;
        _4687 = _4681 * _4681;
        _4688 = _4685 * _4679;
        _4689 = _4686 * _4680;
        _4690 = _4687 * _4681;
        _4691 = 1.0f - _4682;
        _4692 = 1.0f - _4683;
        _4693 = 1.0f - _4684;
        _4703 = _4691 * _4691;
        _4704 = _4692 * _4692;
        _4705 = _4693 * _4693;
        _4706 = _4703 * _4691;
        _4707 = _4704 * _4692;
        _4708 = _4705 * _4693;
        _4716 = min(max(_3520, 0.18f), 0.6f);
        _4717 = _4716 * _4716;
        _4718 = _4717 * 0.25f;
        _4719 = _4717 * 4.0f;
        _4721 = (_4677 + _4676) + _4678;
        _4722 = _4676 / _4721;
        _4723 = _4677 / _4721;
        _4724 = _4678 / _4721;
        _4725 = dot(float3(_4717, _4718, _4719), float3(_4722, _4723, _4724));
        _4726 = _4725 * _4725;
        _4730 = (asin(min(max(dot(float3(_941, _942, _943), float3(_1028, _1029, _1030)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_941, _942, _943), float3(_3711, _3712, _3713)), -1.0f), 1.0f))) * 0.5f;
        _4731 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4722, _4723, _4724));
        _4741 = _4731 * _4731;
        _4764 = (_4680 + _4679) + _4681;
        _4768 = dot(float3(_4717, _4718, _4719), float3((_4679 / _4764), (_4680 / _4764), (_4681 / _4764)));
        _4772 = sqrt((_4768 * _4768) + (_4726 * 2.0f));
        _4790 = (_4768 * 3.0f) + (_4725 * 2.0f);
        _4797 = (((_4688 + _4679) * ((_4682 * 0.7f) + 1.0f)) * _4772) / ((_4790 * _4688) + _4679);
        _4798 = (((_4689 + _4680) * ((_4683 * 0.7f) + 1.0f)) * _4772) / ((_4790 * _4689) + _4680);
        _4799 = (((_4690 + _4681) * ((_4684 * 0.7f) + 1.0f)) * _4772) / ((_4790 * _4690) + _4681);
        _4803 = _4730 - (((_4741 * (((_4682 * 4.0f) * _4685) + (_4703 * 2.0f))) * (1.0f - ((_4685 * 2.0f) / _4703))) / _4706);
        _4810 = _4730 - (((_4741 * (((_4683 * 4.0f) * _4686) + (_4704 * 2.0f))) * (1.0f - ((_4686 * 2.0f) / _4704))) / _4707);
        _4817 = _4730 - (((_4741 * (((_4684 * 4.0f) * _4687) + (_4705 * 2.0f))) * (1.0f - ((_4687 * 2.0f) / _4705))) / _4708);
        _4825 = (1.0f - _939) * 2.1f;
        _4846 = (_939 * 0.31830987f) * saturate(_3725);
        _4903 = _4644;
        _4904 = _4645;
        _4905 = _4646;
        _4906 = (((_4626 * _3714) * _4644) * ((((((_4688 * _4682) / _4706) + ((_4679 * _4682) / _4691)) * _4825) * exp2((((_4803 * _4803) * -0.5f) / ((_4797 * _4797) + _4726)) * 1.442695f)) + _4527));
        _4907 = (((_4626 * _3715) * _4645) * ((((((_4689 * _4683) / _4707) + ((_4680 * _4683) / _4692)) * _4825) * exp2((((_4810 * _4810) * -0.5f) / ((_4798 * _4798) + _4726)) * 1.442695f)) + _4528));
        _4908 = (((_4626 * _3716) * _4646) * ((((((_4690 * _4684) / _4708) + ((_4681 * _4684) / _4693)) * _4825) * exp2((((_4817 * _4817) * -0.5f) / ((_4799 * _4799) + _4726)) * 1.442695f)) + _4529));
        _4909 = (_4846 * _4644);
        _4910 = (_4846 * _4645);
        _4911 = (_4846 * _4646);
        __defer_4560_4902 = true;
      } else {
        if (_3693) {
          if (_3566 == 97) {
            _4922 = ((_4530 * _3714) * _3507);
            _4923 = ((_4531 * _3715) * _3508);
            _4924 = ((_4532 * _3716) * _3509);
            _4925 = (_4561 * _3714);
            _4926 = (_4562 * _3715);
            _4927 = (_4563 * _3716);
            _4928 = _4527;
            _4929 = _4528;
            _4930 = _4529;
            _4931 = _3507;
            _4932 = _3508;
            _4933 = _3509;
            __defer_4560_4921 = true;
          } else {
            if ((uint)((int)(_3566) + (int)(-105)) < (uint)2) {
              _5063 = (_4561 * _3714);
              _5064 = (_4562 * _3715);
              _5065 = (_4563 * _3716);
              _5066 = _4527;
              _5067 = _4528;
              _5068 = _4529;
              _5069 = ((_4530 * _3714) * _3507);
              _5070 = ((_4531 * _3715) * _3508);
              _5071 = ((_4532 * _3716) * _3509);
            } else {
              if (!(_3699 >= 999.9f)) {
                _4877 = ((max(0.002f, _3699) * 0.4f) / ((_3565 * 100.0f) + 0.1f));
              } else {
                _4877 = 1000.0f;
              }
              _4878 = _4877 * _4877;
              _4888 = (((_3565 * 0.25f) * (0.022082746f / (_4565 * _4565))) * max(0.0f, (0.3f - _3725))) * ((exp2(_4878 * -0.48089835f) * 3.0f) + exp2(_4878 * -1.442695f));
              _4903 = _3507;
              _4904 = _3508;
              _4905 = _3509;
              _4906 = _4527;
              _4907 = _4528;
              _4908 = _4529;
              _4909 = (_4888 + _4561);
              _4910 = (_4888 + _4562);
              _4911 = (_4888 + _4563);
              __defer_4560_4902 = true;
            }
          }
        } else {
          _4903 = _3507;
          _4904 = _3508;
          _4905 = _3509;
          _4906 = _4527;
          _4907 = _4528;
          _4908 = _4529;
          _4909 = _4561;
          _4910 = _4562;
          _4911 = _4563;
          __defer_4560_4902 = true;
        }
      }
    }
    if (__defer_4560_4902) {
      _4912 = _4909 * _3714;
      _4913 = _4910 * _3715;
      _4914 = _4911 * _3716;
      _4916 = (_4530 * _3714) * _4903;
      _4918 = (_4531 * _3715) * _4904;
      _4920 = (_4532 * _3716) * _4905;
      if (_3668) {
        _4922 = _4916;
        _4923 = _4918;
        _4924 = _4920;
        _4925 = _4912;
        _4926 = _4913;
        _4927 = _4914;
        _4928 = _4906;
        _4929 = _4907;
        _4930 = _4908;
        _4931 = _4903;
        _4932 = _4904;
        _4933 = _4905;
        __defer_4560_4921 = true;
      } else {
        _5063 = _4912;
        _5064 = _4913;
        _5065 = _4914;
        _5066 = _4906;
        _5067 = _4907;
        _5068 = _4908;
        _5069 = _4916;
        _5070 = _4918;
        _5071 = _4920;
      }
    }
    if (__defer_4560_4921) {
      if (and((_124 < 1000.0f), (_3141 == 0.0h))) {
        if (!(abs(_2634) > 0.99f)) {
          _4941 = -0.0f - _2635;
          _4943 = rsqrt(dot(float3(_4941, 0.0f, _2633), float3(_4941, 0.0f, _2633)));  // [sem: invLength]
          _4947 = (_4943 * _4941);
          _4948 = (_4943 * _2633);
        } else {
          _4947 = 1.0f;
          _4948 = 0.0f;
        }
        _4950 = -0.0f - (_2634 * _4948);
        _4953 = (_4948 * _2633) - (_4947 * _2635);
        _4954 = _4947 * _2634;
        _4956 = rsqrt(dot(float3(_4950, _4953, _4954), float3(_4950, _4953, _4954)));  // [sem: invLength]
        _4964 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4947, 0.0f, _4948), float3(_3292, _3293, _3295)), dot(float3((_4956 * _4950), (_4953 * _4956), (_4956 * _4954)), float3(_3292, _3293, _3295))), 0.0f);
        _4968 = _4964.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4969 = _4964.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4970 = _4964.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4972 = rsqrt(dot(float3(_4968, _4969, _4970), float3(_4968, _4969, _4970)));  // [sem: invLength]
        _4976 = (_4968 * _4972) + _3601;
        _4977 = (_4969 * _4972) + _3602;
        _4978 = (_4970 * _4972) + _3603;
        _4980 = rsqrt(dot(float3(_4976, _4977, _4978), float3(_4976, _4977, _4978)));  // [sem: invLength]
        _4981 = _4976 * _4980;
        _4982 = _4977 * _4980;
        _4983 = _4978 * _4980;
        _4995 = abs(((_105 * 2.0f) * _3582) + -1.0f);
        _4996 = abs(1.0f - ((_106 * 2.0f) * _3583));
        _4999 = saturate(_4995 * _4995);  // [sem: expr_sat]
        _5000 = saturate(_4996 * _4996);  // [sem: expr_sat]
        _5014 = dot(float3((-0.0f - _4981), (-0.0f - _4982), (-0.0f - _4983)), float3(_3711, _3712, _3713));
        _5016 = saturate(dot(float3(_4981, _4982, _4983), float3(_1028, _1029, _1030)));  // [sem: expr_sat]
        _5018 = saturate(1.0f - _4525);  // [sem: expr_sat]
        _5019 = _5018 * _5018;
        _5021 = (_5019 * _5019) * _5018;
        _5037 = 1.0f - ((_4526 * _4526) * 0.9999f);
        _5044 = (max((((3.1830987e-05f / (_5037 * _5037)) * (0.5f / ((((_5016 * 0.9999f) + 0.0001f) * _5014) + (_5016 * ((_5014 * 0.9999f) + 0.0001f))))) * (lerp(_5021, 1.0f, 0.08f))), 0.0f) * saturate(_5014)) + (exp2(log2(saturate(dot(float3(_1028, _1029, _1030), float3(_4981, _4982, _4983)))) * 1024.0f) * 50.0f);
        _5049 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5000 * _5000) * (3.0f - (_5000 * 2.0f)))) * (1.0f - ((_4999 * _4999) * (3.0f - (_4999 * 2.0f)))));
        _5063 = _4925;
        _5064 = _4926;
        _5065 = _4927;
        _5066 = _4928;
        _5067 = _4929;
        _5068 = _4930;
        _5069 = ((((_5049 * _3714) * _4931) * _5044) + _4922);
        _5070 = ((((_5049 * _3715) * _4932) * _5044) + _4923);
        _5071 = ((((_5049 * _3716) * _4933) * _5044) + _4924);
      } else {
        _5063 = _4925;
        _5064 = _4926;
        _5065 = _4927;
        _5066 = _4928;
        _5067 = _4929;
        _5068 = _4930;
        _5069 = _4922;
        _5070 = _4923;
        _5071 = _4924;
      }
    }
    _5078 = _5063 + _3142;
    _5079 = _5064 + _3143;
    _5080 = _5065 + _3144;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 2.06.00]
    // Description: Thin leaves and grass (stencil ids 12..18) let part of the sun or moon light through
    //              to the side the camera sees. The game gives foliage only a soft back-light term that
    //              ignores where the camera is, so plants seen against a low sun look no brighter than
    //              with the sun behind the viewer. This adds the light scattered forward through the leaf
    //              toward the camera, scaled by the scene shadow and the light colour, so it appears only
    //              where the light reaches the plant and is zero once the light is beside or behind the
    //              camera. The helper caps it so the front lobe, the game's back-light term and this
    //              together never exceed what a white surface facing the light returns. The sums below
    //              are direct diffuse light before the surface colour, which the game applies later.
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_120 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1028, _1029, _1030),
          float3(_3711, _3712, _3713),
          float3(float(select(_982, _207, _3184)), float(select(_982, _208, _3185)), float(select(_982, _209, _3186))),
          _3725,
          float3(_3507, _3508, _3509),
          float3(_3714, _3715, _3716));
      _5078 += _rndx_ft.x;
      _5079 += _rndx_ft.y;
      _5080 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5082 = _frameNumber.x;
    _5083 = (uint)((uint)(_5082)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5083)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5083)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5078)), (half)(half(_5079)), (half)(half(_5080)), 1.0f);
    }
    _5098 = ((uint)(_3566 & 24) > (uint)23);
    if (_3642) {
      _5115 = saturate(exp2((_3637 * _3637) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5105 = _cavityParams.z;
      _5115 = select((_5105 > 0.0f), select(_189, 0.0f, _1022), 1.0f);  // [sem: expr_sat]
    }
    _5117 = _cavityParams.x;
    _5122 = _underwaterLightExtinction;
    if (!(_5122 == 0.0f)) {
      _5126 = _atmosphereSeaBaseline;
      _5128 = _viewPos.y;
      _5129 = _underwaterExtinctionStartDepth;
      _5132 = _underwaterExtinctionEndDepth;
      _5137 = saturate(((_5126 - _5129) - _5128) / (_5132 - _5129));  // [sem: expr_sat]
    } else {
      _5137 = 0.0f;  // [sem: expr_sat]
    }
    _5139 = _underwatertExtinctionScale.x;
    _5144 = _exposure0.x;
    _5146 = _inverseExposureBoostMax;
    _5150 = exp2(((-0.0f - ((_5122 * _5137) * _5139)) / min(_5146, max(1.0f, _5144))) * 1.442695f);
    _5163 = select(_3639, 1.0f, (select((_5117 == 0.0f), 1.0f, _5115) * select(and(_188, _5098), (1.0f - _1022), 1.0f)));
    _5167 = min(60000.0f, ((((_2852 * _2589) * _2857) - min(0.0f, (-0.0f - (_5069 * _5150)))) * _5163));
    _5168 = min(60000.0f, ((((_2853 * _2590) * _2857) - min(0.0f, (-0.0f - (_5070 * _5150)))) * _5163));
    _5169 = min(60000.0f, ((((_2854 * _2591) * _2857) - min(0.0f, (-0.0f - (_5071 * _5150)))) * _5163));
    _5171 = _renderParams.x;
    _5172 = 1.0f - _5171;
    _5179 = half((_5171 * _3510) + _5172);
    _5180 = half((_5171 * _3511) + _5172);
    _5181 = half((_5171 * _3512) + _5172);
    _5182 = _3566 & -5;
    if (!or(((uint)((int)(_3566) + (int)(-53)) < (uint)2), (_5182 == 33))) {
      if (_5182 == 51) {
        _5198 = _3141;
        _5199 = saturate(((float(_5179) + float(_5180)) + float(_5181)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5198 = _3141;
        _5199 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5198 = 0.0h;
      _5199 = 1.0f;  // [sem: expr_sat]
    }
    _5200 = float(_5198);
    _5201 = float(_5179);
    _5202 = float(_5180);
    _5203 = float(_5181);
    _5209 = (0.7f / min(max(max(max(_5201, _5202), _5203), 0.01f), 0.7f)) * _5199;
    _5216 = ((_5209 * _5201) + -0.04f) * _5200;
    _5217 = ((_5209 * _5202) + -0.04f) * _5200;
    _5218 = ((_5209 * _5203) + -0.04f) * _5200;
    _5219 = _5216 + 0.04f;
    _5220 = _5217 + 0.04f;
    _5221 = _5218 + 0.04f;
    if (or(_3668, or(_3735, or(_3734, or((_3566 == 33), (_3566 == 53)))))) {
      _5233 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1036), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5237 = _5233.x;
      _5238 = _5233.y;
    } else {
      _5237 = _2850;
      _5238 = _2851;
    }
    _5242 = (_5237 * _5219) + _5238;
    _5243 = (_5237 * _5220) + _5238;
    _5244 = (_5237 * _5221) + _5238;
    _5246 = (1.0f - _5237) - _5238;
    _5253 = ((0.96f - _5216) * 0.04761905f) + _5219;
    _5254 = ((0.96f - _5217) * 0.04761905f) + _5220;
    _5255 = ((0.96f - _5218) * 0.04761905f) + _5221;
    _5272 = saturate(1.0f - _3136);  // [sem: expr_sat]
    _5273 = (((_5242 * _5253) / (1.0f - (_5246 * _5253))) * _5246) * _5272;
    _5274 = (((_5243 * _5254) / (1.0f - (_5246 * _5254))) * _5246) * _5272;
    _5275 = (((_5244 * _5255) / (1.0f - (_5246 * _5255))) * _5246) * _5272;
    _5286 = float(1.0h - _5198);
    _5296 = half(((_5286 * _5201) * saturate((1.0f - _5242) - _5273)) + _5273);
    _5297 = half(((_5286 * _5202) * saturate((1.0f - _5243) - _5274)) + _5274);
    _5298 = half(((_5286 * _5203) * saturate((1.0f - _5244) - _5275)) + _5275);
    _5299 = (_3566 == 65);
    if (_5299) {
      _5307 = _exposure2.x;
      _5308 = max(1e-06f, _5307);
      _5316 = (exp2(log2(saturate(dot(float3(_3549, _3550, _3551), float3(_1028, _1029, _1030)))) * 16.0f) * 50.265484f) / (((_5308 * _5308) * 1e+06f) + 1.0f);
      _5333 = (((((float(_5296) * _5078) * _5316) - _5078) * _986) + _5078);
      _5334 = (((((float(_5297) * _5079) * _5316) - _5079) * _986) + _5079);
      _5335 = (((((float(_5298) * _5080) * _5316) - _5080) * _986) + _5080);
    } else {
      _5333 = _5078;
      _5334 = _5079;
      _5335 = _5080;
    }
    _5340 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x) * 0.31830987f;
    _5348 = _renderParams2.x;
    if (and(_3639, (_5348 == 0.0f))) {
      _5362 = true;
      _5363 = (half)(exp2((half)((half)(log2(_5296)) * 0.5h)));
      _5364 = (half)(exp2((half)((half)(log2(_5297)) * 0.5h)));
      _5365 = (half)(exp2((half)((half)(log2(_5298)) * 0.5h)));
    } else {
      _5362 = false;
      _5363 = _5296;
      _5364 = _5297;
      _5365 = _5298;
    }
    _5366 = float(_5363);
    _5367 = float(_5364);
    _5368 = float(_5365);
    _5372 = (min(65535.0f, _5066) + _3145) + (_5366 * ((_5340 * _3498) + _5333));
    _5373 = (min(65535.0f, _5067) + _3146) + (_5367 * ((_5340 * _3499) + _5334));
    _5374 = (min(65535.0f, _5068) + _3147) + (_5368 * ((_5340 * _3500) + _5335));
    _5403 = exp2((saturate(_452) * 20.0f) + -8.0f) + -0.00390625f;
    _5404 = _5403 * select((_449 < 0.04045f), (_449 * 0.07739938f), exp2(log2((_449 + 0.055f) * 0.94786733f) * 2.4f));
    _5405 = _5403 * select((_450 < 0.04045f), (_450 * 0.07739938f), exp2(log2((_450 + 0.055f) * 0.94786733f) * 2.4f));
    _5406 = _5403 * select((_451 < 0.04045f), (_451 * 0.07739938f), exp2(log2((_451 + 0.055f) * 0.94786733f) * 2.4f));
    _5419 = ((_5404 * 0.61312f) + (_5405 * 0.33951f)) + (_5406 * 0.04737f);
    _5420 = ((_5404 * 0.0702f) + (_5405 * 0.91636f)) + (_5406 * 0.01345f);
    _5421 = ((_5404 * 0.02062f) + (_5405 * 0.10958f)) + (_5406 * 0.8698f);
    if (_375) {
      _5427 = (_5419 + _5372);
      _5428 = (_5420 + _5373);
      _5429 = (_5421 + _5374);
    } else {
      _5427 = _5372;
      _5428 = _5373;
      _5429 = _5374;
    }
    _5439 = (_5427 * select(_5362, _5366, 1.0f)) + (_5200 * _5167);
    _5440 = (_5428 * select(_5362, _5367, 1.0f)) + (_5200 * _5168);
    _5441 = (_5429 * select(_5362, _5368, 1.0f)) + (_5200 * _5169);
    if (!_145) {
      _5443 = QuadReadLaneAt(_5439, 0);
      _5444 = QuadReadLaneAt(_5440, 0);
      _5445 = QuadReadLaneAt(_5441, 0);
      _5446 = QuadReadLaneAt(_5439, 1);
      _5447 = QuadReadLaneAt(_5440, 1);
      _5448 = QuadReadLaneAt(_5441, 1);
      _5452 = QuadReadLaneAt(_5439, 2);
      _5453 = QuadReadLaneAt(_5440, 2);
      _5454 = QuadReadLaneAt(_5441, 2);
      _5458 = QuadReadLaneAt(_5439, 3);
      _5459 = QuadReadLaneAt(_5440, 3);
      _5460 = QuadReadLaneAt(_5441, 3);
      _5468 = ((((_5446 + _5443) + _5452) + _5458) * 0.25f);
      _5469 = ((((_5447 + _5444) + _5453) + _5459) * 0.25f);
      _5470 = ((((_5448 + _5445) + _5454) + _5460) * 0.25f);
    } else {
      _5468 = _5439;
      _5469 = _5440;
      _5470 = _5441;
    }
    _5473 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_5473) {
      _5475 = dot(float3(_5468, _5469, _5470), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _5468), min(60000.0f, _5469), min(60000.0f, _5470), min(60000.0f, select((_1627 != 0), (-0.0f - _5475), _5475)));
    }
    if (!_145) {
      _5488 = QuadReadLaneAt(_5167, 0);
      _5489 = QuadReadLaneAt(_5168, 0);
      _5490 = QuadReadLaneAt(_5169, 0);
      _5491 = QuadReadLaneAt(_5167, 1);
      _5492 = QuadReadLaneAt(_5168, 1);
      _5493 = QuadReadLaneAt(_5169, 1);
      _5497 = QuadReadLaneAt(_5167, 2);
      _5498 = QuadReadLaneAt(_5168, 2);
      _5499 = QuadReadLaneAt(_5169, 2);
      _5503 = QuadReadLaneAt(_5167, 3);
      _5504 = QuadReadLaneAt(_5168, 3);
      _5505 = QuadReadLaneAt(_5169, 3);
      _5513 = ((((_5491 + _5488) + _5497) + _5503) * 0.25f);
      _5514 = ((((_5492 + _5489) + _5498) + _5504) * 0.25f);
      _5515 = ((((_5493 + _5490) + _5499) + _5505) * 0.25f);
    } else {
      _5513 = _5167;
      _5514 = _5168;
      _5515 = _5169;
    }
    _5530 = _isPhotosensitiveMode_isAllolwBlood;
    _5535 = _exposure0.y;
    _5538 = (min(_5535, 20.0f) * 0.01f) * select(((_5530 & 2) != 0), 0.02f, 1.0f);
    _5545 = max(min(60000.0f, (_5538 * (pow(_5513, 1.25f)))), 1e-05f);
    _5546 = max(min(60000.0f, (_5538 * (pow(_5514, 1.25f)))), 1e-05f);
    _5547 = max(min(60000.0f, (_5538 * (pow(_5515, 1.25f)))), 1e-05f);
    _5553 = (max(max(_5545, _5546), _5547) + min(min(_5545, _5546), _5547)) * 0.5f;
    _5557 = min(_5553, 100.0f);
    _5558 = _5557 * (_5545 / _5553);
    _5559 = _5557 * (_5546 / _5553);
    _5560 = _5557 * (_5547 / _5553);
    _5561 = (float)((int)(_102));
    _5562 = (float)((int)(_104));
    _5566 = _bufferSizeAndInvSize.z;
    _5567 = _bufferSizeAndInvSize.w;
    _5569 = _glareSourceSpecularSize.x;
    _5570 = _glareSourceSpecularSize.y;
    _5571 = (float)((uint)((uint)(_5569)));
    _5572 = (float)((uint)((uint)(_5570)));
    _5573 = _5571 * _5566;
    _5575 = _5572 * _5567;
    _5579 = (int)(floor(_5573 * (_5561 + 1.0f)));
    _5580 = (int)(floor(_5575 * (_5562 + 1.0f)));
    if (_5473) {
      [branch]
      if (and((_5580 != ((int)(floor(_5575 * (_5562 + -1.0f))))), (_5579 != ((int)(floor(_5573 * (_5561 + -1.0f))))))) {
        _5600 = ((((float)((int)(_5579))) + 0.5f) / _5571) + _1114;
        _5601 = ((((float)((int)(_5580))) + 0.5f) / _5572) - _1115;
        _5603 = _glareSourceSpecularHistoryWeight;
        _5613 = select(or(or((_5600 < 0.0f), (_5600 > 1.0f)), or((_5601 < 0.0f), (_5601 > 1.0f))), 1.0f, saturate(max(_5603, max(_1826, saturate(1.0f - (saturate(_1661) * 2.0f))))));
        [branch]
        if (_5613 < 1.0f) {
          _5618 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5600, _5601), 0.0f);
          _5625 = min(0.0f, (-0.0f - _5618.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5626 = min(0.0f, (-0.0f - _5618.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5627 = min(0.0f, (-0.0f - _5618.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5638 = (((_5625 + _5558) * _5613) - _5625);
          _5639 = (((_5626 + _5559) * _5613) - _5626);
          _5640 = (((_5627 + _5560) * _5613) - _5627);
        } else {
          _5638 = _5558;
          _5639 = _5559;
          _5640 = _5560;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_5579, _5580)] = float3(_5638, _5639, _5640);
      }
    }
    if (_5098) {
      _5652 = and((_5198 == 0.0h), and(and((_5363 < 0.010002136h), (_5364 < 0.010002136h)), (_5365 < 0.010002136h)));
    } else {
      _5652 = false;
    }
    _5653 = (_3566 == 96);
    if (or(or(_5098, or(_3673, or(_5653, _3639))), and((_124 <= 10.0f), _3668))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5167)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5168)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5169)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2603)))))));
      _5679 = _enableSpecularBlur;
      bool __defer_5660_5685 = false;
      if (or(_3639, (_5679 != 0))) {
        if (!_5299) {
          __defer_5660_5685 = true;
        } else {
          _5694 = _5427;
          _5695 = _5428;
          _5696 = _5429;
        }
      } else {
        if (or(_5653, _3673)) {
          __defer_5660_5685 = true;
        } else {
          _5694 = _5427;
          _5695 = _5428;
          _5696 = _5429;
        }
      }
      if (__defer_5660_5685) {
        _5694 = (_5427 + _5167);
        _5695 = (_5428 + _5168);
        _5696 = (_5429 + _5169);
      }
    } else {
      _5694 = (_5427 + _5167);
      _5695 = (_5428 + _5168);
      _5696 = (_5429 + _5169);
    }
    if (and(_375, ((uint)((int)(_3566) + (int)(-51)) > (uint)16))) {
      _5701 = dot(float3(_5419, _5420, _5421), float3(0.212671f, 0.71516f, 0.072169f));
      _5705 = max((max(_5701, 1.0f) / max(_5701, 0.1f)), 0.0f);
      _5716 = ((_5694 - _5419) + (_5705 * _5419));
      _5717 = ((_5695 - _5420) + (_5705 * _5420));
      _5718 = ((_5696 - _5421) + (_5705 * _5421));
    } else {
      _5716 = _5694;
      _5717 = _5695;
      _5718 = _5696;
    }
    _5719 = min(60000.0f, _5716);
    _5720 = min(60000.0f, _5717);
    _5721 = min(60000.0f, _5718);
    if (!_129) {
      [branch]
      if (_5652) {
        _5726 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _5727 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _5728 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _5733 = (_5726 + _5719);
        _5734 = (_5727 + _5720);
        _5735 = (_5728 + _5721);
      } else {
        _5733 = _5719;
        _5734 = _5720;
        _5735 = _5721;
      }
      _5737 = _renderParams.y;
      if (!(_5737 == 0.0f)) {
        _5741 = _exposure3.w;
        _5744 = dot(float3(_5733, _5734, _5735), float3(0.212671f, 0.71516f, 0.072169f));
        _5745 = min((max(0.01f, _5741) * 4096.0f), _5744);
        _5749 = max(1e-09f, _5744);
        _5754 = ((_5745 * _5733) / _5749);
        _5755 = ((_5745 * _5734) / _5749);
        _5756 = ((_5745 * _5735) / _5749);
      } else {
        _5754 = _5733;
        _5755 = _5734;
        _5756 = _5735;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_120 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_958.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5754 *= _rndx_ao;
        _5755 *= _rndx_ao;
        _5756 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_5754, _5755, _5756, 1.0f);
    }
  }
}
