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
  float _564;
  float _565;
  float _566;
  half _567;
  float _573;
  float _574;
  float _575;
  float _576;
  half _577;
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
  float _1059;
  half _1060;
  half _1061;
  half _1062;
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
  float _2162;
  float _2181;
  float _2185;
  half _2212;
  half _2215;
  half _2216;
  float _2321;
  float _2322;
  float _2341;
  float _2359;
  float _2462;
  int _2463;
  int _2464;
  float _2465;
  float _2466;
  float _2467;
  float _2468;
  float _2623;
  float _2624;
  float _2625;
  float _2626;
  float _2691;
  float _2704;
  float _2705;
  float _2706;
  float _2760;
  float _2761;
  float _2825;
  float _2826;
  float _2827;
  float _2896;
  float _2897;
  float _2898;
  float _2913;
  float _2914;
  float _2915;
  float _2916;
  float _2917;
  bool _2979;
  bool _2980;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3087;
  float _3090;
  float _3091;
  float _3092;
  float _3093;
  float _3128;
  float _3129;
  float _3130;
  float _3145;
  float _3146;
  float _3147;
  float _3148;
  float _3177;
  float _3178;
  float _3179;
  float _3180;
  float _3181;
  half _3188;
  half _3189;
  half _3190;
  half _3191;
  half _3192;
  float _3193;
  float _3199;
  half _3200;
  half _3201;
  half _3202;
  half _3203;
  half _3204;
  float _3205;
  float _3206;
  float _3207;
  float _3208;
  float _3209;
  float _3210;
  half _3247;
  half _3248;
  half _3249;
  float _3264;
  float _3265;
  float _3266;
  float _3286;
  float _3351;
  float _3449;
  float _3450;
  float _3451;
  bool _3519;
  bool _3540;
  bool _3542;
  bool _3543;
  float _3560;
  int _3561;
  float _3562;
  float _3563;
  float _3564;
  float _3565;
  float _3609;
  float _3646;
  float _3653;
  float _3654;
  float _3655;
  bool _3679;
  bool _3682;
  bool _3683;
  float _3700;
  float _3701;
  float _3702;
  float _3742;
  float _4009;
  float _4010;
  float _4011;
  float _4012;
  float _4013;
  float _4014;
  float _4015;
  float _4016;
  float _4017;
  float _4189;
  float _4190;
  float _4191;
  float _4192;
  float _4193;
  float _4194;
  float _4195;
  float _4196;
  float _4197;
  float _4287;
  float _4288;
  float _4289;
  float _4328;
  float _4329;
  float _4330;
  float _4333;
  float _4334;
  float _4335;
  float _4363;
  float _4364;
  float _4365;
  float _4366;
  float _4367;
  float _4368;
  float _4434;
  float _4435;
  float _4436;
  float _4437;
  float _4438;
  float _4439;
  float _4440;
  float _4441;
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
  float _4483;
  float _4495;
  float _4496;
  float _4497;
  float _4800;
  float _4816;
  float _4817;
  float _4818;
  float _4819;
  float _4820;
  float _4821;
  float _4822;
  float _4823;
  float _4824;
  float _4835;
  float _4836;
  float _4837;
  float _4849;
  float _4850;
  float _4851;
  float _4852;
  float _4853;
  float _4854;
  float _4855;
  float _4856;
  float _4857;
  float _4858;
  float _4859;
  float _4860;
  float _4862;
  float _4863;
  float _4864;
  float _4865;
  float _4866;
  float _4867;
  float _4868;
  float _4869;
  float _4870;
  float _4871;
  float _4872;
  float _4873;
  float _4887;
  float _4888;
  float _5003;
  float _5004;
  float _5005;
  float _5006;
  float _5007;
  float _5008;
  float _5009;
  float _5010;
  float _5011;
  float _5055;
  half _5104;
  half _5105;
  half _5106;
  float _5121;
  float _5156;
  float _5157;
  float _5250;
  float _5251;
  float _5252;
  float _5322;
  float _5323;
  float _5324;
  float _5357;
  float _5358;
  float _5359;
  bool _5385;
  float _5418;
  float _5419;
  float _5420;
  float _5440;
  float _5441;
  float _5442;
  float _5457;
  float _5458;
  float _5459;
  float _5478;
  float _5479;
  float _5480;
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
  float _1025;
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
  float _2098;
  float _2101;
  float _2102;
  float _2103;
  float _2104;
  int _2113;
  bool _2116;
  float _2118;
  float _2122;
  float _2127;
  float _2153;
  float _2164;
  float _2170;
  float _2191;
  float _2195;
  half _2201;
  half _2207;
  float _2217;
  float _2218;
  float _2219;
  float _2232;
  float _2233;
  float _2234;
  float _2235;
  float _2275;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2292;
  float _2294;
  float _2309;
  bool _2311;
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
  float _2588;
  float _2595;
  float _2602;
  float _2627;
  float _2628;
  float _2629;
  float _2642;
  float _2652;
  float _2653;
  float _2654;
  float _2666;
  float _2671;
  bool _2672;
  int _2674;
  bool _2694;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2708;
  float _2709;
  float _2710;
  bool _2712;
  float _2713;
  float _2714;
  float _2715;
  float2 _2730;
  float2 _2736;
  float _2743;
  float _2744;
  float _2746;
  float _2754;
  float _2756;
  float _2763;
  float _2766;
  float _2767;
  float _2769;
  float _2777;
  float _2778;
  float _2779;
  float4 _2784;
  float _2788;
  float _2789;
  float _2790;
  float _2792;
  float _2796;
  float _2797;
  float _2798;
  float _2800;
  float2 _2813;
  float _2820;
  float _2833;
  float2 _2838;
  float2 _2843;
  float _2847;
  float _2849;
  float _2866;
  float _2870;
  float _2871;
  float _2872;
  float _2879;
  float2 _2903;
  float _2920;
  float _2927;
  float _2928;
  float _2929;
  float _2950;
  float4 _2960;
  bool _2990;
  float4 _3012;
  float _3028;
  float _3031;
  float _3044;
  float _3045;
  float _3046;
  float _3051;
  float _3056;
  float _3067;
  float _3085;
  float _3097;
  bool _3098;
  float _3101;
  float _3149;
  float _3150;
  float _3151;
  float _3156;
  float _3159;
  float _3166;
  float _3167;
  half4 _3212;
  uint _3219;
  float _3235;
  float _3236;
  float _3237;
  float _3239;
  bool _3252;
  float _3293;
  float _3294;
  float _3295;
  float _3296;
  float _3302;
  float _3307;
  float _3313;
  float _3321;
  float _3328;
  float2 _3356;
  float _3378;
  float _3396;
  float _3397;
  float _3398;
  float _3414;
  float _3422;
  float _3434;
  float _3437;
  float _3443;
  float _3471;
  float _3473;
  float _3480;
  float _3481;
  float _3482;
  float _3483;
  float _3499;
  float _3500;
  float _3501;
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
  float _3544;
  float _3545;
  float _3546;
  uint16_t _3548;
  float _3570;
  float _3571;
  float _3572;
  float _3573;
  float _3584;
  float _3589;
  float _3590;
  float _3591;
  float _3593;
  float _3594;
  float _3595;
  float _3596;
  bool _3599;
  float _3601;
  bool _3602;
  float _3615;
  float _3625;
  float _3626;
  float _3627;
  float _3628;
  int _3629;
  bool _3630;
  bool _3633;
  float _3647;
  float _3656;
  float _3657;
  bool _3659;
  float _3661;
  float _3662;
  float _3663;
  bool _3665;
  float _3688;
  float _3703;
  float _3704;
  float _3705;
  float _3706;
  float _3707;
  float _3708;
  float _3710;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3715;
  float _3717;
  float _3719;
  float _3720;
  float _3722;
  bool _3723;
  bool _3724;
  bool _3725;
  float _3756;
  float _3760;
  float4 _3765;
  float _3769;
  float _3770;
  float _3771;
  float _3772;
  float _3783;
  float _3784;
  float _3790;
  float _3794;
  float _3795;
  float _3796;
  float _3800;
  float _3801;
  float _3802;
  float _3809;
  float _3813;
  float _3820;
  float _3821;
  float _3822;
  float _3823;
  float _3824;
  float _3825;
  float _3827;
  float _3841;
  float _3842;
  float _3849;
  float _3858;
  float _3863;
  float _3869;
  float _3870;
  float _3874;
  float _3875;
  float _3880;
  float _3881;
  float _3882;
  float _3883;
  float _3895;
  float _3899;
  float _3909;
  float _3910;
  float _3914;
  float _3916;
  float _3917;
  float _3930;
  float _3937;
  float _3938;
  float _3948;
  float _3959;
  float _3964;
  float _3983;
  float _3985;
  float _3987;
  float _3989;
  float _3996;
  float _3997;
  float _3998;
  float _4005;
  float _4006;
  float _4007;
  bool _4019;
  bool _4020;
  bool _4021;
  float _4036;
  float _4042;
  float _4043;
  float _4044;
  float _4045;
  float _4046;
  float _4047;
  float _4048;
  float _4055;
  float _4068;
  float _4071;
  float _4072;
  float _4074;
  float _4077;
  float _4078;
  float _4079;
  float _4083;
  float _4084;
  float _4085;
  float _4086;
  float _4087;
  float _4088;
  float _4100;
  float _4104;
  float _4108;
  float _4109;
  float _4110;
  float _4111;
  float _4123;
  float _4127;
  float _4143;
  float _4148;
  float _4149;
  float _4159;
  float _4184;
  float _4200;
  float _4201;
  float _4202;
  float _4203;
  float _4206;
  float _4207;
  float _4208;
  float _4213;
  float _4214;
  float _4241;
  float _4244;
  float _4245;
  float _4247;
  float _4250;
  float _4251;
  float _4255;
  float _4256;
  float _4257;
  float _4259;
  float _4260;
  float _4272;
  float _4276;
  float _4297;
  float _4309;
  float _4313;
  float _4320;
  float _4340;
  float _4349;
  float _4371;
  float _4375;
  float _4376;
  float _4377;
  float _4378;
  float _4379;
  float _4380;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4387;
  float _4388;
  float _4390;
  float _4392;
  float _4394;
  float _4405;
  float _4408;
  float _4463;
  float _4464;
  float _4465;
  float _4487;
  float _4499;
  float _4503;
  float _4504;
  float _4506;
  float _4511;
  float _4519;
  float _4525;
  float _4527;
  float _4532;
  float _4547;
  float _4557;
  float _4560;
  float _4567;
  float _4568;
  float _4569;
  float _4575;
  float2 _4584;
  float2 _4587;
  float2 _4590;
  float _4599;
  float _4600;
  float _4601;
  float _4602;
  float _4603;
  float _4604;
  float _4605;
  float _4606;
  float _4607;
  float _4608;
  float _4609;
  float _4610;
  float _4611;
  float _4612;
  float _4613;
  float _4614;
  float _4615;
  float _4616;
  float _4626;
  float _4627;
  float _4628;
  float _4629;
  float _4630;
  float _4631;
  float _4639;
  float _4640;
  float _4641;
  float _4642;
  float _4644;
  float _4645;
  float _4646;
  float _4647;
  float _4648;
  float _4649;
  float _4653;
  float _4654;
  float _4664;
  float _4687;
  float _4691;
  float _4695;
  float _4713;
  float _4720;
  float _4721;
  float _4722;
  float _4726;
  float _4733;
  float _4740;
  float _4748;
  float _4769;
  float _4801;
  float _4811;
  float _4838;
  float _4839;
  float _4840;
  float _4842;
  float _4844;
  float _4846;
  float _4881;
  float _4883;
  float _4890;
  float _4893;
  float _4894;
  float _4896;
  float4 _4904;
  float _4908;
  float _4909;
  float _4910;
  float _4912;
  float _4916;
  float _4917;
  float _4918;
  float _4920;
  float _4921;
  float _4922;
  float _4923;
  float _4935;
  float _4936;
  float _4939;
  float _4940;
  float _4954;
  float _4956;
  float _4958;
  float _4959;
  float _4961;
  float _4977;
  float _4984;
  float _4989;
  float _5018;
  float _5019;
  float _5020;
  uint _5023;
  bool _5038;
  float _5070;
  float _5074;
  float _5075;
  float _5076;
  float _5079;
  half _5086;
  half _5087;
  half _5088;
  half _5111;
  float _5112;
  float _5113;
  float _5114;
  float _5122;
  float _5128;
  float _5135;
  float _5136;
  float _5137;
  float _5138;
  float _5139;
  float _5140;
  float2 _5152;
  float _5161;
  float _5162;
  float _5163;
  float _5165;
  float _5172;
  float _5173;
  float _5174;
  float _5191;
  float _5192;
  float _5193;
  float _5194;
  float _5205;
  half _5215;
  half _5216;
  half _5217;
  float _5219;
  float _5220;
  float _5221;
  float _5225;
  float _5233;
  float _5257;
  float _5267;
  float _5268;
  float _5269;
  float _5298;
  float _5299;
  float _5300;
  float _5301;
  float _5314;
  float _5315;
  float _5316;
  float _5328;
  float _5329;
  float _5330;
  float _5332;
  float _5333;
  float _5334;
  float _5335;
  float _5336;
  float _5337;
  float _5341;
  float _5342;
  float _5343;
  float _5347;
  float _5348;
  float _5349;
  float _5364;
  float _5425;
  float _5429;
  float _5443;
  float _5444;
  float _5445;
  float _5450;
  float _5451;
  float _5452;
  float _5468;
  float _5469;
  float _5473;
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
      _564 = ((_446 * 2.0f) + -1.0f);
      _565 = ((_447 * 2.0f) + -1.0f);
      _566 = ((_448 * 2.0f) + -1.0f);
      _567 = 0.0h;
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
        _623 = dot(float3(_574, _575, _576), float3(_591, _592, _593));
        _624 = -0.0f - _423;
        _625 = -0.0f - _424;
        _626 = -0.0f - _425;
        _627 = dot(float3(_574, _575, _576), float3(_624, _625, _626));
        _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
        _637 = _591 - (_623 * _574);
        _638 = _592 - (_623 * _575);
        _639 = _593 - (_623 * _576);
        _643 = _624 - (_627 * _574);
        _644 = _625 - (_627 * _575);
        _645 = _626 - (_627 * _576);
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
        _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_574, _575, _576))));  // [sem: expr_sat]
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
        _984 = _577;
        _985 = _574;
        _986 = _575;
        _987 = _576;
        _988 = _492;
        _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
        _990 = max(0.01f, (lerp(_967, _621, _969)));
        _991 = max(0.01f, (lerp(_968, _622, _969)));
      } else {
        _983 = _563;
        _984 = _567;
        _985 = _564;
        _986 = _565;
        _987 = _566;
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
            _564 = ((_446 * 2.0f) + -1.0f);
            _565 = ((_447 * 2.0f) + -1.0f);
            _566 = ((_448 * 2.0f) + -1.0f);
            _567 = 0.0h;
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
              _623 = dot(float3(_574, _575, _576), float3(_591, _592, _593));
              _624 = -0.0f - _423;
              _625 = -0.0f - _424;
              _626 = -0.0f - _425;
              _627 = dot(float3(_574, _575, _576), float3(_624, _625, _626));
              _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
              _637 = _591 - (_623 * _574);
              _638 = _592 - (_623 * _575);
              _639 = _593 - (_623 * _576);
              _643 = _624 - (_627 * _574);
              _644 = _625 - (_627 * _575);
              _645 = _626 - (_627 * _576);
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
              _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_574, _575, _576))));  // [sem: expr_sat]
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
              _984 = _577;
              _985 = _574;
              _986 = _575;
              _987 = _576;
              _988 = _492;
              _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
              _990 = max(0.01f, (lerp(_967, _621, _969)));
              _991 = max(0.01f, (lerp(_968, _622, _969)));
            } else {
              _983 = _563;
              _984 = _567;
              _985 = _564;
              _986 = _565;
              _987 = _566;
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
              _574 = (_558 * _555);
              _575 = (_558 * _556);
              _576 = (_558 * _544);
              _577 = 0.0h;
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
              _623 = dot(float3(_574, _575, _576), float3(_591, _592, _593));
              _624 = -0.0f - _423;
              _625 = -0.0f - _424;
              _626 = -0.0f - _425;
              _627 = dot(float3(_574, _575, _576), float3(_624, _625, _626));
              _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
              _637 = _591 - (_623 * _574);
              _638 = _592 - (_623 * _575);
              _639 = _593 - (_623 * _576);
              _643 = _624 - (_627 * _574);
              _644 = _625 - (_627 * _575);
              _645 = _626 - (_627 * _576);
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
              _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_574, _575, _576))));  // [sem: expr_sat]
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
              _984 = _577;
              _985 = _574;
              _986 = _575;
              _987 = _576;
              _988 = _492;
              _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
              _990 = max(0.01f, (lerp(_967, _621, _969)));
              _991 = max(0.01f, (lerp(_968, _622, _969)));
            } else {
              _563 = _526;
              _564 = _375;
              _565 = _376;
              _566 = _377;
              _567 = _527;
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
                _623 = dot(float3(_574, _575, _576), float3(_591, _592, _593));
                _624 = -0.0f - _423;
                _625 = -0.0f - _424;
                _626 = -0.0f - _425;
                _627 = dot(float3(_574, _575, _576), float3(_624, _625, _626));
                _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
                _637 = _591 - (_623 * _574);
                _638 = _592 - (_623 * _575);
                _639 = _593 - (_623 * _576);
                _643 = _624 - (_627 * _574);
                _644 = _625 - (_627 * _575);
                _645 = _626 - (_627 * _576);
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
                _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_574, _575, _576))));  // [sem: expr_sat]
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
                _984 = _577;
                _985 = _574;
                _986 = _575;
                _987 = _576;
                _988 = _492;
                _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
                _990 = max(0.01f, (lerp(_967, _621, _969)));
                _991 = max(0.01f, (lerp(_968, _622, _969)));
              } else {
                _983 = _563;
                _984 = _567;
                _985 = _564;
                _986 = _565;
                _987 = _566;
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
          _574 = (_558 * _555);
          _575 = (_558 * _556);
          _576 = (_558 * _544);
          _577 = 0.0h;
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
          _623 = dot(float3(_574, _575, _576), float3(_591, _592, _593));
          _624 = -0.0f - _423;
          _625 = -0.0f - _424;
          _626 = -0.0f - _425;
          _627 = dot(float3(_574, _575, _576), float3(_624, _625, _626));
          _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
          _637 = _591 - (_623 * _574);
          _638 = _592 - (_623 * _575);
          _639 = _593 - (_623 * _576);
          _643 = _624 - (_627 * _574);
          _644 = _625 - (_627 * _575);
          _645 = _626 - (_627 * _576);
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
          _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_574, _575, _576))));  // [sem: expr_sat]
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
          _984 = _577;
          _985 = _574;
          _986 = _575;
          _987 = _576;
          _988 = _492;
          _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
          _990 = max(0.01f, (lerp(_967, _621, _969)));
          _991 = max(0.01f, (lerp(_968, _622, _969)));
        } else {
          _563 = _526;
          _564 = _375;
          _565 = _376;
          _566 = _377;
          _567 = _527;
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
            _623 = dot(float3(_574, _575, _576), float3(_591, _592, _593));
            _624 = -0.0f - _423;
            _625 = -0.0f - _424;
            _626 = -0.0f - _425;
            _627 = dot(float3(_574, _575, _576), float3(_624, _625, _626));
            _633 = cos(abs(asin(_627) - asin(_623)) * 0.5f);
            _637 = _591 - (_623 * _574);
            _638 = _592 - (_623 * _575);
            _639 = _593 - (_623 * _576);
            _643 = _624 - (_627 * _574);
            _644 = _625 - (_627 * _575);
            _645 = _626 - (_627 * _576);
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
            _769 = saturate(abs(dot(float3(_591, _592, _593), float3(_574, _575, _576))));  // [sem: expr_sat]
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
            _984 = _577;
            _985 = _574;
            _986 = _575;
            _987 = _576;
            _988 = _492;
            _989 = max(0.01f, ((_969 * (_620 - _966)) + _966));
            _990 = max(0.01f, (lerp(_967, _621, _969)));
            _991 = max(0.01f, (lerp(_968, _622, _969)));
          } else {
            _983 = _563;
            _984 = _567;
            _985 = _564;
            _986 = _565;
            _987 = _566;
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
    _1025 = select(_1023, float(_984), 0.0f);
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
      _1059 = _1046;
      _1060 = (half)(select(_1052, 1.0f, _306));
      _1061 = (half)(select(_1052, 1.0f, _307));
      _1062 = (half)(select(_1052, 1.0f, _308));
      _1063 = _1035;
    } else {
      _1057 = (half)(select(_1023, 0.0f, _984));
      _1058 = _279;
      _1059 = 0.0f;
      _1060 = _306;
      _1061 = _307;
      _1062 = _308;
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
      float3 _rndx_fcBaseColor = float3(float(_1060), float(_1061), float(_1062));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1060 = half(_rndx_fscColor.x);
      _1061 = half(_rndx_fscColor.y);
      _1062 = half(_rndx_fscColor.z);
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
    _1874 = float(_1060);
    _1875 = float(_1061);
    _1876 = float(_1062);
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
    _2098 = mad((_projToPrevProj[3].z), _114.x, mad((_projToPrevProj[3].y), _381, ((_projToPrevProj[3].x) * _379))) + (_projToPrevProj[3].w);
    _2101 = ((mad((_projToPrevProj[0].z), _114.x, mad((_projToPrevProj[0].y), _381, ((_projToPrevProj[0].x) * _379))) + (_projToPrevProj[0].w)) / _2098) - _379;
    _2102 = ((mad((_projToPrevProj[1].z), _114.x, mad((_projToPrevProj[1].y), _381, ((_projToPrevProj[1].x) * _379))) + (_projToPrevProj[1].w)) / _2098) - _381;
    _2103 = ((mad((_projToPrevProj[0].w), _2052, mad((_projToPrevProj[0].z), _2048, mad((_projToPrevProj[0].y), _2044, ((_projToPrevProj[0].x) * _2040)))) / _2082) - (_2040 / _2052)) - _2101;
    _2104 = ((mad((_projToPrevProj[1].w), _2052, mad((_projToPrevProj[1].z), _2048, mad((_projToPrevProj[1].y), _2044, ((_projToPrevProj[1].x) * _2040)))) / _2082) - (_2044 / _2052)) - _2102;
    _2113 = _1966 & -2;
    _2116 = (_1966 == 29);
    _2118 = select((_2116 || ((_2113 == 24) || (_renderParams.y > 0.0f))), 1.0f, _1904);
    _2122 = float(_1965);
    _2127 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2153 = saturate(saturate(1.0f - (((_2122 * _123) / max(0.001f, _1076)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2127 * 0.075f)) + max(0.02f, _1996)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2122) * 0.75f)));
    if (_1966 == 64) {
      _2162 = ((saturate(_123 * 0.25f) * (_2153 + -0.39990234f)) + 0.39990234f);
    } else {
      _2162 = _2153;
    }
    _2164 = (_2127 * 16.0f) + 16.0f;
    _2170 = select((_2127 > 1.0f), 0.0f, saturate((1.0f / _2164) * (_123 - _2164)));
    if (_1966 == 105) {
      _2181 = 1.0f;
      _2185 = select((_1966 == 65), 0.0f, _2181);
    } else {
      if (!((uint)(_1966 & 24) > (uint)23)) {
        _2181 = select((_1966 == 107), 1.0f, ((_2170 + _2162) - (_2170 * _2162)));
        _2185 = select((_1966 == 65), 0.0f, _2181);
      } else {
        _2185 = 0.0f;
      }
    }
    _2191 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2195 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2185) * _2191)) * saturate(sqrt((_2104 * _2104) + (_2103 * _2103)));
    if ((uint)_1966 > (uint)51) {
      if ((uint)_1966 < (uint)68) {
        if (_1966 == 66) {
          _2212 = (half)(max(0.099975586h, _1058));
          _2215 = _2212;
          _2216 = (half)(max(0.89990234h, _1058));
        } else {
          _2207 = max(0.099975586h, _1058);
          if ((_1966 == 53) || (_2113 == 66)) {
            _2212 = _2207;
            _2215 = _2212;
            _2216 = (half)(max(0.89990234h, _1058));
          } else {
            _2215 = _2207;
            _2216 = _2207;
          }
        }
      } else {
        _2201 = max(0.099975586h, _1058);
        _2215 = _2201;
        _2216 = _2201;
      }
    } else {
      _2207 = max(0.099975586h, _1058);
      if ((_1966 == 53) || (_2113 == 66)) {
        _2212 = _2207;
        _2215 = _2212;
        _2216 = (half)(max(0.89990234h, _1058));
      } else {
        _2215 = _2207;
        _2216 = _2207;
      }
    }
    _2217 = float(_2216);
    _2218 = _2217 * _2217;
    _2219 = _2218 * _2218;
    _2232 = (((_2219 * _1573) - _1573) * _1573) + 1.0f;
    _2233 = (((_2219 * _1597) - _1597) * _1597) + 1.0f;
    _2234 = (((_2219 * _1549) - _1549) * _1549) + 1.0f;
    _2235 = (((_2219 * _1525) - _1525) * _1525) + 1.0f;
    _2275 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1677, _1670, 0))).x) * saturate(_1627)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1175, _1670, 0))).x) * saturate(_1625))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1677, _1176, 0))).x) * saturate(_1629))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1175, _1176, 0))).x) * saturate(_1631));
    _2280 = saturate(select(_2116, 1.0f, saturate((_2219 / (_2232 * _2232)) * _1573)) * _1625);  // [sem: expr_sat]
    _2281 = saturate(select(_2116, 1.0f, saturate((_2219 / (_2233 * _2233)) * _1597)) * _1627);  // [sem: expr_sat]
    _2282 = saturate(select(_2116, 1.0f, saturate((_2219 / (_2234 * _2234)) * _1549)) * _1629);  // [sem: expr_sat]
    _2283 = saturate(select(_2116, 1.0f, saturate((_2219 / (_2235 * _2235)) * _1525)) * _1631);  // [sem: expr_sat]
    _2284 = float(_2215);
    _2292 = exp2(log2(saturate(max(((1.0f - _2284) * 0.75f), (1.0f - _1076)))) * 0.1f);
    _2294 = (_2284 * _2284) + 1.001f;
    _2309 = select(_2116, 1.0f, saturate(((_1720 * _1720) * _1724) * exp2((log2(_2284) * 0.5f) * (((_2195 * 25.0f) * ((_2292 + _2294) / (_2294 - _2292))) + 1.0f))));
    _2311 = ((uint)((int)((uint)((uint)(_1966)) + (uint)(-12))) < (uint)9);
    if (_1911 || _2311) {
      _2321 = ((saturate(_123 * 0.005f) * (_2309 + -1.0f)) + 1.0f);
      _2322 = max(0.25f, _2275);
    } else {
      _2321 = _2309;
      _2322 = _2275;
    }
    _2323 = _1148 - _2101;
    _2324 = _1149 - _2102;
    _2326 = ((uint)((int)((uint)((uint)(_1966)) + (uint)(-52))) < (uint)16);
    if (_2326 || (_1098 && (!(_1911 || _2311)))) {
      _2341 = (31.0f - (saturate(sqrt((_2324 * _2324) + (_2323 * _2323)) * 200.0f) * 24.0f));
    } else {
      _2341 = 63.0f;
    }
    if (_renderParams.z > 0.0f) {
      _2359 = saturate((_2195 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2359 = 0.0f;  // [sem: expr_sat]
    }
    _2360 = max(max(saturate(_1669), min(0.75f, saturate(max(0.0f, (1.0f / (max(select(_2326, 3.0f, 0.0f), ((_2322 * _2321) * _2341)) + 1.0f)))))), _2359);
    _2362 = ((uint)(_1966 & 24) > (uint)23);
    [branch]
    if (_2362) {
      _2373 = (_bufferSizeAndInvSize.x * ((_2101 * 0.5f) + _111)) + -0.5f;
      _2374 = (_bufferSizeAndInvSize.y * (_112 - (_2102 * 0.5f))) + -0.5f;
      _2377 = (int)(floor(_2373));
      _2378 = (int)(floor(_2374));
      _2379 = (float)((int)(_2377));
      _2380 = (float)((int)(_2378));
      [branch]
      if (_2116) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2390 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2379 + 0.5f) * _bufferSizeAndInvSize.z), ((_2380 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2397 = mad(_2390.w, 16777216, mad(_2390.z, 65536, mad(_2390.y, 256, _2390.x)));
        _2426 = saturate(((float)((bool)(((uint)(_2397 & 24) > (uint)23) && ((_2397 & 127) != 24)))) * _2280);  // [sem: expr_sat]
        _2427 = saturate(((float)((bool)(((uint)(_2397 & 6144) > (uint)5888) && ((_2397 & 32512) != 6144)))) * _2281);  // [sem: expr_sat]
        // [sem: expr_sat]
        _2428 = saturate(((float)((bool)(((uint)(_2397 & 1572864) > (uint)1507328) && ((_2397 & 8323072) != 1572864)))) * _2282);
        // [sem: expr_sat]
        _2429 = saturate(((float)((bool)(((uint)(_2397 & 402653184) > (uint)385875968) && ((_2397 & 2130706432) != 402653184)))) * _2283);
        _2462 = max(saturate(min(max(((_1063 / (((_123 * _123) * 0.005f) + 1.0f)) + (_2195 * 500.0f)), 0.03125f), 0.5f) + _2360), saturate(1.0f - dot(float4(_2426, _2427, _2428, _2429), float4(1.0f, 1.0f, 1.0f, 1.0f))));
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
        _2462 = (saturate((sqrt((_2102 * _2102) + (_2101 * _2101)) * 50.0f) + 0.125f) * 0.875f);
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
      _2465 = _2280;
      _2466 = _2281;
      _2467 = _2282;
      _2468 = _2283;
    }
    _2469 = (_2122 > 0.2f);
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
    _2573 = 1.0f / max(((_2191 * 0.000999f) + 1e-06f), dot(float4(_2485, _2505, _2528, _2551), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2575 = -0.0f - (min(0.0f, (-0.0f - ((((_2485 * float(_2472.x)) + (_2505 * float(_2492.x))) + (_2528 * float(_2515.x))) + (_2551 * float(_2538.x))))) * _2573);
    _2577 = -0.0f - (min(0.0f, (-0.0f - ((((_2485 * float(_2472.y)) + (_2505 * float(_2492.y))) + (_2528 * float(_2515.y))) + (_2551 * float(_2538.y))))) * _2573);
    _2579 = -0.0f - (min(0.0f, (-0.0f - ((((_2485 * float(_2472.z)) + (_2505 * float(_2492.z))) + (_2528 * float(_2515.z))) + (_2551 * float(_2538.z))))) * _2573);
    _2580 = _2573 * min(0.0f, (-0.0f - ((((_2485 * abs(float(_2472.w))) + (_2505 * abs(float(_2492.w)))) + (_2528 * abs(float(_2515.w)))) + (_2551 * abs(float(_2538.w))))));
    _2588 = max(_2462, select(_2326, 0.0f, saturate(max(0.0f, saturate(((1.0f - _1904) - _1910) * 2.0f)))));
    if ((_1966 != 53) && ((_2113 != 66) && (_renderParams.y == 0.0f))) {
      _2595 = dot(float3(_2575, _2577, _2579), float3(0.212671f, 0.71516f, 0.072169f));
      _2602 = ((min(_2595, _1727.z) / max(1e-09f, _2595)) * _1732) + saturate(1.0f - _1732);
      // [sem: expr_sat]
      _2623 = saturate(((_1732 * 0.5f) * saturate((((_1996 * 1000.0f) * _2195) * ((float(1.0h / ((half)(8.0h - ((half)(_1058 * 7.0h))))) * _1727.z) - _2595)) / max(1e-06f, _1727.z))) + _2588);
      _2624 = (_2602 * _2575);
      _2625 = (_2602 * _2577);
      _2626 = (_2602 * _2579);
    } else {
      _2623 = _2588;  // [sem: expr_sat]
      _2624 = _2575;
      _2625 = _2577;
      _2626 = _2579;
    }
    _2627 = _2624 * _exposure4.y;
    _2628 = _2625 * _exposure4.y;
    _2629 = _2626 * _exposure4.y;
    _2642 = ((max(0.001f, _1910) + _2580) * _2623) - _2580;
    _2652 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2118 * _352.x) - _2627) * _2623) + _2627))));
    _2653 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2118 * _352.y) - _2628) * _2623) + _2628))));
    _2654 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2118 * _352.z) - _2629) * _2623) + _2629))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_2652)), (half)(half(_2653)), (half)(half(_2654)), (half)(half(select(_2469, (-0.0f - _2642), _2642))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_2322 * 0.984375f) + 0.015625f);
    _2666 = select(_2362, 0.0f, _2642);
    _2671 = float(half(lerp(_2666, 1.0f, _1996)));
    _2672 = (_2113 == 64);
    _2674 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_2672)) & _2674) == 0) {
      _2691 = saturate(exp2((_2671 * _2671) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2691 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _447), 1.0f);  // [sem: expr_sat]
    }
    _2694 = (_cavityParams.x == 0.0f);
    _2695 = select(_2694, 1.0f, _2691);
    _2696 = float(_206);
    _2697 = float(_207);
    _2698 = float(_208);
    if (_2672) {
      _2704 = (_2695 * _1900);
      _2705 = (_2695 * _1901);
      _2706 = (_2695 * _1902);
    } else {
      _2704 = _1900;
      _2705 = _1901;
      _2706 = _1902;
    }
    _2708 = _1874 * 0.875f;
    _2709 = _1875 * 0.875f;
    _2710 = _1876 * 0.875f;
    if (!(_1966 == 37)) {
      _2712 = (_1966 == 55);
      _2713 = select(_2712, _2708, _2704);
      _2714 = select(_2712, _2709, _2705);
      _2715 = select(_2712, _2710, _2706);
      if ((_1966 == 53) || (_2113 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2730 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_985, _986, _987), float3(_423, _424, _425)))))), (1.0f - max(0.75f, (_2671 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2736 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2671)), 0.0f);
        _2743 = ((_2736.x - _2730.x) * _983) + _2730.x;
        _2744 = ((_2736.y - _2730.y) * _983) + _2730.y;
        _2746 = (_2743 * 0.01f) + _2744;
        _2913 = _2743;
        _2914 = _2744;
        _2915 = _2746;
        _2916 = _2746;
        _2917 = _2746;
      } else {
        if ((uint)((int)((uint)((uint)(_1966)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2697) > 0.99f)) {
            _2754 = -0.0f - _2698;
            _2756 = rsqrt(dot(float3(_2754, 0.0f, _2696), float3(_2754, 0.0f, _2696)));  // [sem: invLength]
            _2760 = (_2756 * _2754);
            _2761 = (_2756 * _2696);
          } else {
            _2760 = 1.0f;
            _2761 = 0.0f;
          }
          _2763 = -0.0f - (_2697 * _2761);
          _2766 = (_2761 * _2696) - (_2760 * _2698);
          _2767 = _2760 * _2697;
          _2769 = rsqrt(dot(float3(_2763, _2766, _2767), float3(_2763, _2766, _2767)));  // [sem: invLength]
          _2777 = _viewPos.x + _418;
          _2778 = _viewPos.y + _419;
          _2779 = _viewPos.z + _420;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2784 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2760, 0.0f, _2761), float3(_2777, _2778, _2779)), dot(float3((_2769 * _2763), (_2766 * _2769), (_2769 * _2767)), float3(_2777, _2778, _2779))), 0.0f);
          _2788 = _2784.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2789 = _2784.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2790 = _2784.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2792 = rsqrt(dot(float3(_2788, _2789, _2790), float3(_2788, _2789, _2790)));  // [sem: invLength]
          _2796 = (_2788 * _2792) + _375;
          _2797 = (_2789 * _2792) + _376;
          _2798 = (_2790 * _2792) + _377;
          _2800 = rsqrt(dot(float3(_2796, _2797, _2798), float3(_2796, _2797, _2798)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2813 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2671)), 0.0f);
          _2820 = _2813.y + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3((_2796 * _2800), (_2797 * _2800), (_2798 * _2800))))) * 32.0f) * 2.5f);
          _2913 = _2813.x;
          _2914 = _2813.y;
          _2915 = (_2820 + (_2813.x * _2713));
          _2916 = (_2820 + (_2813.x * _2714));
          _2917 = (_2820 + (_2813.x * _2715));
        } else {
          _2825 = _2713;
          _2826 = _2714;
          _2827 = _2715;
          if (_2672) {
            if (_1966 == 65) {
              _2896 = _2825;
              _2897 = _2826;
              _2898 = _2827;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2903 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2671)), 0.0f);
              _2913 = _2903.x;
              _2914 = _2903.y;
              _2915 = ((_2903.x * _2896) + _2903.y);
              _2916 = ((_2903.x * _2897) + _2903.y);
              _2917 = ((_2903.x * _2898) + _2903.y);
            } else {
              _2833 = min(0.99f, _1076);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2838 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2833, saturate(1.0f - (_2671 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2843 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2833, saturate(1.0f - (_2671 * 0.47998047f))), 0.0f);
              _2847 = (_2843.x + _2838.x) * 0.5f;
              _2849 = (_2843.y + _2838.y) * 0.5f;
              _2913 = _2847;
              _2914 = _2849;
              _2915 = ((_2847 * _2825) + _2849);
              _2916 = ((_2847 * _2826) + _2849);
              _2917 = ((_2847 * _2827) + _2849);
            }
          } else {
            if ((_1966 == 33) || (_1966 == 54)) {
              _2866 = max(dot(float3(_1874, _1875, _1876), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _2870 = sqrt(_1874) - _2866;
              _2871 = sqrt(_1875) - _2866;
              _2872 = sqrt(_1876) - _2866;
              _2879 = saturate(1.0f - (pow(_1076, 4.0f)));  // [sem: expr_sat]
              _2896 = ((((_2870 * _1967) + _2866) + (_2879 * (_2870 * (_1969 - _1967)))) * _1968);
              _2897 = ((((_2871 * _1967) + _2866) + ((_2871 * (_1969 - _1967)) * _2879)) * _1968);
              _2898 = ((((_2872 * _1967) + _2866) + ((_2872 * (_1969 - _1967)) * _2879)) * _1968);
            } else {
              _2896 = _2825;
              _2897 = _2826;
              _2898 = _2827;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _2903 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2671)), 0.0f);
            _2913 = _2903.x;
            _2914 = _2903.y;
            _2915 = ((_2903.x * _2896) + _2903.y);
            _2916 = ((_2903.x * _2897) + _2903.y);
            _2917 = ((_2903.x * _2898) + _2903.y);
          }
        }
      }
    } else {
      _2825 = _2708;
      _2826 = _2709;
      _2827 = _2710;
      if (_2672) {
        if (_1966 == 65) {
          _2896 = _2825;
          _2897 = _2826;
          _2898 = _2827;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2903 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2671)), 0.0f);
          _2913 = _2903.x;
          _2914 = _2903.y;
          _2915 = ((_2903.x * _2896) + _2903.y);
          _2916 = ((_2903.x * _2897) + _2903.y);
          _2917 = ((_2903.x * _2898) + _2903.y);
        } else {
          _2833 = min(0.99f, _1076);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2838 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2833, saturate(1.0f - (_2671 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2843 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2833, saturate(1.0f - (_2671 * 0.47998047f))), 0.0f);
          _2847 = (_2843.x + _2838.x) * 0.5f;
          _2849 = (_2843.y + _2838.y) * 0.5f;
          _2913 = _2847;
          _2914 = _2849;
          _2915 = ((_2847 * _2825) + _2849);
          _2916 = ((_2847 * _2826) + _2849);
          _2917 = ((_2847 * _2827) + _2849);
        }
      } else {
        if ((_1966 == 33) || (_1966 == 54)) {
          _2866 = max(dot(float3(_1874, _1875, _1876), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2870 = sqrt(_1874) - _2866;
          _2871 = sqrt(_1875) - _2866;
          _2872 = sqrt(_1876) - _2866;
          _2879 = saturate(1.0f - (pow(_1076, 4.0f)));  // [sem: expr_sat]
          _2896 = ((((_2870 * _1967) + _2866) + (_2879 * (_2870 * (_1969 - _1967)))) * _1968);
          _2897 = ((((_2871 * _1967) + _2866) + ((_2871 * (_1969 - _1967)) * _2879)) * _1968);
          _2898 = ((((_2872 * _1967) + _2866) + ((_2872 * (_1969 - _1967)) * _2879)) * _1968);
        } else {
          _2896 = _2825;
          _2897 = _2826;
          _2898 = _2827;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2903 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1076), (1.0f - _2671)), 0.0f);
        _2913 = _2903.x;
        _2914 = _2903.y;
        _2915 = ((_2903.x * _2896) + _2903.y);
        _2916 = ((_2903.x * _2897) + _2903.y);
        _2917 = ((_2903.x * _2898) + _2903.y);
      }
    }
    _2920 = select((_2672 || _2362), 1.0f, _2695) * _1797;
    _2927 = _1865 * _1797;
    _2928 = _1866 * _1797;
    _2929 = _1867 * _1797;
    if (_1299 || _1028) {
      _3188 = _1057;
      _3189 = _1058;
      _3190 = _1060;
      _3191 = _1061;
      _3192 = _1062;
      _3193 = _2666;
      if (_1067) {
        _3199 = _3193;
        _3200 = _3190;
        _3201 = _3191;
        _3202 = _3192;
        _3203 = _3189;
        _3204 = _3188;
        _3205 = 0.0f;
        _3206 = 0.0f;
        _3207 = 0.0f;
        _3208 = (_2927 * _989);
        _3209 = (_2928 * _990);
        _3210 = (_2929 * _991);
      } else {
        _3199 = _3193;
        _3200 = _3190;
        _3201 = _3191;
        _3202 = _3192;
        _3203 = _3189;
        _3204 = _3188;
        _3205 = _2927;
        _3206 = _2928;
        _3207 = _2929;
        _3208 = 0.0f;
        _3209 = 0.0f;
        _3210 = 0.0f;
      }
    } else {
      if (!((_988 == 6) || ((_1064 == 106) || (((uint)((int)(_988) + (int)(-27)) < (uint)2) || ((_988 == 105) || (_988 == 26)))))) {
        if (!(_988 == 7)) {
          _2950 = exp2(log2(_2666) * (saturate(_123 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2960 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_2944;
          if ((_988 == 15) || ((_1064 == 12) || ((_988 & -4) == 16))) {
            _2979 = false;
            _2980 = true;
            __branch_chain_2944 = true;
          } else {
            if (!((uint)_988 > (uint)10)) {
              _2979 = true;
              _2980 = false;
              __branch_chain_2944 = true;
            } else {
              if ((uint)_988 < (uint)20) {
                _2979 = false;
                _2980 = false;
                __branch_chain_2944 = true;
              } else {
                if (!(_988 == 97)) {
                  _2979 = (_988 != 107);
                  _2980 = false;
                  __branch_chain_2944 = true;
                } else {
                  _3177 = _1884;
                  _3178 = _1996;
                  _3179 = _1874;
                  _3180 = _1875;
                  _3181 = _1876;
                  __branch_chain_2944 = false;
                }
              }
            }
          }
          if (__branch_chain_2944) {
            if (_2960.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_2960.y < 1.0f) {
                  _2990 = (_988 == 36);
                  if (!_2990) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3012 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _418) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _420) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3018 = _3012.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3019 = _3012.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3020 = _3012.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3021 = _3012.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3018 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3019 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3020 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3021 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3028 = 1.0f - saturate(((_viewPos.y + _419) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3028 <= 0.0f)) {
                    _3031 = saturate(_2950);  // [sem: _2950_sat]
                    _3044 = ((_3019 * 0.33951f) + (_3018 * 0.61312f)) + (_3020 * 0.04737f);
                    _3045 = ((_3019 * 0.91636f) + (_3018 * 0.0702f)) + (_3020 * 0.01345f);
                    _3046 = ((_3019 * 0.10958f) + (_3018 * 0.02062f)) + (_3020 * 0.8698f);
                    _3051 = select(_2980, 1.0f, ((float)((bool)(saturate(dot(float3(_375, _376, _377), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3056 = 1.0f - _2960.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2990) {
                        _3087 = ((((_3056 * 10.0f) * _3021) * _3028) * _3031);
                        _3090 = _3044;
                        _3091 = _3045;
                        _3092 = _3046;
                        _3093 = saturate(_3087);  // [sem: _3087_sat]
                      } else {
                        _3067 = saturate(_3021 + -0.5f);  // [sem: expr_sat]
                        _3090 = _3044;
                        _3091 = _3045;
                        _3092 = _3046;
                        // [sem: _3087_sat]
                        _3093 = ((((_3067 * 2.0f) * max((_3051 * _2960.x), min((_3031 * ((_2960.x * 7.0f) + 3.0f)), (_3067 * 40.0f)))) + (((_3056 * 10.0f) * _3031) * saturate((0.5f - _3021) * 2.0f))) * _3028);
                      }
                    } else {
                      _3085 = ((_3028 * _3021) * _2960.x) * _3051;
                      if (_2990) {
                        _3087 = _3085;
                        _3090 = _3044;
                        _3091 = _3045;
                        _3092 = _3046;
                        _3093 = saturate(_3087);  // [sem: _3087_sat]
                      } else {
                        _3090 = _3044;
                        _3091 = _3045;
                        _3092 = _3046;
                        _3093 = _3085;  // [sem: _3087_sat]
                      }
                    }
                  } else {
                    _3090 = 0.0f;
                    _3091 = 0.0f;
                    _3092 = 0.0f;
                    _3093 = 0.0f;  // [sem: _3087_sat]
                  }
                  _3097 = ((1.0f - _2960.w) * (1.0f - _2960.y)) * _3093;
                  _3098 = (_3097 > 0.0001f);
                  if (_3098) {
                    if (_2980) {
                      _3101 = saturate(_3097);  // [sem: _3097_sat]
                      _3128 = (((sqrt(_3090 * _1874) - _1874) * _3101) + _1874);
                      _3129 = (((sqrt(_3091 * _1875) - _1875) * _3101) + _1875);
                      _3130 = (((sqrt(_3092 * _1876) - _1876) * _3101) + _1876);
                    } else {
                      _3128 = ((_3097 * (_3090 - _1874)) + _1874);
                      _3129 = ((_3097 * (_3091 - _1875)) + _1875);
                      _3130 = ((_3097 * (_3092 - _1876)) + _1876);
                    }
                  } else {
                    _3128 = _1874;
                    _3129 = _1875;
                    _3130 = _1876;
                  }
                  if (_2990 && _3098) {
                    if (_2980) {
                      _3145 = (((sqrt(_1996 * 0.25f) - _1996) * saturate(_3097)) + _1996);
                      _3146 = _3128;
                      _3147 = _3129;
                      _3148 = _3130;
                    } else {
                      _3145 = ((_3097 * (0.25f - _1996)) + _1996);
                      _3146 = _3128;
                      _3147 = _3129;
                      _3148 = _3130;
                    }
                  } else {
                    _3145 = _1996;
                    _3146 = _3128;
                    _3147 = _3129;
                    _3148 = _3130;
                  }
                } else {
                  _3145 = _1996;
                  _3146 = _1874;
                  _3147 = _1875;
                  _3148 = _1876;
                }
                _3149 = saturate(_3146);  // [sem: _3146_sat]
                _3150 = saturate(_3147);  // [sem: _3147_sat]
                _3151 = saturate(_3148);  // [sem: _3148_sat]
                _3156 = (_3145 * (1.0f - _2950)) + _2950;
                _3159 = ((_3145 - _3156) * _2960.y) + _3156;
                _3166 = (((_2950 * _2950) * _2960.z) * ((float)((bool)(_2979)))) * saturate(dot(float3(_375, _376, _377), float3(0.0f, 1.0f, 0.0f)));
                _3167 = _3166 * -0.5f;
                _3177 = (_1884 - (_2950 * _1884));
                _3178 = (_3159 - (_3166 * _3159));
                _3179 = ((_3167 * _3149) + _3149);
                _3180 = ((_3167 * _3150) + _3150);
                _3181 = ((_3167 * _3151) + _3151);
              } else {
                _3177 = _1884;
                _3178 = _1996;
                _3179 = _1874;
                _3180 = _1875;
                _3181 = _1876;
              }
            } else {
              _3177 = _1884;
              _3178 = _1996;
              _3179 = _1874;
              _3180 = _1875;
              _3181 = _1876;
            }
          }
          _3188 = (half)(half(_3177));
          _3189 = (half)(half(_3178));
          _3190 = (half)(half(_3179));
          _3191 = (half)(half(_3180));
          _3192 = (half)(half(_3181));
          _3193 = _2950;
        } else {
          _3188 = _1057;
          _3189 = _1058;
          _3190 = _1060;
          _3191 = _1061;
          _3192 = _1062;
          _3193 = _2666;
        }
        if (_1067) {
          _3199 = _3193;
          _3200 = _3190;
          _3201 = _3191;
          _3202 = _3192;
          _3203 = _3189;
          _3204 = _3188;
          _3205 = 0.0f;
          _3206 = 0.0f;
          _3207 = 0.0f;
          _3208 = (_2927 * _989);
          _3209 = (_2928 * _990);
          _3210 = (_2929 * _991);
        } else {
          _3199 = _3193;
          _3200 = _3190;
          _3201 = _3191;
          _3202 = _3192;
          _3203 = _3189;
          _3204 = _3188;
          _3205 = _2927;
          _3206 = _2928;
          _3207 = _2929;
          _3208 = 0.0f;
          _3209 = 0.0f;
          _3210 = 0.0f;
        }
      } else {
        _3199 = _2666;
        _3200 = _1060;
        _3201 = _1061;
        _3202 = _1062;
        _3203 = _1058;
        _3204 = _1057;
        _3205 = _2927;
        _3206 = _2928;
        _3207 = _2929;
        _3208 = 0.0f;
        _3209 = 0.0f;
        _3210 = 0.0f;
      }
    }
    half4 _3212 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_1028) {
      _3219 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3235 = min(1.0f, ((((float)((uint)((uint)(_3219.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3236 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3219.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3237 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3219.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3239 = rsqrt(dot(float3(_3235, _3236, _3237), float3(_3235, _3236, _3237)));  // [sem: invLength]
      _3247 = (half)(half(_3239 * _3235));
      _3248 = (half)(half(_3239 * _3236));
      _3249 = (half)(half(_3239 * _3237));
    } else {
      _3247 = _320;
      _3248 = _321;
      _3249 = _322;
    }
    _3252 = (_sunDirection.y > 0.0f);
    if ((_3252) || ((!(_3252)) && (_sunDirection.y > _moonDirection.y))) {
      _3264 = _sunDirection.x;
      _3265 = _sunDirection.y;
      _3266 = _sunDirection.z;
    } else {
      _3264 = _moonDirection.x;
      _3265 = _moonDirection.y;
      _3266 = _moonDirection.z;
    }
    if ((_3252) || ((!(_3252)) && (_sunDirection.y > _moonDirection.y))) {
      _3286 = _precomputedAmbient7.y;
    } else {
      _3286 = ((0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)) * _precomputedAmbient7.w);
    }
    _3293 = _viewPos.x + _418;
    _3294 = _viewPos.y + _419;
    _3295 = _3294 + _earthRadius;
    _3296 = _viewPos.z + _420;
    _3302 = sqrt(((_3293 * _3293) + (_3295 * _3295)) + (_3296 * _3296));
    _3307 = dot(float3((_3293 / _3302), (_3295 / _3302), (_3296 / _3302)), float3(_3264, _3265, _3266));
    _3313 = min(max(((_3302 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3321 = max(_3313, 0.0f);
    _3328 = (-0.0f - sqrt((_3321 + (_earthRadius * 2.0f)) * _3321)) / (_3321 + _earthRadius);
    if (_3307 > _3328) {
      _3351 = ((exp2(log2(saturate((_3307 - _3328) / (1.0f - _3328))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3351 = ((exp2(log2(saturate((_3328 - _3307) / (_3328 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3356 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3313 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3351), 0.0f);
    _3378 = ((_3356.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _3396 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _3356.x) + _3378) * -1.442695f);
    _3397 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _3356.x) + _3378) * -1.442695f);
    _3398 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _3356.x) + _3378) * -1.442695f);
    _3414 = sqrt(_1983);
    _3422 = (_cloudAltitude - (max(((_3414 * _3414) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _3434 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3265 > 0.0f))) - (int)((int)(uint)((int)(_3265 < 0.0f)))))) * 0.5f))) + _3422;
    if (_419 < _3422) {
      _3437 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3264, _3265, _3266));
      _3443 = select((abs(_3437) < 1e-08f), 1e+08f, ((_3434 - dot(float3(0.0f, 1.0f, 0.0f), float3(_418, _419, _420))) / _3437));
      _3449 = ((_3443 * _3264) + _418);
      _3450 = _3434;
      _3451 = ((_3443 * _3266) + _420);
    } else {
      _3449 = _418;
      _3450 = _419;
      _3451 = _420;
    }
    _3471 = saturate(abs(_3265) * 4.0f);  // [sem: expr_sat]
    _3473 = (_3471 * _3471) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3449 * 5e-05f) + 0.5f), ((_3450 - _3422) / _cloudThickness), ((_3451 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _3480 = ((1.0f - _3473) * saturate(((_419 - _cloudThickness) - _3422) * 0.1f)) + _3473;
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
      bool _rndx_purkinje_is_moon = !_3252 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3499, _3500, _3501), _sunDirection.y, _rndx_purkinje_is_moon);
      _3499 = _rndx_purkinje_light.x;
      _3500 = _rndx_purkinje_light.y;
      _3501 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3507 = float(_1002.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3508 = float(_3212.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3509 = float(_3212.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3510 = float(_3212.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3511 = float(_3200);
    _3512 = float(_3201);
    _3513 = float(_3202);
    if (!_1914) {
      _3519 = (_187 && ((uint)((int)(_988) + (int)(-105)) < (uint)2));
    } else {
      _3519 = true;
    }
    _3521 = float(max(0.010002136h, _3203));
    _3522 = float(_3204);
    _3525 = (_988 == 107);
    _3528 = _1022 || (((uint)((int)(_988) + (int)(-11)) < (uint)9) || (_3525 || _3519));
    if ((_1064 == 26) || ((_988 == 105) || (_988 == 28))) {
      _3540 = true;
      _3542 = _3540;
      _3543 = _3525;
    } else {
      _3537 = (_988 == 106);
      if (!(_988 == 19)) {
        _3540 = _3537;
        _3542 = _3540;
        _3543 = _3525;
      } else {
        _3542 = _3537;
        _3543 = true;
      }
    }
    _3544 = float(_3247);
    _3545 = float(_3248);
    _3546 = float(_3249);
    _3548 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_988 == 97) {
      _3560 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3548.x)) >> 2)))) * 0.015873017f);
      _3561 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3548.x) & 2)))) >> 1) + (int)(97));
      _3562 = 0.0f;
      _3563 = 0.0f;
      _3564 = 0.0f;
      _3565 = 0.0f;
    } else {
      _3560 = select(_3528, _3522, 0.0f);
      _3561 = _988;
      _3562 = _494;
      _3563 = _495;
      _3564 = _496;
      _3565 = _497;
    }
    _3570 = float(saturate(_207));
    _3571 = _3570 * _3570;
    _3572 = _3571 * _3571;
    _3573 = _3572 * _3572;
    _3584 = ((_3573 * _3573) * select(((_988 == 29) || (_3542 || _3543)), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _106), (_bufferSizeAndInvSize.w * _107)), 0.0f))).y);
    _3589 = _3544 - (_3584 * _3544);
    _3590 = (_3584 * (1.0f - _3545)) + _3545;
    _3591 = _3546 - (_3584 * _3546);
    _3593 = rsqrt(dot(float3(_3589, _3590, _3591), float3(_3589, _3590, _3591)));  // [sem: invLength]
    _3594 = _3589 * _3593;
    _3595 = _3590 * _3593;
    _3596 = _3591 * _3593;
    _3599 = (_3561 == 37) || (_3561 == 55);
    _3601 = select((_3528 || _3599), 0.0f, _3522);
    _3602 = (_3561 == 52);
    if (_3602) {
      _3609 = saturate(((_3512 + _3511) + _3513) * 1.2f);  // [sem: expr_sat]
    } else {
      _3609 = 1.0f;  // [sem: expr_sat]
    }
    _3615 = (0.7f / min(max(max(max(_3511, _3512), _3513), 0.01f), 0.7f)) * _3609;
    _3625 = (((_3615 * _3511) + -0.04f) * _3601) + 0.04f;
    _3626 = (((_3615 * _3512) + -0.04f) * _3601) + 0.04f;
    _3627 = (((_3615 * _3513) + -0.04f) * _3601) + 0.04f;
    _3628 = float(_3203);
    _3629 = _3561 & -2;
    _3630 = (_3629 == 64);
    _3633 = ((((int)(uint)(_3630)) & _2674) == 0);
    if (_3633) {
      _3646 = saturate(exp2((_3628 * _3628) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3646 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _447), 1.0f);  // [sem: expr_sat]
    }
    _3647 = select(_2694, 1.0f, _3646);
    if (_3630) {
      _3653 = (_3647 * _3625);
      _3654 = (_3647 * _3626);
      _3655 = (_3647 * _3627);
    } else {
      _3653 = _3625;
      _3654 = _3626;
      _3655 = _3627;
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
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3594, _3595, _3596), _3521, SPECULAR_AA);
    }
    _3656 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3657 = _3656 * _3656;
    _3659 = ((uint)((int)(_3561) + (int)(-97)) < (uint)2);
    _3661 = select(_3659, 0.5f, (_3521 * 0.60009766f));
    _3662 = _3661 * _3661;
    _3663 = _3662 * _3662;
    _3665 = (_3561 == 98);
    if (!(_3665 || (_3629 == 96))) {
      if ((uint)((int)(_3561) + (int)(-105)) < (uint)2) {
        _3679 = _187;
        _3682 = _3679;
        _3683 = (_3561 == 7);
      } else {
        if ((uint)_3561 > (uint)11) {
          if (!(((uint)_3561 < (uint)21) || (_3561 == 107))) {
            _3679 = false;
            _3682 = _3679;
            _3683 = (_3561 == 7);
          } else {
            _3682 = false;
            _3683 = true;
          }
        } else {
          if (!(_3561 == 6)) {
            _3679 = false;
            _3682 = _3679;
            _3683 = (_3561 == 7);
          } else {
            _3682 = false;
            _3683 = true;
          }
        }
      }
    } else {
      _3679 = true;
      _3682 = _3679;
      _3683 = (_3561 == 7);
    }
    _3688 = exp2(log2(float(_3212.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3252) || ((!(_3252)) && (_sunDirection.y > _moonDirection.y))) {
      _3700 = _sunDirection.x;
      _3701 = _sunDirection.y;
      _3702 = _sunDirection.z;
    } else {
      _3700 = _moonDirection.x;
      _3701 = _moonDirection.y;
      _3702 = _moonDirection.z;
    }
    _3703 = _3499 * _lightingParams.x;
    _3704 = _3500 * _lightingParams.x;
    _3705 = _3501 * _lightingParams.x;
    _3706 = _3700 - _423;
    _3707 = _3701 - _424;
    _3708 = _3702 - _425;
    _3710 = rsqrt(dot(float3(_3706, _3707, _3708), float3(_3706, _3707, _3708)));  // [sem: invLength]
    _3711 = _3710 * _3706;
    _3712 = _3710 * _3707;
    _3713 = _3710 * _3708;
    _3714 = dot(float3(_3544, _3545, _3546), float3(_3700, _3701, _3702));
    _3715 = dot(float3(_3594, _3595, _3596), float3(_3700, _3701, _3702));
    _3717 = saturate(dot(float3(_3544, _3545, _3546), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
    _3719 = saturate(dot(float3(_3594, _3595, _3596), float3(_3711, _3712, _3713)));  // [sem: expr_sat]
    _3720 = dot(float3(_1068, _1069, _1070), float3(_3711, _3712, _3713));
    _3722 = saturate(dot(float3(_3700, _3701, _3702), float3(_3711, _3712, _3713)));  // [sem: expr_sat]
    _3723 = (_3629 == 66);
    _3724 = (_3561 == 53);
    _3725 = _3724 || _3723;
    if (_3725) {
      if (_3724) {
        _3742 = (((asfloat(_globalLightParams.z) * _3521) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
      } else {
        _3742 = _bevelParams.y;
      }
      _3756 = _1986 + 1.0f;
      _3760 = (_983 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3765 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_418, _419, _420), float3(((_987 * _2697) - (_986 * _2698)), ((_985 * _2698) - (_987 * _2696)), ((_986 * _2696) - (_985 * _2697)))) * 2.0f) / _3756) * _3760), (((dot(float3(_418, _419, _420), float3(_985, _986, _987)) * 0.5f) / _3756) * _3760)), 0.0f);
      _3769 = _983 * 0.5f;
      _3770 = _3765.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3771 = _3765.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3772 = _3765.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3783 = dot(float3(_985, _986, _987), float3(_3700, _3701, _3702));
      _3784 = dot(float3(_985, _986, _987), float3(_1068, _1069, _1070));
      _3790 = cos(abs(asin(_3784) - asin(_3783)) * 0.5f);
      _3794 = _3700 - (_3783 * _985);
      _3795 = _3701 - (_3783 * _986);
      _3796 = _3702 - (_3783 * _987);
      _3800 = _1068 - (_3784 * _985);
      _3801 = _1069 - (_3784 * _986);
      _3802 = _1070 - (_3784 * _987);
      // [sem: invLength]
      _3809 = rsqrt((dot(float3(_3800, _3801, _3802), float3(_3800, _3801, _3802)) * dot(float3(_3794, _3795, _3796), float3(_3794, _3795, _3796))) + 0.0001f) * dot(float3(_3794, _3795, _3796), float3(_3800, _3801, _3802));
      _3813 = sqrt(saturate((_3809 * 0.5f) + 0.5f));
      _3820 = min(max(max(0.05f, _3521), 0.09803922f), 1.0f);
      _3821 = _3820 * _3820;
      _3822 = _3821 * 0.5f;
      _3823 = _3821 * 2.0f;
      _3824 = _3784 + _3783;
      _3825 = _3824 + (_3742 * 2.0f);
      _3827 = (_3813 * 1.4142135f) * _3821;
      _3841 = 1.0f - sqrt(saturate((dot(float3(_1068, _1069, _1070), float3(_3700, _3701, _3702)) * 0.5f) + 0.5f));
      _3842 = _3841 * _3841;
      _3849 = _3824 - _3742;
      _3858 = 1.0f / ((1.19f / _3790) + (_3790 * 0.36f));
      _3863 = ((_3858 * (0.6f - (_3809 * 0.8f))) + 1.0f) * _3813;
      _3869 = 1.0f - (sqrt(saturate(1.0f - (_3863 * _3863))) * _3790);
      _3870 = _3869 * _3869;
      _3874 = 0.9534794f - ((_3870 * _3870) * (_3869 * 0.9534794f));
      _3875 = _3858 * _3863;
      _3880 = (sqrt(1.0f - (_3875 * _3875)) * 0.5f) / _3790;
      _3881 = log2(_3511);
      _3882 = log2(_3512);
      _3883 = log2(_3513);
      _3895 = ((_3874 * _3874) * (exp2((((_3849 * _3849) * -0.5f) / (_3822 * _3822)) * 1.442695f) / (_3821 * 1.2533141f))) * exp2(-5.741926f - (_3809 * 5.265837f));
      _3899 = _3824 - (_3742 * 4.0f);
      _3909 = 1.0f - (_3790 * 0.5f);
      _3910 = _3909 * _3909;
      _3914 = (_3910 * _3910) * (0.9534794f - (_3790 * 0.4767397f));
      _3916 = 0.9534794f - _3914;
      _3917 = 0.8f / _3790;
      _3930 = (((_3916 * _3916) * (_3914 + 0.046520565f)) * (exp2((((_3899 * _3899) * -0.5f) / (_3823 * _3823)) * 1.442695f) / (_3821 * 5.0132565f))) * exp2((_3809 * 24.525816f) + -24.208424f);
      _3937 = saturate(_3715);  // [sem: _3715_sat]
      _3938 = (((_3813 * 0.25f) * (exp2((((_3825 * _3825) * -0.5f) / (_3827 * _3827)) * 1.442695f) / (_3827 * 2.5066283f))) * (((_3842 * _3842) * (_3841 * 0.9534794f)) + 0.046520565f)) * _3937;
      _3948 = -0.0f - _3937;
      _3959 = saturate((_3715 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _3964 = max(0.001f, dot(float3(_3511, _3512, _3513), float3(0.3f, 0.59f, 0.11f)));
      _3983 = ((((1.0f - abs(_3715)) - _3959) * 0.33f) + _3959) * 0.07957747f;
      _3985 = (exp2(log2(_3511 / _3964) * (1.0f - _3508)) * _3983) * sqrt(_3511);
      _3987 = (exp2(log2(_3512 / _3964) * (1.0f - _3509)) * _3983) * sqrt(_3512);
      _3989 = (exp2(log2(_3513 / _3964) * (1.0f - _3510)) * _3983) * sqrt(_3513);
      _3996 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3930 * exp2(_3917 * _3881)) + (_3895 * exp2(_3881 * _3880))) * _3948)))));
      _3997 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3930 * exp2(_3917 * _3882)) + (_3895 * exp2(_3882 * _3880))) * _3948)))));
      _3998 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3930 * exp2(_3917 * _3883)) + (_3895 * exp2(_3883 * _3880))) * _3948)))));
      _4005 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_3770, 1.0f, _3769)) * _3938))) * _3508));
      _4006 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_3771, 1.0f, _3769)) * _3938))) * _3509));
      _4007 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_3772, 1.0f, _3769)) * _3938))) * _3510));
      if (!_3723) {
        _4009 = _3996;
        _4010 = _3997;
        _4011 = _3998;
        _4012 = _4005;
        _4013 = _4006;
        _4014 = _4007;
        _4015 = _3985;
        _4016 = _3987;
        _4017 = _3989;
        if (!_3724) {
          _4019 = (_3561 == 33);
          _4020 = (_3561 == 54);
          _4021 = _4019 || _4020;
          if (_4021) {
            _4036 = (saturate(_3714) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3565) + 1.0f);
            _4042 = max(dot(float3(_3511, _3512, _3513), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4043 = sqrt(_3511);
            _4044 = sqrt(_3512);
            _4045 = sqrt(_3513);
            _4046 = _4043 - _4042;
            _4047 = _4044 - _4042;
            _4048 = _4045 - _4042;
            _4055 = saturate(1.0f - (pow(_3717, 4.0f)));  // [sem: expr_sat]
            _4068 = (((_4047 * _3562) + _4042) + ((_4047 * (_3565 - _3562)) * _4055)) * _3563;
            _4071 = saturate(1.0f - saturate(_3720));  // [sem: expr_sat]
            _4072 = _4071 * _4071;
            _4074 = (_4072 * _4072) * _4071;
            _4077 = _4074 * saturate(_4068 * 50.0f);
            _4078 = 1.0f - _4074;
            _4079 = _4078 * _3563;
            _4083 = (_4079 * (((_4046 * _3562) + _4042) + (_4055 * (_4046 * (_3565 - _3562))))) + _4077;
            _4084 = (_4078 * _4068) + _4077;
            _4085 = (_4079 * (((_4048 * _3562) + _4042) + ((_4048 * (_3565 - _3562)) * _4055))) + _4077;
            _4086 = min(_3719, 0.9999f);
            _4087 = _4086 * _4086;
            _4088 = 1.0f - _4087;
            _4100 = (((exp2(((-0.0f - _4087) / (_4088 * _3657)) * 1.442695f) * 4.0f) / (_4088 * _4088)) + 1.0f) / ((_3657 * 12.566371f) + 3.1415927f);
            _4104 = ((_3717 + _3715) - (_3717 * _3715)) * 4.0f;
            _4108 = (_4083 * _4100) / _4104;
            _4109 = (_4084 * _4100) / _4104;
            _4110 = (_4085 * _4100) / _4104;
            _4111 = 1.0f - _3656;
            _4123 = (((_3719 * _3657) - _3719) * _3719) + 1.0f;
            _4127 = (_3657 / ((_4123 * _4123) * 3.1415927f)) * (0.5f / ((((_3717 * _4111) + _3656) * _3714) + (_3717 * ((_3714 * _4111) + _3656))));
            _4143 = saturate(_3715);  // [sem: _3715_sat]
            _4148 = (_3564 * 1.5f) + 2.5f;
            _4149 = _4148 * _4148;
            _4159 = (max(0.0f, (0.3f - _3714)) * 0.25f) * ((exp2(_4149 * -0.48089835f) * 3.0f) + exp2(_4149 * -1.442695f));
            _4184 = (((1.0f - _3565) * 0.4774648f) * saturate(_3564)) * saturate((pow(_3719, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3714))) * 3.0f));
            _4189 = (_4184 * _4043);
            _4190 = (_4184 * _4044);
            _4191 = (_4184 * _4045);
            _4192 = ((((max((_4127 * _4083), 0.0f) - _4108) * _3562) + _4108) * _4143);
            _4193 = ((((max((_4127 * _4084), 0.0f) - _4109) * _3562) + _4109) * _4143);
            _4194 = ((((max((_4127 * _4085), 0.0f) - _4110) * _3562) + _4110) * _4143);
            _4195 = (((_4043 * _3508) * _4159) + _4036);
            _4196 = (((_4044 * _3509) * _4159) + _4036);
            _4197 = (((_4045 * _3510) * _4159) + _4036);
            if (!_4019) {
              if (_4020) {
                _4363 = _4012;
                _4364 = _4013;
                _4365 = _4014;
                _4366 = _4015;
                _4367 = _4016;
                _4368 = _4017;
                if (_3599) {
                  _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                  _4375 = _1068 - (_4371 * _3594);
                  _4376 = _1069 - (_4371 * _3595);
                  _4377 = _1070 - (_4371 * _3596);
                  _4378 = _3700 - _4375;
                  _4379 = _3701 - _4376;
                  _4380 = _3702 - _4377;
                  _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                  _4383 = _4378 * _4382;
                  _4384 = _4379 * _4382;
                  _4385 = _4380 * _4382;
                  _4386 = -0.0f - _4375;
                  _4387 = -0.0f - _4376;
                  _4388 = -0.0f - _4377;
                  _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                  _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                  _4394 = saturate(_3715);  // [sem: _3715_sat]
                  _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                  _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = _4368;
                  _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                  _4438 = _4392;
                  _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                  _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                  _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                } else {
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = _4368;
                  _4437 = _3720;
                  _4438 = _3719;
                  _4439 = _4363;
                  _4440 = _4364;
                  _4441 = _4365;
                }
              } else {
                _4200 = saturate(_3714);  // [sem: _3714_sat]
                _4201 = 1.0f - _3657;
                _4202 = 1.0f - _3722;
                _4203 = _4202 * _4202;
                _4206 = ((_4203 * _4203) * _4202) + _3722;
                _4207 = 1.0f - _4200;
                _4208 = _4207 * _4207;
                _4213 = 1.0f - _3717;
                _4214 = _4213 * _4213;
                _4241 = (_4200 * 0.31830987f) * ((((_3722 * ((((_4201 * 34.5f) + -59.0f) * _4201) + 24.5f)) * exp2(-0.0f - (max(((_4201 * 73.2f) + -21.2f), 8.9f) * sqrt(_3719)))) + _4206) + ((((1.0f - ((_4208 * _4208) * (_4207 * 0.75f))) * (1.0f - ((_4214 * _4214) * (_4213 * 0.75f)))) - _4206) * saturate((_4201 * 2.2f) + -0.5f)));
                _4244 = saturate(1.0f - saturate(_3720));  // [sem: expr_sat]
                _4245 = _4244 * _4244;
                _4247 = (_4245 * _4245) * _4244;
                _4250 = _4247 * saturate(_3654 * 50.0f);
                _4251 = 1.0f - _4247;
                _4255 = (_4251 * _3653) + _4250;
                _4256 = (_4251 * _3654) + _4250;
                _4257 = (_4251 * _3655) + _4250;
                if (!(_3561 == 29)) {
                  _4259 = saturate(_3715);  // [sem: _3715_sat]
                  _4260 = 1.0f - _3656;
                  _4272 = (((_3719 * _3657) - _3719) * _3719) + 1.0f;
                  _4276 = (_3657 / ((_4272 * _4272) * 3.1415927f)) * (0.5f / ((((_3717 * _4260) + _3656) * _3715) + (_3717 * ((_3715 * _4260) + _3656))));
                  _4287 = (max((_4276 * _4255), 0.0f) * _4259);
                  _4288 = (max((_4276 * _4256), 0.0f) * _4259);
                  _4289 = (max((_4276 * _4257), 0.0f) * _4259);
                } else {
                  _4287 = 0.0f;
                  _4288 = 0.0f;
                  _4289 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4200, _3722, _3719, SMOOTH_TERMINATOR, 0.5f);
                  _4241 *= _rndx_c2;
                  _4287 *= _rndx_c2;
                  _4288 *= _rndx_c2;
                  _4289 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3630) {
                  if (_3561 == 65) {
                    _4333 = _4287;
                    _4334 = _4288;
                    _4335 = _4289;
                    _4340 = max(1e-06f, _exposure2.x);
                    _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                    _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                    _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                    _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                    _4437 = _3720;
                    _4438 = _3719;
                    _4439 = _4333;
                    _4440 = _4334;
                    _4441 = _4335;
                  } else {
                    _4297 = 1.0f - _3662;
                    _4309 = (((_3719 * _3663) - _3719) * _3719) + 1.0f;
                    _4313 = (_3663 / ((_4309 * _4309) * 3.1415927f)) * (0.5f / ((((_3717 * _4297) + _3662) * _3715) + (_3717 * ((_3715 * _4297) + _3662))));
                    _4320 = saturate(_3715) * 0.39990234f;
                    _4328 = ((max((_4313 * _4255), 0.0f) * _4320) + (_4287 * 0.60009766f));
                    _4329 = ((max((_4313 * _4256), 0.0f) * _4320) + (_4288 * 0.60009766f));
                    _4330 = ((max((_4313 * _4257), 0.0f) * _4320) + (_4289 * 0.60009766f));
                    if (_3561 == 65) {
                      _4333 = _4328;
                      _4334 = _4329;
                      _4335 = _4330;
                      _4340 = max(1e-06f, _exposure2.x);
                      _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                      _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                      _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                      _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                      _4437 = _3720;
                      _4438 = _3719;
                      _4439 = _4333;
                      _4440 = _4334;
                      _4441 = _4335;
                    } else {
                      _4363 = _4328;
                      _4364 = _4329;
                      _4365 = _4330;
                      _4366 = _4241;
                      _4367 = _4241;
                      _4368 = _4241;
                      if (_3599) {
                        _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                        _4375 = _1068 - (_4371 * _3594);
                        _4376 = _1069 - (_4371 * _3595);
                        _4377 = _1070 - (_4371 * _3596);
                        _4378 = _3700 - _4375;
                        _4379 = _3701 - _4376;
                        _4380 = _3702 - _4377;
                        _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                        _4383 = _4378 * _4382;
                        _4384 = _4379 * _4382;
                        _4385 = _4380 * _4382;
                        _4386 = -0.0f - _4375;
                        _4387 = -0.0f - _4376;
                        _4388 = -0.0f - _4377;
                        _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                        _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                        _4394 = saturate(_3715);  // [sem: _3715_sat]
                        _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                        _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _4368;
                        _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                        _4438 = _4392;
                        _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                        _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                        _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                      } else {
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _4368;
                        _4437 = _3720;
                        _4438 = _3719;
                        _4439 = _4363;
                        _4440 = _4364;
                        _4441 = _4365;
                      }
                    }
                  }
                } else {
                  _4328 = _4287;
                  _4329 = _4288;
                  _4330 = _4289;
                  if (_3561 == 65) {
                    _4333 = _4328;
                    _4334 = _4329;
                    _4335 = _4330;
                    _4340 = max(1e-06f, _exposure2.x);
                    _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                    _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                    _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                    _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                    _4437 = _3720;
                    _4438 = _3719;
                    _4439 = _4333;
                    _4440 = _4334;
                    _4441 = _4335;
                  } else {
                    _4363 = _4328;
                    _4364 = _4329;
                    _4365 = _4330;
                    _4366 = _4241;
                    _4367 = _4241;
                    _4368 = _4241;
                    if (_3599) {
                      _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                      _4375 = _1068 - (_4371 * _3594);
                      _4376 = _1069 - (_4371 * _3595);
                      _4377 = _1070 - (_4371 * _3596);
                      _4378 = _3700 - _4375;
                      _4379 = _3701 - _4376;
                      _4380 = _3702 - _4377;
                      _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                      _4383 = _4378 * _4382;
                      _4384 = _4379 * _4382;
                      _4385 = _4380 * _4382;
                      _4386 = -0.0f - _4375;
                      _4387 = -0.0f - _4376;
                      _4388 = -0.0f - _4377;
                      _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                      _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                      _4394 = saturate(_3715);  // [sem: _3715_sat]
                      _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                      _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _4368;
                      _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                      _4438 = _4392;
                      _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                      _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                      _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                    } else {
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _4368;
                      _4437 = _3720;
                      _4438 = _3719;
                      _4439 = _4363;
                      _4440 = _4364;
                      _4441 = _4365;
                    }
                  }
                }
              }
            } else {
              _4434 = _4015;
              _4435 = _4016;
              _4436 = _4017;
              _4437 = _3720;
              _4438 = _3719;
              _4439 = _4012;
              _4440 = _4013;
              _4441 = _4014;
            }
            _4463 = select(_4021, _4192, _4439) * _3508;
            _4464 = select(_4021, _4193, _4440) * _3509;
            _4465 = select(_4021, _4194, _4441) * _3510;
            _4473 = _4437;
            _4474 = _4438;
            _4475 = select(_4021, 0.0f, _4009);
            _4476 = select(_4021, 0.0f, _4010);
            _4477 = select(_4021, 0.0f, _4011);
            _4478 = select(_4021, (_4463 + _4189), _4463);
            _4479 = select(_4021, (_4464 + _4190), _4464);
            _4480 = select(_4021, (_4465 + _4191), _4465);
            _4481 = (select(_4021, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
            _4482 = (select(_4021, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
            _4483 = (select(_4021, _4197, (-0.0f - min(-0.0f, (-0.0f - _4436)))) * _3510);
          } else {
            if ((_3714 > 0.0f) || (_3715 > 0.0f)) {
              _4189 = 0.0f;
              _4190 = 0.0f;
              _4191 = 0.0f;
              _4192 = 0.0f;
              _4193 = 0.0f;
              _4194 = 0.0f;
              _4195 = 0.0f;
              _4196 = 0.0f;
              _4197 = 0.0f;
              if (!_4019) {
                if (_4020) {
                  _4363 = _4012;
                  _4364 = _4013;
                  _4365 = _4014;
                  _4366 = _4015;
                  _4367 = _4016;
                  _4368 = _4017;
                  if (_3599) {
                    _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                    _4375 = _1068 - (_4371 * _3594);
                    _4376 = _1069 - (_4371 * _3595);
                    _4377 = _1070 - (_4371 * _3596);
                    _4378 = _3700 - _4375;
                    _4379 = _3701 - _4376;
                    _4380 = _3702 - _4377;
                    _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                    _4383 = _4378 * _4382;
                    _4384 = _4379 * _4382;
                    _4385 = _4380 * _4382;
                    _4386 = -0.0f - _4375;
                    _4387 = -0.0f - _4376;
                    _4388 = -0.0f - _4377;
                    _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                    _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                    _4394 = saturate(_3715);  // [sem: _3715_sat]
                    _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                    _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = _4368;
                    _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                    _4438 = _4392;
                    _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                    _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                    _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                  } else {
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = _4368;
                    _4437 = _3720;
                    _4438 = _3719;
                    _4439 = _4363;
                    _4440 = _4364;
                    _4441 = _4365;
                  }
                } else {
                  _4200 = saturate(_3714);  // [sem: _3714_sat]
                  _4201 = 1.0f - _3657;
                  _4202 = 1.0f - _3722;
                  _4203 = _4202 * _4202;
                  _4206 = ((_4203 * _4203) * _4202) + _3722;
                  _4207 = 1.0f - _4200;
                  _4208 = _4207 * _4207;
                  _4213 = 1.0f - _3717;
                  _4214 = _4213 * _4213;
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
                  if (DIFFUSE_BRDF_MODE >= 1.0f) {
                    float _eon_LdotV = dot(float3(_3700, _3701, _3702), float3(_1068, _1069, _1070));
                    _4241 = _4200 * EON_DiffuseScalar(_4200, _3717, _eon_LdotV, _3521);
                  } else {
                    _4241 = (_4200 * 0.31830987f) * ((((_3722 * ((((_4201 * 34.5f) + -59.0f) * _4201) + 24.5f)) * exp2(-0.0f - (max(((_4201 * 73.2f) + -21.2f), 8.9f) * sqrt(_3719)))) + _4206) + ((((1.0f - ((_4208 * _4208) * (_4207 * 0.75f))) * (1.0f - ((_4214 * _4214) * (_4213 * 0.75f)))) - _4206) * saturate((_4201 * 2.2f) + -0.5f)));
                  }
                  // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
                  _4244 = saturate(1.0f - saturate(_3720));  // [sem: expr_sat]
                  _4245 = _4244 * _4244;
                  _4247 = (_4245 * _4245) * _4244;
                  _4250 = _4247 * saturate(_3654 * 50.0f);
                  _4251 = 1.0f - _4247;
                  _4255 = (_4251 * _3653) + _4250;
                  _4256 = (_4251 * _3654) + _4250;
                  _4257 = (_4251 * _3655) + _4250;
                  if (!(_3561 == 29)) {
                    _4259 = saturate(_3715);  // [sem: _3715_sat]
                    _4260 = 1.0f - _3656;
                    _4272 = (((_3719 * _3657) - _3719) * _3719) + 1.0f;
                    _4276 = (_3657 / ((_4272 * _4272) * 3.1415927f)) * (0.5f / ((((_3717 * _4260) + _3656) * _3715) + (_3717 * ((_3715 * _4260) + _3656))));
                    _4287 = (max((_4276 * _4255), 0.0f) * _4259);
                    _4288 = (max((_4276 * _4256), 0.0f) * _4259);
                    _4289 = (max((_4276 * _4257), 0.0f) * _4259);
                  } else {
                    _4287 = 0.0f;
                    _4288 = 0.0f;
                    _4289 = 0.0f;
                  }
                  // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
                  // Description: Three optional direct-light hooks share this branch's diffuse scalar and specular
                  //              RGB, so they are kept adjacent in one block per branch clone.
                  //              MaterialDiffraction adds a wavelength-dependent tint and speckle to specular
                  //              highlights on materials with a metal/specular weight, approximating the
                  //              iridescence of finely structured surfaces that a single-lobe GGX cannot produce;
                  //              it is blended by the material weight so dielectrics are unaffected.
                  //              MaterialSmoothTerminator scales both diffuse and specular near the shadow
                  //              terminator to soften the hard band a pure N.L lobe leaves on curved geometry.
                  //              FoliageTransmission adds back-lit leaf transmission for foliage stencil materials
                  //              (ids 12..18), which vanilla renders as opaque and therefore black when lit from
                  //              behind; it stores the transmitted light in the accumulators declared before the
                  //              branch fan-out and replaces the front-facing diffuse lobe with the helper's scale
                  //              (or a wrapped-diffuse fallback) so total energy stays bounded.
                  //              The shader clones this direct-lighting maths into several mutually exclusive
                  //              material branches, so this block is repeated in each clone and at most one copy
                  //              runs per pixel. Each hook has its own gate (DIFFRACTION, SMOOTH_TERMINATOR,
                  //              FOLIAGE_TRANSMISSION); at 0 none of them execute.
                  if (DIFFRACTION > 0.0f && _3601 > 0.0f) {
                    float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                        _3719, _3717, _rndx_spec_rough,
                        float2(_101, _103), _123,
                        float3(_3711, _3712, _3713),
                        float3(_3594, _3595, _3596),
                        float3(_3511, _3512, _3513));
                    float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3601);
                    _4287 *= _rndx_dMod.x;
                    _4288 *= _rndx_dMod.y;
                    _4289 *= _rndx_dMod.z;
                  }
                  if (SMOOTH_TERMINATOR > 0.0f) {
                    float _rndx_c2 = CallistoSmoothTerminator(_4200, _3722, _3719, SMOOTH_TERMINATOR, 0.5f);
                    _4241 *= _rndx_c2;
                    _4287 *= _rndx_c2;
                    _4288 *= _rndx_c2;
                    _4289 *= _rndx_c2;
                  }
                  if (FOLIAGE_TRANSMISSION > 0.0f && (((uint)(_119 - 12) < 7u))) {
                    FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                        float3(_1068, _1069, _1070),
                        float3(_3700, _3701, _3702),
                        float3(_3544, _3545, _3546),
                        _3714,
                        float3(_3511, _3512, _3513),
                        float3(_3481, _3482, _3483),
                        float3(_3703, _3704, _3705),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4241 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4241 = max(0.0f, (_3714 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: MaterialDiffraction]
                  if (_3630) {
                    if (_3561 == 65) {
                      _4333 = _4287;
                      _4334 = _4288;
                      _4335 = _4289;
                      _4340 = max(1e-06f, _exposure2.x);
                      _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                      _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                      _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                      _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                      _4437 = _3720;
                      _4438 = _3719;
                      _4439 = _4333;
                      _4440 = _4334;
                      _4441 = _4335;
                    } else {
                      _4297 = 1.0f - _3662;
                      _4309 = (((_3719 * _3663) - _3719) * _3719) + 1.0f;
                      _4313 = (_3663 / ((_4309 * _4309) * 3.1415927f)) * (0.5f / ((((_3717 * _4297) + _3662) * _3715) + (_3717 * ((_3715 * _4297) + _3662))));
                      _4320 = saturate(_3715) * 0.39990234f;
                      _4328 = ((max((_4313 * _4255), 0.0f) * _4320) + (_4287 * 0.60009766f));
                      _4329 = ((max((_4313 * _4256), 0.0f) * _4320) + (_4288 * 0.60009766f));
                      _4330 = ((max((_4313 * _4257), 0.0f) * _4320) + (_4289 * 0.60009766f));
                      if (_3561 == 65) {
                        _4333 = _4328;
                        _4334 = _4329;
                        _4335 = _4330;
                        _4340 = max(1e-06f, _exposure2.x);
                        _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                        _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                        _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                        _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                        _4437 = _3720;
                        _4438 = _3719;
                        _4439 = _4333;
                        _4440 = _4334;
                        _4441 = _4335;
                      } else {
                        _4363 = _4328;
                        _4364 = _4329;
                        _4365 = _4330;
                        _4366 = _4241;
                        _4367 = _4241;
                        _4368 = _4241;
                        if (_3599) {
                          _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                          _4375 = _1068 - (_4371 * _3594);
                          _4376 = _1069 - (_4371 * _3595);
                          _4377 = _1070 - (_4371 * _3596);
                          _4378 = _3700 - _4375;
                          _4379 = _3701 - _4376;
                          _4380 = _3702 - _4377;
                          _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                          _4383 = _4378 * _4382;
                          _4384 = _4379 * _4382;
                          _4385 = _4380 * _4382;
                          _4386 = -0.0f - _4375;
                          _4387 = -0.0f - _4376;
                          _4388 = -0.0f - _4377;
                          _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                          _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                          _4394 = saturate(_3715);  // [sem: _3715_sat]
                          _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                          _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                          _4434 = _4366;
                          _4435 = _4367;
                          _4436 = _4368;
                          _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                          _4438 = _4392;
                          _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                          _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                          _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                        } else {
                          _4434 = _4366;
                          _4435 = _4367;
                          _4436 = _4368;
                          _4437 = _3720;
                          _4438 = _3719;
                          _4439 = _4363;
                          _4440 = _4364;
                          _4441 = _4365;
                        }
                      }
                    }
                  } else {
                    _4328 = _4287;
                    _4329 = _4288;
                    _4330 = _4289;
                    if (_3561 == 65) {
                      _4333 = _4328;
                      _4334 = _4329;
                      _4335 = _4330;
                      _4340 = max(1e-06f, _exposure2.x);
                      _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                      _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                      _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                      _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                      _4437 = _3720;
                      _4438 = _3719;
                      _4439 = _4333;
                      _4440 = _4334;
                      _4441 = _4335;
                    } else {
                      _4363 = _4328;
                      _4364 = _4329;
                      _4365 = _4330;
                      _4366 = _4241;
                      _4367 = _4241;
                      _4368 = _4241;
                      if (_3599) {
                        _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                        _4375 = _1068 - (_4371 * _3594);
                        _4376 = _1069 - (_4371 * _3595);
                        _4377 = _1070 - (_4371 * _3596);
                        _4378 = _3700 - _4375;
                        _4379 = _3701 - _4376;
                        _4380 = _3702 - _4377;
                        _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                        _4383 = _4378 * _4382;
                        _4384 = _4379 * _4382;
                        _4385 = _4380 * _4382;
                        _4386 = -0.0f - _4375;
                        _4387 = -0.0f - _4376;
                        _4388 = -0.0f - _4377;
                        _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                        _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                        _4394 = saturate(_3715);  // [sem: _3715_sat]
                        _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                        _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _4368;
                        _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                        _4438 = _4392;
                        _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                        _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                        _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                      } else {
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _4368;
                        _4437 = _3720;
                        _4438 = _3719;
                        _4439 = _4363;
                        _4440 = _4364;
                        _4441 = _4365;
                      }
                    }
                  }
                }
              } else {
                _4434 = _4015;
                _4435 = _4016;
                _4436 = _4017;
                _4437 = _3720;
                _4438 = _3719;
                _4439 = _4012;
                _4440 = _4013;
                _4441 = _4014;
              }
              _4463 = select(_4021, _4192, _4439) * _3508;
              _4464 = select(_4021, _4193, _4440) * _3509;
              _4465 = select(_4021, _4194, _4441) * _3510;
              _4473 = _4437;
              _4474 = _4438;
              _4475 = select(_4021, 0.0f, _4009);
              _4476 = select(_4021, 0.0f, _4010);
              _4477 = select(_4021, 0.0f, _4011);
              _4478 = select(_4021, (_4463 + _4189), _4463);
              _4479 = select(_4021, (_4464 + _4190), _4464);
              _4480 = select(_4021, (_4465 + _4191), _4465);
              _4481 = (select(_4021, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
              _4482 = (select(_4021, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
              _4483 = (select(_4021, _4197, (-0.0f - min(-0.0f, (-0.0f - _4436)))) * _3510);
            } else {
              _4473 = _3720;
              _4474 = _3719;
              _4475 = _4009;
              _4476 = _4010;
              _4477 = _4011;
              _4478 = _4012;
              _4479 = _4013;
              _4480 = _4014;
              _4481 = _4015;
              _4482 = _4016;
              _4483 = _4017;
            }
          }
        } else {
          _4473 = _3720;
          _4474 = _3719;
          _4475 = _4009;
          _4476 = _4010;
          _4477 = _4011;
          _4478 = _4012;
          _4479 = _4013;
          _4480 = _4014;
          _4481 = _4015;
          _4482 = _4016;
          _4483 = _4017;
        }
      } else {
        _4473 = _3720;
        _4474 = _3719;
        _4475 = _3996;
        _4476 = _3997;
        _4477 = _3998;
        _4478 = _4005;
        _4479 = _4006;
        _4480 = _4007;
        _4481 = _3985;
        _4482 = _3987;
        _4483 = _3989;
      }
    } else {
      _4009 = 0.0f;
      _4010 = 0.0f;
      _4011 = 0.0f;
      _4012 = 0.0f;
      _4013 = 0.0f;
      _4014 = 0.0f;
      _4015 = 0.0f;
      _4016 = 0.0f;
      _4017 = 0.0f;
      if (!_3724) {
        _4019 = (_3561 == 33);
        _4020 = (_3561 == 54);
        _4021 = _4019 || _4020;
        if (_4021) {
          _4036 = (saturate(_3714) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3565) + 1.0f);
          _4042 = max(dot(float3(_3511, _3512, _3513), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4043 = sqrt(_3511);
          _4044 = sqrt(_3512);
          _4045 = sqrt(_3513);
          _4046 = _4043 - _4042;
          _4047 = _4044 - _4042;
          _4048 = _4045 - _4042;
          _4055 = saturate(1.0f - (pow(_3717, 4.0f)));  // [sem: expr_sat]
          _4068 = (((_4047 * _3562) + _4042) + ((_4047 * (_3565 - _3562)) * _4055)) * _3563;
          _4071 = saturate(1.0f - saturate(_3720));  // [sem: expr_sat]
          _4072 = _4071 * _4071;
          _4074 = (_4072 * _4072) * _4071;
          _4077 = _4074 * saturate(_4068 * 50.0f);
          _4078 = 1.0f - _4074;
          _4079 = _4078 * _3563;
          _4083 = (_4079 * (((_4046 * _3562) + _4042) + (_4055 * (_4046 * (_3565 - _3562))))) + _4077;
          _4084 = (_4078 * _4068) + _4077;
          _4085 = (_4079 * (((_4048 * _3562) + _4042) + ((_4048 * (_3565 - _3562)) * _4055))) + _4077;
          _4086 = min(_3719, 0.9999f);
          _4087 = _4086 * _4086;
          _4088 = 1.0f - _4087;
          _4100 = (((exp2(((-0.0f - _4087) / (_4088 * _3657)) * 1.442695f) * 4.0f) / (_4088 * _4088)) + 1.0f) / ((_3657 * 12.566371f) + 3.1415927f);
          _4104 = ((_3717 + _3715) - (_3717 * _3715)) * 4.0f;
          _4108 = (_4083 * _4100) / _4104;
          _4109 = (_4084 * _4100) / _4104;
          _4110 = (_4085 * _4100) / _4104;
          _4111 = 1.0f - _3656;
          _4123 = (((_3719 * _3657) - _3719) * _3719) + 1.0f;
          _4127 = (_3657 / ((_4123 * _4123) * 3.1415927f)) * (0.5f / ((((_3717 * _4111) + _3656) * _3714) + (_3717 * ((_3714 * _4111) + _3656))));
          _4143 = saturate(_3715);  // [sem: _3715_sat]
          _4148 = (_3564 * 1.5f) + 2.5f;
          _4149 = _4148 * _4148;
          _4159 = (max(0.0f, (0.3f - _3714)) * 0.25f) * ((exp2(_4149 * -0.48089835f) * 3.0f) + exp2(_4149 * -1.442695f));
          _4184 = (((1.0f - _3565) * 0.4774648f) * saturate(_3564)) * saturate((pow(_3719, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3714))) * 3.0f));
          _4189 = (_4184 * _4043);
          _4190 = (_4184 * _4044);
          _4191 = (_4184 * _4045);
          _4192 = ((((max((_4127 * _4083), 0.0f) - _4108) * _3562) + _4108) * _4143);
          _4193 = ((((max((_4127 * _4084), 0.0f) - _4109) * _3562) + _4109) * _4143);
          _4194 = ((((max((_4127 * _4085), 0.0f) - _4110) * _3562) + _4110) * _4143);
          _4195 = (((_4043 * _3508) * _4159) + _4036);
          _4196 = (((_4044 * _3509) * _4159) + _4036);
          _4197 = (((_4045 * _3510) * _4159) + _4036);
          if (!_4019) {
            if (_4020) {
              _4363 = _4012;
              _4364 = _4013;
              _4365 = _4014;
              _4366 = _4015;
              _4367 = _4016;
              _4368 = _4017;
              if (_3599) {
                _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                _4375 = _1068 - (_4371 * _3594);
                _4376 = _1069 - (_4371 * _3595);
                _4377 = _1070 - (_4371 * _3596);
                _4378 = _3700 - _4375;
                _4379 = _3701 - _4376;
                _4380 = _3702 - _4377;
                _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                _4383 = _4378 * _4382;
                _4384 = _4379 * _4382;
                _4385 = _4380 * _4382;
                _4386 = -0.0f - _4375;
                _4387 = -0.0f - _4376;
                _4388 = -0.0f - _4377;
                _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                _4394 = saturate(_3715);  // [sem: _3715_sat]
                _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                _4434 = _4366;
                _4435 = _4367;
                _4436 = _4368;
                _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                _4438 = _4392;
                _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
              } else {
                _4434 = _4366;
                _4435 = _4367;
                _4436 = _4368;
                _4437 = _3720;
                _4438 = _3719;
                _4439 = _4363;
                _4440 = _4364;
                _4441 = _4365;
              }
            } else {
              _4200 = saturate(_3714);  // [sem: _3714_sat]
              _4201 = 1.0f - _3657;
              _4202 = 1.0f - _3722;
              _4203 = _4202 * _4202;
              _4206 = ((_4203 * _4203) * _4202) + _3722;
              _4207 = 1.0f - _4200;
              _4208 = _4207 * _4207;
              _4213 = 1.0f - _3717;
              _4214 = _4213 * _4213;
              _4241 = (_4200 * 0.31830987f) * ((((_3722 * ((((_4201 * 34.5f) + -59.0f) * _4201) + 24.5f)) * exp2(-0.0f - (max(((_4201 * 73.2f) + -21.2f), 8.9f) * sqrt(_3719)))) + _4206) + ((((1.0f - ((_4208 * _4208) * (_4207 * 0.75f))) * (1.0f - ((_4214 * _4214) * (_4213 * 0.75f)))) - _4206) * saturate((_4201 * 2.2f) + -0.5f)));
              _4244 = saturate(1.0f - saturate(_3720));  // [sem: expr_sat]
              _4245 = _4244 * _4244;
              _4247 = (_4245 * _4245) * _4244;
              _4250 = _4247 * saturate(_3654 * 50.0f);
              _4251 = 1.0f - _4247;
              _4255 = (_4251 * _3653) + _4250;
              _4256 = (_4251 * _3654) + _4250;
              _4257 = (_4251 * _3655) + _4250;
              if (!(_3561 == 29)) {
                _4259 = saturate(_3715);  // [sem: _3715_sat]
                _4260 = 1.0f - _3656;
                _4272 = (((_3719 * _3657) - _3719) * _3719) + 1.0f;
                _4276 = (_3657 / ((_4272 * _4272) * 3.1415927f)) * (0.5f / ((((_3717 * _4260) + _3656) * _3715) + (_3717 * ((_3715 * _4260) + _3656))));
                _4287 = (max((_4276 * _4255), 0.0f) * _4259);
                _4288 = (max((_4276 * _4256), 0.0f) * _4259);
                _4289 = (max((_4276 * _4257), 0.0f) * _4259);
              } else {
                _4287 = 0.0f;
                _4288 = 0.0f;
                _4289 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4200, _3722, _3719, SMOOTH_TERMINATOR, 0.5f);
                _4241 *= _rndx_c2;
                _4287 *= _rndx_c2;
                _4288 *= _rndx_c2;
                _4289 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              if (_3630) {
                if (_3561 == 65) {
                  _4333 = _4287;
                  _4334 = _4288;
                  _4335 = _4289;
                  _4340 = max(1e-06f, _exposure2.x);
                  _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                  _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                  _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                  _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                  _4437 = _3720;
                  _4438 = _3719;
                  _4439 = _4333;
                  _4440 = _4334;
                  _4441 = _4335;
                } else {
                  _4297 = 1.0f - _3662;
                  _4309 = (((_3719 * _3663) - _3719) * _3719) + 1.0f;
                  _4313 = (_3663 / ((_4309 * _4309) * 3.1415927f)) * (0.5f / ((((_3717 * _4297) + _3662) * _3715) + (_3717 * ((_3715 * _4297) + _3662))));
                  _4320 = saturate(_3715) * 0.39990234f;
                  _4328 = ((max((_4313 * _4255), 0.0f) * _4320) + (_4287 * 0.60009766f));
                  _4329 = ((max((_4313 * _4256), 0.0f) * _4320) + (_4288 * 0.60009766f));
                  _4330 = ((max((_4313 * _4257), 0.0f) * _4320) + (_4289 * 0.60009766f));
                  if (_3561 == 65) {
                    _4333 = _4328;
                    _4334 = _4329;
                    _4335 = _4330;
                    _4340 = max(1e-06f, _exposure2.x);
                    _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                    _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                    _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                    _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                    _4437 = _3720;
                    _4438 = _3719;
                    _4439 = _4333;
                    _4440 = _4334;
                    _4441 = _4335;
                  } else {
                    _4363 = _4328;
                    _4364 = _4329;
                    _4365 = _4330;
                    _4366 = _4241;
                    _4367 = _4241;
                    _4368 = _4241;
                    if (_3599) {
                      _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                      _4375 = _1068 - (_4371 * _3594);
                      _4376 = _1069 - (_4371 * _3595);
                      _4377 = _1070 - (_4371 * _3596);
                      _4378 = _3700 - _4375;
                      _4379 = _3701 - _4376;
                      _4380 = _3702 - _4377;
                      _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                      _4383 = _4378 * _4382;
                      _4384 = _4379 * _4382;
                      _4385 = _4380 * _4382;
                      _4386 = -0.0f - _4375;
                      _4387 = -0.0f - _4376;
                      _4388 = -0.0f - _4377;
                      _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                      _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                      _4394 = saturate(_3715);  // [sem: _3715_sat]
                      _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                      _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _4368;
                      _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                      _4438 = _4392;
                      _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                      _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                      _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                    } else {
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _4368;
                      _4437 = _3720;
                      _4438 = _3719;
                      _4439 = _4363;
                      _4440 = _4364;
                      _4441 = _4365;
                    }
                  }
                }
              } else {
                _4328 = _4287;
                _4329 = _4288;
                _4330 = _4289;
                if (_3561 == 65) {
                  _4333 = _4328;
                  _4334 = _4329;
                  _4335 = _4330;
                  _4340 = max(1e-06f, _exposure2.x);
                  _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                  _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                  _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                  _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                  _4437 = _3720;
                  _4438 = _3719;
                  _4439 = _4333;
                  _4440 = _4334;
                  _4441 = _4335;
                } else {
                  _4363 = _4328;
                  _4364 = _4329;
                  _4365 = _4330;
                  _4366 = _4241;
                  _4367 = _4241;
                  _4368 = _4241;
                  if (_3599) {
                    _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                    _4375 = _1068 - (_4371 * _3594);
                    _4376 = _1069 - (_4371 * _3595);
                    _4377 = _1070 - (_4371 * _3596);
                    _4378 = _3700 - _4375;
                    _4379 = _3701 - _4376;
                    _4380 = _3702 - _4377;
                    _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                    _4383 = _4378 * _4382;
                    _4384 = _4379 * _4382;
                    _4385 = _4380 * _4382;
                    _4386 = -0.0f - _4375;
                    _4387 = -0.0f - _4376;
                    _4388 = -0.0f - _4377;
                    _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                    _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                    _4394 = saturate(_3715);  // [sem: _3715_sat]
                    _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                    _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = _4368;
                    _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                    _4438 = _4392;
                    _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                    _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                    _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                  } else {
                    _4434 = _4366;
                    _4435 = _4367;
                    _4436 = _4368;
                    _4437 = _3720;
                    _4438 = _3719;
                    _4439 = _4363;
                    _4440 = _4364;
                    _4441 = _4365;
                  }
                }
              }
            }
          } else {
            _4434 = _4015;
            _4435 = _4016;
            _4436 = _4017;
            _4437 = _3720;
            _4438 = _3719;
            _4439 = _4012;
            _4440 = _4013;
            _4441 = _4014;
          }
          _4463 = select(_4021, _4192, _4439) * _3508;
          _4464 = select(_4021, _4193, _4440) * _3509;
          _4465 = select(_4021, _4194, _4441) * _3510;
          _4473 = _4437;
          _4474 = _4438;
          _4475 = select(_4021, 0.0f, _4009);
          _4476 = select(_4021, 0.0f, _4010);
          _4477 = select(_4021, 0.0f, _4011);
          _4478 = select(_4021, (_4463 + _4189), _4463);
          _4479 = select(_4021, (_4464 + _4190), _4464);
          _4480 = select(_4021, (_4465 + _4191), _4465);
          _4481 = (select(_4021, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
          _4482 = (select(_4021, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
          _4483 = (select(_4021, _4197, (-0.0f - min(-0.0f, (-0.0f - _4436)))) * _3510);
        } else {
          if ((_3714 > 0.0f) || (_3715 > 0.0f)) {
            _4189 = 0.0f;
            _4190 = 0.0f;
            _4191 = 0.0f;
            _4192 = 0.0f;
            _4193 = 0.0f;
            _4194 = 0.0f;
            _4195 = 0.0f;
            _4196 = 0.0f;
            _4197 = 0.0f;
            if (!_4019) {
              if (_4020) {
                _4363 = _4012;
                _4364 = _4013;
                _4365 = _4014;
                _4366 = _4015;
                _4367 = _4016;
                _4368 = _4017;
                if (_3599) {
                  _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                  _4375 = _1068 - (_4371 * _3594);
                  _4376 = _1069 - (_4371 * _3595);
                  _4377 = _1070 - (_4371 * _3596);
                  _4378 = _3700 - _4375;
                  _4379 = _3701 - _4376;
                  _4380 = _3702 - _4377;
                  _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                  _4383 = _4378 * _4382;
                  _4384 = _4379 * _4382;
                  _4385 = _4380 * _4382;
                  _4386 = -0.0f - _4375;
                  _4387 = -0.0f - _4376;
                  _4388 = -0.0f - _4377;
                  _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                  _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                  _4394 = saturate(_3715);  // [sem: _3715_sat]
                  _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                  _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = _4368;
                  _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                  _4438 = _4392;
                  _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                  _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                  _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                } else {
                  _4434 = _4366;
                  _4435 = _4367;
                  _4436 = _4368;
                  _4437 = _3720;
                  _4438 = _3719;
                  _4439 = _4363;
                  _4440 = _4364;
                  _4441 = _4365;
                }
              } else {
                _4200 = saturate(_3714);  // [sem: _3714_sat]
                _4201 = 1.0f - _3657;
                _4202 = 1.0f - _3722;
                _4203 = _4202 * _4202;
                _4206 = ((_4203 * _4203) * _4202) + _3722;
                _4207 = 1.0f - _4200;
                _4208 = _4207 * _4207;
                _4213 = 1.0f - _3717;
                _4214 = _4213 * _4213;
                _4241 = (_4200 * 0.31830987f) * ((((_3722 * ((((_4201 * 34.5f) + -59.0f) * _4201) + 24.5f)) * exp2(-0.0f - (max(((_4201 * 73.2f) + -21.2f), 8.9f) * sqrt(_3719)))) + _4206) + ((((1.0f - ((_4208 * _4208) * (_4207 * 0.75f))) * (1.0f - ((_4214 * _4214) * (_4213 * 0.75f)))) - _4206) * saturate((_4201 * 2.2f) + -0.5f)));
                _4244 = saturate(1.0f - saturate(_3720));  // [sem: expr_sat]
                _4245 = _4244 * _4244;
                _4247 = (_4245 * _4245) * _4244;
                _4250 = _4247 * saturate(_3654 * 50.0f);
                _4251 = 1.0f - _4247;
                _4255 = (_4251 * _3653) + _4250;
                _4256 = (_4251 * _3654) + _4250;
                _4257 = (_4251 * _3655) + _4250;
                if (!(_3561 == 29)) {
                  _4259 = saturate(_3715);  // [sem: _3715_sat]
                  _4260 = 1.0f - _3656;
                  _4272 = (((_3719 * _3657) - _3719) * _3719) + 1.0f;
                  _4276 = (_3657 / ((_4272 * _4272) * 3.1415927f)) * (0.5f / ((((_3717 * _4260) + _3656) * _3715) + (_3717 * ((_3715 * _4260) + _3656))));
                  _4287 = (max((_4276 * _4255), 0.0f) * _4259);
                  _4288 = (max((_4276 * _4256), 0.0f) * _4259);
                  _4289 = (max((_4276 * _4257), 0.0f) * _4259);
                } else {
                  _4287 = 0.0f;
                  _4288 = 0.0f;
                  _4289 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4200, _3722, _3719, SMOOTH_TERMINATOR, 0.5f);
                  _4241 *= _rndx_c2;
                  _4287 *= _rndx_c2;
                  _4288 *= _rndx_c2;
                  _4289 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3630) {
                  if (_3561 == 65) {
                    _4333 = _4287;
                    _4334 = _4288;
                    _4335 = _4289;
                    _4340 = max(1e-06f, _exposure2.x);
                    _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                    _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                    _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                    _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                    _4437 = _3720;
                    _4438 = _3719;
                    _4439 = _4333;
                    _4440 = _4334;
                    _4441 = _4335;
                  } else {
                    _4297 = 1.0f - _3662;
                    _4309 = (((_3719 * _3663) - _3719) * _3719) + 1.0f;
                    _4313 = (_3663 / ((_4309 * _4309) * 3.1415927f)) * (0.5f / ((((_3717 * _4297) + _3662) * _3715) + (_3717 * ((_3715 * _4297) + _3662))));
                    _4320 = saturate(_3715) * 0.39990234f;
                    _4328 = ((max((_4313 * _4255), 0.0f) * _4320) + (_4287 * 0.60009766f));
                    _4329 = ((max((_4313 * _4256), 0.0f) * _4320) + (_4288 * 0.60009766f));
                    _4330 = ((max((_4313 * _4257), 0.0f) * _4320) + (_4289 * 0.60009766f));
                    if (_3561 == 65) {
                      _4333 = _4328;
                      _4334 = _4329;
                      _4335 = _4330;
                      _4340 = max(1e-06f, _exposure2.x);
                      _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                      _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                      _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                      _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                      _4437 = _3720;
                      _4438 = _3719;
                      _4439 = _4333;
                      _4440 = _4334;
                      _4441 = _4335;
                    } else {
                      _4363 = _4328;
                      _4364 = _4329;
                      _4365 = _4330;
                      _4366 = _4241;
                      _4367 = _4241;
                      _4368 = _4241;
                      if (_3599) {
                        _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                        _4375 = _1068 - (_4371 * _3594);
                        _4376 = _1069 - (_4371 * _3595);
                        _4377 = _1070 - (_4371 * _3596);
                        _4378 = _3700 - _4375;
                        _4379 = _3701 - _4376;
                        _4380 = _3702 - _4377;
                        _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                        _4383 = _4378 * _4382;
                        _4384 = _4379 * _4382;
                        _4385 = _4380 * _4382;
                        _4386 = -0.0f - _4375;
                        _4387 = -0.0f - _4376;
                        _4388 = -0.0f - _4377;
                        _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                        _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                        _4394 = saturate(_3715);  // [sem: _3715_sat]
                        _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                        _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _4368;
                        _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                        _4438 = _4392;
                        _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                        _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                        _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                      } else {
                        _4434 = _4366;
                        _4435 = _4367;
                        _4436 = _4368;
                        _4437 = _3720;
                        _4438 = _3719;
                        _4439 = _4363;
                        _4440 = _4364;
                        _4441 = _4365;
                      }
                    }
                  }
                } else {
                  _4328 = _4287;
                  _4329 = _4288;
                  _4330 = _4289;
                  if (_3561 == 65) {
                    _4333 = _4328;
                    _4334 = _4329;
                    _4335 = _4330;
                    _4340 = max(1e-06f, _exposure2.x);
                    _4349 = ((_4200 * 50.265484f) * exp2(log2(saturate(dot(float3(_3594, _3595, _3596), float3(_1068, _1069, _1070)))) * 16.0f)) / (((_4340 * _4340) * 1e+06f) + 1.0f);
                    _4434 = ((((_4349 * _3511) - _4241) * _3560) + _4241);
                    _4435 = ((((_4349 * _3512) - _4241) * _3560) + _4241);
                    _4436 = ((((_4349 * _3513) - _4241) * _3560) + _4241);
                    _4437 = _3720;
                    _4438 = _3719;
                    _4439 = _4333;
                    _4440 = _4334;
                    _4441 = _4335;
                  } else {
                    _4363 = _4328;
                    _4364 = _4329;
                    _4365 = _4330;
                    _4366 = _4241;
                    _4367 = _4241;
                    _4368 = _4241;
                    if (_3599) {
                      _4371 = dot(float3(_1068, _1069, _1070), float3(_3594, _3595, _3596)) * 2.0f;
                      _4375 = _1068 - (_4371 * _3594);
                      _4376 = _1069 - (_4371 * _3595);
                      _4377 = _1070 - (_4371 * _3596);
                      _4378 = _3700 - _4375;
                      _4379 = _3701 - _4376;
                      _4380 = _3702 - _4377;
                      _4382 = rsqrt(dot(float3(_4378, _4379, _4380), float3(_4378, _4379, _4380)));  // [sem: invLength]
                      _4383 = _4378 * _4382;
                      _4384 = _4379 * _4382;
                      _4385 = _4380 * _4382;
                      _4386 = -0.0f - _4375;
                      _4387 = -0.0f - _4376;
                      _4388 = -0.0f - _4377;
                      _4390 = saturate(dot(float3(_3544, _3545, _3546), float3(_4386, _4387, _4388)));  // [sem: expr_sat]
                      _4392 = saturate(dot(float3(_3594, _3595, _3596), float3(_4383, _4384, _4385)));  // [sem: expr_sat]
                      _4394 = saturate(_3715);  // [sem: _3715_sat]
                      _4405 = 1.0f - ((_4392 * _4392) * 0.9f);
                      _4408 = (0.03183099f / (_4405 * _4405)) * (0.5f / ((((_4390 * 0.9f) + 0.1f) * _3715) + (_4390 * ((_3715 * 0.9f) + 0.1f))));
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _4368;
                      _4437 = dot(float3(_4386, _4387, _4388), float3(_4383, _4384, _4385));
                      _4438 = _4392;
                      _4439 = (((float(half(max((_4408 * _3511), 0.0f) * _4394)) - _4363) * 0.875f) + _4363);
                      _4440 = (((float(half(max((_4408 * _3512), 0.0f) * _4394)) - _4364) * 0.875f) + _4364);
                      _4441 = (((float(half(max((_4408 * _3513), 0.0f) * _4394)) - _4365) * 0.875f) + _4365);
                    } else {
                      _4434 = _4366;
                      _4435 = _4367;
                      _4436 = _4368;
                      _4437 = _3720;
                      _4438 = _3719;
                      _4439 = _4363;
                      _4440 = _4364;
                      _4441 = _4365;
                    }
                  }
                }
              }
            } else {
              _4434 = _4015;
              _4435 = _4016;
              _4436 = _4017;
              _4437 = _3720;
              _4438 = _3719;
              _4439 = _4012;
              _4440 = _4013;
              _4441 = _4014;
            }
            _4463 = select(_4021, _4192, _4439) * _3508;
            _4464 = select(_4021, _4193, _4440) * _3509;
            _4465 = select(_4021, _4194, _4441) * _3510;
            _4473 = _4437;
            _4474 = _4438;
            _4475 = select(_4021, 0.0f, _4009);
            _4476 = select(_4021, 0.0f, _4010);
            _4477 = select(_4021, 0.0f, _4011);
            _4478 = select(_4021, (_4463 + _4189), _4463);
            _4479 = select(_4021, (_4464 + _4190), _4464);
            _4480 = select(_4021, (_4465 + _4191), _4465);
            _4481 = (select(_4021, _4195, (-0.0f - min(-0.0f, (-0.0f - _4434)))) * _3508);
            _4482 = (select(_4021, _4196, (-0.0f - min(-0.0f, (-0.0f - _4435)))) * _3509);
            _4483 = (select(_4021, _4197, (-0.0f - min(-0.0f, (-0.0f - _4436)))) * _3510);
          } else {
            _4473 = _3720;
            _4474 = _3719;
            _4475 = _4009;
            _4476 = _4010;
            _4477 = _4011;
            _4478 = _4012;
            _4479 = _4013;
            _4480 = _4014;
            _4481 = _4015;
            _4482 = _4016;
            _4483 = _4017;
          }
        }
      } else {
        _4473 = _3720;
        _4474 = _3719;
        _4475 = _4009;
        _4476 = _4010;
        _4477 = _4011;
        _4478 = _4012;
        _4479 = _4013;
        _4480 = _4014;
        _4481 = _4015;
        _4482 = _4016;
        _4483 = _4017;
      }
    }
    if (_3683) {
      _4487 = max(0.0f, (0.3f - _3714)) * 0.23190688f;
      _4495 = ((_4487 * _3508) + _4481);
      _4496 = ((_4487 * _3509) + _4482);
      _4497 = ((_4487 * _3510) + _4483);
    } else {
      _4495 = _4481;
      _4496 = _4482;
      _4497 = _4483;
    }
    _4499 = 1.0f - (_4473 * 0.85f);
    if (_3630) {
      _4503 = max(4.0f, _3688);
      _4504 = _4503 * _4503;
      _4506 = exp2(_4504 * -225.4211f);
      _4511 = exp2(_4504 * -29.807749f);
      _4519 = exp2(_4504 * -7.7149463f);
      _4525 = exp2(_4504 * -2.5444357f);
      _4527 = _4525 * 0.007f;
      _4532 = exp2(_4504 * -0.72497237f);
      _4547 = saturate(dot(float3(_3700, _3701, _3702), float3((-0.0f - _2696), (-0.0f - _2697), (-0.0f - _2698))) + 0.3f) * 0.31830987f;
      _4835 = ((_4547 * ((((((_4511 * 0.1f) + (_4506 * 0.233f)) + (_4519 * 0.118f)) + (_4525 * 0.113f)) + (_4532 * 0.358f)) + (exp2(_4504 * -0.19469568f) * 0.078f))) + _4495);
      _4836 = ((_4547 * (((((_4511 * 0.336f) + (_4506 * 0.455f)) + (_4519 * 0.198f)) + _4527) + (_4532 * 0.004f))) + _4496);
      _4837 = ((_4547 * (((_4511 * 0.344f) + (_4506 * 0.649f)) + _4527)) + _4497);
      _4838 = _4835 * _3703;
      _4839 = _4836 * _3704;
      _4840 = _4837 * _3705;
      _4842 = (_4478 * _3703) * _3508;
      _4844 = (_4479 * _3704) * _3509;
      _4846 = (_4480 * _3705) * _3510;
      bool __branch_chain_4834;
      if (_3561 == 97) {
        _4862 = _4842;
        _4863 = _4844;
        _4864 = _4846;
        _4865 = _4838;
        _4866 = _4839;
        _4867 = _4840;
        _4868 = _4475;
        _4869 = _4476;
        _4870 = _4477;
        _4871 = _3508;
        _4872 = _3509;
        _4873 = _3510;
        __branch_chain_4834 = true;
      } else {
        _4849 = _4842;
        _4850 = _4844;
        _4851 = _4846;
        _4852 = _4838;
        _4853 = _4839;
        _4854 = _4840;
        _4855 = _4475;
        _4856 = _4476;
        _4857 = _4477;
        _4858 = _3508;
        _4859 = _3509;
        _4860 = _3510;
        if (_3665) {
          _4862 = _4849;
          _4863 = _4850;
          _4864 = _4851;
          _4865 = _4852;
          _4866 = _4853;
          _4867 = _4854;
          _4868 = _4855;
          _4869 = _4856;
          _4870 = _4857;
          _4871 = _4858;
          _4872 = _4859;
          _4873 = _4860;
          __branch_chain_4834 = true;
        } else {
          _5003 = _4852;
          _5004 = _4853;
          _5005 = _4854;
          _5006 = _4855;
          _5007 = _4856;
          _5008 = _4857;
          _5009 = _4849;
          _5010 = _4850;
          _5011 = _4851;
          __branch_chain_4834 = false;
        }
      }
      if (__branch_chain_4834) {
        if ((_123 < 1000.0f) && (_3204 == 0.0h)) {
          if (!(abs(_2697) > 0.99f)) {
            _4881 = -0.0f - _2698;
            _4883 = rsqrt(dot(float3(_4881, 0.0f, _2696), float3(_4881, 0.0f, _2696)));  // [sem: invLength]
            _4887 = (_4883 * _4881);
            _4888 = (_4883 * _2696);
          } else {
            _4887 = 1.0f;
            _4888 = 0.0f;
          }
          _4890 = -0.0f - (_2697 * _4888);
          _4893 = (_4888 * _2696) - (_4887 * _2698);
          _4894 = _4887 * _2697;
          _4896 = rsqrt(dot(float3(_4890, _4893, _4894), float3(_4890, _4893, _4894)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _4904 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4887, 0.0f, _4888), float3(_3293, _3294, _3296)), dot(float3((_4896 * _4890), (_4893 * _4896), (_4896 * _4894)), float3(_3293, _3294, _3296))), 0.0f);
          _4908 = _4904.x + -0.5f;
          _4909 = _4904.y + -0.5f;
          _4910 = _4904.z + -0.5f;
          _4912 = rsqrt(dot(float3(_4908, _4909, _4910), float3(_4908, _4909, _4910)));  // [sem: invLength]
          _4916 = (_4908 * _4912) + _3594;
          _4917 = (_4909 * _4912) + _3595;
          _4918 = (_4910 * _4912) + _3596;
          _4920 = rsqrt(dot(float3(_4916, _4917, _4918), float3(_4916, _4917, _4918)));  // [sem: invLength]
          _4921 = _4916 * _4920;
          _4922 = _4917 * _4920;
          _4923 = _4918 * _4920;
          _4935 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _4936 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
          _4939 = saturate(_4935 * _4935);  // [sem: expr_sat]
          _4940 = saturate(_4936 * _4936);  // [sem: expr_sat]
          _4954 = dot(float3((-0.0f - _4921), (-0.0f - _4922), (-0.0f - _4923)), float3(_3700, _3701, _3702));
          _4956 = saturate(dot(float3(_4921, _4922, _4923), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
          _4958 = saturate(1.0f - _4473);  // [sem: expr_sat]
          _4959 = _4958 * _4958;
          _4961 = (_4959 * _4959) * _4958;
          _4977 = 1.0f - ((_4474 * _4474) * 0.9999f);
          _4984 = (max((((3.1830987e-05f / (_4977 * _4977)) * (0.5f / ((((_4956 * 0.9999f) + 0.0001f) * _4954) + (_4956 * ((_4954 * 0.9999f) + 0.0001f))))) * (lerp(_4961, 1.0f, 0.08f))), 0.0f) * saturate(_4954)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4921, _4922, _4923)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _4989 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4940 * _4940) * (3.0f - (_4940 * 2.0f)))) * (1.0f - ((_4939 * _4939) * (3.0f - (_4939 * 2.0f)))));
          _5003 = _4865;
          _5004 = _4866;
          _5005 = _4867;
          _5006 = _4868;
          _5007 = _4869;
          _5008 = _4870;
          _5009 = ((((_4989 * _3703) * _4871) * _4984) + _4862);
          _5010 = ((((_4989 * _3704) * _4872) * _4984) + _4863);
          _5011 = ((((_4989 * _3705) * _4873) * _4984) + _4864);
        } else {
          _5003 = _4865;
          _5004 = _4866;
          _5005 = _4867;
          _5006 = _4868;
          _5007 = _4869;
          _5008 = _4870;
          _5009 = _4862;
          _5010 = _4863;
          _5011 = _4864;
        }
      }
    } else {
      if (_3725) {
        _4557 = dot(float3(_3511, _3512, _3513), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _4560 = _4557 + (_3507 - (_4557 * _3507));
        _4567 = (pow(_3508, 1.2f));
        _4568 = (pow(_3509, 1.2f));
        _4569 = (pow(_3510, 1.2f));
        _4575 = saturate(abs(dot(float3(_3700, _3701, _3702), float3(_985, _986, _987))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4584 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4575, _3521, saturate(sqrt(sqrt(_3511)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4587 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4575, _3521, saturate(sqrt(sqrt(_3512)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4590 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4575, _3521, saturate(sqrt(sqrt(_3513)))), 0.0f);
        _4599 = min(0.99f, _4584.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4600 = min(0.99f, _4587.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4601 = min(0.99f, _4590.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4602 = min(0.99f, _4584.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4603 = min(0.99f, _4587.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4604 = min(0.99f, _4590.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4605 = _4599 * _4599;
        _4606 = _4600 * _4600;
        _4607 = _4601 * _4601;
        _4608 = _4602 * _4602;
        _4609 = _4603 * _4603;
        _4610 = _4604 * _4604;
        _4611 = _4608 * _4602;
        _4612 = _4609 * _4603;
        _4613 = _4610 * _4604;
        _4614 = 1.0f - _4605;
        _4615 = 1.0f - _4606;
        _4616 = 1.0f - _4607;
        _4626 = _4614 * _4614;
        _4627 = _4615 * _4615;
        _4628 = _4616 * _4616;
        _4629 = _4626 * _4614;
        _4630 = _4627 * _4615;
        _4631 = _4628 * _4616;
        _4639 = min(max(_3521, 0.18f), 0.6f);
        _4640 = _4639 * _4639;
        _4641 = _4640 * 0.25f;
        _4642 = _4640 * 4.0f;
        _4644 = (_4600 + _4599) + _4601;
        _4645 = _4599 / _4644;
        _4646 = _4600 / _4644;
        _4647 = _4601 / _4644;
        _4648 = dot(float3(_4640, _4641, _4642), float3(_4645, _4646, _4647));
        _4649 = _4648 * _4648;
        _4653 = (asin(min(max(dot(float3(_985, _986, _987), float3(_1068, _1069, _1070)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_985, _986, _987), float3(_3700, _3701, _3702)), -1.0f), 1.0f))) * 0.5f;
        _4654 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4645, _4646, _4647));
        _4664 = _4654 * _4654;
        _4687 = (_4603 + _4602) + _4604;
        _4691 = dot(float3(_4640, _4641, _4642), float3((_4602 / _4687), (_4603 / _4687), (_4604 / _4687)));
        _4695 = sqrt((_4691 * _4691) + (_4649 * 2.0f));
        _4713 = (_4691 * 3.0f) + (_4648 * 2.0f);
        _4720 = (((_4611 + _4602) * ((_4605 * 0.7f) + 1.0f)) * _4695) / ((_4713 * _4611) + _4602);
        _4721 = (((_4612 + _4603) * ((_4606 * 0.7f) + 1.0f)) * _4695) / ((_4713 * _4612) + _4603);
        _4722 = (((_4613 + _4604) * ((_4607 * 0.7f) + 1.0f)) * _4695) / ((_4713 * _4613) + _4604);
        _4726 = _4653 - (((_4664 * (((_4605 * 4.0f) * _4608) + (_4626 * 2.0f))) * (1.0f - ((_4608 * 2.0f) / _4626))) / _4629);
        _4733 = _4653 - (((_4664 * (((_4606 * 4.0f) * _4609) + (_4627 * 2.0f))) * (1.0f - ((_4609 * 2.0f) / _4627))) / _4630);
        _4740 = _4653 - (((_4664 * (((_4607 * 4.0f) * _4610) + (_4628 * 2.0f))) * (1.0f - ((_4610 * 2.0f) / _4628))) / _4631);
        _4748 = (1.0f - _983) * 2.1f;
        _4769 = (_983 * 0.31830987f) * saturate(_3714);
        _4816 = _4567;
        _4817 = _4568;
        _4818 = _4569;
        _4819 = (((_4560 * _3703) * _4567) * ((((((_4611 * _4605) / _4629) + ((_4602 * _4605) / _4614)) * _4748) * exp2((((_4726 * _4726) * -0.5f) / ((_4720 * _4720) + _4649)) * 1.442695f)) + _4475));
        _4820 = (((_4560 * _3704) * _4568) * ((((((_4612 * _4606) / _4630) + ((_4603 * _4606) / _4615)) * _4748) * exp2((((_4733 * _4733) * -0.5f) / ((_4721 * _4721) + _4649)) * 1.442695f)) + _4476));
        _4821 = (((_4560 * _3705) * _4569) * ((((((_4613 * _4607) / _4631) + ((_4604 * _4607) / _4616)) * _4748) * exp2((((_4740 * _4740) * -0.5f) / ((_4722 * _4722) + _4649)) * 1.442695f)) + _4477));
        _4822 = (_4769 * _4567);
        _4823 = (_4769 * _4568);
        _4824 = (_4769 * _4569);
        _4849 = ((_4478 * _3703) * _4816);
        _4850 = ((_4479 * _3704) * _4817);
        _4851 = ((_4480 * _3705) * _4818);
        _4852 = (_4822 * _3703);
        _4853 = (_4823 * _3704);
        _4854 = (_4824 * _3705);
        _4855 = _4819;
        _4856 = _4820;
        _4857 = _4821;
        _4858 = _4816;
        _4859 = _4817;
        _4860 = _4818;
        if (_3665) {
          _4862 = _4849;
          _4863 = _4850;
          _4864 = _4851;
          _4865 = _4852;
          _4866 = _4853;
          _4867 = _4854;
          _4868 = _4855;
          _4869 = _4856;
          _4870 = _4857;
          _4871 = _4858;
          _4872 = _4859;
          _4873 = _4860;
          if ((_123 < 1000.0f) && (_3204 == 0.0h)) {
            if (!(abs(_2697) > 0.99f)) {
              _4881 = -0.0f - _2698;
              _4883 = rsqrt(dot(float3(_4881, 0.0f, _2696), float3(_4881, 0.0f, _2696)));  // [sem: invLength]
              _4887 = (_4883 * _4881);
              _4888 = (_4883 * _2696);
            } else {
              _4887 = 1.0f;
              _4888 = 0.0f;
            }
            _4890 = -0.0f - (_2697 * _4888);
            _4893 = (_4888 * _2696) - (_4887 * _2698);
            _4894 = _4887 * _2697;
            _4896 = rsqrt(dot(float3(_4890, _4893, _4894), float3(_4890, _4893, _4894)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _4904 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4887, 0.0f, _4888), float3(_3293, _3294, _3296)), dot(float3((_4896 * _4890), (_4893 * _4896), (_4896 * _4894)), float3(_3293, _3294, _3296))), 0.0f);
            _4908 = _4904.x + -0.5f;
            _4909 = _4904.y + -0.5f;
            _4910 = _4904.z + -0.5f;
            _4912 = rsqrt(dot(float3(_4908, _4909, _4910), float3(_4908, _4909, _4910)));  // [sem: invLength]
            _4916 = (_4908 * _4912) + _3594;
            _4917 = (_4909 * _4912) + _3595;
            _4918 = (_4910 * _4912) + _3596;
            _4920 = rsqrt(dot(float3(_4916, _4917, _4918), float3(_4916, _4917, _4918)));  // [sem: invLength]
            _4921 = _4916 * _4920;
            _4922 = _4917 * _4920;
            _4923 = _4918 * _4920;
            _4935 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _4936 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
            _4939 = saturate(_4935 * _4935);  // [sem: expr_sat]
            _4940 = saturate(_4936 * _4936);  // [sem: expr_sat]
            _4954 = dot(float3((-0.0f - _4921), (-0.0f - _4922), (-0.0f - _4923)), float3(_3700, _3701, _3702));
            _4956 = saturate(dot(float3(_4921, _4922, _4923), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
            _4958 = saturate(1.0f - _4473);  // [sem: expr_sat]
            _4959 = _4958 * _4958;
            _4961 = (_4959 * _4959) * _4958;
            _4977 = 1.0f - ((_4474 * _4474) * 0.9999f);
            _4984 = (max((((3.1830987e-05f / (_4977 * _4977)) * (0.5f / ((((_4956 * 0.9999f) + 0.0001f) * _4954) + (_4956 * ((_4954 * 0.9999f) + 0.0001f))))) * (lerp(_4961, 1.0f, 0.08f))), 0.0f) * saturate(_4954)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4921, _4922, _4923)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _4989 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4940 * _4940) * (3.0f - (_4940 * 2.0f)))) * (1.0f - ((_4939 * _4939) * (3.0f - (_4939 * 2.0f)))));
            _5003 = _4865;
            _5004 = _4866;
            _5005 = _4867;
            _5006 = _4868;
            _5007 = _4869;
            _5008 = _4870;
            _5009 = ((((_4989 * _3703) * _4871) * _4984) + _4862);
            _5010 = ((((_4989 * _3704) * _4872) * _4984) + _4863);
            _5011 = ((((_4989 * _3705) * _4873) * _4984) + _4864);
          } else {
            _5003 = _4865;
            _5004 = _4866;
            _5005 = _4867;
            _5006 = _4868;
            _5007 = _4869;
            _5008 = _4870;
            _5009 = _4862;
            _5010 = _4863;
            _5011 = _4864;
          }
        } else {
          _5003 = _4852;
          _5004 = _4853;
          _5005 = _4854;
          _5006 = _4855;
          _5007 = _4856;
          _5008 = _4857;
          _5009 = _4849;
          _5010 = _4850;
          _5011 = _4851;
        }
      } else {
        if (_3682) {
          if (_3561 == 97) {
            _4862 = ((_4478 * _3703) * _3508);
            _4863 = ((_4479 * _3704) * _3509);
            _4864 = ((_4480 * _3705) * _3510);
            _4865 = (_4495 * _3703);
            _4866 = (_4496 * _3704);
            _4867 = (_4497 * _3705);
            _4868 = _4475;
            _4869 = _4476;
            _4870 = _4477;
            _4871 = _3508;
            _4872 = _3509;
            _4873 = _3510;
            if ((_123 < 1000.0f) && (_3204 == 0.0h)) {
              if (!(abs(_2697) > 0.99f)) {
                _4881 = -0.0f - _2698;
                _4883 = rsqrt(dot(float3(_4881, 0.0f, _2696), float3(_4881, 0.0f, _2696)));  // [sem: invLength]
                _4887 = (_4883 * _4881);
                _4888 = (_4883 * _2696);
              } else {
                _4887 = 1.0f;
                _4888 = 0.0f;
              }
              _4890 = -0.0f - (_2697 * _4888);
              _4893 = (_4888 * _2696) - (_4887 * _2698);
              _4894 = _4887 * _2697;
              _4896 = rsqrt(dot(float3(_4890, _4893, _4894), float3(_4890, _4893, _4894)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4904 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4887, 0.0f, _4888), float3(_3293, _3294, _3296)), dot(float3((_4896 * _4890), (_4893 * _4896), (_4896 * _4894)), float3(_3293, _3294, _3296))), 0.0f);
              _4908 = _4904.x + -0.5f;
              _4909 = _4904.y + -0.5f;
              _4910 = _4904.z + -0.5f;
              _4912 = rsqrt(dot(float3(_4908, _4909, _4910), float3(_4908, _4909, _4910)));  // [sem: invLength]
              _4916 = (_4908 * _4912) + _3594;
              _4917 = (_4909 * _4912) + _3595;
              _4918 = (_4910 * _4912) + _3596;
              _4920 = rsqrt(dot(float3(_4916, _4917, _4918), float3(_4916, _4917, _4918)));  // [sem: invLength]
              _4921 = _4916 * _4920;
              _4922 = _4917 * _4920;
              _4923 = _4918 * _4920;
              _4935 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4936 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _4939 = saturate(_4935 * _4935);  // [sem: expr_sat]
              _4940 = saturate(_4936 * _4936);  // [sem: expr_sat]
              _4954 = dot(float3((-0.0f - _4921), (-0.0f - _4922), (-0.0f - _4923)), float3(_3700, _3701, _3702));
              _4956 = saturate(dot(float3(_4921, _4922, _4923), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
              _4958 = saturate(1.0f - _4473);  // [sem: expr_sat]
              _4959 = _4958 * _4958;
              _4961 = (_4959 * _4959) * _4958;
              _4977 = 1.0f - ((_4474 * _4474) * 0.9999f);
              _4984 = (max((((3.1830987e-05f / (_4977 * _4977)) * (0.5f / ((((_4956 * 0.9999f) + 0.0001f) * _4954) + (_4956 * ((_4954 * 0.9999f) + 0.0001f))))) * (lerp(_4961, 1.0f, 0.08f))), 0.0f) * saturate(_4954)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4921, _4922, _4923)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _4989 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4940 * _4940) * (3.0f - (_4940 * 2.0f)))) * (1.0f - ((_4939 * _4939) * (3.0f - (_4939 * 2.0f)))));
              _5003 = _4865;
              _5004 = _4866;
              _5005 = _4867;
              _5006 = _4868;
              _5007 = _4869;
              _5008 = _4870;
              _5009 = ((((_4989 * _3703) * _4871) * _4984) + _4862);
              _5010 = ((((_4989 * _3704) * _4872) * _4984) + _4863);
              _5011 = ((((_4989 * _3705) * _4873) * _4984) + _4864);
            } else {
              _5003 = _4865;
              _5004 = _4866;
              _5005 = _4867;
              _5006 = _4868;
              _5007 = _4869;
              _5008 = _4870;
              _5009 = _4862;
              _5010 = _4863;
              _5011 = _4864;
            }
          } else {
            if ((uint)((int)(_3561) + (int)(-105)) < (uint)2) {
              _4816 = _3508;
              _4817 = _3509;
              _4818 = _3510;
              _4819 = _4475;
              _4820 = _4476;
              _4821 = _4477;
              _4822 = _4495;
              _4823 = _4496;
              _4824 = _4497;
              _4849 = ((_4478 * _3703) * _4816);
              _4850 = ((_4479 * _3704) * _4817);
              _4851 = ((_4480 * _3705) * _4818);
              _4852 = (_4822 * _3703);
              _4853 = (_4823 * _3704);
              _4854 = (_4824 * _3705);
              _4855 = _4819;
              _4856 = _4820;
              _4857 = _4821;
              _4858 = _4816;
              _4859 = _4817;
              _4860 = _4818;
              if (_3665) {
                _4862 = _4849;
                _4863 = _4850;
                _4864 = _4851;
                _4865 = _4852;
                _4866 = _4853;
                _4867 = _4854;
                _4868 = _4855;
                _4869 = _4856;
                _4870 = _4857;
                _4871 = _4858;
                _4872 = _4859;
                _4873 = _4860;
                if ((_123 < 1000.0f) && (_3204 == 0.0h)) {
                  if (!(abs(_2697) > 0.99f)) {
                    _4881 = -0.0f - _2698;
                    _4883 = rsqrt(dot(float3(_4881, 0.0f, _2696), float3(_4881, 0.0f, _2696)));  // [sem: invLength]
                    _4887 = (_4883 * _4881);
                    _4888 = (_4883 * _2696);
                  } else {
                    _4887 = 1.0f;
                    _4888 = 0.0f;
                  }
                  _4890 = -0.0f - (_2697 * _4888);
                  _4893 = (_4888 * _2696) - (_4887 * _2698);
                  _4894 = _4887 * _2697;
                  _4896 = rsqrt(dot(float3(_4890, _4893, _4894), float3(_4890, _4893, _4894)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4904 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4887, 0.0f, _4888), float3(_3293, _3294, _3296)), dot(float3((_4896 * _4890), (_4893 * _4896), (_4896 * _4894)), float3(_3293, _3294, _3296))), 0.0f);
                  _4908 = _4904.x + -0.5f;
                  _4909 = _4904.y + -0.5f;
                  _4910 = _4904.z + -0.5f;
                  _4912 = rsqrt(dot(float3(_4908, _4909, _4910), float3(_4908, _4909, _4910)));  // [sem: invLength]
                  _4916 = (_4908 * _4912) + _3594;
                  _4917 = (_4909 * _4912) + _3595;
                  _4918 = (_4910 * _4912) + _3596;
                  _4920 = rsqrt(dot(float3(_4916, _4917, _4918), float3(_4916, _4917, _4918)));  // [sem: invLength]
                  _4921 = _4916 * _4920;
                  _4922 = _4917 * _4920;
                  _4923 = _4918 * _4920;
                  _4935 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4936 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4939 = saturate(_4935 * _4935);  // [sem: expr_sat]
                  _4940 = saturate(_4936 * _4936);  // [sem: expr_sat]
                  _4954 = dot(float3((-0.0f - _4921), (-0.0f - _4922), (-0.0f - _4923)), float3(_3700, _3701, _3702));
                  _4956 = saturate(dot(float3(_4921, _4922, _4923), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
                  _4958 = saturate(1.0f - _4473);  // [sem: expr_sat]
                  _4959 = _4958 * _4958;
                  _4961 = (_4959 * _4959) * _4958;
                  _4977 = 1.0f - ((_4474 * _4474) * 0.9999f);
                  _4984 = (max((((3.1830987e-05f / (_4977 * _4977)) * (0.5f / ((((_4956 * 0.9999f) + 0.0001f) * _4954) + (_4956 * ((_4954 * 0.9999f) + 0.0001f))))) * (lerp(_4961, 1.0f, 0.08f))), 0.0f) * saturate(_4954)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4921, _4922, _4923)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _4989 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4940 * _4940) * (3.0f - (_4940 * 2.0f)))) * (1.0f - ((_4939 * _4939) * (3.0f - (_4939 * 2.0f)))));
                  _5003 = _4865;
                  _5004 = _4866;
                  _5005 = _4867;
                  _5006 = _4868;
                  _5007 = _4869;
                  _5008 = _4870;
                  _5009 = ((((_4989 * _3703) * _4871) * _4984) + _4862);
                  _5010 = ((((_4989 * _3704) * _4872) * _4984) + _4863);
                  _5011 = ((((_4989 * _3705) * _4873) * _4984) + _4864);
                } else {
                  _5003 = _4865;
                  _5004 = _4866;
                  _5005 = _4867;
                  _5006 = _4868;
                  _5007 = _4869;
                  _5008 = _4870;
                  _5009 = _4862;
                  _5010 = _4863;
                  _5011 = _4864;
                }
              } else {
                _5003 = _4852;
                _5004 = _4853;
                _5005 = _4854;
                _5006 = _4855;
                _5007 = _4856;
                _5008 = _4857;
                _5009 = _4849;
                _5010 = _4850;
                _5011 = _4851;
              }
            } else {
              if (!(_3688 >= 999.9f)) {
                _4800 = ((max(0.002f, _3688) * 0.4f) / ((_3560 * 100.0f) + 0.1f));
              } else {
                _4800 = 1000.0f;
              }
              _4801 = _4800 * _4800;
              _4811 = (((_3560 * 0.25f) * (0.022082746f / (_4499 * _4499))) * max(0.0f, (0.3f - _3714))) * ((exp2(_4801 * -0.48089835f) * 3.0f) + exp2(_4801 * -1.442695f));
              _4835 = (_4811 + _4495);
              _4836 = (_4811 + _4496);
              _4837 = (_4811 + _4497);
              _4838 = _4835 * _3703;
              _4839 = _4836 * _3704;
              _4840 = _4837 * _3705;
              _4842 = (_4478 * _3703) * _3508;
              _4844 = (_4479 * _3704) * _3509;
              _4846 = (_4480 * _3705) * _3510;
              bool __branch_chain_4834;
              if (_3561 == 97) {
                _4862 = _4842;
                _4863 = _4844;
                _4864 = _4846;
                _4865 = _4838;
                _4866 = _4839;
                _4867 = _4840;
                _4868 = _4475;
                _4869 = _4476;
                _4870 = _4477;
                _4871 = _3508;
                _4872 = _3509;
                _4873 = _3510;
                __branch_chain_4834 = true;
              } else {
                _4849 = _4842;
                _4850 = _4844;
                _4851 = _4846;
                _4852 = _4838;
                _4853 = _4839;
                _4854 = _4840;
                _4855 = _4475;
                _4856 = _4476;
                _4857 = _4477;
                _4858 = _3508;
                _4859 = _3509;
                _4860 = _3510;
                if (_3665) {
                  _4862 = _4849;
                  _4863 = _4850;
                  _4864 = _4851;
                  _4865 = _4852;
                  _4866 = _4853;
                  _4867 = _4854;
                  _4868 = _4855;
                  _4869 = _4856;
                  _4870 = _4857;
                  _4871 = _4858;
                  _4872 = _4859;
                  _4873 = _4860;
                  __branch_chain_4834 = true;
                } else {
                  _5003 = _4852;
                  _5004 = _4853;
                  _5005 = _4854;
                  _5006 = _4855;
                  _5007 = _4856;
                  _5008 = _4857;
                  _5009 = _4849;
                  _5010 = _4850;
                  _5011 = _4851;
                  __branch_chain_4834 = false;
                }
              }
              if (__branch_chain_4834) {
                if ((_123 < 1000.0f) && (_3204 == 0.0h)) {
                  if (!(abs(_2697) > 0.99f)) {
                    _4881 = -0.0f - _2698;
                    _4883 = rsqrt(dot(float3(_4881, 0.0f, _2696), float3(_4881, 0.0f, _2696)));  // [sem: invLength]
                    _4887 = (_4883 * _4881);
                    _4888 = (_4883 * _2696);
                  } else {
                    _4887 = 1.0f;
                    _4888 = 0.0f;
                  }
                  _4890 = -0.0f - (_2697 * _4888);
                  _4893 = (_4888 * _2696) - (_4887 * _2698);
                  _4894 = _4887 * _2697;
                  _4896 = rsqrt(dot(float3(_4890, _4893, _4894), float3(_4890, _4893, _4894)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4904 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4887, 0.0f, _4888), float3(_3293, _3294, _3296)), dot(float3((_4896 * _4890), (_4893 * _4896), (_4896 * _4894)), float3(_3293, _3294, _3296))), 0.0f);
                  _4908 = _4904.x + -0.5f;
                  _4909 = _4904.y + -0.5f;
                  _4910 = _4904.z + -0.5f;
                  _4912 = rsqrt(dot(float3(_4908, _4909, _4910), float3(_4908, _4909, _4910)));  // [sem: invLength]
                  _4916 = (_4908 * _4912) + _3594;
                  _4917 = (_4909 * _4912) + _3595;
                  _4918 = (_4910 * _4912) + _3596;
                  _4920 = rsqrt(dot(float3(_4916, _4917, _4918), float3(_4916, _4917, _4918)));  // [sem: invLength]
                  _4921 = _4916 * _4920;
                  _4922 = _4917 * _4920;
                  _4923 = _4918 * _4920;
                  _4935 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4936 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4939 = saturate(_4935 * _4935);  // [sem: expr_sat]
                  _4940 = saturate(_4936 * _4936);  // [sem: expr_sat]
                  _4954 = dot(float3((-0.0f - _4921), (-0.0f - _4922), (-0.0f - _4923)), float3(_3700, _3701, _3702));
                  _4956 = saturate(dot(float3(_4921, _4922, _4923), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
                  _4958 = saturate(1.0f - _4473);  // [sem: expr_sat]
                  _4959 = _4958 * _4958;
                  _4961 = (_4959 * _4959) * _4958;
                  _4977 = 1.0f - ((_4474 * _4474) * 0.9999f);
                  _4984 = (max((((3.1830987e-05f / (_4977 * _4977)) * (0.5f / ((((_4956 * 0.9999f) + 0.0001f) * _4954) + (_4956 * ((_4954 * 0.9999f) + 0.0001f))))) * (lerp(_4961, 1.0f, 0.08f))), 0.0f) * saturate(_4954)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4921, _4922, _4923)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _4989 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4940 * _4940) * (3.0f - (_4940 * 2.0f)))) * (1.0f - ((_4939 * _4939) * (3.0f - (_4939 * 2.0f)))));
                  _5003 = _4865;
                  _5004 = _4866;
                  _5005 = _4867;
                  _5006 = _4868;
                  _5007 = _4869;
                  _5008 = _4870;
                  _5009 = ((((_4989 * _3703) * _4871) * _4984) + _4862);
                  _5010 = ((((_4989 * _3704) * _4872) * _4984) + _4863);
                  _5011 = ((((_4989 * _3705) * _4873) * _4984) + _4864);
                } else {
                  _5003 = _4865;
                  _5004 = _4866;
                  _5005 = _4867;
                  _5006 = _4868;
                  _5007 = _4869;
                  _5008 = _4870;
                  _5009 = _4862;
                  _5010 = _4863;
                  _5011 = _4864;
                }
              }
            }
          }
        } else {
          _4835 = _4495;
          _4836 = _4496;
          _4837 = _4497;
          _4838 = _4835 * _3703;
          _4839 = _4836 * _3704;
          _4840 = _4837 * _3705;
          _4842 = (_4478 * _3703) * _3508;
          _4844 = (_4479 * _3704) * _3509;
          _4846 = (_4480 * _3705) * _3510;
          bool __branch_chain_4834;
          if (_3561 == 97) {
            _4862 = _4842;
            _4863 = _4844;
            _4864 = _4846;
            _4865 = _4838;
            _4866 = _4839;
            _4867 = _4840;
            _4868 = _4475;
            _4869 = _4476;
            _4870 = _4477;
            _4871 = _3508;
            _4872 = _3509;
            _4873 = _3510;
            __branch_chain_4834 = true;
          } else {
            _4849 = _4842;
            _4850 = _4844;
            _4851 = _4846;
            _4852 = _4838;
            _4853 = _4839;
            _4854 = _4840;
            _4855 = _4475;
            _4856 = _4476;
            _4857 = _4477;
            _4858 = _3508;
            _4859 = _3509;
            _4860 = _3510;
            if (_3665) {
              _4862 = _4849;
              _4863 = _4850;
              _4864 = _4851;
              _4865 = _4852;
              _4866 = _4853;
              _4867 = _4854;
              _4868 = _4855;
              _4869 = _4856;
              _4870 = _4857;
              _4871 = _4858;
              _4872 = _4859;
              _4873 = _4860;
              __branch_chain_4834 = true;
            } else {
              _5003 = _4852;
              _5004 = _4853;
              _5005 = _4854;
              _5006 = _4855;
              _5007 = _4856;
              _5008 = _4857;
              _5009 = _4849;
              _5010 = _4850;
              _5011 = _4851;
              __branch_chain_4834 = false;
            }
          }
          if (__branch_chain_4834) {
            if ((_123 < 1000.0f) && (_3204 == 0.0h)) {
              if (!(abs(_2697) > 0.99f)) {
                _4881 = -0.0f - _2698;
                _4883 = rsqrt(dot(float3(_4881, 0.0f, _2696), float3(_4881, 0.0f, _2696)));  // [sem: invLength]
                _4887 = (_4883 * _4881);
                _4888 = (_4883 * _2696);
              } else {
                _4887 = 1.0f;
                _4888 = 0.0f;
              }
              _4890 = -0.0f - (_2697 * _4888);
              _4893 = (_4888 * _2696) - (_4887 * _2698);
              _4894 = _4887 * _2697;
              _4896 = rsqrt(dot(float3(_4890, _4893, _4894), float3(_4890, _4893, _4894)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4904 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4887, 0.0f, _4888), float3(_3293, _3294, _3296)), dot(float3((_4896 * _4890), (_4893 * _4896), (_4896 * _4894)), float3(_3293, _3294, _3296))), 0.0f);
              _4908 = _4904.x + -0.5f;
              _4909 = _4904.y + -0.5f;
              _4910 = _4904.z + -0.5f;
              _4912 = rsqrt(dot(float3(_4908, _4909, _4910), float3(_4908, _4909, _4910)));  // [sem: invLength]
              _4916 = (_4908 * _4912) + _3594;
              _4917 = (_4909 * _4912) + _3595;
              _4918 = (_4910 * _4912) + _3596;
              _4920 = rsqrt(dot(float3(_4916, _4917, _4918), float3(_4916, _4917, _4918)));  // [sem: invLength]
              _4921 = _4916 * _4920;
              _4922 = _4917 * _4920;
              _4923 = _4918 * _4920;
              _4935 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4936 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _4939 = saturate(_4935 * _4935);  // [sem: expr_sat]
              _4940 = saturate(_4936 * _4936);  // [sem: expr_sat]
              _4954 = dot(float3((-0.0f - _4921), (-0.0f - _4922), (-0.0f - _4923)), float3(_3700, _3701, _3702));
              _4956 = saturate(dot(float3(_4921, _4922, _4923), float3(_1068, _1069, _1070)));  // [sem: expr_sat]
              _4958 = saturate(1.0f - _4473);  // [sem: expr_sat]
              _4959 = _4958 * _4958;
              _4961 = (_4959 * _4959) * _4958;
              _4977 = 1.0f - ((_4474 * _4474) * 0.9999f);
              _4984 = (max((((3.1830987e-05f / (_4977 * _4977)) * (0.5f / ((((_4956 * 0.9999f) + 0.0001f) * _4954) + (_4956 * ((_4954 * 0.9999f) + 0.0001f))))) * (lerp(_4961, 1.0f, 0.08f))), 0.0f) * saturate(_4954)) + (exp2(log2(saturate(dot(float3(_1068, _1069, _1070), float3(_4921, _4922, _4923)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _4989 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_4940 * _4940) * (3.0f - (_4940 * 2.0f)))) * (1.0f - ((_4939 * _4939) * (3.0f - (_4939 * 2.0f)))));
              _5003 = _4865;
              _5004 = _4866;
              _5005 = _4867;
              _5006 = _4868;
              _5007 = _4869;
              _5008 = _4870;
              _5009 = ((((_4989 * _3703) * _4871) * _4984) + _4862);
              _5010 = ((((_4989 * _3704) * _4872) * _4984) + _4863);
              _5011 = ((((_4989 * _3705) * _4873) * _4984) + _4864);
            } else {
              _5003 = _4865;
              _5004 = _4866;
              _5005 = _4867;
              _5006 = _4868;
              _5007 = _4869;
              _5008 = _4870;
              _5009 = _4862;
              _5010 = _4863;
              _5011 = _4864;
            }
          }
        }
      }
    }
    _5018 = _5003 + _3205;
    _5019 = _5004 + _3206;
    _5020 = _5005 + _3207;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5018 += _rndx_foliageTransR;
    _5019 += _rndx_foliageTransG;
    _5020 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5023 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5023)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5023)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5018)), (half)(half(_5019)), (half)(half(_5020)), 1.0f);
    }
    _5038 = ((uint)(_3561 & 24) > (uint)23);
    if (_3633) {
      _5055 = saturate(exp2((_3628 * _3628) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5055 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1059), 1.0f);  // [sem: expr_sat]
    }
    _5070 = select(_3630, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5055) * select((_187 && _5038), (1.0f - _1059), 1.0f)));
    _5074 = min(60000.0f, (_5070 * (((_2915 * _2652) * _2920) - min(0.0f, (-0.0f - _5009)))));
    _5075 = min(60000.0f, (_5070 * (((_2916 * _2653) * _2920) - min(0.0f, (-0.0f - _5010)))));
    _5076 = min(60000.0f, (_5070 * (((_2917 * _2654) * _2920) - min(0.0f, (-0.0f - _5011)))));
    _5079 = 1.0f - _renderParams.x;
    _5086 = half((_renderParams.x * _3511) + _5079);
    _5087 = half((_renderParams.x * _3512) + _5079);
    _5088 = half((_renderParams.x * _3513) + _5079);
    if (_3630 && (_renderParams2.x == 0.0f)) {
      _5104 = (half)(exp2((half)((half)(log2(_5086)) * 0.5h)));
      _5105 = (half)(exp2((half)((half)(log2(_5087)) * 0.5h)));
      _5106 = (half)(exp2((half)((half)(log2(_5088)) * 0.5h)));
    } else {
      _5104 = _5086;
      _5105 = _5087;
      _5106 = _5088;
    }
    _5111 = select(((_3629 == 54) || ((_3561 & -5) == 33)), 0.0f, _3204);
    _5112 = float(_5104);
    _5113 = float(_5105);
    _5114 = float(_5106);
    if (_3602) {
      _5121 = saturate(((_5113 + _5112) + _5114) * 1.2f);  // [sem: expr_sat]
    } else {
      _5121 = 1.0f;  // [sem: expr_sat]
    }
    _5122 = float(_5111);
    _5128 = (0.7f / min(max(max(max(_5112, _5113), _5114), 0.01f), 0.7f)) * _5121;
    _5135 = ((_5128 * _5112) + -0.04f) * _5122;
    _5136 = ((_5128 * _5113) + -0.04f) * _5122;
    _5137 = ((_5128 * _5114) + -0.04f) * _5122;
    _5138 = _5135 + 0.04f;
    _5139 = _5136 + 0.04f;
    _5140 = _5137 + 0.04f;
    if (_3659 || (_3724 || (_3723 || ((_3561 == 33) || (_3561 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5152 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1076), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _5156 = _5152.x;
      _5157 = _5152.y;
    } else {
      _5156 = _2913;
      _5157 = _2914;
    }
    _5161 = (_5156 * _5138) + _5157;
    _5162 = (_5156 * _5139) + _5157;
    _5163 = (_5156 * _5140) + _5157;
    _5165 = (1.0f - _5156) - _5157;
    _5172 = ((0.96f - _5135) * 0.04761905f) + _5138;
    _5173 = ((0.96f - _5136) * 0.04761905f) + _5139;
    _5174 = ((0.96f - _5137) * 0.04761905f) + _5140;
    _5191 = saturate(1.0f - _3199);  // [sem: expr_sat]
    _5192 = (((_5161 * _5172) / (1.0f - (_5165 * _5172))) * _5165) * _5191;
    _5193 = (((_5162 * _5173) / (1.0f - (_5165 * _5173))) * _5165) * _5191;
    _5194 = (((_5163 * _5174) / (1.0f - (_5165 * _5174))) * _5165) * _5191;
    _5205 = float(1.0h - _5111);
    _5215 = half(((_5112 * _5205) * saturate((1.0f - _5161) - _5192)) + _5192);
    _5216 = half(((_5113 * _5205) * saturate((1.0f - _5162) - _5193)) + _5193);
    _5217 = half(((_5114 * _5205) * saturate((1.0f - _5163) - _5194)) + _5194);
    _5219 = float(_5215);
    _5220 = float(_5216);
    _5221 = float(_5217);
    if (_3561 == 65) {
      _5225 = max(1e-06f, _exposure2.x);
      _5233 = ((pow(_3717, 16.0f)) * 50.265484f) / (((_5225 * _5225) * 1e+06f) + 1.0f);
      _5250 = (((((_5219 * _5018) * _5233) - _5018) * _1025) + _5018);
      _5251 = (((((_5220 * _5019) * _5233) - _5019) * _1025) + _5019);
      _5252 = (((((_5221 * _5020) * _5233) - _5020) * _1025) + _5020);
    } else {
      _5250 = _5018;
      _5251 = _5019;
      _5252 = _5020;
    }
    _5257 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x) * 0.31830987f;
    _5267 = (min(65535.0f, _5006) + _3208) + (((_5257 * _3499) + _5250) * _5219);
    _5268 = (min(65535.0f, _5007) + _3209) + (((_5257 * _3500) + _5251) * _5220);
    _5269 = (min(65535.0f, _5008) + _3210) + (((_5257 * _3501) + _5252) * _5221);
    _5298 = exp2((saturate(_449) * 20.0f) + -8.0f) + -0.00390625f;
    _5299 = _5298 * select((_446 < 0.04045f), (_446 * 0.07739938f), exp2(log2((_446 + 0.055f) * 0.94786733f) * 2.4f));
    _5300 = _5298 * select((_447 < 0.04045f), (_447 * 0.07739938f), exp2(log2((_447 + 0.055f) * 0.94786733f) * 2.4f));
    _5301 = _5298 * select((_448 < 0.04045f), (_448 * 0.07739938f), exp2(log2((_448 + 0.055f) * 0.94786733f) * 2.4f));
    _5314 = ((_5299 * 0.61312f) + (_5300 * 0.33951f)) + (_5301 * 0.04737f);
    _5315 = ((_5299 * 0.0702f) + (_5300 * 0.91636f)) + (_5301 * 0.01345f);
    _5316 = ((_5299 * 0.02062f) + (_5300 * 0.10958f)) + (_5301 * 0.8698f);
    if (_374) {
      _5322 = (_5314 + _5267);
      _5323 = (_5315 + _5268);
      _5324 = (_5316 + _5269);
    } else {
      _5322 = _5267;
      _5323 = _5268;
      _5324 = _5269;
    }
    _5328 = _5322 + (_5074 * _5122);
    _5329 = _5323 + (_5075 * _5122);
    _5330 = _5324 + (_5076 * _5122);
    if (!(((_131 || _133) || _135) || _137)) {
      _5332 = QuadReadLaneAt(_5328, 0);
      _5333 = QuadReadLaneAt(_5329, 0);
      _5334 = QuadReadLaneAt(_5330, 0);
      _5335 = QuadReadLaneAt(_5328, 1);
      _5336 = QuadReadLaneAt(_5329, 1);
      _5337 = QuadReadLaneAt(_5330, 1);
      _5341 = QuadReadLaneAt(_5328, 2);
      _5342 = QuadReadLaneAt(_5329, 2);
      _5343 = QuadReadLaneAt(_5330, 2);
      _5347 = QuadReadLaneAt(_5328, 3);
      _5348 = QuadReadLaneAt(_5329, 3);
      _5349 = QuadReadLaneAt(_5330, 3);
      _5357 = ((((_5335 + _5332) + _5341) + _5347) * 0.25f);
      _5358 = ((((_5336 + _5333) + _5342) + _5348) * 0.25f);
      _5359 = ((((_5337 + _5334) + _5343) + _5349) * 0.25f);
    } else {
      _5357 = _5328;
      _5358 = _5329;
      _5359 = _5330;
    }
    [branch]
    if ((((int)(_103) | (int)(_101)) & 1) == 0) {
      _5364 = dot(float3(_5357, _5358, _5359), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _5357), min(60000.0f, _5358), min(60000.0f, _5359), min(60000.0f, select((_1659 != 0), (-0.0f - _5364), _5364)));
    }
    if (_5038) {
      _5385 = ((_5111 == 0.0h) && (((_5215 < 0.010002136h) && (_5216 < 0.010002136h)) && (_5217 < 0.010002136h)));
    } else {
      _5385 = false;
    }
    if ((_5038 || ((_3561 == 96) || (_3724 || ((_3561 & -4) == 64)))) || ((_123 <= 10.0f) && _3659)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5074)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5075)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5076)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2666)))))));
      _5418 = _5322;
      _5419 = _5323;
      _5420 = _5324;
    } else {
      _5418 = (_5322 + _5074);
      _5419 = (_5323 + _5075);
      _5420 = (_5324 + _5076);
    }
    if (_374 && ((uint)((int)(_3561) + (int)(-52)) > (uint)15)) {
      _5425 = dot(float3(_5314, _5315, _5316), float3(0.212671f, 0.71516f, 0.072169f));
      _5429 = max((max(_5425, 1.0f) / max(_5425, 0.1f)), 0.0f);
      _5440 = ((_5418 - _5314) + (_5429 * _5314));
      _5441 = ((_5419 - _5315) + (_5429 * _5315));
      _5442 = ((_5420 - _5316) + (_5429 * _5316));
    } else {
      _5440 = _5418;
      _5441 = _5419;
      _5442 = _5420;
    }
    _5443 = min(60000.0f, _5440);
    _5444 = min(60000.0f, _5441);
    _5445 = min(60000.0f, _5442);
    if (!_128) {
      [branch]
      if (_5385) {
        _5450 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _5451 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _5452 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _5457 = (_5450 + _5443);
        _5458 = (_5451 + _5444);
        _5459 = (_5452 + _5445);
      } else {
        _5457 = _5443;
        _5458 = _5444;
        _5459 = _5445;
      }
      if (!(_renderParams.y == 0.0f)) {
        _5468 = dot(float3(_5457, _5458, _5459), float3(0.212671f, 0.71516f, 0.072169f));
        _5469 = min((max(0.01f, _exposure3.w) * 4096.0f), _5468);
        _5473 = max(1e-09f, _5468);
        _5478 = ((_5469 * _5457) / _5473);
        _5479 = ((_5469 * _5458) / _5473);
        _5480 = ((_5469 * _5459) / _5473);
      } else {
        _5478 = _5457;
        _5479 = _5458;
        _5480 = _5459;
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
        _5478 *= _rndx_ao;
        _5479 *= _rndx_ao;
        _5480 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_5478, _5479, _5480, 1.0f);
    }
  }
}
