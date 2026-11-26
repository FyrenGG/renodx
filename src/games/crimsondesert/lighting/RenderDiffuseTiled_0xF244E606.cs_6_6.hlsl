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

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t85, space36);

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
  bool _970;
  bool _973;
  bool _974;
  float _992;
  float _1003;
  float _1004;
  half _1014;
  half _1015;
  half _1016;
  half _1017;
  half _1018;
  float _1019;
  float _1020;
  float _1032;
  bool _1055;
  float _1064;
  float _1105;
  float _1106;
  float _1197;
  float _1275;
  float _1456;
  float _1457;
  float _1458;
  float _1459;
  int _1460;
  float _1623;
  int _1624;
  float _1681;
  float _1721;
  float _1808;
  float _1809;
  float _1810;
  float _1811;
  float _1813;
  float _1814;
  float _1815;
  float _1816;
  float _1820;
  float _1821;
  float _1822;
  float _1823;
  float _1824;
  float _1850;
  half _1876;
  bool _1889;
  half _1932;
  int _1933;
  float _1934;
  float _1935;
  float _1936;
  float _1954;
  float _2058;
  float _2077;
  float _2081;
  float _2105;
  float _2211;
  bool _2212;
  float _2213;
  float _2230;
  float _2239;
  float _2256;
  float _2371;
  int _2372;
  int _2373;
  float _2374;
  float _2375;
  float _2376;
  float _2377;
  float _2542;
  float _2543;
  float _2544;
  float _2545;
  float _2618;
  float _2631;
  float _2632;
  float _2633;
  float _2687;
  float _2688;
  float _2752;
  float _2753;
  float _2754;
  float _2823;
  float _2824;
  float _2825;
  float _2840;
  float _2841;
  float _2842;
  float _2843;
  float _2844;
  bool _2906;
  bool _2907;
  float _2945;
  float _2946;
  float _2947;
  float _2948;
  float _3014;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3055;
  float _3056;
  float _3057;
  float _3072;
  float _3073;
  float _3074;
  float _3075;
  float _3104;
  float _3105;
  float _3106;
  float _3107;
  float _3108;
  half _3115;
  half _3116;
  half _3117;
  half _3118;
  half _3119;
  float _3120;
  float _3126;
  half _3127;
  half _3128;
  half _3129;
  half _3130;
  half _3131;
  float _3132;
  float _3133;
  float _3134;
  float _3135;
  float _3136;
  float _3137;
  half _3174;
  half _3175;
  half _3176;
  float _3191;
  float _3192;
  float _3193;
  float _3217;
  float _3251;
  float _3275;
  float _3340;
  float _3438;
  float _3439;
  float _3440;
  bool _3508;
  bool _3529;
  bool _3531;
  bool _3532;
  float _3555;
  int _3556;
  float _3557;
  float _3558;
  float _3559;
  float _3560;
  float _3607;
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
  float _3883;
  float _4049;
  float _4050;
  float _4051;
  float _4052;
  float _4053;
  float _4054;
  float _4055;
  float _4056;
  float _4057;
  float _4229;
  float _4230;
  float _4231;
  float _4232;
  float _4233;
  float _4234;
  float _4235;
  float _4236;
  float _4237;
  float _4327;
  float _4328;
  float _4329;
  float _4368;
  float _4369;
  float _4370;
  float _4373;
  float _4374;
  float _4375;
  float _4401;
  float _4402;
  float _4403;
  float _4404;
  float _4405;
  float _4406;
  float _4474;
  float _4475;
  float _4476;
  float _4477;
  float _4478;
  float _4479;
  float _4480;
  float _4481;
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
  float _4523;
  float _4535;
  float _4536;
  float _4537;
  float _4549;
  float _4550;
  float _4551;
  float _4854;
  float _4870;
  float _4871;
  float _4872;
  float _4873;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4878;
  float _4889;
  float _4890;
  float _4891;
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
  float _4914;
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
  float _4941;
  float _4942;
  float _5057;
  float _5058;
  float _5059;
  float _5060;
  float _5061;
  float _5062;
  float _5063;
  float _5064;
  float _5065;
  float _5109;
  float _5146;
  float _5147;
  float _5148;
  float _5313;
  float _5314;
  float _5315;
  float _5316;
  float _5317;
  float _5318;
  float _5335;
  half _5396;
  float _5397;
  float _5435;
  float _5436;
  float _5531;
  float _5532;
  float _5533;
  bool _5560;
  half _5561;
  half _5562;
  half _5563;
  float _5625;
  float _5626;
  float _5627;
  float _5666;
  float _5667;
  float _5668;
  float _5711;
  float _5712;
  float _5713;
  float _5870;
  float _5871;
  float _5872;
  bool _5884;
  float _5923;
  float _5924;
  float _5925;
  float _5945;
  float _5946;
  float _5947;
  float _5962;
  float _5963;
  float _5964;
  float _5983;
  float _5984;
  float _5985;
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
  bool _967;
  bool _979;
  bool _980;
  float _983;
  bool _985;
  bool _987;
  uint _994;
  half _1005;
  bool _1009;
  int _1021;
  bool _1022;
  bool _1023;
  bool _1024;
  float _1025;
  float _1026;
  float _1027;
  float _1028;
  float _1033;
  int _1034;
  bool _1035;
  float _1066;
  float _1067;
  float _1068;
  float _1070;
  float _1071;
  float _1072;
  float _1074;
  float _1075;
  float _1076;
  float _1078;
  float _1079;
  float _1080;
  float _1092;
  float2 _1099;
  float _1108;
  float _1110;
  float _1111;
  float _1112;
  float _1113;
  float _1114;
  float _1122;
  float _1124;
  float _1125;
  float _1128;
  float _1129;
  int _1132;
  int _1133;
  float _1134;
  float _1135;
  float _1138;
  float _1139;
  float _1140;
  float _1141;
  int4 _1144;
  int _1167;
  float _1188;
  float _1189;
  float _1190;
  float _1192;
  float _1193;
  float _1194;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1212;
  float _1229;
  float _1230;
  float _1233;
  bool _1248;
  float _1250;
  float _1252;
  bool _1256;
  float _1259;
  float _1260;
  float _1261;
  float _1281;
  float _1283;
  float _1288;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1295;
  float _1297;
  float _1310;
  float _1311;
  float _1312;
  float _1313;
  int _1315;
  int _1316;
  int _1317;
  int _1318;
  bool _1340;
  int _1342;
  bool _1344;
  int _1346;
  bool _1348;
  int _1350;
  bool _1352;
  bool _1365;
  bool _1367;
  bool _1376;
  bool _1398;
  int4 _1462;
  float _1481;
  float _1482;
  float _1483;
  float _1485;
  float _1490;
  float _1505;
  float _1506;
  float _1507;
  float _1509;
  float _1514;
  float _1529;
  float _1530;
  float _1531;
  float _1533;
  float _1538;
  float _1553;
  float _1554;
  float _1555;
  float _1557;
  float _1562;
  float _1565;
  float _1582;
  float _1583;
  float _1584;
  float _1585;
  float _1590;
  float _1592;
  float _1594;
  float _1596;
  float _1598;
  float _1599;
  float _1600;
  float _1601;
  int _1604;
  int _1605;
  int _1613;
  int _1615;
  float _1626;
  float _1628;
  float _1631;
  float _1634;
  uint _1635;
  half4 _1637;
  uint _1642;
  half4 _1643;
  half4 _1648;
  half4 _1653;
  float _1658;
  float _1667;
  float _1672;
  float _1683;
  float _1685;
  bool _1686;
  float _1687;
  float4 _1690;
  float _1695;
  float _1698;
  float _1700;
  float _1701;
  float _1702;
  float _1703;
  float _1716;
  float _1762;
  float _1763;
  float _1764;
  float _1780;
  float _1781;
  float _1782;
  float _1787;
  float _1803;
  float _1831;
  float _1832;
  float _1833;
  float _1841;
  float _1842;
  float _1843;
  float _1851;
  float _1857;
  float _1867;
  float _1868;
  float _1869;
  float _1871;
  float _1877;
  bool _1881;
  bool _1891;
  half _1894;
  uint _1917;
  int _1919;
  float4 _1926;
  float _1927;
  float _1928;
  float _1937;
  float _1938;
  float _1942;
  float _1945;
  float _1957;
  float _1958;
  float _1960;
  float _1961;
  float _1962;
  float _1964;
  float _1965;
  float _1966;
  float _1968;
  float _1969;
  float _1970;
  float _1972;
  float _1973;
  float _1974;
  float _1976;
  float _1980;
  float _1984;
  float _1986;
  float _1994;
  float _1995;
  float _1996;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  float _2007;
  int _2009;
  bool _2012;
  float _2014;
  float _2015;
  float _2016;
  float _2017;
  float _2018;
  float _2020;
  float _2023;
  float _2049;
  float _2060;
  float _2066;
  float _2083;
  float _2087;
  float _2091;
  float _2106;
  float _2107;
  float _2120;
  float _2121;
  float _2122;
  float _2123;
  float _2140;
  float _2141;
  float _2142;
  float _2143;
  float _2163;
  float _2179;
  float _2181;
  float _2197;
  float _2214;
  float _2215;
  bool _2217;
  float _2235;
  float _2249;
  float _2257;
  bool _2259;
  float _2266;
  float _2267;
  float _2270;
  float _2271;
  int _2274;
  int _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2288;
  float _2291;
  int4 _2307;
  int _2314;
  float _2343;
  float _2344;
  float _2345;
  float _2346;
  uint _2378;
  half4 _2380;
  float _2386;
  uint _2387;
  half4 _2388;
  float _2394;
  half4 _2395;
  float _2401;
  half4 _2402;
  float _2408;
  float _2477;
  float _2479;
  float _2481;
  float _2483;
  float _2484;
  float _2493;
  float _2500;
  float _2501;
  float _2503;
  float _2510;
  float _2548;
  float _2550;
  float _2553;
  float _2554;
  float _2555;
  float _2556;
  float _2569;
  float _2579;
  float _2580;
  float _2581;
  float _2593;
  float _2598;
  bool _2599;
  int _2601;
  float _2608;
  float _2620;
  bool _2621;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2635;
  float _2636;
  float _2637;
  bool _2639;
  float _2640;
  float _2641;
  float _2642;
  float2 _2657;
  float2 _2663;
  float _2670;
  float _2671;
  float _2673;
  float _2681;
  float _2683;
  float _2690;
  float _2693;
  float _2694;
  float _2696;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2705;
  float _2706;
  float4 _2711;
  float _2715;
  float _2716;
  float _2717;
  float _2719;
  float _2723;
  float _2724;
  float _2725;
  float _2727;
  float2 _2740;
  float _2747;
  float _2760;
  float2 _2765;
  float2 _2770;
  float _2774;
  float _2776;
  float _2793;
  float _2797;
  float _2798;
  float _2799;
  float _2806;
  float2 _2830;
  float _2847;
  float _2849;
  float _2851;
  float _2853;
  float _2854;
  float _2855;
  float _2856;
  float _2877;
  float _2879;
  float _2880;
  float _2881;
  float4 _2887;
  int _2911;
  bool _2917;
  int _2920;
  int _2921;
  float _2927;
  float _2928;
  float4 _2939;
  float _2950;
  float _2952;
  float _2955;
  float _2958;
  float _2971;
  float _2972;
  float _2973;
  float _2978;
  int _2980;
  float _2983;
  float _2994;
  float _3012;
  float _3024;
  bool _3025;
  float _3028;
  float _3076;
  float _3077;
  float _3078;
  float _3083;
  float _3086;
  float _3093;
  float _3094;
  half4 _3139;
  uint _3146;
  float _3162;
  float _3163;
  float _3164;
  float _3166;
  float _3178;
  bool _3179;
  float _3182;
  float _3185;
  float _3186;
  float _3188;
  float _3189;
  float _3196;
  float _3200;
  float _3202;
  float _3206;
  float _3208;
  float _3209;
  float _3212;
  float _3219;
  float _3224;
  float _3226;
  float _3234;
  float _3236;
  float _3240;
  float _3242;
  float _3243;
  float _3246;
  float _3253;
  float _3258;
  float _3260;
  float _3266;
  float _3267;
  float _3268;
  float _3269;
  float _3277;
  float _3279;
  float _3280;
  float _3281;
  float _3282;
  float _3283;
  float _3284;
  float _3285;
  float _3291;
  float _3296;
  float _3298;
  float _3302;
  float _3310;
  float _3317;
  float2 _3345;
  int _3349;
  float _3362;
  float _3363;
  float _3367;
  float _3369;
  float _3385;
  float _3386;
  float _3387;
  float _3403;
  float _3405;
  float _3411;
  float _3419;
  float _3423;
  float _3426;
  float _3432;
  float _3451;
  float _3452;
  float _3460;
  float _3462;
  float _3469;
  float _3470;
  float _3471;
  float _3472;
  float _3488;
  float _3489;
  float _3490;
  float _3492;
  float _3494;
  float _3496;
  float _3497;
  float _3498;
  float _3499;
  float _3500;
  float _3501;
  float _3502;
  float _3510;
  float _3511;
  bool _3514;
  bool _3517;
  bool _3526;
  float _3539;
  float _3540;
  float _3541;
  uint16_t _3543;
  bool _3563;
  float _3567;
  float _3568;
  float _3569;
  float _3570;
  float _3572;
  float _3573;
  float _3581;
  float _3586;
  float _3587;
  float _3588;
  float _3590;
  float _3591;
  float _3592;
  float _3593;
  bool _3594;
  float _3598;
  float _3614;
  float _3624;
  float _3625;
  float _3626;
  float _3627;
  int _3628;
  bool _3629;
  bool _3632;
  float _3635;
  float _3646;
  float _3655;
  float _3656;
  bool _3658;
  float _3660;
  float _3661;
  float _3662;
  bool _3664;
  float _3687;
  float _3690;
  float _3693;
  float _3694;
  float _3696;
  float _3697;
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
  float _3726;
  float _3728;
  int _3732;
  int _3736;
  float _3755;
  float _3759;
  float4 _3764;
  float _3771;
  float _3772;
  float _3773;
  float _3774;
  float _3785;
  float _3786;
  float _3792;
  float _3796;
  float _3797;
  float _3798;
  float _3802;
  float _3803;
  float _3804;
  float _3811;
  float _3815;
  float _3820;
  float _3822;
  float _3824;
  int _3826;
  float _3831;
  float _3833;
  float _3834;
  float _3836;
  float _3837;
  float _3838;
  float _3839;
  float _3840;
  float _3844;
  float _3845;
  float _3846;
  float _3847;
  float _3849;
  float _3855;
  float _3861;
  float _3862;
  float _3868;
  float _3871;
  float _3887;
  float _3896;
  float _3901;
  float _3907;
  float _3908;
  float _3912;
  float _3913;
  float _3918;
  float _3930;
  float _3934;
  float _3944;
  float _3945;
  float _3949;
  float _3951;
  float _3952;
  float _3968;
  float _3975;
  float _3985;
  float _3996;
  float _4001;
  float _4020;
  float _4022;
  float _4024;
  float _4026;
  float _4033;
  float _4034;
  float _4035;
  float _4045;
  float _4046;
  float _4047;
  bool _4059;
  bool _4060;
  bool _4061;
  float _4068;
  float _4076;
  float _4082;
  float _4083;
  float _4084;
  float _4085;
  float _4086;
  float _4087;
  float _4088;
  float _4095;
  float _4108;
  float _4111;
  float _4112;
  float _4114;
  float _4117;
  float _4118;
  float _4119;
  float _4123;
  float _4124;
  float _4125;
  float _4126;
  float _4127;
  float _4128;
  float _4140;
  float _4144;
  float _4148;
  float _4149;
  float _4150;
  float _4151;
  float _4163;
  float _4167;
  float _4183;
  float _4188;
  float _4189;
  float _4199;
  float _4224;
  float _4240;
  float _4241;
  float _4242;
  float _4243;
  float _4246;
  float _4247;
  float _4248;
  float _4253;
  float _4254;
  float _4281;
  float _4284;
  float _4285;
  float _4287;
  float _4290;
  float _4291;
  float _4295;
  float _4296;
  float _4297;
  float _4299;
  float _4300;
  float _4312;
  float _4316;
  float _4337;
  float _4349;
  float _4353;
  float _4360;
  float _4377;
  float _4378;
  float _4387;
  float _4411;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4419;
  float _4420;
  float _4422;
  float _4423;
  float _4424;
  float _4425;
  float _4426;
  float _4427;
  float _4428;
  float _4430;
  float _4432;
  float _4434;
  float _4445;
  float _4448;
  float _4503;
  float _4504;
  float _4505;
  float _4527;
  float _4541;
  float _4553;
  float _4557;
  float _4558;
  float _4560;
  float _4565;
  float _4573;
  float _4579;
  float _4581;
  float _4586;
  float _4601;
  float _4611;
  float _4614;
  float _4621;
  float _4622;
  float _4623;
  float _4629;
  float2 _4638;
  float2 _4641;
  float2 _4644;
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
  float _4670;
  float _4680;
  float _4681;
  float _4682;
  float _4683;
  float _4684;
  float _4685;
  float _4693;
  float _4694;
  float _4695;
  float _4696;
  float _4698;
  float _4699;
  float _4700;
  float _4701;
  float _4702;
  float _4703;
  float _4707;
  float _4708;
  float _4718;
  float _4741;
  float _4745;
  float _4749;
  float _4767;
  float _4774;
  float _4775;
  float _4776;
  float _4780;
  float _4787;
  float _4794;
  float _4802;
  float _4823;
  float _4855;
  float _4865;
  float _4892;
  float _4893;
  float _4894;
  float _4896;
  float _4898;
  float _4900;
  float _4935;
  float _4937;
  float _4944;
  float _4947;
  float _4948;
  float _4950;
  float4 _4958;
  float _4962;
  float _4963;
  float _4964;
  float _4966;
  float _4970;
  float _4971;
  float _4972;
  float _4974;
  float _4975;
  float _4976;
  float _4977;
  float _4989;
  float _4990;
  float _4993;
  float _4994;
  float _5008;
  float _5010;
  float _5012;
  float _5013;
  float _5015;
  float _5031;
  float _5038;
  float _5043;
  float _5072;
  float _5073;
  float _5074;
  int _5076;
  uint _5077;
  bool _5092;
  float _5099;
  float _5111;
  float _5131;
  float _5133;
  float _5137;
  float _5140;
  float _5141;
  float _5143;
  float _5144;
  float _5154;
  float _5157;
  float _5158;
  float _5162;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5173;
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
  float _5202;
  float _5227;
  float _5228;
  float _5229;
  float _5230;
  float _5243;
  float _5244;
  float _5245;
  float _5246;
  float _5247;
  float _5248;
  float _5249;
  float _5251;
  float _5256;
  float _5258;
  float _5261;
  float _5264;
  float _5275;
  float _5276;
  float _5282;
  float _5293;
  float _5320;
  float _5324;
  float _5326;
  float _5327;
  float _5330;
  float _5337;
  float _5342;
  float _5344;
  float _5348;
  float _5361;
  float _5365;
  float _5366;
  float _5367;
  float _5369;
  float _5370;
  half _5377;
  half _5378;
  half _5379;
  int _5380;
  float _5398;
  float _5399;
  float _5400;
  float _5401;
  float _5407;
  float _5414;
  float _5415;
  float _5416;
  float _5417;
  float _5418;
  float _5419;
  float2 _5431;
  float _5440;
  float _5441;
  float _5442;
  float _5444;
  float _5451;
  float _5452;
  float _5453;
  float _5470;
  float _5471;
  float _5472;
  float _5473;
  float _5484;
  half _5494;
  half _5495;
  half _5496;
  float _5505;
  float _5506;
  float _5514;
  float _5538;
  float _5546;
  float _5564;
  float _5565;
  float _5566;
  float _5570;
  float _5571;
  float _5572;
  float _5601;
  float _5602;
  float _5603;
  float _5604;
  float _5617;
  float _5618;
  float _5619;
  float _5637;
  float _5638;
  float _5639;
  float _5641;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5650;
  float _5651;
  float _5652;
  float _5656;
  float _5657;
  float _5658;
  bool _5671;
  float _5673;
  float _5686;
  float _5687;
  float _5688;
  float _5689;
  float _5690;
  float _5691;
  float _5695;
  float _5696;
  float _5697;
  float _5701;
  float _5702;
  float _5703;
  int _5728;
  float _5733;
  float _5736;
  float _5737;
  float _5744;
  float _5745;
  float _5746;
  float _5752;
  float _5756;
  float _5760;
  float _5761;
  float _5765;
  float _5766;
  int _5768;
  int _5769;
  float _5770;
  float _5771;
  float _5772;
  float _5774;
  int _5778;
  int _5779;
  float _5799;
  float _5800;
  float _5802;
  float _5812;
  float3 _5814;
  float _5824;
  float _5825;
  float _5826;
  float _5832;
  float _5836;
  float _5843;
  float _5844;
  float _5845;
  float3 _5850;
  float _5857;
  float _5858;
  float _5859;
  bool _5885;
  int _5910;
  float _5930;
  float _5934;
  float _5948;
  float _5949;
  float _5950;
  float _5955;
  float _5956;
  float _5957;
  float _5966;
  float _5970;
  float _5973;
  float _5974;
  float _5978;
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
      _325 = (half)(select(or((_121 == 24), (_121 == 29)), 0.0f, _176));
    } else {
      _322 = _208;
      _323 = _209;
      _324 = _210;
      _325 = _176;
    }
    _327 = __3__36__0__0__g_diffuseResult.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _331 = float(_327.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _332 = float(_327.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _333 = float(_327.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _335 = _renderParams2.y;
    _336 = (_335 > 0.0f);
    [branch]
    if (_336) {
      _339 = __3__36__0__0__g_sceneDiffuse.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _350 = (float(_339.x) + _331);
      _351 = (float(_339.y) + _332);
      _352 = (float(_339.z) + _333);
    } else {
      _350 = _331;
      _351 = _332;
      _352 = _333;
    }
    _354 = __3__36__0__0__g_specularResult.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    bool __defer_349_365 = false;
    if ((uint)_121 > (uint)11) {
      if (!or(((uint)_121 < (uint)21), (_121 == 107))) {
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
      _368 = (_121 == 40);
    }
    _376 = or(((uint)((int)(_121) + (int)(-27)) < (uint)2), or((_121 == 26), or(((uint)((int)(_121) + (int)(-105)) < (uint)2), _190)));
    _377 = float(_322);
    _378 = float(_323);
    _379 = float(_324);
    _381 = (_113 * 2.0f) + -1.0f;
    _383 = 1.0f - (_114 * 2.0f);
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
    _419 = mad(_398, _124, mad(_393, _383, (_388 * _381))) + _403;
    _420 = (mad(_395, _124, mad(_390, _383, (_385 * _381))) + _400) / _419;
    _421 = (mad(_396, _124, mad(_391, _383, (_386 * _381))) + _401) / _419;
    _422 = (mad(_397, _124, mad(_392, _383, (_387 * _381))) + _402) / _419;
    _424 = rsqrt(dot(float3(_420, _421, _422), float3(_420, _421, _422)));  // [sem: invLength]
    _425 = _424 * _420;
    _426 = _424 * _421;
    _427 = _424 * _422;
    _430 = or((_211 == 66), (_121 == 52));
    _431 = (_121 == 33);
    _433 = (_121 == 53);
    _437 = (_121 == 54);
    if (or(or(_437, or((_211 == 64), or(_433, or(_431, _430)))), or((_121 == 55), _376))) {
      _444 = __3__36__0__0__g_character.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_character_load]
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
          _496 = _121;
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
      _496 = _121;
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
        if (!(_514 > (frac(frac(dot(float2(((_511 * 32.665f) + _106), ((_511 * 11.815f) + _107)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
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
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_727, _586, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_727, _586, saturate(sqrt(exp2(_636 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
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
    _959 = __3__36__0__0__g_sceneAO.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_939_969 = false;
    if ((uint)_945 > (uint)11) {
      _967 = ((uint)_945 < (uint)19);
      if (!((uint)_945 < (uint)20)) {
        _970 = _967;
        __defer_939_969 = true;
      } else {
        _973 = _967;
        _974 = true;
      }
    } else {
      if (!((uint)_945 > (uint)10)) {
        _970 = false;
        __defer_939_969 = true;
      } else {
        _973 = false;
        _974 = true;
      }
    }
    if (__defer_939_969) {
      _973 = _970;
      _974 = (_945 == 107);
    }
    _979 = (_945 == 65);
    _980 = or(_979, or(_973, or((_945 == 96), _974)));
    _983 = select(_980, float(_941), 0.0f);
    _985 = ((uint)(_945 & 24) > (uint)23);
    if (_985) {
      _987 = (_945 == 29);
      if (_987) {
        _992 = float(saturate(_281));
      } else {
        _992 = 0.0f;
      }
      _994 = (uint)((half)(_280 * 255.0h));
      if (_189) {
        _1003 = select(((_994 & 128) != 0), 1.0f, 0.0f);
        _1004 = (((float)((uint)((uint)(_994 & 127)))) * 0.007874016f);
      } else {
        _1003 = 0.0f;
        _1004 = 0.0f;
      }
      _1005 = half(_1004);
      _1009 = (_1005 > 0.99902344h);
      _1014 = _1005;
      _1015 = (half)(select(or((_945 == 24), _987), 0.010002136f, _281));
      _1016 = (half)(select(_1009, 1.0f, _308));
      _1017 = (half)(select(_1009, 1.0f, _309));
      _1018 = (half)(select(_1009, 1.0f, _310));
      _1019 = _1003;
      _1020 = _992;
    } else {
      _1014 = (half)(select(_980, 0.0f, _941));
      _1015 = _281;
      _1016 = _308;
      _1017 = _309;
      _1018 = _310;
      _1019 = 0.0f;
      _1020 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1016), float(_1017), float(_1018));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1016 = half(_rndx_fscColor.x);
      _1017 = half(_rndx_fscColor.y);
      _1018 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1021 = _945 & -2;
    _1022 = (_1021 == 66);
    _1023 = (_945 == 52);
    _1024 = or(_1023, _1022);
    _1025 = -0.0f - _425;
    _1026 = -0.0f - _426;
    _1027 = -0.0f - _427;
    _1028 = dot(float3(_1025, _1026, _1027), float3(_377, _378, _379));
    if (_1024) {
      _1032 = abs(_1028);
    } else {
      _1032 = _1028;
    }
    _1033 = saturate(_1032);  // [sem: _1032_sat]
    _1034 = _119.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1035 = (_1034 == 0);
    if (_1035) {
      bool __defer_1036_1052 = false;
      if ((uint)_121 > (uint)50) {
        if (!or(((_119.x & 125) == 105), ((uint)_121 < (uint)68))) {
          __defer_1036_1052 = true;
        } else {
          _1055 = true;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              __defer_1036_1052 = true;
            } else {
              _1055 = true;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1036_1052 = true;
            } else {
              _1055 = true;
            }
          }
        } else {
          __defer_1036_1052 = true;
        }
      }
      if (__defer_1036_1052) {
        _1055 = (_121 == 98);
      }
    } else {
      _1055 = true;
    }
    [branch]
    if (_985) {
      _1064 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_103, _105, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1064 = _116.x;
    }
    _1066 = _projToPrevProj[0].x;
    _1067 = _projToPrevProj[1].x;
    _1068 = _projToPrevProj[3].x;
    _1070 = _projToPrevProj[0].y;
    _1071 = _projToPrevProj[1].y;
    _1072 = _projToPrevProj[3].y;
    _1074 = _projToPrevProj[0].z;
    _1075 = _projToPrevProj[1].z;
    _1076 = _projToPrevProj[3].z;
    _1078 = _projToPrevProj[0].w;
    _1079 = _projToPrevProj[1].w;
    _1080 = _projToPrevProj[3].w;
    _1092 = mad(_1076, _1064, mad(_1072, _383, (_1068 * _381))) + _1080;
    if (_1055) {
      _1099 = __3__36__0__0__g_velocity.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1105 = (_1099.x * 2.0f);
      _1106 = (_1099.y * 2.0f);
    } else {
      _1105 = (((mad(_1074, _1064, mad(_1070, _383, (_1066 * _381))) + _1078) / _1092) - _381);
      _1106 = (((mad(_1075, _1064, mad(_1071, _383, (_1067 * _381))) + _1079) / _1092) - _383);
    }
    _1108 = _nearFarProj.x;
    _1110 = _1108 / max(1e-07f, _1064);
    _1111 = _1105 * 0.5f;
    _1112 = _1106 * 0.5f;
    _1113 = _1111 + _113;
    _1114 = _114 - _1112;
    _1122 = select(or(or((_1113 < 0.0f), (_1113 > 1.0f)), or((_1114 < 0.0f), (_1114 > 1.0f))), 1.0f, 0.0f);
    _1124 = _bufferSizeAndInvSize.x;
    _1125 = _bufferSizeAndInvSize.y;
    _1128 = (_1124 * _1113) + -0.5f;
    _1129 = (_1125 * _1114) + -0.5f;
    _1132 = (int)(floor(_1128));
    _1133 = (int)(floor(_1129));
    _1134 = (float)((int)(_1132));
    _1135 = (float)((int)(_1133));
    _1138 = _bufferSizeAndInvSize.z;
    _1139 = _bufferSizeAndInvSize.w;
    _1140 = (_1134 + 0.5f) * _1138;
    _1141 = (_1135 + 0.5f) * _1139;
    _1144 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1140, _1141));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1167 = mad(((uint)((uint)(_1144.w)) >> 24), 16777216, mad(((uint)((uint)(_1144.z)) >> 24), 65536, mad(((uint)((uint)(_1144.y)) >> 24), 256, ((uint)((uint)(_1144.x)) >> 24))));
    if (_1035) {
      bool __defer_1168_1186 = false;
      if ((uint)_121 > (uint)50) {
        if (!or((_121 == 98), or(((_119.x & 125) == 105), ((uint)_121 < (uint)68)))) {
          __defer_1168_1186 = true;
        } else {
          _1197 = 0.0f;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              __defer_1168_1186 = true;
            } else {
              _1197 = 0.0f;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1168_1186 = true;
            } else {
              _1197 = 0.0f;
            }
          }
        } else {
          __defer_1168_1186 = true;
        }
      }
      if (__defer_1168_1186) {
        _1188 = _diffViewPosAccurate.x;
        _1189 = _diffViewPosAccurate.y;
        _1190 = _diffViewPosAccurate.z;
        _1192 = _viewDir.x;
        _1193 = _viewDir.y;
        _1194 = _viewDir.z;
        _1197 = dot(float3(_1192, _1193, _1194), float3(_1188, _1189, _1190));
      }
    } else {
      _1197 = 0.0f;
    }
    _1203 = _screenPercentage.x;
    _1204 = _screenPercentage.y;
    _1205 = _1203 * 2.0f;
    _1206 = _1205 * abs(_113 + -0.5f);
    _1207 = _1204 * 2.0f;
    _1208 = _1207 * abs(_114 + -0.5f);
    _1212 = sqrt(dot(float2(_1206, _1208), float2(_1206, _1208)) + 1.0f) * _1110;
    _1229 = _1205 * abs(_1113 + -0.5f);
    _1230 = _1207 * abs(_1114 + -0.5f);
    _1233 = sqrt(dot(float2(_1229, _1230), float2(_1229, _1230)) + 1.0f);
    _1248 = or(_368, ((uint)((int)(_945) + (int)(-97)) < (uint)2));
    _1250 = _1110 * _1110;
    _1252 = (_1250 * select(_1248, 0.5f, 0.2f)) + 1.0f;
    _1256 = ((uint)((int)(_945) + (int)(-51)) < (uint)17);
    if (_1256) {
      _1259 = _diffViewPosAccurate.x;
      _1260 = _diffViewPosAccurate.y;
      _1261 = _diffViewPosAccurate.z;
      _1275 = (1000.0f - (saturate((float)((bool)((sqrt(((_1259 * _1259) + (_1260 * _1260)) + (_1261 * _1261)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1275 = 50.0f;
    }
    _1281 = _temporalReprojectionParams.y;
    _1283 = select(_1256, 0.0f, ((max(0.0f, (_1110 + -1.0f)) * 0.1f) * _1281));
    _1288 = max(0.0f, (abs(_1212 - (_1233 * ((_1108 / max(1e-07f, (((float)((uint)((uint)(_1144.x & 16777215)))) * 5.960465e-08f))) - _1197))) - _1283));
    _1289 = max(0.0f, (abs(_1212 - (_1233 * ((_1108 / max(1e-07f, (((float)((uint)((uint)(_1144.y & 16777215)))) * 5.960465e-08f))) - _1197))) - _1283));
    _1290 = max(0.0f, (abs(_1212 - (_1233 * ((_1108 / max(1e-07f, (((float)((uint)((uint)(_1144.z & 16777215)))) * 5.960465e-08f))) - _1197))) - _1283));
    _1291 = max(0.0f, (abs(_1212 - (_1233 * ((_1108 / max(1e-07f, (((float)((uint)((uint)(_1144.w & 16777215)))) * 5.960465e-08f))) - _1197))) - _1283));
    _1292 = _1288 * _1288;
    _1293 = _1289 * _1289;
    _1294 = _1290 * _1290;
    _1295 = _1291 * _1291;
    _1297 = (-1.442695f / ((_1250 * 0.1f) + 1.0f)) * select(_1248, 0.2f, _1275);
    _1310 = select((_1292 > _1252), 0.0f, exp2(_1292 * _1297));
    _1311 = select((_1293 > _1252), 0.0f, exp2(_1293 * _1297));
    _1312 = select((_1294 > _1252), 0.0f, exp2(_1294 * _1297));
    _1313 = select((_1295 > _1252), 0.0f, exp2(_1295 * _1297));
    if (!_985) {
      _1315 = _1167 & 127;
      _1316 = _1167 & 32512;
      _1317 = _1167 & 8323072;
      _1318 = _1167 & 2130706432;
      _1340 = ((uint)((int)(_1315) + (int)(-51)) < (uint)17);
      _1342 = ((uint)((uint)(_1167)) >> 8) & 127;
      _1344 = ((uint)((int)(_1342) + (int)(-51)) < (uint)17);
      _1346 = ((uint)((uint)(_1167)) >> 16) & 127;
      _1348 = ((uint)((int)(_1346) + (int)(-51)) < (uint)17);
      _1350 = ((uint)((uint)(_1167)) >> 24) & 127;
      _1352 = ((uint)((int)(_1350) + (int)(-51)) < (uint)17);
      _1365 = ((uint)((int)(_121) + (int)(-51)) < (uint)17);
      _1367 = or((_1034 != 0), _1365);
      _1376 = (_945 == 6);
      _1398 = ((uint)((int)(_945) + (int)(-105)) < (uint)3);
      _1456 = (_1310 * ((float)((bool)(and(or(_430, and((_1315 != 52), ((_1167 & 126) != 66))), (!or((_1367 ^ or(((_1167 & 128) != 0), _1340)), or((_1376 ^ (_1315 == 6)), or((_1365 ^ _1340), (_1398 ^ or((_1315 == 107), ((uint)((int)(_1315) + (int)(-105)) < (uint)2))))))))))));
      _1457 = (_1311 * ((float)((bool)(and(or(_430, and((_1316 != 13312), ((_1167 & 32256) != 16896))), (!or((_1367 ^ or(((_1167 & 32768) != 0), _1344)), or((_1376 ^ (_1316 == 1536)), or((_1365 ^ _1344), (_1398 ^ or(((_1167 & 32000) == 26880), (_1316 == 27136))))))))))));
      _1458 = (_1312 * ((float)((bool)(and(or(_430, and((_1317 != 3407872), ((_1167 & 8257536) != 4325376))), (!or((_1367 ^ or(((_1167 & 8388608) != 0), _1348)), or((_1376 ^ (_1317 == 393216)), or((_1365 ^ _1348), (_1398 ^ or(((_1167 & 8192000) == 6881280), (_1317 == 6946816))))))))))));
      _1459 = (_1313 * ((float)((bool)(and(or(_430, and((_1318 != 872415232), ((_1167 & 2113929216) != 1107296256))), (!or((_1367 ^ or(((int)_1167 < (int)0), _1352)), or((_1376 ^ (_1318 == 100663296)), or((_1365 ^ _1352), (_1398 ^ or(((_1167 & 2097152000) == 1761607680), (_1318 == 1778384896))))))))))));
      _1460 = ((int)(uint)((int)(or(or((_1318 == 671088640), ((uint)((int)(_1350) + (int)(-12)) < (uint)9)), or(or((_1317 == 2621440), ((uint)((int)(_1346) + (int)(-12)) < (uint)9)), or(or((_1315 == 40), ((uint)((int)(_1315) + (int)(-12)) < (uint)9)), or((_1316 == 10240), ((uint)((int)(_1342) + (int)(-12)) < (uint)9))))))));
    } else {
      _1456 = _1310;
      _1457 = _1311;
      _1458 = _1312;
      _1459 = _1313;
      _1460 = 0;
    }
    _1462 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1140, _1141));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1481 = min(1.0f, ((((float)((uint)((uint)(_1462.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1482 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1483 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1485 = rsqrt(dot(float3(_1481, _1482, _1483), float3(_1481, _1482, _1483)));  // [sem: invLength]
    _1490 = saturate(dot(float3(_377, _378, _379), float3((_1485 * _1481), (_1485 * _1482), (_1485 * _1483))));  // [sem: expr_sat]
    _1505 = min(1.0f, ((((float)((uint)((uint)(_1462.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1506 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1507 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1509 = rsqrt(dot(float3(_1505, _1506, _1507), float3(_1505, _1506, _1507)));  // [sem: invLength]
    _1514 = saturate(dot(float3(_377, _378, _379), float3((_1509 * _1505), (_1509 * _1506), (_1509 * _1507))));  // [sem: expr_sat]
    _1529 = min(1.0f, ((((float)((uint)((uint)(_1462.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1530 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1531 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1533 = rsqrt(dot(float3(_1529, _1530, _1531), float3(_1529, _1530, _1531)));  // [sem: invLength]
    _1538 = saturate(dot(float3(_377, _378, _379), float3((_1533 * _1529), (_1533 * _1530), (_1533 * _1531))));  // [sem: expr_sat]
    _1553 = min(1.0f, ((((float)((uint)((uint)(_1462.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1554 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1555 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1462.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1557 = rsqrt(dot(float3(_1553, _1554, _1555), float3(_1553, _1554, _1555)));  // [sem: invLength]
    _1562 = saturate(dot(float3(_377, _378, _379), float3((_1557 * _1553), (_1557 * _1554), (_1557 * _1555))));  // [sem: expr_sat]
    _1565 = select(or(_1023, or(_1022, _1248)), 0.01f, 1.0f);
    _1582 = _1128 - _1134;
    _1583 = _1129 - _1135;
    _1584 = 1.0f - _1582;
    _1585 = 1.0f - _1583;
    _1590 = (_1584 * _1583) * _1456;
    _1592 = (_1583 * _1582) * _1457;
    _1594 = (_1585 * _1582) * _1458;
    _1596 = (_1585 * _1584) * _1459;
    _1598 = saturate(select(_985, 1.0f, (pow(_1538, _1565))) * _1590);  // [sem: expr_sat]
    _1599 = saturate(select(_985, 1.0f, (pow(_1562, _1565))) * _1592);  // [sem: expr_sat]
    _1600 = saturate(select(_985, 1.0f, (pow(_1514, _1565))) * _1594);  // [sem: expr_sat]
    _1601 = saturate(select(_985, 1.0f, (pow(_1490, _1565))) * _1596);  // [sem: expr_sat]
    _1604 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1605 = WaveReadLaneFirst(_1604);
    [branch]
    if (!(_1605 == 0)) {
      _1613 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_103) >> 5), ((int)(_105) >> 5), 0)))).x) & 4;
      _1615 = (uint)((uint)(_1613)) >> 2;
      if (!(_1613 == 0)) {
        _1623 = max((saturate(dot(float3(_955, _956, _957), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1122);
        _1624 = _1615;
      } else {
        _1623 = _1122;
        _1624 = _1615;
      }
    } else {
      _1623 = _1122;
      _1624 = 0;
    }
    _1626 = _temporalReprojectionParams.w;
    _1628 = _environmentLightingHistory[1].w;
    _1631 = _renderParams.y;
    _1634 = saturate(max(_1623, ((_1628 + _1626) + _1631)));  // [sem: expr_sat]
    _1635 = (uint)((uint)(_1133)) + (uint)(1);
    _1637 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1132, _1635, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1642 = (uint)((uint)(_1132)) + (uint)(1);
    _1643 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1642, _1635, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1648 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1642, _1133, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1653 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1132, _1133, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1658 = dot(float4(_1598, _1599, _1600, _1601), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1667 = saturate(dot(float4(_1598, _1599, _1600, _1601), float4(float(_1637.w), float(_1643.w), float(_1648.w), float(_1653.w))) * (1.0f / max(1.0f, _1658)));
    _1672 = sqrt((_1106 * _1106) + (_1105 * _1105)) * 50.0f;
    if (_1256) {
      _1681 = saturate(1.0f - _1672);  // [sem: expr_sat]
    } else {
      _1681 = (1.0f - (saturate(_1672) * 0.5f));  // [sem: expr_sat]
    }
    _1683 = _bufferSizeAndInvSize.w;
    _1685 = max(1.0f, (_1683 * 2160.0f));
    _1686 = (_945 == 24);
    _1687 = select(_1686, 1.0f, _1667);
    _1690 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_113, _114), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1695 = saturate(_1690.w);  // [sem: expr_sat]
    _1698 = 1.0f / max(1e-06f, _1658);
    _1700 = _1698 * _1598;
    _1701 = _1698 * _1599;
    _1702 = _1698 * _1600;
    _1703 = _1698 * _1601;
    if (!((_1698 * _1658) == 0.0f)) {
      _1716 = _renderParams.z;
      // [sem: expr_sat]
      _1721 = saturate(saturate(max(_1634, (1.0f / ((min(31.0f, ((_1681 * 15.0f) * _1685)) * saturate((_1687 * _1687) * 4.0f)) + 1.0f))) + _1716));
    } else {
      _1721 = 1.0f;  // [sem: expr_sat]
    }
    _1762 = _exposure4.x;
    _1763 = 1.0f / _1762;
    _1764 = _exposure4.y;
    _1780 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1703 * float(_1653.x)) + ((_1702 * float(_1648.x)) + ((_1700 * float(_1637.x)) + (_1701 * float(_1643.x))))))) * _1764)))));
    _1781 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1703 * float(_1653.y)) + ((_1702 * float(_1648.y)) + ((_1700 * float(_1637.y)) + (_1701 * float(_1643.y))))))) * _1764)))));
    _1782 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1703 * float(_1653.z)) + ((_1702 * float(_1648.z)) + ((_1700 * float(_1637.z)) + (_1701 * float(_1643.z))))))) * _1764)))));
    bool __defer_1720_1812 = false;
    bool __defer_1720_1807 = false;
    if (_1631 == 0.0f) {
      if (_1022) {
        _1813 = _1780;
        _1814 = _1781;
        _1815 = _1782;
        _1816 = _1721;
        __defer_1720_1812 = true;
      } else {
        if (!_1023) {
          _1787 = dot(float3(_1780, _1781, _1782), float3(0.212671f, 0.71516f, 0.072169f));
          _1803 = ((min(_1787, _1690.y) / max(1e-06f, _1787)) * _1695) + saturate(1.0f - _1695);
          _1808 = saturate(((_1695 * 0.5f) * saturate(((_1690.x - _1787) * 2.0f) / max(1e-06f, _1690.x))) + _1721);  // [sem: expr_sat]
          _1809 = (_1803 * _1780);
          _1810 = (_1803 * _1781);
          _1811 = (_1803 * _1782);
        } else {
          _1808 = _1721;  // [sem: expr_sat]
          _1809 = _1780;
          _1810 = _1781;
          _1811 = _1782;
        }
        __defer_1720_1807 = true;
      }
    } else {
      _1808 = _1721;  // [sem: expr_sat]
      _1809 = _1780;
      _1810 = _1781;
      _1811 = _1782;
      __defer_1720_1807 = true;
    }
    if (__defer_1720_1807) {
      if (!_1686) {
        _1813 = _1809;
        _1814 = _1810;
        _1815 = _1811;
        _1816 = _1808;
        __defer_1720_1812 = true;
      } else {
        _1820 = _1809;
        _1821 = _1810;
        _1822 = _1811;
        _1823 = _1808;
        _1824 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1720_1812) {
      _1820 = _1813;
      _1821 = _1814;
      _1822 = _1815;
      _1823 = _1816;
      _1824 = saturate(_1667 + 0.0625f);  // [sem: expr_sat]
    }
    _1831 = (_1823 * (_955 - _1820)) + _1820;
    _1832 = (_1823 * (_956 - _1821)) + _1821;
    _1833 = (_1823 * (_957 - _1822)) + _1822;
    __3__38__0__1__g_diffuseResultUAV[int2(_103, _105)] = float4((half)(half(_1831)), (half)(half(_1832)), (half)(half(_1833)), (half)(half(_1824)));
    _1841 = float(_1016);
    _1842 = float(_1017);
    _1843 = float(_1018);
    if ((_945 & -5) == 51) {
      _1850 = saturate(((_1842 + _1841) + _1843) * 1.2f);  // [sem: expr_sat]
    } else {
      _1850 = 1.0f;  // [sem: expr_sat]
    }
    _1851 = float(_1014);
    _1857 = (0.7f / min(max(max(max(_1841, _1842), _1843), 0.01f), 0.7f)) * _1850;
    _1867 = (((_1857 * _1841) + -0.04f) * _1851) + 0.04f;
    _1868 = (((_1857 * _1842) + -0.04f) * _1851) + 0.04f;
    _1869 = (((_1857 * _1843) + -0.04f) * _1851) + 0.04f;
    _1871 = select(_985, 1.0f, float(_959.y));
    if (!_985) {
      _1876 = (half)(saturate((half)(1.0h - (half)(_959.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1876 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1877 = float(_1876);
    _1881 = or((_945 == 98), (_1021 == 96));
    if (!_1881) {
      bool __branch_chain_1882;
      if ((uint)((int)(_945) + (int)(-105)) < (uint)2) {
        _1889 = _189;
        __branch_chain_1882 = true;
      } else {
        if (!((uint)((int)(_945) + (int)(-11)) < (uint)9)) {
          _1889 = false;
          __branch_chain_1882 = true;
        } else {
          _1932 = 0.0h;
          _1933 = _945;
          _1934 = 0.0f;
          _1935 = 0.0f;
          _1936 = 0.0f;
          __branch_chain_1882 = false;
        }
      }
      if (__branch_chain_1882) {
        _1891 = or((_945 == 107), _1889);
        _1894 = select(_1891, 0.0f, _1014);
        if (or(_1891, (!_979))) {
          bool __defer_1895_1914 = false;
          if (!(_945 == 33)) {
            if (_945 == 53) {
              if (!((((int)((uint)((_452 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1895_1914 = true;
              } else {
                _1932 = _1894;
                _1933 = 51;
                _1934 = 0.0f;
                _1935 = 0.0f;
                _1936 = 0.0f;
              }
            } else {
              if (_945 == 54) {
                _1932 = _1894;
                _1933 = select(((((int)((uint)((_452 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _1934 = 0.0f;
                _1935 = 0.0f;
                _1936 = 0.0f;
              } else {
                _1932 = _1894;
                _1933 = _945;
                _1934 = 0.0f;
                _1935 = 0.0f;
                _1936 = 0.0f;
              }
            }
          } else {
            __defer_1895_1914 = true;
          }
          if (__defer_1895_1914) {
            _1917 = (uint)((_452 * 255.0f) + 0.5f);
            _1919 = ((uint)((uint)(_1917)) >> 5) & 7;
            if (!(_1919 == 0)) {
              _1926 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1919) + (int)(1)))];
              _1927 = _1926.x;
              _1928 = _1926.y;
              _1932 = _1894;
              _1933 = _945;
              _1934 = min((1.0f - _1928), _1927);
              _1935 = (((float)((uint)((uint)(_1917 & 31)))) * 0.032258064f);
              _1936 = _1927;
            } else {
              _1932 = _1894;
              _1933 = _945;
              _1934 = 0.0f;
              _1935 = 0.0f;
              _1936 = 0.0f;
            }
          }
        } else {
          _1932 = 0.0h;
          _1933 = 65;
          _1934 = 0.0f;
          _1935 = 0.0f;
          _1936 = 0.0f;
        }
      }
    } else {
      _1932 = 0.0h;
      _1933 = _945;
      _1934 = 0.0f;
      _1935 = 0.0f;
      _1936 = 0.0f;
    }
    _1937 = float(_1015);
    _1938 = max(0.1f, _1937);
    _1942 = (_422 * _422) + (_420 * _420);
    _1945 = sqrt(_1942 + (_421 * _421)) * 2.0f;
    [branch]
    if (_1015 < 0.099975586h) {
      _1954 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x);
    } else {
      _1954 = min(1000.0f, _1945);
    }
    _1957 = _nearFarProj.x;
    _1958 = _1957 / (_1954 + _125);
    _1960 = _projToPrevProj[0].x;
    _1961 = _projToPrevProj[1].x;
    _1962 = _projToPrevProj[3].x;
    _1964 = _projToPrevProj[0].y;
    _1965 = _projToPrevProj[1].y;
    _1966 = _projToPrevProj[3].y;
    _1968 = _projToPrevProj[0].z;
    _1969 = _projToPrevProj[1].z;
    _1970 = _projToPrevProj[3].z;
    _1972 = _projToPrevProj[0].w;
    _1973 = _projToPrevProj[1].w;
    _1974 = _projToPrevProj[3].w;
    _1976 = mad(_1964, _383, (_1960 * _381));
    _1980 = mad(_1965, _383, (_1961 * _381));
    _1984 = mad(_1966, _383, (_1962 * _381));
    _1986 = mad(_1970, _1958, _1984) + _1974;
    _1994 = mad(_1970, _116.x, _1984) + _1974;
    _1995 = (mad(_1968, _116.x, _1976) + _1972) / _1994;
    _1996 = (mad(_1969, _116.x, _1980) + _1973) / _1994;
    _1997 = _1995 - _381;
    _1998 = _1996 - _383;
    _1999 = ((mad(_1968, _1958, _1976) + _1972) / _1986) - _1995;
    _2000 = ((mad(_1969, _1958, _1980) + _1973) / _1986) - _1996;
    _2007 = _renderParams.y;
    _2009 = _1933 & -2;
    _2012 = (_1933 == 29);
    _2014 = select(or(_2012, or((_2009 == 24), (_2007 > 0.0f))), 1.0f, _1871);
    _2015 = _2014 * _354.x;
    _2016 = _2014 * _354.y;
    _2017 = _2014 * _354.z;
    _2018 = float(_1932);
    _2020 = _cavityParams.y;
    _2023 = min(max((_2020 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2049 = saturate(saturate(1.0f - (((_2018 * _125) / max(0.001f, _1033)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2023 * 0.075f)) + max(0.02f, _1937)) + (saturate(_125 * 0.025f) * 0.1f)) * min(max((_125 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2018) * 0.75f)));
    if (_1933 == 64) {
      _2058 = ((saturate(_125 * 0.25f) * (_2049 + -0.39990234f)) + 0.39990234f);
    } else {
      _2058 = _2049;
    }
    _2060 = (_2023 * 16.0f) + 16.0f;
    _2066 = select((_2023 > 1.0f), 0.0f, saturate((1.0f / _2060) * (_125 - _2060)));
    if (_1933 == 105) {
      _2077 = 1.0f;
      _2081 = select((_1933 == 65), 0.0f, _2077);
    } else {
      if (!((uint)(_1933 & 24) > (uint)23)) {
        _2077 = select((_1933 == 107), 1.0f, ((_2066 + _2058) - (_2066 * _2058)));
        _2081 = select((_1933 == 65), 0.0f, _2077);
      } else {
        _2081 = 0.0f;
      }
    }
    _2083 = _lightingParams.y;
    _2087 = saturate(_125 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2091 = saturate(1.0f - (select((_2083 == 0.0f), 0.0f, _2081) * _2087)) * saturate(sqrt((_2000 * _2000) + (_1999 * _1999)));
    bool __defer_2080_2102 = false;
    if ((uint)_1933 > (uint)50) {
      if ((uint)_1933 < (uint)68) {
        if (or((_1933 == 52), (_2009 == 66))) {
          __defer_2080_2102 = true;
        } else {
          _2105 = _1938;
        }
      } else {
        _2105 = _1938;
      }
    } else {
      if (_2009 == 66) {
        __defer_2080_2102 = true;
      } else {
        _2105 = _1938;
      }
    }
    if (__defer_2080_2102) {
      _2105 = max(0.9f, _1938);
    }
    _2106 = _2105 * _2105;
    _2107 = _2106 * _2106;
    _2120 = (((_2107 * _1538) - _1538) * _1538) + 1.0f;
    _2121 = (((_2107 * _1562) - _1562) * _1562) + 1.0f;
    _2122 = (((_2107 * _1514) - _1514) * _1514) + 1.0f;
    _2123 = (((_2107 * _1490) - _1490) * _1490) + 1.0f;
    _2140 = select(_2012, 1.0f, saturate((_2107 / (_2120 * _2120)) * _1538));
    _2141 = select(_2012, 1.0f, saturate((_2107 / (_2121 * _2121)) * _1562));
    _2142 = select(_2012, 1.0f, saturate((_2107 / (_2122 * _2122)) * _1514));
    _2143 = select(_2012, 1.0f, saturate((_2107 / (_2123 * _2123)) * _1490));
    _2163 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1642, _1635, 0))).x) * saturate(_1592)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1132, _1635, 0))).x) * saturate(_1590))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1642, _1133, 0))).x) * saturate(_1594))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1132, _1133, 0))).x) * saturate(_1596));
    _2179 = exp2(log2(saturate(max(((1.0f - _1938) * 0.75f), (1.0f - _1033)))) * 0.1f);
    _2181 = (_1938 * _1938) + 1.001f;
    _2197 = select(_2012, 1.0f, saturate((_1685 * _1685) * exp2(((((_2091 * 40.0f) * ((_2179 + _2181) / (_2181 - _2179))) + 1.0f) * 0.5f) * log2(saturate(_1938 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_1933)) + (uint)(-12))) < (uint)9), or((_1460 != 0), (_1933 == 40)))) {
      _2211 = ((saturate(_125 * 0.005f) * (_2197 + -1.0f)) + 1.0f);
      _2212 = false;
      _2213 = max(0.25f, _2163);
    } else {
      _2211 = _2197;
      _2212 = true;
      _2213 = _2163;
    }
    _2214 = _1105 - _1997;
    _2215 = _1106 - _1998;
    _2217 = ((uint)((int)((uint)((uint)(_1933)) + (uint)(-51))) < (uint)17);
    if (or(_2217, and(_1055, _2212))) {
      _2230 = (31.0f - (saturate(sqrt((_2215 * _2215) + (_2214 * _2214)) * 200.0f) * 24.0f));
    } else {
      _2230 = 63.0f;
    }
    _2235 = (_1938 * 3.0f) * saturate(1.0f - (_2091 * 20.0f));
    if (_2217) {
      _2239 = max(3.0f, _2235);
    } else {
      _2239 = _2235;
    }
    _2249 = _renderParams.z;
    if (_2249 > 0.0f) {
      _2256 = saturate((_2091 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2256 = 0.0f;  // [sem: expr_sat]
    }
    _2257 = max(max(saturate(_1634), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2239, ((_2213 * _2211) * _2230)) + 1.0f)))))), _2256);
    _2259 = ((uint)(_1933 & 24) > (uint)23);
    [branch]
    if (_2259) {
      _2266 = _bufferSizeAndInvSize.x;
      _2267 = _bufferSizeAndInvSize.y;
      _2270 = (_2266 * ((_1997 * 0.5f) + _113)) + -0.5f;
      _2271 = (_2267 * (_114 - (_1998 * 0.5f))) + -0.5f;
      _2274 = (int)(floor(_2270));
      _2275 = (int)(floor(_2271));
      _2276 = (float)((int)(_2274));
      _2277 = (float)((int)(_2275));
      _2278 = _2270 - _2276;
      _2279 = _2271 - _2277;
      _2280 = 1.0f - _2278;
      _2281 = 1.0f - _2279;
      _2282 = _2281 * _2280;
      _2283 = _2281 * _2278;
      _2284 = _2280 * _2279;
      _2285 = _2279 * _2278;
      [branch]
      if (_2012) {
        _2288 = _bufferSizeAndInvSize.w;
        _2291 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2307 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2276 + 0.5f) * _2291), ((_2277 + 0.5f) * _2288)));
        _2314 = mad(_2307.w, 16777216, mad(_2307.z, 65536, mad(_2307.y, 256, _2307.x)));
        // [sem: expr_sat]
        _2343 = saturate(((float)((bool)(and(((uint)(_2314 & 24) > (uint)23), ((_2314 & 127) != 24))))) * saturate((_2140 * _1456) * _2284));
        // [sem: expr_sat]
        _2344 = saturate(((float)((bool)(and(((uint)(_2314 & 6144) > (uint)5888), ((_2314 & 32512) != 6144))))) * saturate((_2141 * _1457) * _2285));
        // [sem: expr_sat]
        _2345 = saturate(((float)((bool)(and(((uint)(_2314 & 1572864) > (uint)1507328), ((_2314 & 8323072) != 1572864))))) * saturate((_2142 * _1458) * _2283));
        // [sem: expr_sat]
        _2346 = saturate(((float)((bool)(and(((uint)(_2314 & 402653184) > (uint)385875968), ((_2314 & 2130706432) != 402653184))))) * saturate((_2143 * _1459) * _2282));
        _2371 = max(saturate(min(max(((_1020 / (((_125 * _125) * 0.005f) + 1.0f)) + (_2091 * 500.0f)), 0.03125f), 0.5f) + _2257), saturate(1.0f - dot(float4(_2343, _2344, _2345, _2346), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2372 = _2274;
        _2373 = _2275;
        _2374 = _2343;  // [sem: expr_sat]
        _2375 = _2344;  // [sem: expr_sat]
        _2376 = _2345;  // [sem: expr_sat]
        _2377 = _2346;  // [sem: expr_sat]
      } else {
        _2371 = (saturate((sqrt((_1998 * _1998) + (_1997 * _1997)) * 50.0f) + 0.125f) * 0.875f);
        _2372 = _2274;
        _2373 = _2275;
        _2374 = _2284;  // [sem: expr_sat]
        _2375 = _2285;  // [sem: expr_sat]
        _2376 = _2283;  // [sem: expr_sat]
        _2377 = _2282;  // [sem: expr_sat]
      }
    } else {
      _2371 = _2257;
      _2372 = _1132;
      _2373 = _1133;
      _2374 = saturate(_2140 * _1590);  // [sem: expr_sat]
      _2375 = saturate(_2141 * _1592);  // [sem: expr_sat]
      _2376 = saturate(_2142 * _1594);  // [sem: expr_sat]
      _2377 = saturate(_2143 * _1596);  // [sem: expr_sat]
    }
    _2378 = (uint)((uint)(_2373)) + (uint)(1);
    _2380 = __3__36__0__0__g_specularResultPrev.Load(int3(_2372, _2378, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2386 = ((float)((bool)(!(_2259 ^ ((half)(_2380.w) < 0.0h))))) * _2374;
    _2387 = (uint)((uint)(_2372)) + (uint)(1);
    _2388 = __3__36__0__0__g_specularResultPrev.Load(int3(_2387, _2378, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2394 = ((float)((bool)(!(_2259 ^ ((half)(_2388.w) < 0.0h))))) * _2375;
    _2395 = __3__36__0__0__g_specularResultPrev.Load(int3(_2387, _2373, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2401 = ((float)((bool)(!(_2259 ^ ((half)(_2395.w) < 0.0h))))) * _2376;
    _2402 = __3__36__0__0__g_specularResultPrev.Load(int3(_2372, _2373, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2408 = ((float)((bool)(!(_2259 ^ ((half)(_2402.w) < 0.0h))))) * _2377;
    _2477 = 1.0f / max(((_2087 * 0.000999f) + 1e-06f), dot(float4(_2386, _2394, _2401, _2408), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2479 = -0.0f - (min(0.0f, (-0.0f - ((((_2386 * float(_2380.x)) + (_2394 * float(_2388.x))) + (_2401 * float(_2395.x))) + (_2408 * float(_2402.x))))) * _2477);
    _2481 = -0.0f - (min(0.0f, (-0.0f - ((((_2386 * float(_2380.y)) + (_2394 * float(_2388.y))) + (_2401 * float(_2395.y))) + (_2408 * float(_2402.y))))) * _2477);
    _2483 = -0.0f - (min(0.0f, (-0.0f - ((((_2386 * float(_2380.z)) + (_2394 * float(_2388.z))) + (_2401 * float(_2395.z))) + (_2408 * float(_2402.z))))) * _2477);
    _2484 = _2477 * min(0.0f, (-0.0f - ((((_2386 * float(_2380.w)) + (_2394 * float(_2388.w))) + (_2401 * float(_2395.w))) + (_2408 * float(_2402.w)))));
    _2493 = max(_2371, select(_2217, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1871) - _1877) * 2.0f))) * 0.25f)));
    if (and((_1933 != 52), and((_2009 != 66), (_2007 == 0.0f)))) {
      _2500 = dot(float3(_2479, _2481, _2483), float3(0.212671f, 0.71516f, 0.072169f));
      _2501 = dot(float3(_2015, _2016, _2017), float3(0.212671f, 0.71516f, 0.072169f));
      _2503 = 1.0f / max(1e-06f, _2501);
      _2510 = ((min(_2500, _1690.z) / max(1e-09f, _2500)) * _1695) + saturate(1.0f - _1695);
      _2542 = max(max(max(_2493, ((_1695 * 0.5f) * saturate((((_1937 * 1000.0f) * _2091) * ((float(1.0h / ((half)(8.0h - ((half)(_1015 * 7.0h))))) * _1690.z) - _2500)) / max(1e-06f, _1690.z)))), (saturate(((_2500 - _2501) * _2091) * _2503) * 0.875f)), (saturate((_2500 - (_2501 * 4.0f)) * _2503) * 0.25f));
      _2543 = (_2510 * _2479);
      _2544 = (_2510 * _2481);
      _2545 = (_2510 * _2483);
    } else {
      _2542 = _2493;
      _2543 = _2479;
      _2544 = _2481;
      _2545 = _2483;
    }
    _2548 = _temporalReprojectionParams.w;
    _2550 = _environmentLightingHistory[1].w;
    _2553 = saturate(max(min(0.875f, _2542), (_2550 + _2548)));  // [sem: expr_sat]
    _2554 = _2543 * _1764;
    _2555 = _2544 * _1764;
    _2556 = _2545 * _1764;
    _2569 = ((max(0.001f, _1877) + _2484) * _2553) - _2484;
    _2579 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2553 * (_2015 - _2554)) + _2554))));
    _2580 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2553 * (_2016 - _2555)) + _2555))));
    _2581 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2553 * (_2017 - _2556)) + _2556))));
    __3__38__0__1__g_specularResultUAV[int2(_103, _105)] = float4((half)(half(_2579)), (half)(half(_2580)), (half)(half(_2581)), (half)(half(select(_2259, (-0.0f - _2569), _2569))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_103, _105)] = saturate((_2213 * 0.984375f) + 0.015625f);
    _2593 = select(_2259, 0.0f, _2569);
    _2598 = float(half(lerp(_2593, 1.0f, _1937)));
    _2599 = (_2009 == 64);
    _2601 = ((int)(uint)(_190)) ^ 1;
    if ((((int)(uint)(_2599)) & _2601) == 0) {
      _2618 = saturate(exp2((_2598 * _2598) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2608 = _cavityParams.z;
      _2618 = select((_2608 > 0.0f), select(_190, 0.0f, _451), 1.0f);  // [sem: expr_sat]
    }
    _2620 = _cavityParams.x;
    _2621 = (_2620 == 0.0f);
    _2622 = select(_2621, 1.0f, _2618);
    _2623 = float(_208);
    _2624 = float(_209);
    _2625 = float(_210);
    if (_2599) {
      _2631 = (_2622 * _1867);
      _2632 = (_2622 * _1868);
      _2633 = (_2622 * _1869);
    } else {
      _2631 = _1867;
      _2632 = _1868;
      _2633 = _1869;
    }
    _2635 = _1841 * 0.875f;
    _2636 = _1842 * 0.875f;
    _2637 = _1843 * 0.875f;
    bool __defer_2630_2751 = false;
    if (!(_1933 == 37)) {
      _2639 = (_1933 == 54);
      _2640 = select(_2639, _2635, _2631);
      _2641 = select(_2639, _2636, _2632);
      _2642 = select(_2639, _2637, _2633);
      if (or((_1933 == 52), (_2009 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2657 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_942, _943, _944), float3(_425, _426, _427)))))), (1.0f - max(0.75f, (_2598 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2663 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1033), (1.0f - _2598)), 0.0f);
        _2670 = ((_2663.x - _2657.x) * _940) + _2657.x;
        _2671 = ((_2663.y - _2657.y) * _940) + _2657.y;
        _2673 = (_2670 * 0.01f) + _2671;
        _2840 = _2670;
        _2841 = _2671;
        _2842 = _2673;
        _2843 = _2673;
        _2844 = _2673;
      } else {
        if ((uint)((int)((uint)((uint)(_1933)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2624) > 0.99f)) {
            _2681 = -0.0f - _2625;
            _2683 = rsqrt(dot(float3(_2681, 0.0f, _2623), float3(_2681, 0.0f, _2623)));  // [sem: invLength]
            _2687 = (_2683 * _2681);
            _2688 = (_2683 * _2623);
          } else {
            _2687 = 1.0f;
            _2688 = 0.0f;
          }
          _2690 = -0.0f - (_2624 * _2688);
          _2693 = (_2688 * _2623) - (_2687 * _2625);
          _2694 = _2687 * _2624;
          _2696 = rsqrt(dot(float3(_2690, _2693, _2694), float3(_2690, _2693, _2694)));  // [sem: invLength]
          _2701 = _viewPos.x;
          _2702 = _viewPos.y;
          _2703 = _viewPos.z;
          _2704 = _2701 + _420;
          _2705 = _2702 + _421;
          _2706 = _2703 + _422;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2711 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2687, 0.0f, _2688), float3(_2704, _2705, _2706)), dot(float3((_2696 * _2690), (_2693 * _2696), (_2696 * _2694)), float3(_2704, _2705, _2706))), 0.0f);
          _2715 = _2711.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2716 = _2711.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2717 = _2711.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2719 = rsqrt(dot(float3(_2715, _2716, _2717), float3(_2715, _2716, _2717)));  // [sem: invLength]
          _2723 = (_2715 * _2719) + _377;
          _2724 = (_2716 * _2719) + _378;
          _2725 = (_2717 * _2719) + _379;
          _2727 = rsqrt(dot(float3(_2723, _2724, _2725), float3(_2723, _2724, _2725)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2740 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1033), (1.0f - _2598)), 0.0f);
          _2747 = _2740.y + (exp2(log2(saturate(dot(float3(_1025, _1026, _1027), float3((_2723 * _2727), (_2724 * _2727), (_2725 * _2727))))) * 32.0f) * 2.5f);
          _2840 = _2740.x;
          _2841 = _2740.y;
          _2842 = (_2747 + (_2740.x * _2640));
          _2843 = (_2747 + (_2740.x * _2641));
          _2844 = (_2747 + (_2740.x * _2642));
        } else {
          _2752 = _2640;
          _2753 = _2641;
          _2754 = _2642;
          __defer_2630_2751 = true;
        }
      }
    } else {
      _2752 = _2635;
      _2753 = _2636;
      _2754 = _2637;
      __defer_2630_2751 = true;
    }
    if (__defer_2630_2751) {
      bool __defer_2751_2822 = false;
      if (_2599) {
        if (_1933 == 65) {
          _2823 = _2752;
          _2824 = _2753;
          _2825 = _2754;
          __defer_2751_2822 = true;
        } else {
          _2760 = min(0.99f, _1033);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2765 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2760, saturate(1.0f - (_2598 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2770 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2760, saturate(1.0f - (_2598 * 0.47998047f))), 0.0f);
          _2774 = (_2770.x + _2765.x) * 0.5f;
          _2776 = (_2770.y + _2765.y) * 0.5f;
          _2840 = _2774;
          _2841 = _2776;
          _2842 = ((_2774 * _2752) + _2776);
          _2843 = ((_2774 * _2753) + _2776);
          _2844 = ((_2774 * _2754) + _2776);
        }
      } else {
        if (or((_1933 == 33), (_1933 == 53))) {
          _2793 = max(dot(float3(_1841, _1842, _1843), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2797 = sqrt(_1841) - _2793;
          _2798 = sqrt(_1842) - _2793;
          _2799 = sqrt(_1843) - _2793;
          _2806 = saturate(1.0f - (pow(_1033, 4.0f)));  // [sem: expr_sat]
          _2823 = ((((_2797 * _1934) + _2793) + (_2806 * (_2797 * (_1936 - _1934)))) * _1935);
          _2824 = ((((_2798 * _1934) + _2793) + ((_2798 * (_1936 - _1934)) * _2806)) * _1935);
          _2825 = ((((_2799 * _1934) + _2793) + ((_2799 * (_1936 - _1934)) * _2806)) * _1935);
        } else {
          _2823 = _2752;
          _2824 = _2753;
          _2825 = _2754;
        }
        __defer_2751_2822 = true;
      }
      if (__defer_2751_2822) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2830 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1033), (1.0f - _2598)), 0.0f);
        _2840 = _2830.x;
        _2841 = _2830.y;
        _2842 = ((_2830.x * _2823) + _2830.y);
        _2843 = ((_2830.x * _2824) + _2830.y);
        _2844 = ((_2830.x * _2825) + _2830.y);
      }
    }
    _2847 = select(or(_2599, _2259), 1.0f, _2622) * _1763;
    _2849 = (_2842 * _2579) * _2847;
    _2851 = (_2843 * _2580) * _2847;
    _2853 = (_2844 * _2581) * _2847;
    _2854 = _1831 * _1763;
    _2855 = _1832 * _1763;
    _2856 = _1833 * _1763;
    bool __defer_2839_3114 = false;
    if (or(_1256, _985)) {
      _3115 = _1014;
      _3116 = _1015;
      _3117 = _1016;
      _3118 = _1017;
      _3119 = _1018;
      _3120 = _2593;
      __defer_2839_3114 = true;
    } else {
      if (!or((_945 == 6), or((_1021 == 106), or(((uint)((int)(_945) + (int)(-27)) < (uint)2), or((_945 == 105), (_945 == 26)))))) {
        if (!(_945 == 7)) {
          _2877 = exp2(log2(_2593) * (saturate(_125 * 0.03125f) + 1.0f));
          _2879 = _viewPos.x;
          _2880 = _viewPos.y;
          _2881 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2887 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f);
          bool __branch_chain_2871;
          if (or((_945 == 15), or((_1021 == 12), ((_945 & -4) == 16)))) {
            _2906 = false;
            _2907 = true;
            __branch_chain_2871 = true;
          } else {
            if (!((uint)_945 > (uint)10)) {
              _2906 = true;
              _2907 = false;
              __branch_chain_2871 = true;
            } else {
              if ((uint)_945 < (uint)20) {
                _2906 = false;
                _2907 = false;
                __branch_chain_2871 = true;
              } else {
                if (!(_945 == 97)) {
                  _2906 = (_945 != 107);
                  _2907 = false;
                  __branch_chain_2871 = true;
                } else {
                  _3104 = _1851;
                  _3105 = _1937;
                  _3106 = _1841;
                  _3107 = _1842;
                  _3108 = _1843;
                  __branch_chain_2871 = false;
                }
              }
            }
          }
          if (__branch_chain_2871) {
            if (_2887.w < 1.0f) {
              _2911 = _weatherCheckFlag;
              if ((_2911 & 5) == 5) {
                if (_2887.y < 1.0f) {
                  _2917 = (_945 == 36);
                  if (!_2917) {
                    _2920 = _climateTextureSize.x;
                    _2921 = _climateTextureSize.y;
                    _2927 = _climateTextureOnePixelMeter.x;
                    _2928 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _2939 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2920) >> 1))) + ((_2879 + _420) / _2927)) / ((float)((int)(_2920)))), (1.0f - ((((float)((int)((int)(_2921) >> 1))) + ((_2881 + _422) / _2928)) / ((float)((int)(_2921)))))), 0.0f);
                    _2945 = _2939.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2946 = _2939.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2947 = _2939.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2948 = _2939.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2945 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2946 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2947 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2948 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2950 = _paramGlobalSand.x;
                  _2952 = _paramGlobalSand.y;
                  _2955 = 1.0f - saturate(((_2880 + _421) - _2950) / _2952);
                  if (!(_2955 <= 0.0f)) {
                    _2958 = saturate(_2877);  // [sem: _2877_sat]
                    _2971 = ((_2946 * 0.33951f) + (_2945 * 0.61312f)) + (_2947 * 0.04737f);
                    _2972 = ((_2946 * 0.91636f) + (_2945 * 0.0702f)) + (_2947 * 0.01345f);
                    _2973 = ((_2946 * 0.10958f) + (_2945 * 0.02062f)) + (_2947 * 0.8698f);
                    _2978 = select(_2907, 1.0f, ((float)((bool)(saturate(dot(float3(_377, _378, _379), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2980 = _enableSandAO;
                    bool __defer_2957_3013 = false;
                    if (_2980 == 1) {
                      _2983 = 1.0f - _2887.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2917) {
                        _3014 = ((((_2983 * 10.0f) * _2948) * _2955) * _2958);
                        __defer_2957_3013 = true;
                      } else {
                        _2994 = saturate(_2948 + -0.5f);  // [sem: expr_sat]
                        _3017 = _2971;
                        _3018 = _2972;
                        _3019 = _2973;
                        // [sem: _3014_sat]
                        _3020 = ((((_2994 * 2.0f) * max((_2978 * _2887.x), min((_2958 * ((_2887.x * 7.0f) + 3.0f)), (_2994 * 40.0f)))) + (((_2983 * 10.0f) * _2958) * saturate((0.5f - _2948) * 2.0f))) * _2955);
                      }
                    } else {
                      _3012 = ((_2955 * _2948) * _2887.x) * _2978;
                      if (_2917) {
                        _3014 = _3012;
                        __defer_2957_3013 = true;
                      } else {
                        _3017 = _2971;
                        _3018 = _2972;
                        _3019 = _2973;
                        _3020 = _3012;  // [sem: _3014_sat]
                      }
                    }
                    if (__defer_2957_3013) {
                      _3017 = _2971;
                      _3018 = _2972;
                      _3019 = _2973;
                      _3020 = saturate(_3014);  // [sem: _3014_sat]
                    }
                  } else {
                    _3017 = 0.0f;
                    _3018 = 0.0f;
                    _3019 = 0.0f;
                    _3020 = 0.0f;  // [sem: _3014_sat]
                  }
                  _3024 = ((1.0f - _2887.w) * (1.0f - _2887.y)) * _3020;
                  _3025 = (_3024 > 0.0001f);
                  if (_3025) {
                    if (_2907) {
                      _3028 = saturate(_3024);  // [sem: _3024_sat]
                      _3055 = (((sqrt(_3017 * _1841) - _1841) * _3028) + _1841);
                      _3056 = (((sqrt(_3018 * _1842) - _1842) * _3028) + _1842);
                      _3057 = (((sqrt(_3019 * _1843) - _1843) * _3028) + _1843);
                    } else {
                      _3055 = ((_3024 * (_3017 - _1841)) + _1841);
                      _3056 = ((_3024 * (_3018 - _1842)) + _1842);
                      _3057 = ((_3024 * (_3019 - _1843)) + _1843);
                    }
                  } else {
                    _3055 = _1841;
                    _3056 = _1842;
                    _3057 = _1843;
                  }
                  if (and(_2917, _3025)) {
                    if (_2907) {
                      _3072 = (((sqrt(_1937 * 0.25f) - _1937) * saturate(_3024)) + _1937);
                      _3073 = _3055;
                      _3074 = _3056;
                      _3075 = _3057;
                    } else {
                      _3072 = ((_3024 * (0.25f - _1937)) + _1937);
                      _3073 = _3055;
                      _3074 = _3056;
                      _3075 = _3057;
                    }
                  } else {
                    _3072 = _1937;
                    _3073 = _3055;
                    _3074 = _3056;
                    _3075 = _3057;
                  }
                } else {
                  _3072 = _1937;
                  _3073 = _1841;
                  _3074 = _1842;
                  _3075 = _1843;
                }
                _3076 = saturate(_3073);  // [sem: _3073_sat]
                _3077 = saturate(_3074);  // [sem: _3074_sat]
                _3078 = saturate(_3075);  // [sem: _3075_sat]
                _3083 = (_3072 * (1.0f - _2877)) + _2877;
                _3086 = ((_3072 - _3083) * _2887.y) + _3083;
                _3093 = (((_2877 * _2877) * _2887.z) * ((float)((bool)(_2906)))) * saturate(dot(float3(_377, _378, _379), float3(0.0f, 1.0f, 0.0f)));
                _3094 = _3093 * -0.5f;
                _3104 = (_1851 - (_2877 * _1851));
                _3105 = (_3086 - (_3093 * _3086));
                _3106 = ((_3094 * _3076) + _3076);
                _3107 = ((_3094 * _3077) + _3077);
                _3108 = ((_3094 * _3078) + _3078);
              } else {
                _3104 = _1851;
                _3105 = _1937;
                _3106 = _1841;
                _3107 = _1842;
                _3108 = _1843;
              }
            } else {
              _3104 = _1851;
              _3105 = _1937;
              _3106 = _1841;
              _3107 = _1842;
              _3108 = _1843;
            }
          }
          _3115 = (half)(half(_3104));
          _3116 = (half)(half(_3105));
          _3117 = (half)(half(_3106));
          _3118 = (half)(half(_3107));
          _3119 = (half)(half(_3108));
          _3120 = _2877;
        } else {
          _3115 = _1014;
          _3116 = _1015;
          _3117 = _1016;
          _3118 = _1017;
          _3119 = _1018;
          _3120 = _2593;
        }
        __defer_2839_3114 = true;
      } else {
        _3126 = _2593;
        _3127 = _1016;
        _3128 = _1017;
        _3129 = _1018;
        _3130 = _1015;
        _3131 = _1014;
        _3132 = _2854;
        _3133 = _2855;
        _3134 = _2856;
        _3135 = 0.0f;
        _3136 = 0.0f;
        _3137 = 0.0f;
      }
    }
    if (__defer_2839_3114) {
      if (_1024) {
        _3126 = _3120;
        _3127 = _3117;
        _3128 = _3118;
        _3129 = _3119;
        _3130 = _3116;
        _3131 = _3115;
        _3132 = 0.0f;
        _3133 = 0.0f;
        _3134 = 0.0f;
        _3135 = (_2854 * _946);
        _3136 = (_2855 * _947);
        _3137 = (_2856 * _948);
      } else {
        _3126 = _3120;
        _3127 = _3117;
        _3128 = _3118;
        _3129 = _3119;
        _3130 = _3116;
        _3131 = _3115;
        _3132 = _2854;
        _3133 = _2855;
        _3134 = _2856;
        _3135 = 0.0f;
        _3136 = 0.0f;
        _3137 = 0.0f;
      }
    }
    _3139 = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_985) {
      _3146 = __3__36__0__0__g_sceneNormal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3162 = min(1.0f, ((((float)((uint)((uint)(_3146.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3146.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3164 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3146.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3166 = rsqrt(dot(float3(_3162, _3163, _3164), float3(_3162, _3163, _3164)));  // [sem: invLength]
      _3174 = (half)(half(_3166 * _3162));
      _3175 = (half)(half(_3166 * _3163));
      _3176 = (half)(half(_3166 * _3164));
    } else {
      _3174 = _322;
      _3175 = _323;
      _3176 = _324;
    }
    _3178 = _sunDirection.y;
    _3179 = (_3178 > 0.0f);
    bool __branch_chain_3173;
    if (_3179) {
      __branch_chain_3173 = true;
    } else {
      _3182 = _moonDirection.y;
      if (_3178 > _3182) {
        __branch_chain_3173 = true;
      } else {
        __branch_chain_3173 = false;
      }
    }
    if (__branch_chain_3173) {
      _3185 = _sunDirection.x;
      _3186 = _sunDirection.z;
      _3191 = _3185;
      _3192 = _3178;
      _3193 = _3186;
    } else {
      _3188 = _moonDirection.x;
      _3189 = _moonDirection.z;
      _3191 = _3188;
      _3192 = _3182;
      _3193 = _3189;
    }
    bool __defer_3190_3198 = false;
    if (_3179) {
      __defer_3190_3198 = true;
    } else {
      _3196 = _moonDirection.y;
      if (_3178 > _3196) {
        __defer_3190_3198 = true;
      } else {
        _3234 = _precomputedAmbient7.w;
        _3236 = _underwaterLightExtinction;
        if (!(_3236 == 0.0f)) {
          _3240 = _atmosphereSeaBaseline;
          _3242 = _viewPos.y;
          _3243 = _underwaterExtinctionStartDepth;
          _3246 = _underwaterExtinctionEndDepth;
          _3251 = saturate(((_3240 - _3243) - _3242) / (_3246 - _3243));  // [sem: expr_sat]
        } else {
          _3251 = 0.0f;  // [sem: expr_sat]
        }
        _3253 = _underwatertExtinctionScale.x;
        _3258 = _exposure0.x;
        _3260 = _inverseExposureBoostMax;
        _3266 = _moonDirection.x;
        _3267 = _moonDirection.z;
        _3268 = _sunDirection.x;
        _3269 = _sunDirection.z;
        _3275 = ((exp2(((-0.0f - ((_3236 * _3251) * _3253)) / min(_3260, max(1.0f, _3258))) * 1.442695f) * _3234) * (0.5f - (dot(float3(_3268, _3178, _3269), float3(_3266, _3196, _3267)) * 0.5f)));
      }
    }
    if (__defer_3190_3198) {
      _3200 = _precomputedAmbient7.y;
      _3202 = _underwaterLightExtinction;
      if (!(_3202 == 0.0f)) {
        _3206 = _atmosphereSeaBaseline;
        _3208 = _viewPos.y;
        _3209 = _underwaterExtinctionStartDepth;
        _3212 = _underwaterExtinctionEndDepth;
        _3217 = saturate(((_3206 - _3209) - _3208) / (_3212 - _3209));  // [sem: expr_sat]
      } else {
        _3217 = 0.0f;  // [sem: expr_sat]
      }
      _3219 = _underwatertExtinctionScale.x;
      _3224 = _exposure0.x;
      _3226 = _inverseExposureBoostMax;
      _3275 = (exp2(((-0.0f - ((_3202 * _3217) * _3219)) / min(_3226, max(1.0f, _3224))) * 1.442695f) * _3200);
    }
    _3277 = _earthRadius;
    _3279 = _viewPos.x;
    _3280 = _viewPos.y;
    _3281 = _viewPos.z;
    _3282 = _3279 + _420;
    _3283 = _3280 + _421;
    _3284 = _3283 + _3277;
    _3285 = _3281 + _422;
    _3291 = sqrt(((_3282 * _3282) + (_3284 * _3284)) + (_3285 * _3285));
    _3296 = dot(float3((_3282 / _3291), (_3284 / _3291), (_3285 / _3291)), float3(_3191, _3192, _3193));
    _3298 = _atmosphereThickness;
    _3302 = min(max(((_3291 - _3277) / _3298), 16.0f), (_3298 + -16.0f));
    _3310 = max(_3302, 0.0f);
    _3317 = (-0.0f - sqrt((_3310 + (_3277 * 2.0f)) * _3310)) / (_3310 + _3277);
    if (_3296 > _3317) {
      _3340 = ((exp2(log2(saturate((_3296 - _3317) / (1.0f - _3317))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3340 = ((exp2(log2(saturate((_3317 - _3296) / (_3317 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3345 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3302 + -16.0f) / (_3298 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3340), 0.0f);
    _3349 = _rayleighScatteringColor;
    _3362 = _mieAerosolDensity;
    _3363 = _mieAerosolAbsorption;
    _3367 = ((_3345.y * 2e-05f) * _3362) * (_3363 + 1.0f);
    _3369 = _ozoneRatio;
    _3385 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3349)) >> 16) & 255)))) * 1.9607843e-07f) + (_3369 * 2.0556001e-06f)) * _3345.x) + _3367) * -1.442695f);
    _3386 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3349)) >> 8) & 255)))) * 1.9607843e-07f) + (_3369 * 4.9788005e-06f)) * _3345.x) + _3367) * -1.442695f);
    _3387 = exp2(((((_3369 * 2.1360002e-07f) + (((float)((uint)((uint)(_3349 & 255)))) * 1.9607843e-07f)) * _3345.x) + _3367) * -1.442695f);
    _3403 = sqrt(_1942);
    _3405 = _cloudAltitude;
    _3411 = (_3405 - (max(((_3403 * _3403) + -400000.0f), 0.0f) * 1e-06f)) - _3280;
    _3419 = _cloudThickness;
    _3423 = (_3419 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3192 > 0.0f))) - (int)((int)(uint)((int)(_3192 < 0.0f)))))) * 0.5f))) + _3411;
    if (_421 < _3411) {
      _3426 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3191, _3192, _3193));
      _3432 = select((abs(_3426) < 1e-08f), 1e+08f, ((_3423 - dot(float3(0.0f, 1.0f, 0.0f), float3(_420, _421, _422))) / _3426));
      _3438 = ((_3432 * _3191) + _420);
      _3439 = _3423;
      _3440 = ((_3432 * _3193) + _422);
    } else {
      _3438 = _420;
      _3439 = _421;
      _3440 = _422;
    }
    _3451 = _cloudScatteringCoefficient;
    _3452 = _distanceScale;
    _3460 = saturate(abs(_3192) * 4.0f);  // [sem: expr_sat]
    _3462 = (_3460 * _3460) * exp2(((_3452 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3438 * 5e-05f) + 0.5f), ((_3439 - _3411) / _3419), ((_3440 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3451 / _3452));
    _3469 = ((1.0f - _3462) * saturate(((_421 - _3419) - _3411) * 0.1f)) + _3462;
    _3470 = _3469 * (((_3386 * 0.33951f) + (_3385 * 0.61312f)) + (_3387 * 0.04737f));
    _3471 = _3469 * (((_3386 * 0.91636f) + (_3385 * 0.0702f)) + (_3387 * 0.01345f));
    _3472 = _3469 * (((_3386 * 0.10958f) + (_3385 * 0.02062f)) + (_3387 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3488 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3470 * _3275)
                : ((((_3470 * 0.61312f) + (_3471 * 0.33951f)) + (_3472 * 0.04737f)) * _3275);
    _3489 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3471 * _3275)
                : ((((_3470 * 0.0702f) + (_3471 * 0.91636f)) + (_3472 * 0.01345f)) * _3275);
    _3490 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3472 * _3275)
                : ((((_3470 * 0.02062f) + (_3471 * 0.10958f)) + (_3472 * 0.8698f)) * _3275);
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
          float3(_3488, _3489, _3490), DawnDuskFactor(_sunDirection.y));
      _3488 = _rndx_dd_direct.x;
      _3489 = _rndx_dd_direct.y;
      _3490 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3179 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3488, _3489, _3490), _sunDirection.y, _rndx_purkinje_is_moon);
      _3488 = _rndx_purkinje_light.x;
      _3489 = _rndx_purkinje_light.y;
      _3490 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3492 = _lightingParams.x;
    _3494 = _renderParams2.w;
    _3496 = float(_959.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3497 = float(_3139.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3498 = float(_3139.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3499 = float(_3139.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3500 = float(_3127);
    _3501 = float(_3128);
    _3502 = float(_3129);
    if (!_1881) {
      _3508 = and(_189, ((uint)((int)(_945) + (int)(-105)) < (uint)2));
    } else {
      _3508 = true;
    }
    _3510 = float(max(0.010002136h, _3130));
    _3511 = float(_3131);
    _3514 = (_945 == 107);
    _3517 = or(_979, or(((uint)((int)(_945) + (int)(-11)) < (uint)9), or(_3514, _3508)));
    if (or((_1021 == 26), or((_945 == 105), (_945 == 28)))) {
      _3529 = true;
      _3531 = _3529;
      _3532 = _3514;
    } else {
      _3526 = (_945 == 106);
      if (!(_945 == 19)) {
        _3529 = _3526;
        _3531 = _3529;
        _3532 = _3514;
      } else {
        _3531 = _3526;
        _3532 = true;
      }
    }
    _3539 = float(_3174);
    _3540 = float(_3175);
    _3541 = float(_3176);
    _3543 = __3__36__0__0__g_sceneDecalMask.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_945 == 97) {
      _3555 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3543.x)) >> 2)))) * 0.015873017f);
      _3556 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3543.x) & 2)))) >> 1) + (int)(97));
      _3557 = 0.0f;
      _3558 = 0.0f;
      _3559 = 0.0f;
      _3560 = 0.0f;
    } else {
      _3555 = select(_3517, _3511, 0.0f);
      _3556 = _945;
      _3557 = _498;
      _3558 = _499;
      _3559 = _500;
      _3560 = _501;
    }
    _3563 = (_3556 == 40);
    _3567 = float(saturate(_209));
    _3568 = _3567 * _3567;
    _3569 = _3568 * _3568;
    _3570 = _3569 * _3569;
    _3572 = _bufferSizeAndInvSize.z;
    _3573 = _bufferSizeAndInvSize.w;
    _3581 = ((_3570 * _3570) * select(or(or((_945 == 29), or(_3531, _3532)), _3563), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3572 * _108), (_3573 * _109)), 0.0f))).y);
    _3586 = _3539 - (_3581 * _3539);
    _3587 = (_3581 * (1.0f - _3540)) + _3540;
    _3588 = _3541 - (_3581 * _3541);
    _3590 = rsqrt(dot(float3(_3586, _3587, _3588), float3(_3586, _3587, _3588)));  // [sem: invLength]
    _3591 = _3586 * _3590;
    _3592 = _3587 * _3590;
    _3593 = _3588 * _3590;
    _3594 = (_3556 == 37);
    if (!_3594) {
      _3598 = select(or(_3517, (_3556 == 54)), 0.0f, _3511);
      if ((_3556 & -5) == 51) {
        _3607 = _3598;
        _3608 = saturate(((_3501 + _3500) + _3502) * 1.2f);  // [sem: expr_sat]
      } else {
        _3607 = _3598;
        _3608 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3607 = 0.0f;
      _3608 = 1.0f;  // [sem: expr_sat]
    }
    _3614 = (0.7f / min(max(max(max(_3500, _3501), _3502), 0.01f), 0.7f)) * _3608;
    _3624 = (((_3614 * _3500) + -0.04f) * _3607) + 0.04f;
    _3625 = (((_3614 * _3501) + -0.04f) * _3607) + 0.04f;
    _3626 = (((_3614 * _3502) + -0.04f) * _3607) + 0.04f;
    _3627 = float(_3130);
    _3628 = _3556 & -2;
    _3629 = (_3628 == 64);
    _3632 = ((((int)(uint)(_3629)) & _2601) == 0);
    if (_3632) {
      _3645 = saturate(exp2((_3627 * _3627) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3635 = _cavityParams.z;
      _3645 = select((_3635 > 0.0f), select(_190, 0.0f, _451), 1.0f);  // [sem: expr_sat]
    }
    _3646 = select(_2621, 1.0f, _3645);
    if (_3629) {
      _3652 = (_3646 * _3624);
      _3653 = (_3646 * _3625);
      _3654 = (_3646 * _3626);
    } else {
      _3652 = _3624;
      _3653 = _3625;
      _3654 = _3626;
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
    float _rndx_spec_rough = _3510;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3591, _3592, _3593), _3510, SPECULAR_AA);
    }
    _3655 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3656 = _3655 * _3655;
    _3658 = ((uint)((int)(_3556) + (int)(-97)) < (uint)2);
    _3660 = select(_3658, 0.5f, (_3510 * 0.60009766f));
    _3661 = _3660 * _3660;
    _3662 = _3661 * _3661;
    _3664 = (_3556 == 98);
    bool __defer_3651_3677 = false;
    if (!or(_3664, (_3628 == 96))) {
      if ((uint)((int)(_3556) + (int)(-105)) < (uint)2) {
        _3678 = _189;
        __defer_3651_3677 = true;
      } else {
        if ((uint)_3556 > (uint)11) {
          if (!or(((uint)_3556 < (uint)21), (_3556 == 107))) {
            _3678 = false;
            __defer_3651_3677 = true;
          } else {
            _3681 = false;
            _3682 = true;
          }
        } else {
          if (!(_3556 == 6)) {
            _3678 = false;
            __defer_3651_3677 = true;
          } else {
            _3681 = false;
            _3682 = true;
          }
        }
      }
    } else {
      _3678 = true;
      __defer_3651_3677 = true;
    }
    if (__defer_3651_3677) {
      _3681 = _3678;
      _3682 = (_3556 == 7);
    }
    _3687 = exp2(log2(float(_3139.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3680;
    if (_3179) {
      __branch_chain_3680 = true;
    } else {
      _3690 = _moonDirection.y;
      if (_3178 > _3690) {
        __branch_chain_3680 = true;
      } else {
        __branch_chain_3680 = false;
      }
    }
    if (__branch_chain_3680) {
      _3693 = _sunDirection.x;
      _3694 = _sunDirection.z;
      _3699 = _3693;
      _3700 = _3178;
      _3701 = _3694;
    } else {
      _3696 = _moonDirection.x;
      _3697 = _moonDirection.z;
      _3699 = _3696;
      _3700 = _3690;
      _3701 = _3697;
    }
    _3702 = _3488 * _3492;
    _3703 = _3489 * _3492;
    _3704 = _3490 * _3492;
    _3705 = _3699 - _425;
    _3706 = _3700 - _426;
    _3707 = _3701 - _427;
    _3709 = rsqrt(dot(float3(_3705, _3706, _3707), float3(_3705, _3706, _3707)));  // [sem: invLength]
    _3710 = _3709 * _3705;
    _3711 = _3709 * _3706;
    _3712 = _3709 * _3707;
    _3713 = dot(float3(float(select(_979, _208, _3174)), float(select(_979, _209, _3175)), float(select(_979, _210, _3176))), float3(_3699, _3700, _3701));
    _3714 = dot(float3(_3591, _3592, _3593), float3(_3699, _3700, _3701));
    _3716 = saturate(dot(float3(_3591, _3592, _3593), float3(_1025, _1026, _1027)));  // [sem: expr_sat]
    _3718 = saturate(dot(float3(_3591, _3592, _3593), float3(_3710, _3711, _3712)));  // [sem: expr_sat]
    _3719 = dot(float3(_1025, _1026, _1027), float3(_3710, _3711, _3712));
    _3721 = saturate(dot(float3(_3699, _3700, _3701), float3(_3710, _3711, _3712)));  // [sem: expr_sat]
    _3722 = (_3628 == 66);
    _3723 = (_3556 == 52);
    _3724 = or(_3723, _3722);
    bool __defer_3698_4048 = false;
    if (_3724) {
      _3726 = max(0.05f, _3510);
      _3728 = _bevelParams.y;
      if (_3723) {
        _3732 = _globalLightParams.z;
        _3736 = _globalLightParams.w;
        _3741 = (((asfloat(_3732) * _3510) + _3728) + (asfloat(_3736) * float(_280)));
      } else {
        _3741 = _3728;
      }
      _3755 = _1945 + 1.0f;
      _3759 = (_940 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3764 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_420, _421, _422), float3(((_944 * _2624) - (_943 * _2625)), ((_942 * _2625) - (_944 * _2623)), ((_943 * _2623) - (_942 * _2624)))) * 2.0f) / _3755) * _3759), (((dot(float3(_420, _421, _422), float3(_942, _943, _944)) * 0.5f) / _3755) * _3759)), 0.0f);
      _3771 = saturate((_3510 * 2.0f) + (_940 * 0.5f));  // [sem: expr_sat]
      _3772 = _3764.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3773 = _3764.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3774 = _3764.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3785 = dot(float3(_942, _943, _944), float3(_3699, _3700, _3701));
      _3786 = dot(float3(_942, _943, _944), float3(_1025, _1026, _1027));
      _3792 = cos(abs(asin(_3786) - asin(_3785)) * 0.5f);
      _3796 = _3699 - (_3785 * _942);
      _3797 = _3700 - (_3785 * _943);
      _3798 = _3701 - (_3785 * _944);
      _3802 = _1025 - (_3786 * _942);
      _3803 = _1026 - (_3786 * _943);
      _3804 = _1027 - (_3786 * _944);
      // [sem: invLength]
      _3811 = rsqrt((dot(float3(_3802, _3803, _3804), float3(_3802, _3803, _3804)) * dot(float3(_3796, _3797, _3798), float3(_3796, _3797, _3798))) + 0.0001f) * dot(float3(_3796, _3797, _3798), float3(_3802, _3803, _3804));
      _3815 = sqrt(saturate((_3811 * 0.5f) + 0.5f));
      _3820 = _debugNormal.x;
      _3822 = _debugNormal.y;
      _3824 = _3726 * _3726;
      _3826 = _globalLightParams.y;
      _3831 = _variableRateShadingParams.z;
      _3833 = saturate(_3831 * _3824);  // [sem: expr_sat]
      _3834 = _variableRateShadingParams.w;
      _3836 = saturate(_3834 * _3824);  // [sem: expr_sat]
      _3837 = _3726 * 0.4f;
      _3838 = log2(_3500);
      _3839 = log2(_3501);
      _3840 = log2(_3502);
      _3844 = _3786 + _3785;
      _3845 = _3844 - (_3820 * _3741);
      _3846 = _3815 * 1.4142135f;
      _3847 = saturate(asfloat(_3826) * _3824) * _3846;
      _3849 = (_3845 * _3845) * -0.5f;
      _3855 = exp2((_3849 / (_3847 * _3847)) * 1.442695f) / (_3847 * 2.5066283f);
      _3861 = 1.0f - sqrt(saturate((dot(float3(_1025, _1026, _1027), float3(_3699, _3700, _3701)) * 0.5f) + 0.5f));
      _3862 = _3861 * _3861;
      _3868 = (_3815 * 0.25f) * (((_3862 * _3862) * (_3861 * 0.9534794f)) + 0.046520565f);
      if (_3556 == 66) {
        _3871 = (_3837 * _3837) * _3846;
        _3883 = (((exp2((_3849 / (_3871 * _3871)) * 1.442695f) / (_3871 * 2.5066283f)) + _3855) * _3868);
      } else {
        _3883 = (_3868 * _3855);
      }
      _3887 = _3844 - _3741;
      _3896 = 1.0f / ((1.19f / _3792) + (_3792 * 0.36f));
      _3901 = ((_3896 * (0.6f - (_3811 * 0.8f))) + 1.0f) * _3815;
      _3907 = 1.0f - (sqrt(saturate(1.0f - (_3901 * _3901))) * _3792);
      _3908 = _3907 * _3907;
      _3912 = 0.9534794f - ((_3908 * _3908) * (_3907 * 0.9534794f));
      _3913 = _3896 * _3901;
      _3918 = (sqrt(1.0f - (_3913 * _3913)) * 0.5f) / _3792;
      _3930 = ((_3912 * _3912) * (exp2((((_3887 * _3887) * -0.5f) / (_3833 * _3833)) * 1.442695f) / (_3833 * 2.5066283f))) * exp2(-5.741926f - (_3811 * 5.265837f));
      _3934 = _3844 - (_3822 * _3741);
      _3944 = 1.0f - (_3792 * 0.5f);
      _3945 = _3944 * _3944;
      _3949 = (_3945 * _3945) * (0.9534794f - (_3792 * 0.4767397f));
      _3951 = 0.9534794f - _3949;
      _3952 = 0.8f / _3792;
      _3968 = (((_3951 * _3951) * (_3949 + 0.046520565f)) * (exp2((((_3934 * _3934) * -0.5f) / (_3836 * _3836)) * 1.442695f) / (_3836 * 2.5066283f))) * exp2((_3811 * 24.525816f) + -24.208424f);
      _3975 = saturate(_3714);  // [sem: _3714_sat]
      _3985 = -0.0f - _3975;
      _3996 = saturate((_3714 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4001 = max(0.001f, dot(float3(_3500, _3501, _3502), float3(0.3f, 0.59f, 0.11f)));
      _4020 = ((((1.0f - abs(_3714)) - _3996) * 0.33f) + _3996) * 0.07957747f;
      _4022 = (exp2(log2(_3500 / _4001) * (1.0f - _3497)) * _4020) * sqrt(_3500);
      _4024 = (exp2(log2(_3501 / _4001) * (1.0f - _3498)) * _4020) * sqrt(_3501);
      _4026 = (exp2(log2(_3502 / _4001) * (1.0f - _3499)) * _4020) * sqrt(_3502);
      _4033 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3968 * exp2(log2(exp2(_3838)) * _3952)) + (_3930 * exp2(_3918 * _3838))) * _3985)))));
      _4034 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3968 * exp2(log2(exp2(_3839)) * _3952)) + (_3930 * exp2(_3918 * _3839))) * _3985)))));
      _4035 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3968 * exp2(log2(exp2(_3840)) * _3952)) + (_3930 * exp2(_3918 * _3840))) * _3985)))));
      _4045 = -0.0f - min(0.0f, ((_3497 * 0.31830987f) * min(0.0f, (-0.0f - ((_3883 * (lerp(_3772, 1.0f, _3771))) * _3975)))));
      _4046 = -0.0f - min(0.0f, ((_3498 * 0.31830987f) * min(0.0f, (-0.0f - ((_3883 * (lerp(_3773, 1.0f, _3771))) * _3975)))));
      _4047 = -0.0f - min(0.0f, ((_3499 * 0.31830987f) * min(0.0f, (-0.0f - ((_3883 * (lerp(_3774, 1.0f, _3771))) * _3975)))));
      if (!_3722) {
        _4049 = _4033;
        _4050 = _4034;
        _4051 = _4035;
        _4052 = _4045;
        _4053 = _4046;
        _4054 = _4047;
        _4055 = _4022;
        _4056 = _4024;
        _4057 = _4026;
        __defer_3698_4048 = true;
      } else {
        _4513 = _3719;
        _4514 = _3718;
        _4515 = _4033;
        _4516 = _4034;
        _4517 = _4035;
        _4518 = _4045;
        _4519 = _4046;
        _4520 = _4047;
        _4521 = _4022;
        _4522 = _4024;
        _4523 = _4026;
      }
    } else {
      _4049 = 0.0f;
      _4050 = 0.0f;
      _4051 = 0.0f;
      _4052 = 0.0f;
      _4053 = 0.0f;
      _4054 = 0.0f;
      _4055 = 0.0f;
      _4056 = 0.0f;
      _4057 = 0.0f;
      __defer_3698_4048 = true;
    }
    if (__defer_3698_4048) {
      if (!_3723) {
        _4059 = (_3556 == 33);
        _4060 = (_3556 == 53);
        _4061 = or(_4059, _4060);
        bool __defer_4058_4228 = false;
        if (_4061) {
          _4068 = _effectiveMetallicForVelvet;
          _4076 = (saturate(_3713) * 0.31830987f) * (((saturate(1.0f - _4068) + -1.0f) * _3560) + 1.0f);
          _4082 = max(dot(float3(_3500, _3501, _3502), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4083 = sqrt(_3500);
          _4084 = sqrt(_3501);
          _4085 = sqrt(_3502);
          _4086 = _4083 - _4082;
          _4087 = _4084 - _4082;
          _4088 = _4085 - _4082;
          _4095 = saturate(1.0f - (pow(_3716, 4.0f)));  // [sem: expr_sat]
          _4108 = (((_4087 * _3557) + _4082) + ((_4087 * (_3560 - _3557)) * _4095)) * _3558;
          _4111 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
          _4112 = _4111 * _4111;
          _4114 = (_4112 * _4112) * _4111;
          _4117 = _4114 * saturate(_4108 * 50.0f);
          _4118 = 1.0f - _4114;
          _4119 = _4118 * _3558;
          _4123 = (_4119 * (((_4086 * _3557) + _4082) + (_4095 * (_4086 * (_3560 - _3557))))) + _4117;
          _4124 = (_4118 * _4108) + _4117;
          _4125 = (_4119 * (((_4088 * _3557) + _4082) + ((_4088 * (_3560 - _3557)) * _4095))) + _4117;
          _4126 = min(_3718, 0.9999f);
          _4127 = _4126 * _4126;
          _4128 = 1.0f - _4127;
          _4140 = (((exp2(((-0.0f - _4127) / (_4128 * _3656)) * 1.442695f) * 4.0f) / (_4128 * _4128)) + 1.0f) / ((_3656 * 12.566371f) + 3.1415927f);
          _4144 = ((_3716 + _3714) - (_3716 * _3714)) * 4.0f;
          _4148 = (_4123 * _4140) / _4144;
          _4149 = (_4124 * _4140) / _4144;
          _4150 = (_4125 * _4140) / _4144;
          _4151 = 1.0f - _3655;
          _4163 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
          _4167 = (_3656 / ((_4163 * _4163) * 3.1415927f)) * (0.5f / ((((_3716 * _4151) + _3655) * _3713) + (_3716 * ((_3713 * _4151) + _3655))));
          _4183 = saturate(_3714);  // [sem: _3714_sat]
          _4188 = (_3559 * 1.5f) + 2.5f;
          _4189 = _4188 * _4188;
          _4199 = (max(0.0f, (0.3f - _3713)) * 0.25f) * ((exp2(_4189 * -0.48089835f) * 3.0f) + exp2(_4189 * -1.442695f));
          _4224 = (((1.0f - _3560) * 0.4774648f) * saturate(_3559)) * saturate((pow(_3718, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3713))) * 3.0f));
          _4229 = (_4224 * _4083);
          _4230 = (_4224 * _4084);
          _4231 = (_4224 * _4085);
          _4232 = ((((max((_4167 * _4123), 0.0f) - _4148) * _3557) + _4148) * _4183);
          _4233 = ((((max((_4167 * _4124), 0.0f) - _4149) * _3557) + _4149) * _4183);
          _4234 = ((((max((_4167 * _4125), 0.0f) - _4150) * _3557) + _4150) * _4183);
          _4235 = (((_4083 * _3497) * _4199) + _4076);
          _4236 = (((_4084 * _3498) * _4199) + _4076);
          _4237 = (((_4085 * _3499) * _4199) + _4076);
          __defer_4058_4228 = true;
        } else {
          if (or((_3713 > 0.0f), (_3714 > 0.0f))) {
            _4229 = 0.0f;
            _4230 = 0.0f;
            _4231 = 0.0f;
            _4232 = 0.0f;
            _4233 = 0.0f;
            _4234 = 0.0f;
            _4235 = 0.0f;
            _4236 = 0.0f;
            _4237 = 0.0f;
            __defer_4058_4228 = true;
          } else {
            _4513 = _3719;
            _4514 = _3718;
            _4515 = _4049;
            _4516 = _4050;
            _4517 = _4051;
            _4518 = _4052;
            _4519 = _4053;
            _4520 = _4054;
            _4521 = _4055;
            _4522 = _4056;
            _4523 = _4057;
          }
        }
        if (__defer_4058_4228) {
          if (!_4059) {
            bool __defer_4238_4400 = false;
            if (_4060) {
              _4401 = _4052;
              _4402 = _4053;
              _4403 = _4054;
              _4404 = _4055;
              _4405 = _4056;
              _4406 = _4057;
              __defer_4238_4400 = true;
            } else {
              _4240 = saturate(_3713);  // [sem: _3713_sat]
              _4241 = 1.0f - _3656;
              _4242 = 1.0f - _3721;
              _4243 = _4242 * _4242;
              _4246 = ((_4243 * _4243) * _4242) + _3721;
              _4247 = 1.0f - _4240;
              _4248 = _4247 * _4247;
              _4253 = 1.0f - _3716;
              _4254 = _4253 * _4253;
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
              //               never reaches; (_3724 && !_4061) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFUSE_BRDF_MODE >= 1.0f && (_3724 && !_4061)) {
                float _eon_LdotV = dot(float3(_3699, _3700, _3701), float3(_1025, _1026, _1027));
                _4281 = _4240 * EON_DiffuseScalar(_4240, _3716, _eon_LdotV, _3510);
              } else {
                _4281 = (_4240 * 0.31830987f) * ((((_3721 * ((((_4241 * 34.5f) + -59.0f) * _4241) + 24.5f)) * exp2(-0.0f - (max(((_4241 * 73.2f) + -21.2f), 8.9f) * sqrt(_3718)))) + _4246) + ((((1.0f - ((_4248 * _4248) * (_4247 * 0.75f))) * (1.0f - ((_4254 * _4254) * (_4253 * 0.75f)))) - _4246) * saturate((_4241 * 2.2f) + -0.5f)));
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
              _4284 = saturate(1.0f - saturate(_3719));  // [sem: expr_sat]
              _4285 = _4284 * _4284;
              _4287 = (_4285 * _4285) * _4284;
              _4290 = _4287 * saturate(_3653 * 50.0f);
              _4291 = 1.0f - _4287;
              _4295 = (_4291 * _3652) + _4290;
              _4296 = (_4291 * _3653) + _4290;
              _4297 = (_4291 * _3654) + _4290;
              if (!(_3556 == 29)) {
                _4299 = saturate(_3714);  // [sem: _3714_sat]
                _4300 = 1.0f - _3655;
                _4312 = (((_3718 * _3656) - _3718) * _3718) + 1.0f;
                _4316 = (_3656 / ((_4312 * _4312) * 3.1415927f)) * (0.5f / ((((_3716 * _4300) + _3655) * _3714) + (_3716 * ((_3714 * _4300) + _3655))));
                _4327 = (max((_4316 * _4295), 0.0f) * _4299);
                _4328 = (max((_4316 * _4296), 0.0f) * _4299);
                _4329 = (max((_4316 * _4297), 0.0f) * _4299);
              } else {
                _4327 = 0.0f;
                _4328 = 0.0f;
                _4329 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3724 && _4061) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3724 && _4061)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4240, _3721, _3718, SMOOTH_TERMINATOR, 0.5f);
                _4281 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
                _4329 *= _rndx_c2;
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
              //               never reaches; (_3724 && !_4061) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFRACTION > 0.0f && (_3724 && !_4061) && _3607 > 0.0f) {
                float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                    _3718, _3716, _rndx_spec_rough,
                    float2(_103, _105), _125,
                    float3(_3710, _3711, _3712),
                    float3(_3591, _3592, _3593),
                    float3(_3500, _3501, _3502));
                float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3607);
                _4327 *= _rndx_dMod.x;
                _4328 *= _rndx_dMod.y;
                _4329 *= _rndx_dMod.z;
              }
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3724 && !_4061) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3724 && !_4061)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4240, _3721, _3718, SMOOTH_TERMINATOR, 0.5f);
                _4281 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
                _4329 *= _rndx_c2;
              }
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3724 && !_4061) is that clone's condition and keeps the hook off here
              //               as before.
              if (FOLIAGE_TRANSMISSION > 0.0f && (_3724 && !_4061) && (((uint)(_121 - 12) < 7u))) {
                // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                //              transmission term keeps the base normal that _3713 was derived from.
                float3 _rndx_ftBaseN = float3(float(select(_979, _208, _3174)), float(select(_979, _209, _3175)), float(select(_979, _210, _3176)));
                FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                    float3(_1025, _1026, _1027),
                    float3(_3699, _3700, _3701),
                    _rndx_ftBaseN,
                    _3713,
                    float3(_3500, _3501, _3502),
                    float3(_3470, _3471, _3472),
                    float3(_3702, _3703, _3704),
                    FOLIAGE_TRANSMISSION_THICKNESS);
                _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                if (_rndx_ftResult.diffuseScale > 0.0f) {
                  _4281 *= _rndx_ftResult.diffuseScale;
                } else {
                  float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                  _4281 = max(0.0f, (_3713 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                }
              }
              // RenoDX: <<< [Patch: MaterialDiffraction]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (!_3724 && _4061) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (!_3724 && _4061)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4240, _3721, _3718, SMOOTH_TERMINATOR, 0.5f);
                _4281 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
                _4329 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4240, _3721, _3718, SMOOTH_TERMINATOR, 0.5f);
                _4281 *= _rndx_c2;
                _4327 *= _rndx_c2;
                _4328 *= _rndx_c2;
                _4329 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              bool __defer_4326_4372 = false;
              bool __defer_4326_4367 = false;
              if (_3629) {
                if (_3556 == 65) {
                  _4373 = _4327;
                  _4374 = _4328;
                  _4375 = _4329;
                  __defer_4326_4372 = true;
                } else {
                  _4337 = 1.0f - _3661;
                  _4349 = (((_3718 * _3662) - _3718) * _3718) + 1.0f;
                  _4353 = (_3662 / ((_4349 * _4349) * 3.1415927f)) * (0.5f / ((((_3716 * _4337) + _3661) * _3714) + (_3716 * ((_3714 * _4337) + _3661))));
                  _4360 = saturate(_3714) * 0.39990234f;
                  _4368 = ((max((_4353 * _4295), 0.0f) * _4360) + (_4327 * 0.60009766f));
                  _4369 = ((max((_4353 * _4296), 0.0f) * _4360) + (_4328 * 0.60009766f));
                  _4370 = ((max((_4353 * _4297), 0.0f) * _4360) + (_4329 * 0.60009766f));
                  __defer_4326_4367 = true;
                }
              } else {
                _4368 = _4327;
                _4369 = _4328;
                _4370 = _4329;
                __defer_4326_4367 = true;
              }
              if (__defer_4326_4367) {
                if (_3556 == 65) {
                  _4373 = _4368;
                  _4374 = _4369;
                  _4375 = _4370;
                  __defer_4326_4372 = true;
                } else {
                  _4401 = _4368;
                  _4402 = _4369;
                  _4403 = _4370;
                  _4404 = _4281;
                  _4405 = _4281;
                  _4406 = _4281;
                  __defer_4238_4400 = true;
                }
              }
              if (__defer_4326_4372) {
                _4377 = _exposure2.x;
                _4378 = max(1e-06f, _4377);
                _4387 = ((_4240 * 50.265484f) * (pow(_3716, 16.0f))) / (((_4378 * _4378) * 1e+06f) + 1.0f);
                _4474 = ((((_4387 * _3500) - _4281) * _3555) + _4281);
                _4475 = ((((_4387 * _3501) - _4281) * _3555) + _4281);
                _4476 = ((((_4387 * _3502) - _4281) * _3555) + _4281);
                _4477 = _3719;
                _4478 = _3718;
                _4479 = _4373;
                _4480 = _4374;
                _4481 = _4375;
              }
            }
            if (__defer_4238_4400) {
              if (or(_3594, (_3556 == 54))) {
                _4411 = dot(float3(_1025, _1026, _1027), float3(_3591, _3592, _3593)) * 2.0f;
                _4415 = _1025 - (_4411 * _3591);
                _4416 = _1026 - (_4411 * _3592);
                _4417 = _1027 - (_4411 * _3593);
                _4418 = _3699 - _4415;
                _4419 = _3700 - _4416;
                _4420 = _3701 - _4417;
                _4422 = rsqrt(dot(float3(_4418, _4419, _4420), float3(_4418, _4419, _4420)));  // [sem: invLength]
                _4423 = _4418 * _4422;
                _4424 = _4419 * _4422;
                _4425 = _4420 * _4422;
                _4426 = -0.0f - _4415;
                _4427 = -0.0f - _4416;
                _4428 = -0.0f - _4417;
                _4430 = saturate(dot(float3(_3591, _3592, _3593), float3(_4426, _4427, _4428)));  // [sem: expr_sat]
                _4432 = saturate(dot(float3(_3591, _3592, _3593), float3(_4423, _4424, _4425)));  // [sem: expr_sat]
                _4434 = saturate(_3714);  // [sem: _3714_sat]
                _4445 = 1.0f - ((_4432 * _4432) * 0.9f);
                _4448 = (0.03183099f / (_4445 * _4445)) * (0.5f / ((((_4430 * 0.9f) + 0.1f) * _3714) + (_4430 * ((_3714 * 0.9f) + 0.1f))));
                _4474 = _4404;
                _4475 = _4405;
                _4476 = _4406;
                _4477 = dot(float3(_4426, _4427, _4428), float3(_4423, _4424, _4425));
                _4478 = _4432;
                _4479 = (((float(half(max((_4448 * _3500), 0.0f) * _4434)) - _4401) * 0.875f) + _4401);
                _4480 = (((float(half(max((_4448 * _3501), 0.0f) * _4434)) - _4402) * 0.875f) + _4402);
                _4481 = (((float(half(max((_4448 * _3502), 0.0f) * _4434)) - _4403) * 0.875f) + _4403);
              } else {
                _4474 = _4404;
                _4475 = _4405;
                _4476 = _4406;
                _4477 = _3719;
                _4478 = _3718;
                _4479 = _4401;
                _4480 = _4402;
                _4481 = _4403;
              }
            }
          } else {
            _4474 = _4055;
            _4475 = _4056;
            _4476 = _4057;
            _4477 = _3719;
            _4478 = _3718;
            _4479 = _4052;
            _4480 = _4053;
            _4481 = _4054;
          }
          _4503 = select(_4061, _4232, _4479) * _3497;
          _4504 = select(_4061, _4233, _4480) * _3498;
          _4505 = select(_4061, _4234, _4481) * _3499;
          _4513 = _4477;
          _4514 = _4478;
          _4515 = select(_4061, 0.0f, _4049);
          _4516 = select(_4061, 0.0f, _4050);
          _4517 = select(_4061, 0.0f, _4051);
          _4518 = select(_4061, (_4503 + _4229), _4503);
          _4519 = select(_4061, (_4504 + _4230), _4504);
          _4520 = select(_4061, (_4505 + _4231), _4505);
          _4521 = (select(_4061, _4235, (-0.0f - min(-0.0f, (-0.0f - _4474)))) * _3497);
          _4522 = (select(_4061, _4236, (-0.0f - min(-0.0f, (-0.0f - _4475)))) * _3498);
          _4523 = (select(_4061, _4237, (-0.0f - min(-0.0f, (-0.0f - _4476)))) * _3499);
        }
      } else {
        _4513 = _3719;
        _4514 = _3718;
        _4515 = _4049;
        _4516 = _4050;
        _4517 = _4051;
        _4518 = _4052;
        _4519 = _4053;
        _4520 = _4054;
        _4521 = _4055;
        _4522 = _4056;
        _4523 = _4057;
      }
    }
    if (_3682) {
      _4527 = max(0.0f, (0.3f - _3713)) * 0.23190688f;
      _4535 = ((_4527 * _3497) + _4521);
      _4536 = ((_4527 * _3498) + _4522);
      _4537 = ((_4527 * _3499) + _4523);
    } else {
      _4535 = _4521;
      _4536 = _4522;
      _4537 = _4523;
    }
    if (_3563) {
      _4541 = max(0.0f, (0.3f - _3713)) * 0.23190688f;
      _4549 = ((_4541 * _3497) + _4535);
      _4550 = ((_4541 * _3498) + _4536);
      _4551 = ((_4541 * _3499) + _4537);
    } else {
      _4549 = _4535;
      _4550 = _4536;
      _4551 = _4537;
    }
    _4553 = 1.0f - (_4513 * 0.85f);
    bool __defer_4548_4915 = false;
    bool __defer_4548_4902 = false;
    bool __defer_4548_4888 = false;
    if (_3629) {
      _4557 = max(4.0f, _3687);
      _4558 = _4557 * _4557;
      _4560 = exp2(_4558 * -225.4211f);
      _4565 = exp2(_4558 * -29.807749f);
      _4573 = exp2(_4558 * -7.7149463f);
      _4579 = exp2(_4558 * -2.5444357f);
      _4581 = _4579 * 0.007f;
      _4586 = exp2(_4558 * -0.72497237f);
      _4601 = saturate(dot(float3(_3699, _3700, _3701), float3((-0.0f - _2623), (-0.0f - _2624), (-0.0f - _2625))) + 0.3f) * 0.31830987f;
      _4889 = ((_4601 * ((((((_4565 * 0.1f) + (_4560 * 0.233f)) + (_4573 * 0.118f)) + (_4579 * 0.113f)) + (_4586 * 0.358f)) + (exp2(_4558 * -0.19469568f) * 0.078f))) + _4549);
      _4890 = ((_4601 * (((((_4565 * 0.336f) + (_4560 * 0.455f)) + (_4573 * 0.198f)) + _4581) + (_4586 * 0.004f))) + _4550);
      _4891 = ((_4601 * (((_4565 * 0.344f) + (_4560 * 0.649f)) + _4581)) + _4551);
      __defer_4548_4888 = true;
    } else {
      bool __defer_4608_4869 = false;
      if (_3724) {
        _4611 = dot(float3(_3500, _3501, _3502), float3(0.212671f, 0.71516f, 0.072169f)) * _3494;
        _4614 = _4611 + (_3496 - (_4611 * _3496));
        _4621 = (pow(_3497, 1.2f));
        _4622 = (pow(_3498, 1.2f));
        _4623 = (pow(_3499, 1.2f));
        _4629 = saturate(abs(dot(float3(_3699, _3700, _3701), float3(_942, _943, _944))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4638 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4629, _3510, saturate(sqrt(sqrt(_3500)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4641 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4629, _3510, saturate(sqrt(sqrt(_3501)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4644 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4629, _3510, saturate(sqrt(sqrt(_3502)))), 0.0f);
        _4653 = min(0.99f, _4638.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4654 = min(0.99f, _4641.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4655 = min(0.99f, _4644.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4656 = min(0.99f, _4638.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4657 = min(0.99f, _4641.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4658 = min(0.99f, _4644.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4659 = _4653 * _4653;
        _4660 = _4654 * _4654;
        _4661 = _4655 * _4655;
        _4662 = _4656 * _4656;
        _4663 = _4657 * _4657;
        _4664 = _4658 * _4658;
        _4665 = _4662 * _4656;
        _4666 = _4663 * _4657;
        _4667 = _4664 * _4658;
        _4668 = 1.0f - _4659;
        _4669 = 1.0f - _4660;
        _4670 = 1.0f - _4661;
        _4680 = _4668 * _4668;
        _4681 = _4669 * _4669;
        _4682 = _4670 * _4670;
        _4683 = _4680 * _4668;
        _4684 = _4681 * _4669;
        _4685 = _4682 * _4670;
        _4693 = min(max(_3510, 0.18f), 0.6f);
        _4694 = _4693 * _4693;
        _4695 = _4694 * 0.25f;
        _4696 = _4694 * 4.0f;
        _4698 = (_4654 + _4653) + _4655;
        _4699 = _4653 / _4698;
        _4700 = _4654 / _4698;
        _4701 = _4655 / _4698;
        _4702 = dot(float3(_4694, _4695, _4696), float3(_4699, _4700, _4701));
        _4703 = _4702 * _4702;
        _4707 = (asin(min(max(dot(float3(_942, _943, _944), float3(_1025, _1026, _1027)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_942, _943, _944), float3(_3699, _3700, _3701)), -1.0f), 1.0f))) * 0.5f;
        _4708 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4699, _4700, _4701));
        _4718 = _4708 * _4708;
        _4741 = (_4657 + _4656) + _4658;
        _4745 = dot(float3(_4694, _4695, _4696), float3((_4656 / _4741), (_4657 / _4741), (_4658 / _4741)));
        _4749 = sqrt((_4745 * _4745) + (_4703 * 2.0f));
        _4767 = (_4745 * 3.0f) + (_4702 * 2.0f);
        _4774 = (((_4665 + _4656) * ((_4659 * 0.7f) + 1.0f)) * _4749) / ((_4767 * _4665) + _4656);
        _4775 = (((_4666 + _4657) * ((_4660 * 0.7f) + 1.0f)) * _4749) / ((_4767 * _4666) + _4657);
        _4776 = (((_4667 + _4658) * ((_4661 * 0.7f) + 1.0f)) * _4749) / ((_4767 * _4667) + _4658);
        _4780 = _4707 - (((_4718 * (((_4659 * 4.0f) * _4662) + (_4680 * 2.0f))) * (1.0f - ((_4662 * 2.0f) / _4680))) / _4683);
        _4787 = _4707 - (((_4718 * (((_4660 * 4.0f) * _4663) + (_4681 * 2.0f))) * (1.0f - ((_4663 * 2.0f) / _4681))) / _4684);
        _4794 = _4707 - (((_4718 * (((_4661 * 4.0f) * _4664) + (_4682 * 2.0f))) * (1.0f - ((_4664 * 2.0f) / _4682))) / _4685);
        _4802 = (1.0f - _940) * 2.1f;
        _4823 = (_940 * 0.31830987f) * saturate(_3713);
        _4870 = _4621;
        _4871 = _4622;
        _4872 = _4623;
        _4873 = (((_4614 * _3702) * _4621) * ((((((_4665 * _4659) / _4683) + ((_4656 * _4659) / _4668)) * _4802) * exp2((((_4780 * _4780) * -0.5f) / ((_4774 * _4774) + _4703)) * 1.442695f)) + _4515));
        _4874 = (((_4614 * _3703) * _4622) * ((((((_4666 * _4660) / _4684) + ((_4657 * _4660) / _4669)) * _4802) * exp2((((_4787 * _4787) * -0.5f) / ((_4775 * _4775) + _4703)) * 1.442695f)) + _4516));
        _4875 = (((_4614 * _3704) * _4623) * ((((((_4667 * _4661) / _4685) + ((_4658 * _4661) / _4670)) * _4802) * exp2((((_4794 * _4794) * -0.5f) / ((_4776 * _4776) + _4703)) * 1.442695f)) + _4517));
        _4876 = (_4823 * _4621);
        _4877 = (_4823 * _4622);
        _4878 = (_4823 * _4623);
        __defer_4608_4869 = true;
      } else {
        if (_3681) {
          if (_3556 == 97) {
            _4916 = ((_4518 * _3702) * _3497);
            _4917 = ((_4519 * _3703) * _3498);
            _4918 = ((_4520 * _3704) * _3499);
            _4919 = (_4549 * _3702);
            _4920 = (_4550 * _3703);
            _4921 = (_4551 * _3704);
            _4922 = _4515;
            _4923 = _4516;
            _4924 = _4517;
            _4925 = _3497;
            _4926 = _3498;
            _4927 = _3499;
            __defer_4548_4915 = true;
          } else {
            if ((uint)((int)(_3556) + (int)(-105)) < (uint)2) {
              _4870 = _3497;
              _4871 = _3498;
              _4872 = _3499;
              _4873 = _4515;
              _4874 = _4516;
              _4875 = _4517;
              _4876 = _4549;
              _4877 = _4550;
              _4878 = _4551;
              __defer_4608_4869 = true;
            } else {
              if (!(_3687 >= 999.9f)) {
                _4854 = ((max(0.002f, _3687) * 0.4f) / ((_3555 * 100.0f) + 0.1f));
              } else {
                _4854 = 1000.0f;
              }
              _4855 = _4854 * _4854;
              _4865 = (((_3555 * 0.25f) * (0.022082746f / (_4553 * _4553))) * max(0.0f, (0.3f - _3713))) * ((exp2(_4855 * -0.48089835f) * 3.0f) + exp2(_4855 * -1.442695f));
              _4889 = (_4865 + _4549);
              _4890 = (_4865 + _4550);
              _4891 = (_4865 + _4551);
              __defer_4548_4888 = true;
            }
          }
        } else {
          _4889 = _4549;
          _4890 = _4550;
          _4891 = _4551;
          __defer_4548_4888 = true;
        }
      }
      if (__defer_4608_4869) {
        _4903 = ((_4518 * _3702) * _4870);
        _4904 = ((_4519 * _3703) * _4871);
        _4905 = ((_4520 * _3704) * _4872);
        _4906 = (_4876 * _3702);
        _4907 = (_4877 * _3703);
        _4908 = (_4878 * _3704);
        _4909 = _4873;
        _4910 = _4874;
        _4911 = _4875;
        _4912 = _4870;
        _4913 = _4871;
        _4914 = _4872;
        __defer_4548_4902 = true;
      }
    }
    if (__defer_4548_4888) {
      _4892 = _4889 * _3702;
      _4893 = _4890 * _3703;
      _4894 = _4891 * _3704;
      _4896 = (_4518 * _3702) * _3497;
      _4898 = (_4519 * _3703) * _3498;
      _4900 = (_4520 * _3704) * _3499;
      bool __branch_chain_4888;
      if (_3556 == 97) {
        _4916 = _4896;
        _4917 = _4898;
        _4918 = _4900;
        _4919 = _4892;
        _4920 = _4893;
        _4921 = _4894;
        _4922 = _4515;
        _4923 = _4516;
        _4924 = _4517;
        _4925 = _3497;
        _4926 = _3498;
        _4927 = _3499;
        __branch_chain_4888 = true;
      } else {
        _4903 = _4896;
        _4904 = _4898;
        _4905 = _4900;
        _4906 = _4892;
        _4907 = _4893;
        _4908 = _4894;
        _4909 = _4515;
        _4910 = _4516;
        _4911 = _4517;
        _4912 = _3497;
        _4913 = _3498;
        _4914 = _3499;
        if (_3664) {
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
          _4927 = _4914;
          __branch_chain_4888 = true;
        } else {
          _5057 = _4906;
          _5058 = _4907;
          _5059 = _4908;
          _5060 = _4909;
          _5061 = _4910;
          _5062 = _4911;
          _5063 = _4903;
          _5064 = _4904;
          _5065 = _4905;
          __branch_chain_4888 = false;
        }
      }
      if (__branch_chain_4888) {
        __defer_4548_4915 = true;
      }
    }
    if (__defer_4548_4902) {
      if (_3664) {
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
        _4927 = _4914;
        __defer_4548_4915 = true;
      } else {
        _5057 = _4906;
        _5058 = _4907;
        _5059 = _4908;
        _5060 = _4909;
        _5061 = _4910;
        _5062 = _4911;
        _5063 = _4903;
        _5064 = _4904;
        _5065 = _4905;
      }
    }
    if (__defer_4548_4915) {
      if (and((_125 < 1000.0f), (_3131 == 0.0h))) {
        if (!(abs(_2624) > 0.99f)) {
          _4935 = -0.0f - _2625;
          _4937 = rsqrt(dot(float3(_4935, 0.0f, _2623), float3(_4935, 0.0f, _2623)));  // [sem: invLength]
          _4941 = (_4937 * _4935);
          _4942 = (_4937 * _2623);
        } else {
          _4941 = 1.0f;
          _4942 = 0.0f;
        }
        _4944 = -0.0f - (_2624 * _4942);
        _4947 = (_4942 * _2623) - (_4941 * _2625);
        _4948 = _4941 * _2624;
        _4950 = rsqrt(dot(float3(_4944, _4947, _4948), float3(_4944, _4947, _4948)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _4958 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4941, 0.0f, _4942), float3(_3282, _3283, _3285)), dot(float3((_4950 * _4944), (_4947 * _4950), (_4950 * _4948)), float3(_3282, _3283, _3285))), 0.0f);
        _4962 = _4958.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4963 = _4958.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4964 = _4958.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4966 = rsqrt(dot(float3(_4962, _4963, _4964), float3(_4962, _4963, _4964)));  // [sem: invLength]
        _4970 = (_4962 * _4966) + _3591;
        _4971 = (_4963 * _4966) + _3592;
        _4972 = (_4964 * _4966) + _3593;
        _4974 = rsqrt(dot(float3(_4970, _4971, _4972), float3(_4970, _4971, _4972)));  // [sem: invLength]
        _4975 = _4970 * _4974;
        _4976 = _4971 * _4974;
        _4977 = _4972 * _4974;
        _4989 = abs(((_106 * 2.0f) * _3572) + -1.0f);
        _4990 = abs(1.0f - ((_107 * 2.0f) * _3573));
        _4993 = saturate(_4989 * _4989);  // [sem: expr_sat]
        _4994 = saturate(_4990 * _4990);  // [sem: expr_sat]
        _5008 = dot(float3((-0.0f - _4975), (-0.0f - _4976), (-0.0f - _4977)), float3(_3699, _3700, _3701));
        _5010 = saturate(dot(float3(_4975, _4976, _4977), float3(_1025, _1026, _1027)));  // [sem: expr_sat]
        _5012 = saturate(1.0f - _4513);  // [sem: expr_sat]
        _5013 = _5012 * _5012;
        _5015 = (_5013 * _5013) * _5012;
        _5031 = 1.0f - ((_4514 * _4514) * 0.9999f);
        _5038 = (max((((3.1830987e-05f / (_5031 * _5031)) * (0.5f / ((((_5010 * 0.9999f) + 0.0001f) * _5008) + (_5010 * ((_5008 * 0.9999f) + 0.0001f))))) * (lerp(_5015, 1.0f, 0.08f))), 0.0f) * saturate(_5008)) + (exp2(log2(saturate(dot(float3(_1025, _1026, _1027), float3(_4975, _4976, _4977)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5043 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_4994 * _4994) * (3.0f - (_4994 * 2.0f)))) * (1.0f - ((_4993 * _4993) * (3.0f - (_4993 * 2.0f)))));
        _5057 = _4919;
        _5058 = _4920;
        _5059 = _4921;
        _5060 = _4922;
        _5061 = _4923;
        _5062 = _4924;
        _5063 = ((((_5043 * _3702) * _4925) * _5038) + _4916);
        _5064 = ((((_5043 * _3703) * _4926) * _5038) + _4917);
        _5065 = ((((_5043 * _3704) * _4927) * _5038) + _4918);
      } else {
        _5057 = _4919;
        _5058 = _4920;
        _5059 = _4921;
        _5060 = _4922;
        _5061 = _4923;
        _5062 = _4924;
        _5063 = _4916;
        _5064 = _4917;
        _5065 = _4918;
      }
    }
    _5072 = _5057 + _3132;
    _5073 = _5058 + _3133;
    _5074 = _5059 + _3134;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5072 += _rndx_foliageTransR;
    _5073 += _rndx_foliageTransG;
    _5074 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5076 = _frameNumber.x;
    _5077 = (uint)((uint)(_5076)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5077)) + (uint)((uint)(_103)))) | (int)((int)((uint)((uint)(_5077)) + (uint)((uint)(_105))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_103) >> 5), ((int)(_105) >> 5))] = float4((half)(half(_5072)), (half)(half(_5073)), (half)(half(_5074)), 1.0f);
    }
    _5092 = ((uint)(_3556 & 24) > (uint)23);
    if (_3632) {
      _5109 = saturate(exp2((_3627 * _3627) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5099 = _cavityParams.z;
      _5109 = select((_5099 > 0.0f), select(_190, 0.0f, _1019), 1.0f);  // [sem: expr_sat]
    }
    _5111 = _cavityParams.x;
    _5131 = _lightingParams.x;
    _5133 = _sunDirection.y;
    bool __branch_chain_5108;
    if (_5133 > 0.0f) {
      __branch_chain_5108 = true;
    } else {
      _5137 = _moonDirection.y;
      if (_5133 > _5137) {
        __branch_chain_5108 = true;
      } else {
        __branch_chain_5108 = false;
      }
    }
    if (__branch_chain_5108) {
      _5140 = _sunDirection.x;
      _5141 = _sunDirection.z;
      _5146 = _5140;
      _5147 = _5133;
      _5148 = _5141;
    } else {
      _5143 = _moonDirection.x;
      _5144 = _moonDirection.z;
      _5146 = _5143;
      _5147 = _5137;
      _5148 = _5144;
    }
    if (and((_451 > 0.0f), (_3556 == 55))) {
      _5154 = saturate(dot(float3(_3539, _3540, _3541), float3(_1025, _1026, _1027)));  // [sem: expr_sat]
      _5157 = 1.0f - saturate(dot(float3(_2623, _2624, _2625), float3(_1025, _1026, _1027)));
      _5158 = _5157 * _5157;
      _5162 = (1.0f - ((_5158 * _5158) * _5157)) * 0.96f;
      _5169 = sqrt(((_5154 * _5154) * 0.354308f) + 0.645692f) * ((_452 * 0.9071999f) + 0.898f);
      _5170 = _5169 * 2.2256844f;
      _5171 = _5169 * 1.9968051f;
      _5172 = _5169 * 1.805706f;
      _5173 = _5169 * 1.6498927f;
      _5190 = 8.570963f / _5169;
      _5191 = _5190 * 0.4493f;
      _5192 = _5190 * 0.5008f;
      _5193 = _5190 * 0.5538f;
      _5194 = _5190 * 0.6061f;
      _5195 = _5191 * abs(_5170 - floor(_5170 + 0.5f));
      _5196 = _5192 * abs(_5171 - floor(_5171 + 0.5f));
      _5197 = _5193 * abs(_5172 - floor(_5172 + 0.5f));
      _5198 = _5194 * abs(_5173 - floor(_5173 + 0.5f));
      _5199 = _5191 - _5195;
      _5200 = _5192 - _5196;
      _5201 = _5193 - _5197;
      _5202 = _5194 - _5198;
      _5227 = exp2((_5199 * _5199) * -1.442695f) + exp2((_5195 * _5195) * -1.442695f);
      _5228 = exp2((_5200 * _5200) * -1.442695f) + exp2((_5196 * _5196) * -1.442695f);
      _5229 = exp2((_5201 * _5201) * -1.442695f) + exp2((_5197 * _5197) * -1.442695f);
      _5230 = exp2((_5202 * _5202) * -1.442695f) + exp2((_5198 * _5198) * -1.442695f);
      _5243 = _5162 * _451;
      _5244 = saturate((dot(float4(_5227, _5228, _5229, _5230), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5243;
      _5245 = saturate((dot(float4(_5227, _5228, _5229, _5230), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5243;
      _5246 = saturate((dot(float4(_5227, _5228, _5229, _5230), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5243;
      _5247 = _5146 - _425;
      _5248 = _5147 - _426;
      _5249 = _5148 - _427;
      _5251 = rsqrt(dot(float3(_5247, _5248, _5249), float3(_5247, _5248, _5249)));  // [sem: invLength]
      _5256 = saturate(dot(float3(_3539, _3540, _3541), float3((_5251 * _5247), (_5251 * _5248), (_5251 * _5249))));  // [sem: expr_sat]
      _5258 = saturate(dot(float3(_3539, _3540, _3541), float3(_5146, _5147, _5148)));  // [sem: expr_sat]
      _5261 = 1.0f - ((_5256 * _5256) * 0.9919f);
      _5264 = (_5154 * 2.0f) * _5258;
      _5275 = 1.0f - saturate(dot(float3(_2623, _2624, _2625), float3(_5146, _5147, _5148)));
      _5276 = _5275 * _5275;
      _5282 = ((_5131 * 0.96f) * (((0.0012891551f / max(((((_5258 + _5154) - _5264) * 0.09f) + _5264), 1e-05f)) * _5258) / (_5261 * _5261))) * (1.0f - ((_5276 * _5276) * _5275));
      _5293 = saturate(0.9875406f - ((1.0f - _5154) * 0.00161676f)) * _5162;
      _5313 = ((1.0f - _5244) * _5072);
      _5314 = ((1.0f - _5245) * _5073);
      _5315 = ((1.0f - _5246) * _5074);
      _5316 = (((((_3488 * _3497) * _5282) + (_5293 * (max(_2849, 0.0f) / max(((_2840 * _1867) + _2841), 0.001f)))) * _5244) + _2849);
      _5317 = (((((_3489 * _3498) * _5282) + (_5293 * (max(_2851, 0.0f) / max(((_2840 * _1868) + _2841), 0.001f)))) * _5245) + _2851);
      _5318 = (((((_3490 * _3499) * _5282) + (_5293 * (max(_2853, 0.0f) / max(((_2840 * _1869) + _2841), 0.001f)))) * _5246) + _2853);
    } else {
      _5313 = _5072;
      _5314 = _5073;
      _5315 = _5074;
      _5316 = _2849;
      _5317 = _2851;
      _5318 = _2853;
    }
    _5320 = _underwaterLightExtinction;
    if (!(_5320 == 0.0f)) {
      _5324 = _atmosphereSeaBaseline;
      _5326 = _viewPos.y;
      _5327 = _underwaterExtinctionStartDepth;
      _5330 = _underwaterExtinctionEndDepth;
      _5335 = saturate(((_5324 - _5327) - _5326) / (_5330 - _5327));  // [sem: expr_sat]
    } else {
      _5335 = 0.0f;  // [sem: expr_sat]
    }
    _5337 = _underwatertExtinctionScale.x;
    _5342 = _exposure0.x;
    _5344 = _inverseExposureBoostMax;
    _5348 = exp2(((-0.0f - ((_5320 * _5335) * _5337)) / min(_5344, max(1.0f, _5342))) * 1.442695f);
    _5361 = select(_3629, 1.0f, (select((_5111 == 0.0f), 1.0f, _5109) * select(and(_189, _5092), (1.0f - _1019), 1.0f)));
    _5365 = min(60000.0f, ((_5316 - min(0.0f, (-0.0f - (_5063 * _5348)))) * _5361));
    _5366 = min(60000.0f, ((_5317 - min(0.0f, (-0.0f - (_5064 * _5348)))) * _5361));
    _5367 = min(60000.0f, ((_5318 - min(0.0f, (-0.0f - (_5065 * _5348)))) * _5361));
    _5369 = _renderParams.x;
    _5370 = 1.0f - _5369;
    _5377 = half((_5369 * _3500) + _5370);
    _5378 = half((_5369 * _3501) + _5370);
    _5379 = half((_5369 * _3502) + _5370);
    _5380 = _3556 & -5;
    if (!or(((uint)((int)(_3556) + (int)(-53)) < (uint)2), (_5380 == 33))) {
      if (_5380 == 51) {
        _5396 = _3131;
        _5397 = saturate(((float(_5377) + float(_5378)) + float(_5379)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5396 = _3131;
        _5397 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5396 = 0.0h;
      _5397 = 1.0f;  // [sem: expr_sat]
    }
    _5398 = float(_5396);
    _5399 = float(_5377);
    _5400 = float(_5378);
    _5401 = float(_5379);
    _5407 = (0.7f / min(max(max(max(_5399, _5400), _5401), 0.01f), 0.7f)) * _5397;
    _5414 = ((_5407 * _5399) + -0.04f) * _5398;
    _5415 = ((_5407 * _5400) + -0.04f) * _5398;
    _5416 = ((_5407 * _5401) + -0.04f) * _5398;
    _5417 = _5414 + 0.04f;
    _5418 = _5415 + 0.04f;
    _5419 = _5416 + 0.04f;
    if (or(_3658, or(_3723, or(_3722, or((_3556 == 33), (_3556 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5431 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1033), (1.0f - max(0.02f, float(_281)))), 0.0f);
      _5435 = _5431.x;
      _5436 = _5431.y;
    } else {
      _5435 = _2840;
      _5436 = _2841;
    }
    _5440 = (_5435 * _5417) + _5436;
    _5441 = (_5435 * _5418) + _5436;
    _5442 = (_5435 * _5419) + _5436;
    _5444 = (1.0f - _5435) - _5436;
    _5451 = ((0.96f - _5414) * 0.04761905f) + _5417;
    _5452 = ((0.96f - _5415) * 0.04761905f) + _5418;
    _5453 = ((0.96f - _5416) * 0.04761905f) + _5419;
    _5470 = saturate(1.0f - _3126);  // [sem: expr_sat]
    _5471 = (((_5440 * _5451) / (1.0f - (_5444 * _5451))) * _5444) * _5470;
    _5472 = (((_5441 * _5452) / (1.0f - (_5444 * _5452))) * _5444) * _5470;
    _5473 = (((_5442 * _5453) / (1.0f - (_5444 * _5453))) * _5444) * _5470;
    _5484 = float(1.0h - _5396);
    _5494 = half(((_5484 * _5399) * saturate((1.0f - _5440) - _5471)) + _5471);
    _5495 = half(((_5484 * _5400) * saturate((1.0f - _5441) - _5472)) + _5472);
    _5496 = half(((_5484 * _5401) * saturate((1.0f - _5442) - _5473)) + _5473);
    if (_3556 == 65) {
      _5505 = _exposure2.x;
      _5506 = max(1e-06f, _5505);
      _5514 = (exp2(log2(saturate(dot(float3(_3539, _3540, _3541), float3(_1025, _1026, _1027)))) * 16.0f) * 50.265484f) / (((_5506 * _5506) * 1e+06f) + 1.0f);
      _5531 = (((((float(_5494) * _5313) * _5514) - _5313) * _983) + _5313);
      _5532 = (((((float(_5495) * _5314) * _5514) - _5314) * _983) + _5314);
      _5533 = (((((float(_5496) * _5315) * _5514) - _5315) * _983) + _5315);
    } else {
      _5531 = _5313;
      _5532 = _5314;
      _5533 = _5315;
    }
    _5538 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x) * 0.31830987f;
    _5546 = _renderParams2.x;
    if (and(_3629, (_5546 == 0.0f))) {
      _5560 = true;
      _5561 = (half)(exp2((half)((half)(log2(_5494)) * 0.5h)));
      _5562 = (half)(exp2((half)((half)(log2(_5495)) * 0.5h)));
      _5563 = (half)(exp2((half)((half)(log2(_5496)) * 0.5h)));
    } else {
      _5560 = false;
      _5561 = _5494;
      _5562 = _5495;
      _5563 = _5496;
    }
    _5564 = float(_5561);
    _5565 = float(_5562);
    _5566 = float(_5563);
    _5570 = (min(65535.0f, _5060) + _3135) + (_5564 * ((_5538 * _3488) + _5531));
    _5571 = (min(65535.0f, _5061) + _3136) + (_5565 * ((_5538 * _3489) + _5532));
    _5572 = (min(65535.0f, _5062) + _3137) + (_5566 * ((_5538 * _3490) + _5533));
    _5601 = exp2((saturate(_453) * 20.0f) + -8.0f) + -0.00390625f;
    _5602 = _5601 * select((_450 < 0.04045f), (_450 * 0.07739938f), exp2(log2((_450 + 0.055f) * 0.94786733f) * 2.4f));
    _5603 = _5601 * select((_451 < 0.04045f), (_451 * 0.07739938f), exp2(log2((_451 + 0.055f) * 0.94786733f) * 2.4f));
    _5604 = _5601 * select((_452 < 0.04045f), (_452 * 0.07739938f), exp2(log2((_452 + 0.055f) * 0.94786733f) * 2.4f));
    _5617 = ((_5602 * 0.61312f) + (_5603 * 0.33951f)) + (_5604 * 0.04737f);
    _5618 = ((_5602 * 0.0702f) + (_5603 * 0.91636f)) + (_5604 * 0.01345f);
    _5619 = ((_5602 * 0.02062f) + (_5603 * 0.10958f)) + (_5604 * 0.8698f);
    if (_376) {
      _5625 = (_5617 + _5570);
      _5626 = (_5618 + _5571);
      _5627 = (_5619 + _5572);
    } else {
      _5625 = _5570;
      _5626 = _5571;
      _5627 = _5572;
    }
    _5637 = (_5625 * select(_5560, _5564, 1.0f)) + (_5398 * _5365);
    _5638 = (_5626 * select(_5560, _5565, 1.0f)) + (_5398 * _5366);
    _5639 = (_5627 * select(_5560, _5566, 1.0f)) + (_5398 * _5367);
    if (!_146) {
      _5641 = QuadReadLaneAt(_5637, 0);
      _5642 = QuadReadLaneAt(_5638, 0);
      _5643 = QuadReadLaneAt(_5639, 0);
      _5644 = QuadReadLaneAt(_5637, 1);
      _5645 = QuadReadLaneAt(_5638, 1);
      _5646 = QuadReadLaneAt(_5639, 1);
      _5650 = QuadReadLaneAt(_5637, 2);
      _5651 = QuadReadLaneAt(_5638, 2);
      _5652 = QuadReadLaneAt(_5639, 2);
      _5656 = QuadReadLaneAt(_5637, 3);
      _5657 = QuadReadLaneAt(_5638, 3);
      _5658 = QuadReadLaneAt(_5639, 3);
      _5666 = ((((_5644 + _5641) + _5650) + _5656) * 0.25f);
      _5667 = ((((_5645 + _5642) + _5651) + _5657) * 0.25f);
      _5668 = ((((_5646 + _5643) + _5652) + _5658) * 0.25f);
    } else {
      _5666 = _5637;
      _5667 = _5638;
      _5668 = _5639;
    }
    _5671 = ((((int)(_103) | (int)(_105)) & 1) == 0);
    [branch]
    if (_5671) {
      _5673 = dot(float3(_5666, _5667, _5668), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_103) >> 1), ((int)(_105) >> 1))] = float4(min(60000.0f, _5666), min(60000.0f, _5667), min(60000.0f, _5668), min(60000.0f, select((_1624 != 0), (-0.0f - _5673), _5673)));
    }
    if (!_146) {
      _5686 = QuadReadLaneAt(_5365, 0);
      _5687 = QuadReadLaneAt(_5366, 0);
      _5688 = QuadReadLaneAt(_5367, 0);
      _5689 = QuadReadLaneAt(_5365, 1);
      _5690 = QuadReadLaneAt(_5366, 1);
      _5691 = QuadReadLaneAt(_5367, 1);
      _5695 = QuadReadLaneAt(_5365, 2);
      _5696 = QuadReadLaneAt(_5366, 2);
      _5697 = QuadReadLaneAt(_5367, 2);
      _5701 = QuadReadLaneAt(_5365, 3);
      _5702 = QuadReadLaneAt(_5366, 3);
      _5703 = QuadReadLaneAt(_5367, 3);
      _5711 = ((((_5689 + _5686) + _5695) + _5701) * 0.25f);
      _5712 = ((((_5690 + _5687) + _5696) + _5702) * 0.25f);
      _5713 = ((((_5691 + _5688) + _5697) + _5703) * 0.25f);
    } else {
      _5711 = _5365;
      _5712 = _5366;
      _5713 = _5367;
    }
    _5728 = _isPhotosensitiveMode_isAllolwBlood;
    _5733 = _exposure0.y;
    _5736 = (min(_5733, 20.0f) * 0.04f) * select(((_5728 & 2) != 0), 0.02f, 1.0f);
    _5737 = _5736 * 0.25f;
    _5744 = max(min(60000.0f, (_5737 * (pow(_5711, 1.25f)))), 1e-05f);
    _5745 = max(min(60000.0f, (_5737 * (pow(_5712, 1.25f)))), 1e-05f);
    _5746 = max(min(60000.0f, (_5737 * (pow(_5713, 1.25f)))), 1e-05f);
    _5752 = (max(max(_5744, _5745), _5746) + min(min(_5744, _5745), _5746)) * 0.5f;
    _5756 = min(_5752, 100.0f);
    _5760 = (float)((int)(_103));
    _5761 = (float)((int)(_105));
    _5765 = _bufferSizeAndInvSize.z;
    _5766 = _bufferSizeAndInvSize.w;
    _5768 = _glareSourceSpecularSize.x;
    _5769 = _glareSourceSpecularSize.y;
    _5770 = (float)((uint)((uint)(_5768)));
    _5771 = (float)((uint)((uint)(_5769)));
    _5772 = _5770 * _5765;
    _5774 = _5771 * _5766;
    _5778 = (int)(floor(_5772 * (_5760 + 1.0f)));
    _5779 = (int)(floor(_5774 * (_5761 + 1.0f)));
    if (_5671) {
      [branch]
      if (and((_5779 != ((int)(floor(_5774 * (_5761 + -1.0f))))), (_5778 != ((int)(floor(_5772 * (_5760 + -1.0f))))))) {
        _5799 = ((((float)((int)(_5778))) + 0.5f) / _5770) + _1111;
        _5800 = ((((float)((int)(_5779))) + 0.5f) / _5771) - _1112;
        _5802 = _glareSourceSpecularHistoryWeight;
        _5812 = select(or(or((_5799 < 0.0f), (_5799 > 1.0f)), or((_5800 < 0.0f), (_5800 > 1.0f))), 1.0f, saturate(max(_5802, max(_1823, saturate(1.0f - (saturate(_1658) * 2.0f))))));
        _5814 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_5778, _5779, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _5824 = max(min(60000.0f, (_5814.x * _5736)), 1e-05f);
        _5825 = max(min(60000.0f, (_5814.y * _5736)), 1e-05f);
        _5826 = max(min(60000.0f, (_5814.z * _5736)), 1e-05f);
        _5832 = (max(max(_5824, _5825), _5826) + min(min(_5824, _5825), _5826)) * 0.5f;
        _5836 = min(_5832, 100.0f);
        _5843 = min(60000.0f, ((_5836 * (_5824 / _5832)) + (_5756 * (_5744 / _5752))));
        _5844 = min(60000.0f, ((_5836 * (_5825 / _5832)) + (_5756 * (_5745 / _5752))));
        _5845 = min(60000.0f, ((_5836 * (_5826 / _5832)) + (_5756 * (_5746 / _5752))));
        [branch]
        if (_5812 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _5850 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5799, _5800), 0.0f);
          _5857 = min(0.0f, (-0.0f - _5850.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5858 = min(0.0f, (-0.0f - _5850.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5859 = min(0.0f, (-0.0f - _5850.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _5870 = (((_5857 + _5843) * _5812) - _5857);
          _5871 = (((_5858 + _5844) * _5812) - _5858);
          _5872 = (((_5859 + _5845) * _5812) - _5859);
        } else {
          _5870 = _5843;
          _5871 = _5844;
          _5872 = _5845;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_5778, _5779)] = float3(_5870, _5871, _5872);
      }
    }
    if (_5092) {
      _5884 = and((_5396 == 0.0h), and(and((_5561 < 0.010002136h), (_5562 < 0.010002136h)), (_5563 < 0.010002136h)));
    } else {
      _5884 = false;
    }
    _5885 = (_3556 == 96);
    if (or(or(_5092, or(_5885, _3629)), and((_125 <= 10.0f), _3658))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_103, _105)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5365)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5366)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5367)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2593)))))));
      _5910 = _enableSpecularBlur;
      if (or(_5885, or(_3629, (_5910 != 0)))) {
        _5923 = (_5625 + _5365);
        _5924 = (_5626 + _5366);
        _5925 = (_5627 + _5367);
      } else {
        _5923 = _5625;
        _5924 = _5626;
        _5925 = _5627;
      }
    } else {
      _5923 = (_5625 + _5365);
      _5924 = (_5626 + _5366);
      _5925 = (_5627 + _5367);
    }
    if (and(_376, ((uint)((int)(_3556) + (int)(-51)) > (uint)16))) {
      _5930 = dot(float3(_5617, _5618, _5619), float3(0.212671f, 0.71516f, 0.072169f));
      _5934 = max((max(_5930, 1.0f) / max(_5930, 0.1f)), 0.0f);
      _5945 = ((_5923 - _5617) + (_5934 * _5617));
      _5946 = ((_5924 - _5618) + (_5934 * _5618));
      _5947 = ((_5925 - _5619) + (_5934 * _5619));
    } else {
      _5945 = _5923;
      _5946 = _5924;
      _5947 = _5925;
    }
    _5948 = min(60000.0f, _5945);
    _5949 = min(60000.0f, _5946);
    _5950 = min(60000.0f, _5947);
    if (!_130) {
      [branch]
      if (_5884) {
        _5955 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].x;
        _5956 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].y;
        _5957 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].z;
        _5962 = (_5955 + _5948);
        _5963 = (_5956 + _5949);
        _5964 = (_5957 + _5950);
      } else {
        _5962 = _5948;
        _5963 = _5949;
        _5964 = _5950;
      }
      _5966 = _renderParams.y;
      if (!(_5966 == 0.0f)) {
        _5970 = _exposure3.w;
        _5973 = dot(float3(_5962, _5963, _5964), float3(0.212671f, 0.71516f, 0.072169f));
        _5974 = min((max(0.01f, _5970) * 4096.0f), _5973);
        _5978 = max(1e-09f, _5973);
        _5983 = ((_5974 * _5962) / _5978);
        _5984 = ((_5974 * _5963) / _5978);
        _5985 = ((_5974 * _5964) / _5978);
      } else {
        _5983 = _5962;
        _5984 = _5963;
        _5985 = _5964;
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
        float _rndx_ao = lerp(1.0f, float(_959.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5983 *= _rndx_ao;
        _5984 *= _rndx_ao;
        _5985 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_103, _105)] = float4(_5983, _5984, _5985, 1.0f);
    }
  }
}
