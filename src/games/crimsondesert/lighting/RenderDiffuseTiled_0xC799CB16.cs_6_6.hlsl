// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t130, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t131, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t132, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t183, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t201, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t220, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t139, space36);

Texture2D<float4> __3__36__0__0__g_bentCone : register(t148, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t48, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t149, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t162, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t186, space36);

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

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b42, space35) {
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
  // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
  // Description: Declares per-invocation foliage transmission accumulators at main-function scope before the structurally consolidated lighting branches. The hook leaves them at zero when disabled, making the later add-back exactly neutral.
  float _rndx_foliageTransR = 0.0f;
  float _rndx_foliageTransG = 0.0f;
  float _rndx_foliageTransB = 0.0f;
  // RenoDX: <<< [Patch: FoliageTransmission]
  int _72;
  int _73;
  int4 _81;
  int _91;
  int _95;
  uint _101;
  uint _103;
  float _104;
  float _105;
  float _106;
  float _107;
  float _111;
  float _112;
  float _114;
  uint2 _117;
  int _119;
  float _122;
  float _123;
  bool _128;
  float _129;
  float _130;
  bool _131;
  float _132;
  bool _133;
  float _134;
  bool _135;
  float _136;
  bool _137;
  half _278;
  half _279;
  half _280;
  half _281;
  half _282;
  half _320;
  half _321;
  half _322;
  half _323;
  float _348;
  float _349;
  float _350;
  bool _366;
  float _446;
  float _447;
  float _448;
  float _449;
  float _483;
  float _484;
  float _485;
  float _486;
  int _492;
  half _493;
  float _494;
  float _495;
  float _496;
  float _497;
  float _526;
  half _527;
  float _529;
  float _555;
  float _556;
  float _563;
  half _564;
  float _565;
  float _566;
  float _567;
  float _573;
  half _574;
  float _575;
  float _576;
  float _577;
  half _602;
  float _619;
  float _983;
  half _984;
  float _985;
  float _986;
  float _987;
  int _988;
  float _989;
  float _990;
  float _991;
  bool _1013;
  bool _1016;
  bool _1017;
  float _1035;
  float _1046;
  float _1047;
  half _1057;
  half _1058;
  half _1059;
  half _1060;
  half _1061;
  float _1062;
  float _1063;
  float _1075;
  bool _1098;
  float _1107;
  float _1148;
  float _1149;
  float _1240;
  float _1318;
  float _1491;
  float _1492;
  float _1493;
  float _1494;
  int _1495;
  float _1658;
  int _1659;
  float _1716;
  float _1755;
  float _1842;
  float _1843;
  float _1844;
  float _1845;
  float _1847;
  float _1848;
  float _1849;
  float _1850;
  float _1854;
  float _1855;
  float _1856;
  float _1857;
  float _1858;
  float _1883;
  half _1909;
  bool _1922;
  half _1965;
  int _1966;
  float _1967;
  float _1968;
  float _1969;
  float _1995;
  float _2146;
  float _2165;
  float _2169;
  half _2196;
  half _2199;
  half _2200;
  float _2305;
  float _2306;
  float _2341;
  float _2359;
  float _2462;
  int _2463;
  int _2464;
  float _2465;
  float _2466;
  float _2467;
  float _2468;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2690;
  float _2703;
  float _2704;
  float _2705;
  float _2759;
  float _2760;
  float _2824;
  float _2825;
  float _2826;
  float _2895;
  float _2896;
  float _2897;
  float _2912;
  float _2913;
  float _2914;
  float _2915;
  float _2916;
  bool _2978;
  bool _2979;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3086;
  float _3089;
  float _3090;
  float _3091;
  float _3092;
  float _3127;
  float _3128;
  float _3129;
  float _3144;
  float _3145;
  float _3146;
  float _3147;
  float _3176;
  float _3177;
  float _3178;
  float _3179;
  float _3180;
  half _3187;
  half _3188;
  half _3189;
  half _3190;
  half _3191;
  float _3192;
  float _3198;
  half _3199;
  half _3200;
  half _3201;
  half _3202;
  half _3203;
  float _3204;
  float _3205;
  float _3206;
  float _3207;
  float _3208;
  float _3209;
  half _3246;
  half _3247;
  half _3248;
  float _3263;
  float _3264;
  float _3265;
  float _3285;
  float _3350;
  float _3448;
  float _3449;
  float _3450;
  bool _3518;
  bool _3539;
  bool _3541;
  bool _3542;
  float _3559;
  int _3560;
  float _3561;
  float _3562;
  float _3563;
  float _3564;
  float _3608;
  float _3645;
  float _3652;
  float _3653;
  float _3654;
  bool _3678;
  bool _3681;
  bool _3682;
  float _3699;
  float _3700;
  float _3701;
  float _3741;
  float _4008;
  float _4009;
  float _4010;
  float _4011;
  float _4012;
  float _4013;
  float _4014;
  float _4015;
  float _4016;
  float _4188;
  float _4189;
  float _4190;
  float _4191;
  float _4192;
  float _4193;
  float _4194;
  float _4195;
  float _4196;
  float _4286;
  float _4287;
  float _4288;
  float _4327;
  float _4328;
  float _4329;
  float _4332;
  float _4333;
  float _4334;
  float _4362;
  float _4363;
  float _4364;
  float _4365;
  float _4366;
  float _4367;
  float _4433;
  float _4434;
  float _4435;
  float _4436;
  float _4437;
  float _4438;
  float _4439;
  float _4440;
  float _4472;
  float _4473;
  float _4474;
  float _4475;
  float _4476;
  float _4477;
  float _4478;
  float _4479;
  float _4480;
  float _4481;
  float _4482;
  float _4494;
  float _4495;
  float _4496;
  float _4813;
  float _4839;
  float _4840;
  float _4841;
  float _4842;
  float _4843;
  float _4844;
  float _4845;
  float _4846;
  float _4847;
  float _4858;
  float _4859;
  float _4860;
  float _4861;
  float _4862;
  float _4863;
  float _4864;
  float _4865;
  float _4866;
  float _4867;
  float _4868;
  float _4869;
  float _4883;
  float _4884;
  float _4999;
  float _5000;
  float _5001;
  float _5002;
  float _5003;
  float _5004;
  float _5005;
  float _5006;
  float _5007;
  float _5051;
  half _5100;
  half _5101;
  half _5102;
  float _5117;
  float _5152;
  float _5153;
  float _5246;
  float _5247;
  float _5248;
  float _5318;
  float _5319;
  float _5320;
  float _5353;
  float _5354;
  float _5355;
  bool _5381;
  float _5414;
  float _5415;
  float _5416;
  float _5436;
  float _5437;
  float _5438;
  float _5453;
  float _5454;
  float _5455;
  float _5474;
  float _5475;
  float _5476;
  uint4 _146;
  float4 _152;
  half _161;
  half _165;
  half _170;
  half _174;
  half _179;
  half _183;
  uint _186;
  bool _187;
  bool _188;
  float _198;
  float _199;
  float _200;
  float _202;
  half _206;
  half _207;
  half _208;
  int _209;
  half _223;
  half _224;
  float _229;
  float _230;
  float _234;
  float _236;
  float _243;
  float _244;
  float _245;
  float _247;
  float _250;
  float _251;
  float _252;
  float _253;
  float _260;
  float _261;
  float _262;
  half _284;
  half _288;
  half _289;
  half _290;
  half _306;
  half _307;
  half _308;
  half4 _325;
  float _329;
  float _330;
  float _331;
  bool _334;
  half4 _337;
  float4 _352;
  bool _374;
  float _375;
  float _376;
  float _377;
  float _379;
  float _381;
  float _417;
  float _418;
  float _419;
  float _420;
  float _422;
  float _423;
  float _424;
  float _425;
  bool _428;
  bool _429;
  bool _431;
  bool _435;
  float4 _440;
  uint _468;
  int _470;
  float4 _477;
  bool _501;
  float _508;
  float _539;
  float _540;
  float _542;
  float _543;
  float _544;
  float _558;
  float4 _579;
  float _586;
  float _587;
  float _588;
  float _590;
  float _591;
  float _592;
  float _593;
  float _603;
  float _620;
  float _621;
  float _622;
  float _623;
  float _624;
  float _625;
  float _626;
  float _627;
  float _633;
  float _637;
  float _638;
  float _639;
  float _643;
  float _644;
  float _645;
  float _652;
  float _662;
  float _663;
  float _664;
  float _665;
  float _666;
  float _667;
  float _676;
  float _681;
  float _687;
  float _688;
  float _692;
  float _693;
  float _698;
  float _699;
  float _700;
  float _701;
  float _713;
  float _717;
  float _727;
  float _728;
  float _732;
  float _734;
  float _735;
  float _748;
  float _758;
  float _759;
  float _760;
  float _769;
  float2 _778;
  float2 _781;
  float2 _784;
  float _791;
  float _792;
  float _793;
  float _794;
  float _795;
  float _796;
  float _797;
  float _798;
  float _799;
  float _800;
  float _801;
  float _802;
  float _803;
  float _804;
  float _805;
  float _806;
  float _807;
  float _808;
  float _818;
  float _819;
  float _820;
  float _821;
  float _822;
  float _823;
  float _831;
  float _832;
  float _833;
  float _834;
  float _836;
  float _837;
  float _838;
  float _839;
  float _840;
  float _841;
  float _844;
  float _845;
  float _846;
  float _856;
  float _879;
  float _883;
  float _887;
  float _905;
  float _912;
  float _913;
  float _914;
  float _923;
  float _930;
  float _937;
  float _965;
  float _966;
  float _967;
  float _968;
  float _969;
  float _998;
  float _999;
  float _1000;
  half2 _1002;
  bool _1010;
  bool _1022;
  bool _1023;
  float _1026;
  bool _1028;
  bool _1030;
  uint _1037;
  half _1048;
  bool _1052;
  int _1064;
  bool _1065;
  bool _1066;
  bool _1067;
  float _1068;
  float _1069;
  float _1070;
  float _1071;
  float _1076;
  int _1077;
  bool _1078;
  float _1135;
  float2 _1142;
  float _1153;
  float _1156;
  float _1157;
  float _1165;
  float _1171;
  float _1172;
  int _1175;
  int _1176;
  float _1177;
  float _1178;
  float _1183;
  float _1184;
  int4 _1187;
  int _1210;
  float _1248;
  float _1249;
  float _1250;
  float _1251;
  float _1255;
  float _1272;
  float _1273;
  float _1276;
  bool _1291;
  float _1293;
  float _1295;
  bool _1299;
  float _1326;
  float _1331;
  float _1332;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1337;
  float _1338;
  float _1340;
  float _1353;
  float _1354;
  float _1355;
  float _1356;
  int _1358;
  int _1359;
  int _1360;
  int _1361;
  bool _1383;
  int _1385;
  bool _1387;
  int _1389;
  bool _1391;
  int _1393;
  bool _1395;
  bool _1408;
  bool _1410;
  bool _1419;
  bool _1441;
  int4 _1497;
  float _1516;
  float _1517;
  float _1518;
  float _1520;
  float _1525;
  float _1540;
  float _1541;
  float _1542;
  float _1544;
  float _1549;
  float _1564;
  float _1565;
  float _1566;
  float _1568;
  float _1573;
  float _1588;
  float _1589;
  float _1590;
  float _1592;
  float _1597;
  float _1600;
  float _1617;
  float _1618;
  float _1619;
  float _1620;
  float _1625;
  float _1627;
  float _1629;
  float _1631;
  float _1633;
  float _1634;
  float _1635;
  float _1636;
  int _1639;
  int _1640;
  int _1648;
  int _1650;
  float _1669;
  uint _1670;
  half4 _1672;
  uint _1677;
  half4 _1678;
  half4 _1683;
  half4 _1688;
  float _1693;
  float _1702;
  float _1707;
  float _1720;
  bool _1721;
  float _1722;
  float _1724;
  float4 _1727;
  float _1732;
  float _1734;
  float _1736;
  float _1737;
  float _1738;
  float _1739;
  float _1797;
  float _1814;
  float _1815;
  float _1816;
  float _1821;
  float _1837;
  float _1865;
  float _1866;
  float _1867;
  float _1874;
  float _1875;
  float _1876;
  float _1884;
  float _1890;
  float _1900;
  float _1901;
  float _1902;
  float _1904;
  float _1910;
  bool _1911;
  bool _1914;
  bool _1924;
  half _1927;
  uint _1950;
  int _1952;
  float4 _1959;
  float _1971;
  float _1975;
  float _1976;
  float _1977;
  float _1983;
  float _1986;
  float _1996;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2007;
  float _2012;
  float _2014;
  float _2016;
  float _2040;
  float _2044;
  float _2048;
  float _2052;
  float _2082;
  float _2087;
  float _2088;
  int _2097;
  bool _2100;
  float _2102;
  float _2106;
  float _2111;
  float _2137;
  float _2148;
  float _2154;
  float _2175;
  float _2179;
  half _2185;
  half _2191;
  float _2201;
  float _2202;
  float _2203;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2259;
  float _2264;
  float _2265;
  float _2266;
  float _2267;
  float _2268;
  float _2276;
  float _2278;
  float _2293;
  bool _2295;
  float _2318;
  float _2321;
  float _2322;
  float _2323;
  float _2324;
  bool _2326;
  float _2360;
  bool _2362;
  float _2373;
  float _2374;
  int _2377;
  int _2378;
  float _2379;
  float _2380;
  int4 _2390;
  int _2397;
  float _2426;
  float _2427;
  float _2428;
  float _2429;
  float _2445;
  float _2446;
  float _2447;
  float _2448;
  bool _2469;
  uint _2470;
  half4 _2472;
  float _2485;
  uint _2491;
  half4 _2492;
  float _2505;
  half4 _2515;
  float _2528;
  half4 _2538;
  float _2551;
  float _2573;
  float _2575;
  float _2577;
  float _2579;
  float _2580;
  float _2587;
  float _2594;
  float _2601;
  float _2626;
  float _2627;
  float _2628;
  float _2641;
  float _2651;
  float _2652;
  float _2653;
  float _2665;
  float _2670;
  bool _2671;
  int _2673;
  bool _2693;
  float _2694;
  float _2695;
  float _2696;
  float _2697;
  float _2707;
  float _2708;
  float _2709;
  bool _2711;
  float _2712;
  float _2713;
  float _2714;
  float2 _2729;
  float2 _2735;
  float _2742;
  float _2743;
  float _2745;
  float _2753;
  float _2755;
  float _2762;
  float _2765;
  float _2766;
  float _2768;
  float _2776;
  float _2777;
  float _2778;
  float4 _2783;
  float _2787;
  float _2788;
  float _2789;
  float _2791;
  float _2795;
  float _2796;
  float _2797;
  float _2799;
  float2 _2812;
  float _2819;
  float _2832;
  float2 _2837;
  float2 _2842;
  float _2846;
  float _2848;
  float _2865;
  float _2869;
  float _2870;
  float _2871;
  float _2878;
  float2 _2902;
  float _2919;
  float _2926;
  float _2927;
  float _2928;
  float _2949;
  float4 _2959;
  bool _2989;
  float4 _3011;
  float _3027;
  float _3030;
  float _3043;
  float _3044;
  float _3045;
  float _3050;
  float _3055;
  float _3066;
  float _3084;
  float _3096;
  bool _3097;
  float _3100;
  float _3148;
  float _3149;
  float _3150;
  float _3155;
  float _3158;
  float _3165;
  float _3166;
  half4 _3211;
  uint _3218;
  float _3234;
  float _3235;
  float _3236;
  float _3238;
  bool _3251;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3301;
  float _3306;
  float _3312;
  float _3320;
  float _3327;
  float2 _3355;
  float _3377;
  float _3395;
  float _3396;
  float _3397;
  float _3413;
  float _3421;
  float _3433;
  float _3436;
  float _3442;
  float _3470;
  float _3472;
  float _3479;
  float _3480;
  float _3481;
  float _3482;
  float _3498;
  float _3499;
  float _3500;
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
  float _3543;
  float _3544;
  float _3545;
  uint16_t _3547;
  float _3569;
  float _3570;
  float _3571;
  float _3572;
  float _3583;
  float _3588;
  float _3589;
  float _3590;
  float _3592;
  float _3593;
  float _3594;
  float _3595;
  bool _3598;
  float _3600;
  bool _3601;
  float _3614;
  float _3624;
  float _3625;
  float _3626;
  float _3627;
  int _3628;
  bool _3629;
  bool _3632;
  float _3646;
  float _3655;
  float _3656;
  bool _3658;
  float _3660;
  float _3661;
  float _3662;
  float _3687;
  float _3702;
  float _3703;
  float _3704;
  float _3705;
  float _3706;
  float _3707;
  float _3709;
  float _3710;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3716;
  float _3718;
  float _3719;
  float _3721;
  bool _3722;
  bool _3723;
  bool _3724;
  float _3755;
  float _3759;
  float4 _3764;
  float _3768;
  float _3769;
  float _3770;
  float _3771;
  float _3782;
  float _3783;
  float _3789;
  float _3793;
  float _3794;
  float _3795;
  float _3799;
  float _3800;
  float _3801;
  float _3808;
  float _3812;
  float _3819;
  float _3820;
  float _3821;
  float _3822;
  float _3823;
  float _3824;
  float _3826;
  float _3840;
  float _3841;
  float _3848;
  float _3857;
  float _3862;
  float _3868;
  float _3869;
  float _3873;
  float _3874;
  float _3879;
  float _3880;
  float _3881;
  float _3882;
  float _3894;
  float _3898;
  float _3908;
  float _3909;
  float _3913;
  float _3915;
  float _3916;
  float _3929;
  float _3936;
  float _3937;
  float _3947;
  float _3958;
  float _3963;
  float _3982;
  float _3984;
  float _3986;
  float _3988;
  float _3995;
  float _3996;
  float _3997;
  float _4004;
  float _4005;
  float _4006;
  bool _4018;
  bool _4019;
  bool _4020;
  float _4035;
  float _4041;
  float _4042;
  float _4043;
  float _4044;
  float _4045;
  float _4046;
  float _4047;
  float _4054;
  float _4067;
  float _4070;
  float _4071;
  float _4073;
  float _4076;
  float _4077;
  float _4078;
  float _4082;
  float _4083;
  float _4084;
  float _4085;
  float _4086;
  float _4087;
  float _4099;
  float _4103;
  float _4107;
  float _4108;
  float _4109;
  float _4110;
  float _4122;
  float _4126;
  float _4142;
  float _4147;
  float _4148;
  float _4158;
  float _4183;
  float _4199;
  float _4200;
  float _4201;
  float _4202;
  float _4205;
  float _4206;
  float _4207;
  float _4212;
  float _4213;
  float _4240;
  float _4243;
  float _4244;
  float _4246;
  float _4249;
  float _4250;
  float _4254;
  float _4255;
  float _4256;
  float _4258;
  float _4259;
  float _4271;
  float _4275;
  float _4296;
  float _4308;
  float _4312;
  float _4319;
  float _4339;
  float _4348;
  float _4370;
  float _4374;
  float _4375;
  float _4376;
  float _4377;
  float _4378;
  float _4379;
  float _4381;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4387;
  float _4389;
  float _4391;
  float _4393;
  float _4404;
  float _4407;
  float _4462;
  float _4463;
  float _4464;
  float _4486;
  float _4498;
  float _4502;
  float _4503;
  float _4505;
  float _4510;
  float _4518;
  float _4524;
  float _4526;
  float _4531;
  float _4546;
  float _4556;
  float _4559;
  float _4561;
  float _4577;
  float _4578;
  float _4579;
  float _4586;
  float2 _4595;
  float2 _4598;
  float2 _4601;
  float _4610;
  float _4611;
  float _4612;
  float _4613;
  float _4614;
  float _4615;
  float _4616;
  float _4617;
  float _4618;
  float _4619;
  float _4620;
  float _4621;
  float _4622;
  float _4623;
  float _4624;
  float _4625;
  float _4626;
  float _4627;
  float _4637;
  float _4638;
  float _4639;
  float _4640;
  float _4641;
  float _4642;
  float _4650;
  float _4651;
  float _4652;
  float _4653;
  float _4655;
  float _4656;
  float _4657;
  float _4658;
  float _4659;
  float _4660;
  float _4664;
  float _4665;
  float _4675;
  float _4698;
  float _4702;
  float _4706;
  float _4724;
  float _4731;
  float _4732;
  float _4733;
  float _4737;
  float _4744;
  float _4751;
  float _4761;
  float _4782;
  float _4814;
  float _4824;
  float _4848;
  float _4849;
  float _4850;
  float _4852;
  float _4854;
  float _4856;
  float _4877;
  float _4879;
  float _4886;
  float _4889;
  float _4890;
  float _4892;
  float4 _4900;
  float _4904;
  float _4905;
  float _4906;
  float _4908;
  float _4912;
  float _4913;
  float _4914;
  float _4916;
  float _4917;
  float _4918;
  float _4919;
  float _4931;
  float _4932;
  float _4935;
  float _4936;
  float _4950;
  float _4952;
  float _4954;
  float _4955;
  float _4957;
  float _4973;
  float _4980;
  float _4985;
  float _5014;
  float _5015;
  float _5016;
  uint _5019;
  bool _5034;
  float _5066;
  float _5070;
  float _5071;
  float _5072;
  float _5075;
  half _5082;
  half _5083;
  half _5084;
  half _5107;
  float _5108;
  float _5109;
  float _5110;
  float _5118;
  float _5124;
  float _5131;
  float _5132;
  float _5133;
  float _5134;
  float _5135;
  float _5136;
  float2 _5148;
  float _5157;
  float _5158;
  float _5159;
  float _5161;
  float _5168;
  float _5169;
  float _5170;
  float _5187;
  float _5188;
  float _5189;
  float _5190;
  float _5201;
  half _5211;
  half _5212;
  half _5213;
  float _5215;
  float _5216;
  float _5217;
  float _5221;
  float _5229;
  float _5253;
  float _5263;
  float _5264;
  float _5265;
  float _5294;
  float _5295;
  float _5296;
  float _5297;
  float _5310;
  float _5311;
  float _5312;
  float _5324;
  float _5325;
  float _5326;
  float _5328;
  float _5329;
  float _5330;
  float _5331;
  float _5332;
  float _5333;
  float _5337;
  float _5338;
  float _5339;
  float _5343;
  float _5344;
  float _5345;
  float _5360;
  float _5421;
  float _5425;
  float _5439;
  float _5440;
  float _5441;
  float _5446;
  float _5447;
  float _5448;
  float _5464;
  float _5465;
  float _5469;
  int _58[4];
  _72 = (int)(SV_GroupID.x) & 15;
  _73 = (uint)((uint)(_72)) >> 2;
  _81 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _58[0] = _81.x;
  _58[1] = _81.y;
  _58[2] = _81.z;
  _58[3] = _81.w;
  _91 = _58[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _95 = select((((int)(SV_GroupID.x) & 16) == 0), _91, ((uint)((uint)(_91)) >> 16));
  _101 = (uint)((uint)((uint)((int)((int)(_72) - (int)((int)(_73) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_95)) << 5)) & 8160));
  _103 = (uint)((uint)((uint)((int)(_73) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_95)) >> 3) & 8160));
  _104 = (float)((uint)((uint)(_101)));
  _105 = (float)((uint)((uint)(_103)));
  _106 = _104 + 0.5f;
  _107 = _105 + 0.5f;
  _111 = _bufferSizeAndInvSize.z * _106;
  _112 = _107 * _bufferSizeAndInvSize.w;
  _114 = __3__36__0__0__g_depth.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_depth_load]
  _117 = __3__36__0__0__g_stencil.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _119 = _117.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _122 = max(1e-07f, _114.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _123 = _nearFarProj.x / _122;
  _128 = ((_114.x < 1e-07f) || (_114.x == 1.0f)) || (_119 == 10);
  _129 = (float)((bool)(_128));
  _130 = QuadReadLaneAt(_129, 0);
  _131 = !(_130 == 0.0f);
  _132 = QuadReadLaneAt(_129, 1);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_129, 2);
  _135 = !(_134 == 0.0f);
  _136 = QuadReadLaneAt(_129, 3);
  _137 = !(_136 == 0.0f);
  if (!(((_131 && _133) && _135) && _137)) {
    _146 = __3__36__0__0__g_baseColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _152 = __3__36__0__0__g_normal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_normal_load]
    _161 = half(((float)((uint)((uint)(((uint)((uint)(_146.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _165 = half(((float)((uint)((uint)(_146.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _170 = half(((float)((uint)((uint)(((uint)((uint)(_146.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _174 = half(((float)((uint)((uint)(_146.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _179 = half(((float)((uint)((uint)(((uint)((uint)(_146.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _183 = half(((float)((uint)((uint)(_146.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _186 = (uint)((_152.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _187 = (_186 == 1);
    _188 = (_186 == 3);
    _198 = (saturate(_152.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _199 = (saturate(_152.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _200 = (saturate(_152.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _202 = rsqrt(dot(float3(_198, _199, _200), float3(_198, _199, _200)));  // [sem: invLength]
    _206 = half(_202 * _198);
    _207 = half(_202 * _199);
    _208 = half(_200 * _202);
    _209 = _117.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_209 == 24)) {
      _223 = ((half)(_179 * 2.0h)) + -1.0h;
      _224 = ((half)(_183 * 2.0h)) + -1.0h;
      _229 = float(_223 + _224) * 0.5f;
      _230 = float(_223 - _224) * 0.5f;
      _234 = (1.0f - abs(_229)) - abs(_230);
      _236 = rsqrt(dot(float3(_229, _230, _234), float3(_229, _230, _234)));  // [sem: invLength]
      _243 = float(_206);
      _244 = float(_207);
      _245 = float(_208);
      _247 = select((_208 >= 0.0h), 1.0f, -1.0f);
      _250 = -0.0f - (1.0f / (_247 + _245));
      _251 = _244 * _250;
      _252 = _251 * _243;
      _253 = _247 * _243;
      _260 = float(half(_236 * _229));
      _261 = float(half(_236 * _230));
      _262 = float(half(_236 * _234));
      _278 = (half)(half(((float)((uint)((uint)(_146.z & 255)))) * 0.003921569f));
      _279 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_146.z)) >> 8) & 255)))) * 0.003921569f));
      _280 = (half)(half(mad(_262, _243, mad(_261, _252, (_260 * (((_253 * _243) * _250) + 1.0f))))));
      _281 = (half)(half(mad(_262, _244, mad(_261, ((_251 * _244) + _247), ((_260 * _247) * _252)))));
      _282 = (half)(half(mad(_262, _245, mad(_261, (-0.0f - _244), (-0.0f - (_253 * _260))))));
    } else {
      _278 = _183;
      _279 = _179;
      _280 = _206;
      _281 = _207;
      _282 = _208;
    }
    _284 = rsqrt((half)(dot(half3(_280, _281, _282), half3(_280, _281, _282))));  // [sem: invLength]
    _288 = saturate((half)(_161 * _161));  // [sem: expr_sat]
    _289 = saturate((half)(_165 * _165));  // [sem: expr_sat]
    _290 = saturate((half)(_170 * _170));  // [sem: expr_sat]
    // [sem: expr_sat]
    _306 = saturate((half)(((half)(((half)(_289 * 0.3395996h)) + ((half)(_288 * 0.61328125h)))) + ((half)(_290 * 0.04736328h))));
    // [sem: expr_sat]
    _307 = saturate((half)(((half)(((half)(_289 * 0.9165039h)) + ((half)(_288 * 0.07019043h)))) + ((half)(_290 * 0.013450623h))));
    // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_289 * 0.109558105h)) + ((half)(_288 * 0.020614624h)))) + ((half)(_290 * 0.8696289h))));
    if (!((uint)((int)(_119) + (int)(-65)) < (uint)2)) {
      _320 = ((half)(_284 * _280));
      _321 = ((half)(_284 * _281));
      _322 = ((half)(_284 * _282));
      _323 = (half)(select(((_119 == 24) || (_119 == 29)), 0.0f, _174));
    } else {
      _320 = _206;
      _321 = _207;
      _322 = _208;
      _323 = _174;
    }
    half4 _325 = __3__36__0__0__g_diffuseResult.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _329 = float(_325.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _330 = float(_325.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _331 = float(_325.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _334 = (_renderParams2.y > 0.0f);
    [branch]
    if (_334) {
      half4 _337 = __3__36__0__0__g_sceneDiffuse.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _348 = (float(_337.x) + _329);
      _349 = (float(_337.y) + _330);
      _350 = (float(_337.z) + _331);
    } else {
      _348 = _329;
      _349 = _330;
      _350 = _331;
    }
    _352 = __3__36__0__0__g_specularResult.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    if ((uint)_119 > (uint)11) {
      if (!(((uint)_119 < (uint)21) || (_119 == 107))) {
        _366 = (_119 == 7);
      } else {
        _366 = true;
      }
    } else {
      if (!(_119 == 6)) {
        _366 = (_119 == 7);
      } else {
        _366 = true;
      }
    }
    _374 = ((uint)((int)(_119) + (int)(-27)) < (uint)2) || ((_119 == 26) || (((uint)((int)(_119) + (int)(-105)) < (uint)2) || _188));
    _375 = float(_320);
    _376 = float(_321);
    _377 = float(_322);
    _379 = (_111 * 2.0f) + -1.0f;
    _381 = 1.0f - (_112 * 2.0f);
    _417 = mad((_invViewProjRelative[3].z), _122, mad((_invViewProjRelative[3].y), _381, ((_invViewProjRelative[3].x) * _379))) + (_invViewProjRelative[3].w);
    _418 = (mad((_invViewProjRelative[0].z), _122, mad((_invViewProjRelative[0].y), _381, ((_invViewProjRelative[0].x) * _379))) + (_invViewProjRelative[0].w)) / _417;
    _419 = (mad((_invViewProjRelative[1].z), _122, mad((_invViewProjRelative[1].y), _381, ((_invViewProjRelative[1].x) * _379))) + (_invViewProjRelative[1].w)) / _417;
    _420 = (mad((_invViewProjRelative[2].z), _122, mad((_invViewProjRelative[2].y), _381, ((_invViewProjRelative[2].x) * _379))) + (_invViewProjRelative[2].w)) / _417;
    _422 = rsqrt(dot(float3(_418, _419, _420), float3(_418, _419, _420)));  // [sem: invLength]
    _423 = _422 * _418;
    _424 = _422 * _419;
    _425 = _422 * _420;
    _428 = (_209 == 66) || (_119 == 53);
    _429 = (_119 == 33);
    _431 = (_119 == 54);
    _435 = (_119 == 55);
    if (((_209 == 64) || (_431 || (_429 || _428))) || (_435 || _374)) {
      _440 = __3__36__0__0__g_character.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_character_load]
      _446 = _440.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _447 = _440.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = _440.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = _440.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _446 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _447 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_429) {
      if (_431) {
        if ((((int)((uint)((_448 * 255.0f) + 0.5f))) & 112) == 0) {
          _492 = 52;
          _493 = _323;
          _494 = 0.0f;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
        } else {
          _468 = (uint)((_448 * 255.0f) + 0.5f);
          _470 = ((uint)((uint)(_468)) >> 4) & 7;
          if (!(_470 == 0)) {
            _477 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_470) + (int)(1)))];
            _483 = min((1.0f - _477.y), _477.x);
            _484 = (((float)((uint)((uint)(_468 & 15)))) * 0.06666667f);
            _485 = _477.y;
            _486 = _477.x;
          } else {
            _483 = 0.0f;
            _484 = 0.0f;
            _485 = 0.0f;
            _486 = 0.0f;
          }
          _492 = _119;
          _493 = (half)(half(_effectiveMetallicForVelvet * _486));
          _494 = _483;
          _495 = _484;
          _496 = _485;
          _497 = _486;
        }
      } else {
        if (_435) {
          if ((((int)((uint)((_448 * 255.0f) + 0.5f))) & 127) == 0) {
            _492 = 52;
            _493 = _323;
            _494 = 0.0f;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
          } else {
            _492 = 55;
            _493 = _323;
            _494 = 0.0f;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
          }
        } else {
          _492 = _119;
          _493 = _323;
          _494 = 0.0f;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
        }
      }
    } else {
      _468 = (uint)((_448 * 255.0f) + 0.5f);
      _470 = ((uint)((uint)(_468)) >> 4) & 7;
      if (!(_470 == 0)) {
        _477 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_470) + (int)(1)))];
        _483 = min((1.0f - _477.y), _477.x);
        _484 = (((float)((uint)((uint)(_468 & 15)))) * 0.06666667f);
        _485 = _477.y;
        _486 = _477.x;
      } else {
        _483 = 0.0f;
        _484 = 0.0f;
        _485 = 0.0f;
        _486 = 0.0f;
      }
      _492 = _119;
      _493 = (half)(half(_effectiveMetallicForVelvet * _486));
      _494 = _483;
      _495 = _484;
      _496 = _485;
      _497 = _486;
    }
    if (_492 == 66) {
      _529 = float(_493);
      _563 = _529;
      _564 = 0.0h;
      _565 = ((_446 * 2.0f) + -1.0f);
      _566 = ((_447 * 2.0f) + -1.0f);
      _567 = ((_448 * 2.0f) + -1.0f);
      if ((_492 == 53) || ((_492 & 126) == 66)) {
        _573 = _563;
        _574 = _564;
        _575 = _565;
        _576 = _566;
        _577 = _567;
        _579 = __3__36__0__0__g_bentCone.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _586 = (_579.x * 2.0f) + -1.0f;
        _587 = (_579.y * 2.0f) + -1.0f;
        _588 = (_579.z * 2.0f) + -1.0f;
        _590 = rsqrt(dot(float3(_586, _587, _588), float3(_586, _587, _588)));  // [sem: invLength]
        _591 = _586 * _590;
        _592 = _587 * _590;
        _593 = _588 * _590;
        if (!((_renderParams.z > 0.0f) || _334)) {
          _602 = (half)(saturate((half)(_279 + 0.15002441h)));
        } else {
          _602 = _279;
        }
        _603 = float(_602);
        if (_492 == 53) {
          _619 = (((asfloat(_globalLightParams.z) * _603) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
        } else {
          _619 = _bevelParams.y;
        }
        _620 = float(_306);
        _621 = float(_307);
        _622 = float(_308);
        _623 = dot(float3(_575, _576, _577), float3(_591, _592, _593));
        _624 = -0.0f - _423;
        _625 = -0.0f - _424;
        _626 = -0.0f - _425;
        _627 = dot(float3(_575, _576, _577), float3(_624, _625, _626));
        _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
        _637 = _591 - (_623 * _575);
        _638 = _592 - (_623 * _576);
        _639 = _593 - (_623 * _577);
        _643 = _624 - (_627 * _575);
        _644 = _625 - (_627 * _576);
        _645 = _626 - (_627 * _577);
        // [sem: invLength]
        _652 = rsqrt((dot(float3(_643, _644, _645), float3(_643, _644, _645)) * dot(float3(_637, _638, _639), float3(_637, _638, _639))) + 0.0001f) * dot(float3(_637, _638, _639), float3(_643, _644, _645));
        _662 = min(max(_603, 0.09803922f), 1.0f);
        _663 = _662 * _662;
        _664 = _663 * 0.5f;
        _665 = _663 * 2.0f;
        _666 = _627 + _623;
        _667 = _666 - _619;
        _676 = 1.0f / ((1.19f / _633) + (_633 * 0.36f));
        _681 = ((_676 * (0.6f - (_652 * 0.8f))) + 1.0f) * sqrt(saturate((_652 * 0.5f) + 0.5f));
        _687 = 1.0f - (sqrt(saturate(1.0f - (_681 * _681))) * _633);
        _688 = _687 * _687;
        _692 = 0.9534794f - ((_688 * _688) * (_687 * 0.9534794f));
        _693 = _676 * _681;
        _698 = (sqrt(1.0f - (_693 * _693)) * 0.5f) / _633;
        _699 = log2(_620);
        _700 = log2(_621);
        _701 = log2(_622);
        _713 = ((_692 * _692) * (exp2((((_667 * _667) * -0.5f) / (_664 * _664)) * 1.442695f) / (_663 * 1.2533141f))) * exp2(-5.741926f - (_652 * 5.265837f));
        _717 = _666 - (_619 * 4.0f);
        _727 = 1.0f - (_633 * 0.5f);
        _728 = _727 * _727;
        _732 = (_728 * _728) * (0.9534794f - (_633 * 0.4767397f));
        _734 = 0.9534794f - _732;
        _735 = 0.8f / _633;
        _748 = (((_734 * _734) * (_732 + 0.046520565f)) * (exp2((((_717 * _717) * -0.5f) / (_665 * _665)) * 1.442695f) / (_663 * 5.0132565f))) * exp2((_652 * 24.525816f) + -24.208424f);
        _758 = min(0.0f, (-0.0f - ((_713 * exp2(_699 * _698)) + (_748 * exp2(_735 * _699)))));
        _759 = min(0.0f, (-0.0f - ((_713 * exp2(_700 * _698)) + (_748 * exp2(_735 * _700)))));
        _760 = min(0.0f, (-0.0f - ((_713 * exp2(_701 * _698)) + (_748 * exp2(_735 * _701)))));
        _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_575, _576, _577))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _778 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_699 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _781 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_700 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _784 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_701 * 1.5f)))), 0.0f);
        _791 = min(0.99f, _778.x);
        _792 = min(0.99f, _781.x);
        _793 = min(0.99f, _784.x);
        _794 = min(0.99f, _778.y);
        _795 = min(0.99f, _781.y);
        _796 = min(0.99f, _784.y);
        _797 = _791 * _791;
        _798 = _792 * _792;
        _799 = _793 * _793;
        _800 = _794 * _794;
        _801 = _795 * _795;
        _802 = _796 * _796;
        _803 = _800 * _794;
        _804 = _801 * _795;
        _805 = _802 * _796;
        _806 = 1.0f - _797;
        _807 = 1.0f - _798;
        _808 = 1.0f - _799;
        _818 = _806 * _806;
        _819 = _807 * _807;
        _820 = _808 * _808;
        _821 = _818 * _806;
        _822 = _819 * _807;
        _823 = _820 * _808;
        _831 = min(max(_603, 0.18f), 0.6f);
        _832 = _831 * _831;
        _833 = _832 * 0.25f;
        _834 = _832 * 4.0f;
        _836 = (_792 + _791) + _793;
        _837 = _791 / _836;
        _838 = _792 / _836;
        _839 = _793 / _836;
        _840 = dot(float3(_832, _833, _834), float3(_837, _838, _839));
        _841 = _840 * _840;
        _844 = asin(min(max(_627, -1.0f), 1.0f)) + asin(min(max(_623, -1.0f), 1.0f));
        _845 = _844 * 0.5f;
        _846 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_837, _838, _839));
        _856 = _846 * _846;
        _879 = (_795 + _794) + _796;
        _883 = dot(float3(_832, _833, _834), float3((_794 / _879), (_795 / _879), (_796 / _879)));
        _887 = sqrt((_883 * _883) + (_841 * 2.0f));
        _905 = (_883 * 3.0f) + (_840 * 2.0f);
        _912 = (((_803 + _794) * ((_797 * 0.7f) + 1.0f)) * _887) / ((_905 * _803) + _794);
        _913 = (((_804 + _795) * ((_798 * 0.7f) + 1.0f)) * _887) / ((_905 * _804) + _795);
        _914 = (((_805 + _796) * ((_799 * 0.7f) + 1.0f)) * _887) / ((_905 * _805) + _796);
        _923 = _845 - (((_856 * (((_797 * 4.0f) * _800) + (_818 * 2.0f))) * (1.0f - ((_800 * 2.0f) / _818))) / _821);
        _930 = _845 - (((_856 * (((_798 * 4.0f) * _801) + (_819 * 2.0f))) * (1.0f - ((_801 * 2.0f) / _819))) / _822);
        _937 = _845 - (((_856 * (((_799 * 4.0f) * _802) + (_820 * 2.0f))) * (1.0f - ((_802 * 2.0f) / _820))) / _823);
        _965 = exp2((((_844 * -0.25f) * _845) / _841) * 1.442695f) * 1.4f;
        _966 = ((((((_803 * _797) / _821) + ((_794 * _797) / _806)) * 4.3982296f) * exp2((((_923 * _923) * -0.5f) / ((_912 * _912) + _841)) * 1.442695f)) + ((((_778.x + _758) * 0.25f) - _758) * 6.2831855f)) * _965;
        _967 = ((((((_804 * _798) / _822) + ((_795 * _798) / _807)) * 4.3982296f) * exp2((((_930 * _930) * -0.5f) / ((_913 * _913) + _841)) * 1.442695f)) + ((((_781.x + _759) * 0.25f) - _759) * 6.2831855f)) * _965;
        _968 = ((((((_805 * _799) / _823) + ((_796 * _799) / _808)) * 4.3982296f) * exp2((((_937 * _937) * -0.5f) / ((_914 * _914) + _841)) * 1.442695f)) + ((((_784.x + _760) * 0.25f) - _760) * 6.2831855f)) * _965;
        _969 = max(0.125f, _573);
        _983 = _573;
        _984 = _574;
        _985 = _575;
        _986 = _576;
        _987 = _577;
        _988 = _492;
        _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
        _990 = max(0.01f, (lerp(_967, _621, _969)));
        _991 = max(0.01f, (lerp(_968, _622, _969)));
      } else {
        _983 = _563;
        _984 = _564;
        _985 = _565;
        _986 = _566;
        _987 = _567;
        _988 = _492;
        _989 = 0.0f;
        _990 = 0.0f;
        _991 = 0.0f;
      }
    } else {
      _501 = (_492 == 53);
      if ((_492 == 67) || _501) {
        _508 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
        if (!(float(_493) > (frac(frac(dot(float2(((_508 * 32.665f) + _104), ((_508 * 11.815f) + _105)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if ((_492 & 126) == 66) {
            _529 = 1.0f;
            _563 = _529;
            _564 = 0.0h;
            _565 = ((_446 * 2.0f) + -1.0f);
            _566 = ((_447 * 2.0f) + -1.0f);
            _567 = ((_448 * 2.0f) + -1.0f);
            if ((_492 == 53) || ((_492 & 126) == 66)) {
              _573 = _563;
              _574 = _564;
              _575 = _565;
              _576 = _566;
              _577 = _567;
              _579 = __3__36__0__0__g_bentCone.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _586 = (_579.x * 2.0f) + -1.0f;
              _587 = (_579.y * 2.0f) + -1.0f;
              _588 = (_579.z * 2.0f) + -1.0f;
              _590 = rsqrt(dot(float3(_586, _587, _588), float3(_586, _587, _588)));  // [sem: invLength]
              _591 = _586 * _590;
              _592 = _587 * _590;
              _593 = _588 * _590;
              if (!((_renderParams.z > 0.0f) || _334)) {
                _602 = (half)(saturate((half)(_279 + 0.15002441h)));
              } else {
                _602 = _279;
              }
              _603 = float(_602);
              if (_492 == 53) {
                _619 = (((asfloat(_globalLightParams.z) * _603) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
              } else {
                _619 = _bevelParams.y;
              }
              _620 = float(_306);
              _621 = float(_307);
              _622 = float(_308);
              _623 = dot(float3(_575, _576, _577), float3(_591, _592, _593));
              _624 = -0.0f - _423;
              _625 = -0.0f - _424;
              _626 = -0.0f - _425;
              _627 = dot(float3(_575, _576, _577), float3(_624, _625, _626));
              _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
              _637 = _591 - (_623 * _575);
              _638 = _592 - (_623 * _576);
              _639 = _593 - (_623 * _577);
              _643 = _624 - (_627 * _575);
              _644 = _625 - (_627 * _576);
              _645 = _626 - (_627 * _577);
              // [sem: invLength]
              _652 = rsqrt((dot(float3(_643, _644, _645), float3(_643, _644, _645)) * dot(float3(_637, _638, _639), float3(_637, _638, _639))) + 0.0001f) * dot(float3(_637, _638, _639), float3(_643, _644, _645));
              _662 = min(max(_603, 0.09803922f), 1.0f);
              _663 = _662 * _662;
              _664 = _663 * 0.5f;
              _665 = _663 * 2.0f;
              _666 = _627 + _623;
              _667 = _666 - _619;
              _676 = 1.0f / ((1.19f / _633) + (_633 * 0.36f));
              _681 = ((_676 * (0.6f - (_652 * 0.8f))) + 1.0f) * sqrt(saturate((_652 * 0.5f) + 0.5f));
              _687 = 1.0f - (sqrt(saturate(1.0f - (_681 * _681))) * _633);
              _688 = _687 * _687;
              _692 = 0.9534794f - ((_688 * _688) * (_687 * 0.9534794f));
              _693 = _676 * _681;
              _698 = (sqrt(1.0f - (_693 * _693)) * 0.5f) / _633;
              _699 = log2(_620);
              _700 = log2(_621);
              _701 = log2(_622);
              _713 = ((_692 * _692) * (exp2((((_667 * _667) * -0.5f) / (_664 * _664)) * 1.442695f) / (_663 * 1.2533141f))) * exp2(-5.741926f - (_652 * 5.265837f));
              _717 = _666 - (_619 * 4.0f);
              _727 = 1.0f - (_633 * 0.5f);
              _728 = _727 * _727;
              _732 = (_728 * _728) * (0.9534794f - (_633 * 0.4767397f));
              _734 = 0.9534794f - _732;
              _735 = 0.8f / _633;
              _748 = (((_734 * _734) * (_732 + 0.046520565f)) * (exp2((((_717 * _717) * -0.5f) / (_665 * _665)) * 1.442695f) / (_663 * 5.0132565f))) * exp2((_652 * 24.525816f) + -24.208424f);
              _758 = min(0.0f, (-0.0f - ((_713 * exp2(_699 * _698)) + (_748 * exp2(_735 * _699)))));
              _759 = min(0.0f, (-0.0f - ((_713 * exp2(_700 * _698)) + (_748 * exp2(_735 * _700)))));
              _760 = min(0.0f, (-0.0f - ((_713 * exp2(_701 * _698)) + (_748 * exp2(_735 * _701)))));
              _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_575, _576, _577))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _778 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_699 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _781 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_700 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _784 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_701 * 1.5f)))), 0.0f);
              _791 = min(0.99f, _778.x);
              _792 = min(0.99f, _781.x);
              _793 = min(0.99f, _784.x);
              _794 = min(0.99f, _778.y);
              _795 = min(0.99f, _781.y);
              _796 = min(0.99f, _784.y);
              _797 = _791 * _791;
              _798 = _792 * _792;
              _799 = _793 * _793;
              _800 = _794 * _794;
              _801 = _795 * _795;
              _802 = _796 * _796;
              _803 = _800 * _794;
              _804 = _801 * _795;
              _805 = _802 * _796;
              _806 = 1.0f - _797;
              _807 = 1.0f - _798;
              _808 = 1.0f - _799;
              _818 = _806 * _806;
              _819 = _807 * _807;
              _820 = _808 * _808;
              _821 = _818 * _806;
              _822 = _819 * _807;
              _823 = _820 * _808;
              _831 = min(max(_603, 0.18f), 0.6f);
              _832 = _831 * _831;
              _833 = _832 * 0.25f;
              _834 = _832 * 4.0f;
              _836 = (_792 + _791) + _793;
              _837 = _791 / _836;
              _838 = _792 / _836;
              _839 = _793 / _836;
              _840 = dot(float3(_832, _833, _834), float3(_837, _838, _839));
              _841 = _840 * _840;
              _844 = asin(min(max(_627, -1.0f), 1.0f)) + asin(min(max(_623, -1.0f), 1.0f));
              _845 = _844 * 0.5f;
              _846 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_837, _838, _839));
              _856 = _846 * _846;
              _879 = (_795 + _794) + _796;
              _883 = dot(float3(_832, _833, _834), float3((_794 / _879), (_795 / _879), (_796 / _879)));
              _887 = sqrt((_883 * _883) + (_841 * 2.0f));
              _905 = (_883 * 3.0f) + (_840 * 2.0f);
              _912 = (((_803 + _794) * ((_797 * 0.7f) + 1.0f)) * _887) / ((_905 * _803) + _794);
              _913 = (((_804 + _795) * ((_798 * 0.7f) + 1.0f)) * _887) / ((_905 * _804) + _795);
              _914 = (((_805 + _796) * ((_799 * 0.7f) + 1.0f)) * _887) / ((_905 * _805) + _796);
              _923 = _845 - (((_856 * (((_797 * 4.0f) * _800) + (_818 * 2.0f))) * (1.0f - ((_800 * 2.0f) / _818))) / _821);
              _930 = _845 - (((_856 * (((_798 * 4.0f) * _801) + (_819 * 2.0f))) * (1.0f - ((_801 * 2.0f) / _819))) / _822);
              _937 = _845 - (((_856 * (((_799 * 4.0f) * _802) + (_820 * 2.0f))) * (1.0f - ((_802 * 2.0f) / _820))) / _823);
              _965 = exp2((((_844 * -0.25f) * _845) / _841) * 1.442695f) * 1.4f;
              _966 = ((((((_803 * _797) / _821) + ((_794 * _797) / _806)) * 4.3982296f) * exp2((((_923 * _923) * -0.5f) / ((_912 * _912) + _841)) * 1.442695f)) + ((((_778.x + _758) * 0.25f) - _758) * 6.2831855f)) * _965;
              _967 = ((((((_804 * _798) / _822) + ((_795 * _798) / _807)) * 4.3982296f) * exp2((((_930 * _930) * -0.5f) / ((_913 * _913) + _841)) * 1.442695f)) + ((((_781.x + _759) * 0.25f) - _759) * 6.2831855f)) * _965;
              _968 = ((((((_805 * _799) / _823) + ((_796 * _799) / _808)) * 4.3982296f) * exp2((((_937 * _937) * -0.5f) / ((_914 * _914) + _841)) * 1.442695f)) + ((((_784.x + _760) * 0.25f) - _760) * 6.2831855f)) * _965;
              _969 = max(0.125f, _573);
              _983 = _573;
              _984 = _574;
              _985 = _575;
              _986 = _576;
              _987 = _577;
              _988 = _492;
              _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
              _990 = max(0.01f, (lerp(_967, _621, _969)));
              _991 = max(0.01f, (lerp(_968, _622, _969)));
            } else {
              _983 = _563;
              _984 = _564;
              _985 = _565;
              _986 = _566;
              _987 = _567;
              _988 = _492;
              _989 = 0.0f;
              _990 = 0.0f;
              _991 = 0.0f;
            }
          } else {
            _526 = 1.0f;
            _527 = 0.0h;
            if (_501) {
              _539 = (_446 * 2.0f) + -1.0f;
              _540 = (_447 * 2.0f) + -1.0f;
              _542 = 1.0f - abs(_539);
              _543 = abs(_540);
              _544 = _542 - _543;
              if (!(_544 >= 0.0f)) {
                _555 = ((1.0f - _543) * select((_539 >= 0.0f), 1.0f, -1.0f));
                _556 = (_542 * select((_540 >= 0.0f), 1.0f, -1.0f));
              } else {
                _555 = _539;
                _556 = _540;
              }
              _558 = rsqrt(dot(float3(_555, _556, _544), float3(_555, _556, _544)));  // [sem: invLength]
              _573 = _526;
              _574 = 0.0h;
              _575 = (_558 * _555);
              _576 = (_558 * _556);
              _577 = (_558 * _544);
              _579 = __3__36__0__0__g_bentCone.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _586 = (_579.x * 2.0f) + -1.0f;
              _587 = (_579.y * 2.0f) + -1.0f;
              _588 = (_579.z * 2.0f) + -1.0f;
              _590 = rsqrt(dot(float3(_586, _587, _588), float3(_586, _587, _588)));  // [sem: invLength]
              _591 = _586 * _590;
              _592 = _587 * _590;
              _593 = _588 * _590;
              if (!((_renderParams.z > 0.0f) || _334)) {
                _602 = (half)(saturate((half)(_279 + 0.15002441h)));
              } else {
                _602 = _279;
              }
              _603 = float(_602);
              if (_492 == 53) {
                _619 = (((asfloat(_globalLightParams.z) * _603) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
              } else {
                _619 = _bevelParams.y;
              }
              _620 = float(_306);
              _621 = float(_307);
              _622 = float(_308);
              _623 = dot(float3(_575, _576, _577), float3(_591, _592, _593));
              _624 = -0.0f - _423;
              _625 = -0.0f - _424;
              _626 = -0.0f - _425;
              _627 = dot(float3(_575, _576, _577), float3(_624, _625, _626));
              _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
              _637 = _591 - (_623 * _575);
              _638 = _592 - (_623 * _576);
              _639 = _593 - (_623 * _577);
              _643 = _624 - (_627 * _575);
              _644 = _625 - (_627 * _576);
              _645 = _626 - (_627 * _577);
              // [sem: invLength]
              _652 = rsqrt((dot(float3(_643, _644, _645), float3(_643, _644, _645)) * dot(float3(_637, _638, _639), float3(_637, _638, _639))) + 0.0001f) * dot(float3(_637, _638, _639), float3(_643, _644, _645));
              _662 = min(max(_603, 0.09803922f), 1.0f);
              _663 = _662 * _662;
              _664 = _663 * 0.5f;
              _665 = _663 * 2.0f;
              _666 = _627 + _623;
              _667 = _666 - _619;
              _676 = 1.0f / ((1.19f / _633) + (_633 * 0.36f));
              _681 = ((_676 * (0.6f - (_652 * 0.8f))) + 1.0f) * sqrt(saturate((_652 * 0.5f) + 0.5f));
              _687 = 1.0f - (sqrt(saturate(1.0f - (_681 * _681))) * _633);
              _688 = _687 * _687;
              _692 = 0.9534794f - ((_688 * _688) * (_687 * 0.9534794f));
              _693 = _676 * _681;
              _698 = (sqrt(1.0f - (_693 * _693)) * 0.5f) / _633;
              _699 = log2(_620);
              _700 = log2(_621);
              _701 = log2(_622);
              _713 = ((_692 * _692) * (exp2((((_667 * _667) * -0.5f) / (_664 * _664)) * 1.442695f) / (_663 * 1.2533141f))) * exp2(-5.741926f - (_652 * 5.265837f));
              _717 = _666 - (_619 * 4.0f);
              _727 = 1.0f - (_633 * 0.5f);
              _728 = _727 * _727;
              _732 = (_728 * _728) * (0.9534794f - (_633 * 0.4767397f));
              _734 = 0.9534794f - _732;
              _735 = 0.8f / _633;
              _748 = (((_734 * _734) * (_732 + 0.046520565f)) * (exp2((((_717 * _717) * -0.5f) / (_665 * _665)) * 1.442695f) / (_663 * 5.0132565f))) * exp2((_652 * 24.525816f) + -24.208424f);
              _758 = min(0.0f, (-0.0f - ((_713 * exp2(_699 * _698)) + (_748 * exp2(_735 * _699)))));
              _759 = min(0.0f, (-0.0f - ((_713 * exp2(_700 * _698)) + (_748 * exp2(_735 * _700)))));
              _760 = min(0.0f, (-0.0f - ((_713 * exp2(_701 * _698)) + (_748 * exp2(_735 * _701)))));
              _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_575, _576, _577))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _778 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_699 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _781 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_700 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _784 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_701 * 1.5f)))), 0.0f);
              _791 = min(0.99f, _778.x);
              _792 = min(0.99f, _781.x);
              _793 = min(0.99f, _784.x);
              _794 = min(0.99f, _778.y);
              _795 = min(0.99f, _781.y);
              _796 = min(0.99f, _784.y);
              _797 = _791 * _791;
              _798 = _792 * _792;
              _799 = _793 * _793;
              _800 = _794 * _794;
              _801 = _795 * _795;
              _802 = _796 * _796;
              _803 = _800 * _794;
              _804 = _801 * _795;
              _805 = _802 * _796;
              _806 = 1.0f - _797;
              _807 = 1.0f - _798;
              _808 = 1.0f - _799;
              _818 = _806 * _806;
              _819 = _807 * _807;
              _820 = _808 * _808;
              _821 = _818 * _806;
              _822 = _819 * _807;
              _823 = _820 * _808;
              _831 = min(max(_603, 0.18f), 0.6f);
              _832 = _831 * _831;
              _833 = _832 * 0.25f;
              _834 = _832 * 4.0f;
              _836 = (_792 + _791) + _793;
              _837 = _791 / _836;
              _838 = _792 / _836;
              _839 = _793 / _836;
              _840 = dot(float3(_832, _833, _834), float3(_837, _838, _839));
              _841 = _840 * _840;
              _844 = asin(min(max(_627, -1.0f), 1.0f)) + asin(min(max(_623, -1.0f), 1.0f));
              _845 = _844 * 0.5f;
              _846 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_837, _838, _839));
              _856 = _846 * _846;
              _879 = (_795 + _794) + _796;
              _883 = dot(float3(_832, _833, _834), float3((_794 / _879), (_795 / _879), (_796 / _879)));
              _887 = sqrt((_883 * _883) + (_841 * 2.0f));
              _905 = (_883 * 3.0f) + (_840 * 2.0f);
              _912 = (((_803 + _794) * ((_797 * 0.7f) + 1.0f)) * _887) / ((_905 * _803) + _794);
              _913 = (((_804 + _795) * ((_798 * 0.7f) + 1.0f)) * _887) / ((_905 * _804) + _795);
              _914 = (((_805 + _796) * ((_799 * 0.7f) + 1.0f)) * _887) / ((_905 * _805) + _796);
              _923 = _845 - (((_856 * (((_797 * 4.0f) * _800) + (_818 * 2.0f))) * (1.0f - ((_800 * 2.0f) / _818))) / _821);
              _930 = _845 - (((_856 * (((_798 * 4.0f) * _801) + (_819 * 2.0f))) * (1.0f - ((_801 * 2.0f) / _819))) / _822);
              _937 = _845 - (((_856 * (((_799 * 4.0f) * _802) + (_820 * 2.0f))) * (1.0f - ((_802 * 2.0f) / _820))) / _823);
              _965 = exp2((((_844 * -0.25f) * _845) / _841) * 1.442695f) * 1.4f;
              _966 = ((((((_803 * _797) / _821) + ((_794 * _797) / _806)) * 4.3982296f) * exp2((((_923 * _923) * -0.5f) / ((_912 * _912) + _841)) * 1.442695f)) + ((((_778.x + _758) * 0.25f) - _758) * 6.2831855f)) * _965;
              _967 = ((((((_804 * _798) / _822) + ((_795 * _798) / _807)) * 4.3982296f) * exp2((((_930 * _930) * -0.5f) / ((_913 * _913) + _841)) * 1.442695f)) + ((((_781.x + _759) * 0.25f) - _759) * 6.2831855f)) * _965;
              _968 = ((((((_805 * _799) / _823) + ((_796 * _799) / _808)) * 4.3982296f) * exp2((((_937 * _937) * -0.5f) / ((_914 * _914) + _841)) * 1.442695f)) + ((((_784.x + _760) * 0.25f) - _760) * 6.2831855f)) * _965;
              _969 = max(0.125f, _573);
              _983 = _573;
              _984 = _574;
              _985 = _575;
              _986 = _576;
              _987 = _577;
              _988 = _492;
              _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
              _990 = max(0.01f, (lerp(_967, _621, _969)));
              _991 = max(0.01f, (lerp(_968, _622, _969)));
            } else {
              _563 = _526;
              _564 = _527;
              _565 = _375;
              _566 = _376;
              _567 = _377;
              if ((_492 == 53) || ((_492 & 126) == 66)) {
                _573 = _563;
                _574 = _564;
                _575 = _565;
                _576 = _566;
                _577 = _567;
                _579 = __3__36__0__0__g_bentCone.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _586 = (_579.x * 2.0f) + -1.0f;
                _587 = (_579.y * 2.0f) + -1.0f;
                _588 = (_579.z * 2.0f) + -1.0f;
                _590 = rsqrt(dot(float3(_586, _587, _588), float3(_586, _587, _588)));  // [sem: invLength]
                _591 = _586 * _590;
                _592 = _587 * _590;
                _593 = _588 * _590;
                if (!((_renderParams.z > 0.0f) || _334)) {
                  _602 = (half)(saturate((half)(_279 + 0.15002441h)));
                } else {
                  _602 = _279;
                }
                _603 = float(_602);
                if (_492 == 53) {
                  _619 = (((asfloat(_globalLightParams.z) * _603) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
                } else {
                  _619 = _bevelParams.y;
                }
                _620 = float(_306);
                _621 = float(_307);
                _622 = float(_308);
                _623 = dot(float3(_575, _576, _577), float3(_591, _592, _593));
                _624 = -0.0f - _423;
                _625 = -0.0f - _424;
                _626 = -0.0f - _425;
                _627 = dot(float3(_575, _576, _577), float3(_624, _625, _626));
                _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
                _637 = _591 - (_623 * _575);
                _638 = _592 - (_623 * _576);
                _639 = _593 - (_623 * _577);
                _643 = _624 - (_627 * _575);
                _644 = _625 - (_627 * _576);
                _645 = _626 - (_627 * _577);
                // [sem: invLength]
                _652 = rsqrt((dot(float3(_643, _644, _645), float3(_643, _644, _645)) * dot(float3(_637, _638, _639), float3(_637, _638, _639))) + 0.0001f) * dot(float3(_637, _638, _639), float3(_643, _644, _645));
                _662 = min(max(_603, 0.09803922f), 1.0f);
                _663 = _662 * _662;
                _664 = _663 * 0.5f;
                _665 = _663 * 2.0f;
                _666 = _627 + _623;
                _667 = _666 - _619;
                _676 = 1.0f / ((1.19f / _633) + (_633 * 0.36f));
                _681 = ((_676 * (0.6f - (_652 * 0.8f))) + 1.0f) * sqrt(saturate((_652 * 0.5f) + 0.5f));
                _687 = 1.0f - (sqrt(saturate(1.0f - (_681 * _681))) * _633);
                _688 = _687 * _687;
                _692 = 0.9534794f - ((_688 * _688) * (_687 * 0.9534794f));
                _693 = _676 * _681;
                _698 = (sqrt(1.0f - (_693 * _693)) * 0.5f) / _633;
                _699 = log2(_620);
                _700 = log2(_621);
                _701 = log2(_622);
                _713 = ((_692 * _692) * (exp2((((_667 * _667) * -0.5f) / (_664 * _664)) * 1.442695f) / (_663 * 1.2533141f))) * exp2(-5.741926f - (_652 * 5.265837f));
                _717 = _666 - (_619 * 4.0f);
                _727 = 1.0f - (_633 * 0.5f);
                _728 = _727 * _727;
                _732 = (_728 * _728) * (0.9534794f - (_633 * 0.4767397f));
                _734 = 0.9534794f - _732;
                _735 = 0.8f / _633;
                _748 = (((_734 * _734) * (_732 + 0.046520565f)) * (exp2((((_717 * _717) * -0.5f) / (_665 * _665)) * 1.442695f) / (_663 * 5.0132565f))) * exp2((_652 * 24.525816f) + -24.208424f);
                _758 = min(0.0f, (-0.0f - ((_713 * exp2(_699 * _698)) + (_748 * exp2(_735 * _699)))));
                _759 = min(0.0f, (-0.0f - ((_713 * exp2(_700 * _698)) + (_748 * exp2(_735 * _700)))));
                _760 = min(0.0f, (-0.0f - ((_713 * exp2(_701 * _698)) + (_748 * exp2(_735 * _701)))));
                _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_575, _576, _577))));  // [sem: expr_sat]
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _778 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_699 * 1.5f)))), 0.0f);
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _781 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_700 * 1.5f)))), 0.0f);
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _784 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_701 * 1.5f)))), 0.0f);
                _791 = min(0.99f, _778.x);
                _792 = min(0.99f, _781.x);
                _793 = min(0.99f, _784.x);
                _794 = min(0.99f, _778.y);
                _795 = min(0.99f, _781.y);
                _796 = min(0.99f, _784.y);
                _797 = _791 * _791;
                _798 = _792 * _792;
                _799 = _793 * _793;
                _800 = _794 * _794;
                _801 = _795 * _795;
                _802 = _796 * _796;
                _803 = _800 * _794;
                _804 = _801 * _795;
                _805 = _802 * _796;
                _806 = 1.0f - _797;
                _807 = 1.0f - _798;
                _808 = 1.0f - _799;
                _818 = _806 * _806;
                _819 = _807 * _807;
                _820 = _808 * _808;
                _821 = _818 * _806;
                _822 = _819 * _807;
                _823 = _820 * _808;
                _831 = min(max(_603, 0.18f), 0.6f);
                _832 = _831 * _831;
                _833 = _832 * 0.25f;
                _834 = _832 * 4.0f;
                _836 = (_792 + _791) + _793;
                _837 = _791 / _836;
                _838 = _792 / _836;
                _839 = _793 / _836;
                _840 = dot(float3(_832, _833, _834), float3(_837, _838, _839));
                _841 = _840 * _840;
                _844 = asin(min(max(_627, -1.0f), 1.0f)) + asin(min(max(_623, -1.0f), 1.0f));
                _845 = _844 * 0.5f;
                _846 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_837, _838, _839));
                _856 = _846 * _846;
                _879 = (_795 + _794) + _796;
                _883 = dot(float3(_832, _833, _834), float3((_794 / _879), (_795 / _879), (_796 / _879)));
                _887 = sqrt((_883 * _883) + (_841 * 2.0f));
                _905 = (_883 * 3.0f) + (_840 * 2.0f);
                _912 = (((_803 + _794) * ((_797 * 0.7f) + 1.0f)) * _887) / ((_905 * _803) + _794);
                _913 = (((_804 + _795) * ((_798 * 0.7f) + 1.0f)) * _887) / ((_905 * _804) + _795);
                _914 = (((_805 + _796) * ((_799 * 0.7f) + 1.0f)) * _887) / ((_905 * _805) + _796);
                _923 = _845 - (((_856 * (((_797 * 4.0f) * _800) + (_818 * 2.0f))) * (1.0f - ((_800 * 2.0f) / _818))) / _821);
                _930 = _845 - (((_856 * (((_798 * 4.0f) * _801) + (_819 * 2.0f))) * (1.0f - ((_801 * 2.0f) / _819))) / _822);
                _937 = _845 - (((_856 * (((_799 * 4.0f) * _802) + (_820 * 2.0f))) * (1.0f - ((_802 * 2.0f) / _820))) / _823);
                _965 = exp2((((_844 * -0.25f) * _845) / _841) * 1.442695f) * 1.4f;
                _966 = ((((((_803 * _797) / _821) + ((_794 * _797) / _806)) * 4.3982296f) * exp2((((_923 * _923) * -0.5f) / ((_912 * _912) + _841)) * 1.442695f)) + ((((_778.x + _758) * 0.25f) - _758) * 6.2831855f)) * _965;
                _967 = ((((((_804 * _798) / _822) + ((_795 * _798) / _807)) * 4.3982296f) * exp2((((_930 * _930) * -0.5f) / ((_913 * _913) + _841)) * 1.442695f)) + ((((_781.x + _759) * 0.25f) - _759) * 6.2831855f)) * _965;
                _968 = ((((((_805 * _799) / _823) + ((_796 * _799) / _808)) * 4.3982296f) * exp2((((_937 * _937) * -0.5f) / ((_914 * _914) + _841)) * 1.442695f)) + ((((_784.x + _760) * 0.25f) - _760) * 6.2831855f)) * _965;
                _969 = max(0.125f, _573);
                _983 = _573;
                _984 = _574;
                _985 = _575;
                _986 = _576;
                _987 = _577;
                _988 = _492;
                _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
                _990 = max(0.01f, (lerp(_967, _621, _969)));
                _991 = max(0.01f, (lerp(_968, _622, _969)));
              } else {
                _983 = _563;
                _984 = _564;
                _985 = _565;
                _986 = _566;
                _987 = _567;
                _988 = _492;
                _989 = 0.0f;
                _990 = 0.0f;
                _991 = 0.0f;
              }
            }
          }
        } else {
          _983 = 1.0f;
          _984 = 0.0h;
          _985 = _375;
          _986 = _376;
          _987 = _377;
          _988 = 52;
          _989 = 0.0f;
          _990 = 0.0f;
          _991 = 0.0f;
        }
      } else {
        _526 = 0.0f;
        _527 = _493;
        if (_501) {
          _539 = (_446 * 2.0f) + -1.0f;
          _540 = (_447 * 2.0f) + -1.0f;
          _542 = 1.0f - abs(_539);
          _543 = abs(_540);
          _544 = _542 - _543;
          if (!(_544 >= 0.0f)) {
            _555 = ((1.0f - _543) * select((_539 >= 0.0f), 1.0f, -1.0f));
            _556 = (_542 * select((_540 >= 0.0f), 1.0f, -1.0f));
          } else {
            _555 = _539;
            _556 = _540;
          }
          _558 = rsqrt(dot(float3(_555, _556, _544), float3(_555, _556, _544)));  // [sem: invLength]
          _573 = _526;
          _574 = 0.0h;
          _575 = (_558 * _555);
          _576 = (_558 * _556);
          _577 = (_558 * _544);
          _579 = __3__36__0__0__g_bentCone.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _586 = (_579.x * 2.0f) + -1.0f;
          _587 = (_579.y * 2.0f) + -1.0f;
          _588 = (_579.z * 2.0f) + -1.0f;
          _590 = rsqrt(dot(float3(_586, _587, _588), float3(_586, _587, _588)));  // [sem: invLength]
          _591 = _586 * _590;
          _592 = _587 * _590;
          _593 = _588 * _590;
          if (!((_renderParams.z > 0.0f) || _334)) {
            _602 = (half)(saturate((half)(_279 + 0.15002441h)));
          } else {
            _602 = _279;
          }
          _603 = float(_602);
          if (_492 == 53) {
            _619 = (((asfloat(_globalLightParams.z) * _603) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
          } else {
            _619 = _bevelParams.y;
          }
          _620 = float(_306);
          _621 = float(_307);
          _622 = float(_308);
          _623 = dot(float3(_575, _576, _577), float3(_591, _592, _593));
          _624 = -0.0f - _423;
          _625 = -0.0f - _424;
          _626 = -0.0f - _425;
          _627 = dot(float3(_575, _576, _577), float3(_624, _625, _626));
          _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
          _637 = _591 - (_623 * _575);
          _638 = _592 - (_623 * _576);
          _639 = _593 - (_623 * _577);
          _643 = _624 - (_627 * _575);
          _644 = _625 - (_627 * _576);
          _645 = _626 - (_627 * _577);
          // [sem: invLength]
          _652 = rsqrt((dot(float3(_643, _644, _645), float3(_643, _644, _645)) * dot(float3(_637, _638, _639), float3(_637, _638, _639))) + 0.0001f) * dot(float3(_637, _638, _639), float3(_643, _644, _645));
          _662 = min(max(_603, 0.09803922f), 1.0f);
          _663 = _662 * _662;
          _664 = _663 * 0.5f;
          _665 = _663 * 2.0f;
          _666 = _627 + _623;
          _667 = _666 - _619;
          _676 = 1.0f / ((1.19f / _633) + (_633 * 0.36f));
          _681 = ((_676 * (0.6f - (_652 * 0.8f))) + 1.0f) * sqrt(saturate((_652 * 0.5f) + 0.5f));
          _687 = 1.0f - (sqrt(saturate(1.0f - (_681 * _681))) * _633);
          _688 = _687 * _687;
          _692 = 0.9534794f - ((_688 * _688) * (_687 * 0.9534794f));
          _693 = _676 * _681;
          _698 = (sqrt(1.0f - (_693 * _693)) * 0.5f) / _633;
          _699 = log2(_620);
          _700 = log2(_621);
          _701 = log2(_622);
          _713 = ((_692 * _692) * (exp2((((_667 * _667) * -0.5f) / (_664 * _664)) * 1.442695f) / (_663 * 1.2533141f))) * exp2(-5.741926f - (_652 * 5.265837f));
          _717 = _666 - (_619 * 4.0f);
          _727 = 1.0f - (_633 * 0.5f);
          _728 = _727 * _727;
          _732 = (_728 * _728) * (0.9534794f - (_633 * 0.4767397f));
          _734 = 0.9534794f - _732;
          _735 = 0.8f / _633;
          _748 = (((_734 * _734) * (_732 + 0.046520565f)) * (exp2((((_717 * _717) * -0.5f) / (_665 * _665)) * 1.442695f) / (_663 * 5.0132565f))) * exp2((_652 * 24.525816f) + -24.208424f);
          _758 = min(0.0f, (-0.0f - ((_713 * exp2(_699 * _698)) + (_748 * exp2(_735 * _699)))));
          _759 = min(0.0f, (-0.0f - ((_713 * exp2(_700 * _698)) + (_748 * exp2(_735 * _700)))));
          _760 = min(0.0f, (-0.0f - ((_713 * exp2(_701 * _698)) + (_748 * exp2(_735 * _701)))));
          _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_575, _576, _577))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _778 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_699 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _781 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_700 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _784 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_701 * 1.5f)))), 0.0f);
          _791 = min(0.99f, _778.x);
          _792 = min(0.99f, _781.x);
          _793 = min(0.99f, _784.x);
          _794 = min(0.99f, _778.y);
          _795 = min(0.99f, _781.y);
          _796 = min(0.99f, _784.y);
          _797 = _791 * _791;
          _798 = _792 * _792;
          _799 = _793 * _793;
          _800 = _794 * _794;
          _801 = _795 * _795;
          _802 = _796 * _796;
          _803 = _800 * _794;
          _804 = _801 * _795;
          _805 = _802 * _796;
          _806 = 1.0f - _797;
          _807 = 1.0f - _798;
          _808 = 1.0f - _799;
          _818 = _806 * _806;
          _819 = _807 * _807;
          _820 = _808 * _808;
          _821 = _818 * _806;
          _822 = _819 * _807;
          _823 = _820 * _808;
          _831 = min(max(_603, 0.18f), 0.6f);
          _832 = _831 * _831;
          _833 = _832 * 0.25f;
          _834 = _832 * 4.0f;
          _836 = (_792 + _791) + _793;
          _837 = _791 / _836;
          _838 = _792 / _836;
          _839 = _793 / _836;
          _840 = dot(float3(_832, _833, _834), float3(_837, _838, _839));
          _841 = _840 * _840;
          _844 = asin(min(max(_627, -1.0f), 1.0f)) + asin(min(max(_623, -1.0f), 1.0f));
          _845 = _844 * 0.5f;
          _846 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_837, _838, _839));
          _856 = _846 * _846;
          _879 = (_795 + _794) + _796;
          _883 = dot(float3(_832, _833, _834), float3((_794 / _879), (_795 / _879), (_796 / _879)));
          _887 = sqrt((_883 * _883) + (_841 * 2.0f));
          _905 = (_883 * 3.0f) + (_840 * 2.0f);
          _912 = (((_803 + _794) * ((_797 * 0.7f) + 1.0f)) * _887) / ((_905 * _803) + _794);
          _913 = (((_804 + _795) * ((_798 * 0.7f) + 1.0f)) * _887) / ((_905 * _804) + _795);
          _914 = (((_805 + _796) * ((_799 * 0.7f) + 1.0f)) * _887) / ((_905 * _805) + _796);
          _923 = _845 - (((_856 * (((_797 * 4.0f) * _800) + (_818 * 2.0f))) * (1.0f - ((_800 * 2.0f) / _818))) / _821);
          _930 = _845 - (((_856 * (((_798 * 4.0f) * _801) + (_819 * 2.0f))) * (1.0f - ((_801 * 2.0f) / _819))) / _822);
          _937 = _845 - (((_856 * (((_799 * 4.0f) * _802) + (_820 * 2.0f))) * (1.0f - ((_802 * 2.0f) / _820))) / _823);
          _965 = exp2((((_844 * -0.25f) * _845) / _841) * 1.442695f) * 1.4f;
          _966 = ((((((_803 * _797) / _821) + ((_794 * _797) / _806)) * 4.3982296f) * exp2((((_923 * _923) * -0.5f) / ((_912 * _912) + _841)) * 1.442695f)) + ((((_778.x + _758) * 0.25f) - _758) * 6.2831855f)) * _965;
          _967 = ((((((_804 * _798) / _822) + ((_795 * _798) / _807)) * 4.3982296f) * exp2((((_930 * _930) * -0.5f) / ((_913 * _913) + _841)) * 1.442695f)) + ((((_781.x + _759) * 0.25f) - _759) * 6.2831855f)) * _965;
          _968 = ((((((_805 * _799) / _823) + ((_796 * _799) / _808)) * 4.3982296f) * exp2((((_937 * _937) * -0.5f) / ((_914 * _914) + _841)) * 1.442695f)) + ((((_784.x + _760) * 0.25f) - _760) * 6.2831855f)) * _965;
          _969 = max(0.125f, _573);
          _983 = _573;
          _984 = _574;
          _985 = _575;
          _986 = _576;
          _987 = _577;
          _988 = _492;
          _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
          _990 = max(0.01f, (lerp(_967, _621, _969)));
          _991 = max(0.01f, (lerp(_968, _622, _969)));
        } else {
          _563 = _526;
          _564 = _527;
          _565 = _375;
          _566 = _376;
          _567 = _377;
          if ((_492 == 53) || ((_492 & 126) == 66)) {
            _573 = _563;
            _574 = _564;
            _575 = _565;
            _576 = _566;
            _577 = _567;
            _579 = __3__36__0__0__g_bentCone.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _586 = (_579.x * 2.0f) + -1.0f;
            _587 = (_579.y * 2.0f) + -1.0f;
            _588 = (_579.z * 2.0f) + -1.0f;
            _590 = rsqrt(dot(float3(_586, _587, _588), float3(_586, _587, _588)));  // [sem: invLength]
            _591 = _586 * _590;
            _592 = _587 * _590;
            _593 = _588 * _590;
            if (!((_renderParams.z > 0.0f) || _334)) {
              _602 = (half)(saturate((half)(_279 + 0.15002441h)));
            } else {
              _602 = _279;
            }
            _603 = float(_602);
            if (_492 == 53) {
              _619 = (((asfloat(_globalLightParams.z) * _603) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
            } else {
              _619 = _bevelParams.y;
            }
            _620 = float(_306);
            _621 = float(_307);
            _622 = float(_308);
            _623 = dot(float3(_575, _576, _577), float3(_591, _592, _593));
            _624 = -0.0f - _423;
            _625 = -0.0f - _424;
            _626 = -0.0f - _425;
            _627 = dot(float3(_575, _576, _577), float3(_624, _625, _626));
            _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
            _637 = _591 - (_623 * _575);
            _638 = _592 - (_623 * _576);
            _639 = _593 - (_623 * _577);
            _643 = _624 - (_627 * _575);
            _644 = _625 - (_627 * _576);
            _645 = _626 - (_627 * _577);
            // [sem: invLength]
            _652 = rsqrt((dot(float3(_643, _644, _645), float3(_643, _644, _645)) * dot(float3(_637, _638, _639), float3(_637, _638, _639))) + 0.0001f) * dot(float3(_637, _638, _639), float3(_643, _644, _645));
            _662 = min(max(_603, 0.09803922f), 1.0f);
            _663 = _662 * _662;
            _664 = _663 * 0.5f;
            _665 = _663 * 2.0f;
            _666 = _627 + _623;
            _667 = _666 - _619;
            _676 = 1.0f / ((1.19f / _633) + (_633 * 0.36f));
            _681 = ((_676 * (0.6f - (_652 * 0.8f))) + 1.0f) * sqrt(saturate((_652 * 0.5f) + 0.5f));
            _687 = 1.0f - (sqrt(saturate(1.0f - (_681 * _681))) * _633);
            _688 = _687 * _687;
            _692 = 0.9534794f - ((_688 * _688) * (_687 * 0.9534794f));
            _693 = _676 * _681;
            _698 = (sqrt(1.0f - (_693 * _693)) * 0.5f) / _633;
            _699 = log2(_620);
            _700 = log2(_621);
            _701 = log2(_622);
            _713 = ((_692 * _692) * (exp2((((_667 * _667) * -0.5f) / (_664 * _664)) * 1.442695f) / (_663 * 1.2533141f))) * exp2(-5.741926f - (_652 * 5.265837f));
            _717 = _666 - (_619 * 4.0f);
            _727 = 1.0f - (_633 * 0.5f);
            _728 = _727 * _727;
            _732 = (_728 * _728) * (0.9534794f - (_633 * 0.4767397f));
            _734 = 0.9534794f - _732;
            _735 = 0.8f / _633;
            _748 = (((_734 * _734) * (_732 + 0.046520565f)) * (exp2((((_717 * _717) * -0.5f) / (_665 * _665)) * 1.442695f) / (_663 * 5.0132565f))) * exp2((_652 * 24.525816f) + -24.208424f);
            _758 = min(0.0f, (-0.0f - ((_713 * exp2(_699 * _698)) + (_748 * exp2(_735 * _699)))));
            _759 = min(0.0f, (-0.0f - ((_713 * exp2(_700 * _698)) + (_748 * exp2(_735 * _700)))));
            _760 = min(0.0f, (-0.0f - ((_713 * exp2(_701 * _698)) + (_748 * exp2(_735 * _701)))));
            _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_575, _576, _577))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _778 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_699 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _781 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_700 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _784 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_769, _603, saturate(sqrt(exp2(_701 * 1.5f)))), 0.0f);
            _791 = min(0.99f, _778.x);
            _792 = min(0.99f, _781.x);
            _793 = min(0.99f, _784.x);
            _794 = min(0.99f, _778.y);
            _795 = min(0.99f, _781.y);
            _796 = min(0.99f, _784.y);
            _797 = _791 * _791;
            _798 = _792 * _792;
            _799 = _793 * _793;
            _800 = _794 * _794;
            _801 = _795 * _795;
            _802 = _796 * _796;
            _803 = _800 * _794;
            _804 = _801 * _795;
            _805 = _802 * _796;
            _806 = 1.0f - _797;
            _807 = 1.0f - _798;
            _808 = 1.0f - _799;
            _818 = _806 * _806;
            _819 = _807 * _807;
            _820 = _808 * _808;
            _821 = _818 * _806;
            _822 = _819 * _807;
            _823 = _820 * _808;
            _831 = min(max(_603, 0.18f), 0.6f);
            _832 = _831 * _831;
            _833 = _832 * 0.25f;
            _834 = _832 * 4.0f;
            _836 = (_792 + _791) + _793;
            _837 = _791 / _836;
            _838 = _792 / _836;
            _839 = _793 / _836;
            _840 = dot(float3(_832, _833, _834), float3(_837, _838, _839));
            _841 = _840 * _840;
            _844 = asin(min(max(_627, -1.0f), 1.0f)) + asin(min(max(_623, -1.0f), 1.0f));
            _845 = _844 * 0.5f;
            _846 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_837, _838, _839));
            _856 = _846 * _846;
            _879 = (_795 + _794) + _796;
            _883 = dot(float3(_832, _833, _834), float3((_794 / _879), (_795 / _879), (_796 / _879)));
            _887 = sqrt((_883 * _883) + (_841 * 2.0f));
            _905 = (_883 * 3.0f) + (_840 * 2.0f);
            _912 = (((_803 + _794) * ((_797 * 0.7f) + 1.0f)) * _887) / ((_905 * _803) + _794);
            _913 = (((_804 + _795) * ((_798 * 0.7f) + 1.0f)) * _887) / ((_905 * _804) + _795);
            _914 = (((_805 + _796) * ((_799 * 0.7f) + 1.0f)) * _887) / ((_905 * _805) + _796);
            _923 = _845 - (((_856 * (((_797 * 4.0f) * _800) + (_818 * 2.0f))) * (1.0f - ((_800 * 2.0f) / _818))) / _821);
            _930 = _845 - (((_856 * (((_798 * 4.0f) * _801) + (_819 * 2.0f))) * (1.0f - ((_801 * 2.0f) / _819))) / _822);
            _937 = _845 - (((_856 * (((_799 * 4.0f) * _802) + (_820 * 2.0f))) * (1.0f - ((_802 * 2.0f) / _820))) / _823);
            _965 = exp2((((_844 * -0.25f) * _845) / _841) * 1.442695f) * 1.4f;
            _966 = ((((((_803 * _797) / _821) + ((_794 * _797) / _806)) * 4.3982296f) * exp2((((_923 * _923) * -0.5f) / ((_912 * _912) + _841)) * 1.442695f)) + ((((_778.x + _758) * 0.25f) - _758) * 6.2831855f)) * _965;
            _967 = ((((((_804 * _798) / _822) + ((_795 * _798) / _807)) * 4.3982296f) * exp2((((_930 * _930) * -0.5f) / ((_913 * _913) + _841)) * 1.442695f)) + ((((_781.x + _759) * 0.25f) - _759) * 6.2831855f)) * _965;
            _968 = ((((((_805 * _799) / _823) + ((_796 * _799) / _808)) * 4.3982296f) * exp2((((_937 * _937) * -0.5f) / ((_914 * _914) + _841)) * 1.442695f)) + ((((_784.x + _760) * 0.25f) - _760) * 6.2831855f)) * _965;
            _969 = max(0.125f, _573);
            _983 = _573;
            _984 = _574;
            _985 = _575;
            _986 = _576;
            _987 = _577;
            _988 = _492;
            _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
            _990 = max(0.01f, (lerp(_967, _621, _969)));
            _991 = max(0.01f, (lerp(_968, _622, _969)));
          } else {
            _983 = _563;
            _984 = _564;
            _985 = _565;
            _986 = _566;
            _987 = _567;
            _988 = _492;
            _989 = 0.0f;
            _990 = 0.0f;
            _991 = 0.0f;
          }
        }
      }
    }
    _998 = -0.0f - min(0.0f, (-0.0f - _348));
    _999 = -0.0f - min(0.0f, (-0.0f - _349));
    _1000 = -0.0f - min(0.0f, (-0.0f - _350));
    half2 _1002 = __3__36__0__0__g_sceneAO.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    if ((uint)_988 > (uint)11) {
      _1010 = ((uint)_988 < (uint)19);
      if (!((uint)_988 < (uint)20)) {
        _1013 = _1010;
        _1016 = _1013;
        _1017 = (_988 == 107);
      } else {
        _1016 = _1010;
        _1017 = true;
      }
    } else {
      if (!((uint)_988 > (uint)10)) {
        _1013 = false;
        _1016 = _1013;
        _1017 = (_988 == 107);
      } else {
        _1016 = false;
        _1017 = true;
      }
    }
    _1022 = (_988 == 65);
    _1023 = _1022 || (_1016 || ((_988 == 96) || _1017));
    _1026 = select(_1023, float(_984), 0.0f);
    _1028 = ((uint)(_988 & 24) > (uint)23);
    if (_1028) {
      _1030 = (_988 == 29);
      if (_1030) {
        _1035 = float(saturate(_279));
      } else {
        _1035 = 0.0f;
      }
      _1037 = (uint)((half)(_278 * 255.0h));
      if (_187) {
        _1046 = select(((_1037 & 128) != 0), 1.0f, 0.0f);
        _1047 = (((float)((uint)((uint)(_1037 & 127)))) * 0.007874016f);
      } else {
        _1046 = 0.0f;
        _1047 = 0.0f;
      }
      _1048 = half(_1047);
      _1052 = (_1048 > 0.99902344h);
      _1057 = _1048;
      _1058 = (half)(select(((_988 == 24) || _1030), 0.010002136f, _279));
      _1059 = (half)(select(_1052, 1.0f, _306));
      _1060 = (half)(select(_1052, 1.0f, _307));
      _1061 = (half)(select(_1052, 1.0f, _308));
      _1062 = _1046;
      _1063 = _1035;
    } else {
      _1057 = (half)(select(_1023, 0.0f, _984));
      _1058 = _279;
      _1059 = _306;
      _1060 = _307;
      _1061 = _308;
      _1062 = 0.0f;
      _1063 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_119 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1059), float(_1060), float(_1061));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1059 = half(_rndx_fscColor.x);
      _1060 = half(_rndx_fscColor.y);
      _1061 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1064 = _988 & -2;
    _1065 = (_1064 == 66);
    _1066 = (_988 == 53);
    _1067 = _1066 || _1065;
    _1068 = -0.0f - _423;
    _1069 = -0.0f - _424;
    _1070 = -0.0f - _425;
    _1071 = dot(float3(_1068, _1069, _1070), float3(_375, _376, _377));
    if (_1067) {
      _1075 = abs(_1071);
    } else {
      _1075 = _1071;
    }
    _1076 = saturate(_1075);  // [sem: _1075_sat]
    _1077 = _117.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1078 = (_1077 == 0);
    if (_1078) {
      if ((uint)_119 > (uint)51) {
        if (!(((_117.x & 125) == 105) || ((uint)_119 < (uint)68))) {
          _1098 = (_119 == 98);
        } else {
          _1098 = true;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              _1098 = (_119 == 98);
            } else {
              _1098 = true;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              _1098 = (_119 == 98);
            } else {
              _1098 = true;
            }
          }
        } else {
          _1098 = (_119 == 98);
        }
      }
    } else {
      _1098 = true;
    }
    [branch]
    if (_1028) {
      _1107 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_101, _103, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1107 = _114.x;
    }
    _1135 = mad((_projToPrevProj[3].z), _1107, mad((_projToPrevProj[3].y), _381, ((_projToPrevProj[3].x) * _379))) + (_projToPrevProj[3].w);
    if (_1098) {
      _1142 = __3__36__0__0__g_velocity.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1148 = (_1142.x * 2.0f);
      _1149 = (_1142.y * 2.0f);
    } else {
      _1148 = (((mad((_projToPrevProj[0].z), _1107, mad((_projToPrevProj[0].y), _381, ((_projToPrevProj[0].x) * _379))) + (_projToPrevProj[0].w)) / _1135) - _379);
      _1149 = (((mad((_projToPrevProj[1].z), _1107, mad((_projToPrevProj[1].y), _381, ((_projToPrevProj[1].x) * _379))) + (_projToPrevProj[1].w)) / _1135) - _381);
    }
    _1153 = _nearFarProj.x / max(1e-07f, _1107);
    _1156 = (_1148 * 0.5f) + _111;
    _1157 = _112 - (_1149 * 0.5f);
    _1165 = select((((_1156 < 0.0f) || (_1156 > 1.0f)) || ((_1157 < 0.0f) || (_1157 > 1.0f))), 1.0f, 0.0f);
    _1171 = (_bufferSizeAndInvSize.x * _1156) + -0.5f;
    _1172 = (_bufferSizeAndInvSize.y * _1157) + -0.5f;
    _1175 = (int)(floor(_1171));
    _1176 = (int)(floor(_1172));
    _1177 = (float)((int)(_1175));
    _1178 = (float)((int)(_1176));
    _1183 = (_1177 + 0.5f) * _bufferSizeAndInvSize.z;
    _1184 = (_1178 + 0.5f) * _bufferSizeAndInvSize.w;
    _1187 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1183, _1184));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1210 = mad(((uint)((uint)(_1187.w)) >> 24), 16777216, mad(((uint)((uint)(_1187.z)) >> 24), 65536, mad(((uint)((uint)(_1187.y)) >> 24), 256, ((uint)((uint)(_1187.x)) >> 24))));
    if (_1078) {
      if ((uint)_119 > (uint)51) {
        if (!((_119 == 98) || (((_117.x & 125) == 105) || ((uint)_119 < (uint)68)))) {
          _1240 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1240 = 0.0f;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              _1240 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1240 = 0.0f;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              _1240 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1240 = 0.0f;
            }
          }
        } else {
          _1240 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1240 = 0.0f;
    }
    _1248 = _screenPercentage.x * 2.0f;
    _1249 = _1248 * abs(_111 + -0.5f);
    _1250 = _screenPercentage.y * 2.0f;
    _1251 = _1250 * abs(_112 + -0.5f);
    _1255 = sqrt(dot(float2(_1249, _1251), float2(_1249, _1251)) + 1.0f) * _1153;
    _1272 = _1248 * abs(_1156 + -0.5f);
    _1273 = _1250 * abs(_1157 + -0.5f);
    _1276 = sqrt(dot(float2(_1272, _1273), float2(_1272, _1273)) + 1.0f);
    _1291 = _366 || ((uint)((int)(_988) + (int)(-97)) < (uint)2);
    _1293 = _1153 * _1153;
    _1295 = (_1293 * select(_1291, 0.5f, 0.2f)) + 1.0f;
    _1299 = ((uint)((int)(_988) + (int)(-52)) < (uint)16);
    if (_1299) {
      _1318 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1318 = 50.0f;
    }
    _1326 = select(_1299, 0.0f, ((max(0.0f, (_1153 + -1.0f)) * 0.1f) * _temporalReprojectionParams.y));
    _1331 = max(0.0f, (abs(_1255 - (_1276 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1187.x & 16777215)))) * 5.960465e-08f))) - _1240))) - _1326));
    _1332 = max(0.0f, (abs(_1255 - (_1276 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1187.y & 16777215)))) * 5.960465e-08f))) - _1240))) - _1326));
    _1333 = max(0.0f, (abs(_1255 - (_1276 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1187.z & 16777215)))) * 5.960465e-08f))) - _1240))) - _1326));
    _1334 = max(0.0f, (abs(_1255 - (_1276 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1187.w & 16777215)))) * 5.960465e-08f))) - _1240))) - _1326));
    _1335 = _1331 * _1331;
    _1336 = _1332 * _1332;
    _1337 = _1333 * _1333;
    _1338 = _1334 * _1334;
    _1340 = (-1.442695f / ((_1293 * 0.1f) + 1.0f)) * select(_1291, 0.2f, _1318);
    _1353 = select((_1335 > _1295), 0.0f, exp2(_1335 * _1340));
    _1354 = select((_1336 > _1295), 0.0f, exp2(_1336 * _1340));
    _1355 = select((_1337 > _1295), 0.0f, exp2(_1337 * _1340));
    _1356 = select((_1338 > _1295), 0.0f, exp2(_1338 * _1340));
    if (!_1028) {
      _1358 = _1210 & 127;
      _1359 = _1210 & 32512;
      _1360 = _1210 & 8323072;
      _1361 = _1210 & 2130706432;
      _1383 = ((uint)((int)(_1358) + (int)(-52)) < (uint)16);
      _1385 = ((uint)((uint)(_1210)) >> 8) & 127;
      _1387 = ((uint)((int)(_1385) + (int)(-52)) < (uint)16);
      _1389 = ((uint)((uint)(_1210)) >> 16) & 127;
      _1391 = ((uint)((int)(_1389) + (int)(-52)) < (uint)16);
      _1393 = ((uint)((uint)(_1210)) >> 24) & 127;
      _1395 = ((uint)((int)(_1393) + (int)(-52)) < (uint)16);
      _1408 = ((uint)((int)(_119) + (int)(-52)) < (uint)16);
      _1410 = (_1077 != 0) || _1408;
      _1419 = (_988 == 6);
      _1441 = ((uint)((int)(_988) + (int)(-105)) < (uint)3);
      _1491 = (_1353 * ((float)((bool)((_428 || ((_1358 != 53) && ((_1210 & 126) != 66))) && (!((_1410 ^ (((_1210 & 128) != 0) || _1383)) || ((_1419 ^ (_1358 == 6)) || ((_1408 ^ _1383) || (_1441 ^ ((_1358 == 107) || ((uint)((int)(_1358) + (int)(-105)) < (uint)2)))))))))));
      _1492 = (_1354 * ((float)((bool)((_428 || ((_1359 != 13568) && ((_1210 & 32256) != 16896))) && (!((_1410 ^ (((_1210 & 32768) != 0) || _1387)) || ((_1419 ^ (_1359 == 1536)) || ((_1408 ^ _1387) || (_1441 ^ (((_1210 & 32000) == 26880) || (_1359 == 27136)))))))))));
      _1493 = (_1355 * ((float)((bool)((_428 || ((_1360 != 3473408) && ((_1210 & 8257536) != 4325376))) && (!((_1410 ^ (((_1210 & 8388608) != 0) || _1391)) || ((_1419 ^ (_1360 == 393216)) || ((_1408 ^ _1391) || (_1441 ^ (((_1210 & 8192000) == 6881280) || (_1360 == 6946816)))))))))));
      _1494 = (_1356 * ((float)((bool)((_428 || ((_1361 != 889192448) && ((_1210 & 2113929216) != 1107296256))) && (!((_1410 ^ (((int)_1210 < (int)0) || _1395)) || ((_1419 ^ (_1361 == 100663296)) || ((_1408 ^ _1395) || (_1441 ^ (((_1210 & 2097152000) == 1761607680) || (_1361 == 1778384896)))))))))));
      _1495 = ((int)(uint)((int)(((uint)((int)(_1393) + (int)(-12)) < (uint)9) || (((uint)((int)(_1389) + (int)(-12)) < (uint)9) || (((uint)((int)(_1358) + (int)(-12)) < (uint)9) || ((uint)((int)(_1385) + (int)(-12)) < (uint)9))))));
    } else {
      _1491 = _1353;
      _1492 = _1354;
      _1493 = _1355;
      _1494 = _1356;
      _1495 = 0;
    }
    _1497 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1183, _1184));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1516 = min(1.0f, ((((float)((uint)((uint)(_1497.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1517 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1518 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1520 = rsqrt(dot(float3(_1516, _1517, _1518), float3(_1516, _1517, _1518)));  // [sem: invLength]
    _1525 = saturate(dot(float3(_375, _376, _377), float3((_1520 * _1516), (_1520 * _1517), (_1520 * _1518))));  // [sem: expr_sat]
    _1540 = min(1.0f, ((((float)((uint)((uint)(_1497.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1541 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1542 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1544 = rsqrt(dot(float3(_1540, _1541, _1542), float3(_1540, _1541, _1542)));  // [sem: invLength]
    _1549 = saturate(dot(float3(_375, _376, _377), float3((_1544 * _1540), (_1544 * _1541), (_1544 * _1542))));  // [sem: expr_sat]
    _1564 = min(1.0f, ((((float)((uint)((uint)(_1497.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1565 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1566 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1568 = rsqrt(dot(float3(_1564, _1565, _1566), float3(_1564, _1565, _1566)));  // [sem: invLength]
    _1573 = saturate(dot(float3(_375, _376, _377), float3((_1568 * _1564), (_1568 * _1565), (_1568 * _1566))));  // [sem: expr_sat]
    _1588 = min(1.0f, ((((float)((uint)((uint)(_1497.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1589 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1590 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1497.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1592 = rsqrt(dot(float3(_1588, _1589, _1590), float3(_1588, _1589, _1590)));  // [sem: invLength]
    _1597 = saturate(dot(float3(_375, _376, _377), float3((_1592 * _1588), (_1592 * _1589), (_1592 * _1590))));  // [sem: expr_sat]
    _1600 = select((_1066 || (_1065 || _1291)), 0.01f, 1.0f);
    _1617 = _1171 - _1177;
    _1618 = _1172 - _1178;
    _1619 = 1.0f - _1617;
    _1620 = 1.0f - _1618;
    _1625 = (_1619 * _1618) * _1491;
    _1627 = (_1618 * _1617) * _1492;
    _1629 = (_1620 * _1617) * _1493;
    _1631 = (_1620 * _1619) * _1494;
    _1633 = saturate(select(_1028, 1.0f, (pow(_1573, _1600))) * _1625);  // [sem: expr_sat]
    _1634 = saturate(select(_1028, 1.0f, (pow(_1597, _1600))) * _1627);  // [sem: expr_sat]
    _1635 = saturate(select(_1028, 1.0f, (pow(_1549, _1600))) * _1629);  // [sem: expr_sat]
    _1636 = saturate(select(_1028, 1.0f, (pow(_1525, _1600))) * _1631);  // [sem: expr_sat]
    _1639 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1640 = WaveReadLaneFirst(_1639);
    [branch]
    if (!(_1640 == 0)) {
      _1648 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_101) >> 5), ((int)(_103) >> 5), 0)))).x) & 4;
      _1650 = (uint)((uint)(_1648)) >> 2;
      if (!(_1648 == 0)) {
        _1658 = max((saturate(dot(float3(_998, _999, _1000), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1165);
        _1659 = _1650;
      } else {
        _1658 = _1165;
        _1659 = _1650;
      }
    } else {
      _1658 = _1165;
      _1659 = 0;
    }
    // [sem: expr_sat]
    _1669 = saturate(max(_1658, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _1670 = (uint)((uint)(_1176)) + (uint)(1);
    half4 _1672 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1175, _1670, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1677 = (uint)((uint)(_1175)) + (uint)(1);
    half4 _1678 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1677, _1670, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1683 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1677, _1176, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1688 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1175, _1176, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1693 = dot(float4(_1633, _1634, _1635, _1636), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1702 = saturate(dot(float4(_1633, _1634, _1635, _1636), float4(float(_1672.w), float(_1678.w), float(_1683.w), float(_1688.w))) * (1.0f / max(1.0f, _1693)));
    _1707 = sqrt((_1149 * _1149) + (_1148 * _1148)) * 50.0f;
    if (_1299) {
      _1716 = saturate(1.0f - _1707);  // [sem: expr_sat]
    } else {
      _1716 = (1.0f - (saturate(_1707) * 0.5f));  // [sem: expr_sat]
    }
    _1720 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _1721 = (_988 == 24);
    _1722 = select(_1721, 1.0f, _1702);
    _1724 = (_1722 * _1722) * 4.0f;
    _1727 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_111, _112), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1732 = saturate(_1727.w);  // [sem: expr_sat]
    _1734 = 1.0f / max(1e-06f, _1693);
    _1736 = _1734 * _1633;
    _1737 = _1734 * _1634;
    _1738 = _1734 * _1635;
    _1739 = _1734 * _1636;
    if (!((_1734 * _1693) == 0.0f)) {
      // [sem: expr_sat]
      _1755 = saturate(saturate(max(_1669, (1.0f / ((min(31.0f, ((_1716 * 15.0f) * _1720)) * saturate(_1724)) + 1.0f))) + _renderParams.z));
    } else {
      _1755 = 1.0f;  // [sem: expr_sat]
    }
    _1797 = 1.0f / _exposure4.x;
    _1814 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1739 * float(_1688.x)) + ((_1738 * float(_1683.x)) + ((_1736 * float(_1672.x)) + (_1737 * float(_1678.x))))))) * _exposure4.y)))));
    _1815 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1739 * float(_1688.y)) + ((_1738 * float(_1683.y)) + ((_1736 * float(_1672.y)) + (_1737 * float(_1678.y))))))) * _exposure4.y)))));
    _1816 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1739 * float(_1688.z)) + ((_1738 * float(_1683.z)) + ((_1736 * float(_1672.z)) + (_1737 * float(_1678.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1065) {
        _1847 = _1814;
        _1848 = _1815;
        _1849 = _1816;
        _1850 = _1755;
        _1854 = _1847;
        _1855 = _1848;
        _1856 = _1849;
        _1857 = _1850;
        _1858 = saturate(_1702 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1066) {
          _1821 = dot(float3(_1814, _1815, _1816), float3(0.212671f, 0.71516f, 0.072169f));
          _1837 = ((min(_1821, _1727.y) / max(1e-06f, _1821)) * _1732) + saturate(1.0f - _1732);
          _1842 = saturate(((_1732 * 0.5f) * saturate(((_1727.x - _1821) * 2.0f) / max(1e-06f, _1727.x))) + _1755);  // [sem: expr_sat]
          _1843 = (_1837 * _1814);
          _1844 = (_1837 * _1815);
          _1845 = (_1837 * _1816);
        } else {
          _1842 = _1755;  // [sem: expr_sat]
          _1843 = _1814;
          _1844 = _1815;
          _1845 = _1816;
        }
        if (!_1721) {
          _1847 = _1843;
          _1848 = _1844;
          _1849 = _1845;
          _1850 = _1842;
          _1854 = _1847;
          _1855 = _1848;
          _1856 = _1849;
          _1857 = _1850;
          _1858 = saturate(_1702 + 0.0625f);  // [sem: expr_sat]
        } else {
          _1854 = _1843;
          _1855 = _1844;
          _1856 = _1845;
          _1857 = _1842;
          _1858 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _1842 = _1755;  // [sem: expr_sat]
      _1843 = _1814;
      _1844 = _1815;
      _1845 = _1816;
      if (!_1721) {
        _1847 = _1843;
        _1848 = _1844;
        _1849 = _1845;
        _1850 = _1842;
        _1854 = _1847;
        _1855 = _1848;
        _1856 = _1849;
        _1857 = _1850;
        _1858 = saturate(_1702 + 0.0625f);  // [sem: expr_sat]
      } else {
        _1854 = _1843;
        _1855 = _1844;
        _1856 = _1845;
        _1857 = _1842;
        _1858 = 0.0f;  // [sem: expr_sat]
      }
    }
    _1865 = (_1857 * (_998 - _1854)) + _1854;
    _1866 = (_1857 * (_999 - _1855)) + _1855;
    _1867 = (_1857 * (_1000 - _1856)) + _1856;
    __3__38__0__1__g_diffuseResultUAV[int2(_101, _103)] = float4((half)(half(_1865)), (half)(half(_1866)), (half)(half(_1867)), (half)(half(_1858)));
    _1874 = float(_1059);
    _1875 = float(_1060);
    _1876 = float(_1061);
    if (_988 == 52) {
      _1883 = saturate(((_1875 + _1874) + _1876) * 1.2f);  // [sem: expr_sat]
    } else {
      _1883 = 1.0f;  // [sem: expr_sat]
    }
    _1884 = float(_1057);
    _1890 = (0.7f / min(max(max(max(_1874, _1875), _1876), 0.01f), 0.7f)) * _1883;
    _1900 = (((_1890 * _1874) + -0.04f) * _1884) + 0.04f;
    _1901 = (((_1890 * _1875) + -0.04f) * _1884) + 0.04f;
    _1902 = (((_1890 * _1876) + -0.04f) * _1884) + 0.04f;
    _1904 = select(_1028, 1.0f, float(_1002.y));
    if (!_1028) {
      _1909 = (half)(saturate((half)(1.0h - (half)(_1002.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1909 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1910 = float(_1909);
    _1911 = (_1495 != 0);
    _1914 = (_988 == 98) || (_1064 == 96);
    if (!_1914) {
      bool __branch_chain_1915;
      if ((uint)((int)(_988) + (int)(-105)) < (uint)2) {
        _1922 = _187;
        __branch_chain_1915 = true;
      } else {
        if (!((uint)((int)(_988) + (int)(-11)) < (uint)9)) {
          _1922 = false;
          __branch_chain_1915 = true;
        } else {
          _1965 = 0.0h;
          _1966 = _988;
          _1967 = 0.0f;
          _1968 = 0.0f;
          _1969 = 0.0f;
          __branch_chain_1915 = false;
        }
      }
      if (__branch_chain_1915) {
        _1924 = (_988 == 107) || _1922;
        _1927 = select(_1924, 0.0f, _1057);
        if (_1924 || (!_1022)) {
          if (!(_988 == 33)) {
            if (_988 == 54) {
              if (!((((int)((uint)((_448 * 255.0f) + 0.5f))) & 112) == 0)) {
                _1950 = (uint)((_448 * 255.0f) + 0.5f);
                _1952 = ((uint)((uint)(_1950)) >> 4) & 7;
                if (!(_1952 == 0)) {
                  _1959 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1952) + (int)(1)))];
                  _1965 = _1927;
                  _1966 = _988;
                  _1967 = min((1.0f - _1959.y), _1959.x);
                  _1968 = (((float)((uint)((uint)(_1950 & 15)))) * 0.06666667f);
                  _1969 = _1959.x;
                } else {
                  _1965 = _1927;
                  _1966 = _988;
                  _1967 = 0.0f;
                  _1968 = 0.0f;
                  _1969 = 0.0f;
                }
              } else {
                _1965 = _1927;
                _1966 = 52;
                _1967 = 0.0f;
                _1968 = 0.0f;
                _1969 = 0.0f;
              }
            } else {
              if (_988 == 55) {
                _1965 = _1927;
                _1966 = select(((((int)((uint)((_448 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _1967 = 0.0f;
                _1968 = 0.0f;
                _1969 = 0.0f;
              } else {
                _1965 = _1927;
                _1966 = _988;
                _1967 = 0.0f;
                _1968 = 0.0f;
                _1969 = 0.0f;
              }
            }
          } else {
            _1950 = (uint)((_448 * 255.0f) + 0.5f);
            _1952 = ((uint)((uint)(_1950)) >> 4) & 7;
            if (!(_1952 == 0)) {
              _1959 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1952) + (int)(1)))];
              _1965 = _1927;
              _1966 = _988;
              _1967 = min((1.0f - _1959.y), _1959.x);
              _1968 = (((float)((uint)((uint)(_1950 & 15)))) * 0.06666667f);
              _1969 = _1959.x;
            } else {
              _1965 = _1927;
              _1966 = _988;
              _1967 = 0.0f;
              _1968 = 0.0f;
              _1969 = 0.0f;
            }
          }
        } else {
          _1965 = 0.0h;
          _1966 = 65;
          _1967 = 0.0f;
          _1968 = 0.0f;
          _1969 = 0.0f;
        }
      }
    } else {
      _1965 = 0.0h;
      _1966 = _988;
      _1967 = 0.0f;
      _1968 = 0.0f;
      _1969 = 0.0f;
    }
    _1971 = dot(float3(_423, _424, _425), float3(_375, _376, _377)) * 2.0f;
    _1975 = _423 - (_1971 * _375);
    _1976 = _424 - (_1971 * _376);
    _1977 = _425 - (_1971 * _377);
    _1983 = (_420 * _420) + (_418 * _418);
    _1986 = sqrt(_1983 + (_419 * _419)) * 2.0f;
    [branch]
    if (_1058 < 0.099975586h) {
      _1995 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x);
    } else {
      _1995 = min(1000.0f, _1986);
    }
    _1996 = float(_1058);
    _1999 = select((_1996 < 0.8f), _1995, 0.0f) * rsqrt(dot(float3(_1975, _1976, _1977), float3(_1975, _1976, _1977)));
    _2000 = _1999 * _1975;
    _2001 = _1999 * _1976;
    _2002 = _1999 * _1977;
    _2007 = dot(float3(_2000, _2001, _2002), float3((-0.0f - _375), (-0.0f - _376), (-0.0f - _377))) * 2.0f;
    _2012 = (_2000 + _418) + (_2007 * _375);
    _2014 = (_2001 + _419) + (_2007 * _376);
    _2016 = (_2002 + _420) + (_2007 * _377);
    _2040 = mad((_viewProjRelative[0].z), _2016, mad((_viewProjRelative[0].y), _2014, (_2012 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w);
    _2044 = mad((_viewProjRelative[1].z), _2016, mad((_viewProjRelative[1].y), _2014, (_2012 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w);
    _2048 = mad((_viewProjRelative[2].z), _2016, mad((_viewProjRelative[2].y), _2014, (_2012 * (_viewProjRelative[2].x)))) + (_viewProjRelative[2].w);
    _2052 = mad((_viewProjRelative[3].z), _2016, mad((_viewProjRelative[3].y), _2014, (_2012 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
    _2082 = mad((_projToPrevProj[3].w), _2052, mad((_projToPrevProj[3].z), _2048, mad((_projToPrevProj[3].y), _2044, ((_projToPrevProj[3].x) * _2040))));
    _2087 = ((mad((_projToPrevProj[0].w), _2052, mad((_projToPrevProj[0].z), _2048, mad((_projToPrevProj[0].y), _2044, ((_projToPrevProj[0].x) * _2040)))) / _2082) - (_2040 / _2052)) - _1148;
    _2088 = ((mad((_projToPrevProj[1].w), _2052, mad((_projToPrevProj[1].z), _2048, mad((_projToPrevProj[1].y), _2044, ((_projToPrevProj[1].x) * _2040)))) / _2082) - (_2044 / _2052)) - _1149;
    _2097 = _1966 & -2;
    _2100 = (_1966 == 29);
    _2102 = select((_2100 || ((_2097 == 24) || (_renderParams.y > 0.0f))), 1.0f, _1904);
    _2106 = float(_1965);
    _2111 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2137 = saturate(saturate(1.0f - (((_2106 * _123) / max(0.001f, _1076)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2111 * 0.075f)) + max(0.02f, _1996)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2106) * 0.75f)));
    if (_1966 == 64) {
      _2146 = ((saturate(_123 * 0.25f) * (_2137 + -0.39990234f)) + 0.39990234f);
    } else {
      _2146 = _2137;
    }
    _2148 = (_2111 * 16.0f) + 16.0f;
    _2154 = select((_2111 > 1.0f), 0.0f, saturate((1.0f / _2148) * (_123 - _2148)));
    if (_1966 == 105) {
      _2165 = 1.0f;
      _2169 = select((_1966 == 65), 0.0f, _2165);
    } else {
      if (!((uint)(_1966 & 24) > (uint)23)) {
        _2165 = select((_1966 == 107), 1.0f, ((_2154 + _2146) - (_2154 * _2146)));
        _2169 = select((_1966 == 65), 0.0f, _2165);
      } else {
        _2169 = 0.0f;
      }
    }
    _2175 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2179 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2169) * _2175)) * saturate(sqrt((_2088 * _2088) + (_2087 * _2087)));
    if ((uint)_1966 > (uint)51) {
      if ((uint)_1966 < (uint)68) {
        if (_1966 == 66) {
          _2196 = (half)(max(0.099975586h, _1058));
          _2199 = _2196;
          _2200 = (half)(max(0.89990234h, _1058));
        } else {
          _2191 = max(0.099975586h, _1058);
          if ((_1966 == 53) || (_2097 == 66)) {
            _2196 = _2191;
            _2199 = _2196;
            _2200 = (half)(max(0.89990234h, _1058));
          } else {
            _2199 = _2191;
            _2200 = _2191;
          }
        }
      } else {
        _2185 = max(0.099975586h, _1058);
        _2199 = _2185;
        _2200 = _2185;
      }
    } else {
      _2191 = max(0.099975586h, _1058);
      if ((_1966 == 53) || (_2097 == 66)) {
        _2196 = _2191;
        _2199 = _2196;
        _2200 = (half)(max(0.89990234h, _1058));
      } else {
        _2199 = _2191;
        _2200 = _2191;
      }
    }
    _2201 = float(_2200);
    _2202 = _2201 * _2201;
    _2203 = _2202 * _2202;
    _2216 = (((_2203 * _1573) - _1573) * _1573) + 1.0f;
    _2217 = (((_2203 * _1597) - _1597) * _1597) + 1.0f;
    _2218 = (((_2203 * _1549) - _1549) * _1549) + 1.0f;
    _2219 = (((_2203 * _1525) - _1525) * _1525) + 1.0f;
    _2259 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1677, _1670, 0))).x) * saturate(_1627)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1175, _1670, 0))).x) * saturate(_1625))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1677, _1176, 0))).x) * saturate(_1629))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1175, _1176, 0))).x) * saturate(_1631));
    _2264 = saturate(select(_2100, 1.0f, saturate((_2203 / (_2216 * _2216)) * _1573)) * _1625);  // [sem: expr_sat]
    _2265 = saturate(select(_2100, 1.0f, saturate((_2203 / (_2217 * _2217)) * _1597)) * _1627);  // [sem: expr_sat]
    _2266 = saturate(select(_2100, 1.0f, saturate((_2203 / (_2218 * _2218)) * _1549)) * _1629);  // [sem: expr_sat]
    _2267 = saturate(select(_2100, 1.0f, saturate((_2203 / (_2219 * _2219)) * _1525)) * _1631);  // [sem: expr_sat]
    _2268 = float(_2199);
    _2276 = exp2(log2(saturate(max(((1.0f - _2268) * 0.75f), (1.0f - _1076)))) * 0.1f);
    _2278 = (_2268 * _2268) + 1.001f;
    _2293 = select(_2100, 1.0f, saturate(((_1720 * _1720) * _1724) * exp2((log2(_2268) * 0.5f) * (((_2179 * 25.0f) * ((_2276 + _2278) / (_2278 - _2276))) + 1.0f))));
    _2295 = ((uint)((int)((uint)((uint)(_1966)) + (uint)(-12))) < (uint)9);
    if (_1911 || _2295) {
      _2305 = ((saturate(_123 * 0.005f) * (_2293 + -1.0f)) + 1.0f);
      _2306 = max(0.25f, _2259);
    } else {
      _2305 = _2293;
      _2306 = _2259;
    }
    _2318 = mad((_projToPrevProj[3].z), _114.x, mad((_projToPrevProj[3].y), _381, ((_projToPrevProj[3].x) * _379))) + (_projToPrevProj[3].w);
    _2321 = ((mad((_projToPrevProj[0].z), _114.x, mad((_projToPrevProj[0].y), _381, ((_projToPrevProj[0].x) * _379))) + (_projToPrevProj[0].w)) / _2318) - _379;
    _2322 = ((mad((_projToPrevProj[1].z), _114.x, mad((_projToPrevProj[1].y), _381, ((_projToPrevProj[1].x) * _379))) + (_projToPrevProj[1].w)) / _2318) - _381;
    _2323 = _1148 - _2321;
    _2324 = _1149 - _2322;
    _2326 = ((uint)((int)((uint)((uint)(_1966)) + (uint)(-52))) < (uint)16);
    if (_2326 || (_1098 && (!(_1911 || _2295)))) {
      _2341 = (31.0f - (saturate(sqrt((_2324 * _2324) + (_2323 * _2323)) * 500.0f) * 24.0f));
    } else {
      _2341 = 63.0f;
    }
    if (_renderParams.z > 0.0f) {
      _2359 = saturate((_2179 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2359 = 0.0f;  // [sem: expr_sat]
    }
    _2360 = max(max(saturate(_1669), min(0.875f, saturate(max(0.0f, (1.0f / (max(select(_2326, 3.0f, 0.0f), ((_2306 * _2305) * _2341)) + 1.0f)))))), _2359);
    _2362 = ((uint)(_1966 & 24) > (uint)23);
    [branch]
    if (_2362) {
      _2373 = (_bufferSizeAndInvSize.x * ((_2321 * 0.5f) + _111)) + -0.5f;
      _2374 = (_bufferSizeAndInvSize.y * (_112 - (_2322 * 0.5f))) + -0.5f;
      _2377 = (int)(floor(_2373));
      _2378 = (int)(floor(_2374));
      _2379 = (float)((int)(_2377));
      _2380 = (float)((int)(_2378));
      [branch]
      if (_2100) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2390 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2379 + 0.5f) * _bufferSizeAndInvSize.z), ((_2380 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2397 = mad(_2390.w, 16777216, mad(_2390.z, 65536, mad(_2390.y, 256, _2390.x)));
        _2426 = saturate(((float)((bool)(((uint)(_2397 & 24) > (uint)23) && ((_2397 & 127) != 24)))) * _2264);  // [sem: expr_sat]
        _2427 = saturate(((float)((bool)(((uint)(_2397 & 6144) > (uint)5888) && ((_2397 & 32512) != 6144)))) * _2265);  // [sem: expr_sat]
        // [sem: expr_sat]
        _2428 = saturate(((float)((bool)(((uint)(_2397 & 1572864) > (uint)1507328) && ((_2397 & 8323072) != 1572864)))) * _2266);
        // [sem: expr_sat]
        _2429 = saturate(((float)((bool)(((uint)(_2397 & 402653184) > (uint)385875968) && ((_2397 & 2130706432) != 402653184)))) * _2267);
        _2462 = max(saturate(min(max(((_1063 / (((_123 * _123) * 0.005f) + 1.0f)) + (_2179 * 500.0f)), 0.03125f), 0.5f) + _2360), saturate(1.0f - dot(float4(_2426, _2427, _2428, _2429), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2463 = _2377;
        _2464 = _2378;
        _2465 = _2426;
        _2466 = _2427;
        _2467 = _2428;
        _2468 = _2429;
      } else {
        _2445 = _2373 - _2379;
        _2446 = _2374 - _2380;
        _2447 = 1.0f - _2445;
        _2448 = 1.0f - _2446;
        _2462 = (saturate((sqrt((_2322 * _2322) + (_2321 * _2321)) * 50.0f) + 0.125f) * 0.875f);
        _2463 = _2377;
        _2464 = _2378;
        _2465 = (_2447 * _2446);
        _2466 = (_2446 * _2445);
        _2467 = (_2448 * _2445);
        _2468 = (_2448 * _2447);
      }
    } else {
      _2462 = _2360;
      _2463 = _1175;
      _2464 = _1176;
      _2465 = _2264;
      _2466 = _2265;
      _2467 = _2266;
      _2468 = _2267;
    }
    _2469 = (_2106 > 0.2f);
    _2470 = (uint)((uint)(_2464)) + (uint)(1);
    half4 _2472 = __3__36__0__0__g_specularResultPrev.Load(int3(_2463, _2470, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2485 = ((float)((bool)(!(_2469 ^ ((half)(_2472.w) < 0.0h))))) * _2465;
    _2491 = (uint)((uint)(_2463)) + (uint)(1);
    half4 _2492 = __3__36__0__0__g_specularResultPrev.Load(int3(_2491, _2470, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2505 = ((float)((bool)(!(_2469 ^ ((half)(_2492.w) < 0.0h))))) * _2466;
    half4 _2515 = __3__36__0__0__g_specularResultPrev.Load(int3(_2491, _2464, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2528 = ((float)((bool)(!(_2469 ^ ((half)(_2515.w) < 0.0h))))) * _2467;
    half4 _2538 = __3__36__0__0__g_specularResultPrev.Load(int3(_2463, _2464, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2551 = ((float)((bool)(!(_2469 ^ ((half)(_2538.w) < 0.0h))))) * _2468;
    _2573 = 1.0f / max(((_2175 * 0.000999f) + 1e-06f), dot(float4(_2485, _2505, _2528, _2551), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2575 = -0.0f - (min(0.0f, (-0.0f - ((((_2485 * float(_2472.x)) + (_2505 * float(_2492.x))) + (_2528 * float(_2515.x))) + (_2551 * float(_2538.x))))) * _2573);
    _2577 = -0.0f - (min(0.0f, (-0.0f - ((((_2485 * float(_2472.y)) + (_2505 * float(_2492.y))) + (_2528 * float(_2515.y))) + (_2551 * float(_2538.y))))) * _2573);
    _2579 = -0.0f - (min(0.0f, (-0.0f - ((((_2485 * float(_2472.z)) + (_2505 * float(_2492.z))) + (_2528 * float(_2515.z))) + (_2551 * float(_2538.z))))) * _2573);
    _2580 = _2573 * min(0.0f, (-0.0f - ((((_2485 * abs(float(_2472.w))) + (_2505 * abs(float(_2492.w)))) + (_2528 * abs(float(_2515.w)))) + (_2551 * abs(float(_2538.w))))));
    _2587 = max(_2462, saturate(max(0.0f, saturate(((1.0f - _1904) - _1910) * 2.0f))));
    if ((_1966 != 53) && ((_2097 != 66) && (_renderParams.y == 0.0f))) {
      _2594 = dot(float3(_2575, _2577, _2579), float3(0.212671f, 0.71516f, 0.072169f));
      _2601 = ((min(_2594, _1727.z) / max(1e-09f, _2594)) * _1732) + saturate(1.0f - _1732);
      // [sem: expr_sat]
      _2622 = saturate(((_1732 * 0.5f) * saturate((((_1996 * 1000.0f) * _2179) * ((float(1.0h / ((half)(8.0h - ((half)(_1058 * 7.0h))))) * _1727.z) - _2594)) / max(1e-06f, _1727.z))) + _2587);
      _2623 = (_2601 * _2575);
      _2624 = (_2601 * _2577);
      _2625 = (_2601 * _2579);
    } else {
      _2622 = _2587;  // [sem: expr_sat]
      _2623 = _2575;
      _2624 = _2577;
      _2625 = _2579;
    }
    _2626 = _2623 * _exposure4.y;
    _2627 = _2624 * _exposure4.y;
    _2628 = _2625 * _exposure4.y;
    _2641 = ((max(0.001f, _1910) + _2580) * _2622) - _2580;
    _2651 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2102 * _352.x) - _2626) * _2622) + _2626))));
    _2652 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2102 * _352.y) - _2627) * _2622) + _2627))));
    _2653 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2102 * _352.z) - _2628) * _2622) + _2628))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_2651)), (half)(half(_2652)), (half)(half(_2653)), (half)(half(select(_2469, (-0.0f - _2641), _2641))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_2306 * 0.984375f) + 0.015625f);
    _2665 = select(_2362, 0.0f, _2641);
    _2670 = float(half(lerp(_2665, 1.0f, _1996)));
    _2671 = (_2097 == 64);
    _2673 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_2671)) & _2673) == 0) {
      _2690 = saturate(exp2((_2670 * _2670) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2690 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _447), 1.0f);  // [sem: expr_sat]
    }
    _2693 = (_cavityParams.x == 0.0f);
    _2694 = select(_2693, 1.0f, _2690);
    _2695 = float(_206);
    _2696 = float(_207);
    _2697 = float(_208);
    if (_2671) {
      _2703 = (_2694 * _1900);
      _2704 = (_2694 * _1901);
      _2705 = (_2694 * _1902);
    } else {
      _2703 = _1900;
      _2704 = _1901;
      _2705 = _1902;
    }
    _2707 = _1874 * 0.875f;
    _2708 = _1875 * 0.875f;
    _2709 = _1876 * 0.875f;
    if (!(_1966 == 37)) {
      _2711 = (_1966 == 55);
      _2712 = select(_2711, _2707, _2703);
      _2713 = select(_2711, _2708, _2704);
      _2714 = select(_2711, _2709, _2705);
      if ((_1966 == 53) || (_2097 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2729 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_985, _986, _987), float3(_423, _424, _425)))))), (1.0f - max(0.75f, (_2670 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2735 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2670)), 0.0f);
        _2742 = ((_2735.x - _2729.x) * _983) + _2729.x;
        _2743 = ((_2735.y - _2729.y) * _983) + _2729.y;
        _2745 = (_2742 * 0.01f) + _2743;
        _2912 = _2742;
        _2913 = _2743;
        _2914 = _2745;
        _2915 = _2745;
        _2916 = _2745;
      } else {
        if ((uint)((int)((uint)((uint)(_1966)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2696) > 0.99f)) {
            _2753 = -0.0f - _2697;
            _2755 = rsqrt(dot(float3(_2753, 0.0f, _2695), float3(_2753, 0.0f, _2695)));  // [sem: invLength]
            _2759 = (_2755 * _2753);
            _2760 = (_2755 * _2695);
          } else {
            _2759 = 1.0f;
            _2760 = 0.0f;
          }
          _2762 = -0.0f - (_2696 * _2760);
          _2765 = (_2760 * _2695) - (_2759 * _2697);
          _2766 = _2759 * _2696;
          _2768 = rsqrt(dot(float3(_2762, _2765, _2766), float3(_2762, _2765, _2766)));  // [sem: invLength]
          _2776 = _viewPos.x + _418;
          _2777 = _viewPos.y + _419;
          _2778 = _viewPos.z + _420;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2783 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2759, 0.0f, _2760), float3(_2776, _2777, _2778)), dot(float3((_2768 * _2762), (_2765 * _2768), (_2768 * _2766)), float3(_2776, _2777, _2778))), 0.0f);
          _2787 = _2783.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2788 = _2783.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2789 = _2783.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2791 = rsqrt(dot(float3(_2787, _2788, _2789), float3(_2787, _2788, _2789)));  // [sem: invLength]
          _2795 = (_2787 * _2791) + _375;
          _2796 = (_2788 * _2791) + _376;
          _2797 = (_2789 * _2791) + _377;
          _2799 = rsqrt(dot(float3(_2795, _2796, _2797), float3(_2795, _2796, _2797)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2812 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2670)), 0.0f);
          _2819 = _2812.y + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3((_2795 * _2799), (_2796 * _2799), (_2797 * _2799))))) * 512.0f) * 20.0f);
          _2912 = _2812.x;
          _2913 = _2812.y;
          _2914 = (_2819 + (_2812.x * _2712));
          _2915 = (_2819 + (_2812.x * _2713));
          _2916 = (_2819 + (_2812.x * _2714));
        } else {
          _2824 = _2712;
          _2825 = _2713;
          _2826 = _2714;
          if (_2671) {
            if (_1966 == 65) {
              _2895 = _2824;
              _2896 = _2825;
              _2897 = _2826;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2902 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2670)), 0.0f);
              _2912 = _2902.x;
              _2913 = _2902.y;
              _2914 = ((_2902.x * _2895) + _2902.y);
              _2915 = ((_2902.x * _2896) + _2902.y);
              _2916 = ((_2902.x * _2897) + _2902.y);
            } else {
              _2832 = min(0.99f, _1076);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2837 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2832, saturate(1.0f - (_2670 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2842 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2832, saturate(1.0f - (_2670 * 0.47998047f))), 0.0f);
              _2846 = (_2842.x + _2837.x) * 0.5f;
              _2848 = (_2842.y + _2837.y) * 0.5f;
              _2912 = _2846;
              _2913 = _2848;
              _2914 = ((_2846 * _2824) + _2848);
              _2915 = ((_2846 * _2825) + _2848);
              _2916 = ((_2846 * _2826) + _2848);
            }
          } else {
            if ((_1966 == 33) || (_1966 == 54)) {
              _2865 = max(dot(float3(_1874, _1875, _1876), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _2869 = sqrt(_1874) - _2865;
              _2870 = sqrt(_1875) - _2865;
              _2871 = sqrt(_1876) - _2865;
              _2878 = saturate(1.0f - (pow(_1076, 4.0f)));  // [sem: expr_sat]
              _2895 = ((((_2869 * _1967) + _2865) + (_2878 * (_2869 * (_1969 - _1967)))) * _1968);
              _2896 = ((((_2870 * _1967) + _2865) + ((_2870 * (_1969 - _1967)) * _2878)) * _1968);
              _2897 = ((((_2871 * _1967) + _2865) + ((_2871 * (_1969 - _1967)) * _2878)) * _1968);
            } else {
              _2895 = _2824;
              _2896 = _2825;
              _2897 = _2826;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _2902 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2670)), 0.0f);
            _2912 = _2902.x;
            _2913 = _2902.y;
            _2914 = ((_2902.x * _2895) + _2902.y);
            _2915 = ((_2902.x * _2896) + _2902.y);
            _2916 = ((_2902.x * _2897) + _2902.y);
          }
        }
      }
    } else {
      _2824 = _2707;
      _2825 = _2708;
      _2826 = _2709;
      if (_2671) {
        if (_1966 == 65) {
          _2895 = _2824;
          _2896 = _2825;
          _2897 = _2826;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2902 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2670)), 0.0f);
          _2912 = _2902.x;
          _2913 = _2902.y;
          _2914 = ((_2902.x * _2895) + _2902.y);
          _2915 = ((_2902.x * _2896) + _2902.y);
          _2916 = ((_2902.x * _2897) + _2902.y);
        } else {
          _2832 = min(0.99f, _1076);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2837 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2832, saturate(1.0f - (_2670 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2842 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2832, saturate(1.0f - (_2670 * 0.47998047f))), 0.0f);
          _2846 = (_2842.x + _2837.x) * 0.5f;
          _2848 = (_2842.y + _2837.y) * 0.5f;
          _2912 = _2846;
          _2913 = _2848;
          _2914 = ((_2846 * _2824) + _2848);
          _2915 = ((_2846 * _2825) + _2848);
          _2916 = ((_2846 * _2826) + _2848);
        }
      } else {
        if ((_1966 == 33) || (_1966 == 54)) {
          _2865 = max(dot(float3(_1874, _1875, _1876), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2869 = sqrt(_1874) - _2865;
          _2870 = sqrt(_1875) - _2865;
          _2871 = sqrt(_1876) - _2865;
          _2878 = saturate(1.0f - (pow(_1076, 4.0f)));  // [sem: expr_sat]
          _2895 = ((((_2869 * _1967) + _2865) + (_2878 * (_2869 * (_1969 - _1967)))) * _1968);
          _2896 = ((((_2870 * _1967) + _2865) + ((_2870 * (_1969 - _1967)) * _2878)) * _1968);
          _2897 = ((((_2871 * _1967) + _2865) + ((_2871 * (_1969 - _1967)) * _2878)) * _1968);
        } else {
          _2895 = _2824;
          _2896 = _2825;
          _2897 = _2826;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2902 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2670)), 0.0f);
        _2912 = _2902.x;
        _2913 = _2902.y;
        _2914 = ((_2902.x * _2895) + _2902.y);
        _2915 = ((_2902.x * _2896) + _2902.y);
        _2916 = ((_2902.x * _2897) + _2902.y);
      }
    }
    _2919 = select((_2671 || _2362), 1.0f, _2694) * _1797;
    _2926 = _1865 * _1797;
    _2927 = _1866 * _1797;
    _2928 = _1867 * _1797;
    if (_1299 || _1028) {
      _3187 = _1057;
      _3188 = _1058;
      _3189 = _1059;
      _3190 = _1060;
      _3191 = _1061;
      _3192 = _2665;
      if (_1067) {
        _3198 = _3192;
        _3199 = _3189;
        _3200 = _3190;
        _3201 = _3191;
        _3202 = _3188;
        _3203 = _3187;
        _3204 = 0.0f;
        _3205 = 0.0f;
        _3206 = 0.0f;
        _3207 = (_2926 * _989);
        _3208 = (_2927 * _990);
        _3209 = (_2928 * _991);
      } else {
        _3198 = _3192;
        _3199 = _3189;
        _3200 = _3190;
        _3201 = _3191;
        _3202 = _3188;
        _3203 = _3187;
        _3204 = _2926;
        _3205 = _2927;
        _3206 = _2928;
        _3207 = 0.0f;
        _3208 = 0.0f;
        _3209 = 0.0f;
      }
    } else {
      if (!((_988 == 6) || ((_1064 == 106) || (((uint)((int)(_988) + (int)(-27)) < (uint)2) || ((_988 == 105) || (_988 == 26)))))) {
        if (!(_988 == 7)) {
          _2949 = exp2(log2(_2665) * (saturate(_123 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2959 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_2943;
          if ((_988 == 15) || ((_1064 == 12) || ((_988 & -4) == 16))) {
            _2978 = false;
            _2979 = true;
            __branch_chain_2943 = true;
          } else {
            if (!((uint)_988 > (uint)10)) {
              _2978 = true;
              _2979 = false;
              __branch_chain_2943 = true;
            } else {
              if ((uint)_988 < (uint)20) {
                _2978 = false;
                _2979 = false;
                __branch_chain_2943 = true;
              } else {
                if (!(_988 == 97)) {
                  _2978 = (_988 != 107);
                  _2979 = false;
                  __branch_chain_2943 = true;
                } else {
                  _3176 = _1884;
                  _3177 = _1996;
                  _3178 = _1874;
                  _3179 = _1875;
                  _3180 = _1876;
                  __branch_chain_2943 = false;
                }
              }
            }
          }
          if (__branch_chain_2943) {
            if (_2959.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_2959.y < 1.0f) {
                  _2989 = (_988 == 36);
                  if (!_2989) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3011 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _418) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _420) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3017 = _3011.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3018 = _3011.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3019 = _3011.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3020 = _3011.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3017 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3018 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3019 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3020 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3027 = 1.0f - saturate(((_viewPos.y + _419) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3027 <= 0.0f)) {
                    _3030 = saturate(_2949);  // [sem: _2949_sat]
                    _3043 = ((_3018 * 0.33951f) + (_3017 * 0.61312f)) + (_3019 * 0.04737f);
                    _3044 = ((_3018 * 0.91636f) + (_3017 * 0.0702f)) + (_3019 * 0.01345f);
                    _3045 = ((_3018 * 0.10958f) + (_3017 * 0.02062f)) + (_3019 * 0.8698f);
                    _3050 = select(_2979, 1.0f, ((float)((bool)(saturate(dot(float3(_375, _376, _377), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3055 = 1.0f - _2959.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2989) {
                        _3086 = ((((_3055 * 10.0f) * _3020) * _3027) * _3030);
                        _3089 = _3043;
                        _3090 = _3044;
                        _3091 = _3045;
                        _3092 = saturate(_3086);  // [sem: _3086_sat]
                      } else {
                        _3066 = saturate(_3020 + -0.5f);  // [sem: expr_sat]
                        _3089 = _3043;
                        _3090 = _3044;
                        _3091 = _3045;
                        // [sem: _3086_sat]
                        _3092 = ((((_3066 * 2.0f) * max((_3050 * _2959.x), min((_3030 * ((_2959.x * 7.0f) + 3.0f)), (_3066 * 40.0f)))) + (((_3055 * 10.0f) * _3030) * saturate((0.5f - _3020) * 2.0f))) * _3027);
                      }
                    } else {
                      _3084 = ((_3027 * _3020) * _2959.x) * _3050;
                      if (_2989) {
                        _3086 = _3084;
                        _3089 = _3043;
                        _3090 = _3044;
                        _3091 = _3045;
                        _3092 = saturate(_3086);  // [sem: _3086_sat]
                      } else {
                        _3089 = _3043;
                        _3090 = _3044;
                        _3091 = _3045;
                        _3092 = _3084;  // [sem: _3086_sat]
                      }
                    }
                  } else {
                    _3089 = 0.0f;
                    _3090 = 0.0f;
                    _3091 = 0.0f;
                    _3092 = 0.0f;  // [sem: _3086_sat]
                  }
                  _3096 = ((1.0f - _2959.w) * (1.0f - _2959.y)) * _3092;
                  _3097 = (_3096 > 0.0001f);
                  if (_3097) {
                    if (_2979) {
                      _3100 = saturate(_3096);  // [sem: _3096_sat]
                      _3127 = (((sqrt(_3089 * _1874) - _1874) * _3100) + _1874);
                      _3128 = (((sqrt(_3090 * _1875) - _1875) * _3100) + _1875);
                      _3129 = (((sqrt(_3091 * _1876) - _1876) * _3100) + _1876);
                    } else {
                      _3127 = ((_3096 * (_3089 - _1874)) + _1874);
                      _3128 = ((_3096 * (_3090 - _1875)) + _1875);
                      _3129 = ((_3096 * (_3091 - _1876)) + _1876);
                    }
                  } else {
                    _3127 = _1874;
                    _3128 = _1875;
                    _3129 = _1876;
                  }
                  if (_2989 && _3097) {
                    if (_2979) {
                      _3144 = (((sqrt(_1996 * 0.25f) - _1996) * saturate(_3096)) + _1996);
                      _3145 = _3127;
                      _3146 = _3128;
                      _3147 = _3129;
                    } else {
                      _3144 = ((_3096 * (0.25f - _1996)) + _1996);
                      _3145 = _3127;
                      _3146 = _3128;
                      _3147 = _3129;
                    }
                  } else {
                    _3144 = _1996;
                    _3145 = _3127;
                    _3146 = _3128;
                    _3147 = _3129;
                  }
                } else {
                  _3144 = _1996;
                  _3145 = _1874;
                  _3146 = _1875;
                  _3147 = _1876;
                }
                _3148 = saturate(_3145);  // [sem: _3145_sat]
                _3149 = saturate(_3146);  // [sem: _3146_sat]
                _3150 = saturate(_3147);  // [sem: _3147_sat]
                _3155 = (_3144 * (1.0f - _2949)) + _2949;
                _3158 = ((_3144 - _3155) * _2959.y) + _3155;
                _3165 = (((_2949 * _2949) * _2959.z) * ((float)((bool)(_2978)))) * saturate(dot(float3(_375, _376, _377), float3(0.0f, 1.0f, 0.0f)));
                _3166 = _3165 * -0.5f;
                _3176 = (_1884 - (_2949 * _1884));
                _3177 = (_3158 - (_3165 * _3158));
                _3178 = ((_3166 * _3148) + _3148);
                _3179 = ((_3166 * _3149) + _3149);
                _3180 = ((_3166 * _3150) + _3150);
              } else {
                _3176 = _1884;
                _3177 = _1996;
                _3178 = _1874;
                _3179 = _1875;
                _3180 = _1876;
              }
            } else {
              _3176 = _1884;
              _3177 = _1996;
              _3178 = _1874;
              _3179 = _1875;
              _3180 = _1876;
            }
          }
          _3187 = (half)(half(_3176));
          _3188 = (half)(half(_3177));
          _3189 = (half)(half(_3178));
          _3190 = (half)(half(_3179));
          _3191 = (half)(half(_3180));
          _3192 = _2949;
        } else {
          _3187 = _1057;
          _3188 = _1058;
          _3189 = _1059;
          _3190 = _1060;
          _3191 = _1061;
          _3192 = _2665;
        }
        if (_1067) {
          _3198 = _3192;
          _3199 = _3189;
          _3200 = _3190;
          _3201 = _3191;
          _3202 = _3188;
          _3203 = _3187;
          _3204 = 0.0f;
          _3205 = 0.0f;
          _3206 = 0.0f;
          _3207 = (_2926 * _989);
          _3208 = (_2927 * _990);
          _3209 = (_2928 * _991);
        } else {
          _3198 = _3192;
          _3199 = _3189;
          _3200 = _3190;
          _3201 = _3191;
          _3202 = _3188;
          _3203 = _3187;
          _3204 = _2926;
          _3205 = _2927;
          _3206 = _2928;
          _3207 = 0.0f;
          _3208 = 0.0f;
          _3209 = 0.0f;
        }
      } else {
        _3198 = _2665;
        _3199 = _1059;
        _3200 = _1060;
        _3201 = _1061;
        _3202 = _1058;
        _3203 = _1057;
        _3204 = _2926;
        _3205 = _2927;
        _3206 = _2928;
        _3207 = 0.0f;
        _3208 = 0.0f;
        _3209 = 0.0f;
      }
    }
    half4 _3211 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_1028) {
      _3218 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3234 = min(1.0f, ((((float)((uint)((uint)(_3218.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3235 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3218.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3236 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3218.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3238 = rsqrt(dot(float3(_3234, _3235, _3236), float3(_3234, _3235, _3236)));  // [sem: invLength]
      _3246 = (half)(half(_3238 * _3234));
      _3247 = (half)(half(_3238 * _3235));
      _3248 = (half)(half(_3238 * _3236));
    } else {
      _3246 = _320;
      _3247 = _321;
      _3248 = _322;
    }
    _3251 = (_sunDirection.y > 0.0f);
    if ((_3251) || ((!(_3251)) && (_sunDirection.y > _moonDirection.y))) {
      _3263 = _sunDirection.x;
      _3264 = _sunDirection.y;
      _3265 = _sunDirection.z;
    } else {
      _3263 = _moonDirection.x;
      _3264 = _moonDirection.y;
      _3265 = _moonDirection.z;
    }
    if ((_3251) || ((!(_3251)) && (_sunDirection.y > _moonDirection.y))) {
      _3285 = _precomputedAmbient7.y;
    } else {
      _3285 = ((0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)) * _precomputedAmbient7.w);
    }
    _3292 = _viewPos.x + _418;
    _3293 = _viewPos.y + _419;
    _3294 = _3293 + _earthRadius;
    _3295 = _viewPos.z + _420;
    _3301 = sqrt(((_3292 * _3292) + (_3294 * _3294)) + (_3295 * _3295));
    _3306 = dot(float3((_3292 / _3301), (_3294 / _3301), (_3295 / _3301)), float3(_3263, _3264, _3265));
    _3312 = min(max(((_3301 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3320 = max(_3312, 0.0f);
    _3327 = (-0.0f - sqrt((_3320 + (_earthRadius * 2.0f)) * _3320)) / (_3320 + _earthRadius);
    if (_3306 > _3327) {
      _3350 = ((exp2(log2(saturate((_3306 - _3327) / (1.0f - _3327))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3350 = ((exp2(log2(saturate((_3327 - _3306) / (_3327 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3355 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3312 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3350), 0.0f);
    _3377 = ((_3355.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _3395 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _3355.x) + _3377) * -1.442695f);
    _3396 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _3355.x) + _3377) * -1.442695f);
    _3397 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _3355.x) + _3377) * -1.442695f);
    _3413 = sqrt(_1983);
    _3421 = (_cloudAltitude - (max(((_3413 * _3413) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _3433 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3264 > 0.0f))) - (int)((int)(uint)((int)(_3264 < 0.0f)))))) * 0.5f))) + _3421;
    if (_419 < _3421) {
      _3436 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3263, _3264, _3265));
      _3442 = select((abs(_3436) < 1e-08f), 1e+08f, ((_3433 - dot(float3(0.0f, 1.0f, 0.0f), float3(_418, _419, _420))) / _3436));
      _3448 = ((_3442 * _3263) + _418);
      _3449 = _3433;
      _3450 = ((_3442 * _3265) + _420);
    } else {
      _3448 = _418;
      _3449 = _419;
      _3450 = _420;
    }
    _3470 = saturate(abs(_3264) * 4.0f);  // [sem: expr_sat]
    _3472 = (_3470 * _3470) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3448 * 5e-05f) + 0.5f), ((_3449 - _3421) / _cloudThickness), ((_3450 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _3479 = ((1.0f - _3472) * saturate(((_419 - _cloudThickness) - _3421) * 0.1f)) + _3472;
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
    _3506 = float(_1002.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3507 = float(_3211.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3508 = float(_3211.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3509 = float(_3211.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3510 = float(_3199);
    _3511 = float(_3200);
    _3512 = float(_3201);
    if (!_1914) {
      _3518 = (_187 && ((uint)((int)(_988) + (int)(-105)) < (uint)2));
    } else {
      _3518 = true;
    }
    _3520 = float(max(0.010002136h, _3202));
    _3521 = float(_3203);
    _3524 = (_988 == 107);
    _3527 = _1022 || (((uint)((int)(_988) + (int)(-11)) < (uint)9) || (_3524 || _3518));
    if ((_1064 == 26) || ((_988 == 105) || (_988 == 28))) {
      _3539 = true;
      _3541 = _3539;
      _3542 = _3524;
    } else {
      _3536 = (_988 == 106);
      if (!(_988 == 19)) {
        _3539 = _3536;
        _3541 = _3539;
        _3542 = _3524;
      } else {
        _3541 = _3536;
        _3542 = true;
      }
    }
    _3543 = float(_3246);
    _3544 = float(_3247);
    _3545 = float(_3248);
    _3547 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_988 == 97) {
      _3559 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3547.x)) >> 2)))) * 0.015873017f);
      _3560 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3547.x) & 2)))) >> 1) + (int)(97));
      _3561 = 0.0f;
      _3562 = 0.0f;
      _3563 = 0.0f;
      _3564 = 0.0f;
    } else {
      _3559 = select(_3527, _3521, 0.0f);
      _3560 = _988;
      _3561 = _494;
      _3562 = _495;
      _3563 = _496;
      _3564 = _497;
    }
    _3569 = float(saturate(_207));
    _3570 = _3569 * _3569;
    _3571 = _3570 * _3570;
    _3572 = _3571 * _3571;
    _3583 = ((_3572 * _3572) * select(((_988 == 29) || (_3541 || _3542)), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _106), (_bufferSizeAndInvSize.w * _107)), 0.0f))).y);
    _3588 = _3543 - (_3583 * _3543);
    _3589 = (_3583 * (1.0f - _3544)) + _3544;
    _3590 = _3545 - (_3583 * _3545);
    _3592 = rsqrt(dot(float3(_3588, _3589, _3590), float3(_3588, _3589, _3590)));  // [sem: invLength]
    _3593 = _3588 * _3592;
    _3594 = _3589 * _3592;
    _3595 = _3590 * _3592;
    _3598 = (_3560 == 37) || (_3560 == 55);
    _3600 = select((_3527 || _3598), 0.0f, _3521);
    _3601 = (_3560 == 52);
    if (_3601) {
      _3608 = saturate(((_3511 + _3510) + _3512) * 1.2f);  // [sem: expr_sat]
    } else {
      _3608 = 1.0f;  // [sem: expr_sat]
    }
    _3614 = (0.7f / min(max(max(max(_3510, _3511), _3512), 0.01f), 0.7f)) * _3608;
    _3624 = (((_3614 * _3510) + -0.04f) * _3600) + 0.04f;
    _3625 = (((_3614 * _3511) + -0.04f) * _3600) + 0.04f;
    _3626 = (((_3614 * _3512) + -0.04f) * _3600) + 0.04f;
    _3627 = float(_3202);
    _3628 = _3560 & -2;
    _3629 = (_3628 == 64);
    _3632 = ((((int)(uint)(_3629)) & _2673) == 0);
    if (_3632) {
      _3645 = saturate(exp2((_3627 * _3627) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3645 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _447), 1.0f);  // [sem: expr_sat]
    }
    _3646 = select(_2693, 1.0f, _3645);
    if (_3629) {
      _3652 = (_3646 * _3624);
      _3653 = (_3646 * _3625);
      _3654 = (_3646 * _3626);
    } else {
      _3652 = _3624;
      _3653 = _3625;
      _3654 = _3626;
    }
    _3655 = _3520 * _3520;
    _3656 = _3655 * _3655;
    _3658 = ((uint)((int)(_3560) + (int)(-97)) < (uint)2);
    _3660 = select(_3658, 0.5f, (_3520 * 0.60009766f));
    _3661 = _3660 * _3660;
    _3662 = _3661 * _3661;
    if (!((_3560 == 98) || (_3628 == 96))) {
      if ((uint)((int)(_3560) + (int)(-105)) < (uint)2) {
        _3678 = _187;
        _3681 = _3678;
        _3682 = (_3560 == 7);
      } else {
        if ((uint)_3560 > (uint)11) {
          if (!(((uint)_3560 < (uint)21) || (_3560 == 107))) {
            _3678 = false;
            _3681 = _3678;
            _3682 = (_3560 == 7);
          } else {
            _3681 = false;
            _3682 = true;
          }
        } else {
          if (!(_3560 == 6)) {
            _3678 = false;
            _3681 = _3678;
            _3682 = (_3560 == 7);
          } else {
            _3681 = false;
            _3682 = true;
          }
        }
      }
    } else {
      _3678 = true;
      _3681 = _3678;
      _3682 = (_3560 == 7);
    }
    _3687 = exp2(log2(float(_3211.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3251) || ((!(_3251)) && (_sunDirection.y > _moonDirection.y))) {
      _3699 = _sunDirection.x;
      _3700 = _sunDirection.y;
      _3701 = _sunDirection.z;
    } else {
      _3699 = _moonDirection.x;
      _3700 = _moonDirection.y;
      _3701 = _moonDirection.z;
    }
    _3702 = _3498 * _lightingParams.x;
    _3703 = _3499 * _lightingParams.x;
    _3704 = _3500 * _lightingParams.x;
    _3705 = _3699 - _423;
    _3706 = _3700 - _424;
    _3707 = _3701 - _425;
    _3709 = rsqrt(dot(float3(_3705, _3706, _3707), float3(_3705, _3706, _3707)));  // [sem: invLength]
    _3710 = _3709 * _3705;
    _3711 = _3709 * _3706;
    _3712 = _3709 * _3707;
    _3713 = dot(float3(_3543, _3544, _3545), float3(_3699, _3700, _3701));
    _3714 = dot(float3(_3593, _3594, _3595), float3(_3699, _3700, _3701));
    _3716 = saturate(dot(float3(_3543, _3544, _3545), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
    _3718 = saturate(dot(float3(_3593, _3594, _3595), float3(_3710, _3711, _3712)));  // [sem: expr_sat]
    _3719 = dot(float3(_1068, _1069, _1070), float3(_3710, _3711, _3712));
    _3721 = saturate(dot(float3(_3699, _3700, _3701), float3(_3710, _3711, _3712)));  // [sem: expr_sat]
    _3722 = (_3628 == 66);
    _3723 = (_3560 == 53);
    _3724 = _3723 || _3722;
    if (_3724) {
      if (_3723) {
        _3741 = (((asfloat(_globalLightParams.z) * _3520) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
      } else {
        _3741 = _bevelParams.y;
      }
      _3755 = _1986 + 1.0f;
      _3759 = (_983 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3764 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_418, _419, _420), float3(((_987 * _2696) - (_986 * _2697)), ((_985 * _2697) - (_987 * _2695)), ((_986 * _2695) - (_985 * _2696)))) * 2.0f) / _3755) * _3759), (((dot(float3(_418, _419, _420), float3(_985, _986, _987)) * 0.5f) / _3755) * _3759)), 0.0f);
      _3768 = _983 * 0.5f;
      _3769 = _3764.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3770 = _3764.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3771 = _3764.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3782 = dot(float3(_985, _986, _987), float3(_3699, _3700, _3701));
      _3783 = dot(float3(_985, _986, _987), float3(_1068, _1069, _1070));
      _3789 = cos(abs(asin(_3783) - asin(_3782)) * 0.5f);
      _3793 = _3699 - (_3782 * _985);
      _3794 = _3700 - (_3782 * _986);
      _3795 = _3701 - (_3782 * _987);
      _3799 = _1068 - (_3783 * _985);
      _3800 = _1069 - (_3783 * _986);
      _3801 = _1070 - (_3783 * _987);
      // [sem: invLength]
      _3808 = rsqrt((dot(float3(_3799, _3800, _3801), float3(_3799, _3800, _3801)) * dot(float3(_3793, _3794, _3795), float3(_3793, _3794, _3795))) + 0.0001f) * dot(float3(_3793, _3794, _3795), float3(_3799, _3800, _3801));
      _3812 = sqrt(saturate((_3808 * 0.5f) + 0.5f));
      _3819 = min(max(max(0.05f, _3520), 0.09803922f), 1.0f);
      _3820 = _3819 * _3819;
      _3821 = _3820 * 0.5f;
      _3822 = _3820 * 2.0f;
      _3823 = _3783 + _3782;
      _3824 = _3823 + (_3741 * 2.0f);
      _3826 = (_3812 * 1.4142135f) * _3820;
      _3840 = 1.0f - sqrt(saturate((dot(float3(_1068, _1069, _1070), float3(_3699, _3700, _3701)) * 0.5f) + 0.5f));
      _3841 = _3840 * _3840;
      _3848 = _3823 - _3741;
      _3857 = 1.0f / ((1.19f / _3789) + (_3789 * 0.36f));
      _3862 = ((_3857 * (0.6f - (_3808 * 0.8f))) + 1.0f) * _3812;
      _3868 = 1.0f - (sqrt(saturate(1.0f - (_3862 * _3862))) * _3789);
      _3869 = _3868 * _3868;
      _3873 = 0.9534794f - ((_3869 * _3869) * (_3868 * 0.9534794f));
      _3874 = _3857 * _3862;
      _3879 = (sqrt(1.0f - (_3874 * _3874)) * 0.5f) / _3789;
      _3880 = log2(_3510);
      _3881 = log2(_3511);
      _3882 = log2(_3512);
      _3894 = ((_3873 * _3873) * (exp2((((_3848 * _3848) * -0.5f) / (_3821 * _3821)) * 1.442695f) / (_3820 * 1.2533141f))) * exp2(-5.741926f - (_3808 * 5.265837f));
      _3898 = _3823 - (_3741 * 4.0f);
      _3908 = 1.0f - (_3789 * 0.5f);
      _3909 = _3908 * _3908;
      _3913 = (_3909 * _3909) * (0.9534794f - (_3789 * 0.4767397f));
      _3915 = 0.9534794f - _3913;
      _3916 = 0.8f / _3789;
      _3929 = (((_3915 * _3915) * (_3913 + 0.046520565f)) * (exp2((((_3898 * _3898) * -0.5f) / (_3822 * _3822)) * 1.442695f) / (_3820 * 5.0132565f))) * exp2((_3808 * 24.525816f) + -24.208424f);
      _3936 = saturate(_3714);  // [sem: _3714_sat]
      _3937 = (((_3812 * 0.25f) * (exp2((((_3824 * _3824) * -0.5f) / (_3826 * _3826)) * 1.442695f) / (_3826 * 2.5066283f))) * (((_3841 * _3841) * (_3840 * 0.9534794f)) + 0.046520565f)) * _3936;
      _3947 = -0.0f - _3936;
      _3958 = saturate((_3714 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _3963 = max(0.001f, dot(float3(_3510, _3511, _3512), float3(0.3f, 0.59f, 0.11f)));
      _3982 = ((((1.0f - abs(_3714)) - _3958) * 0.33f) + _3958) * 0.07957747f;
      _3984 = (exp2(log2(_3510 / _3963) * (1.0f - _3507)) * _3982) * sqrt(_3510);
      _3986 = (exp2(log2(_3511 / _3963) * (1.0f - _3508)) * _3982) * sqrt(_3511);
      _3988 = (exp2(log2(_3512 / _3963) * (1.0f - _3509)) * _3982) * sqrt(_3512);
      _3995 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3929 * exp2(_3916 * _3880)) + (_3894 * exp2(_3880 * _3879))) * _3947)))));
      _3996 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3929 * exp2(_3916 * _3881)) + (_3894 * exp2(_3881 * _3879))) * _3947)))));
      _3997 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3929 * exp2(_3916 * _3882)) + (_3894 * exp2(_3882 * _3879))) * _3947)))));
      _4004 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_3769, 1.0f, _3768)) * _3937))) * _3507));
      _4005 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_3770, 1.0f, _3768)) * _3937))) * _3508));
      _4006 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_3771, 1.0f, _3768)) * _3937))) * _3509));
      if (!_3722) {
        _4008 = _3995;
        _4009 = _3996;
        _4010 = _3997;
        _4011 = _4004;
        _4012 = _4005;
        _4013 = _4006;
        _4014 = _3984;
        _4015 = _3986;
        _4016 = _3988;
        if (!_3723) {
          _4018 = (_3560 == 33);
          _4019 = (_3560 == 54);
          _4020 = _4018 || _4019;
          if (_4020) {
            _4035 = (saturate(_3713) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3564) + 1.0f);
            _4041 = max(dot(float3(_3510, _3511, _3512), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4042 = sqrt(_3510);
            _4043 = sqrt(_3511);
            _4044 = sqrt(_3512);
            _4045 = _4042 - _4041;
            _4046 = _4043 - _4041;
            _4047 = _4044 - _4041;
            _4054 = saturate(1.0f - (pow(_3716, 4.0f)));  // [sem: expr_sat]
            _4067 = (((_4046 * _3561) + _4041) + ((_4046 * (_3564 - _3561)) * _4054)) * _3562;
            _4070 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
            _4071 = _4070 * _4070;
            _4073 = (_4071 * _4071) * _4070;
            _4076 = _4073 * saturate(_4067 * 50.0f);
            _4077 = 1.0f - _4073;
            _4078 = _4077 * _3562;
            _4082 = (_4078 * (((_4045 * _3561) + _4041) + (_4054 * (_4045 * (_3564 - _3561))))) + _4076;
            _4083 = (_4077 * _4067) + _4076;
            _4084 = (_4078 * (((_4047 * _3561) + _4041) + ((_4047 * (_3564 - _3561)) * _4054))) + _4076;
            _4085 = min(_3718, 0.9999f);
            _4086 = _4085 * _4085;
            _4087 = 1.0f - _4086;
            _4099 = (((exp2(((-0.0f - _4086) / (_4087 * _3656)) * 1.442695f) * 4.0f) / (_4087 * _4087)) + 1.0f) / ((_3656 * 12.566371f) + 3.1415927f);
            _4103 = ((_3716 + _3714) - (_3716 * _3714)) * 4.0f;
            _4107 = (_4082 * _4099) / _4103;
            _4108 = (_4083 * _4099) / _4103;
            _4109 = (_4084 * _4099) / _4103;
            _4110 = 1.0f - _3655;
            _4122 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
            _4126 = (_3656 / ((_4122 * _4122) * 3.1415927f)) * (0.5f / ((((_3716 * _4110) + _3655) * _3713) + (_3716 * ((_3713 * _4110) + _3655))));
            _4142 = saturate(_3714);  // [sem: _3714_sat]
            _4147 = (_3563 * 1.5f) + 2.5f;
            _4148 = _4147 * _4147;
            _4158 = (max(0.0f, (0.3f - _3713)) * 0.25f) * ((exp2(_4148 * -0.48089835f) * 3.0f) + exp2(_4148 * -1.442695f));
            _4183 = (((1.0f - _3564) * 0.4774648f) * saturate(_3563)) * saturate((pow(_3718, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3713))) * 3.0f));
            _4188 = (_4183 * _4042);
            _4189 = (_4183 * _4043);
            _4190 = (_4183 * _4044);
            _4191 = ((((max((_4126 * _4082), 0.0f) - _4107) * _3561) + _4107) * _4142);
            _4192 = ((((max((_4126 * _4083), 0.0f) - _4108) * _3561) + _4108) * _4142);
            _4193 = ((((max((_4126 * _4084), 0.0f) - _4109) * _3561) + _4109) * _4142);
            _4194 = (((_4042 * _3507) * _4158) + _4035);
            _4195 = (((_4043 * _3508) * _4158) + _4035);
            _4196 = (((_4044 * _3509) * _4158) + _4035);
            if (!_4018) {
              if (_4019) {
                _4362 = _4011;
                _4363 = _4012;
                _4364 = _4013;
                _4365 = _4014;
                _4366 = _4015;
                _4367 = _4016;
                if (_3598) {
                  _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                  _4374 = _1068 - (_4370 * _3593);
                  _4375 = _1069 - (_4370 * _3594);
                  _4376 = _1070 - (_4370 * _3595);
                  _4377 = _3699 - _4374;
                  _4378 = _3700 - _4375;
                  _4379 = _3701 - _4376;
                  _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                  _4382 = _4377 * _4381;
                  _4383 = _4378 * _4381;
                  _4384 = _4379 * _4381;
                  _4385 = -0.0f - _4374;
                  _4386 = -0.0f - _4375;
                  _4387 = -0.0f - _4376;
                  _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                  _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                  _4393 = saturate(_3714);  // [sem: _3714_sat]
                  _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                  _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                  _4433 = _4365;
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                  _4437 = _4391;
                  _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                  _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                  _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                } else {
                  _4433 = _4365;
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = _3719;
                  _4437 = _3718;
                  _4438 = _4362;
                  _4439 = _4363;
                  _4440 = _4364;
                }
              } else {
                _4199 = saturate(_3713);  // [sem: _3713_sat]
                _4200 = 1.0f - _3656;
                _4201 = 1.0f - _3721;
                _4202 = _4201 * _4201;
                _4205 = ((_4202 * _4202) * _4201) + _3721;
                _4206 = 1.0f - _4199;
                _4207 = _4206 * _4206;
                _4212 = 1.0f - _3716;
                _4213 = _4212 * _4212;
                _4240 = (_4199 * 0.31830987f) * ((((_3721 * ((((_4200 * 34.5f) + -59.0f) * _4200) + 24.5f)) * exp2(-0.0f - (max(((_4200 * 73.2f) + -21.2f), 8.9f) * sqrt(_3718)))) + _4205) + ((((1.0f - ((_4207 * _4207) * (_4206 * 0.75f))) * (1.0f - ((_4213 * _4213) * (_4212 * 0.75f)))) - _4205) * saturate((_4200 * 2.2f) + -0.5f)));
                _4243 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
                _4244 = _4243 * _4243;
                _4246 = (_4244 * _4244) * _4243;
                _4249 = _4246 * saturate(_3653 * 50.0f);
                _4250 = 1.0f - _4246;
                _4254 = (_4250 * _3652) + _4249;
                _4255 = (_4250 * _3653) + _4249;
                _4256 = (_4250 * _3654) + _4249;
                if (!(_3560 == 29)) {
                  _4258 = saturate(_3714);  // [sem: _3714_sat]
                  _4259 = 1.0f - _3655;
                  _4271 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
                  _4275 = (_3656 / ((_4271 * _4271) * 3.1415927f)) * (0.5f / ((((_3716 * _4259) + _3655) * _3714) + (_3716 * ((_3714 * _4259) + _3655))));
                  _4286 = (max((_4275 * _4254), 0.0f) * _4258);
                  _4287 = (max((_4275 * _4255), 0.0f) * _4258);
                  _4288 = (max((_4275 * _4256), 0.0f) * _4258);
                } else {
                  _4286 = 0.0f;
                  _4287 = 0.0f;
                  _4288 = 0.0f;
                }
                if (_3629) {
                  if (_3560 == 65) {
                    _4332 = _4286;
                    _4333 = _4287;
                    _4334 = _4288;
                    _4339 = max(1e-06f, _exposure2.x);
                    _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                    _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                    _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                    _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                    _4436 = _3719;
                    _4437 = _3718;
                    _4438 = _4332;
                    _4439 = _4333;
                    _4440 = _4334;
                  } else {
                    _4296 = 1.0f - _3661;
                    _4308 = (((_3718 * _3662) - _3718) * _3718) + 1.0f;
                    _4312 = (_3662 / ((_4308 * _4308) * 3.1415927f)) * (0.5f / ((((_3716 * _4296) + _3661) * _3714) + (_3716 * ((_3714 * _4296) + _3661))));
                    _4319 = saturate(_3714) * 0.39990234f;
                    _4327 = ((max((_4312 * _4254), 0.0f) * _4319) + (_4286 * 0.60009766f));
                    _4328 = ((max((_4312 * _4255), 0.0f) * _4319) + (_4287 * 0.60009766f));
                    _4329 = ((max((_4312 * _4256), 0.0f) * _4319) + (_4288 * 0.60009766f));
                    if (_3560 == 65) {
                      _4332 = _4327;
                      _4333 = _4328;
                      _4334 = _4329;
                      _4339 = max(1e-06f, _exposure2.x);
                      _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                      _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                      _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                      _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                      _4436 = _3719;
                      _4437 = _3718;
                      _4438 = _4332;
                      _4439 = _4333;
                      _4440 = _4334;
                    } else {
                      _4362 = _4327;
                      _4363 = _4328;
                      _4364 = _4329;
                      _4365 = _4240;
                      _4366 = _4240;
                      _4367 = _4240;
                      if (_3598) {
                        _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                        _4374 = _1068 - (_4370 * _3593);
                        _4375 = _1069 - (_4370 * _3594);
                        _4376 = _1070 - (_4370 * _3595);
                        _4377 = _3699 - _4374;
                        _4378 = _3700 - _4375;
                        _4379 = _3701 - _4376;
                        _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                        _4382 = _4377 * _4381;
                        _4383 = _4378 * _4381;
                        _4384 = _4379 * _4381;
                        _4385 = -0.0f - _4374;
                        _4386 = -0.0f - _4375;
                        _4387 = -0.0f - _4376;
                        _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                        _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                        _4393 = saturate(_3714);  // [sem: _3714_sat]
                        _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                        _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                        _4433 = _4365;
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                        _4437 = _4391;
                        _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                        _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                        _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                      } else {
                        _4433 = _4365;
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _3719;
                        _4437 = _3718;
                        _4438 = _4362;
                        _4439 = _4363;
                        _4440 = _4364;
                      }
                    }
                  }
                } else {
                  _4327 = _4286;
                  _4328 = _4287;
                  _4329 = _4288;
                  if (_3560 == 65) {
                    _4332 = _4327;
                    _4333 = _4328;
                    _4334 = _4329;
                    _4339 = max(1e-06f, _exposure2.x);
                    _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                    _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                    _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                    _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                    _4436 = _3719;
                    _4437 = _3718;
                    _4438 = _4332;
                    _4439 = _4333;
                    _4440 = _4334;
                  } else {
                    _4362 = _4327;
                    _4363 = _4328;
                    _4364 = _4329;
                    _4365 = _4240;
                    _4366 = _4240;
                    _4367 = _4240;
                    if (_3598) {
                      _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                      _4374 = _1068 - (_4370 * _3593);
                      _4375 = _1069 - (_4370 * _3594);
                      _4376 = _1070 - (_4370 * _3595);
                      _4377 = _3699 - _4374;
                      _4378 = _3700 - _4375;
                      _4379 = _3701 - _4376;
                      _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                      _4382 = _4377 * _4381;
                      _4383 = _4378 * _4381;
                      _4384 = _4379 * _4381;
                      _4385 = -0.0f - _4374;
                      _4386 = -0.0f - _4375;
                      _4387 = -0.0f - _4376;
                      _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                      _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                      _4393 = saturate(_3714);  // [sem: _3714_sat]
                      _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                      _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                      _4433 = _4365;
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                      _4437 = _4391;
                      _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                      _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                      _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                    } else {
                      _4433 = _4365;
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _3719;
                      _4437 = _3718;
                      _4438 = _4362;
                      _4439 = _4363;
                      _4440 = _4364;
                    }
                  }
                }
              }
            } else {
              _4433 = _4014;
              _4434 = _4015;
              _4435 = _4016;
              _4436 = _3719;
              _4437 = _3718;
              _4438 = _4011;
              _4439 = _4012;
              _4440 = _4013;
            }
            _4462 = select(_4020, _4191, _4438) * _3507;
            _4463 = select(_4020, _4192, _4439) * _3508;
            _4464 = select(_4020, _4193, _4440) * _3509;
            _4472 = _4436;
            _4473 = _4437;
            _4474 = select(_4020, 0.0f, _4008);
            _4475 = select(_4020, 0.0f, _4009);
            _4476 = select(_4020, 0.0f, _4010);
            _4477 = select(_4020, (_4462 + _4188), _4462);
            _4478 = select(_4020, (_4463 + _4189), _4463);
            _4479 = select(_4020, (_4464 + _4190), _4464);
            _4480 = (select(_4020, _4194, (-0.0f - min(-0.0f, (-0.0f - _4433)))) * _3507);
            _4481 = (select(_4020, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
            _4482 = (select(_4020, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
          } else {
            if ((_3713 > 0.0f) || (_3714 > 0.0f)) {
              _4188 = 0.0f;
              _4189 = 0.0f;
              _4190 = 0.0f;
              _4191 = 0.0f;
              _4192 = 0.0f;
              _4193 = 0.0f;
              _4194 = 0.0f;
              _4195 = 0.0f;
              _4196 = 0.0f;
              if (!_4018) {
                if (_4019) {
                  _4362 = _4011;
                  _4363 = _4012;
                  _4364 = _4013;
                  _4365 = _4014;
                  _4366 = _4015;
                  _4367 = _4016;
                  if (_3598) {
                    _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                    _4374 = _1068 - (_4370 * _3593);
                    _4375 = _1069 - (_4370 * _3594);
                    _4376 = _1070 - (_4370 * _3595);
                    _4377 = _3699 - _4374;
                    _4378 = _3700 - _4375;
                    _4379 = _3701 - _4376;
                    _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                    _4382 = _4377 * _4381;
                    _4383 = _4378 * _4381;
                    _4384 = _4379 * _4381;
                    _4385 = -0.0f - _4374;
                    _4386 = -0.0f - _4375;
                    _4387 = -0.0f - _4376;
                    _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                    _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                    _4393 = saturate(_3714);  // [sem: _3714_sat]
                    _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                    _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                    _4433 = _4365;
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                    _4437 = _4391;
                    _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                    _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                    _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                  } else {
                    _4433 = _4365;
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = _3719;
                    _4437 = _3718;
                    _4438 = _4362;
                    _4439 = _4363;
                    _4440 = _4364;
                  }
                } else {
                  _4199 = saturate(_3713);  // [sem: _3713_sat]
                  _4200 = 1.0f - _3656;
                  _4201 = 1.0f - _3721;
                  _4202 = _4201 * _4201;
                  _4205 = ((_4202 * _4202) * _4201) + _3721;
                  _4206 = 1.0f - _4199;
                  _4207 = _4206 * _4206;
                  _4212 = 1.0f - _3716;
                  _4213 = _4212 * _4212;
                  _4240 = (_4199 * 0.31830987f) * ((((_3721 * ((((_4200 * 34.5f) + -59.0f) * _4200) + 24.5f)) * exp2(-0.0f - (max(((_4200 * 73.2f) + -21.2f), 8.9f) * sqrt(_3718)))) + _4205) + ((((1.0f - ((_4207 * _4207) * (_4206 * 0.75f))) * (1.0f - ((_4213 * _4213) * (_4212 * 0.75f)))) - _4205) * saturate((_4200 * 2.2f) + -0.5f)));
                  // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
                  // Description: Vanilla shades foliage stencil materials (stencil ids 12..18) with an opaque
                  //              diffuse lobe, so leaves lit from behind go black instead of glowing. This adds a
                  //              back-lit transmission term on this direct-light branch: the helper returns the
                  //              light that passes through the leaf, stored in the accumulators declared before
                  //              the branch fan-out, plus a replacement scale for the front-facing diffuse lobe so
                  //              total energy stays bounded. When the helper reports no scale, a wrapped-diffuse
                  //              fallback derived from the raw N.L is used instead. The shader clones this
                  //              direct-lighting maths into several mutually exclusive material branches, so this
                  //              block is repeated in each clone and at most one copy runs per pixel. Gated by
                  //              FOLIAGE_TRANSMISSION; at 0 nothing here executes.
                  if (FOLIAGE_TRANSMISSION > 0.0f && (((uint)(_119 - 12) < 7u))) {
                    FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                        float3(_1068, _1069, _1070),
                        float3(_3699, _3700, _3701),
                        float3(_3543, _3544, _3545),
                        _3713,
                        float3(_3510, _3511, _3512),
                        float3(_3480, _3481, _3482),
                        float3(_3702, _3703, _3704),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4240 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4240 = max(0.0f, (_3713 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: FoliageTransmission]
                  _4243 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
                  _4244 = _4243 * _4243;
                  _4246 = (_4244 * _4244) * _4243;
                  _4249 = _4246 * saturate(_3653 * 50.0f);
                  _4250 = 1.0f - _4246;
                  _4254 = (_4250 * _3652) + _4249;
                  _4255 = (_4250 * _3653) + _4249;
                  _4256 = (_4250 * _3654) + _4249;
                  if (!(_3560 == 29)) {
                    _4258 = saturate(_3714);  // [sem: _3714_sat]
                    _4259 = 1.0f - _3655;
                    _4271 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
                    _4275 = (_3656 / ((_4271 * _4271) * 3.1415927f)) * (0.5f / ((((_3716 * _4259) + _3655) * _3714) + (_3716 * ((_3714 * _4259) + _3655))));
                    _4286 = (max((_4275 * _4254), 0.0f) * _4258);
                    _4287 = (max((_4275 * _4255), 0.0f) * _4258);
                    _4288 = (max((_4275 * _4256), 0.0f) * _4258);
                  } else {
                    _4286 = 0.0f;
                    _4287 = 0.0f;
                    _4288 = 0.0f;
                  }
                  if (_3629) {
                    if (_3560 == 65) {
                      _4332 = _4286;
                      _4333 = _4287;
                      _4334 = _4288;
                      _4339 = max(1e-06f, _exposure2.x);
                      _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                      _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                      _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                      _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                      _4436 = _3719;
                      _4437 = _3718;
                      _4438 = _4332;
                      _4439 = _4333;
                      _4440 = _4334;
                    } else {
                      _4296 = 1.0f - _3661;
                      _4308 = (((_3718 * _3662) - _3718) * _3718) + 1.0f;
                      _4312 = (_3662 / ((_4308 * _4308) * 3.1415927f)) * (0.5f / ((((_3716 * _4296) + _3661) * _3714) + (_3716 * ((_3714 * _4296) + _3661))));
                      _4319 = saturate(_3714) * 0.39990234f;
                      _4327 = ((max((_4312 * _4254), 0.0f) * _4319) + (_4286 * 0.60009766f));
                      _4328 = ((max((_4312 * _4255), 0.0f) * _4319) + (_4287 * 0.60009766f));
                      _4329 = ((max((_4312 * _4256), 0.0f) * _4319) + (_4288 * 0.60009766f));
                      if (_3560 == 65) {
                        _4332 = _4327;
                        _4333 = _4328;
                        _4334 = _4329;
                        _4339 = max(1e-06f, _exposure2.x);
                        _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                        _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                        _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                        _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                        _4436 = _3719;
                        _4437 = _3718;
                        _4438 = _4332;
                        _4439 = _4333;
                        _4440 = _4334;
                      } else {
                        _4362 = _4327;
                        _4363 = _4328;
                        _4364 = _4329;
                        _4365 = _4240;
                        _4366 = _4240;
                        _4367 = _4240;
                        if (_3598) {
                          _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                          _4374 = _1068 - (_4370 * _3593);
                          _4375 = _1069 - (_4370 * _3594);
                          _4376 = _1070 - (_4370 * _3595);
                          _4377 = _3699 - _4374;
                          _4378 = _3700 - _4375;
                          _4379 = _3701 - _4376;
                          _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                          _4382 = _4377 * _4381;
                          _4383 = _4378 * _4381;
                          _4384 = _4379 * _4381;
                          _4385 = -0.0f - _4374;
                          _4386 = -0.0f - _4375;
                          _4387 = -0.0f - _4376;
                          _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                          _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                          _4393 = saturate(_3714);  // [sem: _3714_sat]
                          _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                          _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                          _4433 = _4365;
                          _4434 = _4366;
                          _4435 = _4367;
                          _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                          _4437 = _4391;
                          _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                          _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                          _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                        } else {
                          _4433 = _4365;
                          _4434 = _4366;
                          _4435 = _4367;
                          _4436 = _3719;
                          _4437 = _3718;
                          _4438 = _4362;
                          _4439 = _4363;
                          _4440 = _4364;
                        }
                      }
                    }
                  } else {
                    _4327 = _4286;
                    _4328 = _4287;
                    _4329 = _4288;
                    if (_3560 == 65) {
                      _4332 = _4327;
                      _4333 = _4328;
                      _4334 = _4329;
                      _4339 = max(1e-06f, _exposure2.x);
                      _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                      _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                      _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                      _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                      _4436 = _3719;
                      _4437 = _3718;
                      _4438 = _4332;
                      _4439 = _4333;
                      _4440 = _4334;
                    } else {
                      _4362 = _4327;
                      _4363 = _4328;
                      _4364 = _4329;
                      _4365 = _4240;
                      _4366 = _4240;
                      _4367 = _4240;
                      if (_3598) {
                        _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                        _4374 = _1068 - (_4370 * _3593);
                        _4375 = _1069 - (_4370 * _3594);
                        _4376 = _1070 - (_4370 * _3595);
                        _4377 = _3699 - _4374;
                        _4378 = _3700 - _4375;
                        _4379 = _3701 - _4376;
                        _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                        _4382 = _4377 * _4381;
                        _4383 = _4378 * _4381;
                        _4384 = _4379 * _4381;
                        _4385 = -0.0f - _4374;
                        _4386 = -0.0f - _4375;
                        _4387 = -0.0f - _4376;
                        _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                        _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                        _4393 = saturate(_3714);  // [sem: _3714_sat]
                        _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                        _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                        _4433 = _4365;
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                        _4437 = _4391;
                        _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                        _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                        _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                      } else {
                        _4433 = _4365;
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _3719;
                        _4437 = _3718;
                        _4438 = _4362;
                        _4439 = _4363;
                        _4440 = _4364;
                      }
                    }
                  }
                }
              } else {
                _4433 = _4014;
                _4434 = _4015;
                _4435 = _4016;
                _4436 = _3719;
                _4437 = _3718;
                _4438 = _4011;
                _4439 = _4012;
                _4440 = _4013;
              }
              _4462 = select(_4020, _4191, _4438) * _3507;
              _4463 = select(_4020, _4192, _4439) * _3508;
              _4464 = select(_4020, _4193, _4440) * _3509;
              _4472 = _4436;
              _4473 = _4437;
              _4474 = select(_4020, 0.0f, _4008);
              _4475 = select(_4020, 0.0f, _4009);
              _4476 = select(_4020, 0.0f, _4010);
              _4477 = select(_4020, (_4462 + _4188), _4462);
              _4478 = select(_4020, (_4463 + _4189), _4463);
              _4479 = select(_4020, (_4464 + _4190), _4464);
              _4480 = (select(_4020, _4194, (-0.0f - min(-0.0f, (-0.0f - _4433)))) * _3507);
              _4481 = (select(_4020, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
              _4482 = (select(_4020, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
            } else {
              _4472 = _3719;
              _4473 = _3718;
              _4474 = _4008;
              _4475 = _4009;
              _4476 = _4010;
              _4477 = _4011;
              _4478 = _4012;
              _4479 = _4013;
              _4480 = _4014;
              _4481 = _4015;
              _4482 = _4016;
            }
          }
        } else {
          _4472 = _3719;
          _4473 = _3718;
          _4474 = _4008;
          _4475 = _4009;
          _4476 = _4010;
          _4477 = _4011;
          _4478 = _4012;
          _4479 = _4013;
          _4480 = _4014;
          _4481 = _4015;
          _4482 = _4016;
        }
      } else {
        _4472 = _3719;
        _4473 = _3718;
        _4474 = _3995;
        _4475 = _3996;
        _4476 = _3997;
        _4477 = _4004;
        _4478 = _4005;
        _4479 = _4006;
        _4480 = _3984;
        _4481 = _3986;
        _4482 = _3988;
      }
    } else {
      _4008 = 0.0f;
      _4009 = 0.0f;
      _4010 = 0.0f;
      _4011 = 0.0f;
      _4012 = 0.0f;
      _4013 = 0.0f;
      _4014 = 0.0f;
      _4015 = 0.0f;
      _4016 = 0.0f;
      if (!_3723) {
        _4018 = (_3560 == 33);
        _4019 = (_3560 == 54);
        _4020 = _4018 || _4019;
        if (_4020) {
          _4035 = (saturate(_3713) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3564) + 1.0f);
          _4041 = max(dot(float3(_3510, _3511, _3512), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4042 = sqrt(_3510);
          _4043 = sqrt(_3511);
          _4044 = sqrt(_3512);
          _4045 = _4042 - _4041;
          _4046 = _4043 - _4041;
          _4047 = _4044 - _4041;
          _4054 = saturate(1.0f - (pow(_3716, 4.0f)));  // [sem: expr_sat]
          _4067 = (((_4046 * _3561) + _4041) + ((_4046 * (_3564 - _3561)) * _4054)) * _3562;
          _4070 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
          _4071 = _4070 * _4070;
          _4073 = (_4071 * _4071) * _4070;
          _4076 = _4073 * saturate(_4067 * 50.0f);
          _4077 = 1.0f - _4073;
          _4078 = _4077 * _3562;
          _4082 = (_4078 * (((_4045 * _3561) + _4041) + (_4054 * (_4045 * (_3564 - _3561))))) + _4076;
          _4083 = (_4077 * _4067) + _4076;
          _4084 = (_4078 * (((_4047 * _3561) + _4041) + ((_4047 * (_3564 - _3561)) * _4054))) + _4076;
          _4085 = min(_3718, 0.9999f);
          _4086 = _4085 * _4085;
          _4087 = 1.0f - _4086;
          _4099 = (((exp2(((-0.0f - _4086) / (_4087 * _3656)) * 1.442695f) * 4.0f) / (_4087 * _4087)) + 1.0f) / ((_3656 * 12.566371f) + 3.1415927f);
          _4103 = ((_3716 + _3714) - (_3716 * _3714)) * 4.0f;
          _4107 = (_4082 * _4099) / _4103;
          _4108 = (_4083 * _4099) / _4103;
          _4109 = (_4084 * _4099) / _4103;
          _4110 = 1.0f - _3655;
          _4122 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
          _4126 = (_3656 / ((_4122 * _4122) * 3.1415927f)) * (0.5f / ((((_3716 * _4110) + _3655) * _3713) + (_3716 * ((_3713 * _4110) + _3655))));
          _4142 = saturate(_3714);  // [sem: _3714_sat]
          _4147 = (_3563 * 1.5f) + 2.5f;
          _4148 = _4147 * _4147;
          _4158 = (max(0.0f, (0.3f - _3713)) * 0.25f) * ((exp2(_4148 * -0.48089835f) * 3.0f) + exp2(_4148 * -1.442695f));
          _4183 = (((1.0f - _3564) * 0.4774648f) * saturate(_3563)) * saturate((pow(_3718, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3713))) * 3.0f));
          _4188 = (_4183 * _4042);
          _4189 = (_4183 * _4043);
          _4190 = (_4183 * _4044);
          _4191 = ((((max((_4126 * _4082), 0.0f) - _4107) * _3561) + _4107) * _4142);
          _4192 = ((((max((_4126 * _4083), 0.0f) - _4108) * _3561) + _4108) * _4142);
          _4193 = ((((max((_4126 * _4084), 0.0f) - _4109) * _3561) + _4109) * _4142);
          _4194 = (((_4042 * _3507) * _4158) + _4035);
          _4195 = (((_4043 * _3508) * _4158) + _4035);
          _4196 = (((_4044 * _3509) * _4158) + _4035);
          if (!_4018) {
            if (_4019) {
              _4362 = _4011;
              _4363 = _4012;
              _4364 = _4013;
              _4365 = _4014;
              _4366 = _4015;
              _4367 = _4016;
              if (_3598) {
                _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                _4374 = _1068 - (_4370 * _3593);
                _4375 = _1069 - (_4370 * _3594);
                _4376 = _1070 - (_4370 * _3595);
                _4377 = _3699 - _4374;
                _4378 = _3700 - _4375;
                _4379 = _3701 - _4376;
                _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                _4382 = _4377 * _4381;
                _4383 = _4378 * _4381;
                _4384 = _4379 * _4381;
                _4385 = -0.0f - _4374;
                _4386 = -0.0f - _4375;
                _4387 = -0.0f - _4376;
                _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                _4393 = saturate(_3714);  // [sem: _3714_sat]
                _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                _4433 = _4365;
                _4434 = _4366;
                _4435 = _4367;
                _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                _4437 = _4391;
                _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
              } else {
                _4433 = _4365;
                _4434 = _4366;
                _4435 = _4367;
                _4436 = _3719;
                _4437 = _3718;
                _4438 = _4362;
                _4439 = _4363;
                _4440 = _4364;
              }
            } else {
              _4199 = saturate(_3713);  // [sem: _3713_sat]
              _4200 = 1.0f - _3656;
              _4201 = 1.0f - _3721;
              _4202 = _4201 * _4201;
              _4205 = ((_4202 * _4202) * _4201) + _3721;
              _4206 = 1.0f - _4199;
              _4207 = _4206 * _4206;
              _4212 = 1.0f - _3716;
              _4213 = _4212 * _4212;
              _4240 = (_4199 * 0.31830987f) * ((((_3721 * ((((_4200 * 34.5f) + -59.0f) * _4200) + 24.5f)) * exp2(-0.0f - (max(((_4200 * 73.2f) + -21.2f), 8.9f) * sqrt(_3718)))) + _4205) + ((((1.0f - ((_4207 * _4207) * (_4206 * 0.75f))) * (1.0f - ((_4213 * _4213) * (_4212 * 0.75f)))) - _4205) * saturate((_4200 * 2.2f) + -0.5f)));
              _4243 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
              _4244 = _4243 * _4243;
              _4246 = (_4244 * _4244) * _4243;
              _4249 = _4246 * saturate(_3653 * 50.0f);
              _4250 = 1.0f - _4246;
              _4254 = (_4250 * _3652) + _4249;
              _4255 = (_4250 * _3653) + _4249;
              _4256 = (_4250 * _3654) + _4249;
              if (!(_3560 == 29)) {
                _4258 = saturate(_3714);  // [sem: _3714_sat]
                _4259 = 1.0f - _3655;
                _4271 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
                _4275 = (_3656 / ((_4271 * _4271) * 3.1415927f)) * (0.5f / ((((_3716 * _4259) + _3655) * _3714) + (_3716 * ((_3714 * _4259) + _3655))));
                _4286 = (max((_4275 * _4254), 0.0f) * _4258);
                _4287 = (max((_4275 * _4255), 0.0f) * _4258);
                _4288 = (max((_4275 * _4256), 0.0f) * _4258);
              } else {
                _4286 = 0.0f;
                _4287 = 0.0f;
                _4288 = 0.0f;
              }
              if (_3629) {
                if (_3560 == 65) {
                  _4332 = _4286;
                  _4333 = _4287;
                  _4334 = _4288;
                  _4339 = max(1e-06f, _exposure2.x);
                  _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                  _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                  _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                  _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                  _4436 = _3719;
                  _4437 = _3718;
                  _4438 = _4332;
                  _4439 = _4333;
                  _4440 = _4334;
                } else {
                  _4296 = 1.0f - _3661;
                  _4308 = (((_3718 * _3662) - _3718) * _3718) + 1.0f;
                  _4312 = (_3662 / ((_4308 * _4308) * 3.1415927f)) * (0.5f / ((((_3716 * _4296) + _3661) * _3714) + (_3716 * ((_3714 * _4296) + _3661))));
                  _4319 = saturate(_3714) * 0.39990234f;
                  _4327 = ((max((_4312 * _4254), 0.0f) * _4319) + (_4286 * 0.60009766f));
                  _4328 = ((max((_4312 * _4255), 0.0f) * _4319) + (_4287 * 0.60009766f));
                  _4329 = ((max((_4312 * _4256), 0.0f) * _4319) + (_4288 * 0.60009766f));
                  if (_3560 == 65) {
                    _4332 = _4327;
                    _4333 = _4328;
                    _4334 = _4329;
                    _4339 = max(1e-06f, _exposure2.x);
                    _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                    _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                    _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                    _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                    _4436 = _3719;
                    _4437 = _3718;
                    _4438 = _4332;
                    _4439 = _4333;
                    _4440 = _4334;
                  } else {
                    _4362 = _4327;
                    _4363 = _4328;
                    _4364 = _4329;
                    _4365 = _4240;
                    _4366 = _4240;
                    _4367 = _4240;
                    if (_3598) {
                      _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                      _4374 = _1068 - (_4370 * _3593);
                      _4375 = _1069 - (_4370 * _3594);
                      _4376 = _1070 - (_4370 * _3595);
                      _4377 = _3699 - _4374;
                      _4378 = _3700 - _4375;
                      _4379 = _3701 - _4376;
                      _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                      _4382 = _4377 * _4381;
                      _4383 = _4378 * _4381;
                      _4384 = _4379 * _4381;
                      _4385 = -0.0f - _4374;
                      _4386 = -0.0f - _4375;
                      _4387 = -0.0f - _4376;
                      _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                      _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                      _4393 = saturate(_3714);  // [sem: _3714_sat]
                      _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                      _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                      _4433 = _4365;
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                      _4437 = _4391;
                      _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                      _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                      _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                    } else {
                      _4433 = _4365;
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _3719;
                      _4437 = _3718;
                      _4438 = _4362;
                      _4439 = _4363;
                      _4440 = _4364;
                    }
                  }
                }
              } else {
                _4327 = _4286;
                _4328 = _4287;
                _4329 = _4288;
                if (_3560 == 65) {
                  _4332 = _4327;
                  _4333 = _4328;
                  _4334 = _4329;
                  _4339 = max(1e-06f, _exposure2.x);
                  _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                  _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                  _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                  _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                  _4436 = _3719;
                  _4437 = _3718;
                  _4438 = _4332;
                  _4439 = _4333;
                  _4440 = _4334;
                } else {
                  _4362 = _4327;
                  _4363 = _4328;
                  _4364 = _4329;
                  _4365 = _4240;
                  _4366 = _4240;
                  _4367 = _4240;
                  if (_3598) {
                    _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                    _4374 = _1068 - (_4370 * _3593);
                    _4375 = _1069 - (_4370 * _3594);
                    _4376 = _1070 - (_4370 * _3595);
                    _4377 = _3699 - _4374;
                    _4378 = _3700 - _4375;
                    _4379 = _3701 - _4376;
                    _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                    _4382 = _4377 * _4381;
                    _4383 = _4378 * _4381;
                    _4384 = _4379 * _4381;
                    _4385 = -0.0f - _4374;
                    _4386 = -0.0f - _4375;
                    _4387 = -0.0f - _4376;
                    _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                    _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                    _4393 = saturate(_3714);  // [sem: _3714_sat]
                    _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                    _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                    _4433 = _4365;
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                    _4437 = _4391;
                    _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                    _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                    _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                  } else {
                    _4433 = _4365;
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = _3719;
                    _4437 = _3718;
                    _4438 = _4362;
                    _4439 = _4363;
                    _4440 = _4364;
                  }
                }
              }
            }
          } else {
            _4433 = _4014;
            _4434 = _4015;
            _4435 = _4016;
            _4436 = _3719;
            _4437 = _3718;
            _4438 = _4011;
            _4439 = _4012;
            _4440 = _4013;
          }
          _4462 = select(_4020, _4191, _4438) * _3507;
          _4463 = select(_4020, _4192, _4439) * _3508;
          _4464 = select(_4020, _4193, _4440) * _3509;
          _4472 = _4436;
          _4473 = _4437;
          _4474 = select(_4020, 0.0f, _4008);
          _4475 = select(_4020, 0.0f, _4009);
          _4476 = select(_4020, 0.0f, _4010);
          _4477 = select(_4020, (_4462 + _4188), _4462);
          _4478 = select(_4020, (_4463 + _4189), _4463);
          _4479 = select(_4020, (_4464 + _4190), _4464);
          _4480 = (select(_4020, _4194, (-0.0f - min(-0.0f, (-0.0f - _4433)))) * _3507);
          _4481 = (select(_4020, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
          _4482 = (select(_4020, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
        } else {
          if ((_3713 > 0.0f) || (_3714 > 0.0f)) {
            _4188 = 0.0f;
            _4189 = 0.0f;
            _4190 = 0.0f;
            _4191 = 0.0f;
            _4192 = 0.0f;
            _4193 = 0.0f;
            _4194 = 0.0f;
            _4195 = 0.0f;
            _4196 = 0.0f;
            if (!_4018) {
              if (_4019) {
                _4362 = _4011;
                _4363 = _4012;
                _4364 = _4013;
                _4365 = _4014;
                _4366 = _4015;
                _4367 = _4016;
                if (_3598) {
                  _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                  _4374 = _1068 - (_4370 * _3593);
                  _4375 = _1069 - (_4370 * _3594);
                  _4376 = _1070 - (_4370 * _3595);
                  _4377 = _3699 - _4374;
                  _4378 = _3700 - _4375;
                  _4379 = _3701 - _4376;
                  _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                  _4382 = _4377 * _4381;
                  _4383 = _4378 * _4381;
                  _4384 = _4379 * _4381;
                  _4385 = -0.0f - _4374;
                  _4386 = -0.0f - _4375;
                  _4387 = -0.0f - _4376;
                  _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                  _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                  _4393 = saturate(_3714);  // [sem: _3714_sat]
                  _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                  _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                  _4433 = _4365;
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                  _4437 = _4391;
                  _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                  _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                  _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                } else {
                  _4433 = _4365;
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = _3719;
                  _4437 = _3718;
                  _4438 = _4362;
                  _4439 = _4363;
                  _4440 = _4364;
                }
              } else {
                _4199 = saturate(_3713);  // [sem: _3713_sat]
                _4200 = 1.0f - _3656;
                _4201 = 1.0f - _3721;
                _4202 = _4201 * _4201;
                _4205 = ((_4202 * _4202) * _4201) + _3721;
                _4206 = 1.0f - _4199;
                _4207 = _4206 * _4206;
                _4212 = 1.0f - _3716;
                _4213 = _4212 * _4212;
                _4240 = (_4199 * 0.31830987f) * ((((_3721 * ((((_4200 * 34.5f) + -59.0f) * _4200) + 24.5f)) * exp2(-0.0f - (max(((_4200 * 73.2f) + -21.2f), 8.9f) * sqrt(_3718)))) + _4205) + ((((1.0f - ((_4207 * _4207) * (_4206 * 0.75f))) * (1.0f - ((_4213 * _4213) * (_4212 * 0.75f)))) - _4205) * saturate((_4200 * 2.2f) + -0.5f)));
                _4243 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
                _4244 = _4243 * _4243;
                _4246 = (_4244 * _4244) * _4243;
                _4249 = _4246 * saturate(_3653 * 50.0f);
                _4250 = 1.0f - _4246;
                _4254 = (_4250 * _3652) + _4249;
                _4255 = (_4250 * _3653) + _4249;
                _4256 = (_4250 * _3654) + _4249;
                if (!(_3560 == 29)) {
                  _4258 = saturate(_3714);  // [sem: _3714_sat]
                  _4259 = 1.0f - _3655;
                  _4271 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
                  _4275 = (_3656 / ((_4271 * _4271) * 3.1415927f)) * (0.5f / ((((_3716 * _4259) + _3655) * _3714) + (_3716 * ((_3714 * _4259) + _3655))));
                  _4286 = (max((_4275 * _4254), 0.0f) * _4258);
                  _4287 = (max((_4275 * _4255), 0.0f) * _4258);
                  _4288 = (max((_4275 * _4256), 0.0f) * _4258);
                } else {
                  _4286 = 0.0f;
                  _4287 = 0.0f;
                  _4288 = 0.0f;
                }
                if (_3629) {
                  if (_3560 == 65) {
                    _4332 = _4286;
                    _4333 = _4287;
                    _4334 = _4288;
                    _4339 = max(1e-06f, _exposure2.x);
                    _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                    _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                    _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                    _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                    _4436 = _3719;
                    _4437 = _3718;
                    _4438 = _4332;
                    _4439 = _4333;
                    _4440 = _4334;
                  } else {
                    _4296 = 1.0f - _3661;
                    _4308 = (((_3718 * _3662) - _3718) * _3718) + 1.0f;
                    _4312 = (_3662 / ((_4308 * _4308) * 3.1415927f)) * (0.5f / ((((_3716 * _4296) + _3661) * _3714) + (_3716 * ((_3714 * _4296) + _3661))));
                    _4319 = saturate(_3714) * 0.39990234f;
                    _4327 = ((max((_4312 * _4254), 0.0f) * _4319) + (_4286 * 0.60009766f));
                    _4328 = ((max((_4312 * _4255), 0.0f) * _4319) + (_4287 * 0.60009766f));
                    _4329 = ((max((_4312 * _4256), 0.0f) * _4319) + (_4288 * 0.60009766f));
                    if (_3560 == 65) {
                      _4332 = _4327;
                      _4333 = _4328;
                      _4334 = _4329;
                      _4339 = max(1e-06f, _exposure2.x);
                      _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                      _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                      _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                      _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                      _4436 = _3719;
                      _4437 = _3718;
                      _4438 = _4332;
                      _4439 = _4333;
                      _4440 = _4334;
                    } else {
                      _4362 = _4327;
                      _4363 = _4328;
                      _4364 = _4329;
                      _4365 = _4240;
                      _4366 = _4240;
                      _4367 = _4240;
                      if (_3598) {
                        _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                        _4374 = _1068 - (_4370 * _3593);
                        _4375 = _1069 - (_4370 * _3594);
                        _4376 = _1070 - (_4370 * _3595);
                        _4377 = _3699 - _4374;
                        _4378 = _3700 - _4375;
                        _4379 = _3701 - _4376;
                        _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                        _4382 = _4377 * _4381;
                        _4383 = _4378 * _4381;
                        _4384 = _4379 * _4381;
                        _4385 = -0.0f - _4374;
                        _4386 = -0.0f - _4375;
                        _4387 = -0.0f - _4376;
                        _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                        _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                        _4393 = saturate(_3714);  // [sem: _3714_sat]
                        _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                        _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                        _4433 = _4365;
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                        _4437 = _4391;
                        _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                        _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                        _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                      } else {
                        _4433 = _4365;
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _3719;
                        _4437 = _3718;
                        _4438 = _4362;
                        _4439 = _4363;
                        _4440 = _4364;
                      }
                    }
                  }
                } else {
                  _4327 = _4286;
                  _4328 = _4287;
                  _4329 = _4288;
                  if (_3560 == 65) {
                    _4332 = _4327;
                    _4333 = _4328;
                    _4334 = _4329;
                    _4339 = max(1e-06f, _exposure2.x);
                    _4348 = ((_4199 * 50.265484f) * exp2(log2(saturate(dot(float3(_3593, _3594, _3595), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4339 * _4339) * 1e+06f) + 1.0f);
                    _4433 = ((((_4348 * _3510) - _4240) * _3559) + _4240);
                    _4434 = ((((_4348 * _3511) - _4240) * _3559) + _4240);
                    _4435 = ((((_4348 * _3512) - _4240) * _3559) + _4240);
                    _4436 = _3719;
                    _4437 = _3718;
                    _4438 = _4332;
                    _4439 = _4333;
                    _4440 = _4334;
                  } else {
                    _4362 = _4327;
                    _4363 = _4328;
                    _4364 = _4329;
                    _4365 = _4240;
                    _4366 = _4240;
                    _4367 = _4240;
                    if (_3598) {
                      _4370 = dot(float3(_1068, _1069, _1070), float3(_3593, _3594, _3595)) * 2.0f;
                      _4374 = _1068 - (_4370 * _3593);
                      _4375 = _1069 - (_4370 * _3594);
                      _4376 = _1070 - (_4370 * _3595);
                      _4377 = _3699 - _4374;
                      _4378 = _3700 - _4375;
                      _4379 = _3701 - _4376;
                      _4381 = rsqrt(dot(float3(_4377, _4378, _4379), float3(_4377, _4378, _4379)));  // [sem: invLength]
                      _4382 = _4377 * _4381;
                      _4383 = _4378 * _4381;
                      _4384 = _4379 * _4381;
                      _4385 = -0.0f - _4374;
                      _4386 = -0.0f - _4375;
                      _4387 = -0.0f - _4376;
                      _4389 = saturate(dot(float3(_3543, _3544, _3545), float3(_4385, _4386, _4387)));  // [sem: expr_sat]
                      _4391 = saturate(dot(float3(_3593, _3594, _3595), float3(_4382, _4383, _4384)));  // [sem: expr_sat]
                      _4393 = saturate(_3714);  // [sem: _3714_sat]
                      _4404 = 1.0f - ((_4391 * _4391) * 0.9f);
                      _4407 = (0.03183099f / (_4404 * _4404)) * (0.5f / ((((_4389 * 0.9f) + 0.1f) * _3714) + (_4389 * ((_3714 * 0.9f) + 0.1f))));
                      _4433 = _4365;
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = dot(float3(_4385, _4386, _4387), float3(_4382, _4383, _4384));
                      _4437 = _4391;
                      _4438 = (((float(half(max((_4407 * _3510), 0.0f) * _4393)) - _4362) * 0.875f) + _4362);
                      _4439 = (((float(half(max((_4407 * _3511), 0.0f) * _4393)) - _4363) * 0.875f) + _4363);
                      _4440 = (((float(half(max((_4407 * _3512), 0.0f) * _4393)) - _4364) * 0.875f) + _4364);
                    } else {
                      _4433 = _4365;
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _3719;
                      _4437 = _3718;
                      _4438 = _4362;
                      _4439 = _4363;
                      _4440 = _4364;
                    }
                  }
                }
              }
            } else {
              _4433 = _4014;
              _4434 = _4015;
              _4435 = _4016;
              _4436 = _3719;
              _4437 = _3718;
              _4438 = _4011;
              _4439 = _4012;
              _4440 = _4013;
            }
            _4462 = select(_4020, _4191, _4438) * _3507;
            _4463 = select(_4020, _4192, _4439) * _3508;
            _4464 = select(_4020, _4193, _4440) * _3509;
            _4472 = _4436;
            _4473 = _4437;
            _4474 = select(_4020, 0.0f, _4008);
            _4475 = select(_4020, 0.0f, _4009);
            _4476 = select(_4020, 0.0f, _4010);
            _4477 = select(_4020, (_4462 + _4188), _4462);
            _4478 = select(_4020, (_4463 + _4189), _4463);
            _4479 = select(_4020, (_4464 + _4190), _4464);
            _4480 = (select(_4020, _4194, (-0.0f - min(-0.0f, (-0.0f - _4433)))) * _3507);
            _4481 = (select(_4020, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
            _4482 = (select(_4020, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
          } else {
            _4472 = _3719;
            _4473 = _3718;
            _4474 = _4008;
            _4475 = _4009;
            _4476 = _4010;
            _4477 = _4011;
            _4478 = _4012;
            _4479 = _4013;
            _4480 = _4014;
            _4481 = _4015;
            _4482 = _4016;
          }
        }
      } else {
        _4472 = _3719;
        _4473 = _3718;
        _4474 = _4008;
        _4475 = _4009;
        _4476 = _4010;
        _4477 = _4011;
        _4478 = _4012;
        _4479 = _4013;
        _4480 = _4014;
        _4481 = _4015;
        _4482 = _4016;
      }
    }
    if (_3682) {
      _4486 = max(0.0f, (0.3f - _3713)) * 0.23190688f;
      _4494 = ((_4486 * _3507) + _4480);
      _4495 = ((_4486 * _3508) + _4481);
      _4496 = ((_4486 * _3509) + _4482);
    } else {
      _4494 = _4480;
      _4495 = _4481;
      _4496 = _4482;
    }
    _4498 = 1.0f - (_4472 * 0.85f);
    if (_3629) {
      _4502 = max(4.0f, _3687);
      _4503 = _4502 * _4502;
      _4505 = exp2(_4503 * -225.4211f);
      _4510 = exp2(_4503 * -29.807749f);
      _4518 = exp2(_4503 * -7.7149463f);
      _4524 = exp2(_4503 * -2.5444357f);
      _4526 = _4524 * 0.007f;
      _4531 = exp2(_4503 * -0.72497237f);
      _4546 = saturate(dot(float3(_3699, _3700, _3701), float3((-0.0f - _2695), (-0.0f - _2696), (-0.0f - _2697))) + 0.3f) * 0.31830987f;
      _4839 = _3507;
      _4840 = _3508;
      _4841 = _3509;
      _4842 = _4474;
      _4843 = _4475;
      _4844 = _4476;
      _4845 = ((_4546 * ((((((_4510 * 0.1f) + (_4505 * 0.233f)) + (_4518 * 0.118f)) + (_4524 * 0.113f)) + (_4531 * 0.358f)) + (exp2(_4503 * -0.19469568f) * 0.078f))) + _4494);
      _4846 = ((_4546 * (((((_4510 * 0.336f) + (_4505 * 0.455f)) + (_4518 * 0.198f)) + _4526) + (_4531 * 0.004f))) + _4495);
      _4847 = ((_4546 * (((_4510 * 0.344f) + (_4505 * 0.649f)) + _4526)) + _4496);
      _4848 = _4845 * _3702;
      _4849 = _4846 * _3703;
      _4850 = _4847 * _3704;
      _4852 = (_4477 * _3702) * _4839;
      _4854 = (_4478 * _3703) * _4840;
      _4856 = (_4479 * _3704) * _4841;
      if (_3658) {
        _4858 = _4852;
        _4859 = _4854;
        _4860 = _4856;
        _4861 = _4848;
        _4862 = _4849;
        _4863 = _4850;
        _4864 = _4842;
        _4865 = _4843;
        _4866 = _4844;
        _4867 = _4839;
        _4868 = _4840;
        _4869 = _4841;
        if ((_123 < 1000.0f) && (_3203 == 0.0h)) {
          if (!(abs(_2696) > 0.99f)) {
            _4877 = -0.0f - _2697;
            _4879 = rsqrt(dot(float3(_4877, 0.0f, _2695), float3(_4877, 0.0f, _2695)));  // [sem: invLength]
            _4883 = (_4879 * _4877);
            _4884 = (_4879 * _2695);
          } else {
            _4883 = 1.0f;
            _4884 = 0.0f;
          }
          _4886 = -0.0f - (_2696 * _4884);
          _4889 = (_4884 * _2695) - (_4883 * _2697);
          _4890 = _4883 * _2696;
          _4892 = rsqrt(dot(float3(_4886, _4889, _4890), float3(_4886, _4889, _4890)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _4900 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4883, 0.0f, _4884), float3(_3292, _3293, _3295)), dot(float3((_4892 * _4886), (_4889 * _4892), (_4892 * _4890)), float3(_3292, _3293, _3295))), 0.0f);
          _4904 = _4900.x + -0.5f;
          _4905 = _4900.y + -0.5f;
          _4906 = _4900.z + -0.5f;
          _4908 = rsqrt(dot(float3(_4904, _4905, _4906), float3(_4904, _4905, _4906)));  // [sem: invLength]
          _4912 = (_4904 * _4908) + _3593;
          _4913 = (_4905 * _4908) + _3594;
          _4914 = (_4906 * _4908) + _3595;
          _4916 = rsqrt(dot(float3(_4912, _4913, _4914), float3(_4912, _4913, _4914)));  // [sem: invLength]
          _4917 = _4912 * _4916;
          _4918 = _4913 * _4916;
          _4919 = _4914 * _4916;
          _4931 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _4932 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
          _4935 = saturate(_4931 * _4931);  // [sem: expr_sat]
          _4936 = saturate(_4932 * _4932);  // [sem: expr_sat]
          _4950 = dot(float3((-0.0f - _4917), (-0.0f - _4918), (-0.0f - _4919)), float3(_3699, _3700, _3701));
          _4952 = saturate(dot(float3(_4917, _4918, _4919), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
          _4954 = saturate(1.0f - _4472);  // [sem: expr_sat]
          _4955 = _4954 * _4954;
          _4957 = (_4955 * _4955) * _4954;
          _4973 = 1.0f - ((_4473 * _4473) * 0.9999f);
          _4980 = (max((((3.1830987e-05f / (_4973 * _4973)) * (0.5f / ((((_4952 * 0.9999f) + 0.0001f) * _4950) + (_4952 * ((_4950 * 0.9999f) + 0.0001f))))) * (lerp(_4957, 1.0f, 0.08f))), 0.0f) * saturate(_4950)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4917, _4918, _4919)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _4985 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4936 * _4936) * (3.0f - (_4936 * 2.0f)))) * (1.0f - ((_4935 * _4935) * (3.0f - (_4935 * 2.0f)))));
          _4999 = _4861;
          _5000 = _4862;
          _5001 = _4863;
          _5002 = _4864;
          _5003 = _4865;
          _5004 = _4866;
          _5005 = ((((_4985 * _3702) * _4867) * _4980) + _4858);
          _5006 = ((((_4985 * _3703) * _4868) * _4980) + _4859);
          _5007 = ((((_4985 * _3704) * _4869) * _4980) + _4860);
        } else {
          _4999 = _4861;
          _5000 = _4862;
          _5001 = _4863;
          _5002 = _4864;
          _5003 = _4865;
          _5004 = _4866;
          _5005 = _4858;
          _5006 = _4859;
          _5007 = _4860;
        }
      } else {
        _4999 = _4848;
        _5000 = _4849;
        _5001 = _4850;
        _5002 = _4842;
        _5003 = _4843;
        _5004 = _4844;
        _5005 = _4852;
        _5006 = _4854;
        _5007 = _4856;
      }
    } else {
      if (_3724) {
        _4556 = dot(float3(_3510, _3511, _3512), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _4559 = _4556 + (_3506 - (_4556 * _3506));
        _4561 = saturate(_123 + -7.0f);  // [sem: expr_sat]
        _4577 = (((pow(_3507, 1.2f)) - _3507) * _4561) + _3507;
        _4578 = (((pow(_3508, 1.2f)) - _3508) * _4561) + _3508;
        _4579 = (((pow(_3509, 1.2f)) - _3509) * _4561) + _3509;
        _4586 = saturate(abs(dot(float3(_3699, _3700, _3701), float3(_985, _986, _987))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4595 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4586, _3520, saturate(sqrt(sqrt(_3510)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4598 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4586, _3520, saturate(sqrt(sqrt(_3511)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4601 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4586, _3520, saturate(sqrt(sqrt(_3512)))), 0.0f);
        _4610 = min(0.99f, _4595.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4611 = min(0.99f, _4598.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4612 = min(0.99f, _4601.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4613 = min(0.99f, _4595.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4614 = min(0.99f, _4598.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4615 = min(0.99f, _4601.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4616 = _4610 * _4610;
        _4617 = _4611 * _4611;
        _4618 = _4612 * _4612;
        _4619 = _4613 * _4613;
        _4620 = _4614 * _4614;
        _4621 = _4615 * _4615;
        _4622 = _4619 * _4613;
        _4623 = _4620 * _4614;
        _4624 = _4621 * _4615;
        _4625 = 1.0f - _4616;
        _4626 = 1.0f - _4617;
        _4627 = 1.0f - _4618;
        _4637 = _4625 * _4625;
        _4638 = _4626 * _4626;
        _4639 = _4627 * _4627;
        _4640 = _4637 * _4625;
        _4641 = _4638 * _4626;
        _4642 = _4639 * _4627;
        _4650 = min(max(_3520, 0.18f), 0.6f);
        _4651 = _4650 * _4650;
        _4652 = _4651 * 0.25f;
        _4653 = _4651 * 4.0f;
        _4655 = (_4611 + _4610) + _4612;
        _4656 = _4610 / _4655;
        _4657 = _4611 / _4655;
        _4658 = _4612 / _4655;
        _4659 = dot(float3(_4651, _4652, _4653), float3(_4656, _4657, _4658));
        _4660 = _4659 * _4659;
        _4664 = (asin(min(max(dot(float3(_985, _986, _987), float3(_1068, _1069, _1070)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_985, _986, _987), float3(_3699, _3700, _3701)), -1.0f), 1.0f))) * 0.5f;
        _4665 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4656, _4657, _4658));
        _4675 = _4665 * _4665;
        _4698 = (_4614 + _4613) + _4615;
        _4702 = dot(float3(_4651, _4652, _4653), float3((_4613 / _4698), (_4614 / _4698), (_4615 / _4698)));
        _4706 = sqrt((_4702 * _4702) + (_4660 * 2.0f));
        _4724 = (_4702 * 3.0f) + (_4659 * 2.0f);
        _4731 = (((_4622 + _4613) * ((_4616 * 0.7f) + 1.0f)) * _4706) / ((_4724 * _4622) + _4613);
        _4732 = (((_4623 + _4614) * ((_4617 * 0.7f) + 1.0f)) * _4706) / ((_4724 * _4623) + _4614);
        _4733 = (((_4624 + _4615) * ((_4618 * 0.7f) + 1.0f)) * _4706) / ((_4724 * _4624) + _4615);
        _4737 = _4664 - (((_4675 * (((_4616 * 4.0f) * _4619) + (_4637 * 2.0f))) * (1.0f - ((_4619 * 2.0f) / _4637))) / _4640);
        _4744 = _4664 - (((_4675 * (((_4617 * 4.0f) * _4620) + (_4638 * 2.0f))) * (1.0f - ((_4620 * 2.0f) / _4638))) / _4641);
        _4751 = _4664 - (((_4675 * (((_4618 * 4.0f) * _4621) + (_4639 * 2.0f))) * (1.0f - ((_4621 * 2.0f) / _4639))) / _4642);
        _4761 = ((1.0f - _983) * 2.1f) * ((_4561 * 0.75f) + 0.25f);
        _4782 = (_983 * 0.31830987f) * saturate(_3713);
        _4839 = _4577;
        _4840 = _4578;
        _4841 = _4579;
        _4842 = (((_4559 * _3702) * _4577) * ((((((_4622 * _4616) / _4640) + ((_4613 * _4616) / _4625)) * _4761) * exp2((((_4737 * _4737) * -0.5f) / ((_4731 * _4731) + _4660)) * 1.442695f)) + _4474));
        _4843 = (((_4559 * _3703) * _4578) * ((((((_4623 * _4617) / _4641) + ((_4614 * _4617) / _4626)) * _4761) * exp2((((_4744 * _4744) * -0.5f) / ((_4732 * _4732) + _4660)) * 1.442695f)) + _4475));
        _4844 = (((_4559 * _3704) * _4579) * ((((((_4624 * _4618) / _4642) + ((_4615 * _4618) / _4627)) * _4761) * exp2((((_4751 * _4751) * -0.5f) / ((_4733 * _4733) + _4660)) * 1.442695f)) + _4476));
        _4845 = (_4782 * _4577);
        _4846 = (_4782 * _4578);
        _4847 = (_4782 * _4579);
        _4848 = _4845 * _3702;
        _4849 = _4846 * _3703;
        _4850 = _4847 * _3704;
        _4852 = (_4477 * _3702) * _4839;
        _4854 = (_4478 * _3703) * _4840;
        _4856 = (_4479 * _3704) * _4841;
        if (_3658) {
          _4858 = _4852;
          _4859 = _4854;
          _4860 = _4856;
          _4861 = _4848;
          _4862 = _4849;
          _4863 = _4850;
          _4864 = _4842;
          _4865 = _4843;
          _4866 = _4844;
          _4867 = _4839;
          _4868 = _4840;
          _4869 = _4841;
          if ((_123 < 1000.0f) && (_3203 == 0.0h)) {
            if (!(abs(_2696) > 0.99f)) {
              _4877 = -0.0f - _2697;
              _4879 = rsqrt(dot(float3(_4877, 0.0f, _2695), float3(_4877, 0.0f, _2695)));  // [sem: invLength]
              _4883 = (_4879 * _4877);
              _4884 = (_4879 * _2695);
            } else {
              _4883 = 1.0f;
              _4884 = 0.0f;
            }
            _4886 = -0.0f - (_2696 * _4884);
            _4889 = (_4884 * _2695) - (_4883 * _2697);
            _4890 = _4883 * _2696;
            _4892 = rsqrt(dot(float3(_4886, _4889, _4890), float3(_4886, _4889, _4890)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _4900 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4883, 0.0f, _4884), float3(_3292, _3293, _3295)), dot(float3((_4892 * _4886), (_4889 * _4892), (_4892 * _4890)), float3(_3292, _3293, _3295))), 0.0f);
            _4904 = _4900.x + -0.5f;
            _4905 = _4900.y + -0.5f;
            _4906 = _4900.z + -0.5f;
            _4908 = rsqrt(dot(float3(_4904, _4905, _4906), float3(_4904, _4905, _4906)));  // [sem: invLength]
            _4912 = (_4904 * _4908) + _3593;
            _4913 = (_4905 * _4908) + _3594;
            _4914 = (_4906 * _4908) + _3595;
            _4916 = rsqrt(dot(float3(_4912, _4913, _4914), float3(_4912, _4913, _4914)));  // [sem: invLength]
            _4917 = _4912 * _4916;
            _4918 = _4913 * _4916;
            _4919 = _4914 * _4916;
            _4931 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _4932 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
            _4935 = saturate(_4931 * _4931);  // [sem: expr_sat]
            _4936 = saturate(_4932 * _4932);  // [sem: expr_sat]
            _4950 = dot(float3((-0.0f - _4917), (-0.0f - _4918), (-0.0f - _4919)), float3(_3699, _3700, _3701));
            _4952 = saturate(dot(float3(_4917, _4918, _4919), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
            _4954 = saturate(1.0f - _4472);  // [sem: expr_sat]
            _4955 = _4954 * _4954;
            _4957 = (_4955 * _4955) * _4954;
            _4973 = 1.0f - ((_4473 * _4473) * 0.9999f);
            _4980 = (max((((3.1830987e-05f / (_4973 * _4973)) * (0.5f / ((((_4952 * 0.9999f) + 0.0001f) * _4950) + (_4952 * ((_4950 * 0.9999f) + 0.0001f))))) * (lerp(_4957, 1.0f, 0.08f))), 0.0f) * saturate(_4950)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4917, _4918, _4919)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _4985 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4936 * _4936) * (3.0f - (_4936 * 2.0f)))) * (1.0f - ((_4935 * _4935) * (3.0f - (_4935 * 2.0f)))));
            _4999 = _4861;
            _5000 = _4862;
            _5001 = _4863;
            _5002 = _4864;
            _5003 = _4865;
            _5004 = _4866;
            _5005 = ((((_4985 * _3702) * _4867) * _4980) + _4858);
            _5006 = ((((_4985 * _3703) * _4868) * _4980) + _4859);
            _5007 = ((((_4985 * _3704) * _4869) * _4980) + _4860);
          } else {
            _4999 = _4861;
            _5000 = _4862;
            _5001 = _4863;
            _5002 = _4864;
            _5003 = _4865;
            _5004 = _4866;
            _5005 = _4858;
            _5006 = _4859;
            _5007 = _4860;
          }
        } else {
          _4999 = _4848;
          _5000 = _4849;
          _5001 = _4850;
          _5002 = _4842;
          _5003 = _4843;
          _5004 = _4844;
          _5005 = _4852;
          _5006 = _4854;
          _5007 = _4856;
        }
      } else {
        if (_3681) {
          if (_3560 == 97) {
            _4858 = ((_4477 * _3702) * _3507);
            _4859 = ((_4478 * _3703) * _3508);
            _4860 = ((_4479 * _3704) * _3509);
            _4861 = (_4494 * _3702);
            _4862 = (_4495 * _3703);
            _4863 = (_4496 * _3704);
            _4864 = _4474;
            _4865 = _4475;
            _4866 = _4476;
            _4867 = _3507;
            _4868 = _3508;
            _4869 = _3509;
            if ((_123 < 1000.0f) && (_3203 == 0.0h)) {
              if (!(abs(_2696) > 0.99f)) {
                _4877 = -0.0f - _2697;
                _4879 = rsqrt(dot(float3(_4877, 0.0f, _2695), float3(_4877, 0.0f, _2695)));  // [sem: invLength]
                _4883 = (_4879 * _4877);
                _4884 = (_4879 * _2695);
              } else {
                _4883 = 1.0f;
                _4884 = 0.0f;
              }
              _4886 = -0.0f - (_2696 * _4884);
              _4889 = (_4884 * _2695) - (_4883 * _2697);
              _4890 = _4883 * _2696;
              _4892 = rsqrt(dot(float3(_4886, _4889, _4890), float3(_4886, _4889, _4890)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4900 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4883, 0.0f, _4884), float3(_3292, _3293, _3295)), dot(float3((_4892 * _4886), (_4889 * _4892), (_4892 * _4890)), float3(_3292, _3293, _3295))), 0.0f);
              _4904 = _4900.x + -0.5f;
              _4905 = _4900.y + -0.5f;
              _4906 = _4900.z + -0.5f;
              _4908 = rsqrt(dot(float3(_4904, _4905, _4906), float3(_4904, _4905, _4906)));  // [sem: invLength]
              _4912 = (_4904 * _4908) + _3593;
              _4913 = (_4905 * _4908) + _3594;
              _4914 = (_4906 * _4908) + _3595;
              _4916 = rsqrt(dot(float3(_4912, _4913, _4914), float3(_4912, _4913, _4914)));  // [sem: invLength]
              _4917 = _4912 * _4916;
              _4918 = _4913 * _4916;
              _4919 = _4914 * _4916;
              _4931 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4932 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _4935 = saturate(_4931 * _4931);  // [sem: expr_sat]
              _4936 = saturate(_4932 * _4932);  // [sem: expr_sat]
              _4950 = dot(float3((-0.0f - _4917), (-0.0f - _4918), (-0.0f - _4919)), float3(_3699, _3700, _3701));
              _4952 = saturate(dot(float3(_4917, _4918, _4919), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
              _4954 = saturate(1.0f - _4472);  // [sem: expr_sat]
              _4955 = _4954 * _4954;
              _4957 = (_4955 * _4955) * _4954;
              _4973 = 1.0f - ((_4473 * _4473) * 0.9999f);
              _4980 = (max((((3.1830987e-05f / (_4973 * _4973)) * (0.5f / ((((_4952 * 0.9999f) + 0.0001f) * _4950) + (_4952 * ((_4950 * 0.9999f) + 0.0001f))))) * (lerp(_4957, 1.0f, 0.08f))), 0.0f) * saturate(_4950)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4917, _4918, _4919)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _4985 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4936 * _4936) * (3.0f - (_4936 * 2.0f)))) * (1.0f - ((_4935 * _4935) * (3.0f - (_4935 * 2.0f)))));
              _4999 = _4861;
              _5000 = _4862;
              _5001 = _4863;
              _5002 = _4864;
              _5003 = _4865;
              _5004 = _4866;
              _5005 = ((((_4985 * _3702) * _4867) * _4980) + _4858);
              _5006 = ((((_4985 * _3703) * _4868) * _4980) + _4859);
              _5007 = ((((_4985 * _3704) * _4869) * _4980) + _4860);
            } else {
              _4999 = _4861;
              _5000 = _4862;
              _5001 = _4863;
              _5002 = _4864;
              _5003 = _4865;
              _5004 = _4866;
              _5005 = _4858;
              _5006 = _4859;
              _5007 = _4860;
            }
          } else {
            if ((uint)((int)(_3560) + (int)(-105)) < (uint)2) {
              _4999 = (_4494 * _3702);
              _5000 = (_4495 * _3703);
              _5001 = (_4496 * _3704);
              _5002 = _4474;
              _5003 = _4475;
              _5004 = _4476;
              _5005 = ((_4477 * _3702) * _3507);
              _5006 = ((_4478 * _3703) * _3508);
              _5007 = ((_4479 * _3704) * _3509);
            } else {
              if (!(_3687 >= 999.9f)) {
                _4813 = ((max(0.002f, _3687) * 0.4f) / ((_3559 * 100.0f) + 0.1f));
              } else {
                _4813 = 1000.0f;
              }
              _4814 = _4813 * _4813;
              _4824 = (((_3559 * 0.25f) * (0.022082746f / (_4498 * _4498))) * max(0.0f, (0.3f - _3713))) * ((exp2(_4814 * -0.48089835f) * 3.0f) + exp2(_4814 * -1.442695f));
              _4839 = _3507;
              _4840 = _3508;
              _4841 = _3509;
              _4842 = _4474;
              _4843 = _4475;
              _4844 = _4476;
              _4845 = (_4824 + _4494);
              _4846 = (_4824 + _4495);
              _4847 = (_4824 + _4496);
              _4848 = _4845 * _3702;
              _4849 = _4846 * _3703;
              _4850 = _4847 * _3704;
              _4852 = (_4477 * _3702) * _4839;
              _4854 = (_4478 * _3703) * _4840;
              _4856 = (_4479 * _3704) * _4841;
              if (_3658) {
                _4858 = _4852;
                _4859 = _4854;
                _4860 = _4856;
                _4861 = _4848;
                _4862 = _4849;
                _4863 = _4850;
                _4864 = _4842;
                _4865 = _4843;
                _4866 = _4844;
                _4867 = _4839;
                _4868 = _4840;
                _4869 = _4841;
                if ((_123 < 1000.0f) && (_3203 == 0.0h)) {
                  if (!(abs(_2696) > 0.99f)) {
                    _4877 = -0.0f - _2697;
                    _4879 = rsqrt(dot(float3(_4877, 0.0f, _2695), float3(_4877, 0.0f, _2695)));  // [sem: invLength]
                    _4883 = (_4879 * _4877);
                    _4884 = (_4879 * _2695);
                  } else {
                    _4883 = 1.0f;
                    _4884 = 0.0f;
                  }
                  _4886 = -0.0f - (_2696 * _4884);
                  _4889 = (_4884 * _2695) - (_4883 * _2697);
                  _4890 = _4883 * _2696;
                  _4892 = rsqrt(dot(float3(_4886, _4889, _4890), float3(_4886, _4889, _4890)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4900 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4883, 0.0f, _4884), float3(_3292, _3293, _3295)), dot(float3((_4892 * _4886), (_4889 * _4892), (_4892 * _4890)), float3(_3292, _3293, _3295))), 0.0f);
                  _4904 = _4900.x + -0.5f;
                  _4905 = _4900.y + -0.5f;
                  _4906 = _4900.z + -0.5f;
                  _4908 = rsqrt(dot(float3(_4904, _4905, _4906), float3(_4904, _4905, _4906)));  // [sem: invLength]
                  _4912 = (_4904 * _4908) + _3593;
                  _4913 = (_4905 * _4908) + _3594;
                  _4914 = (_4906 * _4908) + _3595;
                  _4916 = rsqrt(dot(float3(_4912, _4913, _4914), float3(_4912, _4913, _4914)));  // [sem: invLength]
                  _4917 = _4912 * _4916;
                  _4918 = _4913 * _4916;
                  _4919 = _4914 * _4916;
                  _4931 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4932 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4935 = saturate(_4931 * _4931);  // [sem: expr_sat]
                  _4936 = saturate(_4932 * _4932);  // [sem: expr_sat]
                  _4950 = dot(float3((-0.0f - _4917), (-0.0f - _4918), (-0.0f - _4919)), float3(_3699, _3700, _3701));
                  _4952 = saturate(dot(float3(_4917, _4918, _4919), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
                  _4954 = saturate(1.0f - _4472);  // [sem: expr_sat]
                  _4955 = _4954 * _4954;
                  _4957 = (_4955 * _4955) * _4954;
                  _4973 = 1.0f - ((_4473 * _4473) * 0.9999f);
                  _4980 = (max((((3.1830987e-05f / (_4973 * _4973)) * (0.5f / ((((_4952 * 0.9999f) + 0.0001f) * _4950) + (_4952 * ((_4950 * 0.9999f) + 0.0001f))))) * (lerp(_4957, 1.0f, 0.08f))), 0.0f) * saturate(_4950)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4917, _4918, _4919)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _4985 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4936 * _4936) * (3.0f - (_4936 * 2.0f)))) * (1.0f - ((_4935 * _4935) * (3.0f - (_4935 * 2.0f)))));
                  _4999 = _4861;
                  _5000 = _4862;
                  _5001 = _4863;
                  _5002 = _4864;
                  _5003 = _4865;
                  _5004 = _4866;
                  _5005 = ((((_4985 * _3702) * _4867) * _4980) + _4858);
                  _5006 = ((((_4985 * _3703) * _4868) * _4980) + _4859);
                  _5007 = ((((_4985 * _3704) * _4869) * _4980) + _4860);
                } else {
                  _4999 = _4861;
                  _5000 = _4862;
                  _5001 = _4863;
                  _5002 = _4864;
                  _5003 = _4865;
                  _5004 = _4866;
                  _5005 = _4858;
                  _5006 = _4859;
                  _5007 = _4860;
                }
              } else {
                _4999 = _4848;
                _5000 = _4849;
                _5001 = _4850;
                _5002 = _4842;
                _5003 = _4843;
                _5004 = _4844;
                _5005 = _4852;
                _5006 = _4854;
                _5007 = _4856;
              }
            }
          }
        } else {
          _4839 = _3507;
          _4840 = _3508;
          _4841 = _3509;
          _4842 = _4474;
          _4843 = _4475;
          _4844 = _4476;
          _4845 = _4494;
          _4846 = _4495;
          _4847 = _4496;
          _4848 = _4845 * _3702;
          _4849 = _4846 * _3703;
          _4850 = _4847 * _3704;
          _4852 = (_4477 * _3702) * _4839;
          _4854 = (_4478 * _3703) * _4840;
          _4856 = (_4479 * _3704) * _4841;
          if (_3658) {
            _4858 = _4852;
            _4859 = _4854;
            _4860 = _4856;
            _4861 = _4848;
            _4862 = _4849;
            _4863 = _4850;
            _4864 = _4842;
            _4865 = _4843;
            _4866 = _4844;
            _4867 = _4839;
            _4868 = _4840;
            _4869 = _4841;
            if ((_123 < 1000.0f) && (_3203 == 0.0h)) {
              if (!(abs(_2696) > 0.99f)) {
                _4877 = -0.0f - _2697;
                _4879 = rsqrt(dot(float3(_4877, 0.0f, _2695), float3(_4877, 0.0f, _2695)));  // [sem: invLength]
                _4883 = (_4879 * _4877);
                _4884 = (_4879 * _2695);
              } else {
                _4883 = 1.0f;
                _4884 = 0.0f;
              }
              _4886 = -0.0f - (_2696 * _4884);
              _4889 = (_4884 * _2695) - (_4883 * _2697);
              _4890 = _4883 * _2696;
              _4892 = rsqrt(dot(float3(_4886, _4889, _4890), float3(_4886, _4889, _4890)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4900 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4883, 0.0f, _4884), float3(_3292, _3293, _3295)), dot(float3((_4892 * _4886), (_4889 * _4892), (_4892 * _4890)), float3(_3292, _3293, _3295))), 0.0f);
              _4904 = _4900.x + -0.5f;
              _4905 = _4900.y + -0.5f;
              _4906 = _4900.z + -0.5f;
              _4908 = rsqrt(dot(float3(_4904, _4905, _4906), float3(_4904, _4905, _4906)));  // [sem: invLength]
              _4912 = (_4904 * _4908) + _3593;
              _4913 = (_4905 * _4908) + _3594;
              _4914 = (_4906 * _4908) + _3595;
              _4916 = rsqrt(dot(float3(_4912, _4913, _4914), float3(_4912, _4913, _4914)));  // [sem: invLength]
              _4917 = _4912 * _4916;
              _4918 = _4913 * _4916;
              _4919 = _4914 * _4916;
              _4931 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4932 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _4935 = saturate(_4931 * _4931);  // [sem: expr_sat]
              _4936 = saturate(_4932 * _4932);  // [sem: expr_sat]
              _4950 = dot(float3((-0.0f - _4917), (-0.0f - _4918), (-0.0f - _4919)), float3(_3699, _3700, _3701));
              _4952 = saturate(dot(float3(_4917, _4918, _4919), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
              _4954 = saturate(1.0f - _4472);  // [sem: expr_sat]
              _4955 = _4954 * _4954;
              _4957 = (_4955 * _4955) * _4954;
              _4973 = 1.0f - ((_4473 * _4473) * 0.9999f);
              _4980 = (max((((3.1830987e-05f / (_4973 * _4973)) * (0.5f / ((((_4952 * 0.9999f) + 0.0001f) * _4950) + (_4952 * ((_4950 * 0.9999f) + 0.0001f))))) * (lerp(_4957, 1.0f, 0.08f))), 0.0f) * saturate(_4950)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4917, _4918, _4919)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _4985 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4936 * _4936) * (3.0f - (_4936 * 2.0f)))) * (1.0f - ((_4935 * _4935) * (3.0f - (_4935 * 2.0f)))));
              _4999 = _4861;
              _5000 = _4862;
              _5001 = _4863;
              _5002 = _4864;
              _5003 = _4865;
              _5004 = _4866;
              _5005 = ((((_4985 * _3702) * _4867) * _4980) + _4858);
              _5006 = ((((_4985 * _3703) * _4868) * _4980) + _4859);
              _5007 = ((((_4985 * _3704) * _4869) * _4980) + _4860);
            } else {
              _4999 = _4861;
              _5000 = _4862;
              _5001 = _4863;
              _5002 = _4864;
              _5003 = _4865;
              _5004 = _4866;
              _5005 = _4858;
              _5006 = _4859;
              _5007 = _4860;
            }
          } else {
            _4999 = _4848;
            _5000 = _4849;
            _5001 = _4850;
            _5002 = _4842;
            _5003 = _4843;
            _5004 = _4844;
            _5005 = _4852;
            _5006 = _4854;
            _5007 = _4856;
          }
        }
      }
    }
    _5014 = _4999 + _3204;
    _5015 = _5000 + _3205;
    _5016 = _5001 + _3206;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5014 += _rndx_foliageTransR;
    _5015 += _rndx_foliageTransG;
    _5016 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5019 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5019)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5019)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5014)), (half)(half(_5015)), (half)(half(_5016)), 1.0f);
    }
    _5034 = ((uint)(_3560 & 24) > (uint)23);
    if (_3632) {
      _5051 = saturate(exp2((_3627 * _3627) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5051 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1062), 1.0f);  // [sem: expr_sat]
    }
    _5066 = select(_3629, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5051) * select((_187 && _5034), (1.0f - _1062), 1.0f)));
    _5070 = min(60000.0f, (_5066 * (((_2914 * _2651) * _2919) - min(0.0f, (-0.0f - _5005)))));
    _5071 = min(60000.0f, (_5066 * (((_2915 * _2652) * _2919) - min(0.0f, (-0.0f - _5006)))));
    _5072 = min(60000.0f, (_5066 * (((_2916 * _2653) * _2919) - min(0.0f, (-0.0f - _5007)))));
    _5075 = 1.0f - _renderParams.x;
    _5082 = half((_renderParams.x * _3510) + _5075);
    _5083 = half((_renderParams.x * _3511) + _5075);
    _5084 = half((_renderParams.x * _3512) + _5075);
    if (_3629 && (_renderParams2.x == 0.0f)) {
      _5100 = (half)(exp2((half)((half)(log2(_5082)) * 0.5h)));
      _5101 = (half)(exp2((half)((half)(log2(_5083)) * 0.5h)));
      _5102 = (half)(exp2((half)((half)(log2(_5084)) * 0.5h)));
    } else {
      _5100 = _5082;
      _5101 = _5083;
      _5102 = _5084;
    }
    _5107 = select(((_3628 == 54) || ((_3560 & -5) == 33)), 0.0f, _3203);
    _5108 = float(_5100);
    _5109 = float(_5101);
    _5110 = float(_5102);
    if (_3601) {
      _5117 = saturate(((_5109 + _5108) + _5110) * 1.2f);  // [sem: expr_sat]
    } else {
      _5117 = 1.0f;  // [sem: expr_sat]
    }
    _5118 = float(_5107);
    _5124 = (0.7f / min(max(max(max(_5108, _5109), _5110), 0.01f), 0.7f)) * _5117;
    _5131 = ((_5124 * _5108) + -0.04f) * _5118;
    _5132 = ((_5124 * _5109) + -0.04f) * _5118;
    _5133 = ((_5124 * _5110) + -0.04f) * _5118;
    _5134 = _5131 + 0.04f;
    _5135 = _5132 + 0.04f;
    _5136 = _5133 + 0.04f;
    if (_3658 || (_3723 || (_3722 || ((_3560 == 33) || (_3560 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5148 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1076), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _5152 = _5148.x;
      _5153 = _5148.y;
    } else {
      _5152 = _2912;
      _5153 = _2913;
    }
    _5157 = (_5152 * _5134) + _5153;
    _5158 = (_5152 * _5135) + _5153;
    _5159 = (_5152 * _5136) + _5153;
    _5161 = (1.0f - _5152) - _5153;
    _5168 = ((0.96f - _5131) * 0.04761905f) + _5134;
    _5169 = ((0.96f - _5132) * 0.04761905f) + _5135;
    _5170 = ((0.96f - _5133) * 0.04761905f) + _5136;
    _5187 = saturate(1.0f - _3198);  // [sem: expr_sat]
    _5188 = (((_5157 * _5168) / (1.0f - (_5161 * _5168))) * _5161) * _5187;
    _5189 = (((_5158 * _5169) / (1.0f - (_5161 * _5169))) * _5161) * _5187;
    _5190 = (((_5159 * _5170) / (1.0f - (_5161 * _5170))) * _5161) * _5187;
    _5201 = float(1.0h - _5107);
    _5211 = half(((_5108 * _5201) * saturate((1.0f - _5157) - _5188)) + _5188);
    _5212 = half(((_5109 * _5201) * saturate((1.0f - _5158) - _5189)) + _5189);
    _5213 = half(((_5110 * _5201) * saturate((1.0f - _5159) - _5190)) + _5190);
    _5215 = float(_5211);
    _5216 = float(_5212);
    _5217 = float(_5213);
    if (_3560 == 65) {
      _5221 = max(1e-06f, _exposure2.x);
      _5229 = ((pow(_3716, 16.0f)) * 50.265484f) / (((_5221 * _5221) * 1e+06f) + 1.0f);
      _5246 = (((((_5215 * _5014) * _5229) - _5014) * _1026) + _5014);
      _5247 = (((((_5216 * _5015) * _5229) - _5015) * _1026) + _5015);
      _5248 = (((((_5217 * _5016) * _5229) - _5016) * _1026) + _5016);
    } else {
      _5246 = _5014;
      _5247 = _5015;
      _5248 = _5016;
    }
    _5253 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x) * 0.31830987f;
    _5263 = (min(65535.0f, _5002) + _3207) + (((_5253 * _3498) + _5246) * _5215);
    _5264 = (min(65535.0f, _5003) + _3208) + (((_5253 * _3499) + _5247) * _5216);
    _5265 = (min(65535.0f, _5004) + _3209) + (((_5253 * _3500) + _5248) * _5217);
    _5294 = exp2((saturate(_449) * 20.0f) + -8.0f) + -0.00390625f;
    _5295 = _5294 * select((_446 < 0.04045f), (_446 * 0.07739938f), exp2(log2((_446 + 0.055f) * 0.94786733f) * 2.4f));
    _5296 = _5294 * select((_447 < 0.04045f), (_447 * 0.07739938f), exp2(log2((_447 + 0.055f) * 0.94786733f) * 2.4f));
    _5297 = _5294 * select((_448 < 0.04045f), (_448 * 0.07739938f), exp2(log2((_448 + 0.055f) * 0.94786733f) * 2.4f));
    _5310 = ((_5295 * 0.61312f) + (_5296 * 0.33951f)) + (_5297 * 0.04737f);
    _5311 = ((_5295 * 0.0702f) + (_5296 * 0.91636f)) + (_5297 * 0.01345f);
    _5312 = ((_5295 * 0.02062f) + (_5296 * 0.10958f)) + (_5297 * 0.8698f);
    if (_374) {
      _5318 = (_5310 + _5263);
      _5319 = (_5311 + _5264);
      _5320 = (_5312 + _5265);
    } else {
      _5318 = _5263;
      _5319 = _5264;
      _5320 = _5265;
    }
    _5324 = _5318 + (_5070 * _5118);
    _5325 = _5319 + (_5071 * _5118);
    _5326 = _5320 + (_5072 * _5118);
    if (!(((_131 || _133) || _135) || _137)) {
      _5328 = QuadReadLaneAt(_5324, 0);
      _5329 = QuadReadLaneAt(_5325, 0);
      _5330 = QuadReadLaneAt(_5326, 0);
      _5331 = QuadReadLaneAt(_5324, 1);
      _5332 = QuadReadLaneAt(_5325, 1);
      _5333 = QuadReadLaneAt(_5326, 1);
      _5337 = QuadReadLaneAt(_5324, 2);
      _5338 = QuadReadLaneAt(_5325, 2);
      _5339 = QuadReadLaneAt(_5326, 2);
      _5343 = QuadReadLaneAt(_5324, 3);
      _5344 = QuadReadLaneAt(_5325, 3);
      _5345 = QuadReadLaneAt(_5326, 3);
      _5353 = ((((_5331 + _5328) + _5337) + _5343) * 0.25f);
      _5354 = ((((_5332 + _5329) + _5338) + _5344) * 0.25f);
      _5355 = ((((_5333 + _5330) + _5339) + _5345) * 0.25f);
    } else {
      _5353 = _5324;
      _5354 = _5325;
      _5355 = _5326;
    }
    [branch]
    if ((((int)(_103) | (int)(_101)) & 1) == 0) {
      _5360 = dot(float3(_5353, _5354, _5355), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _5353), min(60000.0f, _5354), min(60000.0f, _5355), min(60000.0f, select((_1659 != 0), (-0.0f - _5360), _5360)));
    }
    if (_5034) {
      _5381 = ((_5107 == 0.0h) && (((_5211 < 0.010002136h) && (_5212 < 0.010002136h)) && (_5213 < 0.010002136h)));
    } else {
      _5381 = false;
    }
    if ((_5034 || ((_3560 == 96) || (_3723 || ((_3560 & -4) == 64)))) || ((_123 <= 10.0f) && _3658)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5070)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5071)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5072)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2665)))))));
      _5414 = _5318;
      _5415 = _5319;
      _5416 = _5320;
    } else {
      _5414 = (_5318 + _5070);
      _5415 = (_5319 + _5071);
      _5416 = (_5320 + _5072);
    }
    if (_374 && ((uint)((int)(_3560) + (int)(-52)) > (uint)15)) {
      _5421 = dot(float3(_5310, _5311, _5312), float3(0.212671f, 0.71516f, 0.072169f));
      _5425 = max((max(_5421, 1.0f) / max(_5421, 0.1f)), 0.0f);
      _5436 = ((_5414 - _5310) + (_5425 * _5310));
      _5437 = ((_5415 - _5311) + (_5425 * _5311));
      _5438 = ((_5416 - _5312) + (_5425 * _5312));
    } else {
      _5436 = _5414;
      _5437 = _5415;
      _5438 = _5416;
    }
    _5439 = min(60000.0f, _5436);
    _5440 = min(60000.0f, _5437);
    _5441 = min(60000.0f, _5438);
    if (!_128) {
      [branch]
      if (_5381) {
        _5446 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _5447 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _5448 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _5453 = (_5446 + _5439);
        _5454 = (_5447 + _5440);
        _5455 = (_5448 + _5441);
      } else {
        _5453 = _5439;
        _5454 = _5440;
        _5455 = _5441;
      }
      if (!(_renderParams.y == 0.0f)) {
        _5464 = dot(float3(_5453, _5454, _5455), float3(0.212671f, 0.71516f, 0.072169f));
        _5465 = min((max(0.01f, _exposure3.w) * 4096.0f), _5464);
        _5469 = max(1e-09f, _5464);
        _5474 = ((_5465 * _5453) / _5469);
        _5475 = ((_5465 * _5454) / _5469);
        _5476 = ((_5465 * _5455) / _5469);
      } else {
        _5474 = _5453;
        _5475 = _5454;
        _5476 = _5455;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_119 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_1002.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5474 *= _rndx_ao;
        _5475 *= _rndx_ao;
        _5476 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_5474, _5475, _5476, 1.0f);
    }
  }
}
