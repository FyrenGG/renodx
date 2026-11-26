// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "diffuse_brdf.hlsli"
#include "foliage_common.hlsli"
#include "purkinje_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t136, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t137, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t138, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t37, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t228, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t154, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t56, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t107, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t151, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t158, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t65, space36);

Texture2D<half4> __3__36__0__0__g_sceneDiffuse : register(t188, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t189, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t66, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t190, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t67, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t68, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t70, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t57, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t74, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t75, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t59, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

Texture2D<float> __3__36__0__0__g_caustic : register(t78, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t16, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t26, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t61, space36);

Texture2D<float3> __3__36__0__0__g_glareSourceSpecularPrev : register(t84, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u17, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u9, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u10, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u11, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u13, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u14, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u23, space38);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b46, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b42, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b26, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b45, space35) {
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

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b34, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
};

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b29, space35) {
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
  // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
  // Description: Declares per-invocation foliage transmission accumulators at main-function scope before the structurally consolidated lighting branches. The hook leaves them at zero when disabled, making the later add-back exactly neutral.
  float _rndx_foliageTransR = 0.0f;
  float _rndx_foliageTransG = 0.0f;
  float _rndx_foliageTransB = 0.0f;
  // RenoDX: <<< [Patch: FoliageTransmission]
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
  half _528;
  float _529;
  float _538;
  float _557;
  float _558;
  float _565;
  half _566;
  float _567;
  float _568;
  float _569;
  float _571;
  half _572;
  float _573;
  float _574;
  float _575;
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
  bool _969;
  bool _972;
  bool _973;
  float _991;
  float _1002;
  float _1003;
  half _1013;
  half _1014;
  half _1015;
  half _1016;
  half _1017;
  float _1018;
  float _1019;
  float _1031;
  bool _1054;
  float _1063;
  float _1104;
  float _1105;
  float _1196;
  float _1274;
  float _1455;
  float _1456;
  float _1457;
  float _1458;
  int _1459;
  float _1622;
  int _1623;
  float _1680;
  float _1720;
  float _1807;
  float _1808;
  float _1809;
  float _1810;
  float _1812;
  float _1813;
  float _1814;
  float _1815;
  float _1819;
  float _1820;
  float _1821;
  float _1822;
  float _1823;
  float _1849;
  half _1875;
  bool _1888;
  half _1931;
  int _1932;
  float _1933;
  float _1934;
  float _1935;
  float _1953;
  float _2057;
  float _2076;
  float _2080;
  float _2104;
  float _2210;
  bool _2211;
  float _2212;
  float _2229;
  float _2238;
  float _2255;
  float _2370;
  int _2371;
  int _2372;
  float _2373;
  float _2374;
  float _2375;
  float _2376;
  float _2541;
  float _2542;
  float _2543;
  float _2544;
  float _2617;
  float _2630;
  float _2631;
  float _2632;
  float _2686;
  float _2687;
  float _2751;
  float _2752;
  float _2753;
  float _2822;
  float _2823;
  float _2824;
  float _2839;
  float _2840;
  float _2841;
  float _2842;
  float _2843;
  bool _2905;
  bool _2906;
  float _2944;
  float _2945;
  float _2946;
  float _2947;
  float _3013;
  float _3016;
  float _3017;
  float _3018;
  float _3019;
  float _3054;
  float _3055;
  float _3056;
  float _3071;
  float _3072;
  float _3073;
  float _3074;
  float _3103;
  float _3104;
  float _3105;
  float _3106;
  float _3107;
  half _3114;
  half _3115;
  half _3116;
  half _3117;
  half _3118;
  float _3119;
  float _3125;
  half _3126;
  half _3127;
  half _3128;
  half _3129;
  half _3130;
  float _3131;
  float _3132;
  float _3133;
  float _3134;
  float _3135;
  float _3136;
  half _3173;
  half _3174;
  half _3175;
  float _3190;
  float _3191;
  float _3192;
  float _3216;
  float _3250;
  float _3274;
  float _3339;
  float _3437;
  float _3438;
  float _3439;
  bool _3507;
  bool _3528;
  bool _3530;
  bool _3531;
  float _3554;
  int _3555;
  float _3556;
  float _3557;
  float _3558;
  float _3559;
  float _3606;
  float _3607;
  float _3644;
  float _3651;
  float _3652;
  float _3653;
  bool _3677;
  bool _3680;
  bool _3681;
  float _3698;
  float _3699;
  float _3700;
  float _3740;
  float _3882;
  float _4048;
  float _4049;
  float _4050;
  float _4051;
  float _4052;
  float _4053;
  float _4054;
  float _4055;
  float _4056;
  float _4228;
  float _4229;
  float _4230;
  float _4231;
  float _4232;
  float _4233;
  float _4234;
  float _4235;
  float _4236;
  float _4326;
  float _4327;
  float _4328;
  float _4367;
  float _4368;
  float _4369;
  float _4372;
  float _4373;
  float _4374;
  float _4400;
  float _4401;
  float _4402;
  float _4403;
  float _4404;
  float _4405;
  float _4473;
  float _4474;
  float _4475;
  float _4476;
  float _4477;
  float _4478;
  float _4479;
  float _4480;
  float _4512;
  float _4513;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4518;
  float _4519;
  float _4520;
  float _4521;
  float _4522;
  float _4534;
  float _4535;
  float _4536;
  float _4548;
  float _4549;
  float _4550;
  float _4853;
  float _4869;
  float _4870;
  float _4871;
  float _4872;
  float _4873;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4888;
  float _4889;
  float _4890;
  float _4902;
  float _4903;
  float _4904;
  float _4905;
  float _4906;
  float _4907;
  float _4908;
  float _4909;
  float _4910;
  float _4911;
  float _4912;
  float _4913;
  float _4915;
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
  float _4940;
  float _4941;
  float _5056;
  float _5057;
  float _5058;
  float _5059;
  float _5060;
  float _5061;
  float _5062;
  float _5063;
  float _5064;
  float _5108;
  float _5145;
  float _5146;
  float _5147;
  float _5312;
  float _5313;
  float _5314;
  float _5315;
  float _5316;
  float _5317;
  float _5334;
  half _5395;
  float _5396;
  float _5434;
  float _5435;
  float _5530;
  float _5531;
  float _5532;
  bool _5559;
  half _5560;
  half _5561;
  half _5562;
  float _5624;
  float _5625;
  float _5626;
  float _5665;
  float _5666;
  float _5667;
  float _5710;
  float _5711;
  float _5712;
  float _5835;
  float _5836;
  float _5837;
  bool _5849;
  float _5888;
  float _5889;
  float _5890;
  float _5910;
  float _5911;
  float _5912;
  float _5927;
  float _5928;
  float _5929;
  float _5948;
  float _5949;
  float _5950;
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
  bool _966;
  bool _978;
  bool _979;
  float _982;
  bool _984;
  bool _986;
  uint _993;
  half _1004;
  bool _1008;
  int _1020;
  bool _1021;
  bool _1022;
  bool _1023;
  float _1024;
  float _1025;
  float _1026;
  float _1027;
  float _1032;
  int _1033;
  bool _1034;
  float _1065;
  float _1066;
  float _1067;
  float _1069;
  float _1070;
  float _1071;
  float _1073;
  float _1074;
  float _1075;
  float _1077;
  float _1078;
  float _1079;
  float _1091;
  float2 _1098;
  float _1107;
  float _1109;
  float _1110;
  float _1111;
  float _1112;
  float _1113;
  float _1121;
  float _1123;
  float _1124;
  float _1127;
  float _1128;
  int _1131;
  int _1132;
  float _1133;
  float _1134;
  float _1137;
  float _1138;
  float _1139;
  float _1140;
  int4 _1143;
  int _1166;
  float _1187;
  float _1188;
  float _1189;
  float _1191;
  float _1192;
  float _1193;
  float _1202;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1211;
  float _1228;
  float _1229;
  float _1232;
  bool _1247;
  float _1249;
  float _1251;
  bool _1255;
  float _1258;
  float _1259;
  float _1260;
  float _1280;
  float _1282;
  float _1287;
  float _1288;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1296;
  float _1309;
  float _1310;
  float _1311;
  float _1312;
  int _1314;
  int _1315;
  int _1316;
  int _1317;
  bool _1339;
  int _1341;
  bool _1343;
  int _1345;
  bool _1347;
  int _1349;
  bool _1351;
  bool _1364;
  bool _1366;
  bool _1375;
  bool _1397;
  int4 _1461;
  float _1480;
  float _1481;
  float _1482;
  float _1484;
  float _1489;
  float _1504;
  float _1505;
  float _1506;
  float _1508;
  float _1513;
  float _1528;
  float _1529;
  float _1530;
  float _1532;
  float _1537;
  float _1552;
  float _1553;
  float _1554;
  float _1556;
  float _1561;
  float _1564;
  float _1581;
  float _1582;
  float _1583;
  float _1584;
  float _1589;
  float _1591;
  float _1593;
  float _1595;
  float _1597;
  float _1598;
  float _1599;
  float _1600;
  int _1603;
  int _1604;
  int _1612;
  int _1614;
  float _1625;
  float _1627;
  float _1630;
  float _1633;
  uint _1634;
  half4 _1636;
  uint _1641;
  half4 _1642;
  half4 _1647;
  half4 _1652;
  float _1657;
  float _1666;
  float _1671;
  float _1682;
  float _1684;
  bool _1685;
  float _1686;
  float4 _1689;
  float _1694;
  float _1697;
  float _1699;
  float _1700;
  float _1701;
  float _1702;
  float _1715;
  float _1761;
  float _1762;
  float _1763;
  float _1779;
  float _1780;
  float _1781;
  float _1786;
  float _1802;
  float _1830;
  float _1831;
  float _1832;
  float _1840;
  float _1841;
  float _1842;
  float _1850;
  float _1856;
  float _1866;
  float _1867;
  float _1868;
  float _1870;
  float _1876;
  bool _1880;
  bool _1890;
  half _1893;
  uint _1916;
  int _1918;
  float4 _1925;
  float _1926;
  float _1927;
  float _1936;
  float _1937;
  float _1941;
  float _1944;
  float _1956;
  float _1957;
  float _1959;
  float _1960;
  float _1961;
  float _1963;
  float _1964;
  float _1965;
  float _1967;
  float _1968;
  float _1969;
  float _1971;
  float _1972;
  float _1973;
  float _1975;
  float _1979;
  float _1983;
  float _1985;
  float _1993;
  float _1994;
  float _1995;
  float _1996;
  float _1997;
  float _1998;
  float _1999;
  float _2006;
  int _2008;
  bool _2011;
  float _2013;
  float _2014;
  float _2015;
  float _2016;
  float _2017;
  float _2019;
  float _2022;
  float _2048;
  float _2059;
  float _2065;
  float _2082;
  float _2086;
  float _2090;
  float _2105;
  float _2106;
  float _2119;
  float _2120;
  float _2121;
  float _2122;
  float _2139;
  float _2140;
  float _2141;
  float _2142;
  float _2162;
  float _2178;
  float _2180;
  float _2196;
  float _2213;
  float _2214;
  bool _2216;
  float _2234;
  float _2248;
  float _2256;
  bool _2258;
  float _2265;
  float _2266;
  float _2269;
  float _2270;
  int _2273;
  int _2274;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2287;
  float _2290;
  int4 _2306;
  int _2313;
  float _2342;
  float _2343;
  float _2344;
  float _2345;
  uint _2377;
  half4 _2379;
  float _2385;
  uint _2386;
  half4 _2387;
  float _2393;
  half4 _2394;
  float _2400;
  half4 _2401;
  float _2407;
  float _2476;
  float _2478;
  float _2480;
  float _2482;
  float _2483;
  float _2492;
  float _2499;
  float _2500;
  float _2502;
  float _2509;
  float _2547;
  float _2549;
  float _2552;
  float _2553;
  float _2554;
  float _2555;
  float _2568;
  float _2578;
  float _2579;
  float _2580;
  float _2592;
  float _2597;
  bool _2598;
  int _2600;
  float _2607;
  float _2619;
  bool _2620;
  float _2621;
  float _2622;
  float _2623;
  float _2624;
  float _2634;
  float _2635;
  float _2636;
  bool _2638;
  float _2639;
  float _2640;
  float _2641;
  float2 _2656;
  float2 _2662;
  float _2669;
  float _2670;
  float _2672;
  float _2680;
  float _2682;
  float _2689;
  float _2692;
  float _2693;
  float _2695;
  float _2700;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2705;
  float4 _2710;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2722;
  float _2723;
  float _2724;
  float _2726;
  float2 _2739;
  float _2746;
  float _2759;
  float2 _2764;
  float2 _2769;
  float _2773;
  float _2775;
  float _2792;
  float _2796;
  float _2797;
  float _2798;
  float _2805;
  float2 _2829;
  float _2846;
  float _2848;
  float _2850;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  float _2876;
  float _2878;
  float _2879;
  float _2880;
  float4 _2886;
  int _2910;
  bool _2916;
  int _2919;
  int _2920;
  float _2926;
  float _2927;
  float4 _2938;
  float _2949;
  float _2951;
  float _2954;
  float _2957;
  float _2970;
  float _2971;
  float _2972;
  float _2977;
  int _2979;
  float _2982;
  float _2993;
  float _3011;
  float _3023;
  bool _3024;
  float _3027;
  float _3075;
  float _3076;
  float _3077;
  float _3082;
  float _3085;
  float _3092;
  float _3093;
  half4 _3138;
  uint _3145;
  float _3161;
  float _3162;
  float _3163;
  float _3165;
  float _3177;
  bool _3178;
  float _3181;
  float _3184;
  float _3185;
  float _3187;
  float _3188;
  float _3195;
  float _3199;
  float _3201;
  float _3205;
  float _3207;
  float _3208;
  float _3211;
  float _3218;
  float _3223;
  float _3225;
  float _3233;
  float _3235;
  float _3239;
  float _3241;
  float _3242;
  float _3245;
  float _3252;
  float _3257;
  float _3259;
  float _3265;
  float _3266;
  float _3267;
  float _3268;
  float _3276;
  float _3278;
  float _3279;
  float _3280;
  float _3281;
  float _3282;
  float _3283;
  float _3284;
  float _3290;
  float _3295;
  float _3297;
  float _3301;
  float _3309;
  float _3316;
  float2 _3344;
  int _3348;
  float _3361;
  float _3362;
  float _3366;
  float _3368;
  float _3384;
  float _3385;
  float _3386;
  float _3402;
  float _3404;
  float _3410;
  float _3418;
  float _3422;
  float _3425;
  float _3431;
  float _3450;
  float _3451;
  float _3459;
  float _3461;
  float _3468;
  float _3469;
  float _3470;
  float _3471;
  float _3487;
  float _3488;
  float _3489;
  float _3491;
  float _3493;
  float _3495;
  float _3496;
  float _3497;
  float _3498;
  float _3499;
  float _3500;
  float _3501;
  float _3509;
  float _3510;
  bool _3513;
  bool _3516;
  bool _3525;
  float _3538;
  float _3539;
  float _3540;
  uint16_t _3542;
  bool _3562;
  float _3566;
  float _3567;
  float _3568;
  float _3569;
  float _3571;
  float _3572;
  float _3580;
  float _3585;
  float _3586;
  float _3587;
  float _3589;
  float _3590;
  float _3591;
  float _3592;
  bool _3593;
  float _3597;
  float _3613;
  float _3623;
  float _3624;
  float _3625;
  float _3626;
  int _3627;
  bool _3628;
  bool _3631;
  float _3634;
  float _3645;
  float _3654;
  float _3655;
  bool _3657;
  float _3659;
  float _3660;
  float _3661;
  bool _3663;
  float _3686;
  float _3689;
  float _3692;
  float _3693;
  float _3695;
  float _3696;
  float _3701;
  float _3702;
  float _3703;
  float _3704;
  float _3705;
  float _3706;
  float _3708;
  float _3709;
  float _3710;
  float _3711;
  float _3712;
  float _3713;
  float _3715;
  float _3717;
  float _3718;
  float _3720;
  bool _3721;
  bool _3722;
  bool _3723;
  float _3725;
  float _3727;
  int _3731;
  int _3735;
  float _3754;
  float _3758;
  float4 _3763;
  float _3770;
  float _3771;
  float _3772;
  float _3773;
  float _3784;
  float _3785;
  float _3791;
  float _3795;
  float _3796;
  float _3797;
  float _3801;
  float _3802;
  float _3803;
  float _3810;
  float _3814;
  float _3819;
  float _3821;
  float _3823;
  int _3825;
  float _3830;
  float _3832;
  float _3833;
  float _3835;
  float _3836;
  float _3837;
  float _3838;
  float _3839;
  float _3843;
  float _3844;
  float _3845;
  float _3846;
  float _3848;
  float _3854;
  float _3860;
  float _3861;
  float _3867;
  float _3870;
  float _3886;
  float _3895;
  float _3900;
  float _3906;
  float _3907;
  float _3911;
  float _3912;
  float _3917;
  float _3929;
  float _3933;
  float _3943;
  float _3944;
  float _3948;
  float _3950;
  float _3951;
  float _3967;
  float _3974;
  float _3984;
  float _3995;
  float _4000;
  float _4019;
  float _4021;
  float _4023;
  float _4025;
  float _4032;
  float _4033;
  float _4034;
  float _4044;
  float _4045;
  float _4046;
  bool _4058;
  bool _4059;
  bool _4060;
  float _4067;
  float _4075;
  float _4081;
  float _4082;
  float _4083;
  float _4084;
  float _4085;
  float _4086;
  float _4087;
  float _4094;
  float _4107;
  float _4110;
  float _4111;
  float _4113;
  float _4116;
  float _4117;
  float _4118;
  float _4122;
  float _4123;
  float _4124;
  float _4125;
  float _4126;
  float _4127;
  float _4139;
  float _4143;
  float _4147;
  float _4148;
  float _4149;
  float _4150;
  float _4162;
  float _4166;
  float _4182;
  float _4187;
  float _4188;
  float _4198;
  float _4223;
  float _4239;
  float _4240;
  float _4241;
  float _4242;
  float _4245;
  float _4246;
  float _4247;
  float _4252;
  float _4253;
  float _4280;
  float _4283;
  float _4284;
  float _4286;
  float _4289;
  float _4290;
  float _4294;
  float _4295;
  float _4296;
  float _4298;
  float _4299;
  float _4311;
  float _4315;
  float _4336;
  float _4348;
  float _4352;
  float _4359;
  float _4376;
  float _4377;
  float _4386;
  float _4410;
  float _4414;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4419;
  float _4421;
  float _4422;
  float _4423;
  float _4424;
  float _4425;
  float _4426;
  float _4427;
  float _4429;
  float _4431;
  float _4433;
  float _4444;
  float _4447;
  float _4502;
  float _4503;
  float _4504;
  float _4526;
  float _4540;
  float _4552;
  float _4556;
  float _4557;
  float _4559;
  float _4564;
  float _4572;
  float _4578;
  float _4580;
  float _4585;
  float _4600;
  float _4610;
  float _4613;
  float _4620;
  float _4621;
  float _4622;
  float _4628;
  float2 _4637;
  float2 _4640;
  float2 _4643;
  float _4652;
  float _4653;
  float _4654;
  float _4655;
  float _4656;
  float _4657;
  float _4658;
  float _4659;
  float _4660;
  float _4661;
  float _4662;
  float _4663;
  float _4664;
  float _4665;
  float _4666;
  float _4667;
  float _4668;
  float _4669;
  float _4679;
  float _4680;
  float _4681;
  float _4682;
  float _4683;
  float _4684;
  float _4692;
  float _4693;
  float _4694;
  float _4695;
  float _4697;
  float _4698;
  float _4699;
  float _4700;
  float _4701;
  float _4702;
  float _4706;
  float _4707;
  float _4717;
  float _4740;
  float _4744;
  float _4748;
  float _4766;
  float _4773;
  float _4774;
  float _4775;
  float _4779;
  float _4786;
  float _4793;
  float _4801;
  float _4822;
  float _4854;
  float _4864;
  float _4891;
  float _4892;
  float _4893;
  float _4895;
  float _4897;
  float _4899;
  float _4934;
  float _4936;
  float _4943;
  float _4946;
  float _4947;
  float _4949;
  float4 _4957;
  float _4961;
  float _4962;
  float _4963;
  float _4965;
  float _4969;
  float _4970;
  float _4971;
  float _4973;
  float _4974;
  float _4975;
  float _4976;
  float _4988;
  float _4989;
  float _4992;
  float _4993;
  float _5007;
  float _5009;
  float _5011;
  float _5012;
  float _5014;
  float _5030;
  float _5037;
  float _5042;
  float _5071;
  float _5072;
  float _5073;
  int _5075;
  uint _5076;
  bool _5091;
  float _5098;
  float _5110;
  float _5130;
  float _5132;
  float _5136;
  float _5139;
  float _5140;
  float _5142;
  float _5143;
  float _5153;
  float _5156;
  float _5157;
  float _5161;
  float _5168;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5189;
  float _5190;
  float _5191;
  float _5192;
  float _5193;
  float _5194;
  float _5195;
  float _5196;
  float _5197;
  float _5198;
  float _5199;
  float _5200;
  float _5201;
  float _5226;
  float _5227;
  float _5228;
  float _5229;
  float _5242;
  float _5243;
  float _5244;
  float _5245;
  float _5246;
  float _5247;
  float _5248;
  float _5250;
  float _5255;
  float _5257;
  float _5260;
  float _5263;
  float _5274;
  float _5275;
  float _5281;
  float _5292;
  float _5319;
  float _5323;
  float _5325;
  float _5326;
  float _5329;
  float _5336;
  float _5341;
  float _5343;
  float _5347;
  float _5360;
  float _5364;
  float _5365;
  float _5366;
  float _5368;
  float _5369;
  half _5376;
  half _5377;
  half _5378;
  int _5379;
  float _5397;
  float _5398;
  float _5399;
  float _5400;
  float _5406;
  float _5413;
  float _5414;
  float _5415;
  float _5416;
  float _5417;
  float _5418;
  float2 _5430;
  float _5439;
  float _5440;
  float _5441;
  float _5443;
  float _5450;
  float _5451;
  float _5452;
  float _5469;
  float _5470;
  float _5471;
  float _5472;
  float _5483;
  half _5493;
  half _5494;
  half _5495;
  float _5504;
  float _5505;
  float _5513;
  float _5537;
  float _5545;
  float _5563;
  float _5564;
  float _5565;
  float _5569;
  float _5570;
  float _5571;
  float _5600;
  float _5601;
  float _5602;
  float _5603;
  float _5616;
  float _5617;
  float _5618;
  float _5636;
  float _5637;
  float _5638;
  float _5640;
  float _5641;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5649;
  float _5650;
  float _5651;
  float _5655;
  float _5656;
  float _5657;
  bool _5670;
  float _5672;
  float _5685;
  float _5686;
  float _5687;
  float _5688;
  float _5689;
  float _5690;
  float _5694;
  float _5695;
  float _5696;
  float _5700;
  float _5701;
  float _5702;
  int _5727;
  float _5732;
  float _5735;
  float _5742;
  float _5743;
  float _5744;
  float _5750;
  float _5754;
  float _5755;
  float _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5763;
  float _5764;
  int _5766;
  int _5767;
  float _5768;
  float _5769;
  float _5770;
  float _5772;
  int _5776;
  int _5777;
  float _5797;
  float _5798;
  float _5800;
  float _5810;
  float3 _5815;
  float _5822;
  float _5823;
  float _5824;
  bool _5850;
  int _5875;
  float _5895;
  float _5899;
  float _5913;
  float _5914;
  float _5915;
  float _5920;
  float _5921;
  float _5922;
  float _5931;
  float _5935;
  float _5938;
  float _5939;
  float _5943;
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
    // [sem: expr_sat]
    _307 = saturate((half)(((half)(((half)(_290 * 0.3395996h)) + ((half)(_289 * 0.61328125h)))) + ((half)(_291 * 0.04736328h))));
    // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_290 * 0.9165039h)) + ((half)(_289 * 0.07019043h)))) + ((half)(_291 * 0.013450623h))));
    // [sem: expr_sat]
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
          _566 = 0.0h;
          _567 = ((_449 * 2.0f) + -1.0f);
          _568 = ((_450 * 2.0f) + -1.0f);
          _569 = ((_451 * 2.0f) + -1.0f);
          __defer_494_564 = true;
        } else {
          _528 = 0.0h;
          _529 = _513;
          __defer_494_527 = true;
        }
      }
    } else {
      _528 = _496;
      _529 = 0.0f;
      __defer_494_527 = true;
    }
    if (__defer_494_527) {
      if (_503) {
        _538 = _529;
        __defer_494_537 = true;
      } else {
        _565 = _529;
        _566 = _528;
        _567 = _376;
        _568 = _377;
        _569 = _378;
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
      _572 = 0.0h;
      _573 = (_560 * _557);
      _574 = (_560 * _558);
      _575 = (_560 * _546);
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
        _940 = _566;
        _941 = _567;
        _942 = _568;
        _943 = _569;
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
      _607 = dot(float3(_573, _574, _575), float3(_589, _590, _591));
      _611 = _589 - (_607 * _573);
      _612 = _590 - (_607 * _574);
      _613 = _591 - (_607 * _575);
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
      _726 = saturate(abs(dot(float3(_589, _590, _591), float3(_573, _574, _575))));  // [sem: expr_sat]
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _735 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_726, _585, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _738 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_726, _585, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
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
      _940 = _572;
      _941 = _573;
      _942 = _574;
      _943 = _575;
      _944 = _495;
      _945 = max(0.01f, ((_925 * (_586 - _918)) + _918));
      _946 = max(0.01f, ((_925 * (_587 - _919)) + _919));
      _947 = max(0.01f, ((_925 * (_588 - _920)) + _920));
    }
    _954 = -0.0f - min(0.0f, (-0.0f - _349));
    _955 = -0.0f - min(0.0f, (-0.0f - _350));
    _956 = -0.0f - min(0.0f, (-0.0f - _351));
    _958 = __3__36__0__0__g_sceneAO.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_938_968 = false;
    if ((uint)_944 > (uint)11) {
      _966 = ((uint)_944 < (uint)19);
      if (!((uint)_944 < (uint)20)) {
        _969 = _966;
        __defer_938_968 = true;
      } else {
        _972 = _966;
        _973 = true;
      }
    } else {
      if (!((uint)_944 > (uint)10)) {
        _969 = false;
        __defer_938_968 = true;
      } else {
        _972 = false;
        _973 = true;
      }
    }
    if (__defer_938_968) {
      _972 = _969;
      _973 = (_944 == 107);
    }
    _978 = (_944 == 65);
    _979 = or(_978, or(_972, or((_944 == 96), _973)));
    _982 = select(_979, float(_940), 0.0f);
    _984 = ((uint)(_944 & 24) > (uint)23);
    if (_984) {
      _986 = (_944 == 29);
      if (_986) {
        _991 = float(saturate(_280));
      } else {
        _991 = 0.0f;
      }
      _993 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1002 = select(((_993 & 128) != 0), 1.0f, 0.0f);
        _1003 = (((float)((uint)((uint)(_993 & 127)))) * 0.007874016f);
      } else {
        _1002 = 0.0f;
        _1003 = 0.0f;
      }
      _1004 = half(_1003);
      _1008 = (_1004 > 0.99902344h);
      _1013 = _1004;
      _1014 = (half)(select(or((_944 == 24), _986), 0.010002136f, _280));
      _1015 = (half)(select(_1008, 1.0f, _307));
      _1016 = (half)(select(_1008, 1.0f, _308));
      _1017 = (half)(select(_1008, 1.0f, _309));
      _1018 = _1002;
      _1019 = _991;
    } else {
      _1013 = (half)(select(_979, 0.0f, _940));
      _1014 = _280;
      _1015 = _307;
      _1016 = _308;
      _1017 = _309;
      _1018 = 0.0f;
      _1019 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1015), float(_1016), float(_1017));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1015 = half(_rndx_fscColor.x);
      _1016 = half(_rndx_fscColor.y);
      _1017 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1020 = _944 & -2;
    _1021 = (_1020 == 66);
    _1022 = (_944 == 52);
    _1023 = or(_1022, _1021);
    _1024 = -0.0f - _424;
    _1025 = -0.0f - _425;
    _1026 = -0.0f - _426;
    _1027 = dot(float3(_1024, _1025, _1026), float3(_376, _377, _378));
    if (_1023) {
      _1031 = abs(_1027);
    } else {
      _1031 = _1027;
    }
    _1032 = saturate(_1031);  // [sem: _1031_sat]
    _1033 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1034 = (_1033 == 0);
    if (_1034) {
      bool __defer_1035_1051 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1035_1051 = true;
        } else {
          _1054 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1035_1051 = true;
            } else {
              _1054 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1035_1051 = true;
            } else {
              _1054 = true;
            }
          }
        } else {
          __defer_1035_1051 = true;
        }
      }
      if (__defer_1035_1051) {
        _1054 = (_120 == 98);
      }
    } else {
      _1054 = true;
    }
    [branch]
    if (_984) {
      _1063 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1063 = _115.x;
    }
    _1065 = _projToPrevProj[0].x;
    _1066 = _projToPrevProj[1].x;
    _1067 = _projToPrevProj[3].x;
    _1069 = _projToPrevProj[0].y;
    _1070 = _projToPrevProj[1].y;
    _1071 = _projToPrevProj[3].y;
    _1073 = _projToPrevProj[0].z;
    _1074 = _projToPrevProj[1].z;
    _1075 = _projToPrevProj[3].z;
    _1077 = _projToPrevProj[0].w;
    _1078 = _projToPrevProj[1].w;
    _1079 = _projToPrevProj[3].w;
    _1091 = mad(_1075, _1063, mad(_1071, _382, (_1067 * _380))) + _1079;
    if (_1054) {
      _1098 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1104 = (_1098.x * 2.0f);
      _1105 = (_1098.y * 2.0f);
    } else {
      _1104 = (((mad(_1073, _1063, mad(_1069, _382, (_1065 * _380))) + _1077) / _1091) - _380);
      _1105 = (((mad(_1074, _1063, mad(_1070, _382, (_1066 * _380))) + _1078) / _1091) - _382);
    }
    _1107 = _nearFarProj.x;
    _1109 = _1107 / max(1e-07f, _1063);
    _1110 = _1104 * 0.5f;
    _1111 = _1105 * 0.5f;
    _1112 = _1110 + _112;
    _1113 = _113 - _1111;
    _1121 = select(or(or((_1112 < 0.0f), (_1112 > 1.0f)), or((_1113 < 0.0f), (_1113 > 1.0f))), 1.0f, 0.0f);
    _1123 = _bufferSizeAndInvSize.x;
    _1124 = _bufferSizeAndInvSize.y;
    _1127 = (_1123 * _1112) + -0.5f;
    _1128 = (_1124 * _1113) + -0.5f;
    _1131 = (int)(floor(_1127));
    _1132 = (int)(floor(_1128));
    _1133 = (float)((int)(_1131));
    _1134 = (float)((int)(_1132));
    _1137 = _bufferSizeAndInvSize.z;
    _1138 = _bufferSizeAndInvSize.w;
    _1139 = (_1133 + 0.5f) * _1137;
    _1140 = (_1134 + 0.5f) * _1138;
    _1143 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1139, _1140));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1166 = mad(((uint)((uint)(_1143.w)) >> 24), 16777216, mad(((uint)((uint)(_1143.z)) >> 24), 65536, mad(((uint)((uint)(_1143.y)) >> 24), 256, ((uint)((uint)(_1143.x)) >> 24))));
    if (_1034) {
      bool __defer_1167_1185 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1167_1185 = true;
        } else {
          _1196 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1167_1185 = true;
            } else {
              _1196 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1167_1185 = true;
            } else {
              _1196 = 0.0f;
            }
          }
        } else {
          __defer_1167_1185 = true;
        }
      }
      if (__defer_1167_1185) {
        _1187 = _diffViewPosAccurate.x;
        _1188 = _diffViewPosAccurate.y;
        _1189 = _diffViewPosAccurate.z;
        _1191 = _viewDir.x;
        _1192 = _viewDir.y;
        _1193 = _viewDir.z;
        _1196 = dot(float3(_1191, _1192, _1193), float3(_1187, _1188, _1189));
      }
    } else {
      _1196 = 0.0f;
    }
    _1202 = _screenPercentage.x;
    _1203 = _screenPercentage.y;
    _1204 = _1202 * 2.0f;
    _1205 = _1204 * abs(_112 + -0.5f);
    _1206 = _1203 * 2.0f;
    _1207 = _1206 * abs(_113 + -0.5f);
    _1211 = sqrt(dot(float2(_1205, _1207), float2(_1205, _1207)) + 1.0f) * _1109;
    _1228 = _1204 * abs(_1112 + -0.5f);
    _1229 = _1206 * abs(_1113 + -0.5f);
    _1232 = sqrt(dot(float2(_1228, _1229), float2(_1228, _1229)) + 1.0f);
    _1247 = or(_367, ((uint)((int)(_944) + (int)(-97)) < (uint)2));
    _1249 = _1109 * _1109;
    _1251 = (_1249 * select(_1247, 0.5f, 0.2f)) + 1.0f;
    _1255 = ((uint)((int)(_944) + (int)(-51)) < (uint)17);
    if (_1255) {
      _1258 = _diffViewPosAccurate.x;
      _1259 = _diffViewPosAccurate.y;
      _1260 = _diffViewPosAccurate.z;
      _1274 = (1000.0f - (saturate((float)((bool)((sqrt(((_1258 * _1258) + (_1259 * _1259)) + (_1260 * _1260)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1274 = 50.0f;
    }
    _1280 = _temporalReprojectionParams.y;
    _1282 = select(_1255, 0.0f, ((max(0.0f, (_1109 + -1.0f)) * 0.1f) * _1280));
    _1287 = max(0.0f, (abs(_1211 - (_1232 * ((_1107 / max(1e-07f, (((float)((uint)((uint)(_1143.x & 16777215)))) * 5.960465e-08f))) - _1196))) - _1282));
    _1288 = max(0.0f, (abs(_1211 - (_1232 * ((_1107 / max(1e-07f, (((float)((uint)((uint)(_1143.y & 16777215)))) * 5.960465e-08f))) - _1196))) - _1282));
    _1289 = max(0.0f, (abs(_1211 - (_1232 * ((_1107 / max(1e-07f, (((float)((uint)((uint)(_1143.z & 16777215)))) * 5.960465e-08f))) - _1196))) - _1282));
    _1290 = max(0.0f, (abs(_1211 - (_1232 * ((_1107 / max(1e-07f, (((float)((uint)((uint)(_1143.w & 16777215)))) * 5.960465e-08f))) - _1196))) - _1282));
    _1291 = _1287 * _1287;
    _1292 = _1288 * _1288;
    _1293 = _1289 * _1289;
    _1294 = _1290 * _1290;
    _1296 = (-1.442695f / ((_1249 * 0.1f) + 1.0f)) * select(_1247, 0.2f, _1274);
    _1309 = select((_1291 > _1251), 0.0f, exp2(_1291 * _1296));
    _1310 = select((_1292 > _1251), 0.0f, exp2(_1292 * _1296));
    _1311 = select((_1293 > _1251), 0.0f, exp2(_1293 * _1296));
    _1312 = select((_1294 > _1251), 0.0f, exp2(_1294 * _1296));
    if (!_984) {
      _1314 = _1166 & 127;
      _1315 = _1166 & 32512;
      _1316 = _1166 & 8323072;
      _1317 = _1166 & 2130706432;
      _1339 = ((uint)((int)(_1314) + (int)(-51)) < (uint)17);
      _1341 = ((uint)((uint)(_1166)) >> 8) & 127;
      _1343 = ((uint)((int)(_1341) + (int)(-51)) < (uint)17);
      _1345 = ((uint)((uint)(_1166)) >> 16) & 127;
      _1347 = ((uint)((int)(_1345) + (int)(-51)) < (uint)17);
      _1349 = ((uint)((uint)(_1166)) >> 24) & 127;
      _1351 = ((uint)((int)(_1349) + (int)(-51)) < (uint)17);
      _1364 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _1366 = or((_1033 != 0), _1364);
      _1375 = (_944 == 6);
      _1397 = ((uint)((int)(_944) + (int)(-105)) < (uint)3);
      _1455 = (_1309 * ((float)((bool)(and(or(_429, and((_1314 != 52), ((_1166 & 126) != 66))), (!or((_1366 ^ or(((_1166 & 128) != 0), _1339)), or((_1375 ^ (_1314 == 6)), or((_1364 ^ _1339), (_1397 ^ or((_1314 == 107), ((uint)((int)(_1314) + (int)(-105)) < (uint)2))))))))))));
      _1456 = (_1310 * ((float)((bool)(and(or(_429, and((_1315 != 13312), ((_1166 & 32256) != 16896))), (!or((_1366 ^ or(((_1166 & 32768) != 0), _1343)), or((_1375 ^ (_1315 == 1536)), or((_1364 ^ _1343), (_1397 ^ or(((_1166 & 32000) == 26880), (_1315 == 27136))))))))))));
      _1457 = (_1311 * ((float)((bool)(and(or(_429, and((_1316 != 3407872), ((_1166 & 8257536) != 4325376))), (!or((_1366 ^ or(((_1166 & 8388608) != 0), _1347)), or((_1375 ^ (_1316 == 393216)), or((_1364 ^ _1347), (_1397 ^ or(((_1166 & 8192000) == 6881280), (_1316 == 6946816))))))))))));
      _1458 = (_1312 * ((float)((bool)(and(or(_429, and((_1317 != 872415232), ((_1166 & 2113929216) != 1107296256))), (!or((_1366 ^ or(((int)_1166 < (int)0), _1351)), or((_1375 ^ (_1317 == 100663296)), or((_1364 ^ _1351), (_1397 ^ or(((_1166 & 2097152000) == 1761607680), (_1317 == 1778384896))))))))))));
      _1459 = ((int)(uint)((int)(or(or((_1317 == 671088640), ((uint)((int)(_1349) + (int)(-12)) < (uint)9)), or(or((_1316 == 2621440), ((uint)((int)(_1345) + (int)(-12)) < (uint)9)), or(or((_1314 == 40), ((uint)((int)(_1314) + (int)(-12)) < (uint)9)), or((_1315 == 10240), ((uint)((int)(_1341) + (int)(-12)) < (uint)9))))))));
    } else {
      _1455 = _1309;
      _1456 = _1310;
      _1457 = _1311;
      _1458 = _1312;
      _1459 = 0;
    }
    _1461 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1139, _1140));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1480 = min(1.0f, ((((float)((uint)((uint)(_1461.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1481 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1482 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1484 = rsqrt(dot(float3(_1480, _1481, _1482), float3(_1480, _1481, _1482)));  // [sem: invLength]
    _1489 = saturate(dot(float3(_376, _377, _378), float3((_1484 * _1480), (_1484 * _1481), (_1484 * _1482))));  // [sem: expr_sat]
    _1504 = min(1.0f, ((((float)((uint)((uint)(_1461.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1505 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1506 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1508 = rsqrt(dot(float3(_1504, _1505, _1506), float3(_1504, _1505, _1506)));  // [sem: invLength]
    _1513 = saturate(dot(float3(_376, _377, _378), float3((_1508 * _1504), (_1508 * _1505), (_1508 * _1506))));  // [sem: expr_sat]
    _1528 = min(1.0f, ((((float)((uint)((uint)(_1461.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1529 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1530 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1532 = rsqrt(dot(float3(_1528, _1529, _1530), float3(_1528, _1529, _1530)));  // [sem: invLength]
    _1537 = saturate(dot(float3(_376, _377, _378), float3((_1532 * _1528), (_1532 * _1529), (_1532 * _1530))));  // [sem: expr_sat]
    _1552 = min(1.0f, ((((float)((uint)((uint)(_1461.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1553 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1554 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1461.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1556 = rsqrt(dot(float3(_1552, _1553, _1554), float3(_1552, _1553, _1554)));  // [sem: invLength]
    _1561 = saturate(dot(float3(_376, _377, _378), float3((_1556 * _1552), (_1556 * _1553), (_1556 * _1554))));  // [sem: expr_sat]
    _1564 = select(or(_1022, or(_1021, _1247)), 0.01f, 1.0f);
    _1581 = _1127 - _1133;
    _1582 = _1128 - _1134;
    _1583 = 1.0f - _1581;
    _1584 = 1.0f - _1582;
    _1589 = (_1583 * _1582) * _1455;
    _1591 = (_1582 * _1581) * _1456;
    _1593 = (_1584 * _1581) * _1457;
    _1595 = (_1584 * _1583) * _1458;
    _1597 = saturate(select(_984, 1.0f, (pow(_1537, _1564))) * _1589);  // [sem: expr_sat]
    _1598 = saturate(select(_984, 1.0f, (pow(_1561, _1564))) * _1591);  // [sem: expr_sat]
    _1599 = saturate(select(_984, 1.0f, (pow(_1513, _1564))) * _1593);  // [sem: expr_sat]
    _1600 = saturate(select(_984, 1.0f, (pow(_1489, _1564))) * _1595);  // [sem: expr_sat]
    _1603 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1604 = WaveReadLaneFirst(_1603);
    [branch]
    if (!(_1604 == 0)) {
      _1612 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _1614 = (uint)((uint)(_1612)) >> 2;
      if (!(_1612 == 0)) {
        _1622 = max((saturate(dot(float3(_954, _955, _956), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1121);
        _1623 = _1614;
      } else {
        _1622 = _1121;
        _1623 = _1614;
      }
    } else {
      _1622 = _1121;
      _1623 = 0;
    }
    _1625 = _temporalReprojectionParams.w;
    _1627 = _environmentLightingHistory[1].w;
    _1630 = _renderParams.y;
    _1633 = saturate(max(_1622, ((_1627 + _1625) + _1630)));  // [sem: expr_sat]
    _1634 = (uint)((uint)(_1132)) + (uint)(1);
    _1636 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1131, _1634, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1641 = (uint)((uint)(_1131)) + (uint)(1);
    _1642 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1641, _1634, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1647 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1641, _1132, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1652 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1131, _1132, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1657 = dot(float4(_1597, _1598, _1599, _1600), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1666 = saturate(dot(float4(_1597, _1598, _1599, _1600), float4(float(_1636.w), float(_1642.w), float(_1647.w), float(_1652.w))) * (1.0f / max(1.0f, _1657)));
    _1671 = sqrt((_1105 * _1105) + (_1104 * _1104)) * 50.0f;
    if (_1255) {
      _1680 = saturate(1.0f - _1671);  // [sem: expr_sat]
    } else {
      _1680 = (1.0f - (saturate(_1671) * 0.5f));  // [sem: expr_sat]
    }
    _1682 = _bufferSizeAndInvSize.w;
    _1684 = max(1.0f, (_1682 * 2160.0f));
    _1685 = (_944 == 24);
    _1686 = select(_1685, 1.0f, _1666);
    _1689 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1694 = saturate(_1689.w);  // [sem: expr_sat]
    _1697 = 1.0f / max(1e-06f, _1657);
    _1699 = _1697 * _1597;
    _1700 = _1697 * _1598;
    _1701 = _1697 * _1599;
    _1702 = _1697 * _1600;
    if (!((_1697 * _1657) == 0.0f)) {
      _1715 = _renderParams.z;
      // [sem: expr_sat]
      _1720 = saturate(saturate(max(_1633, (1.0f / ((min(31.0f, ((_1680 * 15.0f) * _1684)) * saturate((_1686 * _1686) * 4.0f)) + 1.0f))) + _1715));
    } else {
      _1720 = 1.0f;  // [sem: expr_sat]
    }
    _1761 = _exposure4.x;
    _1762 = 1.0f / _1761;
    _1763 = _exposure4.y;
    _1779 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1702 * float(_1652.x)) + ((_1701 * float(_1647.x)) + ((_1699 * float(_1636.x)) + (_1700 * float(_1642.x))))))) * _1763)))));
    _1780 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1702 * float(_1652.y)) + ((_1701 * float(_1647.y)) + ((_1699 * float(_1636.y)) + (_1700 * float(_1642.y))))))) * _1763)))));
    _1781 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1702 * float(_1652.z)) + ((_1701 * float(_1647.z)) + ((_1699 * float(_1636.z)) + (_1700 * float(_1642.z))))))) * _1763)))));
    bool __defer_1719_1811 = false;
    bool __defer_1719_1806 = false;
    if (_1630 == 0.0f) {
      if (_1021) {
        _1812 = _1779;
        _1813 = _1780;
        _1814 = _1781;
        _1815 = _1720;
        __defer_1719_1811 = true;
      } else {
        if (!_1022) {
          _1786 = dot(float3(_1779, _1780, _1781), float3(0.212671f, 0.71516f, 0.072169f));
          _1802 = ((min(_1786, _1689.y) / max(1e-06f, _1786)) * _1694) + saturate(1.0f - _1694);
          _1807 = saturate(((_1694 * 0.5f) * saturate(((_1689.x - _1786) * 2.0f) / max(1e-06f, _1689.x))) + _1720);  // [sem: expr_sat]
          _1808 = (_1802 * _1779);
          _1809 = (_1802 * _1780);
          _1810 = (_1802 * _1781);
        } else {
          _1807 = _1720;  // [sem: expr_sat]
          _1808 = _1779;
          _1809 = _1780;
          _1810 = _1781;
        }
        __defer_1719_1806 = true;
      }
    } else {
      _1807 = _1720;  // [sem: expr_sat]
      _1808 = _1779;
      _1809 = _1780;
      _1810 = _1781;
      __defer_1719_1806 = true;
    }
    if (__defer_1719_1806) {
      if (!_1685) {
        _1812 = _1808;
        _1813 = _1809;
        _1814 = _1810;
        _1815 = _1807;
        __defer_1719_1811 = true;
      } else {
        _1819 = _1808;
        _1820 = _1809;
        _1821 = _1810;
        _1822 = _1807;
        _1823 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1719_1811) {
      _1819 = _1812;
      _1820 = _1813;
      _1821 = _1814;
      _1822 = _1815;
      _1823 = saturate(_1666 + 0.0625f);  // [sem: expr_sat]
    }
    _1830 = (_1822 * (_954 - _1819)) + _1819;
    _1831 = (_1822 * (_955 - _1820)) + _1820;
    _1832 = (_1822 * (_956 - _1821)) + _1821;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_1830)), (half)(half(_1831)), (half)(half(_1832)), (half)(half(_1823)));
    _1840 = float(_1015);
    _1841 = float(_1016);
    _1842 = float(_1017);
    if ((_944 & -5) == 51) {
      _1849 = saturate(((_1841 + _1840) + _1842) * 1.2f);  // [sem: expr_sat]
    } else {
      _1849 = 1.0f;  // [sem: expr_sat]
    }
    _1850 = float(_1013);
    _1856 = (0.7f / min(max(max(max(_1840, _1841), _1842), 0.01f), 0.7f)) * _1849;
    _1866 = (((_1856 * _1840) + -0.04f) * _1850) + 0.04f;
    _1867 = (((_1856 * _1841) + -0.04f) * _1850) + 0.04f;
    _1868 = (((_1856 * _1842) + -0.04f) * _1850) + 0.04f;
    _1870 = select(_984, 1.0f, float(_958.y));
    if (!_984) {
      _1875 = (half)(saturate((half)(1.0h - (half)(_958.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1875 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1876 = float(_1875);
    _1880 = or((_944 == 98), (_1020 == 96));
    if (!_1880) {
      bool __branch_chain_1881;
      if ((uint)((int)(_944) + (int)(-105)) < (uint)2) {
        _1888 = _188;
        __branch_chain_1881 = true;
      } else {
        if (!((uint)((int)(_944) + (int)(-11)) < (uint)9)) {
          _1888 = false;
          __branch_chain_1881 = true;
        } else {
          _1931 = 0.0h;
          _1932 = _944;
          _1933 = 0.0f;
          _1934 = 0.0f;
          _1935 = 0.0f;
          __branch_chain_1881 = false;
        }
      }
      if (__branch_chain_1881) {
        _1890 = or((_944 == 107), _1888);
        _1893 = select(_1890, 0.0f, _1013);
        if (or(_1890, (!_978))) {
          bool __defer_1894_1913 = false;
          if (!(_944 == 33)) {
            if (_944 == 53) {
              if (!((((int)((uint)((_451 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1894_1913 = true;
              } else {
                _1931 = _1893;
                _1932 = 51;
                _1933 = 0.0f;
                _1934 = 0.0f;
                _1935 = 0.0f;
              }
            } else {
              if (_944 == 54) {
                _1931 = _1893;
                _1932 = select(((((int)((uint)((_451 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _1933 = 0.0f;
                _1934 = 0.0f;
                _1935 = 0.0f;
              } else {
                _1931 = _1893;
                _1932 = _944;
                _1933 = 0.0f;
                _1934 = 0.0f;
                _1935 = 0.0f;
              }
            }
          } else {
            __defer_1894_1913 = true;
          }
          if (__defer_1894_1913) {
            _1916 = (uint)((_451 * 255.0f) + 0.5f);
            _1918 = ((uint)((uint)(_1916)) >> 5) & 7;
            if (!(_1918 == 0)) {
              _1925 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1918) + (int)(1)))];
              _1926 = _1925.x;
              _1927 = _1925.y;
              _1931 = _1893;
              _1932 = _944;
              _1933 = min((1.0f - _1927), _1926);
              _1934 = (((float)((uint)((uint)(_1916 & 31)))) * 0.032258064f);
              _1935 = _1926;
            } else {
              _1931 = _1893;
              _1932 = _944;
              _1933 = 0.0f;
              _1934 = 0.0f;
              _1935 = 0.0f;
            }
          }
        } else {
          _1931 = 0.0h;
          _1932 = 65;
          _1933 = 0.0f;
          _1934 = 0.0f;
          _1935 = 0.0f;
        }
      }
    } else {
      _1931 = 0.0h;
      _1932 = _944;
      _1933 = 0.0f;
      _1934 = 0.0f;
      _1935 = 0.0f;
    }
    _1936 = float(_1014);
    _1937 = max(0.1f, _1936);
    _1941 = (_421 * _421) + (_419 * _419);
    _1944 = sqrt(_1941 + (_420 * _420)) * 2.0f;
    [branch]
    if (_1014 < 0.099975586h) {
      _1953 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _1953 = min(1000.0f, _1944);
    }
    _1956 = _nearFarProj.x;
    _1957 = _1956 / (_1953 + _124);
    _1959 = _projToPrevProj[0].x;
    _1960 = _projToPrevProj[1].x;
    _1961 = _projToPrevProj[3].x;
    _1963 = _projToPrevProj[0].y;
    _1964 = _projToPrevProj[1].y;
    _1965 = _projToPrevProj[3].y;
    _1967 = _projToPrevProj[0].z;
    _1968 = _projToPrevProj[1].z;
    _1969 = _projToPrevProj[3].z;
    _1971 = _projToPrevProj[0].w;
    _1972 = _projToPrevProj[1].w;
    _1973 = _projToPrevProj[3].w;
    _1975 = mad(_1963, _382, (_1959 * _380));
    _1979 = mad(_1964, _382, (_1960 * _380));
    _1983 = mad(_1965, _382, (_1961 * _380));
    _1985 = mad(_1969, _1957, _1983) + _1973;
    _1993 = mad(_1969, _115.x, _1983) + _1973;
    _1994 = (mad(_1967, _115.x, _1975) + _1971) / _1993;
    _1995 = (mad(_1968, _115.x, _1979) + _1972) / _1993;
    _1996 = _1994 - _380;
    _1997 = _1995 - _382;
    _1998 = ((mad(_1967, _1957, _1975) + _1971) / _1985) - _1994;
    _1999 = ((mad(_1968, _1957, _1979) + _1972) / _1985) - _1995;
    _2006 = _renderParams.y;
    _2008 = _1932 & -2;
    _2011 = (_1932 == 29);
    _2013 = select(or(_2011, or((_2008 == 24), (_2006 > 0.0f))), 1.0f, _1870);
    _2014 = _2013 * _353.x;
    _2015 = _2013 * _353.y;
    _2016 = _2013 * _353.z;
    _2017 = float(_1931);
    _2019 = _cavityParams.y;
    _2022 = min(max((_2019 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2048 = saturate(saturate(1.0f - (((_2017 * _124) / max(0.001f, _1032)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2022 * 0.075f)) + max(0.02f, _1936)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2017) * 0.75f)));
    if (_1932 == 64) {
      _2057 = ((saturate(_124 * 0.25f) * (_2048 + -0.39990234f)) + 0.39990234f);
    } else {
      _2057 = _2048;
    }
    _2059 = (_2022 * 16.0f) + 16.0f;
    _2065 = select((_2022 > 1.0f), 0.0f, saturate((1.0f / _2059) * (_124 - _2059)));
    if (_1932 == 105) {
      _2076 = 1.0f;
      _2080 = select((_1932 == 65), 0.0f, _2076);
    } else {
      if (!((uint)(_1932 & 24) > (uint)23)) {
        _2076 = select((_1932 == 107), 1.0f, ((_2065 + _2057) - (_2065 * _2057)));
        _2080 = select((_1932 == 65), 0.0f, _2076);
      } else {
        _2080 = 0.0f;
      }
    }
    _2082 = _lightingParams.y;
    _2086 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2090 = saturate(1.0f - (select((_2082 == 0.0f), 0.0f, _2080) * _2086)) * saturate(sqrt((_1999 * _1999) + (_1998 * _1998)));
    bool __defer_2079_2101 = false;
    if ((uint)_1932 > (uint)50) {
      if ((uint)_1932 < (uint)68) {
        if (or((_1932 == 52), (_2008 == 66))) {
          __defer_2079_2101 = true;
        } else {
          _2104 = _1937;
        }
      } else {
        _2104 = _1937;
      }
    } else {
      if (_2008 == 66) {
        __defer_2079_2101 = true;
      } else {
        _2104 = _1937;
      }
    }
    if (__defer_2079_2101) {
      _2104 = max(0.9f, _1937);
    }
    _2105 = _2104 * _2104;
    _2106 = _2105 * _2105;
    _2119 = (((_2106 * _1537) - _1537) * _1537) + 1.0f;
    _2120 = (((_2106 * _1561) - _1561) * _1561) + 1.0f;
    _2121 = (((_2106 * _1513) - _1513) * _1513) + 1.0f;
    _2122 = (((_2106 * _1489) - _1489) * _1489) + 1.0f;
    _2139 = select(_2011, 1.0f, saturate((_2106 / (_2119 * _2119)) * _1537));
    _2140 = select(_2011, 1.0f, saturate((_2106 / (_2120 * _2120)) * _1561));
    _2141 = select(_2011, 1.0f, saturate((_2106 / (_2121 * _2121)) * _1513));
    _2142 = select(_2011, 1.0f, saturate((_2106 / (_2122 * _2122)) * _1489));
    _2162 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1641, _1634, 0))).x) * saturate(_1591)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1131, _1634, 0))).x) * saturate(_1589))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1641, _1132, 0))).x) * saturate(_1593))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1131, _1132, 0))).x) * saturate(_1595));
    _2178 = exp2(log2(saturate(max(((1.0f - _1937) * 0.75f), (1.0f - _1032)))) * 0.1f);
    _2180 = (_1937 * _1937) + 1.001f;
    _2196 = select(_2011, 1.0f, saturate((_1684 * _1684) * exp2(((((_2090 * 40.0f) * ((_2178 + _2180) / (_2180 - _2178))) + 1.0f) * 0.5f) * log2(saturate(_1937 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_1932)) + (uint)(-12))) < (uint)9), or((_1459 != 0), (_1932 == 40)))) {
      _2210 = ((saturate(_124 * 0.005f) * (_2196 + -1.0f)) + 1.0f);
      _2211 = false;
      _2212 = max(0.25f, _2162);
    } else {
      _2210 = _2196;
      _2211 = true;
      _2212 = _2162;
    }
    _2213 = _1104 - _1996;
    _2214 = _1105 - _1997;
    _2216 = ((uint)((int)((uint)((uint)(_1932)) + (uint)(-51))) < (uint)17);
    if (or(_2216, and(_1054, _2211))) {
      _2229 = (31.0f - (saturate(sqrt((_2214 * _2214) + (_2213 * _2213)) * 200.0f) * 24.0f));
    } else {
      _2229 = 63.0f;
    }
    _2234 = (_1937 * 3.0f) * saturate(1.0f - (_2090 * 20.0f));
    if (_2216) {
      _2238 = max(3.0f, _2234);
    } else {
      _2238 = _2234;
    }
    _2248 = _renderParams.z;
    if (_2248 > 0.0f) {
      _2255 = saturate((_2090 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2255 = 0.0f;  // [sem: expr_sat]
    }
    _2256 = max(max(saturate(_1633), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2238, ((_2212 * _2210) * _2229)) + 1.0f)))))), _2255);
    _2258 = ((uint)(_1932 & 24) > (uint)23);
    [branch]
    if (_2258) {
      _2265 = _bufferSizeAndInvSize.x;
      _2266 = _bufferSizeAndInvSize.y;
      _2269 = (_2265 * ((_1996 * 0.5f) + _112)) + -0.5f;
      _2270 = (_2266 * (_113 - (_1997 * 0.5f))) + -0.5f;
      _2273 = (int)(floor(_2269));
      _2274 = (int)(floor(_2270));
      _2275 = (float)((int)(_2273));
      _2276 = (float)((int)(_2274));
      _2277 = _2269 - _2275;
      _2278 = _2270 - _2276;
      _2279 = 1.0f - _2277;
      _2280 = 1.0f - _2278;
      _2281 = _2280 * _2279;
      _2282 = _2280 * _2277;
      _2283 = _2279 * _2278;
      _2284 = _2278 * _2277;
      [branch]
      if (_2011) {
        _2287 = _bufferSizeAndInvSize.w;
        _2290 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2306 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2275 + 0.5f) * _2290), ((_2276 + 0.5f) * _2287)));
        _2313 = mad(_2306.w, 16777216, mad(_2306.z, 65536, mad(_2306.y, 256, _2306.x)));
        // [sem: expr_sat]
        _2342 = saturate(((float)((bool)(and(((uint)(_2313 & 24) > (uint)23), ((_2313 & 127) != 24))))) * saturate((_2139 * _1455) * _2283));
        // [sem: expr_sat]
        _2343 = saturate(((float)((bool)(and(((uint)(_2313 & 6144) > (uint)5888), ((_2313 & 32512) != 6144))))) * saturate((_2140 * _1456) * _2284));
        // [sem: expr_sat]
        _2344 = saturate(((float)((bool)(and(((uint)(_2313 & 1572864) > (uint)1507328), ((_2313 & 8323072) != 1572864))))) * saturate((_2141 * _1457) * _2282));
        // [sem: expr_sat]
        _2345 = saturate(((float)((bool)(and(((uint)(_2313 & 402653184) > (uint)385875968), ((_2313 & 2130706432) != 402653184))))) * saturate((_2142 * _1458) * _2281));
        _2370 = max(saturate(min(max(((_1019 / (((_124 * _124) * 0.005f) + 1.0f)) + (_2090 * 500.0f)), 0.03125f), 0.5f) + _2256), saturate(1.0f - dot(float4(_2342, _2343, _2344, _2345), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2371 = _2273;
        _2372 = _2274;
        _2373 = _2342;  // [sem: expr_sat]
        _2374 = _2343;  // [sem: expr_sat]
        _2375 = _2344;  // [sem: expr_sat]
        _2376 = _2345;  // [sem: expr_sat]
      } else {
        _2370 = (saturate((sqrt((_1997 * _1997) + (_1996 * _1996)) * 50.0f) + 0.125f) * 0.875f);
        _2371 = _2273;
        _2372 = _2274;
        _2373 = _2283;  // [sem: expr_sat]
        _2374 = _2284;  // [sem: expr_sat]
        _2375 = _2282;  // [sem: expr_sat]
        _2376 = _2281;  // [sem: expr_sat]
      }
    } else {
      _2370 = _2256;
      _2371 = _1131;
      _2372 = _1132;
      _2373 = saturate(_2139 * _1589);  // [sem: expr_sat]
      _2374 = saturate(_2140 * _1591);  // [sem: expr_sat]
      _2375 = saturate(_2141 * _1593);  // [sem: expr_sat]
      _2376 = saturate(_2142 * _1595);  // [sem: expr_sat]
    }
    _2377 = (uint)((uint)(_2372)) + (uint)(1);
    _2379 = __3__36__0__0__g_specularResultPrev.Load(int3(_2371, _2377, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2385 = ((float)((bool)(!(_2258 ^ ((half)(_2379.w) < 0.0h))))) * _2373;
    _2386 = (uint)((uint)(_2371)) + (uint)(1);
    _2387 = __3__36__0__0__g_specularResultPrev.Load(int3(_2386, _2377, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2393 = ((float)((bool)(!(_2258 ^ ((half)(_2387.w) < 0.0h))))) * _2374;
    _2394 = __3__36__0__0__g_specularResultPrev.Load(int3(_2386, _2372, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2400 = ((float)((bool)(!(_2258 ^ ((half)(_2394.w) < 0.0h))))) * _2375;
    _2401 = __3__36__0__0__g_specularResultPrev.Load(int3(_2371, _2372, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2407 = ((float)((bool)(!(_2258 ^ ((half)(_2401.w) < 0.0h))))) * _2376;
    _2476 = 1.0f / max(((_2086 * 0.000999f) + 1e-06f), dot(float4(_2385, _2393, _2400, _2407), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2478 = -0.0f - (min(0.0f, (-0.0f - ((((_2385 * float(_2379.x)) + (_2393 * float(_2387.x))) + (_2400 * float(_2394.x))) + (_2407 * float(_2401.x))))) * _2476);
    _2480 = -0.0f - (min(0.0f, (-0.0f - ((((_2385 * float(_2379.y)) + (_2393 * float(_2387.y))) + (_2400 * float(_2394.y))) + (_2407 * float(_2401.y))))) * _2476);
    _2482 = -0.0f - (min(0.0f, (-0.0f - ((((_2385 * float(_2379.z)) + (_2393 * float(_2387.z))) + (_2400 * float(_2394.z))) + (_2407 * float(_2401.z))))) * _2476);
    _2483 = _2476 * min(0.0f, (-0.0f - ((((_2385 * float(_2379.w)) + (_2393 * float(_2387.w))) + (_2400 * float(_2394.w))) + (_2407 * float(_2401.w)))));
    _2492 = max(_2370, select(_2216, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1870) - _1876) * 2.0f))) * 0.25f)));
    if (and((_1932 != 52), and((_2008 != 66), (_2006 == 0.0f)))) {
      _2499 = dot(float3(_2478, _2480, _2482), float3(0.212671f, 0.71516f, 0.072169f));
      _2500 = dot(float3(_2014, _2015, _2016), float3(0.212671f, 0.71516f, 0.072169f));
      _2502 = 1.0f / max(1e-06f, _2500);
      _2509 = ((min(_2499, _1689.z) / max(1e-09f, _2499)) * _1694) + saturate(1.0f - _1694);
      _2541 = max(max(max(_2492, ((_1694 * 0.5f) * saturate((((_1936 * 1000.0f) * _2090) * ((float(1.0h / ((half)(8.0h - ((half)(_1014 * 7.0h))))) * _1689.z) - _2499)) / max(1e-06f, _1689.z)))), (saturate(((_2499 - _2500) * _2090) * _2502) * 0.875f)), (saturate((_2499 - (_2500 * 4.0f)) * _2502) * 0.25f));
      _2542 = (_2509 * _2478);
      _2543 = (_2509 * _2480);
      _2544 = (_2509 * _2482);
    } else {
      _2541 = _2492;
      _2542 = _2478;
      _2543 = _2480;
      _2544 = _2482;
    }
    _2547 = _temporalReprojectionParams.w;
    _2549 = _environmentLightingHistory[1].w;
    _2552 = saturate(max(min(0.875f, _2541), (_2549 + _2547)));  // [sem: expr_sat]
    _2553 = _2542 * _1763;
    _2554 = _2543 * _1763;
    _2555 = _2544 * _1763;
    _2568 = ((max(0.001f, _1876) + _2483) * _2552) - _2483;
    _2578 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2552 * (_2014 - _2553)) + _2553))));
    _2579 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2552 * (_2015 - _2554)) + _2554))));
    _2580 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2552 * (_2016 - _2555)) + _2555))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_2578)), (half)(half(_2579)), (half)(half(_2580)), (half)(half(select(_2258, (-0.0f - _2568), _2568))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2212 * 0.984375f) + 0.015625f);
    _2592 = select(_2258, 0.0f, _2568);
    _2597 = float(half(lerp(_2592, 1.0f, _1936)));
    _2598 = (_2008 == 64);
    _2600 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_2598)) & _2600) == 0) {
      _2617 = saturate(exp2((_2597 * _2597) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2607 = _cavityParams.z;
      _2617 = select((_2607 > 0.0f), select(_189, 0.0f, _450), 1.0f);  // [sem: expr_sat]
    }
    _2619 = _cavityParams.x;
    _2620 = (_2619 == 0.0f);
    _2621 = select(_2620, 1.0f, _2617);
    _2622 = float(_207);
    _2623 = float(_208);
    _2624 = float(_209);
    if (_2598) {
      _2630 = (_2621 * _1866);
      _2631 = (_2621 * _1867);
      _2632 = (_2621 * _1868);
    } else {
      _2630 = _1866;
      _2631 = _1867;
      _2632 = _1868;
    }
    _2634 = _1840 * 0.875f;
    _2635 = _1841 * 0.875f;
    _2636 = _1842 * 0.875f;
    bool __defer_2629_2750 = false;
    if (!(_1932 == 37)) {
      _2638 = (_1932 == 54);
      _2639 = select(_2638, _2634, _2630);
      _2640 = select(_2638, _2635, _2631);
      _2641 = select(_2638, _2636, _2632);
      if (or((_1932 == 52), (_2008 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2656 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_941, _942, _943), float3(_424, _425, _426)))))), (1.0f - max(0.75f, (_2597 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2662 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1032), (1.0f - _2597)), 0.0f);
        _2669 = ((_2662.x - _2656.x) * _939) + _2656.x;
        _2670 = ((_2662.y - _2656.y) * _939) + _2656.y;
        _2672 = (_2669 * 0.01f) + _2670;
        _2839 = _2669;
        _2840 = _2670;
        _2841 = _2672;
        _2842 = _2672;
        _2843 = _2672;
      } else {
        if ((uint)((int)((uint)((uint)(_1932)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2623) > 0.99f)) {
            _2680 = -0.0f - _2624;
            _2682 = rsqrt(dot(float3(_2680, 0.0f, _2622), float3(_2680, 0.0f, _2622)));  // [sem: invLength]
            _2686 = (_2682 * _2680);
            _2687 = (_2682 * _2622);
          } else {
            _2686 = 1.0f;
            _2687 = 0.0f;
          }
          _2689 = -0.0f - (_2623 * _2687);
          _2692 = (_2687 * _2622) - (_2686 * _2624);
          _2693 = _2686 * _2623;
          _2695 = rsqrt(dot(float3(_2689, _2692, _2693), float3(_2689, _2692, _2693)));  // [sem: invLength]
          _2700 = _viewPos.x;
          _2701 = _viewPos.y;
          _2702 = _viewPos.z;
          _2703 = _2700 + _419;
          _2704 = _2701 + _420;
          _2705 = _2702 + _421;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2710 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2686, 0.0f, _2687), float3(_2703, _2704, _2705)), dot(float3((_2695 * _2689), (_2692 * _2695), (_2695 * _2693)), float3(_2703, _2704, _2705))), 0.0f);
          _2714 = _2710.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2715 = _2710.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2716 = _2710.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2718 = rsqrt(dot(float3(_2714, _2715, _2716), float3(_2714, _2715, _2716)));  // [sem: invLength]
          _2722 = (_2714 * _2718) + _376;
          _2723 = (_2715 * _2718) + _377;
          _2724 = (_2716 * _2718) + _378;
          _2726 = rsqrt(dot(float3(_2722, _2723, _2724), float3(_2722, _2723, _2724)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2739 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1032), (1.0f - _2597)), 0.0f);
          _2746 = _2739.y + (exp2(log2(saturate(dot(float3(_1024, _1025, _1026), float3((_2722 * _2726), (_2723 * _2726), (_2724 * _2726))))) * 32.0f) * 2.5f);
          _2839 = _2739.x;
          _2840 = _2739.y;
          _2841 = (_2746 + (_2739.x * _2639));
          _2842 = (_2746 + (_2739.x * _2640));
          _2843 = (_2746 + (_2739.x * _2641));
        } else {
          _2751 = _2639;
          _2752 = _2640;
          _2753 = _2641;
          __defer_2629_2750 = true;
        }
      }
    } else {
      _2751 = _2634;
      _2752 = _2635;
      _2753 = _2636;
      __defer_2629_2750 = true;
    }
    if (__defer_2629_2750) {
      bool __defer_2750_2821 = false;
      if (_2598) {
        if (_1932 == 65) {
          _2822 = _2751;
          _2823 = _2752;
          _2824 = _2753;
          __defer_2750_2821 = true;
        } else {
          _2759 = min(0.99f, _1032);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2764 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2759, saturate(1.0f - (_2597 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2769 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2759, saturate(1.0f - (_2597 * 0.47998047f))), 0.0f);
          _2773 = (_2769.x + _2764.x) * 0.5f;
          _2775 = (_2769.y + _2764.y) * 0.5f;
          _2839 = _2773;
          _2840 = _2775;
          _2841 = ((_2773 * _2751) + _2775);
          _2842 = ((_2773 * _2752) + _2775);
          _2843 = ((_2773 * _2753) + _2775);
        }
      } else {
        if (or((_1932 == 33), (_1932 == 53))) {
          _2792 = max(dot(float3(_1840, _1841, _1842), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2796 = sqrt(_1840) - _2792;
          _2797 = sqrt(_1841) - _2792;
          _2798 = sqrt(_1842) - _2792;
          _2805 = saturate(1.0f - (pow(_1032, 4.0f)));  // [sem: expr_sat]
          _2822 = ((((_2796 * _1933) + _2792) + (_2805 * (_2796 * (_1935 - _1933)))) * _1934);
          _2823 = ((((_2797 * _1933) + _2792) + ((_2797 * (_1935 - _1933)) * _2805)) * _1934);
          _2824 = ((((_2798 * _1933) + _2792) + ((_2798 * (_1935 - _1933)) * _2805)) * _1934);
        } else {
          _2822 = _2751;
          _2823 = _2752;
          _2824 = _2753;
        }
        __defer_2750_2821 = true;
      }
      if (__defer_2750_2821) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2829 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1032), (1.0f - _2597)), 0.0f);
        _2839 = _2829.x;
        _2840 = _2829.y;
        _2841 = ((_2829.x * _2822) + _2829.y);
        _2842 = ((_2829.x * _2823) + _2829.y);
        _2843 = ((_2829.x * _2824) + _2829.y);
      }
    }
    _2846 = select(or(_2598, _2258), 1.0f, _2621) * _1762;
    _2848 = (_2841 * _2578) * _2846;
    _2850 = (_2842 * _2579) * _2846;
    _2852 = (_2843 * _2580) * _2846;
    _2853 = _1830 * _1762;
    _2854 = _1831 * _1762;
    _2855 = _1832 * _1762;
    bool __defer_2838_3113 = false;
    if (or(_1255, _984)) {
      _3114 = _1013;
      _3115 = _1014;
      _3116 = _1015;
      _3117 = _1016;
      _3118 = _1017;
      _3119 = _2592;
      __defer_2838_3113 = true;
    } else {
      if (!or((_944 == 6), or((_1020 == 106), or(((uint)((int)(_944) + (int)(-27)) < (uint)2), or((_944 == 105), (_944 == 26)))))) {
        if (!(_944 == 7)) {
          _2876 = exp2(log2(_2592) * (saturate(_124 * 0.03125f) + 1.0f));
          _2878 = _viewPos.x;
          _2879 = _viewPos.y;
          _2880 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2886 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_2870;
          if (or((_944 == 15), or((_1020 == 12), ((_944 & -4) == 16)))) {
            _2905 = false;
            _2906 = true;
            __branch_chain_2870 = true;
          } else {
            if (!((uint)_944 > (uint)10)) {
              _2905 = true;
              _2906 = false;
              __branch_chain_2870 = true;
            } else {
              if ((uint)_944 < (uint)20) {
                _2905 = false;
                _2906 = false;
                __branch_chain_2870 = true;
              } else {
                if (!(_944 == 97)) {
                  _2905 = (_944 != 107);
                  _2906 = false;
                  __branch_chain_2870 = true;
                } else {
                  _3103 = _1850;
                  _3104 = _1936;
                  _3105 = _1840;
                  _3106 = _1841;
                  _3107 = _1842;
                  __branch_chain_2870 = false;
                }
              }
            }
          }
          if (__branch_chain_2870) {
            if (_2886.w < 1.0f) {
              _2910 = _weatherCheckFlag;
              if ((_2910 & 5) == 5) {
                if (_2886.y < 1.0f) {
                  _2916 = (_944 == 36);
                  if (!_2916) {
                    _2919 = _climateTextureSize.x;
                    _2920 = _climateTextureSize.y;
                    _2926 = _climateTextureOnePixelMeter.x;
                    _2927 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _2938 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2919) >> 1))) + ((_2878 + _419) / _2926)) / ((float)((int)(_2919)))), (1.0f - ((((float)((int)((int)(_2920) >> 1))) + ((_2880 + _421) / _2927)) / ((float)((int)(_2920)))))), 0.0f);
                    _2944 = _2938.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2945 = _2938.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2946 = _2938.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2947 = _2938.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2944 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2945 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2946 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2947 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2949 = _paramGlobalSand.x;
                  _2951 = _paramGlobalSand.y;
                  _2954 = 1.0f - saturate(((_2879 + _420) - _2949) / _2951);
                  if (!(_2954 <= 0.0f)) {
                    _2957 = saturate(_2876);  // [sem: _2876_sat]
                    _2970 = ((_2945 * 0.33951f) + (_2944 * 0.61312f)) + (_2946 * 0.04737f);
                    _2971 = ((_2945 * 0.91636f) + (_2944 * 0.0702f)) + (_2946 * 0.01345f);
                    _2972 = ((_2945 * 0.10958f) + (_2944 * 0.02062f)) + (_2946 * 0.8698f);
                    _2977 = select(_2906, 1.0f, ((float)((bool)(saturate(dot(float3(_376, _377, _378), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2979 = _enableSandAO;
                    bool __defer_2956_3012 = false;
                    if (_2979 == 1) {
                      _2982 = 1.0f - _2886.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2916) {
                        _3013 = ((((_2982 * 10.0f) * _2947) * _2954) * _2957);
                        __defer_2956_3012 = true;
                      } else {
                        _2993 = saturate(_2947 + -0.5f);  // [sem: expr_sat]
                        _3016 = _2970;
                        _3017 = _2971;
                        _3018 = _2972;
                        // [sem: _3013_sat]
                        _3019 = ((((_2993 * 2.0f) * max((_2977 * _2886.x), min((_2957 * ((_2886.x * 7.0f) + 3.0f)), (_2993 * 40.0f)))) + (((_2982 * 10.0f) * _2957) * saturate((0.5f - _2947) * 2.0f))) * _2954);
                      }
                    } else {
                      _3011 = ((_2954 * _2947) * _2886.x) * _2977;
                      if (_2916) {
                        _3013 = _3011;
                        __defer_2956_3012 = true;
                      } else {
                        _3016 = _2970;
                        _3017 = _2971;
                        _3018 = _2972;
                        _3019 = _3011;  // [sem: _3013_sat]
                      }
                    }
                    if (__defer_2956_3012) {
                      _3016 = _2970;
                      _3017 = _2971;
                      _3018 = _2972;
                      _3019 = saturate(_3013);  // [sem: _3013_sat]
                    }
                  } else {
                    _3016 = 0.0f;
                    _3017 = 0.0f;
                    _3018 = 0.0f;
                    _3019 = 0.0f;  // [sem: _3013_sat]
                  }
                  _3023 = ((1.0f - _2886.w) * (1.0f - _2886.y)) * _3019;
                  _3024 = (_3023 > 0.0001f);
                  if (_3024) {
                    if (_2906) {
                      _3027 = saturate(_3023);  // [sem: _3023_sat]
                      _3054 = (((sqrt(_3016 * _1840) - _1840) * _3027) + _1840);
                      _3055 = (((sqrt(_3017 * _1841) - _1841) * _3027) + _1841);
                      _3056 = (((sqrt(_3018 * _1842) - _1842) * _3027) + _1842);
                    } else {
                      _3054 = ((_3023 * (_3016 - _1840)) + _1840);
                      _3055 = ((_3023 * (_3017 - _1841)) + _1841);
                      _3056 = ((_3023 * (_3018 - _1842)) + _1842);
                    }
                  } else {
                    _3054 = _1840;
                    _3055 = _1841;
                    _3056 = _1842;
                  }
                  if (and(_2916, _3024)) {
                    if (_2906) {
                      _3071 = (((sqrt(_1936 * 0.25f) - _1936) * saturate(_3023)) + _1936);
                      _3072 = _3054;
                      _3073 = _3055;
                      _3074 = _3056;
                    } else {
                      _3071 = ((_3023 * (0.25f - _1936)) + _1936);
                      _3072 = _3054;
                      _3073 = _3055;
                      _3074 = _3056;
                    }
                  } else {
                    _3071 = _1936;
                    _3072 = _3054;
                    _3073 = _3055;
                    _3074 = _3056;
                  }
                } else {
                  _3071 = _1936;
                  _3072 = _1840;
                  _3073 = _1841;
                  _3074 = _1842;
                }
                _3075 = saturate(_3072);  // [sem: _3072_sat]
                _3076 = saturate(_3073);  // [sem: _3073_sat]
                _3077 = saturate(_3074);  // [sem: _3074_sat]
                _3082 = (_3071 * (1.0f - _2876)) + _2876;
                _3085 = ((_3071 - _3082) * _2886.y) + _3082;
                _3092 = (((_2876 * _2876) * _2886.z) * ((float)((bool)(_2905)))) * saturate(dot(float3(_376, _377, _378), float3(0.0f, 1.0f, 0.0f)));
                _3093 = _3092 * -0.5f;
                _3103 = (_1850 - (_2876 * _1850));
                _3104 = (_3085 - (_3092 * _3085));
                _3105 = ((_3093 * _3075) + _3075);
                _3106 = ((_3093 * _3076) + _3076);
                _3107 = ((_3093 * _3077) + _3077);
              } else {
                _3103 = _1850;
                _3104 = _1936;
                _3105 = _1840;
                _3106 = _1841;
                _3107 = _1842;
              }
            } else {
              _3103 = _1850;
              _3104 = _1936;
              _3105 = _1840;
              _3106 = _1841;
              _3107 = _1842;
            }
          }
          _3114 = (half)(half(_3103));
          _3115 = (half)(half(_3104));
          _3116 = (half)(half(_3105));
          _3117 = (half)(half(_3106));
          _3118 = (half)(half(_3107));
          _3119 = _2876;
        } else {
          _3114 = _1013;
          _3115 = _1014;
          _3116 = _1015;
          _3117 = _1016;
          _3118 = _1017;
          _3119 = _2592;
        }
        __defer_2838_3113 = true;
      } else {
        _3125 = _2592;
        _3126 = _1015;
        _3127 = _1016;
        _3128 = _1017;
        _3129 = _1014;
        _3130 = _1013;
        _3131 = _2853;
        _3132 = _2854;
        _3133 = _2855;
        _3134 = 0.0f;
        _3135 = 0.0f;
        _3136 = 0.0f;
      }
    }
    if (__defer_2838_3113) {
      if (_1023) {
        _3125 = _3119;
        _3126 = _3116;
        _3127 = _3117;
        _3128 = _3118;
        _3129 = _3115;
        _3130 = _3114;
        _3131 = 0.0f;
        _3132 = 0.0f;
        _3133 = 0.0f;
        _3134 = (_2853 * _945);
        _3135 = (_2854 * _946);
        _3136 = (_2855 * _947);
      } else {
        _3125 = _3119;
        _3126 = _3116;
        _3127 = _3117;
        _3128 = _3118;
        _3129 = _3115;
        _3130 = _3114;
        _3131 = _2853;
        _3132 = _2854;
        _3133 = _2855;
        _3134 = 0.0f;
        _3135 = 0.0f;
        _3136 = 0.0f;
      }
    }
    _3138 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_984) {
      _3145 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3161 = min(1.0f, ((((float)((uint)((uint)(_3145.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3145.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3145.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3165 = rsqrt(dot(float3(_3161, _3162, _3163), float3(_3161, _3162, _3163)));  // [sem: invLength]
      _3173 = (half)(half(_3165 * _3161));
      _3174 = (half)(half(_3165 * _3162));
      _3175 = (half)(half(_3165 * _3163));
    } else {
      _3173 = _321;
      _3174 = _322;
      _3175 = _323;
    }
    _3177 = _sunDirection.y;
    _3178 = (_3177 > 0.0f);
    bool __branch_chain_3172;
    if (_3178) {
      __branch_chain_3172 = true;
    } else {
      _3181 = _moonDirection.y;
      if (_3177 > _3181) {
        __branch_chain_3172 = true;
      } else {
        __branch_chain_3172 = false;
      }
    }
    if (__branch_chain_3172) {
      _3184 = _sunDirection.x;
      _3185 = _sunDirection.z;
      _3190 = _3184;
      _3191 = _3177;
      _3192 = _3185;
    } else {
      _3187 = _moonDirection.x;
      _3188 = _moonDirection.z;
      _3190 = _3187;
      _3191 = _3181;
      _3192 = _3188;
    }
    bool __defer_3189_3197 = false;
    if (_3178) {
      __defer_3189_3197 = true;
    } else {
      _3195 = _moonDirection.y;
      if (_3177 > _3195) {
        __defer_3189_3197 = true;
      } else {
        _3233 = _precomputedAmbient7.w;
        _3235 = _underwaterLightExtinction;
        if (!(_3235 == 0.0f)) {
          _3239 = _atmosphereSeaBaseline;
          _3241 = _viewPos.y;
          _3242 = _underwaterExtinctionStartDepth;
          _3245 = _underwaterExtinctionEndDepth;
          _3250 = saturate(((_3239 - _3242) - _3241) / (_3245 - _3242));  // [sem: expr_sat]
        } else {
          _3250 = 0.0f;  // [sem: expr_sat]
        }
        _3252 = _underwatertExtinctionScale.x;
        _3257 = _exposure0.x;
        _3259 = _inverseExposureBoostMax;
        _3265 = _moonDirection.x;
        _3266 = _moonDirection.z;
        _3267 = _sunDirection.x;
        _3268 = _sunDirection.z;
        _3274 = ((exp2(((-0.0f - ((_3235 * _3250) * _3252)) / min(_3259, max(1.0f, _3257))) * 1.442695f) * _3233) * (0.5f - (dot(float3(_3267, _3177, _3268), float3(_3265, _3195, _3266)) * 0.5f)));
      }
    }
    if (__defer_3189_3197) {
      _3199 = _precomputedAmbient7.y;
      _3201 = _underwaterLightExtinction;
      if (!(_3201 == 0.0f)) {
        _3205 = _atmosphereSeaBaseline;
        _3207 = _viewPos.y;
        _3208 = _underwaterExtinctionStartDepth;
        _3211 = _underwaterExtinctionEndDepth;
        _3216 = saturate(((_3205 - _3208) - _3207) / (_3211 - _3208));  // [sem: expr_sat]
      } else {
        _3216 = 0.0f;  // [sem: expr_sat]
      }
      _3218 = _underwatertExtinctionScale.x;
      _3223 = _exposure0.x;
      _3225 = _inverseExposureBoostMax;
      _3274 = (exp2(((-0.0f - ((_3201 * _3216) * _3218)) / min(_3225, max(1.0f, _3223))) * 1.442695f) * _3199);
    }
    _3276 = _earthRadius;
    _3278 = _viewPos.x;
    _3279 = _viewPos.y;
    _3280 = _viewPos.z;
    _3281 = _3278 + _419;
    _3282 = _3279 + _420;
    _3283 = _3282 + _3276;
    _3284 = _3280 + _421;
    _3290 = sqrt(((_3281 * _3281) + (_3283 * _3283)) + (_3284 * _3284));
    _3295 = dot(float3((_3281 / _3290), (_3283 / _3290), (_3284 / _3290)), float3(_3190, _3191, _3192));
    _3297 = _atmosphereThickness;
    _3301 = min(max(((_3290 - _3276) / _3297), 16.0f), (_3297 + -16.0f));
    _3309 = max(_3301, 0.0f);
    _3316 = (-0.0f - sqrt((_3309 + (_3276 * 2.0f)) * _3309)) / (_3309 + _3276);
    if (_3295 > _3316) {
      _3339 = ((exp2(log2(saturate((_3295 - _3316) / (1.0f - _3316))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3339 = ((exp2(log2(saturate((_3316 - _3295) / (_3316 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3344 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3301 + -16.0f) / (_3297 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3339), 0.0f);
    _3348 = _rayleighScatteringColor;
    _3361 = _mieAerosolDensity;
    _3362 = _mieAerosolAbsorption;
    _3366 = ((_3344.y * 2e-05f) * _3361) * (_3362 + 1.0f);
    _3368 = _ozoneRatio;
    _3384 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3348)) >> 16) & 255)))) * 1.9607843e-07f) + (_3368 * 2.0556001e-06f)) * _3344.x) + _3366) * -1.442695f);
    _3385 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3348)) >> 8) & 255)))) * 1.9607843e-07f) + (_3368 * 4.9788005e-06f)) * _3344.x) + _3366) * -1.442695f);
    _3386 = exp2(((((_3368 * 2.1360002e-07f) + (((float)((uint)((uint)(_3348 & 255)))) * 1.9607843e-07f)) * _3344.x) + _3366) * -1.442695f);
    _3402 = sqrt(_1941);
    _3404 = _cloudAltitude;
    _3410 = (_3404 - (max(((_3402 * _3402) + -400000.0f), 0.0f) * 1e-06f)) - _3279;
    _3418 = _cloudThickness;
    _3422 = (_3418 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3191 > 0.0f))) - (int)((int)(uint)((int)(_3191 < 0.0f)))))) * 0.5f))) + _3410;
    if (_420 < _3410) {
      _3425 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3190, _3191, _3192));
      _3431 = select((abs(_3425) < 1e-08f), 1e+08f, ((_3422 - dot(float3(0.0f, 1.0f, 0.0f), float3(_419, _420, _421))) / _3425));
      _3437 = ((_3431 * _3190) + _419);
      _3438 = _3422;
      _3439 = ((_3431 * _3192) + _421);
    } else {
      _3437 = _419;
      _3438 = _420;
      _3439 = _421;
    }
    _3450 = _cloudScatteringCoefficient;
    _3451 = _distanceScale;
    _3459 = saturate(abs(_3191) * 4.0f);  // [sem: expr_sat]
    _3461 = (_3459 * _3459) * exp2(((_3451 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3437 * 5e-05f) + 0.5f), ((_3438 - _3410) / _3418), ((_3439 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3450 / _3451));
    _3468 = ((1.0f - _3461) * saturate(((_420 - _3418) - _3410) * 0.1f)) + _3461;
    _3469 = _3468 * (((_3385 * 0.33951f) + (_3384 * 0.61312f)) + (_3386 * 0.04737f));
    _3470 = _3468 * (((_3385 * 0.91636f) + (_3384 * 0.0702f)) + (_3386 * 0.01345f));
    _3471 = _3468 * (((_3385 * 0.10958f) + (_3384 * 0.02062f)) + (_3386 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3487 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3469 * _3274)
                : ((((_3469 * 0.61312f) + (_3470 * 0.33951f)) + (_3471 * 0.04737f)) * _3274);
    _3488 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3470 * _3274)
                : ((((_3469 * 0.0702f) + (_3470 * 0.91636f)) + (_3471 * 0.01345f)) * _3274);
    _3489 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3471 * _3274)
                : ((((_3469 * 0.02062f) + (_3470 * 0.10958f)) + (_3471 * 0.8698f)) * _3274);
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
          float3(_3487, _3488, _3489), DawnDuskFactor(_sunDirection.y));
      _3487 = _rndx_dd_direct.x;
      _3488 = _rndx_dd_direct.y;
      _3489 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3178 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3487, _3488, _3489), _sunDirection.y, _rndx_purkinje_is_moon);
      _3487 = _rndx_purkinje_light.x;
      _3488 = _rndx_purkinje_light.y;
      _3489 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3491 = _lightingParams.x;
    _3493 = _renderParams2.w;
    _3495 = float(_958.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3496 = float(_3138.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3497 = float(_3138.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3498 = float(_3138.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3499 = float(_3126);
    _3500 = float(_3127);
    _3501 = float(_3128);
    if (!_1880) {
      _3507 = and(_188, ((uint)((int)(_944) + (int)(-105)) < (uint)2));
    } else {
      _3507 = true;
    }
    _3509 = float(max(0.010002136h, _3129));
    _3510 = float(_3130);
    _3513 = (_944 == 107);
    _3516 = or(_978, or(((uint)((int)(_944) + (int)(-11)) < (uint)9), or(_3513, _3507)));
    if (or((_1020 == 26), or((_944 == 105), (_944 == 28)))) {
      _3528 = true;
      _3530 = _3528;
      _3531 = _3513;
    } else {
      _3525 = (_944 == 106);
      if (!(_944 == 19)) {
        _3528 = _3525;
        _3530 = _3528;
        _3531 = _3513;
      } else {
        _3530 = _3525;
        _3531 = true;
      }
    }
    _3538 = float(_3173);
    _3539 = float(_3174);
    _3540 = float(_3175);
    _3542 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_944 == 97) {
      _3554 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3542.x)) >> 2)))) * 0.015873017f);
      _3555 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3542.x) & 2)))) >> 1) + (int)(97));
      _3556 = 0.0f;
      _3557 = 0.0f;
      _3558 = 0.0f;
      _3559 = 0.0f;
    } else {
      _3554 = select(_3516, _3510, 0.0f);
      _3555 = _944;
      _3556 = _497;
      _3557 = _498;
      _3558 = _499;
      _3559 = _500;
    }
    _3562 = (_3555 == 40);
    _3566 = float(saturate(_208));
    _3567 = _3566 * _3566;
    _3568 = _3567 * _3567;
    _3569 = _3568 * _3568;
    _3571 = _bufferSizeAndInvSize.z;
    _3572 = _bufferSizeAndInvSize.w;
    _3580 = ((_3569 * _3569) * select(or(or((_944 == 29), or(_3530, _3531)), _3562), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3571 * _107), (_3572 * _108)), 0.0f))).y);
    _3585 = _3538 - (_3580 * _3538);
    _3586 = (_3580 * (1.0f - _3539)) + _3539;
    _3587 = _3540 - (_3580 * _3540);
    _3589 = rsqrt(dot(float3(_3585, _3586, _3587), float3(_3585, _3586, _3587)));  // [sem: invLength]
    _3590 = _3585 * _3589;
    _3591 = _3586 * _3589;
    _3592 = _3587 * _3589;
    _3593 = (_3555 == 37);
    if (!_3593) {
      _3597 = select(or(_3516, (_3555 == 54)), 0.0f, _3510);
      if ((_3555 & -5) == 51) {
        _3606 = _3597;
        _3607 = saturate(((_3500 + _3499) + _3501) * 1.2f);  // [sem: expr_sat]
      } else {
        _3606 = _3597;
        _3607 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3606 = 0.0f;
      _3607 = 1.0f;  // [sem: expr_sat]
    }
    _3613 = (0.7f / min(max(max(max(_3499, _3500), _3501), 0.01f), 0.7f)) * _3607;
    _3623 = (((_3613 * _3499) + -0.04f) * _3606) + 0.04f;
    _3624 = (((_3613 * _3500) + -0.04f) * _3606) + 0.04f;
    _3625 = (((_3613 * _3501) + -0.04f) * _3606) + 0.04f;
    _3626 = float(_3129);
    _3627 = _3555 & -2;
    _3628 = (_3627 == 64);
    _3631 = ((((int)(uint)(_3628)) & _2600) == 0);
    if (_3631) {
      _3644 = saturate(exp2((_3626 * _3626) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3634 = _cavityParams.z;
      _3644 = select((_3634 > 0.0f), select(_189, 0.0f, _450), 1.0f);  // [sem: expr_sat]
    }
    _3645 = select(_2620, 1.0f, _3644);
    if (_3628) {
      _3651 = (_3645 * _3623);
      _3652 = (_3645 * _3624);
      _3653 = (_3645 * _3625);
    } else {
      _3651 = _3623;
      _3652 = _3624;
      _3653 = _3625;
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
    float _rndx_spec_rough = _3509;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3590, _3591, _3592), _3509, SPECULAR_AA);
    }
    _3654 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3655 = _3654 * _3654;
    _3657 = ((uint)((int)(_3555) + (int)(-97)) < (uint)2);
    _3659 = select(_3657, 0.5f, (_3509 * 0.60009766f));
    _3660 = _3659 * _3659;
    _3661 = _3660 * _3660;
    _3663 = (_3555 == 98);
    bool __defer_3650_3676 = false;
    if (!or(_3663, (_3627 == 96))) {
      if ((uint)((int)(_3555) + (int)(-105)) < (uint)2) {
        _3677 = _188;
        __defer_3650_3676 = true;
      } else {
        if ((uint)_3555 > (uint)11) {
          if (!or(((uint)_3555 < (uint)21), (_3555 == 107))) {
            _3677 = false;
            __defer_3650_3676 = true;
          } else {
            _3680 = false;
            _3681 = true;
          }
        } else {
          if (!(_3555 == 6)) {
            _3677 = false;
            __defer_3650_3676 = true;
          } else {
            _3680 = false;
            _3681 = true;
          }
        }
      }
    } else {
      _3677 = true;
      __defer_3650_3676 = true;
    }
    if (__defer_3650_3676) {
      _3680 = _3677;
      _3681 = (_3555 == 7);
    }
    _3686 = exp2(log2(float(_3138.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3679;
    if (_3178) {
      __branch_chain_3679 = true;
    } else {
      _3689 = _moonDirection.y;
      if (_3177 > _3689) {
        __branch_chain_3679 = true;
      } else {
        __branch_chain_3679 = false;
      }
    }
    if (__branch_chain_3679) {
      _3692 = _sunDirection.x;
      _3693 = _sunDirection.z;
      _3698 = _3692;
      _3699 = _3177;
      _3700 = _3693;
    } else {
      _3695 = _moonDirection.x;
      _3696 = _moonDirection.z;
      _3698 = _3695;
      _3699 = _3689;
      _3700 = _3696;
    }
    _3701 = _3487 * _3491;
    _3702 = _3488 * _3491;
    _3703 = _3489 * _3491;
    _3704 = _3698 - _424;
    _3705 = _3699 - _425;
    _3706 = _3700 - _426;
    _3708 = rsqrt(dot(float3(_3704, _3705, _3706), float3(_3704, _3705, _3706)));  // [sem: invLength]
    _3709 = _3708 * _3704;
    _3710 = _3708 * _3705;
    _3711 = _3708 * _3706;
    _3712 = dot(float3(float(select(_978, _207, _3173)), float(select(_978, _208, _3174)), float(select(_978, _209, _3175))), float3(_3698, _3699, _3700));
    _3713 = dot(float3(_3590, _3591, _3592), float3(_3698, _3699, _3700));
    _3715 = saturate(dot(float3(_3590, _3591, _3592), float3(_1024, _1025, _1026)));  // [sem: expr_sat]
    _3717 = saturate(dot(float3(_3590, _3591, _3592), float3(_3709, _3710, _3711)));  // [sem: expr_sat]
    _3718 = dot(float3(_1024, _1025, _1026), float3(_3709, _3710, _3711));
    _3720 = saturate(dot(float3(_3698, _3699, _3700), float3(_3709, _3710, _3711)));  // [sem: expr_sat]
    _3721 = (_3627 == 66);
    _3722 = (_3555 == 52);
    _3723 = or(_3722, _3721);
    bool __defer_3697_4047 = false;
    if (_3723) {
      _3725 = max(0.05f, _3509);
      _3727 = _bevelParams.y;
      if (_3722) {
        _3731 = _globalLightParams.z;
        _3735 = _globalLightParams.w;
        _3740 = (((asfloat(_3731) * _3509) + _3727) + (asfloat(_3735) * float(_279)));
      } else {
        _3740 = _3727;
      }
      _3754 = _1944 + 1.0f;
      _3758 = (_939 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3763 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_419, _420, _421), float3(((_943 * _2623) - (_942 * _2624)), ((_941 * _2624) - (_943 * _2622)), ((_942 * _2622) - (_941 * _2623)))) * 2.0f) / _3754) * _3758), (((dot(float3(_419, _420, _421), float3(_941, _942, _943)) * 0.5f) / _3754) * _3758)), 0.0f);
      _3770 = saturate((_3509 * 2.0f) + (_939 * 0.5f));  // [sem: expr_sat]
      _3771 = _3763.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3772 = _3763.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3773 = _3763.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3784 = dot(float3(_941, _942, _943), float3(_3698, _3699, _3700));
      _3785 = dot(float3(_941, _942, _943), float3(_1024, _1025, _1026));
      _3791 = cos(abs(asin(_3785) - asin(_3784)) * 0.5f);
      _3795 = _3698 - (_3784 * _941);
      _3796 = _3699 - (_3784 * _942);
      _3797 = _3700 - (_3784 * _943);
      _3801 = _1024 - (_3785 * _941);
      _3802 = _1025 - (_3785 * _942);
      _3803 = _1026 - (_3785 * _943);
      // [sem: invLength]
      _3810 = rsqrt((dot(float3(_3801, _3802, _3803), float3(_3801, _3802, _3803)) * dot(float3(_3795, _3796, _3797), float3(_3795, _3796, _3797))) + 0.0001f) * dot(float3(_3795, _3796, _3797), float3(_3801, _3802, _3803));
      _3814 = sqrt(saturate((_3810 * 0.5f) + 0.5f));
      _3819 = _debugNormal.x;
      _3821 = _debugNormal.y;
      _3823 = _3725 * _3725;
      _3825 = _globalLightParams.y;
      _3830 = _variableRateShadingParams.z;
      _3832 = saturate(_3830 * _3823);  // [sem: expr_sat]
      _3833 = _variableRateShadingParams.w;
      _3835 = saturate(_3833 * _3823);  // [sem: expr_sat]
      _3836 = _3725 * 0.4f;
      _3837 = log2(_3499);
      _3838 = log2(_3500);
      _3839 = log2(_3501);
      _3843 = _3785 + _3784;
      _3844 = _3843 - (_3819 * _3740);
      _3845 = _3814 * 1.4142135f;
      _3846 = saturate(asfloat(_3825) * _3823) * _3845;
      _3848 = (_3844 * _3844) * -0.5f;
      _3854 = exp2((_3848 / (_3846 * _3846)) * 1.442695f) / (_3846 * 2.5066283f);
      _3860 = 1.0f - sqrt(saturate((dot(float3(_1024, _1025, _1026), float3(_3698, _3699, _3700)) * 0.5f) + 0.5f));
      _3861 = _3860 * _3860;
      _3867 = (_3814 * 0.25f) * (((_3861 * _3861) * (_3860 * 0.9534794f)) + 0.046520565f);
      if (_3555 == 66) {
        _3870 = (_3836 * _3836) * _3845;
        _3882 = (((exp2((_3848 / (_3870 * _3870)) * 1.442695f) / (_3870 * 2.5066283f)) + _3854) * _3867);
      } else {
        _3882 = (_3867 * _3854);
      }
      _3886 = _3843 - _3740;
      _3895 = 1.0f / ((1.19f / _3791) + (_3791 * 0.36f));
      _3900 = ((_3895 * (0.6f - (_3810 * 0.8f))) + 1.0f) * _3814;
      _3906 = 1.0f - (sqrt(saturate(1.0f - (_3900 * _3900))) * _3791);
      _3907 = _3906 * _3906;
      _3911 = 0.9534794f - ((_3907 * _3907) * (_3906 * 0.9534794f));
      _3912 = _3895 * _3900;
      _3917 = (sqrt(1.0f - (_3912 * _3912)) * 0.5f) / _3791;
      _3929 = ((_3911 * _3911) * (exp2((((_3886 * _3886) * -0.5f) / (_3832 * _3832)) * 1.442695f) / (_3832 * 2.5066283f))) * exp2(-5.741926f - (_3810 * 5.265837f));
      _3933 = _3843 - (_3821 * _3740);
      _3943 = 1.0f - (_3791 * 0.5f);
      _3944 = _3943 * _3943;
      _3948 = (_3944 * _3944) * (0.9534794f - (_3791 * 0.4767397f));
      _3950 = 0.9534794f - _3948;
      _3951 = 0.8f / _3791;
      _3967 = (((_3950 * _3950) * (_3948 + 0.046520565f)) * (exp2((((_3933 * _3933) * -0.5f) / (_3835 * _3835)) * 1.442695f) / (_3835 * 2.5066283f))) * exp2((_3810 * 24.525816f) + -24.208424f);
      _3974 = saturate(_3713);  // [sem: _3713_sat]
      _3984 = -0.0f - _3974;
      _3995 = saturate((_3713 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4000 = max(0.001f, dot(float3(_3499, _3500, _3501), float3(0.3f, 0.59f, 0.11f)));
      _4019 = ((((1.0f - abs(_3713)) - _3995) * 0.33f) + _3995) * 0.07957747f;
      _4021 = (exp2(log2(_3499 / _4000) * (1.0f - _3496)) * _4019) * sqrt(_3499);
      _4023 = (exp2(log2(_3500 / _4000) * (1.0f - _3497)) * _4019) * sqrt(_3500);
      _4025 = (exp2(log2(_3501 / _4000) * (1.0f - _3498)) * _4019) * sqrt(_3501);
      _4032 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3967 * exp2(log2(exp2(_3837)) * _3951)) + (_3929 * exp2(_3917 * _3837))) * _3984)))));
      _4033 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3967 * exp2(log2(exp2(_3838)) * _3951)) + (_3929 * exp2(_3917 * _3838))) * _3984)))));
      _4034 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3967 * exp2(log2(exp2(_3839)) * _3951)) + (_3929 * exp2(_3917 * _3839))) * _3984)))));
      _4044 = -0.0f - min(0.0f, ((_3496 * 0.31830987f) * min(0.0f, (-0.0f - ((_3882 * (lerp(_3771, 1.0f, _3770))) * _3974)))));
      _4045 = -0.0f - min(0.0f, ((_3497 * 0.31830987f) * min(0.0f, (-0.0f - ((_3882 * (lerp(_3772, 1.0f, _3770))) * _3974)))));
      _4046 = -0.0f - min(0.0f, ((_3498 * 0.31830987f) * min(0.0f, (-0.0f - ((_3882 * (lerp(_3773, 1.0f, _3770))) * _3974)))));
      if (!_3721) {
        _4048 = _4032;
        _4049 = _4033;
        _4050 = _4034;
        _4051 = _4044;
        _4052 = _4045;
        _4053 = _4046;
        _4054 = _4021;
        _4055 = _4023;
        _4056 = _4025;
        __defer_3697_4047 = true;
      } else {
        _4512 = _3718;
        _4513 = _3717;
        _4514 = _4032;
        _4515 = _4033;
        _4516 = _4034;
        _4517 = _4044;
        _4518 = _4045;
        _4519 = _4046;
        _4520 = _4021;
        _4521 = _4023;
        _4522 = _4025;
      }
    } else {
      _4048 = 0.0f;
      _4049 = 0.0f;
      _4050 = 0.0f;
      _4051 = 0.0f;
      _4052 = 0.0f;
      _4053 = 0.0f;
      _4054 = 0.0f;
      _4055 = 0.0f;
      _4056 = 0.0f;
      __defer_3697_4047 = true;
    }
    if (__defer_3697_4047) {
      if (!_3722) {
        _4058 = (_3555 == 33);
        _4059 = (_3555 == 53);
        _4060 = or(_4058, _4059);
        bool __defer_4057_4227 = false;
        if (_4060) {
          _4067 = _effectiveMetallicForVelvet;
          _4075 = (saturate(_3712) * 0.31830987f) * (((saturate(1.0f - _4067) + -1.0f) * _3559) + 1.0f);
          _4081 = max(dot(float3(_3499, _3500, _3501), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4082 = sqrt(_3499);
          _4083 = sqrt(_3500);
          _4084 = sqrt(_3501);
          _4085 = _4082 - _4081;
          _4086 = _4083 - _4081;
          _4087 = _4084 - _4081;
          _4094 = saturate(1.0f - (pow(_3715, 4.0f)));  // [sem: expr_sat]
          _4107 = (((_4086 * _3556) + _4081) + ((_4086 * (_3559 - _3556)) * _4094)) * _3557;
          _4110 = saturate(1.0f - saturate(_3718));  // [sem: expr_sat]
          _4111 = _4110 * _4110;
          _4113 = (_4111 * _4111) * _4110;
          _4116 = _4113 * saturate(_4107 * 50.0f);
          _4117 = 1.0f - _4113;
          _4118 = _4117 * _3557;
          _4122 = (_4118 * (((_4085 * _3556) + _4081) + (_4094 * (_4085 * (_3559 - _3556))))) + _4116;
          _4123 = (_4117 * _4107) + _4116;
          _4124 = (_4118 * (((_4087 * _3556) + _4081) + ((_4087 * (_3559 - _3556)) * _4094))) + _4116;
          _4125 = min(_3717, 0.9999f);
          _4126 = _4125 * _4125;
          _4127 = 1.0f - _4126;
          _4139 = (((exp2(((-0.0f - _4126) / (_4127 * _3655)) * 1.442695f) * 4.0f) / (_4127 * _4127)) + 1.0f) / ((_3655 * 12.566371f) + 3.1415927f);
          _4143 = ((_3715 + _3713) - (_3715 * _3713)) * 4.0f;
          _4147 = (_4122 * _4139) / _4143;
          _4148 = (_4123 * _4139) / _4143;
          _4149 = (_4124 * _4139) / _4143;
          _4150 = 1.0f - _3654;
          _4162 = (((_3717 * _3655) - _3717) * _3717) + 1.0f;
          _4166 = (_3655 / ((_4162 * _4162) * 3.1415927f)) * (0.5f / ((((_3715 * _4150) + _3654) * _3712) + (_3715 * ((_3712 * _4150) + _3654))));
          _4182 = saturate(_3713);  // [sem: _3713_sat]
          _4187 = (_3558 * 1.5f) + 2.5f;
          _4188 = _4187 * _4187;
          _4198 = (max(0.0f, (0.3f - _3712)) * 0.25f) * ((exp2(_4188 * -0.48089835f) * 3.0f) + exp2(_4188 * -1.442695f));
          _4223 = (((1.0f - _3559) * 0.4774648f) * saturate(_3558)) * saturate((pow(_3717, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3712))) * 3.0f));
          _4228 = (_4223 * _4082);
          _4229 = (_4223 * _4083);
          _4230 = (_4223 * _4084);
          _4231 = ((((max((_4166 * _4122), 0.0f) - _4147) * _3556) + _4147) * _4182);
          _4232 = ((((max((_4166 * _4123), 0.0f) - _4148) * _3556) + _4148) * _4182);
          _4233 = ((((max((_4166 * _4124), 0.0f) - _4149) * _3556) + _4149) * _4182);
          _4234 = (((_4082 * _3496) * _4198) + _4075);
          _4235 = (((_4083 * _3497) * _4198) + _4075);
          _4236 = (((_4084 * _3498) * _4198) + _4075);
          __defer_4057_4227 = true;
        } else {
          if (or((_3712 > 0.0f), (_3713 > 0.0f))) {
            _4228 = 0.0f;
            _4229 = 0.0f;
            _4230 = 0.0f;
            _4231 = 0.0f;
            _4232 = 0.0f;
            _4233 = 0.0f;
            _4234 = 0.0f;
            _4235 = 0.0f;
            _4236 = 0.0f;
            __defer_4057_4227 = true;
          } else {
            _4512 = _3718;
            _4513 = _3717;
            _4514 = _4048;
            _4515 = _4049;
            _4516 = _4050;
            _4517 = _4051;
            _4518 = _4052;
            _4519 = _4053;
            _4520 = _4054;
            _4521 = _4055;
            _4522 = _4056;
          }
        }
        if (__defer_4057_4227) {
          if (!_4058) {
            bool __defer_4237_4399 = false;
            if (_4059) {
              _4400 = _4051;
              _4401 = _4052;
              _4402 = _4053;
              _4403 = _4054;
              _4404 = _4055;
              _4405 = _4056;
              __defer_4237_4399 = true;
            } else {
              _4239 = saturate(_3712);  // [sem: _3712_sat]
              _4240 = 1.0f - _3655;
              _4241 = 1.0f - _3720;
              _4242 = _4241 * _4241;
              _4245 = ((_4242 * _4242) * _4241) + _3720;
              _4246 = 1.0f - _4239;
              _4247 = _4246 * _4246;
              _4252 = 1.0f - _3715;
              _4253 = _4252 * _4252;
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
              //               never reaches; (_3723 && !_4060) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFUSE_BRDF_MODE >= 1.0f && (_3723 && !_4060)) {
                float _eon_LdotV = dot(float3(_3698, _3699, _3700), float3(_1024, _1025, _1026));
                _4280 = _4239 * EON_DiffuseScalar(_4239, _3715, _eon_LdotV, _3509);
              } else {
                _4280 = (_4239 * 0.31830987f) * ((((_3720 * ((((_4240 * 34.5f) + -59.0f) * _4240) + 24.5f)) * exp2(-0.0f - (max(((_4240 * 73.2f) + -21.2f), 8.9f) * sqrt(_3717)))) + _4245) + ((((1.0f - ((_4247 * _4247) * (_4246 * 0.75f))) * (1.0f - ((_4253 * _4253) * (_4252 * 0.75f)))) - _4245) * saturate((_4240 * 2.2f) + -0.5f)));
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
              _4283 = saturate(1.0f - saturate(_3718));  // [sem: expr_sat]
              _4284 = _4283 * _4283;
              _4286 = (_4284 * _4284) * _4283;
              _4289 = _4286 * saturate(_3652 * 50.0f);
              _4290 = 1.0f - _4286;
              _4294 = (_4290 * _3651) + _4289;
              _4295 = (_4290 * _3652) + _4289;
              _4296 = (_4290 * _3653) + _4289;
              if (!(_3555 == 29)) {
                _4298 = saturate(_3713);  // [sem: _3713_sat]
                _4299 = 1.0f - _3654;
                _4311 = (((_3717 * _3655) - _3717) * _3717) + 1.0f;
                _4315 = (_3655 / ((_4311 * _4311) * 3.1415927f)) * (0.5f / ((((_3715 * _4299) + _3654) * _3713) + (_3715 * ((_3713 * _4299) + _3654))));
                _4326 = (max((_4315 * _4294), 0.0f) * _4298);
                _4327 = (max((_4315 * _4295), 0.0f) * _4298);
                _4328 = (max((_4315 * _4296), 0.0f) * _4298);
              } else {
                _4326 = 0.0f;
                _4327 = 0.0f;
                _4328 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3723 && _4060) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3723 && _4060)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4239, _3720, _3717, SMOOTH_TERMINATOR, 0.5f);
                _4280 *= _rndx_c2;
                _4326 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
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
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3723 && !_4060) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFRACTION > 0.0f && (_3723 && !_4060) && _3606 > 0.0f) {
                float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                    _3717, _3715, _rndx_spec_rough,
                    float2(_102, _104), _124,
                    float3(_3709, _3710, _3711),
                    float3(_3590, _3591, _3592),
                    float3(_3499, _3500, _3501));
                float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3606);
                _4326 *= _rndx_dMod.x;
                _4327 *= _rndx_dMod.y;
                _4328 *= _rndx_dMod.z;
              }
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3723 && !_4060) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3723 && !_4060)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4239, _3720, _3717, SMOOTH_TERMINATOR, 0.5f);
                _4280 *= _rndx_c2;
                _4326 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
              }
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3723 && !_4060) is that clone's condition and keeps the hook off here
              //               as before.
              if (FOLIAGE_TRANSMISSION > 0.0f && (_3723 && !_4060) && (((uint)(_120 - 12) < 7u))) {
                // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                //              transmission term keeps the base normal that _3712 was derived from.
                float3 _rndx_ftBaseN = float3(float(select(_978, _207, _3173)), float(select(_978, _208, _3174)), float(select(_978, _209, _3175)));
                FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                    float3(_1024, _1025, _1026),
                    float3(_3698, _3699, _3700),
                    _rndx_ftBaseN,
                    _3712,
                    float3(_3499, _3500, _3501),
                    float3(_3469, _3470, _3471),
                    float3(_3701, _3702, _3703),
                    FOLIAGE_TRANSMISSION_THICKNESS);
                _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                if (_rndx_ftResult.diffuseScale > 0.0f) {
                  _4280 *= _rndx_ftResult.diffuseScale;
                } else {
                  float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                  _4280 = max(0.0f, (_3712 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                }
              }
              // RenoDX: <<< [Patch: MaterialDiffraction]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (!_3723 && _4060) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (!_3723 && _4060)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4239, _3720, _3717, SMOOTH_TERMINATOR, 0.5f);
                _4280 *= _rndx_c2;
                _4326 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4239, _3720, _3717, SMOOTH_TERMINATOR, 0.5f);
                _4280 *= _rndx_c2;
                _4326 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              bool __defer_4325_4371 = false;
              bool __defer_4325_4366 = false;
              if (_3628) {
                if (_3555 == 65) {
                  _4372 = _4326;
                  _4373 = _4327;
                  _4374 = _4328;
                  __defer_4325_4371 = true;
                } else {
                  _4336 = 1.0f - _3660;
                  _4348 = (((_3717 * _3661) - _3717) * _3717) + 1.0f;
                  _4352 = (_3661 / ((_4348 * _4348) * 3.1415927f)) * (0.5f / ((((_3715 * _4336) + _3660) * _3713) + (_3715 * ((_3713 * _4336) + _3660))));
                  _4359 = saturate(_3713) * 0.39990234f;
                  _4367 = ((max((_4352 * _4294), 0.0f) * _4359) + (_4326 * 0.60009766f));
                  _4368 = ((max((_4352 * _4295), 0.0f) * _4359) + (_4327 * 0.60009766f));
                  _4369 = ((max((_4352 * _4296), 0.0f) * _4359) + (_4328 * 0.60009766f));
                  __defer_4325_4366 = true;
                }
              } else {
                _4367 = _4326;
                _4368 = _4327;
                _4369 = _4328;
                __defer_4325_4366 = true;
              }
              if (__defer_4325_4366) {
                if (_3555 == 65) {
                  _4372 = _4367;
                  _4373 = _4368;
                  _4374 = _4369;
                  __defer_4325_4371 = true;
                } else {
                  _4400 = _4367;
                  _4401 = _4368;
                  _4402 = _4369;
                  _4403 = _4280;
                  _4404 = _4280;
                  _4405 = _4280;
                  __defer_4237_4399 = true;
                }
              }
              if (__defer_4325_4371) {
                _4376 = _exposure2.x;
                _4377 = max(1e-06f, _4376);
                _4386 = ((_4239 * 50.265484f) * (pow(_3715, 16.0f))) / (((_4377 * _4377) * 1e+06f) + 1.0f);
                _4473 = ((((_4386 * _3499) - _4280) * _3554) + _4280);
                _4474 = ((((_4386 * _3500) - _4280) * _3554) + _4280);
                _4475 = ((((_4386 * _3501) - _4280) * _3554) + _4280);
                _4476 = _3718;
                _4477 = _3717;
                _4478 = _4372;
                _4479 = _4373;
                _4480 = _4374;
              }
            }
            if (__defer_4237_4399) {
              if (or(_3593, (_3555 == 54))) {
                _4410 = dot(float3(_1024, _1025, _1026), float3(_3590, _3591, _3592)) * 2.0f;
                _4414 = _1024 - (_4410 * _3590);
                _4415 = _1025 - (_4410 * _3591);
                _4416 = _1026 - (_4410 * _3592);
                _4417 = _3698 - _4414;
                _4418 = _3699 - _4415;
                _4419 = _3700 - _4416;
                _4421 = rsqrt(dot(float3(_4417, _4418, _4419), float3(_4417, _4418, _4419)));  // [sem: invLength]
                _4422 = _4417 * _4421;
                _4423 = _4418 * _4421;
                _4424 = _4419 * _4421;
                _4425 = -0.0f - _4414;
                _4426 = -0.0f - _4415;
                _4427 = -0.0f - _4416;
                _4429 = saturate(dot(float3(_3590, _3591, _3592), float3(_4425, _4426, _4427)));  // [sem: expr_sat]
                _4431 = saturate(dot(float3(_3590, _3591, _3592), float3(_4422, _4423, _4424)));  // [sem: expr_sat]
                _4433 = saturate(_3713);  // [sem: _3713_sat]
                _4444 = 1.0f - ((_4431 * _4431) * 0.9f);
                _4447 = (0.03183099f / (_4444 * _4444)) * (0.5f / ((((_4429 * 0.9f) + 0.1f) * _3713) + (_4429 * ((_3713 * 0.9f) + 0.1f))));
                _4473 = _4403;
                _4474 = _4404;
                _4475 = _4405;
                _4476 = dot(float3(_4425, _4426, _4427), float3(_4422, _4423, _4424));
                _4477 = _4431;
                _4478 = (((float(half(max((_4447 * _3499), 0.0f) * _4433)) - _4400) * 0.875f) + _4400);
                _4479 = (((float(half(max((_4447 * _3500), 0.0f) * _4433)) - _4401) * 0.875f) + _4401);
                _4480 = (((float(half(max((_4447 * _3501), 0.0f) * _4433)) - _4402) * 0.875f) + _4402);
              } else {
                _4473 = _4403;
                _4474 = _4404;
                _4475 = _4405;
                _4476 = _3718;
                _4477 = _3717;
                _4478 = _4400;
                _4479 = _4401;
                _4480 = _4402;
              }
            }
          } else {
            _4473 = _4054;
            _4474 = _4055;
            _4475 = _4056;
            _4476 = _3718;
            _4477 = _3717;
            _4478 = _4051;
            _4479 = _4052;
            _4480 = _4053;
          }
          _4502 = select(_4060, _4231, _4478) * _3496;
          _4503 = select(_4060, _4232, _4479) * _3497;
          _4504 = select(_4060, _4233, _4480) * _3498;
          _4512 = _4476;
          _4513 = _4477;
          _4514 = select(_4060, 0.0f, _4048);
          _4515 = select(_4060, 0.0f, _4049);
          _4516 = select(_4060, 0.0f, _4050);
          _4517 = select(_4060, (_4502 + _4228), _4502);
          _4518 = select(_4060, (_4503 + _4229), _4503);
          _4519 = select(_4060, (_4504 + _4230), _4504);
          _4520 = (select(_4060, _4234, (-0.0f - min(-0.0f, (-0.0f - _4473)))) * _3496);
          _4521 = (select(_4060, _4235, (-0.0f - min(-0.0f, (-0.0f - _4474)))) * _3497);
          _4522 = (select(_4060, _4236, (-0.0f - min(-0.0f, (-0.0f - _4475)))) * _3498);
        }
      } else {
        _4512 = _3718;
        _4513 = _3717;
        _4514 = _4048;
        _4515 = _4049;
        _4516 = _4050;
        _4517 = _4051;
        _4518 = _4052;
        _4519 = _4053;
        _4520 = _4054;
        _4521 = _4055;
        _4522 = _4056;
      }
    }
    if (_3681) {
      _4526 = max(0.0f, (0.3f - _3712)) * 0.23190688f;
      _4534 = ((_4526 * _3496) + _4520);
      _4535 = ((_4526 * _3497) + _4521);
      _4536 = ((_4526 * _3498) + _4522);
    } else {
      _4534 = _4520;
      _4535 = _4521;
      _4536 = _4522;
    }
    if (_3562) {
      _4540 = max(0.0f, (0.3f - _3712)) * 0.23190688f;
      _4548 = ((_4540 * _3496) + _4534);
      _4549 = ((_4540 * _3497) + _4535);
      _4550 = ((_4540 * _3498) + _4536);
    } else {
      _4548 = _4534;
      _4549 = _4535;
      _4550 = _4536;
    }
    _4552 = 1.0f - (_4512 * 0.85f);
    bool __defer_4547_4914 = false;
    bool __defer_4547_4901 = false;
    bool __defer_4547_4887 = false;
    if (_3628) {
      _4556 = max(4.0f, _3686);
      _4557 = _4556 * _4556;
      _4559 = exp2(_4557 * -225.4211f);
      _4564 = exp2(_4557 * -29.807749f);
      _4572 = exp2(_4557 * -7.7149463f);
      _4578 = exp2(_4557 * -2.5444357f);
      _4580 = _4578 * 0.007f;
      _4585 = exp2(_4557 * -0.72497237f);
      _4600 = saturate(dot(float3(_3698, _3699, _3700), float3((-0.0f - _2622), (-0.0f - _2623), (-0.0f - _2624))) + 0.3f) * 0.31830987f;
      _4888 = ((_4600 * ((((((_4564 * 0.1f) + (_4559 * 0.233f)) + (_4572 * 0.118f)) + (_4578 * 0.113f)) + (_4585 * 0.358f)) + (exp2(_4557 * -0.19469568f) * 0.078f))) + _4548);
      _4889 = ((_4600 * (((((_4564 * 0.336f) + (_4559 * 0.455f)) + (_4572 * 0.198f)) + _4580) + (_4585 * 0.004f))) + _4549);
      _4890 = ((_4600 * (((_4564 * 0.344f) + (_4559 * 0.649f)) + _4580)) + _4550);
      __defer_4547_4887 = true;
    } else {
      bool __defer_4607_4868 = false;
      if (_3723) {
        _4610 = dot(float3(_3499, _3500, _3501), float3(0.212671f, 0.71516f, 0.072169f)) * _3493;
        _4613 = _4610 + (_3495 - (_4610 * _3495));
        _4620 = (pow(_3496, 1.2f));
        _4621 = (pow(_3497, 1.2f));
        _4622 = (pow(_3498, 1.2f));
        _4628 = saturate(abs(dot(float3(_3698, _3699, _3700), float3(_941, _942, _943))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4637 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4628, _3509, saturate(sqrt(sqrt(_3499)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4640 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4628, _3509, saturate(sqrt(sqrt(_3500)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4643 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4628, _3509, saturate(sqrt(sqrt(_3501)))), 0.0f);
        _4652 = min(0.99f, _4637.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4653 = min(0.99f, _4640.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4654 = min(0.99f, _4643.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4655 = min(0.99f, _4637.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4656 = min(0.99f, _4640.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4657 = min(0.99f, _4643.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4658 = _4652 * _4652;
        _4659 = _4653 * _4653;
        _4660 = _4654 * _4654;
        _4661 = _4655 * _4655;
        _4662 = _4656 * _4656;
        _4663 = _4657 * _4657;
        _4664 = _4661 * _4655;
        _4665 = _4662 * _4656;
        _4666 = _4663 * _4657;
        _4667 = 1.0f - _4658;
        _4668 = 1.0f - _4659;
        _4669 = 1.0f - _4660;
        _4679 = _4667 * _4667;
        _4680 = _4668 * _4668;
        _4681 = _4669 * _4669;
        _4682 = _4679 * _4667;
        _4683 = _4680 * _4668;
        _4684 = _4681 * _4669;
        _4692 = min(max(_3509, 0.18f), 0.6f);
        _4693 = _4692 * _4692;
        _4694 = _4693 * 0.25f;
        _4695 = _4693 * 4.0f;
        _4697 = (_4653 + _4652) + _4654;
        _4698 = _4652 / _4697;
        _4699 = _4653 / _4697;
        _4700 = _4654 / _4697;
        _4701 = dot(float3(_4693, _4694, _4695), float3(_4698, _4699, _4700));
        _4702 = _4701 * _4701;
        _4706 = (asin(min(max(dot(float3(_941, _942, _943), float3(_1024, _1025, _1026)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_941, _942, _943), float3(_3698, _3699, _3700)), -1.0f), 1.0f))) * 0.5f;
        _4707 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4698, _4699, _4700));
        _4717 = _4707 * _4707;
        _4740 = (_4656 + _4655) + _4657;
        _4744 = dot(float3(_4693, _4694, _4695), float3((_4655 / _4740), (_4656 / _4740), (_4657 / _4740)));
        _4748 = sqrt((_4744 * _4744) + (_4702 * 2.0f));
        _4766 = (_4744 * 3.0f) + (_4701 * 2.0f);
        _4773 = (((_4664 + _4655) * ((_4658 * 0.7f) + 1.0f)) * _4748) / ((_4766 * _4664) + _4655);
        _4774 = (((_4665 + _4656) * ((_4659 * 0.7f) + 1.0f)) * _4748) / ((_4766 * _4665) + _4656);
        _4775 = (((_4666 + _4657) * ((_4660 * 0.7f) + 1.0f)) * _4748) / ((_4766 * _4666) + _4657);
        _4779 = _4706 - (((_4717 * (((_4658 * 4.0f) * _4661) + (_4679 * 2.0f))) * (1.0f - ((_4661 * 2.0f) / _4679))) / _4682);
        _4786 = _4706 - (((_4717 * (((_4659 * 4.0f) * _4662) + (_4680 * 2.0f))) * (1.0f - ((_4662 * 2.0f) / _4680))) / _4683);
        _4793 = _4706 - (((_4717 * (((_4660 * 4.0f) * _4663) + (_4681 * 2.0f))) * (1.0f - ((_4663 * 2.0f) / _4681))) / _4684);
        _4801 = (1.0f - _939) * 2.1f;
        _4822 = (_939 * 0.31830987f) * saturate(_3712);
        _4869 = _4620;
        _4870 = _4621;
        _4871 = _4622;
        _4872 = (((_4613 * _3701) * _4620) * ((((((_4664 * _4658) / _4682) + ((_4655 * _4658) / _4667)) * _4801) * exp2((((_4779 * _4779) * -0.5f) / ((_4773 * _4773) + _4702)) * 1.442695f)) + _4514));
        _4873 = (((_4613 * _3702) * _4621) * ((((((_4665 * _4659) / _4683) + ((_4656 * _4659) / _4668)) * _4801) * exp2((((_4786 * _4786) * -0.5f) / ((_4774 * _4774) + _4702)) * 1.442695f)) + _4515));
        _4874 = (((_4613 * _3703) * _4622) * ((((((_4666 * _4660) / _4684) + ((_4657 * _4660) / _4669)) * _4801) * exp2((((_4793 * _4793) * -0.5f) / ((_4775 * _4775) + _4702)) * 1.442695f)) + _4516));
        _4875 = (_4822 * _4620);
        _4876 = (_4822 * _4621);
        _4877 = (_4822 * _4622);
        __defer_4607_4868 = true;
      } else {
        if (_3680) {
          if (_3555 == 97) {
            _4915 = ((_4517 * _3701) * _3496);
            _4916 = ((_4518 * _3702) * _3497);
            _4917 = ((_4519 * _3703) * _3498);
            _4918 = (_4548 * _3701);
            _4919 = (_4549 * _3702);
            _4920 = (_4550 * _3703);
            _4921 = _4514;
            _4922 = _4515;
            _4923 = _4516;
            _4924 = _3496;
            _4925 = _3497;
            _4926 = _3498;
            __defer_4547_4914 = true;
          } else {
            if ((uint)((int)(_3555) + (int)(-105)) < (uint)2) {
              _4869 = _3496;
              _4870 = _3497;
              _4871 = _3498;
              _4872 = _4514;
              _4873 = _4515;
              _4874 = _4516;
              _4875 = _4548;
              _4876 = _4549;
              _4877 = _4550;
              __defer_4607_4868 = true;
            } else {
              if (!(_3686 >= 999.9f)) {
                _4853 = ((max(0.002f, _3686) * 0.4f) / ((_3554 * 100.0f) + 0.1f));
              } else {
                _4853 = 1000.0f;
              }
              _4854 = _4853 * _4853;
              _4864 = (((_3554 * 0.25f) * (0.022082746f / (_4552 * _4552))) * max(0.0f, (0.3f - _3712))) * ((exp2(_4854 * -0.48089835f) * 3.0f) + exp2(_4854 * -1.442695f));
              _4888 = (_4864 + _4548);
              _4889 = (_4864 + _4549);
              _4890 = (_4864 + _4550);
              __defer_4547_4887 = true;
            }
          }
        } else {
          _4888 = _4548;
          _4889 = _4549;
          _4890 = _4550;
          __defer_4547_4887 = true;
        }
      }
      if (__defer_4607_4868) {
        _4902 = ((_4517 * _3701) * _4869);
        _4903 = ((_4518 * _3702) * _4870);
        _4904 = ((_4519 * _3703) * _4871);
        _4905 = (_4875 * _3701);
        _4906 = (_4876 * _3702);
        _4907 = (_4877 * _3703);
        _4908 = _4872;
        _4909 = _4873;
        _4910 = _4874;
        _4911 = _4869;
        _4912 = _4870;
        _4913 = _4871;
        __defer_4547_4901 = true;
      }
    }
    if (__defer_4547_4887) {
      _4891 = _4888 * _3701;
      _4892 = _4889 * _3702;
      _4893 = _4890 * _3703;
      _4895 = (_4517 * _3701) * _3496;
      _4897 = (_4518 * _3702) * _3497;
      _4899 = (_4519 * _3703) * _3498;
      bool __branch_chain_4887;
      if (_3555 == 97) {
        _4915 = _4895;
        _4916 = _4897;
        _4917 = _4899;
        _4918 = _4891;
        _4919 = _4892;
        _4920 = _4893;
        _4921 = _4514;
        _4922 = _4515;
        _4923 = _4516;
        _4924 = _3496;
        _4925 = _3497;
        _4926 = _3498;
        __branch_chain_4887 = true;
      } else {
        _4902 = _4895;
        _4903 = _4897;
        _4904 = _4899;
        _4905 = _4891;
        _4906 = _4892;
        _4907 = _4893;
        _4908 = _4514;
        _4909 = _4515;
        _4910 = _4516;
        _4911 = _3496;
        _4912 = _3497;
        _4913 = _3498;
        if (_3663) {
          _4915 = _4902;
          _4916 = _4903;
          _4917 = _4904;
          _4918 = _4905;
          _4919 = _4906;
          _4920 = _4907;
          _4921 = _4908;
          _4922 = _4909;
          _4923 = _4910;
          _4924 = _4911;
          _4925 = _4912;
          _4926 = _4913;
          __branch_chain_4887 = true;
        } else {
          _5056 = _4905;
          _5057 = _4906;
          _5058 = _4907;
          _5059 = _4908;
          _5060 = _4909;
          _5061 = _4910;
          _5062 = _4902;
          _5063 = _4903;
          _5064 = _4904;
          __branch_chain_4887 = false;
        }
      }
      if (__branch_chain_4887) {
        __defer_4547_4914 = true;
      }
    }
    if (__defer_4547_4901) {
      if (_3663) {
        _4915 = _4902;
        _4916 = _4903;
        _4917 = _4904;
        _4918 = _4905;
        _4919 = _4906;
        _4920 = _4907;
        _4921 = _4908;
        _4922 = _4909;
        _4923 = _4910;
        _4924 = _4911;
        _4925 = _4912;
        _4926 = _4913;
        __defer_4547_4914 = true;
      } else {
        _5056 = _4905;
        _5057 = _4906;
        _5058 = _4907;
        _5059 = _4908;
        _5060 = _4909;
        _5061 = _4910;
        _5062 = _4902;
        _5063 = _4903;
        _5064 = _4904;
      }
    }
    if (__defer_4547_4914) {
      if (and((_124 < 1000.0f), (_3130 == 0.0h))) {
        if (!(abs(_2623) > 0.99f)) {
          _4934 = -0.0f - _2624;
          _4936 = rsqrt(dot(float3(_4934, 0.0f, _2622), float3(_4934, 0.0f, _2622)));  // [sem: invLength]
          _4940 = (_4936 * _4934);
          _4941 = (_4936 * _2622);
        } else {
          _4940 = 1.0f;
          _4941 = 0.0f;
        }
        _4943 = -0.0f - (_2623 * _4941);
        _4946 = (_4941 * _2622) - (_4940 * _2624);
        _4947 = _4940 * _2623;
        _4949 = rsqrt(dot(float3(_4943, _4946, _4947), float3(_4943, _4946, _4947)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _4957 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4940, 0.0f, _4941), float3(_3281, _3282, _3284)), dot(float3((_4949 * _4943), (_4946 * _4949), (_4949 * _4947)), float3(_3281, _3282, _3284))), 0.0f);
        _4961 = _4957.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4962 = _4957.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4963 = _4957.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4965 = rsqrt(dot(float3(_4961, _4962, _4963), float3(_4961, _4962, _4963)));  // [sem: invLength]
        _4969 = (_4961 * _4965) + _3590;
        _4970 = (_4962 * _4965) + _3591;
        _4971 = (_4963 * _4965) + _3592;
        _4973 = rsqrt(dot(float3(_4969, _4970, _4971), float3(_4969, _4970, _4971)));  // [sem: invLength]
        _4974 = _4969 * _4973;
        _4975 = _4970 * _4973;
        _4976 = _4971 * _4973;
        _4988 = abs(((_105 * 2.0f) * _3571) + -1.0f);
        _4989 = abs(1.0f - ((_106 * 2.0f) * _3572));
        _4992 = saturate(_4988 * _4988);  // [sem: expr_sat]
        _4993 = saturate(_4989 * _4989);  // [sem: expr_sat]
        _5007 = dot(float3((-0.0f - _4974), (-0.0f - _4975), (-0.0f - _4976)), float3(_3698, _3699, _3700));
        _5009 = saturate(dot(float3(_4974, _4975, _4976), float3(_1024, _1025, _1026)));  // [sem: expr_sat]
        _5011 = saturate(1.0f - _4512);  // [sem: expr_sat]
        _5012 = _5011 * _5011;
        _5014 = (_5012 * _5012) * _5011;
        _5030 = 1.0f - ((_4513 * _4513) * 0.9999f);
        _5037 = (max((((3.1830987e-05f / (_5030 * _5030)) * (0.5f / ((((_5009 * 0.9999f) + 0.0001f) * _5007) + (_5009 * ((_5007 * 0.9999f) + 0.0001f))))) * (lerp(_5014, 1.0f, 0.08f))), 0.0f) * saturate(_5007)) + (exp2(log2(saturate(dot(float3(_1024, _1025, _1026), float3(_4974, _4975, _4976)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5042 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_4993 * _4993) * (3.0f - (_4993 * 2.0f)))) * (1.0f - ((_4992 * _4992) * (3.0f - (_4992 * 2.0f)))));
        _5056 = _4918;
        _5057 = _4919;
        _5058 = _4920;
        _5059 = _4921;
        _5060 = _4922;
        _5061 = _4923;
        _5062 = ((((_5042 * _3701) * _4924) * _5037) + _4915);
        _5063 = ((((_5042 * _3702) * _4925) * _5037) + _4916);
        _5064 = ((((_5042 * _3703) * _4926) * _5037) + _4917);
      } else {
        _5056 = _4918;
        _5057 = _4919;
        _5058 = _4920;
        _5059 = _4921;
        _5060 = _4922;
        _5061 = _4923;
        _5062 = _4915;
        _5063 = _4916;
        _5064 = _4917;
      }
    }
    _5071 = _5056 + _3131;
    _5072 = _5057 + _3132;
    _5073 = _5058 + _3133;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5071 += _rndx_foliageTransR;
    _5072 += _rndx_foliageTransG;
    _5073 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5075 = _frameNumber.x;
    _5076 = (uint)((uint)(_5075)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5076)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5076)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5071)), (half)(half(_5072)), (half)(half(_5073)), 1.0f);
    }
    _5091 = ((uint)(_3555 & 24) > (uint)23);
    if (_3631) {
      _5108 = saturate(exp2((_3626 * _3626) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5098 = _cavityParams.z;
      _5108 = select((_5098 > 0.0f), select(_189, 0.0f, _1018), 1.0f);  // [sem: expr_sat]
    }
    _5110 = _cavityParams.x;
    _5130 = _lightingParams.x;
    _5132 = _sunDirection.y;
    bool __branch_chain_5107;
    if (_5132 > 0.0f) {
      __branch_chain_5107 = true;
    } else {
      _5136 = _moonDirection.y;
      if (_5132 > _5136) {
        __branch_chain_5107 = true;
      } else {
        __branch_chain_5107 = false;
      }
    }
    if (__branch_chain_5107) {
      _5139 = _sunDirection.x;
      _5140 = _sunDirection.z;
      _5145 = _5139;
      _5146 = _5132;
      _5147 = _5140;
    } else {
      _5142 = _moonDirection.x;
      _5143 = _moonDirection.z;
      _5145 = _5142;
      _5146 = _5136;
      _5147 = _5143;
    }
    if (and((_450 > 0.0f), (_3555 == 55))) {
      _5153 = saturate(dot(float3(_3538, _3539, _3540), float3(_1024, _1025, _1026)));  // [sem: expr_sat]
      _5156 = 1.0f - saturate(dot(float3(_2622, _2623, _2624), float3(_1024, _1025, _1026)));
      _5157 = _5156 * _5156;
      _5161 = (1.0f - ((_5157 * _5157) * _5156)) * 0.96f;
      _5168 = sqrt(((_5153 * _5153) * 0.354308f) + 0.645692f) * ((_451 * 0.9071999f) + 0.898f);
      _5169 = _5168 * 2.2256844f;
      _5170 = _5168 * 1.9968051f;
      _5171 = _5168 * 1.805706f;
      _5172 = _5168 * 1.6498927f;
      _5189 = 8.570963f / _5168;
      _5190 = _5189 * 0.4493f;
      _5191 = _5189 * 0.5008f;
      _5192 = _5189 * 0.5538f;
      _5193 = _5189 * 0.6061f;
      _5194 = _5190 * abs(_5169 - floor(_5169 + 0.5f));
      _5195 = _5191 * abs(_5170 - floor(_5170 + 0.5f));
      _5196 = _5192 * abs(_5171 - floor(_5171 + 0.5f));
      _5197 = _5193 * abs(_5172 - floor(_5172 + 0.5f));
      _5198 = _5190 - _5194;
      _5199 = _5191 - _5195;
      _5200 = _5192 - _5196;
      _5201 = _5193 - _5197;
      _5226 = exp2((_5198 * _5198) * -1.442695f) + exp2((_5194 * _5194) * -1.442695f);
      _5227 = exp2((_5199 * _5199) * -1.442695f) + exp2((_5195 * _5195) * -1.442695f);
      _5228 = exp2((_5200 * _5200) * -1.442695f) + exp2((_5196 * _5196) * -1.442695f);
      _5229 = exp2((_5201 * _5201) * -1.442695f) + exp2((_5197 * _5197) * -1.442695f);
      _5242 = _5161 * _450;
      _5243 = saturate((dot(float4(_5226, _5227, _5228, _5229), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5242;
      _5244 = saturate((dot(float4(_5226, _5227, _5228, _5229), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5242;
      _5245 = saturate((dot(float4(_5226, _5227, _5228, _5229), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5242;
      _5246 = _5145 - _424;
      _5247 = _5146 - _425;
      _5248 = _5147 - _426;
      _5250 = rsqrt(dot(float3(_5246, _5247, _5248), float3(_5246, _5247, _5248)));  // [sem: invLength]
      _5255 = saturate(dot(float3(_3538, _3539, _3540), float3((_5250 * _5246), (_5250 * _5247), (_5250 * _5248))));  // [sem: expr_sat]
      _5257 = saturate(dot(float3(_3538, _3539, _3540), float3(_5145, _5146, _5147)));  // [sem: expr_sat]
      _5260 = 1.0f - ((_5255 * _5255) * 0.9919f);
      _5263 = (_5153 * 2.0f) * _5257;
      _5274 = 1.0f - saturate(dot(float3(_2622, _2623, _2624), float3(_5145, _5146, _5147)));
      _5275 = _5274 * _5274;
      _5281 = ((_5130 * 0.96f) * (((0.0012891551f / max(((((_5257 + _5153) - _5263) * 0.09f) + _5263), 1e-05f)) * _5257) / (_5260 * _5260))) * (1.0f - ((_5275 * _5275) * _5274));
      _5292 = saturate(0.9875406f - ((1.0f - _5153) * 0.00161676f)) * _5161;
      _5312 = ((1.0f - _5243) * _5071);
      _5313 = ((1.0f - _5244) * _5072);
      _5314 = ((1.0f - _5245) * _5073);
      _5315 = (((((_3487 * _3496) * _5281) + (_5292 * (max(_2848, 0.0f) / max(((_2839 * _1866) + _2840), 0.001f)))) * _5243) + _2848);
      _5316 = (((((_3488 * _3497) * _5281) + (_5292 * (max(_2850, 0.0f) / max(((_2839 * _1867) + _2840), 0.001f)))) * _5244) + _2850);
      _5317 = (((((_3489 * _3498) * _5281) + (_5292 * (max(_2852, 0.0f) / max(((_2839 * _1868) + _2840), 0.001f)))) * _5245) + _2852);
    } else {
      _5312 = _5071;
      _5313 = _5072;
      _5314 = _5073;
      _5315 = _2848;
      _5316 = _2850;
      _5317 = _2852;
    }
    _5319 = _underwaterLightExtinction;
    if (!(_5319 == 0.0f)) {
      _5323 = _atmosphereSeaBaseline;
      _5325 = _viewPos.y;
      _5326 = _underwaterExtinctionStartDepth;
      _5329 = _underwaterExtinctionEndDepth;
      _5334 = saturate(((_5323 - _5326) - _5325) / (_5329 - _5326));  // [sem: expr_sat]
    } else {
      _5334 = 0.0f;  // [sem: expr_sat]
    }
    _5336 = _underwatertExtinctionScale.x;
    _5341 = _exposure0.x;
    _5343 = _inverseExposureBoostMax;
    _5347 = exp2(((-0.0f - ((_5319 * _5334) * _5336)) / min(_5343, max(1.0f, _5341))) * 1.442695f);
    _5360 = select(_3628, 1.0f, (select((_5110 == 0.0f), 1.0f, _5108) * select(and(_188, _5091), (1.0f - _1018), 1.0f)));
    _5364 = min(60000.0f, ((_5315 - min(0.0f, (-0.0f - (_5062 * _5347)))) * _5360));
    _5365 = min(60000.0f, ((_5316 - min(0.0f, (-0.0f - (_5063 * _5347)))) * _5360));
    _5366 = min(60000.0f, ((_5317 - min(0.0f, (-0.0f - (_5064 * _5347)))) * _5360));
    _5368 = _renderParams.x;
    _5369 = 1.0f - _5368;
    _5376 = half((_5368 * _3499) + _5369);
    _5377 = half((_5368 * _3500) + _5369);
    _5378 = half((_5368 * _3501) + _5369);
    _5379 = _3555 & -5;
    if (!or(((uint)((int)(_3555) + (int)(-53)) < (uint)2), (_5379 == 33))) {
      if (_5379 == 51) {
        _5395 = _3130;
        _5396 = saturate(((float(_5376) + float(_5377)) + float(_5378)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5395 = _3130;
        _5396 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5395 = 0.0h;
      _5396 = 1.0f;  // [sem: expr_sat]
    }
    _5397 = float(_5395);
    _5398 = float(_5376);
    _5399 = float(_5377);
    _5400 = float(_5378);
    _5406 = (0.7f / min(max(max(max(_5398, _5399), _5400), 0.01f), 0.7f)) * _5396;
    _5413 = ((_5406 * _5398) + -0.04f) * _5397;
    _5414 = ((_5406 * _5399) + -0.04f) * _5397;
    _5415 = ((_5406 * _5400) + -0.04f) * _5397;
    _5416 = _5413 + 0.04f;
    _5417 = _5414 + 0.04f;
    _5418 = _5415 + 0.04f;
    if (or(_3657, or(_3722, or(_3721, or((_3555 == 33), (_3555 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5430 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1032), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5434 = _5430.x;
      _5435 = _5430.y;
    } else {
      _5434 = _2839;
      _5435 = _2840;
    }
    _5439 = (_5434 * _5416) + _5435;
    _5440 = (_5434 * _5417) + _5435;
    _5441 = (_5434 * _5418) + _5435;
    _5443 = (1.0f - _5434) - _5435;
    _5450 = ((0.96f - _5413) * 0.04761905f) + _5416;
    _5451 = ((0.96f - _5414) * 0.04761905f) + _5417;
    _5452 = ((0.96f - _5415) * 0.04761905f) + _5418;
    _5469 = saturate(1.0f - _3125);  // [sem: expr_sat]
    _5470 = (((_5439 * _5450) / (1.0f - (_5443 * _5450))) * _5443) * _5469;
    _5471 = (((_5440 * _5451) / (1.0f - (_5443 * _5451))) * _5443) * _5469;
    _5472 = (((_5441 * _5452) / (1.0f - (_5443 * _5452))) * _5443) * _5469;
    _5483 = float(1.0h - _5395);
    _5493 = half(((_5483 * _5398) * saturate((1.0f - _5439) - _5470)) + _5470);
    _5494 = half(((_5483 * _5399) * saturate((1.0f - _5440) - _5471)) + _5471);
    _5495 = half(((_5483 * _5400) * saturate((1.0f - _5441) - _5472)) + _5472);
    if (_3555 == 65) {
      _5504 = _exposure2.x;
      _5505 = max(1e-06f, _5504);
      _5513 = (exp2(log2(saturate(dot(float3(_3538, _3539, _3540), float3(_1024, _1025, _1026)))) * 16.0f) * 50.265484f) / (((_5505 * _5505) * 1e+06f) + 1.0f);
      _5530 = (((((float(_5493) * _5312) * _5513) - _5312) * _982) + _5312);
      _5531 = (((((float(_5494) * _5313) * _5513) - _5313) * _982) + _5313);
      _5532 = (((((float(_5495) * _5314) * _5513) - _5314) * _982) + _5314);
    } else {
      _5530 = _5312;
      _5531 = _5313;
      _5532 = _5314;
    }
    _5537 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x) * 0.31830987f;
    _5545 = _renderParams2.x;
    if (and(_3628, (_5545 == 0.0f))) {
      _5559 = true;
      _5560 = (half)(exp2((half)((half)(log2(_5493)) * 0.5h)));
      _5561 = (half)(exp2((half)((half)(log2(_5494)) * 0.5h)));
      _5562 = (half)(exp2((half)((half)(log2(_5495)) * 0.5h)));
    } else {
      _5559 = false;
      _5560 = _5493;
      _5561 = _5494;
      _5562 = _5495;
    }
    _5563 = float(_5560);
    _5564 = float(_5561);
    _5565 = float(_5562);
    _5569 = (min(65535.0f, _5059) + _3134) + (_5563 * ((_5537 * _3487) + _5530));
    _5570 = (min(65535.0f, _5060) + _3135) + (_5564 * ((_5537 * _3488) + _5531));
    _5571 = (min(65535.0f, _5061) + _3136) + (_5565 * ((_5537 * _3489) + _5532));
    _5600 = exp2((saturate(_452) * 20.0f) + -8.0f) + -0.00390625f;
    _5601 = _5600 * select((_449 < 0.04045f), (_449 * 0.07739938f), exp2(log2((_449 + 0.055f) * 0.94786733f) * 2.4f));
    _5602 = _5600 * select((_450 < 0.04045f), (_450 * 0.07739938f), exp2(log2((_450 + 0.055f) * 0.94786733f) * 2.4f));
    _5603 = _5600 * select((_451 < 0.04045f), (_451 * 0.07739938f), exp2(log2((_451 + 0.055f) * 0.94786733f) * 2.4f));
    _5616 = ((_5601 * 0.61312f) + (_5602 * 0.33951f)) + (_5603 * 0.04737f);
    _5617 = ((_5601 * 0.0702f) + (_5602 * 0.91636f)) + (_5603 * 0.01345f);
    _5618 = ((_5601 * 0.02062f) + (_5602 * 0.10958f)) + (_5603 * 0.8698f);
    if (_375) {
      _5624 = (_5616 + _5569);
      _5625 = (_5617 + _5570);
      _5626 = (_5618 + _5571);
    } else {
      _5624 = _5569;
      _5625 = _5570;
      _5626 = _5571;
    }
    _5636 = (_5624 * select(_5559, _5563, 1.0f)) + (_5397 * _5364);
    _5637 = (_5625 * select(_5559, _5564, 1.0f)) + (_5397 * _5365);
    _5638 = (_5626 * select(_5559, _5565, 1.0f)) + (_5397 * _5366);
    if (!_145) {
      _5640 = QuadReadLaneAt(_5636, 0);
      _5641 = QuadReadLaneAt(_5637, 0);
      _5642 = QuadReadLaneAt(_5638, 0);
      _5643 = QuadReadLaneAt(_5636, 1);
      _5644 = QuadReadLaneAt(_5637, 1);
      _5645 = QuadReadLaneAt(_5638, 1);
      _5649 = QuadReadLaneAt(_5636, 2);
      _5650 = QuadReadLaneAt(_5637, 2);
      _5651 = QuadReadLaneAt(_5638, 2);
      _5655 = QuadReadLaneAt(_5636, 3);
      _5656 = QuadReadLaneAt(_5637, 3);
      _5657 = QuadReadLaneAt(_5638, 3);
      _5665 = ((((_5643 + _5640) + _5649) + _5655) * 0.25f);
      _5666 = ((((_5644 + _5641) + _5650) + _5656) * 0.25f);
      _5667 = ((((_5645 + _5642) + _5651) + _5657) * 0.25f);
    } else {
      _5665 = _5636;
      _5666 = _5637;
      _5667 = _5638;
    }
    _5670 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_5670) {
      _5672 = dot(float3(_5665, _5666, _5667), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _5665), min(60000.0f, _5666), min(60000.0f, _5667), min(60000.0f, select((_1623 != 0), (-0.0f - _5672), _5672)));
    }
    if (!_145) {
      _5685 = QuadReadLaneAt(_5364, 0);
      _5686 = QuadReadLaneAt(_5365, 0);
      _5687 = QuadReadLaneAt(_5366, 0);
      _5688 = QuadReadLaneAt(_5364, 1);
      _5689 = QuadReadLaneAt(_5365, 1);
      _5690 = QuadReadLaneAt(_5366, 1);
      _5694 = QuadReadLaneAt(_5364, 2);
      _5695 = QuadReadLaneAt(_5365, 2);
      _5696 = QuadReadLaneAt(_5366, 2);
      _5700 = QuadReadLaneAt(_5364, 3);
      _5701 = QuadReadLaneAt(_5365, 3);
      _5702 = QuadReadLaneAt(_5366, 3);
      _5710 = ((((_5688 + _5685) + _5694) + _5700) * 0.25f);
      _5711 = ((((_5689 + _5686) + _5695) + _5701) * 0.25f);
      _5712 = ((((_5690 + _5687) + _5696) + _5702) * 0.25f);
    } else {
      _5710 = _5364;
      _5711 = _5365;
      _5712 = _5366;
    }
    _5727 = _isPhotosensitiveMode_isAllolwBlood;
    _5732 = _exposure0.y;
    _5735 = (min(_5732, 20.0f) * 0.01f) * select(((_5727 & 2) != 0), 0.02f, 1.0f);
    _5742 = max(min(60000.0f, (_5735 * (pow(_5710, 1.25f)))), 1e-05f);
    _5743 = max(min(60000.0f, (_5735 * (pow(_5711, 1.25f)))), 1e-05f);
    _5744 = max(min(60000.0f, (_5735 * (pow(_5712, 1.25f)))), 1e-05f);
    _5750 = (max(max(_5742, _5743), _5744) + min(min(_5742, _5743), _5744)) * 0.5f;
    _5754 = min(_5750, 100.0f);
    _5755 = _5754 * (_5742 / _5750);
    _5756 = _5754 * (_5743 / _5750);
    _5757 = _5754 * (_5744 / _5750);
    _5758 = (float)((int)(_102));
    _5759 = (float)((int)(_104));
    _5763 = _bufferSizeAndInvSize.z;
    _5764 = _bufferSizeAndInvSize.w;
    _5766 = _glareSourceSpecularSize.x;
    _5767 = _glareSourceSpecularSize.y;
    _5768 = (float)((uint)((uint)(_5766)));
    _5769 = (float)((uint)((uint)(_5767)));
    _5770 = _5768 * _5763;
    _5772 = _5769 * _5764;
    _5776 = (int)(floor(_5770 * (_5758 + 1.0f)));
    _5777 = (int)(floor(_5772 * (_5759 + 1.0f)));
    if (_5670) {
      [branch]
      if (and((_5777 != ((int)(floor(_5772 * (_5759 + -1.0f))))), (_5776 != ((int)(floor(_5770 * (_5758 + -1.0f))))))) {
        _5797 = ((((float)((int)(_5776))) + 0.5f) / _5768) + _1110;
        _5798 = ((((float)((int)(_5777))) + 0.5f) / _5769) - _1111;
        _5800 = _glareSourceSpecularHistoryWeight;
        _5810 = select(or(or((_5797 < 0.0f), (_5797 > 1.0f)), or((_5798 < 0.0f), (_5798 > 1.0f))), 1.0f, saturate(max(_5800, max(_1822, saturate(1.0f - (saturate(_1657) * 2.0f))))));
        [branch]
        if (_5810 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _5815 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5797, _5798), 0.0f);
          _5822 = min(0.0f, (-0.0f - _5815.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5823 = min(0.0f, (-0.0f - _5815.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5824 = min(0.0f, (-0.0f - _5815.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5835 = (((_5822 + _5755) * _5810) - _5822);
          _5836 = (((_5823 + _5756) * _5810) - _5823);
          _5837 = (((_5824 + _5757) * _5810) - _5824);
        } else {
          _5835 = _5755;
          _5836 = _5756;
          _5837 = _5757;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_5776, _5777)] = float3(_5835, _5836, _5837);
      }
    }
    if (_5091) {
      _5849 = and((_5395 == 0.0h), and(and((_5560 < 0.010002136h), (_5561 < 0.010002136h)), (_5562 < 0.010002136h)));
    } else {
      _5849 = false;
    }
    _5850 = (_3555 == 96);
    if (or(or(_5091, or(_5850, _3628)), and((_124 <= 10.0f), _3657))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5364)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5365)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5366)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2592)))))));
      _5875 = _enableSpecularBlur;
      if (or(_5850, or(_3628, (_5875 != 0)))) {
        _5888 = (_5624 + _5364);
        _5889 = (_5625 + _5365);
        _5890 = (_5626 + _5366);
      } else {
        _5888 = _5624;
        _5889 = _5625;
        _5890 = _5626;
      }
    } else {
      _5888 = (_5624 + _5364);
      _5889 = (_5625 + _5365);
      _5890 = (_5626 + _5366);
    }
    if (and(_375, ((uint)((int)(_3555) + (int)(-51)) > (uint)16))) {
      _5895 = dot(float3(_5616, _5617, _5618), float3(0.212671f, 0.71516f, 0.072169f));
      _5899 = max((max(_5895, 1.0f) / max(_5895, 0.1f)), 0.0f);
      _5910 = ((_5888 - _5616) + (_5899 * _5616));
      _5911 = ((_5889 - _5617) + (_5899 * _5617));
      _5912 = ((_5890 - _5618) + (_5899 * _5618));
    } else {
      _5910 = _5888;
      _5911 = _5889;
      _5912 = _5890;
    }
    _5913 = min(60000.0f, _5910);
    _5914 = min(60000.0f, _5911);
    _5915 = min(60000.0f, _5912);
    if (!_129) {
      [branch]
      if (_5849) {
        _5920 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _5921 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _5922 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _5927 = (_5920 + _5913);
        _5928 = (_5921 + _5914);
        _5929 = (_5922 + _5915);
      } else {
        _5927 = _5913;
        _5928 = _5914;
        _5929 = _5915;
      }
      _5931 = _renderParams.y;
      if (!(_5931 == 0.0f)) {
        _5935 = _exposure3.w;
        _5938 = dot(float3(_5927, _5928, _5929), float3(0.212671f, 0.71516f, 0.072169f));
        _5939 = min((max(0.01f, _5935) * 4096.0f), _5938);
        _5943 = max(1e-09f, _5938);
        _5948 = ((_5939 * _5927) / _5943);
        _5949 = ((_5939 * _5928) / _5943);
        _5950 = ((_5939 * _5929) / _5943);
      } else {
        _5948 = _5927;
        _5949 = _5928;
        _5950 = _5929;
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
        _5948 *= _rndx_ao;
        _5949 *= _rndx_ao;
        _5950 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_5948, _5949, _5950, 1.0f);
    }
  }
}
