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

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t40, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t228, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t144, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t60, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t153, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t156, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t70, space36);

Texture2D<half4> __3__36__0__0__g_sceneDiffuse : register(t195, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t196, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t71, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t72, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t73, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t74, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t26, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t76, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t61, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t80, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t64, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t81, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t82, space36);

Texture2D<float> __3__36__0__0__g_caustic : register(t83, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t19, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t27, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t66, space36);

Texture2D<float3> __3__36__0__0__g_glareSourceSpecularPrev : register(t90, space36);

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t91, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u10, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u8, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u13, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u14, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u19, space38);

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
  uint _sceneVisibilityLayerMask;
  float _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b29, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b43, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b47, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b48, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b28, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b44, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
};

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b35, space35) {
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
  uint2 _glareSourceSpecularSize : packoffset(c005.y);
  float _glareSourceSpecularHistoryWeight : packoffset(c005.w);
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
  int _74;
  int _75;
  int4 _83;
  int _93;
  int _97;
  uint _103;
  uint _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _113;
  float _114;
  float _116;
  uint2 _119;
  int _121;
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
  float _448;
  float _449;
  float _450;
  float _451;
  float _485;
  float _486;
  float _487;
  float _488;
  int _494;
  half _495;
  float _496;
  float _497;
  float _498;
  float _499;
  float _527;
  half _528;
  float _537;
  float _556;
  float _557;
  float _564;
  half _565;
  float _566;
  float _567;
  float _568;
  float _570;
  half _571;
  float _572;
  float _573;
  float _574;
  half _583;
  float _605;
  float _924;
  float _938;
  half _939;
  float _940;
  float _941;
  float _942;
  int _943;
  float _944;
  float _945;
  float _946;
  bool _968;
  bool _971;
  bool _972;
  float _990;
  float _1001;
  float _1002;
  half _1012;
  half _1013;
  half _1014;
  half _1015;
  half _1016;
  float _1017;
  float _1018;
  float _1030;
  bool _1053;
  float _1062;
  float _1103;
  float _1104;
  float _1195;
  float _1273;
  float _1454;
  float _1455;
  float _1456;
  float _1457;
  int _1458;
  float _1621;
  int _1622;
  float _1679;
  float _1719;
  float _1806;
  float _1807;
  float _1808;
  float _1809;
  float _1811;
  float _1812;
  float _1813;
  float _1814;
  float _1818;
  float _1819;
  float _1820;
  float _1821;
  float _1822;
  float _1847;
  half _1873;
  bool _1886;
  half _1929;
  int _1930;
  float _1931;
  float _1932;
  float _1933;
  float _1951;
  float _2055;
  float _2074;
  float _2078;
  float _2102;
  float _2208;
  bool _2209;
  float _2210;
  float _2227;
  float _2236;
  float _2253;
  float _2368;
  int _2369;
  int _2370;
  float _2371;
  float _2372;
  float _2373;
  float _2374;
  float _2519;
  float _2520;
  float _2521;
  float _2522;
  float _2593;
  float _2606;
  float _2607;
  float _2608;
  float _2662;
  float _2663;
  float _2727;
  float _2728;
  float _2729;
  float _2798;
  float _2799;
  float _2800;
  float _2815;
  float _2816;
  float _2817;
  float _2818;
  float _2819;
  bool _2881;
  bool _2882;
  float _2920;
  float _2921;
  float _2922;
  float _2923;
  float _2989;
  float _2992;
  float _2993;
  float _2994;
  float _2995;
  float _3030;
  float _3031;
  float _3032;
  float _3047;
  float _3048;
  float _3049;
  float _3050;
  float _3079;
  float _3080;
  float _3081;
  float _3082;
  float _3083;
  half _3090;
  half _3091;
  half _3092;
  half _3093;
  half _3094;
  float _3095;
  float _3101;
  half _3102;
  half _3103;
  half _3104;
  half _3105;
  half _3106;
  float _3107;
  float _3108;
  float _3109;
  float _3110;
  float _3111;
  float _3112;
  half _3149;
  half _3150;
  half _3151;
  float _3166;
  float _3167;
  float _3168;
  float _3192;
  float _3226;
  float _3250;
  float _3315;
  float _3413;
  float _3414;
  float _3415;
  bool _3483;
  bool _3504;
  bool _3506;
  bool _3507;
  float _3530;
  int _3531;
  float _3532;
  float _3533;
  float _3534;
  float _3535;
  float _3581;
  float _3618;
  float _3625;
  float _3626;
  float _3627;
  bool _3651;
  bool _3654;
  bool _3655;
  float _3672;
  float _3673;
  float _3674;
  float _3714;
  float _3856;
  float _4022;
  float _4023;
  float _4024;
  float _4025;
  float _4026;
  float _4027;
  float _4028;
  float _4029;
  float _4030;
  float _4202;
  float _4203;
  float _4204;
  float _4205;
  float _4206;
  float _4207;
  float _4208;
  float _4209;
  float _4210;
  float _4300;
  float _4301;
  float _4302;
  float _4341;
  float _4342;
  float _4343;
  float _4346;
  float _4347;
  float _4348;
  float _4374;
  float _4375;
  float _4376;
  float _4377;
  float _4378;
  float _4379;
  float _4445;
  float _4446;
  float _4447;
  float _4448;
  float _4449;
  float _4450;
  float _4451;
  float _4452;
  float _4484;
  float _4485;
  float _4486;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4494;
  float _4506;
  float _4507;
  float _4508;
  float _4520;
  float _4521;
  float _4522;
  float _4825;
  float _4841;
  float _4842;
  float _4843;
  float _4844;
  float _4845;
  float _4846;
  float _4847;
  float _4848;
  float _4849;
  float _4860;
  float _4861;
  float _4862;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4878;
  float _4879;
  float _4880;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4885;
  float _4887;
  float _4888;
  float _4889;
  float _4890;
  float _4891;
  float _4892;
  float _4893;
  float _4894;
  float _4895;
  float _4896;
  float _4897;
  float _4898;
  float _4912;
  float _4913;
  float _5028;
  float _5029;
  float _5030;
  float _5031;
  float _5032;
  float _5033;
  float _5034;
  float _5035;
  float _5036;
  float _5080;
  float _5102;
  float _5161;
  float _5196;
  float _5197;
  float _5292;
  float _5293;
  float _5294;
  bool _5321;
  half _5322;
  half _5323;
  half _5324;
  float _5386;
  float _5387;
  float _5388;
  float _5427;
  float _5428;
  float _5429;
  float _5472;
  float _5473;
  float _5474;
  float _5631;
  float _5632;
  float _5633;
  bool _5645;
  float _5675;
  float _5676;
  float _5677;
  float _5697;
  float _5698;
  float _5699;
  float _5714;
  float _5715;
  float _5716;
  float _5735;
  float _5736;
  float _5737;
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
  bool _336;
  half4 _339;
  float4 _354;
  bool _376;
  float _377;
  float _378;
  float _379;
  float _381;
  float _383;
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
  float4 _442;
  uint _470;
  int _472;
  float4 _479;
  bool _501;
  bool _502;
  bool _503;
  float _509;
  float _512;
  float _540;
  float _541;
  float _543;
  float _544;
  float _545;
  float _559;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _590;
  float _606;
  float _610;
  float _611;
  float _612;
  float _613;
  float _617;
  float _625;
  float _629;
  float _632;
  float _633;
  float _634;
  float _635;
  float _639;
  float _640;
  float _651;
  float _656;
  float _657;
  float _661;
  float _662;
  float _666;
  float _678;
  float _682;
  float _704;
  float _714;
  float _715;
  float _716;
  float _725;
  float2 _734;
  float2 _737;
  float2 _740;
  float _745;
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
  float _772;
  float _773;
  float _774;
  float _775;
  float _776;
  float _777;
  float _785;
  float _786;
  float _787;
  float _788;
  float _790;
  float _791;
  float _792;
  float _793;
  float _794;
  float _795;
  float _796;
  float _797;
  float _807;
  float _830;
  float _834;
  float _838;
  float _856;
  float _863;
  float _864;
  float _865;
  float _874;
  float _881;
  float _888;
  float _916;
  float _917;
  float _918;
  float _919;
  float _953;
  float _954;
  float _955;
  half2 _957;
  bool _965;
  bool _977;
  bool _978;
  float _981;
  bool _983;
  bool _985;
  uint _992;
  half _1003;
  bool _1007;
  int _1019;
  bool _1020;
  bool _1021;
  bool _1022;
  float _1023;
  float _1024;
  float _1025;
  float _1026;
  float _1031;
  int _1032;
  bool _1033;
  float _1090;
  float2 _1097;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  float _1112;
  float _1120;
  float _1126;
  float _1127;
  int _1130;
  int _1131;
  float _1132;
  float _1133;
  float _1138;
  float _1139;
  int4 _1142;
  int _1165;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1210;
  float _1227;
  float _1228;
  float _1231;
  bool _1246;
  float _1248;
  float _1250;
  bool _1254;
  float _1281;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1295;
  float _1308;
  float _1309;
  float _1310;
  float _1311;
  int _1313;
  int _1314;
  int _1315;
  int _1316;
  bool _1338;
  int _1340;
  bool _1342;
  int _1344;
  bool _1346;
  int _1348;
  bool _1350;
  bool _1363;
  bool _1365;
  bool _1374;
  bool _1396;
  int4 _1460;
  float _1479;
  float _1480;
  float _1481;
  float _1483;
  float _1488;
  float _1503;
  float _1504;
  float _1505;
  float _1507;
  float _1512;
  float _1527;
  float _1528;
  float _1529;
  float _1531;
  float _1536;
  float _1551;
  float _1552;
  float _1553;
  float _1555;
  float _1560;
  float _1563;
  float _1580;
  float _1581;
  float _1582;
  float _1583;
  float _1588;
  float _1590;
  float _1592;
  float _1594;
  float _1596;
  float _1597;
  float _1598;
  float _1599;
  int _1602;
  int _1603;
  int _1611;
  int _1613;
  float _1632;
  uint _1633;
  half4 _1635;
  uint _1640;
  half4 _1641;
  half4 _1646;
  half4 _1651;
  float _1656;
  float _1665;
  float _1670;
  float _1683;
  bool _1684;
  float _1685;
  float4 _1688;
  float _1693;
  float _1696;
  float _1698;
  float _1699;
  float _1700;
  float _1701;
  float _1761;
  float _1778;
  float _1779;
  float _1780;
  float _1785;
  float _1801;
  float _1829;
  float _1830;
  float _1831;
  float _1838;
  float _1839;
  float _1840;
  float _1848;
  float _1854;
  float _1864;
  float _1865;
  float _1866;
  float _1868;
  float _1874;
  bool _1878;
  bool _1888;
  half _1891;
  uint _1914;
  int _1916;
  float4 _1923;
  float _1934;
  float _1935;
  float _1939;
  float _1942;
  float _1955;
  float _1973;
  float _1977;
  float _1981;
  float _1983;
  float _1991;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  float _1996;
  float _1997;
  int _2006;
  bool _2009;
  float _2011;
  float _2012;
  float _2013;
  float _2014;
  float _2015;
  float _2020;
  float _2046;
  float _2057;
  float _2063;
  float _2084;
  float _2088;
  float _2103;
  float _2104;
  float _2117;
  float _2118;
  float _2119;
  float _2120;
  float _2137;
  float _2138;
  float _2139;
  float _2140;
  float _2160;
  float _2176;
  float _2178;
  float _2194;
  float _2211;
  float _2212;
  bool _2214;
  float _2232;
  float _2254;
  bool _2256;
  float _2267;
  float _2268;
  int _2271;
  int _2272;
  float _2273;
  float _2274;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  int4 _2304;
  int _2311;
  float _2340;
  float _2341;
  float _2342;
  float _2343;
  uint _2375;
  half4 _2377;
  uint _2390;
  half4 _2391;
  half4 _2408;
  half4 _2425;
  float _2454;
  float _2456;
  float _2458;
  float _2460;
  float _2461;
  float _2470;
  float _2477;
  float _2478;
  float _2480;
  float _2487;
  float _2530;
  float _2531;
  float _2532;
  float _2533;
  float _2546;
  float _2556;
  float _2557;
  float _2558;
  float _2568;
  float _2573;
  bool _2574;
  int _2576;
  bool _2596;
  float _2597;
  float _2598;
  float _2599;
  float _2600;
  float _2610;
  float _2611;
  float _2612;
  bool _2614;
  float _2615;
  float _2616;
  float _2617;
  float2 _2632;
  float2 _2638;
  float _2645;
  float _2646;
  float _2648;
  float _2656;
  float _2658;
  float _2665;
  float _2668;
  float _2669;
  float _2671;
  float _2679;
  float _2680;
  float _2681;
  float4 _2686;
  float _2690;
  float _2691;
  float _2692;
  float _2694;
  float _2698;
  float _2699;
  float _2700;
  float _2702;
  float2 _2715;
  float _2722;
  float _2735;
  float2 _2740;
  float2 _2745;
  float _2749;
  float _2751;
  float _2768;
  float _2772;
  float _2773;
  float _2774;
  float _2781;
  float2 _2805;
  float _2822;
  float _2829;
  float _2830;
  float _2831;
  float _2852;
  float4 _2862;
  bool _2892;
  float4 _2914;
  float _2930;
  float _2933;
  float _2946;
  float _2947;
  float _2948;
  float _2953;
  float _2958;
  float _2969;
  float _2987;
  float _2999;
  bool _3000;
  float _3003;
  float _3051;
  float _3052;
  float _3053;
  float _3058;
  float _3061;
  float _3068;
  float _3069;
  half4 _3114;
  uint _3121;
  float _3137;
  float _3138;
  float _3139;
  float _3141;
  bool _3154;
  float _3257;
  float _3258;
  float _3259;
  float _3260;
  float _3266;
  float _3271;
  float _3277;
  float _3285;
  float _3292;
  float2 _3320;
  float _3342;
  float _3360;
  float _3361;
  float _3362;
  float _3378;
  float _3386;
  float _3398;
  float _3401;
  float _3407;
  float _3435;
  float _3437;
  float _3444;
  float _3445;
  float _3446;
  float _3447;
  float _3463;
  float _3464;
  float _3465;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3475;
  float _3476;
  float _3477;
  float _3485;
  float _3486;
  bool _3489;
  bool _3492;
  bool _3501;
  float _3514;
  float _3515;
  float _3516;
  uint16_t _3518;
  bool _3538;
  float _3542;
  float _3543;
  float _3544;
  float _3545;
  float _3556;
  float _3561;
  float _3562;
  float _3563;
  float _3565;
  float _3566;
  float _3567;
  float _3568;
  bool _3571;
  float _3573;
  bool _3574;
  float _3587;
  float _3597;
  float _3598;
  float _3599;
  float _3600;
  int _3601;
  bool _3602;
  bool _3605;
  float _3619;
  float _3628;
  float _3629;
  bool _3631;
  float _3633;
  float _3634;
  float _3635;
  bool _3637;
  float _3660;
  float _3675;
  float _3676;
  float _3677;
  float _3678;
  float _3679;
  float _3680;
  float _3682;
  float _3683;
  float _3684;
  float _3685;
  float _3686;
  float _3687;
  float _3689;
  float _3691;
  float _3692;
  float _3694;
  bool _3695;
  bool _3696;
  bool _3697;
  float _3699;
  float _3728;
  float _3732;
  float4 _3737;
  float _3744;
  float _3745;
  float _3746;
  float _3747;
  float _3758;
  float _3759;
  float _3765;
  float _3769;
  float _3770;
  float _3771;
  float _3775;
  float _3776;
  float _3777;
  float _3784;
  float _3788;
  float _3797;
  float _3806;
  float _3809;
  float _3810;
  float _3811;
  float _3812;
  float _3813;
  float _3817;
  float _3818;
  float _3819;
  float _3820;
  float _3822;
  float _3828;
  float _3834;
  float _3835;
  float _3841;
  float _3844;
  float _3860;
  float _3869;
  float _3874;
  float _3880;
  float _3881;
  float _3885;
  float _3886;
  float _3891;
  float _3903;
  float _3907;
  float _3917;
  float _3918;
  float _3922;
  float _3924;
  float _3925;
  float _3941;
  float _3948;
  float _3958;
  float _3969;
  float _3974;
  float _3993;
  float _3995;
  float _3997;
  float _3999;
  float _4006;
  float _4007;
  float _4008;
  float _4018;
  float _4019;
  float _4020;
  bool _4032;
  bool _4033;
  bool _4034;
  float _4049;
  float _4055;
  float _4056;
  float _4057;
  float _4058;
  float _4059;
  float _4060;
  float _4061;
  float _4068;
  float _4081;
  float _4084;
  float _4085;
  float _4087;
  float _4090;
  float _4091;
  float _4092;
  float _4096;
  float _4097;
  float _4098;
  float _4099;
  float _4100;
  float _4101;
  float _4113;
  float _4117;
  float _4121;
  float _4122;
  float _4123;
  float _4124;
  float _4136;
  float _4140;
  float _4156;
  float _4161;
  float _4162;
  float _4172;
  float _4197;
  float _4213;
  float _4214;
  float _4215;
  float _4216;
  float _4219;
  float _4220;
  float _4221;
  float _4226;
  float _4227;
  float _4254;
  float _4257;
  float _4258;
  float _4260;
  float _4263;
  float _4264;
  float _4268;
  float _4269;
  float _4270;
  float _4272;
  float _4273;
  float _4285;
  float _4289;
  float _4310;
  float _4322;
  float _4326;
  float _4333;
  float _4351;
  float _4360;
  float _4382;
  float _4386;
  float _4387;
  float _4388;
  float _4389;
  float _4390;
  float _4391;
  float _4393;
  float _4394;
  float _4395;
  float _4396;
  float _4397;
  float _4398;
  float _4399;
  float _4401;
  float _4403;
  float _4405;
  float _4416;
  float _4419;
  float _4474;
  float _4475;
  float _4476;
  float _4498;
  float _4512;
  float _4524;
  float _4528;
  float _4529;
  float _4531;
  float _4536;
  float _4544;
  float _4550;
  float _4552;
  float _4557;
  float _4572;
  float _4582;
  float _4585;
  float _4592;
  float _4593;
  float _4594;
  float _4600;
  float2 _4609;
  float2 _4612;
  float2 _4615;
  float _4624;
  float _4625;
  float _4626;
  float _4627;
  float _4628;
  float _4629;
  float _4630;
  float _4631;
  float _4632;
  float _4633;
  float _4634;
  float _4635;
  float _4636;
  float _4637;
  float _4638;
  float _4639;
  float _4640;
  float _4641;
  float _4651;
  float _4652;
  float _4653;
  float _4654;
  float _4655;
  float _4656;
  float _4664;
  float _4665;
  float _4666;
  float _4667;
  float _4669;
  float _4670;
  float _4671;
  float _4672;
  float _4673;
  float _4674;
  float _4678;
  float _4679;
  float _4689;
  float _4712;
  float _4716;
  float _4720;
  float _4738;
  float _4745;
  float _4746;
  float _4747;
  float _4751;
  float _4758;
  float _4765;
  float _4773;
  float _4794;
  float _4826;
  float _4836;
  float _4863;
  float _4864;
  float _4865;
  float _4867;
  float _4869;
  float _4871;
  float _4906;
  float _4908;
  float _4915;
  float _4918;
  float _4919;
  float _4921;
  float4 _4929;
  float _4933;
  float _4934;
  float _4935;
  float _4937;
  float _4941;
  float _4942;
  float _4943;
  float _4945;
  float _4946;
  float _4947;
  float _4948;
  float _4960;
  float _4961;
  float _4964;
  float _4965;
  float _4979;
  float _4981;
  float _4983;
  float _4984;
  float _4986;
  float _5002;
  float _5009;
  float _5014;
  float _5043;
  float _5044;
  float _5045;
  uint _5048;
  bool _5063;
  float _5115;
  float _5128;
  float _5132;
  float _5133;
  float _5134;
  float _5137;
  half _5151;
  float _5152;
  float _5153;
  float _5154;
  float _5162;
  float _5168;
  float _5175;
  float _5176;
  float _5177;
  float _5178;
  float _5179;
  float _5180;
  float2 _5192;
  float _5201;
  float _5202;
  float _5203;
  float _5205;
  float _5212;
  float _5213;
  float _5214;
  float _5231;
  float _5232;
  float _5233;
  float _5234;
  float _5245;
  half _5255;
  half _5256;
  half _5257;
  float _5267;
  float _5275;
  float _5299;
  float _5325;
  float _5326;
  float _5327;
  float _5331;
  float _5332;
  float _5333;
  float _5362;
  float _5363;
  float _5364;
  float _5365;
  float _5378;
  float _5379;
  float _5380;
  float _5398;
  float _5399;
  float _5400;
  float _5402;
  float _5403;
  float _5404;
  float _5405;
  float _5406;
  float _5407;
  float _5411;
  float _5412;
  float _5413;
  float _5417;
  float _5418;
  float _5419;
  bool _5432;
  float _5434;
  float _5447;
  float _5448;
  float _5449;
  float _5450;
  float _5451;
  float _5452;
  float _5456;
  float _5457;
  float _5458;
  float _5462;
  float _5463;
  float _5464;
  float _5497;
  float _5498;
  float _5505;
  float _5506;
  float _5507;
  float _5513;
  float _5517;
  float _5521;
  float _5522;
  float _5531;
  float _5532;
  float _5533;
  float _5535;
  int _5539;
  int _5540;
  float _5560;
  float _5561;
  float _5573;
  float3 _5575;
  float _5585;
  float _5586;
  float _5587;
  float _5593;
  float _5597;
  float _5604;
  float _5605;
  float _5606;
  float3 _5611;
  float _5618;
  float _5619;
  float _5620;
  float _5682;
  float _5686;
  float _5700;
  float _5701;
  float _5702;
  float _5707;
  float _5708;
  float _5709;
  float _5725;
  float _5726;
  float _5730;
  int _60[4];
  _74 = (int)(SV_GroupID.x) & 15;
  _75 = (uint)((uint)(_74)) >> 2;
  _83 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _60[0] = _83.x;
  _60[1] = _83.y;
  _60[2] = _83.z;
  _60[3] = _83.w;
  _93 = _60[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _97 = select((((int)(SV_GroupID.x) & 16) == 0), _93, ((uint)((uint)(_93)) >> 16));
  _103 = (uint)((uint)((uint)((int)((int)(_74) - (int)((int)(_75) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_97)) << 5)) & 8160));
  _105 = (uint)((uint)((uint)((int)(_75) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_97)) >> 3) & 8160));
  _106 = (float)((uint)((uint)(_103)));
  _107 = (float)((uint)((uint)(_105)));
  _108 = _106 + 0.5f;
  _109 = _107 + 0.5f;
  _113 = _108 * _bufferSizeAndInvSize.z;
  _114 = _109 * _bufferSizeAndInvSize.w;
  _116 = __3__36__0__0__g_depth.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_depth_load]
  _119 = __3__36__0__0__g_stencil.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _121 = _119.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _124 = max(1e-07f, _116.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _125 = _nearFarProj.x / _124;
  _130 = ((_116.x < 1e-07f) || (_116.x == 1.0f)) || (_121 == 10);
  _131 = (float)((bool)(_130));
  _132 = QuadReadLaneAt(_131, 0);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_131, 1);
  _135 = !(_134 == 0.0f);
  _136 = QuadReadLaneAt(_131, 2);
  _137 = !(_136 == 0.0f);
  _138 = QuadReadLaneAt(_131, 3);
  _139 = !(_138 == 0.0f);
  if (!(((_133 && _135) && _137) && _139)) {
    _146 = ((_133 || _135) || _137) || _139;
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
    _211 = _119.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_211 == 24)) {
      _225 = ((half)(_181 * 2.0h)) + -1.0h;
      _226 = ((half)(_185 * 2.0h)) + -1.0h;
      _231 = float(_225 + _226) * 0.5f;
      _232 = float(_225 - _226) * 0.5f;
      _236 = (1.0f - abs(_231)) - abs(_232);
      _238 = rsqrt(dot(float3(_231, _232, _236), float3(_231, _232, _236)));  // [sem: invLength]
      _245 = float(_208);
      _246 = float(_209);
      _247 = float(_210);
      _249 = select((_210 >= 0.0h), 1.0f, -1.0f);
      _252 = -0.0f - (1.0f / (_249 + _247));
      _253 = _246 * _252;
      _254 = _253 * _245;
      _255 = _249 * _245;
      _262 = float(half(_238 * _231));
      _263 = float(half(_238 * _232));
      _264 = float(half(_238 * _236));
      _280 = (half)(half(((float)((uint)((uint)(_148.z & 255)))) * 0.003921569f));
      _281 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_148.z)) >> 8) & 255)))) * 0.003921569f));
      _282 = (half)(half(mad(_264, _245, mad(_263, _254, (_262 * (((_255 * _245) * _252) + 1.0f))))));
      _283 = (half)(half(mad(_264, _246, mad(_263, ((_253 * _246) + _249), ((_262 * _249) * _254)))));
      _284 = (half)(half(mad(_264, _247, mad(_263, (-0.0f - _246), (-0.0f - (_255 * _262))))));
    } else {
      _280 = _185;
      _281 = _181;
      _282 = _208;
      _283 = _209;
      _284 = _210;
    }
    _286 = rsqrt((half)(dot(half3(_282, _283, _284), half3(_282, _283, _284))));  // [sem: invLength]
    _290 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    _291 = saturate((half)(_167 * _167));  // [sem: expr_sat]
    _292 = saturate((half)(_172 * _172));  // [sem: expr_sat]
    // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_291 * 0.3395996h)) + ((half)(_290 * 0.61328125h)))) + ((half)(_292 * 0.04736328h))));
    // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_291 * 0.9165039h)) + ((half)(_290 * 0.07019043h)))) + ((half)(_292 * 0.013450623h))));
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_291 * 0.109558105h)) + ((half)(_290 * 0.020614624h)))) + ((half)(_292 * 0.8696289h))));
    if (!((uint)((int)(_121) + (int)(-65)) < (uint)2)) {
      _322 = ((half)(_286 * _282));
      _323 = ((half)(_286 * _283));
      _324 = ((half)(_286 * _284));
      _325 = (half)(select(((_121 == 24) || (_121 == 29)), 0.0f, _176));
    } else {
      _322 = _208;
      _323 = _209;
      _324 = _210;
      _325 = _176;
    }
    half4 _327 = __3__36__0__0__g_diffuseResult.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _331 = float(_327.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _332 = float(_327.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _333 = float(_327.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _336 = (_renderParams2.y > 0.0f);
    [branch]
    if (_336) {
      half4 _339 = __3__36__0__0__g_sceneDiffuse.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _350 = (float(_339.x) + _331);
      _351 = (float(_339.y) + _332);
      _352 = (float(_339.z) + _333);
    } else {
      _350 = _331;
      _351 = _332;
      _352 = _333;
    }
    _354 = __3__36__0__0__g_specularResult.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    if ((uint)_121 > (uint)11) {
      if (!(((uint)_121 < (uint)21) || (_121 == 107))) {
        _368 = (_121 == 40);
      } else {
        _368 = true;
      }
    } else {
      if (!(_211 == 6)) {
        _368 = (_121 == 40);
      } else {
        _368 = true;
      }
    }
    _376 = ((uint)((int)(_121) + (int)(-27)) < (uint)2) || ((_121 == 26) || (((uint)((int)(_121) + (int)(-105)) < (uint)2) || _190));
    _377 = float(_322);
    _378 = float(_323);
    _379 = float(_324);
    _381 = (_113 * 2.0f) + -1.0f;
    _383 = 1.0f - (_114 * 2.0f);
    _419 = mad((_invViewProjRelative[3].z), _124, mad((_invViewProjRelative[3].y), _383, ((_invViewProjRelative[3].x) * _381))) + (_invViewProjRelative[3].w);
    _420 = (mad((_invViewProjRelative[0].z), _124, mad((_invViewProjRelative[0].y), _383, ((_invViewProjRelative[0].x) * _381))) + (_invViewProjRelative[0].w)) / _419;
    _421 = (mad((_invViewProjRelative[1].z), _124, mad((_invViewProjRelative[1].y), _383, ((_invViewProjRelative[1].x) * _381))) + (_invViewProjRelative[1].w)) / _419;
    _422 = (mad((_invViewProjRelative[2].z), _124, mad((_invViewProjRelative[2].y), _383, ((_invViewProjRelative[2].x) * _381))) + (_invViewProjRelative[2].w)) / _419;
    _424 = rsqrt(dot(float3(_420, _421, _422), float3(_420, _421, _422)));  // [sem: invLength]
    _425 = _424 * _420;
    _426 = _424 * _421;
    _427 = _424 * _422;
    _430 = (_211 == 66) || (_121 == 53);
    _431 = (_121 == 33);
    _433 = (_121 == 54);
    _437 = (_121 == 55);
    if (((_211 == 64) || (_433 || (_431 || _430))) || (_437 || _376)) {
      _442 = __3__36__0__0__g_character.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_character_load]
      _448 = _442.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = _442.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = _442.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _451 = _442.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _448 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _451 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_431) {
      if (_433) {
        if ((((int)((uint)((_450 * 255.0f) + 0.5f))) & 112) == 0) {
          _494 = 52;
          _495 = _325;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
          _499 = 0.0f;
        } else {
          _470 = (uint)((_450 * 255.0f) + 0.5f);
          _472 = ((uint)((uint)(_470)) >> 4) & 7;
          if (!(_472 == 0)) {
            _479 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_472) + (int)(1)))];
            _485 = min((1.0f - _479.y), _479.x);
            _486 = (((float)((uint)((uint)(_470 & 15)))) * 0.06666667f);
            _487 = _479.y;
            _488 = _479.x;
          } else {
            _485 = 0.0f;
            _486 = 0.0f;
            _487 = 0.0f;
            _488 = 0.0f;
          }
          _494 = _121;
          _495 = (half)(half(_effectiveMetallicForVelvet * _488));
          _496 = _485;
          _497 = _486;
          _498 = _487;
          _499 = _488;
        }
      } else {
        if (_437) {
          if ((((int)((uint)((_450 * 255.0f) + 0.5f))) & 127) == 0) {
            _494 = 52;
            _495 = _325;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
            _499 = 0.0f;
          } else {
            _494 = 55;
            _495 = _325;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
            _499 = 0.0f;
          }
        } else {
          _494 = _121;
          _495 = _325;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
          _499 = 0.0f;
        }
      }
    } else {
      _470 = (uint)((_450 * 255.0f) + 0.5f);
      _472 = ((uint)((uint)(_470)) >> 4) & 7;
      if (!(_472 == 0)) {
        _479 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_472) + (int)(1)))];
        _485 = min((1.0f - _479.y), _479.x);
        _486 = (((float)((uint)((uint)(_470 & 15)))) * 0.06666667f);
        _487 = _479.y;
        _488 = _479.x;
      } else {
        _485 = 0.0f;
        _486 = 0.0f;
        _487 = 0.0f;
        _488 = 0.0f;
      }
      _494 = _121;
      _495 = (half)(half(_effectiveMetallicForVelvet * _488));
      _496 = _485;
      _497 = _486;
      _498 = _487;
      _499 = _488;
    }
    _501 = ((_494 & 126) == 66);
    _502 = (_494 == 53);
    _503 = _502 || _501;
    if (_503) {
      _509 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
      _512 = float(_495);
      if (_502 || (_494 == 67)) {
        if (!(_512 > (frac(frac(dot(float2(((_509 * 32.665f) + _106), ((_509 * 11.815f) + _107)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_502) {
            _537 = 1.0f;
            _540 = (_448 * 2.0f) + -1.0f;
            _541 = (_449 * 2.0f) + -1.0f;
            _543 = 1.0f - abs(_540);
            _544 = abs(_541);
            _545 = _543 - _544;
            if (!(_545 >= 0.0f)) {
              _556 = ((1.0f - _544) * select((_540 >= 0.0f), 1.0f, -1.0f));
              _557 = (_543 * select((_541 >= 0.0f), 1.0f, -1.0f));
            } else {
              _556 = _540;
              _557 = _541;
            }
            _559 = rsqrt(dot(float3(_556, _557, _545), float3(_556, _557, _545)));  // [sem: invLength]
            _570 = _537;
            _571 = 0.0h;
            _572 = (_559 * _556);
            _573 = (_559 * _557);
            _574 = (_559 * _545);
            if (!((_renderParams.z > 0.0f) || _336)) {
              _583 = (half)(saturate((half)(_281 + 0.15002441h)));
            } else {
              _583 = _281;
            }
            _584 = float(_583);
            _585 = float(_308);
            _586 = float(_309);
            _587 = float(_310);
            _588 = -0.0f - _425;
            _589 = -0.0f - _426;
            _590 = -0.0f - _427;
            _605 = (((asfloat(_globalLightParams.z) * _584) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
            _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
            _610 = _588 - (_606 * _572);
            _611 = _589 - (_606 * _573);
            _612 = _590 - (_606 * _574);
            _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
            _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
            _625 = _584 * _584;
            _629 = saturate(_variableRateShadingParams.z * _625);  // [sem: expr_sat]
            _632 = saturate(_variableRateShadingParams.w * _625);  // [sem: expr_sat]
            _633 = log2(_585);
            _634 = log2(_586);
            _635 = log2(_587);
            _639 = _606 * 2.0f;
            _640 = _639 - _605;
            _651 = (1.3870968f - (_617 * 0.516129f)) * sqrt(saturate((_617 * 0.5f) + 0.5f));
            _656 = 1.0f - sqrt(saturate(1.0f - (_651 * _651)));
            _657 = _656 * _656;
            _661 = 0.9534794f - ((_657 * _657) * (_656 * 0.9534794f));
            _662 = _651 * 0.6451613f;
            _666 = sqrt(1.0f - (_662 * _662)) * 0.5f;
            _678 = ((_661 * _661) * (exp2((((_640 * _640) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f))) * exp2(-5.741926f - (_617 * 5.265837f));
            _682 = _639 - (_debugNormal.y * _605);
            _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
            _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
            _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
            _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
            _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
            _745 = min(0.99f, _734.x);
            _746 = min(0.99f, _737.x);
            _747 = min(0.99f, _740.x);
            _748 = min(0.99f, _734.y);
            _749 = min(0.99f, _737.y);
            _750 = min(0.99f, _740.y);
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _748 * _748;
            _755 = _749 * _749;
            _756 = _750 * _750;
            _757 = _754 * _748;
            _758 = _755 * _749;
            _759 = _756 * _750;
            _760 = 1.0f - _751;
            _761 = 1.0f - _752;
            _762 = 1.0f - _753;
            _772 = _760 * _760;
            _773 = _761 * _761;
            _774 = _762 * _762;
            _775 = _772 * _760;
            _776 = _773 * _761;
            _777 = _774 * _762;
            _785 = min(max(_584, 0.18f), 0.6f);
            _786 = _785 * _785;
            _787 = _786 * 0.25f;
            _788 = _786 * 4.0f;
            _790 = (_746 + _745) + _747;
            _791 = _745 / _790;
            _792 = _746 / _790;
            _793 = _747 / _790;
            _794 = dot(float3(_786, _787, _788), float3(_791, _792, _793));
            _795 = _794 * _794;
            _796 = asin(min(max(_606, -1.0f), 1.0f));
            _797 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_791, _792, _793));
            _807 = _797 * _797;
            _830 = (_749 + _748) + _750;
            _834 = dot(float3(_786, _787, _788), float3((_748 / _830), (_749 / _830), (_750 / _830)));
            _838 = sqrt((_834 * _834) + (_795 * 2.0f));
            _856 = (_834 * 3.0f) + (_794 * 2.0f);
            _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _838) / ((_856 * _757) + _748);
            _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _838) / ((_856 * _758) + _749);
            _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _838) / ((_856 * _759) + _750);
            _874 = _796 - (((_807 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
            _881 = _796 - (((_807 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
            _888 = _796 - (((_807 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
            _916 = exp2((((_796 * _796) * -0.5f) / _795) * 1.442695f) * 0.7f;
            _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_874 * _874) * -0.5f) / ((_863 * _863) + _795)) * 1.442695f)) + ((((_734.x + _714) * 0.25f) - _714) * 6.2831855f)) * _916;
            _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_881 * _881) * -0.5f) / ((_864 * _864) + _795)) * 1.442695f)) + ((((_737.x + _715) * 0.25f) - _715) * 6.2831855f)) * _916;
            _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_888 * _888) * -0.5f) / ((_865 * _865) + _795)) * 1.442695f)) + ((((_740.x + _716) * 0.25f) - _716) * 6.2831855f)) * _916;
            if (!(_494 == 67)) {
              _924 = max(0.1f, _570);
            } else {
              _924 = 1.0f;
            }
            _938 = _570;
            _939 = _571;
            _940 = _572;
            _941 = _573;
            _942 = _574;
            _943 = _494;
            _944 = max(0.01f, ((_924 * (_585 - _917)) + _917));
            _945 = max(0.01f, ((_924 * (_586 - _918)) + _918));
            _946 = max(0.01f, ((_924 * (_587 - _919)) + _919));
          } else {
            if (_501) {
              _564 = _512;
              _565 = 0.0h;
              _566 = ((_448 * 2.0f) + -1.0f);
              _567 = ((_449 * 2.0f) + -1.0f);
              _568 = ((_450 * 2.0f) + -1.0f);
              _570 = _564;
              _571 = _565;
              _572 = _566;
              _573 = _567;
              _574 = _568;
              if (!((_renderParams.z > 0.0f) || _336)) {
                _583 = (half)(saturate((half)(_281 + 0.15002441h)));
              } else {
                _583 = _281;
              }
              _584 = float(_583);
              _585 = float(_308);
              _586 = float(_309);
              _587 = float(_310);
              _588 = -0.0f - _425;
              _589 = -0.0f - _426;
              _590 = -0.0f - _427;
              _605 = _bevelParams.y;
              _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
              _610 = _588 - (_606 * _572);
              _611 = _589 - (_606 * _573);
              _612 = _590 - (_606 * _574);
              _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
              _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
              _625 = _584 * _584;
              _629 = saturate(_variableRateShadingParams.z * _625);  // [sem: expr_sat]
              _632 = saturate(_variableRateShadingParams.w * _625);  // [sem: expr_sat]
              _633 = log2(_585);
              _634 = log2(_586);
              _635 = log2(_587);
              _639 = _606 * 2.0f;
              _640 = _639 - _605;
              _651 = (1.3870968f - (_617 * 0.516129f)) * sqrt(saturate((_617 * 0.5f) + 0.5f));
              _656 = 1.0f - sqrt(saturate(1.0f - (_651 * _651)));
              _657 = _656 * _656;
              _661 = 0.9534794f - ((_657 * _657) * (_656 * 0.9534794f));
              _662 = _651 * 0.6451613f;
              _666 = sqrt(1.0f - (_662 * _662)) * 0.5f;
              _678 = ((_661 * _661) * (exp2((((_640 * _640) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f))) * exp2(-5.741926f - (_617 * 5.265837f));
              _682 = _639 - (_debugNormal.y * _605);
              _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
              _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
              _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
              _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
              _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
              _745 = min(0.99f, _734.x);
              _746 = min(0.99f, _737.x);
              _747 = min(0.99f, _740.x);
              _748 = min(0.99f, _734.y);
              _749 = min(0.99f, _737.y);
              _750 = min(0.99f, _740.y);
              _751 = _745 * _745;
              _752 = _746 * _746;
              _753 = _747 * _747;
              _754 = _748 * _748;
              _755 = _749 * _749;
              _756 = _750 * _750;
              _757 = _754 * _748;
              _758 = _755 * _749;
              _759 = _756 * _750;
              _760 = 1.0f - _751;
              _761 = 1.0f - _752;
              _762 = 1.0f - _753;
              _772 = _760 * _760;
              _773 = _761 * _761;
              _774 = _762 * _762;
              _775 = _772 * _760;
              _776 = _773 * _761;
              _777 = _774 * _762;
              _785 = min(max(_584, 0.18f), 0.6f);
              _786 = _785 * _785;
              _787 = _786 * 0.25f;
              _788 = _786 * 4.0f;
              _790 = (_746 + _745) + _747;
              _791 = _745 / _790;
              _792 = _746 / _790;
              _793 = _747 / _790;
              _794 = dot(float3(_786, _787, _788), float3(_791, _792, _793));
              _795 = _794 * _794;
              _796 = asin(min(max(_606, -1.0f), 1.0f));
              _797 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_791, _792, _793));
              _807 = _797 * _797;
              _830 = (_749 + _748) + _750;
              _834 = dot(float3(_786, _787, _788), float3((_748 / _830), (_749 / _830), (_750 / _830)));
              _838 = sqrt((_834 * _834) + (_795 * 2.0f));
              _856 = (_834 * 3.0f) + (_794 * 2.0f);
              _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _838) / ((_856 * _757) + _748);
              _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _838) / ((_856 * _758) + _749);
              _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _838) / ((_856 * _759) + _750);
              _874 = _796 - (((_807 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
              _881 = _796 - (((_807 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
              _888 = _796 - (((_807 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
              _916 = exp2((((_796 * _796) * -0.5f) / _795) * 1.442695f) * 0.7f;
              _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_874 * _874) * -0.5f) / ((_863 * _863) + _795)) * 1.442695f)) + ((((_734.x + _714) * 0.25f) - _714) * 6.2831855f)) * _916;
              _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_881 * _881) * -0.5f) / ((_864 * _864) + _795)) * 1.442695f)) + ((((_737.x + _715) * 0.25f) - _715) * 6.2831855f)) * _916;
              _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_888 * _888) * -0.5f) / ((_865 * _865) + _795)) * 1.442695f)) + ((((_740.x + _716) * 0.25f) - _716) * 6.2831855f)) * _916;
              if (!(_494 == 67)) {
                _924 = max(0.1f, _570);
              } else {
                _924 = 1.0f;
              }
              _938 = _570;
              _939 = _571;
              _940 = _572;
              _941 = _573;
              _942 = _574;
              _943 = _494;
              _944 = max(0.01f, ((_924 * (_585 - _917)) + _917));
              _945 = max(0.01f, ((_924 * (_586 - _918)) + _918));
              _946 = max(0.01f, ((_924 * (_587 - _919)) + _919));
            } else {
              _527 = _512;
              _528 = 0.0h;
              _564 = _527;
              _565 = _528;
              _566 = _377;
              _567 = _378;
              _568 = _379;
              _570 = _564;
              _571 = _565;
              _572 = _566;
              _573 = _567;
              _574 = _568;
              if (!((_renderParams.z > 0.0f) || _336)) {
                _583 = (half)(saturate((half)(_281 + 0.15002441h)));
              } else {
                _583 = _281;
              }
              _584 = float(_583);
              _585 = float(_308);
              _586 = float(_309);
              _587 = float(_310);
              _588 = -0.0f - _425;
              _589 = -0.0f - _426;
              _590 = -0.0f - _427;
              _605 = _bevelParams.y;
              _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
              _610 = _588 - (_606 * _572);
              _611 = _589 - (_606 * _573);
              _612 = _590 - (_606 * _574);
              _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
              _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
              _625 = _584 * _584;
              _629 = saturate(_variableRateShadingParams.z * _625);  // [sem: expr_sat]
              _632 = saturate(_variableRateShadingParams.w * _625);  // [sem: expr_sat]
              _633 = log2(_585);
              _634 = log2(_586);
              _635 = log2(_587);
              _639 = _606 * 2.0f;
              _640 = _639 - _605;
              _651 = (1.3870968f - (_617 * 0.516129f)) * sqrt(saturate((_617 * 0.5f) + 0.5f));
              _656 = 1.0f - sqrt(saturate(1.0f - (_651 * _651)));
              _657 = _656 * _656;
              _661 = 0.9534794f - ((_657 * _657) * (_656 * 0.9534794f));
              _662 = _651 * 0.6451613f;
              _666 = sqrt(1.0f - (_662 * _662)) * 0.5f;
              _678 = ((_661 * _661) * (exp2((((_640 * _640) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f))) * exp2(-5.741926f - (_617 * 5.265837f));
              _682 = _639 - (_debugNormal.y * _605);
              _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
              _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
              _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
              _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
              _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
              _745 = min(0.99f, _734.x);
              _746 = min(0.99f, _737.x);
              _747 = min(0.99f, _740.x);
              _748 = min(0.99f, _734.y);
              _749 = min(0.99f, _737.y);
              _750 = min(0.99f, _740.y);
              _751 = _745 * _745;
              _752 = _746 * _746;
              _753 = _747 * _747;
              _754 = _748 * _748;
              _755 = _749 * _749;
              _756 = _750 * _750;
              _757 = _754 * _748;
              _758 = _755 * _749;
              _759 = _756 * _750;
              _760 = 1.0f - _751;
              _761 = 1.0f - _752;
              _762 = 1.0f - _753;
              _772 = _760 * _760;
              _773 = _761 * _761;
              _774 = _762 * _762;
              _775 = _772 * _760;
              _776 = _773 * _761;
              _777 = _774 * _762;
              _785 = min(max(_584, 0.18f), 0.6f);
              _786 = _785 * _785;
              _787 = _786 * 0.25f;
              _788 = _786 * 4.0f;
              _790 = (_746 + _745) + _747;
              _791 = _745 / _790;
              _792 = _746 / _790;
              _793 = _747 / _790;
              _794 = dot(float3(_786, _787, _788), float3(_791, _792, _793));
              _795 = _794 * _794;
              _796 = asin(min(max(_606, -1.0f), 1.0f));
              _797 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_791, _792, _793));
              _807 = _797 * _797;
              _830 = (_749 + _748) + _750;
              _834 = dot(float3(_786, _787, _788), float3((_748 / _830), (_749 / _830), (_750 / _830)));
              _838 = sqrt((_834 * _834) + (_795 * 2.0f));
              _856 = (_834 * 3.0f) + (_794 * 2.0f);
              _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _838) / ((_856 * _757) + _748);
              _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _838) / ((_856 * _758) + _749);
              _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _838) / ((_856 * _759) + _750);
              _874 = _796 - (((_807 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
              _881 = _796 - (((_807 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
              _888 = _796 - (((_807 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
              _916 = exp2((((_796 * _796) * -0.5f) / _795) * 1.442695f) * 0.7f;
              _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_874 * _874) * -0.5f) / ((_863 * _863) + _795)) * 1.442695f)) + ((((_734.x + _714) * 0.25f) - _714) * 6.2831855f)) * _916;
              _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_881 * _881) * -0.5f) / ((_864 * _864) + _795)) * 1.442695f)) + ((((_737.x + _715) * 0.25f) - _715) * 6.2831855f)) * _916;
              _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_888 * _888) * -0.5f) / ((_865 * _865) + _795)) * 1.442695f)) + ((((_740.x + _716) * 0.25f) - _716) * 6.2831855f)) * _916;
              if (!(_494 == 67)) {
                _924 = max(0.1f, _570);
              } else {
                _924 = 1.0f;
              }
              _938 = _570;
              _939 = _571;
              _940 = _572;
              _941 = _573;
              _942 = _574;
              _943 = _494;
              _944 = max(0.01f, ((_924 * (_585 - _917)) + _917));
              _945 = max(0.01f, ((_924 * (_586 - _918)) + _918));
              _946 = max(0.01f, ((_924 * (_587 - _919)) + _919));
            }
          }
        } else {
          _938 = _512;
          _939 = 0.0h;
          _940 = _377;
          _941 = _378;
          _942 = _379;
          _943 = 52;
          _944 = 0.0f;
          _945 = 0.0f;
          _946 = 0.0f;
        }
      } else {
        if (_501) {
          _564 = _512;
          _565 = 0.0h;
          _566 = ((_448 * 2.0f) + -1.0f);
          _567 = ((_449 * 2.0f) + -1.0f);
          _568 = ((_450 * 2.0f) + -1.0f);
          _570 = _564;
          _571 = _565;
          _572 = _566;
          _573 = _567;
          _574 = _568;
          if (!((_renderParams.z > 0.0f) || _336)) {
            _583 = (half)(saturate((half)(_281 + 0.15002441h)));
          } else {
            _583 = _281;
          }
          _584 = float(_583);
          _585 = float(_308);
          _586 = float(_309);
          _587 = float(_310);
          _588 = -0.0f - _425;
          _589 = -0.0f - _426;
          _590 = -0.0f - _427;
          if (_502) {
            _605 = (((asfloat(_globalLightParams.z) * _584) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
          } else {
            _605 = _bevelParams.y;
          }
          _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
          _610 = _588 - (_606 * _572);
          _611 = _589 - (_606 * _573);
          _612 = _590 - (_606 * _574);
          _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
          _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
          _625 = _584 * _584;
          _629 = saturate(_variableRateShadingParams.z * _625);  // [sem: expr_sat]
          _632 = saturate(_variableRateShadingParams.w * _625);  // [sem: expr_sat]
          _633 = log2(_585);
          _634 = log2(_586);
          _635 = log2(_587);
          _639 = _606 * 2.0f;
          _640 = _639 - _605;
          _651 = (1.3870968f - (_617 * 0.516129f)) * sqrt(saturate((_617 * 0.5f) + 0.5f));
          _656 = 1.0f - sqrt(saturate(1.0f - (_651 * _651)));
          _657 = _656 * _656;
          _661 = 0.9534794f - ((_657 * _657) * (_656 * 0.9534794f));
          _662 = _651 * 0.6451613f;
          _666 = sqrt(1.0f - (_662 * _662)) * 0.5f;
          _678 = ((_661 * _661) * (exp2((((_640 * _640) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f))) * exp2(-5.741926f - (_617 * 5.265837f));
          _682 = _639 - (_debugNormal.y * _605);
          _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
          _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
          _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
          _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
          _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
          _745 = min(0.99f, _734.x);
          _746 = min(0.99f, _737.x);
          _747 = min(0.99f, _740.x);
          _748 = min(0.99f, _734.y);
          _749 = min(0.99f, _737.y);
          _750 = min(0.99f, _740.y);
          _751 = _745 * _745;
          _752 = _746 * _746;
          _753 = _747 * _747;
          _754 = _748 * _748;
          _755 = _749 * _749;
          _756 = _750 * _750;
          _757 = _754 * _748;
          _758 = _755 * _749;
          _759 = _756 * _750;
          _760 = 1.0f - _751;
          _761 = 1.0f - _752;
          _762 = 1.0f - _753;
          _772 = _760 * _760;
          _773 = _761 * _761;
          _774 = _762 * _762;
          _775 = _772 * _760;
          _776 = _773 * _761;
          _777 = _774 * _762;
          _785 = min(max(_584, 0.18f), 0.6f);
          _786 = _785 * _785;
          _787 = _786 * 0.25f;
          _788 = _786 * 4.0f;
          _790 = (_746 + _745) + _747;
          _791 = _745 / _790;
          _792 = _746 / _790;
          _793 = _747 / _790;
          _794 = dot(float3(_786, _787, _788), float3(_791, _792, _793));
          _795 = _794 * _794;
          _796 = asin(min(max(_606, -1.0f), 1.0f));
          _797 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_791, _792, _793));
          _807 = _797 * _797;
          _830 = (_749 + _748) + _750;
          _834 = dot(float3(_786, _787, _788), float3((_748 / _830), (_749 / _830), (_750 / _830)));
          _838 = sqrt((_834 * _834) + (_795 * 2.0f));
          _856 = (_834 * 3.0f) + (_794 * 2.0f);
          _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _838) / ((_856 * _757) + _748);
          _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _838) / ((_856 * _758) + _749);
          _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _838) / ((_856 * _759) + _750);
          _874 = _796 - (((_807 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
          _881 = _796 - (((_807 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
          _888 = _796 - (((_807 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
          _916 = exp2((((_796 * _796) * -0.5f) / _795) * 1.442695f) * 0.7f;
          _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_874 * _874) * -0.5f) / ((_863 * _863) + _795)) * 1.442695f)) + ((((_734.x + _714) * 0.25f) - _714) * 6.2831855f)) * _916;
          _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_881 * _881) * -0.5f) / ((_864 * _864) + _795)) * 1.442695f)) + ((((_737.x + _715) * 0.25f) - _715) * 6.2831855f)) * _916;
          _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_888 * _888) * -0.5f) / ((_865 * _865) + _795)) * 1.442695f)) + ((((_740.x + _716) * 0.25f) - _716) * 6.2831855f)) * _916;
          if (!(_494 == 67)) {
            _924 = max(0.1f, _570);
          } else {
            _924 = 1.0f;
          }
          _938 = _570;
          _939 = _571;
          _940 = _572;
          _941 = _573;
          _942 = _574;
          _943 = _494;
          _944 = max(0.01f, ((_924 * (_585 - _917)) + _917));
          _945 = max(0.01f, ((_924 * (_586 - _918)) + _918));
          _946 = max(0.01f, ((_924 * (_587 - _919)) + _919));
        } else {
          _527 = _512;
          _528 = 0.0h;
          if (_502) {
            _537 = _527;
            _540 = (_448 * 2.0f) + -1.0f;
            _541 = (_449 * 2.0f) + -1.0f;
            _543 = 1.0f - abs(_540);
            _544 = abs(_541);
            _545 = _543 - _544;
            if (!(_545 >= 0.0f)) {
              _556 = ((1.0f - _544) * select((_540 >= 0.0f), 1.0f, -1.0f));
              _557 = (_543 * select((_541 >= 0.0f), 1.0f, -1.0f));
            } else {
              _556 = _540;
              _557 = _541;
            }
            _559 = rsqrt(dot(float3(_556, _557, _545), float3(_556, _557, _545)));  // [sem: invLength]
            _570 = _537;
            _571 = 0.0h;
            _572 = (_559 * _556);
            _573 = (_559 * _557);
            _574 = (_559 * _545);
            if (!((_renderParams.z > 0.0f) || _336)) {
              _583 = (half)(saturate((half)(_281 + 0.15002441h)));
            } else {
              _583 = _281;
            }
            _584 = float(_583);
            _585 = float(_308);
            _586 = float(_309);
            _587 = float(_310);
            _588 = -0.0f - _425;
            _589 = -0.0f - _426;
            _590 = -0.0f - _427;
            _605 = (((asfloat(_globalLightParams.z) * _584) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
            _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
            _610 = _588 - (_606 * _572);
            _611 = _589 - (_606 * _573);
            _612 = _590 - (_606 * _574);
            _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
            _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
            _625 = _584 * _584;
            _629 = saturate(_variableRateShadingParams.z * _625);  // [sem: expr_sat]
            _632 = saturate(_variableRateShadingParams.w * _625);  // [sem: expr_sat]
            _633 = log2(_585);
            _634 = log2(_586);
            _635 = log2(_587);
            _639 = _606 * 2.0f;
            _640 = _639 - _605;
            _651 = (1.3870968f - (_617 * 0.516129f)) * sqrt(saturate((_617 * 0.5f) + 0.5f));
            _656 = 1.0f - sqrt(saturate(1.0f - (_651 * _651)));
            _657 = _656 * _656;
            _661 = 0.9534794f - ((_657 * _657) * (_656 * 0.9534794f));
            _662 = _651 * 0.6451613f;
            _666 = sqrt(1.0f - (_662 * _662)) * 0.5f;
            _678 = ((_661 * _661) * (exp2((((_640 * _640) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f))) * exp2(-5.741926f - (_617 * 5.265837f));
            _682 = _639 - (_debugNormal.y * _605);
            _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
            _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
            _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
            _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
            _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
            _745 = min(0.99f, _734.x);
            _746 = min(0.99f, _737.x);
            _747 = min(0.99f, _740.x);
            _748 = min(0.99f, _734.y);
            _749 = min(0.99f, _737.y);
            _750 = min(0.99f, _740.y);
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _748 * _748;
            _755 = _749 * _749;
            _756 = _750 * _750;
            _757 = _754 * _748;
            _758 = _755 * _749;
            _759 = _756 * _750;
            _760 = 1.0f - _751;
            _761 = 1.0f - _752;
            _762 = 1.0f - _753;
            _772 = _760 * _760;
            _773 = _761 * _761;
            _774 = _762 * _762;
            _775 = _772 * _760;
            _776 = _773 * _761;
            _777 = _774 * _762;
            _785 = min(max(_584, 0.18f), 0.6f);
            _786 = _785 * _785;
            _787 = _786 * 0.25f;
            _788 = _786 * 4.0f;
            _790 = (_746 + _745) + _747;
            _791 = _745 / _790;
            _792 = _746 / _790;
            _793 = _747 / _790;
            _794 = dot(float3(_786, _787, _788), float3(_791, _792, _793));
            _795 = _794 * _794;
            _796 = asin(min(max(_606, -1.0f), 1.0f));
            _797 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_791, _792, _793));
            _807 = _797 * _797;
            _830 = (_749 + _748) + _750;
            _834 = dot(float3(_786, _787, _788), float3((_748 / _830), (_749 / _830), (_750 / _830)));
            _838 = sqrt((_834 * _834) + (_795 * 2.0f));
            _856 = (_834 * 3.0f) + (_794 * 2.0f);
            _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _838) / ((_856 * _757) + _748);
            _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _838) / ((_856 * _758) + _749);
            _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _838) / ((_856 * _759) + _750);
            _874 = _796 - (((_807 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
            _881 = _796 - (((_807 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
            _888 = _796 - (((_807 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
            _916 = exp2((((_796 * _796) * -0.5f) / _795) * 1.442695f) * 0.7f;
            _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_874 * _874) * -0.5f) / ((_863 * _863) + _795)) * 1.442695f)) + ((((_734.x + _714) * 0.25f) - _714) * 6.2831855f)) * _916;
            _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_881 * _881) * -0.5f) / ((_864 * _864) + _795)) * 1.442695f)) + ((((_737.x + _715) * 0.25f) - _715) * 6.2831855f)) * _916;
            _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_888 * _888) * -0.5f) / ((_865 * _865) + _795)) * 1.442695f)) + ((((_740.x + _716) * 0.25f) - _716) * 6.2831855f)) * _916;
            if (!(_494 == 67)) {
              _924 = max(0.1f, _570);
            } else {
              _924 = 1.0f;
            }
            _938 = _570;
            _939 = _571;
            _940 = _572;
            _941 = _573;
            _942 = _574;
            _943 = _494;
            _944 = max(0.01f, ((_924 * (_585 - _917)) + _917));
            _945 = max(0.01f, ((_924 * (_586 - _918)) + _918));
            _946 = max(0.01f, ((_924 * (_587 - _919)) + _919));
          } else {
            _564 = _527;
            _565 = _528;
            _566 = _377;
            _567 = _378;
            _568 = _379;
            _570 = _564;
            _571 = _565;
            _572 = _566;
            _573 = _567;
            _574 = _568;
            if (!((_renderParams.z > 0.0f) || _336)) {
              _583 = (half)(saturate((half)(_281 + 0.15002441h)));
            } else {
              _583 = _281;
            }
            _584 = float(_583);
            _585 = float(_308);
            _586 = float(_309);
            _587 = float(_310);
            _588 = -0.0f - _425;
            _589 = -0.0f - _426;
            _590 = -0.0f - _427;
            _605 = _bevelParams.y;
            _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
            _610 = _588 - (_606 * _572);
            _611 = _589 - (_606 * _573);
            _612 = _590 - (_606 * _574);
            _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
            _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
            _625 = _584 * _584;
            _629 = saturate(_variableRateShadingParams.z * _625);  // [sem: expr_sat]
            _632 = saturate(_variableRateShadingParams.w * _625);  // [sem: expr_sat]
            _633 = log2(_585);
            _634 = log2(_586);
            _635 = log2(_587);
            _639 = _606 * 2.0f;
            _640 = _639 - _605;
            _651 = (1.3870968f - (_617 * 0.516129f)) * sqrt(saturate((_617 * 0.5f) + 0.5f));
            _656 = 1.0f - sqrt(saturate(1.0f - (_651 * _651)));
            _657 = _656 * _656;
            _661 = 0.9534794f - ((_657 * _657) * (_656 * 0.9534794f));
            _662 = _651 * 0.6451613f;
            _666 = sqrt(1.0f - (_662 * _662)) * 0.5f;
            _678 = ((_661 * _661) * (exp2((((_640 * _640) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f))) * exp2(-5.741926f - (_617 * 5.265837f));
            _682 = _639 - (_debugNormal.y * _605);
            _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
            _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
            _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
            _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
            _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
            _745 = min(0.99f, _734.x);
            _746 = min(0.99f, _737.x);
            _747 = min(0.99f, _740.x);
            _748 = min(0.99f, _734.y);
            _749 = min(0.99f, _737.y);
            _750 = min(0.99f, _740.y);
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _748 * _748;
            _755 = _749 * _749;
            _756 = _750 * _750;
            _757 = _754 * _748;
            _758 = _755 * _749;
            _759 = _756 * _750;
            _760 = 1.0f - _751;
            _761 = 1.0f - _752;
            _762 = 1.0f - _753;
            _772 = _760 * _760;
            _773 = _761 * _761;
            _774 = _762 * _762;
            _775 = _772 * _760;
            _776 = _773 * _761;
            _777 = _774 * _762;
            _785 = min(max(_584, 0.18f), 0.6f);
            _786 = _785 * _785;
            _787 = _786 * 0.25f;
            _788 = _786 * 4.0f;
            _790 = (_746 + _745) + _747;
            _791 = _745 / _790;
            _792 = _746 / _790;
            _793 = _747 / _790;
            _794 = dot(float3(_786, _787, _788), float3(_791, _792, _793));
            _795 = _794 * _794;
            _796 = asin(min(max(_606, -1.0f), 1.0f));
            _797 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_791, _792, _793));
            _807 = _797 * _797;
            _830 = (_749 + _748) + _750;
            _834 = dot(float3(_786, _787, _788), float3((_748 / _830), (_749 / _830), (_750 / _830)));
            _838 = sqrt((_834 * _834) + (_795 * 2.0f));
            _856 = (_834 * 3.0f) + (_794 * 2.0f);
            _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _838) / ((_856 * _757) + _748);
            _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _838) / ((_856 * _758) + _749);
            _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _838) / ((_856 * _759) + _750);
            _874 = _796 - (((_807 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
            _881 = _796 - (((_807 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
            _888 = _796 - (((_807 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
            _916 = exp2((((_796 * _796) * -0.5f) / _795) * 1.442695f) * 0.7f;
            _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_874 * _874) * -0.5f) / ((_863 * _863) + _795)) * 1.442695f)) + ((((_734.x + _714) * 0.25f) - _714) * 6.2831855f)) * _916;
            _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_881 * _881) * -0.5f) / ((_864 * _864) + _795)) * 1.442695f)) + ((((_737.x + _715) * 0.25f) - _715) * 6.2831855f)) * _916;
            _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_888 * _888) * -0.5f) / ((_865 * _865) + _795)) * 1.442695f)) + ((((_740.x + _716) * 0.25f) - _716) * 6.2831855f)) * _916;
            if (!(_494 == 67)) {
              _924 = max(0.1f, _570);
            } else {
              _924 = 1.0f;
            }
            _938 = _570;
            _939 = _571;
            _940 = _572;
            _941 = _573;
            _942 = _574;
            _943 = _494;
            _944 = max(0.01f, ((_924 * (_585 - _917)) + _917));
            _945 = max(0.01f, ((_924 * (_586 - _918)) + _918));
            _946 = max(0.01f, ((_924 * (_587 - _919)) + _919));
          }
        }
      }
    } else {
      _527 = 0.0f;
      _528 = _495;
      if (_502) {
        _537 = _527;
        _540 = (_448 * 2.0f) + -1.0f;
        _541 = (_449 * 2.0f) + -1.0f;
        _543 = 1.0f - abs(_540);
        _544 = abs(_541);
        _545 = _543 - _544;
        if (!(_545 >= 0.0f)) {
          _556 = ((1.0f - _544) * select((_540 >= 0.0f), 1.0f, -1.0f));
          _557 = (_543 * select((_541 >= 0.0f), 1.0f, -1.0f));
        } else {
          _556 = _540;
          _557 = _541;
        }
        _559 = rsqrt(dot(float3(_556, _557, _545), float3(_556, _557, _545)));  // [sem: invLength]
        _570 = _537;
        _571 = 0.0h;
        _572 = (_559 * _556);
        _573 = (_559 * _557);
        _574 = (_559 * _545);
        if (!((_renderParams.z > 0.0f) || _336)) {
          _583 = (half)(saturate((half)(_281 + 0.15002441h)));
        } else {
          _583 = _281;
        }
        _584 = float(_583);
        _585 = float(_308);
        _586 = float(_309);
        _587 = float(_310);
        _588 = -0.0f - _425;
        _589 = -0.0f - _426;
        _590 = -0.0f - _427;
        _605 = (((asfloat(_globalLightParams.z) * _584) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
        _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
        _610 = _588 - (_606 * _572);
        _611 = _589 - (_606 * _573);
        _612 = _590 - (_606 * _574);
        _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
        _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
        _625 = _584 * _584;
        _629 = saturate(_variableRateShadingParams.z * _625);  // [sem: expr_sat]
        _632 = saturate(_variableRateShadingParams.w * _625);  // [sem: expr_sat]
        _633 = log2(_585);
        _634 = log2(_586);
        _635 = log2(_587);
        _639 = _606 * 2.0f;
        _640 = _639 - _605;
        _651 = (1.3870968f - (_617 * 0.516129f)) * sqrt(saturate((_617 * 0.5f) + 0.5f));
        _656 = 1.0f - sqrt(saturate(1.0f - (_651 * _651)));
        _657 = _656 * _656;
        _661 = 0.9534794f - ((_657 * _657) * (_656 * 0.9534794f));
        _662 = _651 * 0.6451613f;
        _666 = sqrt(1.0f - (_662 * _662)) * 0.5f;
        _678 = ((_661 * _661) * (exp2((((_640 * _640) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f))) * exp2(-5.741926f - (_617 * 5.265837f));
        _682 = _639 - (_debugNormal.y * _605);
        _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
        _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
        _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
        _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
        _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
        _745 = min(0.99f, _734.x);
        _746 = min(0.99f, _737.x);
        _747 = min(0.99f, _740.x);
        _748 = min(0.99f, _734.y);
        _749 = min(0.99f, _737.y);
        _750 = min(0.99f, _740.y);
        _751 = _745 * _745;
        _752 = _746 * _746;
        _753 = _747 * _747;
        _754 = _748 * _748;
        _755 = _749 * _749;
        _756 = _750 * _750;
        _757 = _754 * _748;
        _758 = _755 * _749;
        _759 = _756 * _750;
        _760 = 1.0f - _751;
        _761 = 1.0f - _752;
        _762 = 1.0f - _753;
        _772 = _760 * _760;
        _773 = _761 * _761;
        _774 = _762 * _762;
        _775 = _772 * _760;
        _776 = _773 * _761;
        _777 = _774 * _762;
        _785 = min(max(_584, 0.18f), 0.6f);
        _786 = _785 * _785;
        _787 = _786 * 0.25f;
        _788 = _786 * 4.0f;
        _790 = (_746 + _745) + _747;
        _791 = _745 / _790;
        _792 = _746 / _790;
        _793 = _747 / _790;
        _794 = dot(float3(_786, _787, _788), float3(_791, _792, _793));
        _795 = _794 * _794;
        _796 = asin(min(max(_606, -1.0f), 1.0f));
        _797 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_791, _792, _793));
        _807 = _797 * _797;
        _830 = (_749 + _748) + _750;
        _834 = dot(float3(_786, _787, _788), float3((_748 / _830), (_749 / _830), (_750 / _830)));
        _838 = sqrt((_834 * _834) + (_795 * 2.0f));
        _856 = (_834 * 3.0f) + (_794 * 2.0f);
        _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _838) / ((_856 * _757) + _748);
        _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _838) / ((_856 * _758) + _749);
        _865 = (((_759 + _750) * ((_753 * 0.7f) + 1.0f)) * _838) / ((_856 * _759) + _750);
        _874 = _796 - (((_807 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
        _881 = _796 - (((_807 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
        _888 = _796 - (((_807 * (((_753 * 4.0f) * _756) + (_774 * 2.0f))) * (1.0f - ((_756 * 2.0f) / _774))) / _777);
        _916 = exp2((((_796 * _796) * -0.5f) / _795) * 1.442695f) * 0.7f;
        _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_874 * _874) * -0.5f) / ((_863 * _863) + _795)) * 1.442695f)) + ((((_734.x + _714) * 0.25f) - _714) * 6.2831855f)) * _916;
        _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_881 * _881) * -0.5f) / ((_864 * _864) + _795)) * 1.442695f)) + ((((_737.x + _715) * 0.25f) - _715) * 6.2831855f)) * _916;
        _919 = ((((((_759 * _753) / _777) + ((_750 * _753) / _762)) * 4.3982296f) * exp2((((_888 * _888) * -0.5f) / ((_865 * _865) + _795)) * 1.442695f)) + ((((_740.x + _716) * 0.25f) - _716) * 6.2831855f)) * _916;
        if (!(_494 == 67)) {
          _924 = max(0.1f, _570);
        } else {
          _924 = 1.0f;
        }
        _938 = _570;
        _939 = _571;
        _940 = _572;
        _941 = _573;
        _942 = _574;
        _943 = _494;
        _944 = max(0.01f, ((_924 * (_585 - _917)) + _917));
        _945 = max(0.01f, ((_924 * (_586 - _918)) + _918));
        _946 = max(0.01f, ((_924 * (_587 - _919)) + _919));
      } else {
        _564 = _527;
        _565 = _528;
        _566 = _377;
        _567 = _378;
        _568 = _379;
        _938 = _564;
        _939 = _565;
        _940 = _566;
        _941 = _567;
        _942 = _568;
        _943 = _494;
        _944 = 0.0f;
        _945 = 0.0f;
        _946 = 0.0f;
      }
    }
    _953 = -0.0f - min(0.0f, (-0.0f - _350));
    _954 = -0.0f - min(0.0f, (-0.0f - _351));
    _955 = -0.0f - min(0.0f, (-0.0f - _352));
    half2 _957 = __3__36__0__0__g_sceneAO.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    if ((uint)_943 > (uint)11) {
      _965 = ((uint)_943 < (uint)19);
      if (!((uint)_943 < (uint)20)) {
        _968 = _965;
        _971 = _968;
        _972 = (_943 == 107);
      } else {
        _971 = _965;
        _972 = true;
      }
    } else {
      if (!((uint)_943 > (uint)10)) {
        _968 = false;
        _971 = _968;
        _972 = (_943 == 107);
      } else {
        _971 = false;
        _972 = true;
      }
    }
    _977 = (_943 == 65);
    _978 = _977 || (_971 || ((_943 == 96) || _972));
    _981 = select(_978, float(_939), 0.0f);
    _983 = ((uint)(_943 & 24) > (uint)23);
    if (_983) {
      _985 = (_943 == 29);
      if (_985) {
        _990 = float(saturate(_281));
      } else {
        _990 = 0.0f;
      }
      _992 = (uint)((half)(_280 * 255.0h));
      if (_189) {
        _1001 = select(((_992 & 128) != 0), 1.0f, 0.0f);
        _1002 = (((float)((uint)((uint)(_992 & 127)))) * 0.007874016f);
      } else {
        _1001 = 0.0f;
        _1002 = 0.0f;
      }
      _1003 = half(_1002);
      _1007 = (_1003 > 0.99902344h);
      _1012 = _1003;
      _1013 = (half)(select(((_943 == 24) || _985), 0.010002136f, _281));
      _1014 = (half)(select(_1007, 1.0f, _308));
      _1015 = (half)(select(_1007, 1.0f, _309));
      _1016 = (half)(select(_1007, 1.0f, _310));
      _1017 = _1001;
      _1018 = _990;
    } else {
      _1012 = (half)(select(_978, 0.0f, _939));
      _1013 = _281;
      _1014 = _308;
      _1015 = _309;
      _1016 = _310;
      _1017 = 0.0f;
      _1018 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1014), float(_1015), float(_1016));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1014 = half(_rndx_fscColor.x);
      _1015 = half(_rndx_fscColor.y);
      _1016 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1019 = _943 & -2;
    _1020 = (_1019 == 66);
    _1021 = (_943 == 53);
    _1022 = _1021 || _1020;
    _1023 = -0.0f - _425;
    _1024 = -0.0f - _426;
    _1025 = -0.0f - _427;
    _1026 = dot(float3(_1023, _1024, _1025), float3(_377, _378, _379));
    if (_1022) {
      _1030 = abs(_1026);
    } else {
      _1030 = _1026;
    }
    _1031 = saturate(_1030);  // [sem: _1030_sat]
    _1032 = _119.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1033 = (_1032 == 0);
    if (_1033) {
      if ((uint)_121 > (uint)51) {
        if (!(((_119.x & 125) == 105) || ((uint)_121 < (uint)68))) {
          _1053 = (_121 == 98);
        } else {
          _1053 = true;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              _1053 = (_121 == 98);
            } else {
              _1053 = true;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              _1053 = (_121 == 98);
            } else {
              _1053 = true;
            }
          }
        } else {
          _1053 = (_121 == 98);
        }
      }
    } else {
      _1053 = true;
    }
    [branch]
    if (_983) {
      _1062 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_103, _105, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1062 = _116.x;
    }
    _1090 = mad((_projToPrevProj[3].z), _1062, mad((_projToPrevProj[3].y), _383, ((_projToPrevProj[3].x) * _381))) + (_projToPrevProj[3].w);
    if (_1053) {
      _1097 = __3__36__0__0__g_velocity.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1103 = (_1097.x * 2.0f);
      _1104 = (_1097.y * 2.0f);
    } else {
      _1103 = (((mad((_projToPrevProj[0].z), _1062, mad((_projToPrevProj[0].y), _383, ((_projToPrevProj[0].x) * _381))) + (_projToPrevProj[0].w)) / _1090) - _381);
      _1104 = (((mad((_projToPrevProj[1].z), _1062, mad((_projToPrevProj[1].y), _383, ((_projToPrevProj[1].x) * _381))) + (_projToPrevProj[1].w)) / _1090) - _383);
    }
    _1108 = _nearFarProj.x / max(1e-07f, _1062);
    _1109 = _1103 * 0.5f;
    _1110 = _1104 * 0.5f;
    _1111 = _1109 + _113;
    _1112 = _114 - _1110;
    _1120 = select((((_1111 < 0.0f) || (_1111 > 1.0f)) || ((_1112 < 0.0f) || (_1112 > 1.0f))), 1.0f, 0.0f);
    _1126 = (_bufferSizeAndInvSize.x * _1111) + -0.5f;
    _1127 = (_bufferSizeAndInvSize.y * _1112) + -0.5f;
    _1130 = (int)(floor(_1126));
    _1131 = (int)(floor(_1127));
    _1132 = (float)((int)(_1130));
    _1133 = (float)((int)(_1131));
    _1138 = (_1132 + 0.5f) * _bufferSizeAndInvSize.z;
    _1139 = (_1133 + 0.5f) * _bufferSizeAndInvSize.w;
    _1142 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1138, _1139));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1165 = mad(((uint)((uint)(_1142.w)) >> 24), 16777216, mad(((uint)((uint)(_1142.z)) >> 24), 65536, mad(((uint)((uint)(_1142.y)) >> 24), 256, ((uint)((uint)(_1142.x)) >> 24))));
    if (_1033) {
      if ((uint)_121 > (uint)51) {
        if (!((_121 == 98) || (((_119.x & 125) == 105) || ((uint)_121 < (uint)68)))) {
          _1195 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1195 = 0.0f;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              _1195 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1195 = 0.0f;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              _1195 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1195 = 0.0f;
            }
          }
        } else {
          _1195 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1195 = 0.0f;
    }
    _1203 = _screenPercentage.x * 2.0f;
    _1204 = _1203 * abs(_113 + -0.5f);
    _1205 = _screenPercentage.y * 2.0f;
    _1206 = _1205 * abs(_114 + -0.5f);
    _1210 = sqrt(dot(float2(_1204, _1206), float2(_1204, _1206)) + 1.0f) * _1108;
    _1227 = _1203 * abs(_1111 + -0.5f);
    _1228 = _1205 * abs(_1112 + -0.5f);
    _1231 = sqrt(dot(float2(_1227, _1228), float2(_1227, _1228)) + 1.0f);
    _1246 = _368 || ((uint)((int)(_943) + (int)(-97)) < (uint)2);
    _1248 = _1108 * _1108;
    _1250 = (_1248 * select(_1246, 0.5f, 0.2f)) + 1.0f;
    _1254 = ((uint)((int)(_943) + (int)(-52)) < (uint)16);
    if (_1254) {
      _1273 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1273 = 50.0f;
    }
    _1281 = select(_1254, 0.0f, ((max(0.0f, (_1108 + -1.0f)) * 0.1f) * _temporalReprojectionParams.y));
    _1286 = max(0.0f, (abs(_1210 - (_1231 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1142.x & 16777215)))) * 5.960465e-08f))) - _1195))) - _1281));
    _1287 = max(0.0f, (abs(_1210 - (_1231 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1142.y & 16777215)))) * 5.960465e-08f))) - _1195))) - _1281));
    _1288 = max(0.0f, (abs(_1210 - (_1231 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1142.z & 16777215)))) * 5.960465e-08f))) - _1195))) - _1281));
    _1289 = max(0.0f, (abs(_1210 - (_1231 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1142.w & 16777215)))) * 5.960465e-08f))) - _1195))) - _1281));
    _1290 = _1286 * _1286;
    _1291 = _1287 * _1287;
    _1292 = _1288 * _1288;
    _1293 = _1289 * _1289;
    _1295 = (-1.442695f / ((_1248 * 0.1f) + 1.0f)) * select(_1246, 0.2f, _1273);
    _1308 = select((_1290 > _1250), 0.0f, exp2(_1290 * _1295));
    _1309 = select((_1291 > _1250), 0.0f, exp2(_1291 * _1295));
    _1310 = select((_1292 > _1250), 0.0f, exp2(_1292 * _1295));
    _1311 = select((_1293 > _1250), 0.0f, exp2(_1293 * _1295));
    if (!_983) {
      _1313 = _1165 & 127;
      _1314 = _1165 & 32512;
      _1315 = _1165 & 8323072;
      _1316 = _1165 & 2130706432;
      _1338 = ((uint)((int)(_1313) + (int)(-52)) < (uint)16);
      _1340 = ((uint)((uint)(_1165)) >> 8) & 127;
      _1342 = ((uint)((int)(_1340) + (int)(-52)) < (uint)16);
      _1344 = ((uint)((uint)(_1165)) >> 16) & 127;
      _1346 = ((uint)((int)(_1344) + (int)(-52)) < (uint)16);
      _1348 = ((uint)((uint)(_1165)) >> 24) & 127;
      _1350 = ((uint)((int)(_1348) + (int)(-52)) < (uint)16);
      _1363 = ((uint)((int)(_121) + (int)(-52)) < (uint)16);
      _1365 = (_1032 != 0) || _1363;
      _1374 = (_943 == 6);
      _1396 = ((uint)((int)(_943) + (int)(-105)) < (uint)3);
      _1454 = (_1308 * ((float)((bool)((_430 || ((_1313 != 53) && ((_1165 & 126) != 66))) && (!((_1365 ^ (((_1165 & 128) != 0) || _1338)) || ((_1374 ^ (_1313 == 6)) || ((_1363 ^ _1338) || (_1396 ^ ((_1313 == 107) || ((uint)((int)(_1313) + (int)(-105)) < (uint)2)))))))))));
      _1455 = (_1309 * ((float)((bool)((_430 || ((_1314 != 13568) && ((_1165 & 32256) != 16896))) && (!((_1365 ^ (((_1165 & 32768) != 0) || _1342)) || ((_1374 ^ (_1314 == 1536)) || ((_1363 ^ _1342) || (_1396 ^ (((_1165 & 32000) == 26880) || (_1314 == 27136)))))))))));
      _1456 = (_1310 * ((float)((bool)((_430 || ((_1315 != 3473408) && ((_1165 & 8257536) != 4325376))) && (!((_1365 ^ (((_1165 & 8388608) != 0) || _1346)) || ((_1374 ^ (_1315 == 393216)) || ((_1363 ^ _1346) || (_1396 ^ (((_1165 & 8192000) == 6881280) || (_1315 == 6946816)))))))))));
      _1457 = (_1311 * ((float)((bool)((_430 || ((_1316 != 889192448) && ((_1165 & 2113929216) != 1107296256))) && (!((_1365 ^ (((int)_1165 < (int)0) || _1350)) || ((_1374 ^ (_1316 == 100663296)) || ((_1363 ^ _1350) || (_1396 ^ (((_1165 & 2097152000) == 1761607680) || (_1316 == 1778384896)))))))))));
      _1458 = ((int)(uint)((int)(((_1316 == 671088640) || ((uint)((int)(_1348) + (int)(-12)) < (uint)9)) || (((_1315 == 2621440) || ((uint)((int)(_1344) + (int)(-12)) < (uint)9)) || (((_1313 == 40) || ((uint)((int)(_1313) + (int)(-12)) < (uint)9)) || ((_1314 == 10240) || ((uint)((int)(_1340) + (int)(-12)) < (uint)9)))))));
    } else {
      _1454 = _1308;
      _1455 = _1309;
      _1456 = _1310;
      _1457 = _1311;
      _1458 = 0;
    }
    _1460 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1138, _1139));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1479 = min(1.0f, ((((float)((uint)((uint)(_1460.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1480 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1481 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1483 = rsqrt(dot(float3(_1479, _1480, _1481), float3(_1479, _1480, _1481)));  // [sem: invLength]
    _1488 = saturate(dot(float3(_377, _378, _379), float3((_1483 * _1479), (_1483 * _1480), (_1483 * _1481))));  // [sem: expr_sat]
    _1503 = min(1.0f, ((((float)((uint)((uint)(_1460.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1504 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1505 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1507 = rsqrt(dot(float3(_1503, _1504, _1505), float3(_1503, _1504, _1505)));  // [sem: invLength]
    _1512 = saturate(dot(float3(_377, _378, _379), float3((_1507 * _1503), (_1507 * _1504), (_1507 * _1505))));  // [sem: expr_sat]
    _1527 = min(1.0f, ((((float)((uint)((uint)(_1460.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1528 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1529 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1531 = rsqrt(dot(float3(_1527, _1528, _1529), float3(_1527, _1528, _1529)));  // [sem: invLength]
    _1536 = saturate(dot(float3(_377, _378, _379), float3((_1531 * _1527), (_1531 * _1528), (_1531 * _1529))));  // [sem: expr_sat]
    _1551 = min(1.0f, ((((float)((uint)((uint)(_1460.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1552 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1553 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1460.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1555 = rsqrt(dot(float3(_1551, _1552, _1553), float3(_1551, _1552, _1553)));  // [sem: invLength]
    _1560 = saturate(dot(float3(_377, _378, _379), float3((_1555 * _1551), (_1555 * _1552), (_1555 * _1553))));  // [sem: expr_sat]
    _1563 = select((_1021 || (_1020 || _1246)), 0.01f, 1.0f);
    _1580 = _1126 - _1132;
    _1581 = _1127 - _1133;
    _1582 = 1.0f - _1580;
    _1583 = 1.0f - _1581;
    _1588 = (_1582 * _1581) * _1454;
    _1590 = (_1581 * _1580) * _1455;
    _1592 = (_1583 * _1580) * _1456;
    _1594 = (_1583 * _1582) * _1457;
    _1596 = saturate(select(_983, 1.0f, (pow(_1536, _1563))) * _1588);  // [sem: expr_sat]
    _1597 = saturate(select(_983, 1.0f, (pow(_1560, _1563))) * _1590);  // [sem: expr_sat]
    _1598 = saturate(select(_983, 1.0f, (pow(_1512, _1563))) * _1592);  // [sem: expr_sat]
    _1599 = saturate(select(_983, 1.0f, (pow(_1488, _1563))) * _1594);  // [sem: expr_sat]
    _1602 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1603 = WaveReadLaneFirst(_1602);
    [branch]
    if (!(_1603 == 0)) {
      _1611 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_103) >> 5), ((int)(_105) >> 5), 0)))).x) & 4;
      _1613 = (uint)((uint)(_1611)) >> 2;
      if (!(_1611 == 0)) {
        _1621 = max((saturate(dot(float3(_953, _954, _955), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1120);
        _1622 = _1613;
      } else {
        _1621 = _1120;
        _1622 = _1613;
      }
    } else {
      _1621 = _1120;
      _1622 = 0;
    }
    // [sem: expr_sat]
    _1632 = saturate(max(_1621, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _1633 = (uint)((uint)(_1131)) + (uint)(1);
    half4 _1635 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1130, _1633, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1640 = (uint)((uint)(_1130)) + (uint)(1);
    half4 _1641 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1640, _1633, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1646 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1640, _1131, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1651 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1130, _1131, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1656 = dot(float4(_1596, _1597, _1598, _1599), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1665 = saturate(dot(float4(_1596, _1597, _1598, _1599), float4(float(_1635.w), float(_1641.w), float(_1646.w), float(_1651.w))) * (1.0f / max(1.0f, _1656)));
    _1670 = sqrt((_1104 * _1104) + (_1103 * _1103)) * 50.0f;
    if (_1254) {
      _1679 = saturate(1.0f - _1670);  // [sem: expr_sat]
    } else {
      _1679 = (1.0f - (saturate(_1670) * 0.5f));  // [sem: expr_sat]
    }
    _1683 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _1684 = (_943 == 24);
    _1685 = select(_1684, 1.0f, _1665);
    _1688 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_113, _114), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1693 = saturate(_1688.w);  // [sem: expr_sat]
    _1696 = 1.0f / max(1e-06f, _1656);
    _1698 = _1696 * _1596;
    _1699 = _1696 * _1597;
    _1700 = _1696 * _1598;
    _1701 = _1696 * _1599;
    if (!((_1696 * _1656) == 0.0f)) {
      // [sem: expr_sat]
      _1719 = saturate(saturate(max(_1632, (1.0f / ((min(31.0f, ((_1679 * 15.0f) * _1683)) * saturate((_1685 * _1685) * 4.0f)) + 1.0f))) + _renderParams.z));
    } else {
      _1719 = 1.0f;  // [sem: expr_sat]
    }
    _1761 = 1.0f / _exposure4.x;
    _1778 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1701 * float(_1651.x)) + ((_1700 * float(_1646.x)) + ((_1698 * float(_1635.x)) + (_1699 * float(_1641.x))))))) * _exposure4.y)))));
    _1779 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1701 * float(_1651.y)) + ((_1700 * float(_1646.y)) + ((_1698 * float(_1635.y)) + (_1699 * float(_1641.y))))))) * _exposure4.y)))));
    _1780 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1701 * float(_1651.z)) + ((_1700 * float(_1646.z)) + ((_1698 * float(_1635.z)) + (_1699 * float(_1641.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1020) {
        _1811 = _1778;
        _1812 = _1779;
        _1813 = _1780;
        _1814 = _1719;
        _1818 = _1811;
        _1819 = _1812;
        _1820 = _1813;
        _1821 = _1814;
        _1822 = saturate(_1665 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1021) {
          _1785 = dot(float3(_1778, _1779, _1780), float3(0.212671f, 0.71516f, 0.072169f));
          _1801 = ((min(_1785, _1688.y) / max(1e-06f, _1785)) * _1693) + saturate(1.0f - _1693);
          _1806 = saturate(((_1693 * 0.5f) * saturate(((_1688.x - _1785) * 2.0f) / max(1e-06f, _1688.x))) + _1719);  // [sem: expr_sat]
          _1807 = (_1801 * _1778);
          _1808 = (_1801 * _1779);
          _1809 = (_1801 * _1780);
        } else {
          _1806 = _1719;  // [sem: expr_sat]
          _1807 = _1778;
          _1808 = _1779;
          _1809 = _1780;
        }
        if (!_1684) {
          _1811 = _1807;
          _1812 = _1808;
          _1813 = _1809;
          _1814 = _1806;
          _1818 = _1811;
          _1819 = _1812;
          _1820 = _1813;
          _1821 = _1814;
          _1822 = saturate(_1665 + 0.0625f);  // [sem: expr_sat]
        } else {
          _1818 = _1807;
          _1819 = _1808;
          _1820 = _1809;
          _1821 = _1806;
          _1822 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _1806 = _1719;  // [sem: expr_sat]
      _1807 = _1778;
      _1808 = _1779;
      _1809 = _1780;
      if (!_1684) {
        _1811 = _1807;
        _1812 = _1808;
        _1813 = _1809;
        _1814 = _1806;
        _1818 = _1811;
        _1819 = _1812;
        _1820 = _1813;
        _1821 = _1814;
        _1822 = saturate(_1665 + 0.0625f);  // [sem: expr_sat]
      } else {
        _1818 = _1807;
        _1819 = _1808;
        _1820 = _1809;
        _1821 = _1806;
        _1822 = 0.0f;  // [sem: expr_sat]
      }
    }
    _1829 = (_1821 * (_953 - _1818)) + _1818;
    _1830 = (_1821 * (_954 - _1819)) + _1819;
    _1831 = (_1821 * (_955 - _1820)) + _1820;
    __3__38__0__1__g_diffuseResultUAV[int2(_103, _105)] = float4((half)(half(_1829)), (half)(half(_1830)), (half)(half(_1831)), (half)(half(_1822)));
    _1838 = float(_1014);
    _1839 = float(_1015);
    _1840 = float(_1016);
    if (_943 == 52) {
      _1847 = saturate(((_1839 + _1838) + _1840) * 1.2f);  // [sem: expr_sat]
    } else {
      _1847 = 1.0f;  // [sem: expr_sat]
    }
    _1848 = float(_1012);
    _1854 = (0.7f / min(max(max(max(_1838, _1839), _1840), 0.01f), 0.7f)) * _1847;
    _1864 = (((_1854 * _1838) + -0.04f) * _1848) + 0.04f;
    _1865 = (((_1854 * _1839) + -0.04f) * _1848) + 0.04f;
    _1866 = (((_1854 * _1840) + -0.04f) * _1848) + 0.04f;
    _1868 = select(_983, 1.0f, float(_957.y));
    if (!_983) {
      _1873 = (half)(saturate((half)(1.0h - (half)(_957.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1873 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1874 = float(_1873);
    _1878 = (_943 == 98) || (_1019 == 96);
    if (!_1878) {
      bool __branch_chain_1879;
      if ((uint)((int)(_943) + (int)(-105)) < (uint)2) {
        _1886 = _189;
        __branch_chain_1879 = true;
      } else {
        if (!((uint)((int)(_943) + (int)(-11)) < (uint)9)) {
          _1886 = false;
          __branch_chain_1879 = true;
        } else {
          _1929 = 0.0h;
          _1930 = _943;
          _1931 = 0.0f;
          _1932 = 0.0f;
          _1933 = 0.0f;
          __branch_chain_1879 = false;
        }
      }
      if (__branch_chain_1879) {
        _1888 = (_943 == 107) || _1886;
        _1891 = select(_1888, 0.0f, _1012);
        if (_1888 || (!_977)) {
          if (!(_943 == 33)) {
            if (_943 == 54) {
              if (!((((int)((uint)((_450 * 255.0f) + 0.5f))) & 112) == 0)) {
                _1914 = (uint)((_450 * 255.0f) + 0.5f);
                _1916 = ((uint)((uint)(_1914)) >> 4) & 7;
                if (!(_1916 == 0)) {
                  _1923 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1916) + (int)(1)))];
                  _1929 = _1891;
                  _1930 = _943;
                  _1931 = min((1.0f - _1923.y), _1923.x);
                  _1932 = (((float)((uint)((uint)(_1914 & 15)))) * 0.06666667f);
                  _1933 = _1923.x;
                } else {
                  _1929 = _1891;
                  _1930 = _943;
                  _1931 = 0.0f;
                  _1932 = 0.0f;
                  _1933 = 0.0f;
                }
              } else {
                _1929 = _1891;
                _1930 = 52;
                _1931 = 0.0f;
                _1932 = 0.0f;
                _1933 = 0.0f;
              }
            } else {
              if (_943 == 55) {
                _1929 = _1891;
                _1930 = select(((((int)((uint)((_450 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _1931 = 0.0f;
                _1932 = 0.0f;
                _1933 = 0.0f;
              } else {
                _1929 = _1891;
                _1930 = _943;
                _1931 = 0.0f;
                _1932 = 0.0f;
                _1933 = 0.0f;
              }
            }
          } else {
            _1914 = (uint)((_450 * 255.0f) + 0.5f);
            _1916 = ((uint)((uint)(_1914)) >> 4) & 7;
            if (!(_1916 == 0)) {
              _1923 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1916) + (int)(1)))];
              _1929 = _1891;
              _1930 = _943;
              _1931 = min((1.0f - _1923.y), _1923.x);
              _1932 = (((float)((uint)((uint)(_1914 & 15)))) * 0.06666667f);
              _1933 = _1923.x;
            } else {
              _1929 = _1891;
              _1930 = _943;
              _1931 = 0.0f;
              _1932 = 0.0f;
              _1933 = 0.0f;
            }
          }
        } else {
          _1929 = 0.0h;
          _1930 = 65;
          _1931 = 0.0f;
          _1932 = 0.0f;
          _1933 = 0.0f;
        }
      }
    } else {
      _1929 = 0.0h;
      _1930 = _943;
      _1931 = 0.0f;
      _1932 = 0.0f;
      _1933 = 0.0f;
    }
    _1934 = float(_1013);
    _1935 = max(0.1f, _1934);
    _1939 = (_422 * _422) + (_420 * _420);
    _1942 = sqrt(_1939 + (_421 * _421)) * 2.0f;
    [branch]
    if (_1013 < 0.099975586h) {
      _1951 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x);
    } else {
      _1951 = min(1000.0f, _1942);
    }
    _1955 = _nearFarProj.x / (_1951 + _125);
    _1973 = mad((_projToPrevProj[0].y), _383, ((_projToPrevProj[0].x) * _381));
    _1977 = mad((_projToPrevProj[1].y), _383, ((_projToPrevProj[1].x) * _381));
    _1981 = mad((_projToPrevProj[3].y), _383, ((_projToPrevProj[3].x) * _381));
    _1983 = mad((_projToPrevProj[3].z), _1955, _1981) + (_projToPrevProj[3].w);
    _1991 = mad((_projToPrevProj[3].z), _116.x, _1981) + (_projToPrevProj[3].w);
    _1992 = (mad((_projToPrevProj[0].z), _116.x, _1973) + (_projToPrevProj[0].w)) / _1991;
    _1993 = (mad((_projToPrevProj[1].z), _116.x, _1977) + (_projToPrevProj[1].w)) / _1991;
    _1994 = _1992 - _381;
    _1995 = _1993 - _383;
    _1996 = ((mad((_projToPrevProj[0].z), _1955, _1973) + (_projToPrevProj[0].w)) / _1983) - _1992;
    _1997 = ((mad((_projToPrevProj[1].z), _1955, _1977) + (_projToPrevProj[1].w)) / _1983) - _1993;
    _2006 = _1930 & -2;
    _2009 = (_1930 == 29);
    _2011 = select((_2009 || ((_2006 == 24) || (_renderParams.y > 0.0f))), 1.0f, _1868);
    _2012 = _2011 * _354.x;
    _2013 = _2011 * _354.y;
    _2014 = _2011 * _354.z;
    _2015 = float(_1929);
    _2020 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2046 = saturate(saturate(1.0f - (((_2015 * _125) / max(0.001f, _1031)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2020 * 0.075f)) + max(0.02f, _1934)) + (saturate(_125 * 0.025f) * 0.1f)) * min(max((_125 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2015) * 0.75f)));
    if (_1930 == 64) {
      _2055 = ((saturate(_125 * 0.25f) * (_2046 + -0.39990234f)) + 0.39990234f);
    } else {
      _2055 = _2046;
    }
    _2057 = (_2020 * 16.0f) + 16.0f;
    _2063 = select((_2020 > 1.0f), 0.0f, saturate((1.0f / _2057) * (_125 - _2057)));
    if (_1930 == 105) {
      _2074 = 1.0f;
      _2078 = select((_1930 == 65), 0.0f, _2074);
    } else {
      if (!((uint)(_1930 & 24) > (uint)23)) {
        _2074 = select((_1930 == 107), 1.0f, ((_2063 + _2055) - (_2063 * _2055)));
        _2078 = select((_1930 == 65), 0.0f, _2074);
      } else {
        _2078 = 0.0f;
      }
    }
    _2084 = saturate(_125 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2088 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2078) * _2084)) * saturate(sqrt((_1997 * _1997) + (_1996 * _1996)));
    if ((uint)_1930 > (uint)51) {
      if ((uint)_1930 < (uint)68) {
        if ((_1930 == 53) || (_2006 == 66)) {
          _2102 = max(0.9f, _1935);
        } else {
          _2102 = _1935;
        }
      } else {
        _2102 = _1935;
      }
    } else {
      if (_2006 == 66) {
        _2102 = max(0.9f, _1935);
      } else {
        _2102 = _1935;
      }
    }
    _2103 = _2102 * _2102;
    _2104 = _2103 * _2103;
    _2117 = (((_2104 * _1536) - _1536) * _1536) + 1.0f;
    _2118 = (((_2104 * _1560) - _1560) * _1560) + 1.0f;
    _2119 = (((_2104 * _1512) - _1512) * _1512) + 1.0f;
    _2120 = (((_2104 * _1488) - _1488) * _1488) + 1.0f;
    _2137 = select(_2009, 1.0f, saturate((_2104 / (_2117 * _2117)) * _1536));
    _2138 = select(_2009, 1.0f, saturate((_2104 / (_2118 * _2118)) * _1560));
    _2139 = select(_2009, 1.0f, saturate((_2104 / (_2119 * _2119)) * _1512));
    _2140 = select(_2009, 1.0f, saturate((_2104 / (_2120 * _2120)) * _1488));
    _2160 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1640, _1633, 0))).x) * saturate(_1590)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1130, _1633, 0))).x) * saturate(_1588))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1640, _1131, 0))).x) * saturate(_1592))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1130, _1131, 0))).x) * saturate(_1594));
    _2176 = exp2(log2(saturate(max(((1.0f - _1935) * 0.75f), (1.0f - _1031)))) * 0.1f);
    _2178 = (_1935 * _1935) + 1.001f;
    _2194 = select(_2009, 1.0f, saturate((_1683 * _1683) * exp2(((((_2088 * 40.0f) * ((_2176 + _2178) / (_2178 - _2176))) + 1.0f) * 0.5f) * log2(saturate(_1935 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_1930)) + (uint)(-12))) < (uint)9) || ((_1458 != 0) || (_1930 == 40))) {
      _2208 = ((saturate(_125 * 0.005f) * (_2194 + -1.0f)) + 1.0f);
      _2209 = false;
      _2210 = max(0.25f, _2160);
    } else {
      _2208 = _2194;
      _2209 = true;
      _2210 = _2160;
    }
    _2211 = _1103 - _1994;
    _2212 = _1104 - _1995;
    _2214 = ((uint)((int)((uint)((uint)(_1930)) + (uint)(-52))) < (uint)16);
    if (_2214 || (_1053 && _2209)) {
      _2227 = (31.0f - (saturate(sqrt((_2212 * _2212) + (_2211 * _2211)) * 200.0f) * 24.0f));
    } else {
      _2227 = 63.0f;
    }
    _2232 = (_1935 * 3.0f) * saturate(1.0f - (_2088 * 20.0f));
    if (_2214) {
      _2236 = max(3.0f, _2232);
    } else {
      _2236 = _2232;
    }
    if (_renderParams.z > 0.0f) {
      _2253 = saturate((_2088 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2253 = 0.0f;  // [sem: expr_sat]
    }
    _2254 = max(max(saturate(_1632), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2236, ((_2210 * _2208) * _2227)) + 1.0f)))))), _2253);
    _2256 = ((uint)(_1930 & 24) > (uint)23);
    [branch]
    if (_2256) {
      _2267 = (_bufferSizeAndInvSize.x * ((_1994 * 0.5f) + _113)) + -0.5f;
      _2268 = (_bufferSizeAndInvSize.y * (_114 - (_1995 * 0.5f))) + -0.5f;
      _2271 = (int)(floor(_2267));
      _2272 = (int)(floor(_2268));
      _2273 = (float)((int)(_2271));
      _2274 = (float)((int)(_2272));
      _2275 = _2267 - _2273;
      _2276 = _2268 - _2274;
      _2277 = 1.0f - _2275;
      _2278 = 1.0f - _2276;
      _2279 = _2278 * _2277;
      _2280 = _2278 * _2275;
      _2281 = _2277 * _2276;
      _2282 = _2276 * _2275;
      [branch]
      if (_2009) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2304 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2273 + 0.5f) * _bufferSizeAndInvSize.z), ((_2274 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2311 = mad(_2304.w, 16777216, mad(_2304.z, 65536, mad(_2304.y, 256, _2304.x)));
        // [sem: expr_sat]
        _2340 = saturate(((float)((bool)(((uint)(_2311 & 24) > (uint)23) && ((_2311 & 127) != 24)))) * saturate((_2137 * _1454) * _2281));
        // [sem: expr_sat]
        _2341 = saturate(((float)((bool)(((uint)(_2311 & 6144) > (uint)5888) && ((_2311 & 32512) != 6144)))) * saturate((_2138 * _1455) * _2282));
        // [sem: expr_sat]
        _2342 = saturate(((float)((bool)(((uint)(_2311 & 1572864) > (uint)1507328) && ((_2311 & 8323072) != 1572864)))) * saturate((_2139 * _1456) * _2280));
        // [sem: expr_sat]
        _2343 = saturate(((float)((bool)(((uint)(_2311 & 402653184) > (uint)385875968) && ((_2311 & 2130706432) != 402653184)))) * saturate((_2140 * _1457) * _2279));
        _2368 = max(saturate(min(max(((_1018 / (((_125 * _125) * 0.005f) + 1.0f)) + (_2088 * 500.0f)), 0.03125f), 0.5f) + _2254), saturate(1.0f - dot(float4(_2340, _2341, _2342, _2343), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2369 = _2271;
        _2370 = _2272;
        _2371 = _2340;  // [sem: expr_sat]
        _2372 = _2341;  // [sem: expr_sat]
        _2373 = _2342;  // [sem: expr_sat]
        _2374 = _2343;  // [sem: expr_sat]
      } else {
        _2368 = (saturate((sqrt((_1995 * _1995) + (_1994 * _1994)) * 50.0f) + 0.125f) * 0.875f);
        _2369 = _2271;
        _2370 = _2272;
        _2371 = _2281;  // [sem: expr_sat]
        _2372 = _2282;  // [sem: expr_sat]
        _2373 = _2280;  // [sem: expr_sat]
        _2374 = _2279;  // [sem: expr_sat]
      }
    } else {
      _2368 = _2254;
      _2369 = _1130;
      _2370 = _1131;
      _2371 = saturate(_2137 * _1588);  // [sem: expr_sat]
      _2372 = saturate(_2138 * _1590);  // [sem: expr_sat]
      _2373 = saturate(_2139 * _1592);  // [sem: expr_sat]
      _2374 = saturate(_2140 * _1594);  // [sem: expr_sat]
    }
    _2375 = (uint)((uint)(_2370)) + (uint)(1);
    half4 _2377 = __3__36__0__0__g_specularResultPrev.Load(int3(_2369, _2375, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2390 = (uint)((uint)(_2369)) + (uint)(1);
    half4 _2391 = __3__36__0__0__g_specularResultPrev.Load(int3(_2390, _2375, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _2408 = __3__36__0__0__g_specularResultPrev.Load(int3(_2390, _2370, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _2425 = __3__36__0__0__g_specularResultPrev.Load(int3(_2369, _2370, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2454 = 1.0f / max(((_2084 * 0.000999f) + 1e-06f), dot(float4(_2371, _2372, _2373, _2374), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2456 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2377.x) * _2371) + (float(_2391.x) * _2372)) + (float(_2408.x) * _2373)) + (float(_2425.x) * _2374)))) * _2454);
    _2458 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2377.y) * _2371) + (float(_2391.y) * _2372)) + (float(_2408.y) * _2373)) + (float(_2425.y) * _2374)))) * _2454);
    _2460 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2377.z) * _2371) + (float(_2391.z) * _2372)) + (float(_2408.z) * _2373)) + (float(_2425.z) * _2374)))) * _2454);
    _2461 = _2454 * min(0.0f, (-0.0f - ((((float(_2377.w) * _2371) + (float(_2391.w) * _2372)) + (float(_2408.w) * _2373)) + (float(_2425.w) * _2374))));
    _2470 = max(_2368, select(_2214, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1868) - _1874) * 2.0f))) * 0.25f)));
    if ((_1930 != 53) && ((_2006 != 66) && (_renderParams.y == 0.0f))) {
      _2477 = dot(float3(_2456, _2458, _2460), float3(0.212671f, 0.71516f, 0.072169f));
      _2478 = dot(float3(_2012, _2013, _2014), float3(0.212671f, 0.71516f, 0.072169f));
      _2480 = 1.0f / max(1e-06f, _2478);
      _2487 = ((min(_2477, _1688.z) / max(1e-09f, _2477)) * _1693) + saturate(1.0f - _1693);
      _2519 = max(max(max(_2470, ((_1693 * 0.5f) * saturate((((_1934 * 1000.0f) * _2088) * ((float(1.0h / ((half)(8.0h - ((half)(_1013 * 7.0h))))) * _1688.z) - _2477)) / max(1e-06f, _1688.z)))), (saturate(((_2477 - _2478) * _2088) * _2480) * 0.875f)), (saturate((_2477 - (_2478 * 4.0f)) * _2480) * 0.25f));
      _2520 = (_2487 * _2456);
      _2521 = (_2487 * _2458);
      _2522 = (_2487 * _2460);
    } else {
      _2519 = _2470;
      _2520 = _2456;
      _2521 = _2458;
      _2522 = _2460;
    }
    _2530 = saturate(max(min(0.875f, _2519), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _2531 = _2520 * _exposure4.y;
    _2532 = _2521 * _exposure4.y;
    _2533 = _2522 * _exposure4.y;
    _2546 = ((max(0.001f, _1874) + _2461) * _2530) - _2461;
    _2556 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2530 * (_2012 - _2531)) + _2531))));
    _2557 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2530 * (_2013 - _2532)) + _2532))));
    _2558 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2530 * (_2014 - _2533)) + _2533))));
    __3__38__0__1__g_specularResultUAV[int2(_103, _105)] = float4((half)(half(_2556)), (half)(half(_2557)), (half)(half(_2558)), (half)(half(_2546)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_103, _105)] = saturate((_2210 * 0.984375f) + 0.015625f);
    _2568 = select(_2256, 0.0f, _2546);
    _2573 = float(half(lerp(_2568, 1.0f, _1934)));
    _2574 = (_2006 == 64);
    _2576 = ((int)(uint)(_190)) ^ 1;
    if ((((int)(uint)(_2574)) & _2576) == 0) {
      _2593 = saturate(exp2((_2573 * _2573) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2593 = select((_cavityParams.z > 0.0f), select(_190, 0.0f, _449), 1.0f);  // [sem: expr_sat]
    }
    _2596 = (_cavityParams.x == 0.0f);
    _2597 = select(_2596, 1.0f, _2593);
    _2598 = float(_208);
    _2599 = float(_209);
    _2600 = float(_210);
    if (_2574) {
      _2606 = (_2597 * _1864);
      _2607 = (_2597 * _1865);
      _2608 = (_2597 * _1866);
    } else {
      _2606 = _1864;
      _2607 = _1865;
      _2608 = _1866;
    }
    _2610 = _1838 * 0.875f;
    _2611 = _1839 * 0.875f;
    _2612 = _1840 * 0.875f;
    if (!(_1930 == 37)) {
      _2614 = (_1930 == 55);
      _2615 = select(_2614, _2610, _2606);
      _2616 = select(_2614, _2611, _2607);
      _2617 = select(_2614, _2612, _2608);
      if ((_1930 == 53) || (_2006 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2632 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_940, _941, _942), float3(_425, _426, _427)))))), (1.0f - max(0.75f, (_2573 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2638 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1031), (1.0f - _2573)), 0.0f);
        _2645 = ((_2638.x - _2632.x) * _938) + _2632.x;
        _2646 = ((_2638.y - _2632.y) * _938) + _2632.y;
        _2648 = (_2645 * 0.01f) + _2646;
        _2815 = _2645;
        _2816 = _2646;
        _2817 = _2648;
        _2818 = _2648;
        _2819 = _2648;
      } else {
        if ((uint)((int)((uint)((uint)(_1930)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2599) > 0.99f)) {
            _2656 = -0.0f - _2600;
            _2658 = rsqrt(dot(float3(_2656, 0.0f, _2598), float3(_2656, 0.0f, _2598)));  // [sem: invLength]
            _2662 = (_2658 * _2656);
            _2663 = (_2658 * _2598);
          } else {
            _2662 = 1.0f;
            _2663 = 0.0f;
          }
          _2665 = -0.0f - (_2599 * _2663);
          _2668 = (_2663 * _2598) - (_2662 * _2600);
          _2669 = _2662 * _2599;
          _2671 = rsqrt(dot(float3(_2665, _2668, _2669), float3(_2665, _2668, _2669)));  // [sem: invLength]
          _2679 = _viewPos.x + _420;
          _2680 = _viewPos.y + _421;
          _2681 = _viewPos.z + _422;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2686 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2662, 0.0f, _2663), float3(_2679, _2680, _2681)), dot(float3((_2671 * _2665), (_2668 * _2671), (_2671 * _2669)), float3(_2679, _2680, _2681))), 0.0f);
          _2690 = _2686.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2691 = _2686.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2692 = _2686.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2694 = rsqrt(dot(float3(_2690, _2691, _2692), float3(_2690, _2691, _2692)));  // [sem: invLength]
          _2698 = (_2690 * _2694) + _377;
          _2699 = (_2691 * _2694) + _378;
          _2700 = (_2692 * _2694) + _379;
          _2702 = rsqrt(dot(float3(_2698, _2699, _2700), float3(_2698, _2699, _2700)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2715 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1031), (1.0f - _2573)), 0.0f);
          _2722 = _2715.y + (exp2(log2(saturate(dot(float3(_1023, _1024, _1025), float3((_2698 * _2702), (_2699 * _2702), (_2700 * _2702))))) * 32.0f) * 2.5f);
          _2815 = _2715.x;
          _2816 = _2715.y;
          _2817 = (_2722 + (_2715.x * _2615));
          _2818 = (_2722 + (_2715.x * _2616));
          _2819 = (_2722 + (_2715.x * _2617));
        } else {
          _2727 = _2615;
          _2728 = _2616;
          _2729 = _2617;
          if (_2574) {
            if (_1930 == 65) {
              _2798 = _2727;
              _2799 = _2728;
              _2800 = _2729;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2805 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1031), (1.0f - _2573)), 0.0f);
              _2815 = _2805.x;
              _2816 = _2805.y;
              _2817 = ((_2805.x * _2798) + _2805.y);
              _2818 = ((_2805.x * _2799) + _2805.y);
              _2819 = ((_2805.x * _2800) + _2805.y);
            } else {
              _2735 = min(0.99f, _1031);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2740 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2735, saturate(1.0f - (_2573 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2745 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2735, saturate(1.0f - (_2573 * 0.47998047f))), 0.0f);
              _2749 = (_2745.x + _2740.x) * 0.5f;
              _2751 = (_2745.y + _2740.y) * 0.5f;
              _2815 = _2749;
              _2816 = _2751;
              _2817 = ((_2749 * _2727) + _2751);
              _2818 = ((_2749 * _2728) + _2751);
              _2819 = ((_2749 * _2729) + _2751);
            }
          } else {
            if ((_1930 == 33) || (_1930 == 54)) {
              _2768 = max(dot(float3(_1838, _1839, _1840), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _2772 = sqrt(_1838) - _2768;
              _2773 = sqrt(_1839) - _2768;
              _2774 = sqrt(_1840) - _2768;
              _2781 = saturate(1.0f - (pow(_1031, 4.0f)));  // [sem: expr_sat]
              _2798 = ((((_2772 * _1931) + _2768) + (_2781 * (_2772 * (_1933 - _1931)))) * _1932);
              _2799 = ((((_2773 * _1931) + _2768) + ((_2773 * (_1933 - _1931)) * _2781)) * _1932);
              _2800 = ((((_2774 * _1931) + _2768) + ((_2774 * (_1933 - _1931)) * _2781)) * _1932);
            } else {
              _2798 = _2727;
              _2799 = _2728;
              _2800 = _2729;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _2805 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1031), (1.0f - _2573)), 0.0f);
            _2815 = _2805.x;
            _2816 = _2805.y;
            _2817 = ((_2805.x * _2798) + _2805.y);
            _2818 = ((_2805.x * _2799) + _2805.y);
            _2819 = ((_2805.x * _2800) + _2805.y);
          }
        }
      }
    } else {
      _2727 = _2610;
      _2728 = _2611;
      _2729 = _2612;
      if (_2574) {
        if (_1930 == 65) {
          _2798 = _2727;
          _2799 = _2728;
          _2800 = _2729;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2805 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1031), (1.0f - _2573)), 0.0f);
          _2815 = _2805.x;
          _2816 = _2805.y;
          _2817 = ((_2805.x * _2798) + _2805.y);
          _2818 = ((_2805.x * _2799) + _2805.y);
          _2819 = ((_2805.x * _2800) + _2805.y);
        } else {
          _2735 = min(0.99f, _1031);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2740 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2735, saturate(1.0f - (_2573 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2745 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2735, saturate(1.0f - (_2573 * 0.47998047f))), 0.0f);
          _2749 = (_2745.x + _2740.x) * 0.5f;
          _2751 = (_2745.y + _2740.y) * 0.5f;
          _2815 = _2749;
          _2816 = _2751;
          _2817 = ((_2749 * _2727) + _2751);
          _2818 = ((_2749 * _2728) + _2751);
          _2819 = ((_2749 * _2729) + _2751);
        }
      } else {
        if ((_1930 == 33) || (_1930 == 54)) {
          _2768 = max(dot(float3(_1838, _1839, _1840), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2772 = sqrt(_1838) - _2768;
          _2773 = sqrt(_1839) - _2768;
          _2774 = sqrt(_1840) - _2768;
          _2781 = saturate(1.0f - (pow(_1031, 4.0f)));  // [sem: expr_sat]
          _2798 = ((((_2772 * _1931) + _2768) + (_2781 * (_2772 * (_1933 - _1931)))) * _1932);
          _2799 = ((((_2773 * _1931) + _2768) + ((_2773 * (_1933 - _1931)) * _2781)) * _1932);
          _2800 = ((((_2774 * _1931) + _2768) + ((_2774 * (_1933 - _1931)) * _2781)) * _1932);
        } else {
          _2798 = _2727;
          _2799 = _2728;
          _2800 = _2729;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2805 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1031), (1.0f - _2573)), 0.0f);
        _2815 = _2805.x;
        _2816 = _2805.y;
        _2817 = ((_2805.x * _2798) + _2805.y);
        _2818 = ((_2805.x * _2799) + _2805.y);
        _2819 = ((_2805.x * _2800) + _2805.y);
      }
    }
    _2822 = select((_2574 || _2256), 1.0f, _2597) * _1761;
    _2829 = _1829 * _1761;
    _2830 = _1830 * _1761;
    _2831 = _1831 * _1761;
    if (_1254 || _983) {
      _3090 = _1012;
      _3091 = _1013;
      _3092 = _1014;
      _3093 = _1015;
      _3094 = _1016;
      _3095 = _2568;
      if (_1022) {
        _3101 = _3095;
        _3102 = _3092;
        _3103 = _3093;
        _3104 = _3094;
        _3105 = _3091;
        _3106 = _3090;
        _3107 = 0.0f;
        _3108 = 0.0f;
        _3109 = 0.0f;
        _3110 = (_2829 * _944);
        _3111 = (_2830 * _945);
        _3112 = (_2831 * _946);
      } else {
        _3101 = _3095;
        _3102 = _3092;
        _3103 = _3093;
        _3104 = _3094;
        _3105 = _3091;
        _3106 = _3090;
        _3107 = _2829;
        _3108 = _2830;
        _3109 = _2831;
        _3110 = 0.0f;
        _3111 = 0.0f;
        _3112 = 0.0f;
      }
    } else {
      if (!((_943 == 6) || ((_1019 == 106) || (((uint)((int)(_943) + (int)(-27)) < (uint)2) || ((_943 == 105) || (_943 == 26)))))) {
        if (!(_943 == 7)) {
          _2852 = exp2(log2(_2568) * (saturate(_125 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2862 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f);
          bool __branch_chain_2846;
          if ((_943 == 15) || ((_1019 == 12) || ((_943 & -4) == 16))) {
            _2881 = false;
            _2882 = true;
            __branch_chain_2846 = true;
          } else {
            if (!((uint)_943 > (uint)10)) {
              _2881 = true;
              _2882 = false;
              __branch_chain_2846 = true;
            } else {
              if ((uint)_943 < (uint)20) {
                _2881 = false;
                _2882 = false;
                __branch_chain_2846 = true;
              } else {
                if (!(_943 == 97)) {
                  _2881 = (_943 != 107);
                  _2882 = false;
                  __branch_chain_2846 = true;
                } else {
                  _3079 = _1848;
                  _3080 = _1934;
                  _3081 = _1838;
                  _3082 = _1839;
                  _3083 = _1840;
                  __branch_chain_2846 = false;
                }
              }
            }
          }
          if (__branch_chain_2846) {
            if (_2862.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_2862.y < 1.0f) {
                  _2892 = (_943 == 36);
                  if (!_2892) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _2914 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _420) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _422) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _2920 = _2914.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2921 = _2914.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2922 = _2914.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2923 = _2914.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2920 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2921 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2922 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2923 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2930 = 1.0f - saturate(((_viewPos.y + _421) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_2930 <= 0.0f)) {
                    _2933 = saturate(_2852);  // [sem: _2852_sat]
                    _2946 = ((_2921 * 0.33951f) + (_2920 * 0.61312f)) + (_2922 * 0.04737f);
                    _2947 = ((_2921 * 0.91636f) + (_2920 * 0.0702f)) + (_2922 * 0.01345f);
                    _2948 = ((_2921 * 0.10958f) + (_2920 * 0.02062f)) + (_2922 * 0.8698f);
                    _2953 = select(_2882, 1.0f, ((float)((bool)(saturate(dot(float3(_377, _378, _379), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _2958 = 1.0f - _2862.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2892) {
                        _2989 = ((((_2958 * 10.0f) * _2923) * _2930) * _2933);
                        _2992 = _2946;
                        _2993 = _2947;
                        _2994 = _2948;
                        _2995 = saturate(_2989);  // [sem: _2989_sat]
                      } else {
                        _2969 = saturate(_2923 + -0.5f);  // [sem: expr_sat]
                        _2992 = _2946;
                        _2993 = _2947;
                        _2994 = _2948;
                        // [sem: _2989_sat]
                        _2995 = ((((_2969 * 2.0f) * max((_2953 * _2862.x), min((_2933 * ((_2862.x * 7.0f) + 3.0f)), (_2969 * 40.0f)))) + (((_2958 * 10.0f) * _2933) * saturate((0.5f - _2923) * 2.0f))) * _2930);
                      }
                    } else {
                      _2987 = ((_2930 * _2923) * _2862.x) * _2953;
                      if (_2892) {
                        _2989 = _2987;
                        _2992 = _2946;
                        _2993 = _2947;
                        _2994 = _2948;
                        _2995 = saturate(_2989);  // [sem: _2989_sat]
                      } else {
                        _2992 = _2946;
                        _2993 = _2947;
                        _2994 = _2948;
                        _2995 = _2987;  // [sem: _2989_sat]
                      }
                    }
                  } else {
                    _2992 = 0.0f;
                    _2993 = 0.0f;
                    _2994 = 0.0f;
                    _2995 = 0.0f;  // [sem: _2989_sat]
                  }
                  _2999 = ((1.0f - _2862.w) * (1.0f - _2862.y)) * _2995;
                  _3000 = (_2999 > 0.0001f);
                  if (_3000) {
                    if (_2882) {
                      _3003 = saturate(_2999);  // [sem: _2999_sat]
                      _3030 = (((sqrt(_2992 * _1838) - _1838) * _3003) + _1838);
                      _3031 = (((sqrt(_2993 * _1839) - _1839) * _3003) + _1839);
                      _3032 = (((sqrt(_2994 * _1840) - _1840) * _3003) + _1840);
                    } else {
                      _3030 = ((_2999 * (_2992 - _1838)) + _1838);
                      _3031 = ((_2999 * (_2993 - _1839)) + _1839);
                      _3032 = ((_2999 * (_2994 - _1840)) + _1840);
                    }
                  } else {
                    _3030 = _1838;
                    _3031 = _1839;
                    _3032 = _1840;
                  }
                  if (_2892 && _3000) {
                    if (_2882) {
                      _3047 = (((sqrt(_1934 * 0.25f) - _1934) * saturate(_2999)) + _1934);
                      _3048 = _3030;
                      _3049 = _3031;
                      _3050 = _3032;
                    } else {
                      _3047 = ((_2999 * (0.25f - _1934)) + _1934);
                      _3048 = _3030;
                      _3049 = _3031;
                      _3050 = _3032;
                    }
                  } else {
                    _3047 = _1934;
                    _3048 = _3030;
                    _3049 = _3031;
                    _3050 = _3032;
                  }
                } else {
                  _3047 = _1934;
                  _3048 = _1838;
                  _3049 = _1839;
                  _3050 = _1840;
                }
                _3051 = saturate(_3048);  // [sem: _3048_sat]
                _3052 = saturate(_3049);  // [sem: _3049_sat]
                _3053 = saturate(_3050);  // [sem: _3050_sat]
                _3058 = (_3047 * (1.0f - _2852)) + _2852;
                _3061 = ((_3047 - _3058) * _2862.y) + _3058;
                _3068 = (((_2852 * _2852) * _2862.z) * ((float)((bool)(_2881)))) * saturate(dot(float3(_377, _378, _379), float3(0.0f, 1.0f, 0.0f)));
                _3069 = _3068 * -0.5f;
                _3079 = (_1848 - (_2852 * _1848));
                _3080 = (_3061 - (_3068 * _3061));
                _3081 = ((_3069 * _3051) + _3051);
                _3082 = ((_3069 * _3052) + _3052);
                _3083 = ((_3069 * _3053) + _3053);
              } else {
                _3079 = _1848;
                _3080 = _1934;
                _3081 = _1838;
                _3082 = _1839;
                _3083 = _1840;
              }
            } else {
              _3079 = _1848;
              _3080 = _1934;
              _3081 = _1838;
              _3082 = _1839;
              _3083 = _1840;
            }
          }
          _3090 = (half)(half(_3079));
          _3091 = (half)(half(_3080));
          _3092 = (half)(half(_3081));
          _3093 = (half)(half(_3082));
          _3094 = (half)(half(_3083));
          _3095 = _2852;
        } else {
          _3090 = _1012;
          _3091 = _1013;
          _3092 = _1014;
          _3093 = _1015;
          _3094 = _1016;
          _3095 = _2568;
        }
        if (_1022) {
          _3101 = _3095;
          _3102 = _3092;
          _3103 = _3093;
          _3104 = _3094;
          _3105 = _3091;
          _3106 = _3090;
          _3107 = 0.0f;
          _3108 = 0.0f;
          _3109 = 0.0f;
          _3110 = (_2829 * _944);
          _3111 = (_2830 * _945);
          _3112 = (_2831 * _946);
        } else {
          _3101 = _3095;
          _3102 = _3092;
          _3103 = _3093;
          _3104 = _3094;
          _3105 = _3091;
          _3106 = _3090;
          _3107 = _2829;
          _3108 = _2830;
          _3109 = _2831;
          _3110 = 0.0f;
          _3111 = 0.0f;
          _3112 = 0.0f;
        }
      } else {
        _3101 = _2568;
        _3102 = _1014;
        _3103 = _1015;
        _3104 = _1016;
        _3105 = _1013;
        _3106 = _1012;
        _3107 = _2829;
        _3108 = _2830;
        _3109 = _2831;
        _3110 = 0.0f;
        _3111 = 0.0f;
        _3112 = 0.0f;
      }
    }
    half4 _3114 = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_983) {
      _3121 = __3__36__0__0__g_sceneNormal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3137 = min(1.0f, ((((float)((uint)((uint)(_3121.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3138 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3121.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3139 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3121.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3141 = rsqrt(dot(float3(_3137, _3138, _3139), float3(_3137, _3138, _3139)));  // [sem: invLength]
      _3149 = (half)(half(_3141 * _3137));
      _3150 = (half)(half(_3141 * _3138));
      _3151 = (half)(half(_3141 * _3139));
    } else {
      _3149 = _322;
      _3150 = _323;
      _3151 = _324;
    }
    _3154 = (_sunDirection.y > 0.0f);
    if ((_3154) || ((!(_3154)) && (_sunDirection.y > _moonDirection.y))) {
      _3166 = _sunDirection.x;
      _3167 = _sunDirection.y;
      _3168 = _sunDirection.z;
    } else {
      _3166 = _moonDirection.x;
      _3167 = _moonDirection.y;
      _3168 = _moonDirection.z;
    }
    if ((_3154) || ((!(_3154)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3192 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3192 = 0.0f;  // [sem: expr_sat]
      }
      _3250 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3192) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3226 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3226 = 0.0f;  // [sem: expr_sat]
      }
      _3250 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3226) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _3257 = _viewPos.x + _420;
    _3258 = _viewPos.y + _421;
    _3259 = _3258 + _earthRadius;
    _3260 = _viewPos.z + _422;
    _3266 = sqrt(((_3257 * _3257) + (_3259 * _3259)) + (_3260 * _3260));
    _3271 = dot(float3((_3257 / _3266), (_3259 / _3266), (_3260 / _3266)), float3(_3166, _3167, _3168));
    _3277 = min(max(((_3266 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3285 = max(_3277, 0.0f);
    _3292 = (-0.0f - sqrt((_3285 + (_earthRadius * 2.0f)) * _3285)) / (_3285 + _earthRadius);
    if (_3271 > _3292) {
      _3315 = ((exp2(log2(saturate((_3271 - _3292) / (1.0f - _3292))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3315 = ((exp2(log2(saturate((_3292 - _3271) / (_3292 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3320 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3277 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3315), 0.0f);
    _3342 = ((_3320.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _3360 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _3320.x) + _3342) * -1.442695f);
    _3361 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _3320.x) + _3342) * -1.442695f);
    _3362 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _3320.x) + _3342) * -1.442695f);
    _3378 = sqrt(_1939);
    _3386 = (_cloudAltitude - (max(((_3378 * _3378) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _3398 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3167 > 0.0f))) - (int)((int)(uint)((int)(_3167 < 0.0f)))))) * 0.5f))) + _3386;
    if (_421 < _3386) {
      _3401 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3166, _3167, _3168));
      _3407 = select((abs(_3401) < 1e-08f), 1e+08f, ((_3398 - dot(float3(0.0f, 1.0f, 0.0f), float3(_420, _421, _422))) / _3401));
      _3413 = ((_3407 * _3166) + _420);
      _3414 = _3398;
      _3415 = ((_3407 * _3168) + _422);
    } else {
      _3413 = _420;
      _3414 = _421;
      _3415 = _422;
    }
    _3435 = saturate(abs(_3167) * 4.0f);  // [sem: expr_sat]
    _3437 = (_3435 * _3435) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3413 * 5e-05f) + 0.5f), ((_3414 - _3386) / _cloudThickness), ((_3415 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _3444 = ((1.0f - _3437) * saturate(((_421 - _cloudThickness) - _3386) * 0.1f)) + _3437;
    _3445 = _3444 * (((_3361 * 0.33951f) + (_3360 * 0.61312f)) + (_3362 * 0.04737f));
    _3446 = _3444 * (((_3361 * 0.91636f) + (_3360 * 0.0702f)) + (_3362 * 0.01345f));
    _3447 = _3444 * (((_3361 * 0.10958f) + (_3360 * 0.02062f)) + (_3362 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3463 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3445 * _3250)
                : ((((_3445 * 0.61312f) + (_3446 * 0.33951f)) + (_3447 * 0.04737f)) * _3250);
    _3464 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3446 * _3250)
                : ((((_3445 * 0.0702f) + (_3446 * 0.91636f)) + (_3447 * 0.01345f)) * _3250);
    _3465 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3447 * _3250)
                : ((((_3445 * 0.02062f) + (_3446 * 0.10958f)) + (_3447 * 0.8698f)) * _3250);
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
          float3(_3463, _3464, _3465), DawnDuskFactor(_sunDirection.y));
      _3463 = _rndx_dd_direct.x;
      _3464 = _rndx_dd_direct.y;
      _3465 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3154 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3463, _3464, _3465), _sunDirection.y, _rndx_purkinje_is_moon);
      _3463 = _rndx_purkinje_light.x;
      _3464 = _rndx_purkinje_light.y;
      _3465 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3471 = float(_957.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3472 = float(_3114.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3473 = float(_3114.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3474 = float(_3114.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3475 = float(_3102);
    _3476 = float(_3103);
    _3477 = float(_3104);
    if (!_1878) {
      _3483 = (_189 && ((uint)((int)(_943) + (int)(-105)) < (uint)2));
    } else {
      _3483 = true;
    }
    _3485 = float(max(0.010002136h, _3105));
    _3486 = float(_3106);
    _3489 = (_943 == 107);
    _3492 = _977 || (((uint)((int)(_943) + (int)(-11)) < (uint)9) || (_3489 || _3483));
    if ((_1019 == 26) || ((_943 == 105) || (_943 == 28))) {
      _3504 = true;
      _3506 = _3504;
      _3507 = _3489;
    } else {
      _3501 = (_943 == 106);
      if (!(_943 == 19)) {
        _3504 = _3501;
        _3506 = _3504;
        _3507 = _3489;
      } else {
        _3506 = _3501;
        _3507 = true;
      }
    }
    _3514 = float(_3149);
    _3515 = float(_3150);
    _3516 = float(_3151);
    _3518 = __3__36__0__0__g_sceneDecalMask.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_943 == 97) {
      _3530 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3518.x)) >> 2)))) * 0.015873017f);
      _3531 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3518.x) & 2)))) >> 1) + (int)(97));
      _3532 = 0.0f;
      _3533 = 0.0f;
      _3534 = 0.0f;
      _3535 = 0.0f;
    } else {
      _3530 = select(_3492, _3486, 0.0f);
      _3531 = _943;
      _3532 = _496;
      _3533 = _497;
      _3534 = _498;
      _3535 = _499;
    }
    _3538 = (_3531 == 40);
    _3542 = float(saturate(_209));
    _3543 = _3542 * _3542;
    _3544 = _3543 * _3543;
    _3545 = _3544 * _3544;
    _3556 = ((_3545 * _3545) * select((((_943 == 29) || (_3506 || _3507)) || _3538), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _108), (_bufferSizeAndInvSize.w * _109)), 0.0f))).y);
    _3561 = _3514 - (_3556 * _3514);
    _3562 = (_3556 * (1.0f - _3515)) + _3515;
    _3563 = _3516 - (_3556 * _3516);
    _3565 = rsqrt(dot(float3(_3561, _3562, _3563), float3(_3561, _3562, _3563)));  // [sem: invLength]
    _3566 = _3561 * _3565;
    _3567 = _3562 * _3565;
    _3568 = _3563 * _3565;
    _3571 = (_3531 == 37) || (_3531 == 55);
    _3573 = select((_3492 || _3571), 0.0f, _3486);
    _3574 = (_3531 == 52);
    if (_3574) {
      _3581 = saturate(((_3476 + _3475) + _3477) * 1.2f);  // [sem: expr_sat]
    } else {
      _3581 = 1.0f;  // [sem: expr_sat]
    }
    _3587 = (0.7f / min(max(max(max(_3475, _3476), _3477), 0.01f), 0.7f)) * _3581;
    _3597 = (((_3587 * _3475) + -0.04f) * _3573) + 0.04f;
    _3598 = (((_3587 * _3476) + -0.04f) * _3573) + 0.04f;
    _3599 = (((_3587 * _3477) + -0.04f) * _3573) + 0.04f;
    _3600 = float(_3105);
    _3601 = _3531 & -2;
    _3602 = (_3601 == 64);
    _3605 = ((((int)(uint)(_3602)) & _2576) == 0);
    if (_3605) {
      _3618 = saturate(exp2((_3600 * _3600) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3618 = select((_cavityParams.z > 0.0f), select(_190, 0.0f, _449), 1.0f);  // [sem: expr_sat]
    }
    _3619 = select(_2596, 1.0f, _3618);
    if (_3602) {
      _3625 = (_3619 * _3597);
      _3626 = (_3619 * _3598);
      _3627 = (_3619 * _3599);
    } else {
      _3625 = _3597;
      _3626 = _3598;
      _3627 = _3599;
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
    float _rndx_spec_rough = _3485;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3566, _3567, _3568), _3485, SPECULAR_AA);
    }
    _3628 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3629 = _3628 * _3628;
    _3631 = ((uint)((int)(_3531) + (int)(-97)) < (uint)2);
    _3633 = select(_3631, 0.5f, (_3485 * 0.60009766f));
    _3634 = _3633 * _3633;
    _3635 = _3634 * _3634;
    _3637 = (_3531 == 98);
    if (!(_3637 || (_3601 == 96))) {
      if ((uint)((int)(_3531) + (int)(-105)) < (uint)2) {
        _3651 = _189;
        _3654 = _3651;
        _3655 = (_3531 == 7);
      } else {
        if ((uint)_3531 > (uint)11) {
          if (!(((uint)_3531 < (uint)21) || (_3531 == 107))) {
            _3651 = false;
            _3654 = _3651;
            _3655 = (_3531 == 7);
          } else {
            _3654 = false;
            _3655 = true;
          }
        } else {
          if (!(_3531 == 6)) {
            _3651 = false;
            _3654 = _3651;
            _3655 = (_3531 == 7);
          } else {
            _3654 = false;
            _3655 = true;
          }
        }
      }
    } else {
      _3651 = true;
      _3654 = _3651;
      _3655 = (_3531 == 7);
    }
    _3660 = exp2(log2(float(_3114.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3154) || ((!(_3154)) && (_sunDirection.y > _moonDirection.y))) {
      _3672 = _sunDirection.x;
      _3673 = _sunDirection.y;
      _3674 = _sunDirection.z;
    } else {
      _3672 = _moonDirection.x;
      _3673 = _moonDirection.y;
      _3674 = _moonDirection.z;
    }
    _3675 = _3463 * _lightingParams.x;
    _3676 = _3464 * _lightingParams.x;
    _3677 = _3465 * _lightingParams.x;
    _3678 = _3672 - _425;
    _3679 = _3673 - _426;
    _3680 = _3674 - _427;
    _3682 = rsqrt(dot(float3(_3678, _3679, _3680), float3(_3678, _3679, _3680)));  // [sem: invLength]
    _3683 = _3682 * _3678;
    _3684 = _3682 * _3679;
    _3685 = _3682 * _3680;
    _3686 = dot(float3(float(select(_977, _208, _3149)), float(select(_977, _209, _3150)), float(select(_977, _210, _3151))), float3(_3672, _3673, _3674));
    _3687 = dot(float3(_3566, _3567, _3568), float3(_3672, _3673, _3674));
    _3689 = saturate(dot(float3(_3566, _3567, _3568), float3(_1023, _1024, _1025)));  // [sem: expr_sat]
    _3691 = saturate(dot(float3(_3566, _3567, _3568), float3(_3683, _3684, _3685)));  // [sem: expr_sat]
    _3692 = dot(float3(_1023, _1024, _1025), float3(_3683, _3684, _3685));
    _3694 = saturate(dot(float3(_3672, _3673, _3674), float3(_3683, _3684, _3685)));  // [sem: expr_sat]
    _3695 = (_3601 == 66);
    _3696 = (_3531 == 53);
    _3697 = _3696 || _3695;
    if (_3697) {
      _3699 = max(0.05f, _3485);
      if (_3696) {
        _3714 = (((asfloat(_globalLightParams.z) * _3485) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
      } else {
        _3714 = _bevelParams.y;
      }
      _3728 = _1942 + 1.0f;
      _3732 = (_938 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3737 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_420, _421, _422), float3(((_942 * _2599) - (_941 * _2600)), ((_940 * _2600) - (_942 * _2598)), ((_941 * _2598) - (_940 * _2599)))) * 2.0f) / _3728) * _3732), (((dot(float3(_420, _421, _422), float3(_940, _941, _942)) * 0.5f) / _3728) * _3732)), 0.0f);
      _3744 = saturate((_3485 * 2.0f) + (_938 * 0.5f));  // [sem: expr_sat]
      _3745 = _3737.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3746 = _3737.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3747 = _3737.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3758 = dot(float3(_940, _941, _942), float3(_3672, _3673, _3674));
      _3759 = dot(float3(_940, _941, _942), float3(_1023, _1024, _1025));
      _3765 = cos(abs(asin(_3759) - asin(_3758)) * 0.5f);
      _3769 = _3672 - (_3758 * _940);
      _3770 = _3673 - (_3758 * _941);
      _3771 = _3674 - (_3758 * _942);
      _3775 = _1023 - (_3759 * _940);
      _3776 = _1024 - (_3759 * _941);
      _3777 = _1025 - (_3759 * _942);
      // [sem: invLength]
      _3784 = rsqrt((dot(float3(_3775, _3776, _3777), float3(_3775, _3776, _3777)) * dot(float3(_3769, _3770, _3771), float3(_3769, _3770, _3771))) + 0.0001f) * dot(float3(_3769, _3770, _3771), float3(_3775, _3776, _3777));
      _3788 = sqrt(saturate((_3784 * 0.5f) + 0.5f));
      _3797 = _3699 * _3699;
      _3806 = saturate(_variableRateShadingParams.z * _3797);  // [sem: expr_sat]
      _3809 = saturate(_variableRateShadingParams.w * _3797);  // [sem: expr_sat]
      _3810 = _3699 * 0.4f;
      _3811 = log2(_3475);
      _3812 = log2(_3476);
      _3813 = log2(_3477);
      _3817 = _3759 + _3758;
      _3818 = _3817 - (_debugNormal.x * _3714);
      _3819 = _3788 * 1.4142135f;
      _3820 = saturate(asfloat(_globalLightParams.y) * _3797) * _3819;
      _3822 = (_3818 * _3818) * -0.5f;
      _3828 = exp2((_3822 / (_3820 * _3820)) * 1.442695f) / (_3820 * 2.5066283f);
      _3834 = 1.0f - sqrt(saturate((dot(float3(_1023, _1024, _1025), float3(_3672, _3673, _3674)) * 0.5f) + 0.5f));
      _3835 = _3834 * _3834;
      _3841 = (_3788 * 0.25f) * (((_3835 * _3835) * (_3834 * 0.9534794f)) + 0.046520565f);
      if (_3531 == 66) {
        _3844 = (_3810 * _3810) * _3819;
        _3856 = (((exp2((_3822 / (_3844 * _3844)) * 1.442695f) / (_3844 * 2.5066283f)) + _3828) * _3841);
      } else {
        _3856 = (_3841 * _3828);
      }
      _3860 = _3817 - _3714;
      _3869 = 1.0f / ((1.19f / _3765) + (_3765 * 0.36f));
      _3874 = ((_3869 * (0.6f - (_3784 * 0.8f))) + 1.0f) * _3788;
      _3880 = 1.0f - (sqrt(saturate(1.0f - (_3874 * _3874))) * _3765);
      _3881 = _3880 * _3880;
      _3885 = 0.9534794f - ((_3881 * _3881) * (_3880 * 0.9534794f));
      _3886 = _3869 * _3874;
      _3891 = (sqrt(1.0f - (_3886 * _3886)) * 0.5f) / _3765;
      _3903 = ((_3885 * _3885) * (exp2((((_3860 * _3860) * -0.5f) / (_3806 * _3806)) * 1.442695f) / (_3806 * 2.5066283f))) * exp2(-5.741926f - (_3784 * 5.265837f));
      _3907 = _3817 - (_debugNormal.y * _3714);
      _3917 = 1.0f - (_3765 * 0.5f);
      _3918 = _3917 * _3917;
      _3922 = (_3918 * _3918) * (0.9534794f - (_3765 * 0.4767397f));
      _3924 = 0.9534794f - _3922;
      _3925 = 0.8f / _3765;
      _3941 = (((_3924 * _3924) * (_3922 + 0.046520565f)) * (exp2((((_3907 * _3907) * -0.5f) / (_3809 * _3809)) * 1.442695f) / (_3809 * 2.5066283f))) * exp2((_3784 * 24.525816f) + -24.208424f);
      _3948 = saturate(_3687);  // [sem: _3687_sat]
      _3958 = -0.0f - _3948;
      _3969 = saturate((_3687 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _3974 = max(0.001f, dot(float3(_3475, _3476, _3477), float3(0.3f, 0.59f, 0.11f)));
      _3993 = ((((1.0f - abs(_3687)) - _3969) * 0.33f) + _3969) * 0.07957747f;
      _3995 = (exp2(log2(_3475 / _3974) * (1.0f - _3472)) * _3993) * sqrt(_3475);
      _3997 = (exp2(log2(_3476 / _3974) * (1.0f - _3473)) * _3993) * sqrt(_3476);
      _3999 = (exp2(log2(_3477 / _3974) * (1.0f - _3474)) * _3993) * sqrt(_3477);
      _4006 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3941 * exp2(log2(exp2(_3811)) * _3925)) + (_3903 * exp2(_3891 * _3811))) * _3958)))));
      _4007 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3941 * exp2(log2(exp2(_3812)) * _3925)) + (_3903 * exp2(_3891 * _3812))) * _3958)))));
      _4008 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3941 * exp2(log2(exp2(_3813)) * _3925)) + (_3903 * exp2(_3891 * _3813))) * _3958)))));
      _4018 = -0.0f - min(0.0f, ((_3472 * 0.31830987f) * min(0.0f, (-0.0f - ((_3856 * (lerp(_3745, 1.0f, _3744))) * _3948)))));
      _4019 = -0.0f - min(0.0f, ((_3473 * 0.31830987f) * min(0.0f, (-0.0f - ((_3856 * (lerp(_3746, 1.0f, _3744))) * _3948)))));
      _4020 = -0.0f - min(0.0f, ((_3474 * 0.31830987f) * min(0.0f, (-0.0f - ((_3856 * (lerp(_3747, 1.0f, _3744))) * _3948)))));
      if (!_3695) {
        _4022 = _4006;
        _4023 = _4007;
        _4024 = _4008;
        _4025 = _4018;
        _4026 = _4019;
        _4027 = _4020;
        _4028 = _3995;
        _4029 = _3997;
        _4030 = _3999;
        if (!_3696) {
          _4032 = (_3531 == 33);
          _4033 = (_3531 == 54);
          _4034 = _4032 || _4033;
          if (_4034) {
            _4049 = (saturate(_3686) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3535) + 1.0f);
            _4055 = max(dot(float3(_3475, _3476, _3477), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4056 = sqrt(_3475);
            _4057 = sqrt(_3476);
            _4058 = sqrt(_3477);
            _4059 = _4056 - _4055;
            _4060 = _4057 - _4055;
            _4061 = _4058 - _4055;
            _4068 = saturate(1.0f - (pow(_3689, 4.0f)));  // [sem: expr_sat]
            _4081 = (((_4060 * _3532) + _4055) + ((_4060 * (_3535 - _3532)) * _4068)) * _3533;
            _4084 = saturate(1.0f - saturate(_3692));  // [sem: expr_sat]
            _4085 = _4084 * _4084;
            _4087 = (_4085 * _4085) * _4084;
            _4090 = _4087 * saturate(_4081 * 50.0f);
            _4091 = 1.0f - _4087;
            _4092 = _4091 * _3533;
            _4096 = (_4092 * (((_4059 * _3532) + _4055) + (_4068 * (_4059 * (_3535 - _3532))))) + _4090;
            _4097 = (_4091 * _4081) + _4090;
            _4098 = (_4092 * (((_4061 * _3532) + _4055) + ((_4061 * (_3535 - _3532)) * _4068))) + _4090;
            _4099 = min(_3691, 0.9999f);
            _4100 = _4099 * _4099;
            _4101 = 1.0f - _4100;
            _4113 = (((exp2(((-0.0f - _4100) / (_4101 * _3629)) * 1.442695f) * 4.0f) / (_4101 * _4101)) + 1.0f) / ((_3629 * 12.566371f) + 3.1415927f);
            _4117 = ((_3689 + _3687) - (_3689 * _3687)) * 4.0f;
            _4121 = (_4096 * _4113) / _4117;
            _4122 = (_4097 * _4113) / _4117;
            _4123 = (_4098 * _4113) / _4117;
            _4124 = 1.0f - _3628;
            _4136 = (((_3691 * _3629) - _3691) * _3691) + 1.0f;
            _4140 = (_3629 / ((_4136 * _4136) * 3.1415927f)) * (0.5f / ((((_3689 * _4124) + _3628) * _3686) + (_3689 * ((_3686 * _4124) + _3628))));
            _4156 = saturate(_3687);  // [sem: _3687_sat]
            _4161 = (_3534 * 1.5f) + 2.5f;
            _4162 = _4161 * _4161;
            _4172 = (max(0.0f, (0.3f - _3686)) * 0.25f) * ((exp2(_4162 * -0.48089835f) * 3.0f) + exp2(_4162 * -1.442695f));
            _4197 = (((1.0f - _3535) * 0.4774648f) * saturate(_3534)) * saturate((pow(_3691, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3686))) * 3.0f));
            _4202 = (_4197 * _4056);
            _4203 = (_4197 * _4057);
            _4204 = (_4197 * _4058);
            _4205 = ((((max((_4140 * _4096), 0.0f) - _4121) * _3532) + _4121) * _4156);
            _4206 = ((((max((_4140 * _4097), 0.0f) - _4122) * _3532) + _4122) * _4156);
            _4207 = ((((max((_4140 * _4098), 0.0f) - _4123) * _3532) + _4123) * _4156);
            _4208 = (((_4056 * _3472) * _4172) + _4049);
            _4209 = (((_4057 * _3473) * _4172) + _4049);
            _4210 = (((_4058 * _3474) * _4172) + _4049);
            if (!_4032) {
              if (_4033) {
                _4374 = _4025;
                _4375 = _4026;
                _4376 = _4027;
                _4377 = _4028;
                _4378 = _4029;
                _4379 = _4030;
                if (_3571) {
                  _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                  _4386 = _1023 - (_4382 * _3566);
                  _4387 = _1024 - (_4382 * _3567);
                  _4388 = _1025 - (_4382 * _3568);
                  _4389 = _3672 - _4386;
                  _4390 = _3673 - _4387;
                  _4391 = _3674 - _4388;
                  _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                  _4394 = _4389 * _4393;
                  _4395 = _4390 * _4393;
                  _4396 = _4391 * _4393;
                  _4397 = -0.0f - _4386;
                  _4398 = -0.0f - _4387;
                  _4399 = -0.0f - _4388;
                  _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                  _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                  _4405 = saturate(_3687);  // [sem: _3687_sat]
                  _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                  _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = _4379;
                  _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                  _4449 = _4403;
                  _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                  _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                  _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                } else {
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = _4379;
                  _4448 = _3692;
                  _4449 = _3691;
                  _4450 = _4374;
                  _4451 = _4375;
                  _4452 = _4376;
                }
              } else {
                _4213 = saturate(_3686);  // [sem: _3686_sat]
                _4214 = 1.0f - _3629;
                _4215 = 1.0f - _3694;
                _4216 = _4215 * _4215;
                _4219 = ((_4216 * _4216) * _4215) + _3694;
                _4220 = 1.0f - _4213;
                _4221 = _4220 * _4220;
                _4226 = 1.0f - _3689;
                _4227 = _4226 * _4226;
                _4254 = (_4213 * 0.31830987f) * ((((_3694 * ((((_4214 * 34.5f) + -59.0f) * _4214) + 24.5f)) * exp2(-0.0f - (max(((_4214 * 73.2f) + -21.2f), 8.9f) * sqrt(_3691)))) + _4219) + ((((1.0f - ((_4221 * _4221) * (_4220 * 0.75f))) * (1.0f - ((_4227 * _4227) * (_4226 * 0.75f)))) - _4219) * saturate((_4214 * 2.2f) + -0.5f)));
                _4257 = saturate(1.0f - saturate(_3692));  // [sem: expr_sat]
                _4258 = _4257 * _4257;
                _4260 = (_4258 * _4258) * _4257;
                _4263 = _4260 * saturate(_3626 * 50.0f);
                _4264 = 1.0f - _4260;
                _4268 = (_4264 * _3625) + _4263;
                _4269 = (_4264 * _3626) + _4263;
                _4270 = (_4264 * _3627) + _4263;
                if (!(_3531 == 29)) {
                  _4272 = saturate(_3687);  // [sem: _3687_sat]
                  _4273 = 1.0f - _3628;
                  _4285 = (((_3691 * _3629) - _3691) * _3691) + 1.0f;
                  _4289 = (_3629 / ((_4285 * _4285) * 3.1415927f)) * (0.5f / ((((_3689 * _4273) + _3628) * _3687) + (_3689 * ((_3687 * _4273) + _3628))));
                  _4300 = (max((_4289 * _4268), 0.0f) * _4272);
                  _4301 = (max((_4289 * _4269), 0.0f) * _4272);
                  _4302 = (max((_4289 * _4270), 0.0f) * _4272);
                } else {
                  _4300 = 0.0f;
                  _4301 = 0.0f;
                  _4302 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4213, _3694, _3691, SMOOTH_TERMINATOR, 0.5f);
                  _4254 *= _rndx_c2;
                  _4300 *= _rndx_c2;
                  _4301 *= _rndx_c2;
                  _4302 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3602) {
                  if (_3531 == 65) {
                    _4346 = _4300;
                    _4347 = _4301;
                    _4348 = _4302;
                    _4351 = max(1e-06f, _exposure2.x);
                    _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                    _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                    _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                    _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                    _4448 = _3692;
                    _4449 = _3691;
                    _4450 = _4346;
                    _4451 = _4347;
                    _4452 = _4348;
                  } else {
                    _4310 = 1.0f - _3634;
                    _4322 = (((_3691 * _3635) - _3691) * _3691) + 1.0f;
                    _4326 = (_3635 / ((_4322 * _4322) * 3.1415927f)) * (0.5f / ((((_3689 * _4310) + _3634) * _3687) + (_3689 * ((_3687 * _4310) + _3634))));
                    _4333 = saturate(_3687) * 0.39990234f;
                    _4341 = ((max((_4326 * _4268), 0.0f) * _4333) + (_4300 * 0.60009766f));
                    _4342 = ((max((_4326 * _4269), 0.0f) * _4333) + (_4301 * 0.60009766f));
                    _4343 = ((max((_4326 * _4270), 0.0f) * _4333) + (_4302 * 0.60009766f));
                    if (_3531 == 65) {
                      _4346 = _4341;
                      _4347 = _4342;
                      _4348 = _4343;
                      _4351 = max(1e-06f, _exposure2.x);
                      _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                      _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                      _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                      _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                      _4448 = _3692;
                      _4449 = _3691;
                      _4450 = _4346;
                      _4451 = _4347;
                      _4452 = _4348;
                    } else {
                      _4374 = _4341;
                      _4375 = _4342;
                      _4376 = _4343;
                      _4377 = _4254;
                      _4378 = _4254;
                      _4379 = _4254;
                      if (_3571) {
                        _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                        _4386 = _1023 - (_4382 * _3566);
                        _4387 = _1024 - (_4382 * _3567);
                        _4388 = _1025 - (_4382 * _3568);
                        _4389 = _3672 - _4386;
                        _4390 = _3673 - _4387;
                        _4391 = _3674 - _4388;
                        _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                        _4394 = _4389 * _4393;
                        _4395 = _4390 * _4393;
                        _4396 = _4391 * _4393;
                        _4397 = -0.0f - _4386;
                        _4398 = -0.0f - _4387;
                        _4399 = -0.0f - _4388;
                        _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                        _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                        _4405 = saturate(_3687);  // [sem: _3687_sat]
                        _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                        _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _4379;
                        _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                        _4449 = _4403;
                        _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                        _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                        _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                      } else {
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _4379;
                        _4448 = _3692;
                        _4449 = _3691;
                        _4450 = _4374;
                        _4451 = _4375;
                        _4452 = _4376;
                      }
                    }
                  }
                } else {
                  _4341 = _4300;
                  _4342 = _4301;
                  _4343 = _4302;
                  if (_3531 == 65) {
                    _4346 = _4341;
                    _4347 = _4342;
                    _4348 = _4343;
                    _4351 = max(1e-06f, _exposure2.x);
                    _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                    _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                    _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                    _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                    _4448 = _3692;
                    _4449 = _3691;
                    _4450 = _4346;
                    _4451 = _4347;
                    _4452 = _4348;
                  } else {
                    _4374 = _4341;
                    _4375 = _4342;
                    _4376 = _4343;
                    _4377 = _4254;
                    _4378 = _4254;
                    _4379 = _4254;
                    if (_3571) {
                      _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                      _4386 = _1023 - (_4382 * _3566);
                      _4387 = _1024 - (_4382 * _3567);
                      _4388 = _1025 - (_4382 * _3568);
                      _4389 = _3672 - _4386;
                      _4390 = _3673 - _4387;
                      _4391 = _3674 - _4388;
                      _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                      _4394 = _4389 * _4393;
                      _4395 = _4390 * _4393;
                      _4396 = _4391 * _4393;
                      _4397 = -0.0f - _4386;
                      _4398 = -0.0f - _4387;
                      _4399 = -0.0f - _4388;
                      _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                      _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                      _4405 = saturate(_3687);  // [sem: _3687_sat]
                      _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                      _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _4379;
                      _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                      _4449 = _4403;
                      _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                      _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                      _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                    } else {
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _4379;
                      _4448 = _3692;
                      _4449 = _3691;
                      _4450 = _4374;
                      _4451 = _4375;
                      _4452 = _4376;
                    }
                  }
                }
              }
            } else {
              _4445 = _4028;
              _4446 = _4029;
              _4447 = _4030;
              _4448 = _3692;
              _4449 = _3691;
              _4450 = _4025;
              _4451 = _4026;
              _4452 = _4027;
            }
            _4474 = select(_4034, _4205, _4450) * _3472;
            _4475 = select(_4034, _4206, _4451) * _3473;
            _4476 = select(_4034, _4207, _4452) * _3474;
            _4484 = _4448;
            _4485 = _4449;
            _4486 = select(_4034, 0.0f, _4022);
            _4487 = select(_4034, 0.0f, _4023);
            _4488 = select(_4034, 0.0f, _4024);
            _4489 = select(_4034, (_4474 + _4202), _4474);
            _4490 = select(_4034, (_4475 + _4203), _4475);
            _4491 = select(_4034, (_4476 + _4204), _4476);
            _4492 = (select(_4034, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
            _4493 = (select(_4034, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
            _4494 = (select(_4034, _4210, (-0.0f - min(-0.0f, (-0.0f - _4447)))) * _3474);
          } else {
            if ((_3686 > 0.0f) || (_3687 > 0.0f)) {
              _4202 = 0.0f;
              _4203 = 0.0f;
              _4204 = 0.0f;
              _4205 = 0.0f;
              _4206 = 0.0f;
              _4207 = 0.0f;
              _4208 = 0.0f;
              _4209 = 0.0f;
              _4210 = 0.0f;
              if (!_4032) {
                if (_4033) {
                  _4374 = _4025;
                  _4375 = _4026;
                  _4376 = _4027;
                  _4377 = _4028;
                  _4378 = _4029;
                  _4379 = _4030;
                  if (_3571) {
                    _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                    _4386 = _1023 - (_4382 * _3566);
                    _4387 = _1024 - (_4382 * _3567);
                    _4388 = _1025 - (_4382 * _3568);
                    _4389 = _3672 - _4386;
                    _4390 = _3673 - _4387;
                    _4391 = _3674 - _4388;
                    _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                    _4394 = _4389 * _4393;
                    _4395 = _4390 * _4393;
                    _4396 = _4391 * _4393;
                    _4397 = -0.0f - _4386;
                    _4398 = -0.0f - _4387;
                    _4399 = -0.0f - _4388;
                    _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                    _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                    _4405 = saturate(_3687);  // [sem: _3687_sat]
                    _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                    _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = _4379;
                    _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                    _4449 = _4403;
                    _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                    _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                    _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                  } else {
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = _4379;
                    _4448 = _3692;
                    _4449 = _3691;
                    _4450 = _4374;
                    _4451 = _4375;
                    _4452 = _4376;
                  }
                } else {
                  _4213 = saturate(_3686);  // [sem: _3686_sat]
                  _4214 = 1.0f - _3629;
                  _4215 = 1.0f - _3694;
                  _4216 = _4215 * _4215;
                  _4219 = ((_4216 * _4216) * _4215) + _3694;
                  _4220 = 1.0f - _4213;
                  _4221 = _4220 * _4220;
                  _4226 = 1.0f - _3689;
                  _4227 = _4226 * _4226;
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
                    float _eon_LdotV = dot(float3(_3672, _3673, _3674), float3(_1023, _1024, _1025));
                    _4254 = _4213 * EON_DiffuseScalar(_4213, _3689, _eon_LdotV, _3485);
                  } else {
                    _4254 = (_4213 * 0.31830987f) * ((((_3694 * ((((_4214 * 34.5f) + -59.0f) * _4214) + 24.5f)) * exp2(-0.0f - (max(((_4214 * 73.2f) + -21.2f), 8.9f) * sqrt(_3691)))) + _4219) + ((((1.0f - ((_4221 * _4221) * (_4220 * 0.75f))) * (1.0f - ((_4227 * _4227) * (_4226 * 0.75f)))) - _4219) * saturate((_4214 * 2.2f) + -0.5f)));
                  }
                  // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
                  _4257 = saturate(1.0f - saturate(_3692));  // [sem: expr_sat]
                  _4258 = _4257 * _4257;
                  _4260 = (_4258 * _4258) * _4257;
                  _4263 = _4260 * saturate(_3626 * 50.0f);
                  _4264 = 1.0f - _4260;
                  _4268 = (_4264 * _3625) + _4263;
                  _4269 = (_4264 * _3626) + _4263;
                  _4270 = (_4264 * _3627) + _4263;
                  if (!(_3531 == 29)) {
                    _4272 = saturate(_3687);  // [sem: _3687_sat]
                    _4273 = 1.0f - _3628;
                    _4285 = (((_3691 * _3629) - _3691) * _3691) + 1.0f;
                    _4289 = (_3629 / ((_4285 * _4285) * 3.1415927f)) * (0.5f / ((((_3689 * _4273) + _3628) * _3687) + (_3689 * ((_3687 * _4273) + _3628))));
                    _4300 = (max((_4289 * _4268), 0.0f) * _4272);
                    _4301 = (max((_4289 * _4269), 0.0f) * _4272);
                    _4302 = (max((_4289 * _4270), 0.0f) * _4272);
                  } else {
                    _4300 = 0.0f;
                    _4301 = 0.0f;
                    _4302 = 0.0f;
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
                  if (DIFFRACTION > 0.0f && _3573 > 0.0f) {
                    float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                        _3691, _3689, _rndx_spec_rough,
                        float2(_103, _105), _125,
                        float3(_3683, _3684, _3685),
                        float3(_3566, _3567, _3568),
                        float3(_3475, _3476, _3477));
                    float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3573);
                    _4300 *= _rndx_dMod.x;
                    _4301 *= _rndx_dMod.y;
                    _4302 *= _rndx_dMod.z;
                  }
                  if (SMOOTH_TERMINATOR > 0.0f) {
                    float _rndx_c2 = CallistoSmoothTerminator(_4213, _3694, _3691, SMOOTH_TERMINATOR, 0.5f);
                    _4254 *= _rndx_c2;
                    _4300 *= _rndx_c2;
                    _4301 *= _rndx_c2;
                    _4302 *= _rndx_c2;
                  }
                  if (FOLIAGE_TRANSMISSION > 0.0f && (((uint)(_121 - 12) < 7u))) {
                    // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                    //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                    //              transmission term keeps the base normal that _3686 was derived from.
                    float3 _rndx_ftBaseN = float3(float(select(_977, _208, _3149)), float(select(_977, _209, _3150)), float(select(_977, _210, _3151)));
                    FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                        float3(_1023, _1024, _1025),
                        float3(_3672, _3673, _3674),
                        _rndx_ftBaseN,
                        _3686,
                        float3(_3475, _3476, _3477),
                        float3(_3445, _3446, _3447),
                        float3(_3675, _3676, _3677),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4254 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4254 = max(0.0f, (_3686 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: MaterialDiffraction]
                  if (_3602) {
                    if (_3531 == 65) {
                      _4346 = _4300;
                      _4347 = _4301;
                      _4348 = _4302;
                      _4351 = max(1e-06f, _exposure2.x);
                      _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                      _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                      _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                      _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                      _4448 = _3692;
                      _4449 = _3691;
                      _4450 = _4346;
                      _4451 = _4347;
                      _4452 = _4348;
                    } else {
                      _4310 = 1.0f - _3634;
                      _4322 = (((_3691 * _3635) - _3691) * _3691) + 1.0f;
                      _4326 = (_3635 / ((_4322 * _4322) * 3.1415927f)) * (0.5f / ((((_3689 * _4310) + _3634) * _3687) + (_3689 * ((_3687 * _4310) + _3634))));
                      _4333 = saturate(_3687) * 0.39990234f;
                      _4341 = ((max((_4326 * _4268), 0.0f) * _4333) + (_4300 * 0.60009766f));
                      _4342 = ((max((_4326 * _4269), 0.0f) * _4333) + (_4301 * 0.60009766f));
                      _4343 = ((max((_4326 * _4270), 0.0f) * _4333) + (_4302 * 0.60009766f));
                      if (_3531 == 65) {
                        _4346 = _4341;
                        _4347 = _4342;
                        _4348 = _4343;
                        _4351 = max(1e-06f, _exposure2.x);
                        _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                        _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                        _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                        _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                        _4448 = _3692;
                        _4449 = _3691;
                        _4450 = _4346;
                        _4451 = _4347;
                        _4452 = _4348;
                      } else {
                        _4374 = _4341;
                        _4375 = _4342;
                        _4376 = _4343;
                        _4377 = _4254;
                        _4378 = _4254;
                        _4379 = _4254;
                        if (_3571) {
                          _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                          _4386 = _1023 - (_4382 * _3566);
                          _4387 = _1024 - (_4382 * _3567);
                          _4388 = _1025 - (_4382 * _3568);
                          _4389 = _3672 - _4386;
                          _4390 = _3673 - _4387;
                          _4391 = _3674 - _4388;
                          _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                          _4394 = _4389 * _4393;
                          _4395 = _4390 * _4393;
                          _4396 = _4391 * _4393;
                          _4397 = -0.0f - _4386;
                          _4398 = -0.0f - _4387;
                          _4399 = -0.0f - _4388;
                          _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                          _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                          _4405 = saturate(_3687);  // [sem: _3687_sat]
                          _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                          _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                          _4445 = _4377;
                          _4446 = _4378;
                          _4447 = _4379;
                          _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                          _4449 = _4403;
                          _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                          _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                          _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                        } else {
                          _4445 = _4377;
                          _4446 = _4378;
                          _4447 = _4379;
                          _4448 = _3692;
                          _4449 = _3691;
                          _4450 = _4374;
                          _4451 = _4375;
                          _4452 = _4376;
                        }
                      }
                    }
                  } else {
                    _4341 = _4300;
                    _4342 = _4301;
                    _4343 = _4302;
                    if (_3531 == 65) {
                      _4346 = _4341;
                      _4347 = _4342;
                      _4348 = _4343;
                      _4351 = max(1e-06f, _exposure2.x);
                      _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                      _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                      _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                      _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                      _4448 = _3692;
                      _4449 = _3691;
                      _4450 = _4346;
                      _4451 = _4347;
                      _4452 = _4348;
                    } else {
                      _4374 = _4341;
                      _4375 = _4342;
                      _4376 = _4343;
                      _4377 = _4254;
                      _4378 = _4254;
                      _4379 = _4254;
                      if (_3571) {
                        _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                        _4386 = _1023 - (_4382 * _3566);
                        _4387 = _1024 - (_4382 * _3567);
                        _4388 = _1025 - (_4382 * _3568);
                        _4389 = _3672 - _4386;
                        _4390 = _3673 - _4387;
                        _4391 = _3674 - _4388;
                        _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                        _4394 = _4389 * _4393;
                        _4395 = _4390 * _4393;
                        _4396 = _4391 * _4393;
                        _4397 = -0.0f - _4386;
                        _4398 = -0.0f - _4387;
                        _4399 = -0.0f - _4388;
                        _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                        _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                        _4405 = saturate(_3687);  // [sem: _3687_sat]
                        _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                        _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _4379;
                        _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                        _4449 = _4403;
                        _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                        _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                        _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                      } else {
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _4379;
                        _4448 = _3692;
                        _4449 = _3691;
                        _4450 = _4374;
                        _4451 = _4375;
                        _4452 = _4376;
                      }
                    }
                  }
                }
              } else {
                _4445 = _4028;
                _4446 = _4029;
                _4447 = _4030;
                _4448 = _3692;
                _4449 = _3691;
                _4450 = _4025;
                _4451 = _4026;
                _4452 = _4027;
              }
              _4474 = select(_4034, _4205, _4450) * _3472;
              _4475 = select(_4034, _4206, _4451) * _3473;
              _4476 = select(_4034, _4207, _4452) * _3474;
              _4484 = _4448;
              _4485 = _4449;
              _4486 = select(_4034, 0.0f, _4022);
              _4487 = select(_4034, 0.0f, _4023);
              _4488 = select(_4034, 0.0f, _4024);
              _4489 = select(_4034, (_4474 + _4202), _4474);
              _4490 = select(_4034, (_4475 + _4203), _4475);
              _4491 = select(_4034, (_4476 + _4204), _4476);
              _4492 = (select(_4034, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
              _4493 = (select(_4034, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
              _4494 = (select(_4034, _4210, (-0.0f - min(-0.0f, (-0.0f - _4447)))) * _3474);
            } else {
              _4484 = _3692;
              _4485 = _3691;
              _4486 = _4022;
              _4487 = _4023;
              _4488 = _4024;
              _4489 = _4025;
              _4490 = _4026;
              _4491 = _4027;
              _4492 = _4028;
              _4493 = _4029;
              _4494 = _4030;
            }
          }
        } else {
          _4484 = _3692;
          _4485 = _3691;
          _4486 = _4022;
          _4487 = _4023;
          _4488 = _4024;
          _4489 = _4025;
          _4490 = _4026;
          _4491 = _4027;
          _4492 = _4028;
          _4493 = _4029;
          _4494 = _4030;
        }
      } else {
        _4484 = _3692;
        _4485 = _3691;
        _4486 = _4006;
        _4487 = _4007;
        _4488 = _4008;
        _4489 = _4018;
        _4490 = _4019;
        _4491 = _4020;
        _4492 = _3995;
        _4493 = _3997;
        _4494 = _3999;
      }
    } else {
      _4022 = 0.0f;
      _4023 = 0.0f;
      _4024 = 0.0f;
      _4025 = 0.0f;
      _4026 = 0.0f;
      _4027 = 0.0f;
      _4028 = 0.0f;
      _4029 = 0.0f;
      _4030 = 0.0f;
      if (!_3696) {
        _4032 = (_3531 == 33);
        _4033 = (_3531 == 54);
        _4034 = _4032 || _4033;
        if (_4034) {
          _4049 = (saturate(_3686) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3535) + 1.0f);
          _4055 = max(dot(float3(_3475, _3476, _3477), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4056 = sqrt(_3475);
          _4057 = sqrt(_3476);
          _4058 = sqrt(_3477);
          _4059 = _4056 - _4055;
          _4060 = _4057 - _4055;
          _4061 = _4058 - _4055;
          _4068 = saturate(1.0f - (pow(_3689, 4.0f)));  // [sem: expr_sat]
          _4081 = (((_4060 * _3532) + _4055) + ((_4060 * (_3535 - _3532)) * _4068)) * _3533;
          _4084 = saturate(1.0f - saturate(_3692));  // [sem: expr_sat]
          _4085 = _4084 * _4084;
          _4087 = (_4085 * _4085) * _4084;
          _4090 = _4087 * saturate(_4081 * 50.0f);
          _4091 = 1.0f - _4087;
          _4092 = _4091 * _3533;
          _4096 = (_4092 * (((_4059 * _3532) + _4055) + (_4068 * (_4059 * (_3535 - _3532))))) + _4090;
          _4097 = (_4091 * _4081) + _4090;
          _4098 = (_4092 * (((_4061 * _3532) + _4055) + ((_4061 * (_3535 - _3532)) * _4068))) + _4090;
          _4099 = min(_3691, 0.9999f);
          _4100 = _4099 * _4099;
          _4101 = 1.0f - _4100;
          _4113 = (((exp2(((-0.0f - _4100) / (_4101 * _3629)) * 1.442695f) * 4.0f) / (_4101 * _4101)) + 1.0f) / ((_3629 * 12.566371f) + 3.1415927f);
          _4117 = ((_3689 + _3687) - (_3689 * _3687)) * 4.0f;
          _4121 = (_4096 * _4113) / _4117;
          _4122 = (_4097 * _4113) / _4117;
          _4123 = (_4098 * _4113) / _4117;
          _4124 = 1.0f - _3628;
          _4136 = (((_3691 * _3629) - _3691) * _3691) + 1.0f;
          _4140 = (_3629 / ((_4136 * _4136) * 3.1415927f)) * (0.5f / ((((_3689 * _4124) + _3628) * _3686) + (_3689 * ((_3686 * _4124) + _3628))));
          _4156 = saturate(_3687);  // [sem: _3687_sat]
          _4161 = (_3534 * 1.5f) + 2.5f;
          _4162 = _4161 * _4161;
          _4172 = (max(0.0f, (0.3f - _3686)) * 0.25f) * ((exp2(_4162 * -0.48089835f) * 3.0f) + exp2(_4162 * -1.442695f));
          _4197 = (((1.0f - _3535) * 0.4774648f) * saturate(_3534)) * saturate((pow(_3691, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3686))) * 3.0f));
          _4202 = (_4197 * _4056);
          _4203 = (_4197 * _4057);
          _4204 = (_4197 * _4058);
          _4205 = ((((max((_4140 * _4096), 0.0f) - _4121) * _3532) + _4121) * _4156);
          _4206 = ((((max((_4140 * _4097), 0.0f) - _4122) * _3532) + _4122) * _4156);
          _4207 = ((((max((_4140 * _4098), 0.0f) - _4123) * _3532) + _4123) * _4156);
          _4208 = (((_4056 * _3472) * _4172) + _4049);
          _4209 = (((_4057 * _3473) * _4172) + _4049);
          _4210 = (((_4058 * _3474) * _4172) + _4049);
          if (!_4032) {
            if (_4033) {
              _4374 = _4025;
              _4375 = _4026;
              _4376 = _4027;
              _4377 = _4028;
              _4378 = _4029;
              _4379 = _4030;
              if (_3571) {
                _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                _4386 = _1023 - (_4382 * _3566);
                _4387 = _1024 - (_4382 * _3567);
                _4388 = _1025 - (_4382 * _3568);
                _4389 = _3672 - _4386;
                _4390 = _3673 - _4387;
                _4391 = _3674 - _4388;
                _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                _4394 = _4389 * _4393;
                _4395 = _4390 * _4393;
                _4396 = _4391 * _4393;
                _4397 = -0.0f - _4386;
                _4398 = -0.0f - _4387;
                _4399 = -0.0f - _4388;
                _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                _4405 = saturate(_3687);  // [sem: _3687_sat]
                _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                _4445 = _4377;
                _4446 = _4378;
                _4447 = _4379;
                _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                _4449 = _4403;
                _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
              } else {
                _4445 = _4377;
                _4446 = _4378;
                _4447 = _4379;
                _4448 = _3692;
                _4449 = _3691;
                _4450 = _4374;
                _4451 = _4375;
                _4452 = _4376;
              }
            } else {
              _4213 = saturate(_3686);  // [sem: _3686_sat]
              _4214 = 1.0f - _3629;
              _4215 = 1.0f - _3694;
              _4216 = _4215 * _4215;
              _4219 = ((_4216 * _4216) * _4215) + _3694;
              _4220 = 1.0f - _4213;
              _4221 = _4220 * _4220;
              _4226 = 1.0f - _3689;
              _4227 = _4226 * _4226;
              _4254 = (_4213 * 0.31830987f) * ((((_3694 * ((((_4214 * 34.5f) + -59.0f) * _4214) + 24.5f)) * exp2(-0.0f - (max(((_4214 * 73.2f) + -21.2f), 8.9f) * sqrt(_3691)))) + _4219) + ((((1.0f - ((_4221 * _4221) * (_4220 * 0.75f))) * (1.0f - ((_4227 * _4227) * (_4226 * 0.75f)))) - _4219) * saturate((_4214 * 2.2f) + -0.5f)));
              _4257 = saturate(1.0f - saturate(_3692));  // [sem: expr_sat]
              _4258 = _4257 * _4257;
              _4260 = (_4258 * _4258) * _4257;
              _4263 = _4260 * saturate(_3626 * 50.0f);
              _4264 = 1.0f - _4260;
              _4268 = (_4264 * _3625) + _4263;
              _4269 = (_4264 * _3626) + _4263;
              _4270 = (_4264 * _3627) + _4263;
              if (!(_3531 == 29)) {
                _4272 = saturate(_3687);  // [sem: _3687_sat]
                _4273 = 1.0f - _3628;
                _4285 = (((_3691 * _3629) - _3691) * _3691) + 1.0f;
                _4289 = (_3629 / ((_4285 * _4285) * 3.1415927f)) * (0.5f / ((((_3689 * _4273) + _3628) * _3687) + (_3689 * ((_3687 * _4273) + _3628))));
                _4300 = (max((_4289 * _4268), 0.0f) * _4272);
                _4301 = (max((_4289 * _4269), 0.0f) * _4272);
                _4302 = (max((_4289 * _4270), 0.0f) * _4272);
              } else {
                _4300 = 0.0f;
                _4301 = 0.0f;
                _4302 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4213, _3694, _3691, SMOOTH_TERMINATOR, 0.5f);
                _4254 *= _rndx_c2;
                _4300 *= _rndx_c2;
                _4301 *= _rndx_c2;
                _4302 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              if (_3602) {
                if (_3531 == 65) {
                  _4346 = _4300;
                  _4347 = _4301;
                  _4348 = _4302;
                  _4351 = max(1e-06f, _exposure2.x);
                  _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                  _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                  _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                  _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                  _4448 = _3692;
                  _4449 = _3691;
                  _4450 = _4346;
                  _4451 = _4347;
                  _4452 = _4348;
                } else {
                  _4310 = 1.0f - _3634;
                  _4322 = (((_3691 * _3635) - _3691) * _3691) + 1.0f;
                  _4326 = (_3635 / ((_4322 * _4322) * 3.1415927f)) * (0.5f / ((((_3689 * _4310) + _3634) * _3687) + (_3689 * ((_3687 * _4310) + _3634))));
                  _4333 = saturate(_3687) * 0.39990234f;
                  _4341 = ((max((_4326 * _4268), 0.0f) * _4333) + (_4300 * 0.60009766f));
                  _4342 = ((max((_4326 * _4269), 0.0f) * _4333) + (_4301 * 0.60009766f));
                  _4343 = ((max((_4326 * _4270), 0.0f) * _4333) + (_4302 * 0.60009766f));
                  if (_3531 == 65) {
                    _4346 = _4341;
                    _4347 = _4342;
                    _4348 = _4343;
                    _4351 = max(1e-06f, _exposure2.x);
                    _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                    _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                    _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                    _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                    _4448 = _3692;
                    _4449 = _3691;
                    _4450 = _4346;
                    _4451 = _4347;
                    _4452 = _4348;
                  } else {
                    _4374 = _4341;
                    _4375 = _4342;
                    _4376 = _4343;
                    _4377 = _4254;
                    _4378 = _4254;
                    _4379 = _4254;
                    if (_3571) {
                      _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                      _4386 = _1023 - (_4382 * _3566);
                      _4387 = _1024 - (_4382 * _3567);
                      _4388 = _1025 - (_4382 * _3568);
                      _4389 = _3672 - _4386;
                      _4390 = _3673 - _4387;
                      _4391 = _3674 - _4388;
                      _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                      _4394 = _4389 * _4393;
                      _4395 = _4390 * _4393;
                      _4396 = _4391 * _4393;
                      _4397 = -0.0f - _4386;
                      _4398 = -0.0f - _4387;
                      _4399 = -0.0f - _4388;
                      _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                      _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                      _4405 = saturate(_3687);  // [sem: _3687_sat]
                      _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                      _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _4379;
                      _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                      _4449 = _4403;
                      _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                      _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                      _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                    } else {
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _4379;
                      _4448 = _3692;
                      _4449 = _3691;
                      _4450 = _4374;
                      _4451 = _4375;
                      _4452 = _4376;
                    }
                  }
                }
              } else {
                _4341 = _4300;
                _4342 = _4301;
                _4343 = _4302;
                if (_3531 == 65) {
                  _4346 = _4341;
                  _4347 = _4342;
                  _4348 = _4343;
                  _4351 = max(1e-06f, _exposure2.x);
                  _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                  _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                  _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                  _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                  _4448 = _3692;
                  _4449 = _3691;
                  _4450 = _4346;
                  _4451 = _4347;
                  _4452 = _4348;
                } else {
                  _4374 = _4341;
                  _4375 = _4342;
                  _4376 = _4343;
                  _4377 = _4254;
                  _4378 = _4254;
                  _4379 = _4254;
                  if (_3571) {
                    _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                    _4386 = _1023 - (_4382 * _3566);
                    _4387 = _1024 - (_4382 * _3567);
                    _4388 = _1025 - (_4382 * _3568);
                    _4389 = _3672 - _4386;
                    _4390 = _3673 - _4387;
                    _4391 = _3674 - _4388;
                    _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                    _4394 = _4389 * _4393;
                    _4395 = _4390 * _4393;
                    _4396 = _4391 * _4393;
                    _4397 = -0.0f - _4386;
                    _4398 = -0.0f - _4387;
                    _4399 = -0.0f - _4388;
                    _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                    _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                    _4405 = saturate(_3687);  // [sem: _3687_sat]
                    _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                    _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = _4379;
                    _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                    _4449 = _4403;
                    _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                    _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                    _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                  } else {
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = _4379;
                    _4448 = _3692;
                    _4449 = _3691;
                    _4450 = _4374;
                    _4451 = _4375;
                    _4452 = _4376;
                  }
                }
              }
            }
          } else {
            _4445 = _4028;
            _4446 = _4029;
            _4447 = _4030;
            _4448 = _3692;
            _4449 = _3691;
            _4450 = _4025;
            _4451 = _4026;
            _4452 = _4027;
          }
          _4474 = select(_4034, _4205, _4450) * _3472;
          _4475 = select(_4034, _4206, _4451) * _3473;
          _4476 = select(_4034, _4207, _4452) * _3474;
          _4484 = _4448;
          _4485 = _4449;
          _4486 = select(_4034, 0.0f, _4022);
          _4487 = select(_4034, 0.0f, _4023);
          _4488 = select(_4034, 0.0f, _4024);
          _4489 = select(_4034, (_4474 + _4202), _4474);
          _4490 = select(_4034, (_4475 + _4203), _4475);
          _4491 = select(_4034, (_4476 + _4204), _4476);
          _4492 = (select(_4034, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
          _4493 = (select(_4034, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
          _4494 = (select(_4034, _4210, (-0.0f - min(-0.0f, (-0.0f - _4447)))) * _3474);
        } else {
          if ((_3686 > 0.0f) || (_3687 > 0.0f)) {
            _4202 = 0.0f;
            _4203 = 0.0f;
            _4204 = 0.0f;
            _4205 = 0.0f;
            _4206 = 0.0f;
            _4207 = 0.0f;
            _4208 = 0.0f;
            _4209 = 0.0f;
            _4210 = 0.0f;
            if (!_4032) {
              if (_4033) {
                _4374 = _4025;
                _4375 = _4026;
                _4376 = _4027;
                _4377 = _4028;
                _4378 = _4029;
                _4379 = _4030;
                if (_3571) {
                  _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                  _4386 = _1023 - (_4382 * _3566);
                  _4387 = _1024 - (_4382 * _3567);
                  _4388 = _1025 - (_4382 * _3568);
                  _4389 = _3672 - _4386;
                  _4390 = _3673 - _4387;
                  _4391 = _3674 - _4388;
                  _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                  _4394 = _4389 * _4393;
                  _4395 = _4390 * _4393;
                  _4396 = _4391 * _4393;
                  _4397 = -0.0f - _4386;
                  _4398 = -0.0f - _4387;
                  _4399 = -0.0f - _4388;
                  _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                  _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                  _4405 = saturate(_3687);  // [sem: _3687_sat]
                  _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                  _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = _4379;
                  _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                  _4449 = _4403;
                  _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                  _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                  _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                } else {
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = _4379;
                  _4448 = _3692;
                  _4449 = _3691;
                  _4450 = _4374;
                  _4451 = _4375;
                  _4452 = _4376;
                }
              } else {
                _4213 = saturate(_3686);  // [sem: _3686_sat]
                _4214 = 1.0f - _3629;
                _4215 = 1.0f - _3694;
                _4216 = _4215 * _4215;
                _4219 = ((_4216 * _4216) * _4215) + _3694;
                _4220 = 1.0f - _4213;
                _4221 = _4220 * _4220;
                _4226 = 1.0f - _3689;
                _4227 = _4226 * _4226;
                _4254 = (_4213 * 0.31830987f) * ((((_3694 * ((((_4214 * 34.5f) + -59.0f) * _4214) + 24.5f)) * exp2(-0.0f - (max(((_4214 * 73.2f) + -21.2f), 8.9f) * sqrt(_3691)))) + _4219) + ((((1.0f - ((_4221 * _4221) * (_4220 * 0.75f))) * (1.0f - ((_4227 * _4227) * (_4226 * 0.75f)))) - _4219) * saturate((_4214 * 2.2f) + -0.5f)));
                _4257 = saturate(1.0f - saturate(_3692));  // [sem: expr_sat]
                _4258 = _4257 * _4257;
                _4260 = (_4258 * _4258) * _4257;
                _4263 = _4260 * saturate(_3626 * 50.0f);
                _4264 = 1.0f - _4260;
                _4268 = (_4264 * _3625) + _4263;
                _4269 = (_4264 * _3626) + _4263;
                _4270 = (_4264 * _3627) + _4263;
                if (!(_3531 == 29)) {
                  _4272 = saturate(_3687);  // [sem: _3687_sat]
                  _4273 = 1.0f - _3628;
                  _4285 = (((_3691 * _3629) - _3691) * _3691) + 1.0f;
                  _4289 = (_3629 / ((_4285 * _4285) * 3.1415927f)) * (0.5f / ((((_3689 * _4273) + _3628) * _3687) + (_3689 * ((_3687 * _4273) + _3628))));
                  _4300 = (max((_4289 * _4268), 0.0f) * _4272);
                  _4301 = (max((_4289 * _4269), 0.0f) * _4272);
                  _4302 = (max((_4289 * _4270), 0.0f) * _4272);
                } else {
                  _4300 = 0.0f;
                  _4301 = 0.0f;
                  _4302 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4213, _3694, _3691, SMOOTH_TERMINATOR, 0.5f);
                  _4254 *= _rndx_c2;
                  _4300 *= _rndx_c2;
                  _4301 *= _rndx_c2;
                  _4302 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3602) {
                  if (_3531 == 65) {
                    _4346 = _4300;
                    _4347 = _4301;
                    _4348 = _4302;
                    _4351 = max(1e-06f, _exposure2.x);
                    _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                    _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                    _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                    _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                    _4448 = _3692;
                    _4449 = _3691;
                    _4450 = _4346;
                    _4451 = _4347;
                    _4452 = _4348;
                  } else {
                    _4310 = 1.0f - _3634;
                    _4322 = (((_3691 * _3635) - _3691) * _3691) + 1.0f;
                    _4326 = (_3635 / ((_4322 * _4322) * 3.1415927f)) * (0.5f / ((((_3689 * _4310) + _3634) * _3687) + (_3689 * ((_3687 * _4310) + _3634))));
                    _4333 = saturate(_3687) * 0.39990234f;
                    _4341 = ((max((_4326 * _4268), 0.0f) * _4333) + (_4300 * 0.60009766f));
                    _4342 = ((max((_4326 * _4269), 0.0f) * _4333) + (_4301 * 0.60009766f));
                    _4343 = ((max((_4326 * _4270), 0.0f) * _4333) + (_4302 * 0.60009766f));
                    if (_3531 == 65) {
                      _4346 = _4341;
                      _4347 = _4342;
                      _4348 = _4343;
                      _4351 = max(1e-06f, _exposure2.x);
                      _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                      _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                      _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                      _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                      _4448 = _3692;
                      _4449 = _3691;
                      _4450 = _4346;
                      _4451 = _4347;
                      _4452 = _4348;
                    } else {
                      _4374 = _4341;
                      _4375 = _4342;
                      _4376 = _4343;
                      _4377 = _4254;
                      _4378 = _4254;
                      _4379 = _4254;
                      if (_3571) {
                        _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                        _4386 = _1023 - (_4382 * _3566);
                        _4387 = _1024 - (_4382 * _3567);
                        _4388 = _1025 - (_4382 * _3568);
                        _4389 = _3672 - _4386;
                        _4390 = _3673 - _4387;
                        _4391 = _3674 - _4388;
                        _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                        _4394 = _4389 * _4393;
                        _4395 = _4390 * _4393;
                        _4396 = _4391 * _4393;
                        _4397 = -0.0f - _4386;
                        _4398 = -0.0f - _4387;
                        _4399 = -0.0f - _4388;
                        _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                        _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                        _4405 = saturate(_3687);  // [sem: _3687_sat]
                        _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                        _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _4379;
                        _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                        _4449 = _4403;
                        _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                        _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                        _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                      } else {
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _4379;
                        _4448 = _3692;
                        _4449 = _3691;
                        _4450 = _4374;
                        _4451 = _4375;
                        _4452 = _4376;
                      }
                    }
                  }
                } else {
                  _4341 = _4300;
                  _4342 = _4301;
                  _4343 = _4302;
                  if (_3531 == 65) {
                    _4346 = _4341;
                    _4347 = _4342;
                    _4348 = _4343;
                    _4351 = max(1e-06f, _exposure2.x);
                    _4360 = ((_4213 * 50.265484f) * (pow(_3689, 16.0f))) / (((_4351 * _4351) * 1e+06f) + 1.0f);
                    _4445 = ((((_4360 * _3475) - _4254) * _3530) + _4254);
                    _4446 = ((((_4360 * _3476) - _4254) * _3530) + _4254);
                    _4447 = ((((_4360 * _3477) - _4254) * _3530) + _4254);
                    _4448 = _3692;
                    _4449 = _3691;
                    _4450 = _4346;
                    _4451 = _4347;
                    _4452 = _4348;
                  } else {
                    _4374 = _4341;
                    _4375 = _4342;
                    _4376 = _4343;
                    _4377 = _4254;
                    _4378 = _4254;
                    _4379 = _4254;
                    if (_3571) {
                      _4382 = dot(float3(_1023, _1024, _1025), float3(_3566, _3567, _3568)) * 2.0f;
                      _4386 = _1023 - (_4382 * _3566);
                      _4387 = _1024 - (_4382 * _3567);
                      _4388 = _1025 - (_4382 * _3568);
                      _4389 = _3672 - _4386;
                      _4390 = _3673 - _4387;
                      _4391 = _3674 - _4388;
                      _4393 = rsqrt(dot(float3(_4389, _4390, _4391), float3(_4389, _4390, _4391)));  // [sem: invLength]
                      _4394 = _4389 * _4393;
                      _4395 = _4390 * _4393;
                      _4396 = _4391 * _4393;
                      _4397 = -0.0f - _4386;
                      _4398 = -0.0f - _4387;
                      _4399 = -0.0f - _4388;
                      _4401 = saturate(dot(float3(_3566, _3567, _3568), float3(_4397, _4398, _4399)));  // [sem: expr_sat]
                      _4403 = saturate(dot(float3(_3566, _3567, _3568), float3(_4394, _4395, _4396)));  // [sem: expr_sat]
                      _4405 = saturate(_3687);  // [sem: _3687_sat]
                      _4416 = 1.0f - ((_4403 * _4403) * 0.9f);
                      _4419 = (0.03183099f / (_4416 * _4416)) * (0.5f / ((((_4401 * 0.9f) + 0.1f) * _3687) + (_4401 * ((_3687 * 0.9f) + 0.1f))));
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _4379;
                      _4448 = dot(float3(_4397, _4398, _4399), float3(_4394, _4395, _4396));
                      _4449 = _4403;
                      _4450 = (((float(half(max((_4419 * _3475), 0.0f) * _4405)) - _4374) * 0.875f) + _4374);
                      _4451 = (((float(half(max((_4419 * _3476), 0.0f) * _4405)) - _4375) * 0.875f) + _4375);
                      _4452 = (((float(half(max((_4419 * _3477), 0.0f) * _4405)) - _4376) * 0.875f) + _4376);
                    } else {
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _4379;
                      _4448 = _3692;
                      _4449 = _3691;
                      _4450 = _4374;
                      _4451 = _4375;
                      _4452 = _4376;
                    }
                  }
                }
              }
            } else {
              _4445 = _4028;
              _4446 = _4029;
              _4447 = _4030;
              _4448 = _3692;
              _4449 = _3691;
              _4450 = _4025;
              _4451 = _4026;
              _4452 = _4027;
            }
            _4474 = select(_4034, _4205, _4450) * _3472;
            _4475 = select(_4034, _4206, _4451) * _3473;
            _4476 = select(_4034, _4207, _4452) * _3474;
            _4484 = _4448;
            _4485 = _4449;
            _4486 = select(_4034, 0.0f, _4022);
            _4487 = select(_4034, 0.0f, _4023);
            _4488 = select(_4034, 0.0f, _4024);
            _4489 = select(_4034, (_4474 + _4202), _4474);
            _4490 = select(_4034, (_4475 + _4203), _4475);
            _4491 = select(_4034, (_4476 + _4204), _4476);
            _4492 = (select(_4034, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
            _4493 = (select(_4034, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
            _4494 = (select(_4034, _4210, (-0.0f - min(-0.0f, (-0.0f - _4447)))) * _3474);
          } else {
            _4484 = _3692;
            _4485 = _3691;
            _4486 = _4022;
            _4487 = _4023;
            _4488 = _4024;
            _4489 = _4025;
            _4490 = _4026;
            _4491 = _4027;
            _4492 = _4028;
            _4493 = _4029;
            _4494 = _4030;
          }
        }
      } else {
        _4484 = _3692;
        _4485 = _3691;
        _4486 = _4022;
        _4487 = _4023;
        _4488 = _4024;
        _4489 = _4025;
        _4490 = _4026;
        _4491 = _4027;
        _4492 = _4028;
        _4493 = _4029;
        _4494 = _4030;
      }
    }
    if (_3655) {
      _4498 = max(0.0f, (0.3f - _3686)) * 0.23190688f;
      _4506 = ((_4498 * _3472) + _4492);
      _4507 = ((_4498 * _3473) + _4493);
      _4508 = ((_4498 * _3474) + _4494);
    } else {
      _4506 = _4492;
      _4507 = _4493;
      _4508 = _4494;
    }
    if (_3538) {
      _4512 = max(0.0f, (0.3f - _3686)) * 0.23190688f;
      _4520 = ((_4512 * _3472) + _4506);
      _4521 = ((_4512 * _3473) + _4507);
      _4522 = ((_4512 * _3474) + _4508);
    } else {
      _4520 = _4506;
      _4521 = _4507;
      _4522 = _4508;
    }
    _4524 = 1.0f - (_4484 * 0.85f);
    if (_3602) {
      _4528 = max(4.0f, _3660);
      _4529 = _4528 * _4528;
      _4531 = exp2(_4529 * -225.4211f);
      _4536 = exp2(_4529 * -29.807749f);
      _4544 = exp2(_4529 * -7.7149463f);
      _4550 = exp2(_4529 * -2.5444357f);
      _4552 = _4550 * 0.007f;
      _4557 = exp2(_4529 * -0.72497237f);
      _4572 = saturate(dot(float3(_3672, _3673, _3674), float3((-0.0f - _2598), (-0.0f - _2599), (-0.0f - _2600))) + 0.3f) * 0.31830987f;
      _4860 = ((_4572 * ((((((_4536 * 0.1f) + (_4531 * 0.233f)) + (_4544 * 0.118f)) + (_4550 * 0.113f)) + (_4557 * 0.358f)) + (exp2(_4529 * -0.19469568f) * 0.078f))) + _4520);
      _4861 = ((_4572 * (((((_4536 * 0.336f) + (_4531 * 0.455f)) + (_4544 * 0.198f)) + _4552) + (_4557 * 0.004f))) + _4521);
      _4862 = ((_4572 * (((_4536 * 0.344f) + (_4531 * 0.649f)) + _4552)) + _4522);
      _4863 = _4860 * _3675;
      _4864 = _4861 * _3676;
      _4865 = _4862 * _3677;
      _4867 = (_4489 * _3675) * _3472;
      _4869 = (_4490 * _3676) * _3473;
      _4871 = (_4491 * _3677) * _3474;
      bool __branch_chain_4859;
      if (_3531 == 97) {
        _4887 = _4867;
        _4888 = _4869;
        _4889 = _4871;
        _4890 = _4863;
        _4891 = _4864;
        _4892 = _4865;
        _4893 = _4486;
        _4894 = _4487;
        _4895 = _4488;
        _4896 = _3472;
        _4897 = _3473;
        _4898 = _3474;
        __branch_chain_4859 = true;
      } else {
        _4874 = _4867;
        _4875 = _4869;
        _4876 = _4871;
        _4877 = _4863;
        _4878 = _4864;
        _4879 = _4865;
        _4880 = _4486;
        _4881 = _4487;
        _4882 = _4488;
        _4883 = _3472;
        _4884 = _3473;
        _4885 = _3474;
        if (_3637) {
          _4887 = _4874;
          _4888 = _4875;
          _4889 = _4876;
          _4890 = _4877;
          _4891 = _4878;
          _4892 = _4879;
          _4893 = _4880;
          _4894 = _4881;
          _4895 = _4882;
          _4896 = _4883;
          _4897 = _4884;
          _4898 = _4885;
          __branch_chain_4859 = true;
        } else {
          _5028 = _4877;
          _5029 = _4878;
          _5030 = _4879;
          _5031 = _4880;
          _5032 = _4881;
          _5033 = _4882;
          _5034 = _4874;
          _5035 = _4875;
          _5036 = _4876;
          __branch_chain_4859 = false;
        }
      }
      if (__branch_chain_4859) {
        if ((_125 < 1000.0f) && (_3106 == 0.0h)) {
          if (!(abs(_2599) > 0.99f)) {
            _4906 = -0.0f - _2600;
            _4908 = rsqrt(dot(float3(_4906, 0.0f, _2598), float3(_4906, 0.0f, _2598)));  // [sem: invLength]
            _4912 = (_4908 * _4906);
            _4913 = (_4908 * _2598);
          } else {
            _4912 = 1.0f;
            _4913 = 0.0f;
          }
          _4915 = -0.0f - (_2599 * _4913);
          _4918 = (_4913 * _2598) - (_4912 * _2600);
          _4919 = _4912 * _2599;
          _4921 = rsqrt(dot(float3(_4915, _4918, _4919), float3(_4915, _4918, _4919)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _4929 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4912, 0.0f, _4913), float3(_3257, _3258, _3260)), dot(float3((_4921 * _4915), (_4918 * _4921), (_4921 * _4919)), float3(_3257, _3258, _3260))), 0.0f);
          _4933 = _4929.x + -0.5f;
          _4934 = _4929.y + -0.5f;
          _4935 = _4929.z + -0.5f;
          _4937 = rsqrt(dot(float3(_4933, _4934, _4935), float3(_4933, _4934, _4935)));  // [sem: invLength]
          _4941 = (_4933 * _4937) + _3566;
          _4942 = (_4934 * _4937) + _3567;
          _4943 = (_4935 * _4937) + _3568;
          _4945 = rsqrt(dot(float3(_4941, _4942, _4943), float3(_4941, _4942, _4943)));  // [sem: invLength]
          _4946 = _4941 * _4945;
          _4947 = _4942 * _4945;
          _4948 = _4943 * _4945;
          _4960 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _4961 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
          _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
          _4965 = saturate(_4961 * _4961);  // [sem: expr_sat]
          _4979 = dot(float3((-0.0f - _4946), (-0.0f - _4947), (-0.0f - _4948)), float3(_3672, _3673, _3674));
          _4981 = saturate(dot(float3(_4946, _4947, _4948), float3(_1023, _1024, _1025)));  // [sem: expr_sat]
          _4983 = saturate(1.0f - _4484);  // [sem: expr_sat]
          _4984 = _4983 * _4983;
          _4986 = (_4984 * _4984) * _4983;
          _5002 = 1.0f - ((_4485 * _4485) * 0.9999f);
          _5009 = (max((((3.1830987e-05f / (_5002 * _5002)) * (0.5f / ((((_4981 * 0.9999f) + 0.0001f) * _4979) + (_4981 * ((_4979 * 0.9999f) + 0.0001f))))) * (lerp(_4986, 1.0f, 0.08f))), 0.0f) * saturate(_4979)) + (exp2(log2(saturate(dot(float3(_1023, _1024, _1025), float3(_4946, _4947, _4948)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5014 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_4965 * _4965) * (3.0f - (_4965 * 2.0f)))) * (1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))));
          _5028 = _4890;
          _5029 = _4891;
          _5030 = _4892;
          _5031 = _4893;
          _5032 = _4894;
          _5033 = _4895;
          _5034 = ((((_5014 * _3675) * _4896) * _5009) + _4887);
          _5035 = ((((_5014 * _3676) * _4897) * _5009) + _4888);
          _5036 = ((((_5014 * _3677) * _4898) * _5009) + _4889);
        } else {
          _5028 = _4890;
          _5029 = _4891;
          _5030 = _4892;
          _5031 = _4893;
          _5032 = _4894;
          _5033 = _4895;
          _5034 = _4887;
          _5035 = _4888;
          _5036 = _4889;
        }
      }
    } else {
      if (_3697) {
        _4582 = dot(float3(_3475, _3476, _3477), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _4585 = _4582 + (_3471 - (_4582 * _3471));
        _4592 = (pow(_3472, 1.2f));
        _4593 = (pow(_3473, 1.2f));
        _4594 = (pow(_3474, 1.2f));
        _4600 = saturate(abs(dot(float3(_3672, _3673, _3674), float3(_940, _941, _942))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4609 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4600, _3485, saturate(sqrt(sqrt(_3475)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4612 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4600, _3485, saturate(sqrt(sqrt(_3476)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4615 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4600, _3485, saturate(sqrt(sqrt(_3477)))), 0.0f);
        _4624 = min(0.99f, _4609.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4625 = min(0.99f, _4612.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4626 = min(0.99f, _4615.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4627 = min(0.99f, _4609.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4628 = min(0.99f, _4612.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4629 = min(0.99f, _4615.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4630 = _4624 * _4624;
        _4631 = _4625 * _4625;
        _4632 = _4626 * _4626;
        _4633 = _4627 * _4627;
        _4634 = _4628 * _4628;
        _4635 = _4629 * _4629;
        _4636 = _4633 * _4627;
        _4637 = _4634 * _4628;
        _4638 = _4635 * _4629;
        _4639 = 1.0f - _4630;
        _4640 = 1.0f - _4631;
        _4641 = 1.0f - _4632;
        _4651 = _4639 * _4639;
        _4652 = _4640 * _4640;
        _4653 = _4641 * _4641;
        _4654 = _4651 * _4639;
        _4655 = _4652 * _4640;
        _4656 = _4653 * _4641;
        _4664 = min(max(_3485, 0.18f), 0.6f);
        _4665 = _4664 * _4664;
        _4666 = _4665 * 0.25f;
        _4667 = _4665 * 4.0f;
        _4669 = (_4625 + _4624) + _4626;
        _4670 = _4624 / _4669;
        _4671 = _4625 / _4669;
        _4672 = _4626 / _4669;
        _4673 = dot(float3(_4665, _4666, _4667), float3(_4670, _4671, _4672));
        _4674 = _4673 * _4673;
        _4678 = (asin(min(max(dot(float3(_940, _941, _942), float3(_1023, _1024, _1025)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_940, _941, _942), float3(_3672, _3673, _3674)), -1.0f), 1.0f))) * 0.5f;
        _4679 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4670, _4671, _4672));
        _4689 = _4679 * _4679;
        _4712 = (_4628 + _4627) + _4629;
        _4716 = dot(float3(_4665, _4666, _4667), float3((_4627 / _4712), (_4628 / _4712), (_4629 / _4712)));
        _4720 = sqrt((_4716 * _4716) + (_4674 * 2.0f));
        _4738 = (_4716 * 3.0f) + (_4673 * 2.0f);
        _4745 = (((_4636 + _4627) * ((_4630 * 0.7f) + 1.0f)) * _4720) / ((_4738 * _4636) + _4627);
        _4746 = (((_4637 + _4628) * ((_4631 * 0.7f) + 1.0f)) * _4720) / ((_4738 * _4637) + _4628);
        _4747 = (((_4638 + _4629) * ((_4632 * 0.7f) + 1.0f)) * _4720) / ((_4738 * _4638) + _4629);
        _4751 = _4678 - (((_4689 * (((_4630 * 4.0f) * _4633) + (_4651 * 2.0f))) * (1.0f - ((_4633 * 2.0f) / _4651))) / _4654);
        _4758 = _4678 - (((_4689 * (((_4631 * 4.0f) * _4634) + (_4652 * 2.0f))) * (1.0f - ((_4634 * 2.0f) / _4652))) / _4655);
        _4765 = _4678 - (((_4689 * (((_4632 * 4.0f) * _4635) + (_4653 * 2.0f))) * (1.0f - ((_4635 * 2.0f) / _4653))) / _4656);
        _4773 = (1.0f - _938) * 2.1f;
        _4794 = (_938 * 0.31830987f) * saturate(_3686);
        _4841 = _4592;
        _4842 = _4593;
        _4843 = _4594;
        _4844 = (((_4585 * _3675) * _4592) * ((((((_4636 * _4630) / _4654) + ((_4627 * _4630) / _4639)) * _4773) * exp2((((_4751 * _4751) * -0.5f) / ((_4745 * _4745) + _4674)) * 1.442695f)) + _4486));
        _4845 = (((_4585 * _3676) * _4593) * ((((((_4637 * _4631) / _4655) + ((_4628 * _4631) / _4640)) * _4773) * exp2((((_4758 * _4758) * -0.5f) / ((_4746 * _4746) + _4674)) * 1.442695f)) + _4487));
        _4846 = (((_4585 * _3677) * _4594) * ((((((_4638 * _4632) / _4656) + ((_4629 * _4632) / _4641)) * _4773) * exp2((((_4765 * _4765) * -0.5f) / ((_4747 * _4747) + _4674)) * 1.442695f)) + _4488));
        _4847 = (_4794 * _4592);
        _4848 = (_4794 * _4593);
        _4849 = (_4794 * _4594);
        _4874 = ((_4489 * _3675) * _4841);
        _4875 = ((_4490 * _3676) * _4842);
        _4876 = ((_4491 * _3677) * _4843);
        _4877 = (_4847 * _3675);
        _4878 = (_4848 * _3676);
        _4879 = (_4849 * _3677);
        _4880 = _4844;
        _4881 = _4845;
        _4882 = _4846;
        _4883 = _4841;
        _4884 = _4842;
        _4885 = _4843;
        if (_3637) {
          _4887 = _4874;
          _4888 = _4875;
          _4889 = _4876;
          _4890 = _4877;
          _4891 = _4878;
          _4892 = _4879;
          _4893 = _4880;
          _4894 = _4881;
          _4895 = _4882;
          _4896 = _4883;
          _4897 = _4884;
          _4898 = _4885;
          if ((_125 < 1000.0f) && (_3106 == 0.0h)) {
            if (!(abs(_2599) > 0.99f)) {
              _4906 = -0.0f - _2600;
              _4908 = rsqrt(dot(float3(_4906, 0.0f, _2598), float3(_4906, 0.0f, _2598)));  // [sem: invLength]
              _4912 = (_4908 * _4906);
              _4913 = (_4908 * _2598);
            } else {
              _4912 = 1.0f;
              _4913 = 0.0f;
            }
            _4915 = -0.0f - (_2599 * _4913);
            _4918 = (_4913 * _2598) - (_4912 * _2600);
            _4919 = _4912 * _2599;
            _4921 = rsqrt(dot(float3(_4915, _4918, _4919), float3(_4915, _4918, _4919)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _4929 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4912, 0.0f, _4913), float3(_3257, _3258, _3260)), dot(float3((_4921 * _4915), (_4918 * _4921), (_4921 * _4919)), float3(_3257, _3258, _3260))), 0.0f);
            _4933 = _4929.x + -0.5f;
            _4934 = _4929.y + -0.5f;
            _4935 = _4929.z + -0.5f;
            _4937 = rsqrt(dot(float3(_4933, _4934, _4935), float3(_4933, _4934, _4935)));  // [sem: invLength]
            _4941 = (_4933 * _4937) + _3566;
            _4942 = (_4934 * _4937) + _3567;
            _4943 = (_4935 * _4937) + _3568;
            _4945 = rsqrt(dot(float3(_4941, _4942, _4943), float3(_4941, _4942, _4943)));  // [sem: invLength]
            _4946 = _4941 * _4945;
            _4947 = _4942 * _4945;
            _4948 = _4943 * _4945;
            _4960 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _4961 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
            _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
            _4965 = saturate(_4961 * _4961);  // [sem: expr_sat]
            _4979 = dot(float3((-0.0f - _4946), (-0.0f - _4947), (-0.0f - _4948)), float3(_3672, _3673, _3674));
            _4981 = saturate(dot(float3(_4946, _4947, _4948), float3(_1023, _1024, _1025)));  // [sem: expr_sat]
            _4983 = saturate(1.0f - _4484);  // [sem: expr_sat]
            _4984 = _4983 * _4983;
            _4986 = (_4984 * _4984) * _4983;
            _5002 = 1.0f - ((_4485 * _4485) * 0.9999f);
            _5009 = (max((((3.1830987e-05f / (_5002 * _5002)) * (0.5f / ((((_4981 * 0.9999f) + 0.0001f) * _4979) + (_4981 * ((_4979 * 0.9999f) + 0.0001f))))) * (lerp(_4986, 1.0f, 0.08f))), 0.0f) * saturate(_4979)) + (exp2(log2(saturate(dot(float3(_1023, _1024, _1025), float3(_4946, _4947, _4948)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5014 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_4965 * _4965) * (3.0f - (_4965 * 2.0f)))) * (1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))));
            _5028 = _4890;
            _5029 = _4891;
            _5030 = _4892;
            _5031 = _4893;
            _5032 = _4894;
            _5033 = _4895;
            _5034 = ((((_5014 * _3675) * _4896) * _5009) + _4887);
            _5035 = ((((_5014 * _3676) * _4897) * _5009) + _4888);
            _5036 = ((((_5014 * _3677) * _4898) * _5009) + _4889);
          } else {
            _5028 = _4890;
            _5029 = _4891;
            _5030 = _4892;
            _5031 = _4893;
            _5032 = _4894;
            _5033 = _4895;
            _5034 = _4887;
            _5035 = _4888;
            _5036 = _4889;
          }
        } else {
          _5028 = _4877;
          _5029 = _4878;
          _5030 = _4879;
          _5031 = _4880;
          _5032 = _4881;
          _5033 = _4882;
          _5034 = _4874;
          _5035 = _4875;
          _5036 = _4876;
        }
      } else {
        if (_3654) {
          if (_3531 == 97) {
            _4887 = ((_4489 * _3675) * _3472);
            _4888 = ((_4490 * _3676) * _3473);
            _4889 = ((_4491 * _3677) * _3474);
            _4890 = (_4520 * _3675);
            _4891 = (_4521 * _3676);
            _4892 = (_4522 * _3677);
            _4893 = _4486;
            _4894 = _4487;
            _4895 = _4488;
            _4896 = _3472;
            _4897 = _3473;
            _4898 = _3474;
            if ((_125 < 1000.0f) && (_3106 == 0.0h)) {
              if (!(abs(_2599) > 0.99f)) {
                _4906 = -0.0f - _2600;
                _4908 = rsqrt(dot(float3(_4906, 0.0f, _2598), float3(_4906, 0.0f, _2598)));  // [sem: invLength]
                _4912 = (_4908 * _4906);
                _4913 = (_4908 * _2598);
              } else {
                _4912 = 1.0f;
                _4913 = 0.0f;
              }
              _4915 = -0.0f - (_2599 * _4913);
              _4918 = (_4913 * _2598) - (_4912 * _2600);
              _4919 = _4912 * _2599;
              _4921 = rsqrt(dot(float3(_4915, _4918, _4919), float3(_4915, _4918, _4919)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4929 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4912, 0.0f, _4913), float3(_3257, _3258, _3260)), dot(float3((_4921 * _4915), (_4918 * _4921), (_4921 * _4919)), float3(_3257, _3258, _3260))), 0.0f);
              _4933 = _4929.x + -0.5f;
              _4934 = _4929.y + -0.5f;
              _4935 = _4929.z + -0.5f;
              _4937 = rsqrt(dot(float3(_4933, _4934, _4935), float3(_4933, _4934, _4935)));  // [sem: invLength]
              _4941 = (_4933 * _4937) + _3566;
              _4942 = (_4934 * _4937) + _3567;
              _4943 = (_4935 * _4937) + _3568;
              _4945 = rsqrt(dot(float3(_4941, _4942, _4943), float3(_4941, _4942, _4943)));  // [sem: invLength]
              _4946 = _4941 * _4945;
              _4947 = _4942 * _4945;
              _4948 = _4943 * _4945;
              _4960 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4961 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
              _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
              _4965 = saturate(_4961 * _4961);  // [sem: expr_sat]
              _4979 = dot(float3((-0.0f - _4946), (-0.0f - _4947), (-0.0f - _4948)), float3(_3672, _3673, _3674));
              _4981 = saturate(dot(float3(_4946, _4947, _4948), float3(_1023, _1024, _1025)));  // [sem: expr_sat]
              _4983 = saturate(1.0f - _4484);  // [sem: expr_sat]
              _4984 = _4983 * _4983;
              _4986 = (_4984 * _4984) * _4983;
              _5002 = 1.0f - ((_4485 * _4485) * 0.9999f);
              _5009 = (max((((3.1830987e-05f / (_5002 * _5002)) * (0.5f / ((((_4981 * 0.9999f) + 0.0001f) * _4979) + (_4981 * ((_4979 * 0.9999f) + 0.0001f))))) * (lerp(_4986, 1.0f, 0.08f))), 0.0f) * saturate(_4979)) + (exp2(log2(saturate(dot(float3(_1023, _1024, _1025), float3(_4946, _4947, _4948)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5014 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_4965 * _4965) * (3.0f - (_4965 * 2.0f)))) * (1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))));
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = _4895;
              _5034 = ((((_5014 * _3675) * _4896) * _5009) + _4887);
              _5035 = ((((_5014 * _3676) * _4897) * _5009) + _4888);
              _5036 = ((((_5014 * _3677) * _4898) * _5009) + _4889);
            } else {
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = _4895;
              _5034 = _4887;
              _5035 = _4888;
              _5036 = _4889;
            }
          } else {
            if ((uint)((int)(_3531) + (int)(-105)) < (uint)2) {
              _4841 = _3472;
              _4842 = _3473;
              _4843 = _3474;
              _4844 = _4486;
              _4845 = _4487;
              _4846 = _4488;
              _4847 = _4520;
              _4848 = _4521;
              _4849 = _4522;
              _4874 = ((_4489 * _3675) * _4841);
              _4875 = ((_4490 * _3676) * _4842);
              _4876 = ((_4491 * _3677) * _4843);
              _4877 = (_4847 * _3675);
              _4878 = (_4848 * _3676);
              _4879 = (_4849 * _3677);
              _4880 = _4844;
              _4881 = _4845;
              _4882 = _4846;
              _4883 = _4841;
              _4884 = _4842;
              _4885 = _4843;
              if (_3637) {
                _4887 = _4874;
                _4888 = _4875;
                _4889 = _4876;
                _4890 = _4877;
                _4891 = _4878;
                _4892 = _4879;
                _4893 = _4880;
                _4894 = _4881;
                _4895 = _4882;
                _4896 = _4883;
                _4897 = _4884;
                _4898 = _4885;
                if ((_125 < 1000.0f) && (_3106 == 0.0h)) {
                  if (!(abs(_2599) > 0.99f)) {
                    _4906 = -0.0f - _2600;
                    _4908 = rsqrt(dot(float3(_4906, 0.0f, _2598), float3(_4906, 0.0f, _2598)));  // [sem: invLength]
                    _4912 = (_4908 * _4906);
                    _4913 = (_4908 * _2598);
                  } else {
                    _4912 = 1.0f;
                    _4913 = 0.0f;
                  }
                  _4915 = -0.0f - (_2599 * _4913);
                  _4918 = (_4913 * _2598) - (_4912 * _2600);
                  _4919 = _4912 * _2599;
                  _4921 = rsqrt(dot(float3(_4915, _4918, _4919), float3(_4915, _4918, _4919)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4929 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4912, 0.0f, _4913), float3(_3257, _3258, _3260)), dot(float3((_4921 * _4915), (_4918 * _4921), (_4921 * _4919)), float3(_3257, _3258, _3260))), 0.0f);
                  _4933 = _4929.x + -0.5f;
                  _4934 = _4929.y + -0.5f;
                  _4935 = _4929.z + -0.5f;
                  _4937 = rsqrt(dot(float3(_4933, _4934, _4935), float3(_4933, _4934, _4935)));  // [sem: invLength]
                  _4941 = (_4933 * _4937) + _3566;
                  _4942 = (_4934 * _4937) + _3567;
                  _4943 = (_4935 * _4937) + _3568;
                  _4945 = rsqrt(dot(float3(_4941, _4942, _4943), float3(_4941, _4942, _4943)));  // [sem: invLength]
                  _4946 = _4941 * _4945;
                  _4947 = _4942 * _4945;
                  _4948 = _4943 * _4945;
                  _4960 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4961 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
                  _4965 = saturate(_4961 * _4961);  // [sem: expr_sat]
                  _4979 = dot(float3((-0.0f - _4946), (-0.0f - _4947), (-0.0f - _4948)), float3(_3672, _3673, _3674));
                  _4981 = saturate(dot(float3(_4946, _4947, _4948), float3(_1023, _1024, _1025)));  // [sem: expr_sat]
                  _4983 = saturate(1.0f - _4484);  // [sem: expr_sat]
                  _4984 = _4983 * _4983;
                  _4986 = (_4984 * _4984) * _4983;
                  _5002 = 1.0f - ((_4485 * _4485) * 0.9999f);
                  _5009 = (max((((3.1830987e-05f / (_5002 * _5002)) * (0.5f / ((((_4981 * 0.9999f) + 0.0001f) * _4979) + (_4981 * ((_4979 * 0.9999f) + 0.0001f))))) * (lerp(_4986, 1.0f, 0.08f))), 0.0f) * saturate(_4979)) + (exp2(log2(saturate(dot(float3(_1023, _1024, _1025), float3(_4946, _4947, _4948)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5014 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_4965 * _4965) * (3.0f - (_4965 * 2.0f)))) * (1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))));
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = _4895;
                  _5034 = ((((_5014 * _3675) * _4896) * _5009) + _4887);
                  _5035 = ((((_5014 * _3676) * _4897) * _5009) + _4888);
                  _5036 = ((((_5014 * _3677) * _4898) * _5009) + _4889);
                } else {
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = _4895;
                  _5034 = _4887;
                  _5035 = _4888;
                  _5036 = _4889;
                }
              } else {
                _5028 = _4877;
                _5029 = _4878;
                _5030 = _4879;
                _5031 = _4880;
                _5032 = _4881;
                _5033 = _4882;
                _5034 = _4874;
                _5035 = _4875;
                _5036 = _4876;
              }
            } else {
              if (!(_3660 >= 999.9f)) {
                _4825 = ((max(0.002f, _3660) * 0.4f) / ((_3530 * 100.0f) + 0.1f));
              } else {
                _4825 = 1000.0f;
              }
              _4826 = _4825 * _4825;
              _4836 = (((_3530 * 0.25f) * (0.022082746f / (_4524 * _4524))) * max(0.0f, (0.3f - _3686))) * ((exp2(_4826 * -0.48089835f) * 3.0f) + exp2(_4826 * -1.442695f));
              _4860 = (_4836 + _4520);
              _4861 = (_4836 + _4521);
              _4862 = (_4836 + _4522);
              _4863 = _4860 * _3675;
              _4864 = _4861 * _3676;
              _4865 = _4862 * _3677;
              _4867 = (_4489 * _3675) * _3472;
              _4869 = (_4490 * _3676) * _3473;
              _4871 = (_4491 * _3677) * _3474;
              bool __branch_chain_4859;
              if (_3531 == 97) {
                _4887 = _4867;
                _4888 = _4869;
                _4889 = _4871;
                _4890 = _4863;
                _4891 = _4864;
                _4892 = _4865;
                _4893 = _4486;
                _4894 = _4487;
                _4895 = _4488;
                _4896 = _3472;
                _4897 = _3473;
                _4898 = _3474;
                __branch_chain_4859 = true;
              } else {
                _4874 = _4867;
                _4875 = _4869;
                _4876 = _4871;
                _4877 = _4863;
                _4878 = _4864;
                _4879 = _4865;
                _4880 = _4486;
                _4881 = _4487;
                _4882 = _4488;
                _4883 = _3472;
                _4884 = _3473;
                _4885 = _3474;
                if (_3637) {
                  _4887 = _4874;
                  _4888 = _4875;
                  _4889 = _4876;
                  _4890 = _4877;
                  _4891 = _4878;
                  _4892 = _4879;
                  _4893 = _4880;
                  _4894 = _4881;
                  _4895 = _4882;
                  _4896 = _4883;
                  _4897 = _4884;
                  _4898 = _4885;
                  __branch_chain_4859 = true;
                } else {
                  _5028 = _4877;
                  _5029 = _4878;
                  _5030 = _4879;
                  _5031 = _4880;
                  _5032 = _4881;
                  _5033 = _4882;
                  _5034 = _4874;
                  _5035 = _4875;
                  _5036 = _4876;
                  __branch_chain_4859 = false;
                }
              }
              if (__branch_chain_4859) {
                if ((_125 < 1000.0f) && (_3106 == 0.0h)) {
                  if (!(abs(_2599) > 0.99f)) {
                    _4906 = -0.0f - _2600;
                    _4908 = rsqrt(dot(float3(_4906, 0.0f, _2598), float3(_4906, 0.0f, _2598)));  // [sem: invLength]
                    _4912 = (_4908 * _4906);
                    _4913 = (_4908 * _2598);
                  } else {
                    _4912 = 1.0f;
                    _4913 = 0.0f;
                  }
                  _4915 = -0.0f - (_2599 * _4913);
                  _4918 = (_4913 * _2598) - (_4912 * _2600);
                  _4919 = _4912 * _2599;
                  _4921 = rsqrt(dot(float3(_4915, _4918, _4919), float3(_4915, _4918, _4919)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4929 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4912, 0.0f, _4913), float3(_3257, _3258, _3260)), dot(float3((_4921 * _4915), (_4918 * _4921), (_4921 * _4919)), float3(_3257, _3258, _3260))), 0.0f);
                  _4933 = _4929.x + -0.5f;
                  _4934 = _4929.y + -0.5f;
                  _4935 = _4929.z + -0.5f;
                  _4937 = rsqrt(dot(float3(_4933, _4934, _4935), float3(_4933, _4934, _4935)));  // [sem: invLength]
                  _4941 = (_4933 * _4937) + _3566;
                  _4942 = (_4934 * _4937) + _3567;
                  _4943 = (_4935 * _4937) + _3568;
                  _4945 = rsqrt(dot(float3(_4941, _4942, _4943), float3(_4941, _4942, _4943)));  // [sem: invLength]
                  _4946 = _4941 * _4945;
                  _4947 = _4942 * _4945;
                  _4948 = _4943 * _4945;
                  _4960 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4961 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
                  _4965 = saturate(_4961 * _4961);  // [sem: expr_sat]
                  _4979 = dot(float3((-0.0f - _4946), (-0.0f - _4947), (-0.0f - _4948)), float3(_3672, _3673, _3674));
                  _4981 = saturate(dot(float3(_4946, _4947, _4948), float3(_1023, _1024, _1025)));  // [sem: expr_sat]
                  _4983 = saturate(1.0f - _4484);  // [sem: expr_sat]
                  _4984 = _4983 * _4983;
                  _4986 = (_4984 * _4984) * _4983;
                  _5002 = 1.0f - ((_4485 * _4485) * 0.9999f);
                  _5009 = (max((((3.1830987e-05f / (_5002 * _5002)) * (0.5f / ((((_4981 * 0.9999f) + 0.0001f) * _4979) + (_4981 * ((_4979 * 0.9999f) + 0.0001f))))) * (lerp(_4986, 1.0f, 0.08f))), 0.0f) * saturate(_4979)) + (exp2(log2(saturate(dot(float3(_1023, _1024, _1025), float3(_4946, _4947, _4948)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5014 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_4965 * _4965) * (3.0f - (_4965 * 2.0f)))) * (1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))));
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = _4895;
                  _5034 = ((((_5014 * _3675) * _4896) * _5009) + _4887);
                  _5035 = ((((_5014 * _3676) * _4897) * _5009) + _4888);
                  _5036 = ((((_5014 * _3677) * _4898) * _5009) + _4889);
                } else {
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = _4895;
                  _5034 = _4887;
                  _5035 = _4888;
                  _5036 = _4889;
                }
              }
            }
          }
        } else {
          _4860 = _4520;
          _4861 = _4521;
          _4862 = _4522;
          _4863 = _4860 * _3675;
          _4864 = _4861 * _3676;
          _4865 = _4862 * _3677;
          _4867 = (_4489 * _3675) * _3472;
          _4869 = (_4490 * _3676) * _3473;
          _4871 = (_4491 * _3677) * _3474;
          bool __branch_chain_4859;
          if (_3531 == 97) {
            _4887 = _4867;
            _4888 = _4869;
            _4889 = _4871;
            _4890 = _4863;
            _4891 = _4864;
            _4892 = _4865;
            _4893 = _4486;
            _4894 = _4487;
            _4895 = _4488;
            _4896 = _3472;
            _4897 = _3473;
            _4898 = _3474;
            __branch_chain_4859 = true;
          } else {
            _4874 = _4867;
            _4875 = _4869;
            _4876 = _4871;
            _4877 = _4863;
            _4878 = _4864;
            _4879 = _4865;
            _4880 = _4486;
            _4881 = _4487;
            _4882 = _4488;
            _4883 = _3472;
            _4884 = _3473;
            _4885 = _3474;
            if (_3637) {
              _4887 = _4874;
              _4888 = _4875;
              _4889 = _4876;
              _4890 = _4877;
              _4891 = _4878;
              _4892 = _4879;
              _4893 = _4880;
              _4894 = _4881;
              _4895 = _4882;
              _4896 = _4883;
              _4897 = _4884;
              _4898 = _4885;
              __branch_chain_4859 = true;
            } else {
              _5028 = _4877;
              _5029 = _4878;
              _5030 = _4879;
              _5031 = _4880;
              _5032 = _4881;
              _5033 = _4882;
              _5034 = _4874;
              _5035 = _4875;
              _5036 = _4876;
              __branch_chain_4859 = false;
            }
          }
          if (__branch_chain_4859) {
            if ((_125 < 1000.0f) && (_3106 == 0.0h)) {
              if (!(abs(_2599) > 0.99f)) {
                _4906 = -0.0f - _2600;
                _4908 = rsqrt(dot(float3(_4906, 0.0f, _2598), float3(_4906, 0.0f, _2598)));  // [sem: invLength]
                _4912 = (_4908 * _4906);
                _4913 = (_4908 * _2598);
              } else {
                _4912 = 1.0f;
                _4913 = 0.0f;
              }
              _4915 = -0.0f - (_2599 * _4913);
              _4918 = (_4913 * _2598) - (_4912 * _2600);
              _4919 = _4912 * _2599;
              _4921 = rsqrt(dot(float3(_4915, _4918, _4919), float3(_4915, _4918, _4919)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4929 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4912, 0.0f, _4913), float3(_3257, _3258, _3260)), dot(float3((_4921 * _4915), (_4918 * _4921), (_4921 * _4919)), float3(_3257, _3258, _3260))), 0.0f);
              _4933 = _4929.x + -0.5f;
              _4934 = _4929.y + -0.5f;
              _4935 = _4929.z + -0.5f;
              _4937 = rsqrt(dot(float3(_4933, _4934, _4935), float3(_4933, _4934, _4935)));  // [sem: invLength]
              _4941 = (_4933 * _4937) + _3566;
              _4942 = (_4934 * _4937) + _3567;
              _4943 = (_4935 * _4937) + _3568;
              _4945 = rsqrt(dot(float3(_4941, _4942, _4943), float3(_4941, _4942, _4943)));  // [sem: invLength]
              _4946 = _4941 * _4945;
              _4947 = _4942 * _4945;
              _4948 = _4943 * _4945;
              _4960 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4961 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
              _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
              _4965 = saturate(_4961 * _4961);  // [sem: expr_sat]
              _4979 = dot(float3((-0.0f - _4946), (-0.0f - _4947), (-0.0f - _4948)), float3(_3672, _3673, _3674));
              _4981 = saturate(dot(float3(_4946, _4947, _4948), float3(_1023, _1024, _1025)));  // [sem: expr_sat]
              _4983 = saturate(1.0f - _4484);  // [sem: expr_sat]
              _4984 = _4983 * _4983;
              _4986 = (_4984 * _4984) * _4983;
              _5002 = 1.0f - ((_4485 * _4485) * 0.9999f);
              _5009 = (max((((3.1830987e-05f / (_5002 * _5002)) * (0.5f / ((((_4981 * 0.9999f) + 0.0001f) * _4979) + (_4981 * ((_4979 * 0.9999f) + 0.0001f))))) * (lerp(_4986, 1.0f, 0.08f))), 0.0f) * saturate(_4979)) + (exp2(log2(saturate(dot(float3(_1023, _1024, _1025), float3(_4946, _4947, _4948)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5014 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_4965 * _4965) * (3.0f - (_4965 * 2.0f)))) * (1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))));
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = _4895;
              _5034 = ((((_5014 * _3675) * _4896) * _5009) + _4887);
              _5035 = ((((_5014 * _3676) * _4897) * _5009) + _4888);
              _5036 = ((((_5014 * _3677) * _4898) * _5009) + _4889);
            } else {
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = _4895;
              _5034 = _4887;
              _5035 = _4888;
              _5036 = _4889;
            }
          }
        }
      }
    }
    _5043 = _5028 + _3107;
    _5044 = _5029 + _3108;
    _5045 = _5030 + _3109;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5043 += _rndx_foliageTransR;
    _5044 += _rndx_foliageTransG;
    _5045 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5048 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5048)) + (uint)((uint)(_103)))) | (int)((int)((uint)((uint)(_5048)) + (uint)((uint)(_105))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_103) >> 5), ((int)(_105) >> 5))] = float4((half)(half(_5043)), (half)(half(_5044)), (half)(half(_5045)), 1.0f);
    }
    _5063 = ((uint)(_3531 & 24) > (uint)23);
    if (_3605) {
      _5080 = saturate(exp2((_3600 * _3600) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5080 = select((_cavityParams.z > 0.0f), select(_190, 0.0f, _1017), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _5102 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _5102 = 0.0f;  // [sem: expr_sat]
    }
    _5115 = exp2(((-0.0f - ((_underwaterLightExtinction * _5102) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5128 = select(_3602, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5080) * select((_189 && _5063), (1.0f - _1017), 1.0f)));
    _5132 = min(60000.0f, ((((_2817 * _2556) * _2822) - min(0.0f, (-0.0f - (_5034 * _5115)))) * _5128));
    _5133 = min(60000.0f, ((((_2818 * _2557) * _2822) - min(0.0f, (-0.0f - (_5035 * _5115)))) * _5128));
    _5134 = min(60000.0f, ((((_2819 * _2558) * _2822) - min(0.0f, (-0.0f - (_5036 * _5115)))) * _5128));
    _5137 = 1.0f - _renderParams.x;
    _5151 = select(((_3601 == 54) || ((_3531 & -5) == 33)), 0.0f, _3106);
    _5152 = float(half((_renderParams.x * _3475) + _5137));
    _5153 = float(half((_renderParams.x * _3476) + _5137));
    _5154 = float(half((_renderParams.x * _3477) + _5137));
    if (_3574) {
      _5161 = saturate(((_5152 + _5153) + _5154) * 1.2f);  // [sem: expr_sat]
    } else {
      _5161 = 1.0f;  // [sem: expr_sat]
    }
    _5162 = float(_5151);
    _5168 = (0.7f / min(max(max(max(_5152, _5153), _5154), 0.01f), 0.7f)) * _5161;
    _5175 = ((_5168 * _5152) + -0.04f) * _5162;
    _5176 = ((_5168 * _5153) + -0.04f) * _5162;
    _5177 = ((_5168 * _5154) + -0.04f) * _5162;
    _5178 = _5175 + 0.04f;
    _5179 = _5176 + 0.04f;
    _5180 = _5177 + 0.04f;
    if (_3631 || (_3696 || (_3695 || ((_3531 == 33) || (_3531 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5192 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1031), (1.0f - max(0.02f, float(_281)))), 0.0f);
      _5196 = _5192.x;
      _5197 = _5192.y;
    } else {
      _5196 = _2815;
      _5197 = _2816;
    }
    _5201 = (_5196 * _5178) + _5197;
    _5202 = (_5196 * _5179) + _5197;
    _5203 = (_5196 * _5180) + _5197;
    _5205 = (1.0f - _5196) - _5197;
    _5212 = ((0.96f - _5175) * 0.04761905f) + _5178;
    _5213 = ((0.96f - _5176) * 0.04761905f) + _5179;
    _5214 = ((0.96f - _5177) * 0.04761905f) + _5180;
    _5231 = saturate(1.0f - _3101);  // [sem: expr_sat]
    _5232 = (((_5201 * _5212) / (1.0f - (_5205 * _5212))) * _5205) * _5231;
    _5233 = (((_5202 * _5213) / (1.0f - (_5205 * _5213))) * _5205) * _5231;
    _5234 = (((_5203 * _5214) / (1.0f - (_5205 * _5214))) * _5205) * _5231;
    _5245 = float(1.0h - _5151);
    _5255 = half(((_5152 * _5245) * saturate((1.0f - _5201) - _5232)) + _5232);
    _5256 = half(((_5153 * _5245) * saturate((1.0f - _5202) - _5233)) + _5233);
    _5257 = half(((_5154 * _5245) * saturate((1.0f - _5203) - _5234)) + _5234);
    if (_3531 == 65) {
      _5267 = max(1e-06f, _exposure2.x);
      _5275 = (exp2(log2(saturate(dot(float3(_3514, _3515, _3516), float3(_1023, _1024, _1025)))) * 16.0f) * 50.265484f) / (((_5267 * _5267) * 1e+06f) + 1.0f);
      _5292 = (((((float(_5255) * _5043) * _5275) - _5043) * _981) + _5043);
      _5293 = (((((float(_5256) * _5044) * _5275) - _5044) * _981) + _5044);
      _5294 = (((((float(_5257) * _5045) * _5275) - _5045) * _981) + _5045);
    } else {
      _5292 = _5043;
      _5293 = _5044;
      _5294 = _5045;
    }
    _5299 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x) * 0.31830987f;
    if (_3602 && (_renderParams2.x == 0.0f)) {
      _5321 = true;
      _5322 = (half)(exp2((half)((half)(log2(_5255)) * 0.5h)));
      _5323 = (half)(exp2((half)((half)(log2(_5256)) * 0.5h)));
      _5324 = (half)(exp2((half)((half)(log2(_5257)) * 0.5h)));
    } else {
      _5321 = false;
      _5322 = _5255;
      _5323 = _5256;
      _5324 = _5257;
    }
    _5325 = float(_5322);
    _5326 = float(_5323);
    _5327 = float(_5324);
    _5331 = (min(65535.0f, _5031) + _3110) + (_5325 * ((_5299 * _3463) + _5292));
    _5332 = (min(65535.0f, _5032) + _3111) + (_5326 * ((_5299 * _3464) + _5293));
    _5333 = (min(65535.0f, _5033) + _3112) + (_5327 * ((_5299 * _3465) + _5294));
    _5362 = exp2((saturate(_451) * 20.0f) + -8.0f) + -0.00390625f;
    _5363 = _5362 * select((_448 < 0.04045f), (_448 * 0.07739938f), exp2(log2((_448 + 0.055f) * 0.94786733f) * 2.4f));
    _5364 = _5362 * select((_449 < 0.04045f), (_449 * 0.07739938f), exp2(log2((_449 + 0.055f) * 0.94786733f) * 2.4f));
    _5365 = _5362 * select((_450 < 0.04045f), (_450 * 0.07739938f), exp2(log2((_450 + 0.055f) * 0.94786733f) * 2.4f));
    _5378 = ((_5363 * 0.61312f) + (_5364 * 0.33951f)) + (_5365 * 0.04737f);
    _5379 = ((_5363 * 0.0702f) + (_5364 * 0.91636f)) + (_5365 * 0.01345f);
    _5380 = ((_5363 * 0.02062f) + (_5364 * 0.10958f)) + (_5365 * 0.8698f);
    if (_376) {
      _5386 = (_5378 + _5331);
      _5387 = (_5379 + _5332);
      _5388 = (_5380 + _5333);
    } else {
      _5386 = _5331;
      _5387 = _5332;
      _5388 = _5333;
    }
    _5398 = (_5386 * select(_5321, _5325, 1.0f)) + (_5132 * _5162);
    _5399 = (_5387 * select(_5321, _5326, 1.0f)) + (_5133 * _5162);
    _5400 = (_5388 * select(_5321, _5327, 1.0f)) + (_5134 * _5162);
    if (!_146) {
      _5402 = QuadReadLaneAt(_5398, 0);
      _5403 = QuadReadLaneAt(_5399, 0);
      _5404 = QuadReadLaneAt(_5400, 0);
      _5405 = QuadReadLaneAt(_5398, 1);
      _5406 = QuadReadLaneAt(_5399, 1);
      _5407 = QuadReadLaneAt(_5400, 1);
      _5411 = QuadReadLaneAt(_5398, 2);
      _5412 = QuadReadLaneAt(_5399, 2);
      _5413 = QuadReadLaneAt(_5400, 2);
      _5417 = QuadReadLaneAt(_5398, 3);
      _5418 = QuadReadLaneAt(_5399, 3);
      _5419 = QuadReadLaneAt(_5400, 3);
      _5427 = ((((_5405 + _5402) + _5411) + _5417) * 0.25f);
      _5428 = ((((_5406 + _5403) + _5412) + _5418) * 0.25f);
      _5429 = ((((_5407 + _5404) + _5413) + _5419) * 0.25f);
    } else {
      _5427 = _5398;
      _5428 = _5399;
      _5429 = _5400;
    }
    _5432 = ((((int)(_103) | (int)(_105)) & 1) == 0);
    [branch]
    if (_5432) {
      _5434 = dot(float3(_5427, _5428, _5429), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_103) >> 1), ((int)(_105) >> 1))] = float4(min(60000.0f, _5427), min(60000.0f, _5428), min(60000.0f, _5429), min(60000.0f, select((_1622 != 0), (-0.0f - _5434), _5434)));
    }
    if (!_146) {
      _5447 = QuadReadLaneAt(_5132, 0);
      _5448 = QuadReadLaneAt(_5133, 0);
      _5449 = QuadReadLaneAt(_5134, 0);
      _5450 = QuadReadLaneAt(_5132, 1);
      _5451 = QuadReadLaneAt(_5133, 1);
      _5452 = QuadReadLaneAt(_5134, 1);
      _5456 = QuadReadLaneAt(_5132, 2);
      _5457 = QuadReadLaneAt(_5133, 2);
      _5458 = QuadReadLaneAt(_5134, 2);
      _5462 = QuadReadLaneAt(_5132, 3);
      _5463 = QuadReadLaneAt(_5133, 3);
      _5464 = QuadReadLaneAt(_5134, 3);
      _5472 = ((((_5450 + _5447) + _5456) + _5462) * 0.25f);
      _5473 = ((((_5451 + _5448) + _5457) + _5463) * 0.25f);
      _5474 = ((((_5452 + _5449) + _5458) + _5464) * 0.25f);
    } else {
      _5472 = _5132;
      _5473 = _5133;
      _5474 = _5134;
    }
    _5497 = (min(_exposure0.y, 20.0f) * 0.04f) * select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
    _5498 = _5497 * 0.25f;
    _5505 = max(min(60000.0f, (_5498 * (pow(_5472, 1.25f)))), 1e-05f);
    _5506 = max(min(60000.0f, (_5498 * (pow(_5473, 1.25f)))), 1e-05f);
    _5507 = max(min(60000.0f, (_5498 * (pow(_5474, 1.25f)))), 1e-05f);
    _5513 = (max(max(_5505, _5506), _5507) + min(min(_5505, _5506), _5507)) * 0.5f;
    _5517 = min(_5513, 100.0f);
    _5521 = (float)((int)(_103));
    _5522 = (float)((int)(_105));
    _5531 = (float)((uint)((uint)(_glareSourceSpecularSize.x)));
    _5532 = (float)((uint)((uint)(_glareSourceSpecularSize.y)));
    _5533 = _5531 * _bufferSizeAndInvSize.z;
    _5535 = _5532 * _bufferSizeAndInvSize.w;
    _5539 = (int)(floor(_5533 * (_5521 + 1.0f)));
    _5540 = (int)(floor(_5535 * (_5522 + 1.0f)));
    if (_5432) {
      [branch]
      if ((_5540 != ((int)(floor(_5535 * (_5522 + -1.0f))))) && (_5539 != ((int)(floor(_5533 * (_5521 + -1.0f)))))) {
        _5560 = ((((float)((int)(_5539))) + 0.5f) / _5531) + _1109;
        _5561 = ((((float)((int)(_5540))) + 0.5f) / _5532) - _1110;
        _5573 = select((((_5560 < 0.0f) || (_5560 > 1.0f)) || ((_5561 < 0.0f) || (_5561 > 1.0f))), 1.0f, saturate(max(_glareSourceSpecularHistoryWeight, max(_1821, saturate(1.0f - (saturate(_1656) * 2.0f))))));
        _5575 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_5539, _5540, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _5585 = max(min(60000.0f, (_5575.x * _5497)), 1e-05f);
        _5586 = max(min(60000.0f, (_5575.y * _5497)), 1e-05f);
        _5587 = max(min(60000.0f, (_5575.z * _5497)), 1e-05f);
        _5593 = (max(max(_5585, _5586), _5587) + min(min(_5585, _5586), _5587)) * 0.5f;
        _5597 = min(_5593, 100.0f);
        _5604 = min(60000.0f, ((_5597 * (_5585 / _5593)) + (_5517 * (_5505 / _5513))));
        _5605 = min(60000.0f, ((_5597 * (_5586 / _5593)) + (_5517 * (_5506 / _5513))));
        _5606 = min(60000.0f, ((_5597 * (_5587 / _5593)) + (_5517 * (_5507 / _5513))));
        [branch]
        if (_5573 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _5611 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5560, _5561), 0.0f);
          _5618 = min(0.0f, (-0.0f - _5611.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5619 = min(0.0f, (-0.0f - _5611.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5620 = min(0.0f, (-0.0f - _5611.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5631 = (((_5618 + _5604) * _5573) - _5618);
          _5632 = (((_5619 + _5605) * _5573) - _5619);
          _5633 = (((_5620 + _5606) * _5573) - _5620);
        } else {
          _5631 = _5604;
          _5632 = _5605;
          _5633 = _5606;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_5539, _5540)] = float3(_5631, _5632, _5633);
      }
    }
    if (_5063) {
      _5645 = ((_5151 == 0.0h) && (((_5322 < 0.010002136h) && (_5323 < 0.010002136h)) && (_5324 < 0.010002136h)));
    } else {
      _5645 = false;
    }
    if ((_5063 || ((_3531 == 96) || _3602)) || ((_125 <= 10.0f) && _3631)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_103, _105)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5132)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5133)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5134)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2568)))))));
      _5675 = _5386;
      _5676 = _5387;
      _5677 = _5388;
    } else {
      _5675 = (_5386 + _5132);
      _5676 = (_5387 + _5133);
      _5677 = (_5388 + _5134);
    }
    if (_376 && ((uint)((int)(_3531) + (int)(-52)) > (uint)15)) {
      _5682 = dot(float3(_5378, _5379, _5380), float3(0.212671f, 0.71516f, 0.072169f));
      _5686 = max((max(_5682, 1.0f) / max(_5682, 0.1f)), 0.0f);
      _5697 = ((_5675 - _5378) + (_5686 * _5378));
      _5698 = ((_5676 - _5379) + (_5686 * _5379));
      _5699 = ((_5677 - _5380) + (_5686 * _5380));
    } else {
      _5697 = _5675;
      _5698 = _5676;
      _5699 = _5677;
    }
    _5700 = min(60000.0f, _5697);
    _5701 = min(60000.0f, _5698);
    _5702 = min(60000.0f, _5699);
    if (!_130) {
      [branch]
      if (_5645) {
        _5707 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].x;
        _5708 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].y;
        _5709 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].z;
        _5714 = (_5707 + _5700);
        _5715 = (_5708 + _5701);
        _5716 = (_5709 + _5702);
      } else {
        _5714 = _5700;
        _5715 = _5701;
        _5716 = _5702;
      }
      if (!(_renderParams.y == 0.0f)) {
        _5725 = dot(float3(_5714, _5715, _5716), float3(0.212671f, 0.71516f, 0.072169f));
        _5726 = min((max(0.01f, _exposure3.w) * 4096.0f), _5725);
        _5730 = max(1e-09f, _5725);
        _5735 = ((_5726 * _5714) / _5730);
        _5736 = ((_5726 * _5715) / _5730);
        _5737 = ((_5726 * _5716) / _5730);
      } else {
        _5735 = _5714;
        _5736 = _5715;
        _5737 = _5716;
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
        float _rndx_ao = lerp(1.0f, float(_957.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5735 *= _rndx_ao;
        _5736 *= _rndx_ao;
        _5737 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_103, _105)] = float4(_5735, _5736, _5737, 1.0f);
    }
  }
}
