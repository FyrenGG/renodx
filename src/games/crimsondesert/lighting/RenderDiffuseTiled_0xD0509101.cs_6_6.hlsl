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

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u10, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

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
  int _71;
  int _72;
  int4 _80;
  int _90;
  int _94;
  uint _100;
  uint _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _110;
  float _111;
  float _113;
  uint2 _116;
  int _118;
  float _121;
  float _122;
  bool _127;
  float _128;
  float _129;
  bool _130;
  float _131;
  bool _132;
  float _133;
  bool _134;
  float _135;
  bool _136;
  half _277;
  half _278;
  half _279;
  half _280;
  half _281;
  half _319;
  half _320;
  half _321;
  half _322;
  float _347;
  float _348;
  float _349;
  bool _365;
  float _445;
  float _446;
  float _447;
  float _448;
  float _482;
  float _483;
  float _484;
  float _485;
  int _491;
  half _492;
  float _493;
  float _494;
  float _495;
  float _496;
  float _524;
  half _525;
  float _534;
  float _553;
  float _554;
  float _561;
  half _562;
  float _563;
  float _564;
  float _565;
  float _567;
  half _568;
  float _569;
  float _570;
  float _571;
  half _580;
  float _602;
  float _921;
  float _935;
  half _936;
  float _937;
  float _938;
  float _939;
  int _940;
  float _941;
  float _942;
  float _943;
  bool _965;
  bool _968;
  bool _969;
  float _987;
  float _998;
  float _999;
  half _1009;
  half _1010;
  half _1011;
  half _1012;
  half _1013;
  float _1014;
  float _1015;
  float _1027;
  bool _1050;
  float _1059;
  float _1100;
  float _1101;
  float _1192;
  float _1270;
  float _1451;
  float _1452;
  float _1453;
  float _1454;
  int _1455;
  float _1618;
  int _1619;
  float _1676;
  float _1715;
  float _1802;
  float _1803;
  float _1804;
  float _1805;
  float _1807;
  float _1808;
  float _1809;
  float _1810;
  float _1814;
  float _1815;
  float _1816;
  float _1817;
  float _1818;
  float _1843;
  half _1869;
  bool _1882;
  half _1925;
  int _1926;
  float _1927;
  float _1928;
  float _1929;
  float _1947;
  float _2051;
  float _2070;
  float _2074;
  float _2098;
  float _2204;
  bool _2205;
  float _2206;
  float _2223;
  float _2232;
  float _2249;
  float _2364;
  int _2365;
  int _2366;
  float _2367;
  float _2368;
  float _2369;
  float _2370;
  float _2515;
  float _2516;
  float _2517;
  float _2518;
  float _2589;
  float _2602;
  float _2603;
  float _2604;
  float _2658;
  float _2659;
  float _2723;
  float _2724;
  float _2725;
  float _2794;
  float _2795;
  float _2796;
  float _2811;
  float _2812;
  float _2813;
  float _2814;
  float _2815;
  bool _2877;
  bool _2878;
  float _2916;
  float _2917;
  float _2918;
  float _2919;
  float _2985;
  float _2988;
  float _2989;
  float _2990;
  float _2991;
  float _3026;
  float _3027;
  float _3028;
  float _3043;
  float _3044;
  float _3045;
  float _3046;
  float _3075;
  float _3076;
  float _3077;
  float _3078;
  float _3079;
  half _3086;
  half _3087;
  half _3088;
  half _3089;
  half _3090;
  float _3091;
  float _3097;
  half _3098;
  half _3099;
  half _3100;
  half _3101;
  half _3102;
  float _3103;
  float _3104;
  float _3105;
  float _3106;
  float _3107;
  float _3108;
  half _3145;
  half _3146;
  half _3147;
  float _3162;
  float _3163;
  float _3164;
  float _3188;
  float _3222;
  float _3246;
  float _3311;
  float _3409;
  float _3410;
  float _3411;
  bool _3479;
  bool _3500;
  bool _3502;
  bool _3503;
  float _3526;
  int _3527;
  float _3528;
  float _3529;
  float _3530;
  float _3531;
  float _3577;
  float _3614;
  float _3621;
  float _3622;
  float _3623;
  bool _3647;
  bool _3650;
  bool _3651;
  float _3668;
  float _3669;
  float _3670;
  float _3710;
  float _3852;
  float _4018;
  float _4019;
  float _4020;
  float _4021;
  float _4022;
  float _4023;
  float _4024;
  float _4025;
  float _4026;
  float _4198;
  float _4199;
  float _4200;
  float _4201;
  float _4202;
  float _4203;
  float _4204;
  float _4205;
  float _4206;
  float _4296;
  float _4297;
  float _4298;
  float _4337;
  float _4338;
  float _4339;
  float _4342;
  float _4343;
  float _4344;
  float _4370;
  float _4371;
  float _4372;
  float _4373;
  float _4374;
  float _4375;
  float _4441;
  float _4442;
  float _4443;
  float _4444;
  float _4445;
  float _4446;
  float _4447;
  float _4448;
  float _4480;
  float _4481;
  float _4482;
  float _4483;
  float _4484;
  float _4485;
  float _4486;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4502;
  float _4503;
  float _4504;
  float _4516;
  float _4517;
  float _4518;
  float _4821;
  float _4837;
  float _4838;
  float _4839;
  float _4840;
  float _4841;
  float _4842;
  float _4843;
  float _4844;
  float _4845;
  float _4856;
  float _4857;
  float _4858;
  float _4870;
  float _4871;
  float _4872;
  float _4873;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4878;
  float _4879;
  float _4880;
  float _4881;
  float _4883;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4889;
  float _4890;
  float _4891;
  float _4892;
  float _4893;
  float _4894;
  float _4908;
  float _4909;
  float _5024;
  float _5025;
  float _5026;
  float _5027;
  float _5028;
  float _5029;
  float _5030;
  float _5031;
  float _5032;
  float _5076;
  float _5099;
  float _5157;
  float _5192;
  float _5193;
  float _5288;
  float _5289;
  float _5290;
  bool _5317;
  half _5318;
  half _5319;
  half _5320;
  float _5382;
  float _5383;
  float _5384;
  float _5423;
  float _5424;
  float _5425;
  bool _5451;
  float _5481;
  float _5482;
  float _5483;
  float _5503;
  float _5504;
  float _5505;
  float _5520;
  float _5521;
  float _5522;
  float _5541;
  float _5542;
  float _5543;
  uint4 _145;
  float4 _151;
  half _160;
  half _164;
  half _169;
  half _173;
  half _178;
  half _182;
  uint _185;
  bool _186;
  bool _187;
  float _197;
  float _198;
  float _199;
  float _201;
  half _205;
  half _206;
  half _207;
  int _208;
  half _222;
  half _223;
  float _228;
  float _229;
  float _233;
  float _235;
  float _242;
  float _243;
  float _244;
  float _246;
  float _249;
  float _250;
  float _251;
  float _252;
  float _259;
  float _260;
  float _261;
  half _283;
  half _287;
  half _288;
  half _289;
  half _305;
  half _306;
  half _307;
  half4 _324;
  float _328;
  float _329;
  float _330;
  bool _333;
  half4 _336;
  float4 _351;
  bool _373;
  float _374;
  float _375;
  float _376;
  float _378;
  float _380;
  float _416;
  float _417;
  float _418;
  float _419;
  float _421;
  float _422;
  float _423;
  float _424;
  bool _427;
  bool _428;
  bool _430;
  bool _434;
  float4 _439;
  uint _467;
  int _469;
  float4 _476;
  bool _498;
  bool _499;
  bool _500;
  float _506;
  float _509;
  float _537;
  float _538;
  float _540;
  float _541;
  float _542;
  float _556;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _603;
  float _607;
  float _608;
  float _609;
  float _610;
  float _614;
  float _622;
  float _626;
  float _629;
  float _630;
  float _631;
  float _632;
  float _636;
  float _637;
  float _648;
  float _653;
  float _654;
  float _658;
  float _659;
  float _663;
  float _675;
  float _679;
  float _701;
  float _711;
  float _712;
  float _713;
  float _722;
  float2 _731;
  float2 _734;
  float2 _737;
  float _742;
  float _743;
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
  float _769;
  float _770;
  float _771;
  float _772;
  float _773;
  float _774;
  float _782;
  float _783;
  float _784;
  float _785;
  float _787;
  float _788;
  float _789;
  float _790;
  float _791;
  float _792;
  float _793;
  float _794;
  float _804;
  float _827;
  float _831;
  float _835;
  float _853;
  float _860;
  float _861;
  float _862;
  float _871;
  float _878;
  float _885;
  float _913;
  float _914;
  float _915;
  float _916;
  float _950;
  float _951;
  float _952;
  half2 _954;
  bool _962;
  bool _974;
  bool _975;
  float _978;
  bool _980;
  bool _982;
  uint _989;
  half _1000;
  bool _1004;
  int _1016;
  bool _1017;
  bool _1018;
  bool _1019;
  float _1020;
  float _1021;
  float _1022;
  float _1023;
  float _1028;
  int _1029;
  bool _1030;
  float _1087;
  float2 _1094;
  float _1105;
  float _1108;
  float _1109;
  float _1117;
  float _1123;
  float _1124;
  int _1127;
  int _1128;
  float _1129;
  float _1130;
  float _1135;
  float _1136;
  int4 _1139;
  int _1162;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  float _1207;
  float _1224;
  float _1225;
  float _1228;
  bool _1243;
  float _1245;
  float _1247;
  bool _1251;
  float _1278;
  float _1283;
  float _1284;
  float _1285;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1290;
  float _1292;
  float _1305;
  float _1306;
  float _1307;
  float _1308;
  int _1310;
  int _1311;
  int _1312;
  int _1313;
  bool _1335;
  int _1337;
  bool _1339;
  int _1341;
  bool _1343;
  int _1345;
  bool _1347;
  bool _1360;
  bool _1362;
  bool _1371;
  bool _1393;
  int4 _1457;
  float _1476;
  float _1477;
  float _1478;
  float _1480;
  float _1485;
  float _1500;
  float _1501;
  float _1502;
  float _1504;
  float _1509;
  float _1524;
  float _1525;
  float _1526;
  float _1528;
  float _1533;
  float _1548;
  float _1549;
  float _1550;
  float _1552;
  float _1557;
  float _1560;
  float _1577;
  float _1578;
  float _1579;
  float _1580;
  float _1585;
  float _1587;
  float _1589;
  float _1591;
  float _1593;
  float _1594;
  float _1595;
  float _1596;
  int _1599;
  int _1600;
  int _1608;
  int _1610;
  float _1629;
  uint _1630;
  half4 _1632;
  uint _1637;
  half4 _1638;
  half4 _1643;
  half4 _1648;
  float _1653;
  float _1662;
  float _1667;
  float _1680;
  bool _1681;
  float _1682;
  float4 _1685;
  float _1690;
  float _1692;
  float _1694;
  float _1695;
  float _1696;
  float _1697;
  float _1757;
  float _1774;
  float _1775;
  float _1776;
  float _1781;
  float _1797;
  float _1825;
  float _1826;
  float _1827;
  float _1834;
  float _1835;
  float _1836;
  float _1844;
  float _1850;
  float _1860;
  float _1861;
  float _1862;
  float _1864;
  float _1870;
  bool _1874;
  bool _1884;
  half _1887;
  uint _1910;
  int _1912;
  float4 _1919;
  float _1930;
  float _1931;
  float _1935;
  float _1938;
  float _1951;
  float _1969;
  float _1973;
  float _1977;
  float _1979;
  float _1987;
  float _1988;
  float _1989;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
  int _2002;
  bool _2005;
  float _2007;
  float _2008;
  float _2009;
  float _2010;
  float _2011;
  float _2016;
  float _2042;
  float _2053;
  float _2059;
  float _2080;
  float _2084;
  float _2099;
  float _2100;
  float _2113;
  float _2114;
  float _2115;
  float _2116;
  float _2133;
  float _2134;
  float _2135;
  float _2136;
  float _2156;
  float _2172;
  float _2174;
  float _2190;
  float _2207;
  float _2208;
  bool _2210;
  float _2228;
  float _2250;
  bool _2252;
  float _2263;
  float _2264;
  int _2267;
  int _2268;
  float _2269;
  float _2270;
  float _2271;
  float _2272;
  float _2273;
  float _2274;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  int4 _2300;
  int _2307;
  float _2336;
  float _2337;
  float _2338;
  float _2339;
  uint _2371;
  half4 _2373;
  uint _2386;
  half4 _2387;
  half4 _2404;
  half4 _2421;
  float _2450;
  float _2452;
  float _2454;
  float _2456;
  float _2457;
  float _2466;
  float _2473;
  float _2474;
  float _2476;
  float _2483;
  float _2526;
  float _2527;
  float _2528;
  float _2529;
  float _2542;
  float _2552;
  float _2553;
  float _2554;
  float _2564;
  float _2569;
  bool _2570;
  int _2572;
  bool _2592;
  float _2593;
  float _2594;
  float _2595;
  float _2596;
  float _2606;
  float _2607;
  float _2608;
  bool _2610;
  float _2611;
  float _2612;
  float _2613;
  float2 _2628;
  float2 _2634;
  float _2641;
  float _2642;
  float _2644;
  float _2652;
  float _2654;
  float _2661;
  float _2664;
  float _2665;
  float _2667;
  float _2675;
  float _2676;
  float _2677;
  float4 _2682;
  float _2686;
  float _2687;
  float _2688;
  float _2690;
  float _2694;
  float _2695;
  float _2696;
  float _2698;
  float2 _2711;
  float _2718;
  float _2731;
  float2 _2736;
  float2 _2741;
  float _2745;
  float _2747;
  float _2764;
  float _2768;
  float _2769;
  float _2770;
  float _2777;
  float2 _2801;
  float _2818;
  float _2825;
  float _2826;
  float _2827;
  float _2848;
  float4 _2858;
  bool _2888;
  float4 _2910;
  float _2926;
  float _2929;
  float _2942;
  float _2943;
  float _2944;
  float _2949;
  float _2954;
  float _2965;
  float _2983;
  float _2995;
  bool _2996;
  float _2999;
  float _3047;
  float _3048;
  float _3049;
  float _3054;
  float _3057;
  float _3064;
  float _3065;
  half4 _3110;
  uint _3117;
  float _3133;
  float _3134;
  float _3135;
  float _3137;
  bool _3150;
  float _3253;
  float _3254;
  float _3255;
  float _3256;
  float _3262;
  float _3267;
  float _3273;
  float _3281;
  float _3288;
  float2 _3316;
  float _3338;
  float _3356;
  float _3357;
  float _3358;
  float _3374;
  float _3382;
  float _3394;
  float _3397;
  float _3403;
  float _3431;
  float _3433;
  float _3440;
  float _3441;
  float _3442;
  float _3443;
  float _3459;
  float _3460;
  float _3461;
  float _3467;
  float _3468;
  float _3469;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3481;
  float _3482;
  bool _3485;
  bool _3488;
  bool _3497;
  float _3510;
  float _3511;
  float _3512;
  uint16_t _3514;
  bool _3534;
  float _3538;
  float _3539;
  float _3540;
  float _3541;
  float _3552;
  float _3557;
  float _3558;
  float _3559;
  float _3561;
  float _3562;
  float _3563;
  float _3564;
  bool _3567;
  float _3569;
  bool _3570;
  float _3583;
  float _3593;
  float _3594;
  float _3595;
  float _3596;
  int _3597;
  bool _3598;
  bool _3601;
  float _3615;
  float _3624;
  float _3625;
  bool _3627;
  float _3629;
  float _3630;
  float _3631;
  bool _3633;
  float _3656;
  float _3671;
  float _3672;
  float _3673;
  float _3674;
  float _3675;
  float _3676;
  float _3678;
  float _3679;
  float _3680;
  float _3681;
  float _3682;
  float _3683;
  float _3685;
  float _3687;
  float _3688;
  float _3690;
  bool _3691;
  bool _3692;
  bool _3693;
  float _3695;
  float _3724;
  float _3728;
  float4 _3733;
  float _3740;
  float _3741;
  float _3742;
  float _3743;
  float _3754;
  float _3755;
  float _3761;
  float _3765;
  float _3766;
  float _3767;
  float _3771;
  float _3772;
  float _3773;
  float _3780;
  float _3784;
  float _3793;
  float _3802;
  float _3805;
  float _3806;
  float _3807;
  float _3808;
  float _3809;
  float _3813;
  float _3814;
  float _3815;
  float _3816;
  float _3818;
  float _3824;
  float _3830;
  float _3831;
  float _3837;
  float _3840;
  float _3856;
  float _3865;
  float _3870;
  float _3876;
  float _3877;
  float _3881;
  float _3882;
  float _3887;
  float _3899;
  float _3903;
  float _3913;
  float _3914;
  float _3918;
  float _3920;
  float _3921;
  float _3937;
  float _3944;
  float _3954;
  float _3965;
  float _3970;
  float _3989;
  float _3991;
  float _3993;
  float _3995;
  float _4002;
  float _4003;
  float _4004;
  float _4014;
  float _4015;
  float _4016;
  bool _4028;
  bool _4029;
  bool _4030;
  float _4045;
  float _4051;
  float _4052;
  float _4053;
  float _4054;
  float _4055;
  float _4056;
  float _4057;
  float _4064;
  float _4077;
  float _4080;
  float _4081;
  float _4083;
  float _4086;
  float _4087;
  float _4088;
  float _4092;
  float _4093;
  float _4094;
  float _4095;
  float _4096;
  float _4097;
  float _4109;
  float _4113;
  float _4117;
  float _4118;
  float _4119;
  float _4120;
  float _4132;
  float _4136;
  float _4152;
  float _4157;
  float _4158;
  float _4168;
  float _4193;
  float _4209;
  float _4210;
  float _4211;
  float _4212;
  float _4215;
  float _4216;
  float _4217;
  float _4222;
  float _4223;
  float _4250;
  float _4253;
  float _4254;
  float _4256;
  float _4259;
  float _4260;
  float _4264;
  float _4265;
  float _4266;
  float _4268;
  float _4269;
  float _4281;
  float _4285;
  float _4306;
  float _4318;
  float _4322;
  float _4329;
  float _4347;
  float _4356;
  float _4378;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4387;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  float _4394;
  float _4395;
  float _4397;
  float _4399;
  float _4401;
  float _4412;
  float _4415;
  float _4470;
  float _4471;
  float _4472;
  float _4494;
  float _4508;
  float _4520;
  float _4524;
  float _4525;
  float _4527;
  float _4532;
  float _4540;
  float _4546;
  float _4548;
  float _4553;
  float _4568;
  float _4578;
  float _4581;
  float _4588;
  float _4589;
  float _4590;
  float _4596;
  float2 _4605;
  float2 _4608;
  float2 _4611;
  float _4620;
  float _4621;
  float _4622;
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
  float _4647;
  float _4648;
  float _4649;
  float _4650;
  float _4651;
  float _4652;
  float _4660;
  float _4661;
  float _4662;
  float _4663;
  float _4665;
  float _4666;
  float _4667;
  float _4668;
  float _4669;
  float _4670;
  float _4674;
  float _4675;
  float _4685;
  float _4708;
  float _4712;
  float _4716;
  float _4734;
  float _4741;
  float _4742;
  float _4743;
  float _4747;
  float _4754;
  float _4761;
  float _4769;
  float _4790;
  float _4822;
  float _4832;
  float _4859;
  float _4860;
  float _4861;
  float _4863;
  float _4865;
  float _4867;
  float _4902;
  float _4904;
  float _4911;
  float _4914;
  float _4915;
  float _4917;
  float4 _4925;
  float _4929;
  float _4930;
  float _4931;
  float _4933;
  float _4937;
  float _4938;
  float _4939;
  float _4941;
  float _4942;
  float _4943;
  float _4944;
  float _4956;
  float _4957;
  float _4960;
  float _4961;
  float _4975;
  float _4977;
  float _4979;
  float _4980;
  float _4982;
  float _4998;
  float _5005;
  float _5010;
  float _5039;
  float _5040;
  float _5041;
  uint _5044;
  bool _5059;
  float _5111;
  float _5124;
  float _5128;
  float _5129;
  float _5130;
  float _5133;
  half _5147;
  float _5148;
  float _5149;
  float _5150;
  float _5158;
  float _5164;
  float _5171;
  float _5172;
  float _5173;
  float _5174;
  float _5175;
  float _5176;
  float2 _5188;
  float _5197;
  float _5198;
  float _5199;
  float _5201;
  float _5208;
  float _5209;
  float _5210;
  float _5227;
  float _5228;
  float _5229;
  float _5230;
  float _5241;
  half _5251;
  half _5252;
  half _5253;
  float _5263;
  float _5271;
  float _5295;
  float _5321;
  float _5322;
  float _5323;
  float _5327;
  float _5328;
  float _5329;
  float _5358;
  float _5359;
  float _5360;
  float _5361;
  float _5374;
  float _5375;
  float _5376;
  float _5394;
  float _5395;
  float _5396;
  float _5398;
  float _5399;
  float _5400;
  float _5401;
  float _5402;
  float _5403;
  float _5407;
  float _5408;
  float _5409;
  float _5413;
  float _5414;
  float _5415;
  float _5430;
  float _5488;
  float _5492;
  float _5506;
  float _5507;
  float _5508;
  float _5513;
  float _5514;
  float _5515;
  float _5531;
  float _5532;
  float _5536;
  int _57[4];
  _71 = (int)(SV_GroupID.x) & 15;
  _72 = (uint)((uint)(_71)) >> 2;
  _80 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _57[0] = _80.x;
  _57[1] = _80.y;
  _57[2] = _80.z;
  _57[3] = _80.w;
  _90 = _57[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _94 = select((((int)(SV_GroupID.x) & 16) == 0), _90, ((uint)((uint)(_90)) >> 16));
  _100 = (uint)((uint)((uint)((int)((int)(_71) - (int)((int)(_72) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_94)) << 5)) & 8160));
  _102 = (uint)((uint)((uint)((int)(_72) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_94)) >> 3) & 8160));
  _103 = (float)((uint)((uint)(_100)));
  _104 = (float)((uint)((uint)(_102)));
  _105 = _103 + 0.5f;
  _106 = _104 + 0.5f;
  _110 = _105 * _bufferSizeAndInvSize.z;
  _111 = _106 * _bufferSizeAndInvSize.w;
  _113 = __3__36__0__0__g_depth.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_depth_load]
  _116 = __3__36__0__0__g_stencil.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _118 = _116.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _121 = max(1e-07f, _113.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _122 = _nearFarProj.x / _121;
  _127 = ((_113.x < 1e-07f) || (_113.x == 1.0f)) || (_118 == 10);
  _128 = (float)((bool)(_127));
  _129 = QuadReadLaneAt(_128, 0);
  _130 = !(_129 == 0.0f);
  _131 = QuadReadLaneAt(_128, 1);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_128, 2);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_128, 3);
  _136 = !(_135 == 0.0f);
  if (!(((_130 && _132) && _134) && _136)) {
    _145 = __3__36__0__0__g_baseColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _151 = __3__36__0__0__g_normal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_normal_load]
    _160 = half(((float)((uint)((uint)(((uint)((uint)(_145.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _164 = half(((float)((uint)((uint)(_145.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _169 = half(((float)((uint)((uint)(((uint)((uint)(_145.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _173 = half(((float)((uint)((uint)(_145.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _178 = half(((float)((uint)((uint)(((uint)((uint)(_145.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _182 = half(((float)((uint)((uint)(_145.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _185 = (uint)((_151.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _186 = (_185 == 1);
    _187 = (_185 == 3);
    _197 = (saturate(_151.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _198 = (saturate(_151.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _199 = (saturate(_151.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _201 = rsqrt(dot(float3(_197, _198, _199), float3(_197, _198, _199)));  // [sem: invLength]
    _205 = half(_201 * _197);
    _206 = half(_201 * _198);
    _207 = half(_199 * _201);
    _208 = _116.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_208 == 24)) {
      _222 = ((half)(_178 * 2.0h)) + -1.0h;
      _223 = ((half)(_182 * 2.0h)) + -1.0h;
      _228 = float(_222 + _223) * 0.5f;
      _229 = float(_222 - _223) * 0.5f;
      _233 = (1.0f - abs(_228)) - abs(_229);
      _235 = rsqrt(dot(float3(_228, _229, _233), float3(_228, _229, _233)));  // [sem: invLength]
      _242 = float(_205);
      _243 = float(_206);
      _244 = float(_207);
      _246 = select((_207 >= 0.0h), 1.0f, -1.0f);
      _249 = -0.0f - (1.0f / (_246 + _244));
      _250 = _243 * _249;
      _251 = _250 * _242;
      _252 = _246 * _242;
      _259 = float(half(_235 * _228));
      _260 = float(half(_235 * _229));
      _261 = float(half(_235 * _233));
      _277 = (half)(half(((float)((uint)((uint)(_145.z & 255)))) * 0.003921569f));
      _278 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_145.z)) >> 8) & 255)))) * 0.003921569f));
      _279 = (half)(half(mad(_261, _242, mad(_260, _251, (_259 * (((_252 * _242) * _249) + 1.0f))))));
      _280 = (half)(half(mad(_261, _243, mad(_260, ((_250 * _243) + _246), ((_259 * _246) * _251)))));
      _281 = (half)(half(mad(_261, _244, mad(_260, (-0.0f - _243), (-0.0f - (_252 * _259))))));
    } else {
      _277 = _182;
      _278 = _178;
      _279 = _205;
      _280 = _206;
      _281 = _207;
    }
    _283 = rsqrt((half)(dot(half3(_279, _280, _281), half3(_279, _280, _281))));  // [sem: invLength]
    _287 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    _288 = saturate((half)(_164 * _164));  // [sem: expr_sat]
    _289 = saturate((half)(_169 * _169));  // [sem: expr_sat]
    // [sem: expr_sat]
    _305 = saturate((half)(((half)(((half)(_288 * 0.3395996h)) + ((half)(_287 * 0.61328125h)))) + ((half)(_289 * 0.04736328h))));
    // [sem: expr_sat]
    _306 = saturate((half)(((half)(((half)(_288 * 0.9165039h)) + ((half)(_287 * 0.07019043h)))) + ((half)(_289 * 0.013450623h))));
    // [sem: expr_sat]
    _307 = saturate((half)(((half)(((half)(_288 * 0.109558105h)) + ((half)(_287 * 0.020614624h)))) + ((half)(_289 * 0.8696289h))));
    if (!((uint)((int)(_118) + (int)(-65)) < (uint)2)) {
      _319 = ((half)(_283 * _279));
      _320 = ((half)(_283 * _280));
      _321 = ((half)(_283 * _281));
      _322 = (half)(select(((_118 == 24) || (_118 == 29)), 0.0f, _173));
    } else {
      _319 = _205;
      _320 = _206;
      _321 = _207;
      _322 = _173;
    }
    half4 _324 = __3__36__0__0__g_diffuseResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _328 = float(_324.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _329 = float(_324.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _330 = float(_324.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _333 = (_renderParams2.y > 0.0f);
    [branch]
    if (_333) {
      half4 _336 = __3__36__0__0__g_sceneDiffuse.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _347 = (float(_336.x) + _328);
      _348 = (float(_336.y) + _329);
      _349 = (float(_336.z) + _330);
    } else {
      _347 = _328;
      _348 = _329;
      _349 = _330;
    }
    _351 = __3__36__0__0__g_specularResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    if ((uint)_118 > (uint)11) {
      if (!(((uint)_118 < (uint)21) || (_118 == 107))) {
        _365 = (_118 == 40);
      } else {
        _365 = true;
      }
    } else {
      if (!(_208 == 6)) {
        _365 = (_118 == 40);
      } else {
        _365 = true;
      }
    }
    _373 = ((uint)((int)(_118) + (int)(-27)) < (uint)2) || ((_118 == 26) || (((uint)((int)(_118) + (int)(-105)) < (uint)2) || _187));
    _374 = float(_319);
    _375 = float(_320);
    _376 = float(_321);
    _378 = (_110 * 2.0f) + -1.0f;
    _380 = 1.0f - (_111 * 2.0f);
    _416 = mad((_invViewProjRelative[3].z), _121, mad((_invViewProjRelative[3].y), _380, ((_invViewProjRelative[3].x) * _378))) + (_invViewProjRelative[3].w);
    _417 = (mad((_invViewProjRelative[0].z), _121, mad((_invViewProjRelative[0].y), _380, ((_invViewProjRelative[0].x) * _378))) + (_invViewProjRelative[0].w)) / _416;
    _418 = (mad((_invViewProjRelative[1].z), _121, mad((_invViewProjRelative[1].y), _380, ((_invViewProjRelative[1].x) * _378))) + (_invViewProjRelative[1].w)) / _416;
    _419 = (mad((_invViewProjRelative[2].z), _121, mad((_invViewProjRelative[2].y), _380, ((_invViewProjRelative[2].x) * _378))) + (_invViewProjRelative[2].w)) / _416;
    _421 = rsqrt(dot(float3(_417, _418, _419), float3(_417, _418, _419)));  // [sem: invLength]
    _422 = _421 * _417;
    _423 = _421 * _418;
    _424 = _421 * _419;
    _427 = (_208 == 66) || (_118 == 53);
    _428 = (_118 == 33);
    _430 = (_118 == 54);
    _434 = (_118 == 55);
    if (((_208 == 64) || (_430 || (_428 || _427))) || (_434 || _373)) {
      _439 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
      _445 = _439.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _446 = _439.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _447 = _439.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = _439.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _445 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _446 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _447 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_428) {
      if (_430) {
        if ((((int)((uint)((_447 * 255.0f) + 0.5f))) & 112) == 0) {
          _491 = 52;
          _492 = _322;
          _493 = 0.0f;
          _494 = 0.0f;
          _495 = 0.0f;
          _496 = 0.0f;
        } else {
          _467 = (uint)((_447 * 255.0f) + 0.5f);
          _469 = ((uint)((uint)(_467)) >> 4) & 7;
          if (!(_469 == 0)) {
            _476 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_469) + (int)(1)))];
            _482 = min((1.0f - _476.y), _476.x);
            _483 = (((float)((uint)((uint)(_467 & 15)))) * 0.06666667f);
            _484 = _476.y;
            _485 = _476.x;
          } else {
            _482 = 0.0f;
            _483 = 0.0f;
            _484 = 0.0f;
            _485 = 0.0f;
          }
          _491 = _118;
          _492 = (half)(half(_effectiveMetallicForVelvet * _485));
          _493 = _482;
          _494 = _483;
          _495 = _484;
          _496 = _485;
        }
      } else {
        if (_434) {
          if ((((int)((uint)((_447 * 255.0f) + 0.5f))) & 127) == 0) {
            _491 = 52;
            _492 = _322;
            _493 = 0.0f;
            _494 = 0.0f;
            _495 = 0.0f;
            _496 = 0.0f;
          } else {
            _491 = 55;
            _492 = _322;
            _493 = 0.0f;
            _494 = 0.0f;
            _495 = 0.0f;
            _496 = 0.0f;
          }
        } else {
          _491 = _118;
          _492 = _322;
          _493 = 0.0f;
          _494 = 0.0f;
          _495 = 0.0f;
          _496 = 0.0f;
        }
      }
    } else {
      _467 = (uint)((_447 * 255.0f) + 0.5f);
      _469 = ((uint)((uint)(_467)) >> 4) & 7;
      if (!(_469 == 0)) {
        _476 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_469) + (int)(1)))];
        _482 = min((1.0f - _476.y), _476.x);
        _483 = (((float)((uint)((uint)(_467 & 15)))) * 0.06666667f);
        _484 = _476.y;
        _485 = _476.x;
      } else {
        _482 = 0.0f;
        _483 = 0.0f;
        _484 = 0.0f;
        _485 = 0.0f;
      }
      _491 = _118;
      _492 = (half)(half(_effectiveMetallicForVelvet * _485));
      _493 = _482;
      _494 = _483;
      _495 = _484;
      _496 = _485;
    }
    _498 = ((_491 & 126) == 66);
    _499 = (_491 == 53);
    _500 = _499 || _498;
    if (_500) {
      _506 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
      _509 = float(_492);
      if (_499 || (_491 == 67)) {
        if (!(_509 > (frac(frac(dot(float2(((_506 * 32.665f) + _103), ((_506 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_499) {
            _534 = 1.0f;
            _537 = (_445 * 2.0f) + -1.0f;
            _538 = (_446 * 2.0f) + -1.0f;
            _540 = 1.0f - abs(_537);
            _541 = abs(_538);
            _542 = _540 - _541;
            if (!(_542 >= 0.0f)) {
              _553 = ((1.0f - _541) * select((_537 >= 0.0f), 1.0f, -1.0f));
              _554 = (_540 * select((_538 >= 0.0f), 1.0f, -1.0f));
            } else {
              _553 = _537;
              _554 = _538;
            }
            _556 = rsqrt(dot(float3(_553, _554, _542), float3(_553, _554, _542)));  // [sem: invLength]
            _567 = _534;
            _568 = 0.0h;
            _569 = (_556 * _553);
            _570 = (_556 * _554);
            _571 = (_556 * _542);
            if (!((_renderParams.z > 0.0f) || _333)) {
              _580 = (half)(saturate((half)(_278 + 0.15002441h)));
            } else {
              _580 = _278;
            }
            _581 = float(_580);
            _582 = float(_305);
            _583 = float(_306);
            _584 = float(_307);
            _585 = -0.0f - _422;
            _586 = -0.0f - _423;
            _587 = -0.0f - _424;
            _602 = (((asfloat(_globalLightParams.z) * _581) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
            _603 = dot(float3(_569, _570, _571), float3(_585, _586, _587));
            _607 = _585 - (_603 * _569);
            _608 = _586 - (_603 * _570);
            _609 = _587 - (_603 * _571);
            _610 = dot(float3(_607, _608, _609), float3(_607, _608, _609));
            _614 = rsqrt((_610 * _610) + 0.0001f) * _610;
            _622 = _581 * _581;
            _626 = saturate(_variableRateShadingParams.z * _622);  // [sem: expr_sat]
            _629 = saturate(_variableRateShadingParams.w * _622);  // [sem: expr_sat]
            _630 = log2(_582);
            _631 = log2(_583);
            _632 = log2(_584);
            _636 = _603 * 2.0f;
            _637 = _636 - _602;
            _648 = (1.3870968f - (_614 * 0.516129f)) * sqrt(saturate((_614 * 0.5f) + 0.5f));
            _653 = 1.0f - sqrt(saturate(1.0f - (_648 * _648)));
            _654 = _653 * _653;
            _658 = 0.9534794f - ((_654 * _654) * (_653 * 0.9534794f));
            _659 = _648 * 0.6451613f;
            _663 = sqrt(1.0f - (_659 * _659)) * 0.5f;
            _675 = ((_658 * _658) * (exp2((((_637 * _637) * -0.5f) / (_626 * _626)) * 1.442695f) / (_626 * 2.5066283f))) * exp2(-5.741926f - (_614 * 5.265837f));
            _679 = _636 - (_debugNormal.y * _602);
            _701 = ((exp2((((_679 * _679) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f)) * 0.06511277f) * exp2((_614 * 24.525816f) + -24.208424f);
            _711 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _630)) + (_701 * exp2(log2(exp2(_630)) * 0.8f)))));
            _712 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _631)) + (_701 * exp2(log2(exp2(_631)) * 0.8f)))));
            _713 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _632)) + (_701 * exp2(log2(exp2(_632)) * 0.8f)))));
            _722 = saturate(abs(dot(float3(_585, _586, _587), float3(_569, _570, _571))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _731 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_630 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_631 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
            _742 = min(0.99f, _731.x);
            _743 = min(0.99f, _734.x);
            _744 = min(0.99f, _737.x);
            _745 = min(0.99f, _731.y);
            _746 = min(0.99f, _734.y);
            _747 = min(0.99f, _737.y);
            _748 = _742 * _742;
            _749 = _743 * _743;
            _750 = _744 * _744;
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _751 * _745;
            _755 = _752 * _746;
            _756 = _753 * _747;
            _757 = 1.0f - _748;
            _758 = 1.0f - _749;
            _759 = 1.0f - _750;
            _769 = _757 * _757;
            _770 = _758 * _758;
            _771 = _759 * _759;
            _772 = _769 * _757;
            _773 = _770 * _758;
            _774 = _771 * _759;
            _782 = min(max(_581, 0.18f), 0.6f);
            _783 = _782 * _782;
            _784 = _783 * 0.25f;
            _785 = _783 * 4.0f;
            _787 = (_743 + _742) + _744;
            _788 = _742 / _787;
            _789 = _743 / _787;
            _790 = _744 / _787;
            _791 = dot(float3(_783, _784, _785), float3(_788, _789, _790));
            _792 = _791 * _791;
            _793 = asin(min(max(_603, -1.0f), 1.0f));
            _794 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_788, _789, _790));
            _804 = _794 * _794;
            _827 = (_746 + _745) + _747;
            _831 = dot(float3(_783, _784, _785), float3((_745 / _827), (_746 / _827), (_747 / _827)));
            _835 = sqrt((_831 * _831) + (_792 * 2.0f));
            _853 = (_831 * 3.0f) + (_791 * 2.0f);
            _860 = (((_754 + _745) * ((_748 * 0.7f) + 1.0f)) * _835) / ((_853 * _754) + _745);
            _861 = (((_755 + _746) * ((_749 * 0.7f) + 1.0f)) * _835) / ((_853 * _755) + _746);
            _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _835) / ((_853 * _756) + _747);
            _871 = _793 - (((_804 * (((_748 * 4.0f) * _751) + (_769 * 2.0f))) * (1.0f - ((_751 * 2.0f) / _769))) / _772);
            _878 = _793 - (((_804 * (((_749 * 4.0f) * _752) + (_770 * 2.0f))) * (1.0f - ((_752 * 2.0f) / _770))) / _773);
            _885 = _793 - (((_804 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
            _913 = exp2((((_793 * _793) * -0.5f) / _792) * 1.442695f) * 0.7f;
            _914 = ((((((_754 * _748) / _772) + ((_745 * _748) / _757)) * 4.3982296f) * exp2((((_871 * _871) * -0.5f) / ((_860 * _860) + _792)) * 1.442695f)) + ((((_731.x + _711) * 0.25f) - _711) * 6.2831855f)) * _913;
            _915 = ((((((_755 * _749) / _773) + ((_746 * _749) / _758)) * 4.3982296f) * exp2((((_878 * _878) * -0.5f) / ((_861 * _861) + _792)) * 1.442695f)) + ((((_734.x + _712) * 0.25f) - _712) * 6.2831855f)) * _913;
            _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_885 * _885) * -0.5f) / ((_862 * _862) + _792)) * 1.442695f)) + ((((_737.x + _713) * 0.25f) - _713) * 6.2831855f)) * _913;
            if (!(_491 == 67)) {
              _921 = max(0.1f, _567);
            } else {
              _921 = 1.0f;
            }
            _935 = _567;
            _936 = _568;
            _937 = _569;
            _938 = _570;
            _939 = _571;
            _940 = _491;
            _941 = max(0.01f, ((_921 * (_582 - _914)) + _914));
            _942 = max(0.01f, ((_921 * (_583 - _915)) + _915));
            _943 = max(0.01f, ((_921 * (_584 - _916)) + _916));
          } else {
            if (_498) {
              _561 = _509;
              _562 = 0.0h;
              _563 = ((_445 * 2.0f) + -1.0f);
              _564 = ((_446 * 2.0f) + -1.0f);
              _565 = ((_447 * 2.0f) + -1.0f);
              _567 = _561;
              _568 = _562;
              _569 = _563;
              _570 = _564;
              _571 = _565;
              if (!((_renderParams.z > 0.0f) || _333)) {
                _580 = (half)(saturate((half)(_278 + 0.15002441h)));
              } else {
                _580 = _278;
              }
              _581 = float(_580);
              _582 = float(_305);
              _583 = float(_306);
              _584 = float(_307);
              _585 = -0.0f - _422;
              _586 = -0.0f - _423;
              _587 = -0.0f - _424;
              _602 = _bevelParams.y;
              _603 = dot(float3(_569, _570, _571), float3(_585, _586, _587));
              _607 = _585 - (_603 * _569);
              _608 = _586 - (_603 * _570);
              _609 = _587 - (_603 * _571);
              _610 = dot(float3(_607, _608, _609), float3(_607, _608, _609));
              _614 = rsqrt((_610 * _610) + 0.0001f) * _610;
              _622 = _581 * _581;
              _626 = saturate(_variableRateShadingParams.z * _622);  // [sem: expr_sat]
              _629 = saturate(_variableRateShadingParams.w * _622);  // [sem: expr_sat]
              _630 = log2(_582);
              _631 = log2(_583);
              _632 = log2(_584);
              _636 = _603 * 2.0f;
              _637 = _636 - _602;
              _648 = (1.3870968f - (_614 * 0.516129f)) * sqrt(saturate((_614 * 0.5f) + 0.5f));
              _653 = 1.0f - sqrt(saturate(1.0f - (_648 * _648)));
              _654 = _653 * _653;
              _658 = 0.9534794f - ((_654 * _654) * (_653 * 0.9534794f));
              _659 = _648 * 0.6451613f;
              _663 = sqrt(1.0f - (_659 * _659)) * 0.5f;
              _675 = ((_658 * _658) * (exp2((((_637 * _637) * -0.5f) / (_626 * _626)) * 1.442695f) / (_626 * 2.5066283f))) * exp2(-5.741926f - (_614 * 5.265837f));
              _679 = _636 - (_debugNormal.y * _602);
              _701 = ((exp2((((_679 * _679) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f)) * 0.06511277f) * exp2((_614 * 24.525816f) + -24.208424f);
              _711 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _630)) + (_701 * exp2(log2(exp2(_630)) * 0.8f)))));
              _712 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _631)) + (_701 * exp2(log2(exp2(_631)) * 0.8f)))));
              _713 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _632)) + (_701 * exp2(log2(exp2(_632)) * 0.8f)))));
              _722 = saturate(abs(dot(float3(_585, _586, _587), float3(_569, _570, _571))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _731 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_630 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_631 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
              _742 = min(0.99f, _731.x);
              _743 = min(0.99f, _734.x);
              _744 = min(0.99f, _737.x);
              _745 = min(0.99f, _731.y);
              _746 = min(0.99f, _734.y);
              _747 = min(0.99f, _737.y);
              _748 = _742 * _742;
              _749 = _743 * _743;
              _750 = _744 * _744;
              _751 = _745 * _745;
              _752 = _746 * _746;
              _753 = _747 * _747;
              _754 = _751 * _745;
              _755 = _752 * _746;
              _756 = _753 * _747;
              _757 = 1.0f - _748;
              _758 = 1.0f - _749;
              _759 = 1.0f - _750;
              _769 = _757 * _757;
              _770 = _758 * _758;
              _771 = _759 * _759;
              _772 = _769 * _757;
              _773 = _770 * _758;
              _774 = _771 * _759;
              _782 = min(max(_581, 0.18f), 0.6f);
              _783 = _782 * _782;
              _784 = _783 * 0.25f;
              _785 = _783 * 4.0f;
              _787 = (_743 + _742) + _744;
              _788 = _742 / _787;
              _789 = _743 / _787;
              _790 = _744 / _787;
              _791 = dot(float3(_783, _784, _785), float3(_788, _789, _790));
              _792 = _791 * _791;
              _793 = asin(min(max(_603, -1.0f), 1.0f));
              _794 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_788, _789, _790));
              _804 = _794 * _794;
              _827 = (_746 + _745) + _747;
              _831 = dot(float3(_783, _784, _785), float3((_745 / _827), (_746 / _827), (_747 / _827)));
              _835 = sqrt((_831 * _831) + (_792 * 2.0f));
              _853 = (_831 * 3.0f) + (_791 * 2.0f);
              _860 = (((_754 + _745) * ((_748 * 0.7f) + 1.0f)) * _835) / ((_853 * _754) + _745);
              _861 = (((_755 + _746) * ((_749 * 0.7f) + 1.0f)) * _835) / ((_853 * _755) + _746);
              _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _835) / ((_853 * _756) + _747);
              _871 = _793 - (((_804 * (((_748 * 4.0f) * _751) + (_769 * 2.0f))) * (1.0f - ((_751 * 2.0f) / _769))) / _772);
              _878 = _793 - (((_804 * (((_749 * 4.0f) * _752) + (_770 * 2.0f))) * (1.0f - ((_752 * 2.0f) / _770))) / _773);
              _885 = _793 - (((_804 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
              _913 = exp2((((_793 * _793) * -0.5f) / _792) * 1.442695f) * 0.7f;
              _914 = ((((((_754 * _748) / _772) + ((_745 * _748) / _757)) * 4.3982296f) * exp2((((_871 * _871) * -0.5f) / ((_860 * _860) + _792)) * 1.442695f)) + ((((_731.x + _711) * 0.25f) - _711) * 6.2831855f)) * _913;
              _915 = ((((((_755 * _749) / _773) + ((_746 * _749) / _758)) * 4.3982296f) * exp2((((_878 * _878) * -0.5f) / ((_861 * _861) + _792)) * 1.442695f)) + ((((_734.x + _712) * 0.25f) - _712) * 6.2831855f)) * _913;
              _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_885 * _885) * -0.5f) / ((_862 * _862) + _792)) * 1.442695f)) + ((((_737.x + _713) * 0.25f) - _713) * 6.2831855f)) * _913;
              if (!(_491 == 67)) {
                _921 = max(0.1f, _567);
              } else {
                _921 = 1.0f;
              }
              _935 = _567;
              _936 = _568;
              _937 = _569;
              _938 = _570;
              _939 = _571;
              _940 = _491;
              _941 = max(0.01f, ((_921 * (_582 - _914)) + _914));
              _942 = max(0.01f, ((_921 * (_583 - _915)) + _915));
              _943 = max(0.01f, ((_921 * (_584 - _916)) + _916));
            } else {
              _524 = _509;
              _525 = 0.0h;
              _561 = _524;
              _562 = _525;
              _563 = _374;
              _564 = _375;
              _565 = _376;
              _567 = _561;
              _568 = _562;
              _569 = _563;
              _570 = _564;
              _571 = _565;
              if (!((_renderParams.z > 0.0f) || _333)) {
                _580 = (half)(saturate((half)(_278 + 0.15002441h)));
              } else {
                _580 = _278;
              }
              _581 = float(_580);
              _582 = float(_305);
              _583 = float(_306);
              _584 = float(_307);
              _585 = -0.0f - _422;
              _586 = -0.0f - _423;
              _587 = -0.0f - _424;
              _602 = _bevelParams.y;
              _603 = dot(float3(_569, _570, _571), float3(_585, _586, _587));
              _607 = _585 - (_603 * _569);
              _608 = _586 - (_603 * _570);
              _609 = _587 - (_603 * _571);
              _610 = dot(float3(_607, _608, _609), float3(_607, _608, _609));
              _614 = rsqrt((_610 * _610) + 0.0001f) * _610;
              _622 = _581 * _581;
              _626 = saturate(_variableRateShadingParams.z * _622);  // [sem: expr_sat]
              _629 = saturate(_variableRateShadingParams.w * _622);  // [sem: expr_sat]
              _630 = log2(_582);
              _631 = log2(_583);
              _632 = log2(_584);
              _636 = _603 * 2.0f;
              _637 = _636 - _602;
              _648 = (1.3870968f - (_614 * 0.516129f)) * sqrt(saturate((_614 * 0.5f) + 0.5f));
              _653 = 1.0f - sqrt(saturate(1.0f - (_648 * _648)));
              _654 = _653 * _653;
              _658 = 0.9534794f - ((_654 * _654) * (_653 * 0.9534794f));
              _659 = _648 * 0.6451613f;
              _663 = sqrt(1.0f - (_659 * _659)) * 0.5f;
              _675 = ((_658 * _658) * (exp2((((_637 * _637) * -0.5f) / (_626 * _626)) * 1.442695f) / (_626 * 2.5066283f))) * exp2(-5.741926f - (_614 * 5.265837f));
              _679 = _636 - (_debugNormal.y * _602);
              _701 = ((exp2((((_679 * _679) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f)) * 0.06511277f) * exp2((_614 * 24.525816f) + -24.208424f);
              _711 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _630)) + (_701 * exp2(log2(exp2(_630)) * 0.8f)))));
              _712 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _631)) + (_701 * exp2(log2(exp2(_631)) * 0.8f)))));
              _713 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _632)) + (_701 * exp2(log2(exp2(_632)) * 0.8f)))));
              _722 = saturate(abs(dot(float3(_585, _586, _587), float3(_569, _570, _571))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _731 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_630 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_631 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
              _742 = min(0.99f, _731.x);
              _743 = min(0.99f, _734.x);
              _744 = min(0.99f, _737.x);
              _745 = min(0.99f, _731.y);
              _746 = min(0.99f, _734.y);
              _747 = min(0.99f, _737.y);
              _748 = _742 * _742;
              _749 = _743 * _743;
              _750 = _744 * _744;
              _751 = _745 * _745;
              _752 = _746 * _746;
              _753 = _747 * _747;
              _754 = _751 * _745;
              _755 = _752 * _746;
              _756 = _753 * _747;
              _757 = 1.0f - _748;
              _758 = 1.0f - _749;
              _759 = 1.0f - _750;
              _769 = _757 * _757;
              _770 = _758 * _758;
              _771 = _759 * _759;
              _772 = _769 * _757;
              _773 = _770 * _758;
              _774 = _771 * _759;
              _782 = min(max(_581, 0.18f), 0.6f);
              _783 = _782 * _782;
              _784 = _783 * 0.25f;
              _785 = _783 * 4.0f;
              _787 = (_743 + _742) + _744;
              _788 = _742 / _787;
              _789 = _743 / _787;
              _790 = _744 / _787;
              _791 = dot(float3(_783, _784, _785), float3(_788, _789, _790));
              _792 = _791 * _791;
              _793 = asin(min(max(_603, -1.0f), 1.0f));
              _794 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_788, _789, _790));
              _804 = _794 * _794;
              _827 = (_746 + _745) + _747;
              _831 = dot(float3(_783, _784, _785), float3((_745 / _827), (_746 / _827), (_747 / _827)));
              _835 = sqrt((_831 * _831) + (_792 * 2.0f));
              _853 = (_831 * 3.0f) + (_791 * 2.0f);
              _860 = (((_754 + _745) * ((_748 * 0.7f) + 1.0f)) * _835) / ((_853 * _754) + _745);
              _861 = (((_755 + _746) * ((_749 * 0.7f) + 1.0f)) * _835) / ((_853 * _755) + _746);
              _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _835) / ((_853 * _756) + _747);
              _871 = _793 - (((_804 * (((_748 * 4.0f) * _751) + (_769 * 2.0f))) * (1.0f - ((_751 * 2.0f) / _769))) / _772);
              _878 = _793 - (((_804 * (((_749 * 4.0f) * _752) + (_770 * 2.0f))) * (1.0f - ((_752 * 2.0f) / _770))) / _773);
              _885 = _793 - (((_804 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
              _913 = exp2((((_793 * _793) * -0.5f) / _792) * 1.442695f) * 0.7f;
              _914 = ((((((_754 * _748) / _772) + ((_745 * _748) / _757)) * 4.3982296f) * exp2((((_871 * _871) * -0.5f) / ((_860 * _860) + _792)) * 1.442695f)) + ((((_731.x + _711) * 0.25f) - _711) * 6.2831855f)) * _913;
              _915 = ((((((_755 * _749) / _773) + ((_746 * _749) / _758)) * 4.3982296f) * exp2((((_878 * _878) * -0.5f) / ((_861 * _861) + _792)) * 1.442695f)) + ((((_734.x + _712) * 0.25f) - _712) * 6.2831855f)) * _913;
              _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_885 * _885) * -0.5f) / ((_862 * _862) + _792)) * 1.442695f)) + ((((_737.x + _713) * 0.25f) - _713) * 6.2831855f)) * _913;
              if (!(_491 == 67)) {
                _921 = max(0.1f, _567);
              } else {
                _921 = 1.0f;
              }
              _935 = _567;
              _936 = _568;
              _937 = _569;
              _938 = _570;
              _939 = _571;
              _940 = _491;
              _941 = max(0.01f, ((_921 * (_582 - _914)) + _914));
              _942 = max(0.01f, ((_921 * (_583 - _915)) + _915));
              _943 = max(0.01f, ((_921 * (_584 - _916)) + _916));
            }
          }
        } else {
          _935 = _509;
          _936 = 0.0h;
          _937 = _374;
          _938 = _375;
          _939 = _376;
          _940 = 52;
          _941 = 0.0f;
          _942 = 0.0f;
          _943 = 0.0f;
        }
      } else {
        if (_498) {
          _561 = _509;
          _562 = 0.0h;
          _563 = ((_445 * 2.0f) + -1.0f);
          _564 = ((_446 * 2.0f) + -1.0f);
          _565 = ((_447 * 2.0f) + -1.0f);
          _567 = _561;
          _568 = _562;
          _569 = _563;
          _570 = _564;
          _571 = _565;
          if (!((_renderParams.z > 0.0f) || _333)) {
            _580 = (half)(saturate((half)(_278 + 0.15002441h)));
          } else {
            _580 = _278;
          }
          _581 = float(_580);
          _582 = float(_305);
          _583 = float(_306);
          _584 = float(_307);
          _585 = -0.0f - _422;
          _586 = -0.0f - _423;
          _587 = -0.0f - _424;
          if (_499) {
            _602 = (((asfloat(_globalLightParams.z) * _581) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
          } else {
            _602 = _bevelParams.y;
          }
          _603 = dot(float3(_569, _570, _571), float3(_585, _586, _587));
          _607 = _585 - (_603 * _569);
          _608 = _586 - (_603 * _570);
          _609 = _587 - (_603 * _571);
          _610 = dot(float3(_607, _608, _609), float3(_607, _608, _609));
          _614 = rsqrt((_610 * _610) + 0.0001f) * _610;
          _622 = _581 * _581;
          _626 = saturate(_variableRateShadingParams.z * _622);  // [sem: expr_sat]
          _629 = saturate(_variableRateShadingParams.w * _622);  // [sem: expr_sat]
          _630 = log2(_582);
          _631 = log2(_583);
          _632 = log2(_584);
          _636 = _603 * 2.0f;
          _637 = _636 - _602;
          _648 = (1.3870968f - (_614 * 0.516129f)) * sqrt(saturate((_614 * 0.5f) + 0.5f));
          _653 = 1.0f - sqrt(saturate(1.0f - (_648 * _648)));
          _654 = _653 * _653;
          _658 = 0.9534794f - ((_654 * _654) * (_653 * 0.9534794f));
          _659 = _648 * 0.6451613f;
          _663 = sqrt(1.0f - (_659 * _659)) * 0.5f;
          _675 = ((_658 * _658) * (exp2((((_637 * _637) * -0.5f) / (_626 * _626)) * 1.442695f) / (_626 * 2.5066283f))) * exp2(-5.741926f - (_614 * 5.265837f));
          _679 = _636 - (_debugNormal.y * _602);
          _701 = ((exp2((((_679 * _679) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f)) * 0.06511277f) * exp2((_614 * 24.525816f) + -24.208424f);
          _711 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _630)) + (_701 * exp2(log2(exp2(_630)) * 0.8f)))));
          _712 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _631)) + (_701 * exp2(log2(exp2(_631)) * 0.8f)))));
          _713 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _632)) + (_701 * exp2(log2(exp2(_632)) * 0.8f)))));
          _722 = saturate(abs(dot(float3(_585, _586, _587), float3(_569, _570, _571))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _731 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_630 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_631 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
          _742 = min(0.99f, _731.x);
          _743 = min(0.99f, _734.x);
          _744 = min(0.99f, _737.x);
          _745 = min(0.99f, _731.y);
          _746 = min(0.99f, _734.y);
          _747 = min(0.99f, _737.y);
          _748 = _742 * _742;
          _749 = _743 * _743;
          _750 = _744 * _744;
          _751 = _745 * _745;
          _752 = _746 * _746;
          _753 = _747 * _747;
          _754 = _751 * _745;
          _755 = _752 * _746;
          _756 = _753 * _747;
          _757 = 1.0f - _748;
          _758 = 1.0f - _749;
          _759 = 1.0f - _750;
          _769 = _757 * _757;
          _770 = _758 * _758;
          _771 = _759 * _759;
          _772 = _769 * _757;
          _773 = _770 * _758;
          _774 = _771 * _759;
          _782 = min(max(_581, 0.18f), 0.6f);
          _783 = _782 * _782;
          _784 = _783 * 0.25f;
          _785 = _783 * 4.0f;
          _787 = (_743 + _742) + _744;
          _788 = _742 / _787;
          _789 = _743 / _787;
          _790 = _744 / _787;
          _791 = dot(float3(_783, _784, _785), float3(_788, _789, _790));
          _792 = _791 * _791;
          _793 = asin(min(max(_603, -1.0f), 1.0f));
          _794 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_788, _789, _790));
          _804 = _794 * _794;
          _827 = (_746 + _745) + _747;
          _831 = dot(float3(_783, _784, _785), float3((_745 / _827), (_746 / _827), (_747 / _827)));
          _835 = sqrt((_831 * _831) + (_792 * 2.0f));
          _853 = (_831 * 3.0f) + (_791 * 2.0f);
          _860 = (((_754 + _745) * ((_748 * 0.7f) + 1.0f)) * _835) / ((_853 * _754) + _745);
          _861 = (((_755 + _746) * ((_749 * 0.7f) + 1.0f)) * _835) / ((_853 * _755) + _746);
          _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _835) / ((_853 * _756) + _747);
          _871 = _793 - (((_804 * (((_748 * 4.0f) * _751) + (_769 * 2.0f))) * (1.0f - ((_751 * 2.0f) / _769))) / _772);
          _878 = _793 - (((_804 * (((_749 * 4.0f) * _752) + (_770 * 2.0f))) * (1.0f - ((_752 * 2.0f) / _770))) / _773);
          _885 = _793 - (((_804 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
          _913 = exp2((((_793 * _793) * -0.5f) / _792) * 1.442695f) * 0.7f;
          _914 = ((((((_754 * _748) / _772) + ((_745 * _748) / _757)) * 4.3982296f) * exp2((((_871 * _871) * -0.5f) / ((_860 * _860) + _792)) * 1.442695f)) + ((((_731.x + _711) * 0.25f) - _711) * 6.2831855f)) * _913;
          _915 = ((((((_755 * _749) / _773) + ((_746 * _749) / _758)) * 4.3982296f) * exp2((((_878 * _878) * -0.5f) / ((_861 * _861) + _792)) * 1.442695f)) + ((((_734.x + _712) * 0.25f) - _712) * 6.2831855f)) * _913;
          _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_885 * _885) * -0.5f) / ((_862 * _862) + _792)) * 1.442695f)) + ((((_737.x + _713) * 0.25f) - _713) * 6.2831855f)) * _913;
          if (!(_491 == 67)) {
            _921 = max(0.1f, _567);
          } else {
            _921 = 1.0f;
          }
          _935 = _567;
          _936 = _568;
          _937 = _569;
          _938 = _570;
          _939 = _571;
          _940 = _491;
          _941 = max(0.01f, ((_921 * (_582 - _914)) + _914));
          _942 = max(0.01f, ((_921 * (_583 - _915)) + _915));
          _943 = max(0.01f, ((_921 * (_584 - _916)) + _916));
        } else {
          _524 = _509;
          _525 = 0.0h;
          if (_499) {
            _534 = _524;
            _537 = (_445 * 2.0f) + -1.0f;
            _538 = (_446 * 2.0f) + -1.0f;
            _540 = 1.0f - abs(_537);
            _541 = abs(_538);
            _542 = _540 - _541;
            if (!(_542 >= 0.0f)) {
              _553 = ((1.0f - _541) * select((_537 >= 0.0f), 1.0f, -1.0f));
              _554 = (_540 * select((_538 >= 0.0f), 1.0f, -1.0f));
            } else {
              _553 = _537;
              _554 = _538;
            }
            _556 = rsqrt(dot(float3(_553, _554, _542), float3(_553, _554, _542)));  // [sem: invLength]
            _567 = _534;
            _568 = 0.0h;
            _569 = (_556 * _553);
            _570 = (_556 * _554);
            _571 = (_556 * _542);
            if (!((_renderParams.z > 0.0f) || _333)) {
              _580 = (half)(saturate((half)(_278 + 0.15002441h)));
            } else {
              _580 = _278;
            }
            _581 = float(_580);
            _582 = float(_305);
            _583 = float(_306);
            _584 = float(_307);
            _585 = -0.0f - _422;
            _586 = -0.0f - _423;
            _587 = -0.0f - _424;
            _602 = (((asfloat(_globalLightParams.z) * _581) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
            _603 = dot(float3(_569, _570, _571), float3(_585, _586, _587));
            _607 = _585 - (_603 * _569);
            _608 = _586 - (_603 * _570);
            _609 = _587 - (_603 * _571);
            _610 = dot(float3(_607, _608, _609), float3(_607, _608, _609));
            _614 = rsqrt((_610 * _610) + 0.0001f) * _610;
            _622 = _581 * _581;
            _626 = saturate(_variableRateShadingParams.z * _622);  // [sem: expr_sat]
            _629 = saturate(_variableRateShadingParams.w * _622);  // [sem: expr_sat]
            _630 = log2(_582);
            _631 = log2(_583);
            _632 = log2(_584);
            _636 = _603 * 2.0f;
            _637 = _636 - _602;
            _648 = (1.3870968f - (_614 * 0.516129f)) * sqrt(saturate((_614 * 0.5f) + 0.5f));
            _653 = 1.0f - sqrt(saturate(1.0f - (_648 * _648)));
            _654 = _653 * _653;
            _658 = 0.9534794f - ((_654 * _654) * (_653 * 0.9534794f));
            _659 = _648 * 0.6451613f;
            _663 = sqrt(1.0f - (_659 * _659)) * 0.5f;
            _675 = ((_658 * _658) * (exp2((((_637 * _637) * -0.5f) / (_626 * _626)) * 1.442695f) / (_626 * 2.5066283f))) * exp2(-5.741926f - (_614 * 5.265837f));
            _679 = _636 - (_debugNormal.y * _602);
            _701 = ((exp2((((_679 * _679) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f)) * 0.06511277f) * exp2((_614 * 24.525816f) + -24.208424f);
            _711 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _630)) + (_701 * exp2(log2(exp2(_630)) * 0.8f)))));
            _712 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _631)) + (_701 * exp2(log2(exp2(_631)) * 0.8f)))));
            _713 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _632)) + (_701 * exp2(log2(exp2(_632)) * 0.8f)))));
            _722 = saturate(abs(dot(float3(_585, _586, _587), float3(_569, _570, _571))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _731 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_630 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_631 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
            _742 = min(0.99f, _731.x);
            _743 = min(0.99f, _734.x);
            _744 = min(0.99f, _737.x);
            _745 = min(0.99f, _731.y);
            _746 = min(0.99f, _734.y);
            _747 = min(0.99f, _737.y);
            _748 = _742 * _742;
            _749 = _743 * _743;
            _750 = _744 * _744;
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _751 * _745;
            _755 = _752 * _746;
            _756 = _753 * _747;
            _757 = 1.0f - _748;
            _758 = 1.0f - _749;
            _759 = 1.0f - _750;
            _769 = _757 * _757;
            _770 = _758 * _758;
            _771 = _759 * _759;
            _772 = _769 * _757;
            _773 = _770 * _758;
            _774 = _771 * _759;
            _782 = min(max(_581, 0.18f), 0.6f);
            _783 = _782 * _782;
            _784 = _783 * 0.25f;
            _785 = _783 * 4.0f;
            _787 = (_743 + _742) + _744;
            _788 = _742 / _787;
            _789 = _743 / _787;
            _790 = _744 / _787;
            _791 = dot(float3(_783, _784, _785), float3(_788, _789, _790));
            _792 = _791 * _791;
            _793 = asin(min(max(_603, -1.0f), 1.0f));
            _794 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_788, _789, _790));
            _804 = _794 * _794;
            _827 = (_746 + _745) + _747;
            _831 = dot(float3(_783, _784, _785), float3((_745 / _827), (_746 / _827), (_747 / _827)));
            _835 = sqrt((_831 * _831) + (_792 * 2.0f));
            _853 = (_831 * 3.0f) + (_791 * 2.0f);
            _860 = (((_754 + _745) * ((_748 * 0.7f) + 1.0f)) * _835) / ((_853 * _754) + _745);
            _861 = (((_755 + _746) * ((_749 * 0.7f) + 1.0f)) * _835) / ((_853 * _755) + _746);
            _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _835) / ((_853 * _756) + _747);
            _871 = _793 - (((_804 * (((_748 * 4.0f) * _751) + (_769 * 2.0f))) * (1.0f - ((_751 * 2.0f) / _769))) / _772);
            _878 = _793 - (((_804 * (((_749 * 4.0f) * _752) + (_770 * 2.0f))) * (1.0f - ((_752 * 2.0f) / _770))) / _773);
            _885 = _793 - (((_804 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
            _913 = exp2((((_793 * _793) * -0.5f) / _792) * 1.442695f) * 0.7f;
            _914 = ((((((_754 * _748) / _772) + ((_745 * _748) / _757)) * 4.3982296f) * exp2((((_871 * _871) * -0.5f) / ((_860 * _860) + _792)) * 1.442695f)) + ((((_731.x + _711) * 0.25f) - _711) * 6.2831855f)) * _913;
            _915 = ((((((_755 * _749) / _773) + ((_746 * _749) / _758)) * 4.3982296f) * exp2((((_878 * _878) * -0.5f) / ((_861 * _861) + _792)) * 1.442695f)) + ((((_734.x + _712) * 0.25f) - _712) * 6.2831855f)) * _913;
            _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_885 * _885) * -0.5f) / ((_862 * _862) + _792)) * 1.442695f)) + ((((_737.x + _713) * 0.25f) - _713) * 6.2831855f)) * _913;
            if (!(_491 == 67)) {
              _921 = max(0.1f, _567);
            } else {
              _921 = 1.0f;
            }
            _935 = _567;
            _936 = _568;
            _937 = _569;
            _938 = _570;
            _939 = _571;
            _940 = _491;
            _941 = max(0.01f, ((_921 * (_582 - _914)) + _914));
            _942 = max(0.01f, ((_921 * (_583 - _915)) + _915));
            _943 = max(0.01f, ((_921 * (_584 - _916)) + _916));
          } else {
            _561 = _524;
            _562 = _525;
            _563 = _374;
            _564 = _375;
            _565 = _376;
            _567 = _561;
            _568 = _562;
            _569 = _563;
            _570 = _564;
            _571 = _565;
            if (!((_renderParams.z > 0.0f) || _333)) {
              _580 = (half)(saturate((half)(_278 + 0.15002441h)));
            } else {
              _580 = _278;
            }
            _581 = float(_580);
            _582 = float(_305);
            _583 = float(_306);
            _584 = float(_307);
            _585 = -0.0f - _422;
            _586 = -0.0f - _423;
            _587 = -0.0f - _424;
            _602 = _bevelParams.y;
            _603 = dot(float3(_569, _570, _571), float3(_585, _586, _587));
            _607 = _585 - (_603 * _569);
            _608 = _586 - (_603 * _570);
            _609 = _587 - (_603 * _571);
            _610 = dot(float3(_607, _608, _609), float3(_607, _608, _609));
            _614 = rsqrt((_610 * _610) + 0.0001f) * _610;
            _622 = _581 * _581;
            _626 = saturate(_variableRateShadingParams.z * _622);  // [sem: expr_sat]
            _629 = saturate(_variableRateShadingParams.w * _622);  // [sem: expr_sat]
            _630 = log2(_582);
            _631 = log2(_583);
            _632 = log2(_584);
            _636 = _603 * 2.0f;
            _637 = _636 - _602;
            _648 = (1.3870968f - (_614 * 0.516129f)) * sqrt(saturate((_614 * 0.5f) + 0.5f));
            _653 = 1.0f - sqrt(saturate(1.0f - (_648 * _648)));
            _654 = _653 * _653;
            _658 = 0.9534794f - ((_654 * _654) * (_653 * 0.9534794f));
            _659 = _648 * 0.6451613f;
            _663 = sqrt(1.0f - (_659 * _659)) * 0.5f;
            _675 = ((_658 * _658) * (exp2((((_637 * _637) * -0.5f) / (_626 * _626)) * 1.442695f) / (_626 * 2.5066283f))) * exp2(-5.741926f - (_614 * 5.265837f));
            _679 = _636 - (_debugNormal.y * _602);
            _701 = ((exp2((((_679 * _679) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f)) * 0.06511277f) * exp2((_614 * 24.525816f) + -24.208424f);
            _711 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _630)) + (_701 * exp2(log2(exp2(_630)) * 0.8f)))));
            _712 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _631)) + (_701 * exp2(log2(exp2(_631)) * 0.8f)))));
            _713 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _632)) + (_701 * exp2(log2(exp2(_632)) * 0.8f)))));
            _722 = saturate(abs(dot(float3(_585, _586, _587), float3(_569, _570, _571))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _731 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_630 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_631 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
            _742 = min(0.99f, _731.x);
            _743 = min(0.99f, _734.x);
            _744 = min(0.99f, _737.x);
            _745 = min(0.99f, _731.y);
            _746 = min(0.99f, _734.y);
            _747 = min(0.99f, _737.y);
            _748 = _742 * _742;
            _749 = _743 * _743;
            _750 = _744 * _744;
            _751 = _745 * _745;
            _752 = _746 * _746;
            _753 = _747 * _747;
            _754 = _751 * _745;
            _755 = _752 * _746;
            _756 = _753 * _747;
            _757 = 1.0f - _748;
            _758 = 1.0f - _749;
            _759 = 1.0f - _750;
            _769 = _757 * _757;
            _770 = _758 * _758;
            _771 = _759 * _759;
            _772 = _769 * _757;
            _773 = _770 * _758;
            _774 = _771 * _759;
            _782 = min(max(_581, 0.18f), 0.6f);
            _783 = _782 * _782;
            _784 = _783 * 0.25f;
            _785 = _783 * 4.0f;
            _787 = (_743 + _742) + _744;
            _788 = _742 / _787;
            _789 = _743 / _787;
            _790 = _744 / _787;
            _791 = dot(float3(_783, _784, _785), float3(_788, _789, _790));
            _792 = _791 * _791;
            _793 = asin(min(max(_603, -1.0f), 1.0f));
            _794 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_788, _789, _790));
            _804 = _794 * _794;
            _827 = (_746 + _745) + _747;
            _831 = dot(float3(_783, _784, _785), float3((_745 / _827), (_746 / _827), (_747 / _827)));
            _835 = sqrt((_831 * _831) + (_792 * 2.0f));
            _853 = (_831 * 3.0f) + (_791 * 2.0f);
            _860 = (((_754 + _745) * ((_748 * 0.7f) + 1.0f)) * _835) / ((_853 * _754) + _745);
            _861 = (((_755 + _746) * ((_749 * 0.7f) + 1.0f)) * _835) / ((_853 * _755) + _746);
            _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _835) / ((_853 * _756) + _747);
            _871 = _793 - (((_804 * (((_748 * 4.0f) * _751) + (_769 * 2.0f))) * (1.0f - ((_751 * 2.0f) / _769))) / _772);
            _878 = _793 - (((_804 * (((_749 * 4.0f) * _752) + (_770 * 2.0f))) * (1.0f - ((_752 * 2.0f) / _770))) / _773);
            _885 = _793 - (((_804 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
            _913 = exp2((((_793 * _793) * -0.5f) / _792) * 1.442695f) * 0.7f;
            _914 = ((((((_754 * _748) / _772) + ((_745 * _748) / _757)) * 4.3982296f) * exp2((((_871 * _871) * -0.5f) / ((_860 * _860) + _792)) * 1.442695f)) + ((((_731.x + _711) * 0.25f) - _711) * 6.2831855f)) * _913;
            _915 = ((((((_755 * _749) / _773) + ((_746 * _749) / _758)) * 4.3982296f) * exp2((((_878 * _878) * -0.5f) / ((_861 * _861) + _792)) * 1.442695f)) + ((((_734.x + _712) * 0.25f) - _712) * 6.2831855f)) * _913;
            _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_885 * _885) * -0.5f) / ((_862 * _862) + _792)) * 1.442695f)) + ((((_737.x + _713) * 0.25f) - _713) * 6.2831855f)) * _913;
            if (!(_491 == 67)) {
              _921 = max(0.1f, _567);
            } else {
              _921 = 1.0f;
            }
            _935 = _567;
            _936 = _568;
            _937 = _569;
            _938 = _570;
            _939 = _571;
            _940 = _491;
            _941 = max(0.01f, ((_921 * (_582 - _914)) + _914));
            _942 = max(0.01f, ((_921 * (_583 - _915)) + _915));
            _943 = max(0.01f, ((_921 * (_584 - _916)) + _916));
          }
        }
      }
    } else {
      _524 = 0.0f;
      _525 = _492;
      if (_499) {
        _534 = _524;
        _537 = (_445 * 2.0f) + -1.0f;
        _538 = (_446 * 2.0f) + -1.0f;
        _540 = 1.0f - abs(_537);
        _541 = abs(_538);
        _542 = _540 - _541;
        if (!(_542 >= 0.0f)) {
          _553 = ((1.0f - _541) * select((_537 >= 0.0f), 1.0f, -1.0f));
          _554 = (_540 * select((_538 >= 0.0f), 1.0f, -1.0f));
        } else {
          _553 = _537;
          _554 = _538;
        }
        _556 = rsqrt(dot(float3(_553, _554, _542), float3(_553, _554, _542)));  // [sem: invLength]
        _567 = _534;
        _568 = 0.0h;
        _569 = (_556 * _553);
        _570 = (_556 * _554);
        _571 = (_556 * _542);
        if (!((_renderParams.z > 0.0f) || _333)) {
          _580 = (half)(saturate((half)(_278 + 0.15002441h)));
        } else {
          _580 = _278;
        }
        _581 = float(_580);
        _582 = float(_305);
        _583 = float(_306);
        _584 = float(_307);
        _585 = -0.0f - _422;
        _586 = -0.0f - _423;
        _587 = -0.0f - _424;
        _602 = (((asfloat(_globalLightParams.z) * _581) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
        _603 = dot(float3(_569, _570, _571), float3(_585, _586, _587));
        _607 = _585 - (_603 * _569);
        _608 = _586 - (_603 * _570);
        _609 = _587 - (_603 * _571);
        _610 = dot(float3(_607, _608, _609), float3(_607, _608, _609));
        _614 = rsqrt((_610 * _610) + 0.0001f) * _610;
        _622 = _581 * _581;
        _626 = saturate(_variableRateShadingParams.z * _622);  // [sem: expr_sat]
        _629 = saturate(_variableRateShadingParams.w * _622);  // [sem: expr_sat]
        _630 = log2(_582);
        _631 = log2(_583);
        _632 = log2(_584);
        _636 = _603 * 2.0f;
        _637 = _636 - _602;
        _648 = (1.3870968f - (_614 * 0.516129f)) * sqrt(saturate((_614 * 0.5f) + 0.5f));
        _653 = 1.0f - sqrt(saturate(1.0f - (_648 * _648)));
        _654 = _653 * _653;
        _658 = 0.9534794f - ((_654 * _654) * (_653 * 0.9534794f));
        _659 = _648 * 0.6451613f;
        _663 = sqrt(1.0f - (_659 * _659)) * 0.5f;
        _675 = ((_658 * _658) * (exp2((((_637 * _637) * -0.5f) / (_626 * _626)) * 1.442695f) / (_626 * 2.5066283f))) * exp2(-5.741926f - (_614 * 5.265837f));
        _679 = _636 - (_debugNormal.y * _602);
        _701 = ((exp2((((_679 * _679) * -0.5f) / (_629 * _629)) * 1.442695f) / (_629 * 2.5066283f)) * 0.06511277f) * exp2((_614 * 24.525816f) + -24.208424f);
        _711 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _630)) + (_701 * exp2(log2(exp2(_630)) * 0.8f)))));
        _712 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _631)) + (_701 * exp2(log2(exp2(_631)) * 0.8f)))));
        _713 = min(0.0f, (-0.0f - ((_675 * exp2(_663 * _632)) + (_701 * exp2(log2(exp2(_632)) * 0.8f)))));
        _722 = saturate(abs(dot(float3(_585, _586, _587), float3(_569, _570, _571))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _731 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_630 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_631 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_722, _581, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
        _742 = min(0.99f, _731.x);
        _743 = min(0.99f, _734.x);
        _744 = min(0.99f, _737.x);
        _745 = min(0.99f, _731.y);
        _746 = min(0.99f, _734.y);
        _747 = min(0.99f, _737.y);
        _748 = _742 * _742;
        _749 = _743 * _743;
        _750 = _744 * _744;
        _751 = _745 * _745;
        _752 = _746 * _746;
        _753 = _747 * _747;
        _754 = _751 * _745;
        _755 = _752 * _746;
        _756 = _753 * _747;
        _757 = 1.0f - _748;
        _758 = 1.0f - _749;
        _759 = 1.0f - _750;
        _769 = _757 * _757;
        _770 = _758 * _758;
        _771 = _759 * _759;
        _772 = _769 * _757;
        _773 = _770 * _758;
        _774 = _771 * _759;
        _782 = min(max(_581, 0.18f), 0.6f);
        _783 = _782 * _782;
        _784 = _783 * 0.25f;
        _785 = _783 * 4.0f;
        _787 = (_743 + _742) + _744;
        _788 = _742 / _787;
        _789 = _743 / _787;
        _790 = _744 / _787;
        _791 = dot(float3(_783, _784, _785), float3(_788, _789, _790));
        _792 = _791 * _791;
        _793 = asin(min(max(_603, -1.0f), 1.0f));
        _794 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_788, _789, _790));
        _804 = _794 * _794;
        _827 = (_746 + _745) + _747;
        _831 = dot(float3(_783, _784, _785), float3((_745 / _827), (_746 / _827), (_747 / _827)));
        _835 = sqrt((_831 * _831) + (_792 * 2.0f));
        _853 = (_831 * 3.0f) + (_791 * 2.0f);
        _860 = (((_754 + _745) * ((_748 * 0.7f) + 1.0f)) * _835) / ((_853 * _754) + _745);
        _861 = (((_755 + _746) * ((_749 * 0.7f) + 1.0f)) * _835) / ((_853 * _755) + _746);
        _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _835) / ((_853 * _756) + _747);
        _871 = _793 - (((_804 * (((_748 * 4.0f) * _751) + (_769 * 2.0f))) * (1.0f - ((_751 * 2.0f) / _769))) / _772);
        _878 = _793 - (((_804 * (((_749 * 4.0f) * _752) + (_770 * 2.0f))) * (1.0f - ((_752 * 2.0f) / _770))) / _773);
        _885 = _793 - (((_804 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
        _913 = exp2((((_793 * _793) * -0.5f) / _792) * 1.442695f) * 0.7f;
        _914 = ((((((_754 * _748) / _772) + ((_745 * _748) / _757)) * 4.3982296f) * exp2((((_871 * _871) * -0.5f) / ((_860 * _860) + _792)) * 1.442695f)) + ((((_731.x + _711) * 0.25f) - _711) * 6.2831855f)) * _913;
        _915 = ((((((_755 * _749) / _773) + ((_746 * _749) / _758)) * 4.3982296f) * exp2((((_878 * _878) * -0.5f) / ((_861 * _861) + _792)) * 1.442695f)) + ((((_734.x + _712) * 0.25f) - _712) * 6.2831855f)) * _913;
        _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_885 * _885) * -0.5f) / ((_862 * _862) + _792)) * 1.442695f)) + ((((_737.x + _713) * 0.25f) - _713) * 6.2831855f)) * _913;
        if (!(_491 == 67)) {
          _921 = max(0.1f, _567);
        } else {
          _921 = 1.0f;
        }
        _935 = _567;
        _936 = _568;
        _937 = _569;
        _938 = _570;
        _939 = _571;
        _940 = _491;
        _941 = max(0.01f, ((_921 * (_582 - _914)) + _914));
        _942 = max(0.01f, ((_921 * (_583 - _915)) + _915));
        _943 = max(0.01f, ((_921 * (_584 - _916)) + _916));
      } else {
        _561 = _524;
        _562 = _525;
        _563 = _374;
        _564 = _375;
        _565 = _376;
        _935 = _561;
        _936 = _562;
        _937 = _563;
        _938 = _564;
        _939 = _565;
        _940 = _491;
        _941 = 0.0f;
        _942 = 0.0f;
        _943 = 0.0f;
      }
    }
    _950 = -0.0f - min(0.0f, (-0.0f - _347));
    _951 = -0.0f - min(0.0f, (-0.0f - _348));
    _952 = -0.0f - min(0.0f, (-0.0f - _349));
    half2 _954 = __3__36__0__0__g_sceneAO.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    if ((uint)_940 > (uint)11) {
      _962 = ((uint)_940 < (uint)19);
      if (!((uint)_940 < (uint)20)) {
        _965 = _962;
        _968 = _965;
        _969 = (_940 == 107);
      } else {
        _968 = _962;
        _969 = true;
      }
    } else {
      if (!((uint)_940 > (uint)10)) {
        _965 = false;
        _968 = _965;
        _969 = (_940 == 107);
      } else {
        _968 = false;
        _969 = true;
      }
    }
    _974 = (_940 == 65);
    _975 = _974 || (_968 || ((_940 == 96) || _969));
    _978 = select(_975, float(_936), 0.0f);
    _980 = ((uint)(_940 & 24) > (uint)23);
    if (_980) {
      _982 = (_940 == 29);
      if (_982) {
        _987 = float(saturate(_278));
      } else {
        _987 = 0.0f;
      }
      _989 = (uint)((half)(_277 * 255.0h));
      if (_186) {
        _998 = select(((_989 & 128) != 0), 1.0f, 0.0f);
        _999 = (((float)((uint)((uint)(_989 & 127)))) * 0.007874016f);
      } else {
        _998 = 0.0f;
        _999 = 0.0f;
      }
      _1000 = half(_999);
      _1004 = (_1000 > 0.99902344h);
      _1009 = _1000;
      _1010 = (half)(select(((_940 == 24) || _982), 0.010002136f, _278));
      _1011 = (half)(select(_1004, 1.0f, _305));
      _1012 = (half)(select(_1004, 1.0f, _306));
      _1013 = (half)(select(_1004, 1.0f, _307));
      _1014 = _998;
      _1015 = _987;
    } else {
      _1009 = (half)(select(_975, 0.0f, _936));
      _1010 = _278;
      _1011 = _305;
      _1012 = _306;
      _1013 = _307;
      _1014 = 0.0f;
      _1015 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_118 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1011), float(_1012), float(_1013));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1011 = half(_rndx_fscColor.x);
      _1012 = half(_rndx_fscColor.y);
      _1013 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1016 = _940 & -2;
    _1017 = (_1016 == 66);
    _1018 = (_940 == 53);
    _1019 = _1018 || _1017;
    _1020 = -0.0f - _422;
    _1021 = -0.0f - _423;
    _1022 = -0.0f - _424;
    _1023 = dot(float3(_1020, _1021, _1022), float3(_374, _375, _376));
    if (_1019) {
      _1027 = abs(_1023);
    } else {
      _1027 = _1023;
    }
    _1028 = saturate(_1027);  // [sem: _1027_sat]
    _1029 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1030 = (_1029 == 0);
    if (_1030) {
      if ((uint)_118 > (uint)51) {
        if (!(((_116.x & 125) == 105) || ((uint)_118 < (uint)68))) {
          _1050 = (_118 == 98);
        } else {
          _1050 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              _1050 = (_118 == 98);
            } else {
              _1050 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              _1050 = (_118 == 98);
            } else {
              _1050 = true;
            }
          }
        } else {
          _1050 = (_118 == 98);
        }
      }
    } else {
      _1050 = true;
    }
    [branch]
    if (_980) {
      _1059 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1059 = _113.x;
    }
    _1087 = mad((_projToPrevProj[3].z), _1059, mad((_projToPrevProj[3].y), _380, ((_projToPrevProj[3].x) * _378))) + (_projToPrevProj[3].w);
    if (_1050) {
      _1094 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1100 = (_1094.x * 2.0f);
      _1101 = (_1094.y * 2.0f);
    } else {
      _1100 = (((mad((_projToPrevProj[0].z), _1059, mad((_projToPrevProj[0].y), _380, ((_projToPrevProj[0].x) * _378))) + (_projToPrevProj[0].w)) / _1087) - _378);
      _1101 = (((mad((_projToPrevProj[1].z), _1059, mad((_projToPrevProj[1].y), _380, ((_projToPrevProj[1].x) * _378))) + (_projToPrevProj[1].w)) / _1087) - _380);
    }
    _1105 = _nearFarProj.x / max(1e-07f, _1059);
    _1108 = (_1100 * 0.5f) + _110;
    _1109 = _111 - (_1101 * 0.5f);
    _1117 = select((((_1108 < 0.0f) || (_1108 > 1.0f)) || ((_1109 < 0.0f) || (_1109 > 1.0f))), 1.0f, 0.0f);
    _1123 = (_bufferSizeAndInvSize.x * _1108) + -0.5f;
    _1124 = (_bufferSizeAndInvSize.y * _1109) + -0.5f;
    _1127 = (int)(floor(_1123));
    _1128 = (int)(floor(_1124));
    _1129 = (float)((int)(_1127));
    _1130 = (float)((int)(_1128));
    _1135 = (_1129 + 0.5f) * _bufferSizeAndInvSize.z;
    _1136 = (_1130 + 0.5f) * _bufferSizeAndInvSize.w;
    _1139 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1135, _1136));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1162 = mad(((uint)((uint)(_1139.w)) >> 24), 16777216, mad(((uint)((uint)(_1139.z)) >> 24), 65536, mad(((uint)((uint)(_1139.y)) >> 24), 256, ((uint)((uint)(_1139.x)) >> 24))));
    if (_1030) {
      if ((uint)_118 > (uint)51) {
        if (!((_118 == 98) || (((_116.x & 125) == 105) || ((uint)_118 < (uint)68)))) {
          _1192 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1192 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              _1192 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1192 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              _1192 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1192 = 0.0f;
            }
          }
        } else {
          _1192 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1192 = 0.0f;
    }
    _1200 = _screenPercentage.x * 2.0f;
    _1201 = _1200 * abs(_110 + -0.5f);
    _1202 = _screenPercentage.y * 2.0f;
    _1203 = _1202 * abs(_111 + -0.5f);
    _1207 = sqrt(dot(float2(_1201, _1203), float2(_1201, _1203)) + 1.0f) * _1105;
    _1224 = _1200 * abs(_1108 + -0.5f);
    _1225 = _1202 * abs(_1109 + -0.5f);
    _1228 = sqrt(dot(float2(_1224, _1225), float2(_1224, _1225)) + 1.0f);
    _1243 = _365 || ((uint)((int)(_940) + (int)(-97)) < (uint)2);
    _1245 = _1105 * _1105;
    _1247 = (_1245 * select(_1243, 0.5f, 0.2f)) + 1.0f;
    _1251 = ((uint)((int)(_940) + (int)(-52)) < (uint)16);
    if (_1251) {
      _1270 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1270 = 50.0f;
    }
    _1278 = select(_1251, 0.0f, ((max(0.0f, (_1105 + -1.0f)) * 0.1f) * _temporalReprojectionParams.y));
    _1283 = max(0.0f, (abs(_1207 - (_1228 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1139.x & 16777215)))) * 5.960465e-08f))) - _1192))) - _1278));
    _1284 = max(0.0f, (abs(_1207 - (_1228 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1139.y & 16777215)))) * 5.960465e-08f))) - _1192))) - _1278));
    _1285 = max(0.0f, (abs(_1207 - (_1228 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1139.z & 16777215)))) * 5.960465e-08f))) - _1192))) - _1278));
    _1286 = max(0.0f, (abs(_1207 - (_1228 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1139.w & 16777215)))) * 5.960465e-08f))) - _1192))) - _1278));
    _1287 = _1283 * _1283;
    _1288 = _1284 * _1284;
    _1289 = _1285 * _1285;
    _1290 = _1286 * _1286;
    _1292 = (-1.442695f / ((_1245 * 0.1f) + 1.0f)) * select(_1243, 0.2f, _1270);
    _1305 = select((_1287 > _1247), 0.0f, exp2(_1287 * _1292));
    _1306 = select((_1288 > _1247), 0.0f, exp2(_1288 * _1292));
    _1307 = select((_1289 > _1247), 0.0f, exp2(_1289 * _1292));
    _1308 = select((_1290 > _1247), 0.0f, exp2(_1290 * _1292));
    if (!_980) {
      _1310 = _1162 & 127;
      _1311 = _1162 & 32512;
      _1312 = _1162 & 8323072;
      _1313 = _1162 & 2130706432;
      _1335 = ((uint)((int)(_1310) + (int)(-52)) < (uint)16);
      _1337 = ((uint)((uint)(_1162)) >> 8) & 127;
      _1339 = ((uint)((int)(_1337) + (int)(-52)) < (uint)16);
      _1341 = ((uint)((uint)(_1162)) >> 16) & 127;
      _1343 = ((uint)((int)(_1341) + (int)(-52)) < (uint)16);
      _1345 = ((uint)((uint)(_1162)) >> 24) & 127;
      _1347 = ((uint)((int)(_1345) + (int)(-52)) < (uint)16);
      _1360 = ((uint)((int)(_118) + (int)(-52)) < (uint)16);
      _1362 = (_1029 != 0) || _1360;
      _1371 = (_940 == 6);
      _1393 = ((uint)((int)(_940) + (int)(-105)) < (uint)3);
      _1451 = (_1305 * ((float)((bool)((_427 || ((_1310 != 53) && ((_1162 & 126) != 66))) && (!((_1362 ^ (((_1162 & 128) != 0) || _1335)) || ((_1371 ^ (_1310 == 6)) || ((_1360 ^ _1335) || (_1393 ^ ((_1310 == 107) || ((uint)((int)(_1310) + (int)(-105)) < (uint)2)))))))))));
      _1452 = (_1306 * ((float)((bool)((_427 || ((_1311 != 13568) && ((_1162 & 32256) != 16896))) && (!((_1362 ^ (((_1162 & 32768) != 0) || _1339)) || ((_1371 ^ (_1311 == 1536)) || ((_1360 ^ _1339) || (_1393 ^ (((_1162 & 32000) == 26880) || (_1311 == 27136)))))))))));
      _1453 = (_1307 * ((float)((bool)((_427 || ((_1312 != 3473408) && ((_1162 & 8257536) != 4325376))) && (!((_1362 ^ (((_1162 & 8388608) != 0) || _1343)) || ((_1371 ^ (_1312 == 393216)) || ((_1360 ^ _1343) || (_1393 ^ (((_1162 & 8192000) == 6881280) || (_1312 == 6946816)))))))))));
      _1454 = (_1308 * ((float)((bool)((_427 || ((_1313 != 889192448) && ((_1162 & 2113929216) != 1107296256))) && (!((_1362 ^ (((int)_1162 < (int)0) || _1347)) || ((_1371 ^ (_1313 == 100663296)) || ((_1360 ^ _1347) || (_1393 ^ (((_1162 & 2097152000) == 1761607680) || (_1313 == 1778384896)))))))))));
      _1455 = ((int)(uint)((int)(((_1313 == 671088640) || ((uint)((int)(_1345) + (int)(-12)) < (uint)9)) || (((_1312 == 2621440) || ((uint)((int)(_1341) + (int)(-12)) < (uint)9)) || (((_1310 == 40) || ((uint)((int)(_1310) + (int)(-12)) < (uint)9)) || ((_1311 == 10240) || ((uint)((int)(_1337) + (int)(-12)) < (uint)9)))))));
    } else {
      _1451 = _1305;
      _1452 = _1306;
      _1453 = _1307;
      _1454 = _1308;
      _1455 = 0;
    }
    _1457 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1135, _1136));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1476 = min(1.0f, ((((float)((uint)((uint)(_1457.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1477 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1478 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1480 = rsqrt(dot(float3(_1476, _1477, _1478), float3(_1476, _1477, _1478)));  // [sem: invLength]
    _1485 = saturate(dot(float3(_374, _375, _376), float3((_1480 * _1476), (_1480 * _1477), (_1480 * _1478))));  // [sem: expr_sat]
    _1500 = min(1.0f, ((((float)((uint)((uint)(_1457.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1501 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1502 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1504 = rsqrt(dot(float3(_1500, _1501, _1502), float3(_1500, _1501, _1502)));  // [sem: invLength]
    _1509 = saturate(dot(float3(_374, _375, _376), float3((_1504 * _1500), (_1504 * _1501), (_1504 * _1502))));  // [sem: expr_sat]
    _1524 = min(1.0f, ((((float)((uint)((uint)(_1457.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1525 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1526 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1528 = rsqrt(dot(float3(_1524, _1525, _1526), float3(_1524, _1525, _1526)));  // [sem: invLength]
    _1533 = saturate(dot(float3(_374, _375, _376), float3((_1528 * _1524), (_1528 * _1525), (_1528 * _1526))));  // [sem: expr_sat]
    _1548 = min(1.0f, ((((float)((uint)((uint)(_1457.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1549 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1550 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1457.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1552 = rsqrt(dot(float3(_1548, _1549, _1550), float3(_1548, _1549, _1550)));  // [sem: invLength]
    _1557 = saturate(dot(float3(_374, _375, _376), float3((_1552 * _1548), (_1552 * _1549), (_1552 * _1550))));  // [sem: expr_sat]
    _1560 = select((_1018 || (_1017 || _1243)), 0.01f, 1.0f);
    _1577 = _1123 - _1129;
    _1578 = _1124 - _1130;
    _1579 = 1.0f - _1577;
    _1580 = 1.0f - _1578;
    _1585 = (_1579 * _1578) * _1451;
    _1587 = (_1578 * _1577) * _1452;
    _1589 = (_1580 * _1577) * _1453;
    _1591 = (_1580 * _1579) * _1454;
    _1593 = saturate(select(_980, 1.0f, (pow(_1533, _1560))) * _1585);  // [sem: expr_sat]
    _1594 = saturate(select(_980, 1.0f, (pow(_1557, _1560))) * _1587);  // [sem: expr_sat]
    _1595 = saturate(select(_980, 1.0f, (pow(_1509, _1560))) * _1589);  // [sem: expr_sat]
    _1596 = saturate(select(_980, 1.0f, (pow(_1485, _1560))) * _1591);  // [sem: expr_sat]
    _1599 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1600 = WaveReadLaneFirst(_1599);
    [branch]
    if (!(_1600 == 0)) {
      _1608 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _1610 = (uint)((uint)(_1608)) >> 2;
      if (!(_1608 == 0)) {
        _1618 = max((saturate(dot(float3(_950, _951, _952), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1117);
        _1619 = _1610;
      } else {
        _1618 = _1117;
        _1619 = _1610;
      }
    } else {
      _1618 = _1117;
      _1619 = 0;
    }
    // [sem: expr_sat]
    _1629 = saturate(max(_1618, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _1630 = (uint)((uint)(_1128)) + (uint)(1);
    half4 _1632 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1127, _1630, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1637 = (uint)((uint)(_1127)) + (uint)(1);
    half4 _1638 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1637, _1630, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1643 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1637, _1128, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1648 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1127, _1128, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1653 = dot(float4(_1593, _1594, _1595, _1596), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1662 = saturate(dot(float4(_1593, _1594, _1595, _1596), float4(float(_1632.w), float(_1638.w), float(_1643.w), float(_1648.w))) * (1.0f / max(1.0f, _1653)));
    _1667 = sqrt((_1101 * _1101) + (_1100 * _1100)) * 50.0f;
    if (_1251) {
      _1676 = saturate(1.0f - _1667);  // [sem: expr_sat]
    } else {
      _1676 = (1.0f - (saturate(_1667) * 0.5f));  // [sem: expr_sat]
    }
    _1680 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _1681 = (_940 == 24);
    _1682 = select(_1681, 1.0f, _1662);
    _1685 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1690 = saturate(_1685.w);  // [sem: expr_sat]
    _1692 = 1.0f / max(1e-06f, _1653);
    _1694 = _1692 * _1593;
    _1695 = _1692 * _1594;
    _1696 = _1692 * _1595;
    _1697 = _1692 * _1596;
    if (!((_1692 * _1653) == 0.0f)) {
      // [sem: expr_sat]
      _1715 = saturate(saturate(max(_1629, (1.0f / ((min(31.0f, ((_1676 * 15.0f) * _1680)) * saturate((_1682 * _1682) * 4.0f)) + 1.0f))) + _renderParams.z));
    } else {
      _1715 = 1.0f;  // [sem: expr_sat]
    }
    _1757 = 1.0f / _exposure4.x;
    _1774 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1697 * float(_1648.x)) + ((_1696 * float(_1643.x)) + ((_1694 * float(_1632.x)) + (_1695 * float(_1638.x))))))) * _exposure4.y)))));
    _1775 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1697 * float(_1648.y)) + ((_1696 * float(_1643.y)) + ((_1694 * float(_1632.y)) + (_1695 * float(_1638.y))))))) * _exposure4.y)))));
    _1776 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1697 * float(_1648.z)) + ((_1696 * float(_1643.z)) + ((_1694 * float(_1632.z)) + (_1695 * float(_1638.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1017) {
        _1807 = _1774;
        _1808 = _1775;
        _1809 = _1776;
        _1810 = _1715;
        _1814 = _1807;
        _1815 = _1808;
        _1816 = _1809;
        _1817 = _1810;
        _1818 = saturate(_1662 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1018) {
          _1781 = dot(float3(_1774, _1775, _1776), float3(0.212671f, 0.71516f, 0.072169f));
          _1797 = ((min(_1781, _1685.y) / max(1e-06f, _1781)) * _1690) + saturate(1.0f - _1690);
          _1802 = saturate(((_1690 * 0.5f) * saturate(((_1685.x - _1781) * 2.0f) / max(1e-06f, _1685.x))) + _1715);  // [sem: expr_sat]
          _1803 = (_1797 * _1774);
          _1804 = (_1797 * _1775);
          _1805 = (_1797 * _1776);
        } else {
          _1802 = _1715;  // [sem: expr_sat]
          _1803 = _1774;
          _1804 = _1775;
          _1805 = _1776;
        }
        if (!_1681) {
          _1807 = _1803;
          _1808 = _1804;
          _1809 = _1805;
          _1810 = _1802;
          _1814 = _1807;
          _1815 = _1808;
          _1816 = _1809;
          _1817 = _1810;
          _1818 = saturate(_1662 + 0.0625f);  // [sem: expr_sat]
        } else {
          _1814 = _1803;
          _1815 = _1804;
          _1816 = _1805;
          _1817 = _1802;
          _1818 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _1802 = _1715;  // [sem: expr_sat]
      _1803 = _1774;
      _1804 = _1775;
      _1805 = _1776;
      if (!_1681) {
        _1807 = _1803;
        _1808 = _1804;
        _1809 = _1805;
        _1810 = _1802;
        _1814 = _1807;
        _1815 = _1808;
        _1816 = _1809;
        _1817 = _1810;
        _1818 = saturate(_1662 + 0.0625f);  // [sem: expr_sat]
      } else {
        _1814 = _1803;
        _1815 = _1804;
        _1816 = _1805;
        _1817 = _1802;
        _1818 = 0.0f;  // [sem: expr_sat]
      }
    }
    _1825 = (_1817 * (_950 - _1814)) + _1814;
    _1826 = (_1817 * (_951 - _1815)) + _1815;
    _1827 = (_1817 * (_952 - _1816)) + _1816;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_1825)), (half)(half(_1826)), (half)(half(_1827)), (half)(half(_1818)));
    _1834 = float(_1011);
    _1835 = float(_1012);
    _1836 = float(_1013);
    if (_940 == 52) {
      _1843 = saturate(((_1835 + _1834) + _1836) * 1.2f);  // [sem: expr_sat]
    } else {
      _1843 = 1.0f;  // [sem: expr_sat]
    }
    _1844 = float(_1009);
    _1850 = (0.7f / min(max(max(max(_1834, _1835), _1836), 0.01f), 0.7f)) * _1843;
    _1860 = (((_1850 * _1834) + -0.04f) * _1844) + 0.04f;
    _1861 = (((_1850 * _1835) + -0.04f) * _1844) + 0.04f;
    _1862 = (((_1850 * _1836) + -0.04f) * _1844) + 0.04f;
    _1864 = select(_980, 1.0f, float(_954.y));
    if (!_980) {
      _1869 = (half)(saturate((half)(1.0h - (half)(_954.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1869 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1870 = float(_1869);
    _1874 = (_940 == 98) || (_1016 == 96);
    if (!_1874) {
      bool __branch_chain_1875;
      if ((uint)((int)(_940) + (int)(-105)) < (uint)2) {
        _1882 = _186;
        __branch_chain_1875 = true;
      } else {
        if (!((uint)((int)(_940) + (int)(-11)) < (uint)9)) {
          _1882 = false;
          __branch_chain_1875 = true;
        } else {
          _1925 = 0.0h;
          _1926 = _940;
          _1927 = 0.0f;
          _1928 = 0.0f;
          _1929 = 0.0f;
          __branch_chain_1875 = false;
        }
      }
      if (__branch_chain_1875) {
        _1884 = (_940 == 107) || _1882;
        _1887 = select(_1884, 0.0f, _1009);
        if (_1884 || (!_974)) {
          if (!(_940 == 33)) {
            if (_940 == 54) {
              if (!((((int)((uint)((_447 * 255.0f) + 0.5f))) & 112) == 0)) {
                _1910 = (uint)((_447 * 255.0f) + 0.5f);
                _1912 = ((uint)((uint)(_1910)) >> 4) & 7;
                if (!(_1912 == 0)) {
                  _1919 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1912) + (int)(1)))];
                  _1925 = _1887;
                  _1926 = _940;
                  _1927 = min((1.0f - _1919.y), _1919.x);
                  _1928 = (((float)((uint)((uint)(_1910 & 15)))) * 0.06666667f);
                  _1929 = _1919.x;
                } else {
                  _1925 = _1887;
                  _1926 = _940;
                  _1927 = 0.0f;
                  _1928 = 0.0f;
                  _1929 = 0.0f;
                }
              } else {
                _1925 = _1887;
                _1926 = 52;
                _1927 = 0.0f;
                _1928 = 0.0f;
                _1929 = 0.0f;
              }
            } else {
              if (_940 == 55) {
                _1925 = _1887;
                _1926 = select(((((int)((uint)((_447 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _1927 = 0.0f;
                _1928 = 0.0f;
                _1929 = 0.0f;
              } else {
                _1925 = _1887;
                _1926 = _940;
                _1927 = 0.0f;
                _1928 = 0.0f;
                _1929 = 0.0f;
              }
            }
          } else {
            _1910 = (uint)((_447 * 255.0f) + 0.5f);
            _1912 = ((uint)((uint)(_1910)) >> 4) & 7;
            if (!(_1912 == 0)) {
              _1919 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1912) + (int)(1)))];
              _1925 = _1887;
              _1926 = _940;
              _1927 = min((1.0f - _1919.y), _1919.x);
              _1928 = (((float)((uint)((uint)(_1910 & 15)))) * 0.06666667f);
              _1929 = _1919.x;
            } else {
              _1925 = _1887;
              _1926 = _940;
              _1927 = 0.0f;
              _1928 = 0.0f;
              _1929 = 0.0f;
            }
          }
        } else {
          _1925 = 0.0h;
          _1926 = 65;
          _1927 = 0.0f;
          _1928 = 0.0f;
          _1929 = 0.0f;
        }
      }
    } else {
      _1925 = 0.0h;
      _1926 = _940;
      _1927 = 0.0f;
      _1928 = 0.0f;
      _1929 = 0.0f;
    }
    _1930 = float(_1010);
    _1931 = max(0.1f, _1930);
    _1935 = (_419 * _419) + (_417 * _417);
    _1938 = sqrt(_1935 + (_418 * _418)) * 2.0f;
    [branch]
    if (_1010 < 0.099975586h) {
      _1947 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _1947 = min(1000.0f, _1938);
    }
    _1951 = _nearFarProj.x / (_1947 + _122);
    _1969 = mad((_projToPrevProj[0].y), _380, ((_projToPrevProj[0].x) * _378));
    _1973 = mad((_projToPrevProj[1].y), _380, ((_projToPrevProj[1].x) * _378));
    _1977 = mad((_projToPrevProj[3].y), _380, ((_projToPrevProj[3].x) * _378));
    _1979 = mad((_projToPrevProj[3].z), _1951, _1977) + (_projToPrevProj[3].w);
    _1987 = mad((_projToPrevProj[3].z), _113.x, _1977) + (_projToPrevProj[3].w);
    _1988 = (mad((_projToPrevProj[0].z), _113.x, _1969) + (_projToPrevProj[0].w)) / _1987;
    _1989 = (mad((_projToPrevProj[1].z), _113.x, _1973) + (_projToPrevProj[1].w)) / _1987;
    _1990 = _1988 - _378;
    _1991 = _1989 - _380;
    _1992 = ((mad((_projToPrevProj[0].z), _1951, _1969) + (_projToPrevProj[0].w)) / _1979) - _1988;
    _1993 = ((mad((_projToPrevProj[1].z), _1951, _1973) + (_projToPrevProj[1].w)) / _1979) - _1989;
    _2002 = _1926 & -2;
    _2005 = (_1926 == 29);
    _2007 = select((_2005 || ((_2002 == 24) || (_renderParams.y > 0.0f))), 1.0f, _1864);
    _2008 = _2007 * _351.x;
    _2009 = _2007 * _351.y;
    _2010 = _2007 * _351.z;
    _2011 = float(_1925);
    _2016 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2042 = saturate(saturate(1.0f - (((_2011 * _122) / max(0.001f, _1028)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2016 * 0.075f)) + max(0.02f, _1930)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2011) * 0.75f)));
    if (_1926 == 64) {
      _2051 = ((saturate(_122 * 0.25f) * (_2042 + -0.39990234f)) + 0.39990234f);
    } else {
      _2051 = _2042;
    }
    _2053 = (_2016 * 16.0f) + 16.0f;
    _2059 = select((_2016 > 1.0f), 0.0f, saturate((1.0f / _2053) * (_122 - _2053)));
    if (_1926 == 105) {
      _2070 = 1.0f;
      _2074 = select((_1926 == 65), 0.0f, _2070);
    } else {
      if (!((uint)(_1926 & 24) > (uint)23)) {
        _2070 = select((_1926 == 107), 1.0f, ((_2059 + _2051) - (_2059 * _2051)));
        _2074 = select((_1926 == 65), 0.0f, _2070);
      } else {
        _2074 = 0.0f;
      }
    }
    _2080 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2084 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2074) * _2080)) * saturate(sqrt((_1993 * _1993) + (_1992 * _1992)));
    if ((uint)_1926 > (uint)51) {
      if ((uint)_1926 < (uint)68) {
        if ((_1926 == 53) || (_2002 == 66)) {
          _2098 = max(0.9f, _1931);
        } else {
          _2098 = _1931;
        }
      } else {
        _2098 = _1931;
      }
    } else {
      if (_2002 == 66) {
        _2098 = max(0.9f, _1931);
      } else {
        _2098 = _1931;
      }
    }
    _2099 = _2098 * _2098;
    _2100 = _2099 * _2099;
    _2113 = (((_2100 * _1533) - _1533) * _1533) + 1.0f;
    _2114 = (((_2100 * _1557) - _1557) * _1557) + 1.0f;
    _2115 = (((_2100 * _1509) - _1509) * _1509) + 1.0f;
    _2116 = (((_2100 * _1485) - _1485) * _1485) + 1.0f;
    _2133 = select(_2005, 1.0f, saturate((_2100 / (_2113 * _2113)) * _1533));
    _2134 = select(_2005, 1.0f, saturate((_2100 / (_2114 * _2114)) * _1557));
    _2135 = select(_2005, 1.0f, saturate((_2100 / (_2115 * _2115)) * _1509));
    _2136 = select(_2005, 1.0f, saturate((_2100 / (_2116 * _2116)) * _1485));
    _2156 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1637, _1630, 0))).x) * saturate(_1587)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1127, _1630, 0))).x) * saturate(_1585))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1637, _1128, 0))).x) * saturate(_1589))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1127, _1128, 0))).x) * saturate(_1591));
    _2172 = exp2(log2(saturate(max(((1.0f - _1931) * 0.75f), (1.0f - _1028)))) * 0.1f);
    _2174 = (_1931 * _1931) + 1.001f;
    _2190 = select(_2005, 1.0f, saturate((_1680 * _1680) * exp2(((((_2084 * 40.0f) * ((_2172 + _2174) / (_2174 - _2172))) + 1.0f) * 0.5f) * log2(saturate(_1931 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_1926)) + (uint)(-12))) < (uint)9) || ((_1455 != 0) || (_1926 == 40))) {
      _2204 = ((saturate(_122 * 0.005f) * (_2190 + -1.0f)) + 1.0f);
      _2205 = false;
      _2206 = max(0.25f, _2156);
    } else {
      _2204 = _2190;
      _2205 = true;
      _2206 = _2156;
    }
    _2207 = _1100 - _1990;
    _2208 = _1101 - _1991;
    _2210 = ((uint)((int)((uint)((uint)(_1926)) + (uint)(-52))) < (uint)16);
    if (_2210 || (_1050 && _2205)) {
      _2223 = (31.0f - (saturate(sqrt((_2208 * _2208) + (_2207 * _2207)) * 200.0f) * 24.0f));
    } else {
      _2223 = 63.0f;
    }
    _2228 = (_1931 * 3.0f) * saturate(1.0f - (_2084 * 20.0f));
    if (_2210) {
      _2232 = max(3.0f, _2228);
    } else {
      _2232 = _2228;
    }
    if (_renderParams.z > 0.0f) {
      _2249 = saturate((_2084 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2249 = 0.0f;  // [sem: expr_sat]
    }
    _2250 = max(max(saturate(_1629), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2232, ((_2206 * _2204) * _2223)) + 1.0f)))))), _2249);
    _2252 = ((uint)(_1926 & 24) > (uint)23);
    [branch]
    if (_2252) {
      _2263 = (_bufferSizeAndInvSize.x * ((_1990 * 0.5f) + _110)) + -0.5f;
      _2264 = (_bufferSizeAndInvSize.y * (_111 - (_1991 * 0.5f))) + -0.5f;
      _2267 = (int)(floor(_2263));
      _2268 = (int)(floor(_2264));
      _2269 = (float)((int)(_2267));
      _2270 = (float)((int)(_2268));
      _2271 = _2263 - _2269;
      _2272 = _2264 - _2270;
      _2273 = 1.0f - _2271;
      _2274 = 1.0f - _2272;
      _2275 = _2274 * _2273;
      _2276 = _2274 * _2271;
      _2277 = _2273 * _2272;
      _2278 = _2272 * _2271;
      [branch]
      if (_2005) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2300 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2269 + 0.5f) * _bufferSizeAndInvSize.z), ((_2270 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2307 = mad(_2300.w, 16777216, mad(_2300.z, 65536, mad(_2300.y, 256, _2300.x)));
        // [sem: expr_sat]
        _2336 = saturate(((float)((bool)(((uint)(_2307 & 24) > (uint)23) && ((_2307 & 127) != 24)))) * saturate((_2133 * _1451) * _2277));
        // [sem: expr_sat]
        _2337 = saturate(((float)((bool)(((uint)(_2307 & 6144) > (uint)5888) && ((_2307 & 32512) != 6144)))) * saturate((_2134 * _1452) * _2278));
        // [sem: expr_sat]
        _2338 = saturate(((float)((bool)(((uint)(_2307 & 1572864) > (uint)1507328) && ((_2307 & 8323072) != 1572864)))) * saturate((_2135 * _1453) * _2276));
        // [sem: expr_sat]
        _2339 = saturate(((float)((bool)(((uint)(_2307 & 402653184) > (uint)385875968) && ((_2307 & 2130706432) != 402653184)))) * saturate((_2136 * _1454) * _2275));
        _2364 = max(saturate(min(max(((_1015 / (((_122 * _122) * 0.005f) + 1.0f)) + (_2084 * 500.0f)), 0.03125f), 0.5f) + _2250), saturate(1.0f - dot(float4(_2336, _2337, _2338, _2339), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2365 = _2267;
        _2366 = _2268;
        _2367 = _2336;  // [sem: expr_sat]
        _2368 = _2337;  // [sem: expr_sat]
        _2369 = _2338;  // [sem: expr_sat]
        _2370 = _2339;  // [sem: expr_sat]
      } else {
        _2364 = (saturate((sqrt((_1991 * _1991) + (_1990 * _1990)) * 50.0f) + 0.125f) * 0.875f);
        _2365 = _2267;
        _2366 = _2268;
        _2367 = _2277;  // [sem: expr_sat]
        _2368 = _2278;  // [sem: expr_sat]
        _2369 = _2276;  // [sem: expr_sat]
        _2370 = _2275;  // [sem: expr_sat]
      }
    } else {
      _2364 = _2250;
      _2365 = _1127;
      _2366 = _1128;
      _2367 = saturate(_2133 * _1585);  // [sem: expr_sat]
      _2368 = saturate(_2134 * _1587);  // [sem: expr_sat]
      _2369 = saturate(_2135 * _1589);  // [sem: expr_sat]
      _2370 = saturate(_2136 * _1591);  // [sem: expr_sat]
    }
    _2371 = (uint)((uint)(_2366)) + (uint)(1);
    half4 _2373 = __3__36__0__0__g_specularResultPrev.Load(int3(_2365, _2371, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2386 = (uint)((uint)(_2365)) + (uint)(1);
    half4 _2387 = __3__36__0__0__g_specularResultPrev.Load(int3(_2386, _2371, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _2404 = __3__36__0__0__g_specularResultPrev.Load(int3(_2386, _2366, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _2421 = __3__36__0__0__g_specularResultPrev.Load(int3(_2365, _2366, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2450 = 1.0f / max(((_2080 * 0.000999f) + 1e-06f), dot(float4(_2367, _2368, _2369, _2370), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2452 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2373.x) * _2367) + (float(_2387.x) * _2368)) + (float(_2404.x) * _2369)) + (float(_2421.x) * _2370)))) * _2450);
    _2454 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2373.y) * _2367) + (float(_2387.y) * _2368)) + (float(_2404.y) * _2369)) + (float(_2421.y) * _2370)))) * _2450);
    _2456 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2373.z) * _2367) + (float(_2387.z) * _2368)) + (float(_2404.z) * _2369)) + (float(_2421.z) * _2370)))) * _2450);
    _2457 = _2450 * min(0.0f, (-0.0f - ((((float(_2373.w) * _2367) + (float(_2387.w) * _2368)) + (float(_2404.w) * _2369)) + (float(_2421.w) * _2370))));
    _2466 = max(_2364, select(_2210, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1864) - _1870) * 2.0f))) * 0.25f)));
    if ((_1926 != 53) && ((_2002 != 66) && (_renderParams.y == 0.0f))) {
      _2473 = dot(float3(_2452, _2454, _2456), float3(0.212671f, 0.71516f, 0.072169f));
      _2474 = dot(float3(_2008, _2009, _2010), float3(0.212671f, 0.71516f, 0.072169f));
      _2476 = 1.0f / max(1e-06f, _2474);
      _2483 = ((min(_2473, _1685.z) / max(1e-09f, _2473)) * _1690) + saturate(1.0f - _1690);
      _2515 = max(max(max(_2466, ((_1690 * 0.5f) * saturate((((_1930 * 1000.0f) * _2084) * ((float(1.0h / ((half)(8.0h - ((half)(_1010 * 7.0h))))) * _1685.z) - _2473)) / max(1e-06f, _1685.z)))), (saturate(((_2473 - _2474) * _2084) * _2476) * 0.875f)), (saturate((_2473 - (_2474 * 4.0f)) * _2476) * 0.25f));
      _2516 = (_2483 * _2452);
      _2517 = (_2483 * _2454);
      _2518 = (_2483 * _2456);
    } else {
      _2515 = _2466;
      _2516 = _2452;
      _2517 = _2454;
      _2518 = _2456;
    }
    _2526 = saturate(max(min(0.875f, _2515), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _2527 = _2516 * _exposure4.y;
    _2528 = _2517 * _exposure4.y;
    _2529 = _2518 * _exposure4.y;
    _2542 = ((max(0.001f, _1870) + _2457) * _2526) - _2457;
    _2552 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2526 * (_2008 - _2527)) + _2527))));
    _2553 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2526 * (_2009 - _2528)) + _2528))));
    _2554 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2526 * (_2010 - _2529)) + _2529))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_2552)), (half)(half(_2553)), (half)(half(_2554)), (half)(half(_2542)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2206 * 0.984375f) + 0.015625f);
    _2564 = select(_2252, 0.0f, _2542);
    _2569 = float(half(lerp(_2564, 1.0f, _1930)));
    _2570 = (_2002 == 64);
    _2572 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_2570)) & _2572) == 0) {
      _2589 = saturate(exp2((_2569 * _2569) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2589 = select((_cavityParams.z > 0.0f), select(_187, 0.0f, _446), 1.0f);  // [sem: expr_sat]
    }
    _2592 = (_cavityParams.x == 0.0f);
    _2593 = select(_2592, 1.0f, _2589);
    _2594 = float(_205);
    _2595 = float(_206);
    _2596 = float(_207);
    if (_2570) {
      _2602 = (_2593 * _1860);
      _2603 = (_2593 * _1861);
      _2604 = (_2593 * _1862);
    } else {
      _2602 = _1860;
      _2603 = _1861;
      _2604 = _1862;
    }
    _2606 = _1834 * 0.875f;
    _2607 = _1835 * 0.875f;
    _2608 = _1836 * 0.875f;
    if (!(_1926 == 37)) {
      _2610 = (_1926 == 55);
      _2611 = select(_2610, _2606, _2602);
      _2612 = select(_2610, _2607, _2603);
      _2613 = select(_2610, _2608, _2604);
      if ((_1926 == 53) || (_2002 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2628 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_937, _938, _939), float3(_422, _423, _424)))))), (1.0f - max(0.75f, (_2569 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2634 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1028), (1.0f - _2569)), 0.0f);
        _2641 = ((_2634.x - _2628.x) * _935) + _2628.x;
        _2642 = ((_2634.y - _2628.y) * _935) + _2628.y;
        _2644 = (_2641 * 0.01f) + _2642;
        _2811 = _2641;
        _2812 = _2642;
        _2813 = _2644;
        _2814 = _2644;
        _2815 = _2644;
      } else {
        if ((uint)((int)((uint)((uint)(_1926)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2595) > 0.99f)) {
            _2652 = -0.0f - _2596;
            _2654 = rsqrt(dot(float3(_2652, 0.0f, _2594), float3(_2652, 0.0f, _2594)));  // [sem: invLength]
            _2658 = (_2654 * _2652);
            _2659 = (_2654 * _2594);
          } else {
            _2658 = 1.0f;
            _2659 = 0.0f;
          }
          _2661 = -0.0f - (_2595 * _2659);
          _2664 = (_2659 * _2594) - (_2658 * _2596);
          _2665 = _2658 * _2595;
          _2667 = rsqrt(dot(float3(_2661, _2664, _2665), float3(_2661, _2664, _2665)));  // [sem: invLength]
          _2675 = _viewPos.x + _417;
          _2676 = _viewPos.y + _418;
          _2677 = _viewPos.z + _419;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2682 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2658, 0.0f, _2659), float3(_2675, _2676, _2677)), dot(float3((_2667 * _2661), (_2664 * _2667), (_2667 * _2665)), float3(_2675, _2676, _2677))), 0.0f);
          _2686 = _2682.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2687 = _2682.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2688 = _2682.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2690 = rsqrt(dot(float3(_2686, _2687, _2688), float3(_2686, _2687, _2688)));  // [sem: invLength]
          _2694 = (_2686 * _2690) + _374;
          _2695 = (_2687 * _2690) + _375;
          _2696 = (_2688 * _2690) + _376;
          _2698 = rsqrt(dot(float3(_2694, _2695, _2696), float3(_2694, _2695, _2696)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2711 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1028), (1.0f - _2569)), 0.0f);
          _2718 = _2711.y + (exp2(log2(saturate(dot(float3(_1020, _1021, _1022), float3((_2694 * _2698), (_2695 * _2698), (_2696 * _2698))))) * 32.0f) * 2.5f);
          _2811 = _2711.x;
          _2812 = _2711.y;
          _2813 = (_2718 + (_2711.x * _2611));
          _2814 = (_2718 + (_2711.x * _2612));
          _2815 = (_2718 + (_2711.x * _2613));
        } else {
          _2723 = _2611;
          _2724 = _2612;
          _2725 = _2613;
          if (_2570) {
            if (_1926 == 65) {
              _2794 = _2723;
              _2795 = _2724;
              _2796 = _2725;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2801 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1028), (1.0f - _2569)), 0.0f);
              _2811 = _2801.x;
              _2812 = _2801.y;
              _2813 = ((_2801.x * _2794) + _2801.y);
              _2814 = ((_2801.x * _2795) + _2801.y);
              _2815 = ((_2801.x * _2796) + _2801.y);
            } else {
              _2731 = min(0.99f, _1028);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2736 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2731, saturate(1.0f - (_2569 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _2741 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2731, saturate(1.0f - (_2569 * 0.47998047f))), 0.0f);
              _2745 = (_2741.x + _2736.x) * 0.5f;
              _2747 = (_2741.y + _2736.y) * 0.5f;
              _2811 = _2745;
              _2812 = _2747;
              _2813 = ((_2745 * _2723) + _2747);
              _2814 = ((_2745 * _2724) + _2747);
              _2815 = ((_2745 * _2725) + _2747);
            }
          } else {
            if ((_1926 == 33) || (_1926 == 54)) {
              _2764 = max(dot(float3(_1834, _1835, _1836), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _2768 = sqrt(_1834) - _2764;
              _2769 = sqrt(_1835) - _2764;
              _2770 = sqrt(_1836) - _2764;
              _2777 = saturate(1.0f - (pow(_1028, 4.0f)));  // [sem: expr_sat]
              _2794 = ((((_2768 * _1927) + _2764) + (_2777 * (_2768 * (_1929 - _1927)))) * _1928);
              _2795 = ((((_2769 * _1927) + _2764) + ((_2769 * (_1929 - _1927)) * _2777)) * _1928);
              _2796 = ((((_2770 * _1927) + _2764) + ((_2770 * (_1929 - _1927)) * _2777)) * _1928);
            } else {
              _2794 = _2723;
              _2795 = _2724;
              _2796 = _2725;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _2801 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1028), (1.0f - _2569)), 0.0f);
            _2811 = _2801.x;
            _2812 = _2801.y;
            _2813 = ((_2801.x * _2794) + _2801.y);
            _2814 = ((_2801.x * _2795) + _2801.y);
            _2815 = ((_2801.x * _2796) + _2801.y);
          }
        }
      }
    } else {
      _2723 = _2606;
      _2724 = _2607;
      _2725 = _2608;
      if (_2570) {
        if (_1926 == 65) {
          _2794 = _2723;
          _2795 = _2724;
          _2796 = _2725;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2801 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1028), (1.0f - _2569)), 0.0f);
          _2811 = _2801.x;
          _2812 = _2801.y;
          _2813 = ((_2801.x * _2794) + _2801.y);
          _2814 = ((_2801.x * _2795) + _2801.y);
          _2815 = ((_2801.x * _2796) + _2801.y);
        } else {
          _2731 = min(0.99f, _1028);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2736 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2731, saturate(1.0f - (_2569 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2741 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2731, saturate(1.0f - (_2569 * 0.47998047f))), 0.0f);
          _2745 = (_2741.x + _2736.x) * 0.5f;
          _2747 = (_2741.y + _2736.y) * 0.5f;
          _2811 = _2745;
          _2812 = _2747;
          _2813 = ((_2745 * _2723) + _2747);
          _2814 = ((_2745 * _2724) + _2747);
          _2815 = ((_2745 * _2725) + _2747);
        }
      } else {
        if ((_1926 == 33) || (_1926 == 54)) {
          _2764 = max(dot(float3(_1834, _1835, _1836), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2768 = sqrt(_1834) - _2764;
          _2769 = sqrt(_1835) - _2764;
          _2770 = sqrt(_1836) - _2764;
          _2777 = saturate(1.0f - (pow(_1028, 4.0f)));  // [sem: expr_sat]
          _2794 = ((((_2768 * _1927) + _2764) + (_2777 * (_2768 * (_1929 - _1927)))) * _1928);
          _2795 = ((((_2769 * _1927) + _2764) + ((_2769 * (_1929 - _1927)) * _2777)) * _1928);
          _2796 = ((((_2770 * _1927) + _2764) + ((_2770 * (_1929 - _1927)) * _2777)) * _1928);
        } else {
          _2794 = _2723;
          _2795 = _2724;
          _2796 = _2725;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2801 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1028), (1.0f - _2569)), 0.0f);
        _2811 = _2801.x;
        _2812 = _2801.y;
        _2813 = ((_2801.x * _2794) + _2801.y);
        _2814 = ((_2801.x * _2795) + _2801.y);
        _2815 = ((_2801.x * _2796) + _2801.y);
      }
    }
    _2818 = select((_2570 || _2252), 1.0f, _2593) * _1757;
    _2825 = _1825 * _1757;
    _2826 = _1826 * _1757;
    _2827 = _1827 * _1757;
    if (_1251 || _980) {
      _3086 = _1009;
      _3087 = _1010;
      _3088 = _1011;
      _3089 = _1012;
      _3090 = _1013;
      _3091 = _2564;
      if (_1019) {
        _3097 = _3091;
        _3098 = _3088;
        _3099 = _3089;
        _3100 = _3090;
        _3101 = _3087;
        _3102 = _3086;
        _3103 = 0.0f;
        _3104 = 0.0f;
        _3105 = 0.0f;
        _3106 = (_2825 * _941);
        _3107 = (_2826 * _942);
        _3108 = (_2827 * _943);
      } else {
        _3097 = _3091;
        _3098 = _3088;
        _3099 = _3089;
        _3100 = _3090;
        _3101 = _3087;
        _3102 = _3086;
        _3103 = _2825;
        _3104 = _2826;
        _3105 = _2827;
        _3106 = 0.0f;
        _3107 = 0.0f;
        _3108 = 0.0f;
      }
    } else {
      if (!((_940 == 6) || ((_1016 == 106) || (((uint)((int)(_940) + (int)(-27)) < (uint)2) || ((_940 == 105) || (_940 == 26)))))) {
        if (!(_940 == 7)) {
          _2848 = exp2(log2(_2564) * (saturate(_122 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2858 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_2842;
          if ((_940 == 15) || ((_1016 == 12) || ((_940 & -4) == 16))) {
            _2877 = false;
            _2878 = true;
            __branch_chain_2842 = true;
          } else {
            if (!((uint)_940 > (uint)10)) {
              _2877 = true;
              _2878 = false;
              __branch_chain_2842 = true;
            } else {
              if ((uint)_940 < (uint)20) {
                _2877 = false;
                _2878 = false;
                __branch_chain_2842 = true;
              } else {
                if (!(_940 == 97)) {
                  _2877 = (_940 != 107);
                  _2878 = false;
                  __branch_chain_2842 = true;
                } else {
                  _3075 = _1844;
                  _3076 = _1930;
                  _3077 = _1834;
                  _3078 = _1835;
                  _3079 = _1836;
                  __branch_chain_2842 = false;
                }
              }
            }
          }
          if (__branch_chain_2842) {
            if (_2858.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_2858.y < 1.0f) {
                  _2888 = (_940 == 36);
                  if (!_2888) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _2910 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _417) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _419) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _2916 = _2910.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2917 = _2910.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2918 = _2910.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2919 = _2910.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2916 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2917 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2918 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2919 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2926 = 1.0f - saturate(((_viewPos.y + _418) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_2926 <= 0.0f)) {
                    _2929 = saturate(_2848);  // [sem: _2848_sat]
                    _2942 = ((_2917 * 0.33951f) + (_2916 * 0.61312f)) + (_2918 * 0.04737f);
                    _2943 = ((_2917 * 0.91636f) + (_2916 * 0.0702f)) + (_2918 * 0.01345f);
                    _2944 = ((_2917 * 0.10958f) + (_2916 * 0.02062f)) + (_2918 * 0.8698f);
                    _2949 = select(_2878, 1.0f, ((float)((bool)(saturate(dot(float3(_374, _375, _376), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _2954 = 1.0f - _2858.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2888) {
                        _2985 = ((((_2954 * 10.0f) * _2919) * _2926) * _2929);
                        _2988 = _2942;
                        _2989 = _2943;
                        _2990 = _2944;
                        _2991 = saturate(_2985);  // [sem: _2985_sat]
                      } else {
                        _2965 = saturate(_2919 + -0.5f);  // [sem: expr_sat]
                        _2988 = _2942;
                        _2989 = _2943;
                        _2990 = _2944;
                        // [sem: _2985_sat]
                        _2991 = ((((_2965 * 2.0f) * max((_2949 * _2858.x), min((_2929 * ((_2858.x * 7.0f) + 3.0f)), (_2965 * 40.0f)))) + (((_2954 * 10.0f) * _2929) * saturate((0.5f - _2919) * 2.0f))) * _2926);
                      }
                    } else {
                      _2983 = ((_2926 * _2919) * _2858.x) * _2949;
                      if (_2888) {
                        _2985 = _2983;
                        _2988 = _2942;
                        _2989 = _2943;
                        _2990 = _2944;
                        _2991 = saturate(_2985);  // [sem: _2985_sat]
                      } else {
                        _2988 = _2942;
                        _2989 = _2943;
                        _2990 = _2944;
                        _2991 = _2983;  // [sem: _2985_sat]
                      }
                    }
                  } else {
                    _2988 = 0.0f;
                    _2989 = 0.0f;
                    _2990 = 0.0f;
                    _2991 = 0.0f;  // [sem: _2985_sat]
                  }
                  _2995 = ((1.0f - _2858.w) * (1.0f - _2858.y)) * _2991;
                  _2996 = (_2995 > 0.0001f);
                  if (_2996) {
                    if (_2878) {
                      _2999 = saturate(_2995);  // [sem: _2995_sat]
                      _3026 = (((sqrt(_2988 * _1834) - _1834) * _2999) + _1834);
                      _3027 = (((sqrt(_2989 * _1835) - _1835) * _2999) + _1835);
                      _3028 = (((sqrt(_2990 * _1836) - _1836) * _2999) + _1836);
                    } else {
                      _3026 = ((_2995 * (_2988 - _1834)) + _1834);
                      _3027 = ((_2995 * (_2989 - _1835)) + _1835);
                      _3028 = ((_2995 * (_2990 - _1836)) + _1836);
                    }
                  } else {
                    _3026 = _1834;
                    _3027 = _1835;
                    _3028 = _1836;
                  }
                  if (_2888 && _2996) {
                    if (_2878) {
                      _3043 = (((sqrt(_1930 * 0.25f) - _1930) * saturate(_2995)) + _1930);
                      _3044 = _3026;
                      _3045 = _3027;
                      _3046 = _3028;
                    } else {
                      _3043 = ((_2995 * (0.25f - _1930)) + _1930);
                      _3044 = _3026;
                      _3045 = _3027;
                      _3046 = _3028;
                    }
                  } else {
                    _3043 = _1930;
                    _3044 = _3026;
                    _3045 = _3027;
                    _3046 = _3028;
                  }
                } else {
                  _3043 = _1930;
                  _3044 = _1834;
                  _3045 = _1835;
                  _3046 = _1836;
                }
                _3047 = saturate(_3044);  // [sem: _3044_sat]
                _3048 = saturate(_3045);  // [sem: _3045_sat]
                _3049 = saturate(_3046);  // [sem: _3046_sat]
                _3054 = (_3043 * (1.0f - _2848)) + _2848;
                _3057 = ((_3043 - _3054) * _2858.y) + _3054;
                _3064 = (((_2848 * _2848) * _2858.z) * ((float)((bool)(_2877)))) * saturate(dot(float3(_374, _375, _376), float3(0.0f, 1.0f, 0.0f)));
                _3065 = _3064 * -0.5f;
                _3075 = (_1844 - (_2848 * _1844));
                _3076 = (_3057 - (_3064 * _3057));
                _3077 = ((_3065 * _3047) + _3047);
                _3078 = ((_3065 * _3048) + _3048);
                _3079 = ((_3065 * _3049) + _3049);
              } else {
                _3075 = _1844;
                _3076 = _1930;
                _3077 = _1834;
                _3078 = _1835;
                _3079 = _1836;
              }
            } else {
              _3075 = _1844;
              _3076 = _1930;
              _3077 = _1834;
              _3078 = _1835;
              _3079 = _1836;
            }
          }
          _3086 = (half)(half(_3075));
          _3087 = (half)(half(_3076));
          _3088 = (half)(half(_3077));
          _3089 = (half)(half(_3078));
          _3090 = (half)(half(_3079));
          _3091 = _2848;
        } else {
          _3086 = _1009;
          _3087 = _1010;
          _3088 = _1011;
          _3089 = _1012;
          _3090 = _1013;
          _3091 = _2564;
        }
        if (_1019) {
          _3097 = _3091;
          _3098 = _3088;
          _3099 = _3089;
          _3100 = _3090;
          _3101 = _3087;
          _3102 = _3086;
          _3103 = 0.0f;
          _3104 = 0.0f;
          _3105 = 0.0f;
          _3106 = (_2825 * _941);
          _3107 = (_2826 * _942);
          _3108 = (_2827 * _943);
        } else {
          _3097 = _3091;
          _3098 = _3088;
          _3099 = _3089;
          _3100 = _3090;
          _3101 = _3087;
          _3102 = _3086;
          _3103 = _2825;
          _3104 = _2826;
          _3105 = _2827;
          _3106 = 0.0f;
          _3107 = 0.0f;
          _3108 = 0.0f;
        }
      } else {
        _3097 = _2564;
        _3098 = _1011;
        _3099 = _1012;
        _3100 = _1013;
        _3101 = _1010;
        _3102 = _1009;
        _3103 = _2825;
        _3104 = _2826;
        _3105 = _2827;
        _3106 = 0.0f;
        _3107 = 0.0f;
        _3108 = 0.0f;
      }
    }
    half4 _3110 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_980) {
      _3117 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3133 = min(1.0f, ((((float)((uint)((uint)(_3117.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3134 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3117.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3135 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3117.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3137 = rsqrt(dot(float3(_3133, _3134, _3135), float3(_3133, _3134, _3135)));  // [sem: invLength]
      _3145 = (half)(half(_3137 * _3133));
      _3146 = (half)(half(_3137 * _3134));
      _3147 = (half)(half(_3137 * _3135));
    } else {
      _3145 = _319;
      _3146 = _320;
      _3147 = _321;
    }
    _3150 = (_sunDirection.y > 0.0f);
    if ((_3150) || ((!(_3150)) && (_sunDirection.y > _moonDirection.y))) {
      _3162 = _sunDirection.x;
      _3163 = _sunDirection.y;
      _3164 = _sunDirection.z;
    } else {
      _3162 = _moonDirection.x;
      _3163 = _moonDirection.y;
      _3164 = _moonDirection.z;
    }
    if ((_3150) || ((!(_3150)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3188 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3188 = 0.0f;  // [sem: expr_sat]
      }
      _3246 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3188) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3222 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3222 = 0.0f;  // [sem: expr_sat]
      }
      _3246 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3222) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _3253 = _viewPos.x + _417;
    _3254 = _viewPos.y + _418;
    _3255 = _3254 + _earthRadius;
    _3256 = _viewPos.z + _419;
    _3262 = sqrt(((_3253 * _3253) + (_3255 * _3255)) + (_3256 * _3256));
    _3267 = dot(float3((_3253 / _3262), (_3255 / _3262), (_3256 / _3262)), float3(_3162, _3163, _3164));
    _3273 = min(max(((_3262 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3281 = max(_3273, 0.0f);
    _3288 = (-0.0f - sqrt((_3281 + (_earthRadius * 2.0f)) * _3281)) / (_3281 + _earthRadius);
    if (_3267 > _3288) {
      _3311 = ((exp2(log2(saturate((_3267 - _3288) / (1.0f - _3288))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3311 = ((exp2(log2(saturate((_3288 - _3267) / (_3288 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3316 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3273 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3311), 0.0f);
    _3338 = ((_3316.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _3356 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _3316.x) + _3338) * -1.442695f);
    _3357 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _3316.x) + _3338) * -1.442695f);
    _3358 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _3316.x) + _3338) * -1.442695f);
    _3374 = sqrt(_1935);
    _3382 = (_cloudAltitude - (max(((_3374 * _3374) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _3394 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3163 > 0.0f))) - (int)((int)(uint)((int)(_3163 < 0.0f)))))) * 0.5f))) + _3382;
    if (_418 < _3382) {
      _3397 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3162, _3163, _3164));
      _3403 = select((abs(_3397) < 1e-08f), 1e+08f, ((_3394 - dot(float3(0.0f, 1.0f, 0.0f), float3(_417, _418, _419))) / _3397));
      _3409 = ((_3403 * _3162) + _417);
      _3410 = _3394;
      _3411 = ((_3403 * _3164) + _419);
    } else {
      _3409 = _417;
      _3410 = _418;
      _3411 = _419;
    }
    _3431 = saturate(abs(_3163) * 4.0f);  // [sem: expr_sat]
    _3433 = (_3431 * _3431) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3409 * 5e-05f) + 0.5f), ((_3410 - _3382) / _cloudThickness), ((_3411 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _3440 = ((1.0f - _3433) * saturate(((_418 - _cloudThickness) - _3382) * 0.1f)) + _3433;
    _3441 = _3440 * (((_3357 * 0.33951f) + (_3356 * 0.61312f)) + (_3358 * 0.04737f));
    _3442 = _3440 * (((_3357 * 0.91636f) + (_3356 * 0.0702f)) + (_3358 * 0.01345f));
    _3443 = _3440 * (((_3357 * 0.10958f) + (_3356 * 0.02062f)) + (_3358 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3459 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3441 * _3246)
                : ((((_3441 * 0.61312f) + (_3442 * 0.33951f)) + (_3443 * 0.04737f)) * _3246);
    _3460 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3442 * _3246)
                : ((((_3441 * 0.0702f) + (_3442 * 0.91636f)) + (_3443 * 0.01345f)) * _3246);
    _3461 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3443 * _3246)
                : ((((_3441 * 0.02062f) + (_3442 * 0.10958f)) + (_3443 * 0.8698f)) * _3246);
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
          float3(_3459, _3460, _3461), DawnDuskFactor(_sunDirection.y));
      _3459 = _rndx_dd_direct.x;
      _3460 = _rndx_dd_direct.y;
      _3461 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3150 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3459, _3460, _3461), _sunDirection.y, _rndx_purkinje_is_moon);
      _3459 = _rndx_purkinje_light.x;
      _3460 = _rndx_purkinje_light.y;
      _3461 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3467 = float(_954.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3468 = float(_3110.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3469 = float(_3110.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3470 = float(_3110.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3471 = float(_3098);
    _3472 = float(_3099);
    _3473 = float(_3100);
    if (!_1874) {
      _3479 = (_186 && ((uint)((int)(_940) + (int)(-105)) < (uint)2));
    } else {
      _3479 = true;
    }
    _3481 = float(max(0.010002136h, _3101));
    _3482 = float(_3102);
    _3485 = (_940 == 107);
    _3488 = _974 || (((uint)((int)(_940) + (int)(-11)) < (uint)9) || (_3485 || _3479));
    if ((_1016 == 26) || ((_940 == 105) || (_940 == 28))) {
      _3500 = true;
      _3502 = _3500;
      _3503 = _3485;
    } else {
      _3497 = (_940 == 106);
      if (!(_940 == 19)) {
        _3500 = _3497;
        _3502 = _3500;
        _3503 = _3485;
      } else {
        _3502 = _3497;
        _3503 = true;
      }
    }
    _3510 = float(_3145);
    _3511 = float(_3146);
    _3512 = float(_3147);
    _3514 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_940 == 97) {
      _3526 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3514.x)) >> 2)))) * 0.015873017f);
      _3527 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3514.x) & 2)))) >> 1) + (int)(97));
      _3528 = 0.0f;
      _3529 = 0.0f;
      _3530 = 0.0f;
      _3531 = 0.0f;
    } else {
      _3526 = select(_3488, _3482, 0.0f);
      _3527 = _940;
      _3528 = _493;
      _3529 = _494;
      _3530 = _495;
      _3531 = _496;
    }
    _3534 = (_3527 == 40);
    _3538 = float(saturate(_206));
    _3539 = _3538 * _3538;
    _3540 = _3539 * _3539;
    _3541 = _3540 * _3540;
    _3552 = ((_3541 * _3541) * select((((_940 == 29) || (_3502 || _3503)) || _3534), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _105), (_bufferSizeAndInvSize.w * _106)), 0.0f))).y);
    _3557 = _3510 - (_3552 * _3510);
    _3558 = (_3552 * (1.0f - _3511)) + _3511;
    _3559 = _3512 - (_3552 * _3512);
    _3561 = rsqrt(dot(float3(_3557, _3558, _3559), float3(_3557, _3558, _3559)));  // [sem: invLength]
    _3562 = _3557 * _3561;
    _3563 = _3558 * _3561;
    _3564 = _3559 * _3561;
    _3567 = (_3527 == 37) || (_3527 == 55);
    _3569 = select((_3488 || _3567), 0.0f, _3482);
    _3570 = (_3527 == 52);
    if (_3570) {
      _3577 = saturate(((_3472 + _3471) + _3473) * 1.2f);  // [sem: expr_sat]
    } else {
      _3577 = 1.0f;  // [sem: expr_sat]
    }
    _3583 = (0.7f / min(max(max(max(_3471, _3472), _3473), 0.01f), 0.7f)) * _3577;
    _3593 = (((_3583 * _3471) + -0.04f) * _3569) + 0.04f;
    _3594 = (((_3583 * _3472) + -0.04f) * _3569) + 0.04f;
    _3595 = (((_3583 * _3473) + -0.04f) * _3569) + 0.04f;
    _3596 = float(_3101);
    _3597 = _3527 & -2;
    _3598 = (_3597 == 64);
    _3601 = ((((int)(uint)(_3598)) & _2572) == 0);
    if (_3601) {
      _3614 = saturate(exp2((_3596 * _3596) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3614 = select((_cavityParams.z > 0.0f), select(_187, 0.0f, _446), 1.0f);  // [sem: expr_sat]
    }
    _3615 = select(_2592, 1.0f, _3614);
    if (_3598) {
      _3621 = (_3615 * _3593);
      _3622 = (_3615 * _3594);
      _3623 = (_3615 * _3595);
    } else {
      _3621 = _3593;
      _3622 = _3594;
      _3623 = _3595;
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
    float _rndx_spec_rough = _3481;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3562, _3563, _3564), _3481, SPECULAR_AA);
    }
    _3624 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3625 = _3624 * _3624;
    _3627 = ((uint)((int)(_3527) + (int)(-97)) < (uint)2);
    _3629 = select(_3627, 0.5f, (_3481 * 0.60009766f));
    _3630 = _3629 * _3629;
    _3631 = _3630 * _3630;
    _3633 = (_3527 == 98);
    if (!(_3633 || (_3597 == 96))) {
      if ((uint)((int)(_3527) + (int)(-105)) < (uint)2) {
        _3647 = _186;
        _3650 = _3647;
        _3651 = (_3527 == 7);
      } else {
        if ((uint)_3527 > (uint)11) {
          if (!(((uint)_3527 < (uint)21) || (_3527 == 107))) {
            _3647 = false;
            _3650 = _3647;
            _3651 = (_3527 == 7);
          } else {
            _3650 = false;
            _3651 = true;
          }
        } else {
          if (!(_3527 == 6)) {
            _3647 = false;
            _3650 = _3647;
            _3651 = (_3527 == 7);
          } else {
            _3650 = false;
            _3651 = true;
          }
        }
      }
    } else {
      _3647 = true;
      _3650 = _3647;
      _3651 = (_3527 == 7);
    }
    _3656 = exp2(log2(float(_3110.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3150) || ((!(_3150)) && (_sunDirection.y > _moonDirection.y))) {
      _3668 = _sunDirection.x;
      _3669 = _sunDirection.y;
      _3670 = _sunDirection.z;
    } else {
      _3668 = _moonDirection.x;
      _3669 = _moonDirection.y;
      _3670 = _moonDirection.z;
    }
    _3671 = _3459 * _lightingParams.x;
    _3672 = _3460 * _lightingParams.x;
    _3673 = _3461 * _lightingParams.x;
    _3674 = _3668 - _422;
    _3675 = _3669 - _423;
    _3676 = _3670 - _424;
    _3678 = rsqrt(dot(float3(_3674, _3675, _3676), float3(_3674, _3675, _3676)));  // [sem: invLength]
    _3679 = _3678 * _3674;
    _3680 = _3678 * _3675;
    _3681 = _3678 * _3676;
    _3682 = dot(float3(float(select(_974, _205, _3145)), float(select(_974, _206, _3146)), float(select(_974, _207, _3147))), float3(_3668, _3669, _3670));
    _3683 = dot(float3(_3562, _3563, _3564), float3(_3668, _3669, _3670));
    _3685 = saturate(dot(float3(_3562, _3563, _3564), float3(_1020, _1021, _1022)));  // [sem: expr_sat]
    _3687 = saturate(dot(float3(_3562, _3563, _3564), float3(_3679, _3680, _3681)));  // [sem: expr_sat]
    _3688 = dot(float3(_1020, _1021, _1022), float3(_3679, _3680, _3681));
    _3690 = saturate(dot(float3(_3668, _3669, _3670), float3(_3679, _3680, _3681)));  // [sem: expr_sat]
    _3691 = (_3597 == 66);
    _3692 = (_3527 == 53);
    _3693 = _3692 || _3691;
    if (_3693) {
      _3695 = max(0.05f, _3481);
      if (_3692) {
        _3710 = (((asfloat(_globalLightParams.z) * _3481) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
      } else {
        _3710 = _bevelParams.y;
      }
      _3724 = _1938 + 1.0f;
      _3728 = (_935 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3733 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_417, _418, _419), float3(((_939 * _2595) - (_938 * _2596)), ((_937 * _2596) - (_939 * _2594)), ((_938 * _2594) - (_937 * _2595)))) * 2.0f) / _3724) * _3728), (((dot(float3(_417, _418, _419), float3(_937, _938, _939)) * 0.5f) / _3724) * _3728)), 0.0f);
      _3740 = saturate((_3481 * 2.0f) + (_935 * 0.5f));  // [sem: expr_sat]
      _3741 = _3733.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3742 = _3733.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3743 = _3733.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3754 = dot(float3(_937, _938, _939), float3(_3668, _3669, _3670));
      _3755 = dot(float3(_937, _938, _939), float3(_1020, _1021, _1022));
      _3761 = cos(abs(asin(_3755) - asin(_3754)) * 0.5f);
      _3765 = _3668 - (_3754 * _937);
      _3766 = _3669 - (_3754 * _938);
      _3767 = _3670 - (_3754 * _939);
      _3771 = _1020 - (_3755 * _937);
      _3772 = _1021 - (_3755 * _938);
      _3773 = _1022 - (_3755 * _939);
      // [sem: invLength]
      _3780 = rsqrt((dot(float3(_3771, _3772, _3773), float3(_3771, _3772, _3773)) * dot(float3(_3765, _3766, _3767), float3(_3765, _3766, _3767))) + 0.0001f) * dot(float3(_3765, _3766, _3767), float3(_3771, _3772, _3773));
      _3784 = sqrt(saturate((_3780 * 0.5f) + 0.5f));
      _3793 = _3695 * _3695;
      _3802 = saturate(_variableRateShadingParams.z * _3793);  // [sem: expr_sat]
      _3805 = saturate(_variableRateShadingParams.w * _3793);  // [sem: expr_sat]
      _3806 = _3695 * 0.4f;
      _3807 = log2(_3471);
      _3808 = log2(_3472);
      _3809 = log2(_3473);
      _3813 = _3755 + _3754;
      _3814 = _3813 - (_debugNormal.x * _3710);
      _3815 = _3784 * 1.4142135f;
      _3816 = saturate(asfloat(_globalLightParams.y) * _3793) * _3815;
      _3818 = (_3814 * _3814) * -0.5f;
      _3824 = exp2((_3818 / (_3816 * _3816)) * 1.442695f) / (_3816 * 2.5066283f);
      _3830 = 1.0f - sqrt(saturate((dot(float3(_1020, _1021, _1022), float3(_3668, _3669, _3670)) * 0.5f) + 0.5f));
      _3831 = _3830 * _3830;
      _3837 = (_3784 * 0.25f) * (((_3831 * _3831) * (_3830 * 0.9534794f)) + 0.046520565f);
      if (_3527 == 66) {
        _3840 = (_3806 * _3806) * _3815;
        _3852 = (((exp2((_3818 / (_3840 * _3840)) * 1.442695f) / (_3840 * 2.5066283f)) + _3824) * _3837);
      } else {
        _3852 = (_3837 * _3824);
      }
      _3856 = _3813 - _3710;
      _3865 = 1.0f / ((1.19f / _3761) + (_3761 * 0.36f));
      _3870 = ((_3865 * (0.6f - (_3780 * 0.8f))) + 1.0f) * _3784;
      _3876 = 1.0f - (sqrt(saturate(1.0f - (_3870 * _3870))) * _3761);
      _3877 = _3876 * _3876;
      _3881 = 0.9534794f - ((_3877 * _3877) * (_3876 * 0.9534794f));
      _3882 = _3865 * _3870;
      _3887 = (sqrt(1.0f - (_3882 * _3882)) * 0.5f) / _3761;
      _3899 = ((_3881 * _3881) * (exp2((((_3856 * _3856) * -0.5f) / (_3802 * _3802)) * 1.442695f) / (_3802 * 2.5066283f))) * exp2(-5.741926f - (_3780 * 5.265837f));
      _3903 = _3813 - (_debugNormal.y * _3710);
      _3913 = 1.0f - (_3761 * 0.5f);
      _3914 = _3913 * _3913;
      _3918 = (_3914 * _3914) * (0.9534794f - (_3761 * 0.4767397f));
      _3920 = 0.9534794f - _3918;
      _3921 = 0.8f / _3761;
      _3937 = (((_3920 * _3920) * (_3918 + 0.046520565f)) * (exp2((((_3903 * _3903) * -0.5f) / (_3805 * _3805)) * 1.442695f) / (_3805 * 2.5066283f))) * exp2((_3780 * 24.525816f) + -24.208424f);
      _3944 = saturate(_3683);  // [sem: _3683_sat]
      _3954 = -0.0f - _3944;
      _3965 = saturate((_3683 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _3970 = max(0.001f, dot(float3(_3471, _3472, _3473), float3(0.3f, 0.59f, 0.11f)));
      _3989 = ((((1.0f - abs(_3683)) - _3965) * 0.33f) + _3965) * 0.07957747f;
      _3991 = (exp2(log2(_3471 / _3970) * (1.0f - _3468)) * _3989) * sqrt(_3471);
      _3993 = (exp2(log2(_3472 / _3970) * (1.0f - _3469)) * _3989) * sqrt(_3472);
      _3995 = (exp2(log2(_3473 / _3970) * (1.0f - _3470)) * _3989) * sqrt(_3473);
      _4002 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3937 * exp2(log2(exp2(_3807)) * _3921)) + (_3899 * exp2(_3887 * _3807))) * _3954)))));
      _4003 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3937 * exp2(log2(exp2(_3808)) * _3921)) + (_3899 * exp2(_3887 * _3808))) * _3954)))));
      _4004 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3937 * exp2(log2(exp2(_3809)) * _3921)) + (_3899 * exp2(_3887 * _3809))) * _3954)))));
      _4014 = -0.0f - min(0.0f, ((_3468 * 0.31830987f) * min(0.0f, (-0.0f - ((_3852 * (lerp(_3741, 1.0f, _3740))) * _3944)))));
      _4015 = -0.0f - min(0.0f, ((_3469 * 0.31830987f) * min(0.0f, (-0.0f - ((_3852 * (lerp(_3742, 1.0f, _3740))) * _3944)))));
      _4016 = -0.0f - min(0.0f, ((_3470 * 0.31830987f) * min(0.0f, (-0.0f - ((_3852 * (lerp(_3743, 1.0f, _3740))) * _3944)))));
      if (!_3691) {
        _4018 = _4002;
        _4019 = _4003;
        _4020 = _4004;
        _4021 = _4014;
        _4022 = _4015;
        _4023 = _4016;
        _4024 = _3991;
        _4025 = _3993;
        _4026 = _3995;
        if (!_3692) {
          _4028 = (_3527 == 33);
          _4029 = (_3527 == 54);
          _4030 = _4028 || _4029;
          if (_4030) {
            _4045 = (saturate(_3682) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3531) + 1.0f);
            _4051 = max(dot(float3(_3471, _3472, _3473), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4052 = sqrt(_3471);
            _4053 = sqrt(_3472);
            _4054 = sqrt(_3473);
            _4055 = _4052 - _4051;
            _4056 = _4053 - _4051;
            _4057 = _4054 - _4051;
            _4064 = saturate(1.0f - (pow(_3685, 4.0f)));  // [sem: expr_sat]
            _4077 = (((_4056 * _3528) + _4051) + ((_4056 * (_3531 - _3528)) * _4064)) * _3529;
            _4080 = saturate(1.0f - saturate(_3688));  // [sem: expr_sat]
            _4081 = _4080 * _4080;
            _4083 = (_4081 * _4081) * _4080;
            _4086 = _4083 * saturate(_4077 * 50.0f);
            _4087 = 1.0f - _4083;
            _4088 = _4087 * _3529;
            _4092 = (_4088 * (((_4055 * _3528) + _4051) + (_4064 * (_4055 * (_3531 - _3528))))) + _4086;
            _4093 = (_4087 * _4077) + _4086;
            _4094 = (_4088 * (((_4057 * _3528) + _4051) + ((_4057 * (_3531 - _3528)) * _4064))) + _4086;
            _4095 = min(_3687, 0.9999f);
            _4096 = _4095 * _4095;
            _4097 = 1.0f - _4096;
            _4109 = (((exp2(((-0.0f - _4096) / (_4097 * _3625)) * 1.442695f) * 4.0f) / (_4097 * _4097)) + 1.0f) / ((_3625 * 12.566371f) + 3.1415927f);
            _4113 = ((_3685 + _3683) - (_3685 * _3683)) * 4.0f;
            _4117 = (_4092 * _4109) / _4113;
            _4118 = (_4093 * _4109) / _4113;
            _4119 = (_4094 * _4109) / _4113;
            _4120 = 1.0f - _3624;
            _4132 = (((_3687 * _3625) - _3687) * _3687) + 1.0f;
            _4136 = (_3625 / ((_4132 * _4132) * 3.1415927f)) * (0.5f / ((((_3685 * _4120) + _3624) * _3682) + (_3685 * ((_3682 * _4120) + _3624))));
            _4152 = saturate(_3683);  // [sem: _3683_sat]
            _4157 = (_3530 * 1.5f) + 2.5f;
            _4158 = _4157 * _4157;
            _4168 = (max(0.0f, (0.3f - _3682)) * 0.25f) * ((exp2(_4158 * -0.48089835f) * 3.0f) + exp2(_4158 * -1.442695f));
            _4193 = (((1.0f - _3531) * 0.4774648f) * saturate(_3530)) * saturate((pow(_3687, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3682))) * 3.0f));
            _4198 = (_4193 * _4052);
            _4199 = (_4193 * _4053);
            _4200 = (_4193 * _4054);
            _4201 = ((((max((_4136 * _4092), 0.0f) - _4117) * _3528) + _4117) * _4152);
            _4202 = ((((max((_4136 * _4093), 0.0f) - _4118) * _3528) + _4118) * _4152);
            _4203 = ((((max((_4136 * _4094), 0.0f) - _4119) * _3528) + _4119) * _4152);
            _4204 = (((_4052 * _3468) * _4168) + _4045);
            _4205 = (((_4053 * _3469) * _4168) + _4045);
            _4206 = (((_4054 * _3470) * _4168) + _4045);
            if (!_4028) {
              if (_4029) {
                _4370 = _4021;
                _4371 = _4022;
                _4372 = _4023;
                _4373 = _4024;
                _4374 = _4025;
                _4375 = _4026;
                if (_3567) {
                  _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                  _4382 = _1020 - (_4378 * _3562);
                  _4383 = _1021 - (_4378 * _3563);
                  _4384 = _1022 - (_4378 * _3564);
                  _4385 = _3668 - _4382;
                  _4386 = _3669 - _4383;
                  _4387 = _3670 - _4384;
                  _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                  _4390 = _4385 * _4389;
                  _4391 = _4386 * _4389;
                  _4392 = _4387 * _4389;
                  _4393 = -0.0f - _4382;
                  _4394 = -0.0f - _4383;
                  _4395 = -0.0f - _4384;
                  _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                  _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                  _4401 = saturate(_3683);  // [sem: _3683_sat]
                  _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                  _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                  _4441 = _4373;
                  _4442 = _4374;
                  _4443 = _4375;
                  _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                  _4445 = _4399;
                  _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                  _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                  _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                } else {
                  _4441 = _4373;
                  _4442 = _4374;
                  _4443 = _4375;
                  _4444 = _3688;
                  _4445 = _3687;
                  _4446 = _4370;
                  _4447 = _4371;
                  _4448 = _4372;
                }
              } else {
                _4209 = saturate(_3682);  // [sem: _3682_sat]
                _4210 = 1.0f - _3625;
                _4211 = 1.0f - _3690;
                _4212 = _4211 * _4211;
                _4215 = ((_4212 * _4212) * _4211) + _3690;
                _4216 = 1.0f - _4209;
                _4217 = _4216 * _4216;
                _4222 = 1.0f - _3685;
                _4223 = _4222 * _4222;
                _4250 = (_4209 * 0.31830987f) * ((((_3690 * ((((_4210 * 34.5f) + -59.0f) * _4210) + 24.5f)) * exp2(-0.0f - (max(((_4210 * 73.2f) + -21.2f), 8.9f) * sqrt(_3687)))) + _4215) + ((((1.0f - ((_4217 * _4217) * (_4216 * 0.75f))) * (1.0f - ((_4223 * _4223) * (_4222 * 0.75f)))) - _4215) * saturate((_4210 * 2.2f) + -0.5f)));
                _4253 = saturate(1.0f - saturate(_3688));  // [sem: expr_sat]
                _4254 = _4253 * _4253;
                _4256 = (_4254 * _4254) * _4253;
                _4259 = _4256 * saturate(_3622 * 50.0f);
                _4260 = 1.0f - _4256;
                _4264 = (_4260 * _3621) + _4259;
                _4265 = (_4260 * _3622) + _4259;
                _4266 = (_4260 * _3623) + _4259;
                if (!(_3527 == 29)) {
                  _4268 = saturate(_3683);  // [sem: _3683_sat]
                  _4269 = 1.0f - _3624;
                  _4281 = (((_3687 * _3625) - _3687) * _3687) + 1.0f;
                  _4285 = (_3625 / ((_4281 * _4281) * 3.1415927f)) * (0.5f / ((((_3685 * _4269) + _3624) * _3683) + (_3685 * ((_3683 * _4269) + _3624))));
                  _4296 = (max((_4285 * _4264), 0.0f) * _4268);
                  _4297 = (max((_4285 * _4265), 0.0f) * _4268);
                  _4298 = (max((_4285 * _4266), 0.0f) * _4268);
                } else {
                  _4296 = 0.0f;
                  _4297 = 0.0f;
                  _4298 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4209, _3690, _3687, SMOOTH_TERMINATOR, 0.5f);
                  _4250 *= _rndx_c2;
                  _4296 *= _rndx_c2;
                  _4297 *= _rndx_c2;
                  _4298 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3598) {
                  if (_3527 == 65) {
                    _4342 = _4296;
                    _4343 = _4297;
                    _4344 = _4298;
                    _4347 = max(1e-06f, _exposure2.x);
                    _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                    _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                    _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                    _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                    _4444 = _3688;
                    _4445 = _3687;
                    _4446 = _4342;
                    _4447 = _4343;
                    _4448 = _4344;
                  } else {
                    _4306 = 1.0f - _3630;
                    _4318 = (((_3687 * _3631) - _3687) * _3687) + 1.0f;
                    _4322 = (_3631 / ((_4318 * _4318) * 3.1415927f)) * (0.5f / ((((_3685 * _4306) + _3630) * _3683) + (_3685 * ((_3683 * _4306) + _3630))));
                    _4329 = saturate(_3683) * 0.39990234f;
                    _4337 = ((max((_4322 * _4264), 0.0f) * _4329) + (_4296 * 0.60009766f));
                    _4338 = ((max((_4322 * _4265), 0.0f) * _4329) + (_4297 * 0.60009766f));
                    _4339 = ((max((_4322 * _4266), 0.0f) * _4329) + (_4298 * 0.60009766f));
                    if (_3527 == 65) {
                      _4342 = _4337;
                      _4343 = _4338;
                      _4344 = _4339;
                      _4347 = max(1e-06f, _exposure2.x);
                      _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                      _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                      _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                      _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                      _4444 = _3688;
                      _4445 = _3687;
                      _4446 = _4342;
                      _4447 = _4343;
                      _4448 = _4344;
                    } else {
                      _4370 = _4337;
                      _4371 = _4338;
                      _4372 = _4339;
                      _4373 = _4250;
                      _4374 = _4250;
                      _4375 = _4250;
                      if (_3567) {
                        _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                        _4382 = _1020 - (_4378 * _3562);
                        _4383 = _1021 - (_4378 * _3563);
                        _4384 = _1022 - (_4378 * _3564);
                        _4385 = _3668 - _4382;
                        _4386 = _3669 - _4383;
                        _4387 = _3670 - _4384;
                        _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                        _4390 = _4385 * _4389;
                        _4391 = _4386 * _4389;
                        _4392 = _4387 * _4389;
                        _4393 = -0.0f - _4382;
                        _4394 = -0.0f - _4383;
                        _4395 = -0.0f - _4384;
                        _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                        _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                        _4401 = saturate(_3683);  // [sem: _3683_sat]
                        _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                        _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                        _4441 = _4373;
                        _4442 = _4374;
                        _4443 = _4375;
                        _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                        _4445 = _4399;
                        _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                        _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                        _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                      } else {
                        _4441 = _4373;
                        _4442 = _4374;
                        _4443 = _4375;
                        _4444 = _3688;
                        _4445 = _3687;
                        _4446 = _4370;
                        _4447 = _4371;
                        _4448 = _4372;
                      }
                    }
                  }
                } else {
                  _4337 = _4296;
                  _4338 = _4297;
                  _4339 = _4298;
                  if (_3527 == 65) {
                    _4342 = _4337;
                    _4343 = _4338;
                    _4344 = _4339;
                    _4347 = max(1e-06f, _exposure2.x);
                    _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                    _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                    _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                    _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                    _4444 = _3688;
                    _4445 = _3687;
                    _4446 = _4342;
                    _4447 = _4343;
                    _4448 = _4344;
                  } else {
                    _4370 = _4337;
                    _4371 = _4338;
                    _4372 = _4339;
                    _4373 = _4250;
                    _4374 = _4250;
                    _4375 = _4250;
                    if (_3567) {
                      _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                      _4382 = _1020 - (_4378 * _3562);
                      _4383 = _1021 - (_4378 * _3563);
                      _4384 = _1022 - (_4378 * _3564);
                      _4385 = _3668 - _4382;
                      _4386 = _3669 - _4383;
                      _4387 = _3670 - _4384;
                      _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                      _4390 = _4385 * _4389;
                      _4391 = _4386 * _4389;
                      _4392 = _4387 * _4389;
                      _4393 = -0.0f - _4382;
                      _4394 = -0.0f - _4383;
                      _4395 = -0.0f - _4384;
                      _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                      _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                      _4401 = saturate(_3683);  // [sem: _3683_sat]
                      _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                      _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                      _4441 = _4373;
                      _4442 = _4374;
                      _4443 = _4375;
                      _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                      _4445 = _4399;
                      _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                      _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                      _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                    } else {
                      _4441 = _4373;
                      _4442 = _4374;
                      _4443 = _4375;
                      _4444 = _3688;
                      _4445 = _3687;
                      _4446 = _4370;
                      _4447 = _4371;
                      _4448 = _4372;
                    }
                  }
                }
              }
            } else {
              _4441 = _4024;
              _4442 = _4025;
              _4443 = _4026;
              _4444 = _3688;
              _4445 = _3687;
              _4446 = _4021;
              _4447 = _4022;
              _4448 = _4023;
            }
            _4470 = select(_4030, _4201, _4446) * _3468;
            _4471 = select(_4030, _4202, _4447) * _3469;
            _4472 = select(_4030, _4203, _4448) * _3470;
            _4480 = _4444;
            _4481 = _4445;
            _4482 = select(_4030, 0.0f, _4018);
            _4483 = select(_4030, 0.0f, _4019);
            _4484 = select(_4030, 0.0f, _4020);
            _4485 = select(_4030, (_4470 + _4198), _4470);
            _4486 = select(_4030, (_4471 + _4199), _4471);
            _4487 = select(_4030, (_4472 + _4200), _4472);
            _4488 = (select(_4030, _4204, (-0.0f - min(-0.0f, (-0.0f - _4441)))) * _3468);
            _4489 = (select(_4030, _4205, (-0.0f - min(-0.0f, (-0.0f - _4442)))) * _3469);
            _4490 = (select(_4030, _4206, (-0.0f - min(-0.0f, (-0.0f - _4443)))) * _3470);
          } else {
            if ((_3682 > 0.0f) || (_3683 > 0.0f)) {
              _4198 = 0.0f;
              _4199 = 0.0f;
              _4200 = 0.0f;
              _4201 = 0.0f;
              _4202 = 0.0f;
              _4203 = 0.0f;
              _4204 = 0.0f;
              _4205 = 0.0f;
              _4206 = 0.0f;
              if (!_4028) {
                if (_4029) {
                  _4370 = _4021;
                  _4371 = _4022;
                  _4372 = _4023;
                  _4373 = _4024;
                  _4374 = _4025;
                  _4375 = _4026;
                  if (_3567) {
                    _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                    _4382 = _1020 - (_4378 * _3562);
                    _4383 = _1021 - (_4378 * _3563);
                    _4384 = _1022 - (_4378 * _3564);
                    _4385 = _3668 - _4382;
                    _4386 = _3669 - _4383;
                    _4387 = _3670 - _4384;
                    _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                    _4390 = _4385 * _4389;
                    _4391 = _4386 * _4389;
                    _4392 = _4387 * _4389;
                    _4393 = -0.0f - _4382;
                    _4394 = -0.0f - _4383;
                    _4395 = -0.0f - _4384;
                    _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                    _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                    _4401 = saturate(_3683);  // [sem: _3683_sat]
                    _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                    _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                    _4441 = _4373;
                    _4442 = _4374;
                    _4443 = _4375;
                    _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                    _4445 = _4399;
                    _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                    _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                    _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                  } else {
                    _4441 = _4373;
                    _4442 = _4374;
                    _4443 = _4375;
                    _4444 = _3688;
                    _4445 = _3687;
                    _4446 = _4370;
                    _4447 = _4371;
                    _4448 = _4372;
                  }
                } else {
                  _4209 = saturate(_3682);  // [sem: _3682_sat]
                  _4210 = 1.0f - _3625;
                  _4211 = 1.0f - _3690;
                  _4212 = _4211 * _4211;
                  _4215 = ((_4212 * _4212) * _4211) + _3690;
                  _4216 = 1.0f - _4209;
                  _4217 = _4216 * _4216;
                  _4222 = 1.0f - _3685;
                  _4223 = _4222 * _4222;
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
                    float _eon_LdotV = dot(float3(_3668, _3669, _3670), float3(_1020, _1021, _1022));
                    _4250 = _4209 * EON_DiffuseScalar(_4209, _3685, _eon_LdotV, _3481);
                  } else {
                    _4250 = (_4209 * 0.31830987f) * ((((_3690 * ((((_4210 * 34.5f) + -59.0f) * _4210) + 24.5f)) * exp2(-0.0f - (max(((_4210 * 73.2f) + -21.2f), 8.9f) * sqrt(_3687)))) + _4215) + ((((1.0f - ((_4217 * _4217) * (_4216 * 0.75f))) * (1.0f - ((_4223 * _4223) * (_4222 * 0.75f)))) - _4215) * saturate((_4210 * 2.2f) + -0.5f)));
                  }
                  // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
                  _4253 = saturate(1.0f - saturate(_3688));  // [sem: expr_sat]
                  _4254 = _4253 * _4253;
                  _4256 = (_4254 * _4254) * _4253;
                  _4259 = _4256 * saturate(_3622 * 50.0f);
                  _4260 = 1.0f - _4256;
                  _4264 = (_4260 * _3621) + _4259;
                  _4265 = (_4260 * _3622) + _4259;
                  _4266 = (_4260 * _3623) + _4259;
                  if (!(_3527 == 29)) {
                    _4268 = saturate(_3683);  // [sem: _3683_sat]
                    _4269 = 1.0f - _3624;
                    _4281 = (((_3687 * _3625) - _3687) * _3687) + 1.0f;
                    _4285 = (_3625 / ((_4281 * _4281) * 3.1415927f)) * (0.5f / ((((_3685 * _4269) + _3624) * _3683) + (_3685 * ((_3683 * _4269) + _3624))));
                    _4296 = (max((_4285 * _4264), 0.0f) * _4268);
                    _4297 = (max((_4285 * _4265), 0.0f) * _4268);
                    _4298 = (max((_4285 * _4266), 0.0f) * _4268);
                  } else {
                    _4296 = 0.0f;
                    _4297 = 0.0f;
                    _4298 = 0.0f;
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
                  if (DIFFRACTION > 0.0f && _3569 > 0.0f) {
                    float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                        _3687, _3685, _rndx_spec_rough,
                        float2(_100, _102), _122,
                        float3(_3679, _3680, _3681),
                        float3(_3562, _3563, _3564),
                        float3(_3471, _3472, _3473));
                    float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3569);
                    _4296 *= _rndx_dMod.x;
                    _4297 *= _rndx_dMod.y;
                    _4298 *= _rndx_dMod.z;
                  }
                  if (SMOOTH_TERMINATOR > 0.0f) {
                    float _rndx_c2 = CallistoSmoothTerminator(_4209, _3690, _3687, SMOOTH_TERMINATOR, 0.5f);
                    _4250 *= _rndx_c2;
                    _4296 *= _rndx_c2;
                    _4297 *= _rndx_c2;
                    _4298 *= _rndx_c2;
                  }
                  if (FOLIAGE_TRANSMISSION > 0.0f && (((uint)(_118 - 12) < 7u))) {
                    // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                    //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                    //              transmission term keeps the base normal that _3682 was derived from.
                    float3 _rndx_ftBaseN = float3(float(select(_974, _205, _3145)), float(select(_974, _206, _3146)), float(select(_974, _207, _3147)));
                    FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                        float3(_1020, _1021, _1022),
                        float3(_3668, _3669, _3670),
                        _rndx_ftBaseN,
                        _3682,
                        float3(_3471, _3472, _3473),
                        float3(_3441, _3442, _3443),
                        float3(_3671, _3672, _3673),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4250 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4250 = max(0.0f, (_3682 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: MaterialDiffraction]
                  if (_3598) {
                    if (_3527 == 65) {
                      _4342 = _4296;
                      _4343 = _4297;
                      _4344 = _4298;
                      _4347 = max(1e-06f, _exposure2.x);
                      _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                      _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                      _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                      _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                      _4444 = _3688;
                      _4445 = _3687;
                      _4446 = _4342;
                      _4447 = _4343;
                      _4448 = _4344;
                    } else {
                      _4306 = 1.0f - _3630;
                      _4318 = (((_3687 * _3631) - _3687) * _3687) + 1.0f;
                      _4322 = (_3631 / ((_4318 * _4318) * 3.1415927f)) * (0.5f / ((((_3685 * _4306) + _3630) * _3683) + (_3685 * ((_3683 * _4306) + _3630))));
                      _4329 = saturate(_3683) * 0.39990234f;
                      _4337 = ((max((_4322 * _4264), 0.0f) * _4329) + (_4296 * 0.60009766f));
                      _4338 = ((max((_4322 * _4265), 0.0f) * _4329) + (_4297 * 0.60009766f));
                      _4339 = ((max((_4322 * _4266), 0.0f) * _4329) + (_4298 * 0.60009766f));
                      if (_3527 == 65) {
                        _4342 = _4337;
                        _4343 = _4338;
                        _4344 = _4339;
                        _4347 = max(1e-06f, _exposure2.x);
                        _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                        _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                        _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                        _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                        _4444 = _3688;
                        _4445 = _3687;
                        _4446 = _4342;
                        _4447 = _4343;
                        _4448 = _4344;
                      } else {
                        _4370 = _4337;
                        _4371 = _4338;
                        _4372 = _4339;
                        _4373 = _4250;
                        _4374 = _4250;
                        _4375 = _4250;
                        if (_3567) {
                          _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                          _4382 = _1020 - (_4378 * _3562);
                          _4383 = _1021 - (_4378 * _3563);
                          _4384 = _1022 - (_4378 * _3564);
                          _4385 = _3668 - _4382;
                          _4386 = _3669 - _4383;
                          _4387 = _3670 - _4384;
                          _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                          _4390 = _4385 * _4389;
                          _4391 = _4386 * _4389;
                          _4392 = _4387 * _4389;
                          _4393 = -0.0f - _4382;
                          _4394 = -0.0f - _4383;
                          _4395 = -0.0f - _4384;
                          _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                          _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                          _4401 = saturate(_3683);  // [sem: _3683_sat]
                          _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                          _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                          _4441 = _4373;
                          _4442 = _4374;
                          _4443 = _4375;
                          _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                          _4445 = _4399;
                          _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                          _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                          _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                        } else {
                          _4441 = _4373;
                          _4442 = _4374;
                          _4443 = _4375;
                          _4444 = _3688;
                          _4445 = _3687;
                          _4446 = _4370;
                          _4447 = _4371;
                          _4448 = _4372;
                        }
                      }
                    }
                  } else {
                    _4337 = _4296;
                    _4338 = _4297;
                    _4339 = _4298;
                    if (_3527 == 65) {
                      _4342 = _4337;
                      _4343 = _4338;
                      _4344 = _4339;
                      _4347 = max(1e-06f, _exposure2.x);
                      _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                      _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                      _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                      _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                      _4444 = _3688;
                      _4445 = _3687;
                      _4446 = _4342;
                      _4447 = _4343;
                      _4448 = _4344;
                    } else {
                      _4370 = _4337;
                      _4371 = _4338;
                      _4372 = _4339;
                      _4373 = _4250;
                      _4374 = _4250;
                      _4375 = _4250;
                      if (_3567) {
                        _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                        _4382 = _1020 - (_4378 * _3562);
                        _4383 = _1021 - (_4378 * _3563);
                        _4384 = _1022 - (_4378 * _3564);
                        _4385 = _3668 - _4382;
                        _4386 = _3669 - _4383;
                        _4387 = _3670 - _4384;
                        _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                        _4390 = _4385 * _4389;
                        _4391 = _4386 * _4389;
                        _4392 = _4387 * _4389;
                        _4393 = -0.0f - _4382;
                        _4394 = -0.0f - _4383;
                        _4395 = -0.0f - _4384;
                        _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                        _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                        _4401 = saturate(_3683);  // [sem: _3683_sat]
                        _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                        _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                        _4441 = _4373;
                        _4442 = _4374;
                        _4443 = _4375;
                        _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                        _4445 = _4399;
                        _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                        _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                        _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                      } else {
                        _4441 = _4373;
                        _4442 = _4374;
                        _4443 = _4375;
                        _4444 = _3688;
                        _4445 = _3687;
                        _4446 = _4370;
                        _4447 = _4371;
                        _4448 = _4372;
                      }
                    }
                  }
                }
              } else {
                _4441 = _4024;
                _4442 = _4025;
                _4443 = _4026;
                _4444 = _3688;
                _4445 = _3687;
                _4446 = _4021;
                _4447 = _4022;
                _4448 = _4023;
              }
              _4470 = select(_4030, _4201, _4446) * _3468;
              _4471 = select(_4030, _4202, _4447) * _3469;
              _4472 = select(_4030, _4203, _4448) * _3470;
              _4480 = _4444;
              _4481 = _4445;
              _4482 = select(_4030, 0.0f, _4018);
              _4483 = select(_4030, 0.0f, _4019);
              _4484 = select(_4030, 0.0f, _4020);
              _4485 = select(_4030, (_4470 + _4198), _4470);
              _4486 = select(_4030, (_4471 + _4199), _4471);
              _4487 = select(_4030, (_4472 + _4200), _4472);
              _4488 = (select(_4030, _4204, (-0.0f - min(-0.0f, (-0.0f - _4441)))) * _3468);
              _4489 = (select(_4030, _4205, (-0.0f - min(-0.0f, (-0.0f - _4442)))) * _3469);
              _4490 = (select(_4030, _4206, (-0.0f - min(-0.0f, (-0.0f - _4443)))) * _3470);
            } else {
              _4480 = _3688;
              _4481 = _3687;
              _4482 = _4018;
              _4483 = _4019;
              _4484 = _4020;
              _4485 = _4021;
              _4486 = _4022;
              _4487 = _4023;
              _4488 = _4024;
              _4489 = _4025;
              _4490 = _4026;
            }
          }
        } else {
          _4480 = _3688;
          _4481 = _3687;
          _4482 = _4018;
          _4483 = _4019;
          _4484 = _4020;
          _4485 = _4021;
          _4486 = _4022;
          _4487 = _4023;
          _4488 = _4024;
          _4489 = _4025;
          _4490 = _4026;
        }
      } else {
        _4480 = _3688;
        _4481 = _3687;
        _4482 = _4002;
        _4483 = _4003;
        _4484 = _4004;
        _4485 = _4014;
        _4486 = _4015;
        _4487 = _4016;
        _4488 = _3991;
        _4489 = _3993;
        _4490 = _3995;
      }
    } else {
      _4018 = 0.0f;
      _4019 = 0.0f;
      _4020 = 0.0f;
      _4021 = 0.0f;
      _4022 = 0.0f;
      _4023 = 0.0f;
      _4024 = 0.0f;
      _4025 = 0.0f;
      _4026 = 0.0f;
      if (!_3692) {
        _4028 = (_3527 == 33);
        _4029 = (_3527 == 54);
        _4030 = _4028 || _4029;
        if (_4030) {
          _4045 = (saturate(_3682) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _3531) + 1.0f);
          _4051 = max(dot(float3(_3471, _3472, _3473), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4052 = sqrt(_3471);
          _4053 = sqrt(_3472);
          _4054 = sqrt(_3473);
          _4055 = _4052 - _4051;
          _4056 = _4053 - _4051;
          _4057 = _4054 - _4051;
          _4064 = saturate(1.0f - (pow(_3685, 4.0f)));  // [sem: expr_sat]
          _4077 = (((_4056 * _3528) + _4051) + ((_4056 * (_3531 - _3528)) * _4064)) * _3529;
          _4080 = saturate(1.0f - saturate(_3688));  // [sem: expr_sat]
          _4081 = _4080 * _4080;
          _4083 = (_4081 * _4081) * _4080;
          _4086 = _4083 * saturate(_4077 * 50.0f);
          _4087 = 1.0f - _4083;
          _4088 = _4087 * _3529;
          _4092 = (_4088 * (((_4055 * _3528) + _4051) + (_4064 * (_4055 * (_3531 - _3528))))) + _4086;
          _4093 = (_4087 * _4077) + _4086;
          _4094 = (_4088 * (((_4057 * _3528) + _4051) + ((_4057 * (_3531 - _3528)) * _4064))) + _4086;
          _4095 = min(_3687, 0.9999f);
          _4096 = _4095 * _4095;
          _4097 = 1.0f - _4096;
          _4109 = (((exp2(((-0.0f - _4096) / (_4097 * _3625)) * 1.442695f) * 4.0f) / (_4097 * _4097)) + 1.0f) / ((_3625 * 12.566371f) + 3.1415927f);
          _4113 = ((_3685 + _3683) - (_3685 * _3683)) * 4.0f;
          _4117 = (_4092 * _4109) / _4113;
          _4118 = (_4093 * _4109) / _4113;
          _4119 = (_4094 * _4109) / _4113;
          _4120 = 1.0f - _3624;
          _4132 = (((_3687 * _3625) - _3687) * _3687) + 1.0f;
          _4136 = (_3625 / ((_4132 * _4132) * 3.1415927f)) * (0.5f / ((((_3685 * _4120) + _3624) * _3682) + (_3685 * ((_3682 * _4120) + _3624))));
          _4152 = saturate(_3683);  // [sem: _3683_sat]
          _4157 = (_3530 * 1.5f) + 2.5f;
          _4158 = _4157 * _4157;
          _4168 = (max(0.0f, (0.3f - _3682)) * 0.25f) * ((exp2(_4158 * -0.48089835f) * 3.0f) + exp2(_4158 * -1.442695f));
          _4193 = (((1.0f - _3531) * 0.4774648f) * saturate(_3530)) * saturate((pow(_3687, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3682))) * 3.0f));
          _4198 = (_4193 * _4052);
          _4199 = (_4193 * _4053);
          _4200 = (_4193 * _4054);
          _4201 = ((((max((_4136 * _4092), 0.0f) - _4117) * _3528) + _4117) * _4152);
          _4202 = ((((max((_4136 * _4093), 0.0f) - _4118) * _3528) + _4118) * _4152);
          _4203 = ((((max((_4136 * _4094), 0.0f) - _4119) * _3528) + _4119) * _4152);
          _4204 = (((_4052 * _3468) * _4168) + _4045);
          _4205 = (((_4053 * _3469) * _4168) + _4045);
          _4206 = (((_4054 * _3470) * _4168) + _4045);
          if (!_4028) {
            if (_4029) {
              _4370 = _4021;
              _4371 = _4022;
              _4372 = _4023;
              _4373 = _4024;
              _4374 = _4025;
              _4375 = _4026;
              if (_3567) {
                _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                _4382 = _1020 - (_4378 * _3562);
                _4383 = _1021 - (_4378 * _3563);
                _4384 = _1022 - (_4378 * _3564);
                _4385 = _3668 - _4382;
                _4386 = _3669 - _4383;
                _4387 = _3670 - _4384;
                _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                _4390 = _4385 * _4389;
                _4391 = _4386 * _4389;
                _4392 = _4387 * _4389;
                _4393 = -0.0f - _4382;
                _4394 = -0.0f - _4383;
                _4395 = -0.0f - _4384;
                _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                _4401 = saturate(_3683);  // [sem: _3683_sat]
                _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                _4441 = _4373;
                _4442 = _4374;
                _4443 = _4375;
                _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                _4445 = _4399;
                _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
              } else {
                _4441 = _4373;
                _4442 = _4374;
                _4443 = _4375;
                _4444 = _3688;
                _4445 = _3687;
                _4446 = _4370;
                _4447 = _4371;
                _4448 = _4372;
              }
            } else {
              _4209 = saturate(_3682);  // [sem: _3682_sat]
              _4210 = 1.0f - _3625;
              _4211 = 1.0f - _3690;
              _4212 = _4211 * _4211;
              _4215 = ((_4212 * _4212) * _4211) + _3690;
              _4216 = 1.0f - _4209;
              _4217 = _4216 * _4216;
              _4222 = 1.0f - _3685;
              _4223 = _4222 * _4222;
              _4250 = (_4209 * 0.31830987f) * ((((_3690 * ((((_4210 * 34.5f) + -59.0f) * _4210) + 24.5f)) * exp2(-0.0f - (max(((_4210 * 73.2f) + -21.2f), 8.9f) * sqrt(_3687)))) + _4215) + ((((1.0f - ((_4217 * _4217) * (_4216 * 0.75f))) * (1.0f - ((_4223 * _4223) * (_4222 * 0.75f)))) - _4215) * saturate((_4210 * 2.2f) + -0.5f)));
              _4253 = saturate(1.0f - saturate(_3688));  // [sem: expr_sat]
              _4254 = _4253 * _4253;
              _4256 = (_4254 * _4254) * _4253;
              _4259 = _4256 * saturate(_3622 * 50.0f);
              _4260 = 1.0f - _4256;
              _4264 = (_4260 * _3621) + _4259;
              _4265 = (_4260 * _3622) + _4259;
              _4266 = (_4260 * _3623) + _4259;
              if (!(_3527 == 29)) {
                _4268 = saturate(_3683);  // [sem: _3683_sat]
                _4269 = 1.0f - _3624;
                _4281 = (((_3687 * _3625) - _3687) * _3687) + 1.0f;
                _4285 = (_3625 / ((_4281 * _4281) * 3.1415927f)) * (0.5f / ((((_3685 * _4269) + _3624) * _3683) + (_3685 * ((_3683 * _4269) + _3624))));
                _4296 = (max((_4285 * _4264), 0.0f) * _4268);
                _4297 = (max((_4285 * _4265), 0.0f) * _4268);
                _4298 = (max((_4285 * _4266), 0.0f) * _4268);
              } else {
                _4296 = 0.0f;
                _4297 = 0.0f;
                _4298 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4209, _3690, _3687, SMOOTH_TERMINATOR, 0.5f);
                _4250 *= _rndx_c2;
                _4296 *= _rndx_c2;
                _4297 *= _rndx_c2;
                _4298 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              if (_3598) {
                if (_3527 == 65) {
                  _4342 = _4296;
                  _4343 = _4297;
                  _4344 = _4298;
                  _4347 = max(1e-06f, _exposure2.x);
                  _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                  _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                  _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                  _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                  _4444 = _3688;
                  _4445 = _3687;
                  _4446 = _4342;
                  _4447 = _4343;
                  _4448 = _4344;
                } else {
                  _4306 = 1.0f - _3630;
                  _4318 = (((_3687 * _3631) - _3687) * _3687) + 1.0f;
                  _4322 = (_3631 / ((_4318 * _4318) * 3.1415927f)) * (0.5f / ((((_3685 * _4306) + _3630) * _3683) + (_3685 * ((_3683 * _4306) + _3630))));
                  _4329 = saturate(_3683) * 0.39990234f;
                  _4337 = ((max((_4322 * _4264), 0.0f) * _4329) + (_4296 * 0.60009766f));
                  _4338 = ((max((_4322 * _4265), 0.0f) * _4329) + (_4297 * 0.60009766f));
                  _4339 = ((max((_4322 * _4266), 0.0f) * _4329) + (_4298 * 0.60009766f));
                  if (_3527 == 65) {
                    _4342 = _4337;
                    _4343 = _4338;
                    _4344 = _4339;
                    _4347 = max(1e-06f, _exposure2.x);
                    _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                    _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                    _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                    _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                    _4444 = _3688;
                    _4445 = _3687;
                    _4446 = _4342;
                    _4447 = _4343;
                    _4448 = _4344;
                  } else {
                    _4370 = _4337;
                    _4371 = _4338;
                    _4372 = _4339;
                    _4373 = _4250;
                    _4374 = _4250;
                    _4375 = _4250;
                    if (_3567) {
                      _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                      _4382 = _1020 - (_4378 * _3562);
                      _4383 = _1021 - (_4378 * _3563);
                      _4384 = _1022 - (_4378 * _3564);
                      _4385 = _3668 - _4382;
                      _4386 = _3669 - _4383;
                      _4387 = _3670 - _4384;
                      _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                      _4390 = _4385 * _4389;
                      _4391 = _4386 * _4389;
                      _4392 = _4387 * _4389;
                      _4393 = -0.0f - _4382;
                      _4394 = -0.0f - _4383;
                      _4395 = -0.0f - _4384;
                      _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                      _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                      _4401 = saturate(_3683);  // [sem: _3683_sat]
                      _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                      _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                      _4441 = _4373;
                      _4442 = _4374;
                      _4443 = _4375;
                      _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                      _4445 = _4399;
                      _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                      _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                      _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                    } else {
                      _4441 = _4373;
                      _4442 = _4374;
                      _4443 = _4375;
                      _4444 = _3688;
                      _4445 = _3687;
                      _4446 = _4370;
                      _4447 = _4371;
                      _4448 = _4372;
                    }
                  }
                }
              } else {
                _4337 = _4296;
                _4338 = _4297;
                _4339 = _4298;
                if (_3527 == 65) {
                  _4342 = _4337;
                  _4343 = _4338;
                  _4344 = _4339;
                  _4347 = max(1e-06f, _exposure2.x);
                  _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                  _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                  _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                  _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                  _4444 = _3688;
                  _4445 = _3687;
                  _4446 = _4342;
                  _4447 = _4343;
                  _4448 = _4344;
                } else {
                  _4370 = _4337;
                  _4371 = _4338;
                  _4372 = _4339;
                  _4373 = _4250;
                  _4374 = _4250;
                  _4375 = _4250;
                  if (_3567) {
                    _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                    _4382 = _1020 - (_4378 * _3562);
                    _4383 = _1021 - (_4378 * _3563);
                    _4384 = _1022 - (_4378 * _3564);
                    _4385 = _3668 - _4382;
                    _4386 = _3669 - _4383;
                    _4387 = _3670 - _4384;
                    _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                    _4390 = _4385 * _4389;
                    _4391 = _4386 * _4389;
                    _4392 = _4387 * _4389;
                    _4393 = -0.0f - _4382;
                    _4394 = -0.0f - _4383;
                    _4395 = -0.0f - _4384;
                    _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                    _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                    _4401 = saturate(_3683);  // [sem: _3683_sat]
                    _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                    _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                    _4441 = _4373;
                    _4442 = _4374;
                    _4443 = _4375;
                    _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                    _4445 = _4399;
                    _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                    _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                    _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                  } else {
                    _4441 = _4373;
                    _4442 = _4374;
                    _4443 = _4375;
                    _4444 = _3688;
                    _4445 = _3687;
                    _4446 = _4370;
                    _4447 = _4371;
                    _4448 = _4372;
                  }
                }
              }
            }
          } else {
            _4441 = _4024;
            _4442 = _4025;
            _4443 = _4026;
            _4444 = _3688;
            _4445 = _3687;
            _4446 = _4021;
            _4447 = _4022;
            _4448 = _4023;
          }
          _4470 = select(_4030, _4201, _4446) * _3468;
          _4471 = select(_4030, _4202, _4447) * _3469;
          _4472 = select(_4030, _4203, _4448) * _3470;
          _4480 = _4444;
          _4481 = _4445;
          _4482 = select(_4030, 0.0f, _4018);
          _4483 = select(_4030, 0.0f, _4019);
          _4484 = select(_4030, 0.0f, _4020);
          _4485 = select(_4030, (_4470 + _4198), _4470);
          _4486 = select(_4030, (_4471 + _4199), _4471);
          _4487 = select(_4030, (_4472 + _4200), _4472);
          _4488 = (select(_4030, _4204, (-0.0f - min(-0.0f, (-0.0f - _4441)))) * _3468);
          _4489 = (select(_4030, _4205, (-0.0f - min(-0.0f, (-0.0f - _4442)))) * _3469);
          _4490 = (select(_4030, _4206, (-0.0f - min(-0.0f, (-0.0f - _4443)))) * _3470);
        } else {
          if ((_3682 > 0.0f) || (_3683 > 0.0f)) {
            _4198 = 0.0f;
            _4199 = 0.0f;
            _4200 = 0.0f;
            _4201 = 0.0f;
            _4202 = 0.0f;
            _4203 = 0.0f;
            _4204 = 0.0f;
            _4205 = 0.0f;
            _4206 = 0.0f;
            if (!_4028) {
              if (_4029) {
                _4370 = _4021;
                _4371 = _4022;
                _4372 = _4023;
                _4373 = _4024;
                _4374 = _4025;
                _4375 = _4026;
                if (_3567) {
                  _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                  _4382 = _1020 - (_4378 * _3562);
                  _4383 = _1021 - (_4378 * _3563);
                  _4384 = _1022 - (_4378 * _3564);
                  _4385 = _3668 - _4382;
                  _4386 = _3669 - _4383;
                  _4387 = _3670 - _4384;
                  _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                  _4390 = _4385 * _4389;
                  _4391 = _4386 * _4389;
                  _4392 = _4387 * _4389;
                  _4393 = -0.0f - _4382;
                  _4394 = -0.0f - _4383;
                  _4395 = -0.0f - _4384;
                  _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                  _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                  _4401 = saturate(_3683);  // [sem: _3683_sat]
                  _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                  _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                  _4441 = _4373;
                  _4442 = _4374;
                  _4443 = _4375;
                  _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                  _4445 = _4399;
                  _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                  _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                  _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                } else {
                  _4441 = _4373;
                  _4442 = _4374;
                  _4443 = _4375;
                  _4444 = _3688;
                  _4445 = _3687;
                  _4446 = _4370;
                  _4447 = _4371;
                  _4448 = _4372;
                }
              } else {
                _4209 = saturate(_3682);  // [sem: _3682_sat]
                _4210 = 1.0f - _3625;
                _4211 = 1.0f - _3690;
                _4212 = _4211 * _4211;
                _4215 = ((_4212 * _4212) * _4211) + _3690;
                _4216 = 1.0f - _4209;
                _4217 = _4216 * _4216;
                _4222 = 1.0f - _3685;
                _4223 = _4222 * _4222;
                _4250 = (_4209 * 0.31830987f) * ((((_3690 * ((((_4210 * 34.5f) + -59.0f) * _4210) + 24.5f)) * exp2(-0.0f - (max(((_4210 * 73.2f) + -21.2f), 8.9f) * sqrt(_3687)))) + _4215) + ((((1.0f - ((_4217 * _4217) * (_4216 * 0.75f))) * (1.0f - ((_4223 * _4223) * (_4222 * 0.75f)))) - _4215) * saturate((_4210 * 2.2f) + -0.5f)));
                _4253 = saturate(1.0f - saturate(_3688));  // [sem: expr_sat]
                _4254 = _4253 * _4253;
                _4256 = (_4254 * _4254) * _4253;
                _4259 = _4256 * saturate(_3622 * 50.0f);
                _4260 = 1.0f - _4256;
                _4264 = (_4260 * _3621) + _4259;
                _4265 = (_4260 * _3622) + _4259;
                _4266 = (_4260 * _3623) + _4259;
                if (!(_3527 == 29)) {
                  _4268 = saturate(_3683);  // [sem: _3683_sat]
                  _4269 = 1.0f - _3624;
                  _4281 = (((_3687 * _3625) - _3687) * _3687) + 1.0f;
                  _4285 = (_3625 / ((_4281 * _4281) * 3.1415927f)) * (0.5f / ((((_3685 * _4269) + _3624) * _3683) + (_3685 * ((_3683 * _4269) + _3624))));
                  _4296 = (max((_4285 * _4264), 0.0f) * _4268);
                  _4297 = (max((_4285 * _4265), 0.0f) * _4268);
                  _4298 = (max((_4285 * _4266), 0.0f) * _4268);
                } else {
                  _4296 = 0.0f;
                  _4297 = 0.0f;
                  _4298 = 0.0f;
                }
                // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
                // Description: Softens the geometric shadow terminator after this direct-light clone has
                //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
                //              all four outputs at the clone's common post-specular boundary so the direct
                //              lighting response remains consistent across material branches. The entire
                //              mutation is gated; at zero no output is written.
                if (SMOOTH_TERMINATOR > 0.0f) {
                  float _rndx_c2 = CallistoSmoothTerminator(_4209, _3690, _3687, SMOOTH_TERMINATOR, 0.5f);
                  _4250 *= _rndx_c2;
                  _4296 *= _rndx_c2;
                  _4297 *= _rndx_c2;
                  _4298 *= _rndx_c2;
                }
                // RenoDX: <<< [Patch: MaterialSmoothTerminator]
                if (_3598) {
                  if (_3527 == 65) {
                    _4342 = _4296;
                    _4343 = _4297;
                    _4344 = _4298;
                    _4347 = max(1e-06f, _exposure2.x);
                    _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                    _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                    _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                    _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                    _4444 = _3688;
                    _4445 = _3687;
                    _4446 = _4342;
                    _4447 = _4343;
                    _4448 = _4344;
                  } else {
                    _4306 = 1.0f - _3630;
                    _4318 = (((_3687 * _3631) - _3687) * _3687) + 1.0f;
                    _4322 = (_3631 / ((_4318 * _4318) * 3.1415927f)) * (0.5f / ((((_3685 * _4306) + _3630) * _3683) + (_3685 * ((_3683 * _4306) + _3630))));
                    _4329 = saturate(_3683) * 0.39990234f;
                    _4337 = ((max((_4322 * _4264), 0.0f) * _4329) + (_4296 * 0.60009766f));
                    _4338 = ((max((_4322 * _4265), 0.0f) * _4329) + (_4297 * 0.60009766f));
                    _4339 = ((max((_4322 * _4266), 0.0f) * _4329) + (_4298 * 0.60009766f));
                    if (_3527 == 65) {
                      _4342 = _4337;
                      _4343 = _4338;
                      _4344 = _4339;
                      _4347 = max(1e-06f, _exposure2.x);
                      _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                      _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                      _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                      _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                      _4444 = _3688;
                      _4445 = _3687;
                      _4446 = _4342;
                      _4447 = _4343;
                      _4448 = _4344;
                    } else {
                      _4370 = _4337;
                      _4371 = _4338;
                      _4372 = _4339;
                      _4373 = _4250;
                      _4374 = _4250;
                      _4375 = _4250;
                      if (_3567) {
                        _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                        _4382 = _1020 - (_4378 * _3562);
                        _4383 = _1021 - (_4378 * _3563);
                        _4384 = _1022 - (_4378 * _3564);
                        _4385 = _3668 - _4382;
                        _4386 = _3669 - _4383;
                        _4387 = _3670 - _4384;
                        _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                        _4390 = _4385 * _4389;
                        _4391 = _4386 * _4389;
                        _4392 = _4387 * _4389;
                        _4393 = -0.0f - _4382;
                        _4394 = -0.0f - _4383;
                        _4395 = -0.0f - _4384;
                        _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                        _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                        _4401 = saturate(_3683);  // [sem: _3683_sat]
                        _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                        _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                        _4441 = _4373;
                        _4442 = _4374;
                        _4443 = _4375;
                        _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                        _4445 = _4399;
                        _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                        _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                        _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                      } else {
                        _4441 = _4373;
                        _4442 = _4374;
                        _4443 = _4375;
                        _4444 = _3688;
                        _4445 = _3687;
                        _4446 = _4370;
                        _4447 = _4371;
                        _4448 = _4372;
                      }
                    }
                  }
                } else {
                  _4337 = _4296;
                  _4338 = _4297;
                  _4339 = _4298;
                  if (_3527 == 65) {
                    _4342 = _4337;
                    _4343 = _4338;
                    _4344 = _4339;
                    _4347 = max(1e-06f, _exposure2.x);
                    _4356 = ((_4209 * 50.265484f) * (pow(_3685, 16.0f))) / (((_4347 * _4347) * 1e+06f) + 1.0f);
                    _4441 = ((((_4356 * _3471) - _4250) * _3526) + _4250);
                    _4442 = ((((_4356 * _3472) - _4250) * _3526) + _4250);
                    _4443 = ((((_4356 * _3473) - _4250) * _3526) + _4250);
                    _4444 = _3688;
                    _4445 = _3687;
                    _4446 = _4342;
                    _4447 = _4343;
                    _4448 = _4344;
                  } else {
                    _4370 = _4337;
                    _4371 = _4338;
                    _4372 = _4339;
                    _4373 = _4250;
                    _4374 = _4250;
                    _4375 = _4250;
                    if (_3567) {
                      _4378 = dot(float3(_1020, _1021, _1022), float3(_3562, _3563, _3564)) * 2.0f;
                      _4382 = _1020 - (_4378 * _3562);
                      _4383 = _1021 - (_4378 * _3563);
                      _4384 = _1022 - (_4378 * _3564);
                      _4385 = _3668 - _4382;
                      _4386 = _3669 - _4383;
                      _4387 = _3670 - _4384;
                      _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
                      _4390 = _4385 * _4389;
                      _4391 = _4386 * _4389;
                      _4392 = _4387 * _4389;
                      _4393 = -0.0f - _4382;
                      _4394 = -0.0f - _4383;
                      _4395 = -0.0f - _4384;
                      _4397 = saturate(dot(float3(_3562, _3563, _3564), float3(_4393, _4394, _4395)));  // [sem: expr_sat]
                      _4399 = saturate(dot(float3(_3562, _3563, _3564), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
                      _4401 = saturate(_3683);  // [sem: _3683_sat]
                      _4412 = 1.0f - ((_4399 * _4399) * 0.9f);
                      _4415 = (0.03183099f / (_4412 * _4412)) * (0.5f / ((((_4397 * 0.9f) + 0.1f) * _3683) + (_4397 * ((_3683 * 0.9f) + 0.1f))));
                      _4441 = _4373;
                      _4442 = _4374;
                      _4443 = _4375;
                      _4444 = dot(float3(_4393, _4394, _4395), float3(_4390, _4391, _4392));
                      _4445 = _4399;
                      _4446 = (((float(half(max((_4415 * _3471), 0.0f) * _4401)) - _4370) * 0.875f) + _4370);
                      _4447 = (((float(half(max((_4415 * _3472), 0.0f) * _4401)) - _4371) * 0.875f) + _4371);
                      _4448 = (((float(half(max((_4415 * _3473), 0.0f) * _4401)) - _4372) * 0.875f) + _4372);
                    } else {
                      _4441 = _4373;
                      _4442 = _4374;
                      _4443 = _4375;
                      _4444 = _3688;
                      _4445 = _3687;
                      _4446 = _4370;
                      _4447 = _4371;
                      _4448 = _4372;
                    }
                  }
                }
              }
            } else {
              _4441 = _4024;
              _4442 = _4025;
              _4443 = _4026;
              _4444 = _3688;
              _4445 = _3687;
              _4446 = _4021;
              _4447 = _4022;
              _4448 = _4023;
            }
            _4470 = select(_4030, _4201, _4446) * _3468;
            _4471 = select(_4030, _4202, _4447) * _3469;
            _4472 = select(_4030, _4203, _4448) * _3470;
            _4480 = _4444;
            _4481 = _4445;
            _4482 = select(_4030, 0.0f, _4018);
            _4483 = select(_4030, 0.0f, _4019);
            _4484 = select(_4030, 0.0f, _4020);
            _4485 = select(_4030, (_4470 + _4198), _4470);
            _4486 = select(_4030, (_4471 + _4199), _4471);
            _4487 = select(_4030, (_4472 + _4200), _4472);
            _4488 = (select(_4030, _4204, (-0.0f - min(-0.0f, (-0.0f - _4441)))) * _3468);
            _4489 = (select(_4030, _4205, (-0.0f - min(-0.0f, (-0.0f - _4442)))) * _3469);
            _4490 = (select(_4030, _4206, (-0.0f - min(-0.0f, (-0.0f - _4443)))) * _3470);
          } else {
            _4480 = _3688;
            _4481 = _3687;
            _4482 = _4018;
            _4483 = _4019;
            _4484 = _4020;
            _4485 = _4021;
            _4486 = _4022;
            _4487 = _4023;
            _4488 = _4024;
            _4489 = _4025;
            _4490 = _4026;
          }
        }
      } else {
        _4480 = _3688;
        _4481 = _3687;
        _4482 = _4018;
        _4483 = _4019;
        _4484 = _4020;
        _4485 = _4021;
        _4486 = _4022;
        _4487 = _4023;
        _4488 = _4024;
        _4489 = _4025;
        _4490 = _4026;
      }
    }
    if (_3651) {
      _4494 = max(0.0f, (0.3f - _3682)) * 0.23190688f;
      _4502 = ((_4494 * _3468) + _4488);
      _4503 = ((_4494 * _3469) + _4489);
      _4504 = ((_4494 * _3470) + _4490);
    } else {
      _4502 = _4488;
      _4503 = _4489;
      _4504 = _4490;
    }
    if (_3534) {
      _4508 = max(0.0f, (0.3f - _3682)) * 0.23190688f;
      _4516 = ((_4508 * _3468) + _4502);
      _4517 = ((_4508 * _3469) + _4503);
      _4518 = ((_4508 * _3470) + _4504);
    } else {
      _4516 = _4502;
      _4517 = _4503;
      _4518 = _4504;
    }
    _4520 = 1.0f - (_4480 * 0.85f);
    if (_3598) {
      _4524 = max(4.0f, _3656);
      _4525 = _4524 * _4524;
      _4527 = exp2(_4525 * -225.4211f);
      _4532 = exp2(_4525 * -29.807749f);
      _4540 = exp2(_4525 * -7.7149463f);
      _4546 = exp2(_4525 * -2.5444357f);
      _4548 = _4546 * 0.007f;
      _4553 = exp2(_4525 * -0.72497237f);
      _4568 = saturate(dot(float3(_3668, _3669, _3670), float3((-0.0f - _2594), (-0.0f - _2595), (-0.0f - _2596))) + 0.3f) * 0.31830987f;
      _4856 = ((_4568 * ((((((_4532 * 0.1f) + (_4527 * 0.233f)) + (_4540 * 0.118f)) + (_4546 * 0.113f)) + (_4553 * 0.358f)) + (exp2(_4525 * -0.19469568f) * 0.078f))) + _4516);
      _4857 = ((_4568 * (((((_4532 * 0.336f) + (_4527 * 0.455f)) + (_4540 * 0.198f)) + _4548) + (_4553 * 0.004f))) + _4517);
      _4858 = ((_4568 * (((_4532 * 0.344f) + (_4527 * 0.649f)) + _4548)) + _4518);
      _4859 = _4856 * _3671;
      _4860 = _4857 * _3672;
      _4861 = _4858 * _3673;
      _4863 = (_4485 * _3671) * _3468;
      _4865 = (_4486 * _3672) * _3469;
      _4867 = (_4487 * _3673) * _3470;
      bool __branch_chain_4855;
      if (_3527 == 97) {
        _4883 = _4863;
        _4884 = _4865;
        _4885 = _4867;
        _4886 = _4859;
        _4887 = _4860;
        _4888 = _4861;
        _4889 = _4482;
        _4890 = _4483;
        _4891 = _4484;
        _4892 = _3468;
        _4893 = _3469;
        _4894 = _3470;
        __branch_chain_4855 = true;
      } else {
        _4870 = _4863;
        _4871 = _4865;
        _4872 = _4867;
        _4873 = _4859;
        _4874 = _4860;
        _4875 = _4861;
        _4876 = _4482;
        _4877 = _4483;
        _4878 = _4484;
        _4879 = _3468;
        _4880 = _3469;
        _4881 = _3470;
        if (_3633) {
          _4883 = _4870;
          _4884 = _4871;
          _4885 = _4872;
          _4886 = _4873;
          _4887 = _4874;
          _4888 = _4875;
          _4889 = _4876;
          _4890 = _4877;
          _4891 = _4878;
          _4892 = _4879;
          _4893 = _4880;
          _4894 = _4881;
          __branch_chain_4855 = true;
        } else {
          _5024 = _4873;
          _5025 = _4874;
          _5026 = _4875;
          _5027 = _4876;
          _5028 = _4877;
          _5029 = _4878;
          _5030 = _4870;
          _5031 = _4871;
          _5032 = _4872;
          __branch_chain_4855 = false;
        }
      }
      if (__branch_chain_4855) {
        if ((_122 < 1000.0f) && (_3102 == 0.0h)) {
          if (!(abs(_2595) > 0.99f)) {
            _4902 = -0.0f - _2596;
            _4904 = rsqrt(dot(float3(_4902, 0.0f, _2594), float3(_4902, 0.0f, _2594)));  // [sem: invLength]
            _4908 = (_4904 * _4902);
            _4909 = (_4904 * _2594);
          } else {
            _4908 = 1.0f;
            _4909 = 0.0f;
          }
          _4911 = -0.0f - (_2595 * _4909);
          _4914 = (_4909 * _2594) - (_4908 * _2596);
          _4915 = _4908 * _2595;
          _4917 = rsqrt(dot(float3(_4911, _4914, _4915), float3(_4911, _4914, _4915)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _4925 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4908, 0.0f, _4909), float3(_3253, _3254, _3256)), dot(float3((_4917 * _4911), (_4914 * _4917), (_4917 * _4915)), float3(_3253, _3254, _3256))), 0.0f);
          _4929 = _4925.x + -0.5f;
          _4930 = _4925.y + -0.5f;
          _4931 = _4925.z + -0.5f;
          _4933 = rsqrt(dot(float3(_4929, _4930, _4931), float3(_4929, _4930, _4931)));  // [sem: invLength]
          _4937 = (_4929 * _4933) + _3562;
          _4938 = (_4930 * _4933) + _3563;
          _4939 = (_4931 * _4933) + _3564;
          _4941 = rsqrt(dot(float3(_4937, _4938, _4939), float3(_4937, _4938, _4939)));  // [sem: invLength]
          _4942 = _4937 * _4941;
          _4943 = _4938 * _4941;
          _4944 = _4939 * _4941;
          _4956 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _4957 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
          _4960 = saturate(_4956 * _4956);  // [sem: expr_sat]
          _4961 = saturate(_4957 * _4957);  // [sem: expr_sat]
          _4975 = dot(float3((-0.0f - _4942), (-0.0f - _4943), (-0.0f - _4944)), float3(_3668, _3669, _3670));
          _4977 = saturate(dot(float3(_4942, _4943, _4944), float3(_1020, _1021, _1022)));  // [sem: expr_sat]
          _4979 = saturate(1.0f - _4480);  // [sem: expr_sat]
          _4980 = _4979 * _4979;
          _4982 = (_4980 * _4980) * _4979;
          _4998 = 1.0f - ((_4481 * _4481) * 0.9999f);
          _5005 = (max((((3.1830987e-05f / (_4998 * _4998)) * (0.5f / ((((_4977 * 0.9999f) + 0.0001f) * _4975) + (_4977 * ((_4975 * 0.9999f) + 0.0001f))))) * (lerp(_4982, 1.0f, 0.08f))), 0.0f) * saturate(_4975)) + (exp2(log2(saturate(dot(float3(_1020, _1021, _1022), float3(_4942, _4943, _4944)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5010 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_4961 * _4961) * (3.0f - (_4961 * 2.0f)))) * (1.0f - ((_4960 * _4960) * (3.0f - (_4960 * 2.0f)))));
          _5024 = _4886;
          _5025 = _4887;
          _5026 = _4888;
          _5027 = _4889;
          _5028 = _4890;
          _5029 = _4891;
          _5030 = ((((_5010 * _3671) * _4892) * _5005) + _4883);
          _5031 = ((((_5010 * _3672) * _4893) * _5005) + _4884);
          _5032 = ((((_5010 * _3673) * _4894) * _5005) + _4885);
        } else {
          _5024 = _4886;
          _5025 = _4887;
          _5026 = _4888;
          _5027 = _4889;
          _5028 = _4890;
          _5029 = _4891;
          _5030 = _4883;
          _5031 = _4884;
          _5032 = _4885;
        }
      }
    } else {
      if (_3693) {
        _4578 = dot(float3(_3471, _3472, _3473), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _4581 = _4578 + (_3467 - (_4578 * _3467));
        _4588 = (pow(_3468, 1.2f));
        _4589 = (pow(_3469, 1.2f));
        _4590 = (pow(_3470, 1.2f));
        _4596 = saturate(abs(dot(float3(_3668, _3669, _3670), float3(_937, _938, _939))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4605 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4596, _3481, saturate(sqrt(sqrt(_3471)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4608 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4596, _3481, saturate(sqrt(sqrt(_3472)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4611 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4596, _3481, saturate(sqrt(sqrt(_3473)))), 0.0f);
        _4620 = min(0.99f, _4605.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4621 = min(0.99f, _4608.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4622 = min(0.99f, _4611.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4623 = min(0.99f, _4605.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4624 = min(0.99f, _4608.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4625 = min(0.99f, _4611.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4626 = _4620 * _4620;
        _4627 = _4621 * _4621;
        _4628 = _4622 * _4622;
        _4629 = _4623 * _4623;
        _4630 = _4624 * _4624;
        _4631 = _4625 * _4625;
        _4632 = _4629 * _4623;
        _4633 = _4630 * _4624;
        _4634 = _4631 * _4625;
        _4635 = 1.0f - _4626;
        _4636 = 1.0f - _4627;
        _4637 = 1.0f - _4628;
        _4647 = _4635 * _4635;
        _4648 = _4636 * _4636;
        _4649 = _4637 * _4637;
        _4650 = _4647 * _4635;
        _4651 = _4648 * _4636;
        _4652 = _4649 * _4637;
        _4660 = min(max(_3481, 0.18f), 0.6f);
        _4661 = _4660 * _4660;
        _4662 = _4661 * 0.25f;
        _4663 = _4661 * 4.0f;
        _4665 = (_4621 + _4620) + _4622;
        _4666 = _4620 / _4665;
        _4667 = _4621 / _4665;
        _4668 = _4622 / _4665;
        _4669 = dot(float3(_4661, _4662, _4663), float3(_4666, _4667, _4668));
        _4670 = _4669 * _4669;
        _4674 = (asin(min(max(dot(float3(_937, _938, _939), float3(_1020, _1021, _1022)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_937, _938, _939), float3(_3668, _3669, _3670)), -1.0f), 1.0f))) * 0.5f;
        _4675 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4666, _4667, _4668));
        _4685 = _4675 * _4675;
        _4708 = (_4624 + _4623) + _4625;
        _4712 = dot(float3(_4661, _4662, _4663), float3((_4623 / _4708), (_4624 / _4708), (_4625 / _4708)));
        _4716 = sqrt((_4712 * _4712) + (_4670 * 2.0f));
        _4734 = (_4712 * 3.0f) + (_4669 * 2.0f);
        _4741 = (((_4632 + _4623) * ((_4626 * 0.7f) + 1.0f)) * _4716) / ((_4734 * _4632) + _4623);
        _4742 = (((_4633 + _4624) * ((_4627 * 0.7f) + 1.0f)) * _4716) / ((_4734 * _4633) + _4624);
        _4743 = (((_4634 + _4625) * ((_4628 * 0.7f) + 1.0f)) * _4716) / ((_4734 * _4634) + _4625);
        _4747 = _4674 - (((_4685 * (((_4626 * 4.0f) * _4629) + (_4647 * 2.0f))) * (1.0f - ((_4629 * 2.0f) / _4647))) / _4650);
        _4754 = _4674 - (((_4685 * (((_4627 * 4.0f) * _4630) + (_4648 * 2.0f))) * (1.0f - ((_4630 * 2.0f) / _4648))) / _4651);
        _4761 = _4674 - (((_4685 * (((_4628 * 4.0f) * _4631) + (_4649 * 2.0f))) * (1.0f - ((_4631 * 2.0f) / _4649))) / _4652);
        _4769 = (1.0f - _935) * 2.1f;
        _4790 = (_935 * 0.31830987f) * saturate(_3682);
        _4837 = _4588;
        _4838 = _4589;
        _4839 = _4590;
        _4840 = (((_4581 * _3671) * _4588) * ((((((_4632 * _4626) / _4650) + ((_4623 * _4626) / _4635)) * _4769) * exp2((((_4747 * _4747) * -0.5f) / ((_4741 * _4741) + _4670)) * 1.442695f)) + _4482));
        _4841 = (((_4581 * _3672) * _4589) * ((((((_4633 * _4627) / _4651) + ((_4624 * _4627) / _4636)) * _4769) * exp2((((_4754 * _4754) * -0.5f) / ((_4742 * _4742) + _4670)) * 1.442695f)) + _4483));
        _4842 = (((_4581 * _3673) * _4590) * ((((((_4634 * _4628) / _4652) + ((_4625 * _4628) / _4637)) * _4769) * exp2((((_4761 * _4761) * -0.5f) / ((_4743 * _4743) + _4670)) * 1.442695f)) + _4484));
        _4843 = (_4790 * _4588);
        _4844 = (_4790 * _4589);
        _4845 = (_4790 * _4590);
        _4870 = ((_4485 * _3671) * _4837);
        _4871 = ((_4486 * _3672) * _4838);
        _4872 = ((_4487 * _3673) * _4839);
        _4873 = (_4843 * _3671);
        _4874 = (_4844 * _3672);
        _4875 = (_4845 * _3673);
        _4876 = _4840;
        _4877 = _4841;
        _4878 = _4842;
        _4879 = _4837;
        _4880 = _4838;
        _4881 = _4839;
        if (_3633) {
          _4883 = _4870;
          _4884 = _4871;
          _4885 = _4872;
          _4886 = _4873;
          _4887 = _4874;
          _4888 = _4875;
          _4889 = _4876;
          _4890 = _4877;
          _4891 = _4878;
          _4892 = _4879;
          _4893 = _4880;
          _4894 = _4881;
          if ((_122 < 1000.0f) && (_3102 == 0.0h)) {
            if (!(abs(_2595) > 0.99f)) {
              _4902 = -0.0f - _2596;
              _4904 = rsqrt(dot(float3(_4902, 0.0f, _2594), float3(_4902, 0.0f, _2594)));  // [sem: invLength]
              _4908 = (_4904 * _4902);
              _4909 = (_4904 * _2594);
            } else {
              _4908 = 1.0f;
              _4909 = 0.0f;
            }
            _4911 = -0.0f - (_2595 * _4909);
            _4914 = (_4909 * _2594) - (_4908 * _2596);
            _4915 = _4908 * _2595;
            _4917 = rsqrt(dot(float3(_4911, _4914, _4915), float3(_4911, _4914, _4915)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _4925 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4908, 0.0f, _4909), float3(_3253, _3254, _3256)), dot(float3((_4917 * _4911), (_4914 * _4917), (_4917 * _4915)), float3(_3253, _3254, _3256))), 0.0f);
            _4929 = _4925.x + -0.5f;
            _4930 = _4925.y + -0.5f;
            _4931 = _4925.z + -0.5f;
            _4933 = rsqrt(dot(float3(_4929, _4930, _4931), float3(_4929, _4930, _4931)));  // [sem: invLength]
            _4937 = (_4929 * _4933) + _3562;
            _4938 = (_4930 * _4933) + _3563;
            _4939 = (_4931 * _4933) + _3564;
            _4941 = rsqrt(dot(float3(_4937, _4938, _4939), float3(_4937, _4938, _4939)));  // [sem: invLength]
            _4942 = _4937 * _4941;
            _4943 = _4938 * _4941;
            _4944 = _4939 * _4941;
            _4956 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _4957 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
            _4960 = saturate(_4956 * _4956);  // [sem: expr_sat]
            _4961 = saturate(_4957 * _4957);  // [sem: expr_sat]
            _4975 = dot(float3((-0.0f - _4942), (-0.0f - _4943), (-0.0f - _4944)), float3(_3668, _3669, _3670));
            _4977 = saturate(dot(float3(_4942, _4943, _4944), float3(_1020, _1021, _1022)));  // [sem: expr_sat]
            _4979 = saturate(1.0f - _4480);  // [sem: expr_sat]
            _4980 = _4979 * _4979;
            _4982 = (_4980 * _4980) * _4979;
            _4998 = 1.0f - ((_4481 * _4481) * 0.9999f);
            _5005 = (max((((3.1830987e-05f / (_4998 * _4998)) * (0.5f / ((((_4977 * 0.9999f) + 0.0001f) * _4975) + (_4977 * ((_4975 * 0.9999f) + 0.0001f))))) * (lerp(_4982, 1.0f, 0.08f))), 0.0f) * saturate(_4975)) + (exp2(log2(saturate(dot(float3(_1020, _1021, _1022), float3(_4942, _4943, _4944)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5010 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_4961 * _4961) * (3.0f - (_4961 * 2.0f)))) * (1.0f - ((_4960 * _4960) * (3.0f - (_4960 * 2.0f)))));
            _5024 = _4886;
            _5025 = _4887;
            _5026 = _4888;
            _5027 = _4889;
            _5028 = _4890;
            _5029 = _4891;
            _5030 = ((((_5010 * _3671) * _4892) * _5005) + _4883);
            _5031 = ((((_5010 * _3672) * _4893) * _5005) + _4884);
            _5032 = ((((_5010 * _3673) * _4894) * _5005) + _4885);
          } else {
            _5024 = _4886;
            _5025 = _4887;
            _5026 = _4888;
            _5027 = _4889;
            _5028 = _4890;
            _5029 = _4891;
            _5030 = _4883;
            _5031 = _4884;
            _5032 = _4885;
          }
        } else {
          _5024 = _4873;
          _5025 = _4874;
          _5026 = _4875;
          _5027 = _4876;
          _5028 = _4877;
          _5029 = _4878;
          _5030 = _4870;
          _5031 = _4871;
          _5032 = _4872;
        }
      } else {
        if (_3650) {
          if (_3527 == 97) {
            _4883 = ((_4485 * _3671) * _3468);
            _4884 = ((_4486 * _3672) * _3469);
            _4885 = ((_4487 * _3673) * _3470);
            _4886 = (_4516 * _3671);
            _4887 = (_4517 * _3672);
            _4888 = (_4518 * _3673);
            _4889 = _4482;
            _4890 = _4483;
            _4891 = _4484;
            _4892 = _3468;
            _4893 = _3469;
            _4894 = _3470;
            if ((_122 < 1000.0f) && (_3102 == 0.0h)) {
              if (!(abs(_2595) > 0.99f)) {
                _4902 = -0.0f - _2596;
                _4904 = rsqrt(dot(float3(_4902, 0.0f, _2594), float3(_4902, 0.0f, _2594)));  // [sem: invLength]
                _4908 = (_4904 * _4902);
                _4909 = (_4904 * _2594);
              } else {
                _4908 = 1.0f;
                _4909 = 0.0f;
              }
              _4911 = -0.0f - (_2595 * _4909);
              _4914 = (_4909 * _2594) - (_4908 * _2596);
              _4915 = _4908 * _2595;
              _4917 = rsqrt(dot(float3(_4911, _4914, _4915), float3(_4911, _4914, _4915)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4925 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4908, 0.0f, _4909), float3(_3253, _3254, _3256)), dot(float3((_4917 * _4911), (_4914 * _4917), (_4917 * _4915)), float3(_3253, _3254, _3256))), 0.0f);
              _4929 = _4925.x + -0.5f;
              _4930 = _4925.y + -0.5f;
              _4931 = _4925.z + -0.5f;
              _4933 = rsqrt(dot(float3(_4929, _4930, _4931), float3(_4929, _4930, _4931)));  // [sem: invLength]
              _4937 = (_4929 * _4933) + _3562;
              _4938 = (_4930 * _4933) + _3563;
              _4939 = (_4931 * _4933) + _3564;
              _4941 = rsqrt(dot(float3(_4937, _4938, _4939), float3(_4937, _4938, _4939)));  // [sem: invLength]
              _4942 = _4937 * _4941;
              _4943 = _4938 * _4941;
              _4944 = _4939 * _4941;
              _4956 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4957 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
              _4960 = saturate(_4956 * _4956);  // [sem: expr_sat]
              _4961 = saturate(_4957 * _4957);  // [sem: expr_sat]
              _4975 = dot(float3((-0.0f - _4942), (-0.0f - _4943), (-0.0f - _4944)), float3(_3668, _3669, _3670));
              _4977 = saturate(dot(float3(_4942, _4943, _4944), float3(_1020, _1021, _1022)));  // [sem: expr_sat]
              _4979 = saturate(1.0f - _4480);  // [sem: expr_sat]
              _4980 = _4979 * _4979;
              _4982 = (_4980 * _4980) * _4979;
              _4998 = 1.0f - ((_4481 * _4481) * 0.9999f);
              _5005 = (max((((3.1830987e-05f / (_4998 * _4998)) * (0.5f / ((((_4977 * 0.9999f) + 0.0001f) * _4975) + (_4977 * ((_4975 * 0.9999f) + 0.0001f))))) * (lerp(_4982, 1.0f, 0.08f))), 0.0f) * saturate(_4975)) + (exp2(log2(saturate(dot(float3(_1020, _1021, _1022), float3(_4942, _4943, _4944)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5010 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_4961 * _4961) * (3.0f - (_4961 * 2.0f)))) * (1.0f - ((_4960 * _4960) * (3.0f - (_4960 * 2.0f)))));
              _5024 = _4886;
              _5025 = _4887;
              _5026 = _4888;
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = ((((_5010 * _3671) * _4892) * _5005) + _4883);
              _5031 = ((((_5010 * _3672) * _4893) * _5005) + _4884);
              _5032 = ((((_5010 * _3673) * _4894) * _5005) + _4885);
            } else {
              _5024 = _4886;
              _5025 = _4887;
              _5026 = _4888;
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4883;
              _5031 = _4884;
              _5032 = _4885;
            }
          } else {
            if ((uint)((int)(_3527) + (int)(-105)) < (uint)2) {
              _4837 = _3468;
              _4838 = _3469;
              _4839 = _3470;
              _4840 = _4482;
              _4841 = _4483;
              _4842 = _4484;
              _4843 = _4516;
              _4844 = _4517;
              _4845 = _4518;
              _4870 = ((_4485 * _3671) * _4837);
              _4871 = ((_4486 * _3672) * _4838);
              _4872 = ((_4487 * _3673) * _4839);
              _4873 = (_4843 * _3671);
              _4874 = (_4844 * _3672);
              _4875 = (_4845 * _3673);
              _4876 = _4840;
              _4877 = _4841;
              _4878 = _4842;
              _4879 = _4837;
              _4880 = _4838;
              _4881 = _4839;
              if (_3633) {
                _4883 = _4870;
                _4884 = _4871;
                _4885 = _4872;
                _4886 = _4873;
                _4887 = _4874;
                _4888 = _4875;
                _4889 = _4876;
                _4890 = _4877;
                _4891 = _4878;
                _4892 = _4879;
                _4893 = _4880;
                _4894 = _4881;
                if ((_122 < 1000.0f) && (_3102 == 0.0h)) {
                  if (!(abs(_2595) > 0.99f)) {
                    _4902 = -0.0f - _2596;
                    _4904 = rsqrt(dot(float3(_4902, 0.0f, _2594), float3(_4902, 0.0f, _2594)));  // [sem: invLength]
                    _4908 = (_4904 * _4902);
                    _4909 = (_4904 * _2594);
                  } else {
                    _4908 = 1.0f;
                    _4909 = 0.0f;
                  }
                  _4911 = -0.0f - (_2595 * _4909);
                  _4914 = (_4909 * _2594) - (_4908 * _2596);
                  _4915 = _4908 * _2595;
                  _4917 = rsqrt(dot(float3(_4911, _4914, _4915), float3(_4911, _4914, _4915)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4925 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4908, 0.0f, _4909), float3(_3253, _3254, _3256)), dot(float3((_4917 * _4911), (_4914 * _4917), (_4917 * _4915)), float3(_3253, _3254, _3256))), 0.0f);
                  _4929 = _4925.x + -0.5f;
                  _4930 = _4925.y + -0.5f;
                  _4931 = _4925.z + -0.5f;
                  _4933 = rsqrt(dot(float3(_4929, _4930, _4931), float3(_4929, _4930, _4931)));  // [sem: invLength]
                  _4937 = (_4929 * _4933) + _3562;
                  _4938 = (_4930 * _4933) + _3563;
                  _4939 = (_4931 * _4933) + _3564;
                  _4941 = rsqrt(dot(float3(_4937, _4938, _4939), float3(_4937, _4938, _4939)));  // [sem: invLength]
                  _4942 = _4937 * _4941;
                  _4943 = _4938 * _4941;
                  _4944 = _4939 * _4941;
                  _4956 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4957 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4960 = saturate(_4956 * _4956);  // [sem: expr_sat]
                  _4961 = saturate(_4957 * _4957);  // [sem: expr_sat]
                  _4975 = dot(float3((-0.0f - _4942), (-0.0f - _4943), (-0.0f - _4944)), float3(_3668, _3669, _3670));
                  _4977 = saturate(dot(float3(_4942, _4943, _4944), float3(_1020, _1021, _1022)));  // [sem: expr_sat]
                  _4979 = saturate(1.0f - _4480);  // [sem: expr_sat]
                  _4980 = _4979 * _4979;
                  _4982 = (_4980 * _4980) * _4979;
                  _4998 = 1.0f - ((_4481 * _4481) * 0.9999f);
                  _5005 = (max((((3.1830987e-05f / (_4998 * _4998)) * (0.5f / ((((_4977 * 0.9999f) + 0.0001f) * _4975) + (_4977 * ((_4975 * 0.9999f) + 0.0001f))))) * (lerp(_4982, 1.0f, 0.08f))), 0.0f) * saturate(_4975)) + (exp2(log2(saturate(dot(float3(_1020, _1021, _1022), float3(_4942, _4943, _4944)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5010 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_4961 * _4961) * (3.0f - (_4961 * 2.0f)))) * (1.0f - ((_4960 * _4960) * (3.0f - (_4960 * 2.0f)))));
                  _5024 = _4886;
                  _5025 = _4887;
                  _5026 = _4888;
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = ((((_5010 * _3671) * _4892) * _5005) + _4883);
                  _5031 = ((((_5010 * _3672) * _4893) * _5005) + _4884);
                  _5032 = ((((_5010 * _3673) * _4894) * _5005) + _4885);
                } else {
                  _5024 = _4886;
                  _5025 = _4887;
                  _5026 = _4888;
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4883;
                  _5031 = _4884;
                  _5032 = _4885;
                }
              } else {
                _5024 = _4873;
                _5025 = _4874;
                _5026 = _4875;
                _5027 = _4876;
                _5028 = _4877;
                _5029 = _4878;
                _5030 = _4870;
                _5031 = _4871;
                _5032 = _4872;
              }
            } else {
              if (!(_3656 >= 999.9f)) {
                _4821 = ((max(0.002f, _3656) * 0.4f) / ((_3526 * 100.0f) + 0.1f));
              } else {
                _4821 = 1000.0f;
              }
              _4822 = _4821 * _4821;
              _4832 = (((_3526 * 0.25f) * (0.022082746f / (_4520 * _4520))) * max(0.0f, (0.3f - _3682))) * ((exp2(_4822 * -0.48089835f) * 3.0f) + exp2(_4822 * -1.442695f));
              _4856 = (_4832 + _4516);
              _4857 = (_4832 + _4517);
              _4858 = (_4832 + _4518);
              _4859 = _4856 * _3671;
              _4860 = _4857 * _3672;
              _4861 = _4858 * _3673;
              _4863 = (_4485 * _3671) * _3468;
              _4865 = (_4486 * _3672) * _3469;
              _4867 = (_4487 * _3673) * _3470;
              bool __branch_chain_4855;
              if (_3527 == 97) {
                _4883 = _4863;
                _4884 = _4865;
                _4885 = _4867;
                _4886 = _4859;
                _4887 = _4860;
                _4888 = _4861;
                _4889 = _4482;
                _4890 = _4483;
                _4891 = _4484;
                _4892 = _3468;
                _4893 = _3469;
                _4894 = _3470;
                __branch_chain_4855 = true;
              } else {
                _4870 = _4863;
                _4871 = _4865;
                _4872 = _4867;
                _4873 = _4859;
                _4874 = _4860;
                _4875 = _4861;
                _4876 = _4482;
                _4877 = _4483;
                _4878 = _4484;
                _4879 = _3468;
                _4880 = _3469;
                _4881 = _3470;
                if (_3633) {
                  _4883 = _4870;
                  _4884 = _4871;
                  _4885 = _4872;
                  _4886 = _4873;
                  _4887 = _4874;
                  _4888 = _4875;
                  _4889 = _4876;
                  _4890 = _4877;
                  _4891 = _4878;
                  _4892 = _4879;
                  _4893 = _4880;
                  _4894 = _4881;
                  __branch_chain_4855 = true;
                } else {
                  _5024 = _4873;
                  _5025 = _4874;
                  _5026 = _4875;
                  _5027 = _4876;
                  _5028 = _4877;
                  _5029 = _4878;
                  _5030 = _4870;
                  _5031 = _4871;
                  _5032 = _4872;
                  __branch_chain_4855 = false;
                }
              }
              if (__branch_chain_4855) {
                if ((_122 < 1000.0f) && (_3102 == 0.0h)) {
                  if (!(abs(_2595) > 0.99f)) {
                    _4902 = -0.0f - _2596;
                    _4904 = rsqrt(dot(float3(_4902, 0.0f, _2594), float3(_4902, 0.0f, _2594)));  // [sem: invLength]
                    _4908 = (_4904 * _4902);
                    _4909 = (_4904 * _2594);
                  } else {
                    _4908 = 1.0f;
                    _4909 = 0.0f;
                  }
                  _4911 = -0.0f - (_2595 * _4909);
                  _4914 = (_4909 * _2594) - (_4908 * _2596);
                  _4915 = _4908 * _2595;
                  _4917 = rsqrt(dot(float3(_4911, _4914, _4915), float3(_4911, _4914, _4915)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _4925 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4908, 0.0f, _4909), float3(_3253, _3254, _3256)), dot(float3((_4917 * _4911), (_4914 * _4917), (_4917 * _4915)), float3(_3253, _3254, _3256))), 0.0f);
                  _4929 = _4925.x + -0.5f;
                  _4930 = _4925.y + -0.5f;
                  _4931 = _4925.z + -0.5f;
                  _4933 = rsqrt(dot(float3(_4929, _4930, _4931), float3(_4929, _4930, _4931)));  // [sem: invLength]
                  _4937 = (_4929 * _4933) + _3562;
                  _4938 = (_4930 * _4933) + _3563;
                  _4939 = (_4931 * _4933) + _3564;
                  _4941 = rsqrt(dot(float3(_4937, _4938, _4939), float3(_4937, _4938, _4939)));  // [sem: invLength]
                  _4942 = _4937 * _4941;
                  _4943 = _4938 * _4941;
                  _4944 = _4939 * _4941;
                  _4956 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _4957 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
                  _4960 = saturate(_4956 * _4956);  // [sem: expr_sat]
                  _4961 = saturate(_4957 * _4957);  // [sem: expr_sat]
                  _4975 = dot(float3((-0.0f - _4942), (-0.0f - _4943), (-0.0f - _4944)), float3(_3668, _3669, _3670));
                  _4977 = saturate(dot(float3(_4942, _4943, _4944), float3(_1020, _1021, _1022)));  // [sem: expr_sat]
                  _4979 = saturate(1.0f - _4480);  // [sem: expr_sat]
                  _4980 = _4979 * _4979;
                  _4982 = (_4980 * _4980) * _4979;
                  _4998 = 1.0f - ((_4481 * _4481) * 0.9999f);
                  _5005 = (max((((3.1830987e-05f / (_4998 * _4998)) * (0.5f / ((((_4977 * 0.9999f) + 0.0001f) * _4975) + (_4977 * ((_4975 * 0.9999f) + 0.0001f))))) * (lerp(_4982, 1.0f, 0.08f))), 0.0f) * saturate(_4975)) + (exp2(log2(saturate(dot(float3(_1020, _1021, _1022), float3(_4942, _4943, _4944)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5010 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_4961 * _4961) * (3.0f - (_4961 * 2.0f)))) * (1.0f - ((_4960 * _4960) * (3.0f - (_4960 * 2.0f)))));
                  _5024 = _4886;
                  _5025 = _4887;
                  _5026 = _4888;
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = ((((_5010 * _3671) * _4892) * _5005) + _4883);
                  _5031 = ((((_5010 * _3672) * _4893) * _5005) + _4884);
                  _5032 = ((((_5010 * _3673) * _4894) * _5005) + _4885);
                } else {
                  _5024 = _4886;
                  _5025 = _4887;
                  _5026 = _4888;
                  _5027 = _4889;
                  _5028 = _4890;
                  _5029 = _4891;
                  _5030 = _4883;
                  _5031 = _4884;
                  _5032 = _4885;
                }
              }
            }
          }
        } else {
          _4856 = _4516;
          _4857 = _4517;
          _4858 = _4518;
          _4859 = _4856 * _3671;
          _4860 = _4857 * _3672;
          _4861 = _4858 * _3673;
          _4863 = (_4485 * _3671) * _3468;
          _4865 = (_4486 * _3672) * _3469;
          _4867 = (_4487 * _3673) * _3470;
          bool __branch_chain_4855;
          if (_3527 == 97) {
            _4883 = _4863;
            _4884 = _4865;
            _4885 = _4867;
            _4886 = _4859;
            _4887 = _4860;
            _4888 = _4861;
            _4889 = _4482;
            _4890 = _4483;
            _4891 = _4484;
            _4892 = _3468;
            _4893 = _3469;
            _4894 = _3470;
            __branch_chain_4855 = true;
          } else {
            _4870 = _4863;
            _4871 = _4865;
            _4872 = _4867;
            _4873 = _4859;
            _4874 = _4860;
            _4875 = _4861;
            _4876 = _4482;
            _4877 = _4483;
            _4878 = _4484;
            _4879 = _3468;
            _4880 = _3469;
            _4881 = _3470;
            if (_3633) {
              _4883 = _4870;
              _4884 = _4871;
              _4885 = _4872;
              _4886 = _4873;
              _4887 = _4874;
              _4888 = _4875;
              _4889 = _4876;
              _4890 = _4877;
              _4891 = _4878;
              _4892 = _4879;
              _4893 = _4880;
              _4894 = _4881;
              __branch_chain_4855 = true;
            } else {
              _5024 = _4873;
              _5025 = _4874;
              _5026 = _4875;
              _5027 = _4876;
              _5028 = _4877;
              _5029 = _4878;
              _5030 = _4870;
              _5031 = _4871;
              _5032 = _4872;
              __branch_chain_4855 = false;
            }
          }
          if (__branch_chain_4855) {
            if ((_122 < 1000.0f) && (_3102 == 0.0h)) {
              if (!(abs(_2595) > 0.99f)) {
                _4902 = -0.0f - _2596;
                _4904 = rsqrt(dot(float3(_4902, 0.0f, _2594), float3(_4902, 0.0f, _2594)));  // [sem: invLength]
                _4908 = (_4904 * _4902);
                _4909 = (_4904 * _2594);
              } else {
                _4908 = 1.0f;
                _4909 = 0.0f;
              }
              _4911 = -0.0f - (_2595 * _4909);
              _4914 = (_4909 * _2594) - (_4908 * _2596);
              _4915 = _4908 * _2595;
              _4917 = rsqrt(dot(float3(_4911, _4914, _4915), float3(_4911, _4914, _4915)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _4925 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4908, 0.0f, _4909), float3(_3253, _3254, _3256)), dot(float3((_4917 * _4911), (_4914 * _4917), (_4917 * _4915)), float3(_3253, _3254, _3256))), 0.0f);
              _4929 = _4925.x + -0.5f;
              _4930 = _4925.y + -0.5f;
              _4931 = _4925.z + -0.5f;
              _4933 = rsqrt(dot(float3(_4929, _4930, _4931), float3(_4929, _4930, _4931)));  // [sem: invLength]
              _4937 = (_4929 * _4933) + _3562;
              _4938 = (_4930 * _4933) + _3563;
              _4939 = (_4931 * _4933) + _3564;
              _4941 = rsqrt(dot(float3(_4937, _4938, _4939), float3(_4937, _4938, _4939)));  // [sem: invLength]
              _4942 = _4937 * _4941;
              _4943 = _4938 * _4941;
              _4944 = _4939 * _4941;
              _4956 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _4957 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
              _4960 = saturate(_4956 * _4956);  // [sem: expr_sat]
              _4961 = saturate(_4957 * _4957);  // [sem: expr_sat]
              _4975 = dot(float3((-0.0f - _4942), (-0.0f - _4943), (-0.0f - _4944)), float3(_3668, _3669, _3670));
              _4977 = saturate(dot(float3(_4942, _4943, _4944), float3(_1020, _1021, _1022)));  // [sem: expr_sat]
              _4979 = saturate(1.0f - _4480);  // [sem: expr_sat]
              _4980 = _4979 * _4979;
              _4982 = (_4980 * _4980) * _4979;
              _4998 = 1.0f - ((_4481 * _4481) * 0.9999f);
              _5005 = (max((((3.1830987e-05f / (_4998 * _4998)) * (0.5f / ((((_4977 * 0.9999f) + 0.0001f) * _4975) + (_4977 * ((_4975 * 0.9999f) + 0.0001f))))) * (lerp(_4982, 1.0f, 0.08f))), 0.0f) * saturate(_4975)) + (exp2(log2(saturate(dot(float3(_1020, _1021, _1022), float3(_4942, _4943, _4944)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5010 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_4961 * _4961) * (3.0f - (_4961 * 2.0f)))) * (1.0f - ((_4960 * _4960) * (3.0f - (_4960 * 2.0f)))));
              _5024 = _4886;
              _5025 = _4887;
              _5026 = _4888;
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = ((((_5010 * _3671) * _4892) * _5005) + _4883);
              _5031 = ((((_5010 * _3672) * _4893) * _5005) + _4884);
              _5032 = ((((_5010 * _3673) * _4894) * _5005) + _4885);
            } else {
              _5024 = _4886;
              _5025 = _4887;
              _5026 = _4888;
              _5027 = _4889;
              _5028 = _4890;
              _5029 = _4891;
              _5030 = _4883;
              _5031 = _4884;
              _5032 = _4885;
            }
          }
        }
      }
    }
    _5039 = _5024 + _3103;
    _5040 = _5025 + _3104;
    _5041 = _5026 + _3105;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5039 += _rndx_foliageTransR;
    _5040 += _rndx_foliageTransG;
    _5041 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5044 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5044)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5044)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5039)), (half)(half(_5040)), (half)(half(_5041)), 1.0f);
    }
    _5059 = ((uint)(_3527 & 24) > (uint)23);
    if (_3601) {
      _5076 = saturate(exp2((_3596 * _3596) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5076 = select((_cavityParams.z > 0.0f), select(_187, 0.0f, _1014), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      _5099 = (-0.0f - saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth)));
    } else {
      _5099 = -0.0f;
    }
    _5111 = exp2((((_5099 * _underwaterLightExtinction) * _underwatertExtinctionScale.x) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5124 = select(_3598, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5076) * select((_186 && _5059), (1.0f - _1014), 1.0f)));
    _5128 = min(60000.0f, ((((_2813 * _2552) * _2818) - min(0.0f, (-0.0f - (_5030 * _5111)))) * _5124));
    _5129 = min(60000.0f, ((((_2814 * _2553) * _2818) - min(0.0f, (-0.0f - (_5031 * _5111)))) * _5124));
    _5130 = min(60000.0f, ((((_2815 * _2554) * _2818) - min(0.0f, (-0.0f - (_5032 * _5111)))) * _5124));
    _5133 = 1.0f - _renderParams.x;
    _5147 = select(((_3597 == 54) || ((_3527 & -5) == 33)), 0.0f, _3102);
    _5148 = float(half((_renderParams.x * _3471) + _5133));
    _5149 = float(half((_renderParams.x * _3472) + _5133));
    _5150 = float(half((_renderParams.x * _3473) + _5133));
    if (_3570) {
      _5157 = saturate(((_5148 + _5149) + _5150) * 1.2f);  // [sem: expr_sat]
    } else {
      _5157 = 1.0f;  // [sem: expr_sat]
    }
    _5158 = float(_5147);
    _5164 = (0.7f / min(max(max(max(_5148, _5149), _5150), 0.01f), 0.7f)) * _5157;
    _5171 = ((_5164 * _5148) + -0.04f) * _5158;
    _5172 = ((_5164 * _5149) + -0.04f) * _5158;
    _5173 = ((_5164 * _5150) + -0.04f) * _5158;
    _5174 = _5171 + 0.04f;
    _5175 = _5172 + 0.04f;
    _5176 = _5173 + 0.04f;
    if (_3627 || (_3692 || (_3691 || ((_3527 == 33) || (_3527 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5188 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1028), (1.0f - max(0.02f, float(_278)))), 0.0f);
      _5192 = _5188.x;
      _5193 = _5188.y;
    } else {
      _5192 = _2811;
      _5193 = _2812;
    }
    _5197 = (_5192 * _5174) + _5193;
    _5198 = (_5192 * _5175) + _5193;
    _5199 = (_5192 * _5176) + _5193;
    _5201 = (1.0f - _5192) - _5193;
    _5208 = ((0.96f - _5171) * 0.04761905f) + _5174;
    _5209 = ((0.96f - _5172) * 0.04761905f) + _5175;
    _5210 = ((0.96f - _5173) * 0.04761905f) + _5176;
    _5227 = saturate(1.0f - _3097);  // [sem: expr_sat]
    _5228 = (((_5197 * _5208) / (1.0f - (_5201 * _5208))) * _5201) * _5227;
    _5229 = (((_5198 * _5209) / (1.0f - (_5201 * _5209))) * _5201) * _5227;
    _5230 = (((_5199 * _5210) / (1.0f - (_5201 * _5210))) * _5201) * _5227;
    _5241 = float(1.0h - _5147);
    _5251 = half(((_5148 * _5241) * saturate((1.0f - _5197) - _5228)) + _5228);
    _5252 = half(((_5149 * _5241) * saturate((1.0f - _5198) - _5229)) + _5229);
    _5253 = half(((_5150 * _5241) * saturate((1.0f - _5199) - _5230)) + _5230);
    if (_3527 == 65) {
      _5263 = max(1e-06f, _exposure2.x);
      _5271 = (exp2(log2(saturate(dot(float3(_3510, _3511, _3512), float3(_1020, _1021, _1022)))) * 16.0f) * 50.265484f) / (((_5263 * _5263) * 1e+06f) + 1.0f);
      _5288 = (((((float(_5251) * _5039) * _5271) - _5039) * _978) + _5039);
      _5289 = (((((float(_5252) * _5040) * _5271) - _5040) * _978) + _5040);
      _5290 = (((((float(_5253) * _5041) * _5271) - _5041) * _978) + _5041);
    } else {
      _5288 = _5039;
      _5289 = _5040;
      _5290 = _5041;
    }
    _5295 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x) * 0.31830987f;
    if (_3598 && (_renderParams2.x == 0.0f)) {
      _5317 = true;
      _5318 = (half)(exp2((half)((half)(log2(_5251)) * 0.5h)));
      _5319 = (half)(exp2((half)((half)(log2(_5252)) * 0.5h)));
      _5320 = (half)(exp2((half)((half)(log2(_5253)) * 0.5h)));
    } else {
      _5317 = false;
      _5318 = _5251;
      _5319 = _5252;
      _5320 = _5253;
    }
    _5321 = float(_5318);
    _5322 = float(_5319);
    _5323 = float(_5320);
    _5327 = (min(65535.0f, _5027) + _3106) + (_5321 * ((_5295 * _3459) + _5288));
    _5328 = (min(65535.0f, _5028) + _3107) + (_5322 * ((_5295 * _3460) + _5289));
    _5329 = (min(65535.0f, _5029) + _3108) + (_5323 * ((_5295 * _3461) + _5290));
    _5358 = exp2((saturate(_448) * 20.0f) + -8.0f) + -0.00390625f;
    _5359 = _5358 * select((_445 < 0.04045f), (_445 * 0.07739938f), exp2(log2((_445 + 0.055f) * 0.94786733f) * 2.4f));
    _5360 = _5358 * select((_446 < 0.04045f), (_446 * 0.07739938f), exp2(log2((_446 + 0.055f) * 0.94786733f) * 2.4f));
    _5361 = _5358 * select((_447 < 0.04045f), (_447 * 0.07739938f), exp2(log2((_447 + 0.055f) * 0.94786733f) * 2.4f));
    _5374 = ((_5359 * 0.61312f) + (_5360 * 0.33951f)) + (_5361 * 0.04737f);
    _5375 = ((_5359 * 0.0702f) + (_5360 * 0.91636f)) + (_5361 * 0.01345f);
    _5376 = ((_5359 * 0.02062f) + (_5360 * 0.10958f)) + (_5361 * 0.8698f);
    if (_373) {
      _5382 = (_5374 + _5327);
      _5383 = (_5375 + _5328);
      _5384 = (_5376 + _5329);
    } else {
      _5382 = _5327;
      _5383 = _5328;
      _5384 = _5329;
    }
    _5394 = (_5382 * select(_5317, _5321, 1.0f)) + (_5128 * _5158);
    _5395 = (_5383 * select(_5317, _5322, 1.0f)) + (_5129 * _5158);
    _5396 = (_5384 * select(_5317, _5323, 1.0f)) + (_5130 * _5158);
    if (!(((_130 || _132) || _134) || _136)) {
      _5398 = QuadReadLaneAt(_5394, 0);
      _5399 = QuadReadLaneAt(_5395, 0);
      _5400 = QuadReadLaneAt(_5396, 0);
      _5401 = QuadReadLaneAt(_5394, 1);
      _5402 = QuadReadLaneAt(_5395, 1);
      _5403 = QuadReadLaneAt(_5396, 1);
      _5407 = QuadReadLaneAt(_5394, 2);
      _5408 = QuadReadLaneAt(_5395, 2);
      _5409 = QuadReadLaneAt(_5396, 2);
      _5413 = QuadReadLaneAt(_5394, 3);
      _5414 = QuadReadLaneAt(_5395, 3);
      _5415 = QuadReadLaneAt(_5396, 3);
      _5423 = ((((_5401 + _5398) + _5407) + _5413) * 0.25f);
      _5424 = ((((_5402 + _5399) + _5408) + _5414) * 0.25f);
      _5425 = ((((_5403 + _5400) + _5409) + _5415) * 0.25f);
    } else {
      _5423 = _5394;
      _5424 = _5395;
      _5425 = _5396;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _5430 = dot(float3(_5423, _5424, _5425), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _5423), min(60000.0f, _5424), min(60000.0f, _5425), min(60000.0f, select((_1619 != 0), (-0.0f - _5430), _5430)));
    }
    if (_5059) {
      _5451 = ((_5147 == 0.0h) && (((_5318 < 0.010002136h) && (_5319 < 0.010002136h)) && (_5320 < 0.010002136h)));
    } else {
      _5451 = false;
    }
    if ((_5059 || ((_3527 == 96) || _3598)) || ((_122 <= 10.0f) && _3627)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5128)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5129)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5130)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2564)))))));
      _5481 = _5382;
      _5482 = _5383;
      _5483 = _5384;
    } else {
      _5481 = (_5382 + _5128);
      _5482 = (_5383 + _5129);
      _5483 = (_5384 + _5130);
    }
    if (_373 && ((uint)((int)(_3527) + (int)(-52)) > (uint)15)) {
      _5488 = dot(float3(_5374, _5375, _5376), float3(0.212671f, 0.71516f, 0.072169f));
      _5492 = max((max(_5488, 1.0f) / max(_5488, 0.1f)), 0.0f);
      _5503 = ((_5481 - _5374) + (_5492 * _5374));
      _5504 = ((_5482 - _5375) + (_5492 * _5375));
      _5505 = ((_5483 - _5376) + (_5492 * _5376));
    } else {
      _5503 = _5481;
      _5504 = _5482;
      _5505 = _5483;
    }
    _5506 = min(60000.0f, _5503);
    _5507 = min(60000.0f, _5504);
    _5508 = min(60000.0f, _5505);
    if (!_127) {
      [branch]
      if (_5451) {
        _5513 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _5514 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _5515 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _5520 = (_5513 + _5506);
        _5521 = (_5514 + _5507);
        _5522 = (_5515 + _5508);
      } else {
        _5520 = _5506;
        _5521 = _5507;
        _5522 = _5508;
      }
      if (!(_renderParams.y == 0.0f)) {
        _5531 = dot(float3(_5520, _5521, _5522), float3(0.212671f, 0.71516f, 0.072169f));
        _5532 = min((max(0.01f, _exposure3.w) * 4096.0f), _5531);
        _5536 = max(1e-09f, _5531);
        _5541 = ((_5532 * _5520) / _5536);
        _5542 = ((_5532 * _5521) / _5536);
        _5543 = ((_5532 * _5522) / _5536);
      } else {
        _5541 = _5520;
        _5542 = _5521;
        _5543 = _5522;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_118 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_954.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5541 *= _rndx_ao;
        _5542 *= _rndx_ao;
        _5543 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_5541, _5542, _5543, 1.0f);
    }
  }
}
