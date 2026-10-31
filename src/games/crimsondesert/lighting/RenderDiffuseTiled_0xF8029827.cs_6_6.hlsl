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
  int _73;
  int _74;
  int4 _82;
  int _92;
  int _96;
  uint _102;
  uint _104;
  float _105;
  float _106;
  float _107;
  float _108;
  float _112;
  float _113;
  float _115;
  uint2 _118;
  int _120;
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
  float _447;
  float _448;
  float _449;
  float _450;
  float _484;
  float _485;
  float _486;
  float _487;
  int _493;
  half _494;
  float _495;
  float _496;
  float _497;
  float _498;
  float _526;
  half _527;
  float _536;
  float _555;
  float _556;
  float _563;
  half _564;
  float _565;
  float _566;
  float _567;
  float _569;
  half _570;
  float _571;
  float _572;
  float _573;
  half _582;
  float _604;
  float _923;
  float _937;
  half _938;
  float _939;
  float _940;
  float _941;
  int _942;
  float _943;
  float _944;
  float _945;
  bool _967;
  bool _970;
  bool _971;
  float _989;
  float _1000;
  float _1001;
  half _1011;
  half _1012;
  half _1013;
  half _1014;
  half _1015;
  float _1016;
  float _1017;
  float _1029;
  bool _1052;
  float _1061;
  float _1102;
  float _1103;
  float _1194;
  float _1272;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  int _1457;
  float _1620;
  int _1621;
  float _1678;
  float _1718;
  float _1805;
  float _1806;
  float _1807;
  float _1808;
  float _1810;
  float _1811;
  float _1812;
  float _1813;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
  float _1821;
  float _1846;
  half _1872;
  bool _1885;
  half _1928;
  int _1929;
  float _1930;
  float _1931;
  float _1932;
  float _1950;
  float _2054;
  float _2073;
  float _2077;
  float _2101;
  float _2207;
  bool _2208;
  float _2209;
  float _2226;
  float _2235;
  float _2252;
  float _2367;
  int _2368;
  int _2369;
  float _2370;
  float _2371;
  float _2372;
  float _2373;
  float _2518;
  float _2519;
  float _2520;
  float _2521;
  float _2592;
  float _2605;
  float _2606;
  float _2607;
  float _2661;
  float _2662;
  float _2726;
  float _2727;
  float _2728;
  float _2797;
  float _2798;
  float _2799;
  float _2814;
  float _2815;
  float _2816;
  float _2817;
  float _2818;
  bool _2880;
  bool _2881;
  float _2919;
  float _2920;
  float _2921;
  float _2922;
  float _2988;
  float _2991;
  float _2992;
  float _2993;
  float _2994;
  float _3029;
  float _3030;
  float _3031;
  float _3046;
  float _3047;
  float _3048;
  float _3049;
  float _3078;
  float _3079;
  float _3080;
  float _3081;
  float _3082;
  half _3089;
  half _3090;
  half _3091;
  half _3092;
  half _3093;
  float _3094;
  float _3100;
  half _3101;
  half _3102;
  half _3103;
  half _3104;
  half _3105;
  float _3106;
  float _3107;
  float _3108;
  float _3109;
  float _3110;
  float _3111;
  half _3148;
  half _3149;
  half _3150;
  float _3165;
  float _3166;
  float _3167;
  float _3191;
  float _3225;
  float _3249;
  float _3314;
  float _3412;
  float _3413;
  float _3414;
  bool _3482;
  bool _3503;
  bool _3505;
  bool _3506;
  float _3529;
  int _3530;
  float _3531;
  float _3532;
  float _3533;
  float _3534;
  float _3580;
  float _3617;
  float _3624;
  float _3625;
  float _3626;
  bool _3650;
  bool _3653;
  bool _3654;
  float _3671;
  float _3672;
  float _3673;
  float _3713;
  float _3855;
  float _4021;
  float _4022;
  float _4023;
  float _4024;
  float _4025;
  float _4026;
  float _4027;
  float _4028;
  float _4029;
  float _4201;
  float _4202;
  float _4203;
  float _4204;
  float _4205;
  float _4206;
  float _4207;
  float _4208;
  float _4209;
  float _4299;
  float _4300;
  float _4301;
  float _4340;
  float _4341;
  float _4342;
  float _4345;
  float _4346;
  float _4347;
  float _4373;
  float _4374;
  float _4375;
  float _4376;
  float _4377;
  float _4378;
  float _4444;
  float _4445;
  float _4446;
  float _4447;
  float _4448;
  float _4449;
  float _4450;
  float _4451;
  float _4483;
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
  float _4505;
  float _4506;
  float _4507;
  float _4519;
  float _4520;
  float _4521;
  float _4824;
  float _4840;
  float _4841;
  float _4842;
  float _4843;
  float _4844;
  float _4845;
  float _4846;
  float _4847;
  float _4848;
  float _4859;
  float _4860;
  float _4861;
  float _4873;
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
  float _4886;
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
  float _4911;
  float _4912;
  float _5027;
  float _5028;
  float _5029;
  float _5030;
  float _5031;
  float _5032;
  float _5033;
  float _5034;
  float _5035;
  float _5079;
  float _5101;
  float _5160;
  float _5195;
  float _5196;
  float _5291;
  float _5292;
  float _5293;
  bool _5320;
  half _5321;
  half _5322;
  half _5323;
  float _5385;
  float _5386;
  float _5387;
  float _5426;
  float _5427;
  float _5428;
  float _5471;
  float _5472;
  float _5473;
  float _5596;
  float _5597;
  float _5598;
  bool _5610;
  float _5640;
  float _5641;
  float _5642;
  float _5662;
  float _5663;
  float _5664;
  float _5679;
  float _5680;
  float _5681;
  float _5700;
  float _5701;
  float _5702;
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
  bool _335;
  half4 _338;
  float4 _353;
  bool _375;
  float _376;
  float _377;
  float _378;
  float _380;
  float _382;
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
  float4 _441;
  uint _469;
  int _471;
  float4 _478;
  bool _500;
  bool _501;
  bool _502;
  float _508;
  float _511;
  float _539;
  float _540;
  float _542;
  float _543;
  float _544;
  float _558;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _605;
  float _609;
  float _610;
  float _611;
  float _612;
  float _616;
  float _624;
  float _628;
  float _631;
  float _632;
  float _633;
  float _634;
  float _638;
  float _639;
  float _650;
  float _655;
  float _656;
  float _660;
  float _661;
  float _665;
  float _677;
  float _681;
  float _703;
  float _713;
  float _714;
  float _715;
  float _724;
  float2 _733;
  float2 _736;
  float2 _739;
  float _744;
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
  float _771;
  float _772;
  float _773;
  float _774;
  float _775;
  float _776;
  float _784;
  float _785;
  float _786;
  float _787;
  float _789;
  float _790;
  float _791;
  float _792;
  float _793;
  float _794;
  float _795;
  float _796;
  float _806;
  float _829;
  float _833;
  float _837;
  float _855;
  float _862;
  float _863;
  float _864;
  float _873;
  float _880;
  float _887;
  float _915;
  float _916;
  float _917;
  float _918;
  float _952;
  float _953;
  float _954;
  half2 _956;
  bool _964;
  bool _976;
  bool _977;
  float _980;
  bool _982;
  bool _984;
  uint _991;
  half _1002;
  bool _1006;
  int _1018;
  bool _1019;
  bool _1020;
  bool _1021;
  float _1022;
  float _1023;
  float _1024;
  float _1025;
  float _1030;
  int _1031;
  bool _1032;
  float _1089;
  float2 _1096;
  float _1107;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  float _1119;
  float _1125;
  float _1126;
  int _1129;
  int _1130;
  float _1131;
  float _1132;
  float _1137;
  float _1138;
  int4 _1141;
  int _1164;
  float _1202;
  float _1203;
  float _1204;
  float _1205;
  float _1209;
  float _1226;
  float _1227;
  float _1230;
  bool _1245;
  float _1247;
  float _1249;
  bool _1253;
  float _1280;
  float _1285;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1294;
  float _1307;
  float _1308;
  float _1309;
  float _1310;
  int _1312;
  int _1313;
  int _1314;
  int _1315;
  bool _1337;
  int _1339;
  bool _1341;
  int _1343;
  bool _1345;
  int _1347;
  bool _1349;
  bool _1362;
  bool _1364;
  bool _1373;
  bool _1395;
  int4 _1459;
  float _1478;
  float _1479;
  float _1480;
  float _1482;
  float _1487;
  float _1502;
  float _1503;
  float _1504;
  float _1506;
  float _1511;
  float _1526;
  float _1527;
  float _1528;
  float _1530;
  float _1535;
  float _1550;
  float _1551;
  float _1552;
  float _1554;
  float _1559;
  float _1562;
  float _1579;
  float _1580;
  float _1581;
  float _1582;
  float _1587;
  float _1589;
  float _1591;
  float _1593;
  float _1595;
  float _1596;
  float _1597;
  float _1598;
  int _1601;
  int _1602;
  int _1610;
  int _1612;
  float _1631;
  uint _1632;
  half4 _1634;
  uint _1639;
  half4 _1640;
  half4 _1645;
  half4 _1650;
  float _1655;
  float _1664;
  float _1669;
  float _1682;
  bool _1683;
  float _1684;
  float4 _1687;
  float _1692;
  float _1695;
  float _1697;
  float _1698;
  float _1699;
  float _1700;
  float _1760;
  float _1777;
  float _1778;
  float _1779;
  float _1784;
  float _1800;
  float _1828;
  float _1829;
  float _1830;
  float _1837;
  float _1838;
  float _1839;
  float _1847;
  float _1853;
  float _1863;
  float _1864;
  float _1865;
  float _1867;
  float _1873;
  bool _1877;
  bool _1887;
  half _1890;
  uint _1913;
  int _1915;
  float4 _1922;
  float _1933;
  float _1934;
  float _1938;
  float _1941;
  float _1954;
  float _1972;
  float _1976;
  float _1980;
  float _1982;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  float _1996;
  int _2005;
  bool _2008;
  float _2010;
  float _2011;
  float _2012;
  float _2013;
  float _2014;
  float _2019;
  float _2045;
  float _2056;
  float _2062;
  float _2083;
  float _2087;
  float _2102;
  float _2103;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
  float _2136;
  float _2137;
  float _2138;
  float _2139;
  float _2159;
  float _2175;
  float _2177;
  float _2193;
  float _2210;
  float _2211;
  bool _2213;
  float _2231;
  float _2253;
  bool _2255;
  float _2266;
  float _2267;
  int _2270;
  int _2271;
  float _2272;
  float _2273;
  float _2274;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  float _2280;
  float _2281;
  int4 _2303;
  int _2310;
  float _2339;
  float _2340;
  float _2341;
  float _2342;
  uint _2374;
  half4 _2376;
  uint _2389;
  half4 _2390;
  half4 _2407;
  half4 _2424;
  float _2453;
  float _2455;
  float _2457;
  float _2459;
  float _2460;
  float _2469;
  float _2476;
  float _2477;
  float _2479;
  float _2486;
  float _2529;
  float _2530;
  float _2531;
  float _2532;
  float _2545;
  float _2555;
  float _2556;
  float _2557;
  float _2567;
  float _2572;
  bool _2573;
  int _2575;
  bool _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2599;
  float _2609;
  float _2610;
  float _2611;
  bool _2613;
  float _2614;
  float _2615;
  float _2616;
  float2 _2631;
  float2 _2637;
  float _2644;
  float _2645;
  float _2647;
  float _2655;
  float _2657;
  float _2664;
  float _2667;
  float _2668;
  float _2670;
  float _2678;
  float _2679;
  float _2680;
  float4 _2685;
  float _2689;
  float _2690;
  float _2691;
  float _2693;
  float _2697;
  float _2698;
  float _2699;
  float _2701;
  float2 _2714;
  float _2721;
  float _2734;
  float2 _2739;
  float2 _2744;
  float _2748;
  float _2750;
  float _2767;
  float _2771;
  float _2772;
  float _2773;
  float _2780;
  float2 _2804;
  float _2821;
  float _2828;
  float _2829;
  float _2830;
  float _2851;
  float4 _2861;
  bool _2891;
  float4 _2913;
  float _2929;
  float _2932;
  float _2945;
  float _2946;
  float _2947;
  float _2952;
  float _2957;
  float _2968;
  float _2986;
  float _2998;
  bool _2999;
  float _3002;
  float _3050;
  float _3051;
  float _3052;
  float _3057;
  float _3060;
  float _3067;
  float _3068;
  half4 _3113;
  uint _3120;
  float _3136;
  float _3137;
  float _3138;
  float _3140;
  bool _3153;
  float _3256;
  float _3257;
  float _3258;
  float _3259;
  float _3265;
  float _3270;
  float _3276;
  float _3284;
  float _3291;
  float2 _3319;
  float _3341;
  float _3359;
  float _3360;
  float _3361;
  float _3377;
  float _3385;
  float _3397;
  float _3400;
  float _3406;
  float _3434;
  float _3436;
  float _3443;
  float _3444;
  float _3445;
  float _3446;
  float _3462;
  float _3463;
  float _3464;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3475;
  float _3476;
  float _3484;
  float _3485;
  bool _3488;
  bool _3491;
  bool _3500;
  float _3513;
  float _3514;
  float _3515;
  uint16_t _3517;
  bool _3537;
  float _3541;
  float _3542;
  float _3543;
  float _3544;
  float _3555;
  float _3560;
  float _3561;
  float _3562;
  float _3564;
  float _3565;
  float _3566;
  float _3567;
  bool _3570;
  float _3572;
  bool _3573;
  float _3586;
  float _3596;
  float _3597;
  float _3598;
  float _3599;
  int _3600;
  bool _3601;
  bool _3604;
  float _3618;
  float _3627;
  float _3628;
  bool _3630;
  float _3632;
  float _3633;
  float _3634;
  bool _3636;
  float _3659;
  float _3674;
  float _3675;
  float _3676;
  float _3677;
  float _3678;
  float _3679;
  float _3681;
  float _3682;
  float _3683;
  float _3684;
  float _3685;
  float _3686;
  float _3688;
  float _3690;
  float _3691;
  float _3693;
  bool _3694;
  bool _3695;
  bool _3696;
  float _3698;
  float _3727;
  float _3731;
  float4 _3736;
  float _3743;
  float _3744;
  float _3745;
  float _3746;
  float _3757;
  float _3758;
  float _3764;
  float _3768;
  float _3769;
  float _3770;
  float _3774;
  float _3775;
  float _3776;
  float _3783;
  float _3787;
  float _3796;
  float _3805;
  float _3808;
  float _3809;
  float _3810;
  float _3811;
  float _3812;
  float _3816;
  float _3817;
  float _3818;
  float _3819;
  float _3821;
  float _3827;
  float _3833;
  float _3834;
  float _3840;
  float _3843;
  float _3859;
  float _3868;
  float _3873;
  float _3879;
  float _3880;
  float _3884;
  float _3885;
  float _3890;
  float _3902;
  float _3906;
  float _3916;
  float _3917;
  float _3921;
  float _3923;
  float _3924;
  float _3940;
  float _3947;
  float _3957;
  float _3968;
  float _3973;
  float _3992;
  float _3994;
  float _3996;
  float _3998;
  float _4005;
  float _4006;
  float _4007;
  float _4017;
  float _4018;
  float _4019;
  bool _4031;
  bool _4032;
  bool _4033;
  float _4048;
  float _4054;
  float _4055;
  float _4056;
  float _4057;
  float _4058;
  float _4059;
  float _4060;
  float _4067;
  float _4080;
  float _4083;
  float _4084;
  float _4086;
  float _4089;
  float _4090;
  float _4091;
  float _4095;
  float _4096;
  float _4097;
  float _4098;
  float _4099;
  float _4100;
  float _4112;
  float _4116;
  float _4120;
  float _4121;
  float _4122;
  float _4123;
  float _4135;
  float _4139;
  float _4155;
  float _4160;
  float _4161;
  float _4171;
  float _4196;
  float _4212;
  float _4213;
  float _4214;
  float _4215;
  float _4218;
  float _4219;
  float _4220;
  float _4225;
  float _4226;
  float _4253;
  float _4256;
  float _4257;
  float _4259;
  float _4262;
  float _4263;
  float _4267;
  float _4268;
  float _4269;
  float _4271;
  float _4272;
  float _4284;
  float _4288;
  float _4309;
  float _4321;
  float _4325;
  float _4332;
  float _4350;
  float _4359;
  float _4381;
  float _4385;
  float _4386;
  float _4387;
  float _4388;
  float _4389;
  float _4390;
  float _4392;
  float _4393;
  float _4394;
  float _4395;
  float _4396;
  float _4397;
  float _4398;
  float _4400;
  float _4402;
  float _4404;
  float _4415;
  float _4418;
  float _4473;
  float _4474;
  float _4475;
  float _4497;
  float _4511;
  float _4523;
  float _4527;
  float _4528;
  float _4530;
  float _4535;
  float _4543;
  float _4549;
  float _4551;
  float _4556;
  float _4571;
  float _4581;
  float _4584;
  float _4591;
  float _4592;
  float _4593;
  float _4599;
  float2 _4608;
  float2 _4611;
  float2 _4614;
  float _4623;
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
  float _4650;
  float _4651;
  float _4652;
  float _4653;
  float _4654;
  float _4655;
  float _4663;
  float _4664;
  float _4665;
  float _4666;
  float _4668;
  float _4669;
  float _4670;
  float _4671;
  float _4672;
  float _4673;
  float _4677;
  float _4678;
  float _4688;
  float _4711;
  float _4715;
  float _4719;
  float _4737;
  float _4744;
  float _4745;
  float _4746;
  float _4750;
  float _4757;
  float _4764;
  float _4772;
  float _4793;
  float _4825;
  float _4835;
  float _4862;
  float _4863;
  float _4864;
  float _4866;
  float _4868;
  float _4870;
  float _4905;
  float _4907;
  float _4914;
  float _4917;
  float _4918;
  float _4920;
  float4 _4928;
  float _4932;
  float _4933;
  float _4934;
  float _4936;
  float _4940;
  float _4941;
  float _4942;
  float _4944;
  float _4945;
  float _4946;
  float _4947;
  float _4959;
  float _4960;
  float _4963;
  float _4964;
  float _4978;
  float _4980;
  float _4982;
  float _4983;
  float _4985;
  float _5001;
  float _5008;
  float _5013;
  float _5042;
  float _5043;
  float _5044;
  uint _5047;
  bool _5062;
  float _5114;
  float _5127;
  float _5131;
  float _5132;
  float _5133;
  float _5136;
  half _5150;
  float _5151;
  float _5152;
  float _5153;
  float _5161;
  float _5167;
  float _5174;
  float _5175;
  float _5176;
  float _5177;
  float _5178;
  float _5179;
  float2 _5191;
  float _5200;
  float _5201;
  float _5202;
  float _5204;
  float _5211;
  float _5212;
  float _5213;
  float _5230;
  float _5231;
  float _5232;
  float _5233;
  float _5244;
  half _5254;
  half _5255;
  half _5256;
  float _5266;
  float _5274;
  float _5298;
  float _5324;
  float _5325;
  float _5326;
  float _5330;
  float _5331;
  float _5332;
  float _5361;
  float _5362;
  float _5363;
  float _5364;
  float _5377;
  float _5378;
  float _5379;
  float _5397;
  float _5398;
  float _5399;
  float _5401;
  float _5402;
  float _5403;
  float _5404;
  float _5405;
  float _5406;
  float _5410;
  float _5411;
  float _5412;
  float _5416;
  float _5417;
  float _5418;
  bool _5431;
  float _5433;
  float _5446;
  float _5447;
  float _5448;
  float _5449;
  float _5450;
  float _5451;
  float _5455;
  float _5456;
  float _5457;
  float _5461;
  float _5462;
  float _5463;
  float _5496;
  float _5503;
  float _5504;
  float _5505;
  float _5511;
  float _5515;
  float _5516;
  float _5517;
  float _5518;
  float _5519;
  float _5520;
  float _5529;
  float _5530;
  float _5531;
  float _5533;
  int _5537;
  int _5538;
  float _5558;
  float _5559;
  float _5571;
  float3 _5576;
  float _5583;
  float _5584;
  float _5585;
  float _5647;
  float _5651;
  float _5665;
  float _5666;
  float _5667;
  float _5672;
  float _5673;
  float _5674;
  float _5690;
  float _5691;
  float _5695;
  int _59[4];
  _73 = (int)(SV_GroupID.x) & 15;
  _74 = (uint)((uint)(_73)) >> 2;
  _82 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _59[0] = _82.x;
  _59[1] = _82.y;
  _59[2] = _82.z;
  _59[3] = _82.w;
  _92 = _59[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _96 = select((((int)(SV_GroupID.x) & 16) == 0), _92, ((uint)((uint)(_92)) >> 16));
  _102 = (uint)((uint)((uint)((int)((int)(_73) - (int)((int)(_74) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_96)) << 5)) & 8160));
  _104 = (uint)((uint)((uint)((int)(_74) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_96)) >> 3) & 8160));
  _105 = (float)((uint)((uint)(_102)));
  _106 = (float)((uint)((uint)(_104)));
  _107 = _105 + 0.5f;
  _108 = _106 + 0.5f;
  _112 = _107 * _bufferSizeAndInvSize.z;
  _113 = _108 * _bufferSizeAndInvSize.w;
  _115 = __3__36__0__0__g_depth.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_depth_load]
  _118 = __3__36__0__0__g_stencil.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _120 = _118.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _123 = max(1e-07f, _115.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _124 = _nearFarProj.x / _123;
  _129 = ((_115.x < 1e-07f) || (_115.x == 1.0f)) || (_120 == 10);
  _130 = (float)((bool)(_129));
  _131 = QuadReadLaneAt(_130, 0);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_130, 1);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_130, 2);
  _136 = !(_135 == 0.0f);
  _137 = QuadReadLaneAt(_130, 3);
  _138 = !(_137 == 0.0f);
  if (!(((_132 && _134) && _136) && _138)) {
    _145 = ((_132 || _134) || _136) || _138;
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
      _324 = (half)(select(((_120 == 24) || (_120 == 29)), 0.0f, _175));
    } else {
      _321 = _207;
      _322 = _208;
      _323 = _209;
      _324 = _175;
    }
    half4 _326 = __3__36__0__0__g_diffuseResult.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _330 = float(_326.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _331 = float(_326.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _332 = float(_326.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _335 = (_renderParams2.y > 0.0f);
    [branch]
    if (_335) {
      half4 _338 = __3__36__0__0__g_sceneDiffuse.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _349 = (float(_338.x) + _330);
      _350 = (float(_338.y) + _331);
      _351 = (float(_338.z) + _332);
    } else {
      _349 = _330;
      _350 = _331;
      _351 = _332;
    }
    _353 = __3__36__0__0__g_specularResult.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    if ((uint)_120 > (uint)11) {
      if (!(((uint)_120 < (uint)21) || (_120 == 107))) {
        _367 = (_120 == 40);
      } else {
        _367 = true;
      }
    } else {
      if (!(_210 == 6)) {
        _367 = (_120 == 40);
      } else {
        _367 = true;
      }
    }
    _375 = ((uint)((int)(_120) + (int)(-27)) < (uint)2) || ((_120 == 26) || (((uint)((int)(_120) + (int)(-105)) < (uint)2) || _189));
    _376 = float(_321);
    _377 = float(_322);
    _378 = float(_323);
    _380 = (_112 * 2.0f) + -1.0f;
    _382 = 1.0f - (_113 * 2.0f);
    _418 = mad((_invViewProjRelative[3].z), _123, mad((_invViewProjRelative[3].y), _382, ((_invViewProjRelative[3].x) * _380))) + (_invViewProjRelative[3].w);
    _419 = (mad((_invViewProjRelative[0].z), _123, mad((_invViewProjRelative[0].y), _382, ((_invViewProjRelative[0].x) * _380))) + (_invViewProjRelative[0].w)) / _418;
    _420 = (mad((_invViewProjRelative[1].z), _123, mad((_invViewProjRelative[1].y), _382, ((_invViewProjRelative[1].x) * _380))) + (_invViewProjRelative[1].w)) / _418;
    _421 = (mad((_invViewProjRelative[2].z), _123, mad((_invViewProjRelative[2].y), _382, ((_invViewProjRelative[2].x) * _380))) + (_invViewProjRelative[2].w)) / _418;
    _423 = rsqrt(dot(float3(_419, _420, _421), float3(_419, _420, _421)));  // [sem: invLength]
    _424 = _423 * _419;
    _425 = _423 * _420;
    _426 = _423 * _421;
    _429 = (_210 == 66) || (_120 == 53);
    _430 = (_120 == 33);
    _432 = (_120 == 54);
    _436 = (_120 == 55);
    if (((_210 == 64) || (_432 || (_430 || _429))) || (_436 || _375)) {
      _441 = __3__36__0__0__g_character.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_character_load]
      _447 = _441.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = _441.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = _441.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = _441.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _447 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_430) {
      if (_432) {
        if ((((int)((uint)((_449 * 255.0f) + 0.5f))) & 112) == 0) {
          _493 = 52;
          _494 = _324;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
        } else {
          _469 = (uint)((_449 * 255.0f) + 0.5f);
          _471 = ((uint)((uint)(_469)) >> 4) & 7;
          if (!(_471 == 0)) {
            _478 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_471) + (int)(1)))];
            _484 = min((1.0f - _478.y), _478.x);
            _485 = (((float)((uint)((uint)(_469 & 15)))) * 0.06666667f);
            _486 = _478.y;
            _487 = _478.x;
          } else {
            _484 = 0.0f;
            _485 = 0.0f;
            _486 = 0.0f;
            _487 = 0.0f;
          }
          _493 = _120;
          _494 = (half)(half(_effectiveMetallicForVelvet * _487));
          _495 = _484;
          _496 = _485;
          _497 = _486;
          _498 = _487;
        }
      } else {
        if (_436) {
          if ((((int)((uint)((_449 * 255.0f) + 0.5f))) & 127) == 0) {
            _493 = 52;
            _494 = _324;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
          } else {
            _493 = 55;
            _494 = _324;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
          }
        } else {
          _493 = _120;
          _494 = _324;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
        }
      }
    } else {
      _469 = (uint)((_449 * 255.0f) + 0.5f);
      _471 = ((uint)((uint)(_469)) >> 4) & 7;
      if (!(_471 == 0)) {
        _478 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_471) + (int)(1)))];
        _484 = min((1.0f - _478.y), _478.x);
        _485 = (((float)((uint)((uint)(_469 & 15)))) * 0.06666667f);
        _486 = _478.y;
        _487 = _478.x;
      } else {
        _484 = 0.0f;
        _485 = 0.0f;
        _486 = 0.0f;
        _487 = 0.0f;
      }
      _493 = _120;
      _494 = (half)(half(_effectiveMetallicForVelvet * _487));
      _495 = _484;
      _496 = _485;
      _497 = _486;
      _498 = _487;
    }
    _500 = ((_493 & 126) == 66);
    _501 = (_493 == 53);
    _502 = _501 || _500;
    if (_502) {
      _508 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
      _511 = float(_494);
      if (_501 || (_493 == 67)) {
        if (!(_511 > (frac(frac(dot(float2(((_508 * 32.665f) + _105), ((_508 * 11.815f) + _106)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_501) {
            _536 = 1.0f;
            _539 = (_447 * 2.0f) + -1.0f;
            _540 = (_448 * 2.0f) + -1.0f;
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
            _569 = _536;
            _570 = 0.0h;
            _571 = (_558 * _555);
            _572 = (_558 * _556);
            _573 = (_558 * _544);
            if (!((_renderParams.z > 0.0f) || _335)) {
              _582 = (half)(saturate((half)(_280 + 0.15002441h)));
            } else {
              _582 = _280;
            }
            _583 = float(_582);
            _584 = float(_307);
            _585 = float(_308);
            _586 = float(_309);
            _587 = -0.0f - _424;
            _588 = -0.0f - _425;
            _589 = -0.0f - _426;
            _604 = (((asfloat(_globalLightParams.z) * _583) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
            _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
            _609 = _587 - (_605 * _571);
            _610 = _588 - (_605 * _572);
            _611 = _589 - (_605 * _573);
            _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
            _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
            _624 = _583 * _583;
            _628 = saturate(_variableRateShadingParams.z * _624);  // [sem: expr_sat]
            _631 = saturate(_variableRateShadingParams.w * _624);  // [sem: expr_sat]
            _632 = log2(_584);
            _633 = log2(_585);
            _634 = log2(_586);
            _638 = _605 * 2.0f;
            _639 = _638 - _604;
            _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
            _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
            _656 = _655 * _655;
            _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
            _661 = _650 * 0.6451613f;
            _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
            _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
            _681 = _638 - (_debugNormal.y * _604);
            _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
            _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
            _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
            _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
            _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
            _744 = min(0.99f, _733.x);
            _745 = min(0.99f, _736.x);
            _746 = min(0.99f, _739.x);
            _747 = min(0.99f, _733.y);
            _748 = min(0.99f, _736.y);
            _749 = min(0.99f, _739.y);
            _750 = _744 * _744;
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _748 * _748;
            _755 = _749 * _749;
            _756 = _753 * _747;
            _757 = _754 * _748;
            _758 = _755 * _749;
            _759 = 1.0f - _750;
            _760 = 1.0f - _751;
            _761 = 1.0f - _752;
            _771 = _759 * _759;
            _772 = _760 * _760;
            _773 = _761 * _761;
            _774 = _771 * _759;
            _775 = _772 * _760;
            _776 = _773 * _761;
            _784 = min(max(_583, 0.18f), 0.6f);
            _785 = _784 * _784;
            _786 = _785 * 0.25f;
            _787 = _785 * 4.0f;
            _789 = (_745 + _744) + _746;
            _790 = _744 / _789;
            _791 = _745 / _789;
            _792 = _746 / _789;
            _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
            _794 = _793 * _793;
            _795 = asin(min(max(_605, -1.0f), 1.0f));
            _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
            _806 = _796 * _796;
            _829 = (_748 + _747) + _749;
            _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
            _837 = sqrt((_833 * _833) + (_794 * 2.0f));
            _855 = (_833 * 3.0f) + (_793 * 2.0f);
            _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
            _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
            _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
            _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
            _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
            _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
            _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
            _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
            _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
            _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
            if (!(_493 == 67)) {
              _923 = max(0.1f, _569);
            } else {
              _923 = 1.0f;
            }
            _937 = _569;
            _938 = _570;
            _939 = _571;
            _940 = _572;
            _941 = _573;
            _942 = _493;
            _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
            _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
            _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
          } else {
            if (_500) {
              _563 = _511;
              _564 = 0.0h;
              _565 = ((_447 * 2.0f) + -1.0f);
              _566 = ((_448 * 2.0f) + -1.0f);
              _567 = ((_449 * 2.0f) + -1.0f);
              _569 = _563;
              _570 = _564;
              _571 = _565;
              _572 = _566;
              _573 = _567;
              if (!((_renderParams.z > 0.0f) || _335)) {
                _582 = (half)(saturate((half)(_280 + 0.15002441h)));
              } else {
                _582 = _280;
              }
              _583 = float(_582);
              _584 = float(_307);
              _585 = float(_308);
              _586 = float(_309);
              _587 = -0.0f - _424;
              _588 = -0.0f - _425;
              _589 = -0.0f - _426;
              _604 = _bevelParams.y;
              _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
              _609 = _587 - (_605 * _571);
              _610 = _588 - (_605 * _572);
              _611 = _589 - (_605 * _573);
              _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
              _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
              _624 = _583 * _583;
              _628 = saturate(_variableRateShadingParams.z * _624);  // [sem: expr_sat]
              _631 = saturate(_variableRateShadingParams.w * _624);  // [sem: expr_sat]
              _632 = log2(_584);
              _633 = log2(_585);
              _634 = log2(_586);
              _638 = _605 * 2.0f;
              _639 = _638 - _604;
              _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
              _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
              _656 = _655 * _655;
              _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
              _661 = _650 * 0.6451613f;
              _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
              _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
              _681 = _638 - (_debugNormal.y * _604);
              _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
              _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
              _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
              _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
              _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
              _744 = min(0.99f, _733.x);
              _745 = min(0.99f, _736.x);
              _746 = min(0.99f, _739.x);
              _747 = min(0.99f, _733.y);
              _748 = min(0.99f, _736.y);
              _749 = min(0.99f, _739.y);
              _750 = _744 * _744;
              _751 = _745 * _745;
              _752 = _746 * _746;
              _753 = _747 * _747;
              _754 = _748 * _748;
              _755 = _749 * _749;
              _756 = _753 * _747;
              _757 = _754 * _748;
              _758 = _755 * _749;
              _759 = 1.0f - _750;
              _760 = 1.0f - _751;
              _761 = 1.0f - _752;
              _771 = _759 * _759;
              _772 = _760 * _760;
              _773 = _761 * _761;
              _774 = _771 * _759;
              _775 = _772 * _760;
              _776 = _773 * _761;
              _784 = min(max(_583, 0.18f), 0.6f);
              _785 = _784 * _784;
              _786 = _785 * 0.25f;
              _787 = _785 * 4.0f;
              _789 = (_745 + _744) + _746;
              _790 = _744 / _789;
              _791 = _745 / _789;
              _792 = _746 / _789;
              _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
              _794 = _793 * _793;
              _795 = asin(min(max(_605, -1.0f), 1.0f));
              _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
              _806 = _796 * _796;
              _829 = (_748 + _747) + _749;
              _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
              _837 = sqrt((_833 * _833) + (_794 * 2.0f));
              _855 = (_833 * 3.0f) + (_793 * 2.0f);
              _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
              _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
              _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
              _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
              _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
              _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
              _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
              _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
              _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
              _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
              if (!(_493 == 67)) {
                _923 = max(0.1f, _569);
              } else {
                _923 = 1.0f;
              }
              _937 = _569;
              _938 = _570;
              _939 = _571;
              _940 = _572;
              _941 = _573;
              _942 = _493;
              _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
              _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
              _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
            } else {
              _526 = _511;
              _527 = 0.0h;
              _563 = _526;
              _564 = _527;
              _565 = _376;
              _566 = _377;
              _567 = _378;
              _569 = _563;
              _570 = _564;
              _571 = _565;
              _572 = _566;
              _573 = _567;
              if (!((_renderParams.z > 0.0f) || _335)) {
                _582 = (half)(saturate((half)(_280 + 0.15002441h)));
              } else {
                _582 = _280;
              }
              _583 = float(_582);
              _584 = float(_307);
              _585 = float(_308);
              _586 = float(_309);
              _587 = -0.0f - _424;
              _588 = -0.0f - _425;
              _589 = -0.0f - _426;
              _604 = _bevelParams.y;
              _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
              _609 = _587 - (_605 * _571);
              _610 = _588 - (_605 * _572);
              _611 = _589 - (_605 * _573);
              _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
              _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
              _624 = _583 * _583;
              _628 = saturate(_variableRateShadingParams.z * _624);  // [sem: expr_sat]
              _631 = saturate(_variableRateShadingParams.w * _624);  // [sem: expr_sat]
              _632 = log2(_584);
              _633 = log2(_585);
              _634 = log2(_586);
              _638 = _605 * 2.0f;
              _639 = _638 - _604;
              _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
              _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
              _656 = _655 * _655;
              _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
              _661 = _650 * 0.6451613f;
              _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
              _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
              _681 = _638 - (_debugNormal.y * _604);
              _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
              _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
              _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
              _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
              _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
              _744 = min(0.99f, _733.x);
              _745 = min(0.99f, _736.x);
              _746 = min(0.99f, _739.x);
              _747 = min(0.99f, _733.y);
              _748 = min(0.99f, _736.y);
              _749 = min(0.99f, _739.y);
              _750 = _744 * _744;
              _751 = _745 * _745;
              _752 = _746 * _746;
              _753 = _747 * _747;
              _754 = _748 * _748;
              _755 = _749 * _749;
              _756 = _753 * _747;
              _757 = _754 * _748;
              _758 = _755 * _749;
              _759 = 1.0f - _750;
              _760 = 1.0f - _751;
              _761 = 1.0f - _752;
              _771 = _759 * _759;
              _772 = _760 * _760;
              _773 = _761 * _761;
              _774 = _771 * _759;
              _775 = _772 * _760;
              _776 = _773 * _761;
              _784 = min(max(_583, 0.18f), 0.6f);
              _785 = _784 * _784;
              _786 = _785 * 0.25f;
              _787 = _785 * 4.0f;
              _789 = (_745 + _744) + _746;
              _790 = _744 / _789;
              _791 = _745 / _789;
              _792 = _746 / _789;
              _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
              _794 = _793 * _793;
              _795 = asin(min(max(_605, -1.0f), 1.0f));
              _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
              _806 = _796 * _796;
              _829 = (_748 + _747) + _749;
              _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
              _837 = sqrt((_833 * _833) + (_794 * 2.0f));
              _855 = (_833 * 3.0f) + (_793 * 2.0f);
              _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
              _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
              _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
              _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
              _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
              _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
              _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
              _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
              _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
              _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
              if (!(_493 == 67)) {
                _923 = max(0.1f, _569);
              } else {
                _923 = 1.0f;
              }
              _937 = _569;
              _938 = _570;
              _939 = _571;
              _940 = _572;
              _941 = _573;
              _942 = _493;
              _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
              _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
              _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
            }
          }
        } else {
          _937 = _511;
          _938 = 0.0h;
          _939 = _376;
          _940 = _377;
          _941 = _378;
          _942 = 52;
          _943 = 0.0f;
          _944 = 0.0f;
          _945 = 0.0f;
        }
      } else {
        if (_500) {
          _563 = _511;
          _564 = 0.0h;
          _565 = ((_447 * 2.0f) + -1.0f);
          _566 = ((_448 * 2.0f) + -1.0f);
          _567 = ((_449 * 2.0f) + -1.0f);
          _569 = _563;
          _570 = _564;
          _571 = _565;
          _572 = _566;
          _573 = _567;
          if (!((_renderParams.z > 0.0f) || _335)) {
            _582 = (half)(saturate((half)(_280 + 0.15002441h)));
          } else {
            _582 = _280;
          }
          _583 = float(_582);
          _584 = float(_307);
          _585 = float(_308);
          _586 = float(_309);
          _587 = -0.0f - _424;
          _588 = -0.0f - _425;
          _589 = -0.0f - _426;
          if (_501) {
            _604 = (((asfloat(_globalLightParams.z) * _583) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
          } else {
            _604 = _bevelParams.y;
          }
          _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
          _609 = _587 - (_605 * _571);
          _610 = _588 - (_605 * _572);
          _611 = _589 - (_605 * _573);
          _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
          _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
          _624 = _583 * _583;
          _628 = saturate(_variableRateShadingParams.z * _624);  // [sem: expr_sat]
          _631 = saturate(_variableRateShadingParams.w * _624);  // [sem: expr_sat]
          _632 = log2(_584);
          _633 = log2(_585);
          _634 = log2(_586);
          _638 = _605 * 2.0f;
          _639 = _638 - _604;
          _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
          _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
          _656 = _655 * _655;
          _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
          _661 = _650 * 0.6451613f;
          _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
          _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
          _681 = _638 - (_debugNormal.y * _604);
          _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
          _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
          _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
          _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
          _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
          _744 = min(0.99f, _733.x);
          _745 = min(0.99f, _736.x);
          _746 = min(0.99f, _739.x);
          _747 = min(0.99f, _733.y);
          _748 = min(0.99f, _736.y);
          _749 = min(0.99f, _739.y);
          _750 = _744 * _744;
          _751 = _745 * _745;
          _752 = _746 * _746;
          _753 = _747 * _747;
          _754 = _748 * _748;
          _755 = _749 * _749;
          _756 = _753 * _747;
          _757 = _754 * _748;
          _758 = _755 * _749;
          _759 = 1.0f - _750;
          _760 = 1.0f - _751;
          _761 = 1.0f - _752;
          _771 = _759 * _759;
          _772 = _760 * _760;
          _773 = _761 * _761;
          _774 = _771 * _759;
          _775 = _772 * _760;
          _776 = _773 * _761;
          _784 = min(max(_583, 0.18f), 0.6f);
          _785 = _784 * _784;
          _786 = _785 * 0.25f;
          _787 = _785 * 4.0f;
          _789 = (_745 + _744) + _746;
          _790 = _744 / _789;
          _791 = _745 / _789;
          _792 = _746 / _789;
          _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
          _794 = _793 * _793;
          _795 = asin(min(max(_605, -1.0f), 1.0f));
          _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
          _806 = _796 * _796;
          _829 = (_748 + _747) + _749;
          _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
          _837 = sqrt((_833 * _833) + (_794 * 2.0f));
          _855 = (_833 * 3.0f) + (_793 * 2.0f);
          _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
          _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
          _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
          _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
          _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
          _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
          _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
          _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
          _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
          _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
          if (!(_493 == 67)) {
            _923 = max(0.1f, _569);
          } else {
            _923 = 1.0f;
          }
          _937 = _569;
          _938 = _570;
          _939 = _571;
          _940 = _572;
          _941 = _573;
          _942 = _493;
          _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
          _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
          _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
        } else {
          _526 = _511;
          _527 = 0.0h;
          if (_501) {
            _536 = _526;
            _539 = (_447 * 2.0f) + -1.0f;
            _540 = (_448 * 2.0f) + -1.0f;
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
            _569 = _536;
            _570 = 0.0h;
            _571 = (_558 * _555);
            _572 = (_558 * _556);
            _573 = (_558 * _544);
            if (!((_renderParams.z > 0.0f) || _335)) {
              _582 = (half)(saturate((half)(_280 + 0.15002441h)));
            } else {
              _582 = _280;
            }
            _583 = float(_582);
            _584 = float(_307);
            _585 = float(_308);
            _586 = float(_309);
            _587 = -0.0f - _424;
            _588 = -0.0f - _425;
            _589 = -0.0f - _426;
            _604 = (((asfloat(_globalLightParams.z) * _583) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
            _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
            _609 = _587 - (_605 * _571);
            _610 = _588 - (_605 * _572);
            _611 = _589 - (_605 * _573);
            _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
            _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
            _624 = _583 * _583;
            _628 = saturate(_variableRateShadingParams.z * _624);  // [sem: expr_sat]
            _631 = saturate(_variableRateShadingParams.w * _624);  // [sem: expr_sat]
            _632 = log2(_584);
            _633 = log2(_585);
            _634 = log2(_586);
            _638 = _605 * 2.0f;
            _639 = _638 - _604;
            _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
            _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
            _656 = _655 * _655;
            _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
            _661 = _650 * 0.6451613f;
            _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
            _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
            _681 = _638 - (_debugNormal.y * _604);
            _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
            _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
            _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
            _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
            _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
            _744 = min(0.99f, _733.x);
            _745 = min(0.99f, _736.x);
            _746 = min(0.99f, _739.x);
            _747 = min(0.99f, _733.y);
            _748 = min(0.99f, _736.y);
            _749 = min(0.99f, _739.y);
            _750 = _744 * _744;
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _748 * _748;
            _755 = _749 * _749;
            _756 = _753 * _747;
            _757 = _754 * _748;
            _758 = _755 * _749;
            _759 = 1.0f - _750;
            _760 = 1.0f - _751;
            _761 = 1.0f - _752;
            _771 = _759 * _759;
            _772 = _760 * _760;
            _773 = _761 * _761;
            _774 = _771 * _759;
            _775 = _772 * _760;
            _776 = _773 * _761;
            _784 = min(max(_583, 0.18f), 0.6f);
            _785 = _784 * _784;
            _786 = _785 * 0.25f;
            _787 = _785 * 4.0f;
            _789 = (_745 + _744) + _746;
            _790 = _744 / _789;
            _791 = _745 / _789;
            _792 = _746 / _789;
            _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
            _794 = _793 * _793;
            _795 = asin(min(max(_605, -1.0f), 1.0f));
            _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
            _806 = _796 * _796;
            _829 = (_748 + _747) + _749;
            _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
            _837 = sqrt((_833 * _833) + (_794 * 2.0f));
            _855 = (_833 * 3.0f) + (_793 * 2.0f);
            _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
            _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
            _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
            _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
            _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
            _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
            _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
            _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
            _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
            _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
            if (!(_493 == 67)) {
              _923 = max(0.1f, _569);
            } else {
              _923 = 1.0f;
            }
            _937 = _569;
            _938 = _570;
            _939 = _571;
            _940 = _572;
            _941 = _573;
            _942 = _493;
            _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
            _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
            _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
          } else {
            _563 = _526;
            _564 = _527;
            _565 = _376;
            _566 = _377;
            _567 = _378;
            _569 = _563;
            _570 = _564;
            _571 = _565;
            _572 = _566;
            _573 = _567;
            if (!((_renderParams.z > 0.0f) || _335)) {
              _582 = (half)(saturate((half)(_280 + 0.15002441h)));
            } else {
              _582 = _280;
            }
            _583 = float(_582);
            _584 = float(_307);
            _585 = float(_308);
            _586 = float(_309);
            _587 = -0.0f - _424;
            _588 = -0.0f - _425;
            _589 = -0.0f - _426;
            _604 = _bevelParams.y;
            _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
            _609 = _587 - (_605 * _571);
            _610 = _588 - (_605 * _572);
            _611 = _589 - (_605 * _573);
            _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
            _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
            _624 = _583 * _583;
            _628 = saturate(_variableRateShadingParams.z * _624);  // [sem: expr_sat]
            _631 = saturate(_variableRateShadingParams.w * _624);  // [sem: expr_sat]
            _632 = log2(_584);
            _633 = log2(_585);
            _634 = log2(_586);
            _638 = _605 * 2.0f;
            _639 = _638 - _604;
            _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
            _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
            _656 = _655 * _655;
            _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
            _661 = _650 * 0.6451613f;
            _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
            _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
            _681 = _638 - (_debugNormal.y * _604);
            _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
            _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
            _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
            _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
            _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
            _744 = min(0.99f, _733.x);
            _745 = min(0.99f, _736.x);
            _746 = min(0.99f, _739.x);
            _747 = min(0.99f, _733.y);
            _748 = min(0.99f, _736.y);
            _749 = min(0.99f, _739.y);
            _750 = _744 * _744;
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _748 * _748;
            _755 = _749 * _749;
            _756 = _753 * _747;
            _757 = _754 * _748;
            _758 = _755 * _749;
            _759 = 1.0f - _750;
            _760 = 1.0f - _751;
            _761 = 1.0f - _752;
            _771 = _759 * _759;
            _772 = _760 * _760;
            _773 = _761 * _761;
            _774 = _771 * _759;
            _775 = _772 * _760;
            _776 = _773 * _761;
            _784 = min(max(_583, 0.18f), 0.6f);
            _785 = _784 * _784;
            _786 = _785 * 0.25f;
            _787 = _785 * 4.0f;
            _789 = (_745 + _744) + _746;
            _790 = _744 / _789;
            _791 = _745 / _789;
            _792 = _746 / _789;
            _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
            _794 = _793 * _793;
            _795 = asin(min(max(_605, -1.0f), 1.0f));
            _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
            _806 = _796 * _796;
            _829 = (_748 + _747) + _749;
            _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
            _837 = sqrt((_833 * _833) + (_794 * 2.0f));
            _855 = (_833 * 3.0f) + (_793 * 2.0f);
            _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
            _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
            _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
            _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
            _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
            _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
            _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
            _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
            _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
            _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
            if (!(_493 == 67)) {
              _923 = max(0.1f, _569);
            } else {
              _923 = 1.0f;
            }
            _937 = _569;
            _938 = _570;
            _939 = _571;
            _940 = _572;
            _941 = _573;
            _942 = _493;
            _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
            _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
            _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
          }
        }
      }
    } else {
      _526 = 0.0f;
      _527 = _494;
      if (_501) {
        _536 = _526;
        _539 = (_447 * 2.0f) + -1.0f;
        _540 = (_448 * 2.0f) + -1.0f;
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
        _569 = _536;
        _570 = 0.0h;
        _571 = (_558 * _555);
        _572 = (_558 * _556);
        _573 = (_558 * _544);
        if (!((_renderParams.z > 0.0f) || _335)) {
          _582 = (half)(saturate((half)(_280 + 0.15002441h)));
        } else {
          _582 = _280;
        }
        _583 = float(_582);
        _584 = float(_307);
        _585 = float(_308);
        _586 = float(_309);
        _587 = -0.0f - _424;
        _588 = -0.0f - _425;
        _589 = -0.0f - _426;
        _604 = (((asfloat(_globalLightParams.z) * _583) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
        _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
        _609 = _587 - (_605 * _571);
        _610 = _588 - (_605 * _572);
        _611 = _589 - (_605 * _573);
        _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
        _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
        _624 = _583 * _583;
        _628 = saturate(_variableRateShadingParams.z * _624);  // [sem: expr_sat]
        _631 = saturate(_variableRateShadingParams.w * _624);  // [sem: expr_sat]
        _632 = log2(_584);
        _633 = log2(_585);
        _634 = log2(_586);
        _638 = _605 * 2.0f;
        _639 = _638 - _604;
        _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
        _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
        _656 = _655 * _655;
        _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
        _661 = _650 * 0.6451613f;
        _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
        _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
        _681 = _638 - (_debugNormal.y * _604);
        _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
        _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
        _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
        _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
        _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
        _744 = min(0.99f, _733.x);
        _745 = min(0.99f, _736.x);
        _746 = min(0.99f, _739.x);
        _747 = min(0.99f, _733.y);
        _748 = min(0.99f, _736.y);
        _749 = min(0.99f, _739.y);
        _750 = _744 * _744;
        _751 = _745 * _745;
        _752 = _746 * _746;
        _753 = _747 * _747;
        _754 = _748 * _748;
        _755 = _749 * _749;
        _756 = _753 * _747;
        _757 = _754 * _748;
        _758 = _755 * _749;
        _759 = 1.0f - _750;
        _760 = 1.0f - _751;
        _761 = 1.0f - _752;
        _771 = _759 * _759;
        _772 = _760 * _760;
        _773 = _761 * _761;
        _774 = _771 * _759;
        _775 = _772 * _760;
        _776 = _773 * _761;
        _784 = min(max(_583, 0.18f), 0.6f);
        _785 = _784 * _784;
        _786 = _785 * 0.25f;
        _787 = _785 * 4.0f;
        _789 = (_745 + _744) + _746;
        _790 = _744 / _789;
        _791 = _745 / _789;
        _792 = _746 / _789;
        _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
        _794 = _793 * _793;
        _795 = asin(min(max(_605, -1.0f), 1.0f));
        _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
        _806 = _796 * _796;
        _829 = (_748 + _747) + _749;
        _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
        _837 = sqrt((_833 * _833) + (_794 * 2.0f));
        _855 = (_833 * 3.0f) + (_793 * 2.0f);
        _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
        _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
        _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
        _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
        _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
        _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
        _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
        _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
        _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
        _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
        if (!(_493 == 67)) {
          _923 = max(0.1f, _569);
        } else {
          _923 = 1.0f;
        }
        _937 = _569;
        _938 = _570;
        _939 = _571;
        _940 = _572;
        _941 = _573;
        _942 = _493;
        _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
        _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
        _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
      } else {
        _563 = _526;
        _564 = _527;
        _565 = _376;
        _566 = _377;
        _567 = _378;
        _937 = _563;
        _938 = _564;
        _939 = _565;
        _940 = _566;
        _941 = _567;
        _942 = _493;
        _943 = 0.0f;
        _944 = 0.0f;
        _945 = 0.0f;
      }
    }
    _952 = -0.0f - min(0.0f, (-0.0f - _349));
    _953 = -0.0f - min(0.0f, (-0.0f - _350));
    _954 = -0.0f - min(0.0f, (-0.0f - _351));
    half2 _956 = __3__36__0__0__g_sceneAO.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    if ((uint)_942 > (uint)11) {
      _964 = ((uint)_942 < (uint)19);
      if (!((uint)_942 < (uint)20)) {
        _967 = _964;
        _970 = _967;
        _971 = (_942 == 107);
      } else {
        _970 = _964;
        _971 = true;
      }
    } else {
      if (!((uint)_942 > (uint)10)) {
        _967 = false;
        _970 = _967;
        _971 = (_942 == 107);
      } else {
        _970 = false;
        _971 = true;
      }
    }
    _976 = (_942 == 65);
    _977 = _976 || (_970 || ((_942 == 96) || _971));
    _980 = select(_977, float(_938), 0.0f);
    _982 = ((uint)(_942 & 24) > (uint)23);
    if (_982) {
      _984 = (_942 == 29);
      if (_984) {
        _989 = float(saturate(_280));
      } else {
        _989 = 0.0f;
      }
      _991 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1000 = select(((_991 & 128) != 0), 1.0f, 0.0f);
        _1001 = (((float)((uint)((uint)(_991 & 127)))) * 0.007874016f);
      } else {
        _1000 = 0.0f;
        _1001 = 0.0f;
      }
      _1002 = half(_1001);
      _1006 = (_1002 > 0.99902344h);
      _1011 = _1002;
      _1012 = (half)(select(((_942 == 24) || _984), 0.010002136f, _280));
      _1013 = (half)(select(_1006, 1.0f, _307));
      _1014 = (half)(select(_1006, 1.0f, _308));
      _1015 = (half)(select(_1006, 1.0f, _309));
      _1016 = _1000;
      _1017 = _989;
    } else {
      _1011 = (half)(select(_977, 0.0f, _938));
      _1012 = _280;
      _1013 = _307;
      _1014 = _308;
      _1015 = _309;
      _1016 = 0.0f;
      _1017 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1013), float(_1014), float(_1015));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1013 = half(_rndx_fscColor.x);
      _1014 = half(_rndx_fscColor.y);
      _1015 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1018 = _942 & -2;
    _1019 = (_1018 == 66);
    _1020 = (_942 == 53);
    _1021 = _1020 || _1019;
    _1022 = -0.0f - _424;
    _1023 = -0.0f - _425;
    _1024 = -0.0f - _426;
    _1025 = dot(float3(_1022, _1023, _1024), float3(_376, _377, _378));
    if (_1021) {
      _1029 = abs(_1025);
    } else {
      _1029 = _1025;
    }
    _1030 = saturate(_1029);  // [sem: _1029_sat]
    _1031 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1032 = (_1031 == 0);
    if (_1032) {
      if ((uint)_120 > (uint)51) {
        if (!(((_118.x & 125) == 105) || ((uint)_120 < (uint)68))) {
          _1052 = (_120 == 98);
        } else {
          _1052 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              _1052 = (_120 == 98);
            } else {
              _1052 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              _1052 = (_120 == 98);
            } else {
              _1052 = true;
            }
          }
        } else {
          _1052 = (_120 == 98);
        }
      }
    } else {
      _1052 = true;
    }
    [branch]
    if (_982) {
      _1061 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1061 = _115.x;
    }
    _1089 = mad((_projToPrevProj[3].z), _1061, mad((_projToPrevProj[3].y), _382, ((_projToPrevProj[3].x) * _380))) + (_projToPrevProj[3].w);
    if (_1052) {
      _1096 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1102 = (_1096.x * 2.0f);
      _1103 = (_1096.y * 2.0f);
    } else {
      _1102 = (((mad((_projToPrevProj[0].z), _1061, mad((_projToPrevProj[0].y), _382, ((_projToPrevProj[0].x) * _380))) + (_projToPrevProj[0].w)) / _1089) - _380);
      _1103 = (((mad((_projToPrevProj[1].z), _1061, mad((_projToPrevProj[1].y), _382, ((_projToPrevProj[1].x) * _380))) + (_projToPrevProj[1].w)) / _1089) - _382);
    }
    _1107 = _nearFarProj.x / max(1e-07f, _1061);
    _1108 = _1102 * 0.5f;
    _1109 = _1103 * 0.5f;
    _1110 = _1108 + _112;
    _1111 = _113 - _1109;
    _1119 = select((((_1110 < 0.0f) || (_1110 > 1.0f)) || ((_1111 < 0.0f) || (_1111 > 1.0f))), 1.0f, 0.0f);
    _1125 = (_bufferSizeAndInvSize.x * _1110) + -0.5f;
    _1126 = (_bufferSizeAndInvSize.y * _1111) + -0.5f;
    _1129 = (int)(floor(_1125));
    _1130 = (int)(floor(_1126));
    _1131 = (float)((int)(_1129));
    _1132 = (float)((int)(_1130));
    _1137 = (_1131 + 0.5f) * _bufferSizeAndInvSize.z;
    _1138 = (_1132 + 0.5f) * _bufferSizeAndInvSize.w;
    _1141 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1137, _1138));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1164 = mad(((uint)((uint)(_1141.w)) >> 24), 16777216, mad(((uint)((uint)(_1141.z)) >> 24), 65536, mad(((uint)((uint)(_1141.y)) >> 24), 256, ((uint)((uint)(_1141.x)) >> 24))));
    if (_1032) {
      if ((uint)_120 > (uint)51) {
        if (!((_120 == 98) || (((_118.x & 125) == 105) || ((uint)_120 < (uint)68)))) {
          _1194 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1194 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              _1194 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1194 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              _1194 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1194 = 0.0f;
            }
          }
        } else {
          _1194 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1194 = 0.0f;
    }
    _1202 = _screenPercentage.x * 2.0f;
    _1203 = _1202 * abs(_112 + -0.5f);
    _1204 = _screenPercentage.y * 2.0f;
    _1205 = _1204 * abs(_113 + -0.5f);
    _1209 = sqrt(dot(float2(_1203, _1205), float2(_1203, _1205)) + 1.0f) * _1107;
    _1226 = _1202 * abs(_1110 + -0.5f);
    _1227 = _1204 * abs(_1111 + -0.5f);
    _1230 = sqrt(dot(float2(_1226, _1227), float2(_1226, _1227)) + 1.0f);
    _1245 = _367 || ((uint)((int)(_942) + (int)(-97)) < (uint)2);
    _1247 = _1107 * _1107;
    _1249 = (_1247 * select(_1245, 0.5f, 0.2f)) + 1.0f;
    _1253 = ((uint)((int)(_942) + (int)(-52)) < (uint)16);
    if (_1253) {
      _1272 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1272 = 50.0f;
    }
    _1280 = select(_1253, 0.0f, ((max(0.0f, (_1107 + -1.0f)) * 0.1f) * _temporalReprojectionParams.y));
    _1285 = max(0.0f, (abs(_1209 - (_1230 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1141.x & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
    _1286 = max(0.0f, (abs(_1209 - (_1230 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1141.y & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
    _1287 = max(0.0f, (abs(_1209 - (_1230 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1141.z & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
    _1288 = max(0.0f, (abs(_1209 - (_1230 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1141.w & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
    _1289 = _1285 * _1285;
    _1290 = _1286 * _1286;
    _1291 = _1287 * _1287;
    _1292 = _1288 * _1288;
    _1294 = (-1.442695f / ((_1247 * 0.1f) + 1.0f)) * select(_1245, 0.2f, _1272);
    _1307 = select((_1289 > _1249), 0.0f, exp2(_1289 * _1294));
    _1308 = select((_1290 > _1249), 0.0f, exp2(_1290 * _1294));
    _1309 = select((_1291 > _1249), 0.0f, exp2(_1291 * _1294));
    _1310 = select((_1292 > _1249), 0.0f, exp2(_1292 * _1294));
    if (!_982) {
      _1312 = _1164 & 127;
      _1313 = _1164 & 32512;
      _1314 = _1164 & 8323072;
      _1315 = _1164 & 2130706432;
      _1337 = ((uint)((int)(_1312) + (int)(-52)) < (uint)16);
      _1339 = ((uint)((uint)(_1164)) >> 8) & 127;
      _1341 = ((uint)((int)(_1339) + (int)(-52)) < (uint)16);
      _1343 = ((uint)((uint)(_1164)) >> 16) & 127;
      _1345 = ((uint)((int)(_1343) + (int)(-52)) < (uint)16);
      _1347 = ((uint)((uint)(_1164)) >> 24) & 127;
      _1349 = ((uint)((int)(_1347) + (int)(-52)) < (uint)16);
      _1362 = ((uint)((int)(_120) + (int)(-52)) < (uint)16);
      _1364 = (_1031 != 0) || _1362;
      _1373 = (_942 == 6);
      _1395 = ((uint)((int)(_942) + (int)(-105)) < (uint)3);
      _1453 = (_1307 * ((float)((bool)((_429 || ((_1312 != 53) && ((_1164 & 126) != 66))) && (!((_1364 ^ (((_1164 & 128) != 0) || _1337)) || ((_1373 ^ (_1312 == 6)) || ((_1362 ^ _1337) || (_1395 ^ ((_1312 == 107) || ((uint)((int)(_1312) + (int)(-105)) < (uint)2)))))))))));
      _1454 = (_1308 * ((float)((bool)((_429 || ((_1313 != 13568) && ((_1164 & 32256) != 16896))) && (!((_1364 ^ (((_1164 & 32768) != 0) || _1341)) || ((_1373 ^ (_1313 == 1536)) || ((_1362 ^ _1341) || (_1395 ^ (((_1164 & 32000) == 26880) || (_1313 == 27136)))))))))));
      _1455 = (_1309 * ((float)((bool)((_429 || ((_1314 != 3473408) && ((_1164 & 8257536) != 4325376))) && (!((_1364 ^ (((_1164 & 8388608) != 0) || _1345)) || ((_1373 ^ (_1314 == 393216)) || ((_1362 ^ _1345) || (_1395 ^ (((_1164 & 8192000) == 6881280) || (_1314 == 6946816)))))))))));
      _1456 = (_1310 * ((float)((bool)((_429 || ((_1315 != 889192448) && ((_1164 & 2113929216) != 1107296256))) && (!((_1364 ^ (((int)_1164 < (int)0) || _1349)) || ((_1373 ^ (_1315 == 100663296)) || ((_1362 ^ _1349) || (_1395 ^ (((_1164 & 2097152000) == 1761607680) || (_1315 == 1778384896)))))))))));
      _1457 = ((int)(uint)((int)(((_1315 == 671088640) || ((uint)((int)(_1347) + (int)(-12)) < (uint)9)) || (((_1314 == 2621440) || ((uint)((int)(_1343) + (int)(-12)) < (uint)9)) || (((_1312 == 40) || ((uint)((int)(_1312) + (int)(-12)) < (uint)9)) || ((_1313 == 10240) || ((uint)((int)(_1339) + (int)(-12)) < (uint)9)))))));
    } else {
      _1453 = _1307;
      _1454 = _1308;
      _1455 = _1309;
      _1456 = _1310;
      _1457 = 0;
    }
    _1459 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1137, _1138));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1478 = min(1.0f, ((((float)((uint)((uint)(_1459.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1479 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1480 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1482 = rsqrt(dot(float3(_1478, _1479, _1480), float3(_1478, _1479, _1480)));  // [sem: invLength]
    _1487 = saturate(dot(float3(_376, _377, _378), float3((_1482 * _1478), (_1482 * _1479), (_1482 * _1480))));  // [sem: expr_sat]
    _1502 = min(1.0f, ((((float)((uint)((uint)(_1459.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1503 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1504 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1506 = rsqrt(dot(float3(_1502, _1503, _1504), float3(_1502, _1503, _1504)));  // [sem: invLength]
    _1511 = saturate(dot(float3(_376, _377, _378), float3((_1506 * _1502), (_1506 * _1503), (_1506 * _1504))));  // [sem: expr_sat]
    _1526 = min(1.0f, ((((float)((uint)((uint)(_1459.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1527 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1528 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1530 = rsqrt(dot(float3(_1526, _1527, _1528), float3(_1526, _1527, _1528)));  // [sem: invLength]
    _1535 = saturate(dot(float3(_376, _377, _378), float3((_1530 * _1526), (_1530 * _1527), (_1530 * _1528))));  // [sem: expr_sat]
    _1550 = min(1.0f, ((((float)((uint)((uint)(_1459.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1551 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1552 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1554 = rsqrt(dot(float3(_1550, _1551, _1552), float3(_1550, _1551, _1552)));  // [sem: invLength]
    _1559 = saturate(dot(float3(_376, _377, _378), float3((_1554 * _1550), (_1554 * _1551), (_1554 * _1552))));  // [sem: expr_sat]
    _1562 = select((_1020 || (_1019 || _1245)), 0.01f, 1.0f);
    _1579 = _1125 - _1131;
    _1580 = _1126 - _1132;
    _1581 = 1.0f - _1579;
    _1582 = 1.0f - _1580;
    _1587 = (_1581 * _1580) * _1453;
    _1589 = (_1580 * _1579) * _1454;
    _1591 = (_1582 * _1579) * _1455;
    _1593 = (_1582 * _1581) * _1456;
    _1595 = saturate(select(_982, 1.0f, (pow(_1535, _1562))) * _1587);  // [sem: expr_sat]
    _1596 = saturate(select(_982, 1.0f, (pow(_1559, _1562))) * _1589);  // [sem: expr_sat]
    _1597 = saturate(select(_982, 1.0f, (pow(_1511, _1562))) * _1591);  // [sem: expr_sat]
    _1598 = saturate(select(_982, 1.0f, (pow(_1487, _1562))) * _1593);  // [sem: expr_sat]
    _1601 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1602 = WaveReadLaneFirst(_1601);
    [branch]
    if (!(_1602 == 0)) {
      _1610 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _1612 = (uint)((uint)(_1610)) >> 2;
      if (!(_1610 == 0)) {
        _1620 = max((saturate(dot(float3(_952, _953, _954), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1119);
        _1621 = _1612;
      } else {
        _1620 = _1119;
        _1621 = _1612;
      }
    } else {
      _1620 = _1119;
      _1621 = 0;
    }
    // [sem: expr_sat]
    _1631 = saturate(max(_1620, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _1632 = (uint)((uint)(_1130)) + (uint)(1);
    half4 _1634 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1129, _1632, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1639 = (uint)((uint)(_1129)) + (uint)(1);
    half4 _1640 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1639, _1632, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1645 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1639, _1130, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1650 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1129, _1130, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1655 = dot(float4(_1595, _1596, _1597, _1598), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1664 = saturate(dot(float4(_1595, _1596, _1597, _1598), float4(float(_1634.w), float(_1640.w), float(_1645.w), float(_1650.w))) * (1.0f / max(1.0f, _1655)));
    _1669 = sqrt((_1103 * _1103) + (_1102 * _1102)) * 50.0f;
    if (_1253) {
      _1678 = saturate(1.0f - _1669);  // [sem: expr_sat]
    } else {
      _1678 = (1.0f - (saturate(_1669) * 0.5f));  // [sem: expr_sat]
    }
    _1682 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _1683 = (_942 == 24);
    _1684 = select(_1683, 1.0f, _1664);
    _1687 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1692 = saturate(_1687.w);  // [sem: expr_sat]
    _1695 = 1.0f / max(1e-06f, _1655);
    _1697 = _1695 * _1595;
    _1698 = _1695 * _1596;
    _1699 = _1695 * _1597;
    _1700 = _1695 * _1598;
    if (!((_1695 * _1655) == 0.0f)) {
      // [sem: expr_sat]
      _1718 = saturate(saturate(max(_1631, (1.0f / ((min(31.0f, ((_1678 * 15.0f) * _1682)) * saturate((_1684 * _1684) * 4.0f)) + 1.0f))) + _renderParams.z));
    } else {
      _1718 = 1.0f;  // [sem: expr_sat]
    }
    _1760 = 1.0f / _exposure4.x;
    _1777 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1700 * float(_1650.x)) + ((_1699 * float(_1645.x)) + ((_1697 * float(_1634.x)) + (_1698 * float(_1640.x))))))) * _exposure4.y)))));
    _1778 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1700 * float(_1650.y)) + ((_1699 * float(_1645.y)) + ((_1697 * float(_1634.y)) + (_1698 * float(_1640.y))))))) * _exposure4.y)))));
    _1779 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1700 * float(_1650.z)) + ((_1699 * float(_1645.z)) + ((_1697 * float(_1634.z)) + (_1698 * float(_1640.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1019) {
        _1810 = _1777;
        _1811 = _1778;
        _1812 = _1779;
        _1813 = _1718;
        _1817 = _1810;
        _1818 = _1811;
        _1819 = _1812;
        _1820 = _1813;
        _1821 = saturate(_1664 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1020) {
          _1784 = dot(float3(_1777, _1778, _1779), float3(0.212671f, 0.71516f, 0.072169f));
          _1800 = ((min(_1784, _1687.y) / max(1e-06f, _1784)) * _1692) + saturate(1.0f - _1692);
          _1805 = saturate(((_1692 * 0.5f) * saturate(((_1687.x - _1784) * 2.0f) / max(1e-06f, _1687.x))) + _1718);  // [sem: expr_sat]
          _1806 = (_1800 * _1777);
          _1807 = (_1800 * _1778);
          _1808 = (_1800 * _1779);
        } else {
          _1805 = _1718;  // [sem: expr_sat]
          _1806 = _1777;
          _1807 = _1778;
          _1808 = _1779;
        }
        if (!_1683) {
          _1810 = _1806;
          _1811 = _1807;
          _1812 = _1808;
          _1813 = _1805;
          _1817 = _1810;
          _1818 = _1811;
          _1819 = _1812;
          _1820 = _1813;
          _1821 = saturate(_1664 + 0.0625f);  // [sem: expr_sat]
        } else {
          _1817 = _1806;
          _1818 = _1807;
          _1819 = _1808;
          _1820 = _1805;
          _1821 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _1805 = _1718;  // [sem: expr_sat]
      _1806 = _1777;
      _1807 = _1778;
      _1808 = _1779;
      if (!_1683) {
        _1810 = _1806;
        _1811 = _1807;
        _1812 = _1808;
        _1813 = _1805;
        _1817 = _1810;
        _1818 = _1811;
        _1819 = _1812;
        _1820 = _1813;
        _1821 = saturate(_1664 + 0.0625f);  // [sem: expr_sat]
      } else {
        _1817 = _1806;
        _1818 = _1807;
        _1819 = _1808;
        _1820 = _1805;
        _1821 = 0.0f;  // [sem: expr_sat]
      }
    }
    _1828 = (_1820 * (_952 - _1817)) + _1817;
    _1829 = (_1820 * (_953 - _1818)) + _1818;
    _1830 = (_1820 * (_954 - _1819)) + _1819;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_1828)), (half)(half(_1829)), (half)(half(_1830)), (half)(half(_1821)));
    _1837 = float(_1013);
    _1838 = float(_1014);
    _1839 = float(_1015);
    if (_942 == 52) {
      _1846 = saturate(((_1838 + _1837) + _1839) * 1.2f);  // [sem: expr_sat]
    } else {
      _1846 = 1.0f;  // [sem: expr_sat]
    }
    _1847 = float(_1011);
    _1853 = (0.7f / min(max(max(max(_1837, _1838), _1839), 0.01f), 0.7f)) * _1846;
    _1863 = (((_1853 * _1837) + -0.04f) * _1847) + 0.04f;
    _1864 = (((_1853 * _1838) + -0.04f) * _1847) + 0.04f;
    _1865 = (((_1853 * _1839) + -0.04f) * _1847) + 0.04f;
    _1867 = select(_982, 1.0f, float(_956.y));
    if (!_982) {
      _1872 = (half)(saturate((half)(1.0h - (half)(_956.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1872 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1873 = float(_1872);
    _1877 = (_942 == 98) || (_1018 == 96);
    if (!_1877) {
      bool __branch_chain_1878;
      if ((uint)((int)(_942) + (int)(-105)) < (uint)2) {
        _1885 = _188;
        __branch_chain_1878 = true;
      } else {
        if (!((uint)((int)(_942) + (int)(-11)) < (uint)9)) {
          _1885 = false;
          __branch_chain_1878 = true;
        } else {
          _1928 = 0.0h;
          _1929 = _942;
          _1930 = 0.0f;
          _1931 = 0.0f;
          _1932 = 0.0f;
          __branch_chain_1878 = false;
        }
      }
      if (__branch_chain_1878) {
        _1887 = (_942 == 107) || _1885;
        _1890 = select(_1887, 0.0f, _1011);
        if (_1887 || (!_976)) {
          if (!(_942 == 33)) {
            if (_942 == 54) {
              if (!((((int)((uint)((_449 * 255.0f) + 0.5f))) & 112) == 0)) {
                _1913 = (uint)((_449 * 255.0f) + 0.5f);
                _1915 = ((uint)((uint)(_1913)) >> 4) & 7;
                if (!(_1915 == 0)) {
                  _1922 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1915) + (int)(1)))];
                  _1928 = _1890;
                  _1929 = _942;
                  _1930 = min((1.0f - _1922.y), _1922.x);
                  _1931 = (((float)((uint)((uint)(_1913 & 15)))) * 0.06666667f);
                  _1932 = _1922.x;
                } else {
                  _1928 = _1890;
                  _1929 = _942;
                  _1930 = 0.0f;
                  _1931 = 0.0f;
                  _1932 = 0.0f;
                }
              } else {
                _1928 = _1890;
                _1929 = 52;
                _1930 = 0.0f;
                _1931 = 0.0f;
                _1932 = 0.0f;
              }
            } else {
              if (_942 == 55) {
                _1928 = _1890;
                _1929 = select(((((int)((uint)((_449 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _1930 = 0.0f;
                _1931 = 0.0f;
                _1932 = 0.0f;
              } else {
                _1928 = _1890;
                _1929 = _942;
                _1930 = 0.0f;
                _1931 = 0.0f;
                _1932 = 0.0f;
              }
            }
          } else {
            _1913 = (uint)((_449 * 255.0f) + 0.5f);
            _1915 = ((uint)((uint)(_1913)) >> 4) & 7;
            if (!(_1915 == 0)) {
              _1922 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1915) + (int)(1)))];
              _1928 = _1890;
              _1929 = _942;
              _1930 = min((1.0f - _1922.y), _1922.x);
              _1931 = (((float)((uint)((uint)(_1913 & 15)))) * 0.06666667f);
              _1932 = _1922.x;
            } else {
              _1928 = _1890;
              _1929 = _942;
              _1930 = 0.0f;
              _1931 = 0.0f;
              _1932 = 0.0f;
            }
          }
        } else {
          _1928 = 0.0h;
          _1929 = 65;
          _1930 = 0.0f;
          _1931 = 0.0f;
          _1932 = 0.0f;
        }
      }
    } else {
      _1928 = 0.0h;
      _1929 = _942;
      _1930 = 0.0f;
      _1931 = 0.0f;
      _1932 = 0.0f;
    }
    _1933 = float(_1012);
    _1934 = max(0.1f, _1933);
    _1938 = (_421 * _421) + (_419 * _419);
    _1941 = sqrt(_1938 + (_420 * _420)) * 2.0f;
    [branch]
    if (_1012 < 0.099975586h) {
      _1950 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _1950 = min(1000.0f, _1941);
    }
    _1954 = _nearFarProj.x / (_1950 + _124);
    _1972 = mad((_projToPrevProj[0].y), _382, ((_projToPrevProj[0].x) * _380));
    _1976 = mad((_projToPrevProj[1].y), _382, ((_projToPrevProj[1].x) * _380));
    _1980 = mad((_projToPrevProj[3].y), _382, ((_projToPrevProj[3].x) * _380));
    _1982 = mad((_projToPrevProj[3].z), _1954, _1980) + (_projToPrevProj[3].w);
    _1990 = mad((_projToPrevProj[3].z), _115.x, _1980) + (_projToPrevProj[3].w);
    _1991 = (mad((_projToPrevProj[0].z), _115.x, _1972) + (_projToPrevProj[0].w)) / _1990;
    _1992 = (mad((_projToPrevProj[1].z), _115.x, _1976) + (_projToPrevProj[1].w)) / _1990;
    _1993 = _1991 - _380;
    _1994 = _1992 - _382;
    _1995 = ((mad((_projToPrevProj[0].z), _1954, _1972) + (_projToPrevProj[0].w)) / _1982) - _1991;
    _1996 = ((mad((_projToPrevProj[1].z), _1954, _1976) + (_projToPrevProj[1].w)) / _1982) - _1992;
    _2005 = _1929 & -2;
    _2008 = (_1929 == 29);
    _2010 = select((_2008 || ((_2005 == 24) || (_renderParams.y > 0.0f))), 1.0f, _1867);
    _2011 = _2010 * _353.x;
    _2012 = _2010 * _353.y;
    _2013 = _2010 * _353.z;
    _2014 = float(_1928);
    _2019 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2045 = saturate(saturate(1.0f - (((_2014 * _124) / max(0.001f, _1030)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2019 * 0.075f)) + max(0.02f, _1933)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2014) * 0.75f)));
    if (_1929 == 64) {
      _2054 = ((saturate(_124 * 0.25f) * (_2045 + -0.39990234f)) + 0.39990234f);
    } else {
      _2054 = _2045;
    }
    _2056 = (_2019 * 16.0f) + 16.0f;
    _2062 = select((_2019 > 1.0f), 0.0f, saturate((1.0f / _2056) * (_124 - _2056)));
    if (_1929 == 105) {
      _2073 = 1.0f;
      _2077 = select((_1929 == 65), 0.0f, _2073);
    } else {
      if (!((uint)(_1929 & 24) > (uint)23)) {
        _2073 = select((_1929 == 107), 1.0f, ((_2062 + _2054) - (_2062 * _2054)));
        _2077 = select((_1929 == 65), 0.0f, _2073);
      } else {
        _2077 = 0.0f;
      }
    }
    _2083 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2087 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2077) * _2083)) * saturate(sqrt((_1996 * _1996) + (_1995 * _1995)));
    if ((uint)_1929 > (uint)51) {
      if ((uint)_1929 < (uint)68) {
        if ((_1929 == 53) || (_2005 == 66)) {
          _2101 = max(0.9f, _1934);
        } else {
          _2101 = _1934;
        }
      } else {
        _2101 = _1934;
      }
    } else {
      if (_2005 == 66) {
        _2101 = max(0.9f, _1934);
      } else {
        _2101 = _1934;
      }
    }
    _2102 = _2101 * _2101;
    _2103 = _2102 * _2102;
    _2116 = (((_2103 * _1535) - _1535) * _1535) + 1.0f;
    _2117 = (((_2103 * _1559) - _1559) * _1559) + 1.0f;
    _2118 = (((_2103 * _1511) - _1511) * _1511) + 1.0f;
    _2119 = (((_2103 * _1487) - _1487) * _1487) + 1.0f;
    _2136 = select(_2008, 1.0f, saturate((_2103 / (_2116 * _2116)) * _1535));
    _2137 = select(_2008, 1.0f, saturate((_2103 / (_2117 * _2117)) * _1559));
    _2138 = select(_2008, 1.0f, saturate((_2103 / (_2118 * _2118)) * _1511));
    _2139 = select(_2008, 1.0f, saturate((_2103 / (_2119 * _2119)) * _1487));
    _2159 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1639, _1632, 0))).x) * saturate(_1589)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1129, _1632, 0))).x) * saturate(_1587))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1639, _1130, 0))).x) * saturate(_1591))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1129, _1130, 0))).x) * saturate(_1593));
    _2175 = exp2(log2(saturate(max(((1.0f - _1934) * 0.75f), (1.0f - _1030)))) * 0.1f);
    _2177 = (_1934 * _1934) + 1.001f;
    _2193 = select(_2008, 1.0f, saturate((_1682 * _1682) * exp2(((((_2087 * 40.0f) * ((_2175 + _2177) / (_2177 - _2175))) + 1.0f) * 0.5f) * log2(saturate(_1934 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_1929)) + (uint)(-12))) < (uint)9) || ((_1457 != 0) || (_1929 == 40))) {
      _2207 = ((saturate(_124 * 0.005f) * (_2193 + -1.0f)) + 1.0f);
      _2208 = false;
      _2209 = max(0.25f, _2159);
    } else {
      _2207 = _2193;
      _2208 = true;
      _2209 = _2159;
    }
    _2210 = _1102 - _1993;
    _2211 = _1103 - _1994;
    _2213 = ((uint)((int)((uint)((uint)(_1929)) + (uint)(-52))) < (uint)16);
    if (_2213 || (_1052 && _2208)) {
      _2226 = (31.0f - (saturate(sqrt((_2211 * _2211) + (_2210 * _2210)) * 200.0f) * 24.0f));
    } else {
      _2226 = 63.0f;
    }
    _2231 = (_1934 * 3.0f) * saturate(1.0f - (_2087 * 20.0f));
    if (_2213) {
      _2235 = max(3.0f, _2231);
    } else {
      _2235 = _2231;
    }
    if (_renderParams.z > 0.0f) {
      _2252 = saturate((_2087 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2252 = 0.0f;  // [sem: expr_sat]
    }
    _2253 = max(max(saturate(_1631), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2235, ((_2209 * _2207) * _2226)) + 1.0f)))))), _2252);
    _2255 = ((uint)(_1929 & 24) > (uint)23);
    [branch]
    if (_2255) {
      _2266 = (_bufferSizeAndInvSize.x * ((_1993 * 0.5f) + _112)) + -0.5f;
      _2267 = (_bufferSizeAndInvSize.y * (_113 - (_1994 * 0.5f))) + -0.5f;
      _2270 = (int)(floor(_2266));
      _2271 = (int)(floor(_2267));
      _2272 = (float)((int)(_2270));
      _2273 = (float)((int)(_2271));
      _2274 = _2266 - _2272;
      _2275 = _2267 - _2273;
      _2276 = 1.0f - _2274;
      _2277 = 1.0f - _2275;
      _2278 = _2277 * _2276;
      _2279 = _2277 * _2274;
      _2280 = _2276 * _2275;
      _2281 = _2275 * _2274;
      [branch]
      if (_2008) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2303 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2272 + 0.5f) * _bufferSizeAndInvSize.z), ((_2273 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2310 = mad(_2303.w, 16777216, mad(_2303.z, 65536, mad(_2303.y, 256, _2303.x)));
        // [sem: expr_sat]
        _2339 = saturate(((float)((bool)(((uint)(_2310 & 24) > (uint)23) && ((_2310 & 127) != 24)))) * saturate((_2136 * _1453) * _2280));
        // [sem: expr_sat]
        _2340 = saturate(((float)((bool)(((uint)(_2310 & 6144) > (uint)5888) && ((_2310 & 32512) != 6144)))) * saturate((_2137 * _1454) * _2281));
        // [sem: expr_sat]
        _2341 = saturate(((float)((bool)(((uint)(_2310 & 1572864) > (uint)1507328) && ((_2310 & 8323072) != 1572864)))) * saturate((_2138 * _1455) * _2279));
        // [sem: expr_sat]
        _2342 = saturate(((float)((bool)(((uint)(_2310 & 402653184) > (uint)385875968) && ((_2310 & 2130706432) != 402653184)))) * saturate((_2139 * _1456) * _2278));
        _2367 = max(saturate(min(max(((_1017 / (((_124 * _124) * 0.005f) + 1.0f)) + (_2087 * 500.0f)), 0.03125f), 0.5f) + _2253), saturate(1.0f - dot(float4(_2339, _2340, _2341, _2342), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2368 = _2270;
        _2369 = _2271;
        _2370 = _2339;  // [sem: expr_sat]
        _2371 = _2340;  // [sem: expr_sat]
        _2372 = _2341;  // [sem: expr_sat]
        _2373 = _2342;  // [sem: expr_sat]
      } else {
        _2367 = (saturate((sqrt((_1994 * _1994) + (_1993 * _1993)) * 50.0f) + 0.125f) * 0.875f);
        _2368 = _2270;
        _2369 = _2271;
        _2370 = _2280;  // [sem: expr_sat]
        _2371 = _2281;  // [sem: expr_sat]
        _2372 = _2279;  // [sem: expr_sat]
        _2373 = _2278;  // [sem: expr_sat]
      }
    } else {
      _2367 = _2253;
      _2368 = _1129;
      _2369 = _1130;
      _2370 = saturate(_2136 * _1587);  // [sem: expr_sat]
      _2371 = saturate(_2137 * _1589);  // [sem: expr_sat]
      _2372 = saturate(_2138 * _1591);  // [sem: expr_sat]
      _2373 = saturate(_2139 * _1593);  // [sem: expr_sat]
    }
    _2374 = (uint)((uint)(_2369)) + (uint)(1);
    half4 _2376 = __3__36__0__0__g_specularResultPrev.Load(int3(_2368, _2374, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2389 = (uint)((uint)(_2368)) + (uint)(1);
    half4 _2390 = __3__36__0__0__g_specularResultPrev.Load(int3(_2389, _2374, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _2407 = __3__36__0__0__g_specularResultPrev.Load(int3(_2389, _2369, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _2424 = __3__36__0__0__g_specularResultPrev.Load(int3(_2368, _2369, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2453 = 1.0f / max(((_2083 * 0.000999f) + 1e-06f), dot(float4(_2370, _2371, _2372, _2373), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2455 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2376.x) * _2370) + (float(_2390.x) * _2371)) + (float(_2407.x) * _2372)) + (float(_2424.x) * _2373)))) * _2453);
    _2457 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2376.y) * _2370) + (float(_2390.y) * _2371)) + (float(_2407.y) * _2372)) + (float(_2424.y) * _2373)))) * _2453);
    _2459 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2376.z) * _2370) + (float(_2390.z) * _2371)) + (float(_2407.z) * _2372)) + (float(_2424.z) * _2373)))) * _2453);
    _2460 = _2453 * min(0.0f, (-0.0f - ((((float(_2376.w) * _2370) + (float(_2390.w) * _2371)) + (float(_2407.w) * _2372)) + (float(_2424.w) * _2373))));
    _2469 = max(_2367, select(_2213, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1867) - _1873) * 2.0f))) * 0.25f)));
    if ((_1929 != 53) && ((_2005 != 66) && (_renderParams.y == 0.0f))) {
      _2476 = dot(float3(_2455, _2457, _2459), float3(0.212671f, 0.71516f, 0.072169f));
      _2477 = dot(float3(_2011, _2012, _2013), float3(0.212671f, 0.71516f, 0.072169f));
      _2479 = 1.0f / max(1e-06f, _2477);
      _2486 = ((min(_2476, _1687.z) / max(1e-09f, _2476)) * _1692) + saturate(1.0f - _1692);
      _2518 = max(max(max(_2469, ((_1692 * 0.5f) * saturate((((_1933 * 1000.0f) * _2087) * ((float(1.0h / ((half)(8.0h - ((half)(_1012 * 7.0h))))) * _1687.z) - _2476)) / max(1e-06f, _1687.z)))), (saturate(((_2476 - _2477) * _2087) * _2479) * 0.875f)), (saturate((_2476 - (_2477 * 4.0f)) * _2479) * 0.25f));
      _2519 = (_2486 * _2455);
      _2520 = (_2486 * _2457);
      _2521 = (_2486 * _2459);
    } else {
      _2518 = _2469;
      _2519 = _2455;
      _2520 = _2457;
      _2521 = _2459;
    }
    _2529 = saturate(max(min(0.875f, _2518), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _2530 = _2519 * _exposure4.y;
    _2531 = _2520 * _exposure4.y;
    _2532 = _2521 * _exposure4.y;
    _2545 = ((max(0.001f, _1873) + _2460) * _2529) - _2460;
    _2555 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2529 * (_2011 - _2530)) + _2530))));
    _2556 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2529 * (_2012 - _2531)) + _2531))));
    _2557 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2529 * (_2013 - _2532)) + _2532))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_2555)), (half)(half(_2556)), (half)(half(_2557)), (half)(half(_2545)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2209 * 0.984375f) + 0.015625f);
    _2567 = select(_2255, 0.0f, _2545);
    _2572 = float(half(lerp(_2567, 1.0f, _1933)));
    _2573 = (_2005 == 64);
    _2575 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_2573)) & _2575) == 0) {
      _2592 = saturate(exp2((_2572 * _2572) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2592 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _448), 1.0f);  // [sem: expr_sat]
    }
    _2595 = (_cavityParams.x == 0.0f);
    _2596 = select(_2595, 1.0f, _2592);
    _2597 = float(_207);
    _2598 = float(_208);
    _2599 = float(_209);
    if (_2573) {
      _2605 = (_2596 * _1863);
      _2606 = (_2596 * _1864);
      _2607 = (_2596 * _1865);
    } else {
      _2605 = _1863;
      _2606 = _1864;
      _2607 = _1865;
    }
    _2609 = _1837 * 0.875f;
    _2610 = _1838 * 0.875f;
    _2611 = _1839 * 0.875f;
    if (!(_1929 == 37)) {
      _2613 = (_1929 == 55);
      _2614 = select(_2613, _2609, _2605);
      _2615 = select(_2613, _2610, _2606);
      _2616 = select(_2613, _2611, _2607);
      if ((_1929 == 53) || (_2005 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2631 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_939, _940, _941), float3(_424, _425, _426)))))), (1.0f - max(0.75f, (_2572 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2637 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2572)), 0.0f);
        _2644 = ((_2637.x - _2631.x) * _937) + _2631.x;
        _2645 = ((_2637.y - _2631.y) * _937) + _2631.y;
        _2647 = (_2644 * 0.01f) + _2645;
        _2814 = _2644;
        _2815 = _2645;
        _2816 = _2647;
        _2817 = _2647;
        _2818 = _2647;
      } else {
        if ((uint)((int)((uint)((uint)(_1929)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2598) > 0.99f)) {
            _2655 = -0.0f - _2599;
            _2657 = rsqrt(dot(float3(_2655, 0.0f, _2597), float3(_2655, 0.0f, _2597)));  // [sem: invLength]
            _2661 = (_2657 * _2655);
            _2662 = (_2657 * _2597);
          } else {
            _2661 = 1.0f;
            _2662 = 0.0f;
          }
          _2664 = -0.0f - (_2598 * _2662);
          _2667 = (_2662 * _2597) - (_2661 * _2599);
          _2668 = _2661 * _2598;
          _2670 = rsqrt(dot(float3(_2664, _2667, _2668), float3(_2664, _2667, _2668)));  // [sem: invLength]
          _2678 = _viewPos.x + _419;
          _2679 = _viewPos.y + _420;
          _2680 = _viewPos.z + _421;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2685 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2661, 0.0f, _2662), float3(_2678, _2679, _2680)), dot(float3((_2670 * _2664), (_2667 * _2670), (_2670 * _2668)), float3(_2678, _2679, _2680))), 0.0f);
          _2689 = _2685.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2690 = _2685.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2691 = _2685.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2693 = rsqrt(dot(float3(_2689, _2690, _2691), float3(_2689, _2690, _2691)));  // [sem: invLength]
          _2697 = (_2689 * _2693) + _376;
          _2698 = (_2690 * _2693) + _377;
          _2699 = (_2691 * _2693) + _378;
          _2701 = rsqrt(dot(float3(_2697, _2698, _2699), float3(_2697, _2698, _2699)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2714 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2572)), 0.0f);
          _2721 = _2714.y + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3((_2697 * _2701), (_2698 * _2701), (_2699 * _2701))))) * 32.0f) * 2.5f);
          _2814 = _2714.x;
          _2815 = _2714.y;
          _2816 = (_2721 + (_2714.x * _2614));
          _2817 = (_2721 + (_2714.x * _2615));
          _2818 = (_2721 + (_2714.x * _2616));
        } else {
          _2726 = _2614;
          _2727 = _2615;
          _2728 = _2616;
          if (_2573) {
            if (_1929 == 65) {
              _2797 = _2726;
              _2798 = _2727;
              _2799 = _2728;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2804 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2572)), 0.0f);
              _2814 = _2804.x;
              _2815 = _2804.y;
              _2816 = ((_2804.x * _2797) + _2804.y);
              _2817 = ((_2804.x * _2798) + _2804.y);
              _2818 = ((_2804.x * _2799) + _2804.y);
            } else {
              _2734 = min(0.99f, _1030);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2739 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2734, saturate(1.0f - (_2572 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2744 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2734, saturate(1.0f - (_2572 * 0.47998047f))), 0.0f);
              _2748 = (_2744.x + _2739.x) * 0.5f;
              _2750 = (_2744.y + _2739.y) * 0.5f;
              _2814 = _2748;
              _2815 = _2750;
              _2816 = ((_2748 * _2726) + _2750);
              _2817 = ((_2748 * _2727) + _2750);
              _2818 = ((_2748 * _2728) + _2750);
            }
          } else {
            if ((_1929 == 33) || (_1929 == 54)) {
              _2767 = max(dot(float3(_1837, _1838, _1839), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _2771 = sqrt(_1837) - _2767;
              _2772 = sqrt(_1838) - _2767;
              _2773 = sqrt(_1839) - _2767;
              _2780 = saturate(1.0f - (pow(_1030, 4.0f)));  // [sem: expr_sat]
              _2797 = ((((_2771 * _1930) + _2767) + (_2780 * (_2771 * (_1932 - _1930)))) * _1931);
              _2798 = ((((_2772 * _1930) + _2767) + ((_2772 * (_1932 - _1930)) * _2780)) * _1931);
              _2799 = ((((_2773 * _1930) + _2767) + ((_2773 * (_1932 - _1930)) * _2780)) * _1931);
            } else {
              _2797 = _2726;
              _2798 = _2727;
              _2799 = _2728;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _2804 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2572)), 0.0f);
            _2814 = _2804.x;
            _2815 = _2804.y;
            _2816 = ((_2804.x * _2797) + _2804.y);
            _2817 = ((_2804.x * _2798) + _2804.y);
            _2818 = ((_2804.x * _2799) + _2804.y);
          }
        }
      }
    } else {
      _2726 = _2609;
      _2727 = _2610;
      _2728 = _2611;
      if (_2573) {
        if (_1929 == 65) {
          _2797 = _2726;
          _2798 = _2727;
          _2799 = _2728;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2804 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2572)), 0.0f);
          _2814 = _2804.x;
          _2815 = _2804.y;
          _2816 = ((_2804.x * _2797) + _2804.y);
          _2817 = ((_2804.x * _2798) + _2804.y);
          _2818 = ((_2804.x * _2799) + _2804.y);
        } else {
          _2734 = min(0.99f, _1030);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2739 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2734, saturate(1.0f - (_2572 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2744 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2734, saturate(1.0f - (_2572 * 0.47998047f))), 0.0f);
          _2748 = (_2744.x + _2739.x) * 0.5f;
          _2750 = (_2744.y + _2739.y) * 0.5f;
          _2814 = _2748;
          _2815 = _2750;
          _2816 = ((_2748 * _2726) + _2750);
          _2817 = ((_2748 * _2727) + _2750);
          _2818 = ((_2748 * _2728) + _2750);
        }
      } else {
        if ((_1929 == 33) || (_1929 == 54)) {
          _2767 = max(dot(float3(_1837, _1838, _1839), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2771 = sqrt(_1837) - _2767;
          _2772 = sqrt(_1838) - _2767;
          _2773 = sqrt(_1839) - _2767;
          _2780 = saturate(1.0f - (pow(_1030, 4.0f)));  // [sem: expr_sat]
          _2797 = ((((_2771 * _1930) + _2767) + (_2780 * (_2771 * (_1932 - _1930)))) * _1931);
          _2798 = ((((_2772 * _1930) + _2767) + ((_2772 * (_1932 - _1930)) * _2780)) * _1931);
          _2799 = ((((_2773 * _1930) + _2767) + ((_2773 * (_1932 - _1930)) * _2780)) * _1931);
        } else {
          _2797 = _2726;
          _2798 = _2727;
          _2799 = _2728;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2804 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2572)), 0.0f);
        _2814 = _2804.x;
        _2815 = _2804.y;
        _2816 = ((_2804.x * _2797) + _2804.y);
        _2817 = ((_2804.x * _2798) + _2804.y);
        _2818 = ((_2804.x * _2799) + _2804.y);
      }
    }
    _2821 = select((_2573 || _2255), 1.0f, _2596) * _1760;
    _2828 = _1828 * _1760;
    _2829 = _1829 * _1760;
    _2830 = _1830 * _1760;
    if (_1253 || _982) {
      _3089 = _1011;
      _3090 = _1012;
      _3091 = _1013;
      _3092 = _1014;
      _3093 = _1015;
      _3094 = _2567;
      if (_1021) {
        _3100 = _3094;
        _3101 = _3091;
        _3102 = _3092;
        _3103 = _3093;
        _3104 = _3090;
        _3105 = _3089;
        _3106 = 0.0f;
        _3107 = 0.0f;
        _3108 = 0.0f;
        _3109 = (_2828 * _943);
        _3110 = (_2829 * _944);
        _3111 = (_2830 * _945);
      } else {
        _3100 = _3094;
        _3101 = _3091;
        _3102 = _3092;
        _3103 = _3093;
        _3104 = _3090;
        _3105 = _3089;
        _3106 = _2828;
        _3107 = _2829;
        _3108 = _2830;
        _3109 = 0.0f;
        _3110 = 0.0f;
        _3111 = 0.0f;
      }
    } else {
      if (!((_942 == 6) || ((_1018 == 106) || (((uint)((int)(_942) + (int)(-27)) < (uint)2) || ((_942 == 105) || (_942 == 26)))))) {
        if (!(_942 == 7)) {
          _2851 = exp2(log2(_2567) * (saturate(_124 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2861 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_2845;
          if ((_942 == 15) || ((_1018 == 12) || ((_942 & -4) == 16))) {
            _2880 = false;
            _2881 = true;
            __branch_chain_2845 = true;
          } else {
            if (!((uint)_942 > (uint)10)) {
              _2880 = true;
              _2881 = false;
              __branch_chain_2845 = true;
            } else {
              if ((uint)_942 < (uint)20) {
                _2880 = false;
                _2881 = false;
                __branch_chain_2845 = true;
              } else {
                if (!(_942 == 97)) {
                  _2880 = (_942 != 107);
                  _2881 = false;
                  __branch_chain_2845 = true;
                } else {
                  _3078 = _1847;
                  _3079 = _1933;
                  _3080 = _1837;
                  _3081 = _1838;
                  _3082 = _1839;
                  __branch_chain_2845 = false;
                }
              }
            }
          }
          if (__branch_chain_2845) {
            if (_2861.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_2861.y < 1.0f) {
                  _2891 = (_942 == 36);
                  if (!_2891) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _2913 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _419) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _421) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _2919 = _2913.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2920 = _2913.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2921 = _2913.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2922 = _2913.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2919 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2920 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2921 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2922 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2929 = 1.0f - saturate(((_viewPos.y + _420) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_2929 <= 0.0f)) {
                    _2932 = saturate(_2851);  // [sem: _2851_sat]
                    _2945 = ((_2920 * 0.33951f) + (_2919 * 0.61312f)) + (_2921 * 0.04737f);
                    _2946 = ((_2920 * 0.91636f) + (_2919 * 0.0702f)) + (_2921 * 0.01345f);
                    _2947 = ((_2920 * 0.10958f) + (_2919 * 0.02062f)) + (_2921 * 0.8698f);
                    _2952 = select(_2881, 1.0f, ((float)((bool)(saturate(dot(float3(_376, _377, _378), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _2957 = 1.0f - _2861.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2891) {
                        _2988 = ((((_2957 * 10.0f) * _2922) * _2929) * _2932);
                        _2991 = _2945;
                        _2992 = _2946;
                        _2993 = _2947;
                        _2994 = saturate(_2988);  // [sem: _2988_sat]
                      } else {
                        _2968 = saturate(_2922 + -0.5f);  // [sem: expr_sat]
                        _2991 = _2945;
                        _2992 = _2946;
                        _2993 = _2947;
                        // [sem: _2988_sat]
                        _2994 = ((((_2968 * 2.0f) * max((_2952 * _2861.x), min((_2932 * ((_2861.x * 7.0f) + 3.0f)), (_2968 * 40.0f)))) + (((_2957 * 10.0f) * _2932) * saturate((0.5f - _2922) * 2.0f))) * _2929);
                      }
                    } else {
                      _2986 = ((_2929 * _2922) * _2861.x) * _2952;
                      if (_2891) {
                        _2988 = _2986;
                        _2991 = _2945;
                        _2992 = _2946;
                        _2993 = _2947;
                        _2994 = saturate(_2988);  // [sem: _2988_sat]
                      } else {
                        _2991 = _2945;
                        _2992 = _2946;
                        _2993 = _2947;
                        _2994 = _2986;  // [sem: _2988_sat]
                      }
                    }
                  } else {
                    _2991 = 0.0f;
                    _2992 = 0.0f;
                    _2993 = 0.0f;
                    _2994 = 0.0f;  // [sem: _2988_sat]
                  }
                  _2998 = ((1.0f - _2861.w) * (1.0f - _2861.y)) * _2994;
                  _2999 = (_2998 > 0.0001f);
                  if (_2999) {
                    if (_2881) {
                      _3002 = saturate(_2998);  // [sem: _2998_sat]
                      _3029 = (((sqrt(_2991 * _1837) - _1837) * _3002) + _1837);
                      _3030 = (((sqrt(_2992 * _1838) - _1838) * _3002) + _1838);
                      _3031 = (((sqrt(_2993 * _1839) - _1839) * _3002) + _1839);
                    } else {
                      _3029 = ((_2998 * (_2991 - _1837)) + _1837);
                      _3030 = ((_2998 * (_2992 - _1838)) + _1838);
                      _3031 = ((_2998 * (_2993 - _1839)) + _1839);
                    }
                  } else {
                    _3029 = _1837;
                    _3030 = _1838;
                    _3031 = _1839;
                  }
                  if (_2891 && _2999) {
                    if (_2881) {
                      _3046 = (((sqrt(_1933 * 0.25f) - _1933) * saturate(_2998)) + _1933);
                      _3047 = _3029;
                      _3048 = _3030;
                      _3049 = _3031;
                    } else {
                      _3046 = ((_2998 * (0.25f - _1933)) + _1933);
                      _3047 = _3029;
                      _3048 = _3030;
                      _3049 = _3031;
                    }
                  } else {
                    _3046 = _1933;
                    _3047 = _3029;
                    _3048 = _3030;
                    _3049 = _3031;
                  }
                } else {
                  _3046 = _1933;
                  _3047 = _1837;
                  _3048 = _1838;
                  _3049 = _1839;
                }
                _3050 = saturate(_3047);  // [sem: _3047_sat]
                _3051 = saturate(_3048);  // [sem: _3048_sat]
                _3052 = saturate(_3049);  // [sem: _3049_sat]
                _3057 = (_3046 * (1.0f - _2851)) + _2851;
                _3060 = ((_3046 - _3057) * _2861.y) + _3057;
                _3067 = (((_2851 * _2851) * _2861.z) * ((float)((bool)(_2880)))) * saturate(dot(float3(_376, _377, _378), float3(0.0f, 1.0f, 0.0f)));
                _3068 = _3067 * -0.5f;
                _3078 = (_1847 - (_2851 * _1847));
                _3079 = (_3060 - (_3067 * _3060));
                _3080 = ((_3068 * _3050) + _3050);
                _3081 = ((_3068 * _3051) + _3051);
                _3082 = ((_3068 * _3052) + _3052);
              } else {
                _3078 = _1847;
                _3079 = _1933;
                _3080 = _1837;
                _3081 = _1838;
                _3082 = _1839;
              }
            } else {
              _3078 = _1847;
              _3079 = _1933;
              _3080 = _1837;
              _3081 = _1838;
              _3082 = _1839;
            }
          }
          _3089 = (half)(half(_3078));
          _3090 = (half)(half(_3079));
          _3091 = (half)(half(_3080));
          _3092 = (half)(half(_3081));
          _3093 = (half)(half(_3082));
          _3094 = _2851;
        } else {
          _3089 = _1011;
          _3090 = _1012;
          _3091 = _1013;
          _3092 = _1014;
          _3093 = _1015;
          _3094 = _2567;
        }
        if (_1021) {
          _3100 = _3094;
          _3101 = _3091;
          _3102 = _3092;
          _3103 = _3093;
          _3104 = _3090;
          _3105 = _3089;
          _3106 = 0.0f;
          _3107 = 0.0f;
          _3108 = 0.0f;
          _3109 = (_2828 * _943);
          _3110 = (_2829 * _944);
          _3111 = (_2830 * _945);
        } else {
          _3100 = _3094;
          _3101 = _3091;
          _3102 = _3092;
          _3103 = _3093;
          _3104 = _3090;
          _3105 = _3089;
          _3106 = _2828;
          _3107 = _2829;
          _3108 = _2830;
          _3109 = 0.0f;
          _3110 = 0.0f;
          _3111 = 0.0f;
        }
      } else {
        _3100 = _2567;
        _3101 = _1013;
        _3102 = _1014;
        _3103 = _1015;
        _3104 = _1012;
        _3105 = _1011;
        _3106 = _2828;
        _3107 = _2829;
        _3108 = _2830;
        _3109 = 0.0f;
        _3110 = 0.0f;
        _3111 = 0.0f;
      }
    }
    half4 _3113 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_982) {
      _3120 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3136 = min(1.0f, ((((float)((uint)((uint)(_3120.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3137 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3120.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3138 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3120.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3140 = rsqrt(dot(float3(_3136, _3137, _3138), float3(_3136, _3137, _3138)));  // [sem: invLength]
      _3148 = (half)(half(_3140 * _3136));
      _3149 = (half)(half(_3140 * _3137));
      _3150 = (half)(half(_3140 * _3138));
    } else {
      _3148 = _321;
      _3149 = _322;
      _3150 = _323;
    }
    _3153 = (_sunDirection.y > 0.0f);
    if ((_3153) || ((!(_3153)) && (_sunDirection.y > _moonDirection.y))) {
      _3165 = _sunDirection.x;
      _3166 = _sunDirection.y;
      _3167 = _sunDirection.z;
    } else {
      _3165 = _moonDirection.x;
      _3166 = _moonDirection.y;
      _3167 = _moonDirection.z;
    }
    if ((_3153) || ((!(_3153)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3191 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3191 = 0.0f;  // [sem: expr_sat]
      }
      _3249 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3191) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3225 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3225 = 0.0f;  // [sem: expr_sat]
      }
      _3249 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3225) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _3256 = _viewPos.x + _419;
    _3257 = _viewPos.y + _420;
    _3258 = _3257 + _earthRadius;
    _3259 = _viewPos.z + _421;
    _3265 = sqrt(((_3256 * _3256) + (_3258 * _3258)) + (_3259 * _3259));
    _3270 = dot(float3((_3256 / _3265), (_3258 / _3265), (_3259 / _3265)), float3(_3165, _3166, _3167));
    _3276 = min(max(((_3265 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3284 = max(_3276, 0.0f);
    _3291 = (-0.0f - sqrt((_3284 + (_earthRadius * 2.0f)) * _3284)) / (_3284 + _earthRadius);
    if (_3270 > _3291) {
      _3314 = ((exp2(log2(saturate((_3270 - _3291) / (1.0f - _3291))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3314 = ((exp2(log2(saturate((_3291 - _3270) / (_3291 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3319 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3276 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3314), 0.0f);
    _3341 = ((_3319.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _3359 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _3319.x) + _3341) * -1.442695f);
    _3360 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _3319.x) + _3341) * -1.442695f);
    _3361 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _3319.x) + _3341) * -1.442695f);
    _3377 = sqrt(_1938);
    _3385 = (_cloudAltitude - (max(((_3377 * _3377) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _3397 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3166 > 0.0f))) - (int)((int)(uint)((int)(_3166 < 0.0f)))))) * 0.5f))) + _3385;
    if (_420 < _3385) {
      _3400 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3165, _3166, _3167));
      _3406 = select((abs(_3400) < 1e-08f), 1e+08f, ((_3397 - dot(float3(0.0f, 1.0f, 0.0f), float3(_419, _420, _421))) / _3400));
      _3412 = ((_3406 * _3165) + _419);
      _3413 = _3397;
      _3414 = ((_3406 * _3167) + _421);
    } else {
      _3412 = _419;
      _3413 = _420;
      _3414 = _421;
    }
    _3434 = saturate(abs(_3166) * 4.0f);  // [sem: expr_sat]
    _3436 = (_3434 * _3434) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3412 * 5e-05f) + 0.5f), ((_3413 - _3385) / _cloudThickness), ((_3414 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _3443 = ((1.0f - _3436) * saturate(((_420 - _cloudThickness) - _3385) * 0.1f)) + _3436;
    _3444 = _3443 * (((_3360 * 0.33951f) + (_3359 * 0.61312f)) + (_3361 * 0.04737f));
    _3445 = _3443 * (((_3360 * 0.91636f) + (_3359 * 0.0702f)) + (_3361 * 0.01345f));
    _3446 = _3443 * (((_3360 * 0.10958f) + (_3359 * 0.02062f)) + (_3361 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3462 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3444 * _3249)
                : ((((_3444 * 0.61312f) + (_3445 * 0.33951f)) + (_3446 * 0.04737f)) * _3249);
    _3463 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3445 * _3249)
                : ((((_3444 * 0.0702f) + (_3445 * 0.91636f)) + (_3446 * 0.01345f)) * _3249);
    _3464 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3446 * _3249)
                : ((((_3444 * 0.02062f) + (_3445 * 0.10958f)) + (_3446 * 0.8698f)) * _3249);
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
          float3(_3462, _3463, _3464), DawnDuskFactor(_sunDirection.y));
      _3462 = _rndx_dd_direct.x;
      _3463 = _rndx_dd_direct.y;
      _3464 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3153 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3462, _3463, _3464), _sunDirection.y, _rndx_purkinje_is_moon);
      _3462 = _rndx_purkinje_light.x;
      _3463 = _rndx_purkinje_light.y;
      _3464 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3470 = float(_956.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3471 = float(_3113.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3472 = float(_3113.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3473 = float(_3113.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3474 = float(_3101);
    _3475 = float(_3102);
    _3476 = float(_3103);
    if (!_1877) {
      _3482 = (_188 && ((uint)((int)(_942) + (int)(-105)) < (uint)2));
    } else {
      _3482 = true;
    }
    _3484 = float(max(0.010002136h, _3104));
    _3485 = float(_3105);
    _3488 = (_942 == 107);
    _3491 = _976 || (((uint)((int)(_942) + (int)(-11)) < (uint)9) || (_3488 || _3482));
    if ((_1018 == 26) || ((_942 == 105) || (_942 == 28))) {
      _3503 = true;
      _3505 = _3503;
      _3506 = _3488;
    } else {
      _3500 = (_942 == 106);
      if (!(_942 == 19)) {
        _3503 = _3500;
        _3505 = _3503;
        _3506 = _3488;
      } else {
        _3505 = _3500;
        _3506 = true;
      }
    }
    _3513 = float(_3148);
    _3514 = float(_3149);
    _3515 = float(_3150);
    _3517 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_942 == 97) {
      _3529 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3517.x)) >> 2)))) * 0.015873017f);
      _3530 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3517.x) & 2)))) >> 1) + (int)(97));
      _3531 = 0.0f;
      _3532 = 0.0f;
      _3533 = 0.0f;
      _3534 = 0.0f;
    } else {
      _3529 = select(_3491, _3485, 0.0f);
      _3530 = _942;
      _3531 = _495;
      _3532 = _496;
      _3533 = _497;
      _3534 = _498;
    }
    _3537 = (_3530 == 40);
    _3541 = float(saturate(_208));
    _3542 = _3541 * _3541;
    _3543 = _3542 * _3542;
    _3544 = _3543 * _3543;
    _3555 = ((_3544 * _3544) * select((((_942 == 29) || (_3505 || _3506)) || _3537), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _107), (_bufferSizeAndInvSize.w * _108)), 0.0f))).y);
    _3560 = _3513 - (_3555 * _3513);
    _3561 = (_3555 * (1.0f - _3514)) + _3514;
    _3562 = _3515 - (_3555 * _3515);
    _3564 = rsqrt(dot(float3(_3560, _3561, _3562), float3(_3560, _3561, _3562)));  // [sem: invLength]
    _3565 = _3560 * _3564;
    _3566 = _3561 * _3564;
    _3567 = _3562 * _3564;
    _3570 = (_3530 == 37) || (_3530 == 55);
    _3572 = select((_3491 || _3570), 0.0f, _3485);
    _3573 = (_3530 == 52);
    if (_3573) {
      _3580 = saturate(((_3475 + _3474) + _3476) * 1.2f);  // [sem: expr_sat]
    } else {
      _3580 = 1.0f;  // [sem: expr_sat]
    }
    _3586 = (0.7f / min(max(max(max(_3474, _3475), _3476), 0.01f), 0.7f)) * _3580;
    _3596 = (((_3586 * _3474) + -0.04f) * _3572) + 0.04f;
    _3597 = (((_3586 * _3475) + -0.04f) * _3572) + 0.04f;
    _3598 = (((_3586 * _3476) + -0.04f) * _3572) + 0.04f;
    _3599 = float(_3104);
    _3600 = _3530 & -2;
    _3601 = (_3600 == 64);
    _3604 = ((((int)(uint)(_3601)) & _2575) == 0);
    if (_3604) {
      _3617 = saturate(exp2((_3599 * _3599) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3617 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _448), 1.0f);  // [sem: expr_sat]
    }
    _3618 = select(_2595, 1.0f, _3617);
    if (_3601) {
      _3624 = (_3618 * _3596);
      _3625 = (_3618 * _3597);
      _3626 = (_3618 * _3598);
    } else {
      _3624 = _3596;
      _3625 = _3597;
      _3626 = _3598;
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
    float _rndx_spec_rough = _3484;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3565, _3566, _3567), _3484, SPECULAR_AA);
    }
    _3627 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3628 = _3627 * _3627;
    _3630 = ((uint)((int)(_3530) + (int)(-97)) < (uint)2);
    _3632 = select(_3630, 0.5f, (_3484 * 0.60009766f));
    _3633 = _3632 * _3632;
    _3634 = _3633 * _3633;
    _3636 = (_3530 == 98);
    if (!(_3636 || (_3600 == 96))) {
      if ((uint)((int)(_3530) + (int)(-105)) < (uint)2) {
        _3650 = _188;
        _3653 = _3650;
        _3654 = (_3530 == 7);
      } else {
        if ((uint)_3530 > (uint)11) {
          if (!(((uint)_3530 < (uint)21) || (_3530 == 107))) {
            _3650 = false;
            _3653 = _3650;
            _3654 = (_3530 == 7);
          } else {
            _3653 = false;
            _3654 = true;
          }
        } else {
          if (!(_3530 == 6)) {
            _3650 = false;
            _3653 = _3650;
            _3654 = (_3530 == 7);
          } else {
            _3653 = false;
            _3654 = true;
          }
        }
      }
    } else {
      _3650 = true;
      _3653 = _3650;
      _3654 = (_3530 == 7);
    }
    _3659 = exp2(log2(float(_3113.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3153) || ((!(_3153)) && (_sunDirection.y > _moonDirection.y))) {
      _3671 = _sunDirection.x;
      _3672 = _sunDirection.y;
      _3673 = _sunDirection.z;
    } else {
      _3671 = _moonDirection.x;
      _3672 = _moonDirection.y;
      _3673 = _moonDirection.z;
    }
    _3674 = _3462 * _lightingParams.x;
    _3675 = _3463 * _lightingParams.x;
    _3676 = _3464 * _lightingParams.x;
    _3677 = _3671 - _424;
    _3678 = _3672 - _425;
    _3679 = _3673 - _426;
    _3681 = rsqrt(dot(float3(_3677, _3678, _3679), float3(_3677, _3678, _3679)));  // [sem: invLength]
    _3682 = _3681 * _3677;
    _3683 = _3681 * _3678;
    _3684 = _3681 * _3679;
    _3685 = dot(float3(float(select(_976, _207, _3148)), float(select(_976, _208, _3149)), float(select(_976, _209, _3150))), float3(_3671, _3672, _3673));
    _3686 = dot(float3(_3565, _3566, _3567), float3(_3671, _3672, _3673));
    _3688 = saturate(dot(float3(_3565, _3566, _3567), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
    _3690 = saturate(dot(float3(_3565, _3566, _3567), float3(_3682, _3683, _3684)));  // [sem: expr_sat]
    _3691 = dot(float3(_1022, _1023, _1024), float3(_3682, _3683, _3684));
    _3693 = saturate(dot(float3(_3671, _3672, _3673), float3(_3682, _3683, _3684)));  // [sem: expr_sat]
    _3694 = (_3600 == 66);
    _3695 = (_3530 == 53);
    _3696 = _3695 || _3694;
    if (_3696) {
      _3698 = max(0.05f, _3484);
      if (_3695) {
        _3713 = (((asfloat(_globalLightParams.z) * _3484) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
      } else {
        _3713 = _bevelParams.y;
      }
      _3727 = _1941 + 1.0f;
      _3731 = (_937 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3736 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_419, _420, _421), float3(((_941 * _2598) - (_940 * _2599)), ((_939 * _2599) - (_941 * _2597)), ((_940 * _2597) - (_939 * _2598)))) * 2.0f) / _3727) * _3731), (((dot(float3(_419, _420, _421), float3(_939, _940, _941)) * 0.5f) / _3727) * _3731)), 0.0f);
      _3743 = saturate((_3484 * 2.0f) + (_937 * 0.5f));  // [sem: expr_sat]
      _3744 = _3736.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3745 = _3736.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3746 = _3736.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3757 = dot(float3(_939, _940, _941), float3(_3671, _3672, _3673));
      _3758 = dot(float3(_939, _940, _941), float3(_1022, _1023, _1024));
      _3764 = cos(abs(asin(_3758) - asin(_3757)) * 0.5f);
      _3768 = _3671 - (_3757 * _939);
      _3769 = _3672 - (_3757 * _940);
      _3770 = _3673 - (_3757 * _941);
      _3774 = _1022 - (_3758 * _939);
      _3775 = _1023 - (_3758 * _940);
      _3776 = _1024 - (_3758 * _941);
      // [sem: invLength]
      _3783 = rsqrt((dot(float3(_3774, _3775, _3776), float3(_3774, _3775, _3776)) * dot(float3(_3768, _3769, _3770), float3(_3768, _3769, _3770))) + 0.0001f) * dot(float3(_3768, _3769, _3770), float3(_3774, _3775, _3776));
      _3787 = sqrt(saturate((_3783 * 0.5f) + 0.5f));
      _3796 = _3698 * _3698;
      _3805 = saturate(_variableRateShadingParams.z * _3796);  // [sem: expr_sat]
      _3808 = saturate(_variableRateShadingParams.w * _3796);  // [sem: expr_sat]
      _3809 = _3698 * 0.4f;
      _3810 = log2(_3474);
      _3811 = log2(_3475);
      _3812 = log2(_3476);
      _3816 = _3758 + _3757;
      _3817 = _3816 - (_debugNormal.x * _3713);
      _3818 = _3787 * 1.4142135f;
      _3819 = saturate(asfloat(_globalLightParams.y) * _3796) * _3818;
      _3821 = (_3817 * _3817) * -0.5f;
      _3827 = exp2((_3821 / (_3819 * _3819)) * 1.442695f) / (_3819 * 2.5066283f);
      _3833 = 1.0f - sqrt(saturate((dot(float3(_1022, _1023, _1024), float3(_3671, _3672, _3673)) * 0.5f) + 0.5f));
      _3834 = _3833 * _3833;
      _3840 = (_3787 * 0.25f) * (((_3834 * _3834) * (_3833 * 0.9534794f)) + 0.046520565f);
      if (_3530 == 66) {
        _3843 = (_3809 * _3809) * _3818;
        _3855 = (((exp2((_3821 / (_3843 * _3843)) * 1.442695f) / (_3843 * 2.5066283f)) + _3827) * _3840);
      } else {
        _3855 = (_3840 * _3827);
      }
      _3859 = _3816 - _3713;
      _3868 = 1.0f / ((1.19f / _3764) + (_3764 * 0.36f));
      _3873 = ((_3868 * (0.6f - (_3783 * 0.8f))) + 1.0f) * _3787;
      _3879 = 1.0f - (sqrt(saturate(1.0f - (_3873 * _3873))) * _3764);
      _3880 = _3879 * _3879;
      _3884 = 0.9534794f - ((_3880 * _3880) * (_3879 * 0.9534794f));
      _3885 = _3868 * _3873;
      _3890 = (sqrt(1.0f - (_3885 * _3885)) * 0.5f) / _3764;
      _3902 = ((_3884 * _3884) * (exp2((((_3859 * _3859) * -0.5f) / (_3805 * _3805)) * 1.442695f) / (_3805 * 2.5066283f))) * exp2(-5.741926f - (_3783 * 5.265837f));
      _3906 = _3816 - (_debugNormal.y * _3713);
      _3916 = 1.0f - (_3764 * 0.5f);
      _3917 = _3916 * _3916;
      _3921 = (_3917 * _3917) * (0.9534794f - (_3764 * 0.4767397f));
      _3923 = 0.9534794f - _3921;
      _3924 = 0.8f / _3764;
      _3940 = (((_3923 * _3923) * (_3921 + 0.046520565f)) * (exp2((((_3906 * _3906) * -0.5f) / (_3808 * _3808)) * 1.442695f) / (_3808 * 2.5066283f))) * exp2((_3783 * 24.525816f) + -24.208424f);
      _3947 = saturate(_3686);  // [sem: _3686_sat]
      _3957 = -0.0f - _3947;
      _3968 = saturate((_3686 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _3973 = max(0.001f, dot(float3(_3474, _3475, _3476), float3(0.3f, 0.59f, 0.11f)));
      _3992 = ((((1.0f - abs(_3686)) - _3968) * 0.33f) + _3968) * 0.07957747f;
      _3994 = (exp2(log2(_3474 / _3973) * (1.0f - _3471)) * _3992) * sqrt(_3474);
      _3996 = (exp2(log2(_3475 / _3973) * (1.0f - _3472)) * _3992) * sqrt(_3475);
      _3998 = (exp2(log2(_3476 / _3973) * (1.0f - _3473)) * _3992) * sqrt(_3476);
      _4005 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3940 * exp2(log2(exp2(_3810)) * _3924)) + (_3902 * exp2(_3890 * _3810))) * _3957)))));
      _4006 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3940 * exp2(log2(exp2(_3811)) * _3924)) + (_3902 * exp2(_3890 * _3811))) * _3957)))));
      _4007 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3940 * exp2(log2(exp2(_3812)) * _3924)) + (_3902 * exp2(_3890 * _3812))) * _3957)))));
      _4017 = -0.0f - min(0.0f, ((_3471 * 0.31830987f) * min(0.0f, (-0.0f - ((_3855 * (lerp(_3744, 1.0f, _3743))) * _3947)))));
      _4018 = -0.0f - min(0.0f, ((_3472 * 0.31830987f) * min(0.0f, (-0.0f - ((_3855 * (lerp(_3745, 1.0f, _3743))) * _3947)))));
      _4019 = -0.0f - min(0.0f, ((_3473 * 0.31830987f) * min(0.0f, (-0.0f - ((_3855 * (lerp(_3746, 1.0f, _3743))) * _3947)))));
      if (!_3694) {
        _4021 = _4005;
        _4022 = _4006;
        _4023 = _4007;
        _4024 = _4017;
        _4025 = _4018;
        _4026 = _4019;
        _4027 = _3994;
        _4028 = _3996;
        _4029 = _3998;
        if (!_3695) {
          _4031 = (_3530 == 33);
          _4032 = (_3530 == 54);
          _4033 = _4031 || _4032;
          if (_4033) {
            _4048 = (saturate(_3685) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3534) + 1.0f);
            _4054 = max(dot(float3(_3474, _3475, _3476), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4055 = sqrt(_3474);
            _4056 = sqrt(_3475);
            _4057 = sqrt(_3476);
            _4058 = _4055 - _4054;
            _4059 = _4056 - _4054;
            _4060 = _4057 - _4054;
            _4067 = saturate(1.0f - (pow(_3688, 4.0f)));  // [sem: expr_sat]
            _4080 = (((_4059 * _3531) + _4054) + ((_4059 * (_3534 - _3531)) * _4067)) * _3532;
            _4083 = saturate(1.0f - saturate(_3691));  // [sem: expr_sat]
            _4084 = _4083 * _4083;
            _4086 = (_4084 * _4084) * _4083;
            _4089 = _4086 * saturate(_4080 * 50.0f);
            _4090 = 1.0f - _4086;
            _4091 = _4090 * _3532;
            _4095 = (_4091 * (((_4058 * _3531) + _4054) + (_4067 * (_4058 * (_3534 - _3531))))) + _4089;
            _4096 = (_4090 * _4080) + _4089;
            _4097 = (_4091 * (((_4060 * _3531) + _4054) + ((_4060 * (_3534 - _3531)) * _4067))) + _4089;
            _4098 = min(_3690, 0.9999f);
            _4099 = _4098 * _4098;
            _4100 = 1.0f - _4099;
            _4112 = (((exp2(((-0.0f - _4099) / (_4100 * _3628)) * 1.442695f) * 4.0f) / (_4100 * _4100)) + 1.0f) / ((_3628 * 12.566371f) + 3.1415927f);
            _4116 = ((_3688 + _3686) - (_3688 * _3686)) * 4.0f;
            _4120 = (_4095 * _4112) / _4116;
            _4121 = (_4096 * _4112) / _4116;
            _4122 = (_4097 * _4112) / _4116;
            _4123 = 1.0f - _3627;
            _4135 = (((_3690 * _3628) - _3690) * _3690) + 1.0f;
            _4139 = (_3628 / ((_4135 * _4135) * 3.1415927f)) * (0.5f / ((((_3688 * _4123) + _3627) * _3685) + (_3688 * ((_3685 * _4123) + _3627))));
            _4155 = saturate(_3686);  // [sem: _3686_sat]
            _4160 = (_3533 * 1.5f) + 2.5f;
            _4161 = _4160 * _4160;
            _4171 = (max(0.0f, (0.3f - _3685)) * 0.25f) * ((exp2(_4161 * -0.48089835f) * 3.0f) + exp2(_4161 * -1.442695f));
            _4196 = (((1.0f - _3534) * 0.4774648f) * saturate(_3533)) * saturate((pow(_3690, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3685))) * 3.0f));
            _4201 = (_4196 * _4055);
            _4202 = (_4196 * _4056);
            _4203 = (_4196 * _4057);
            _4204 = ((((max((_4139 * _4095), 0.0f) - _4120) * _3531) + _4120) * _4155);
            _4205 = ((((max((_4139 * _4096), 0.0f) - _4121) * _3531) + _4121) * _4155);
            _4206 = ((((max((_4139 * _4097), 0.0f) - _4122) * _3531) + _4122) * _4155);
            _4207 = (((_4055 * _3471) * _4171) + _4048);
            _4208 = (((_4056 * _3472) * _4171) + _4048);
            _4209 = (((_4057 * _3473) * _4171) + _4048);
            if (!_4031) {
              if (_4032) {
                _4373 = _4024;
                _4374 = _4025;
                _4375 = _4026;
                _4376 = _4027;
                _4377 = _4028;
                _4378 = _4029;
                if (_3570) {
                  _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                  _4385 = _1022 - (_4381 * _3565);
                  _4386 = _1023 - (_4381 * _3566);
                  _4387 = _1024 - (_4381 * _3567);
                  _4388 = _3671 - _4385;
                  _4389 = _3672 - _4386;
                  _4390 = _3673 - _4387;
                  _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                  _4393 = _4388 * _4392;
                  _4394 = _4389 * _4392;
                  _4395 = _4390 * _4392;
                  _4396 = -0.0f - _4385;
                  _4397 = -0.0f - _4386;
                  _4398 = -0.0f - _4387;
                  _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                  _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                  _4404 = saturate(_3686);  // [sem: _3686_sat]
                  _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                  _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                  _4444 = _4376;
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                  _4448 = _4402;
                  _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                  _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                  _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                } else {
                  _4444 = _4376;
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = _3691;
                  _4448 = _3690;
                  _4449 = _4373;
                  _4450 = _4374;
                  _4451 = _4375;
                }
              } else {
                _4212 = saturate(_3685);  // [sem: _3685_sat]
                _4213 = 1.0f - _3628;
                _4214 = 1.0f - _3693;
                _4215 = _4214 * _4214;
                _4218 = ((_4215 * _4215) * _4214) + _3693;
                _4219 = 1.0f - _4212;
                _4220 = _4219 * _4219;
                _4225 = 1.0f - _3688;
                _4226 = _4225 * _4225;
                _4253 = (_4212 * 0.31830987f) * ((((_3693 * ((((_4213 * 34.5f) + -59.0f) * _4213) + 24.5f)) * exp2(-0.0f - (max(((_4213 * 73.2f) + -21.2f), 8.9f) * sqrt(_3690)))) + _4218) + ((((1.0f - ((_4220 * _4220) * (_4219 * 0.75f))) * (1.0f - ((_4226 * _4226) * (_4225 * 0.75f)))) - _4218) * saturate((_4213 * 2.2f) + -0.5f)));
                _4256 = saturate(1.0f - saturate(_3691));  // [sem: expr_sat]
                _4257 = _4256 * _4256;
                _4259 = (_4257 * _4257) * _4256;
                _4262 = _4259 * saturate(_3625 * 50.0f);
                _4263 = 1.0f - _4259;
                _4267 = (_4263 * _3624) + _4262;
                _4268 = (_4263 * _3625) + _4262;
                _4269 = (_4263 * _3626) + _4262;
                if (!(_3530 == 29)) {
                  _4271 = saturate(_3686);  // [sem: _3686_sat]
                  _4272 = 1.0f - _3627;
                  _4284 = (((_3690 * _3628) - _3690) * _3690) + 1.0f;
                  _4288 = (_3628 / ((_4284 * _4284) * 3.1415927f)) * (0.5f / ((((_3688 * _4272) + _3627) * _3686) + (_3688 * ((_3686 * _4272) + _3627))));
                  _4299 = (max((_4288 * _4267), 0.0f) * _4271);
                  _4300 = (max((_4288 * _4268), 0.0f) * _4271);
                  _4301 = (max((_4288 * _4269), 0.0f) * _4271);
                } else {
                  _4299 = 0.0f;
                  _4300 = 0.0f;
                  _4301 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4212, _3693, _3690, SMOOTH_TERMINATOR, 0.5f);
                  _4253 *= _rndx_c2;
                  _4299 *= _rndx_c2;
                  _4300 *= _rndx_c2;
                  _4301 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3601) {
                  if (_3530 == 65) {
                    _4345 = _4299;
                    _4346 = _4300;
                    _4347 = _4301;
                    _4350 = max(1e-06f, _exposure2.x);
                    _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                    _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                    _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                    _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                    _4447 = _3691;
                    _4448 = _3690;
                    _4449 = _4345;
                    _4450 = _4346;
                    _4451 = _4347;
                  } else {
                    _4309 = 1.0f - _3633;
                    _4321 = (((_3690 * _3634) - _3690) * _3690) + 1.0f;
                    _4325 = (_3634 / ((_4321 * _4321) * 3.1415927f)) * (0.5f / ((((_3688 * _4309) + _3633) * _3686) + (_3688 * ((_3686 * _4309) + _3633))));
                    _4332 = saturate(_3686) * 0.39990234f;
                    _4340 = ((max((_4325 * _4267), 0.0f) * _4332) + (_4299 * 0.60009766f));
                    _4341 = ((max((_4325 * _4268), 0.0f) * _4332) + (_4300 * 0.60009766f));
                    _4342 = ((max((_4325 * _4269), 0.0f) * _4332) + (_4301 * 0.60009766f));
                    if (_3530 == 65) {
                      _4345 = _4340;
                      _4346 = _4341;
                      _4347 = _4342;
                      _4350 = max(1e-06f, _exposure2.x);
                      _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                      _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                      _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                      _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                      _4447 = _3691;
                      _4448 = _3690;
                      _4449 = _4345;
                      _4450 = _4346;
                      _4451 = _4347;
                    } else {
                      _4373 = _4340;
                      _4374 = _4341;
                      _4375 = _4342;
                      _4376 = _4253;
                      _4377 = _4253;
                      _4378 = _4253;
                      if (_3570) {
                        _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                        _4385 = _1022 - (_4381 * _3565);
                        _4386 = _1023 - (_4381 * _3566);
                        _4387 = _1024 - (_4381 * _3567);
                        _4388 = _3671 - _4385;
                        _4389 = _3672 - _4386;
                        _4390 = _3673 - _4387;
                        _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                        _4393 = _4388 * _4392;
                        _4394 = _4389 * _4392;
                        _4395 = _4390 * _4392;
                        _4396 = -0.0f - _4385;
                        _4397 = -0.0f - _4386;
                        _4398 = -0.0f - _4387;
                        _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                        _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                        _4404 = saturate(_3686);  // [sem: _3686_sat]
                        _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                        _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                        _4444 = _4376;
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                        _4448 = _4402;
                        _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                        _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                        _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                      } else {
                        _4444 = _4376;
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _3691;
                        _4448 = _3690;
                        _4449 = _4373;
                        _4450 = _4374;
                        _4451 = _4375;
                      }
                    }
                  }
                } else {
                  _4340 = _4299;
                  _4341 = _4300;
                  _4342 = _4301;
                  if (_3530 == 65) {
                    _4345 = _4340;
                    _4346 = _4341;
                    _4347 = _4342;
                    _4350 = max(1e-06f, _exposure2.x);
                    _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                    _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                    _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                    _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                    _4447 = _3691;
                    _4448 = _3690;
                    _4449 = _4345;
                    _4450 = _4346;
                    _4451 = _4347;
                  } else {
                    _4373 = _4340;
                    _4374 = _4341;
                    _4375 = _4342;
                    _4376 = _4253;
                    _4377 = _4253;
                    _4378 = _4253;
                    if (_3570) {
                      _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                      _4385 = _1022 - (_4381 * _3565);
                      _4386 = _1023 - (_4381 * _3566);
                      _4387 = _1024 - (_4381 * _3567);
                      _4388 = _3671 - _4385;
                      _4389 = _3672 - _4386;
                      _4390 = _3673 - _4387;
                      _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                      _4393 = _4388 * _4392;
                      _4394 = _4389 * _4392;
                      _4395 = _4390 * _4392;
                      _4396 = -0.0f - _4385;
                      _4397 = -0.0f - _4386;
                      _4398 = -0.0f - _4387;
                      _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                      _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                      _4404 = saturate(_3686);  // [sem: _3686_sat]
                      _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                      _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                      _4444 = _4376;
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                      _4448 = _4402;
                      _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                      _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                      _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                    } else {
                      _4444 = _4376;
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _3691;
                      _4448 = _3690;
                      _4449 = _4373;
                      _4450 = _4374;
                      _4451 = _4375;
                    }
                  }
                }
              }
            } else {
              _4444 = _4027;
              _4445 = _4028;
              _4446 = _4029;
              _4447 = _3691;
              _4448 = _3690;
              _4449 = _4024;
              _4450 = _4025;
              _4451 = _4026;
            }
            _4473 = select(_4033, _4204, _4449) * _3471;
            _4474 = select(_4033, _4205, _4450) * _3472;
            _4475 = select(_4033, _4206, _4451) * _3473;
            _4483 = _4447;
            _4484 = _4448;
            _4485 = select(_4033, 0.0f, _4021);
            _4486 = select(_4033, 0.0f, _4022);
            _4487 = select(_4033, 0.0f, _4023);
            _4488 = select(_4033, (_4473 + _4201), _4473);
            _4489 = select(_4033, (_4474 + _4202), _4474);
            _4490 = select(_4033, (_4475 + _4203), _4475);
            _4491 = (select(_4033, _4207, (-0.0f - min(-0.0f, (-0.0f - _4444)))) * _3471);
            _4492 = (select(_4033, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
            _4493 = (select(_4033, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
          } else {
            if ((_3685 > 0.0f) || (_3686 > 0.0f)) {
              _4201 = 0.0f;
              _4202 = 0.0f;
              _4203 = 0.0f;
              _4204 = 0.0f;
              _4205 = 0.0f;
              _4206 = 0.0f;
              _4207 = 0.0f;
              _4208 = 0.0f;
              _4209 = 0.0f;
              if (!_4031) {
                if (_4032) {
                  _4373 = _4024;
                  _4374 = _4025;
                  _4375 = _4026;
                  _4376 = _4027;
                  _4377 = _4028;
                  _4378 = _4029;
                  if (_3570) {
                    _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                    _4385 = _1022 - (_4381 * _3565);
                    _4386 = _1023 - (_4381 * _3566);
                    _4387 = _1024 - (_4381 * _3567);
                    _4388 = _3671 - _4385;
                    _4389 = _3672 - _4386;
                    _4390 = _3673 - _4387;
                    _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                    _4393 = _4388 * _4392;
                    _4394 = _4389 * _4392;
                    _4395 = _4390 * _4392;
                    _4396 = -0.0f - _4385;
                    _4397 = -0.0f - _4386;
                    _4398 = -0.0f - _4387;
                    _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                    _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                    _4404 = saturate(_3686);  // [sem: _3686_sat]
                    _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                    _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                    _4444 = _4376;
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                    _4448 = _4402;
                    _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                    _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                    _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                  } else {
                    _4444 = _4376;
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = _3691;
                    _4448 = _3690;
                    _4449 = _4373;
                    _4450 = _4374;
                    _4451 = _4375;
                  }
                } else {
                  _4212 = saturate(_3685);  // [sem: _3685_sat]
                  _4213 = 1.0f - _3628;
                  _4214 = 1.0f - _3693;
                  _4215 = _4214 * _4214;
                  _4218 = ((_4215 * _4215) * _4214) + _3693;
                  _4219 = 1.0f - _4212;
                  _4220 = _4219 * _4219;
                  _4225 = 1.0f - _3688;
                  _4226 = _4225 * _4225;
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
                    float _eon_LdotV = dot(float3(_3671, _3672, _3673), float3(_1022, _1023, _1024));
                    _4253 = _4212 * EON_DiffuseScalar(_4212, _3688, _eon_LdotV, _3484);
                  } else {
                    _4253 = (_4212 * 0.31830987f) * ((((_3693 * ((((_4213 * 34.5f) + -59.0f) * _4213) + 24.5f)) * exp2(-0.0f - (max(((_4213 * 73.2f) + -21.2f), 8.9f) * sqrt(_3690)))) + _4218) + ((((1.0f - ((_4220 * _4220) * (_4219 * 0.75f))) * (1.0f - ((_4226 * _4226) * (_4225 * 0.75f)))) - _4218) * saturate((_4213 * 2.2f) + -0.5f)));
                  }
                  // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
                  _4256 = saturate(1.0f - saturate(_3691));  // [sem: expr_sat]
                  _4257 = _4256 * _4256;
                  _4259 = (_4257 * _4257) * _4256;
                  _4262 = _4259 * saturate(_3625 * 50.0f);
                  _4263 = 1.0f - _4259;
                  _4267 = (_4263 * _3624) + _4262;
                  _4268 = (_4263 * _3625) + _4262;
                  _4269 = (_4263 * _3626) + _4262;
                  if (!(_3530 == 29)) {
                    _4271 = saturate(_3686);  // [sem: _3686_sat]
                    _4272 = 1.0f - _3627;
                    _4284 = (((_3690 * _3628) - _3690) * _3690) + 1.0f;
                    _4288 = (_3628 / ((_4284 * _4284) * 3.1415927f)) * (0.5f / ((((_3688 * _4272) + _3627) * _3686) + (_3688 * ((_3686 * _4272) + _3627))));
                    _4299 = (max((_4288 * _4267), 0.0f) * _4271);
                    _4300 = (max((_4288 * _4268), 0.0f) * _4271);
                    _4301 = (max((_4288 * _4269), 0.0f) * _4271);
                  } else {
                    _4299 = 0.0f;
                    _4300 = 0.0f;
                    _4301 = 0.0f;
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
                  if (DIFFRACTION > 0.0f && _3572 > 0.0f) {
                    float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                        _3690, _3688, _rndx_spec_rough,
                        float2(_102, _104), _124,
                        float3(_3682, _3683, _3684),
                        float3(_3565, _3566, _3567),
                        float3(_3474, _3475, _3476));
                    float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3572);
                    _4299 *= _rndx_dMod.x;
                    _4300 *= _rndx_dMod.y;
                    _4301 *= _rndx_dMod.z;
                  }
                  if (SMOOTH_TERMINATOR > 0.0f) {
                    float _rndx_c2 = CallistoSmoothTerminator(_4212, _3693, _3690, SMOOTH_TERMINATOR, 0.5f);
                    _4253 *= _rndx_c2;
                    _4299 *= _rndx_c2;
                    _4300 *= _rndx_c2;
                    _4301 *= _rndx_c2;
                  }
                  if (FOLIAGE_TRANSMISSION > 0.0f && (((uint)(_120 - 12) < 7u))) {
                    // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                    //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                    //              transmission term keeps the base normal that _3685 was derived from.
                    float3 _rndx_ftBaseN = float3(float(select(_976, _207, _3148)), float(select(_976, _208, _3149)), float(select(_976, _209, _3150)));
                    FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                        float3(_1022, _1023, _1024),
                        float3(_3671, _3672, _3673),
                        _rndx_ftBaseN,
                        _3685,
                        float3(_3474, _3475, _3476),
                        float3(_3444, _3445, _3446),
                        float3(_3674, _3675, _3676),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4253 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4253 = max(0.0f, (_3685 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: MaterialDiffraction]
                  if (_3601) {
                    if (_3530 == 65) {
                      _4345 = _4299;
                      _4346 = _4300;
                      _4347 = _4301;
                      _4350 = max(1e-06f, _exposure2.x);
                      _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                      _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                      _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                      _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                      _4447 = _3691;
                      _4448 = _3690;
                      _4449 = _4345;
                      _4450 = _4346;
                      _4451 = _4347;
                    } else {
                      _4309 = 1.0f - _3633;
                      _4321 = (((_3690 * _3634) - _3690) * _3690) + 1.0f;
                      _4325 = (_3634 / ((_4321 * _4321) * 3.1415927f)) * (0.5f / ((((_3688 * _4309) + _3633) * _3686) + (_3688 * ((_3686 * _4309) + _3633))));
                      _4332 = saturate(_3686) * 0.39990234f;
                      _4340 = ((max((_4325 * _4267), 0.0f) * _4332) + (_4299 * 0.60009766f));
                      _4341 = ((max((_4325 * _4268), 0.0f) * _4332) + (_4300 * 0.60009766f));
                      _4342 = ((max((_4325 * _4269), 0.0f) * _4332) + (_4301 * 0.60009766f));
                      if (_3530 == 65) {
                        _4345 = _4340;
                        _4346 = _4341;
                        _4347 = _4342;
                        _4350 = max(1e-06f, _exposure2.x);
                        _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                        _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                        _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                        _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                        _4447 = _3691;
                        _4448 = _3690;
                        _4449 = _4345;
                        _4450 = _4346;
                        _4451 = _4347;
                      } else {
                        _4373 = _4340;
                        _4374 = _4341;
                        _4375 = _4342;
                        _4376 = _4253;
                        _4377 = _4253;
                        _4378 = _4253;
                        if (_3570) {
                          _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                          _4385 = _1022 - (_4381 * _3565);
                          _4386 = _1023 - (_4381 * _3566);
                          _4387 = _1024 - (_4381 * _3567);
                          _4388 = _3671 - _4385;
                          _4389 = _3672 - _4386;
                          _4390 = _3673 - _4387;
                          _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                          _4393 = _4388 * _4392;
                          _4394 = _4389 * _4392;
                          _4395 = _4390 * _4392;
                          _4396 = -0.0f - _4385;
                          _4397 = -0.0f - _4386;
                          _4398 = -0.0f - _4387;
                          _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                          _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                          _4404 = saturate(_3686);  // [sem: _3686_sat]
                          _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                          _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                          _4444 = _4376;
                          _4445 = _4377;
                          _4446 = _4378;
                          _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                          _4448 = _4402;
                          _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                          _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                          _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                        } else {
                          _4444 = _4376;
                          _4445 = _4377;
                          _4446 = _4378;
                          _4447 = _3691;
                          _4448 = _3690;
                          _4449 = _4373;
                          _4450 = _4374;
                          _4451 = _4375;
                        }
                      }
                    }
                  } else {
                    _4340 = _4299;
                    _4341 = _4300;
                    _4342 = _4301;
                    if (_3530 == 65) {
                      _4345 = _4340;
                      _4346 = _4341;
                      _4347 = _4342;
                      _4350 = max(1e-06f, _exposure2.x);
                      _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                      _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                      _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                      _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                      _4447 = _3691;
                      _4448 = _3690;
                      _4449 = _4345;
                      _4450 = _4346;
                      _4451 = _4347;
                    } else {
                      _4373 = _4340;
                      _4374 = _4341;
                      _4375 = _4342;
                      _4376 = _4253;
                      _4377 = _4253;
                      _4378 = _4253;
                      if (_3570) {
                        _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                        _4385 = _1022 - (_4381 * _3565);
                        _4386 = _1023 - (_4381 * _3566);
                        _4387 = _1024 - (_4381 * _3567);
                        _4388 = _3671 - _4385;
                        _4389 = _3672 - _4386;
                        _4390 = _3673 - _4387;
                        _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                        _4393 = _4388 * _4392;
                        _4394 = _4389 * _4392;
                        _4395 = _4390 * _4392;
                        _4396 = -0.0f - _4385;
                        _4397 = -0.0f - _4386;
                        _4398 = -0.0f - _4387;
                        _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                        _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                        _4404 = saturate(_3686);  // [sem: _3686_sat]
                        _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                        _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                        _4444 = _4376;
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                        _4448 = _4402;
                        _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                        _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                        _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                      } else {
                        _4444 = _4376;
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _3691;
                        _4448 = _3690;
                        _4449 = _4373;
                        _4450 = _4374;
                        _4451 = _4375;
                      }
                    }
                  }
                }
              } else {
                _4444 = _4027;
                _4445 = _4028;
                _4446 = _4029;
                _4447 = _3691;
                _4448 = _3690;
                _4449 = _4024;
                _4450 = _4025;
                _4451 = _4026;
              }
              _4473 = select(_4033, _4204, _4449) * _3471;
              _4474 = select(_4033, _4205, _4450) * _3472;
              _4475 = select(_4033, _4206, _4451) * _3473;
              _4483 = _4447;
              _4484 = _4448;
              _4485 = select(_4033, 0.0f, _4021);
              _4486 = select(_4033, 0.0f, _4022);
              _4487 = select(_4033, 0.0f, _4023);
              _4488 = select(_4033, (_4473 + _4201), _4473);
              _4489 = select(_4033, (_4474 + _4202), _4474);
              _4490 = select(_4033, (_4475 + _4203), _4475);
              _4491 = (select(_4033, _4207, (-0.0f - min(-0.0f, (-0.0f - _4444)))) * _3471);
              _4492 = (select(_4033, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
              _4493 = (select(_4033, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
            } else {
              _4483 = _3691;
              _4484 = _3690;
              _4485 = _4021;
              _4486 = _4022;
              _4487 = _4023;
              _4488 = _4024;
              _4489 = _4025;
              _4490 = _4026;
              _4491 = _4027;
              _4492 = _4028;
              _4493 = _4029;
            }
          }
        } else {
          _4483 = _3691;
          _4484 = _3690;
          _4485 = _4021;
          _4486 = _4022;
          _4487 = _4023;
          _4488 = _4024;
          _4489 = _4025;
          _4490 = _4026;
          _4491 = _4027;
          _4492 = _4028;
          _4493 = _4029;
        }
      } else {
        _4483 = _3691;
        _4484 = _3690;
        _4485 = _4005;
        _4486 = _4006;
        _4487 = _4007;
        _4488 = _4017;
        _4489 = _4018;
        _4490 = _4019;
        _4491 = _3994;
        _4492 = _3996;
        _4493 = _3998;
      }
    } else {
      _4021 = 0.0f;
      _4022 = 0.0f;
      _4023 = 0.0f;
      _4024 = 0.0f;
      _4025 = 0.0f;
      _4026 = 0.0f;
      _4027 = 0.0f;
      _4028 = 0.0f;
      _4029 = 0.0f;
      if (!_3695) {
        _4031 = (_3530 == 33);
        _4032 = (_3530 == 54);
        _4033 = _4031 || _4032;
        if (_4033) {
          _4048 = (saturate(_3685) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3534) + 1.0f);
          _4054 = max(dot(float3(_3474, _3475, _3476), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4055 = sqrt(_3474);
          _4056 = sqrt(_3475);
          _4057 = sqrt(_3476);
          _4058 = _4055 - _4054;
          _4059 = _4056 - _4054;
          _4060 = _4057 - _4054;
          _4067 = saturate(1.0f - (pow(_3688, 4.0f)));  // [sem: expr_sat]
          _4080 = (((_4059 * _3531) + _4054) + ((_4059 * (_3534 - _3531)) * _4067)) * _3532;
          _4083 = saturate(1.0f - saturate(_3691));  // [sem: expr_sat]
          _4084 = _4083 * _4083;
          _4086 = (_4084 * _4084) * _4083;
          _4089 = _4086 * saturate(_4080 * 50.0f);
          _4090 = 1.0f - _4086;
          _4091 = _4090 * _3532;
          _4095 = (_4091 * (((_4058 * _3531) + _4054) + (_4067 * (_4058 * (_3534 - _3531))))) + _4089;
          _4096 = (_4090 * _4080) + _4089;
          _4097 = (_4091 * (((_4060 * _3531) + _4054) + ((_4060 * (_3534 - _3531)) * _4067))) + _4089;
          _4098 = min(_3690, 0.9999f);
          _4099 = _4098 * _4098;
          _4100 = 1.0f - _4099;
          _4112 = (((exp2(((-0.0f - _4099) / (_4100 * _3628)) * 1.442695f) * 4.0f) / (_4100 * _4100)) + 1.0f) / ((_3628 * 12.566371f) + 3.1415927f);
          _4116 = ((_3688 + _3686) - (_3688 * _3686)) * 4.0f;
          _4120 = (_4095 * _4112) / _4116;
          _4121 = (_4096 * _4112) / _4116;
          _4122 = (_4097 * _4112) / _4116;
          _4123 = 1.0f - _3627;
          _4135 = (((_3690 * _3628) - _3690) * _3690) + 1.0f;
          _4139 = (_3628 / ((_4135 * _4135) * 3.1415927f)) * (0.5f / ((((_3688 * _4123) + _3627) * _3685) + (_3688 * ((_3685 * _4123) + _3627))));
          _4155 = saturate(_3686);  // [sem: _3686_sat]
          _4160 = (_3533 * 1.5f) + 2.5f;
          _4161 = _4160 * _4160;
          _4171 = (max(0.0f, (0.3f - _3685)) * 0.25f) * ((exp2(_4161 * -0.48089835f) * 3.0f) + exp2(_4161 * -1.442695f));
          _4196 = (((1.0f - _3534) * 0.4774648f) * saturate(_3533)) * saturate((pow(_3690, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3685))) * 3.0f));
          _4201 = (_4196 * _4055);
          _4202 = (_4196 * _4056);
          _4203 = (_4196 * _4057);
          _4204 = ((((max((_4139 * _4095), 0.0f) - _4120) * _3531) + _4120) * _4155);
          _4205 = ((((max((_4139 * _4096), 0.0f) - _4121) * _3531) + _4121) * _4155);
          _4206 = ((((max((_4139 * _4097), 0.0f) - _4122) * _3531) + _4122) * _4155);
          _4207 = (((_4055 * _3471) * _4171) + _4048);
          _4208 = (((_4056 * _3472) * _4171) + _4048);
          _4209 = (((_4057 * _3473) * _4171) + _4048);
          if (!_4031) {
            if (_4032) {
              _4373 = _4024;
              _4374 = _4025;
              _4375 = _4026;
              _4376 = _4027;
              _4377 = _4028;
              _4378 = _4029;
              if (_3570) {
                _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                _4385 = _1022 - (_4381 * _3565);
                _4386 = _1023 - (_4381 * _3566);
                _4387 = _1024 - (_4381 * _3567);
                _4388 = _3671 - _4385;
                _4389 = _3672 - _4386;
                _4390 = _3673 - _4387;
                _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                _4393 = _4388 * _4392;
                _4394 = _4389 * _4392;
                _4395 = _4390 * _4392;
                _4396 = -0.0f - _4385;
                _4397 = -0.0f - _4386;
                _4398 = -0.0f - _4387;
                _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                _4404 = saturate(_3686);  // [sem: _3686_sat]
                _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                _4444 = _4376;
                _4445 = _4377;
                _4446 = _4378;
                _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                _4448 = _4402;
                _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
              } else {
                _4444 = _4376;
                _4445 = _4377;
                _4446 = _4378;
                _4447 = _3691;
                _4448 = _3690;
                _4449 = _4373;
                _4450 = _4374;
                _4451 = _4375;
              }
            } else {
              _4212 = saturate(_3685);  // [sem: _3685_sat]
              _4213 = 1.0f - _3628;
              _4214 = 1.0f - _3693;
              _4215 = _4214 * _4214;
              _4218 = ((_4215 * _4215) * _4214) + _3693;
              _4219 = 1.0f - _4212;
              _4220 = _4219 * _4219;
              _4225 = 1.0f - _3688;
              _4226 = _4225 * _4225;
              _4253 = (_4212 * 0.31830987f) * ((((_3693 * ((((_4213 * 34.5f) + -59.0f) * _4213) + 24.5f)) * exp2(-0.0f - (max(((_4213 * 73.2f) + -21.2f), 8.9f) * sqrt(_3690)))) + _4218) + ((((1.0f - ((_4220 * _4220) * (_4219 * 0.75f))) * (1.0f - ((_4226 * _4226) * (_4225 * 0.75f)))) - _4218) * saturate((_4213 * 2.2f) + -0.5f)));
              _4256 = saturate(1.0f - saturate(_3691));  // [sem: expr_sat]
              _4257 = _4256 * _4256;
              _4259 = (_4257 * _4257) * _4256;
              _4262 = _4259 * saturate(_3625 * 50.0f);
              _4263 = 1.0f - _4259;
              _4267 = (_4263 * _3624) + _4262;
              _4268 = (_4263 * _3625) + _4262;
              _4269 = (_4263 * _3626) + _4262;
              if (!(_3530 == 29)) {
                _4271 = saturate(_3686);  // [sem: _3686_sat]
                _4272 = 1.0f - _3627;
                _4284 = (((_3690 * _3628) - _3690) * _3690) + 1.0f;
                _4288 = (_3628 / ((_4284 * _4284) * 3.1415927f)) * (0.5f / ((((_3688 * _4272) + _3627) * _3686) + (_3688 * ((_3686 * _4272) + _3627))));
                _4299 = (max((_4288 * _4267), 0.0f) * _4271);
                _4300 = (max((_4288 * _4268), 0.0f) * _4271);
                _4301 = (max((_4288 * _4269), 0.0f) * _4271);
              } else {
                _4299 = 0.0f;
                _4300 = 0.0f;
                _4301 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4212, _3693, _3690, SMOOTH_TERMINATOR, 0.5f);
                _4253 *= _rndx_c2;
                _4299 *= _rndx_c2;
                _4300 *= _rndx_c2;
                _4301 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              if (_3601) {
                if (_3530 == 65) {
                  _4345 = _4299;
                  _4346 = _4300;
                  _4347 = _4301;
                  _4350 = max(1e-06f, _exposure2.x);
                  _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                  _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                  _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                  _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                  _4447 = _3691;
                  _4448 = _3690;
                  _4449 = _4345;
                  _4450 = _4346;
                  _4451 = _4347;
                } else {
                  _4309 = 1.0f - _3633;
                  _4321 = (((_3690 * _3634) - _3690) * _3690) + 1.0f;
                  _4325 = (_3634 / ((_4321 * _4321) * 3.1415927f)) * (0.5f / ((((_3688 * _4309) + _3633) * _3686) + (_3688 * ((_3686 * _4309) + _3633))));
                  _4332 = saturate(_3686) * 0.39990234f;
                  _4340 = ((max((_4325 * _4267), 0.0f) * _4332) + (_4299 * 0.60009766f));
                  _4341 = ((max((_4325 * _4268), 0.0f) * _4332) + (_4300 * 0.60009766f));
                  _4342 = ((max((_4325 * _4269), 0.0f) * _4332) + (_4301 * 0.60009766f));
                  if (_3530 == 65) {
                    _4345 = _4340;
                    _4346 = _4341;
                    _4347 = _4342;
                    _4350 = max(1e-06f, _exposure2.x);
                    _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                    _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                    _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                    _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                    _4447 = _3691;
                    _4448 = _3690;
                    _4449 = _4345;
                    _4450 = _4346;
                    _4451 = _4347;
                  } else {
                    _4373 = _4340;
                    _4374 = _4341;
                    _4375 = _4342;
                    _4376 = _4253;
                    _4377 = _4253;
                    _4378 = _4253;
                    if (_3570) {
                      _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                      _4385 = _1022 - (_4381 * _3565);
                      _4386 = _1023 - (_4381 * _3566);
                      _4387 = _1024 - (_4381 * _3567);
                      _4388 = _3671 - _4385;
                      _4389 = _3672 - _4386;
                      _4390 = _3673 - _4387;
                      _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                      _4393 = _4388 * _4392;
                      _4394 = _4389 * _4392;
                      _4395 = _4390 * _4392;
                      _4396 = -0.0f - _4385;
                      _4397 = -0.0f - _4386;
                      _4398 = -0.0f - _4387;
                      _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                      _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                      _4404 = saturate(_3686);  // [sem: _3686_sat]
                      _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                      _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                      _4444 = _4376;
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                      _4448 = _4402;
                      _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                      _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                      _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                    } else {
                      _4444 = _4376;
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _3691;
                      _4448 = _3690;
                      _4449 = _4373;
                      _4450 = _4374;
                      _4451 = _4375;
                    }
                  }
                }
              } else {
                _4340 = _4299;
                _4341 = _4300;
                _4342 = _4301;
                if (_3530 == 65) {
                  _4345 = _4340;
                  _4346 = _4341;
                  _4347 = _4342;
                  _4350 = max(1e-06f, _exposure2.x);
                  _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                  _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                  _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                  _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                  _4447 = _3691;
                  _4448 = _3690;
                  _4449 = _4345;
                  _4450 = _4346;
                  _4451 = _4347;
                } else {
                  _4373 = _4340;
                  _4374 = _4341;
                  _4375 = _4342;
                  _4376 = _4253;
                  _4377 = _4253;
                  _4378 = _4253;
                  if (_3570) {
                    _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                    _4385 = _1022 - (_4381 * _3565);
                    _4386 = _1023 - (_4381 * _3566);
                    _4387 = _1024 - (_4381 * _3567);
                    _4388 = _3671 - _4385;
                    _4389 = _3672 - _4386;
                    _4390 = _3673 - _4387;
                    _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                    _4393 = _4388 * _4392;
                    _4394 = _4389 * _4392;
                    _4395 = _4390 * _4392;
                    _4396 = -0.0f - _4385;
                    _4397 = -0.0f - _4386;
                    _4398 = -0.0f - _4387;
                    _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                    _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                    _4404 = saturate(_3686);  // [sem: _3686_sat]
                    _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                    _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                    _4444 = _4376;
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                    _4448 = _4402;
                    _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                    _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                    _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                  } else {
                    _4444 = _4376;
                    _4445 = _4377;
                    _4446 = _4378;
                    _4447 = _3691;
                    _4448 = _3690;
                    _4449 = _4373;
                    _4450 = _4374;
                    _4451 = _4375;
                  }
                }
              }
            }
          } else {
            _4444 = _4027;
            _4445 = _4028;
            _4446 = _4029;
            _4447 = _3691;
            _4448 = _3690;
            _4449 = _4024;
            _4450 = _4025;
            _4451 = _4026;
          }
          _4473 = select(_4033, _4204, _4449) * _3471;
          _4474 = select(_4033, _4205, _4450) * _3472;
          _4475 = select(_4033, _4206, _4451) * _3473;
          _4483 = _4447;
          _4484 = _4448;
          _4485 = select(_4033, 0.0f, _4021);
          _4486 = select(_4033, 0.0f, _4022);
          _4487 = select(_4033, 0.0f, _4023);
          _4488 = select(_4033, (_4473 + _4201), _4473);
          _4489 = select(_4033, (_4474 + _4202), _4474);
          _4490 = select(_4033, (_4475 + _4203), _4475);
          _4491 = (select(_4033, _4207, (-0.0f - min(-0.0f, (-0.0f - _4444)))) * _3471);
          _4492 = (select(_4033, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
          _4493 = (select(_4033, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
        } else {
          if ((_3685 > 0.0f) || (_3686 > 0.0f)) {
            _4201 = 0.0f;
            _4202 = 0.0f;
            _4203 = 0.0f;
            _4204 = 0.0f;
            _4205 = 0.0f;
            _4206 = 0.0f;
            _4207 = 0.0f;
            _4208 = 0.0f;
            _4209 = 0.0f;
            if (!_4031) {
              if (_4032) {
                _4373 = _4024;
                _4374 = _4025;
                _4375 = _4026;
                _4376 = _4027;
                _4377 = _4028;
                _4378 = _4029;
                if (_3570) {
                  _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                  _4385 = _1022 - (_4381 * _3565);
                  _4386 = _1023 - (_4381 * _3566);
                  _4387 = _1024 - (_4381 * _3567);
                  _4388 = _3671 - _4385;
                  _4389 = _3672 - _4386;
                  _4390 = _3673 - _4387;
                  _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                  _4393 = _4388 * _4392;
                  _4394 = _4389 * _4392;
                  _4395 = _4390 * _4392;
                  _4396 = -0.0f - _4385;
                  _4397 = -0.0f - _4386;
                  _4398 = -0.0f - _4387;
                  _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                  _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                  _4404 = saturate(_3686);  // [sem: _3686_sat]
                  _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                  _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                  _4444 = _4376;
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                  _4448 = _4402;
                  _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                  _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                  _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                } else {
                  _4444 = _4376;
                  _4445 = _4377;
                  _4446 = _4378;
                  _4447 = _3691;
                  _4448 = _3690;
                  _4449 = _4373;
                  _4450 = _4374;
                  _4451 = _4375;
                }
              } else {
                _4212 = saturate(_3685);  // [sem: _3685_sat]
                _4213 = 1.0f - _3628;
                _4214 = 1.0f - _3693;
                _4215 = _4214 * _4214;
                _4218 = ((_4215 * _4215) * _4214) + _3693;
                _4219 = 1.0f - _4212;
                _4220 = _4219 * _4219;
                _4225 = 1.0f - _3688;
                _4226 = _4225 * _4225;
                _4253 = (_4212 * 0.31830987f) * ((((_3693 * ((((_4213 * 34.5f) + -59.0f) * _4213) + 24.5f)) * exp2(-0.0f - (max(((_4213 * 73.2f) + -21.2f), 8.9f) * sqrt(_3690)))) + _4218) + ((((1.0f - ((_4220 * _4220) * (_4219 * 0.75f))) * (1.0f - ((_4226 * _4226) * (_4225 * 0.75f)))) - _4218) * saturate((_4213 * 2.2f) + -0.5f)));
                _4256 = saturate(1.0f - saturate(_3691));  // [sem: expr_sat]
                _4257 = _4256 * _4256;
                _4259 = (_4257 * _4257) * _4256;
                _4262 = _4259 * saturate(_3625 * 50.0f);
                _4263 = 1.0f - _4259;
                _4267 = (_4263 * _3624) + _4262;
                _4268 = (_4263 * _3625) + _4262;
                _4269 = (_4263 * _3626) + _4262;
                if (!(_3530 == 29)) {
                  _4271 = saturate(_3686);  // [sem: _3686_sat]
                  _4272 = 1.0f - _3627;
                  _4284 = (((_3690 * _3628) - _3690) * _3690) + 1.0f;
                  _4288 = (_3628 / ((_4284 * _4284) * 3.1415927f)) * (0.5f / ((((_3688 * _4272) + _3627) * _3686) + (_3688 * ((_3686 * _4272) + _3627))));
                  _4299 = (max((_4288 * _4267), 0.0f) * _4271);
                  _4300 = (max((_4288 * _4268), 0.0f) * _4271);
                  _4301 = (max((_4288 * _4269), 0.0f) * _4271);
                } else {
                  _4299 = 0.0f;
                  _4300 = 0.0f;
                  _4301 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4212, _3693, _3690, SMOOTH_TERMINATOR, 0.5f);
                  _4253 *= _rndx_c2;
                  _4299 *= _rndx_c2;
                  _4300 *= _rndx_c2;
                  _4301 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3601) {
                  if (_3530 == 65) {
                    _4345 = _4299;
                    _4346 = _4300;
                    _4347 = _4301;
                    _4350 = max(1e-06f, _exposure2.x);
                    _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                    _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                    _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                    _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                    _4447 = _3691;
                    _4448 = _3690;
                    _4449 = _4345;
                    _4450 = _4346;
                    _4451 = _4347;
                  } else {
                    _4309 = 1.0f - _3633;
                    _4321 = (((_3690 * _3634) - _3690) * _3690) + 1.0f;
                    _4325 = (_3634 / ((_4321 * _4321) * 3.1415927f)) * (0.5f / ((((_3688 * _4309) + _3633) * _3686) + (_3688 * ((_3686 * _4309) + _3633))));
                    _4332 = saturate(_3686) * 0.39990234f;
                    _4340 = ((max((_4325 * _4267), 0.0f) * _4332) + (_4299 * 0.60009766f));
                    _4341 = ((max((_4325 * _4268), 0.0f) * _4332) + (_4300 * 0.60009766f));
                    _4342 = ((max((_4325 * _4269), 0.0f) * _4332) + (_4301 * 0.60009766f));
                    if (_3530 == 65) {
                      _4345 = _4340;
                      _4346 = _4341;
                      _4347 = _4342;
                      _4350 = max(1e-06f, _exposure2.x);
                      _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                      _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                      _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                      _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                      _4447 = _3691;
                      _4448 = _3690;
                      _4449 = _4345;
                      _4450 = _4346;
                      _4451 = _4347;
                    } else {
                      _4373 = _4340;
                      _4374 = _4341;
                      _4375 = _4342;
                      _4376 = _4253;
                      _4377 = _4253;
                      _4378 = _4253;
                      if (_3570) {
                        _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                        _4385 = _1022 - (_4381 * _3565);
                        _4386 = _1023 - (_4381 * _3566);
                        _4387 = _1024 - (_4381 * _3567);
                        _4388 = _3671 - _4385;
                        _4389 = _3672 - _4386;
                        _4390 = _3673 - _4387;
                        _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                        _4393 = _4388 * _4392;
                        _4394 = _4389 * _4392;
                        _4395 = _4390 * _4392;
                        _4396 = -0.0f - _4385;
                        _4397 = -0.0f - _4386;
                        _4398 = -0.0f - _4387;
                        _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                        _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                        _4404 = saturate(_3686);  // [sem: _3686_sat]
                        _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                        _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                        _4444 = _4376;
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                        _4448 = _4402;
                        _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                        _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                        _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                      } else {
                        _4444 = _4376;
                        _4445 = _4377;
                        _4446 = _4378;
                        _4447 = _3691;
                        _4448 = _3690;
                        _4449 = _4373;
                        _4450 = _4374;
                        _4451 = _4375;
                      }
                    }
                  }
                } else {
                  _4340 = _4299;
                  _4341 = _4300;
                  _4342 = _4301;
                  if (_3530 == 65) {
                    _4345 = _4340;
                    _4346 = _4341;
                    _4347 = _4342;
                    _4350 = max(1e-06f, _exposure2.x);
                    _4359 = ((_4212 * 50.265484f) * (pow(_3688, 16.0f))) / (((_4350 * _4350) * 1e+06f) + 1.0f);
                    _4444 = ((((_4359 * _3474) - _4253) * _3529) + _4253);
                    _4445 = ((((_4359 * _3475) - _4253) * _3529) + _4253);
                    _4446 = ((((_4359 * _3476) - _4253) * _3529) + _4253);
                    _4447 = _3691;
                    _4448 = _3690;
                    _4449 = _4345;
                    _4450 = _4346;
                    _4451 = _4347;
                  } else {
                    _4373 = _4340;
                    _4374 = _4341;
                    _4375 = _4342;
                    _4376 = _4253;
                    _4377 = _4253;
                    _4378 = _4253;
                    if (_3570) {
                      _4381 = dot(float3(_1022, _1023, _1024), float3(_3565, _3566, _3567)) * 2.0f;
                      _4385 = _1022 - (_4381 * _3565);
                      _4386 = _1023 - (_4381 * _3566);
                      _4387 = _1024 - (_4381 * _3567);
                      _4388 = _3671 - _4385;
                      _4389 = _3672 - _4386;
                      _4390 = _3673 - _4387;
                      _4392 = rsqrt(dot(float3(_4388, _4389, _4390), float3(_4388, _4389, _4390)));  // [sem: invLength]
                      _4393 = _4388 * _4392;
                      _4394 = _4389 * _4392;
                      _4395 = _4390 * _4392;
                      _4396 = -0.0f - _4385;
                      _4397 = -0.0f - _4386;
                      _4398 = -0.0f - _4387;
                      _4400 = saturate(dot(float3(_3565, _3566, _3567), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
                      _4402 = saturate(dot(float3(_3565, _3566, _3567), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                      _4404 = saturate(_3686);  // [sem: _3686_sat]
                      _4415 = 1.0f - ((_4402 * _4402) * 0.9f);
                      _4418 = (0.03183099f / (_4415 * _4415)) * (0.5f / ((((_4400 * 0.9f) + 0.1f) * _3686) + (_4400 * ((_3686 * 0.9f) + 0.1f))));
                      _4444 = _4376;
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = dot(float3(_4396, _4397, _4398), float3(_4393, _4394, _4395));
                      _4448 = _4402;
                      _4449 = (((float(half(max((_4418 * _3474), 0.0f) * _4404)) - _4373) * 0.875f) + _4373);
                      _4450 = (((float(half(max((_4418 * _3475), 0.0f) * _4404)) - _4374) * 0.875f) + _4374);
                      _4451 = (((float(half(max((_4418 * _3476), 0.0f) * _4404)) - _4375) * 0.875f) + _4375);
                    } else {
                      _4444 = _4376;
                      _4445 = _4377;
                      _4446 = _4378;
                      _4447 = _3691;
                      _4448 = _3690;
                      _4449 = _4373;
                      _4450 = _4374;
                      _4451 = _4375;
                    }
                  }
                }
              }
            } else {
              _4444 = _4027;
              _4445 = _4028;
              _4446 = _4029;
              _4447 = _3691;
              _4448 = _3690;
              _4449 = _4024;
              _4450 = _4025;
              _4451 = _4026;
            }
            _4473 = select(_4033, _4204, _4449) * _3471;
            _4474 = select(_4033, _4205, _4450) * _3472;
            _4475 = select(_4033, _4206, _4451) * _3473;
            _4483 = _4447;
            _4484 = _4448;
            _4485 = select(_4033, 0.0f, _4021);
            _4486 = select(_4033, 0.0f, _4022);
            _4487 = select(_4033, 0.0f, _4023);
            _4488 = select(_4033, (_4473 + _4201), _4473);
            _4489 = select(_4033, (_4474 + _4202), _4474);
            _4490 = select(_4033, (_4475 + _4203), _4475);
            _4491 = (select(_4033, _4207, (-0.0f - min(-0.0f, (-0.0f - _4444)))) * _3471);
            _4492 = (select(_4033, _4208, (-0.0f - min(-0.0f, (-0.0f - _4445)))) * _3472);
            _4493 = (select(_4033, _4209, (-0.0f - min(-0.0f, (-0.0f - _4446)))) * _3473);
          } else {
            _4483 = _3691;
            _4484 = _3690;
            _4485 = _4021;
            _4486 = _4022;
            _4487 = _4023;
            _4488 = _4024;
            _4489 = _4025;
            _4490 = _4026;
            _4491 = _4027;
            _4492 = _4028;
            _4493 = _4029;
          }
        }
      } else {
        _4483 = _3691;
        _4484 = _3690;
        _4485 = _4021;
        _4486 = _4022;
        _4487 = _4023;
        _4488 = _4024;
        _4489 = _4025;
        _4490 = _4026;
        _4491 = _4027;
        _4492 = _4028;
        _4493 = _4029;
      }
    }
    if (_3654) {
      _4497 = max(0.0f, (0.3f - _3685)) * 0.23190688f;
      _4505 = ((_4497 * _3471) + _4491);
      _4506 = ((_4497 * _3472) + _4492);
      _4507 = ((_4497 * _3473) + _4493);
    } else {
      _4505 = _4491;
      _4506 = _4492;
      _4507 = _4493;
    }
    if (_3537) {
      _4511 = max(0.0f, (0.3f - _3685)) * 0.23190688f;
      _4519 = ((_4511 * _3471) + _4505);
      _4520 = ((_4511 * _3472) + _4506);
      _4521 = ((_4511 * _3473) + _4507);
    } else {
      _4519 = _4505;
      _4520 = _4506;
      _4521 = _4507;
    }
    _4523 = 1.0f - (_4483 * 0.85f);
    if (_3601) {
      _4527 = max(4.0f, _3659);
      _4528 = _4527 * _4527;
      _4530 = exp2(_4528 * -225.4211f);
      _4535 = exp2(_4528 * -29.807749f);
      _4543 = exp2(_4528 * -7.7149463f);
      _4549 = exp2(_4528 * -2.5444357f);
      _4551 = _4549 * 0.007f;
      _4556 = exp2(_4528 * -0.72497237f);
      _4571 = saturate(dot(float3(_3671, _3672, _3673), float3((-0.0f - _2597), (-0.0f - _2598), (-0.0f - _2599))) + 0.3f) * 0.31830987f;
      _4859 = ((_4571 * ((((((_4535 * 0.1f) + (_4530 * 0.233f)) + (_4543 * 0.118f)) + (_4549 * 0.113f)) + (_4556 * 0.358f)) + (exp2(_4528 * -0.19469568f) * 0.078f))) + _4519);
      _4860 = ((_4571 * (((((_4535 * 0.336f) + (_4530 * 0.455f)) + (_4543 * 0.198f)) + _4551) + (_4556 * 0.004f))) + _4520);
      _4861 = ((_4571 * (((_4535 * 0.344f) + (_4530 * 0.649f)) + _4551)) + _4521);
      _4862 = _4859 * _3674;
      _4863 = _4860 * _3675;
      _4864 = _4861 * _3676;
      _4866 = (_4488 * _3674) * _3471;
      _4868 = (_4489 * _3675) * _3472;
      _4870 = (_4490 * _3676) * _3473;
      bool __branch_chain_4858;
      if (_3530 == 97) {
        _4886 = _4866;
        _4887 = _4868;
        _4888 = _4870;
        _4889 = _4862;
        _4890 = _4863;
        _4891 = _4864;
        _4892 = _4485;
        _4893 = _4486;
        _4894 = _4487;
        _4895 = _3471;
        _4896 = _3472;
        _4897 = _3473;
        __branch_chain_4858 = true;
      } else {
        _4873 = _4866;
        _4874 = _4868;
        _4875 = _4870;
        _4876 = _4862;
        _4877 = _4863;
        _4878 = _4864;
        _4879 = _4485;
        _4880 = _4486;
        _4881 = _4487;
        _4882 = _3471;
        _4883 = _3472;
        _4884 = _3473;
        if (_3636) {
          _4886 = _4873;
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
          __branch_chain_4858 = true;
        } else {
          _5027 = _4876;
          _5028 = _4877;
          _5029 = _4878;
          _5030 = _4879;
          _5031 = _4880;
          _5032 = _4881;
          _5033 = _4873;
          _5034 = _4874;
          _5035 = _4875;
          __branch_chain_4858 = false;
        }
      }
      if (__branch_chain_4858) {
        if ((_124 < 1000.0f) && (_3105 == 0.0h)) {
          if (!(abs(_2598) > 0.99f)) {
            _4905 = -0.0f - _2599;
            _4907 = rsqrt(dot(float3(_4905, 0.0f, _2597), float3(_4905, 0.0f, _2597)));  // [sem: invLength]
            _4911 = (_4907 * _4905);
            _4912 = (_4907 * _2597);
          } else {
            _4911 = 1.0f;
            _4912 = 0.0f;
          }
          _4914 = -0.0f - (_2598 * _4912);
          _4917 = (_4912 * _2597) - (_4911 * _2599);
          _4918 = _4911 * _2598;
          _4920 = rsqrt(dot(float3(_4914, _4917, _4918), float3(_4914, _4917, _4918)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _4928 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4911, 0.0f, _4912), float3(_3256, _3257, _3259)), dot(float3((_4920 * _4914), (_4917 * _4920), (_4920 * _4918)), float3(_3256, _3257, _3259))), 0.0f);
          _4932 = _4928.x + -0.5f;
          _4933 = _4928.y + -0.5f;
          _4934 = _4928.z + -0.5f;
          _4936 = rsqrt(dot(float3(_4932, _4933, _4934), float3(_4932, _4933, _4934)));  // [sem: invLength]
          _4940 = (_4932 * _4936) + _3565;
          _4941 = (_4933 * _4936) + _3566;
          _4942 = (_4934 * _4936) + _3567;
          _4944 = rsqrt(dot(float3(_4940, _4941, _4942), float3(_4940, _4941, _4942)));  // [sem: invLength]
          _4945 = _4940 * _4944;
          _4946 = _4941 * _4944;
          _4947 = _4942 * _4944;
          _4959 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _4960 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
          _4963 = saturate(_4959 * _4959);  // [sem: expr_sat]
          _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
          _4978 = dot(float3((-0.0f - _4945), (-0.0f - _4946), (-0.0f - _4947)), float3(_3671, _3672, _3673));
          _4980 = saturate(dot(float3(_4945, _4946, _4947), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
          _4982 = saturate(1.0f - _4483);  // [sem: expr_sat]
          _4983 = _4982 * _4982;
          _4985 = (_4983 * _4983) * _4982;
          _5001 = 1.0f - ((_4484 * _4484) * 0.9999f);
          _5008 = (max((((3.1830987e-05f / (_5001 * _5001)) * (0.5f / ((((_4980 * 0.9999f) + 0.0001f) * _4978) + (_4980 * ((_4978 * 0.9999f) + 0.0001f))))) * (lerp(_4985, 1.0f, 0.08f))), 0.0f) * saturate(_4978)) + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3(_4945, _4946, _4947)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5013 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))) * (1.0f - ((_4963 * _4963) * (3.0f - (_4963 * 2.0f)))));
          _5027 = _4889;
          _5028 = _4890;
          _5029 = _4891;
          _5030 = _4892;
          _5031 = _4893;
          _5032 = _4894;
          _5033 = ((((_5013 * _3674) * _4895) * _5008) + _4886);
          _5034 = ((((_5013 * _3675) * _4896) * _5008) + _4887);
          _5035 = ((((_5013 * _3676) * _4897) * _5008) + _4888);
        } else {
          _5027 = _4889;
          _5028 = _4890;
          _5029 = _4891;
          _5030 = _4892;
          _5031 = _4893;
          _5032 = _4894;
          _5033 = _4886;
          _5034 = _4887;
          _5035 = _4888;
        }
      }
    } else {
      if (_3696) {
        _4581 = dot(float3(_3474, _3475, _3476), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _4584 = _4581 + (_3470 - (_4581 * _3470));
        _4591 = (pow(_3471, 1.2f));
        _4592 = (pow(_3472, 1.2f));
        _4593 = (pow(_3473, 1.2f));
        _4599 = saturate(abs(dot(float3(_3671, _3672, _3673), float3(_939, _940, _941))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4608 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4599, _3484, saturate(sqrt(sqrt(_3474)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4611 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4599, _3484, saturate(sqrt(sqrt(_3475)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4614 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4599, _3484, saturate(sqrt(sqrt(_3476)))), 0.0f);
        _4623 = min(0.99f, _4608.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4624 = min(0.99f, _4611.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4625 = min(0.99f, _4614.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4626 = min(0.99f, _4608.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4627 = min(0.99f, _4611.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4628 = min(0.99f, _4614.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4629 = _4623 * _4623;
        _4630 = _4624 * _4624;
        _4631 = _4625 * _4625;
        _4632 = _4626 * _4626;
        _4633 = _4627 * _4627;
        _4634 = _4628 * _4628;
        _4635 = _4632 * _4626;
        _4636 = _4633 * _4627;
        _4637 = _4634 * _4628;
        _4638 = 1.0f - _4629;
        _4639 = 1.0f - _4630;
        _4640 = 1.0f - _4631;
        _4650 = _4638 * _4638;
        _4651 = _4639 * _4639;
        _4652 = _4640 * _4640;
        _4653 = _4650 * _4638;
        _4654 = _4651 * _4639;
        _4655 = _4652 * _4640;
        _4663 = min(max(_3484, 0.18f), 0.6f);
        _4664 = _4663 * _4663;
        _4665 = _4664 * 0.25f;
        _4666 = _4664 * 4.0f;
        _4668 = (_4624 + _4623) + _4625;
        _4669 = _4623 / _4668;
        _4670 = _4624 / _4668;
        _4671 = _4625 / _4668;
        _4672 = dot(float3(_4664, _4665, _4666), float3(_4669, _4670, _4671));
        _4673 = _4672 * _4672;
        _4677 = (asin(min(max(dot(float3(_939, _940, _941), float3(_1022, _1023, _1024)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_939, _940, _941), float3(_3671, _3672, _3673)), -1.0f), 1.0f))) * 0.5f;
        _4678 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4669, _4670, _4671));
        _4688 = _4678 * _4678;
        _4711 = (_4627 + _4626) + _4628;
        _4715 = dot(float3(_4664, _4665, _4666), float3((_4626 / _4711), (_4627 / _4711), (_4628 / _4711)));
        _4719 = sqrt((_4715 * _4715) + (_4673 * 2.0f));
        _4737 = (_4715 * 3.0f) + (_4672 * 2.0f);
        _4744 = (((_4635 + _4626) * ((_4629 * 0.7f) + 1.0f)) * _4719) / ((_4737 * _4635) + _4626);
        _4745 = (((_4636 + _4627) * ((_4630 * 0.7f) + 1.0f)) * _4719) / ((_4737 * _4636) + _4627);
        _4746 = (((_4637 + _4628) * ((_4631 * 0.7f) + 1.0f)) * _4719) / ((_4737 * _4637) + _4628);
        _4750 = _4677 - (((_4688 * (((_4629 * 4.0f) * _4632) + (_4650 * 2.0f))) * (1.0f - ((_4632 * 2.0f) / _4650))) / _4653);
        _4757 = _4677 - (((_4688 * (((_4630 * 4.0f) * _4633) + (_4651 * 2.0f))) * (1.0f - ((_4633 * 2.0f) / _4651))) / _4654);
        _4764 = _4677 - (((_4688 * (((_4631 * 4.0f) * _4634) + (_4652 * 2.0f))) * (1.0f - ((_4634 * 2.0f) / _4652))) / _4655);
        _4772 = (1.0f - _937) * 2.1f;
        _4793 = (_937 * 0.31830987f) * saturate(_3685);
        _4840 = _4591;
        _4841 = _4592;
        _4842 = _4593;
        _4843 = (((_4584 * _3674) * _4591) * ((((((_4635 * _4629) / _4653) + ((_4626 * _4629) / _4638)) * _4772) * exp2((((_4750 * _4750) * -0.5f) / ((_4744 * _4744) + _4673)) * 1.442695f)) + _4485));
        _4844 = (((_4584 * _3675) * _4592) * ((((((_4636 * _4630) / _4654) + ((_4627 * _4630) / _4639)) * _4772) * exp2((((_4757 * _4757) * -0.5f) / ((_4745 * _4745) + _4673)) * 1.442695f)) + _4486));
        _4845 = (((_4584 * _3676) * _4593) * ((((((_4637 * _4631) / _4655) + ((_4628 * _4631) / _4640)) * _4772) * exp2((((_4764 * _4764) * -0.5f) / ((_4746 * _4746) + _4673)) * 1.442695f)) + _4487));
        _4846 = (_4793 * _4591);
        _4847 = (_4793 * _4592);
        _4848 = (_4793 * _4593);
        _4873 = ((_4488 * _3674) * _4840);
        _4874 = ((_4489 * _3675) * _4841);
        _4875 = ((_4490 * _3676) * _4842);
        _4876 = (_4846 * _3674);
        _4877 = (_4847 * _3675);
        _4878 = (_4848 * _3676);
        _4879 = _4843;
        _4880 = _4844;
        _4881 = _4845;
        _4882 = _4840;
        _4883 = _4841;
        _4884 = _4842;
        if (_3636) {
          _4886 = _4873;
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
          if ((_124 < 1000.0f) && (_3105 == 0.0h)) {
            if (!(abs(_2598) > 0.99f)) {
              _4905 = -0.0f - _2599;
              _4907 = rsqrt(dot(float3(_4905, 0.0f, _2597), float3(_4905, 0.0f, _2597)));  // [sem: invLength]
              _4911 = (_4907 * _4905);
              _4912 = (_4907 * _2597);
            } else {
              _4911 = 1.0f;
              _4912 = 0.0f;
            }
            _4914 = -0.0f - (_2598 * _4912);
            _4917 = (_4912 * _2597) - (_4911 * _2599);
            _4918 = _4911 * _2598;
            _4920 = rsqrt(dot(float3(_4914, _4917, _4918), float3(_4914, _4917, _4918)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _4928 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4911, 0.0f, _4912), float3(_3256, _3257, _3259)), dot(float3((_4920 * _4914), (_4917 * _4920), (_4920 * _4918)), float3(_3256, _3257, _3259))), 0.0f);
            _4932 = _4928.x + -0.5f;
            _4933 = _4928.y + -0.5f;
            _4934 = _4928.z + -0.5f;
            _4936 = rsqrt(dot(float3(_4932, _4933, _4934), float3(_4932, _4933, _4934)));  // [sem: invLength]
            _4940 = (_4932 * _4936) + _3565;
            _4941 = (_4933 * _4936) + _3566;
            _4942 = (_4934 * _4936) + _3567;
            _4944 = rsqrt(dot(float3(_4940, _4941, _4942), float3(_4940, _4941, _4942)));  // [sem: invLength]
            _4945 = _4940 * _4944;
            _4946 = _4941 * _4944;
            _4947 = _4942 * _4944;
            _4959 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _4960 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
            _4963 = saturate(_4959 * _4959);  // [sem: expr_sat]
            _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
            _4978 = dot(float3((-0.0f - _4945), (-0.0f - _4946), (-0.0f - _4947)), float3(_3671, _3672, _3673));
            _4980 = saturate(dot(float3(_4945, _4946, _4947), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
            _4982 = saturate(1.0f - _4483);  // [sem: expr_sat]
            _4983 = _4982 * _4982;
            _4985 = (_4983 * _4983) * _4982;
            _5001 = 1.0f - ((_4484 * _4484) * 0.9999f);
            _5008 = (max((((3.1830987e-05f / (_5001 * _5001)) * (0.5f / ((((_4980 * 0.9999f) + 0.0001f) * _4978) + (_4980 * ((_4978 * 0.9999f) + 0.0001f))))) * (lerp(_4985, 1.0f, 0.08f))), 0.0f) * saturate(_4978)) + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3(_4945, _4946, _4947)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5013 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))) * (1.0f - ((_4963 * _4963) * (3.0f - (_4963 * 2.0f)))));
            _5027 = _4889;
            _5028 = _4890;
            _5029 = _4891;
            _5030 = _4892;
            _5031 = _4893;
            _5032 = _4894;
            _5033 = ((((_5013 * _3674) * _4895) * _5008) + _4886);
            _5034 = ((((_5013 * _3675) * _4896) * _5008) + _4887);
            _5035 = ((((_5013 * _3676) * _4897) * _5008) + _4888);
          } else {
            _5027 = _4889;
            _5028 = _4890;
            _5029 = _4891;
            _5030 = _4892;
            _5031 = _4893;
            _5032 = _4894;
            _5033 = _4886;
            _5034 = _4887;
            _5035 = _4888;
          }
        } else {
          _5027 = _4876;
          _5028 = _4877;
          _5029 = _4878;
          _5030 = _4879;
          _5031 = _4880;
          _5032 = _4881;
          _5033 = _4873;
          _5034 = _4874;
          _5035 = _4875;
        }
      } else {
        if (_3653) {
          if (_3530 == 97) {
            _4886 = ((_4488 * _3674) * _3471);
            _4887 = ((_4489 * _3675) * _3472);
            _4888 = ((_4490 * _3676) * _3473);
            _4889 = (_4519 * _3674);
            _4890 = (_4520 * _3675);
            _4891 = (_4521 * _3676);
            _4892 = _4485;
            _4893 = _4486;
            _4894 = _4487;
            _4895 = _3471;
            _4896 = _3472;
            _4897 = _3473;
            if ((_124 < 1000.0f) && (_3105 == 0.0h)) {
              if (!(abs(_2598) > 0.99f)) {
                _4905 = -0.0f - _2599;
                _4907 = rsqrt(dot(float3(_4905, 0.0f, _2597), float3(_4905, 0.0f, _2597)));  // [sem: invLength]
                _4911 = (_4907 * _4905);
                _4912 = (_4907 * _2597);
              } else {
                _4911 = 1.0f;
                _4912 = 0.0f;
              }
              _4914 = -0.0f - (_2598 * _4912);
              _4917 = (_4912 * _2597) - (_4911 * _2599);
              _4918 = _4911 * _2598;
              _4920 = rsqrt(dot(float3(_4914, _4917, _4918), float3(_4914, _4917, _4918)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4928 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4911, 0.0f, _4912), float3(_3256, _3257, _3259)), dot(float3((_4920 * _4914), (_4917 * _4920), (_4920 * _4918)), float3(_3256, _3257, _3259))), 0.0f);
              _4932 = _4928.x + -0.5f;
              _4933 = _4928.y + -0.5f;
              _4934 = _4928.z + -0.5f;
              _4936 = rsqrt(dot(float3(_4932, _4933, _4934), float3(_4932, _4933, _4934)));  // [sem: invLength]
              _4940 = (_4932 * _4936) + _3565;
              _4941 = (_4933 * _4936) + _3566;
              _4942 = (_4934 * _4936) + _3567;
              _4944 = rsqrt(dot(float3(_4940, _4941, _4942), float3(_4940, _4941, _4942)));  // [sem: invLength]
              _4945 = _4940 * _4944;
              _4946 = _4941 * _4944;
              _4947 = _4942 * _4944;
              _4959 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4960 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
              _4963 = saturate(_4959 * _4959);  // [sem: expr_sat]
              _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
              _4978 = dot(float3((-0.0f - _4945), (-0.0f - _4946), (-0.0f - _4947)), float3(_3671, _3672, _3673));
              _4980 = saturate(dot(float3(_4945, _4946, _4947), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
              _4982 = saturate(1.0f - _4483);  // [sem: expr_sat]
              _4983 = _4982 * _4982;
              _4985 = (_4983 * _4983) * _4982;
              _5001 = 1.0f - ((_4484 * _4484) * 0.9999f);
              _5008 = (max((((3.1830987e-05f / (_5001 * _5001)) * (0.5f / ((((_4980 * 0.9999f) + 0.0001f) * _4978) + (_4980 * ((_4978 * 0.9999f) + 0.0001f))))) * (lerp(_4985, 1.0f, 0.08f))), 0.0f) * saturate(_4978)) + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3(_4945, _4946, _4947)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5013 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))) * (1.0f - ((_4963 * _4963) * (3.0f - (_4963 * 2.0f)))));
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = ((((_5013 * _3674) * _4895) * _5008) + _4886);
              _5034 = ((((_5013 * _3675) * _4896) * _5008) + _4887);
              _5035 = ((((_5013 * _3676) * _4897) * _5008) + _4888);
            } else {
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = _4886;
              _5034 = _4887;
              _5035 = _4888;
            }
          } else {
            if ((uint)((int)(_3530) + (int)(-105)) < (uint)2) {
              _4840 = _3471;
              _4841 = _3472;
              _4842 = _3473;
              _4843 = _4485;
              _4844 = _4486;
              _4845 = _4487;
              _4846 = _4519;
              _4847 = _4520;
              _4848 = _4521;
              _4873 = ((_4488 * _3674) * _4840);
              _4874 = ((_4489 * _3675) * _4841);
              _4875 = ((_4490 * _3676) * _4842);
              _4876 = (_4846 * _3674);
              _4877 = (_4847 * _3675);
              _4878 = (_4848 * _3676);
              _4879 = _4843;
              _4880 = _4844;
              _4881 = _4845;
              _4882 = _4840;
              _4883 = _4841;
              _4884 = _4842;
              if (_3636) {
                _4886 = _4873;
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
                if ((_124 < 1000.0f) && (_3105 == 0.0h)) {
                  if (!(abs(_2598) > 0.99f)) {
                    _4905 = -0.0f - _2599;
                    _4907 = rsqrt(dot(float3(_4905, 0.0f, _2597), float3(_4905, 0.0f, _2597)));  // [sem: invLength]
                    _4911 = (_4907 * _4905);
                    _4912 = (_4907 * _2597);
                  } else {
                    _4911 = 1.0f;
                    _4912 = 0.0f;
                  }
                  _4914 = -0.0f - (_2598 * _4912);
                  _4917 = (_4912 * _2597) - (_4911 * _2599);
                  _4918 = _4911 * _2598;
                  _4920 = rsqrt(dot(float3(_4914, _4917, _4918), float3(_4914, _4917, _4918)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4928 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4911, 0.0f, _4912), float3(_3256, _3257, _3259)), dot(float3((_4920 * _4914), (_4917 * _4920), (_4920 * _4918)), float3(_3256, _3257, _3259))), 0.0f);
                  _4932 = _4928.x + -0.5f;
                  _4933 = _4928.y + -0.5f;
                  _4934 = _4928.z + -0.5f;
                  _4936 = rsqrt(dot(float3(_4932, _4933, _4934), float3(_4932, _4933, _4934)));  // [sem: invLength]
                  _4940 = (_4932 * _4936) + _3565;
                  _4941 = (_4933 * _4936) + _3566;
                  _4942 = (_4934 * _4936) + _3567;
                  _4944 = rsqrt(dot(float3(_4940, _4941, _4942), float3(_4940, _4941, _4942)));  // [sem: invLength]
                  _4945 = _4940 * _4944;
                  _4946 = _4941 * _4944;
                  _4947 = _4942 * _4944;
                  _4959 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4960 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4963 = saturate(_4959 * _4959);  // [sem: expr_sat]
                  _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
                  _4978 = dot(float3((-0.0f - _4945), (-0.0f - _4946), (-0.0f - _4947)), float3(_3671, _3672, _3673));
                  _4980 = saturate(dot(float3(_4945, _4946, _4947), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
                  _4982 = saturate(1.0f - _4483);  // [sem: expr_sat]
                  _4983 = _4982 * _4982;
                  _4985 = (_4983 * _4983) * _4982;
                  _5001 = 1.0f - ((_4484 * _4484) * 0.9999f);
                  _5008 = (max((((3.1830987e-05f / (_5001 * _5001)) * (0.5f / ((((_4980 * 0.9999f) + 0.0001f) * _4978) + (_4980 * ((_4978 * 0.9999f) + 0.0001f))))) * (lerp(_4985, 1.0f, 0.08f))), 0.0f) * saturate(_4978)) + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3(_4945, _4946, _4947)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5013 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))) * (1.0f - ((_4963 * _4963) * (3.0f - (_4963 * 2.0f)))));
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = ((((_5013 * _3674) * _4895) * _5008) + _4886);
                  _5034 = ((((_5013 * _3675) * _4896) * _5008) + _4887);
                  _5035 = ((((_5013 * _3676) * _4897) * _5008) + _4888);
                } else {
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = _4886;
                  _5034 = _4887;
                  _5035 = _4888;
                }
              } else {
                _5027 = _4876;
                _5028 = _4877;
                _5029 = _4878;
                _5030 = _4879;
                _5031 = _4880;
                _5032 = _4881;
                _5033 = _4873;
                _5034 = _4874;
                _5035 = _4875;
              }
            } else {
              if (!(_3659 >= 999.9f)) {
                _4824 = ((max(0.002f, _3659) * 0.4f) / ((_3529 * 100.0f) + 0.1f));
              } else {
                _4824 = 1000.0f;
              }
              _4825 = _4824 * _4824;
              _4835 = (((_3529 * 0.25f) * (0.022082746f / (_4523 * _4523))) * max(0.0f, (0.3f - _3685))) * ((exp2(_4825 * -0.48089835f) * 3.0f) + exp2(_4825 * -1.442695f));
              _4859 = (_4835 + _4519);
              _4860 = (_4835 + _4520);
              _4861 = (_4835 + _4521);
              _4862 = _4859 * _3674;
              _4863 = _4860 * _3675;
              _4864 = _4861 * _3676;
              _4866 = (_4488 * _3674) * _3471;
              _4868 = (_4489 * _3675) * _3472;
              _4870 = (_4490 * _3676) * _3473;
              bool __branch_chain_4858;
              if (_3530 == 97) {
                _4886 = _4866;
                _4887 = _4868;
                _4888 = _4870;
                _4889 = _4862;
                _4890 = _4863;
                _4891 = _4864;
                _4892 = _4485;
                _4893 = _4486;
                _4894 = _4487;
                _4895 = _3471;
                _4896 = _3472;
                _4897 = _3473;
                __branch_chain_4858 = true;
              } else {
                _4873 = _4866;
                _4874 = _4868;
                _4875 = _4870;
                _4876 = _4862;
                _4877 = _4863;
                _4878 = _4864;
                _4879 = _4485;
                _4880 = _4486;
                _4881 = _4487;
                _4882 = _3471;
                _4883 = _3472;
                _4884 = _3473;
                if (_3636) {
                  _4886 = _4873;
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
                  __branch_chain_4858 = true;
                } else {
                  _5027 = _4876;
                  _5028 = _4877;
                  _5029 = _4878;
                  _5030 = _4879;
                  _5031 = _4880;
                  _5032 = _4881;
                  _5033 = _4873;
                  _5034 = _4874;
                  _5035 = _4875;
                  __branch_chain_4858 = false;
                }
              }
              if (__branch_chain_4858) {
                if ((_124 < 1000.0f) && (_3105 == 0.0h)) {
                  if (!(abs(_2598) > 0.99f)) {
                    _4905 = -0.0f - _2599;
                    _4907 = rsqrt(dot(float3(_4905, 0.0f, _2597), float3(_4905, 0.0f, _2597)));  // [sem: invLength]
                    _4911 = (_4907 * _4905);
                    _4912 = (_4907 * _2597);
                  } else {
                    _4911 = 1.0f;
                    _4912 = 0.0f;
                  }
                  _4914 = -0.0f - (_2598 * _4912);
                  _4917 = (_4912 * _2597) - (_4911 * _2599);
                  _4918 = _4911 * _2598;
                  _4920 = rsqrt(dot(float3(_4914, _4917, _4918), float3(_4914, _4917, _4918)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4928 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4911, 0.0f, _4912), float3(_3256, _3257, _3259)), dot(float3((_4920 * _4914), (_4917 * _4920), (_4920 * _4918)), float3(_3256, _3257, _3259))), 0.0f);
                  _4932 = _4928.x + -0.5f;
                  _4933 = _4928.y + -0.5f;
                  _4934 = _4928.z + -0.5f;
                  _4936 = rsqrt(dot(float3(_4932, _4933, _4934), float3(_4932, _4933, _4934)));  // [sem: invLength]
                  _4940 = (_4932 * _4936) + _3565;
                  _4941 = (_4933 * _4936) + _3566;
                  _4942 = (_4934 * _4936) + _3567;
                  _4944 = rsqrt(dot(float3(_4940, _4941, _4942), float3(_4940, _4941, _4942)));  // [sem: invLength]
                  _4945 = _4940 * _4944;
                  _4946 = _4941 * _4944;
                  _4947 = _4942 * _4944;
                  _4959 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4960 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4963 = saturate(_4959 * _4959);  // [sem: expr_sat]
                  _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
                  _4978 = dot(float3((-0.0f - _4945), (-0.0f - _4946), (-0.0f - _4947)), float3(_3671, _3672, _3673));
                  _4980 = saturate(dot(float3(_4945, _4946, _4947), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
                  _4982 = saturate(1.0f - _4483);  // [sem: expr_sat]
                  _4983 = _4982 * _4982;
                  _4985 = (_4983 * _4983) * _4982;
                  _5001 = 1.0f - ((_4484 * _4484) * 0.9999f);
                  _5008 = (max((((3.1830987e-05f / (_5001 * _5001)) * (0.5f / ((((_4980 * 0.9999f) + 0.0001f) * _4978) + (_4980 * ((_4978 * 0.9999f) + 0.0001f))))) * (lerp(_4985, 1.0f, 0.08f))), 0.0f) * saturate(_4978)) + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3(_4945, _4946, _4947)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5013 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))) * (1.0f - ((_4963 * _4963) * (3.0f - (_4963 * 2.0f)))));
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = ((((_5013 * _3674) * _4895) * _5008) + _4886);
                  _5034 = ((((_5013 * _3675) * _4896) * _5008) + _4887);
                  _5035 = ((((_5013 * _3676) * _4897) * _5008) + _4888);
                } else {
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4892;
                  _5031 = _4893;
                  _5032 = _4894;
                  _5033 = _4886;
                  _5034 = _4887;
                  _5035 = _4888;
                }
              }
            }
          }
        } else {
          _4859 = _4519;
          _4860 = _4520;
          _4861 = _4521;
          _4862 = _4859 * _3674;
          _4863 = _4860 * _3675;
          _4864 = _4861 * _3676;
          _4866 = (_4488 * _3674) * _3471;
          _4868 = (_4489 * _3675) * _3472;
          _4870 = (_4490 * _3676) * _3473;
          bool __branch_chain_4858;
          if (_3530 == 97) {
            _4886 = _4866;
            _4887 = _4868;
            _4888 = _4870;
            _4889 = _4862;
            _4890 = _4863;
            _4891 = _4864;
            _4892 = _4485;
            _4893 = _4486;
            _4894 = _4487;
            _4895 = _3471;
            _4896 = _3472;
            _4897 = _3473;
            __branch_chain_4858 = true;
          } else {
            _4873 = _4866;
            _4874 = _4868;
            _4875 = _4870;
            _4876 = _4862;
            _4877 = _4863;
            _4878 = _4864;
            _4879 = _4485;
            _4880 = _4486;
            _4881 = _4487;
            _4882 = _3471;
            _4883 = _3472;
            _4884 = _3473;
            if (_3636) {
              _4886 = _4873;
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
              __branch_chain_4858 = true;
            } else {
              _5027 = _4876;
              _5028 = _4877;
              _5029 = _4878;
              _5030 = _4879;
              _5031 = _4880;
              _5032 = _4881;
              _5033 = _4873;
              _5034 = _4874;
              _5035 = _4875;
              __branch_chain_4858 = false;
            }
          }
          if (__branch_chain_4858) {
            if ((_124 < 1000.0f) && (_3105 == 0.0h)) {
              if (!(abs(_2598) > 0.99f)) {
                _4905 = -0.0f - _2599;
                _4907 = rsqrt(dot(float3(_4905, 0.0f, _2597), float3(_4905, 0.0f, _2597)));  // [sem: invLength]
                _4911 = (_4907 * _4905);
                _4912 = (_4907 * _2597);
              } else {
                _4911 = 1.0f;
                _4912 = 0.0f;
              }
              _4914 = -0.0f - (_2598 * _4912);
              _4917 = (_4912 * _2597) - (_4911 * _2599);
              _4918 = _4911 * _2598;
              _4920 = rsqrt(dot(float3(_4914, _4917, _4918), float3(_4914, _4917, _4918)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4928 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4911, 0.0f, _4912), float3(_3256, _3257, _3259)), dot(float3((_4920 * _4914), (_4917 * _4920), (_4920 * _4918)), float3(_3256, _3257, _3259))), 0.0f);
              _4932 = _4928.x + -0.5f;
              _4933 = _4928.y + -0.5f;
              _4934 = _4928.z + -0.5f;
              _4936 = rsqrt(dot(float3(_4932, _4933, _4934), float3(_4932, _4933, _4934)));  // [sem: invLength]
              _4940 = (_4932 * _4936) + _3565;
              _4941 = (_4933 * _4936) + _3566;
              _4942 = (_4934 * _4936) + _3567;
              _4944 = rsqrt(dot(float3(_4940, _4941, _4942), float3(_4940, _4941, _4942)));  // [sem: invLength]
              _4945 = _4940 * _4944;
              _4946 = _4941 * _4944;
              _4947 = _4942 * _4944;
              _4959 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4960 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
              _4963 = saturate(_4959 * _4959);  // [sem: expr_sat]
              _4964 = saturate(_4960 * _4960);  // [sem: expr_sat]
              _4978 = dot(float3((-0.0f - _4945), (-0.0f - _4946), (-0.0f - _4947)), float3(_3671, _3672, _3673));
              _4980 = saturate(dot(float3(_4945, _4946, _4947), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
              _4982 = saturate(1.0f - _4483);  // [sem: expr_sat]
              _4983 = _4982 * _4982;
              _4985 = (_4983 * _4983) * _4982;
              _5001 = 1.0f - ((_4484 * _4484) * 0.9999f);
              _5008 = (max((((3.1830987e-05f / (_5001 * _5001)) * (0.5f / ((((_4980 * 0.9999f) + 0.0001f) * _4978) + (_4980 * ((_4978 * 0.9999f) + 0.0001f))))) * (lerp(_4985, 1.0f, 0.08f))), 0.0f) * saturate(_4978)) + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3(_4945, _4946, _4947)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5013 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_4964 * _4964) * (3.0f - (_4964 * 2.0f)))) * (1.0f - ((_4963 * _4963) * (3.0f - (_4963 * 2.0f)))));
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = ((((_5013 * _3674) * _4895) * _5008) + _4886);
              _5034 = ((((_5013 * _3675) * _4896) * _5008) + _4887);
              _5035 = ((((_5013 * _3676) * _4897) * _5008) + _4888);
            } else {
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4892;
              _5031 = _4893;
              _5032 = _4894;
              _5033 = _4886;
              _5034 = _4887;
              _5035 = _4888;
            }
          }
        }
      }
    }
    _5042 = _5027 + _3106;
    _5043 = _5028 + _3107;
    _5044 = _5029 + _3108;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5042 += _rndx_foliageTransR;
    _5043 += _rndx_foliageTransG;
    _5044 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5047 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5047)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5047)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5042)), (half)(half(_5043)), (half)(half(_5044)), 1.0f);
    }
    _5062 = ((uint)(_3530 & 24) > (uint)23);
    if (_3604) {
      _5079 = saturate(exp2((_3599 * _3599) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5079 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _1016), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _5101 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _5101 = 0.0f;  // [sem: expr_sat]
    }
    _5114 = exp2(((-0.0f - ((_underwaterLightExtinction * _5101) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5127 = select(_3601, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5079) * select((_188 && _5062), (1.0f - _1016), 1.0f)));
    _5131 = min(60000.0f, ((((_2816 * _2555) * _2821) - min(0.0f, (-0.0f - (_5033 * _5114)))) * _5127));
    _5132 = min(60000.0f, ((((_2817 * _2556) * _2821) - min(0.0f, (-0.0f - (_5034 * _5114)))) * _5127));
    _5133 = min(60000.0f, ((((_2818 * _2557) * _2821) - min(0.0f, (-0.0f - (_5035 * _5114)))) * _5127));
    _5136 = 1.0f - _renderParams.x;
    _5150 = select(((_3600 == 54) || ((_3530 & -5) == 33)), 0.0f, _3105);
    _5151 = float(half((_renderParams.x * _3474) + _5136));
    _5152 = float(half((_renderParams.x * _3475) + _5136));
    _5153 = float(half((_renderParams.x * _3476) + _5136));
    if (_3573) {
      _5160 = saturate(((_5151 + _5152) + _5153) * 1.2f);  // [sem: expr_sat]
    } else {
      _5160 = 1.0f;  // [sem: expr_sat]
    }
    _5161 = float(_5150);
    _5167 = (0.7f / min(max(max(max(_5151, _5152), _5153), 0.01f), 0.7f)) * _5160;
    _5174 = ((_5167 * _5151) + -0.04f) * _5161;
    _5175 = ((_5167 * _5152) + -0.04f) * _5161;
    _5176 = ((_5167 * _5153) + -0.04f) * _5161;
    _5177 = _5174 + 0.04f;
    _5178 = _5175 + 0.04f;
    _5179 = _5176 + 0.04f;
    if (_3630 || (_3695 || (_3694 || ((_3530 == 33) || (_3530 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5191 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1030), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5195 = _5191.x;
      _5196 = _5191.y;
    } else {
      _5195 = _2814;
      _5196 = _2815;
    }
    _5200 = (_5195 * _5177) + _5196;
    _5201 = (_5195 * _5178) + _5196;
    _5202 = (_5195 * _5179) + _5196;
    _5204 = (1.0f - _5195) - _5196;
    _5211 = ((0.96f - _5174) * 0.04761905f) + _5177;
    _5212 = ((0.96f - _5175) * 0.04761905f) + _5178;
    _5213 = ((0.96f - _5176) * 0.04761905f) + _5179;
    _5230 = saturate(1.0f - _3100);  // [sem: expr_sat]
    _5231 = (((_5200 * _5211) / (1.0f - (_5204 * _5211))) * _5204) * _5230;
    _5232 = (((_5201 * _5212) / (1.0f - (_5204 * _5212))) * _5204) * _5230;
    _5233 = (((_5202 * _5213) / (1.0f - (_5204 * _5213))) * _5204) * _5230;
    _5244 = float(1.0h - _5150);
    _5254 = half(((_5151 * _5244) * saturate((1.0f - _5200) - _5231)) + _5231);
    _5255 = half(((_5152 * _5244) * saturate((1.0f - _5201) - _5232)) + _5232);
    _5256 = half(((_5153 * _5244) * saturate((1.0f - _5202) - _5233)) + _5233);
    if (_3530 == 65) {
      _5266 = max(1e-06f, _exposure2.x);
      _5274 = (exp2(log2(saturate(dot(float3(_3513, _3514, _3515), float3(_1022, _1023, _1024)))) * 16.0f) * 50.265484f) / (((_5266 * _5266) * 1e+06f) + 1.0f);
      _5291 = (((((float(_5254) * _5042) * _5274) - _5042) * _980) + _5042);
      _5292 = (((((float(_5255) * _5043) * _5274) - _5043) * _980) + _5043);
      _5293 = (((((float(_5256) * _5044) * _5274) - _5044) * _980) + _5044);
    } else {
      _5291 = _5042;
      _5292 = _5043;
      _5293 = _5044;
    }
    _5298 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x) * 0.31830987f;
    if (_3601 && (_renderParams2.x == 0.0f)) {
      _5320 = true;
      _5321 = (half)(exp2((half)((half)(log2(_5254)) * 0.5h)));
      _5322 = (half)(exp2((half)((half)(log2(_5255)) * 0.5h)));
      _5323 = (half)(exp2((half)((half)(log2(_5256)) * 0.5h)));
    } else {
      _5320 = false;
      _5321 = _5254;
      _5322 = _5255;
      _5323 = _5256;
    }
    _5324 = float(_5321);
    _5325 = float(_5322);
    _5326 = float(_5323);
    _5330 = (min(65535.0f, _5030) + _3109) + (_5324 * ((_5298 * _3462) + _5291));
    _5331 = (min(65535.0f, _5031) + _3110) + (_5325 * ((_5298 * _3463) + _5292));
    _5332 = (min(65535.0f, _5032) + _3111) + (_5326 * ((_5298 * _3464) + _5293));
    _5361 = exp2((saturate(_450) * 20.0f) + -8.0f) + -0.00390625f;
    _5362 = _5361 * select((_447 < 0.04045f), (_447 * 0.07739938f), exp2(log2((_447 + 0.055f) * 0.94786733f) * 2.4f));
    _5363 = _5361 * select((_448 < 0.04045f), (_448 * 0.07739938f), exp2(log2((_448 + 0.055f) * 0.94786733f) * 2.4f));
    _5364 = _5361 * select((_449 < 0.04045f), (_449 * 0.07739938f), exp2(log2((_449 + 0.055f) * 0.94786733f) * 2.4f));
    _5377 = ((_5362 * 0.61312f) + (_5363 * 0.33951f)) + (_5364 * 0.04737f);
    _5378 = ((_5362 * 0.0702f) + (_5363 * 0.91636f)) + (_5364 * 0.01345f);
    _5379 = ((_5362 * 0.02062f) + (_5363 * 0.10958f)) + (_5364 * 0.8698f);
    if (_375) {
      _5385 = (_5377 + _5330);
      _5386 = (_5378 + _5331);
      _5387 = (_5379 + _5332);
    } else {
      _5385 = _5330;
      _5386 = _5331;
      _5387 = _5332;
    }
    _5397 = (_5385 * select(_5320, _5324, 1.0f)) + (_5131 * _5161);
    _5398 = (_5386 * select(_5320, _5325, 1.0f)) + (_5132 * _5161);
    _5399 = (_5387 * select(_5320, _5326, 1.0f)) + (_5133 * _5161);
    if (!_145) {
      _5401 = QuadReadLaneAt(_5397, 0);
      _5402 = QuadReadLaneAt(_5398, 0);
      _5403 = QuadReadLaneAt(_5399, 0);
      _5404 = QuadReadLaneAt(_5397, 1);
      _5405 = QuadReadLaneAt(_5398, 1);
      _5406 = QuadReadLaneAt(_5399, 1);
      _5410 = QuadReadLaneAt(_5397, 2);
      _5411 = QuadReadLaneAt(_5398, 2);
      _5412 = QuadReadLaneAt(_5399, 2);
      _5416 = QuadReadLaneAt(_5397, 3);
      _5417 = QuadReadLaneAt(_5398, 3);
      _5418 = QuadReadLaneAt(_5399, 3);
      _5426 = ((((_5404 + _5401) + _5410) + _5416) * 0.25f);
      _5427 = ((((_5405 + _5402) + _5411) + _5417) * 0.25f);
      _5428 = ((((_5406 + _5403) + _5412) + _5418) * 0.25f);
    } else {
      _5426 = _5397;
      _5427 = _5398;
      _5428 = _5399;
    }
    _5431 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_5431) {
      _5433 = dot(float3(_5426, _5427, _5428), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _5426), min(60000.0f, _5427), min(60000.0f, _5428), min(60000.0f, select((_1621 != 0), (-0.0f - _5433), _5433)));
    }
    if (!_145) {
      _5446 = QuadReadLaneAt(_5131, 0);
      _5447 = QuadReadLaneAt(_5132, 0);
      _5448 = QuadReadLaneAt(_5133, 0);
      _5449 = QuadReadLaneAt(_5131, 1);
      _5450 = QuadReadLaneAt(_5132, 1);
      _5451 = QuadReadLaneAt(_5133, 1);
      _5455 = QuadReadLaneAt(_5131, 2);
      _5456 = QuadReadLaneAt(_5132, 2);
      _5457 = QuadReadLaneAt(_5133, 2);
      _5461 = QuadReadLaneAt(_5131, 3);
      _5462 = QuadReadLaneAt(_5132, 3);
      _5463 = QuadReadLaneAt(_5133, 3);
      _5471 = ((((_5449 + _5446) + _5455) + _5461) * 0.25f);
      _5472 = ((((_5450 + _5447) + _5456) + _5462) * 0.25f);
      _5473 = ((((_5451 + _5448) + _5457) + _5463) * 0.25f);
    } else {
      _5471 = _5131;
      _5472 = _5132;
      _5473 = _5133;
    }
    _5496 = (min(_exposure0.y, 20.0f) * 0.01f) * select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
    _5503 = max(min(60000.0f, (_5496 * (pow(_5471, 1.25f)))), 1e-05f);
    _5504 = max(min(60000.0f, (_5496 * (pow(_5472, 1.25f)))), 1e-05f);
    _5505 = max(min(60000.0f, (_5496 * (pow(_5473, 1.25f)))), 1e-05f);
    _5511 = (max(max(_5503, _5504), _5505) + min(min(_5503, _5504), _5505)) * 0.5f;
    _5515 = min(_5511, 100.0f);
    _5516 = _5515 * (_5503 / _5511);
    _5517 = _5515 * (_5504 / _5511);
    _5518 = _5515 * (_5505 / _5511);
    _5519 = (float)((int)(_102));
    _5520 = (float)((int)(_104));
    _5529 = (float)((uint)((uint)(_glareSourceSpecularSize.x)));
    _5530 = (float)((uint)((uint)(_glareSourceSpecularSize.y)));
    _5531 = _5529 * _bufferSizeAndInvSize.z;
    _5533 = _5530 * _bufferSizeAndInvSize.w;
    _5537 = (int)(floor(_5531 * (_5519 + 1.0f)));
    _5538 = (int)(floor(_5533 * (_5520 + 1.0f)));
    if (_5431) {
      [branch]
      if ((_5538 != ((int)(floor(_5533 * (_5520 + -1.0f))))) && (_5537 != ((int)(floor(_5531 * (_5519 + -1.0f)))))) {
        _5558 = ((((float)((int)(_5537))) + 0.5f) / _5529) + _1108;
        _5559 = ((((float)((int)(_5538))) + 0.5f) / _5530) - _1109;
        _5571 = select((((_5558 < 0.0f) || (_5558 > 1.0f)) || ((_5559 < 0.0f) || (_5559 > 1.0f))), 1.0f, saturate(max(_glareSourceSpecularHistoryWeight, max(_1820, saturate(1.0f - (saturate(_1655) * 2.0f))))));
        [branch]
        if (_5571 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _5576 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5558, _5559), 0.0f);
          _5583 = min(0.0f, (-0.0f - _5576.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5584 = min(0.0f, (-0.0f - _5576.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5585 = min(0.0f, (-0.0f - _5576.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5596 = (((_5583 + _5516) * _5571) - _5583);
          _5597 = (((_5584 + _5517) * _5571) - _5584);
          _5598 = (((_5585 + _5518) * _5571) - _5585);
        } else {
          _5596 = _5516;
          _5597 = _5517;
          _5598 = _5518;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_5537, _5538)] = float3(_5596, _5597, _5598);
      }
    }
    if (_5062) {
      _5610 = ((_5150 == 0.0h) && (((_5321 < 0.010002136h) && (_5322 < 0.010002136h)) && (_5323 < 0.010002136h)));
    } else {
      _5610 = false;
    }
    if ((_5062 || ((_3530 == 96) || _3601)) || ((_124 <= 10.0f) && _3630)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5131)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5132)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5133)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2567)))))));
      _5640 = _5385;
      _5641 = _5386;
      _5642 = _5387;
    } else {
      _5640 = (_5385 + _5131);
      _5641 = (_5386 + _5132);
      _5642 = (_5387 + _5133);
    }
    if (_375 && ((uint)((int)(_3530) + (int)(-52)) > (uint)15)) {
      _5647 = dot(float3(_5377, _5378, _5379), float3(0.212671f, 0.71516f, 0.072169f));
      _5651 = max((max(_5647, 1.0f) / max(_5647, 0.1f)), 0.0f);
      _5662 = ((_5640 - _5377) + (_5651 * _5377));
      _5663 = ((_5641 - _5378) + (_5651 * _5378));
      _5664 = ((_5642 - _5379) + (_5651 * _5379));
    } else {
      _5662 = _5640;
      _5663 = _5641;
      _5664 = _5642;
    }
    _5665 = min(60000.0f, _5662);
    _5666 = min(60000.0f, _5663);
    _5667 = min(60000.0f, _5664);
    if (!_129) {
      [branch]
      if (_5610) {
        _5672 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _5673 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _5674 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _5679 = (_5672 + _5665);
        _5680 = (_5673 + _5666);
        _5681 = (_5674 + _5667);
      } else {
        _5679 = _5665;
        _5680 = _5666;
        _5681 = _5667;
      }
      if (!(_renderParams.y == 0.0f)) {
        _5690 = dot(float3(_5679, _5680, _5681), float3(0.212671f, 0.71516f, 0.072169f));
        _5691 = min((max(0.01f, _exposure3.w) * 4096.0f), _5690);
        _5695 = max(1e-09f, _5690);
        _5700 = ((_5691 * _5679) / _5695);
        _5701 = ((_5691 * _5680) / _5695);
        _5702 = ((_5691 * _5681) / _5695);
      } else {
        _5700 = _5679;
        _5701 = _5680;
        _5702 = _5681;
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
        float _rndx_ao = lerp(1.0f, float(_956.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5700 *= _rndx_ao;
        _5701 *= _rndx_ao;
        _5702 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_5700, _5701, _5702, 1.0f);
    }
  }
}
