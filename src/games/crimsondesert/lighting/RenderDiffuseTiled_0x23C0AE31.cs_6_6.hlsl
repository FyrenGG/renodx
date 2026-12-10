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

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t94, space36);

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
  int _74;
  int _75;
  int4 _83;
  int _84;
  int _85;
  int _86;
  int _87;
  int _93;
  int _97;
  uint _103;
  uint _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _111;
  float _112;
  float _113;
  float _114;
  float _116;
  uint2 _119;
  int _121;
  float _123;
  float _124;
  float _125;
  bool _130;
  float _131;
  float _132;
  bool _133;
  float _134;
  bool _135;
  float _136;
  bool _137;
  float _138;
  bool _139;
  half _281;
  half _282;
  half _283;
  half _284;
  half _285;
  half _323;
  half _324;
  half _325;
  half _326;
  float _351;
  float _352;
  float _353;
  bool _369;
  float _451;
  float _452;
  float _453;
  float _454;
  float _488;
  float _489;
  float _490;
  float _491;
  int _497;
  half _498;
  float _499;
  float _500;
  float _501;
  float _502;
  half _530;
  float _531;
  float _540;
  float _559;
  float _560;
  float _567;
  half _568;
  float _569;
  float _570;
  float _571;
  float _573;
  half _574;
  float _575;
  float _576;
  float _577;
  half _586;
  float _608;
  float _927;
  float _941;
  half _942;
  float _943;
  float _944;
  float _945;
  int _946;
  float _947;
  float _948;
  float _949;
  bool _973;
  bool _974;
  bool _977;
  bool _978;
  bool _979;
  float _997;
  float _1008;
  float _1009;
  half _1019;
  half _1020;
  half _1021;
  half _1022;
  half _1023;
  float _1024;
  float _1025;
  float _1037;
  bool _1060;
  float _1069;
  float _1110;
  float _1111;
  float _1202;
  float _1280;
  float _1461;
  float _1462;
  float _1463;
  float _1464;
  int _1465;
  float _1628;
  int _1629;
  float _1686;
  float _1726;
  float _1813;
  float _1814;
  float _1815;
  float _1816;
  float _1818;
  float _1819;
  float _1820;
  float _1821;
  float _1825;
  float _1826;
  float _1827;
  float _1828;
  float _1829;
  float _1855;
  half _1881;
  bool _1896;
  half _1939;
  int _1940;
  float _1941;
  float _1942;
  float _1943;
  float _1961;
  float _2065;
  float _2084;
  float _2088;
  float _2112;
  float _2218;
  bool _2219;
  float _2220;
  float _2237;
  float _2246;
  float _2263;
  float _2378;
  int _2379;
  int _2380;
  float _2381;
  float _2382;
  float _2383;
  float _2384;
  float _2546;
  float _2547;
  float _2548;
  float _2549;
  float _2630;
  float _2643;
  float _2644;
  float _2645;
  float _2699;
  float _2700;
  float _2764;
  float _2765;
  float _2766;
  float _2835;
  float _2836;
  float _2837;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  float _2856;
  bool _2918;
  bool _2919;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  float _3026;
  float _3029;
  float _3030;
  float _3031;
  float _3032;
  float _3067;
  float _3068;
  float _3069;
  float _3084;
  float _3085;
  float _3086;
  float _3087;
  float _3116;
  float _3117;
  float _3118;
  float _3119;
  float _3120;
  half _3127;
  half _3128;
  half _3129;
  half _3130;
  half _3131;
  float _3132;
  float _3138;
  half _3139;
  half _3140;
  half _3141;
  half _3142;
  half _3143;
  float _3144;
  float _3145;
  float _3146;
  float _3147;
  float _3148;
  float _3149;
  half _3186;
  half _3187;
  half _3188;
  float _3203;
  float _3204;
  float _3205;
  float _3229;
  float _3263;
  float _3287;
  float _3352;
  float _3450;
  float _3451;
  float _3452;
  bool _3520;
  bool _3541;
  bool _3543;
  bool _3544;
  float _3567;
  int _3568;
  float _3569;
  float _3570;
  float _3571;
  float _3572;
  float _3619;
  float _3620;
  float _3657;
  float _3664;
  float _3665;
  float _3666;
  bool _3692;
  bool _3695;
  bool _3696;
  float _3713;
  float _3714;
  float _3715;
  float _3755;
  float _3897;
  float _4063;
  float _4064;
  float _4065;
  float _4066;
  float _4067;
  float _4068;
  float _4069;
  float _4070;
  float _4071;
  float _4243;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4249;
  float _4250;
  float _4251;
  float _4341;
  float _4342;
  float _4343;
  float _4382;
  float _4383;
  float _4384;
  float _4387;
  float _4388;
  float _4389;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4419;
  float _4420;
  float _4488;
  float _4489;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4494;
  float _4495;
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
  float _4537;
  float _4549;
  float _4550;
  float _4551;
  float _4563;
  float _4564;
  float _4565;
  float _4868;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4889;
  float _4890;
  float _4891;
  float _4892;
  float _4903;
  float _4904;
  float _4905;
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
  float _4928;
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
  float _4941;
  float _4955;
  float _4956;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5075;
  float _5076;
  float _5077;
  float _5078;
  float _5079;
  float _5123;
  float _5160;
  float _5161;
  float _5162;
  float _5327;
  float _5328;
  float _5329;
  float _5330;
  float _5331;
  float _5332;
  float _5349;
  float _5642;
  float _5643;
  float _5644;
  half _5683;
  float _5684;
  float _5722;
  float _5723;
  float _5818;
  float _5819;
  float _5820;
  bool _5847;
  half _5848;
  half _5849;
  half _5850;
  float _5912;
  float _5913;
  float _5914;
  float _5953;
  float _5954;
  float _5955;
  float _5998;
  float _5999;
  float _6000;
  float _6157;
  float _6158;
  float _6159;
  bool _6171;
  float _6213;
  float _6214;
  float _6215;
  float _6235;
  float _6236;
  float _6237;
  float _6252;
  float _6253;
  float _6254;
  float _6273;
  float _6274;
  float _6275;
  bool _146;
  uint4 _148;
  float4 _154;
  half _163;
  half _167;
  half _172;
  half _176;
  half _181;
  half _185;
  uint _188;
  bool _189;
  bool _190;
  float _200;
  float _201;
  float _202;
  float _204;
  half _208;
  half _209;
  half _210;
  int _212;
  half _226;
  half _227;
  float _232;
  float _233;
  float _237;
  float _239;
  float _246;
  float _247;
  float _248;
  float _250;
  float _253;
  float _254;
  float _255;
  float _256;
  float _263;
  float _264;
  float _265;
  half _287;
  half _291;
  half _292;
  half _293;
  half _309;
  half _310;
  half _311;
  half4 _328;
  float _332;
  float _333;
  float _334;
  float _336;
  bool _337;
  half4 _340;
  float4 _355;
  bool _377;
  float _378;
  float _379;
  float _380;
  float _382;
  float _384;
  float _386;
  float _387;
  float _388;
  float _389;
  float _391;
  float _392;
  float _393;
  float _394;
  float _396;
  float _397;
  float _398;
  float _399;
  float _401;
  float _402;
  float _403;
  float _404;
  float _420;
  float _421;
  float _422;
  float _423;
  float _425;
  float _426;
  float _427;
  float _428;
  bool _431;
  bool _432;
  bool _434;
  bool _438;
  float4 _445;
  uint _473;
  int _475;
  float4 _482;
  float _483;
  float _484;
  float _493;
  bool _504;
  bool _505;
  bool _506;
  int _509;
  float _512;
  float _515;
  float _543;
  float _544;
  float _546;
  float _547;
  float _548;
  float _562;
  float _579;
  float _587;
  float _588;
  float _589;
  float _590;
  float _591;
  float _592;
  float _593;
  float _595;
  int _599;
  int _603;
  float _609;
  float _613;
  float _614;
  float _615;
  float _616;
  float _620;
  float _626;
  float _628;
  float _630;
  float _632;
  float _633;
  float _635;
  float _636;
  float _637;
  float _638;
  float _642;
  float _643;
  float _654;
  float _659;
  float _660;
  float _664;
  float _665;
  float _669;
  float _681;
  float _685;
  float _707;
  float _717;
  float _718;
  float _719;
  float _728;
  float2 _737;
  float2 _740;
  float2 _743;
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
  float _765;
  float _775;
  float _776;
  float _777;
  float _778;
  float _779;
  float _780;
  float _788;
  float _789;
  float _790;
  float _791;
  float _793;
  float _794;
  float _795;
  float _796;
  float _797;
  float _798;
  float _799;
  float _800;
  float _810;
  float _833;
  float _837;
  float _841;
  float _859;
  float _866;
  float _867;
  float _868;
  float _877;
  float _884;
  float _891;
  float _919;
  float _920;
  float _921;
  float _922;
  float _956;
  float _957;
  float _958;
  half2 _960;
  bool _965;
  bool _970;
  float _982;
  bool _984;
  bool _985;
  float _988;
  bool _990;
  bool _992;
  uint _999;
  half _1010;
  bool _1014;
  int _1026;
  bool _1027;
  bool _1028;
  bool _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1033;
  float _1038;
  int _1039;
  bool _1040;
  float _1071;
  float _1072;
  float _1073;
  float _1075;
  float _1076;
  float _1077;
  float _1079;
  float _1080;
  float _1081;
  float _1083;
  float _1084;
  float _1085;
  float _1097;
  float2 _1104;
  float _1113;
  float _1115;
  float _1116;
  float _1117;
  float _1118;
  float _1119;
  float _1127;
  float _1129;
  float _1130;
  float _1133;
  float _1134;
  int _1137;
  int _1138;
  float _1139;
  float _1140;
  float _1143;
  float _1144;
  float _1145;
  float _1146;
  int4 _1149;
  int _1172;
  float _1193;
  float _1194;
  float _1195;
  float _1197;
  float _1198;
  float _1199;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1212;
  float _1213;
  float _1217;
  float _1234;
  float _1235;
  float _1238;
  bool _1253;
  float _1255;
  float _1257;
  bool _1261;
  float _1264;
  float _1265;
  float _1266;
  float _1286;
  float _1288;
  float _1293;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  float _1298;
  float _1299;
  float _1300;
  float _1302;
  float _1315;
  float _1316;
  float _1317;
  float _1318;
  int _1320;
  int _1321;
  int _1322;
  int _1323;
  bool _1345;
  int _1347;
  bool _1349;
  int _1351;
  bool _1353;
  int _1355;
  bool _1357;
  bool _1370;
  bool _1372;
  bool _1381;
  bool _1403;
  int4 _1467;
  float _1486;
  float _1487;
  float _1488;
  float _1490;
  float _1495;
  float _1510;
  float _1511;
  float _1512;
  float _1514;
  float _1519;
  float _1534;
  float _1535;
  float _1536;
  float _1538;
  float _1543;
  float _1558;
  float _1559;
  float _1560;
  float _1562;
  float _1567;
  float _1570;
  float _1587;
  float _1588;
  float _1589;
  float _1590;
  float _1595;
  float _1597;
  float _1599;
  float _1601;
  float _1603;
  float _1604;
  float _1605;
  float _1606;
  int _1609;
  int _1610;
  int _1618;
  int _1620;
  float _1631;
  float _1633;
  float _1636;
  float _1639;
  uint _1640;
  half4 _1642;
  uint _1647;
  half4 _1648;
  half4 _1653;
  half4 _1658;
  float _1663;
  float _1672;
  float _1677;
  float _1688;
  float _1690;
  bool _1691;
  float _1692;
  float4 _1695;
  float _1700;
  float _1703;
  float _1705;
  float _1706;
  float _1707;
  float _1708;
  float _1721;
  float _1767;
  float _1768;
  float _1769;
  float _1785;
  float _1786;
  float _1787;
  float _1792;
  float _1808;
  float _1836;
  float _1837;
  float _1838;
  float _1846;
  float _1847;
  float _1848;
  float _1856;
  float _1862;
  float _1872;
  float _1873;
  float _1874;
  float _1876;
  float _1882;
  bool _1888;
  bool _1898;
  half _1901;
  uint _1924;
  int _1926;
  float4 _1933;
  float _1934;
  float _1935;
  float _1944;
  float _1945;
  float _1949;
  float _1952;
  float _1964;
  float _1965;
  float _1967;
  float _1968;
  float _1969;
  float _1971;
  float _1972;
  float _1973;
  float _1975;
  float _1976;
  float _1977;
  float _1979;
  float _1980;
  float _1981;
  float _1983;
  float _1987;
  float _1991;
  float _1993;
  float _2001;
  float _2002;
  float _2003;
  float _2004;
  float _2005;
  float _2006;
  float _2007;
  float _2014;
  int _2016;
  bool _2019;
  float _2021;
  float _2022;
  float _2023;
  float _2024;
  float _2025;
  float _2027;
  float _2030;
  float _2056;
  float _2067;
  float _2073;
  float _2090;
  float _2094;
  float _2098;
  float _2113;
  float _2114;
  float _2127;
  float _2128;
  float _2129;
  float _2130;
  float _2147;
  float _2148;
  float _2149;
  float _2150;
  float _2170;
  float _2179;
  float _2186;
  float _2188;
  float _2204;
  float _2221;
  float _2222;
  bool _2224;
  float _2242;
  float _2256;
  float _2264;
  int _2265;
  bool _2266;
  float _2273;
  float _2274;
  float _2277;
  float _2278;
  int _2281;
  int _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  float _2290;
  float _2291;
  float _2292;
  float _2295;
  float _2298;
  int4 _2314;
  int _2321;
  float _2350;
  float _2351;
  float _2352;
  float _2353;
  uint _2385;
  half4 _2387;
  float _2400;
  uint _2406;
  half4 _2407;
  float _2420;
  half4 _2430;
  float _2443;
  half4 _2453;
  float _2466;
  float _2484;
  float _2485;
  float _2486;
  float _2495;
  float _2504;
  float _2505;
  float _2507;
  float _2514;
  float _2552;
  float _2554;
  float _2561;
  float _2565;
  float _2566;
  float _2573;
  float _2581;
  float _2591;
  float _2592;
  float _2593;
  float _2605;
  float _2610;
  bool _2611;
  int _2613;
  float _2620;
  float _2632;
  bool _2633;
  float _2634;
  float _2635;
  float _2636;
  float _2637;
  float _2647;
  float _2648;
  float _2649;
  bool _2651;
  float _2652;
  float _2653;
  float _2654;
  float2 _2669;
  float2 _2675;
  float _2682;
  float _2683;
  float _2685;
  float _2693;
  float _2695;
  float _2702;
  float _2705;
  float _2706;
  float _2708;
  float _2713;
  float _2714;
  float _2715;
  float _2716;
  float _2717;
  float _2718;
  float4 _2723;
  float _2727;
  float _2728;
  float _2729;
  float _2731;
  float _2735;
  float _2736;
  float _2737;
  float _2739;
  float2 _2752;
  float _2759;
  float _2772;
  float2 _2777;
  float2 _2782;
  float _2786;
  float _2788;
  float _2805;
  float _2809;
  float _2810;
  float _2811;
  float _2818;
  float2 _2842;
  float _2859;
  float _2861;
  float _2863;
  float _2865;
  float _2866;
  float _2867;
  float _2868;
  float _2889;
  float _2891;
  float _2892;
  float _2893;
  float4 _2899;
  int _2923;
  bool _2929;
  int _2932;
  int _2933;
  float _2939;
  float _2940;
  float4 _2951;
  float _2962;
  float _2964;
  float _2967;
  float _2970;
  float _2983;
  float _2984;
  float _2985;
  float _2990;
  int _2992;
  float _2995;
  float _3006;
  float _3024;
  float _3036;
  bool _3037;
  float _3040;
  float _3088;
  float _3089;
  float _3090;
  float _3095;
  float _3098;
  float _3105;
  float _3106;
  half4 _3151;
  uint _3158;
  float _3174;
  float _3175;
  float _3176;
  float _3178;
  float _3190;
  bool _3191;
  float _3194;
  float _3197;
  float _3198;
  float _3200;
  float _3201;
  float _3208;
  float _3212;
  float _3214;
  float _3218;
  float _3220;
  float _3221;
  float _3224;
  float _3231;
  float _3236;
  float _3238;
  float _3246;
  float _3248;
  float _3252;
  float _3254;
  float _3255;
  float _3258;
  float _3265;
  float _3270;
  float _3272;
  float _3278;
  float _3279;
  float _3280;
  float _3281;
  float _3289;
  float _3291;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3296;
  float _3297;
  float _3303;
  float _3308;
  float _3310;
  float _3314;
  float _3322;
  float _3329;
  float2 _3357;
  int _3361;
  float _3374;
  float _3375;
  float _3379;
  float _3381;
  float _3397;
  float _3398;
  float _3399;
  float _3415;
  float _3417;
  float _3423;
  float _3431;
  float _3435;
  float _3438;
  float _3444;
  float _3463;
  float _3464;
  float _3472;
  float _3474;
  float _3481;
  float _3482;
  float _3483;
  float _3484;
  float _3500;
  float _3501;
  float _3502;
  float _3504;
  float _3506;
  float _3508;
  float _3509;
  float _3510;
  float _3511;
  float _3512;
  float _3513;
  float _3514;
  float _3522;
  float _3523;
  bool _3526;
  bool _3529;
  bool _3538;
  float _3551;
  float _3552;
  float _3553;
  uint16_t _3555;
  bool _3575;
  float _3579;
  float _3580;
  float _3581;
  float _3582;
  float _3584;
  float _3585;
  float _3593;
  float _3598;
  float _3599;
  float _3600;
  float _3602;
  float _3603;
  float _3604;
  float _3605;
  bool _3606;
  float _3610;
  float _3626;
  float _3636;
  float _3637;
  float _3638;
  float _3639;
  int _3640;
  bool _3641;
  bool _3644;
  float _3647;
  float _3658;
  float _3667;
  float _3668;
  bool _3670;
  float _3672;
  float _3673;
  float _3674;
  bool _3675;
  bool _3678;
  float _3701;
  float _3704;
  float _3707;
  float _3708;
  float _3710;
  float _3711;
  float _3716;
  float _3717;
  float _3718;
  float _3719;
  float _3720;
  float _3721;
  float _3723;
  float _3724;
  float _3725;
  float _3726;
  float _3727;
  float _3728;
  float _3730;
  float _3732;
  float _3733;
  float _3735;
  bool _3736;
  bool _3737;
  bool _3738;
  float _3740;
  float _3742;
  int _3746;
  int _3750;
  float _3769;
  float _3773;
  float4 _3778;
  float _3785;
  float _3786;
  float _3787;
  float _3788;
  float _3799;
  float _3800;
  float _3806;
  float _3810;
  float _3811;
  float _3812;
  float _3816;
  float _3817;
  float _3818;
  float _3825;
  float _3829;
  float _3834;
  float _3836;
  float _3838;
  int _3840;
  float _3845;
  float _3847;
  float _3848;
  float _3850;
  float _3851;
  float _3852;
  float _3853;
  float _3854;
  float _3858;
  float _3859;
  float _3860;
  float _3861;
  float _3863;
  float _3869;
  float _3875;
  float _3876;
  float _3882;
  float _3885;
  float _3901;
  float _3910;
  float _3915;
  float _3921;
  float _3922;
  float _3926;
  float _3927;
  float _3932;
  float _3944;
  float _3948;
  float _3958;
  float _3959;
  float _3963;
  float _3965;
  float _3966;
  float _3982;
  float _3989;
  float _3999;
  float _4010;
  float _4015;
  float _4034;
  float _4036;
  float _4038;
  float _4040;
  float _4047;
  float _4048;
  float _4049;
  float _4059;
  float _4060;
  float _4061;
  bool _4073;
  bool _4074;
  bool _4075;
  float _4082;
  float _4090;
  float _4096;
  float _4097;
  float _4098;
  float _4099;
  float _4100;
  float _4101;
  float _4102;
  float _4109;
  float _4122;
  float _4125;
  float _4126;
  float _4128;
  float _4131;
  float _4132;
  float _4133;
  float _4137;
  float _4138;
  float _4139;
  float _4140;
  float _4141;
  float _4142;
  float _4154;
  float _4158;
  float _4162;
  float _4163;
  float _4164;
  float _4165;
  float _4177;
  float _4181;
  float _4197;
  float _4202;
  float _4203;
  float _4213;
  float _4238;
  float _4254;
  float _4255;
  float _4256;
  float _4257;
  float _4260;
  float _4261;
  float _4262;
  float _4267;
  float _4268;
  float _4295;
  float _4298;
  float _4299;
  float _4301;
  float _4304;
  float _4305;
  float _4309;
  float _4310;
  float _4311;
  float _4313;
  float _4314;
  float _4326;
  float _4330;
  float _4351;
  float _4363;
  float _4367;
  float _4374;
  float _4391;
  float _4392;
  float _4401;
  float _4425;
  float _4429;
  float _4430;
  float _4431;
  float _4432;
  float _4433;
  float _4434;
  float _4436;
  float _4437;
  float _4438;
  float _4439;
  float _4440;
  float _4441;
  float _4442;
  float _4444;
  float _4446;
  float _4448;
  float _4459;
  float _4462;
  float _4517;
  float _4518;
  float _4519;
  float _4541;
  float _4555;
  float _4567;
  float _4571;
  float _4572;
  float _4574;
  float _4579;
  float _4587;
  float _4593;
  float _4595;
  float _4600;
  float _4615;
  float _4625;
  float _4628;
  float _4635;
  float _4636;
  float _4637;
  float _4643;
  float2 _4652;
  float2 _4655;
  float2 _4658;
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
  float _4684;
  float _4694;
  float _4695;
  float _4696;
  float _4697;
  float _4698;
  float _4699;
  float _4707;
  float _4708;
  float _4709;
  float _4710;
  float _4712;
  float _4713;
  float _4714;
  float _4715;
  float _4716;
  float _4717;
  float _4721;
  float _4722;
  float _4732;
  float _4755;
  float _4759;
  float _4763;
  float _4781;
  float _4788;
  float _4789;
  float _4790;
  float _4794;
  float _4801;
  float _4808;
  float _4816;
  float _4837;
  float _4869;
  float _4879;
  float _4906;
  float _4907;
  float _4908;
  float _4910;
  float _4912;
  float _4914;
  float _4949;
  float _4951;
  float _4958;
  float _4961;
  float _4962;
  float _4964;
  float4 _4972;
  float _4976;
  float _4977;
  float _4978;
  float _4980;
  float _4984;
  float _4985;
  float _4986;
  float _4988;
  float _4989;
  float _4990;
  float _4991;
  float _5003;
  float _5004;
  float _5007;
  float _5008;
  float _5022;
  float _5024;
  float _5026;
  float _5027;
  float _5029;
  float _5045;
  float _5052;
  float _5057;
  float _5086;
  float _5087;
  float _5088;
  int _5090;
  uint _5091;
  bool _5106;
  float _5113;
  float _5125;
  float _5145;
  float _5147;
  float _5151;
  float _5154;
  float _5155;
  float _5157;
  float _5158;
  float _5168;
  float _5171;
  float _5172;
  float _5176;
  float _5183;
  float _5184;
  float _5185;
  float _5186;
  float _5187;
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
  float _5216;
  float _5241;
  float _5242;
  float _5243;
  float _5244;
  float _5257;
  float _5258;
  float _5259;
  float _5260;
  float _5261;
  float _5262;
  float _5263;
  float _5265;
  float _5270;
  float _5272;
  float _5275;
  float _5278;
  float _5289;
  float _5290;
  float _5296;
  float _5307;
  float _5334;
  float _5338;
  float _5340;
  float _5341;
  float _5344;
  float _5351;
  float _5356;
  float _5358;
  float _5362;
  bool _5379;
  float _5380;
  float _5382;
  float _5383;
  float _5384;
  float _5393;
  float _5394;
  float _5404;
  float _5407;
  float _5413;
  float _5423;
  float _5429;
  float _5430;
  float _5431;
  float _5438;
  float _5440;
  float _5444;
  float _5445;
  float _5446;
  float _5450;
  float _5451;
  float _5452;
  float _5453;
  float _5455;
  float _5456;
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
  float _5471;
  float _5503;
  float _5504;
  float _5505;
  float _5506;
  float _5525;
  float _5526;
  float _5527;
  float _5528;
  float _5549;
  float _5550;
  float _5555;
  float _5564;
  float _5566;
  float _5571;
  float _5578;
  float _5579;
  float _5580;
  float _5593;
  float _5594;
  float _5595;
  float _5599;
  float _5603;
  float _5619;
  float _5620;
  float _5621;
  float _5622;
  float _5624;
  float _5629;
  float _5631;
  float _5634;
  float _5645;
  float _5652;
  float _5653;
  float _5654;
  float _5656;
  float _5657;
  half _5664;
  half _5665;
  half _5666;
  int _5667;
  float _5685;
  float _5686;
  float _5687;
  float _5688;
  float _5694;
  float _5701;
  float _5702;
  float _5703;
  float _5704;
  float _5705;
  float _5706;
  float2 _5718;
  float _5727;
  float _5728;
  float _5729;
  float _5731;
  float _5738;
  float _5739;
  float _5740;
  float _5757;
  float _5758;
  float _5759;
  float _5760;
  float _5771;
  half _5781;
  half _5782;
  half _5783;
  bool _5784;
  float _5792;
  float _5793;
  float _5801;
  float _5825;
  float _5833;
  float _5851;
  float _5852;
  float _5853;
  float _5857;
  float _5858;
  float _5859;
  float _5888;
  float _5889;
  float _5890;
  float _5891;
  float _5904;
  float _5905;
  float _5906;
  float _5924;
  float _5925;
  float _5926;
  float _5928;
  float _5929;
  float _5930;
  float _5931;
  float _5932;
  float _5933;
  float _5937;
  float _5938;
  float _5939;
  float _5943;
  float _5944;
  float _5945;
  bool _5958;
  float _5960;
  float _5973;
  float _5974;
  float _5975;
  float _5976;
  float _5977;
  float _5978;
  float _5982;
  float _5983;
  float _5984;
  float _5988;
  float _5989;
  float _5990;
  int _6015;
  float _6020;
  float _6023;
  float _6024;
  float _6031;
  float _6032;
  float _6033;
  float _6039;
  float _6043;
  float _6047;
  float _6048;
  float _6052;
  float _6053;
  int _6055;
  int _6056;
  float _6057;
  float _6058;
  float _6059;
  float _6061;
  int _6065;
  int _6066;
  float _6086;
  float _6087;
  float _6089;
  float _6099;
  float3 _6101;
  float _6111;
  float _6112;
  float _6113;
  float _6119;
  float _6123;
  float _6130;
  float _6131;
  float _6132;
  float3 _6137;
  float _6144;
  float _6145;
  float _6146;
  bool _6172;
  int _6198;
  float _6220;
  float _6224;
  float _6238;
  float _6239;
  float _6240;
  float _6245;
  float _6246;
  float _6247;
  float _6256;
  float _6260;
  float _6263;
  float _6264;
  float _6268;
  int _60[4];
  _74 = (int)(SV_GroupID.x) & 15;
  _75 = (uint)((uint)(_74)) >> 2;
  _83 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _84 = _83.x;
  _85 = _83.y;
  _86 = _83.z;
  _87 = _83.w;
  _60[0] = _84;
  _60[1] = _85;
  _60[2] = _86;
  _60[3] = _87;
  _93 = _60[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _97 = select((((int)(SV_GroupID.x) & 16) == 0), _93, ((uint)((uint)(_93)) >> 16));
  _103 = (uint)((uint)((uint)((int)((int)(_74) - (int)((int)(_75) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_97)) << 5)) & 8160));
  _105 = (uint)((uint)((uint)((int)(_75) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_97)) >> 3) & 8160));
  _106 = (float)((uint)((uint)(_103)));
  _107 = (float)((uint)((uint)(_105)));
  _108 = _106 + 0.5f;
  _109 = _107 + 0.5f;
  _111 = _bufferSizeAndInvSize.z;
  _112 = _bufferSizeAndInvSize.w;
  _113 = _108 * _111;
  _114 = _109 * _112;
  _116 = __3__36__0__0__g_depth.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_depth_load]
  _119 = __3__36__0__0__g_stencil.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _121 = _119.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _123 = _nearFarProj.x;
  _124 = max(1e-07f, _116.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _125 = _123 / _124;
  _130 = or(or((_116.x < 1e-07f), (_116.x == 1.0f)), (_121 == 10));
  _131 = (float)((bool)(_130));
  _132 = QuadReadLaneAt(_131, 0);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_131, 1);
  _135 = !(_134 == 0.0f);
  _136 = QuadReadLaneAt(_131, 2);
  _137 = !(_136 == 0.0f);
  _138 = QuadReadLaneAt(_131, 3);
  _139 = !(_138 == 0.0f);
  if (!and(and(and(_133, _135), _137), _139)) {
    _146 = or(or(or(_133, _135), _137), _139);
    _148 = __3__36__0__0__g_baseColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _154 = __3__36__0__0__g_normal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_normal_load]
    _163 = half(((float)((uint)((uint)(((uint)((uint)(_148.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _167 = half(((float)((uint)((uint)(_148.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _172 = half(((float)((uint)((uint)(((uint)((uint)(_148.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _176 = half(((float)((uint)((uint)(_148.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _181 = half(((float)((uint)((uint)(((uint)((uint)(_148.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _185 = half(((float)((uint)((uint)(_148.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _188 = (uint)((_154.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _189 = (_188 == 1);
    _190 = (_188 == 3);
    _200 = (saturate(_154.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _201 = (saturate(_154.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _202 = (saturate(_154.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _204 = rsqrt(dot(float3(_200, _201, _202), float3(_200, _201, _202)));  // [sem: invLength]
    _208 = half(_204 * _200);
    _209 = half(_204 * _201);
    _210 = half(_202 * _204);
    _212 = _119.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_212 == 24)) {
      _226 = ((half)(_181 * 2.0h)) + -1.0h;
      _227 = ((half)(_185 * 2.0h)) + -1.0h;
      _232 = float(_226 + _227) * 0.5f;
      _233 = float(_226 - _227) * 0.5f;
      _237 = (1.0f - abs(_232)) - abs(_233);
      _239 = rsqrt(dot(float3(_232, _233, _237), float3(_232, _233, _237)));  // [sem: invLength]
      _246 = float(_208);
      _247 = float(_209);
      _248 = float(_210);
      _250 = select((_210 >= 0.0h), 1.0f, -1.0f);
      _253 = -0.0f - (1.0f / (_250 + _248));
      _254 = _247 * _253;
      _255 = _254 * _246;
      _256 = _250 * _246;
      _263 = float(half(_239 * _232));
      _264 = float(half(_239 * _233));
      _265 = float(half(_239 * _237));
      _281 = (half)(half(((float)((uint)((uint)(_148.z & 255)))) * 0.003921569f));
      _282 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_148.z)) >> 8) & 255)))) * 0.003921569f));
      _283 = (half)(half(mad(_265, _246, mad(_264, _255, (_263 * (((_256 * _246) * _253) + 1.0f))))));
      _284 = (half)(half(mad(_265, _247, mad(_264, ((_254 * _247) + _250), ((_263 * _250) * _255)))));
      _285 = (half)(half(mad(_265, _248, mad(_264, (-0.0f - _247), (-0.0f - (_256 * _263))))));
    } else {
      _281 = _185;
      _282 = _181;
      _283 = _208;
      _284 = _209;
      _285 = _210;
    }
    _287 = rsqrt((half)(dot(half3(_283, _284, _285), half3(_283, _284, _285))));  // [sem: invLength]
    _291 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    _292 = saturate((half)(_167 * _167));  // [sem: expr_sat]
    _293 = saturate((half)(_172 * _172));  // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_292 * 0.3395996h)) + ((half)(_291 * 0.61328125h)))) + ((half)(_293 * 0.04736328h))));
    _310 = saturate((half)(((half)(((half)(_292 * 0.9165039h)) + ((half)(_291 * 0.07019043h)))) + ((half)(_293 * 0.013450623h))));
    _311 = saturate((half)(((half)(((half)(_292 * 0.109558105h)) + ((half)(_291 * 0.020614624h)))) + ((half)(_293 * 0.8696289h))));
    if (!((uint)((int)(_121) + (int)(-65)) < (uint)2)) {
      _323 = ((half)(_287 * _283));
      _324 = ((half)(_287 * _284));
      _325 = ((half)(_287 * _285));
      _326 = (half)(select(or((_121 == 24), (_121 == 29)), 0.0f, _176));
    } else {
      _323 = _208;
      _324 = _209;
      _325 = _210;
      _326 = _176;
    }
    _328 = __3__36__0__0__g_diffuseResult.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _332 = float(_328.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _333 = float(_328.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _334 = float(_328.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _336 = _renderParams2.y;
    _337 = (_336 > 0.0f);
    [branch]
    if (_337) {
      _340 = __3__36__0__0__g_sceneDiffuse.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _351 = (float(_340.x) + _332);
      _352 = (float(_340.y) + _333);
      _353 = (float(_340.z) + _334);
    } else {
      _351 = _332;
      _352 = _333;
      _353 = _334;
    }
    _355 = __3__36__0__0__g_specularResult.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    bool __defer_350_366 = false;
    if ((uint)_121 > (uint)11) {
      if (!or(((uint)_121 < (uint)21), (_121 == 107))) {
        __defer_350_366 = true;
      } else {
        _369 = true;
      }
    } else {
      if (!(_212 == 6)) {
        __defer_350_366 = true;
      } else {
        _369 = true;
      }
    }
    if (__defer_350_366) {
      _369 = (_121 == 40);
    }
    _377 = or(((uint)((int)(_121) + (int)(-27)) < (uint)2), or((_121 == 26), or(((uint)((int)(_121) + (int)(-105)) < (uint)2), _190)));
    _378 = float(_323);
    _379 = float(_324);
    _380 = float(_325);
    _382 = (_113 * 2.0f) + -1.0f;
    _384 = 1.0f - (_114 * 2.0f);
    _386 = _invViewProjRelative[0].x;
    _387 = _invViewProjRelative[1].x;
    _388 = _invViewProjRelative[2].x;
    _389 = _invViewProjRelative[3].x;
    _391 = _invViewProjRelative[0].y;
    _392 = _invViewProjRelative[1].y;
    _393 = _invViewProjRelative[2].y;
    _394 = _invViewProjRelative[3].y;
    _396 = _invViewProjRelative[0].z;
    _397 = _invViewProjRelative[1].z;
    _398 = _invViewProjRelative[2].z;
    _399 = _invViewProjRelative[3].z;
    _401 = _invViewProjRelative[0].w;
    _402 = _invViewProjRelative[1].w;
    _403 = _invViewProjRelative[2].w;
    _404 = _invViewProjRelative[3].w;
    _420 = mad(_399, _124, mad(_394, _384, (_389 * _382))) + _404;
    _421 = (mad(_396, _124, mad(_391, _384, (_386 * _382))) + _401) / _420;
    _422 = (mad(_397, _124, mad(_392, _384, (_387 * _382))) + _402) / _420;
    _423 = (mad(_398, _124, mad(_393, _384, (_388 * _382))) + _403) / _420;
    _425 = rsqrt(dot(float3(_421, _422, _423), float3(_421, _422, _423)));  // [sem: invLength]
    _426 = _425 * _421;
    _427 = _425 * _422;
    _428 = _425 * _423;
    _431 = or((_212 == 66), (_121 == 52));
    _432 = (_121 == 33);
    _434 = (_121 == 53);
    _438 = (_121 == 54);
    if (or(or(_438, or((_212 == 64), or(_434, or(_432, _431)))), or((_121 == 55), _377))) {
      _445 = __3__36__0__0__g_character.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_character_load]
      _451 = _445.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _452 = _445.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _453 = _445.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _454 = _445.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _451 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _452 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _453 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _454 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_450_470 = false;
    if (!_432) {
      if (_434) {
        if ((((int)((uint)((_453 * 255.0f) + 0.5f))) & 224) == 0) {
          _497 = 51;
          _498 = _326;
          _499 = 0.0f;
          _500 = 0.0f;
          _501 = 0.0f;
          _502 = 0.0f;
        } else {
          __defer_450_470 = true;
        }
      } else {
        if (_438) {
          if ((((int)((uint)((_453 * 255.0f) + 0.5f))) & 127) == 0) {
            _497 = 51;
            _498 = _326;
            _499 = 0.0f;
            _500 = 0.0f;
            _501 = 0.0f;
            _502 = 0.0f;
          } else {
            _497 = 54;
            _498 = _326;
            _499 = 0.0f;
            _500 = 0.0f;
            _501 = 0.0f;
            _502 = 0.0f;
          }
        } else {
          _497 = _121;
          _498 = _326;
          _499 = 0.0f;
          _500 = 0.0f;
          _501 = 0.0f;
          _502 = 0.0f;
        }
      }
    } else {
      __defer_450_470 = true;
    }
    if (__defer_450_470) {
      _473 = (uint)((_453 * 255.0f) + 0.5f);
      _475 = ((uint)((uint)(_473)) >> 5) & 7;
      if (!(_475 == 0)) {
        _482 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_475) + (int)(1)))];
        _483 = _482.x;
        _484 = _482.y;
        _488 = min((1.0f - _484), _483);
        _489 = (((float)((uint)((uint)(_473 & 31)))) * 0.032258064f);
        _490 = _484;
        _491 = _483;
      } else {
        _488 = 0.0f;
        _489 = 0.0f;
        _490 = 0.0f;
        _491 = 0.0f;
      }
      _493 = _effectiveMetallicForVelvet;
      _497 = _121;
      _498 = (half)(half(_493 * _491));
      _499 = _488;
      _500 = _489;
      _501 = _490;
      _502 = _491;
    }
    _504 = ((_497 & 126) == 66);
    _505 = (_497 == 52);
    _506 = or(_505, _504);
    bool __defer_496_572 = false;
    bool __defer_496_566 = false;
    bool __defer_496_539 = false;
    bool __defer_496_529 = false;
    if (_506) {
      _509 = _frameNumber.x;
      _512 = (float)((uint)((uint)(((int)((uint)((uint)(_509)) * (uint)(73))) & 127)));
      _515 = float(_498);
      bool __defer_507_528 = false;
      if (or(_505, (_497 == 67))) {
        if (!(_515 > (frac(frac(dot(float2(((_512 * 32.665f) + _106), ((_512 * 11.815f) + _107)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_505) {
            _540 = 1.0f;
            __defer_496_539 = true;
          } else {
            __defer_507_528 = true;
          }
        } else {
          _941 = _515;
          _942 = 0.0h;
          _943 = _378;
          _944 = _379;
          _945 = _380;
          _946 = 51;
          _947 = 0.0f;
          _948 = 0.0f;
          _949 = 0.0f;
        }
      } else {
        __defer_507_528 = true;
      }
      if (__defer_507_528) {
        if (_504) {
          _567 = _515;
          _568 = 0.0h;
          _569 = ((_451 * 2.0f) + -1.0f);
          _570 = ((_452 * 2.0f) + -1.0f);
          _571 = ((_453 * 2.0f) + -1.0f);
          __defer_496_566 = true;
        } else {
          _530 = 0.0h;
          _531 = _515;
          __defer_496_529 = true;
        }
      }
    } else {
      _530 = _498;
      _531 = 0.0f;
      __defer_496_529 = true;
    }
    if (__defer_496_529) {
      if (_505) {
        _540 = _531;
        __defer_496_539 = true;
      } else {
        _567 = _531;
        _568 = _530;
        _569 = _378;
        _570 = _379;
        _571 = _380;
        __defer_496_566 = true;
      }
    }
    if (__defer_496_539) {
      _543 = (_451 * 2.0f) + -1.0f;
      _544 = (_452 * 2.0f) + -1.0f;
      _546 = 1.0f - abs(_543);
      _547 = abs(_544);
      _548 = _546 - _547;
      if (!(_548 >= 0.0f)) {
        _559 = ((1.0f - _547) * select((_543 >= 0.0f), 1.0f, -1.0f));
        _560 = (_546 * select((_544 >= 0.0f), 1.0f, -1.0f));
      } else {
        _559 = _543;
        _560 = _544;
      }
      _562 = rsqrt(dot(float3(_559, _560, _548), float3(_559, _560, _548)));  // [sem: invLength]
      _573 = _540;
      _574 = 0.0h;
      _575 = (_562 * _559);
      _576 = (_562 * _560);
      _577 = (_562 * _548);
      __defer_496_572 = true;
    }
    if (__defer_496_566) {
      if (_506) {
        _573 = _567;
        _574 = _568;
        _575 = _569;
        _576 = _570;
        _577 = _571;
        __defer_496_572 = true;
      } else {
        _941 = _567;
        _942 = _568;
        _943 = _569;
        _944 = _570;
        _945 = _571;
        _946 = _497;
        _947 = 0.0f;
        _948 = 0.0f;
        _949 = 0.0f;
      }
    }
    if (__defer_496_572) {
      _579 = _renderParams.z;
      if (!or((_579 > 0.0f), _337)) {
        _586 = (half)(saturate((half)(_282 + 0.15002441h)));
      } else {
        _586 = _282;
      }
      _587 = float(_586);
      _588 = float(_309);
      _589 = float(_310);
      _590 = float(_311);
      _591 = -0.0f - _426;
      _592 = -0.0f - _427;
      _593 = -0.0f - _428;
      _595 = _bevelParams.y;
      if (_505) {
        _599 = _globalLightParams.z;
        _603 = _globalLightParams.w;
        _608 = (((asfloat(_599) * _587) + _595) + (asfloat(_603) * float(_281)));
      } else {
        _608 = _595;
      }
      _609 = dot(float3(_575, _576, _577), float3(_591, _592, _593));
      _613 = _591 - (_609 * _575);
      _614 = _592 - (_609 * _576);
      _615 = _593 - (_609 * _577);
      _616 = dot(float3(_613, _614, _615), float3(_613, _614, _615));
      _620 = rsqrt((_616 * _616) + 0.0001f) * _616;
      _626 = _debugNormal.y;
      _628 = _587 * _587;
      _630 = _variableRateShadingParams.z;
      _632 = saturate(_630 * _628);  // [sem: expr_sat]
      _633 = _variableRateShadingParams.w;
      _635 = saturate(_633 * _628);  // [sem: expr_sat]
      _636 = log2(_588);
      _637 = log2(_589);
      _638 = log2(_590);
      _642 = _609 * 2.0f;
      _643 = _642 - _608;
      _654 = (1.3870968f - (_620 * 0.516129f)) * sqrt(saturate((_620 * 0.5f) + 0.5f));
      _659 = 1.0f - sqrt(saturate(1.0f - (_654 * _654)));
      _660 = _659 * _659;
      _664 = 0.9534794f - ((_660 * _660) * (_659 * 0.9534794f));
      _665 = _654 * 0.6451613f;
      _669 = sqrt(1.0f - (_665 * _665)) * 0.5f;
      _681 = ((_664 * _664) * (exp2((((_643 * _643) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f))) * exp2(-5.741926f - (_620 * 5.265837f));
      _685 = _642 - (_626 * _608);
      _707 = ((exp2((((_685 * _685) * -0.5f) / (_635 * _635)) * 1.442695f) / (_635 * 2.5066283f)) * 0.06511277f) * exp2((_620 * 24.525816f) + -24.208424f);
      _717 = min(0.0f, (-0.0f - ((_681 * exp2(_669 * _636)) + (_707 * exp2(log2(exp2(_636)) * 0.8f)))));
      _718 = min(0.0f, (-0.0f - ((_681 * exp2(_669 * _637)) + (_707 * exp2(log2(exp2(_637)) * 0.8f)))));
      _719 = min(0.0f, (-0.0f - ((_681 * exp2(_669 * _638)) + (_707 * exp2(log2(exp2(_638)) * 0.8f)))));
      _728 = saturate(abs(dot(float3(_591, _592, _593), float3(_575, _576, _577))));  // [sem: expr_sat]
      _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_728, _587, saturate(sqrt(exp2(_636 * 1.5f)))), 0.0f);
      _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_728, _587, saturate(sqrt(exp2(_637 * 1.5f)))), 0.0f);
      _743 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_728, _587, saturate(sqrt(exp2(_638 * 1.5f)))), 0.0f);
      _748 = min(0.99f, _737.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _749 = min(0.99f, _740.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _750 = min(0.99f, _743.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _751 = min(0.99f, _737.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _752 = min(0.99f, _740.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _753 = min(0.99f, _743.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _754 = _748 * _748;
      _755 = _749 * _749;
      _756 = _750 * _750;
      _757 = _751 * _751;
      _758 = _752 * _752;
      _759 = _753 * _753;
      _760 = _757 * _751;
      _761 = _758 * _752;
      _762 = _759 * _753;
      _763 = 1.0f - _754;
      _764 = 1.0f - _755;
      _765 = 1.0f - _756;
      _775 = _763 * _763;
      _776 = _764 * _764;
      _777 = _765 * _765;
      _778 = _775 * _763;
      _779 = _776 * _764;
      _780 = _777 * _765;
      _788 = min(max(_587, 0.18f), 0.6f);
      _789 = _788 * _788;
      _790 = _789 * 0.25f;
      _791 = _789 * 4.0f;
      _793 = (_749 + _748) + _750;
      _794 = _748 / _793;
      _795 = _749 / _793;
      _796 = _750 / _793;
      _797 = dot(float3(_789, _790, _791), float3(_794, _795, _796));
      _798 = _797 * _797;
      _799 = asin(min(max(_609, -1.0f), 1.0f));
      _800 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_794, _795, _796));
      _810 = _800 * _800;
      _833 = (_752 + _751) + _753;
      _837 = dot(float3(_789, _790, _791), float3((_751 / _833), (_752 / _833), (_753 / _833)));
      _841 = sqrt((_837 * _837) + (_798 * 2.0f));
      _859 = (_837 * 3.0f) + (_797 * 2.0f);
      _866 = (((_760 + _751) * ((_754 * 0.7f) + 1.0f)) * _841) / ((_859 * _760) + _751);
      _867 = (((_761 + _752) * ((_755 * 0.7f) + 1.0f)) * _841) / ((_859 * _761) + _752);
      _868 = (((_762 + _753) * ((_756 * 0.7f) + 1.0f)) * _841) / ((_859 * _762) + _753);
      _877 = _799 - (((_810 * (((_754 * 4.0f) * _757) + (_775 * 2.0f))) * (1.0f - ((_757 * 2.0f) / _775))) / _778);
      _884 = _799 - (((_810 * (((_755 * 4.0f) * _758) + (_776 * 2.0f))) * (1.0f - ((_758 * 2.0f) / _776))) / _779);
      _891 = _799 - (((_810 * (((_756 * 4.0f) * _759) + (_777 * 2.0f))) * (1.0f - ((_759 * 2.0f) / _777))) / _780);
      _919 = exp2((((_799 * _799) * -0.5f) / _798) * 1.442695f) * 0.7f;
      _920 = ((((((_760 * _754) / _778) + ((_751 * _754) / _763)) * 4.3982296f) * exp2((((_877 * _877) * -0.5f) / ((_866 * _866) + _798)) * 1.442695f)) + ((((_737.x + _717) * 0.25f) - _717) * 6.2831855f)) * _919;
      _921 = ((((((_761 * _755) / _779) + ((_752 * _755) / _764)) * 4.3982296f) * exp2((((_884 * _884) * -0.5f) / ((_867 * _867) + _798)) * 1.442695f)) + ((((_740.x + _718) * 0.25f) - _718) * 6.2831855f)) * _919;
      _922 = ((((((_762 * _756) / _780) + ((_753 * _756) / _765)) * 4.3982296f) * exp2((((_891 * _891) * -0.5f) / ((_868 * _868) + _798)) * 1.442695f)) + ((((_743.x + _719) * 0.25f) - _719) * 6.2831855f)) * _919;
      if (!(_497 == 67)) {
        _927 = max(0.1f, _573);
      } else {
        _927 = 1.0f;
      }
      _941 = _573;
      _942 = _574;
      _943 = _575;
      _944 = _576;
      _945 = _577;
      _946 = _497;
      _947 = max(0.01f, ((_927 * (_588 - _920)) + _920));
      _948 = max(0.01f, ((_927 * (_589 - _921)) + _921));
      _949 = max(0.01f, ((_927 * (_590 - _922)) + _922));
    }
    _956 = -0.0f - min(0.0f, (-0.0f - _351));
    _957 = -0.0f - min(0.0f, (-0.0f - _352));
    _958 = -0.0f - min(0.0f, (-0.0f - _353));
    _960 = __3__36__0__0__g_sceneAO.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_940_972 = false;
    if (!(_946 == 96)) {
      _965 = (_946 == 108);
      if ((uint)_946 > (uint)11) {
        _970 = ((uint)_946 < (uint)19);
        if (!((uint)_946 < (uint)20)) {
          _973 = _970;
          _974 = _965;
          __defer_940_972 = true;
        } else {
          _977 = _970;
          _978 = _965;
          _979 = true;
        }
      } else {
        if (!((uint)_946 > (uint)10)) {
          _973 = false;
          _974 = _965;
          __defer_940_972 = true;
        } else {
          _977 = false;
          _978 = _965;
          _979 = true;
        }
      }
    } else {
      _973 = false;
      _974 = true;
      __defer_940_972 = true;
    }
    if (__defer_940_972) {
      _977 = _973;
      _978 = _974;
      _979 = (_946 == 107);
    }
    _982 = max(0.02f, float(_282));
    _984 = (_946 == 65);
    _985 = or(_984, or(_977, or(_978, _979)));
    _988 = select(_985, float(_942), 0.0f);
    _990 = ((uint)(_946 & 24) > (uint)23);
    if (_990) {
      _992 = (_946 == 29);
      if (_992) {
        _997 = float(saturate(_282));
      } else {
        _997 = 0.0f;
      }
      _999 = (uint)((half)(_281 * 255.0h));
      if (_189) {
        _1008 = select(((_999 & 128) != 0), 1.0f, 0.0f);
        _1009 = (((float)((uint)((uint)(_999 & 127)))) * 0.007874016f);
      } else {
        _1008 = 0.0f;
        _1009 = 0.0f;
      }
      _1010 = half(_1009);
      _1014 = (_1010 > 0.99902344h);
      _1019 = _1010;
      _1020 = (half)(select(or((_946 == 24), _992), 0.010002136f, _282));
      _1021 = (half)(select(_1014, 1.0f, _309));
      _1022 = (half)(select(_1014, 1.0f, _310));
      _1023 = (half)(select(_1014, 1.0f, _311));
      _1024 = _1008;
      _1025 = _997;
    } else {
      _1019 = (half)(select(_985, 0.0f, _942));
      _1020 = _282;
      _1021 = _309;
      _1022 = _310;
      _1023 = _311;
      _1024 = 0.0f;
      _1025 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_121 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1021), float(_1022), float(_1023));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1021 = half(_rndx_fscColor.x);
      _1022 = half(_rndx_fscColor.y);
      _1023 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1026 = _946 & -2;
    _1027 = (_1026 == 66);
    _1028 = (_946 == 52);
    _1029 = or(_1028, _1027);
    _1030 = -0.0f - _426;
    _1031 = -0.0f - _427;
    _1032 = -0.0f - _428;
    _1033 = dot(float3(_1030, _1031, _1032), float3(_378, _379, _380));
    if (_1029) {
      _1037 = abs(_1033);
    } else {
      _1037 = _1033;
    }
    _1038 = saturate(_1037);  // [sem: _1037_sat]
    _1039 = _119.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1040 = (_1039 == 0);
    if (_1040) {
      bool __defer_1041_1057 = false;
      if ((uint)_121 > (uint)50) {
        if (!or(((_119.x & 125) == 105), ((uint)_121 < (uint)68))) {
          __defer_1041_1057 = true;
        } else {
          _1060 = true;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_212 == 14) {
              __defer_1041_1057 = true;
            } else {
              _1060 = true;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1041_1057 = true;
            } else {
              _1060 = true;
            }
          }
        } else {
          __defer_1041_1057 = true;
        }
      }
      if (__defer_1041_1057) {
        _1060 = (_121 == 98);
      }
    } else {
      _1060 = true;
    }
    [branch]
    if (_990) {
      _1069 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_103, _105, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1069 = _116.x;
    }
    _1071 = _projToPrevProj[0].x;
    _1072 = _projToPrevProj[1].x;
    _1073 = _projToPrevProj[3].x;
    _1075 = _projToPrevProj[0].y;
    _1076 = _projToPrevProj[1].y;
    _1077 = _projToPrevProj[3].y;
    _1079 = _projToPrevProj[0].z;
    _1080 = _projToPrevProj[1].z;
    _1081 = _projToPrevProj[3].z;
    _1083 = _projToPrevProj[0].w;
    _1084 = _projToPrevProj[1].w;
    _1085 = _projToPrevProj[3].w;
    _1097 = mad(_1081, _1069, mad(_1077, _384, (_1073 * _382))) + _1085;
    if (_1060) {
      _1104 = __3__36__0__0__g_velocity.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1110 = (_1104.x * 2.0f);
      _1111 = (_1104.y * 2.0f);
    } else {
      _1110 = (((mad(_1079, _1069, mad(_1075, _384, (_1071 * _382))) + _1083) / _1097) - _382);
      _1111 = (((mad(_1080, _1069, mad(_1076, _384, (_1072 * _382))) + _1084) / _1097) - _384);
    }
    _1113 = _nearFarProj.x;
    _1115 = _1113 / max(1e-07f, _1069);
    _1116 = _1110 * 0.5f;
    _1117 = _1111 * 0.5f;
    _1118 = _1116 + _113;
    _1119 = _114 - _1117;
    _1127 = select(or(or((_1118 < 0.0f), (_1118 > 1.0f)), or((_1119 < 0.0f), (_1119 > 1.0f))), 1.0f, 0.0f);
    _1129 = _bufferSizeAndInvSize.x;
    _1130 = _bufferSizeAndInvSize.y;
    _1133 = (_1129 * _1118) + -0.5f;
    _1134 = (_1130 * _1119) + -0.5f;
    _1137 = (int)(floor(_1133));
    _1138 = (int)(floor(_1134));
    _1139 = (float)((int)(_1137));
    _1140 = (float)((int)(_1138));
    _1143 = _bufferSizeAndInvSize.z;
    _1144 = _bufferSizeAndInvSize.w;
    _1145 = (_1139 + 0.5f) * _1143;
    _1146 = (_1140 + 0.5f) * _1144;
    _1149 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1145, _1146));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1172 = mad(((uint)((uint)(_1149.w)) >> 24), 16777216, mad(((uint)((uint)(_1149.z)) >> 24), 65536, mad(((uint)((uint)(_1149.y)) >> 24), 256, ((uint)((uint)(_1149.x)) >> 24))));
    if (_1040) {
      bool __defer_1173_1191 = false;
      if ((uint)_121 > (uint)50) {
        if (!or((_121 == 98), or(((_119.x & 125) == 105), ((uint)_121 < (uint)68)))) {
          __defer_1173_1191 = true;
        } else {
          _1202 = 0.0f;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_212 == 14) {
              __defer_1173_1191 = true;
            } else {
              _1202 = 0.0f;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1173_1191 = true;
            } else {
              _1202 = 0.0f;
            }
          }
        } else {
          __defer_1173_1191 = true;
        }
      }
      if (__defer_1173_1191) {
        _1193 = _diffViewPosAccurate.x;
        _1194 = _diffViewPosAccurate.y;
        _1195 = _diffViewPosAccurate.z;
        _1197 = _viewDir.x;
        _1198 = _viewDir.y;
        _1199 = _viewDir.z;
        _1202 = dot(float3(_1197, _1198, _1199), float3(_1193, _1194, _1195));
      }
    } else {
      _1202 = 0.0f;
    }
    _1208 = _screenPercentage.x;
    _1209 = _screenPercentage.y;
    _1210 = _1208 * 2.0f;
    _1211 = _1210 * abs(_113 + -0.5f);
    _1212 = _1209 * 2.0f;
    _1213 = _1212 * abs(_114 + -0.5f);
    _1217 = sqrt(dot(float2(_1211, _1213), float2(_1211, _1213)) + 1.0f) * _1115;
    _1234 = _1210 * abs(_1118 + -0.5f);
    _1235 = _1212 * abs(_1119 + -0.5f);
    _1238 = sqrt(dot(float2(_1234, _1235), float2(_1234, _1235)) + 1.0f);
    _1253 = or(_369, ((uint)((int)(_946) + (int)(-97)) < (uint)2));
    _1255 = _1115 * _1115;
    _1257 = (_1255 * select(_1253, 0.5f, 0.2f)) + 1.0f;
    _1261 = ((uint)((int)(_946) + (int)(-51)) < (uint)17);
    if (_1261) {
      _1264 = _diffViewPosAccurate.x;
      _1265 = _diffViewPosAccurate.y;
      _1266 = _diffViewPosAccurate.z;
      _1280 = (1000.0f - (saturate((float)((bool)((sqrt(((_1264 * _1264) + (_1265 * _1265)) + (_1266 * _1266)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1280 = 50.0f;
    }
    _1286 = _temporalReprojectionParams.y;
    _1288 = select(_1261, 0.0f, ((max(0.0f, (_1115 + -1.0f)) * 0.1f) * _1286));
    _1293 = max(0.0f, (abs(_1217 - (_1238 * ((_1113 / max(1e-07f, (((float)((uint)((uint)(_1149.x & 16777215)))) * 5.960465e-08f))) - _1202))) - _1288));
    _1294 = max(0.0f, (abs(_1217 - (_1238 * ((_1113 / max(1e-07f, (((float)((uint)((uint)(_1149.y & 16777215)))) * 5.960465e-08f))) - _1202))) - _1288));
    _1295 = max(0.0f, (abs(_1217 - (_1238 * ((_1113 / max(1e-07f, (((float)((uint)((uint)(_1149.z & 16777215)))) * 5.960465e-08f))) - _1202))) - _1288));
    _1296 = max(0.0f, (abs(_1217 - (_1238 * ((_1113 / max(1e-07f, (((float)((uint)((uint)(_1149.w & 16777215)))) * 5.960465e-08f))) - _1202))) - _1288));
    _1297 = _1293 * _1293;
    _1298 = _1294 * _1294;
    _1299 = _1295 * _1295;
    _1300 = _1296 * _1296;
    _1302 = (-1.442695f / ((_1255 * 0.1f) + 1.0f)) * select(_1253, 0.2f, _1280);
    _1315 = select((_1297 > _1257), 0.0f, exp2(_1297 * _1302));
    _1316 = select((_1298 > _1257), 0.0f, exp2(_1298 * _1302));
    _1317 = select((_1299 > _1257), 0.0f, exp2(_1299 * _1302));
    _1318 = select((_1300 > _1257), 0.0f, exp2(_1300 * _1302));
    if (!_990) {
      _1320 = _1172 & 127;
      _1321 = _1172 & 32512;
      _1322 = _1172 & 8323072;
      _1323 = _1172 & 2130706432;
      _1345 = ((uint)((int)(_1320) + (int)(-51)) < (uint)17);
      _1347 = ((uint)((uint)(_1172)) >> 8) & 127;
      _1349 = ((uint)((int)(_1347) + (int)(-51)) < (uint)17);
      _1351 = ((uint)((uint)(_1172)) >> 16) & 127;
      _1353 = ((uint)((int)(_1351) + (int)(-51)) < (uint)17);
      _1355 = ((uint)((uint)(_1172)) >> 24) & 127;
      _1357 = ((uint)((int)(_1355) + (int)(-51)) < (uint)17);
      _1370 = ((uint)((int)(_121) + (int)(-51)) < (uint)17);
      _1372 = or((_1039 != 0), _1370);
      _1381 = (_946 == 6);
      _1403 = ((uint)((int)(_946) + (int)(-105)) < (uint)3);
      _1461 = (_1315 * ((float)((bool)(and(or(_431, and((_1320 != 52), ((_1172 & 126) != 66))), (!or((_1372 ^ or(((_1172 & 128) != 0), _1345)), or((_1381 ^ (_1320 == 6)), or((_1370 ^ _1345), (_1403 ^ or((_1320 == 107), ((uint)((int)(_1320) + (int)(-105)) < (uint)2))))))))))));
      _1462 = (_1316 * ((float)((bool)(and(or(_431, and((_1321 != 13312), ((_1172 & 32256) != 16896))), (!or((_1372 ^ or(((_1172 & 32768) != 0), _1349)), or((_1381 ^ (_1321 == 1536)), or((_1370 ^ _1349), (_1403 ^ or(((_1172 & 32000) == 26880), (_1321 == 27136))))))))))));
      _1463 = (_1317 * ((float)((bool)(and(or(_431, and((_1322 != 3407872), ((_1172 & 8257536) != 4325376))), (!or((_1372 ^ or(((_1172 & 8388608) != 0), _1353)), or((_1381 ^ (_1322 == 393216)), or((_1370 ^ _1353), (_1403 ^ or(((_1172 & 8192000) == 6881280), (_1322 == 6946816))))))))))));
      _1464 = (_1318 * ((float)((bool)(and(or(_431, and((_1323 != 872415232), ((_1172 & 2113929216) != 1107296256))), (!or((_1372 ^ or(((int)_1172 < (int)0), _1357)), or((_1381 ^ (_1323 == 100663296)), or((_1370 ^ _1357), (_1403 ^ or(((_1172 & 2097152000) == 1761607680), (_1323 == 1778384896))))))))))));
      _1465 = ((int)(uint)((int)(or(or((_1323 == 671088640), ((uint)((int)(_1355) + (int)(-12)) < (uint)9)), or(or((_1322 == 2621440), ((uint)((int)(_1351) + (int)(-12)) < (uint)9)), or(or((_1320 == 40), ((uint)((int)(_1320) + (int)(-12)) < (uint)9)), or((_1321 == 10240), ((uint)((int)(_1347) + (int)(-12)) < (uint)9))))))));
    } else {
      _1461 = _1315;
      _1462 = _1316;
      _1463 = _1317;
      _1464 = _1318;
      _1465 = 0;
    }
    _1467 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1145, _1146));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1486 = min(1.0f, ((((float)((uint)((uint)(_1467.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1487 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1488 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1490 = rsqrt(dot(float3(_1486, _1487, _1488), float3(_1486, _1487, _1488)));  // [sem: invLength]
    _1495 = saturate(dot(float3(_378, _379, _380), float3((_1490 * _1486), (_1490 * _1487), (_1490 * _1488))));  // [sem: expr_sat]
    _1510 = min(1.0f, ((((float)((uint)((uint)(_1467.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1511 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1512 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1514 = rsqrt(dot(float3(_1510, _1511, _1512), float3(_1510, _1511, _1512)));  // [sem: invLength]
    _1519 = saturate(dot(float3(_378, _379, _380), float3((_1514 * _1510), (_1514 * _1511), (_1514 * _1512))));  // [sem: expr_sat]
    _1534 = min(1.0f, ((((float)((uint)((uint)(_1467.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1535 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1536 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1538 = rsqrt(dot(float3(_1534, _1535, _1536), float3(_1534, _1535, _1536)));  // [sem: invLength]
    _1543 = saturate(dot(float3(_378, _379, _380), float3((_1538 * _1534), (_1538 * _1535), (_1538 * _1536))));  // [sem: expr_sat]
    _1558 = min(1.0f, ((((float)((uint)((uint)(_1467.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1559 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1560 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1467.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1562 = rsqrt(dot(float3(_1558, _1559, _1560), float3(_1558, _1559, _1560)));  // [sem: invLength]
    _1567 = saturate(dot(float3(_378, _379, _380), float3((_1562 * _1558), (_1562 * _1559), (_1562 * _1560))));  // [sem: expr_sat]
    _1570 = select(or(_1028, or(_1027, _1253)), 0.01f, 1.0f);
    _1587 = _1133 - _1139;
    _1588 = _1134 - _1140;
    _1589 = 1.0f - _1587;
    _1590 = 1.0f - _1588;
    _1595 = (_1589 * _1588) * _1461;
    _1597 = (_1588 * _1587) * _1462;
    _1599 = (_1590 * _1587) * _1463;
    _1601 = (_1590 * _1589) * _1464;
    _1603 = saturate(select(_990, 1.0f, (pow(_1543, _1570))) * _1595);  // [sem: expr_sat]
    _1604 = saturate(select(_990, 1.0f, (pow(_1567, _1570))) * _1597);  // [sem: expr_sat]
    _1605 = saturate(select(_990, 1.0f, (pow(_1519, _1570))) * _1599);  // [sem: expr_sat]
    _1606 = saturate(select(_990, 1.0f, (pow(_1495, _1570))) * _1601);  // [sem: expr_sat]
    _1609 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1610 = WaveReadLaneFirst(_1609);
    [branch]
    if (!(_1610 == 0)) {
      _1618 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_103) >> 5), ((int)(_105) >> 5), 0)))).x) & 4;
      _1620 = (uint)((uint)(_1618)) >> 2;
      if (!(_1618 == 0)) {
        _1628 = max((saturate(dot(float3(_956, _957, _958), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1127);
        _1629 = _1620;
      } else {
        _1628 = _1127;
        _1629 = _1620;
      }
    } else {
      _1628 = _1127;
      _1629 = 0;
    }
    _1631 = _temporalReprojectionParams.w;
    _1633 = _environmentLightingHistory[1].w;
    _1636 = _renderParams.y;
    _1639 = saturate(max(_1628, ((_1633 + _1631) + _1636)));  // [sem: expr_sat]
    _1640 = (uint)((uint)(_1138)) + (uint)(1);
    _1642 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1137, _1640, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1647 = (uint)((uint)(_1137)) + (uint)(1);
    _1648 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1647, _1640, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1653 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1647, _1138, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1658 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1137, _1138, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1663 = dot(float4(_1603, _1604, _1605, _1606), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1672 = saturate(dot(float4(_1603, _1604, _1605, _1606), float4(float(_1642.w), float(_1648.w), float(_1653.w), float(_1658.w))) * (1.0f / max(1.0f, _1663)));
    _1677 = sqrt((_1111 * _1111) + (_1110 * _1110)) * 50.0f;
    if (_1261) {
      _1686 = saturate(1.0f - _1677);  // [sem: expr_sat]
    } else {
      _1686 = (1.0f - (saturate(_1677) * 0.5f));  // [sem: expr_sat]
    }
    _1688 = _bufferSizeAndInvSize.w;
    _1690 = max(1.0f, (_1688 * 2160.0f));
    _1691 = (_946 == 24);
    _1692 = select(_1691, 1.0f, _1672);
    _1695 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_113, _114), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1700 = saturate(_1695.w);  // [sem: expr_sat]
    _1703 = 1.0f / max(1e-06f, _1663);
    _1705 = _1703 * _1603;
    _1706 = _1703 * _1604;
    _1707 = _1703 * _1605;
    _1708 = _1703 * _1606;
    if (!((_1703 * _1663) == 0.0f)) {
      _1721 = _renderParams.z;
      _1726 = saturate(saturate(max(_1639, (1.0f / ((min(31.0f, ((_1686 * 15.0f) * _1690)) * saturate((_1692 * _1692) * 4.0f)) + 1.0f))) + _1721));
    } else {
      _1726 = 1.0f;  // [sem: expr_sat]
    }
    _1767 = _exposure4.x;
    _1768 = 1.0f / _1767;
    _1769 = _exposure4.y;
    _1785 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1708 * float(_1658.x)) + ((_1707 * float(_1653.x)) + ((_1705 * float(_1642.x)) + (_1706 * float(_1648.x))))))) * _1769)))));
    _1786 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1708 * float(_1658.y)) + ((_1707 * float(_1653.y)) + ((_1705 * float(_1642.y)) + (_1706 * float(_1648.y))))))) * _1769)))));
    _1787 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1708 * float(_1658.z)) + ((_1707 * float(_1653.z)) + ((_1705 * float(_1642.z)) + (_1706 * float(_1648.z))))))) * _1769)))));
    bool __defer_1725_1817 = false;
    bool __defer_1725_1812 = false;
    if (_1636 == 0.0f) {
      if (_1027) {
        _1818 = _1785;
        _1819 = _1786;
        _1820 = _1787;
        _1821 = _1726;
        __defer_1725_1817 = true;
      } else {
        if (!_1028) {
          _1792 = dot(float3(_1785, _1786, _1787), float3(0.212671f, 0.71516f, 0.072169f));
          _1808 = ((min(_1792, _1695.y) / max(1e-06f, _1792)) * _1700) + saturate(1.0f - _1700);
          _1813 = saturate(((_1700 * 0.5f) * saturate(((_1695.x - _1792) * 2.0f) / max(1e-06f, _1695.x))) + _1726);  // [sem: expr_sat]
          _1814 = (_1808 * _1785);
          _1815 = (_1808 * _1786);
          _1816 = (_1808 * _1787);
        } else {
          _1813 = _1726;  // [sem: expr_sat]
          _1814 = _1785;
          _1815 = _1786;
          _1816 = _1787;
        }
        __defer_1725_1812 = true;
      }
    } else {
      _1813 = _1726;  // [sem: expr_sat]
      _1814 = _1785;
      _1815 = _1786;
      _1816 = _1787;
      __defer_1725_1812 = true;
    }
    if (__defer_1725_1812) {
      if (!_1691) {
        _1818 = _1814;
        _1819 = _1815;
        _1820 = _1816;
        _1821 = _1813;
        __defer_1725_1817 = true;
      } else {
        _1825 = _1814;
        _1826 = _1815;
        _1827 = _1816;
        _1828 = _1813;
        _1829 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1725_1817) {
      _1825 = _1818;
      _1826 = _1819;
      _1827 = _1820;
      _1828 = _1821;
      _1829 = saturate(_1672 + 0.0625f);  // [sem: expr_sat]
    }
    _1836 = (_1828 * (_956 - _1825)) + _1825;
    _1837 = (_1828 * (_957 - _1826)) + _1826;
    _1838 = (_1828 * (_958 - _1827)) + _1827;
    __3__38__0__1__g_diffuseResultUAV[int2(_103, _105)] = float4((half)(half(_1836)), (half)(half(_1837)), (half)(half(_1838)), (half)(half(_1829)));
    _1846 = float(_1021);
    _1847 = float(_1022);
    _1848 = float(_1023);
    if ((_946 & -5) == 51) {
      _1855 = saturate(((_1847 + _1846) + _1848) * 1.2f);  // [sem: expr_sat]
    } else {
      _1855 = 1.0f;  // [sem: expr_sat]
    }
    _1856 = float(_1019);
    _1862 = (0.7f / min(max(max(max(_1846, _1847), _1848), 0.01f), 0.7f)) * _1855;
    _1872 = (((_1862 * _1846) + -0.04f) * _1856) + 0.04f;
    _1873 = (((_1862 * _1847) + -0.04f) * _1856) + 0.04f;
    _1874 = (((_1862 * _1848) + -0.04f) * _1856) + 0.04f;
    _1876 = select(_990, 1.0f, float(_960.y));
    if (!_990) {
      _1881 = (half)(saturate((half)(1.0h - (half)(_960.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1881 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1882 = float(_1881);
    _1888 = or((_946 == 98), or((_946 == 108), (_1026 == 96)));
    if (!_1888) {
      bool __branch_chain_1889;
      if ((uint)((int)(_946) + (int)(-105)) < (uint)2) {
        _1896 = _189;
        __branch_chain_1889 = true;
      } else {
        if (!((uint)((int)(_946) + (int)(-11)) < (uint)9)) {
          _1896 = false;
          __branch_chain_1889 = true;
        } else {
          _1939 = 0.0h;
          _1940 = _946;
          _1941 = 0.0f;
          _1942 = 0.0f;
          _1943 = 0.0f;
          __branch_chain_1889 = false;
        }
      }
      if (__branch_chain_1889) {
        _1898 = or((_946 == 107), _1896);
        _1901 = select(_1898, 0.0f, _1019);
        if (or(_1898, (!_984))) {
          bool __defer_1902_1921 = false;
          if (!(_946 == 33)) {
            if (_946 == 53) {
              if (!((((int)((uint)((_453 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1902_1921 = true;
              } else {
                _1939 = _1901;
                _1940 = 51;
                _1941 = 0.0f;
                _1942 = 0.0f;
                _1943 = 0.0f;
              }
            } else {
              if (_946 == 54) {
                _1939 = _1901;
                _1940 = select(((((int)((uint)((_453 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _1941 = 0.0f;
                _1942 = 0.0f;
                _1943 = 0.0f;
              } else {
                _1939 = _1901;
                _1940 = _946;
                _1941 = 0.0f;
                _1942 = 0.0f;
                _1943 = 0.0f;
              }
            }
          } else {
            __defer_1902_1921 = true;
          }
          if (__defer_1902_1921) {
            _1924 = (uint)((_453 * 255.0f) + 0.5f);
            _1926 = ((uint)((uint)(_1924)) >> 5) & 7;
            if (!(_1926 == 0)) {
              _1933 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1926) + (int)(1)))];
              _1934 = _1933.x;
              _1935 = _1933.y;
              _1939 = _1901;
              _1940 = _946;
              _1941 = min((1.0f - _1935), _1934);
              _1942 = (((float)((uint)((uint)(_1924 & 31)))) * 0.032258064f);
              _1943 = _1934;
            } else {
              _1939 = _1901;
              _1940 = _946;
              _1941 = 0.0f;
              _1942 = 0.0f;
              _1943 = 0.0f;
            }
          }
        } else {
          _1939 = 0.0h;
          _1940 = 65;
          _1941 = 0.0f;
          _1942 = 0.0f;
          _1943 = 0.0f;
        }
      }
    } else {
      _1939 = 0.0h;
      _1940 = _946;
      _1941 = 0.0f;
      _1942 = 0.0f;
      _1943 = 0.0f;
    }
    _1944 = float(_1020);
    _1945 = max(0.1f, _1944);
    _1949 = (_423 * _423) + (_421 * _421);
    _1952 = sqrt(_1949 + (_422 * _422)) * 2.0f;
    [branch]
    if (_1020 < 0.099975586h) {
      _1961 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x);
    } else {
      _1961 = min(1000.0f, _1952);
    }
    _1964 = _nearFarProj.x;
    _1965 = _1964 / (_1961 + _125);
    _1967 = _projToPrevProj[0].x;
    _1968 = _projToPrevProj[1].x;
    _1969 = _projToPrevProj[3].x;
    _1971 = _projToPrevProj[0].y;
    _1972 = _projToPrevProj[1].y;
    _1973 = _projToPrevProj[3].y;
    _1975 = _projToPrevProj[0].z;
    _1976 = _projToPrevProj[1].z;
    _1977 = _projToPrevProj[3].z;
    _1979 = _projToPrevProj[0].w;
    _1980 = _projToPrevProj[1].w;
    _1981 = _projToPrevProj[3].w;
    _1983 = mad(_1971, _384, (_1967 * _382));
    _1987 = mad(_1972, _384, (_1968 * _382));
    _1991 = mad(_1973, _384, (_1969 * _382));
    _1993 = mad(_1977, _1965, _1991) + _1981;
    _2001 = mad(_1977, _116.x, _1991) + _1981;
    _2002 = (mad(_1975, _116.x, _1983) + _1979) / _2001;
    _2003 = (mad(_1976, _116.x, _1987) + _1980) / _2001;
    _2004 = _2002 - _382;
    _2005 = _2003 - _384;
    _2006 = ((mad(_1975, _1965, _1983) + _1979) / _1993) - _2002;
    _2007 = ((mad(_1976, _1965, _1987) + _1980) / _1993) - _2003;
    _2014 = _renderParams.y;
    _2016 = _1940 & -2;
    _2019 = (_1940 == 29);
    _2021 = select(or(_2019, or((_2016 == 24), (_2014 > 0.0f))), 1.0f, _1876);
    _2022 = _2021 * _355.x;
    _2023 = _2021 * _355.y;
    _2024 = _2021 * _355.z;
    _2025 = float(_1939);
    _2027 = _cavityParams.y;
    _2030 = min(max((_2027 + -1.0f), 0.0f), 2.0f);
    _2056 = saturate(saturate(1.0f - (((_2025 * _125) / max(0.001f, _1038)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2030 * 0.075f)) + max(0.02f, _1944)) + (saturate(_125 * 0.025f) * 0.1f)) * min(max((_125 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2025) * 0.75f)));
    if (_1940 == 64) {
      _2065 = ((saturate(_125 * 0.25f) * (_2056 + -0.39990234f)) + 0.39990234f);
    } else {
      _2065 = _2056;
    }
    _2067 = (_2030 * 16.0f) + 16.0f;
    _2073 = select((_2030 > 1.0f), 0.0f, saturate((1.0f / _2067) * (_125 - _2067)));
    if (_1940 == 105) {
      _2084 = 1.0f;
      _2088 = select((_1940 == 65), 0.0f, _2084);
    } else {
      if (!((uint)(_1940 & 24) > (uint)23)) {
        _2084 = select((_1940 == 107), 1.0f, ((_2073 + _2065) - (_2073 * _2065)));
        _2088 = select((_1940 == 65), 0.0f, _2084);
      } else {
        _2088 = 0.0f;
      }
    }
    _2090 = _lightingParams.y;
    _2094 = saturate(_125 * 0.0625f);  // [sem: expr_sat]
    _2098 = saturate(1.0f - (select((_2090 == 0.0f), 0.0f, _2088) * _2094)) * saturate(sqrt((_2007 * _2007) + (_2006 * _2006)));
    bool __defer_2087_2109 = false;
    if ((uint)_1940 > (uint)50) {
      if ((uint)_1940 < (uint)68) {
        if (or((_1940 == 52), (_2016 == 66))) {
          __defer_2087_2109 = true;
        } else {
          _2112 = _1945;
        }
      } else {
        _2112 = _1945;
      }
    } else {
      if (_2016 == 66) {
        __defer_2087_2109 = true;
      } else {
        _2112 = _1945;
      }
    }
    if (__defer_2087_2109) {
      _2112 = max(0.9f, _1945);
    }
    _2113 = _2112 * _2112;
    _2114 = _2113 * _2113;
    _2127 = (((_2114 * _1543) - _1543) * _1543) + 1.0f;
    _2128 = (((_2114 * _1567) - _1567) * _1567) + 1.0f;
    _2129 = (((_2114 * _1519) - _1519) * _1519) + 1.0f;
    _2130 = (((_2114 * _1495) - _1495) * _1495) + 1.0f;
    _2147 = select(_2019, 1.0f, saturate((_2114 / (_2127 * _2127)) * _1543));
    _2148 = select(_2019, 1.0f, saturate((_2114 / (_2128 * _2128)) * _1567));
    _2149 = select(_2019, 1.0f, saturate((_2114 / (_2129 * _2129)) * _1519));
    _2150 = select(_2019, 1.0f, saturate((_2114 / (_2130 * _2130)) * _1495));
    _2170 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1647, _1640, 0))).x) * saturate(_1597)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1137, _1640, 0))).x) * saturate(_1595))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1647, _1138, 0))).x) * saturate(_1599))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1137, _1138, 0))).x) * saturate(_1601));
    _2179 = 1.0f - _1038;
    _2186 = exp2(log2(saturate(max(((1.0f - _1945) * 0.75f), _2179))) * 0.1f);
    _2188 = (_1945 * _1945) + 1.001f;
    _2204 = select(_2019, 1.0f, saturate((_1690 * _1690) * exp2(((((_2098 * 40.0f) * ((_2186 + _2188) / (_2188 - _2186))) + 1.0f) * 0.5f) * log2(saturate(_1945 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_1940)) + (uint)(-12))) < (uint)9), or((_1465 != 0), (_1940 == 40)))) {
      _2218 = ((saturate(_125 * 0.005f) * (_2204 + -1.0f)) + 1.0f);
      _2219 = false;
      _2220 = max(0.25f, _2170);
    } else {
      _2218 = _2204;
      _2219 = true;
      _2220 = _2170;
    }
    _2221 = _1110 - _2004;
    _2222 = _1111 - _2005;
    _2224 = ((uint)((int)((uint)((uint)(_1940)) + (uint)(-51))) < (uint)17);
    if (or(_2224, and(_1060, _2219))) {
      _2237 = (31.0f - (saturate(sqrt((_2222 * _2222) + (_2221 * _2221)) * 200.0f) * 24.0f));
    } else {
      _2237 = 63.0f;
    }
    _2242 = (_1945 * 3.0f) * saturate(1.0f - (_2098 * 20.0f));
    if (_2224) {
      _2246 = max(3.0f, _2242);
    } else {
      _2246 = _2242;
    }
    _2256 = _renderParams.z;
    if (_2256 > 0.0f) {
      _2263 = saturate((_2098 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2263 = 0.0f;  // [sem: expr_sat]
    }
    _2264 = max(max(saturate(_1639), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2246, ((_2220 * _2218) * _2237)) + 1.0f)))))), _2263);
    _2265 = _1940 & 24;
    _2266 = (_2265 == 24);
    [branch]
    if (_2266) {
      _2273 = _bufferSizeAndInvSize.x;
      _2274 = _bufferSizeAndInvSize.y;
      _2277 = (_2273 * ((_2004 * 0.5f) + _113)) + -0.5f;
      _2278 = (_2274 * (_114 - (_2005 * 0.5f))) + -0.5f;
      _2281 = (int)(floor(_2277));
      _2282 = (int)(floor(_2278));
      _2283 = (float)((int)(_2281));
      _2284 = (float)((int)(_2282));
      _2285 = _2277 - _2283;
      _2286 = _2278 - _2284;
      _2287 = 1.0f - _2285;
      _2288 = 1.0f - _2286;
      _2289 = _2288 * _2287;
      _2290 = _2288 * _2285;
      _2291 = _2287 * _2286;
      _2292 = _2286 * _2285;
      [branch]
      if (_2019) {
        _2295 = _bufferSizeAndInvSize.w;
        _2298 = _bufferSizeAndInvSize.z;
        _2314 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2283 + 0.5f) * _2298), ((_2284 + 0.5f) * _2295)));
        _2321 = mad(_2314.w, 16777216, mad(_2314.z, 65536, mad(_2314.y, 256, _2314.x)));
        _2350 = saturate(((float)((bool)(and(((uint)(_2321 & 24) > (uint)23), ((_2321 & 127) != 24))))) * saturate((_2147 * _1461) * _2291));
        _2351 = saturate(((float)((bool)(and(((uint)(_2321 & 6144) > (uint)5888), ((_2321 & 32512) != 6144))))) * saturate((_2148 * _1462) * _2292));
        _2352 = saturate(((float)((bool)(and(((uint)(_2321 & 1572864) > (uint)1507328), ((_2321 & 8323072) != 1572864))))) * saturate((_2149 * _1463) * _2290));
        _2353 = saturate(((float)((bool)(and(((uint)(_2321 & 402653184) > (uint)385875968), ((_2321 & 2130706432) != 402653184))))) * saturate((_2150 * _1464) * _2289));
        _2378 = max(saturate(min(max(((_1025 / (((_125 * _125) * 0.005f) + 1.0f)) + (_2098 * 500.0f)), 0.03125f), 0.5f) + _2264), saturate(1.0f - dot(float4(_2350, _2351, _2352, _2353), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2379 = _2281;
        _2380 = _2282;
        _2381 = _2350;  // [sem: expr_sat]
        _2382 = _2351;  // [sem: expr_sat]
        _2383 = _2352;  // [sem: expr_sat]
        _2384 = _2353;  // [sem: expr_sat]
      } else {
        _2378 = (saturate((sqrt((_2005 * _2005) + (_2004 * _2004)) * 50.0f) + 0.125f) * 0.875f);
        _2379 = _2281;
        _2380 = _2282;
        _2381 = _2291;  // [sem: expr_sat]
        _2382 = _2292;  // [sem: expr_sat]
        _2383 = _2290;  // [sem: expr_sat]
        _2384 = _2289;  // [sem: expr_sat]
      }
    } else {
      _2378 = _2264;
      _2379 = _1137;
      _2380 = _1138;
      _2381 = saturate(_2147 * _1595);  // [sem: expr_sat]
      _2382 = saturate(_2148 * _1597);  // [sem: expr_sat]
      _2383 = saturate(_2149 * _1599);  // [sem: expr_sat]
      _2384 = saturate(_2150 * _1601);  // [sem: expr_sat]
    }
    _2385 = (uint)((uint)(_2380)) + (uint)(1);
    _2387 = __3__36__0__0__g_specularResultPrev.Load(int3(_2379, _2385, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2400 = ((float)((bool)(!(_2266 ^ ((half)(_2387.w) < 0.0h))))) * _2381;
    _2406 = (uint)((uint)(_2379)) + (uint)(1);
    _2407 = __3__36__0__0__g_specularResultPrev.Load(int3(_2406, _2385, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2420 = ((float)((bool)(!(_2266 ^ ((half)(_2407.w) < 0.0h))))) * _2382;
    _2430 = __3__36__0__0__g_specularResultPrev.Load(int3(_2406, _2380, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2443 = ((float)((bool)(!(_2266 ^ ((half)(_2430.w) < 0.0h))))) * _2383;
    _2453 = __3__36__0__0__g_specularResultPrev.Load(int3(_2379, _2380, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2466 = ((float)((bool)(!(_2266 ^ ((half)(_2453.w) < 0.0h))))) * _2384;
    _2484 = -0.0f - min(0.0f, (-0.0f - ((((_2400 * float(_2387.x)) + (_2420 * float(_2407.x))) + (_2443 * float(_2430.x))) + (_2466 * float(_2453.x)))));
    _2485 = -0.0f - min(0.0f, (-0.0f - ((((_2400 * float(_2387.y)) + (_2420 * float(_2407.y))) + (_2443 * float(_2430.y))) + (_2466 * float(_2453.y)))));
    _2486 = -0.0f - min(0.0f, (-0.0f - ((((_2400 * float(_2387.z)) + (_2420 * float(_2407.z))) + (_2443 * float(_2430.z))) + (_2466 * float(_2453.z)))));
    _2495 = max(_2378, select(_2224, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1876) - _1882) * 2.0f))) * 0.25f)));
    if (_2014 == 0.0f) {
      if (and((_1940 != 52), and((_2265 != 24), (_2016 != 66)))) {
        _2504 = dot(float3(_2484, _2485, _2486), float3(0.212671f, 0.71516f, 0.072169f));
        _2505 = dot(float3(_2022, _2023, _2024), float3(0.212671f, 0.71516f, 0.072169f));
        _2507 = 1.0f / max(1e-06f, _2505);
        _2514 = ((min(_2504, _1695.z) / max(1e-09f, _2504)) * _1700) + saturate(1.0f - _1700);
        _2546 = max(max(max(_2495, ((_1700 * 0.5f) * saturate((((_1944 * 1000.0f) * _2098) * ((float(1.0h / ((half)(8.0h - ((half)(_1020 * 7.0h))))) * _1695.z) - _2504)) / max(1e-06f, _1695.z)))), (saturate(((_2504 - _2505) * _2098) * _2507) * 0.875f)), (saturate((_2504 - (_2505 * 4.0f)) * _2507) * 0.25f));
        _2547 = (_2514 * _2484);
        _2548 = (_2514 * _2485);
        _2549 = (_2514 * _2486);
      } else {
        _2546 = _2495;
        _2547 = _2484;
        _2548 = _2485;
        _2549 = _2486;
      }
    } else {
      _2546 = _2495;
      _2547 = _2484;
      _2548 = _2485;
      _2549 = _2486;
    }
    _2552 = _temporalReprojectionParams.w;
    _2554 = _environmentLightingHistory[1].w;
    _2561 = dot(float4(_2400, _2420, _2443, _2466), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2565 = (1.0f / max(((_2094 * 0.000999f) + 1e-06f), _2561)) * (1.0f - saturate(max(min(0.875f, _2546), (_2554 + _2552))));
    _2566 = _2565 * _1769;
    _2573 = saturate(1.0f - (_2565 * _2561));  // [sem: expr_sat]
    _2581 = (_2573 * max(0.001f, _1882)) - (_2565 * min(0.0f, (-0.0f - ((((_2400 * abs(float(_2387.w))) + (_2420 * abs(float(_2407.w)))) + (_2443 * abs(float(_2430.w)))) + (_2466 * abs(float(_2453.w)))))));
    _2591 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2566 * _2547) + (_2573 * _2022)))));
    _2592 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2566 * _2548) + (_2573 * _2023)))));
    _2593 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2566 * _2549) + (_2573 * _2024)))));
    __3__38__0__1__g_specularResultUAV[int2(_103, _105)] = float4((half)(half(_2591)), (half)(half(_2592)), (half)(half(_2593)), (half)(half(select(_2266, (-0.0f - _2581), _2581))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_103, _105)] = saturate((_2220 * 0.984375f) + 0.015625f);
    _2605 = select(_2266, 0.0f, _2581);
    _2610 = float(half(lerp(_2605, 1.0f, _1944)));
    _2611 = (_2016 == 64);
    _2613 = ((int)(uint)(_190)) ^ 1;
    if ((((int)(uint)(_2611)) & _2613) == 0) {
      _2630 = saturate(exp2((_2610 * _2610) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2620 = _cavityParams.z;
      _2630 = select((_2620 > 0.0f), select(_190, 0.0f, _452), 1.0f);  // [sem: expr_sat]
    }
    _2632 = _cavityParams.x;
    _2633 = (_2632 == 0.0f);
    _2634 = select(_2633, 1.0f, _2630);
    _2635 = float(_208);
    _2636 = float(_209);
    _2637 = float(_210);
    if (_2611) {
      _2643 = (_2634 * _1872);
      _2644 = (_2634 * _1873);
      _2645 = (_2634 * _1874);
    } else {
      _2643 = _1872;
      _2644 = _1873;
      _2645 = _1874;
    }
    _2647 = _1846 * 0.875f;
    _2648 = _1847 * 0.875f;
    _2649 = _1848 * 0.875f;
    bool __defer_2642_2763 = false;
    if (!(_1940 == 37)) {
      _2651 = (_1940 == 54);
      _2652 = select(_2651, _2647, _2643);
      _2653 = select(_2651, _2648, _2644);
      _2654 = select(_2651, _2649, _2645);
      if (or((_1940 == 52), (_2016 == 66))) {
        _2669 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_943, _944, _945), float3(_426, _427, _428)))))), (1.0f - max(0.75f, (_2610 * 2.0f)))), 0.0f);
        _2675 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1038), (1.0f - _2610)), 0.0f);
        _2682 = ((_2675.x - _2669.x) * _941) + _2669.x;
        _2683 = ((_2675.y - _2669.y) * _941) + _2669.y;
        _2685 = (_2682 * 0.01f) + _2683;
        _2852 = _2682;
        _2853 = _2683;
        _2854 = _2685;
        _2855 = _2685;
        _2856 = _2685;
      } else {
        if ((uint)((int)((uint)((uint)(_1940)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2636) > 0.99f)) {
            _2693 = -0.0f - _2637;
            _2695 = rsqrt(dot(float3(_2693, 0.0f, _2635), float3(_2693, 0.0f, _2635)));  // [sem: invLength]
            _2699 = (_2695 * _2693);
            _2700 = (_2695 * _2635);
          } else {
            _2699 = 1.0f;
            _2700 = 0.0f;
          }
          _2702 = -0.0f - (_2636 * _2700);
          _2705 = (_2700 * _2635) - (_2699 * _2637);
          _2706 = _2699 * _2636;
          _2708 = rsqrt(dot(float3(_2702, _2705, _2706), float3(_2702, _2705, _2706)));  // [sem: invLength]
          _2713 = _viewPos.x;
          _2714 = _viewPos.y;
          _2715 = _viewPos.z;
          _2716 = _2713 + _421;
          _2717 = _2714 + _422;
          _2718 = _2715 + _423;
          _2723 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2699, 0.0f, _2700), float3(_2716, _2717, _2718)), dot(float3((_2708 * _2702), (_2705 * _2708), (_2708 * _2706)), float3(_2716, _2717, _2718))), 0.0f);
          _2727 = _2723.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2728 = _2723.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2729 = _2723.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2731 = rsqrt(dot(float3(_2727, _2728, _2729), float3(_2727, _2728, _2729)));  // [sem: invLength]
          _2735 = (_2727 * _2731) + _378;
          _2736 = (_2728 * _2731) + _379;
          _2737 = (_2729 * _2731) + _380;
          _2739 = rsqrt(dot(float3(_2735, _2736, _2737), float3(_2735, _2736, _2737)));  // [sem: invLength]
          _2752 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1038), (1.0f - _2610)), 0.0f);
          _2759 = _2752.y + (exp2(log2(saturate(dot(float3(_1030, _1031, _1032), float3((_2735 * _2739), (_2736 * _2739), (_2737 * _2739))))) * 32.0f) * 2.5f);
          _2852 = _2752.x;
          _2853 = _2752.y;
          _2854 = (_2759 + (_2752.x * _2652));
          _2855 = (_2759 + (_2752.x * _2653));
          _2856 = (_2759 + (_2752.x * _2654));
        } else {
          _2764 = _2652;
          _2765 = _2653;
          _2766 = _2654;
          __defer_2642_2763 = true;
        }
      }
    } else {
      _2764 = _2647;
      _2765 = _2648;
      _2766 = _2649;
      __defer_2642_2763 = true;
    }
    if (__defer_2642_2763) {
      bool __defer_2763_2834 = false;
      if (_2611) {
        if (_1940 == 65) {
          _2835 = _2764;
          _2836 = _2765;
          _2837 = _2766;
          __defer_2763_2834 = true;
        } else {
          _2772 = min(0.99f, _1038);
          _2777 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2772, saturate(1.0f - (_2610 * 1.33f))), 0.0f);
          _2782 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2772, saturate(1.0f - (_2610 * 0.47998047f))), 0.0f);
          _2786 = (_2782.x + _2777.x) * 0.5f;
          _2788 = (_2782.y + _2777.y) * 0.5f;
          _2852 = _2786;
          _2853 = _2788;
          _2854 = ((_2786 * _2764) + _2788);
          _2855 = ((_2786 * _2765) + _2788);
          _2856 = ((_2786 * _2766) + _2788);
        }
      } else {
        if (or((_1940 == 33), (_1940 == 53))) {
          _2805 = max(dot(float3(_1846, _1847, _1848), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2809 = sqrt(_1846) - _2805;
          _2810 = sqrt(_1847) - _2805;
          _2811 = sqrt(_1848) - _2805;
          _2818 = saturate(1.0f - (pow(_1038, 4.0f)));  // [sem: expr_sat]
          _2835 = ((((_2809 * _1941) + _2805) + (_2818 * (_2809 * (_1943 - _1941)))) * _1942);
          _2836 = ((((_2810 * _1941) + _2805) + ((_2810 * (_1943 - _1941)) * _2818)) * _1942);
          _2837 = ((((_2811 * _1941) + _2805) + ((_2811 * (_1943 - _1941)) * _2818)) * _1942);
        } else {
          _2835 = _2764;
          _2836 = _2765;
          _2837 = _2766;
        }
        __defer_2763_2834 = true;
      }
      if (__defer_2763_2834) {
        _2842 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1038), (1.0f - _2610)), 0.0f);
        _2852 = _2842.x;
        _2853 = _2842.y;
        _2854 = ((_2842.x * _2835) + _2842.y);
        _2855 = ((_2842.x * _2836) + _2842.y);
        _2856 = ((_2842.x * _2837) + _2842.y);
      }
    }
    _2859 = select(or(_2611, _2266), 1.0f, _2634) * _1768;
    _2861 = (_2854 * _2591) * _2859;
    _2863 = (_2855 * _2592) * _2859;
    _2865 = (_2856 * _2593) * _2859;
    _2866 = _1836 * _1768;
    _2867 = _1837 * _1768;
    _2868 = _1838 * _1768;
    bool __defer_2851_3126 = false;
    if (or(_1261, _990)) {
      _3127 = _1019;
      _3128 = _1020;
      _3129 = _1021;
      _3130 = _1022;
      _3131 = _1023;
      _3132 = _2605;
      __defer_2851_3126 = true;
    } else {
      if (!or((_946 == 6), or((_1026 == 106), or(((uint)((int)(_946) + (int)(-27)) < (uint)2), or((_946 == 105), (_946 == 26)))))) {
        if (!(_946 == 7)) {
          _2889 = exp2(log2(_2605) * (saturate(_125 * 0.03125f) + 1.0f));
          _2891 = _viewPos.x;
          _2892 = _viewPos.y;
          _2893 = _viewPos.z;
          _2899 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f);
          bool __branch_chain_2883;
          if (or((_946 == 15), or((_1026 == 12), ((_946 & -4) == 16)))) {
            _2918 = false;
            _2919 = true;
            __branch_chain_2883 = true;
          } else {
            if (!((uint)_946 > (uint)10)) {
              _2918 = true;
              _2919 = false;
              __branch_chain_2883 = true;
            } else {
              if ((uint)_946 < (uint)20) {
                _2918 = false;
                _2919 = false;
                __branch_chain_2883 = true;
              } else {
                if (!(_946 == 97)) {
                  _2918 = (_946 != 107);
                  _2919 = false;
                  __branch_chain_2883 = true;
                } else {
                  _3116 = _1856;
                  _3117 = _1944;
                  _3118 = _1846;
                  _3119 = _1847;
                  _3120 = _1848;
                  __branch_chain_2883 = false;
                }
              }
            }
          }
          if (__branch_chain_2883) {
            if (_2899.w < 1.0f) {
              _2923 = _weatherCheckFlag;
              if ((_2923 & 5) == 5) {
                if (_2899.y < 1.0f) {
                  _2929 = (_946 == 36);
                  if (!_2929) {
                    _2932 = _climateTextureSize.x;
                    _2933 = _climateTextureSize.y;
                    _2939 = _climateTextureOnePixelMeter.x;
                    _2940 = _climateTextureOnePixelMeter.y;
                    _2951 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2932) >> 1))) + ((_2891 + _421) / _2939)) / ((float)((int)(_2932)))), (1.0f - ((((float)((int)((int)(_2933) >> 1))) + ((_2893 + _423) / _2940)) / ((float)((int)(_2933)))))), 0.0f);
                    _2957 = _2951.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2958 = _2951.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2959 = _2951.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2960 = _2951.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2957 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2958 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2959 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2960 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2962 = _paramGlobalSand.x;
                  _2964 = _paramGlobalSand.y;
                  _2967 = 1.0f - saturate(((_2892 + _422) - _2962) / _2964);
                  if (!(_2967 <= 0.0f)) {
                    _2970 = saturate(_2889);  // [sem: _2889_sat]
                    _2983 = ((_2958 * 0.33951f) + (_2957 * 0.61312f)) + (_2959 * 0.04737f);
                    _2984 = ((_2958 * 0.91636f) + (_2957 * 0.0702f)) + (_2959 * 0.01345f);
                    _2985 = ((_2958 * 0.10958f) + (_2957 * 0.02062f)) + (_2959 * 0.8698f);
                    _2990 = select(_2919, 1.0f, ((float)((bool)(saturate(dot(float3(_378, _379, _380), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2992 = _enableSandAO;
                    bool __defer_2969_3025 = false;
                    if (_2992 == 1) {
                      _2995 = 1.0f - _2899.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2929) {
                        _3026 = ((((_2995 * 10.0f) * _2960) * _2967) * _2970);
                        __defer_2969_3025 = true;
                      } else {
                        _3006 = saturate(_2960 + -0.5f);  // [sem: expr_sat]
                        _3029 = _2983;
                        _3030 = _2984;
                        _3031 = _2985;
                        _3032 = ((((_3006 * 2.0f) * max((_2990 * _2899.x), min((_2970 * ((_2899.x * 7.0f) + 3.0f)), (_3006 * 40.0f)))) + (((_2995 * 10.0f) * _2970) * saturate((0.5f - _2960) * 2.0f))) * _2967);
                      }
                    } else {
                      _3024 = ((_2967 * _2960) * _2899.x) * _2990;
                      if (_2929) {
                        _3026 = _3024;
                        __defer_2969_3025 = true;
                      } else {
                        _3029 = _2983;
                        _3030 = _2984;
                        _3031 = _2985;
                        _3032 = _3024;  // [sem: _3026_sat]
                      }
                    }
                    if (__defer_2969_3025) {
                      _3029 = _2983;
                      _3030 = _2984;
                      _3031 = _2985;
                      _3032 = saturate(_3026);  // [sem: _3026_sat]
                    }
                  } else {
                    _3029 = 0.0f;
                    _3030 = 0.0f;
                    _3031 = 0.0f;
                    _3032 = 0.0f;  // [sem: _3026_sat]
                  }
                  _3036 = ((1.0f - _2899.w) * (1.0f - _2899.y)) * _3032;
                  _3037 = (_3036 > 0.0001f);
                  if (_3037) {
                    if (_2919) {
                      _3040 = saturate(_3036);  // [sem: _3036_sat]
                      _3067 = (((sqrt(_3029 * _1846) - _1846) * _3040) + _1846);
                      _3068 = (((sqrt(_3030 * _1847) - _1847) * _3040) + _1847);
                      _3069 = (((sqrt(_3031 * _1848) - _1848) * _3040) + _1848);
                    } else {
                      _3067 = ((_3036 * (_3029 - _1846)) + _1846);
                      _3068 = ((_3036 * (_3030 - _1847)) + _1847);
                      _3069 = ((_3036 * (_3031 - _1848)) + _1848);
                    }
                  } else {
                    _3067 = _1846;
                    _3068 = _1847;
                    _3069 = _1848;
                  }
                  if (and(_2929, _3037)) {
                    if (_2919) {
                      _3084 = (((sqrt(_1944 * 0.25f) - _1944) * saturate(_3036)) + _1944);
                      _3085 = _3067;
                      _3086 = _3068;
                      _3087 = _3069;
                    } else {
                      _3084 = ((_3036 * (0.25f - _1944)) + _1944);
                      _3085 = _3067;
                      _3086 = _3068;
                      _3087 = _3069;
                    }
                  } else {
                    _3084 = _1944;
                    _3085 = _3067;
                    _3086 = _3068;
                    _3087 = _3069;
                  }
                } else {
                  _3084 = _1944;
                  _3085 = _1846;
                  _3086 = _1847;
                  _3087 = _1848;
                }
                _3088 = saturate(_3085);  // [sem: _3085_sat]
                _3089 = saturate(_3086);  // [sem: _3086_sat]
                _3090 = saturate(_3087);  // [sem: _3087_sat]
                _3095 = (_3084 * (1.0f - _2889)) + _2889;
                _3098 = ((_3084 - _3095) * _2899.y) + _3095;
                _3105 = (((_2889 * _2889) * _2899.z) * ((float)((bool)(_2918)))) * saturate(dot(float3(_378, _379, _380), float3(0.0f, 1.0f, 0.0f)));
                _3106 = _3105 * -0.5f;
                _3116 = (_1856 - (_2889 * _1856));
                _3117 = (_3098 - (_3105 * _3098));
                _3118 = ((_3106 * _3088) + _3088);
                _3119 = ((_3106 * _3089) + _3089);
                _3120 = ((_3106 * _3090) + _3090);
              } else {
                _3116 = _1856;
                _3117 = _1944;
                _3118 = _1846;
                _3119 = _1847;
                _3120 = _1848;
              }
            } else {
              _3116 = _1856;
              _3117 = _1944;
              _3118 = _1846;
              _3119 = _1847;
              _3120 = _1848;
            }
          }
          _3127 = (half)(half(_3116));
          _3128 = (half)(half(_3117));
          _3129 = (half)(half(_3118));
          _3130 = (half)(half(_3119));
          _3131 = (half)(half(_3120));
          _3132 = _2889;
        } else {
          _3127 = _1019;
          _3128 = _1020;
          _3129 = _1021;
          _3130 = _1022;
          _3131 = _1023;
          _3132 = _2605;
        }
        __defer_2851_3126 = true;
      } else {
        _3138 = _2605;
        _3139 = _1021;
        _3140 = _1022;
        _3141 = _1023;
        _3142 = _1020;
        _3143 = _1019;
        _3144 = _2866;
        _3145 = _2867;
        _3146 = _2868;
        _3147 = 0.0f;
        _3148 = 0.0f;
        _3149 = 0.0f;
      }
    }
    if (__defer_2851_3126) {
      if (_1029) {
        _3138 = _3132;
        _3139 = _3129;
        _3140 = _3130;
        _3141 = _3131;
        _3142 = _3128;
        _3143 = _3127;
        _3144 = 0.0f;
        _3145 = 0.0f;
        _3146 = 0.0f;
        _3147 = (_2866 * _947);
        _3148 = (_2867 * _948);
        _3149 = (_2868 * _949);
      } else {
        _3138 = _3132;
        _3139 = _3129;
        _3140 = _3130;
        _3141 = _3131;
        _3142 = _3128;
        _3143 = _3127;
        _3144 = _2866;
        _3145 = _2867;
        _3146 = _2868;
        _3147 = 0.0f;
        _3148 = 0.0f;
        _3149 = 0.0f;
      }
    }
    _3151 = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_990) {
      _3158 = __3__36__0__0__g_sceneNormal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3174 = min(1.0f, ((((float)((uint)((uint)(_3158.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3175 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3158.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3176 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3158.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3178 = rsqrt(dot(float3(_3174, _3175, _3176), float3(_3174, _3175, _3176)));  // [sem: invLength]
      _3186 = (half)(half(_3178 * _3174));
      _3187 = (half)(half(_3178 * _3175));
      _3188 = (half)(half(_3178 * _3176));
    } else {
      _3186 = _323;
      _3187 = _324;
      _3188 = _325;
    }
    _3190 = _sunDirection.y;
    _3191 = (_3190 > 0.0f);
    bool __branch_chain_3185;
    if (_3191) {
      __branch_chain_3185 = true;
    } else {
      _3194 = _moonDirection.y;
      if (_3190 > _3194) {
        __branch_chain_3185 = true;
      } else {
        __branch_chain_3185 = false;
      }
    }
    if (__branch_chain_3185) {
      _3197 = _sunDirection.x;
      _3198 = _sunDirection.z;
      _3203 = _3197;
      _3204 = _3190;
      _3205 = _3198;
    } else {
      _3200 = _moonDirection.x;
      _3201 = _moonDirection.z;
      _3203 = _3200;
      _3204 = _3194;
      _3205 = _3201;
    }
    bool __defer_3202_3210 = false;
    if (_3191) {
      __defer_3202_3210 = true;
    } else {
      _3208 = _moonDirection.y;
      if (_3190 > _3208) {
        __defer_3202_3210 = true;
      } else {
        _3246 = _precomputedAmbient7.w;
        _3248 = _underwaterLightExtinction;
        if (!(_3248 == 0.0f)) {
          _3252 = _atmosphereSeaBaseline;
          _3254 = _viewPos.y;
          _3255 = _underwaterExtinctionStartDepth;
          _3258 = _underwaterExtinctionEndDepth;
          _3263 = saturate(((_3252 - _3255) - _3254) / (_3258 - _3255));  // [sem: expr_sat]
        } else {
          _3263 = 0.0f;  // [sem: expr_sat]
        }
        _3265 = _underwatertExtinctionScale.x;
        _3270 = _exposure0.x;
        _3272 = _inverseExposureBoostMax;
        _3278 = _moonDirection.x;
        _3279 = _moonDirection.z;
        _3280 = _sunDirection.x;
        _3281 = _sunDirection.z;
        _3287 = ((exp2(((-0.0f - ((_3248 * _3263) * _3265)) / min(_3272, max(1.0f, _3270))) * 1.442695f) * _3246) * (0.5f - (dot(float3(_3280, _3190, _3281), float3(_3278, _3208, _3279)) * 0.5f)));
      }
    }
    if (__defer_3202_3210) {
      _3212 = _precomputedAmbient7.y;
      _3214 = _underwaterLightExtinction;
      if (!(_3214 == 0.0f)) {
        _3218 = _atmosphereSeaBaseline;
        _3220 = _viewPos.y;
        _3221 = _underwaterExtinctionStartDepth;
        _3224 = _underwaterExtinctionEndDepth;
        _3229 = saturate(((_3218 - _3221) - _3220) / (_3224 - _3221));  // [sem: expr_sat]
      } else {
        _3229 = 0.0f;  // [sem: expr_sat]
      }
      _3231 = _underwatertExtinctionScale.x;
      _3236 = _exposure0.x;
      _3238 = _inverseExposureBoostMax;
      _3287 = (exp2(((-0.0f - ((_3214 * _3229) * _3231)) / min(_3238, max(1.0f, _3236))) * 1.442695f) * _3212);
    }
    _3289 = _earthRadius;
    _3291 = _viewPos.x;
    _3292 = _viewPos.y;
    _3293 = _viewPos.z;
    _3294 = _3291 + _421;
    _3295 = _3292 + _422;
    _3296 = _3295 + _3289;
    _3297 = _3293 + _423;
    _3303 = sqrt(((_3294 * _3294) + (_3296 * _3296)) + (_3297 * _3297));
    _3308 = dot(float3((_3294 / _3303), (_3296 / _3303), (_3297 / _3303)), float3(_3203, _3204, _3205));
    _3310 = _atmosphereThickness;
    _3314 = min(max(((_3303 - _3289) / _3310), 16.0f), (_3310 + -16.0f));
    _3322 = max(_3314, 0.0f);
    _3329 = (-0.0f - sqrt((_3322 + (_3289 * 2.0f)) * _3322)) / (_3322 + _3289);
    if (_3308 > _3329) {
      _3352 = ((exp2(log2(saturate((_3308 - _3329) / (1.0f - _3329))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3352 = ((exp2(log2(saturate((_3329 - _3308) / (_3329 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3357 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3314 + -16.0f) / (_3310 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3352), 0.0f);
    _3361 = _rayleighScatteringColor;
    _3374 = _mieAerosolDensity;
    _3375 = _mieAerosolAbsorption;
    _3379 = ((_3357.y * 2e-05f) * _3374) * (_3375 + 1.0f);
    _3381 = _ozoneRatio;
    _3397 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3361)) >> 16) & 255)))) * 1.9607843e-07f) + (_3381 * 2.0556001e-06f)) * _3357.x) + _3379) * -1.442695f);
    _3398 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3361)) >> 8) & 255)))) * 1.9607843e-07f) + (_3381 * 4.9788005e-06f)) * _3357.x) + _3379) * -1.442695f);
    _3399 = exp2(((((_3381 * 2.1360002e-07f) + (((float)((uint)((uint)(_3361 & 255)))) * 1.9607843e-07f)) * _3357.x) + _3379) * -1.442695f);
    _3415 = sqrt(_1949);
    _3417 = _cloudAltitude;
    _3423 = (_3417 - (max(((_3415 * _3415) + -400000.0f), 0.0f) * 1e-06f)) - _3292;
    _3431 = _cloudThickness;
    _3435 = (_3431 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3204 > 0.0f))) - (int)((int)(uint)((int)(_3204 < 0.0f)))))) * 0.5f))) + _3423;
    if (_422 < _3423) {
      _3438 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3203, _3204, _3205));
      _3444 = select((abs(_3438) < 1e-08f), 1e+08f, ((_3435 - dot(float3(0.0f, 1.0f, 0.0f), float3(_421, _422, _423))) / _3438));
      _3450 = ((_3444 * _3203) + _421);
      _3451 = _3435;
      _3452 = ((_3444 * _3205) + _423);
    } else {
      _3450 = _421;
      _3451 = _422;
      _3452 = _423;
    }
    _3463 = _cloudScatteringCoefficient;
    _3464 = _distanceScale;
    _3472 = saturate(abs(_3204) * 4.0f);  // [sem: expr_sat]
    _3474 = (_3472 * _3472) * exp2(((_3464 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3450 * 5e-05f) + 0.5f), ((_3451 - _3423) / _3431), ((_3452 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3463 / _3464));
    _3481 = ((1.0f - _3474) * saturate(((_422 - _3431) - _3423) * 0.1f)) + _3474;
    _3482 = _3481 * (((_3398 * 0.33951f) + (_3397 * 0.61312f)) + (_3399 * 0.04737f));
    _3483 = _3481 * (((_3398 * 0.91636f) + (_3397 * 0.0702f)) + (_3399 * 0.01345f));
    _3484 = _3481 * (((_3398 * 0.10958f) + (_3397 * 0.02062f)) + (_3399 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3500 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3482 * _3287)
                : ((((_3482 * 0.61312f) + (_3483 * 0.33951f)) + (_3484 * 0.04737f)) * _3287);
    _3501 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3483 * _3287)
                : ((((_3482 * 0.0702f) + (_3483 * 0.91636f)) + (_3484 * 0.01345f)) * _3287);
    _3502 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3484 * _3287)
                : ((((_3482 * 0.02062f) + (_3483 * 0.10958f)) + (_3484 * 0.8698f)) * _3287);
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
          float3(_3500, _3501, _3502), DawnDuskFactor(_sunDirection.y));
      _3500 = _rndx_dd_direct.x;
      _3501 = _rndx_dd_direct.y;
      _3502 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3191 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3500, _3501, _3502), _sunDirection.y, _rndx_purkinje_is_moon);
      _3500 = _rndx_purkinje_light.x;
      _3501 = _rndx_purkinje_light.y;
      _3502 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3504 = _lightingParams.x;
    _3506 = _renderParams2.w;
    _3508 = float(_960.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3509 = float(_3151.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3510 = float(_3151.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3511 = float(_3151.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3512 = float(_3139);
    _3513 = float(_3140);
    _3514 = float(_3141);
    if (!_1888) {
      _3520 = and(_189, ((uint)((int)(_946) + (int)(-105)) < (uint)2));
    } else {
      _3520 = true;
    }
    _3522 = float(max(0.010002136h, _3142));
    _3523 = float(_3143);
    _3526 = (_946 == 107);
    _3529 = or(_984, or(((uint)((int)(_946) + (int)(-11)) < (uint)9), or(_3526, _3520)));
    if (or((_1026 == 26), or((_946 == 105), (_946 == 28)))) {
      _3541 = true;
      _3543 = _3541;
      _3544 = _3526;
    } else {
      _3538 = (_946 == 106);
      if (!(_946 == 19)) {
        _3541 = _3538;
        _3543 = _3541;
        _3544 = _3526;
      } else {
        _3543 = _3538;
        _3544 = true;
      }
    }
    _3551 = float(_3186);
    _3552 = float(_3187);
    _3553 = float(_3188);
    _3555 = __3__36__0__0__g_sceneDecalMask.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_946 == 97) {
      _3567 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3555.x)) >> 2)))) * 0.015873017f);
      _3568 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3555.x) & 2)))) >> 1) + (int)(97));
      _3569 = 0.0f;
      _3570 = 0.0f;
      _3571 = 0.0f;
      _3572 = 0.0f;
    } else {
      _3567 = select(_3529, _3523, 0.0f);
      _3568 = _946;
      _3569 = _499;
      _3570 = _500;
      _3571 = _501;
      _3572 = _502;
    }
    _3575 = (_3568 == 40);
    _3579 = float(saturate(_209));
    _3580 = _3579 * _3579;
    _3581 = _3580 * _3580;
    _3582 = _3581 * _3581;
    _3584 = _bufferSizeAndInvSize.z;
    _3585 = _bufferSizeAndInvSize.w;
    _3593 = ((_3582 * _3582) * select(or(or((_946 == 29), or(_3543, _3544)), _3575), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3584 * _108), (_3585 * _109)), 0.0f))).y);
    _3598 = _3551 - (_3593 * _3551);
    _3599 = (_3593 * (1.0f - _3552)) + _3552;
    _3600 = _3553 - (_3593 * _3553);
    _3602 = rsqrt(dot(float3(_3598, _3599, _3600), float3(_3598, _3599, _3600)));  // [sem: invLength]
    _3603 = _3598 * _3602;
    _3604 = _3599 * _3602;
    _3605 = _3600 * _3602;
    _3606 = (_3568 == 37);
    if (!_3606) {
      _3610 = select(or(_3529, (_3568 == 54)), 0.0f, _3523);
      if ((_3568 & -5) == 51) {
        _3619 = _3610;
        _3620 = saturate(((_3513 + _3512) + _3514) * 1.2f);  // [sem: expr_sat]
      } else {
        _3619 = _3610;
        _3620 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3619 = 0.0f;
      _3620 = 1.0f;  // [sem: expr_sat]
    }
    _3626 = (0.7f / min(max(max(max(_3512, _3513), _3514), 0.01f), 0.7f)) * _3620;
    _3636 = (((_3626 * _3512) + -0.04f) * _3619) + 0.04f;
    _3637 = (((_3626 * _3513) + -0.04f) * _3619) + 0.04f;
    _3638 = (((_3626 * _3514) + -0.04f) * _3619) + 0.04f;
    _3639 = float(_3142);
    _3640 = _3568 & -2;
    _3641 = (_3640 == 64);
    _3644 = ((((int)(uint)(_3641)) & _2613) == 0);
    if (_3644) {
      _3657 = saturate(exp2((_3639 * _3639) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3647 = _cavityParams.z;
      _3657 = select((_3647 > 0.0f), select(_190, 0.0f, _452), 1.0f);  // [sem: expr_sat]
    }
    _3658 = select(_2633, 1.0f, _3657);
    if (_3641) {
      _3664 = (_3658 * _3636);
      _3665 = (_3658 * _3637);
      _3666 = (_3658 * _3638);
    } else {
      _3664 = _3636;
      _3665 = _3637;
      _3666 = _3638;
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
    float _rndx_spec_rough = _3522;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3603, _3604, _3605), _3522, SPECULAR_AA);
    }
    _3667 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3668 = _3667 * _3667;
    _3670 = ((uint)((int)(_3568) + (int)(-97)) < (uint)2);
    _3672 = select(_3670, 0.5f, (_3522 * 0.60009766f));
    _3673 = _3672 * _3672;
    _3674 = _3673 * _3673;
    _3675 = (_3568 == 108);
    _3678 = (_3568 == 98);
    bool __defer_3663_3691 = false;
    if (!or(_3678, or(_3675, (_3640 == 96)))) {
      if ((uint)((int)(_3568) + (int)(-105)) < (uint)2) {
        _3692 = _189;
        __defer_3663_3691 = true;
      } else {
        if ((uint)_3568 > (uint)11) {
          if (!or(((uint)_3568 < (uint)21), (_3568 == 107))) {
            _3692 = false;
            __defer_3663_3691 = true;
          } else {
            _3695 = false;
            _3696 = true;
          }
        } else {
          if (!(_3568 == 6)) {
            _3692 = false;
            __defer_3663_3691 = true;
          } else {
            _3695 = false;
            _3696 = true;
          }
        }
      }
    } else {
      _3692 = true;
      __defer_3663_3691 = true;
    }
    if (__defer_3663_3691) {
      _3695 = _3692;
      _3696 = (_3568 == 7);
    }
    _3701 = exp2(log2(float(_3151.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3694;
    if (_3191) {
      __branch_chain_3694 = true;
    } else {
      _3704 = _moonDirection.y;
      if (_3190 > _3704) {
        __branch_chain_3694 = true;
      } else {
        __branch_chain_3694 = false;
      }
    }
    if (__branch_chain_3694) {
      _3707 = _sunDirection.x;
      _3708 = _sunDirection.z;
      _3713 = _3707;
      _3714 = _3190;
      _3715 = _3708;
    } else {
      _3710 = _moonDirection.x;
      _3711 = _moonDirection.z;
      _3713 = _3710;
      _3714 = _3704;
      _3715 = _3711;
    }
    _3716 = _3500 * _3504;
    _3717 = _3501 * _3504;
    _3718 = _3502 * _3504;
    _3719 = _3713 - _426;
    _3720 = _3714 - _427;
    _3721 = _3715 - _428;
    _3723 = rsqrt(dot(float3(_3719, _3720, _3721), float3(_3719, _3720, _3721)));  // [sem: invLength]
    _3724 = _3723 * _3719;
    _3725 = _3723 * _3720;
    _3726 = _3723 * _3721;
    _3727 = dot(float3(float(select(_984, _208, _3186)), float(select(_984, _209, _3187)), float(select(_984, _210, _3188))), float3(_3713, _3714, _3715));
    _3728 = dot(float3(_3603, _3604, _3605), float3(_3713, _3714, _3715));
    _3730 = saturate(dot(float3(_3603, _3604, _3605), float3(_1030, _1031, _1032)));  // [sem: expr_sat]
    _3732 = saturate(dot(float3(_3603, _3604, _3605), float3(_3724, _3725, _3726)));  // [sem: expr_sat]
    _3733 = dot(float3(_1030, _1031, _1032), float3(_3724, _3725, _3726));
    _3735 = saturate(dot(float3(_3713, _3714, _3715), float3(_3724, _3725, _3726)));  // [sem: expr_sat]
    _3736 = (_3640 == 66);
    _3737 = (_3568 == 52);
    _3738 = or(_3737, _3736);
    bool __defer_3712_4062 = false;
    if (_3738) {
      _3740 = max(0.05f, _3522);
      _3742 = _bevelParams.y;
      if (_3737) {
        _3746 = _globalLightParams.z;
        _3750 = _globalLightParams.w;
        _3755 = (((asfloat(_3746) * _3522) + _3742) + (asfloat(_3750) * float(_281)));
      } else {
        _3755 = _3742;
      }
      _3769 = _1952 + 1.0f;
      _3773 = (_941 * 7.0f) + 1.0f;
      _3778 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_421, _422, _423), float3(((_945 * _2636) - (_944 * _2637)), ((_943 * _2637) - (_945 * _2635)), ((_944 * _2635) - (_943 * _2636)))) * 2.0f) / _3769) * _3773), (((dot(float3(_421, _422, _423), float3(_943, _944, _945)) * 0.5f) / _3769) * _3773)), 0.0f);
      _3785 = saturate((_3522 * 2.0f) + (_941 * 0.5f));  // [sem: expr_sat]
      _3786 = _3778.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3787 = _3778.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3788 = _3778.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3799 = dot(float3(_943, _944, _945), float3(_3713, _3714, _3715));
      _3800 = dot(float3(_943, _944, _945), float3(_1030, _1031, _1032));
      _3806 = cos(abs(asin(_3800) - asin(_3799)) * 0.5f);
      _3810 = _3713 - (_3799 * _943);
      _3811 = _3714 - (_3799 * _944);
      _3812 = _3715 - (_3799 * _945);
      _3816 = _1030 - (_3800 * _943);
      _3817 = _1031 - (_3800 * _944);
      _3818 = _1032 - (_3800 * _945);
      _3825 = rsqrt((dot(float3(_3816, _3817, _3818), float3(_3816, _3817, _3818)) * dot(float3(_3810, _3811, _3812), float3(_3810, _3811, _3812))) + 0.0001f) * dot(float3(_3810, _3811, _3812), float3(_3816, _3817, _3818));
      _3829 = sqrt(saturate((_3825 * 0.5f) + 0.5f));
      _3834 = _debugNormal.x;
      _3836 = _debugNormal.y;
      _3838 = _3740 * _3740;
      _3840 = _globalLightParams.y;
      _3845 = _variableRateShadingParams.z;
      _3847 = saturate(_3845 * _3838);  // [sem: expr_sat]
      _3848 = _variableRateShadingParams.w;
      _3850 = saturate(_3848 * _3838);  // [sem: expr_sat]
      _3851 = _3740 * 0.4f;
      _3852 = log2(_3512);
      _3853 = log2(_3513);
      _3854 = log2(_3514);
      _3858 = _3800 + _3799;
      _3859 = _3858 - (_3834 * _3755);
      _3860 = _3829 * 1.4142135f;
      _3861 = saturate(asfloat(_3840) * _3838) * _3860;
      _3863 = (_3859 * _3859) * -0.5f;
      _3869 = exp2((_3863 / (_3861 * _3861)) * 1.442695f) / (_3861 * 2.5066283f);
      _3875 = 1.0f - sqrt(saturate((dot(float3(_1030, _1031, _1032), float3(_3713, _3714, _3715)) * 0.5f) + 0.5f));
      _3876 = _3875 * _3875;
      _3882 = (_3829 * 0.25f) * (((_3876 * _3876) * (_3875 * 0.9534794f)) + 0.046520565f);
      if (_3568 == 66) {
        _3885 = (_3851 * _3851) * _3860;
        _3897 = (((exp2((_3863 / (_3885 * _3885)) * 1.442695f) / (_3885 * 2.5066283f)) + _3869) * _3882);
      } else {
        _3897 = (_3882 * _3869);
      }
      _3901 = _3858 - _3755;
      _3910 = 1.0f / ((1.19f / _3806) + (_3806 * 0.36f));
      _3915 = ((_3910 * (0.6f - (_3825 * 0.8f))) + 1.0f) * _3829;
      _3921 = 1.0f - (sqrt(saturate(1.0f - (_3915 * _3915))) * _3806);
      _3922 = _3921 * _3921;
      _3926 = 0.9534794f - ((_3922 * _3922) * (_3921 * 0.9534794f));
      _3927 = _3910 * _3915;
      _3932 = (sqrt(1.0f - (_3927 * _3927)) * 0.5f) / _3806;
      _3944 = ((_3926 * _3926) * (exp2((((_3901 * _3901) * -0.5f) / (_3847 * _3847)) * 1.442695f) / (_3847 * 2.5066283f))) * exp2(-5.741926f - (_3825 * 5.265837f));
      _3948 = _3858 - (_3836 * _3755);
      _3958 = 1.0f - (_3806 * 0.5f);
      _3959 = _3958 * _3958;
      _3963 = (_3959 * _3959) * (0.9534794f - (_3806 * 0.4767397f));
      _3965 = 0.9534794f - _3963;
      _3966 = 0.8f / _3806;
      _3982 = (((_3965 * _3965) * (_3963 + 0.046520565f)) * (exp2((((_3948 * _3948) * -0.5f) / (_3850 * _3850)) * 1.442695f) / (_3850 * 2.5066283f))) * exp2((_3825 * 24.525816f) + -24.208424f);
      _3989 = saturate(_3728);  // [sem: _3728_sat]
      _3999 = -0.0f - _3989;
      _4010 = saturate((_3728 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4015 = max(0.001f, dot(float3(_3512, _3513, _3514), float3(0.3f, 0.59f, 0.11f)));
      _4034 = ((((1.0f - abs(_3728)) - _4010) * 0.33f) + _4010) * 0.07957747f;
      _4036 = (exp2(log2(_3512 / _4015) * (1.0f - _3509)) * _4034) * sqrt(_3512);
      _4038 = (exp2(log2(_3513 / _4015) * (1.0f - _3510)) * _4034) * sqrt(_3513);
      _4040 = (exp2(log2(_3514 / _4015) * (1.0f - _3511)) * _4034) * sqrt(_3514);
      _4047 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3982 * exp2(log2(exp2(_3852)) * _3966)) + (_3944 * exp2(_3932 * _3852))) * _3999)))));
      _4048 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3982 * exp2(log2(exp2(_3853)) * _3966)) + (_3944 * exp2(_3932 * _3853))) * _3999)))));
      _4049 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3982 * exp2(log2(exp2(_3854)) * _3966)) + (_3944 * exp2(_3932 * _3854))) * _3999)))));
      _4059 = -0.0f - min(0.0f, ((_3509 * 0.31830987f) * min(0.0f, (-0.0f - ((_3897 * (lerp(_3786, 1.0f, _3785))) * _3989)))));
      _4060 = -0.0f - min(0.0f, ((_3510 * 0.31830987f) * min(0.0f, (-0.0f - ((_3897 * (lerp(_3787, 1.0f, _3785))) * _3989)))));
      _4061 = -0.0f - min(0.0f, ((_3511 * 0.31830987f) * min(0.0f, (-0.0f - ((_3897 * (lerp(_3788, 1.0f, _3785))) * _3989)))));
      if (!_3736) {
        _4063 = _4047;
        _4064 = _4048;
        _4065 = _4049;
        _4066 = _4059;
        _4067 = _4060;
        _4068 = _4061;
        _4069 = _4036;
        _4070 = _4038;
        _4071 = _4040;
        __defer_3712_4062 = true;
      } else {
        _4527 = _3733;
        _4528 = _3732;
        _4529 = _4047;
        _4530 = _4048;
        _4531 = _4049;
        _4532 = _4059;
        _4533 = _4060;
        _4534 = _4061;
        _4535 = _4036;
        _4536 = _4038;
        _4537 = _4040;
      }
    } else {
      _4063 = 0.0f;
      _4064 = 0.0f;
      _4065 = 0.0f;
      _4066 = 0.0f;
      _4067 = 0.0f;
      _4068 = 0.0f;
      _4069 = 0.0f;
      _4070 = 0.0f;
      _4071 = 0.0f;
      __defer_3712_4062 = true;
    }
    if (__defer_3712_4062) {
      if (!_3737) {
        _4073 = (_3568 == 33);
        _4074 = (_3568 == 53);
        _4075 = or(_4073, _4074);
        bool __defer_4072_4242 = false;
        if (_4075) {
          _4082 = _effectiveMetallicForVelvet;
          _4090 = (saturate(_3727) * 0.31830987f) * (((saturate(1.0f - _4082) + -1.0f) * _3572) + 1.0f);
          _4096 = max(dot(float3(_3512, _3513, _3514), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4097 = sqrt(_3512);
          _4098 = sqrt(_3513);
          _4099 = sqrt(_3514);
          _4100 = _4097 - _4096;
          _4101 = _4098 - _4096;
          _4102 = _4099 - _4096;
          _4109 = saturate(1.0f - (pow(_3730, 4.0f)));  // [sem: expr_sat]
          _4122 = (((_4101 * _3569) + _4096) + ((_4101 * (_3572 - _3569)) * _4109)) * _3570;
          _4125 = saturate(1.0f - saturate(_3733));  // [sem: expr_sat]
          _4126 = _4125 * _4125;
          _4128 = (_4126 * _4126) * _4125;
          _4131 = _4128 * saturate(_4122 * 50.0f);
          _4132 = 1.0f - _4128;
          _4133 = _4132 * _3570;
          _4137 = (_4133 * (((_4100 * _3569) + _4096) + (_4109 * (_4100 * (_3572 - _3569))))) + _4131;
          _4138 = (_4132 * _4122) + _4131;
          _4139 = (_4133 * (((_4102 * _3569) + _4096) + ((_4102 * (_3572 - _3569)) * _4109))) + _4131;
          _4140 = min(_3732, 0.9999f);
          _4141 = _4140 * _4140;
          _4142 = 1.0f - _4141;
          _4154 = (((exp2(((-0.0f - _4141) / (_4142 * _3668)) * 1.442695f) * 4.0f) / (_4142 * _4142)) + 1.0f) / ((_3668 * 12.566371f) + 3.1415927f);
          _4158 = ((_3730 + _3728) - (_3730 * _3728)) * 4.0f;
          _4162 = (_4137 * _4154) / _4158;
          _4163 = (_4138 * _4154) / _4158;
          _4164 = (_4139 * _4154) / _4158;
          _4165 = 1.0f - _3667;
          _4177 = (((_3732 * _3668) - _3732) * _3732) + 1.0f;
          _4181 = (_3668 / ((_4177 * _4177) * 3.1415927f)) * (0.5f / ((((_3730 * _4165) + _3667) * _3727) + (_3730 * ((_3727 * _4165) + _3667))));
          _4197 = saturate(_3728);  // [sem: _3728_sat]
          _4202 = (_3571 * 1.5f) + 2.5f;
          _4203 = _4202 * _4202;
          _4213 = (max(0.0f, (0.3f - _3727)) * 0.25f) * ((exp2(_4203 * -0.48089835f) * 3.0f) + exp2(_4203 * -1.442695f));
          _4238 = (((1.0f - _3572) * 0.4774648f) * saturate(_3571)) * saturate((pow(_3732, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3727))) * 3.0f));
          _4243 = (_4238 * _4097);
          _4244 = (_4238 * _4098);
          _4245 = (_4238 * _4099);
          _4246 = ((((max((_4181 * _4137), 0.0f) - _4162) * _3569) + _4162) * _4197);
          _4247 = ((((max((_4181 * _4138), 0.0f) - _4163) * _3569) + _4163) * _4197);
          _4248 = ((((max((_4181 * _4139), 0.0f) - _4164) * _3569) + _4164) * _4197);
          _4249 = (((_4097 * _3509) * _4213) + _4090);
          _4250 = (((_4098 * _3510) * _4213) + _4090);
          _4251 = (((_4099 * _3511) * _4213) + _4090);
          __defer_4072_4242 = true;
        } else {
          if (or((_3727 > 0.0f), (_3728 > 0.0f))) {
            _4243 = 0.0f;
            _4244 = 0.0f;
            _4245 = 0.0f;
            _4246 = 0.0f;
            _4247 = 0.0f;
            _4248 = 0.0f;
            _4249 = 0.0f;
            _4250 = 0.0f;
            _4251 = 0.0f;
            __defer_4072_4242 = true;
          } else {
            _4527 = _3733;
            _4528 = _3732;
            _4529 = _4063;
            _4530 = _4064;
            _4531 = _4065;
            _4532 = _4066;
            _4533 = _4067;
            _4534 = _4068;
            _4535 = _4069;
            _4536 = _4070;
            _4537 = _4071;
          }
        }
        if (__defer_4072_4242) {
          if (!_4073) {
            bool __defer_4252_4414 = false;
            if (_4074) {
              _4415 = _4066;
              _4416 = _4067;
              _4417 = _4068;
              _4418 = _4069;
              _4419 = _4070;
              _4420 = _4071;
              __defer_4252_4414 = true;
            } else {
              _4254 = saturate(_3727);  // [sem: _3727_sat]
              _4255 = 1.0f - _3668;
              _4256 = 1.0f - _3735;
              _4257 = _4256 * _4256;
              _4260 = ((_4257 * _4257) * _4256) + _3735;
              _4261 = 1.0f - _4254;
              _4262 = _4261 * _4261;
              _4267 = 1.0f - _3730;
              _4268 = _4267 * _4267;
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
              //               never reaches; (_3738 && !_4075) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFUSE_BRDF_MODE >= 1.0f && (_3738 && !_4075)) {
                float _eon_LdotV = dot(float3(_3713, _3714, _3715), float3(_1030, _1031, _1032));
                _4295 = _4254 * EON_DiffuseScalar(_4254, _3730, _eon_LdotV, _3522);
              } else {
                _4295 = (_4254 * 0.31830987f) * ((((_3735 * ((((_4255 * 34.5f) + -59.0f) * _4255) + 24.5f)) * exp2(-0.0f - (max(((_4255 * 73.2f) + -21.2f), 8.9f) * sqrt(_3732)))) + _4260) + ((((1.0f - ((_4262 * _4262) * (_4261 * 0.75f))) * (1.0f - ((_4268 * _4268) * (_4267 * 0.75f)))) - _4260) * saturate((_4255 * 2.2f) + -0.5f)));
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
              _4298 = saturate(1.0f - saturate(_3733));  // [sem: expr_sat]
              _4299 = _4298 * _4298;
              _4301 = (_4299 * _4299) * _4298;
              _4304 = _4301 * saturate(_3665 * 50.0f);
              _4305 = 1.0f - _4301;
              _4309 = (_4305 * _3664) + _4304;
              _4310 = (_4305 * _3665) + _4304;
              _4311 = (_4305 * _3666) + _4304;
              if (!(_3568 == 29)) {
                _4313 = saturate(_3728);  // [sem: _3728_sat]
                _4314 = 1.0f - _3667;
                _4326 = (((_3732 * _3668) - _3732) * _3732) + 1.0f;
                _4330 = (_3668 / ((_4326 * _4326) * 3.1415927f)) * (0.5f / ((((_3730 * _4314) + _3667) * _3728) + (_3730 * ((_3728 * _4314) + _3667))));
                _4341 = (max((_4330 * _4309), 0.0f) * _4313);
                _4342 = (max((_4330 * _4310), 0.0f) * _4313);
                _4343 = (max((_4330 * _4311), 0.0f) * _4313);
              } else {
                _4341 = 0.0f;
                _4342 = 0.0f;
                _4343 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3738 && _4075) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3738 && _4075)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4254, _3735, _3732, SMOOTH_TERMINATOR, 0.5f);
                _4295 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
                _4343 *= _rndx_c2;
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
              //               never reaches; (_3738 && !_4075) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFRACTION > 0.0f && (_3738 && !_4075) && _3619 > 0.0f) {
                float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                    _3732, _3730, _rndx_spec_rough,
                    float2(_103, _105), _125,
                    float3(_3724, _3725, _3726),
                    float3(_3603, _3604, _3605),
                    float3(_3512, _3513, _3514));
                float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3619);
                _4341 *= _rndx_dMod.x;
                _4342 *= _rndx_dMod.y;
                _4343 *= _rndx_dMod.z;
              }
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3738 && !_4075) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3738 && !_4075)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4254, _3735, _3732, SMOOTH_TERMINATOR, 0.5f);
                _4295 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
                _4343 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialDiffraction]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (!_3738 && _4075) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (!_3738 && _4075)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4254, _3735, _3732, SMOOTH_TERMINATOR, 0.5f);
                _4295 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
                _4343 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4254, _3735, _3732, SMOOTH_TERMINATOR, 0.5f);
                _4295 *= _rndx_c2;
                _4341 *= _rndx_c2;
                _4342 *= _rndx_c2;
                _4343 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              bool __defer_4340_4386 = false;
              bool __defer_4340_4381 = false;
              if (_3641) {
                if (_3568 == 65) {
                  _4387 = _4341;
                  _4388 = _4342;
                  _4389 = _4343;
                  __defer_4340_4386 = true;
                } else {
                  _4351 = 1.0f - _3673;
                  _4363 = (((_3732 * _3674) - _3732) * _3732) + 1.0f;
                  _4367 = (_3674 / ((_4363 * _4363) * 3.1415927f)) * (0.5f / ((((_3730 * _4351) + _3673) * _3728) + (_3730 * ((_3728 * _4351) + _3673))));
                  _4374 = saturate(_3728) * 0.39990234f;
                  _4382 = ((max((_4367 * _4309), 0.0f) * _4374) + (_4341 * 0.60009766f));
                  _4383 = ((max((_4367 * _4310), 0.0f) * _4374) + (_4342 * 0.60009766f));
                  _4384 = ((max((_4367 * _4311), 0.0f) * _4374) + (_4343 * 0.60009766f));
                  __defer_4340_4381 = true;
                }
              } else {
                _4382 = _4341;
                _4383 = _4342;
                _4384 = _4343;
                __defer_4340_4381 = true;
              }
              if (__defer_4340_4381) {
                if (_3568 == 65) {
                  _4387 = _4382;
                  _4388 = _4383;
                  _4389 = _4384;
                  __defer_4340_4386 = true;
                } else {
                  _4415 = _4382;
                  _4416 = _4383;
                  _4417 = _4384;
                  _4418 = _4295;
                  _4419 = _4295;
                  _4420 = _4295;
                  __defer_4252_4414 = true;
                }
              }
              if (__defer_4340_4386) {
                _4391 = _exposure2.x;
                _4392 = max(1e-06f, _4391);
                _4401 = ((_4254 * 50.265484f) * (pow(_3730, 16.0f))) / (((_4392 * _4392) * 1e+06f) + 1.0f);
                _4488 = ((((_4401 * _3512) - _4295) * _3567) + _4295);
                _4489 = ((((_4401 * _3513) - _4295) * _3567) + _4295);
                _4490 = ((((_4401 * _3514) - _4295) * _3567) + _4295);
                _4491 = _3733;
                _4492 = _3732;
                _4493 = _4387;
                _4494 = _4388;
                _4495 = _4389;
              }
            }
            if (__defer_4252_4414) {
              if (or(_3606, (_3568 == 54))) {
                _4425 = dot(float3(_1030, _1031, _1032), float3(_3603, _3604, _3605)) * 2.0f;
                _4429 = _1030 - (_4425 * _3603);
                _4430 = _1031 - (_4425 * _3604);
                _4431 = _1032 - (_4425 * _3605);
                _4432 = _3713 - _4429;
                _4433 = _3714 - _4430;
                _4434 = _3715 - _4431;
                _4436 = rsqrt(dot(float3(_4432, _4433, _4434), float3(_4432, _4433, _4434)));  // [sem: invLength]
                _4437 = _4432 * _4436;
                _4438 = _4433 * _4436;
                _4439 = _4434 * _4436;
                _4440 = -0.0f - _4429;
                _4441 = -0.0f - _4430;
                _4442 = -0.0f - _4431;
                _4444 = saturate(dot(float3(_3603, _3604, _3605), float3(_4440, _4441, _4442)));  // [sem: expr_sat]
                _4446 = saturate(dot(float3(_3603, _3604, _3605), float3(_4437, _4438, _4439)));  // [sem: expr_sat]
                _4448 = saturate(_3728);  // [sem: _3728_sat]
                _4459 = 1.0f - ((_4446 * _4446) * 0.9f);
                _4462 = (0.03183099f / (_4459 * _4459)) * (0.5f / ((((_4444 * 0.9f) + 0.1f) * _3728) + (_4444 * ((_3728 * 0.9f) + 0.1f))));
                _4488 = _4418;
                _4489 = _4419;
                _4490 = _4420;
                _4491 = dot(float3(_4440, _4441, _4442), float3(_4437, _4438, _4439));
                _4492 = _4446;
                _4493 = (((float(half(max((_4462 * _3512), 0.0f) * _4448)) - _4415) * 0.875f) + _4415);
                _4494 = (((float(half(max((_4462 * _3513), 0.0f) * _4448)) - _4416) * 0.875f) + _4416);
                _4495 = (((float(half(max((_4462 * _3514), 0.0f) * _4448)) - _4417) * 0.875f) + _4417);
              } else {
                _4488 = _4418;
                _4489 = _4419;
                _4490 = _4420;
                _4491 = _3733;
                _4492 = _3732;
                _4493 = _4415;
                _4494 = _4416;
                _4495 = _4417;
              }
            }
          } else {
            _4488 = _4069;
            _4489 = _4070;
            _4490 = _4071;
            _4491 = _3733;
            _4492 = _3732;
            _4493 = _4066;
            _4494 = _4067;
            _4495 = _4068;
          }
          _4517 = select(_4075, _4246, _4493) * _3509;
          _4518 = select(_4075, _4247, _4494) * _3510;
          _4519 = select(_4075, _4248, _4495) * _3511;
          _4527 = _4491;
          _4528 = _4492;
          _4529 = select(_4075, 0.0f, _4063);
          _4530 = select(_4075, 0.0f, _4064);
          _4531 = select(_4075, 0.0f, _4065);
          _4532 = select(_4075, (_4517 + _4243), _4517);
          _4533 = select(_4075, (_4518 + _4244), _4518);
          _4534 = select(_4075, (_4519 + _4245), _4519);
          _4535 = (select(_4075, _4249, (-0.0f - min(-0.0f, (-0.0f - _4488)))) * _3509);
          _4536 = (select(_4075, _4250, (-0.0f - min(-0.0f, (-0.0f - _4489)))) * _3510);
          _4537 = (select(_4075, _4251, (-0.0f - min(-0.0f, (-0.0f - _4490)))) * _3511);
        }
      } else {
        _4527 = _3733;
        _4528 = _3732;
        _4529 = _4063;
        _4530 = _4064;
        _4531 = _4065;
        _4532 = _4066;
        _4533 = _4067;
        _4534 = _4068;
        _4535 = _4069;
        _4536 = _4070;
        _4537 = _4071;
      }
    }
    if (_3696) {
      _4541 = max(0.0f, (0.3f - _3727)) * 0.23190688f;
      _4549 = ((_4541 * _3509) + _4535);
      _4550 = ((_4541 * _3510) + _4536);
      _4551 = ((_4541 * _3511) + _4537);
    } else {
      _4549 = _4535;
      _4550 = _4536;
      _4551 = _4537;
    }
    if (_3575) {
      _4555 = max(0.0f, (0.3f - _3727)) * 0.23190688f;
      _4563 = ((_4555 * _3509) + _4549);
      _4564 = ((_4555 * _3510) + _4550);
      _4565 = ((_4555 * _3511) + _4551);
    } else {
      _4563 = _4549;
      _4564 = _4550;
      _4565 = _4551;
    }
    _4567 = 1.0f - (_4527 * 0.85f);
    bool __defer_4562_4929 = false;
    bool __defer_4562_4916 = false;
    bool __defer_4562_4902 = false;
    if (_3641) {
      _4571 = max(4.0f, _3701);
      _4572 = _4571 * _4571;
      _4574 = exp2(_4572 * -225.4211f);
      _4579 = exp2(_4572 * -29.807749f);
      _4587 = exp2(_4572 * -7.7149463f);
      _4593 = exp2(_4572 * -2.5444357f);
      _4595 = _4593 * 0.007f;
      _4600 = exp2(_4572 * -0.72497237f);
      _4615 = saturate(dot(float3(_3713, _3714, _3715), float3((-0.0f - _2635), (-0.0f - _2636), (-0.0f - _2637))) + 0.3f) * 0.31830987f;
      _4903 = ((_4615 * ((((((_4579 * 0.1f) + (_4574 * 0.233f)) + (_4587 * 0.118f)) + (_4593 * 0.113f)) + (_4600 * 0.358f)) + (exp2(_4572 * -0.19469568f) * 0.078f))) + _4563);
      _4904 = ((_4615 * (((((_4579 * 0.336f) + (_4574 * 0.455f)) + (_4587 * 0.198f)) + _4595) + (_4600 * 0.004f))) + _4564);
      _4905 = ((_4615 * (((_4579 * 0.344f) + (_4574 * 0.649f)) + _4595)) + _4565);
      __defer_4562_4902 = true;
    } else {
      bool __defer_4622_4883 = false;
      if (_3738) {
        _4625 = dot(float3(_3512, _3513, _3514), float3(0.212671f, 0.71516f, 0.072169f)) * _3506;
        _4628 = _4625 + (_3508 - (_4625 * _3508));
        _4635 = (pow(_3509, 1.2f));
        _4636 = (pow(_3510, 1.2f));
        _4637 = (pow(_3511, 1.2f));
        _4643 = saturate(abs(dot(float3(_3713, _3714, _3715), float3(_943, _944, _945))));  // [sem: expr_sat]
        _4652 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4643, _3522, saturate(sqrt(sqrt(_3512)))), 0.0f);
        _4655 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4643, _3522, saturate(sqrt(sqrt(_3513)))), 0.0f);
        _4658 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4643, _3522, saturate(sqrt(sqrt(_3514)))), 0.0f);
        _4667 = min(0.99f, _4652.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4668 = min(0.99f, _4655.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4669 = min(0.99f, _4658.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4670 = min(0.99f, _4652.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4671 = min(0.99f, _4655.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4672 = min(0.99f, _4658.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4673 = _4667 * _4667;
        _4674 = _4668 * _4668;
        _4675 = _4669 * _4669;
        _4676 = _4670 * _4670;
        _4677 = _4671 * _4671;
        _4678 = _4672 * _4672;
        _4679 = _4676 * _4670;
        _4680 = _4677 * _4671;
        _4681 = _4678 * _4672;
        _4682 = 1.0f - _4673;
        _4683 = 1.0f - _4674;
        _4684 = 1.0f - _4675;
        _4694 = _4682 * _4682;
        _4695 = _4683 * _4683;
        _4696 = _4684 * _4684;
        _4697 = _4694 * _4682;
        _4698 = _4695 * _4683;
        _4699 = _4696 * _4684;
        _4707 = min(max(_3522, 0.18f), 0.6f);
        _4708 = _4707 * _4707;
        _4709 = _4708 * 0.25f;
        _4710 = _4708 * 4.0f;
        _4712 = (_4668 + _4667) + _4669;
        _4713 = _4667 / _4712;
        _4714 = _4668 / _4712;
        _4715 = _4669 / _4712;
        _4716 = dot(float3(_4708, _4709, _4710), float3(_4713, _4714, _4715));
        _4717 = _4716 * _4716;
        _4721 = (asin(min(max(dot(float3(_943, _944, _945), float3(_1030, _1031, _1032)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_943, _944, _945), float3(_3713, _3714, _3715)), -1.0f), 1.0f))) * 0.5f;
        _4722 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4713, _4714, _4715));
        _4732 = _4722 * _4722;
        _4755 = (_4671 + _4670) + _4672;
        _4759 = dot(float3(_4708, _4709, _4710), float3((_4670 / _4755), (_4671 / _4755), (_4672 / _4755)));
        _4763 = sqrt((_4759 * _4759) + (_4717 * 2.0f));
        _4781 = (_4759 * 3.0f) + (_4716 * 2.0f);
        _4788 = (((_4679 + _4670) * ((_4673 * 0.7f) + 1.0f)) * _4763) / ((_4781 * _4679) + _4670);
        _4789 = (((_4680 + _4671) * ((_4674 * 0.7f) + 1.0f)) * _4763) / ((_4781 * _4680) + _4671);
        _4790 = (((_4681 + _4672) * ((_4675 * 0.7f) + 1.0f)) * _4763) / ((_4781 * _4681) + _4672);
        _4794 = _4721 - (((_4732 * (((_4673 * 4.0f) * _4676) + (_4694 * 2.0f))) * (1.0f - ((_4676 * 2.0f) / _4694))) / _4697);
        _4801 = _4721 - (((_4732 * (((_4674 * 4.0f) * _4677) + (_4695 * 2.0f))) * (1.0f - ((_4677 * 2.0f) / _4695))) / _4698);
        _4808 = _4721 - (((_4732 * (((_4675 * 4.0f) * _4678) + (_4696 * 2.0f))) * (1.0f - ((_4678 * 2.0f) / _4696))) / _4699);
        _4816 = (1.0f - _941) * 2.1f;
        _4837 = (_941 * 0.31830987f) * saturate(_3727);
        _4884 = _4635;
        _4885 = _4636;
        _4886 = _4637;
        _4887 = (((_4628 * _3716) * _4635) * ((((((_4679 * _4673) / _4697) + ((_4670 * _4673) / _4682)) * _4816) * exp2((((_4794 * _4794) * -0.5f) / ((_4788 * _4788) + _4717)) * 1.442695f)) + _4529));
        _4888 = (((_4628 * _3717) * _4636) * ((((((_4680 * _4674) / _4698) + ((_4671 * _4674) / _4683)) * _4816) * exp2((((_4801 * _4801) * -0.5f) / ((_4789 * _4789) + _4717)) * 1.442695f)) + _4530));
        _4889 = (((_4628 * _3718) * _4637) * ((((((_4681 * _4675) / _4699) + ((_4672 * _4675) / _4684)) * _4816) * exp2((((_4808 * _4808) * -0.5f) / ((_4790 * _4790) + _4717)) * 1.442695f)) + _4531));
        _4890 = (_4837 * _4635);
        _4891 = (_4837 * _4636);
        _4892 = (_4837 * _4637);
        __defer_4622_4883 = true;
      } else {
        if (_3695) {
          if (_3568 == 97) {
            _4930 = ((_4532 * _3716) * _3509);
            _4931 = ((_4533 * _3717) * _3510);
            _4932 = ((_4534 * _3718) * _3511);
            _4933 = (_4563 * _3716);
            _4934 = (_4564 * _3717);
            _4935 = (_4565 * _3718);
            _4936 = _4529;
            _4937 = _4530;
            _4938 = _4531;
            _4939 = _3509;
            _4940 = _3510;
            _4941 = _3511;
            __defer_4562_4929 = true;
          } else {
            if ((uint)((int)(_3568) + (int)(-105)) < (uint)2) {
              _4884 = _3509;
              _4885 = _3510;
              _4886 = _3511;
              _4887 = _4529;
              _4888 = _4530;
              _4889 = _4531;
              _4890 = _4563;
              _4891 = _4564;
              _4892 = _4565;
              __defer_4622_4883 = true;
            } else {
              if (!(_3701 >= 999.9f)) {
                _4868 = ((max(0.002f, _3701) * 0.4f) / ((_3567 * 100.0f) + 0.1f));
              } else {
                _4868 = 1000.0f;
              }
              _4869 = _4868 * _4868;
              _4879 = (((_3567 * 0.25f) * (0.022082746f / (_4567 * _4567))) * max(0.0f, (0.3f - _3727))) * ((exp2(_4869 * -0.48089835f) * 3.0f) + exp2(_4869 * -1.442695f));
              _4903 = (_4879 + _4563);
              _4904 = (_4879 + _4564);
              _4905 = (_4879 + _4565);
              __defer_4562_4902 = true;
            }
          }
        } else {
          _4903 = _4563;
          _4904 = _4564;
          _4905 = _4565;
          __defer_4562_4902 = true;
        }
      }
      if (__defer_4622_4883) {
        _4917 = ((_4532 * _3716) * _4884);
        _4918 = ((_4533 * _3717) * _4885);
        _4919 = ((_4534 * _3718) * _4886);
        _4920 = (_4890 * _3716);
        _4921 = (_4891 * _3717);
        _4922 = (_4892 * _3718);
        _4923 = _4887;
        _4924 = _4888;
        _4925 = _4889;
        _4926 = _4884;
        _4927 = _4885;
        _4928 = _4886;
        __defer_4562_4916 = true;
      }
    }
    if (__defer_4562_4902) {
      _4906 = _4903 * _3716;
      _4907 = _4904 * _3717;
      _4908 = _4905 * _3718;
      _4910 = (_4532 * _3716) * _3509;
      _4912 = (_4533 * _3717) * _3510;
      _4914 = (_4534 * _3718) * _3511;
      bool __branch_chain_4902;
      if (_3568 == 97) {
        _4930 = _4910;
        _4931 = _4912;
        _4932 = _4914;
        _4933 = _4906;
        _4934 = _4907;
        _4935 = _4908;
        _4936 = _4529;
        _4937 = _4530;
        _4938 = _4531;
        _4939 = _3509;
        _4940 = _3510;
        _4941 = _3511;
        __branch_chain_4902 = true;
      } else {
        _4917 = _4910;
        _4918 = _4912;
        _4919 = _4914;
        _4920 = _4906;
        _4921 = _4907;
        _4922 = _4908;
        _4923 = _4529;
        _4924 = _4530;
        _4925 = _4531;
        _4926 = _3509;
        _4927 = _3510;
        _4928 = _3511;
        if (_3678) {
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
          _4941 = _4928;
          __branch_chain_4902 = true;
        } else {
          _5071 = _4920;
          _5072 = _4921;
          _5073 = _4922;
          _5074 = _4923;
          _5075 = _4924;
          _5076 = _4925;
          _5077 = _4917;
          _5078 = _4918;
          _5079 = _4919;
          __branch_chain_4902 = false;
        }
      }
      if (__branch_chain_4902) {
        __defer_4562_4929 = true;
      }
    }
    if (__defer_4562_4916) {
      if (_3678) {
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
        _4941 = _4928;
        __defer_4562_4929 = true;
      } else {
        _5071 = _4920;
        _5072 = _4921;
        _5073 = _4922;
        _5074 = _4923;
        _5075 = _4924;
        _5076 = _4925;
        _5077 = _4917;
        _5078 = _4918;
        _5079 = _4919;
      }
    }
    if (__defer_4562_4929) {
      if (and((_125 < 1000.0f), (_3143 == 0.0h))) {
        if (!(abs(_2636) > 0.99f)) {
          _4949 = -0.0f - _2637;
          _4951 = rsqrt(dot(float3(_4949, 0.0f, _2635), float3(_4949, 0.0f, _2635)));  // [sem: invLength]
          _4955 = (_4951 * _4949);
          _4956 = (_4951 * _2635);
        } else {
          _4955 = 1.0f;
          _4956 = 0.0f;
        }
        _4958 = -0.0f - (_2636 * _4956);
        _4961 = (_4956 * _2635) - (_4955 * _2637);
        _4962 = _4955 * _2636;
        _4964 = rsqrt(dot(float3(_4958, _4961, _4962), float3(_4958, _4961, _4962)));  // [sem: invLength]
        _4972 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4955, 0.0f, _4956), float3(_3294, _3295, _3297)), dot(float3((_4964 * _4958), (_4961 * _4964), (_4964 * _4962)), float3(_3294, _3295, _3297))), 0.0f);
        _4976 = _4972.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4977 = _4972.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4978 = _4972.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4980 = rsqrt(dot(float3(_4976, _4977, _4978), float3(_4976, _4977, _4978)));  // [sem: invLength]
        _4984 = (_4976 * _4980) + _3603;
        _4985 = (_4977 * _4980) + _3604;
        _4986 = (_4978 * _4980) + _3605;
        _4988 = rsqrt(dot(float3(_4984, _4985, _4986), float3(_4984, _4985, _4986)));  // [sem: invLength]
        _4989 = _4984 * _4988;
        _4990 = _4985 * _4988;
        _4991 = _4986 * _4988;
        _5003 = abs(((_106 * 2.0f) * _3584) + -1.0f);
        _5004 = abs(1.0f - ((_107 * 2.0f) * _3585));
        _5007 = saturate(_5003 * _5003);  // [sem: expr_sat]
        _5008 = saturate(_5004 * _5004);  // [sem: expr_sat]
        _5022 = dot(float3((-0.0f - _4989), (-0.0f - _4990), (-0.0f - _4991)), float3(_3713, _3714, _3715));
        _5024 = saturate(dot(float3(_4989, _4990, _4991), float3(_1030, _1031, _1032)));  // [sem: expr_sat]
        _5026 = saturate(1.0f - _4527);  // [sem: expr_sat]
        _5027 = _5026 * _5026;
        _5029 = (_5027 * _5027) * _5026;
        _5045 = 1.0f - ((_4528 * _4528) * 0.9999f);
        _5052 = (max((((3.1830987e-05f / (_5045 * _5045)) * (0.5f / ((((_5024 * 0.9999f) + 0.0001f) * _5022) + (_5024 * ((_5022 * 0.9999f) + 0.0001f))))) * (lerp(_5029, 1.0f, 0.08f))), 0.0f) * saturate(_5022)) + (exp2(log2(saturate(dot(float3(_1030, _1031, _1032), float3(_4989, _4990, _4991)))) * 1024.0f) * 50.0f);
        _5057 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5008 * _5008) * (3.0f - (_5008 * 2.0f)))) * (1.0f - ((_5007 * _5007) * (3.0f - (_5007 * 2.0f)))));
        _5071 = _4933;
        _5072 = _4934;
        _5073 = _4935;
        _5074 = _4936;
        _5075 = _4937;
        _5076 = _4938;
        _5077 = ((((_5057 * _3716) * _4939) * _5052) + _4930);
        _5078 = ((((_5057 * _3717) * _4940) * _5052) + _4931);
        _5079 = ((((_5057 * _3718) * _4941) * _5052) + _4932);
      } else {
        _5071 = _4933;
        _5072 = _4934;
        _5073 = _4935;
        _5074 = _4936;
        _5075 = _4937;
        _5076 = _4938;
        _5077 = _4930;
        _5078 = _4931;
        _5079 = _4932;
      }
    }
    _5086 = _5071 + _3144;
    _5087 = _5072 + _3145;
    _5088 = _5073 + _3146;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_121 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1030, _1031, _1032),
          float3(_3713, _3714, _3715),
          float3(float(select(_984, _208, _3186)), float(select(_984, _209, _3187)), float(select(_984, _210, _3188))),
          _3727,
          float3(_3509, _3510, _3511),
          float3(_3716, _3717, _3718));
      _5086 += _rndx_ft.x;
      _5087 += _rndx_ft.y;
      _5088 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5090 = _frameNumber.x;
    _5091 = (uint)((uint)(_5090)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5091)) + (uint)((uint)(_103)))) | (int)((int)((uint)((uint)(_5091)) + (uint)((uint)(_105))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_103) >> 5), ((int)(_105) >> 5))] = float4((half)(half(_5086)), (half)(half(_5087)), (half)(half(_5088)), 1.0f);
    }
    _5106 = ((uint)(_3568 & 24) > (uint)23);
    if (_3644) {
      _5123 = saturate(exp2((_3639 * _3639) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5113 = _cavityParams.z;
      _5123 = select((_5113 > 0.0f), select(_190, 0.0f, _1024), 1.0f);  // [sem: expr_sat]
    }
    _5125 = _cavityParams.x;
    _5145 = _lightingParams.x;
    _5147 = _sunDirection.y;
    bool __branch_chain_5122;
    if (_5147 > 0.0f) {
      __branch_chain_5122 = true;
    } else {
      _5151 = _moonDirection.y;
      if (_5147 > _5151) {
        __branch_chain_5122 = true;
      } else {
        __branch_chain_5122 = false;
      }
    }
    if (__branch_chain_5122) {
      _5154 = _sunDirection.x;
      _5155 = _sunDirection.z;
      _5160 = _5154;
      _5161 = _5147;
      _5162 = _5155;
    } else {
      _5157 = _moonDirection.x;
      _5158 = _moonDirection.z;
      _5160 = _5157;
      _5161 = _5151;
      _5162 = _5158;
    }
    if (and((_452 > 0.0f), (_3568 == 55))) {
      _5168 = saturate(dot(float3(_3551, _3552, _3553), float3(_1030, _1031, _1032)));  // [sem: expr_sat]
      _5171 = 1.0f - saturate(dot(float3(_2635, _2636, _2637), float3(_1030, _1031, _1032)));
      _5172 = _5171 * _5171;
      _5176 = (1.0f - ((_5172 * _5172) * _5171)) * 0.96f;
      _5183 = sqrt(((_5168 * _5168) * 0.354308f) + 0.645692f) * ((_453 * 0.9071999f) + 0.898f);
      _5184 = _5183 * 2.2256844f;
      _5185 = _5183 * 1.9968051f;
      _5186 = _5183 * 1.805706f;
      _5187 = _5183 * 1.6498927f;
      _5204 = 8.570963f / _5183;
      _5205 = _5204 * 0.4493f;
      _5206 = _5204 * 0.5008f;
      _5207 = _5204 * 0.5538f;
      _5208 = _5204 * 0.6061f;
      _5209 = _5205 * abs(_5184 - floor(_5184 + 0.5f));
      _5210 = _5206 * abs(_5185 - floor(_5185 + 0.5f));
      _5211 = _5207 * abs(_5186 - floor(_5186 + 0.5f));
      _5212 = _5208 * abs(_5187 - floor(_5187 + 0.5f));
      _5213 = _5205 - _5209;
      _5214 = _5206 - _5210;
      _5215 = _5207 - _5211;
      _5216 = _5208 - _5212;
      _5241 = exp2((_5213 * _5213) * -1.442695f) + exp2((_5209 * _5209) * -1.442695f);
      _5242 = exp2((_5214 * _5214) * -1.442695f) + exp2((_5210 * _5210) * -1.442695f);
      _5243 = exp2((_5215 * _5215) * -1.442695f) + exp2((_5211 * _5211) * -1.442695f);
      _5244 = exp2((_5216 * _5216) * -1.442695f) + exp2((_5212 * _5212) * -1.442695f);
      _5257 = _5176 * _452;
      _5258 = saturate((dot(float4(_5241, _5242, _5243, _5244), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5257;
      _5259 = saturate((dot(float4(_5241, _5242, _5243, _5244), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5257;
      _5260 = saturate((dot(float4(_5241, _5242, _5243, _5244), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5257;
      _5261 = _5160 - _426;
      _5262 = _5161 - _427;
      _5263 = _5162 - _428;
      _5265 = rsqrt(dot(float3(_5261, _5262, _5263), float3(_5261, _5262, _5263)));  // [sem: invLength]
      _5270 = saturate(dot(float3(_3551, _3552, _3553), float3((_5265 * _5261), (_5265 * _5262), (_5265 * _5263))));  // [sem: expr_sat]
      _5272 = saturate(dot(float3(_3551, _3552, _3553), float3(_5160, _5161, _5162)));  // [sem: expr_sat]
      _5275 = 1.0f - ((_5270 * _5270) * 0.9919f);
      _5278 = (_5168 * 2.0f) * _5272;
      _5289 = 1.0f - saturate(dot(float3(_2635, _2636, _2637), float3(_5160, _5161, _5162)));
      _5290 = _5289 * _5289;
      _5296 = ((_5145 * 0.96f) * (((0.0012891551f / max(((((_5272 + _5168) - _5278) * 0.09f) + _5278), 1e-05f)) * _5272) / (_5275 * _5275))) * (1.0f - ((_5290 * _5290) * _5289));
      _5307 = saturate(0.9875406f - ((1.0f - _5168) * 0.00161676f)) * _5176;
      _5327 = ((1.0f - _5258) * _5086);
      _5328 = ((1.0f - _5259) * _5087);
      _5329 = ((1.0f - _5260) * _5088);
      _5330 = (((((_3500 * _3509) * _5296) + (_5307 * (max(_2861, 0.0f) / max(((_2852 * _1872) + _2853), 0.001f)))) * _5258) + _2861);
      _5331 = (((((_3501 * _3510) * _5296) + (_5307 * (max(_2863, 0.0f) / max(((_2852 * _1873) + _2853), 0.001f)))) * _5259) + _2863);
      _5332 = (((((_3502 * _3511) * _5296) + (_5307 * (max(_2865, 0.0f) / max(((_2852 * _1874) + _2853), 0.001f)))) * _5260) + _2865);
    } else {
      _5327 = _5086;
      _5328 = _5087;
      _5329 = _5088;
      _5330 = _2861;
      _5331 = _2863;
      _5332 = _2865;
    }
    _5334 = _underwaterLightExtinction;
    if (!(_5334 == 0.0f)) {
      _5338 = _atmosphereSeaBaseline;
      _5340 = _viewPos.y;
      _5341 = _underwaterExtinctionStartDepth;
      _5344 = _underwaterExtinctionEndDepth;
      _5349 = saturate(((_5338 - _5341) - _5340) / (_5344 - _5341));  // [sem: expr_sat]
    } else {
      _5349 = 0.0f;  // [sem: expr_sat]
    }
    _5351 = _underwatertExtinctionScale.x;
    _5356 = _exposure0.x;
    _5358 = _inverseExposureBoostMax;
    _5362 = exp2(((-0.0f - ((_5334 * _5349) * _5351)) / min(_5358, max(1.0f, _5356))) * 1.442695f);
    if (and((_188 == 2), (_3568 != 55))) {
      _5379 = (_3568 == 64);
      _5380 = select(_5379, 0.15f, 0.07f);
      _5382 = _3551 - _2635;
      _5383 = _3552 - _2636;
      _5384 = _3553 - _2637;
      _5393 = _982 + -0.5f;
      _5394 = _5393 * 0.4f;
      _5404 = ((_5394 + 0.2f) + (saturate(float(_281) * 10.0f) * 0.8f)) * select(_5379, 0.51f, 0.34f);
      _5407 = (((((_5394 + 0.1f) + (saturate(sqrt(((_5383 * _5383) + (_5382 * _5382)) + (_5384 * _5384)) * 3.3333333f) * 0.9f)) * 0.2f) - _5404) * _3523) + _5404;
      _5413 = saturate(_5393 * 2.5000002f);  // [sem: expr_sat]
      _5423 = (saturate(_5407 * 33.333336f) * (lerp(_5380, 0.7f, _3523))) * (1.0f - (((_5413 * _5413) * (1.0f - _3523)) * (3.0f - (_5413 * 2.0f))));
      if (!(_5423 <= 0.0f)) {
        _5429 = _3523 * (_3512 + -0.04f);
        _5430 = _3523 * (_3513 + -0.04f);
        _5431 = _3523 * (_3514 + -0.04f);
        _5438 = _2179 * _2179;
        _5440 = (_5438 * _5438) * _2179;
        _5444 = (_5429 + 0.04f) + ((0.96f - _5429) * _5440);
        _5445 = (_5430 + 0.04f) + ((0.96f - _5430) * _5440);
        _5446 = (_5431 + 0.04f) + ((0.96f - _5431) * _5440);
        _5450 = 1.0f / max(_5444, 0.0001f);
        _5451 = 1.0f / max(_5445, 0.0001f);
        _5452 = 1.0f / max(_5446, 0.0001f);
        _5453 = _5440 * 1.0054687f;
        _5455 = 1.0054687f - _5453;
        _5456 = _5455 * _5455;
        _5461 = 0.17f - (_3523 * 0.17f);
        _5462 = _5461 + (_3523 * _3512);
        _5463 = _5461 + (_3523 * _3513);
        _5464 = _5461 + (_3523 * _3514);
        _5465 = sqrt(_5462);
        _5466 = sqrt(_5463);
        _5467 = sqrt(_5464);
        _5468 = dot(float3(1.0f, _2179, _3523), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _5469 = dot(float3(1.0f, _2179, _3523), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _5470 = dot(float3(1.0f, _2179, _3523), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _5471 = dot(float3(1.0f, _2179, _3523), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _5503 = (dot(float3(1.0f, _2179, _3523), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _5456) - (_5469 * 0.5f);
        _5504 = (dot(float3(1.0f, _2179, _3523), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _5456) - (_5470 * 0.5f);
        _5505 = (dot(float3(1.0f, _2179, _3523), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _5456) - (_5471 * 0.5f);
        _5506 = (_5453 + -0.0054686805f) + ((dot(float3(1.0f, _2179, _3523), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _5456) - (_5468 * 0.5f));
        _5525 = dot(float3(1.0f, _2179, _3523), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _5526 = dot(float3(1.0f, _2179, _3523), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _5527 = dot(float3(1.0f, _2179, _3523), float3(-4.546882f, 0.117584586f, 7.106242f));
        _5528 = dot(float3(1.0f, _2179, _3523), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _5549 = 1.0f / ((_3523 * 0.026411017f) + 0.001f);
        _5550 = _5549 * -0.5f;
        _5555 = (_5549 * 0.01772913f) + 0.5f;
        _5564 = dot(float3(_3523, _2179, (_3523 * _2179)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _5566 = -0.13003345f - (_3523 * 0.6489883f);
        _5571 = sqrt(((_1038 * _1038) * 0.46277f) + 0.53723f) * _5407;
        _5578 = cos(dot(float3(_5571, _5462, saturate((_5550 * _5462) + _5555)), float3(30.282892f, _5566, 2.3884685f)) + _5564);
        _5579 = cos(dot(float3(_5571, _5463, saturate((_5550 * _5463) + _5555)), float3(34.52816f, _5566, 2.3884685f)) + _5564);
        _5580 = cos(dot(float3(_5571, _5464, saturate((_5550 * _5464) + _5555)), float3(41.511383f, _5566, 2.3884685f)) + _5564);
        _5593 = max((((((((_5505 * _5465) + _5504) * _5465) + _5503) * _5465) + _5506) + ((((((((_5528 * _5465) + _5527) * _5465) + _5526) * _5465) + _5525) + (_5578 * ((((((_5471 * _5465) + _5470) * _5465) + _5469) * _5465) + _5468))) * _5578)), 0.0f);
        _5594 = max((((((((_5505 * _5466) + _5504) * _5466) + _5503) * _5466) + _5506) + ((((((((_5528 * _5466) + _5527) * _5466) + _5526) * _5466) + _5525) + (_5579 * ((((((_5471 * _5466) + _5470) * _5466) + _5469) * _5466) + _5468))) * _5579)), 0.0f);
        _5595 = max((((((((_5505 * _5467) + _5504) * _5467) + _5503) * _5467) + _5506) + ((((((((_5528 * _5467) + _5527) * _5467) + _5526) * _5467) + _5525) + (_5580 * ((((((_5471 * _5467) + _5470) * _5467) + _5469) * _5467) + _5468))) * _5580)), 0.0f);
        _5599 = dot(float3(_5444, _5445, _5446), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_5593, _5594, _5595), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _5603 = ((min(_5599, 1.0f) - _5599) * _3523) + _5599;
        _5619 = max((((((_5593 * _5450) * _5603) + -1.0f) * _5423) + 1.0f), 0.0f);
        _5620 = max((((((_5594 * _5451) * _5603) + -1.0f) * _5423) + 1.0f), 0.0f);
        _5621 = max((((((_5595 * _5452) * _5603) + -1.0f) * _5423) + 1.0f), 0.0f);
        _5622 = _5619 * _5444;
        _5624 = _5621 * _5446;
        _5629 = max((min(_5619, _5621) - _5620), 0.0f) + _5620;
        _5631 = dot(float3(_5622, (_5629 * _5445), _5624), float3(0.2126f, 0.7152f, 0.0722f));
        _5634 = select((_5631 > 0.0001f), (dot(float3(_5622, (_5620 * _5445), _5624), float3(0.2126f, 0.7152f, 0.0722f)) / _5631), 1.0f);
        _5642 = min((_5634 * _5619), _5450);
        _5643 = min((_5634 * _5629), _5451);
        _5644 = min((_5634 * _5621), _5452);
      } else {
        _5642 = 1.0f;
        _5643 = 1.0f;
        _5644 = 1.0f;
      }
    } else {
      _5642 = 1.0f;
      _5643 = 1.0f;
      _5644 = 1.0f;
    }
    _5645 = select(_3641, 1.0f, (select((_5125 == 0.0f), 1.0f, _5123) * select(and(_189, _5106), (1.0f - _1024), 1.0f)));
    _5652 = min(60000.0f, (((_5330 - min(0.0f, (-0.0f - (_5077 * _5362)))) * _5645) * _5642));
    _5653 = min(60000.0f, (((_5331 - min(0.0f, (-0.0f - (_5078 * _5362)))) * _5645) * _5643));
    _5654 = min(60000.0f, (((_5332 - min(0.0f, (-0.0f - (_5079 * _5362)))) * _5645) * _5644));
    _5656 = _renderParams.x;
    _5657 = 1.0f - _5656;
    _5664 = half((_5656 * _3512) + _5657);
    _5665 = half((_5656 * _3513) + _5657);
    _5666 = half((_5656 * _3514) + _5657);
    _5667 = _3568 & -5;
    if (!or(((uint)((int)(_3568) + (int)(-53)) < (uint)2), (_5667 == 33))) {
      if (_5667 == 51) {
        _5683 = _3143;
        _5684 = saturate(((float(_5664) + float(_5665)) + float(_5666)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5683 = _3143;
        _5684 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5683 = 0.0h;
      _5684 = 1.0f;  // [sem: expr_sat]
    }
    _5685 = float(_5683);
    _5686 = float(_5664);
    _5687 = float(_5665);
    _5688 = float(_5666);
    _5694 = (0.7f / min(max(max(max(_5686, _5687), _5688), 0.01f), 0.7f)) * _5684;
    _5701 = ((_5694 * _5686) + -0.04f) * _5685;
    _5702 = ((_5694 * _5687) + -0.04f) * _5685;
    _5703 = ((_5694 * _5688) + -0.04f) * _5685;
    _5704 = _5701 + 0.04f;
    _5705 = _5702 + 0.04f;
    _5706 = _5703 + 0.04f;
    if (or(_3670, or(_3737, or(_3736, or((_3568 == 33), (_3568 == 53)))))) {
      _5718 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1038), (1.0f - _982)), 0.0f);
      _5722 = _5718.x;
      _5723 = _5718.y;
    } else {
      _5722 = _2852;
      _5723 = _2853;
    }
    _5727 = (_5722 * _5704) + _5723;
    _5728 = (_5722 * _5705) + _5723;
    _5729 = (_5722 * _5706) + _5723;
    _5731 = (1.0f - _5722) - _5723;
    _5738 = ((0.96f - _5701) * 0.04761905f) + _5704;
    _5739 = ((0.96f - _5702) * 0.04761905f) + _5705;
    _5740 = ((0.96f - _5703) * 0.04761905f) + _5706;
    _5757 = saturate(1.0f - _3138);  // [sem: expr_sat]
    _5758 = (((_5727 * _5738) / (1.0f - (_5731 * _5738))) * _5731) * _5757;
    _5759 = (((_5728 * _5739) / (1.0f - (_5731 * _5739))) * _5731) * _5757;
    _5760 = (((_5729 * _5740) / (1.0f - (_5731 * _5740))) * _5731) * _5757;
    _5771 = float(1.0h - _5683);
    _5781 = half(((_5771 * _5686) * saturate((1.0f - _5727) - _5758)) + _5758);
    _5782 = half(((_5771 * _5687) * saturate((1.0f - _5728) - _5759)) + _5759);
    _5783 = half(((_5771 * _5688) * saturate((1.0f - _5729) - _5760)) + _5760);
    _5784 = (_3568 == 65);
    if (_5784) {
      _5792 = _exposure2.x;
      _5793 = max(1e-06f, _5792);
      _5801 = (exp2(log2(saturate(dot(float3(_3551, _3552, _3553), float3(_1030, _1031, _1032)))) * 16.0f) * 50.265484f) / (((_5793 * _5793) * 1e+06f) + 1.0f);
      _5818 = (((((float(_5781) * _5327) * _5801) - _5327) * _988) + _5327);
      _5819 = (((((float(_5782) * _5328) * _5801) - _5328) * _988) + _5328);
      _5820 = (((((float(_5783) * _5329) * _5801) - _5329) * _988) + _5329);
    } else {
      _5818 = _5327;
      _5819 = _5328;
      _5820 = _5329;
    }
    _5825 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x) * 0.31830987f;
    _5833 = _renderParams2.x;
    if (and(_3641, (_5833 == 0.0f))) {
      _5847 = true;
      _5848 = (half)(exp2((half)((half)(log2(_5781)) * 0.5h)));
      _5849 = (half)(exp2((half)((half)(log2(_5782)) * 0.5h)));
      _5850 = (half)(exp2((half)((half)(log2(_5783)) * 0.5h)));
    } else {
      _5847 = false;
      _5848 = _5781;
      _5849 = _5782;
      _5850 = _5783;
    }
    _5851 = float(_5848);
    _5852 = float(_5849);
    _5853 = float(_5850);
    _5857 = (min(65535.0f, _5074) + _3147) + (_5851 * ((_5825 * _3500) + _5818));
    _5858 = (min(65535.0f, _5075) + _3148) + (_5852 * ((_5825 * _3501) + _5819));
    _5859 = (min(65535.0f, _5076) + _3149) + (_5853 * ((_5825 * _3502) + _5820));
    _5888 = exp2((saturate(_454) * 20.0f) + -8.0f) + -0.00390625f;
    _5889 = _5888 * select((_451 < 0.04045f), (_451 * 0.07739938f), exp2(log2((_451 + 0.055f) * 0.94786733f) * 2.4f));
    _5890 = _5888 * select((_452 < 0.04045f), (_452 * 0.07739938f), exp2(log2((_452 + 0.055f) * 0.94786733f) * 2.4f));
    _5891 = _5888 * select((_453 < 0.04045f), (_453 * 0.07739938f), exp2(log2((_453 + 0.055f) * 0.94786733f) * 2.4f));
    _5904 = ((_5889 * 0.61312f) + (_5890 * 0.33951f)) + (_5891 * 0.04737f);
    _5905 = ((_5889 * 0.0702f) + (_5890 * 0.91636f)) + (_5891 * 0.01345f);
    _5906 = ((_5889 * 0.02062f) + (_5890 * 0.10958f)) + (_5891 * 0.8698f);
    if (_377) {
      _5912 = (_5904 + _5857);
      _5913 = (_5905 + _5858);
      _5914 = (_5906 + _5859);
    } else {
      _5912 = _5857;
      _5913 = _5858;
      _5914 = _5859;
    }
    _5924 = (_5912 * select(_5847, _5851, 1.0f)) + (_5685 * _5652);
    _5925 = (_5913 * select(_5847, _5852, 1.0f)) + (_5685 * _5653);
    _5926 = (_5914 * select(_5847, _5853, 1.0f)) + (_5685 * _5654);
    if (!_146) {
      _5928 = QuadReadLaneAt(_5924, 0);
      _5929 = QuadReadLaneAt(_5925, 0);
      _5930 = QuadReadLaneAt(_5926, 0);
      _5931 = QuadReadLaneAt(_5924, 1);
      _5932 = QuadReadLaneAt(_5925, 1);
      _5933 = QuadReadLaneAt(_5926, 1);
      _5937 = QuadReadLaneAt(_5924, 2);
      _5938 = QuadReadLaneAt(_5925, 2);
      _5939 = QuadReadLaneAt(_5926, 2);
      _5943 = QuadReadLaneAt(_5924, 3);
      _5944 = QuadReadLaneAt(_5925, 3);
      _5945 = QuadReadLaneAt(_5926, 3);
      _5953 = ((((_5931 + _5928) + _5937) + _5943) * 0.25f);
      _5954 = ((((_5932 + _5929) + _5938) + _5944) * 0.25f);
      _5955 = ((((_5933 + _5930) + _5939) + _5945) * 0.25f);
    } else {
      _5953 = _5924;
      _5954 = _5925;
      _5955 = _5926;
    }
    _5958 = ((((int)(_103) | (int)(_105)) & 1) == 0);
    [branch]
    if (_5958) {
      _5960 = dot(float3(_5953, _5954, _5955), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_103) >> 1), ((int)(_105) >> 1))] = float4(min(60000.0f, _5953), min(60000.0f, _5954), min(60000.0f, _5955), min(60000.0f, select((_1629 != 0), (-0.0f - _5960), _5960)));
    }
    if (!_146) {
      _5973 = QuadReadLaneAt(_5652, 0);
      _5974 = QuadReadLaneAt(_5653, 0);
      _5975 = QuadReadLaneAt(_5654, 0);
      _5976 = QuadReadLaneAt(_5652, 1);
      _5977 = QuadReadLaneAt(_5653, 1);
      _5978 = QuadReadLaneAt(_5654, 1);
      _5982 = QuadReadLaneAt(_5652, 2);
      _5983 = QuadReadLaneAt(_5653, 2);
      _5984 = QuadReadLaneAt(_5654, 2);
      _5988 = QuadReadLaneAt(_5652, 3);
      _5989 = QuadReadLaneAt(_5653, 3);
      _5990 = QuadReadLaneAt(_5654, 3);
      _5998 = ((((_5976 + _5973) + _5982) + _5988) * 0.25f);
      _5999 = ((((_5977 + _5974) + _5983) + _5989) * 0.25f);
      _6000 = ((((_5978 + _5975) + _5984) + _5990) * 0.25f);
    } else {
      _5998 = _5652;
      _5999 = _5653;
      _6000 = _5654;
    }
    _6015 = _isPhotosensitiveMode_isAllolwBlood;
    _6020 = _exposure0.y;
    _6023 = (min(_6020, 20.0f) * 0.04f) * select(((_6015 & 2) != 0), 0.02f, 1.0f);
    _6024 = _6023 * 0.25f;
    _6031 = max(min(60000.0f, (_6024 * (pow(_5998, 1.25f)))), 1e-05f);
    _6032 = max(min(60000.0f, (_6024 * (pow(_5999, 1.25f)))), 1e-05f);
    _6033 = max(min(60000.0f, (_6024 * (pow(_6000, 1.25f)))), 1e-05f);
    _6039 = (max(max(_6031, _6032), _6033) + min(min(_6031, _6032), _6033)) * 0.5f;
    _6043 = min(_6039, 100.0f);
    _6047 = (float)((int)(_103));
    _6048 = (float)((int)(_105));
    _6052 = _bufferSizeAndInvSize.z;
    _6053 = _bufferSizeAndInvSize.w;
    _6055 = _glareSourceSpecularSize.x;
    _6056 = _glareSourceSpecularSize.y;
    _6057 = (float)((uint)((uint)(_6055)));
    _6058 = (float)((uint)((uint)(_6056)));
    _6059 = _6057 * _6052;
    _6061 = _6058 * _6053;
    _6065 = (int)(floor(_6059 * (_6047 + 1.0f)));
    _6066 = (int)(floor(_6061 * (_6048 + 1.0f)));
    if (_5958) {
      [branch]
      if (and((_6066 != ((int)(floor(_6061 * (_6048 + -1.0f))))), (_6065 != ((int)(floor(_6059 * (_6047 + -1.0f))))))) {
        _6086 = ((((float)((int)(_6065))) + 0.5f) / _6057) + _1116;
        _6087 = ((((float)((int)(_6066))) + 0.5f) / _6058) - _1117;
        _6089 = _glareSourceSpecularHistoryWeight;
        _6099 = select(or(or((_6086 < 0.0f), (_6086 > 1.0f)), or((_6087 < 0.0f), (_6087 > 1.0f))), 1.0f, saturate(max(_6089, max(_1828, saturate(1.0f - (saturate(_1663) * 2.0f))))));
        _6101 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6065, _6066, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6111 = max(min(60000.0f, (_6101.x * _6023)), 1e-05f);
        _6112 = max(min(60000.0f, (_6101.y * _6023)), 1e-05f);
        _6113 = max(min(60000.0f, (_6101.z * _6023)), 1e-05f);
        _6119 = (max(max(_6111, _6112), _6113) + min(min(_6111, _6112), _6113)) * 0.5f;
        _6123 = min(_6119, 100.0f);
        _6130 = min(60000.0f, ((_6123 * (_6111 / _6119)) + (_6043 * (_6031 / _6039))));
        _6131 = min(60000.0f, ((_6123 * (_6112 / _6119)) + (_6043 * (_6032 / _6039))));
        _6132 = min(60000.0f, ((_6123 * (_6113 / _6119)) + (_6043 * (_6033 / _6039))));
        [branch]
        if (_6099 < 1.0f) {
          _6137 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6086, _6087), 0.0f);
          _6144 = min(0.0f, (-0.0f - _6137.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6145 = min(0.0f, (-0.0f - _6137.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6146 = min(0.0f, (-0.0f - _6137.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6157 = (((_6144 + _6130) * _6099) - _6144);
          _6158 = (((_6145 + _6131) * _6099) - _6145);
          _6159 = (((_6146 + _6132) * _6099) - _6146);
        } else {
          _6157 = _6130;
          _6158 = _6131;
          _6159 = _6132;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6065, _6066)] = float3(_6157, _6158, _6159);
      }
    }
    if (_5106) {
      _6171 = and((_5683 == 0.0h), and(and((_5848 < 0.010002136h), (_5849 < 0.010002136h)), (_5850 < 0.010002136h)));
    } else {
      _6171 = false;
    }
    _6172 = (_3568 == 96);
    if (or(or(_5106, or(_3675, or(_6172, _3641))), and((_125 <= 10.0f), _3670))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_103, _105)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5652)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5653)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5654)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2605)))))));
      _6198 = _enableSpecularBlur;
      bool __defer_6179_6204 = false;
      if (or(_3641, (_6198 != 0))) {
        if (!_5784) {
          __defer_6179_6204 = true;
        } else {
          _6213 = _5912;
          _6214 = _5913;
          _6215 = _5914;
        }
      } else {
        if (or(_6172, _3675)) {
          __defer_6179_6204 = true;
        } else {
          _6213 = _5912;
          _6214 = _5913;
          _6215 = _5914;
        }
      }
      if (__defer_6179_6204) {
        _6213 = (_5912 + _5652);
        _6214 = (_5913 + _5653);
        _6215 = (_5914 + _5654);
      }
    } else {
      _6213 = (_5912 + _5652);
      _6214 = (_5913 + _5653);
      _6215 = (_5914 + _5654);
    }
    if (and(_377, ((uint)((int)(_3568) + (int)(-51)) > (uint)16))) {
      _6220 = dot(float3(_5904, _5905, _5906), float3(0.212671f, 0.71516f, 0.072169f));
      _6224 = max((max(_6220, 1.0f) / max(_6220, 0.1f)), 0.0f);
      _6235 = ((_6213 - _5904) + (_6224 * _5904));
      _6236 = ((_6214 - _5905) + (_6224 * _5905));
      _6237 = ((_6215 - _5906) + (_6224 * _5906));
    } else {
      _6235 = _6213;
      _6236 = _6214;
      _6237 = _6215;
    }
    _6238 = min(60000.0f, _6235);
    _6239 = min(60000.0f, _6236);
    _6240 = min(60000.0f, _6237);
    if (!_130) {
      [branch]
      if (_6171) {
        _6245 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].x;
        _6246 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].y;
        _6247 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].z;
        _6252 = (_6245 + _6238);
        _6253 = (_6246 + _6239);
        _6254 = (_6247 + _6240);
      } else {
        _6252 = _6238;
        _6253 = _6239;
        _6254 = _6240;
      }
      _6256 = _renderParams.y;
      if (!(_6256 == 0.0f)) {
        _6260 = _exposure3.w;
        _6263 = dot(float3(_6252, _6253, _6254), float3(0.212671f, 0.71516f, 0.072169f));
        _6264 = min((max(0.01f, _6260) * 4096.0f), _6263);
        _6268 = max(1e-09f, _6263);
        _6273 = ((_6264 * _6252) / _6268);
        _6274 = ((_6264 * _6253) / _6268);
        _6275 = ((_6264 * _6254) / _6268);
      } else {
        _6273 = _6252;
        _6274 = _6253;
        _6275 = _6254;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_121 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_960.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6273 *= _rndx_ao;
        _6274 *= _rndx_ao;
        _6275 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_103, _105)] = float4(_6273, _6274, _6275, 1.0f);
    }
  }
}
