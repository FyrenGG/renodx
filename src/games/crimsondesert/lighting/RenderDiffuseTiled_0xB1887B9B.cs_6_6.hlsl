// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "diffuse_brdf.hlsli"
#include "foliage_common.hlsli"
#include "purkinje_common.hlsli"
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
  half _280;
  half _281;
  half _282;
  half _283;
  half _284;
  half _322;
  half _323;
  half _324;
  half _325;
  float _350;
  float _351;
  float _352;
  bool _368;
  float _450;
  float _451;
  float _452;
  float _453;
  float _487;
  float _488;
  float _489;
  float _490;
  int _496;
  half _497;
  float _498;
  float _499;
  float _500;
  float _501;
  half _529;
  float _530;
  float _539;
  float _558;
  float _559;
  float _566;
  half _567;
  float _568;
  float _569;
  float _570;
  float _572;
  half _573;
  float _574;
  float _575;
  float _576;
  half _585;
  float _607;
  float _926;
  float _940;
  half _941;
  float _942;
  float _943;
  float _944;
  int _945;
  float _946;
  float _947;
  float _948;
  bool _972;
  bool _973;
  bool _976;
  bool _977;
  bool _978;
  float _996;
  float _1007;
  float _1008;
  half _1018;
  half _1019;
  half _1020;
  half _1021;
  half _1022;
  float _1023;
  float _1024;
  float _1036;
  bool _1059;
  float _1068;
  float _1109;
  float _1110;
  float _1201;
  float _1279;
  float _1460;
  float _1461;
  float _1462;
  float _1463;
  int _1464;
  float _1627;
  int _1628;
  float _1685;
  float _1725;
  float _1812;
  float _1813;
  float _1814;
  float _1815;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
  float _1824;
  float _1825;
  float _1826;
  float _1827;
  float _1828;
  float _1854;
  half _1880;
  bool _1895;
  half _1938;
  int _1939;
  float _1940;
  float _1941;
  float _1942;
  float _1960;
  float _2064;
  float _2083;
  float _2087;
  float _2111;
  float _2217;
  bool _2218;
  float _2219;
  float _2236;
  float _2245;
  float _2262;
  float _2377;
  int _2378;
  int _2379;
  float _2380;
  float _2381;
  float _2382;
  float _2383;
  float _2545;
  float _2546;
  float _2547;
  float _2548;
  float _2629;
  float _2642;
  float _2643;
  float _2644;
  float _2698;
  float _2699;
  float _2763;
  float _2764;
  float _2765;
  float _2834;
  float _2835;
  float _2836;
  float _2851;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  bool _2917;
  bool _2918;
  float _2956;
  float _2957;
  float _2958;
  float _2959;
  float _3025;
  float _3028;
  float _3029;
  float _3030;
  float _3031;
  float _3066;
  float _3067;
  float _3068;
  float _3083;
  float _3084;
  float _3085;
  float _3086;
  float _3115;
  float _3116;
  float _3117;
  float _3118;
  float _3119;
  half _3126;
  half _3127;
  half _3128;
  half _3129;
  half _3130;
  float _3131;
  float _3137;
  half _3138;
  half _3139;
  half _3140;
  half _3141;
  half _3142;
  float _3143;
  float _3144;
  float _3145;
  float _3146;
  float _3147;
  float _3148;
  half _3185;
  half _3186;
  half _3187;
  float _3202;
  float _3203;
  float _3204;
  float _3228;
  float _3262;
  float _3286;
  float _3351;
  float _3449;
  float _3450;
  float _3451;
  bool _3519;
  bool _3540;
  bool _3542;
  bool _3543;
  float _3566;
  int _3567;
  float _3568;
  float _3569;
  float _3570;
  float _3571;
  float _3618;
  float _3619;
  float _3656;
  float _3663;
  float _3664;
  float _3665;
  bool _3691;
  bool _3694;
  bool _3695;
  float _3712;
  float _3713;
  float _3714;
  float _3754;
  float _3896;
  float _4062;
  float _4063;
  float _4064;
  float _4065;
  float _4066;
  float _4067;
  float _4068;
  float _4069;
  float _4070;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4249;
  float _4250;
  float _4340;
  float _4341;
  float _4342;
  float _4381;
  float _4382;
  float _4383;
  float _4386;
  float _4387;
  float _4388;
  float _4414;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4419;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4494;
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
  float _4536;
  float _4548;
  float _4549;
  float _4550;
  float _4562;
  float _4563;
  float _4564;
  float _4867;
  float _4883;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4889;
  float _4890;
  float _4891;
  float _4902;
  float _4903;
  float _4904;
  float _4916;
  float _4917;
  float _4918;
  float _4919;
  float _4920;
  float _4921;
  float _4922;
  float _4923;
  float _4924;
  float _4925;
  float _4926;
  float _4927;
  float _4929;
  float _4930;
  float _4931;
  float _4932;
  float _4933;
  float _4934;
  float _4935;
  float _4936;
  float _4937;
  float _4938;
  float _4939;
  float _4940;
  float _4954;
  float _4955;
  float _5070;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5075;
  float _5076;
  float _5077;
  float _5078;
  float _5122;
  float _5159;
  float _5160;
  float _5161;
  float _5326;
  float _5327;
  float _5328;
  float _5329;
  float _5330;
  float _5331;
  float _5348;
  float _5641;
  float _5642;
  float _5643;
  half _5682;
  float _5683;
  float _5721;
  float _5722;
  float _5817;
  float _5818;
  float _5819;
  bool _5846;
  half _5847;
  half _5848;
  half _5849;
  float _5911;
  float _5912;
  float _5913;
  float _5952;
  float _5953;
  float _5954;
  float _5997;
  float _5998;
  float _5999;
  float _6122;
  float _6123;
  float _6124;
  bool _6136;
  float _6178;
  float _6179;
  float _6180;
  float _6200;
  float _6201;
  float _6202;
  float _6217;
  float _6218;
  float _6219;
  float _6238;
  float _6239;
  float _6240;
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
  int _211;
  half _225;
  half _226;
  float _231;
  float _232;
  float _236;
  float _238;
  float _245;
  float _246;
  float _247;
  float _249;
  float _252;
  float _253;
  float _254;
  float _255;
  float _262;
  float _263;
  float _264;
  half _286;
  half _290;
  half _291;
  half _292;
  half _308;
  half _309;
  half _310;
  half4 _327;
  float _331;
  float _332;
  float _333;
  float _335;
  bool _336;
  half4 _339;
  float4 _354;
  bool _376;
  float _377;
  float _378;
  float _379;
  float _381;
  float _383;
  float _385;
  float _386;
  float _387;
  float _388;
  float _390;
  float _391;
  float _392;
  float _393;
  float _395;
  float _396;
  float _397;
  float _398;
  float _400;
  float _401;
  float _402;
  float _403;
  float _419;
  float _420;
  float _421;
  float _422;
  float _424;
  float _425;
  float _426;
  float _427;
  bool _430;
  bool _431;
  bool _433;
  bool _437;
  float4 _444;
  uint _472;
  int _474;
  float4 _481;
  float _482;
  float _483;
  float _492;
  bool _503;
  bool _504;
  bool _505;
  int _508;
  float _511;
  float _514;
  float _542;
  float _543;
  float _545;
  float _546;
  float _547;
  float _561;
  float _578;
  float _586;
  float _587;
  float _588;
  float _589;
  float _590;
  float _591;
  float _592;
  float _594;
  int _598;
  int _602;
  float _608;
  float _612;
  float _613;
  float _614;
  float _615;
  float _619;
  float _625;
  float _627;
  float _629;
  float _631;
  float _632;
  float _634;
  float _635;
  float _636;
  float _637;
  float _641;
  float _642;
  float _653;
  float _658;
  float _659;
  float _663;
  float _664;
  float _668;
  float _680;
  float _684;
  float _706;
  float _716;
  float _717;
  float _718;
  float _727;
  float2 _736;
  float2 _739;
  float2 _742;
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
  float _764;
  float _774;
  float _775;
  float _776;
  float _777;
  float _778;
  float _779;
  float _787;
  float _788;
  float _789;
  float _790;
  float _792;
  float _793;
  float _794;
  float _795;
  float _796;
  float _797;
  float _798;
  float _799;
  float _809;
  float _832;
  float _836;
  float _840;
  float _858;
  float _865;
  float _866;
  float _867;
  float _876;
  float _883;
  float _890;
  float _918;
  float _919;
  float _920;
  float _921;
  float _955;
  float _956;
  float _957;
  half2 _959;
  bool _964;
  bool _969;
  float _981;
  bool _983;
  bool _984;
  float _987;
  bool _989;
  bool _991;
  uint _998;
  half _1009;
  bool _1013;
  int _1025;
  bool _1026;
  bool _1027;
  bool _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1037;
  int _1038;
  bool _1039;
  float _1070;
  float _1071;
  float _1072;
  float _1074;
  float _1075;
  float _1076;
  float _1078;
  float _1079;
  float _1080;
  float _1082;
  float _1083;
  float _1084;
  float _1096;
  float2 _1103;
  float _1112;
  float _1114;
  float _1115;
  float _1116;
  float _1117;
  float _1118;
  float _1126;
  float _1128;
  float _1129;
  float _1132;
  float _1133;
  int _1136;
  int _1137;
  float _1138;
  float _1139;
  float _1142;
  float _1143;
  float _1144;
  float _1145;
  int4 _1148;
  int _1171;
  float _1192;
  float _1193;
  float _1194;
  float _1196;
  float _1197;
  float _1198;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1212;
  float _1216;
  float _1233;
  float _1234;
  float _1237;
  bool _1252;
  float _1254;
  float _1256;
  bool _1260;
  float _1263;
  float _1264;
  float _1265;
  float _1285;
  float _1287;
  float _1292;
  float _1293;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  float _1298;
  float _1299;
  float _1301;
  float _1314;
  float _1315;
  float _1316;
  float _1317;
  int _1319;
  int _1320;
  int _1321;
  int _1322;
  bool _1344;
  int _1346;
  bool _1348;
  int _1350;
  bool _1352;
  int _1354;
  bool _1356;
  bool _1369;
  bool _1371;
  bool _1380;
  bool _1402;
  int4 _1466;
  float _1485;
  float _1486;
  float _1487;
  float _1489;
  float _1494;
  float _1509;
  float _1510;
  float _1511;
  float _1513;
  float _1518;
  float _1533;
  float _1534;
  float _1535;
  float _1537;
  float _1542;
  float _1557;
  float _1558;
  float _1559;
  float _1561;
  float _1566;
  float _1569;
  float _1586;
  float _1587;
  float _1588;
  float _1589;
  float _1594;
  float _1596;
  float _1598;
  float _1600;
  float _1602;
  float _1603;
  float _1604;
  float _1605;
  int _1608;
  int _1609;
  int _1617;
  int _1619;
  float _1630;
  float _1632;
  float _1635;
  float _1638;
  uint _1639;
  half4 _1641;
  uint _1646;
  half4 _1647;
  half4 _1652;
  half4 _1657;
  float _1662;
  float _1671;
  float _1676;
  float _1687;
  float _1689;
  bool _1690;
  float _1691;
  float4 _1694;
  float _1699;
  float _1702;
  float _1704;
  float _1705;
  float _1706;
  float _1707;
  float _1720;
  float _1766;
  float _1767;
  float _1768;
  float _1784;
  float _1785;
  float _1786;
  float _1791;
  float _1807;
  float _1835;
  float _1836;
  float _1837;
  float _1845;
  float _1846;
  float _1847;
  float _1855;
  float _1861;
  float _1871;
  float _1872;
  float _1873;
  float _1875;
  float _1881;
  bool _1887;
  bool _1897;
  half _1900;
  uint _1923;
  int _1925;
  float4 _1932;
  float _1933;
  float _1934;
  float _1943;
  float _1944;
  float _1948;
  float _1951;
  float _1963;
  float _1964;
  float _1966;
  float _1967;
  float _1968;
  float _1970;
  float _1971;
  float _1972;
  float _1974;
  float _1975;
  float _1976;
  float _1978;
  float _1979;
  float _1980;
  float _1982;
  float _1986;
  float _1990;
  float _1992;
  float _2000;
  float _2001;
  float _2002;
  float _2003;
  float _2004;
  float _2005;
  float _2006;
  float _2013;
  int _2015;
  bool _2018;
  float _2020;
  float _2021;
  float _2022;
  float _2023;
  float _2024;
  float _2026;
  float _2029;
  float _2055;
  float _2066;
  float _2072;
  float _2089;
  float _2093;
  float _2097;
  float _2112;
  float _2113;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2146;
  float _2147;
  float _2148;
  float _2149;
  float _2169;
  float _2178;
  float _2185;
  float _2187;
  float _2203;
  float _2220;
  float _2221;
  bool _2223;
  float _2241;
  float _2255;
  float _2263;
  int _2264;
  bool _2265;
  float _2272;
  float _2273;
  float _2276;
  float _2277;
  int _2280;
  int _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  float _2290;
  float _2291;
  float _2294;
  float _2297;
  int4 _2313;
  int _2320;
  float _2349;
  float _2350;
  float _2351;
  float _2352;
  uint _2384;
  half4 _2386;
  float _2399;
  uint _2405;
  half4 _2406;
  float _2419;
  half4 _2429;
  float _2442;
  half4 _2452;
  float _2465;
  float _2483;
  float _2484;
  float _2485;
  float _2494;
  float _2503;
  float _2504;
  float _2506;
  float _2513;
  float _2551;
  float _2553;
  float _2560;
  float _2564;
  float _2565;
  float _2572;
  float _2580;
  float _2590;
  float _2591;
  float _2592;
  float _2604;
  float _2609;
  bool _2610;
  int _2612;
  float _2619;
  float _2631;
  bool _2632;
  float _2633;
  float _2634;
  float _2635;
  float _2636;
  float _2646;
  float _2647;
  float _2648;
  bool _2650;
  float _2651;
  float _2652;
  float _2653;
  float2 _2668;
  float2 _2674;
  float _2681;
  float _2682;
  float _2684;
  float _2692;
  float _2694;
  float _2701;
  float _2704;
  float _2705;
  float _2707;
  float _2712;
  float _2713;
  float _2714;
  float _2715;
  float _2716;
  float _2717;
  float4 _2722;
  float _2726;
  float _2727;
  float _2728;
  float _2730;
  float _2734;
  float _2735;
  float _2736;
  float _2738;
  float2 _2751;
  float _2758;
  float _2771;
  float2 _2776;
  float2 _2781;
  float _2785;
  float _2787;
  float _2804;
  float _2808;
  float _2809;
  float _2810;
  float _2817;
  float2 _2841;
  float _2858;
  float _2860;
  float _2862;
  float _2864;
  float _2865;
  float _2866;
  float _2867;
  float _2888;
  float _2890;
  float _2891;
  float _2892;
  float4 _2898;
  int _2922;
  bool _2928;
  int _2931;
  int _2932;
  float _2938;
  float _2939;
  float4 _2950;
  float _2961;
  float _2963;
  float _2966;
  float _2969;
  float _2982;
  float _2983;
  float _2984;
  float _2989;
  int _2991;
  float _2994;
  float _3005;
  float _3023;
  float _3035;
  bool _3036;
  float _3039;
  float _3087;
  float _3088;
  float _3089;
  float _3094;
  float _3097;
  float _3104;
  float _3105;
  half4 _3150;
  uint _3157;
  float _3173;
  float _3174;
  float _3175;
  float _3177;
  float _3189;
  bool _3190;
  float _3193;
  float _3196;
  float _3197;
  float _3199;
  float _3200;
  float _3207;
  float _3211;
  float _3213;
  float _3217;
  float _3219;
  float _3220;
  float _3223;
  float _3230;
  float _3235;
  float _3237;
  float _3245;
  float _3247;
  float _3251;
  float _3253;
  float _3254;
  float _3257;
  float _3264;
  float _3269;
  float _3271;
  float _3277;
  float _3278;
  float _3279;
  float _3280;
  float _3288;
  float _3290;
  float _3291;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3296;
  float _3302;
  float _3307;
  float _3309;
  float _3313;
  float _3321;
  float _3328;
  float2 _3356;
  int _3360;
  float _3373;
  float _3374;
  float _3378;
  float _3380;
  float _3396;
  float _3397;
  float _3398;
  float _3414;
  float _3416;
  float _3422;
  float _3430;
  float _3434;
  float _3437;
  float _3443;
  float _3462;
  float _3463;
  float _3471;
  float _3473;
  float _3480;
  float _3481;
  float _3482;
  float _3483;
  float _3499;
  float _3500;
  float _3501;
  float _3503;
  float _3505;
  float _3507;
  float _3508;
  float _3509;
  float _3510;
  float _3511;
  float _3512;
  float _3513;
  float _3521;
  float _3522;
  bool _3525;
  bool _3528;
  bool _3537;
  float _3550;
  float _3551;
  float _3552;
  uint16_t _3554;
  bool _3574;
  float _3578;
  float _3579;
  float _3580;
  float _3581;
  float _3583;
  float _3584;
  float _3592;
  float _3597;
  float _3598;
  float _3599;
  float _3601;
  float _3602;
  float _3603;
  float _3604;
  bool _3605;
  float _3609;
  float _3625;
  float _3635;
  float _3636;
  float _3637;
  float _3638;
  int _3639;
  bool _3640;
  bool _3643;
  float _3646;
  float _3657;
  float _3666;
  float _3667;
  bool _3669;
  float _3671;
  float _3672;
  float _3673;
  bool _3674;
  bool _3677;
  float _3700;
  float _3703;
  float _3706;
  float _3707;
  float _3709;
  float _3710;
  float _3715;
  float _3716;
  float _3717;
  float _3718;
  float _3719;
  float _3720;
  float _3722;
  float _3723;
  float _3724;
  float _3725;
  float _3726;
  float _3727;
  float _3729;
  float _3731;
  float _3732;
  float _3734;
  bool _3735;
  bool _3736;
  bool _3737;
  float _3739;
  float _3741;
  int _3745;
  int _3749;
  float _3768;
  float _3772;
  float4 _3777;
  float _3784;
  float _3785;
  float _3786;
  float _3787;
  float _3798;
  float _3799;
  float _3805;
  float _3809;
  float _3810;
  float _3811;
  float _3815;
  float _3816;
  float _3817;
  float _3824;
  float _3828;
  float _3833;
  float _3835;
  float _3837;
  int _3839;
  float _3844;
  float _3846;
  float _3847;
  float _3849;
  float _3850;
  float _3851;
  float _3852;
  float _3853;
  float _3857;
  float _3858;
  float _3859;
  float _3860;
  float _3862;
  float _3868;
  float _3874;
  float _3875;
  float _3881;
  float _3884;
  float _3900;
  float _3909;
  float _3914;
  float _3920;
  float _3921;
  float _3925;
  float _3926;
  float _3931;
  float _3943;
  float _3947;
  float _3957;
  float _3958;
  float _3962;
  float _3964;
  float _3965;
  float _3981;
  float _3988;
  float _3998;
  float _4009;
  float _4014;
  float _4033;
  float _4035;
  float _4037;
  float _4039;
  float _4046;
  float _4047;
  float _4048;
  float _4058;
  float _4059;
  float _4060;
  bool _4072;
  bool _4073;
  bool _4074;
  float _4081;
  float _4089;
  float _4095;
  float _4096;
  float _4097;
  float _4098;
  float _4099;
  float _4100;
  float _4101;
  float _4108;
  float _4121;
  float _4124;
  float _4125;
  float _4127;
  float _4130;
  float _4131;
  float _4132;
  float _4136;
  float _4137;
  float _4138;
  float _4139;
  float _4140;
  float _4141;
  float _4153;
  float _4157;
  float _4161;
  float _4162;
  float _4163;
  float _4164;
  float _4176;
  float _4180;
  float _4196;
  float _4201;
  float _4202;
  float _4212;
  float _4237;
  float _4253;
  float _4254;
  float _4255;
  float _4256;
  float _4259;
  float _4260;
  float _4261;
  float _4266;
  float _4267;
  float _4294;
  float _4297;
  float _4298;
  float _4300;
  float _4303;
  float _4304;
  float _4308;
  float _4309;
  float _4310;
  float _4312;
  float _4313;
  float _4325;
  float _4329;
  float _4350;
  float _4362;
  float _4366;
  float _4373;
  float _4390;
  float _4391;
  float _4400;
  float _4424;
  float _4428;
  float _4429;
  float _4430;
  float _4431;
  float _4432;
  float _4433;
  float _4435;
  float _4436;
  float _4437;
  float _4438;
  float _4439;
  float _4440;
  float _4441;
  float _4443;
  float _4445;
  float _4447;
  float _4458;
  float _4461;
  float _4516;
  float _4517;
  float _4518;
  float _4540;
  float _4554;
  float _4566;
  float _4570;
  float _4571;
  float _4573;
  float _4578;
  float _4586;
  float _4592;
  float _4594;
  float _4599;
  float _4614;
  float _4624;
  float _4627;
  float _4634;
  float _4635;
  float _4636;
  float _4642;
  float2 _4651;
  float2 _4654;
  float2 _4657;
  float _4666;
  float _4667;
  float _4668;
  float _4669;
  float _4670;
  float _4671;
  float _4672;
  float _4673;
  float _4674;
  float _4675;
  float _4676;
  float _4677;
  float _4678;
  float _4679;
  float _4680;
  float _4681;
  float _4682;
  float _4683;
  float _4693;
  float _4694;
  float _4695;
  float _4696;
  float _4697;
  float _4698;
  float _4706;
  float _4707;
  float _4708;
  float _4709;
  float _4711;
  float _4712;
  float _4713;
  float _4714;
  float _4715;
  float _4716;
  float _4720;
  float _4721;
  float _4731;
  float _4754;
  float _4758;
  float _4762;
  float _4780;
  float _4787;
  float _4788;
  float _4789;
  float _4793;
  float _4800;
  float _4807;
  float _4815;
  float _4836;
  float _4868;
  float _4878;
  float _4905;
  float _4906;
  float _4907;
  float _4909;
  float _4911;
  float _4913;
  float _4948;
  float _4950;
  float _4957;
  float _4960;
  float _4961;
  float _4963;
  float4 _4971;
  float _4975;
  float _4976;
  float _4977;
  float _4979;
  float _4983;
  float _4984;
  float _4985;
  float _4987;
  float _4988;
  float _4989;
  float _4990;
  float _5002;
  float _5003;
  float _5006;
  float _5007;
  float _5021;
  float _5023;
  float _5025;
  float _5026;
  float _5028;
  float _5044;
  float _5051;
  float _5056;
  float _5085;
  float _5086;
  float _5087;
  int _5089;
  uint _5090;
  bool _5105;
  float _5112;
  float _5124;
  float _5144;
  float _5146;
  float _5150;
  float _5153;
  float _5154;
  float _5156;
  float _5157;
  float _5167;
  float _5170;
  float _5171;
  float _5175;
  float _5182;
  float _5183;
  float _5184;
  float _5185;
  float _5186;
  float _5203;
  float _5204;
  float _5205;
  float _5206;
  float _5207;
  float _5208;
  float _5209;
  float _5210;
  float _5211;
  float _5212;
  float _5213;
  float _5214;
  float _5215;
  float _5240;
  float _5241;
  float _5242;
  float _5243;
  float _5256;
  float _5257;
  float _5258;
  float _5259;
  float _5260;
  float _5261;
  float _5262;
  float _5264;
  float _5269;
  float _5271;
  float _5274;
  float _5277;
  float _5288;
  float _5289;
  float _5295;
  float _5306;
  float _5333;
  float _5337;
  float _5339;
  float _5340;
  float _5343;
  float _5350;
  float _5355;
  float _5357;
  float _5361;
  bool _5378;
  float _5379;
  float _5381;
  float _5382;
  float _5383;
  float _5392;
  float _5393;
  float _5403;
  float _5406;
  float _5412;
  float _5422;
  float _5428;
  float _5429;
  float _5430;
  float _5437;
  float _5439;
  float _5443;
  float _5444;
  float _5445;
  float _5449;
  float _5450;
  float _5451;
  float _5452;
  float _5454;
  float _5455;
  float _5460;
  float _5461;
  float _5462;
  float _5463;
  float _5464;
  float _5465;
  float _5466;
  float _5467;
  float _5468;
  float _5469;
  float _5470;
  float _5502;
  float _5503;
  float _5504;
  float _5505;
  float _5524;
  float _5525;
  float _5526;
  float _5527;
  float _5548;
  float _5549;
  float _5554;
  float _5563;
  float _5565;
  float _5570;
  float _5577;
  float _5578;
  float _5579;
  float _5592;
  float _5593;
  float _5594;
  float _5598;
  float _5602;
  float _5618;
  float _5619;
  float _5620;
  float _5621;
  float _5623;
  float _5628;
  float _5630;
  float _5633;
  float _5644;
  float _5651;
  float _5652;
  float _5653;
  float _5655;
  float _5656;
  half _5663;
  half _5664;
  half _5665;
  int _5666;
  float _5684;
  float _5685;
  float _5686;
  float _5687;
  float _5693;
  float _5700;
  float _5701;
  float _5702;
  float _5703;
  float _5704;
  float _5705;
  float2 _5717;
  float _5726;
  float _5727;
  float _5728;
  float _5730;
  float _5737;
  float _5738;
  float _5739;
  float _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5770;
  half _5780;
  half _5781;
  half _5782;
  bool _5783;
  float _5791;
  float _5792;
  float _5800;
  float _5824;
  float _5832;
  float _5850;
  float _5851;
  float _5852;
  float _5856;
  float _5857;
  float _5858;
  float _5887;
  float _5888;
  float _5889;
  float _5890;
  float _5903;
  float _5904;
  float _5905;
  float _5923;
  float _5924;
  float _5925;
  float _5927;
  float _5928;
  float _5929;
  float _5930;
  float _5931;
  float _5932;
  float _5936;
  float _5937;
  float _5938;
  float _5942;
  float _5943;
  float _5944;
  bool _5957;
  float _5959;
  float _5972;
  float _5973;
  float _5974;
  float _5975;
  float _5976;
  float _5977;
  float _5981;
  float _5982;
  float _5983;
  float _5987;
  float _5988;
  float _5989;
  int _6014;
  float _6019;
  float _6022;
  float _6029;
  float _6030;
  float _6031;
  float _6037;
  float _6041;
  float _6042;
  float _6043;
  float _6044;
  float _6045;
  float _6046;
  float _6050;
  float _6051;
  int _6053;
  int _6054;
  float _6055;
  float _6056;
  float _6057;
  float _6059;
  int _6063;
  int _6064;
  float _6084;
  float _6085;
  float _6087;
  float _6097;
  float3 _6102;
  float _6109;
  float _6110;
  float _6111;
  bool _6137;
  int _6163;
  float _6185;
  float _6189;
  float _6203;
  float _6204;
  float _6205;
  float _6210;
  float _6211;
  float _6212;
  float _6221;
  float _6225;
  float _6228;
  float _6229;
  float _6233;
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
    _211 = _118.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_211 == 24)) {
      _225 = ((half)(_180 * 2.0h)) + -1.0h;
      _226 = ((half)(_184 * 2.0h)) + -1.0h;
      _231 = float(_225 + _226) * 0.5f;
      _232 = float(_225 - _226) * 0.5f;
      _236 = (1.0f - abs(_231)) - abs(_232);
      _238 = rsqrt(dot(float3(_231, _232, _236), float3(_231, _232, _236)));  // [sem: invLength]
      _245 = float(_207);
      _246 = float(_208);
      _247 = float(_209);
      _249 = select((_209 >= 0.0h), 1.0f, -1.0f);
      _252 = -0.0f - (1.0f / (_249 + _247));
      _253 = _246 * _252;
      _254 = _253 * _245;
      _255 = _249 * _245;
      _262 = float(half(_238 * _231));
      _263 = float(half(_238 * _232));
      _264 = float(half(_238 * _236));
      _280 = (half)(half(((float)((uint)((uint)(_147.z & 255)))) * 0.003921569f));
      _281 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_147.z)) >> 8) & 255)))) * 0.003921569f));
      _282 = (half)(half(mad(_264, _245, mad(_263, _254, (_262 * (((_255 * _245) * _252) + 1.0f))))));
      _283 = (half)(half(mad(_264, _246, mad(_263, ((_253 * _246) + _249), ((_262 * _249) * _254)))));
      _284 = (half)(half(mad(_264, _247, mad(_263, (-0.0f - _246), (-0.0f - (_255 * _262))))));
    } else {
      _280 = _184;
      _281 = _180;
      _282 = _207;
      _283 = _208;
      _284 = _209;
    }
    _286 = rsqrt((half)(dot(half3(_282, _283, _284), half3(_282, _283, _284))));  // [sem: invLength]
    _290 = saturate((half)(_162 * _162));  // [sem: expr_sat]
    _291 = saturate((half)(_166 * _166));  // [sem: expr_sat]
    _292 = saturate((half)(_171 * _171));  // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_291 * 0.3395996h)) + ((half)(_290 * 0.61328125h)))) + ((half)(_292 * 0.04736328h))));
    _309 = saturate((half)(((half)(((half)(_291 * 0.9165039h)) + ((half)(_290 * 0.07019043h)))) + ((half)(_292 * 0.013450623h))));
    _310 = saturate((half)(((half)(((half)(_291 * 0.109558105h)) + ((half)(_290 * 0.020614624h)))) + ((half)(_292 * 0.8696289h))));
    if (!((uint)((int)(_120) + (int)(-65)) < (uint)2)) {
      _322 = ((half)(_286 * _282));
      _323 = ((half)(_286 * _283));
      _324 = ((half)(_286 * _284));
      _325 = (half)(select(or((_120 == 24), (_120 == 29)), 0.0f, _175));
    } else {
      _322 = _207;
      _323 = _208;
      _324 = _209;
      _325 = _175;
    }
    _327 = __3__36__0__0__g_diffuseResult.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _331 = float(_327.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _332 = float(_327.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _333 = float(_327.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _335 = _renderParams2.y;
    _336 = (_335 > 0.0f);
    [branch]
    if (_336) {
      _339 = __3__36__0__0__g_sceneDiffuse.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _350 = (float(_339.x) + _331);
      _351 = (float(_339.y) + _332);
      _352 = (float(_339.z) + _333);
    } else {
      _350 = _331;
      _351 = _332;
      _352 = _333;
    }
    _354 = __3__36__0__0__g_specularResult.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    bool __defer_349_365 = false;
    if ((uint)_120 > (uint)11) {
      if (!or(((uint)_120 < (uint)21), (_120 == 107))) {
        __defer_349_365 = true;
      } else {
        _368 = true;
      }
    } else {
      if (!(_211 == 6)) {
        __defer_349_365 = true;
      } else {
        _368 = true;
      }
    }
    if (__defer_349_365) {
      _368 = (_120 == 40);
    }
    _376 = or(((uint)((int)(_120) + (int)(-27)) < (uint)2), or((_120 == 26), or(((uint)((int)(_120) + (int)(-105)) < (uint)2), _189)));
    _377 = float(_322);
    _378 = float(_323);
    _379 = float(_324);
    _381 = (_112 * 2.0f) + -1.0f;
    _383 = 1.0f - (_113 * 2.0f);
    _385 = _invViewProjRelative[0].x;
    _386 = _invViewProjRelative[1].x;
    _387 = _invViewProjRelative[2].x;
    _388 = _invViewProjRelative[3].x;
    _390 = _invViewProjRelative[0].y;
    _391 = _invViewProjRelative[1].y;
    _392 = _invViewProjRelative[2].y;
    _393 = _invViewProjRelative[3].y;
    _395 = _invViewProjRelative[0].z;
    _396 = _invViewProjRelative[1].z;
    _397 = _invViewProjRelative[2].z;
    _398 = _invViewProjRelative[3].z;
    _400 = _invViewProjRelative[0].w;
    _401 = _invViewProjRelative[1].w;
    _402 = _invViewProjRelative[2].w;
    _403 = _invViewProjRelative[3].w;
    _419 = mad(_398, _123, mad(_393, _383, (_388 * _381))) + _403;
    _420 = (mad(_395, _123, mad(_390, _383, (_385 * _381))) + _400) / _419;
    _421 = (mad(_396, _123, mad(_391, _383, (_386 * _381))) + _401) / _419;
    _422 = (mad(_397, _123, mad(_392, _383, (_387 * _381))) + _402) / _419;
    _424 = rsqrt(dot(float3(_420, _421, _422), float3(_420, _421, _422)));  // [sem: invLength]
    _425 = _424 * _420;
    _426 = _424 * _421;
    _427 = _424 * _422;
    _430 = or((_211 == 66), (_120 == 52));
    _431 = (_120 == 33);
    _433 = (_120 == 53);
    _437 = (_120 == 54);
    if (or(or(_437, or((_211 == 64), or(_433, or(_431, _430)))), or((_120 == 55), _376))) {
      _444 = __3__36__0__0__g_character.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_character_load]
      _450 = _444.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _451 = _444.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _452 = _444.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _453 = _444.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _450 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _451 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _452 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _453 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_449_469 = false;
    if (!_431) {
      if (_433) {
        if ((((int)((uint)((_452 * 255.0f) + 0.5f))) & 224) == 0) {
          _496 = 51;
          _497 = _325;
          _498 = 0.0f;
          _499 = 0.0f;
          _500 = 0.0f;
          _501 = 0.0f;
        } else {
          __defer_449_469 = true;
        }
      } else {
        if (_437) {
          if ((((int)((uint)((_452 * 255.0f) + 0.5f))) & 127) == 0) {
            _496 = 51;
            _497 = _325;
            _498 = 0.0f;
            _499 = 0.0f;
            _500 = 0.0f;
            _501 = 0.0f;
          } else {
            _496 = 54;
            _497 = _325;
            _498 = 0.0f;
            _499 = 0.0f;
            _500 = 0.0f;
            _501 = 0.0f;
          }
        } else {
          _496 = _120;
          _497 = _325;
          _498 = 0.0f;
          _499 = 0.0f;
          _500 = 0.0f;
          _501 = 0.0f;
        }
      }
    } else {
      __defer_449_469 = true;
    }
    if (__defer_449_469) {
      _472 = (uint)((_452 * 255.0f) + 0.5f);
      _474 = ((uint)((uint)(_472)) >> 5) & 7;
      if (!(_474 == 0)) {
        _481 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_474) + (int)(1)))];
        _482 = _481.x;
        _483 = _481.y;
        _487 = min((1.0f - _483), _482);
        _488 = (((float)((uint)((uint)(_472 & 31)))) * 0.032258064f);
        _489 = _483;
        _490 = _482;
      } else {
        _487 = 0.0f;
        _488 = 0.0f;
        _489 = 0.0f;
        _490 = 0.0f;
      }
      _492 = _effectiveMetallicForVelvet;
      _496 = _120;
      _497 = (half)(half(_492 * _490));
      _498 = _487;
      _499 = _488;
      _500 = _489;
      _501 = _490;
    }
    _503 = ((_496 & 126) == 66);
    _504 = (_496 == 52);
    _505 = or(_504, _503);
    bool __defer_495_571 = false;
    bool __defer_495_565 = false;
    bool __defer_495_538 = false;
    bool __defer_495_528 = false;
    if (_505) {
      _508 = _frameNumber.x;
      _511 = (float)((uint)((uint)(((int)((uint)((uint)(_508)) * (uint)(73))) & 127)));
      _514 = float(_497);
      bool __defer_506_527 = false;
      if (or(_504, (_496 == 67))) {
        if (!(_514 > (frac(frac(dot(float2(((_511 * 32.665f) + _105), ((_511 * 11.815f) + _106)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_504) {
            _539 = 1.0f;
            __defer_495_538 = true;
          } else {
            __defer_506_527 = true;
          }
        } else {
          _940 = _514;
          _941 = 0.0h;
          _942 = _377;
          _943 = _378;
          _944 = _379;
          _945 = 51;
          _946 = 0.0f;
          _947 = 0.0f;
          _948 = 0.0f;
        }
      } else {
        __defer_506_527 = true;
      }
      if (__defer_506_527) {
        if (_503) {
          _566 = _514;
          _567 = 0.0h;
          _568 = ((_450 * 2.0f) + -1.0f);
          _569 = ((_451 * 2.0f) + -1.0f);
          _570 = ((_452 * 2.0f) + -1.0f);
          __defer_495_565 = true;
        } else {
          _529 = 0.0h;
          _530 = _514;
          __defer_495_528 = true;
        }
      }
    } else {
      _529 = _497;
      _530 = 0.0f;
      __defer_495_528 = true;
    }
    if (__defer_495_528) {
      if (_504) {
        _539 = _530;
        __defer_495_538 = true;
      } else {
        _566 = _530;
        _567 = _529;
        _568 = _377;
        _569 = _378;
        _570 = _379;
        __defer_495_565 = true;
      }
    }
    if (__defer_495_538) {
      _542 = (_450 * 2.0f) + -1.0f;
      _543 = (_451 * 2.0f) + -1.0f;
      _545 = 1.0f - abs(_542);
      _546 = abs(_543);
      _547 = _545 - _546;
      if (!(_547 >= 0.0f)) {
        _558 = ((1.0f - _546) * select((_542 >= 0.0f), 1.0f, -1.0f));
        _559 = (_545 * select((_543 >= 0.0f), 1.0f, -1.0f));
      } else {
        _558 = _542;
        _559 = _543;
      }
      _561 = rsqrt(dot(float3(_558, _559, _547), float3(_558, _559, _547)));  // [sem: invLength]
      _572 = _539;
      _573 = 0.0h;
      _574 = (_561 * _558);
      _575 = (_561 * _559);
      _576 = (_561 * _547);
      __defer_495_571 = true;
    }
    if (__defer_495_565) {
      if (_505) {
        _572 = _566;
        _573 = _567;
        _574 = _568;
        _575 = _569;
        _576 = _570;
        __defer_495_571 = true;
      } else {
        _940 = _566;
        _941 = _567;
        _942 = _568;
        _943 = _569;
        _944 = _570;
        _945 = _496;
        _946 = 0.0f;
        _947 = 0.0f;
        _948 = 0.0f;
      }
    }
    if (__defer_495_571) {
      _578 = _renderParams.z;
      if (!or((_578 > 0.0f), _336)) {
        _585 = (half)(saturate((half)(_281 + 0.15002441h)));
      } else {
        _585 = _281;
      }
      _586 = float(_585);
      _587 = float(_308);
      _588 = float(_309);
      _589 = float(_310);
      _590 = -0.0f - _425;
      _591 = -0.0f - _426;
      _592 = -0.0f - _427;
      _594 = _bevelParams.y;
      if (_504) {
        _598 = _globalLightParams.z;
        _602 = _globalLightParams.w;
        _607 = (((asfloat(_598) * _586) + _594) + (asfloat(_602) * float(_280)));
      } else {
        _607 = _594;
      }
      _608 = dot(float3(_574, _575, _576), float3(_590, _591, _592));
      _612 = _590 - (_608 * _574);
      _613 = _591 - (_608 * _575);
      _614 = _592 - (_608 * _576);
      _615 = dot(float3(_612, _613, _614), float3(_612, _613, _614));
      _619 = rsqrt((_615 * _615) + 0.0001f) * _615;
      _625 = _debugNormal.y;
      _627 = _586 * _586;
      _629 = _variableRateShadingParams.z;
      _631 = saturate(_629 * _627);  // [sem: expr_sat]
      _632 = _variableRateShadingParams.w;
      _634 = saturate(_632 * _627);  // [sem: expr_sat]
      _635 = log2(_587);
      _636 = log2(_588);
      _637 = log2(_589);
      _641 = _608 * 2.0f;
      _642 = _641 - _607;
      _653 = (1.3870968f - (_619 * 0.516129f)) * sqrt(saturate((_619 * 0.5f) + 0.5f));
      _658 = 1.0f - sqrt(saturate(1.0f - (_653 * _653)));
      _659 = _658 * _658;
      _663 = 0.9534794f - ((_659 * _659) * (_658 * 0.9534794f));
      _664 = _653 * 0.6451613f;
      _668 = sqrt(1.0f - (_664 * _664)) * 0.5f;
      _680 = ((_663 * _663) * (exp2((((_642 * _642) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f))) * exp2(-5.741926f - (_619 * 5.265837f));
      _684 = _641 - (_625 * _607);
      _706 = ((exp2((((_684 * _684) * -0.5f) / (_634 * _634)) * 1.442695f) / (_634 * 2.5066283f)) * 0.06511277f) * exp2((_619 * 24.525816f) + -24.208424f);
      _716 = min(0.0f, (-0.0f - ((_680 * exp2(_668 * _635)) + (_706 * exp2(log2(exp2(_635)) * 0.8f)))));
      _717 = min(0.0f, (-0.0f - ((_680 * exp2(_668 * _636)) + (_706 * exp2(log2(exp2(_636)) * 0.8f)))));
      _718 = min(0.0f, (-0.0f - ((_680 * exp2(_668 * _637)) + (_706 * exp2(log2(exp2(_637)) * 0.8f)))));
      _727 = saturate(abs(dot(float3(_590, _591, _592), float3(_574, _575, _576))));  // [sem: expr_sat]
      _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_727, _586, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
      _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_727, _586, saturate(sqrt(exp2(_636 * 1.5f)))), 0.0f);
      _742 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_727, _586, saturate(sqrt(exp2(_637 * 1.5f)))), 0.0f);
      _747 = min(0.99f, _736.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _748 = min(0.99f, _739.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _749 = min(0.99f, _742.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _750 = min(0.99f, _736.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _751 = min(0.99f, _739.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _752 = min(0.99f, _742.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _753 = _747 * _747;
      _754 = _748 * _748;
      _755 = _749 * _749;
      _756 = _750 * _750;
      _757 = _751 * _751;
      _758 = _752 * _752;
      _759 = _756 * _750;
      _760 = _757 * _751;
      _761 = _758 * _752;
      _762 = 1.0f - _753;
      _763 = 1.0f - _754;
      _764 = 1.0f - _755;
      _774 = _762 * _762;
      _775 = _763 * _763;
      _776 = _764 * _764;
      _777 = _774 * _762;
      _778 = _775 * _763;
      _779 = _776 * _764;
      _787 = min(max(_586, 0.18f), 0.6f);
      _788 = _787 * _787;
      _789 = _788 * 0.25f;
      _790 = _788 * 4.0f;
      _792 = (_748 + _747) + _749;
      _793 = _747 / _792;
      _794 = _748 / _792;
      _795 = _749 / _792;
      _796 = dot(float3(_788, _789, _790), float3(_793, _794, _795));
      _797 = _796 * _796;
      _798 = asin(min(max(_608, -1.0f), 1.0f));
      _799 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_793, _794, _795));
      _809 = _799 * _799;
      _832 = (_751 + _750) + _752;
      _836 = dot(float3(_788, _789, _790), float3((_750 / _832), (_751 / _832), (_752 / _832)));
      _840 = sqrt((_836 * _836) + (_797 * 2.0f));
      _858 = (_836 * 3.0f) + (_796 * 2.0f);
      _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _840) / ((_858 * _759) + _750);
      _866 = (((_760 + _751) * ((_754 * 0.7f) + 1.0f)) * _840) / ((_858 * _760) + _751);
      _867 = (((_761 + _752) * ((_755 * 0.7f) + 1.0f)) * _840) / ((_858 * _761) + _752);
      _876 = _798 - (((_809 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
      _883 = _798 - (((_809 * (((_754 * 4.0f) * _757) + (_775 * 2.0f))) * (1.0f - ((_757 * 2.0f) / _775))) / _778);
      _890 = _798 - (((_809 * (((_755 * 4.0f) * _758) + (_776 * 2.0f))) * (1.0f - ((_758 * 2.0f) / _776))) / _779);
      _918 = exp2((((_798 * _798) * -0.5f) / _797) * 1.442695f) * 0.7f;
      _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_876 * _876) * -0.5f) / ((_865 * _865) + _797)) * 1.442695f)) + ((((_736.x + _716) * 0.25f) - _716) * 6.2831855f)) * _918;
      _920 = ((((((_760 * _754) / _778) + ((_751 * _754) / _763)) * 4.3982296f) * exp2((((_883 * _883) * -0.5f) / ((_866 * _866) + _797)) * 1.442695f)) + ((((_739.x + _717) * 0.25f) - _717) * 6.2831855f)) * _918;
      _921 = ((((((_761 * _755) / _779) + ((_752 * _755) / _764)) * 4.3982296f) * exp2((((_890 * _890) * -0.5f) / ((_867 * _867) + _797)) * 1.442695f)) + ((((_742.x + _718) * 0.25f) - _718) * 6.2831855f)) * _918;
      if (!(_496 == 67)) {
        _926 = max(0.1f, _572);
      } else {
        _926 = 1.0f;
      }
      _940 = _572;
      _941 = _573;
      _942 = _574;
      _943 = _575;
      _944 = _576;
      _945 = _496;
      _946 = max(0.01f, ((_926 * (_587 - _919)) + _919));
      _947 = max(0.01f, ((_926 * (_588 - _920)) + _920));
      _948 = max(0.01f, ((_926 * (_589 - _921)) + _921));
    }
    _955 = -0.0f - min(0.0f, (-0.0f - _350));
    _956 = -0.0f - min(0.0f, (-0.0f - _351));
    _957 = -0.0f - min(0.0f, (-0.0f - _352));
    _959 = __3__36__0__0__g_sceneAO.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_939_971 = false;
    if (!(_945 == 96)) {
      _964 = (_945 == 108);
      if ((uint)_945 > (uint)11) {
        _969 = ((uint)_945 < (uint)19);
        if (!((uint)_945 < (uint)20)) {
          _972 = _969;
          _973 = _964;
          __defer_939_971 = true;
        } else {
          _976 = _969;
          _977 = _964;
          _978 = true;
        }
      } else {
        if (!((uint)_945 > (uint)10)) {
          _972 = false;
          _973 = _964;
          __defer_939_971 = true;
        } else {
          _976 = false;
          _977 = _964;
          _978 = true;
        }
      }
    } else {
      _972 = false;
      _973 = true;
      __defer_939_971 = true;
    }
    if (__defer_939_971) {
      _976 = _972;
      _977 = _973;
      _978 = (_945 == 107);
    }
    _981 = max(0.02f, float(_281));
    _983 = (_945 == 65);
    _984 = or(_983, or(_976, or(_977, _978)));
    _987 = select(_984, float(_941), 0.0f);
    _989 = ((uint)(_945 & 24) > (uint)23);
    if (_989) {
      _991 = (_945 == 29);
      if (_991) {
        _996 = float(saturate(_281));
      } else {
        _996 = 0.0f;
      }
      _998 = (uint)((half)(_280 * 255.0h));
      if (_188) {
        _1007 = select(((_998 & 128) != 0), 1.0f, 0.0f);
        _1008 = (((float)((uint)((uint)(_998 & 127)))) * 0.007874016f);
      } else {
        _1007 = 0.0f;
        _1008 = 0.0f;
      }
      _1009 = half(_1008);
      _1013 = (_1009 > 0.99902344h);
      _1018 = _1009;
      _1019 = (half)(select(or((_945 == 24), _991), 0.010002136f, _281));
      _1020 = (half)(select(_1013, 1.0f, _308));
      _1021 = (half)(select(_1013, 1.0f, _309));
      _1022 = (half)(select(_1013, 1.0f, _310));
      _1023 = _1007;
      _1024 = _996;
    } else {
      _1018 = (half)(select(_984, 0.0f, _941));
      _1019 = _281;
      _1020 = _308;
      _1021 = _309;
      _1022 = _310;
      _1023 = 0.0f;
      _1024 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1020), float(_1021), float(_1022));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1020 = half(_rndx_fscColor.x);
      _1021 = half(_rndx_fscColor.y);
      _1022 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1025 = _945 & -2;
    _1026 = (_1025 == 66);
    _1027 = (_945 == 52);
    _1028 = or(_1027, _1026);
    _1029 = -0.0f - _425;
    _1030 = -0.0f - _426;
    _1031 = -0.0f - _427;
    _1032 = dot(float3(_1029, _1030, _1031), float3(_377, _378, _379));
    if (_1028) {
      _1036 = abs(_1032);
    } else {
      _1036 = _1032;
    }
    _1037 = saturate(_1036);  // [sem: _1036_sat]
    _1038 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1039 = (_1038 == 0);
    if (_1039) {
      bool __defer_1040_1056 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1040_1056 = true;
        } else {
          _1059 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_211 == 14) {
              __defer_1040_1056 = true;
            } else {
              _1059 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1040_1056 = true;
            } else {
              _1059 = true;
            }
          }
        } else {
          __defer_1040_1056 = true;
        }
      }
      if (__defer_1040_1056) {
        _1059 = (_120 == 98);
      }
    } else {
      _1059 = true;
    }
    [branch]
    if (_989) {
      _1068 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1068 = _115.x;
    }
    _1070 = _projToPrevProj[0].x;
    _1071 = _projToPrevProj[1].x;
    _1072 = _projToPrevProj[3].x;
    _1074 = _projToPrevProj[0].y;
    _1075 = _projToPrevProj[1].y;
    _1076 = _projToPrevProj[3].y;
    _1078 = _projToPrevProj[0].z;
    _1079 = _projToPrevProj[1].z;
    _1080 = _projToPrevProj[3].z;
    _1082 = _projToPrevProj[0].w;
    _1083 = _projToPrevProj[1].w;
    _1084 = _projToPrevProj[3].w;
    _1096 = mad(_1080, _1068, mad(_1076, _383, (_1072 * _381))) + _1084;
    if (_1059) {
      _1103 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1109 = (_1103.x * 2.0f);
      _1110 = (_1103.y * 2.0f);
    } else {
      _1109 = (((mad(_1078, _1068, mad(_1074, _383, (_1070 * _381))) + _1082) / _1096) - _381);
      _1110 = (((mad(_1079, _1068, mad(_1075, _383, (_1071 * _381))) + _1083) / _1096) - _383);
    }
    _1112 = _nearFarProj.x;
    _1114 = _1112 / max(1e-07f, _1068);
    _1115 = _1109 * 0.5f;
    _1116 = _1110 * 0.5f;
    _1117 = _1115 + _112;
    _1118 = _113 - _1116;
    _1126 = select(or(or((_1117 < 0.0f), (_1117 > 1.0f)), or((_1118 < 0.0f), (_1118 > 1.0f))), 1.0f, 0.0f);
    _1128 = _bufferSizeAndInvSize.x;
    _1129 = _bufferSizeAndInvSize.y;
    _1132 = (_1128 * _1117) + -0.5f;
    _1133 = (_1129 * _1118) + -0.5f;
    _1136 = (int)(floor(_1132));
    _1137 = (int)(floor(_1133));
    _1138 = (float)((int)(_1136));
    _1139 = (float)((int)(_1137));
    _1142 = _bufferSizeAndInvSize.z;
    _1143 = _bufferSizeAndInvSize.w;
    _1144 = (_1138 + 0.5f) * _1142;
    _1145 = (_1139 + 0.5f) * _1143;
    _1148 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1144, _1145));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1171 = mad(((uint)((uint)(_1148.w)) >> 24), 16777216, mad(((uint)((uint)(_1148.z)) >> 24), 65536, mad(((uint)((uint)(_1148.y)) >> 24), 256, ((uint)((uint)(_1148.x)) >> 24))));
    if (_1039) {
      bool __defer_1172_1190 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1172_1190 = true;
        } else {
          _1201 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_211 == 14) {
              __defer_1172_1190 = true;
            } else {
              _1201 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1172_1190 = true;
            } else {
              _1201 = 0.0f;
            }
          }
        } else {
          __defer_1172_1190 = true;
        }
      }
      if (__defer_1172_1190) {
        _1192 = _diffViewPosAccurate.x;
        _1193 = _diffViewPosAccurate.y;
        _1194 = _diffViewPosAccurate.z;
        _1196 = _viewDir.x;
        _1197 = _viewDir.y;
        _1198 = _viewDir.z;
        _1201 = dot(float3(_1196, _1197, _1198), float3(_1192, _1193, _1194));
      }
    } else {
      _1201 = 0.0f;
    }
    _1207 = _screenPercentage.x;
    _1208 = _screenPercentage.y;
    _1209 = _1207 * 2.0f;
    _1210 = _1209 * abs(_112 + -0.5f);
    _1211 = _1208 * 2.0f;
    _1212 = _1211 * abs(_113 + -0.5f);
    _1216 = sqrt(dot(float2(_1210, _1212), float2(_1210, _1212)) + 1.0f) * _1114;
    _1233 = _1209 * abs(_1117 + -0.5f);
    _1234 = _1211 * abs(_1118 + -0.5f);
    _1237 = sqrt(dot(float2(_1233, _1234), float2(_1233, _1234)) + 1.0f);
    _1252 = or(_368, ((uint)((int)(_945) + (int)(-97)) < (uint)2));
    _1254 = _1114 * _1114;
    _1256 = (_1254 * select(_1252, 0.5f, 0.2f)) + 1.0f;
    _1260 = ((uint)((int)(_945) + (int)(-51)) < (uint)17);
    if (_1260) {
      _1263 = _diffViewPosAccurate.x;
      _1264 = _diffViewPosAccurate.y;
      _1265 = _diffViewPosAccurate.z;
      _1279 = (1000.0f - (saturate((float)((bool)((sqrt(((_1263 * _1263) + (_1264 * _1264)) + (_1265 * _1265)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1279 = 50.0f;
    }
    _1285 = _temporalReprojectionParams.y;
    _1287 = select(_1260, 0.0f, ((max(0.0f, (_1114 + -1.0f)) * 0.1f) * _1285));
    _1292 = max(0.0f, (abs(_1216 - (_1237 * ((_1112 / max(1e-07f, (((float)((uint)((uint)(_1148.x & 16777215)))) * 5.960465e-08f))) - _1201))) - _1287));
    _1293 = max(0.0f, (abs(_1216 - (_1237 * ((_1112 / max(1e-07f, (((float)((uint)((uint)(_1148.y & 16777215)))) * 5.960465e-08f))) - _1201))) - _1287));
    _1294 = max(0.0f, (abs(_1216 - (_1237 * ((_1112 / max(1e-07f, (((float)((uint)((uint)(_1148.z & 16777215)))) * 5.960465e-08f))) - _1201))) - _1287));
    _1295 = max(0.0f, (abs(_1216 - (_1237 * ((_1112 / max(1e-07f, (((float)((uint)((uint)(_1148.w & 16777215)))) * 5.960465e-08f))) - _1201))) - _1287));
    _1296 = _1292 * _1292;
    _1297 = _1293 * _1293;
    _1298 = _1294 * _1294;
    _1299 = _1295 * _1295;
    _1301 = (-1.442695f / ((_1254 * 0.1f) + 1.0f)) * select(_1252, 0.2f, _1279);
    _1314 = select((_1296 > _1256), 0.0f, exp2(_1296 * _1301));
    _1315 = select((_1297 > _1256), 0.0f, exp2(_1297 * _1301));
    _1316 = select((_1298 > _1256), 0.0f, exp2(_1298 * _1301));
    _1317 = select((_1299 > _1256), 0.0f, exp2(_1299 * _1301));
    if (!_989) {
      _1319 = _1171 & 127;
      _1320 = _1171 & 32512;
      _1321 = _1171 & 8323072;
      _1322 = _1171 & 2130706432;
      _1344 = ((uint)((int)(_1319) + (int)(-51)) < (uint)17);
      _1346 = ((uint)((uint)(_1171)) >> 8) & 127;
      _1348 = ((uint)((int)(_1346) + (int)(-51)) < (uint)17);
      _1350 = ((uint)((uint)(_1171)) >> 16) & 127;
      _1352 = ((uint)((int)(_1350) + (int)(-51)) < (uint)17);
      _1354 = ((uint)((uint)(_1171)) >> 24) & 127;
      _1356 = ((uint)((int)(_1354) + (int)(-51)) < (uint)17);
      _1369 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _1371 = or((_1038 != 0), _1369);
      _1380 = (_945 == 6);
      _1402 = ((uint)((int)(_945) + (int)(-105)) < (uint)3);
      _1460 = (_1314 * ((float)((bool)(and(or(_430, and((_1319 != 52), ((_1171 & 126) != 66))), (!or((_1371 ^ or(((_1171 & 128) != 0), _1344)), or((_1380 ^ (_1319 == 6)), or((_1369 ^ _1344), (_1402 ^ or((_1319 == 107), ((uint)((int)(_1319) + (int)(-105)) < (uint)2))))))))))));
      _1461 = (_1315 * ((float)((bool)(and(or(_430, and((_1320 != 13312), ((_1171 & 32256) != 16896))), (!or((_1371 ^ or(((_1171 & 32768) != 0), _1348)), or((_1380 ^ (_1320 == 1536)), or((_1369 ^ _1348), (_1402 ^ or(((_1171 & 32000) == 26880), (_1320 == 27136))))))))))));
      _1462 = (_1316 * ((float)((bool)(and(or(_430, and((_1321 != 3407872), ((_1171 & 8257536) != 4325376))), (!or((_1371 ^ or(((_1171 & 8388608) != 0), _1352)), or((_1380 ^ (_1321 == 393216)), or((_1369 ^ _1352), (_1402 ^ or(((_1171 & 8192000) == 6881280), (_1321 == 6946816))))))))))));
      _1463 = (_1317 * ((float)((bool)(and(or(_430, and((_1322 != 872415232), ((_1171 & 2113929216) != 1107296256))), (!or((_1371 ^ or(((int)_1171 < (int)0), _1356)), or((_1380 ^ (_1322 == 100663296)), or((_1369 ^ _1356), (_1402 ^ or(((_1171 & 2097152000) == 1761607680), (_1322 == 1778384896))))))))))));
      _1464 = ((int)(uint)((int)(or(or((_1322 == 671088640), ((uint)((int)(_1354) + (int)(-12)) < (uint)9)), or(or((_1321 == 2621440), ((uint)((int)(_1350) + (int)(-12)) < (uint)9)), or(or((_1319 == 40), ((uint)((int)(_1319) + (int)(-12)) < (uint)9)), or((_1320 == 10240), ((uint)((int)(_1346) + (int)(-12)) < (uint)9))))))));
    } else {
      _1460 = _1314;
      _1461 = _1315;
      _1462 = _1316;
      _1463 = _1317;
      _1464 = 0;
    }
    _1466 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1144, _1145));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1485 = min(1.0f, ((((float)((uint)((uint)(_1466.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1486 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1487 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1489 = rsqrt(dot(float3(_1485, _1486, _1487), float3(_1485, _1486, _1487)));  // [sem: invLength]
    _1494 = saturate(dot(float3(_377, _378, _379), float3((_1489 * _1485), (_1489 * _1486), (_1489 * _1487))));  // [sem: expr_sat]
    _1509 = min(1.0f, ((((float)((uint)((uint)(_1466.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1510 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1511 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1513 = rsqrt(dot(float3(_1509, _1510, _1511), float3(_1509, _1510, _1511)));  // [sem: invLength]
    _1518 = saturate(dot(float3(_377, _378, _379), float3((_1513 * _1509), (_1513 * _1510), (_1513 * _1511))));  // [sem: expr_sat]
    _1533 = min(1.0f, ((((float)((uint)((uint)(_1466.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1534 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1535 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1537 = rsqrt(dot(float3(_1533, _1534, _1535), float3(_1533, _1534, _1535)));  // [sem: invLength]
    _1542 = saturate(dot(float3(_377, _378, _379), float3((_1537 * _1533), (_1537 * _1534), (_1537 * _1535))));  // [sem: expr_sat]
    _1557 = min(1.0f, ((((float)((uint)((uint)(_1466.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1558 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1559 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1466.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1561 = rsqrt(dot(float3(_1557, _1558, _1559), float3(_1557, _1558, _1559)));  // [sem: invLength]
    _1566 = saturate(dot(float3(_377, _378, _379), float3((_1561 * _1557), (_1561 * _1558), (_1561 * _1559))));  // [sem: expr_sat]
    _1569 = select(or(_1027, or(_1026, _1252)), 0.01f, 1.0f);
    _1586 = _1132 - _1138;
    _1587 = _1133 - _1139;
    _1588 = 1.0f - _1586;
    _1589 = 1.0f - _1587;
    _1594 = (_1588 * _1587) * _1460;
    _1596 = (_1587 * _1586) * _1461;
    _1598 = (_1589 * _1586) * _1462;
    _1600 = (_1589 * _1588) * _1463;
    _1602 = saturate(select(_989, 1.0f, (pow(_1542, _1569))) * _1594);  // [sem: expr_sat]
    _1603 = saturate(select(_989, 1.0f, (pow(_1566, _1569))) * _1596);  // [sem: expr_sat]
    _1604 = saturate(select(_989, 1.0f, (pow(_1518, _1569))) * _1598);  // [sem: expr_sat]
    _1605 = saturate(select(_989, 1.0f, (pow(_1494, _1569))) * _1600);  // [sem: expr_sat]
    _1608 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1609 = WaveReadLaneFirst(_1608);
    [branch]
    if (!(_1609 == 0)) {
      _1617 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _1619 = (uint)((uint)(_1617)) >> 2;
      if (!(_1617 == 0)) {
        _1627 = max((saturate(dot(float3(_955, _956, _957), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1126);
        _1628 = _1619;
      } else {
        _1627 = _1126;
        _1628 = _1619;
      }
    } else {
      _1627 = _1126;
      _1628 = 0;
    }
    _1630 = _temporalReprojectionParams.w;
    _1632 = _environmentLightingHistory[1].w;
    _1635 = _renderParams.y;
    _1638 = saturate(max(_1627, ((_1632 + _1630) + _1635)));  // [sem: expr_sat]
    _1639 = (uint)((uint)(_1137)) + (uint)(1);
    _1641 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1136, _1639, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1646 = (uint)((uint)(_1136)) + (uint)(1);
    _1647 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1646, _1639, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1652 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1646, _1137, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1657 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1136, _1137, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1662 = dot(float4(_1602, _1603, _1604, _1605), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1671 = saturate(dot(float4(_1602, _1603, _1604, _1605), float4(float(_1641.w), float(_1647.w), float(_1652.w), float(_1657.w))) * (1.0f / max(1.0f, _1662)));
    _1676 = sqrt((_1110 * _1110) + (_1109 * _1109)) * 50.0f;
    if (_1260) {
      _1685 = saturate(1.0f - _1676);  // [sem: expr_sat]
    } else {
      _1685 = (1.0f - (saturate(_1676) * 0.5f));  // [sem: expr_sat]
    }
    _1687 = _bufferSizeAndInvSize.w;
    _1689 = max(1.0f, (_1687 * 2160.0f));
    _1690 = (_945 == 24);
    _1691 = select(_1690, 1.0f, _1671);
    _1694 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1699 = saturate(_1694.w);  // [sem: expr_sat]
    _1702 = 1.0f / max(1e-06f, _1662);
    _1704 = _1702 * _1602;
    _1705 = _1702 * _1603;
    _1706 = _1702 * _1604;
    _1707 = _1702 * _1605;
    if (!((_1702 * _1662) == 0.0f)) {
      _1720 = _renderParams.z;
      _1725 = saturate(saturate(max(_1638, (1.0f / ((min(31.0f, ((_1685 * 15.0f) * _1689)) * saturate((_1691 * _1691) * 4.0f)) + 1.0f))) + _1720));
    } else {
      _1725 = 1.0f;  // [sem: expr_sat]
    }
    _1766 = _exposure4.x;
    _1767 = 1.0f / _1766;
    _1768 = _exposure4.y;
    _1784 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1707 * float(_1657.x)) + ((_1706 * float(_1652.x)) + ((_1704 * float(_1641.x)) + (_1705 * float(_1647.x))))))) * _1768)))));
    _1785 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1707 * float(_1657.y)) + ((_1706 * float(_1652.y)) + ((_1704 * float(_1641.y)) + (_1705 * float(_1647.y))))))) * _1768)))));
    _1786 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1707 * float(_1657.z)) + ((_1706 * float(_1652.z)) + ((_1704 * float(_1641.z)) + (_1705 * float(_1647.z))))))) * _1768)))));
    bool __defer_1724_1816 = false;
    bool __defer_1724_1811 = false;
    if (_1635 == 0.0f) {
      if (_1026) {
        _1817 = _1784;
        _1818 = _1785;
        _1819 = _1786;
        _1820 = _1725;
        __defer_1724_1816 = true;
      } else {
        if (!_1027) {
          _1791 = dot(float3(_1784, _1785, _1786), float3(0.212671f, 0.71516f, 0.072169f));
          _1807 = ((min(_1791, _1694.y) / max(1e-06f, _1791)) * _1699) + saturate(1.0f - _1699);
          _1812 = saturate(((_1699 * 0.5f) * saturate(((_1694.x - _1791) * 2.0f) / max(1e-06f, _1694.x))) + _1725);  // [sem: expr_sat]
          _1813 = (_1807 * _1784);
          _1814 = (_1807 * _1785);
          _1815 = (_1807 * _1786);
        } else {
          _1812 = _1725;  // [sem: expr_sat]
          _1813 = _1784;
          _1814 = _1785;
          _1815 = _1786;
        }
        __defer_1724_1811 = true;
      }
    } else {
      _1812 = _1725;  // [sem: expr_sat]
      _1813 = _1784;
      _1814 = _1785;
      _1815 = _1786;
      __defer_1724_1811 = true;
    }
    if (__defer_1724_1811) {
      if (!_1690) {
        _1817 = _1813;
        _1818 = _1814;
        _1819 = _1815;
        _1820 = _1812;
        __defer_1724_1816 = true;
      } else {
        _1824 = _1813;
        _1825 = _1814;
        _1826 = _1815;
        _1827 = _1812;
        _1828 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1724_1816) {
      _1824 = _1817;
      _1825 = _1818;
      _1826 = _1819;
      _1827 = _1820;
      _1828 = saturate(_1671 + 0.0625f);  // [sem: expr_sat]
    }
    _1835 = (_1827 * (_955 - _1824)) + _1824;
    _1836 = (_1827 * (_956 - _1825)) + _1825;
    _1837 = (_1827 * (_957 - _1826)) + _1826;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_1835)), (half)(half(_1836)), (half)(half(_1837)), (half)(half(_1828)));
    _1845 = float(_1020);
    _1846 = float(_1021);
    _1847 = float(_1022);
    if ((_945 & -5) == 51) {
      _1854 = saturate(((_1846 + _1845) + _1847) * 1.2f);  // [sem: expr_sat]
    } else {
      _1854 = 1.0f;  // [sem: expr_sat]
    }
    _1855 = float(_1018);
    _1861 = (0.7f / min(max(max(max(_1845, _1846), _1847), 0.01f), 0.7f)) * _1854;
    _1871 = (((_1861 * _1845) + -0.04f) * _1855) + 0.04f;
    _1872 = (((_1861 * _1846) + -0.04f) * _1855) + 0.04f;
    _1873 = (((_1861 * _1847) + -0.04f) * _1855) + 0.04f;
    _1875 = select(_989, 1.0f, float(_959.y));
    if (!_989) {
      _1880 = (half)(saturate((half)(1.0h - (half)(_959.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1880 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1881 = float(_1880);
    _1887 = or((_945 == 98), or((_945 == 108), (_1025 == 96)));
    if (!_1887) {
      bool __branch_chain_1888;
      if ((uint)((int)(_945) + (int)(-105)) < (uint)2) {
        _1895 = _188;
        __branch_chain_1888 = true;
      } else {
        if (!((uint)((int)(_945) + (int)(-11)) < (uint)9)) {
          _1895 = false;
          __branch_chain_1888 = true;
        } else {
          _1938 = 0.0h;
          _1939 = _945;
          _1940 = 0.0f;
          _1941 = 0.0f;
          _1942 = 0.0f;
          __branch_chain_1888 = false;
        }
      }
      if (__branch_chain_1888) {
        _1897 = or((_945 == 107), _1895);
        _1900 = select(_1897, 0.0f, _1018);
        if (or(_1897, (!_983))) {
          bool __defer_1901_1920 = false;
          if (!(_945 == 33)) {
            if (_945 == 53) {
              if (!((((int)((uint)((_452 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1901_1920 = true;
              } else {
                _1938 = _1900;
                _1939 = 51;
                _1940 = 0.0f;
                _1941 = 0.0f;
                _1942 = 0.0f;
              }
            } else {
              if (_945 == 54) {
                _1938 = _1900;
                _1939 = select(((((int)((uint)((_452 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _1940 = 0.0f;
                _1941 = 0.0f;
                _1942 = 0.0f;
              } else {
                _1938 = _1900;
                _1939 = _945;
                _1940 = 0.0f;
                _1941 = 0.0f;
                _1942 = 0.0f;
              }
            }
          } else {
            __defer_1901_1920 = true;
          }
          if (__defer_1901_1920) {
            _1923 = (uint)((_452 * 255.0f) + 0.5f);
            _1925 = ((uint)((uint)(_1923)) >> 5) & 7;
            if (!(_1925 == 0)) {
              _1932 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1925) + (int)(1)))];
              _1933 = _1932.x;
              _1934 = _1932.y;
              _1938 = _1900;
              _1939 = _945;
              _1940 = min((1.0f - _1934), _1933);
              _1941 = (((float)((uint)((uint)(_1923 & 31)))) * 0.032258064f);
              _1942 = _1933;
            } else {
              _1938 = _1900;
              _1939 = _945;
              _1940 = 0.0f;
              _1941 = 0.0f;
              _1942 = 0.0f;
            }
          }
        } else {
          _1938 = 0.0h;
          _1939 = 65;
          _1940 = 0.0f;
          _1941 = 0.0f;
          _1942 = 0.0f;
        }
      }
    } else {
      _1938 = 0.0h;
      _1939 = _945;
      _1940 = 0.0f;
      _1941 = 0.0f;
      _1942 = 0.0f;
    }
    _1943 = float(_1019);
    _1944 = max(0.1f, _1943);
    _1948 = (_422 * _422) + (_420 * _420);
    _1951 = sqrt(_1948 + (_421 * _421)) * 2.0f;
    [branch]
    if (_1019 < 0.099975586h) {
      _1960 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _1960 = min(1000.0f, _1951);
    }
    _1963 = _nearFarProj.x;
    _1964 = _1963 / (_1960 + _124);
    _1966 = _projToPrevProj[0].x;
    _1967 = _projToPrevProj[1].x;
    _1968 = _projToPrevProj[3].x;
    _1970 = _projToPrevProj[0].y;
    _1971 = _projToPrevProj[1].y;
    _1972 = _projToPrevProj[3].y;
    _1974 = _projToPrevProj[0].z;
    _1975 = _projToPrevProj[1].z;
    _1976 = _projToPrevProj[3].z;
    _1978 = _projToPrevProj[0].w;
    _1979 = _projToPrevProj[1].w;
    _1980 = _projToPrevProj[3].w;
    _1982 = mad(_1970, _383, (_1966 * _381));
    _1986 = mad(_1971, _383, (_1967 * _381));
    _1990 = mad(_1972, _383, (_1968 * _381));
    _1992 = mad(_1976, _1964, _1990) + _1980;
    _2000 = mad(_1976, _115.x, _1990) + _1980;
    _2001 = (mad(_1974, _115.x, _1982) + _1978) / _2000;
    _2002 = (mad(_1975, _115.x, _1986) + _1979) / _2000;
    _2003 = _2001 - _381;
    _2004 = _2002 - _383;
    _2005 = ((mad(_1974, _1964, _1982) + _1978) / _1992) - _2001;
    _2006 = ((mad(_1975, _1964, _1986) + _1979) / _1992) - _2002;
    _2013 = _renderParams.y;
    _2015 = _1939 & -2;
    _2018 = (_1939 == 29);
    _2020 = select(or(_2018, or((_2015 == 24), (_2013 > 0.0f))), 1.0f, _1875);
    _2021 = _2020 * _354.x;
    _2022 = _2020 * _354.y;
    _2023 = _2020 * _354.z;
    _2024 = float(_1938);
    _2026 = _cavityParams.y;
    _2029 = min(max((_2026 + -1.0f), 0.0f), 2.0f);
    _2055 = saturate(saturate(1.0f - (((_2024 * _124) / max(0.001f, _1037)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2029 * 0.075f)) + max(0.02f, _1943)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2024) * 0.75f)));
    if (_1939 == 64) {
      _2064 = ((saturate(_124 * 0.25f) * (_2055 + -0.39990234f)) + 0.39990234f);
    } else {
      _2064 = _2055;
    }
    _2066 = (_2029 * 16.0f) + 16.0f;
    _2072 = select((_2029 > 1.0f), 0.0f, saturate((1.0f / _2066) * (_124 - _2066)));
    if (_1939 == 105) {
      _2083 = 1.0f;
      _2087 = select((_1939 == 65), 0.0f, _2083);
    } else {
      if (!((uint)(_1939 & 24) > (uint)23)) {
        _2083 = select((_1939 == 107), 1.0f, ((_2072 + _2064) - (_2072 * _2064)));
        _2087 = select((_1939 == 65), 0.0f, _2083);
      } else {
        _2087 = 0.0f;
      }
    }
    _2089 = _lightingParams.y;
    _2093 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    _2097 = saturate(1.0f - (select((_2089 == 0.0f), 0.0f, _2087) * _2093)) * saturate(sqrt((_2006 * _2006) + (_2005 * _2005)));
    bool __defer_2086_2108 = false;
    if ((uint)_1939 > (uint)50) {
      if ((uint)_1939 < (uint)68) {
        if (or((_1939 == 52), (_2015 == 66))) {
          __defer_2086_2108 = true;
        } else {
          _2111 = _1944;
        }
      } else {
        _2111 = _1944;
      }
    } else {
      if (_2015 == 66) {
        __defer_2086_2108 = true;
      } else {
        _2111 = _1944;
      }
    }
    if (__defer_2086_2108) {
      _2111 = max(0.9f, _1944);
    }
    _2112 = _2111 * _2111;
    _2113 = _2112 * _2112;
    _2126 = (((_2113 * _1542) - _1542) * _1542) + 1.0f;
    _2127 = (((_2113 * _1566) - _1566) * _1566) + 1.0f;
    _2128 = (((_2113 * _1518) - _1518) * _1518) + 1.0f;
    _2129 = (((_2113 * _1494) - _1494) * _1494) + 1.0f;
    _2146 = select(_2018, 1.0f, saturate((_2113 / (_2126 * _2126)) * _1542));
    _2147 = select(_2018, 1.0f, saturate((_2113 / (_2127 * _2127)) * _1566));
    _2148 = select(_2018, 1.0f, saturate((_2113 / (_2128 * _2128)) * _1518));
    _2149 = select(_2018, 1.0f, saturate((_2113 / (_2129 * _2129)) * _1494));
    _2169 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1646, _1639, 0))).x) * saturate(_1596)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1136, _1639, 0))).x) * saturate(_1594))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1646, _1137, 0))).x) * saturate(_1598))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1136, _1137, 0))).x) * saturate(_1600));
    _2178 = 1.0f - _1037;
    _2185 = exp2(log2(saturate(max(((1.0f - _1944) * 0.75f), _2178))) * 0.1f);
    _2187 = (_1944 * _1944) + 1.001f;
    _2203 = select(_2018, 1.0f, saturate((_1689 * _1689) * exp2(((((_2097 * 40.0f) * ((_2185 + _2187) / (_2187 - _2185))) + 1.0f) * 0.5f) * log2(saturate(_1944 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_1939)) + (uint)(-12))) < (uint)9), or((_1464 != 0), (_1939 == 40)))) {
      _2217 = ((saturate(_124 * 0.005f) * (_2203 + -1.0f)) + 1.0f);
      _2218 = false;
      _2219 = max(0.25f, _2169);
    } else {
      _2217 = _2203;
      _2218 = true;
      _2219 = _2169;
    }
    _2220 = _1109 - _2003;
    _2221 = _1110 - _2004;
    _2223 = ((uint)((int)((uint)((uint)(_1939)) + (uint)(-51))) < (uint)17);
    if (or(_2223, and(_1059, _2218))) {
      _2236 = (31.0f - (saturate(sqrt((_2221 * _2221) + (_2220 * _2220)) * 200.0f) * 24.0f));
    } else {
      _2236 = 63.0f;
    }
    _2241 = (_1944 * 3.0f) * saturate(1.0f - (_2097 * 20.0f));
    if (_2223) {
      _2245 = max(3.0f, _2241);
    } else {
      _2245 = _2241;
    }
    _2255 = _renderParams.z;
    if (_2255 > 0.0f) {
      _2262 = saturate((_2097 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2262 = 0.0f;  // [sem: expr_sat]
    }
    _2263 = max(max(saturate(_1638), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2245, ((_2219 * _2217) * _2236)) + 1.0f)))))), _2262);
    _2264 = _1939 & 24;
    _2265 = (_2264 == 24);
    [branch]
    if (_2265) {
      _2272 = _bufferSizeAndInvSize.x;
      _2273 = _bufferSizeAndInvSize.y;
      _2276 = (_2272 * ((_2003 * 0.5f) + _112)) + -0.5f;
      _2277 = (_2273 * (_113 - (_2004 * 0.5f))) + -0.5f;
      _2280 = (int)(floor(_2276));
      _2281 = (int)(floor(_2277));
      _2282 = (float)((int)(_2280));
      _2283 = (float)((int)(_2281));
      _2284 = _2276 - _2282;
      _2285 = _2277 - _2283;
      _2286 = 1.0f - _2284;
      _2287 = 1.0f - _2285;
      _2288 = _2287 * _2286;
      _2289 = _2287 * _2284;
      _2290 = _2286 * _2285;
      _2291 = _2285 * _2284;
      [branch]
      if (_2018) {
        _2294 = _bufferSizeAndInvSize.w;
        _2297 = _bufferSizeAndInvSize.z;
        _2313 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2282 + 0.5f) * _2297), ((_2283 + 0.5f) * _2294)));
        _2320 = mad(_2313.w, 16777216, mad(_2313.z, 65536, mad(_2313.y, 256, _2313.x)));
        _2349 = saturate(((float)((bool)(and(((uint)(_2320 & 24) > (uint)23), ((_2320 & 127) != 24))))) * saturate((_2146 * _1460) * _2290));
        _2350 = saturate(((float)((bool)(and(((uint)(_2320 & 6144) > (uint)5888), ((_2320 & 32512) != 6144))))) * saturate((_2147 * _1461) * _2291));
        _2351 = saturate(((float)((bool)(and(((uint)(_2320 & 1572864) > (uint)1507328), ((_2320 & 8323072) != 1572864))))) * saturate((_2148 * _1462) * _2289));
        _2352 = saturate(((float)((bool)(and(((uint)(_2320 & 402653184) > (uint)385875968), ((_2320 & 2130706432) != 402653184))))) * saturate((_2149 * _1463) * _2288));
        _2377 = max(saturate(min(max(((_1024 / (((_124 * _124) * 0.005f) + 1.0f)) + (_2097 * 500.0f)), 0.03125f), 0.5f) + _2263), saturate(1.0f - dot(float4(_2349, _2350, _2351, _2352), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2378 = _2280;
        _2379 = _2281;
        _2380 = _2349;  // [sem: expr_sat]
        _2381 = _2350;  // [sem: expr_sat]
        _2382 = _2351;  // [sem: expr_sat]
        _2383 = _2352;  // [sem: expr_sat]
      } else {
        _2377 = (saturate((sqrt((_2004 * _2004) + (_2003 * _2003)) * 50.0f) + 0.125f) * 0.875f);
        _2378 = _2280;
        _2379 = _2281;
        _2380 = _2290;  // [sem: expr_sat]
        _2381 = _2291;  // [sem: expr_sat]
        _2382 = _2289;  // [sem: expr_sat]
        _2383 = _2288;  // [sem: expr_sat]
      }
    } else {
      _2377 = _2263;
      _2378 = _1136;
      _2379 = _1137;
      _2380 = saturate(_2146 * _1594);  // [sem: expr_sat]
      _2381 = saturate(_2147 * _1596);  // [sem: expr_sat]
      _2382 = saturate(_2148 * _1598);  // [sem: expr_sat]
      _2383 = saturate(_2149 * _1600);  // [sem: expr_sat]
    }
    _2384 = (uint)((uint)(_2379)) + (uint)(1);
    _2386 = __3__36__0__0__g_specularResultPrev.Load(int3(_2378, _2384, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2399 = ((float)((bool)(!(_2265 ^ ((half)(_2386.w) < 0.0h))))) * _2380;
    _2405 = (uint)((uint)(_2378)) + (uint)(1);
    _2406 = __3__36__0__0__g_specularResultPrev.Load(int3(_2405, _2384, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2419 = ((float)((bool)(!(_2265 ^ ((half)(_2406.w) < 0.0h))))) * _2381;
    _2429 = __3__36__0__0__g_specularResultPrev.Load(int3(_2405, _2379, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2442 = ((float)((bool)(!(_2265 ^ ((half)(_2429.w) < 0.0h))))) * _2382;
    _2452 = __3__36__0__0__g_specularResultPrev.Load(int3(_2378, _2379, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2465 = ((float)((bool)(!(_2265 ^ ((half)(_2452.w) < 0.0h))))) * _2383;
    _2483 = -0.0f - min(0.0f, (-0.0f - ((((_2399 * float(_2386.x)) + (_2419 * float(_2406.x))) + (_2442 * float(_2429.x))) + (_2465 * float(_2452.x)))));
    _2484 = -0.0f - min(0.0f, (-0.0f - ((((_2399 * float(_2386.y)) + (_2419 * float(_2406.y))) + (_2442 * float(_2429.y))) + (_2465 * float(_2452.y)))));
    _2485 = -0.0f - min(0.0f, (-0.0f - ((((_2399 * float(_2386.z)) + (_2419 * float(_2406.z))) + (_2442 * float(_2429.z))) + (_2465 * float(_2452.z)))));
    _2494 = max(_2377, select(_2223, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1875) - _1881) * 2.0f))) * 0.25f)));
    if (_2013 == 0.0f) {
      if (and((_1939 != 52), and((_2264 != 24), (_2015 != 66)))) {
        _2503 = dot(float3(_2483, _2484, _2485), float3(0.212671f, 0.71516f, 0.072169f));
        _2504 = dot(float3(_2021, _2022, _2023), float3(0.212671f, 0.71516f, 0.072169f));
        _2506 = 1.0f / max(1e-06f, _2504);
        _2513 = ((min(_2503, _1694.z) / max(1e-09f, _2503)) * _1699) + saturate(1.0f - _1699);
        _2545 = max(max(max(_2494, ((_1699 * 0.5f) * saturate((((_1943 * 1000.0f) * _2097) * ((float(1.0h / ((half)(8.0h - ((half)(_1019 * 7.0h))))) * _1694.z) - _2503)) / max(1e-06f, _1694.z)))), (saturate(((_2503 - _2504) * _2097) * _2506) * 0.875f)), (saturate((_2503 - (_2504 * 4.0f)) * _2506) * 0.25f));
        _2546 = (_2513 * _2483);
        _2547 = (_2513 * _2484);
        _2548 = (_2513 * _2485);
      } else {
        _2545 = _2494;
        _2546 = _2483;
        _2547 = _2484;
        _2548 = _2485;
      }
    } else {
      _2545 = _2494;
      _2546 = _2483;
      _2547 = _2484;
      _2548 = _2485;
    }
    _2551 = _temporalReprojectionParams.w;
    _2553 = _environmentLightingHistory[1].w;
    _2560 = dot(float4(_2399, _2419, _2442, _2465), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2564 = (1.0f / max(((_2093 * 0.000999f) + 1e-06f), _2560)) * (1.0f - saturate(max(min(0.875f, _2545), (_2553 + _2551))));
    _2565 = _2564 * _1768;
    _2572 = saturate(1.0f - (_2564 * _2560));  // [sem: expr_sat]
    _2580 = (_2572 * max(0.001f, _1881)) - (_2564 * min(0.0f, (-0.0f - ((((_2399 * abs(float(_2386.w))) + (_2419 * abs(float(_2406.w)))) + (_2442 * abs(float(_2429.w)))) + (_2465 * abs(float(_2452.w)))))));
    _2590 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2565 * _2546) + (_2572 * _2021)))));
    _2591 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2565 * _2547) + (_2572 * _2022)))));
    _2592 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2565 * _2548) + (_2572 * _2023)))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_2590)), (half)(half(_2591)), (half)(half(_2592)), (half)(half(select(_2265, (-0.0f - _2580), _2580))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2219 * 0.984375f) + 0.015625f);
    _2604 = select(_2265, 0.0f, _2580);
    _2609 = float(half(lerp(_2604, 1.0f, _1943)));
    _2610 = (_2015 == 64);
    _2612 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_2610)) & _2612) == 0) {
      _2629 = saturate(exp2((_2609 * _2609) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2619 = _cavityParams.z;
      _2629 = select((_2619 > 0.0f), select(_189, 0.0f, _451), 1.0f);  // [sem: expr_sat]
    }
    _2631 = _cavityParams.x;
    _2632 = (_2631 == 0.0f);
    _2633 = select(_2632, 1.0f, _2629);
    _2634 = float(_207);
    _2635 = float(_208);
    _2636 = float(_209);
    if (_2610) {
      _2642 = (_2633 * _1871);
      _2643 = (_2633 * _1872);
      _2644 = (_2633 * _1873);
    } else {
      _2642 = _1871;
      _2643 = _1872;
      _2644 = _1873;
    }
    _2646 = _1845 * 0.875f;
    _2647 = _1846 * 0.875f;
    _2648 = _1847 * 0.875f;
    bool __defer_2641_2762 = false;
    if (!(_1939 == 37)) {
      _2650 = (_1939 == 54);
      _2651 = select(_2650, _2646, _2642);
      _2652 = select(_2650, _2647, _2643);
      _2653 = select(_2650, _2648, _2644);
      if (or((_1939 == 52), (_2015 == 66))) {
        _2668 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_942, _943, _944), float3(_425, _426, _427)))))), (1.0f - max(0.75f, (_2609 * 2.0f)))), 0.0f);
        _2674 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1037), (1.0f - _2609)), 0.0f);
        _2681 = ((_2674.x - _2668.x) * _940) + _2668.x;
        _2682 = ((_2674.y - _2668.y) * _940) + _2668.y;
        _2684 = (_2681 * 0.01f) + _2682;
        _2851 = _2681;
        _2852 = _2682;
        _2853 = _2684;
        _2854 = _2684;
        _2855 = _2684;
      } else {
        if ((uint)((int)((uint)((uint)(_1939)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2635) > 0.99f)) {
            _2692 = -0.0f - _2636;
            _2694 = rsqrt(dot(float3(_2692, 0.0f, _2634), float3(_2692, 0.0f, _2634)));  // [sem: invLength]
            _2698 = (_2694 * _2692);
            _2699 = (_2694 * _2634);
          } else {
            _2698 = 1.0f;
            _2699 = 0.0f;
          }
          _2701 = -0.0f - (_2635 * _2699);
          _2704 = (_2699 * _2634) - (_2698 * _2636);
          _2705 = _2698 * _2635;
          _2707 = rsqrt(dot(float3(_2701, _2704, _2705), float3(_2701, _2704, _2705)));  // [sem: invLength]
          _2712 = _viewPos.x;
          _2713 = _viewPos.y;
          _2714 = _viewPos.z;
          _2715 = _2712 + _420;
          _2716 = _2713 + _421;
          _2717 = _2714 + _422;
          _2722 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2698, 0.0f, _2699), float3(_2715, _2716, _2717)), dot(float3((_2707 * _2701), (_2704 * _2707), (_2707 * _2705)), float3(_2715, _2716, _2717))), 0.0f);
          _2726 = _2722.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2727 = _2722.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2728 = _2722.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2730 = rsqrt(dot(float3(_2726, _2727, _2728), float3(_2726, _2727, _2728)));  // [sem: invLength]
          _2734 = (_2726 * _2730) + _377;
          _2735 = (_2727 * _2730) + _378;
          _2736 = (_2728 * _2730) + _379;
          _2738 = rsqrt(dot(float3(_2734, _2735, _2736), float3(_2734, _2735, _2736)));  // [sem: invLength]
          _2751 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1037), (1.0f - _2609)), 0.0f);
          _2758 = _2751.y + (exp2(log2(saturate(dot(float3(_1029, _1030, _1031), float3((_2734 * _2738), (_2735 * _2738), (_2736 * _2738))))) * 32.0f) * 2.5f);
          _2851 = _2751.x;
          _2852 = _2751.y;
          _2853 = (_2758 + (_2751.x * _2651));
          _2854 = (_2758 + (_2751.x * _2652));
          _2855 = (_2758 + (_2751.x * _2653));
        } else {
          _2763 = _2651;
          _2764 = _2652;
          _2765 = _2653;
          __defer_2641_2762 = true;
        }
      }
    } else {
      _2763 = _2646;
      _2764 = _2647;
      _2765 = _2648;
      __defer_2641_2762 = true;
    }
    if (__defer_2641_2762) {
      bool __defer_2762_2833 = false;
      if (_2610) {
        if (_1939 == 65) {
          _2834 = _2763;
          _2835 = _2764;
          _2836 = _2765;
          __defer_2762_2833 = true;
        } else {
          _2771 = min(0.99f, _1037);
          _2776 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2771, saturate(1.0f - (_2609 * 1.33f))), 0.0f);
          _2781 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2771, saturate(1.0f - (_2609 * 0.47998047f))), 0.0f);
          _2785 = (_2781.x + _2776.x) * 0.5f;
          _2787 = (_2781.y + _2776.y) * 0.5f;
          _2851 = _2785;
          _2852 = _2787;
          _2853 = ((_2785 * _2763) + _2787);
          _2854 = ((_2785 * _2764) + _2787);
          _2855 = ((_2785 * _2765) + _2787);
        }
      } else {
        if (or((_1939 == 33), (_1939 == 53))) {
          _2804 = max(dot(float3(_1845, _1846, _1847), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2808 = sqrt(_1845) - _2804;
          _2809 = sqrt(_1846) - _2804;
          _2810 = sqrt(_1847) - _2804;
          _2817 = saturate(1.0f - (pow(_1037, 4.0f)));  // [sem: expr_sat]
          _2834 = ((((_2808 * _1940) + _2804) + (_2817 * (_2808 * (_1942 - _1940)))) * _1941);
          _2835 = ((((_2809 * _1940) + _2804) + ((_2809 * (_1942 - _1940)) * _2817)) * _1941);
          _2836 = ((((_2810 * _1940) + _2804) + ((_2810 * (_1942 - _1940)) * _2817)) * _1941);
        } else {
          _2834 = _2763;
          _2835 = _2764;
          _2836 = _2765;
        }
        __defer_2762_2833 = true;
      }
      if (__defer_2762_2833) {
        _2841 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1037), (1.0f - _2609)), 0.0f);
        _2851 = _2841.x;
        _2852 = _2841.y;
        _2853 = ((_2841.x * _2834) + _2841.y);
        _2854 = ((_2841.x * _2835) + _2841.y);
        _2855 = ((_2841.x * _2836) + _2841.y);
      }
    }
    _2858 = select(or(_2610, _2265), 1.0f, _2633) * _1767;
    _2860 = (_2853 * _2590) * _2858;
    _2862 = (_2854 * _2591) * _2858;
    _2864 = (_2855 * _2592) * _2858;
    _2865 = _1835 * _1767;
    _2866 = _1836 * _1767;
    _2867 = _1837 * _1767;
    bool __defer_2850_3125 = false;
    if (or(_1260, _989)) {
      _3126 = _1018;
      _3127 = _1019;
      _3128 = _1020;
      _3129 = _1021;
      _3130 = _1022;
      _3131 = _2604;
      __defer_2850_3125 = true;
    } else {
      if (!or((_945 == 6), or((_1025 == 106), or(((uint)((int)(_945) + (int)(-27)) < (uint)2), or((_945 == 105), (_945 == 26)))))) {
        if (!(_945 == 7)) {
          _2888 = exp2(log2(_2604) * (saturate(_124 * 0.03125f) + 1.0f));
          _2890 = _viewPos.x;
          _2891 = _viewPos.y;
          _2892 = _viewPos.z;
          _2898 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_2882;
          if (or((_945 == 15), or((_1025 == 12), ((_945 & -4) == 16)))) {
            _2917 = false;
            _2918 = true;
            __branch_chain_2882 = true;
          } else {
            if (!((uint)_945 > (uint)10)) {
              _2917 = true;
              _2918 = false;
              __branch_chain_2882 = true;
            } else {
              if ((uint)_945 < (uint)20) {
                _2917 = false;
                _2918 = false;
                __branch_chain_2882 = true;
              } else {
                if (!(_945 == 97)) {
                  _2917 = (_945 != 107);
                  _2918 = false;
                  __branch_chain_2882 = true;
                } else {
                  _3115 = _1855;
                  _3116 = _1943;
                  _3117 = _1845;
                  _3118 = _1846;
                  _3119 = _1847;
                  __branch_chain_2882 = false;
                }
              }
            }
          }
          if (__branch_chain_2882) {
            if (_2898.w < 1.0f) {
              _2922 = _weatherCheckFlag;
              if ((_2922 & 5) == 5) {
                if (_2898.y < 1.0f) {
                  _2928 = (_945 == 36);
                  if (!_2928) {
                    _2931 = _climateTextureSize.x;
                    _2932 = _climateTextureSize.y;
                    _2938 = _climateTextureOnePixelMeter.x;
                    _2939 = _climateTextureOnePixelMeter.y;
                    _2950 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2931) >> 1))) + ((_2890 + _420) / _2938)) / ((float)((int)(_2931)))), (1.0f - ((((float)((int)((int)(_2932) >> 1))) + ((_2892 + _422) / _2939)) / ((float)((int)(_2932)))))), 0.0f);
                    _2956 = _2950.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2957 = _2950.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2958 = _2950.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2959 = _2950.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2956 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2957 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2958 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2959 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2961 = _paramGlobalSand.x;
                  _2963 = _paramGlobalSand.y;
                  _2966 = 1.0f - saturate(((_2891 + _421) - _2961) / _2963);
                  if (!(_2966 <= 0.0f)) {
                    _2969 = saturate(_2888);  // [sem: _2888_sat]
                    _2982 = ((_2957 * 0.33951f) + (_2956 * 0.61312f)) + (_2958 * 0.04737f);
                    _2983 = ((_2957 * 0.91636f) + (_2956 * 0.0702f)) + (_2958 * 0.01345f);
                    _2984 = ((_2957 * 0.10958f) + (_2956 * 0.02062f)) + (_2958 * 0.8698f);
                    _2989 = select(_2918, 1.0f, ((float)((bool)(saturate(dot(float3(_377, _378, _379), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2991 = _enableSandAO;
                    bool __defer_2968_3024 = false;
                    if (_2991 == 1) {
                      _2994 = 1.0f - _2898.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2928) {
                        _3025 = ((((_2994 * 10.0f) * _2959) * _2966) * _2969);
                        __defer_2968_3024 = true;
                      } else {
                        _3005 = saturate(_2959 + -0.5f);  // [sem: expr_sat]
                        _3028 = _2982;
                        _3029 = _2983;
                        _3030 = _2984;
                        _3031 = ((((_3005 * 2.0f) * max((_2989 * _2898.x), min((_2969 * ((_2898.x * 7.0f) + 3.0f)), (_3005 * 40.0f)))) + (((_2994 * 10.0f) * _2969) * saturate((0.5f - _2959) * 2.0f))) * _2966);
                      }
                    } else {
                      _3023 = ((_2966 * _2959) * _2898.x) * _2989;
                      if (_2928) {
                        _3025 = _3023;
                        __defer_2968_3024 = true;
                      } else {
                        _3028 = _2982;
                        _3029 = _2983;
                        _3030 = _2984;
                        _3031 = _3023;  // [sem: _3025_sat]
                      }
                    }
                    if (__defer_2968_3024) {
                      _3028 = _2982;
                      _3029 = _2983;
                      _3030 = _2984;
                      _3031 = saturate(_3025);  // [sem: _3025_sat]
                    }
                  } else {
                    _3028 = 0.0f;
                    _3029 = 0.0f;
                    _3030 = 0.0f;
                    _3031 = 0.0f;  // [sem: _3025_sat]
                  }
                  _3035 = ((1.0f - _2898.w) * (1.0f - _2898.y)) * _3031;
                  _3036 = (_3035 > 0.0001f);
                  if (_3036) {
                    if (_2918) {
                      _3039 = saturate(_3035);  // [sem: _3035_sat]
                      _3066 = (((sqrt(_3028 * _1845) - _1845) * _3039) + _1845);
                      _3067 = (((sqrt(_3029 * _1846) - _1846) * _3039) + _1846);
                      _3068 = (((sqrt(_3030 * _1847) - _1847) * _3039) + _1847);
                    } else {
                      _3066 = ((_3035 * (_3028 - _1845)) + _1845);
                      _3067 = ((_3035 * (_3029 - _1846)) + _1846);
                      _3068 = ((_3035 * (_3030 - _1847)) + _1847);
                    }
                  } else {
                    _3066 = _1845;
                    _3067 = _1846;
                    _3068 = _1847;
                  }
                  if (and(_2928, _3036)) {
                    if (_2918) {
                      _3083 = (((sqrt(_1943 * 0.25f) - _1943) * saturate(_3035)) + _1943);
                      _3084 = _3066;
                      _3085 = _3067;
                      _3086 = _3068;
                    } else {
                      _3083 = ((_3035 * (0.25f - _1943)) + _1943);
                      _3084 = _3066;
                      _3085 = _3067;
                      _3086 = _3068;
                    }
                  } else {
                    _3083 = _1943;
                    _3084 = _3066;
                    _3085 = _3067;
                    _3086 = _3068;
                  }
                } else {
                  _3083 = _1943;
                  _3084 = _1845;
                  _3085 = _1846;
                  _3086 = _1847;
                }
                _3087 = saturate(_3084);  // [sem: _3084_sat]
                _3088 = saturate(_3085);  // [sem: _3085_sat]
                _3089 = saturate(_3086);  // [sem: _3086_sat]
                _3094 = (_3083 * (1.0f - _2888)) + _2888;
                _3097 = ((_3083 - _3094) * _2898.y) + _3094;
                _3104 = (((_2888 * _2888) * _2898.z) * ((float)((bool)(_2917)))) * saturate(dot(float3(_377, _378, _379), float3(0.0f, 1.0f, 0.0f)));
                _3105 = _3104 * -0.5f;
                _3115 = (_1855 - (_2888 * _1855));
                _3116 = (_3097 - (_3104 * _3097));
                _3117 = ((_3105 * _3087) + _3087);
                _3118 = ((_3105 * _3088) + _3088);
                _3119 = ((_3105 * _3089) + _3089);
              } else {
                _3115 = _1855;
                _3116 = _1943;
                _3117 = _1845;
                _3118 = _1846;
                _3119 = _1847;
              }
            } else {
              _3115 = _1855;
              _3116 = _1943;
              _3117 = _1845;
              _3118 = _1846;
              _3119 = _1847;
            }
          }
          _3126 = (half)(half(_3115));
          _3127 = (half)(half(_3116));
          _3128 = (half)(half(_3117));
          _3129 = (half)(half(_3118));
          _3130 = (half)(half(_3119));
          _3131 = _2888;
        } else {
          _3126 = _1018;
          _3127 = _1019;
          _3128 = _1020;
          _3129 = _1021;
          _3130 = _1022;
          _3131 = _2604;
        }
        __defer_2850_3125 = true;
      } else {
        _3137 = _2604;
        _3138 = _1020;
        _3139 = _1021;
        _3140 = _1022;
        _3141 = _1019;
        _3142 = _1018;
        _3143 = _2865;
        _3144 = _2866;
        _3145 = _2867;
        _3146 = 0.0f;
        _3147 = 0.0f;
        _3148 = 0.0f;
      }
    }
    if (__defer_2850_3125) {
      if (_1028) {
        _3137 = _3131;
        _3138 = _3128;
        _3139 = _3129;
        _3140 = _3130;
        _3141 = _3127;
        _3142 = _3126;
        _3143 = 0.0f;
        _3144 = 0.0f;
        _3145 = 0.0f;
        _3146 = (_2865 * _946);
        _3147 = (_2866 * _947);
        _3148 = (_2867 * _948);
      } else {
        _3137 = _3131;
        _3138 = _3128;
        _3139 = _3129;
        _3140 = _3130;
        _3141 = _3127;
        _3142 = _3126;
        _3143 = _2865;
        _3144 = _2866;
        _3145 = _2867;
        _3146 = 0.0f;
        _3147 = 0.0f;
        _3148 = 0.0f;
      }
    }
    _3150 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_989) {
      _3157 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3173 = min(1.0f, ((((float)((uint)((uint)(_3157.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3174 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3157.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3175 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3157.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3177 = rsqrt(dot(float3(_3173, _3174, _3175), float3(_3173, _3174, _3175)));  // [sem: invLength]
      _3185 = (half)(half(_3177 * _3173));
      _3186 = (half)(half(_3177 * _3174));
      _3187 = (half)(half(_3177 * _3175));
    } else {
      _3185 = _322;
      _3186 = _323;
      _3187 = _324;
    }
    _3189 = _sunDirection.y;
    _3190 = (_3189 > 0.0f);
    bool __branch_chain_3184;
    if (_3190) {
      __branch_chain_3184 = true;
    } else {
      _3193 = _moonDirection.y;
      if (_3189 > _3193) {
        __branch_chain_3184 = true;
      } else {
        __branch_chain_3184 = false;
      }
    }
    if (__branch_chain_3184) {
      _3196 = _sunDirection.x;
      _3197 = _sunDirection.z;
      _3202 = _3196;
      _3203 = _3189;
      _3204 = _3197;
    } else {
      _3199 = _moonDirection.x;
      _3200 = _moonDirection.z;
      _3202 = _3199;
      _3203 = _3193;
      _3204 = _3200;
    }
    bool __defer_3201_3209 = false;
    if (_3190) {
      __defer_3201_3209 = true;
    } else {
      _3207 = _moonDirection.y;
      if (_3189 > _3207) {
        __defer_3201_3209 = true;
      } else {
        _3245 = _precomputedAmbient7.w;
        _3247 = _underwaterLightExtinction;
        if (!(_3247 == 0.0f)) {
          _3251 = _atmosphereSeaBaseline;
          _3253 = _viewPos.y;
          _3254 = _underwaterExtinctionStartDepth;
          _3257 = _underwaterExtinctionEndDepth;
          _3262 = saturate(((_3251 - _3254) - _3253) / (_3257 - _3254));  // [sem: expr_sat]
        } else {
          _3262 = 0.0f;  // [sem: expr_sat]
        }
        _3264 = _underwatertExtinctionScale.x;
        _3269 = _exposure0.x;
        _3271 = _inverseExposureBoostMax;
        _3277 = _moonDirection.x;
        _3278 = _moonDirection.z;
        _3279 = _sunDirection.x;
        _3280 = _sunDirection.z;
        _3286 = ((exp2(((-0.0f - ((_3247 * _3262) * _3264)) / min(_3271, max(1.0f, _3269))) * 1.442695f) * _3245) * (0.5f - (dot(float3(_3279, _3189, _3280), float3(_3277, _3207, _3278)) * 0.5f)));
      }
    }
    if (__defer_3201_3209) {
      _3211 = _precomputedAmbient7.y;
      _3213 = _underwaterLightExtinction;
      if (!(_3213 == 0.0f)) {
        _3217 = _atmosphereSeaBaseline;
        _3219 = _viewPos.y;
        _3220 = _underwaterExtinctionStartDepth;
        _3223 = _underwaterExtinctionEndDepth;
        _3228 = saturate(((_3217 - _3220) - _3219) / (_3223 - _3220));  // [sem: expr_sat]
      } else {
        _3228 = 0.0f;  // [sem: expr_sat]
      }
      _3230 = _underwatertExtinctionScale.x;
      _3235 = _exposure0.x;
      _3237 = _inverseExposureBoostMax;
      _3286 = (exp2(((-0.0f - ((_3213 * _3228) * _3230)) / min(_3237, max(1.0f, _3235))) * 1.442695f) * _3211);
    }
    _3288 = _earthRadius;
    _3290 = _viewPos.x;
    _3291 = _viewPos.y;
    _3292 = _viewPos.z;
    _3293 = _3290 + _420;
    _3294 = _3291 + _421;
    _3295 = _3294 + _3288;
    _3296 = _3292 + _422;
    _3302 = sqrt(((_3293 * _3293) + (_3295 * _3295)) + (_3296 * _3296));
    _3307 = dot(float3((_3293 / _3302), (_3295 / _3302), (_3296 / _3302)), float3(_3202, _3203, _3204));
    _3309 = _atmosphereThickness;
    _3313 = min(max(((_3302 - _3288) / _3309), 16.0f), (_3309 + -16.0f));
    _3321 = max(_3313, 0.0f);
    _3328 = (-0.0f - sqrt((_3321 + (_3288 * 2.0f)) * _3321)) / (_3321 + _3288);
    if (_3307 > _3328) {
      _3351 = ((exp2(log2(saturate((_3307 - _3328) / (1.0f - _3328))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3351 = ((exp2(log2(saturate((_3328 - _3307) / (_3328 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3356 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3313 + -16.0f) / (_3309 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3351), 0.0f);
    _3360 = _rayleighScatteringColor;
    _3373 = _mieAerosolDensity;
    _3374 = _mieAerosolAbsorption;
    _3378 = ((_3356.y * 2e-05f) * _3373) * (_3374 + 1.0f);
    _3380 = _ozoneRatio;
    _3396 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3360)) >> 16) & 255)))) * 1.9607843e-07f) + (_3380 * 2.0556001e-06f)) * _3356.x) + _3378) * -1.442695f);
    _3397 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3360)) >> 8) & 255)))) * 1.9607843e-07f) + (_3380 * 4.9788005e-06f)) * _3356.x) + _3378) * -1.442695f);
    _3398 = exp2(((((_3380 * 2.1360002e-07f) + (((float)((uint)((uint)(_3360 & 255)))) * 1.9607843e-07f)) * _3356.x) + _3378) * -1.442695f);
    _3414 = sqrt(_1948);
    _3416 = _cloudAltitude;
    _3422 = (_3416 - (max(((_3414 * _3414) + -400000.0f), 0.0f) * 1e-06f)) - _3291;
    _3430 = _cloudThickness;
    _3434 = (_3430 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3203 > 0.0f))) - (int)((int)(uint)((int)(_3203 < 0.0f)))))) * 0.5f))) + _3422;
    if (_421 < _3422) {
      _3437 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3202, _3203, _3204));
      _3443 = select((abs(_3437) < 1e-08f), 1e+08f, ((_3434 - dot(float3(0.0f, 1.0f, 0.0f), float3(_420, _421, _422))) / _3437));
      _3449 = ((_3443 * _3202) + _420);
      _3450 = _3434;
      _3451 = ((_3443 * _3204) + _422);
    } else {
      _3449 = _420;
      _3450 = _421;
      _3451 = _422;
    }
    _3462 = _cloudScatteringCoefficient;
    _3463 = _distanceScale;
    _3471 = saturate(abs(_3203) * 4.0f);  // [sem: expr_sat]
    _3473 = (_3471 * _3471) * exp2(((_3463 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3449 * 5e-05f) + 0.5f), ((_3450 - _3422) / _3430), ((_3451 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3462 / _3463));
    _3480 = ((1.0f - _3473) * saturate(((_421 - _3430) - _3422) * 0.1f)) + _3473;
    _3481 = _3480 * (((_3397 * 0.33951f) + (_3396 * 0.61312f)) + (_3398 * 0.04737f));
    _3482 = _3480 * (((_3397 * 0.91636f) + (_3396 * 0.0702f)) + (_3398 * 0.01345f));
    _3483 = _3480 * (((_3397 * 0.10958f) + (_3396 * 0.02062f)) + (_3398 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3499 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3481 * _3286)
                : ((((_3481 * 0.61312f) + (_3482 * 0.33951f)) + (_3483 * 0.04737f)) * _3286);
    _3500 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3482 * _3286)
                : ((((_3481 * 0.0702f) + (_3482 * 0.91636f)) + (_3483 * 0.01345f)) * _3286);
    _3501 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3483 * _3286)
                : ((((_3481 * 0.02062f) + (_3482 * 0.10958f)) + (_3483 * 0.8698f)) * _3286);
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
          float3(_3499, _3500, _3501), DawnDuskFactor(_sunDirection.y));
      _3499 = _rndx_dd_direct.x;
      _3500 = _rndx_dd_direct.y;
      _3501 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3190 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3499, _3500, _3501), _sunDirection.y, _rndx_purkinje_is_moon);
      _3499 = _rndx_purkinje_light.x;
      _3500 = _rndx_purkinje_light.y;
      _3501 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3503 = _lightingParams.x;
    _3505 = _renderParams2.w;
    _3507 = float(_959.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3508 = float(_3150.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3509 = float(_3150.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3510 = float(_3150.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3511 = float(_3138);
    _3512 = float(_3139);
    _3513 = float(_3140);
    if (!_1887) {
      _3519 = and(_188, ((uint)((int)(_945) + (int)(-105)) < (uint)2));
    } else {
      _3519 = true;
    }
    _3521 = float(max(0.010002136h, _3141));
    _3522 = float(_3142);
    _3525 = (_945 == 107);
    _3528 = or(_983, or(((uint)((int)(_945) + (int)(-11)) < (uint)9), or(_3525, _3519)));
    if (or((_1025 == 26), or((_945 == 105), (_945 == 28)))) {
      _3540 = true;
      _3542 = _3540;
      _3543 = _3525;
    } else {
      _3537 = (_945 == 106);
      if (!(_945 == 19)) {
        _3540 = _3537;
        _3542 = _3540;
        _3543 = _3525;
      } else {
        _3542 = _3537;
        _3543 = true;
      }
    }
    _3550 = float(_3185);
    _3551 = float(_3186);
    _3552 = float(_3187);
    _3554 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_945 == 97) {
      _3566 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3554.x)) >> 2)))) * 0.015873017f);
      _3567 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3554.x) & 2)))) >> 1) + (int)(97));
      _3568 = 0.0f;
      _3569 = 0.0f;
      _3570 = 0.0f;
      _3571 = 0.0f;
    } else {
      _3566 = select(_3528, _3522, 0.0f);
      _3567 = _945;
      _3568 = _498;
      _3569 = _499;
      _3570 = _500;
      _3571 = _501;
    }
    _3574 = (_3567 == 40);
    _3578 = float(saturate(_208));
    _3579 = _3578 * _3578;
    _3580 = _3579 * _3579;
    _3581 = _3580 * _3580;
    _3583 = _bufferSizeAndInvSize.z;
    _3584 = _bufferSizeAndInvSize.w;
    _3592 = ((_3581 * _3581) * select(or(or((_945 == 29), or(_3542, _3543)), _3574), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3583 * _107), (_3584 * _108)), 0.0f))).y);
    _3597 = _3550 - (_3592 * _3550);
    _3598 = (_3592 * (1.0f - _3551)) + _3551;
    _3599 = _3552 - (_3592 * _3552);
    _3601 = rsqrt(dot(float3(_3597, _3598, _3599), float3(_3597, _3598, _3599)));  // [sem: invLength]
    _3602 = _3597 * _3601;
    _3603 = _3598 * _3601;
    _3604 = _3599 * _3601;
    _3605 = (_3567 == 37);
    if (!_3605) {
      _3609 = select(or(_3528, (_3567 == 54)), 0.0f, _3522);
      if ((_3567 & -5) == 51) {
        _3618 = _3609;
        _3619 = saturate(((_3512 + _3511) + _3513) * 1.2f);  // [sem: expr_sat]
      } else {
        _3618 = _3609;
        _3619 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3618 = 0.0f;
      _3619 = 1.0f;  // [sem: expr_sat]
    }
    _3625 = (0.7f / min(max(max(max(_3511, _3512), _3513), 0.01f), 0.7f)) * _3619;
    _3635 = (((_3625 * _3511) + -0.04f) * _3618) + 0.04f;
    _3636 = (((_3625 * _3512) + -0.04f) * _3618) + 0.04f;
    _3637 = (((_3625 * _3513) + -0.04f) * _3618) + 0.04f;
    _3638 = float(_3141);
    _3639 = _3567 & -2;
    _3640 = (_3639 == 64);
    _3643 = ((((int)(uint)(_3640)) & _2612) == 0);
    if (_3643) {
      _3656 = saturate(exp2((_3638 * _3638) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3646 = _cavityParams.z;
      _3656 = select((_3646 > 0.0f), select(_189, 0.0f, _451), 1.0f);  // [sem: expr_sat]
    }
    _3657 = select(_2632, 1.0f, _3656);
    if (_3640) {
      _3663 = (_3657 * _3635);
      _3664 = (_3657 * _3636);
      _3665 = (_3657 * _3637);
    } else {
      _3663 = _3635;
      _3664 = _3636;
      _3665 = _3637;
    }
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
    float _rndx_spec_rough = _3521;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3602, _3603, _3604), _3521, SPECULAR_AA);
    }
    _3666 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3667 = _3666 * _3666;
    _3669 = ((uint)((int)(_3567) + (int)(-97)) < (uint)2);
    _3671 = select(_3669, 0.5f, (_3521 * 0.60009766f));
    _3672 = _3671 * _3671;
    _3673 = _3672 * _3672;
    _3674 = (_3567 == 108);
    _3677 = (_3567 == 98);
    bool __defer_3662_3690 = false;
    if (!or(_3677, or(_3674, (_3639 == 96)))) {
      if ((uint)((int)(_3567) + (int)(-105)) < (uint)2) {
        _3691 = _188;
        __defer_3662_3690 = true;
      } else {
        if ((uint)_3567 > (uint)11) {
          if (!or(((uint)_3567 < (uint)21), (_3567 == 107))) {
            _3691 = false;
            __defer_3662_3690 = true;
          } else {
            _3694 = false;
            _3695 = true;
          }
        } else {
          if (!(_3567 == 6)) {
            _3691 = false;
            __defer_3662_3690 = true;
          } else {
            _3694 = false;
            _3695 = true;
          }
        }
      }
    } else {
      _3691 = true;
      __defer_3662_3690 = true;
    }
    if (__defer_3662_3690) {
      _3694 = _3691;
      _3695 = (_3567 == 7);
    }
    _3700 = exp2(log2(float(_3150.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3693;
    if (_3190) {
      __branch_chain_3693 = true;
    } else {
      _3703 = _moonDirection.y;
      if (_3189 > _3703) {
        __branch_chain_3693 = true;
      } else {
        __branch_chain_3693 = false;
      }
    }
    if (__branch_chain_3693) {
      _3706 = _sunDirection.x;
      _3707 = _sunDirection.z;
      _3712 = _3706;
      _3713 = _3189;
      _3714 = _3707;
    } else {
      _3709 = _moonDirection.x;
      _3710 = _moonDirection.z;
      _3712 = _3709;
      _3713 = _3703;
      _3714 = _3710;
    }
    _3715 = _3499 * _3503;
    _3716 = _3500 * _3503;
    _3717 = _3501 * _3503;
    _3718 = _3712 - _425;
    _3719 = _3713 - _426;
    _3720 = _3714 - _427;
    _3722 = rsqrt(dot(float3(_3718, _3719, _3720), float3(_3718, _3719, _3720)));  // [sem: invLength]
    _3723 = _3722 * _3718;
    _3724 = _3722 * _3719;
    _3725 = _3722 * _3720;
    _3726 = dot(float3(float(select(_983, _207, _3185)), float(select(_983, _208, _3186)), float(select(_983, _209, _3187))), float3(_3712, _3713, _3714));
    _3727 = dot(float3(_3602, _3603, _3604), float3(_3712, _3713, _3714));
    _3729 = saturate(dot(float3(_3602, _3603, _3604), float3(_1029, _1030, _1031)));  // [sem: expr_sat]
    _3731 = saturate(dot(float3(_3602, _3603, _3604), float3(_3723, _3724, _3725)));  // [sem: expr_sat]
    _3732 = dot(float3(_1029, _1030, _1031), float3(_3723, _3724, _3725));
    _3734 = saturate(dot(float3(_3712, _3713, _3714), float3(_3723, _3724, _3725)));  // [sem: expr_sat]
    _3735 = (_3639 == 66);
    _3736 = (_3567 == 52);
    _3737 = or(_3736, _3735);
    bool __defer_3711_4061 = false;
    if (_3737) {
      _3739 = max(0.05f, _3521);
      _3741 = _bevelParams.y;
      if (_3736) {
        _3745 = _globalLightParams.z;
        _3749 = _globalLightParams.w;
        _3754 = (((asfloat(_3745) * _3521) + _3741) + (asfloat(_3749) * float(_280)));
      } else {
        _3754 = _3741;
      }
      _3768 = _1951 + 1.0f;
      _3772 = (_940 * 7.0f) + 1.0f;
      _3777 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_420, _421, _422), float3(((_944 * _2635) - (_943 * _2636)), ((_942 * _2636) - (_944 * _2634)), ((_943 * _2634) - (_942 * _2635)))) * 2.0f) / _3768) * _3772), (((dot(float3(_420, _421, _422), float3(_942, _943, _944)) * 0.5f) / _3768) * _3772)), 0.0f);
      _3784 = saturate((_3521 * 2.0f) + (_940 * 0.5f));  // [sem: expr_sat]
      _3785 = _3777.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3786 = _3777.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3787 = _3777.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3798 = dot(float3(_942, _943, _944), float3(_3712, _3713, _3714));
      _3799 = dot(float3(_942, _943, _944), float3(_1029, _1030, _1031));
      _3805 = cos(abs(asin(_3799) - asin(_3798)) * 0.5f);
      _3809 = _3712 - (_3798 * _942);
      _3810 = _3713 - (_3798 * _943);
      _3811 = _3714 - (_3798 * _944);
      _3815 = _1029 - (_3799 * _942);
      _3816 = _1030 - (_3799 * _943);
      _3817 = _1031 - (_3799 * _944);
      _3824 = rsqrt((dot(float3(_3815, _3816, _3817), float3(_3815, _3816, _3817)) * dot(float3(_3809, _3810, _3811), float3(_3809, _3810, _3811))) + 0.0001f) * dot(float3(_3809, _3810, _3811), float3(_3815, _3816, _3817));
      _3828 = sqrt(saturate((_3824 * 0.5f) + 0.5f));
      _3833 = _debugNormal.x;
      _3835 = _debugNormal.y;
      _3837 = _3739 * _3739;
      _3839 = _globalLightParams.y;
      _3844 = _variableRateShadingParams.z;
      _3846 = saturate(_3844 * _3837);  // [sem: expr_sat]
      _3847 = _variableRateShadingParams.w;
      _3849 = saturate(_3847 * _3837);  // [sem: expr_sat]
      _3850 = _3739 * 0.4f;
      _3851 = log2(_3511);
      _3852 = log2(_3512);
      _3853 = log2(_3513);
      _3857 = _3799 + _3798;
      _3858 = _3857 - (_3833 * _3754);
      _3859 = _3828 * 1.4142135f;
      _3860 = saturate(asfloat(_3839) * _3837) * _3859;
      _3862 = (_3858 * _3858) * -0.5f;
      _3868 = exp2((_3862 / (_3860 * _3860)) * 1.442695f) / (_3860 * 2.5066283f);
      _3874 = 1.0f - sqrt(saturate((dot(float3(_1029, _1030, _1031), float3(_3712, _3713, _3714)) * 0.5f) + 0.5f));
      _3875 = _3874 * _3874;
      _3881 = (_3828 * 0.25f) * (((_3875 * _3875) * (_3874 * 0.9534794f)) + 0.046520565f);
      if (_3567 == 66) {
        _3884 = (_3850 * _3850) * _3859;
        _3896 = (((exp2((_3862 / (_3884 * _3884)) * 1.442695f) / (_3884 * 2.5066283f)) + _3868) * _3881);
      } else {
        _3896 = (_3881 * _3868);
      }
      _3900 = _3857 - _3754;
      _3909 = 1.0f / ((1.19f / _3805) + (_3805 * 0.36f));
      _3914 = ((_3909 * (0.6f - (_3824 * 0.8f))) + 1.0f) * _3828;
      _3920 = 1.0f - (sqrt(saturate(1.0f - (_3914 * _3914))) * _3805);
      _3921 = _3920 * _3920;
      _3925 = 0.9534794f - ((_3921 * _3921) * (_3920 * 0.9534794f));
      _3926 = _3909 * _3914;
      _3931 = (sqrt(1.0f - (_3926 * _3926)) * 0.5f) / _3805;
      _3943 = ((_3925 * _3925) * (exp2((((_3900 * _3900) * -0.5f) / (_3846 * _3846)) * 1.442695f) / (_3846 * 2.5066283f))) * exp2(-5.741926f - (_3824 * 5.265837f));
      _3947 = _3857 - (_3835 * _3754);
      _3957 = 1.0f - (_3805 * 0.5f);
      _3958 = _3957 * _3957;
      _3962 = (_3958 * _3958) * (0.9534794f - (_3805 * 0.4767397f));
      _3964 = 0.9534794f - _3962;
      _3965 = 0.8f / _3805;
      _3981 = (((_3964 * _3964) * (_3962 + 0.046520565f)) * (exp2((((_3947 * _3947) * -0.5f) / (_3849 * _3849)) * 1.442695f) / (_3849 * 2.5066283f))) * exp2((_3824 * 24.525816f) + -24.208424f);
      _3988 = saturate(_3727);  // [sem: _3727_sat]
      _3998 = -0.0f - _3988;
      _4009 = saturate((_3727 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4014 = max(0.001f, dot(float3(_3511, _3512, _3513), float3(0.3f, 0.59f, 0.11f)));
      _4033 = ((((1.0f - abs(_3727)) - _4009) * 0.33f) + _4009) * 0.07957747f;
      _4035 = (exp2(log2(_3511 / _4014) * (1.0f - _3508)) * _4033) * sqrt(_3511);
      _4037 = (exp2(log2(_3512 / _4014) * (1.0f - _3509)) * _4033) * sqrt(_3512);
      _4039 = (exp2(log2(_3513 / _4014) * (1.0f - _3510)) * _4033) * sqrt(_3513);
      _4046 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3981 * exp2(log2(exp2(_3851)) * _3965)) + (_3943 * exp2(_3931 * _3851))) * _3998)))));
      _4047 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3981 * exp2(log2(exp2(_3852)) * _3965)) + (_3943 * exp2(_3931 * _3852))) * _3998)))));
      _4048 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3981 * exp2(log2(exp2(_3853)) * _3965)) + (_3943 * exp2(_3931 * _3853))) * _3998)))));
      _4058 = -0.0f - min(0.0f, ((_3508 * 0.31830987f) * min(0.0f, (-0.0f - ((_3896 * (lerp(_3785, 1.0f, _3784))) * _3988)))));
      _4059 = -0.0f - min(0.0f, ((_3509 * 0.31830987f) * min(0.0f, (-0.0f - ((_3896 * (lerp(_3786, 1.0f, _3784))) * _3988)))));
      _4060 = -0.0f - min(0.0f, ((_3510 * 0.31830987f) * min(0.0f, (-0.0f - ((_3896 * (lerp(_3787, 1.0f, _3784))) * _3988)))));
      if (!_3735) {
        _4062 = _4046;
        _4063 = _4047;
        _4064 = _4048;
        _4065 = _4058;
        _4066 = _4059;
        _4067 = _4060;
        _4068 = _4035;
        _4069 = _4037;
        _4070 = _4039;
        __defer_3711_4061 = true;
      } else {
        _4526 = _3732;
        _4527 = _3731;
        _4528 = _4046;
        _4529 = _4047;
        _4530 = _4048;
        _4531 = _4058;
        _4532 = _4059;
        _4533 = _4060;
        _4534 = _4035;
        _4535 = _4037;
        _4536 = _4039;
      }
    } else {
      _4062 = 0.0f;
      _4063 = 0.0f;
      _4064 = 0.0f;
      _4065 = 0.0f;
      _4066 = 0.0f;
      _4067 = 0.0f;
      _4068 = 0.0f;
      _4069 = 0.0f;
      _4070 = 0.0f;
      __defer_3711_4061 = true;
    }
    if (__defer_3711_4061) {
      if (!_3736) {
        _4072 = (_3567 == 33);
        _4073 = (_3567 == 53);
        _4074 = or(_4072, _4073);
        bool __defer_4071_4241 = false;
        if (_4074) {
          _4081 = _effectiveMetallicForVelvet;
          _4089 = (saturate(_3726) * 0.31830987f) * (((saturate(1.0f - _4081) + -1.0f) * _3571) + 1.0f);
          _4095 = max(dot(float3(_3511, _3512, _3513), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4096 = sqrt(_3511);
          _4097 = sqrt(_3512);
          _4098 = sqrt(_3513);
          _4099 = _4096 - _4095;
          _4100 = _4097 - _4095;
          _4101 = _4098 - _4095;
          _4108 = saturate(1.0f - (pow(_3729, 4.0f)));  // [sem: expr_sat]
          _4121 = (((_4100 * _3568) + _4095) + ((_4100 * (_3571 - _3568)) * _4108)) * _3569;
          _4124 = saturate(1.0f - saturate(_3732));  // [sem: expr_sat]
          _4125 = _4124 * _4124;
          _4127 = (_4125 * _4125) * _4124;
          _4130 = _4127 * saturate(_4121 * 50.0f);
          _4131 = 1.0f - _4127;
          _4132 = _4131 * _3569;
          _4136 = (_4132 * (((_4099 * _3568) + _4095) + (_4108 * (_4099 * (_3571 - _3568))))) + _4130;
          _4137 = (_4131 * _4121) + _4130;
          _4138 = (_4132 * (((_4101 * _3568) + _4095) + ((_4101 * (_3571 - _3568)) * _4108))) + _4130;
          _4139 = min(_3731, 0.9999f);
          _4140 = _4139 * _4139;
          _4141 = 1.0f - _4140;
          _4153 = (((exp2(((-0.0f - _4140) / (_4141 * _3667)) * 1.442695f) * 4.0f) / (_4141 * _4141)) + 1.0f) / ((_3667 * 12.566371f) + 3.1415927f);
          _4157 = ((_3729 + _3727) - (_3729 * _3727)) * 4.0f;
          _4161 = (_4136 * _4153) / _4157;
          _4162 = (_4137 * _4153) / _4157;
          _4163 = (_4138 * _4153) / _4157;
          _4164 = 1.0f - _3666;
          _4176 = (((_3731 * _3667) - _3731) * _3731) + 1.0f;
          _4180 = (_3667 / ((_4176 * _4176) * 3.1415927f)) * (0.5f / ((((_3729 * _4164) + _3666) * _3726) + (_3729 * ((_3726 * _4164) + _3666))));
          _4196 = saturate(_3727);  // [sem: _3727_sat]
          _4201 = (_3570 * 1.5f) + 2.5f;
          _4202 = _4201 * _4201;
          _4212 = (max(0.0f, (0.3f - _3726)) * 0.25f) * ((exp2(_4202 * -0.48089835f) * 3.0f) + exp2(_4202 * -1.442695f));
          _4237 = (((1.0f - _3571) * 0.4774648f) * saturate(_3570)) * saturate((pow(_3731, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3726))) * 3.0f));
          _4242 = (_4237 * _4096);
          _4243 = (_4237 * _4097);
          _4244 = (_4237 * _4098);
          _4245 = ((((max((_4180 * _4136), 0.0f) - _4161) * _3568) + _4161) * _4196);
          _4246 = ((((max((_4180 * _4137), 0.0f) - _4162) * _3568) + _4162) * _4196);
          _4247 = ((((max((_4180 * _4138), 0.0f) - _4163) * _3568) + _4163) * _4196);
          _4248 = (((_4096 * _3508) * _4212) + _4089);
          _4249 = (((_4097 * _3509) * _4212) + _4089);
          _4250 = (((_4098 * _3510) * _4212) + _4089);
          __defer_4071_4241 = true;
        } else {
          if (or((_3726 > 0.0f), (_3727 > 0.0f))) {
            _4242 = 0.0f;
            _4243 = 0.0f;
            _4244 = 0.0f;
            _4245 = 0.0f;
            _4246 = 0.0f;
            _4247 = 0.0f;
            _4248 = 0.0f;
            _4249 = 0.0f;
            _4250 = 0.0f;
            __defer_4071_4241 = true;
          } else {
            _4526 = _3732;
            _4527 = _3731;
            _4528 = _4062;
            _4529 = _4063;
            _4530 = _4064;
            _4531 = _4065;
            _4532 = _4066;
            _4533 = _4067;
            _4534 = _4068;
            _4535 = _4069;
            _4536 = _4070;
          }
        }
        if (__defer_4071_4241) {
          if (!_4072) {
            bool __defer_4251_4413 = false;
            if (_4073) {
              _4414 = _4065;
              _4415 = _4066;
              _4416 = _4067;
              _4417 = _4068;
              _4418 = _4069;
              _4419 = _4070;
              __defer_4251_4413 = true;
            } else {
              _4253 = saturate(_3726);  // [sem: _3726_sat]
              _4254 = 1.0f - _3667;
              _4255 = 1.0f - _3734;
              _4256 = _4255 * _4255;
              _4259 = ((_4256 * _4256) * _4255) + _3734;
              _4260 = 1.0f - _4253;
              _4261 = _4260 * _4260;
              _4266 = 1.0f - _3729;
              _4267 = _4266 * _4266;
              // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
              // Description: Replaces the vanilla direct-light diffuse scalar with the RenoDX diffuse BRDF
              //              when a non-default diffuse model is selected. The vanilla expression is a
              //              Lambert term with a fitted multi-scatter/retro-reflection correction; the
              //              replacement is an energy-conserving rough-diffuse model that additionally depends
              //              on the light-view angle, which keeps rough dielectrics from losing energy at
              //              grazing angles. The shader clones this direct-lighting maths into several
              //              mutually exclusive material branches, so this block is repeated in each clone and
              //              at most one copy runs per pixel. With DIFFUSE_BRDF_MODE below 1 the else branch
              //              runs the vanilla expression unchanged.
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3737 && !_4074) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFUSE_BRDF_MODE >= 1.0f && (_3737 && !_4074)) {
                float _eon_LdotV = dot(float3(_3712, _3713, _3714), float3(_1029, _1030, _1031));
                _4294 = _4253 * EON_DiffuseScalar(_4253, _3729, _eon_LdotV, _3521);
              } else {
                _4294 = (_4253 * 0.31830987f) * ((((_3734 * ((((_4254 * 34.5f) + -59.0f) * _4254) + 24.5f)) * exp2(-0.0f - (max(((_4254 * 73.2f) + -21.2f), 8.9f) * sqrt(_3731)))) + _4259) + ((((1.0f - ((_4261 * _4261) * (_4260 * 0.75f))) * (1.0f - ((_4267 * _4267) * (_4266 * 0.75f)))) - _4259) * saturate((_4254 * 2.2f) + -0.5f)));
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
              _4297 = saturate(1.0f - saturate(_3732));  // [sem: expr_sat]
              _4298 = _4297 * _4297;
              _4300 = (_4298 * _4298) * _4297;
              _4303 = _4300 * saturate(_3664 * 50.0f);
              _4304 = 1.0f - _4300;
              _4308 = (_4304 * _3663) + _4303;
              _4309 = (_4304 * _3664) + _4303;
              _4310 = (_4304 * _3665) + _4303;
              if (!(_3567 == 29)) {
                _4312 = saturate(_3727);  // [sem: _3727_sat]
                _4313 = 1.0f - _3666;
                _4325 = (((_3731 * _3667) - _3731) * _3731) + 1.0f;
                _4329 = (_3667 / ((_4325 * _4325) * 3.1415927f)) * (0.5f / ((((_3729 * _4313) + _3666) * _3727) + (_3729 * ((_3727 * _4313) + _3666))));
                _4340 = (max((_4329 * _4308), 0.0f) * _4312);
                _4341 = (max((_4329 * _4309), 0.0f) * _4312);
                _4342 = (max((_4329 * _4310), 0.0f) * _4312);
              } else {
                _4340 = 0.0f;
                _4341 = 0.0f;
                _4342 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3737 && _4074) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3737 && _4074)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4253, _3734, _3731, SMOOTH_TERMINATOR, 0.5f);
                _4294 *= _rndx_c2;
                _4340 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
              // Description: Two optional direct-light hooks share this branch's diffuse scalar and specular
              //              RGB, so they are kept adjacent in one block per branch clone.
              //              MaterialDiffraction adds a wavelength-dependent tint and speckle to specular
              //              highlights on materials with a metal/specular weight, approximating the
              //              iridescence of finely structured surfaces that a single-lobe GGX cannot produce;
              //              it is blended by the material weight so dielectrics are unaffected.
              //              MaterialSmoothTerminator scales both diffuse and specular near the shadow
              //              terminator to soften the hard band a pure N.L lobe leaves on curved geometry.
              //              The shader clones this direct-lighting maths into several mutually exclusive
              //              material branches, so this block is repeated in each clone and at most one copy
              //              runs per pixel. Each hook has its own gate (DIFFRACTION, SMOOTH_TERMINATOR); at 0
              //              neither executes.
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3737 && !_4074) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFRACTION > 0.0f && (_3737 && !_4074) && _3618 > 0.0f) {
                float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                    _3731, _3729, _rndx_spec_rough,
                    float2(_102, _104), _124,
                    float3(_3723, _3724, _3725),
                    float3(_3602, _3603, _3604),
                    float3(_3511, _3512, _3513));
                float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3618);
                _4340 *= _rndx_dMod.x;
                _4341 *= _rndx_dMod.y;
                _4342 *= _rndx_dMod.z;
              }
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3737 && !_4074) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3737 && !_4074)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4253, _3734, _3731, SMOOTH_TERMINATOR, 0.5f);
                _4294 *= _rndx_c2;
                _4340 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialDiffraction]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (!_3737 && _4074) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (!_3737 && _4074)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4253, _3734, _3731, SMOOTH_TERMINATOR, 0.5f);
                _4294 *= _rndx_c2;
                _4340 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4253, _3734, _3731, SMOOTH_TERMINATOR, 0.5f);
                _4294 *= _rndx_c2;
                _4340 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              bool __defer_4339_4385 = false;
              bool __defer_4339_4380 = false;
              if (_3640) {
                if (_3567 == 65) {
                  _4386 = _4340;
                  _4387 = _4341;
                  _4388 = _4342;
                  __defer_4339_4385 = true;
                } else {
                  _4350 = 1.0f - _3672;
                  _4362 = (((_3731 * _3673) - _3731) * _3731) + 1.0f;
                  _4366 = (_3673 / ((_4362 * _4362) * 3.1415927f)) * (0.5f / ((((_3729 * _4350) + _3672) * _3727) + (_3729 * ((_3727 * _4350) + _3672))));
                  _4373 = saturate(_3727) * 0.39990234f;
                  _4381 = ((max((_4366 * _4308), 0.0f) * _4373) + (_4340 * 0.60009766f));
                  _4382 = ((max((_4366 * _4309), 0.0f) * _4373) + (_4341 * 0.60009766f));
                  _4383 = ((max((_4366 * _4310), 0.0f) * _4373) + (_4342 * 0.60009766f));
                  __defer_4339_4380 = true;
                }
              } else {
                _4381 = _4340;
                _4382 = _4341;
                _4383 = _4342;
                __defer_4339_4380 = true;
              }
              if (__defer_4339_4380) {
                if (_3567 == 65) {
                  _4386 = _4381;
                  _4387 = _4382;
                  _4388 = _4383;
                  __defer_4339_4385 = true;
                } else {
                  _4414 = _4381;
                  _4415 = _4382;
                  _4416 = _4383;
                  _4417 = _4294;
                  _4418 = _4294;
                  _4419 = _4294;
                  __defer_4251_4413 = true;
                }
              }
              if (__defer_4339_4385) {
                _4390 = _exposure2.x;
                _4391 = max(1e-06f, _4390);
                _4400 = ((_4253 * 50.265484f) * (pow(_3729, 16.0f))) / (((_4391 * _4391) * 1e+06f) + 1.0f);
                _4487 = ((((_4400 * _3511) - _4294) * _3566) + _4294);
                _4488 = ((((_4400 * _3512) - _4294) * _3566) + _4294);
                _4489 = ((((_4400 * _3513) - _4294) * _3566) + _4294);
                _4490 = _3732;
                _4491 = _3731;
                _4492 = _4386;
                _4493 = _4387;
                _4494 = _4388;
              }
            }
            if (__defer_4251_4413) {
              if (or(_3605, (_3567 == 54))) {
                _4424 = dot(float3(_1029, _1030, _1031), float3(_3602, _3603, _3604)) * 2.0f;
                _4428 = _1029 - (_4424 * _3602);
                _4429 = _1030 - (_4424 * _3603);
                _4430 = _1031 - (_4424 * _3604);
                _4431 = _3712 - _4428;
                _4432 = _3713 - _4429;
                _4433 = _3714 - _4430;
                _4435 = rsqrt(dot(float3(_4431, _4432, _4433), float3(_4431, _4432, _4433)));  // [sem: invLength]
                _4436 = _4431 * _4435;
                _4437 = _4432 * _4435;
                _4438 = _4433 * _4435;
                _4439 = -0.0f - _4428;
                _4440 = -0.0f - _4429;
                _4441 = -0.0f - _4430;
                _4443 = saturate(dot(float3(_3602, _3603, _3604), float3(_4439, _4440, _4441)));  // [sem: expr_sat]
                _4445 = saturate(dot(float3(_3602, _3603, _3604), float3(_4436, _4437, _4438)));  // [sem: expr_sat]
                _4447 = saturate(_3727);  // [sem: _3727_sat]
                _4458 = 1.0f - ((_4445 * _4445) * 0.9f);
                _4461 = (0.03183099f / (_4458 * _4458)) * (0.5f / ((((_4443 * 0.9f) + 0.1f) * _3727) + (_4443 * ((_3727 * 0.9f) + 0.1f))));
                _4487 = _4417;
                _4488 = _4418;
                _4489 = _4419;
                _4490 = dot(float3(_4439, _4440, _4441), float3(_4436, _4437, _4438));
                _4491 = _4445;
                _4492 = (((float(half(max((_4461 * _3511), 0.0f) * _4447)) - _4414) * 0.875f) + _4414);
                _4493 = (((float(half(max((_4461 * _3512), 0.0f) * _4447)) - _4415) * 0.875f) + _4415);
                _4494 = (((float(half(max((_4461 * _3513), 0.0f) * _4447)) - _4416) * 0.875f) + _4416);
              } else {
                _4487 = _4417;
                _4488 = _4418;
                _4489 = _4419;
                _4490 = _3732;
                _4491 = _3731;
                _4492 = _4414;
                _4493 = _4415;
                _4494 = _4416;
              }
            }
          } else {
            _4487 = _4068;
            _4488 = _4069;
            _4489 = _4070;
            _4490 = _3732;
            _4491 = _3731;
            _4492 = _4065;
            _4493 = _4066;
            _4494 = _4067;
          }
          _4516 = select(_4074, _4245, _4492) * _3508;
          _4517 = select(_4074, _4246, _4493) * _3509;
          _4518 = select(_4074, _4247, _4494) * _3510;
          _4526 = _4490;
          _4527 = _4491;
          _4528 = select(_4074, 0.0f, _4062);
          _4529 = select(_4074, 0.0f, _4063);
          _4530 = select(_4074, 0.0f, _4064);
          _4531 = select(_4074, (_4516 + _4242), _4516);
          _4532 = select(_4074, (_4517 + _4243), _4517);
          _4533 = select(_4074, (_4518 + _4244), _4518);
          _4534 = (select(_4074, _4248, (-0.0f - min(-0.0f, (-0.0f - _4487)))) * _3508);
          _4535 = (select(_4074, _4249, (-0.0f - min(-0.0f, (-0.0f - _4488)))) * _3509);
          _4536 = (select(_4074, _4250, (-0.0f - min(-0.0f, (-0.0f - _4489)))) * _3510);
        }
      } else {
        _4526 = _3732;
        _4527 = _3731;
        _4528 = _4062;
        _4529 = _4063;
        _4530 = _4064;
        _4531 = _4065;
        _4532 = _4066;
        _4533 = _4067;
        _4534 = _4068;
        _4535 = _4069;
        _4536 = _4070;
      }
    }
    if (_3695) {
      _4540 = max(0.0f, (0.3f - _3726)) * 0.23190688f;
      _4548 = ((_4540 * _3508) + _4534);
      _4549 = ((_4540 * _3509) + _4535);
      _4550 = ((_4540 * _3510) + _4536);
    } else {
      _4548 = _4534;
      _4549 = _4535;
      _4550 = _4536;
    }
    if (_3574) {
      _4554 = max(0.0f, (0.3f - _3726)) * 0.23190688f;
      _4562 = ((_4554 * _3508) + _4548);
      _4563 = ((_4554 * _3509) + _4549);
      _4564 = ((_4554 * _3510) + _4550);
    } else {
      _4562 = _4548;
      _4563 = _4549;
      _4564 = _4550;
    }
    _4566 = 1.0f - (_4526 * 0.85f);
    bool __defer_4561_4928 = false;
    bool __defer_4561_4915 = false;
    bool __defer_4561_4901 = false;
    if (_3640) {
      _4570 = max(4.0f, _3700);
      _4571 = _4570 * _4570;
      _4573 = exp2(_4571 * -225.4211f);
      _4578 = exp2(_4571 * -29.807749f);
      _4586 = exp2(_4571 * -7.7149463f);
      _4592 = exp2(_4571 * -2.5444357f);
      _4594 = _4592 * 0.007f;
      _4599 = exp2(_4571 * -0.72497237f);
      _4614 = saturate(dot(float3(_3712, _3713, _3714), float3((-0.0f - _2634), (-0.0f - _2635), (-0.0f - _2636))) + 0.3f) * 0.31830987f;
      _4902 = ((_4614 * ((((((_4578 * 0.1f) + (_4573 * 0.233f)) + (_4586 * 0.118f)) + (_4592 * 0.113f)) + (_4599 * 0.358f)) + (exp2(_4571 * -0.19469568f) * 0.078f))) + _4562);
      _4903 = ((_4614 * (((((_4578 * 0.336f) + (_4573 * 0.455f)) + (_4586 * 0.198f)) + _4594) + (_4599 * 0.004f))) + _4563);
      _4904 = ((_4614 * (((_4578 * 0.344f) + (_4573 * 0.649f)) + _4594)) + _4564);
      __defer_4561_4901 = true;
    } else {
      bool __defer_4621_4882 = false;
      if (_3737) {
        _4624 = dot(float3(_3511, _3512, _3513), float3(0.212671f, 0.71516f, 0.072169f)) * _3505;
        _4627 = _4624 + (_3507 - (_4624 * _3507));
        _4634 = (pow(_3508, 1.2f));
        _4635 = (pow(_3509, 1.2f));
        _4636 = (pow(_3510, 1.2f));
        _4642 = saturate(abs(dot(float3(_3712, _3713, _3714), float3(_942, _943, _944))));  // [sem: expr_sat]
        _4651 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4642, _3521, saturate(sqrt(sqrt(_3511)))), 0.0f);
        _4654 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4642, _3521, saturate(sqrt(sqrt(_3512)))), 0.0f);
        _4657 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4642, _3521, saturate(sqrt(sqrt(_3513)))), 0.0f);
        _4666 = min(0.99f, _4651.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4667 = min(0.99f, _4654.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4668 = min(0.99f, _4657.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4669 = min(0.99f, _4651.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4670 = min(0.99f, _4654.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4671 = min(0.99f, _4657.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4672 = _4666 * _4666;
        _4673 = _4667 * _4667;
        _4674 = _4668 * _4668;
        _4675 = _4669 * _4669;
        _4676 = _4670 * _4670;
        _4677 = _4671 * _4671;
        _4678 = _4675 * _4669;
        _4679 = _4676 * _4670;
        _4680 = _4677 * _4671;
        _4681 = 1.0f - _4672;
        _4682 = 1.0f - _4673;
        _4683 = 1.0f - _4674;
        _4693 = _4681 * _4681;
        _4694 = _4682 * _4682;
        _4695 = _4683 * _4683;
        _4696 = _4693 * _4681;
        _4697 = _4694 * _4682;
        _4698 = _4695 * _4683;
        _4706 = min(max(_3521, 0.18f), 0.6f);
        _4707 = _4706 * _4706;
        _4708 = _4707 * 0.25f;
        _4709 = _4707 * 4.0f;
        _4711 = (_4667 + _4666) + _4668;
        _4712 = _4666 / _4711;
        _4713 = _4667 / _4711;
        _4714 = _4668 / _4711;
        _4715 = dot(float3(_4707, _4708, _4709), float3(_4712, _4713, _4714));
        _4716 = _4715 * _4715;
        _4720 = (asin(min(max(dot(float3(_942, _943, _944), float3(_1029, _1030, _1031)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_942, _943, _944), float3(_3712, _3713, _3714)), -1.0f), 1.0f))) * 0.5f;
        _4721 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4712, _4713, _4714));
        _4731 = _4721 * _4721;
        _4754 = (_4670 + _4669) + _4671;
        _4758 = dot(float3(_4707, _4708, _4709), float3((_4669 / _4754), (_4670 / _4754), (_4671 / _4754)));
        _4762 = sqrt((_4758 * _4758) + (_4716 * 2.0f));
        _4780 = (_4758 * 3.0f) + (_4715 * 2.0f);
        _4787 = (((_4678 + _4669) * ((_4672 * 0.7f) + 1.0f)) * _4762) / ((_4780 * _4678) + _4669);
        _4788 = (((_4679 + _4670) * ((_4673 * 0.7f) + 1.0f)) * _4762) / ((_4780 * _4679) + _4670);
        _4789 = (((_4680 + _4671) * ((_4674 * 0.7f) + 1.0f)) * _4762) / ((_4780 * _4680) + _4671);
        _4793 = _4720 - (((_4731 * (((_4672 * 4.0f) * _4675) + (_4693 * 2.0f))) * (1.0f - ((_4675 * 2.0f) / _4693))) / _4696);
        _4800 = _4720 - (((_4731 * (((_4673 * 4.0f) * _4676) + (_4694 * 2.0f))) * (1.0f - ((_4676 * 2.0f) / _4694))) / _4697);
        _4807 = _4720 - (((_4731 * (((_4674 * 4.0f) * _4677) + (_4695 * 2.0f))) * (1.0f - ((_4677 * 2.0f) / _4695))) / _4698);
        _4815 = (1.0f - _940) * 2.1f;
        _4836 = (_940 * 0.31830987f) * saturate(_3726);
        _4883 = _4634;
        _4884 = _4635;
        _4885 = _4636;
        _4886 = (((_4627 * _3715) * _4634) * ((((((_4678 * _4672) / _4696) + ((_4669 * _4672) / _4681)) * _4815) * exp2((((_4793 * _4793) * -0.5f) / ((_4787 * _4787) + _4716)) * 1.442695f)) + _4528));
        _4887 = (((_4627 * _3716) * _4635) * ((((((_4679 * _4673) / _4697) + ((_4670 * _4673) / _4682)) * _4815) * exp2((((_4800 * _4800) * -0.5f) / ((_4788 * _4788) + _4716)) * 1.442695f)) + _4529));
        _4888 = (((_4627 * _3717) * _4636) * ((((((_4680 * _4674) / _4698) + ((_4671 * _4674) / _4683)) * _4815) * exp2((((_4807 * _4807) * -0.5f) / ((_4789 * _4789) + _4716)) * 1.442695f)) + _4530));
        _4889 = (_4836 * _4634);
        _4890 = (_4836 * _4635);
        _4891 = (_4836 * _4636);
        __defer_4621_4882 = true;
      } else {
        if (_3694) {
          if (_3567 == 97) {
            _4929 = ((_4531 * _3715) * _3508);
            _4930 = ((_4532 * _3716) * _3509);
            _4931 = ((_4533 * _3717) * _3510);
            _4932 = (_4562 * _3715);
            _4933 = (_4563 * _3716);
            _4934 = (_4564 * _3717);
            _4935 = _4528;
            _4936 = _4529;
            _4937 = _4530;
            _4938 = _3508;
            _4939 = _3509;
            _4940 = _3510;
            __defer_4561_4928 = true;
          } else {
            if ((uint)((int)(_3567) + (int)(-105)) < (uint)2) {
              _4883 = _3508;
              _4884 = _3509;
              _4885 = _3510;
              _4886 = _4528;
              _4887 = _4529;
              _4888 = _4530;
              _4889 = _4562;
              _4890 = _4563;
              _4891 = _4564;
              __defer_4621_4882 = true;
            } else {
              if (!(_3700 >= 999.9f)) {
                _4867 = ((max(0.002f, _3700) * 0.4f) / ((_3566 * 100.0f) + 0.1f));
              } else {
                _4867 = 1000.0f;
              }
              _4868 = _4867 * _4867;
              _4878 = (((_3566 * 0.25f) * (0.022082746f / (_4566 * _4566))) * max(0.0f, (0.3f - _3726))) * ((exp2(_4868 * -0.48089835f) * 3.0f) + exp2(_4868 * -1.442695f));
              _4902 = (_4878 + _4562);
              _4903 = (_4878 + _4563);
              _4904 = (_4878 + _4564);
              __defer_4561_4901 = true;
            }
          }
        } else {
          _4902 = _4562;
          _4903 = _4563;
          _4904 = _4564;
          __defer_4561_4901 = true;
        }
      }
      if (__defer_4621_4882) {
        _4916 = ((_4531 * _3715) * _4883);
        _4917 = ((_4532 * _3716) * _4884);
        _4918 = ((_4533 * _3717) * _4885);
        _4919 = (_4889 * _3715);
        _4920 = (_4890 * _3716);
        _4921 = (_4891 * _3717);
        _4922 = _4886;
        _4923 = _4887;
        _4924 = _4888;
        _4925 = _4883;
        _4926 = _4884;
        _4927 = _4885;
        __defer_4561_4915 = true;
      }
    }
    if (__defer_4561_4901) {
      _4905 = _4902 * _3715;
      _4906 = _4903 * _3716;
      _4907 = _4904 * _3717;
      _4909 = (_4531 * _3715) * _3508;
      _4911 = (_4532 * _3716) * _3509;
      _4913 = (_4533 * _3717) * _3510;
      bool __branch_chain_4901;
      if (_3567 == 97) {
        _4929 = _4909;
        _4930 = _4911;
        _4931 = _4913;
        _4932 = _4905;
        _4933 = _4906;
        _4934 = _4907;
        _4935 = _4528;
        _4936 = _4529;
        _4937 = _4530;
        _4938 = _3508;
        _4939 = _3509;
        _4940 = _3510;
        __branch_chain_4901 = true;
      } else {
        _4916 = _4909;
        _4917 = _4911;
        _4918 = _4913;
        _4919 = _4905;
        _4920 = _4906;
        _4921 = _4907;
        _4922 = _4528;
        _4923 = _4529;
        _4924 = _4530;
        _4925 = _3508;
        _4926 = _3509;
        _4927 = _3510;
        if (_3677) {
          _4929 = _4916;
          _4930 = _4917;
          _4931 = _4918;
          _4932 = _4919;
          _4933 = _4920;
          _4934 = _4921;
          _4935 = _4922;
          _4936 = _4923;
          _4937 = _4924;
          _4938 = _4925;
          _4939 = _4926;
          _4940 = _4927;
          __branch_chain_4901 = true;
        } else {
          _5070 = _4919;
          _5071 = _4920;
          _5072 = _4921;
          _5073 = _4922;
          _5074 = _4923;
          _5075 = _4924;
          _5076 = _4916;
          _5077 = _4917;
          _5078 = _4918;
          __branch_chain_4901 = false;
        }
      }
      if (__branch_chain_4901) {
        __defer_4561_4928 = true;
      }
    }
    if (__defer_4561_4915) {
      if (_3677) {
        _4929 = _4916;
        _4930 = _4917;
        _4931 = _4918;
        _4932 = _4919;
        _4933 = _4920;
        _4934 = _4921;
        _4935 = _4922;
        _4936 = _4923;
        _4937 = _4924;
        _4938 = _4925;
        _4939 = _4926;
        _4940 = _4927;
        __defer_4561_4928 = true;
      } else {
        _5070 = _4919;
        _5071 = _4920;
        _5072 = _4921;
        _5073 = _4922;
        _5074 = _4923;
        _5075 = _4924;
        _5076 = _4916;
        _5077 = _4917;
        _5078 = _4918;
      }
    }
    if (__defer_4561_4928) {
      if (and((_124 < 1000.0f), (_3142 == 0.0h))) {
        if (!(abs(_2635) > 0.99f)) {
          _4948 = -0.0f - _2636;
          _4950 = rsqrt(dot(float3(_4948, 0.0f, _2634), float3(_4948, 0.0f, _2634)));  // [sem: invLength]
          _4954 = (_4950 * _4948);
          _4955 = (_4950 * _2634);
        } else {
          _4954 = 1.0f;
          _4955 = 0.0f;
        }
        _4957 = -0.0f - (_2635 * _4955);
        _4960 = (_4955 * _2634) - (_4954 * _2636);
        _4961 = _4954 * _2635;
        _4963 = rsqrt(dot(float3(_4957, _4960, _4961), float3(_4957, _4960, _4961)));  // [sem: invLength]
        _4971 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4954, 0.0f, _4955), float3(_3293, _3294, _3296)), dot(float3((_4963 * _4957), (_4960 * _4963), (_4963 * _4961)), float3(_3293, _3294, _3296))), 0.0f);
        _4975 = _4971.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4976 = _4971.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4977 = _4971.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4979 = rsqrt(dot(float3(_4975, _4976, _4977), float3(_4975, _4976, _4977)));  // [sem: invLength]
        _4983 = (_4975 * _4979) + _3602;
        _4984 = (_4976 * _4979) + _3603;
        _4985 = (_4977 * _4979) + _3604;
        _4987 = rsqrt(dot(float3(_4983, _4984, _4985), float3(_4983, _4984, _4985)));  // [sem: invLength]
        _4988 = _4983 * _4987;
        _4989 = _4984 * _4987;
        _4990 = _4985 * _4987;
        _5002 = abs(((_105 * 2.0f) * _3583) + -1.0f);
        _5003 = abs(1.0f - ((_106 * 2.0f) * _3584));
        _5006 = saturate(_5002 * _5002);  // [sem: expr_sat]
        _5007 = saturate(_5003 * _5003);  // [sem: expr_sat]
        _5021 = dot(float3((-0.0f - _4988), (-0.0f - _4989), (-0.0f - _4990)), float3(_3712, _3713, _3714));
        _5023 = saturate(dot(float3(_4988, _4989, _4990), float3(_1029, _1030, _1031)));  // [sem: expr_sat]
        _5025 = saturate(1.0f - _4526);  // [sem: expr_sat]
        _5026 = _5025 * _5025;
        _5028 = (_5026 * _5026) * _5025;
        _5044 = 1.0f - ((_4527 * _4527) * 0.9999f);
        _5051 = (max((((3.1830987e-05f / (_5044 * _5044)) * (0.5f / ((((_5023 * 0.9999f) + 0.0001f) * _5021) + (_5023 * ((_5021 * 0.9999f) + 0.0001f))))) * (lerp(_5028, 1.0f, 0.08f))), 0.0f) * saturate(_5021)) + (exp2(log2(saturate(dot(float3(_1029, _1030, _1031), float3(_4988, _4989, _4990)))) * 1024.0f) * 50.0f);
        _5056 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5007 * _5007) * (3.0f - (_5007 * 2.0f)))) * (1.0f - ((_5006 * _5006) * (3.0f - (_5006 * 2.0f)))));
        _5070 = _4932;
        _5071 = _4933;
        _5072 = _4934;
        _5073 = _4935;
        _5074 = _4936;
        _5075 = _4937;
        _5076 = ((((_5056 * _3715) * _4938) * _5051) + _4929);
        _5077 = ((((_5056 * _3716) * _4939) * _5051) + _4930);
        _5078 = ((((_5056 * _3717) * _4940) * _5051) + _4931);
      } else {
        _5070 = _4932;
        _5071 = _4933;
        _5072 = _4934;
        _5073 = _4935;
        _5074 = _4936;
        _5075 = _4937;
        _5076 = _4929;
        _5077 = _4930;
        _5078 = _4931;
      }
    }
    _5085 = _5070 + _3143;
    _5086 = _5071 + _3144;
    _5087 = _5072 + _3145;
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
          float3(_1029, _1030, _1031),
          float3(_3712, _3713, _3714),
          float3(float(select(_983, _207, _3185)), float(select(_983, _208, _3186)), float(select(_983, _209, _3187))),
          _3726,
          float3(_3508, _3509, _3510),
          float3(_3715, _3716, _3717));
      _5085 += _rndx_ft.x;
      _5086 += _rndx_ft.y;
      _5087 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5089 = _frameNumber.x;
    _5090 = (uint)((uint)(_5089)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5090)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5090)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5085)), (half)(half(_5086)), (half)(half(_5087)), 1.0f);
    }
    _5105 = ((uint)(_3567 & 24) > (uint)23);
    if (_3643) {
      _5122 = saturate(exp2((_3638 * _3638) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5112 = _cavityParams.z;
      _5122 = select((_5112 > 0.0f), select(_189, 0.0f, _1023), 1.0f);  // [sem: expr_sat]
    }
    _5124 = _cavityParams.x;
    _5144 = _lightingParams.x;
    _5146 = _sunDirection.y;
    bool __branch_chain_5121;
    if (_5146 > 0.0f) {
      __branch_chain_5121 = true;
    } else {
      _5150 = _moonDirection.y;
      if (_5146 > _5150) {
        __branch_chain_5121 = true;
      } else {
        __branch_chain_5121 = false;
      }
    }
    if (__branch_chain_5121) {
      _5153 = _sunDirection.x;
      _5154 = _sunDirection.z;
      _5159 = _5153;
      _5160 = _5146;
      _5161 = _5154;
    } else {
      _5156 = _moonDirection.x;
      _5157 = _moonDirection.z;
      _5159 = _5156;
      _5160 = _5150;
      _5161 = _5157;
    }
    if (and((_451 > 0.0f), (_3567 == 55))) {
      _5167 = saturate(dot(float3(_3550, _3551, _3552), float3(_1029, _1030, _1031)));  // [sem: expr_sat]
      _5170 = 1.0f - saturate(dot(float3(_2634, _2635, _2636), float3(_1029, _1030, _1031)));
      _5171 = _5170 * _5170;
      _5175 = (1.0f - ((_5171 * _5171) * _5170)) * 0.96f;
      _5182 = sqrt(((_5167 * _5167) * 0.354308f) + 0.645692f) * ((_452 * 0.9071999f) + 0.898f);
      _5183 = _5182 * 2.2256844f;
      _5184 = _5182 * 1.9968051f;
      _5185 = _5182 * 1.805706f;
      _5186 = _5182 * 1.6498927f;
      _5203 = 8.570963f / _5182;
      _5204 = _5203 * 0.4493f;
      _5205 = _5203 * 0.5008f;
      _5206 = _5203 * 0.5538f;
      _5207 = _5203 * 0.6061f;
      _5208 = _5204 * abs(_5183 - floor(_5183 + 0.5f));
      _5209 = _5205 * abs(_5184 - floor(_5184 + 0.5f));
      _5210 = _5206 * abs(_5185 - floor(_5185 + 0.5f));
      _5211 = _5207 * abs(_5186 - floor(_5186 + 0.5f));
      _5212 = _5204 - _5208;
      _5213 = _5205 - _5209;
      _5214 = _5206 - _5210;
      _5215 = _5207 - _5211;
      _5240 = exp2((_5212 * _5212) * -1.442695f) + exp2((_5208 * _5208) * -1.442695f);
      _5241 = exp2((_5213 * _5213) * -1.442695f) + exp2((_5209 * _5209) * -1.442695f);
      _5242 = exp2((_5214 * _5214) * -1.442695f) + exp2((_5210 * _5210) * -1.442695f);
      _5243 = exp2((_5215 * _5215) * -1.442695f) + exp2((_5211 * _5211) * -1.442695f);
      _5256 = _5175 * _451;
      _5257 = saturate((dot(float4(_5240, _5241, _5242, _5243), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5256;
      _5258 = saturate((dot(float4(_5240, _5241, _5242, _5243), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5256;
      _5259 = saturate((dot(float4(_5240, _5241, _5242, _5243), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5256;
      _5260 = _5159 - _425;
      _5261 = _5160 - _426;
      _5262 = _5161 - _427;
      _5264 = rsqrt(dot(float3(_5260, _5261, _5262), float3(_5260, _5261, _5262)));  // [sem: invLength]
      _5269 = saturate(dot(float3(_3550, _3551, _3552), float3((_5264 * _5260), (_5264 * _5261), (_5264 * _5262))));  // [sem: expr_sat]
      _5271 = saturate(dot(float3(_3550, _3551, _3552), float3(_5159, _5160, _5161)));  // [sem: expr_sat]
      _5274 = 1.0f - ((_5269 * _5269) * 0.9919f);
      _5277 = (_5167 * 2.0f) * _5271;
      _5288 = 1.0f - saturate(dot(float3(_2634, _2635, _2636), float3(_5159, _5160, _5161)));
      _5289 = _5288 * _5288;
      _5295 = ((_5144 * 0.96f) * (((0.0012891551f / max(((((_5271 + _5167) - _5277) * 0.09f) + _5277), 1e-05f)) * _5271) / (_5274 * _5274))) * (1.0f - ((_5289 * _5289) * _5288));
      _5306 = saturate(0.9875406f - ((1.0f - _5167) * 0.00161676f)) * _5175;
      _5326 = ((1.0f - _5257) * _5085);
      _5327 = ((1.0f - _5258) * _5086);
      _5328 = ((1.0f - _5259) * _5087);
      _5329 = (((((_3499 * _3508) * _5295) + (_5306 * (max(_2860, 0.0f) / max(((_2851 * _1871) + _2852), 0.001f)))) * _5257) + _2860);
      _5330 = (((((_3500 * _3509) * _5295) + (_5306 * (max(_2862, 0.0f) / max(((_2851 * _1872) + _2852), 0.001f)))) * _5258) + _2862);
      _5331 = (((((_3501 * _3510) * _5295) + (_5306 * (max(_2864, 0.0f) / max(((_2851 * _1873) + _2852), 0.001f)))) * _5259) + _2864);
    } else {
      _5326 = _5085;
      _5327 = _5086;
      _5328 = _5087;
      _5329 = _2860;
      _5330 = _2862;
      _5331 = _2864;
    }
    _5333 = _underwaterLightExtinction;
    if (!(_5333 == 0.0f)) {
      _5337 = _atmosphereSeaBaseline;
      _5339 = _viewPos.y;
      _5340 = _underwaterExtinctionStartDepth;
      _5343 = _underwaterExtinctionEndDepth;
      _5348 = saturate(((_5337 - _5340) - _5339) / (_5343 - _5340));  // [sem: expr_sat]
    } else {
      _5348 = 0.0f;  // [sem: expr_sat]
    }
    _5350 = _underwatertExtinctionScale.x;
    _5355 = _exposure0.x;
    _5357 = _inverseExposureBoostMax;
    _5361 = exp2(((-0.0f - ((_5333 * _5348) * _5350)) / min(_5357, max(1.0f, _5355))) * 1.442695f);
    if (and((_187 == 2), (_3567 != 55))) {
      _5378 = (_3567 == 64);
      _5379 = select(_5378, 0.15f, 0.07f);
      _5381 = _3550 - _2634;
      _5382 = _3551 - _2635;
      _5383 = _3552 - _2636;
      _5392 = _981 + -0.5f;
      _5393 = _5392 * 0.4f;
      _5403 = ((_5393 + 0.2f) + (saturate(float(_280) * 10.0f) * 0.8f)) * select(_5378, 0.51f, 0.34f);
      _5406 = (((((_5393 + 0.1f) + (saturate(sqrt(((_5382 * _5382) + (_5381 * _5381)) + (_5383 * _5383)) * 3.3333333f) * 0.9f)) * 0.2f) - _5403) * _3522) + _5403;
      _5412 = saturate(_5392 * 2.5000002f);  // [sem: expr_sat]
      _5422 = (saturate(_5406 * 33.333336f) * (lerp(_5379, 0.7f, _3522))) * (1.0f - (((_5412 * _5412) * (1.0f - _3522)) * (3.0f - (_5412 * 2.0f))));
      if (!(_5422 <= 0.0f)) {
        _5428 = _3522 * (_3511 + -0.04f);
        _5429 = _3522 * (_3512 + -0.04f);
        _5430 = _3522 * (_3513 + -0.04f);
        _5437 = _2178 * _2178;
        _5439 = (_5437 * _5437) * _2178;
        _5443 = (_5428 + 0.04f) + ((0.96f - _5428) * _5439);
        _5444 = (_5429 + 0.04f) + ((0.96f - _5429) * _5439);
        _5445 = (_5430 + 0.04f) + ((0.96f - _5430) * _5439);
        _5449 = 1.0f / max(_5443, 0.0001f);
        _5450 = 1.0f / max(_5444, 0.0001f);
        _5451 = 1.0f / max(_5445, 0.0001f);
        _5452 = _5439 * 1.0054687f;
        _5454 = 1.0054687f - _5452;
        _5455 = _5454 * _5454;
        _5460 = 0.17f - (_3522 * 0.17f);
        _5461 = _5460 + (_3522 * _3511);
        _5462 = _5460 + (_3522 * _3512);
        _5463 = _5460 + (_3522 * _3513);
        _5464 = sqrt(_5461);
        _5465 = sqrt(_5462);
        _5466 = sqrt(_5463);
        _5467 = dot(float3(1.0f, _2178, _3522), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _5468 = dot(float3(1.0f, _2178, _3522), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _5469 = dot(float3(1.0f, _2178, _3522), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _5470 = dot(float3(1.0f, _2178, _3522), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _5502 = (dot(float3(1.0f, _2178, _3522), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _5455) - (_5468 * 0.5f);
        _5503 = (dot(float3(1.0f, _2178, _3522), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _5455) - (_5469 * 0.5f);
        _5504 = (dot(float3(1.0f, _2178, _3522), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _5455) - (_5470 * 0.5f);
        _5505 = (_5452 + -0.0054686805f) + ((dot(float3(1.0f, _2178, _3522), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _5455) - (_5467 * 0.5f));
        _5524 = dot(float3(1.0f, _2178, _3522), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _5525 = dot(float3(1.0f, _2178, _3522), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _5526 = dot(float3(1.0f, _2178, _3522), float3(-4.546882f, 0.117584586f, 7.106242f));
        _5527 = dot(float3(1.0f, _2178, _3522), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _5548 = 1.0f / ((_3522 * 0.026411017f) + 0.001f);
        _5549 = _5548 * -0.5f;
        _5554 = (_5548 * 0.01772913f) + 0.5f;
        _5563 = dot(float3(_3522, _2178, (_3522 * _2178)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _5565 = -0.13003345f - (_3522 * 0.6489883f);
        _5570 = sqrt(((_1037 * _1037) * 0.46277f) + 0.53723f) * _5406;
        _5577 = cos(dot(float3(_5570, _5461, saturate((_5549 * _5461) + _5554)), float3(30.282892f, _5565, 2.3884685f)) + _5563);
        _5578 = cos(dot(float3(_5570, _5462, saturate((_5549 * _5462) + _5554)), float3(34.52816f, _5565, 2.3884685f)) + _5563);
        _5579 = cos(dot(float3(_5570, _5463, saturate((_5549 * _5463) + _5554)), float3(41.511383f, _5565, 2.3884685f)) + _5563);
        _5592 = max((((((((_5504 * _5464) + _5503) * _5464) + _5502) * _5464) + _5505) + ((((((((_5527 * _5464) + _5526) * _5464) + _5525) * _5464) + _5524) + (_5577 * ((((((_5470 * _5464) + _5469) * _5464) + _5468) * _5464) + _5467))) * _5577)), 0.0f);
        _5593 = max((((((((_5504 * _5465) + _5503) * _5465) + _5502) * _5465) + _5505) + ((((((((_5527 * _5465) + _5526) * _5465) + _5525) * _5465) + _5524) + (_5578 * ((((((_5470 * _5465) + _5469) * _5465) + _5468) * _5465) + _5467))) * _5578)), 0.0f);
        _5594 = max((((((((_5504 * _5466) + _5503) * _5466) + _5502) * _5466) + _5505) + ((((((((_5527 * _5466) + _5526) * _5466) + _5525) * _5466) + _5524) + (_5579 * ((((((_5470 * _5466) + _5469) * _5466) + _5468) * _5466) + _5467))) * _5579)), 0.0f);
        _5598 = dot(float3(_5443, _5444, _5445), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_5592, _5593, _5594), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _5602 = ((min(_5598, 1.0f) - _5598) * _3522) + _5598;
        _5618 = max((((((_5592 * _5449) * _5602) + -1.0f) * _5422) + 1.0f), 0.0f);
        _5619 = max((((((_5593 * _5450) * _5602) + -1.0f) * _5422) + 1.0f), 0.0f);
        _5620 = max((((((_5594 * _5451) * _5602) + -1.0f) * _5422) + 1.0f), 0.0f);
        _5621 = _5618 * _5443;
        _5623 = _5620 * _5445;
        _5628 = max((min(_5618, _5620) - _5619), 0.0f) + _5619;
        _5630 = dot(float3(_5621, (_5628 * _5444), _5623), float3(0.2126f, 0.7152f, 0.0722f));
        _5633 = select((_5630 > 0.0001f), (dot(float3(_5621, (_5619 * _5444), _5623), float3(0.2126f, 0.7152f, 0.0722f)) / _5630), 1.0f);
        _5641 = min((_5633 * _5618), _5449);
        _5642 = min((_5633 * _5628), _5450);
        _5643 = min((_5633 * _5620), _5451);
      } else {
        _5641 = 1.0f;
        _5642 = 1.0f;
        _5643 = 1.0f;
      }
    } else {
      _5641 = 1.0f;
      _5642 = 1.0f;
      _5643 = 1.0f;
    }
    _5644 = select(_3640, 1.0f, (select((_5124 == 0.0f), 1.0f, _5122) * select(and(_188, _5105), (1.0f - _1023), 1.0f)));
    _5651 = min(60000.0f, (((_5329 - min(0.0f, (-0.0f - (_5076 * _5361)))) * _5644) * _5641));
    _5652 = min(60000.0f, (((_5330 - min(0.0f, (-0.0f - (_5077 * _5361)))) * _5644) * _5642));
    _5653 = min(60000.0f, (((_5331 - min(0.0f, (-0.0f - (_5078 * _5361)))) * _5644) * _5643));
    _5655 = _renderParams.x;
    _5656 = 1.0f - _5655;
    _5663 = half((_5655 * _3511) + _5656);
    _5664 = half((_5655 * _3512) + _5656);
    _5665 = half((_5655 * _3513) + _5656);
    _5666 = _3567 & -5;
    if (!or(((uint)((int)(_3567) + (int)(-53)) < (uint)2), (_5666 == 33))) {
      if (_5666 == 51) {
        _5682 = _3142;
        _5683 = saturate(((float(_5663) + float(_5664)) + float(_5665)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5682 = _3142;
        _5683 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5682 = 0.0h;
      _5683 = 1.0f;  // [sem: expr_sat]
    }
    _5684 = float(_5682);
    _5685 = float(_5663);
    _5686 = float(_5664);
    _5687 = float(_5665);
    _5693 = (0.7f / min(max(max(max(_5685, _5686), _5687), 0.01f), 0.7f)) * _5683;
    _5700 = ((_5693 * _5685) + -0.04f) * _5684;
    _5701 = ((_5693 * _5686) + -0.04f) * _5684;
    _5702 = ((_5693 * _5687) + -0.04f) * _5684;
    _5703 = _5700 + 0.04f;
    _5704 = _5701 + 0.04f;
    _5705 = _5702 + 0.04f;
    if (or(_3669, or(_3736, or(_3735, or((_3567 == 33), (_3567 == 53)))))) {
      _5717 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1037), (1.0f - _981)), 0.0f);
      _5721 = _5717.x;
      _5722 = _5717.y;
    } else {
      _5721 = _2851;
      _5722 = _2852;
    }
    _5726 = (_5721 * _5703) + _5722;
    _5727 = (_5721 * _5704) + _5722;
    _5728 = (_5721 * _5705) + _5722;
    _5730 = (1.0f - _5721) - _5722;
    _5737 = ((0.96f - _5700) * 0.04761905f) + _5703;
    _5738 = ((0.96f - _5701) * 0.04761905f) + _5704;
    _5739 = ((0.96f - _5702) * 0.04761905f) + _5705;
    _5756 = saturate(1.0f - _3137);  // [sem: expr_sat]
    _5757 = (((_5726 * _5737) / (1.0f - (_5730 * _5737))) * _5730) * _5756;
    _5758 = (((_5727 * _5738) / (1.0f - (_5730 * _5738))) * _5730) * _5756;
    _5759 = (((_5728 * _5739) / (1.0f - (_5730 * _5739))) * _5730) * _5756;
    _5770 = float(1.0h - _5682);
    _5780 = half(((_5770 * _5685) * saturate((1.0f - _5726) - _5757)) + _5757);
    _5781 = half(((_5770 * _5686) * saturate((1.0f - _5727) - _5758)) + _5758);
    _5782 = half(((_5770 * _5687) * saturate((1.0f - _5728) - _5759)) + _5759);
    _5783 = (_3567 == 65);
    if (_5783) {
      _5791 = _exposure2.x;
      _5792 = max(1e-06f, _5791);
      _5800 = (exp2(log2(saturate(dot(float3(_3550, _3551, _3552), float3(_1029, _1030, _1031)))) * 16.0f) * 50.265484f) / (((_5792 * _5792) * 1e+06f) + 1.0f);
      _5817 = (((((float(_5780) * _5326) * _5800) - _5326) * _987) + _5326);
      _5818 = (((((float(_5781) * _5327) * _5800) - _5327) * _987) + _5327);
      _5819 = (((((float(_5782) * _5328) * _5800) - _5328) * _987) + _5328);
    } else {
      _5817 = _5326;
      _5818 = _5327;
      _5819 = _5328;
    }
    _5824 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x) * 0.31830987f;
    _5832 = _renderParams2.x;
    if (and(_3640, (_5832 == 0.0f))) {
      _5846 = true;
      _5847 = (half)(exp2((half)((half)(log2(_5780)) * 0.5h)));
      _5848 = (half)(exp2((half)((half)(log2(_5781)) * 0.5h)));
      _5849 = (half)(exp2((half)((half)(log2(_5782)) * 0.5h)));
    } else {
      _5846 = false;
      _5847 = _5780;
      _5848 = _5781;
      _5849 = _5782;
    }
    _5850 = float(_5847);
    _5851 = float(_5848);
    _5852 = float(_5849);
    _5856 = (min(65535.0f, _5073) + _3146) + (_5850 * ((_5824 * _3499) + _5817));
    _5857 = (min(65535.0f, _5074) + _3147) + (_5851 * ((_5824 * _3500) + _5818));
    _5858 = (min(65535.0f, _5075) + _3148) + (_5852 * ((_5824 * _3501) + _5819));
    _5887 = exp2((saturate(_453) * 20.0f) + -8.0f) + -0.00390625f;
    _5888 = _5887 * select((_450 < 0.04045f), (_450 * 0.07739938f), exp2(log2((_450 + 0.055f) * 0.94786733f) * 2.4f));
    _5889 = _5887 * select((_451 < 0.04045f), (_451 * 0.07739938f), exp2(log2((_451 + 0.055f) * 0.94786733f) * 2.4f));
    _5890 = _5887 * select((_452 < 0.04045f), (_452 * 0.07739938f), exp2(log2((_452 + 0.055f) * 0.94786733f) * 2.4f));
    _5903 = ((_5888 * 0.61312f) + (_5889 * 0.33951f)) + (_5890 * 0.04737f);
    _5904 = ((_5888 * 0.0702f) + (_5889 * 0.91636f)) + (_5890 * 0.01345f);
    _5905 = ((_5888 * 0.02062f) + (_5889 * 0.10958f)) + (_5890 * 0.8698f);
    if (_376) {
      _5911 = (_5903 + _5856);
      _5912 = (_5904 + _5857);
      _5913 = (_5905 + _5858);
    } else {
      _5911 = _5856;
      _5912 = _5857;
      _5913 = _5858;
    }
    _5923 = (_5911 * select(_5846, _5850, 1.0f)) + (_5684 * _5651);
    _5924 = (_5912 * select(_5846, _5851, 1.0f)) + (_5684 * _5652);
    _5925 = (_5913 * select(_5846, _5852, 1.0f)) + (_5684 * _5653);
    if (!_145) {
      _5927 = QuadReadLaneAt(_5923, 0);
      _5928 = QuadReadLaneAt(_5924, 0);
      _5929 = QuadReadLaneAt(_5925, 0);
      _5930 = QuadReadLaneAt(_5923, 1);
      _5931 = QuadReadLaneAt(_5924, 1);
      _5932 = QuadReadLaneAt(_5925, 1);
      _5936 = QuadReadLaneAt(_5923, 2);
      _5937 = QuadReadLaneAt(_5924, 2);
      _5938 = QuadReadLaneAt(_5925, 2);
      _5942 = QuadReadLaneAt(_5923, 3);
      _5943 = QuadReadLaneAt(_5924, 3);
      _5944 = QuadReadLaneAt(_5925, 3);
      _5952 = ((((_5930 + _5927) + _5936) + _5942) * 0.25f);
      _5953 = ((((_5931 + _5928) + _5937) + _5943) * 0.25f);
      _5954 = ((((_5932 + _5929) + _5938) + _5944) * 0.25f);
    } else {
      _5952 = _5923;
      _5953 = _5924;
      _5954 = _5925;
    }
    _5957 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_5957) {
      _5959 = dot(float3(_5952, _5953, _5954), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _5952), min(60000.0f, _5953), min(60000.0f, _5954), min(60000.0f, select((_1628 != 0), (-0.0f - _5959), _5959)));
    }
    if (!_145) {
      _5972 = QuadReadLaneAt(_5651, 0);
      _5973 = QuadReadLaneAt(_5652, 0);
      _5974 = QuadReadLaneAt(_5653, 0);
      _5975 = QuadReadLaneAt(_5651, 1);
      _5976 = QuadReadLaneAt(_5652, 1);
      _5977 = QuadReadLaneAt(_5653, 1);
      _5981 = QuadReadLaneAt(_5651, 2);
      _5982 = QuadReadLaneAt(_5652, 2);
      _5983 = QuadReadLaneAt(_5653, 2);
      _5987 = QuadReadLaneAt(_5651, 3);
      _5988 = QuadReadLaneAt(_5652, 3);
      _5989 = QuadReadLaneAt(_5653, 3);
      _5997 = ((((_5975 + _5972) + _5981) + _5987) * 0.25f);
      _5998 = ((((_5976 + _5973) + _5982) + _5988) * 0.25f);
      _5999 = ((((_5977 + _5974) + _5983) + _5989) * 0.25f);
    } else {
      _5997 = _5651;
      _5998 = _5652;
      _5999 = _5653;
    }
    _6014 = _isPhotosensitiveMode_isAllolwBlood;
    _6019 = _exposure0.y;
    _6022 = (min(_6019, 20.0f) * 0.01f) * select(((_6014 & 2) != 0), 0.02f, 1.0f);
    _6029 = max(min(60000.0f, (_6022 * (pow(_5997, 1.25f)))), 1e-05f);
    _6030 = max(min(60000.0f, (_6022 * (pow(_5998, 1.25f)))), 1e-05f);
    _6031 = max(min(60000.0f, (_6022 * (pow(_5999, 1.25f)))), 1e-05f);
    _6037 = (max(max(_6029, _6030), _6031) + min(min(_6029, _6030), _6031)) * 0.5f;
    _6041 = min(_6037, 100.0f);
    _6042 = _6041 * (_6029 / _6037);
    _6043 = _6041 * (_6030 / _6037);
    _6044 = _6041 * (_6031 / _6037);
    _6045 = (float)((int)(_102));
    _6046 = (float)((int)(_104));
    _6050 = _bufferSizeAndInvSize.z;
    _6051 = _bufferSizeAndInvSize.w;
    _6053 = _glareSourceSpecularSize.x;
    _6054 = _glareSourceSpecularSize.y;
    _6055 = (float)((uint)((uint)(_6053)));
    _6056 = (float)((uint)((uint)(_6054)));
    _6057 = _6055 * _6050;
    _6059 = _6056 * _6051;
    _6063 = (int)(floor(_6057 * (_6045 + 1.0f)));
    _6064 = (int)(floor(_6059 * (_6046 + 1.0f)));
    if (_5957) {
      [branch]
      if (and((_6064 != ((int)(floor(_6059 * (_6046 + -1.0f))))), (_6063 != ((int)(floor(_6057 * (_6045 + -1.0f))))))) {
        _6084 = ((((float)((int)(_6063))) + 0.5f) / _6055) + _1115;
        _6085 = ((((float)((int)(_6064))) + 0.5f) / _6056) - _1116;
        _6087 = _glareSourceSpecularHistoryWeight;
        _6097 = select(or(or((_6084 < 0.0f), (_6084 > 1.0f)), or((_6085 < 0.0f), (_6085 > 1.0f))), 1.0f, saturate(max(_6087, max(_1827, saturate(1.0f - (saturate(_1662) * 2.0f))))));
        [branch]
        if (_6097 < 1.0f) {
          _6102 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6084, _6085), 0.0f);
          _6109 = min(0.0f, (-0.0f - _6102.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6110 = min(0.0f, (-0.0f - _6102.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6111 = min(0.0f, (-0.0f - _6102.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6122 = (((_6109 + _6042) * _6097) - _6109);
          _6123 = (((_6110 + _6043) * _6097) - _6110);
          _6124 = (((_6111 + _6044) * _6097) - _6111);
        } else {
          _6122 = _6042;
          _6123 = _6043;
          _6124 = _6044;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6063, _6064)] = float3(_6122, _6123, _6124);
      }
    }
    if (_5105) {
      _6136 = and((_5682 == 0.0h), and(and((_5847 < 0.010002136h), (_5848 < 0.010002136h)), (_5849 < 0.010002136h)));
    } else {
      _6136 = false;
    }
    _6137 = (_3567 == 96);
    if (or(or(_5105, or(_3674, or(_6137, _3640))), and((_124 <= 10.0f), _3669))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5651)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5652)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5653)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2604)))))));
      _6163 = _enableSpecularBlur;
      bool __defer_6144_6169 = false;
      if (or(_3640, (_6163 != 0))) {
        if (!_5783) {
          __defer_6144_6169 = true;
        } else {
          _6178 = _5911;
          _6179 = _5912;
          _6180 = _5913;
        }
      } else {
        if (or(_6137, _3674)) {
          __defer_6144_6169 = true;
        } else {
          _6178 = _5911;
          _6179 = _5912;
          _6180 = _5913;
        }
      }
      if (__defer_6144_6169) {
        _6178 = (_5911 + _5651);
        _6179 = (_5912 + _5652);
        _6180 = (_5913 + _5653);
      }
    } else {
      _6178 = (_5911 + _5651);
      _6179 = (_5912 + _5652);
      _6180 = (_5913 + _5653);
    }
    if (and(_376, ((uint)((int)(_3567) + (int)(-51)) > (uint)16))) {
      _6185 = dot(float3(_5903, _5904, _5905), float3(0.212671f, 0.71516f, 0.072169f));
      _6189 = max((max(_6185, 1.0f) / max(_6185, 0.1f)), 0.0f);
      _6200 = ((_6178 - _5903) + (_6189 * _5903));
      _6201 = ((_6179 - _5904) + (_6189 * _5904));
      _6202 = ((_6180 - _5905) + (_6189 * _5905));
    } else {
      _6200 = _6178;
      _6201 = _6179;
      _6202 = _6180;
    }
    _6203 = min(60000.0f, _6200);
    _6204 = min(60000.0f, _6201);
    _6205 = min(60000.0f, _6202);
    if (!_129) {
      [branch]
      if (_6136) {
        _6210 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6211 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6212 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6217 = (_6210 + _6203);
        _6218 = (_6211 + _6204);
        _6219 = (_6212 + _6205);
      } else {
        _6217 = _6203;
        _6218 = _6204;
        _6219 = _6205;
      }
      _6221 = _renderParams.y;
      if (!(_6221 == 0.0f)) {
        _6225 = _exposure3.w;
        _6228 = dot(float3(_6217, _6218, _6219), float3(0.212671f, 0.71516f, 0.072169f));
        _6229 = min((max(0.01f, _6225) * 4096.0f), _6228);
        _6233 = max(1e-09f, _6228);
        _6238 = ((_6229 * _6217) / _6233);
        _6239 = ((_6229 * _6218) / _6233);
        _6240 = ((_6229 * _6219) / _6233);
      } else {
        _6238 = _6217;
        _6239 = _6218;
        _6240 = _6219;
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
        float _rndx_ao = lerp(1.0f, float(_959.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6238 *= _rndx_ao;
        _6239 *= _rndx_ao;
        _6240 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6238, _6239, _6240, 1.0f);
    }
  }
}
