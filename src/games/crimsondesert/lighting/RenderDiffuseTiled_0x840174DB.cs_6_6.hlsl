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

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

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
  int _71;
  int _72;
  int4 _80;
  int _81;
  int _82;
  int _83;
  int _84;
  int _90;
  int _94;
  uint _100;
  uint _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _108;
  float _109;
  float _110;
  float _111;
  float _113;
  uint2 _116;
  int _118;
  float _120;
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
  half _527;
  float _528;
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
  bool _970;
  bool _971;
  bool _974;
  bool _975;
  bool _976;
  float _994;
  float _1005;
  float _1006;
  half _1016;
  half _1017;
  half _1018;
  half _1019;
  half _1020;
  float _1021;
  float _1022;
  float _1034;
  bool _1057;
  float _1066;
  float _1107;
  float _1108;
  float _1199;
  float _1277;
  float _1458;
  float _1459;
  float _1460;
  float _1461;
  int _1462;
  float _1625;
  int _1626;
  float _1683;
  float _1722;
  float _1809;
  float _1810;
  float _1811;
  float _1812;
  float _1814;
  float _1815;
  float _1816;
  float _1817;
  float _1821;
  float _1822;
  float _1823;
  float _1824;
  float _1825;
  float _1851;
  half _1877;
  bool _1892;
  half _1935;
  int _1936;
  float _1937;
  float _1938;
  float _1939;
  float _1957;
  float _2061;
  float _2080;
  float _2084;
  float _2108;
  float _2214;
  bool _2215;
  float _2216;
  float _2233;
  float _2242;
  float _2259;
  float _2374;
  int _2375;
  int _2376;
  float _2377;
  float _2378;
  float _2379;
  float _2380;
  float _2542;
  float _2543;
  float _2544;
  float _2545;
  float _2626;
  float _2639;
  float _2640;
  float _2641;
  float _2695;
  float _2696;
  float _2760;
  float _2761;
  float _2762;
  float _2831;
  float _2832;
  float _2833;
  float _2848;
  float _2849;
  float _2850;
  float _2851;
  float _2852;
  bool _2914;
  bool _2915;
  float _2953;
  float _2954;
  float _2955;
  float _2956;
  float _3022;
  float _3025;
  float _3026;
  float _3027;
  float _3028;
  float _3063;
  float _3064;
  float _3065;
  float _3080;
  float _3081;
  float _3082;
  float _3083;
  float _3112;
  float _3113;
  float _3114;
  float _3115;
  float _3116;
  half _3123;
  half _3124;
  half _3125;
  half _3126;
  half _3127;
  float _3128;
  float _3134;
  half _3135;
  half _3136;
  half _3137;
  half _3138;
  half _3139;
  float _3140;
  float _3141;
  float _3142;
  float _3143;
  float _3144;
  float _3145;
  half _3182;
  half _3183;
  half _3184;
  float _3199;
  float _3200;
  float _3201;
  float _3225;
  float _3259;
  float _3283;
  float _3348;
  float _3446;
  float _3447;
  float _3448;
  bool _3516;
  bool _3537;
  bool _3539;
  bool _3540;
  float _3563;
  int _3564;
  float _3565;
  float _3566;
  float _3567;
  float _3568;
  float _3615;
  float _3616;
  float _3653;
  float _3660;
  float _3661;
  float _3662;
  bool _3688;
  bool _3691;
  bool _3692;
  float _3709;
  float _3710;
  float _3711;
  float _3751;
  float _3893;
  float _4059;
  float _4060;
  float _4061;
  float _4062;
  float _4063;
  float _4064;
  float _4065;
  float _4066;
  float _4067;
  float _4239;
  float _4240;
  float _4241;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4337;
  float _4338;
  float _4339;
  float _4378;
  float _4379;
  float _4380;
  float _4383;
  float _4384;
  float _4385;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4415;
  float _4416;
  float _4484;
  float _4485;
  float _4486;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4491;
  float _4523;
  float _4524;
  float _4525;
  float _4526;
  float _4527;
  float _4528;
  float _4529;
  float _4530;
  float _4531;
  float _4532;
  float _4533;
  float _4545;
  float _4546;
  float _4547;
  float _4559;
  float _4560;
  float _4561;
  float _4864;
  float _4880;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4899;
  float _4900;
  float _4901;
  float _4913;
  float _4914;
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
  float _4926;
  float _4927;
  float _4928;
  float _4929;
  float _4930;
  float _4931;
  float _4932;
  float _4933;
  float _4934;
  float _4935;
  float _4936;
  float _4937;
  float _4951;
  float _4952;
  float _5067;
  float _5068;
  float _5069;
  float _5070;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5075;
  float _5119;
  float _5156;
  float _5157;
  float _5158;
  float _5323;
  float _5324;
  float _5325;
  float _5326;
  float _5327;
  float _5328;
  float _5345;
  float _5638;
  float _5639;
  float _5640;
  half _5679;
  float _5680;
  float _5718;
  float _5719;
  float _5814;
  float _5815;
  float _5816;
  bool _5843;
  half _5844;
  half _5845;
  half _5846;
  float _5908;
  float _5909;
  float _5910;
  float _5949;
  float _5950;
  float _5951;
  bool _5977;
  float _6019;
  float _6020;
  float _6021;
  float _6041;
  float _6042;
  float _6043;
  float _6058;
  float _6059;
  float _6060;
  float _6079;
  float _6080;
  float _6081;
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
  float _333;
  bool _334;
  half4 _337;
  float4 _352;
  bool _374;
  float _375;
  float _376;
  float _377;
  float _379;
  float _381;
  float _383;
  float _384;
  float _385;
  float _386;
  float _388;
  float _389;
  float _390;
  float _391;
  float _393;
  float _394;
  float _395;
  float _396;
  float _398;
  float _399;
  float _400;
  float _401;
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
  float4 _442;
  uint _470;
  int _472;
  float4 _479;
  float _480;
  float _481;
  float _490;
  bool _501;
  bool _502;
  bool _503;
  int _506;
  float _509;
  float _512;
  float _540;
  float _541;
  float _543;
  float _544;
  float _545;
  float _559;
  float _576;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _590;
  float _592;
  int _596;
  int _600;
  float _606;
  float _610;
  float _611;
  float _612;
  float _613;
  float _617;
  float _623;
  float _625;
  float _627;
  float _629;
  float _630;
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
  bool _962;
  bool _967;
  float _979;
  bool _981;
  bool _982;
  float _985;
  bool _987;
  bool _989;
  uint _996;
  half _1007;
  bool _1011;
  int _1023;
  bool _1024;
  bool _1025;
  bool _1026;
  float _1027;
  float _1028;
  float _1029;
  float _1030;
  float _1035;
  int _1036;
  bool _1037;
  float _1068;
  float _1069;
  float _1070;
  float _1072;
  float _1073;
  float _1074;
  float _1076;
  float _1077;
  float _1078;
  float _1080;
  float _1081;
  float _1082;
  float _1094;
  float2 _1101;
  float _1110;
  float _1112;
  float _1115;
  float _1116;
  float _1124;
  float _1126;
  float _1127;
  float _1130;
  float _1131;
  int _1134;
  int _1135;
  float _1136;
  float _1137;
  float _1140;
  float _1141;
  float _1142;
  float _1143;
  int4 _1146;
  int _1169;
  float _1190;
  float _1191;
  float _1192;
  float _1194;
  float _1195;
  float _1196;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  float _1214;
  float _1231;
  float _1232;
  float _1235;
  bool _1250;
  float _1252;
  float _1254;
  bool _1258;
  float _1261;
  float _1262;
  float _1263;
  float _1283;
  float _1285;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  float _1299;
  float _1312;
  float _1313;
  float _1314;
  float _1315;
  int _1317;
  int _1318;
  int _1319;
  int _1320;
  bool _1342;
  int _1344;
  bool _1346;
  int _1348;
  bool _1350;
  int _1352;
  bool _1354;
  bool _1367;
  bool _1369;
  bool _1378;
  bool _1400;
  int4 _1464;
  float _1483;
  float _1484;
  float _1485;
  float _1487;
  float _1492;
  float _1507;
  float _1508;
  float _1509;
  float _1511;
  float _1516;
  float _1531;
  float _1532;
  float _1533;
  float _1535;
  float _1540;
  float _1555;
  float _1556;
  float _1557;
  float _1559;
  float _1564;
  float _1567;
  float _1584;
  float _1585;
  float _1586;
  float _1587;
  float _1592;
  float _1594;
  float _1596;
  float _1598;
  float _1600;
  float _1601;
  float _1602;
  float _1603;
  int _1606;
  int _1607;
  int _1615;
  int _1617;
  float _1628;
  float _1630;
  float _1633;
  float _1636;
  uint _1637;
  half4 _1639;
  uint _1644;
  half4 _1645;
  half4 _1650;
  half4 _1655;
  float _1660;
  float _1669;
  float _1674;
  float _1685;
  float _1687;
  bool _1688;
  float _1689;
  float4 _1692;
  float _1697;
  float _1699;
  float _1701;
  float _1702;
  float _1703;
  float _1704;
  float _1717;
  float _1763;
  float _1764;
  float _1765;
  float _1781;
  float _1782;
  float _1783;
  float _1788;
  float _1804;
  float _1832;
  float _1833;
  float _1834;
  float _1842;
  float _1843;
  float _1844;
  float _1852;
  float _1858;
  float _1868;
  float _1869;
  float _1870;
  float _1872;
  float _1878;
  bool _1884;
  bool _1894;
  half _1897;
  uint _1920;
  int _1922;
  float4 _1929;
  float _1930;
  float _1931;
  float _1940;
  float _1941;
  float _1945;
  float _1948;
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
  float _1976;
  float _1977;
  float _1979;
  float _1983;
  float _1987;
  float _1989;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2003;
  float _2010;
  int _2012;
  bool _2015;
  float _2017;
  float _2018;
  float _2019;
  float _2020;
  float _2021;
  float _2023;
  float _2026;
  float _2052;
  float _2063;
  float _2069;
  float _2086;
  float _2090;
  float _2094;
  float _2109;
  float _2110;
  float _2123;
  float _2124;
  float _2125;
  float _2126;
  float _2143;
  float _2144;
  float _2145;
  float _2146;
  float _2166;
  float _2175;
  float _2182;
  float _2184;
  float _2200;
  float _2217;
  float _2218;
  bool _2220;
  float _2238;
  float _2252;
  float _2260;
  int _2261;
  bool _2262;
  float _2269;
  float _2270;
  float _2273;
  float _2274;
  int _2277;
  int _2278;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  float _2291;
  float _2294;
  int4 _2310;
  int _2317;
  float _2346;
  float _2347;
  float _2348;
  float _2349;
  uint _2381;
  half4 _2383;
  float _2396;
  uint _2402;
  half4 _2403;
  float _2416;
  half4 _2426;
  float _2439;
  half4 _2449;
  float _2462;
  float _2480;
  float _2481;
  float _2482;
  float _2491;
  float _2500;
  float _2501;
  float _2503;
  float _2510;
  float _2548;
  float _2550;
  float _2557;
  float _2561;
  float _2562;
  float _2569;
  float _2577;
  float _2587;
  float _2588;
  float _2589;
  float _2601;
  float _2606;
  bool _2607;
  int _2609;
  float _2616;
  float _2628;
  bool _2629;
  float _2630;
  float _2631;
  float _2632;
  float _2633;
  float _2643;
  float _2644;
  float _2645;
  bool _2647;
  float _2648;
  float _2649;
  float _2650;
  float2 _2665;
  float2 _2671;
  float _2678;
  float _2679;
  float _2681;
  float _2689;
  float _2691;
  float _2698;
  float _2701;
  float _2702;
  float _2704;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  float _2713;
  float _2714;
  float4 _2719;
  float _2723;
  float _2724;
  float _2725;
  float _2727;
  float _2731;
  float _2732;
  float _2733;
  float _2735;
  float2 _2748;
  float _2755;
  float _2768;
  float2 _2773;
  float2 _2778;
  float _2782;
  float _2784;
  float _2801;
  float _2805;
  float _2806;
  float _2807;
  float _2814;
  float2 _2838;
  float _2855;
  float _2857;
  float _2859;
  float _2861;
  float _2862;
  float _2863;
  float _2864;
  float _2885;
  float _2887;
  float _2888;
  float _2889;
  float4 _2895;
  int _2919;
  bool _2925;
  int _2928;
  int _2929;
  float _2935;
  float _2936;
  float4 _2947;
  float _2958;
  float _2960;
  float _2963;
  float _2966;
  float _2979;
  float _2980;
  float _2981;
  float _2986;
  int _2988;
  float _2991;
  float _3002;
  float _3020;
  float _3032;
  bool _3033;
  float _3036;
  float _3084;
  float _3085;
  float _3086;
  float _3091;
  float _3094;
  float _3101;
  float _3102;
  half4 _3147;
  uint _3154;
  float _3170;
  float _3171;
  float _3172;
  float _3174;
  float _3186;
  bool _3187;
  float _3190;
  float _3193;
  float _3194;
  float _3196;
  float _3197;
  float _3204;
  float _3208;
  float _3210;
  float _3214;
  float _3216;
  float _3217;
  float _3220;
  float _3227;
  float _3232;
  float _3234;
  float _3242;
  float _3244;
  float _3248;
  float _3250;
  float _3251;
  float _3254;
  float _3261;
  float _3266;
  float _3268;
  float _3274;
  float _3275;
  float _3276;
  float _3277;
  float _3285;
  float _3287;
  float _3288;
  float _3289;
  float _3290;
  float _3291;
  float _3292;
  float _3293;
  float _3299;
  float _3304;
  float _3306;
  float _3310;
  float _3318;
  float _3325;
  float2 _3353;
  int _3357;
  float _3370;
  float _3371;
  float _3375;
  float _3377;
  float _3393;
  float _3394;
  float _3395;
  float _3411;
  float _3413;
  float _3419;
  float _3427;
  float _3431;
  float _3434;
  float _3440;
  float _3459;
  float _3460;
  float _3468;
  float _3470;
  float _3477;
  float _3478;
  float _3479;
  float _3480;
  float _3496;
  float _3497;
  float _3498;
  float _3500;
  float _3502;
  float _3504;
  float _3505;
  float _3506;
  float _3507;
  float _3508;
  float _3509;
  float _3510;
  float _3518;
  float _3519;
  bool _3522;
  bool _3525;
  bool _3534;
  float _3547;
  float _3548;
  float _3549;
  uint16_t _3551;
  bool _3571;
  float _3575;
  float _3576;
  float _3577;
  float _3578;
  float _3580;
  float _3581;
  float _3589;
  float _3594;
  float _3595;
  float _3596;
  float _3598;
  float _3599;
  float _3600;
  float _3601;
  bool _3602;
  float _3606;
  float _3622;
  float _3632;
  float _3633;
  float _3634;
  float _3635;
  int _3636;
  bool _3637;
  bool _3640;
  float _3643;
  float _3654;
  float _3663;
  float _3664;
  bool _3666;
  float _3668;
  float _3669;
  float _3670;
  bool _3671;
  bool _3674;
  float _3697;
  float _3700;
  float _3703;
  float _3704;
  float _3706;
  float _3707;
  float _3712;
  float _3713;
  float _3714;
  float _3715;
  float _3716;
  float _3717;
  float _3719;
  float _3720;
  float _3721;
  float _3722;
  float _3723;
  float _3724;
  float _3726;
  float _3728;
  float _3729;
  float _3731;
  bool _3732;
  bool _3733;
  bool _3734;
  float _3736;
  float _3738;
  int _3742;
  int _3746;
  float _3765;
  float _3769;
  float4 _3774;
  float _3781;
  float _3782;
  float _3783;
  float _3784;
  float _3795;
  float _3796;
  float _3802;
  float _3806;
  float _3807;
  float _3808;
  float _3812;
  float _3813;
  float _3814;
  float _3821;
  float _3825;
  float _3830;
  float _3832;
  float _3834;
  int _3836;
  float _3841;
  float _3843;
  float _3844;
  float _3846;
  float _3847;
  float _3848;
  float _3849;
  float _3850;
  float _3854;
  float _3855;
  float _3856;
  float _3857;
  float _3859;
  float _3865;
  float _3871;
  float _3872;
  float _3878;
  float _3881;
  float _3897;
  float _3906;
  float _3911;
  float _3917;
  float _3918;
  float _3922;
  float _3923;
  float _3928;
  float _3940;
  float _3944;
  float _3954;
  float _3955;
  float _3959;
  float _3961;
  float _3962;
  float _3978;
  float _3985;
  float _3995;
  float _4006;
  float _4011;
  float _4030;
  float _4032;
  float _4034;
  float _4036;
  float _4043;
  float _4044;
  float _4045;
  float _4055;
  float _4056;
  float _4057;
  bool _4069;
  bool _4070;
  bool _4071;
  float _4078;
  float _4086;
  float _4092;
  float _4093;
  float _4094;
  float _4095;
  float _4096;
  float _4097;
  float _4098;
  float _4105;
  float _4118;
  float _4121;
  float _4122;
  float _4124;
  float _4127;
  float _4128;
  float _4129;
  float _4133;
  float _4134;
  float _4135;
  float _4136;
  float _4137;
  float _4138;
  float _4150;
  float _4154;
  float _4158;
  float _4159;
  float _4160;
  float _4161;
  float _4173;
  float _4177;
  float _4193;
  float _4198;
  float _4199;
  float _4209;
  float _4234;
  float _4250;
  float _4251;
  float _4252;
  float _4253;
  float _4256;
  float _4257;
  float _4258;
  float _4263;
  float _4264;
  float _4291;
  float _4294;
  float _4295;
  float _4297;
  float _4300;
  float _4301;
  float _4305;
  float _4306;
  float _4307;
  float _4309;
  float _4310;
  float _4322;
  float _4326;
  float _4347;
  float _4359;
  float _4363;
  float _4370;
  float _4387;
  float _4388;
  float _4397;
  float _4421;
  float _4425;
  float _4426;
  float _4427;
  float _4428;
  float _4429;
  float _4430;
  float _4432;
  float _4433;
  float _4434;
  float _4435;
  float _4436;
  float _4437;
  float _4438;
  float _4440;
  float _4442;
  float _4444;
  float _4455;
  float _4458;
  float _4513;
  float _4514;
  float _4515;
  float _4537;
  float _4551;
  float _4563;
  float _4567;
  float _4568;
  float _4570;
  float _4575;
  float _4583;
  float _4589;
  float _4591;
  float _4596;
  float _4611;
  float _4621;
  float _4624;
  float _4631;
  float _4632;
  float _4633;
  float _4639;
  float2 _4648;
  float2 _4651;
  float2 _4654;
  float _4663;
  float _4664;
  float _4665;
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
  float _4690;
  float _4691;
  float _4692;
  float _4693;
  float _4694;
  float _4695;
  float _4703;
  float _4704;
  float _4705;
  float _4706;
  float _4708;
  float _4709;
  float _4710;
  float _4711;
  float _4712;
  float _4713;
  float _4717;
  float _4718;
  float _4728;
  float _4751;
  float _4755;
  float _4759;
  float _4777;
  float _4784;
  float _4785;
  float _4786;
  float _4790;
  float _4797;
  float _4804;
  float _4812;
  float _4833;
  float _4865;
  float _4875;
  float _4902;
  float _4903;
  float _4904;
  float _4906;
  float _4908;
  float _4910;
  float _4945;
  float _4947;
  float _4954;
  float _4957;
  float _4958;
  float _4960;
  float4 _4968;
  float _4972;
  float _4973;
  float _4974;
  float _4976;
  float _4980;
  float _4981;
  float _4982;
  float _4984;
  float _4985;
  float _4986;
  float _4987;
  float _4999;
  float _5000;
  float _5003;
  float _5004;
  float _5018;
  float _5020;
  float _5022;
  float _5023;
  float _5025;
  float _5041;
  float _5048;
  float _5053;
  float _5082;
  float _5083;
  float _5084;
  int _5086;
  uint _5087;
  bool _5102;
  float _5109;
  float _5121;
  float _5141;
  float _5143;
  float _5147;
  float _5150;
  float _5151;
  float _5153;
  float _5154;
  float _5164;
  float _5167;
  float _5168;
  float _5172;
  float _5179;
  float _5180;
  float _5181;
  float _5182;
  float _5183;
  float _5200;
  float _5201;
  float _5202;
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
  float _5237;
  float _5238;
  float _5239;
  float _5240;
  float _5253;
  float _5254;
  float _5255;
  float _5256;
  float _5257;
  float _5258;
  float _5259;
  float _5261;
  float _5266;
  float _5268;
  float _5271;
  float _5274;
  float _5285;
  float _5286;
  float _5292;
  float _5303;
  float _5330;
  float _5334;
  float _5336;
  float _5337;
  float _5340;
  float _5347;
  float _5352;
  float _5354;
  float _5358;
  bool _5375;
  float _5376;
  float _5378;
  float _5379;
  float _5380;
  float _5389;
  float _5390;
  float _5400;
  float _5403;
  float _5409;
  float _5419;
  float _5425;
  float _5426;
  float _5427;
  float _5434;
  float _5436;
  float _5440;
  float _5441;
  float _5442;
  float _5446;
  float _5447;
  float _5448;
  float _5449;
  float _5451;
  float _5452;
  float _5457;
  float _5458;
  float _5459;
  float _5460;
  float _5461;
  float _5462;
  float _5463;
  float _5464;
  float _5465;
  float _5466;
  float _5467;
  float _5499;
  float _5500;
  float _5501;
  float _5502;
  float _5521;
  float _5522;
  float _5523;
  float _5524;
  float _5545;
  float _5546;
  float _5551;
  float _5560;
  float _5562;
  float _5567;
  float _5574;
  float _5575;
  float _5576;
  float _5589;
  float _5590;
  float _5591;
  float _5595;
  float _5599;
  float _5615;
  float _5616;
  float _5617;
  float _5618;
  float _5620;
  float _5625;
  float _5627;
  float _5630;
  float _5641;
  float _5648;
  float _5649;
  float _5650;
  float _5652;
  float _5653;
  half _5660;
  half _5661;
  half _5662;
  int _5663;
  float _5681;
  float _5682;
  float _5683;
  float _5684;
  float _5690;
  float _5697;
  float _5698;
  float _5699;
  float _5700;
  float _5701;
  float _5702;
  float2 _5714;
  float _5723;
  float _5724;
  float _5725;
  float _5727;
  float _5734;
  float _5735;
  float _5736;
  float _5753;
  float _5754;
  float _5755;
  float _5756;
  float _5767;
  half _5777;
  half _5778;
  half _5779;
  bool _5780;
  float _5788;
  float _5789;
  float _5797;
  float _5821;
  float _5829;
  float _5847;
  float _5848;
  float _5849;
  float _5853;
  float _5854;
  float _5855;
  float _5884;
  float _5885;
  float _5886;
  float _5887;
  float _5900;
  float _5901;
  float _5902;
  float _5920;
  float _5921;
  float _5922;
  float _5924;
  float _5925;
  float _5926;
  float _5927;
  float _5928;
  float _5929;
  float _5933;
  float _5934;
  float _5935;
  float _5939;
  float _5940;
  float _5941;
  float _5956;
  bool _5978;
  int _6004;
  float _6026;
  float _6030;
  float _6044;
  float _6045;
  float _6046;
  float _6051;
  float _6052;
  float _6053;
  float _6062;
  float _6066;
  float _6069;
  float _6070;
  float _6074;
  int _57[4];
  _71 = (int)(SV_GroupID.x) & 15;
  _72 = (uint)((uint)(_71)) >> 2;
  _80 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _81 = _80.x;
  _82 = _80.y;
  _83 = _80.z;
  _84 = _80.w;
  _57[0] = _81;
  _57[1] = _82;
  _57[2] = _83;
  _57[3] = _84;
  _90 = _57[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _94 = select((((int)(SV_GroupID.x) & 16) == 0), _90, ((uint)((uint)(_90)) >> 16));
  _100 = (uint)((uint)((uint)((int)((int)(_71) - (int)((int)(_72) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_94)) << 5)) & 8160));
  _102 = (uint)((uint)((uint)((int)(_72) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_94)) >> 3) & 8160));
  _103 = (float)((uint)((uint)(_100)));
  _104 = (float)((uint)((uint)(_102)));
  _105 = _103 + 0.5f;
  _106 = _104 + 0.5f;
  _108 = _bufferSizeAndInvSize.z;
  _109 = _bufferSizeAndInvSize.w;
  _110 = _105 * _108;
  _111 = _106 * _109;
  _113 = __3__36__0__0__g_depth.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_depth_load]
  _116 = __3__36__0__0__g_stencil.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _118 = _116.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _120 = _nearFarProj.x;
  _121 = max(1e-07f, _113.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _122 = _120 / _121;
  _127 = or(or((_113.x < 1e-07f), (_113.x == 1.0f)), (_118 == 10));
  _128 = (float)((bool)(_127));
  _129 = QuadReadLaneAt(_128, 0);
  _130 = !(_129 == 0.0f);
  _131 = QuadReadLaneAt(_128, 1);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_128, 2);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_128, 3);
  _136 = !(_135 == 0.0f);
  if (!and(and(and(_130, _132), _134), _136)) {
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
    _209 = _116.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_209 == 24)) {
      _223 = ((half)(_178 * 2.0h)) + -1.0h;
      _224 = ((half)(_182 * 2.0h)) + -1.0h;
      _229 = float(_223 + _224) * 0.5f;
      _230 = float(_223 - _224) * 0.5f;
      _234 = (1.0f - abs(_229)) - abs(_230);
      _236 = rsqrt(dot(float3(_229, _230, _234), float3(_229, _230, _234)));  // [sem: invLength]
      _243 = float(_205);
      _244 = float(_206);
      _245 = float(_207);
      _247 = select((_207 >= 0.0h), 1.0f, -1.0f);
      _250 = -0.0f - (1.0f / (_247 + _245));
      _251 = _244 * _250;
      _252 = _251 * _243;
      _253 = _247 * _243;
      _260 = float(half(_236 * _229));
      _261 = float(half(_236 * _230));
      _262 = float(half(_236 * _234));
      _278 = (half)(half(((float)((uint)((uint)(_145.z & 255)))) * 0.003921569f));
      _279 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_145.z)) >> 8) & 255)))) * 0.003921569f));
      _280 = (half)(half(mad(_262, _243, mad(_261, _252, (_260 * (((_253 * _243) * _250) + 1.0f))))));
      _281 = (half)(half(mad(_262, _244, mad(_261, ((_251 * _244) + _247), ((_260 * _247) * _252)))));
      _282 = (half)(half(mad(_262, _245, mad(_261, (-0.0f - _244), (-0.0f - (_253 * _260))))));
    } else {
      _278 = _182;
      _279 = _178;
      _280 = _205;
      _281 = _206;
      _282 = _207;
    }
    _284 = rsqrt((half)(dot(half3(_280, _281, _282), half3(_280, _281, _282))));  // [sem: invLength]
    _288 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    _289 = saturate((half)(_164 * _164));  // [sem: expr_sat]
    _290 = saturate((half)(_169 * _169));  // [sem: expr_sat]
    _306 = saturate((half)(((half)(((half)(_289 * 0.3395996h)) + ((half)(_288 * 0.61328125h)))) + ((half)(_290 * 0.04736328h))));
    _307 = saturate((half)(((half)(((half)(_289 * 0.9165039h)) + ((half)(_288 * 0.07019043h)))) + ((half)(_290 * 0.013450623h))));
    _308 = saturate((half)(((half)(((half)(_289 * 0.109558105h)) + ((half)(_288 * 0.020614624h)))) + ((half)(_290 * 0.8696289h))));
    if (!((uint)((int)(_118) + (int)(-65)) < (uint)2)) {
      _320 = ((half)(_284 * _280));
      _321 = ((half)(_284 * _281));
      _322 = ((half)(_284 * _282));
      _323 = (half)(select(or((_118 == 24), (_118 == 29)), 0.0f, _173));
    } else {
      _320 = _205;
      _321 = _206;
      _322 = _207;
      _323 = _173;
    }
    _325 = __3__36__0__0__g_diffuseResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _329 = float(_325.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _330 = float(_325.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _331 = float(_325.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _333 = _renderParams2.y;
    _334 = (_333 > 0.0f);
    [branch]
    if (_334) {
      _337 = __3__36__0__0__g_sceneDiffuse.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _348 = (float(_337.x) + _329);
      _349 = (float(_337.y) + _330);
      _350 = (float(_337.z) + _331);
    } else {
      _348 = _329;
      _349 = _330;
      _350 = _331;
    }
    _352 = __3__36__0__0__g_specularResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    bool __defer_347_363 = false;
    if ((uint)_118 > (uint)11) {
      if (!or(((uint)_118 < (uint)21), (_118 == 107))) {
        __defer_347_363 = true;
      } else {
        _366 = true;
      }
    } else {
      if (!(_209 == 6)) {
        __defer_347_363 = true;
      } else {
        _366 = true;
      }
    }
    if (__defer_347_363) {
      _366 = (_118 == 40);
    }
    _374 = or(((uint)((int)(_118) + (int)(-27)) < (uint)2), or((_118 == 26), or(((uint)((int)(_118) + (int)(-105)) < (uint)2), _187)));
    _375 = float(_320);
    _376 = float(_321);
    _377 = float(_322);
    _379 = (_110 * 2.0f) + -1.0f;
    _381 = 1.0f - (_111 * 2.0f);
    _383 = _invViewProjRelative[0].x;
    _384 = _invViewProjRelative[1].x;
    _385 = _invViewProjRelative[2].x;
    _386 = _invViewProjRelative[3].x;
    _388 = _invViewProjRelative[0].y;
    _389 = _invViewProjRelative[1].y;
    _390 = _invViewProjRelative[2].y;
    _391 = _invViewProjRelative[3].y;
    _393 = _invViewProjRelative[0].z;
    _394 = _invViewProjRelative[1].z;
    _395 = _invViewProjRelative[2].z;
    _396 = _invViewProjRelative[3].z;
    _398 = _invViewProjRelative[0].w;
    _399 = _invViewProjRelative[1].w;
    _400 = _invViewProjRelative[2].w;
    _401 = _invViewProjRelative[3].w;
    _417 = mad(_396, _121, mad(_391, _381, (_386 * _379))) + _401;
    _418 = (mad(_393, _121, mad(_388, _381, (_383 * _379))) + _398) / _417;
    _419 = (mad(_394, _121, mad(_389, _381, (_384 * _379))) + _399) / _417;
    _420 = (mad(_395, _121, mad(_390, _381, (_385 * _379))) + _400) / _417;
    _422 = rsqrt(dot(float3(_418, _419, _420), float3(_418, _419, _420)));  // [sem: invLength]
    _423 = _422 * _418;
    _424 = _422 * _419;
    _425 = _422 * _420;
    _428 = or((_209 == 66), (_118 == 52));
    _429 = (_118 == 33);
    _431 = (_118 == 53);
    _435 = (_118 == 54);
    if (or(or(_435, or((_209 == 64), or(_431, or(_429, _428)))), or((_118 == 55), _374))) {
      _442 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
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
    bool __defer_447_467 = false;
    if (!_429) {
      if (_431) {
        if ((((int)((uint)((_450 * 255.0f) + 0.5f))) & 224) == 0) {
          _494 = 51;
          _495 = _323;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
          _499 = 0.0f;
        } else {
          __defer_447_467 = true;
        }
      } else {
        if (_435) {
          if ((((int)((uint)((_450 * 255.0f) + 0.5f))) & 127) == 0) {
            _494 = 51;
            _495 = _323;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
            _499 = 0.0f;
          } else {
            _494 = 54;
            _495 = _323;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
            _499 = 0.0f;
          }
        } else {
          _494 = _118;
          _495 = _323;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
          _499 = 0.0f;
        }
      }
    } else {
      __defer_447_467 = true;
    }
    if (__defer_447_467) {
      _470 = (uint)((_450 * 255.0f) + 0.5f);
      _472 = ((uint)((uint)(_470)) >> 5) & 7;
      if (!(_472 == 0)) {
        _479 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_472) + (int)(1)))];
        _480 = _479.x;
        _481 = _479.y;
        _485 = min((1.0f - _481), _480);
        _486 = (((float)((uint)((uint)(_470 & 31)))) * 0.032258064f);
        _487 = _481;
        _488 = _480;
      } else {
        _485 = 0.0f;
        _486 = 0.0f;
        _487 = 0.0f;
        _488 = 0.0f;
      }
      _490 = _effectiveMetallicForVelvet;
      _494 = _118;
      _495 = (half)(half(_490 * _488));
      _496 = _485;
      _497 = _486;
      _498 = _487;
      _499 = _488;
    }
    _501 = ((_494 & 126) == 66);
    _502 = (_494 == 52);
    _503 = or(_502, _501);
    bool __defer_493_569 = false;
    bool __defer_493_563 = false;
    bool __defer_493_536 = false;
    bool __defer_493_526 = false;
    if (_503) {
      _506 = _frameNumber.x;
      _509 = (float)((uint)((uint)(((int)((uint)((uint)(_506)) * (uint)(73))) & 127)));
      _512 = float(_495);
      bool __defer_504_525 = false;
      if (or(_502, (_494 == 67))) {
        if (!(_512 > (frac(frac(dot(float2(((_509 * 32.665f) + _103), ((_509 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_502) {
            _537 = 1.0f;
            __defer_493_536 = true;
          } else {
            __defer_504_525 = true;
          }
        } else {
          _938 = _512;
          _939 = 0.0h;
          _940 = _375;
          _941 = _376;
          _942 = _377;
          _943 = 51;
          _944 = 0.0f;
          _945 = 0.0f;
          _946 = 0.0f;
        }
      } else {
        __defer_504_525 = true;
      }
      if (__defer_504_525) {
        if (_501) {
          _564 = _512;
          _565 = 0.0h;
          _566 = ((_448 * 2.0f) + -1.0f);
          _567 = ((_449 * 2.0f) + -1.0f);
          _568 = ((_450 * 2.0f) + -1.0f);
          __defer_493_563 = true;
        } else {
          _527 = 0.0h;
          _528 = _512;
          __defer_493_526 = true;
        }
      }
    } else {
      _527 = _495;
      _528 = 0.0f;
      __defer_493_526 = true;
    }
    if (__defer_493_526) {
      if (_502) {
        _537 = _528;
        __defer_493_536 = true;
      } else {
        _564 = _528;
        _565 = _527;
        _566 = _375;
        _567 = _376;
        _568 = _377;
        __defer_493_563 = true;
      }
    }
    if (__defer_493_536) {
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
      __defer_493_569 = true;
    }
    if (__defer_493_563) {
      if (_503) {
        _570 = _564;
        _571 = _565;
        _572 = _566;
        _573 = _567;
        _574 = _568;
        __defer_493_569 = true;
      } else {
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
    if (__defer_493_569) {
      _576 = _renderParams.z;
      if (!or((_576 > 0.0f), _334)) {
        _583 = (half)(saturate((half)(_279 + 0.15002441h)));
      } else {
        _583 = _279;
      }
      _584 = float(_583);
      _585 = float(_306);
      _586 = float(_307);
      _587 = float(_308);
      _588 = -0.0f - _423;
      _589 = -0.0f - _424;
      _590 = -0.0f - _425;
      _592 = _bevelParams.y;
      if (_502) {
        _596 = _globalLightParams.z;
        _600 = _globalLightParams.w;
        _605 = (((asfloat(_596) * _584) + _592) + (asfloat(_600) * float(_278)));
      } else {
        _605 = _592;
      }
      _606 = dot(float3(_572, _573, _574), float3(_588, _589, _590));
      _610 = _588 - (_606 * _572);
      _611 = _589 - (_606 * _573);
      _612 = _590 - (_606 * _574);
      _613 = dot(float3(_610, _611, _612), float3(_610, _611, _612));
      _617 = rsqrt((_613 * _613) + 0.0001f) * _613;
      _623 = _debugNormal.y;
      _625 = _584 * _584;
      _627 = _variableRateShadingParams.z;
      _629 = saturate(_627 * _625);  // [sem: expr_sat]
      _630 = _variableRateShadingParams.w;
      _632 = saturate(_630 * _625);  // [sem: expr_sat]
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
      _682 = _639 - (_623 * _605);
      _704 = ((exp2((((_682 * _682) * -0.5f) / (_632 * _632)) * 1.442695f) / (_632 * 2.5066283f)) * 0.06511277f) * exp2((_617 * 24.525816f) + -24.208424f);
      _714 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _633)) + (_704 * exp2(log2(exp2(_633)) * 0.8f)))));
      _715 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _634)) + (_704 * exp2(log2(exp2(_634)) * 0.8f)))));
      _716 = min(0.0f, (-0.0f - ((_678 * exp2(_666 * _635)) + (_704 * exp2(log2(exp2(_635)) * 0.8f)))));
      _725 = saturate(abs(dot(float3(_588, _589, _590), float3(_572, _573, _574))));  // [sem: expr_sat]
      _734 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
      _737 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
      _740 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_725, _584, saturate(sqrt(exp2(_635 * 1.5f)))), 0.0f);
      _745 = min(0.99f, _734.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _746 = min(0.99f, _737.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _747 = min(0.99f, _740.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _748 = min(0.99f, _734.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _749 = min(0.99f, _737.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _750 = min(0.99f, _740.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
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
    _953 = -0.0f - min(0.0f, (-0.0f - _348));
    _954 = -0.0f - min(0.0f, (-0.0f - _349));
    _955 = -0.0f - min(0.0f, (-0.0f - _350));
    _957 = __3__36__0__0__g_sceneAO.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_937_969 = false;
    if (!(_943 == 96)) {
      _962 = (_943 == 108);
      if ((uint)_943 > (uint)11) {
        _967 = ((uint)_943 < (uint)19);
        if (!((uint)_943 < (uint)20)) {
          _970 = _967;
          _971 = _962;
          __defer_937_969 = true;
        } else {
          _974 = _967;
          _975 = _962;
          _976 = true;
        }
      } else {
        if (!((uint)_943 > (uint)10)) {
          _970 = false;
          _971 = _962;
          __defer_937_969 = true;
        } else {
          _974 = false;
          _975 = _962;
          _976 = true;
        }
      }
    } else {
      _970 = false;
      _971 = true;
      __defer_937_969 = true;
    }
    if (__defer_937_969) {
      _974 = _970;
      _975 = _971;
      _976 = (_943 == 107);
    }
    _979 = max(0.02f, float(_279));
    _981 = (_943 == 65);
    _982 = or(_981, or(_974, or(_975, _976)));
    _985 = select(_982, float(_939), 0.0f);
    _987 = ((uint)(_943 & 24) > (uint)23);
    if (_987) {
      _989 = (_943 == 29);
      if (_989) {
        _994 = float(saturate(_279));
      } else {
        _994 = 0.0f;
      }
      _996 = (uint)((half)(_278 * 255.0h));
      if (_186) {
        _1005 = select(((_996 & 128) != 0), 1.0f, 0.0f);
        _1006 = (((float)((uint)((uint)(_996 & 127)))) * 0.007874016f);
      } else {
        _1005 = 0.0f;
        _1006 = 0.0f;
      }
      _1007 = half(_1006);
      _1011 = (_1007 > 0.99902344h);
      _1016 = _1007;
      _1017 = (half)(select(or((_943 == 24), _989), 0.010002136f, _279));
      _1018 = (half)(select(_1011, 1.0f, _306));
      _1019 = (half)(select(_1011, 1.0f, _307));
      _1020 = (half)(select(_1011, 1.0f, _308));
      _1021 = _1005;
      _1022 = _994;
    } else {
      _1016 = (half)(select(_982, 0.0f, _939));
      _1017 = _279;
      _1018 = _306;
      _1019 = _307;
      _1020 = _308;
      _1021 = 0.0f;
      _1022 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1018), float(_1019), float(_1020));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1018 = half(_rndx_fscColor.x);
      _1019 = half(_rndx_fscColor.y);
      _1020 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1023 = _943 & -2;
    _1024 = (_1023 == 66);
    _1025 = (_943 == 52);
    _1026 = or(_1025, _1024);
    _1027 = -0.0f - _423;
    _1028 = -0.0f - _424;
    _1029 = -0.0f - _425;
    _1030 = dot(float3(_1027, _1028, _1029), float3(_375, _376, _377));
    if (_1026) {
      _1034 = abs(_1030);
    } else {
      _1034 = _1030;
    }
    _1035 = saturate(_1034);  // [sem: _1034_sat]
    _1036 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1037 = (_1036 == 0);
    if (_1037) {
      bool __defer_1038_1054 = false;
      if ((uint)_118 > (uint)50) {
        if (!or(((_116.x & 125) == 105), ((uint)_118 < (uint)68))) {
          __defer_1038_1054 = true;
        } else {
          _1057 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_209 == 14) {
              __defer_1038_1054 = true;
            } else {
              _1057 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1038_1054 = true;
            } else {
              _1057 = true;
            }
          }
        } else {
          __defer_1038_1054 = true;
        }
      }
      if (__defer_1038_1054) {
        _1057 = (_118 == 98);
      }
    } else {
      _1057 = true;
    }
    [branch]
    if (_987) {
      _1066 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1066 = _113.x;
    }
    _1068 = _projToPrevProj[0].x;
    _1069 = _projToPrevProj[1].x;
    _1070 = _projToPrevProj[3].x;
    _1072 = _projToPrevProj[0].y;
    _1073 = _projToPrevProj[1].y;
    _1074 = _projToPrevProj[3].y;
    _1076 = _projToPrevProj[0].z;
    _1077 = _projToPrevProj[1].z;
    _1078 = _projToPrevProj[3].z;
    _1080 = _projToPrevProj[0].w;
    _1081 = _projToPrevProj[1].w;
    _1082 = _projToPrevProj[3].w;
    _1094 = mad(_1078, _1066, mad(_1074, _381, (_1070 * _379))) + _1082;
    if (_1057) {
      _1101 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1107 = (_1101.x * 2.0f);
      _1108 = (_1101.y * 2.0f);
    } else {
      _1107 = (((mad(_1076, _1066, mad(_1072, _381, (_1068 * _379))) + _1080) / _1094) - _379);
      _1108 = (((mad(_1077, _1066, mad(_1073, _381, (_1069 * _379))) + _1081) / _1094) - _381);
    }
    _1110 = _nearFarProj.x;
    _1112 = _1110 / max(1e-07f, _1066);
    _1115 = (_1107 * 0.5f) + _110;
    _1116 = _111 - (_1108 * 0.5f);
    _1124 = select(or(or((_1115 < 0.0f), (_1115 > 1.0f)), or((_1116 < 0.0f), (_1116 > 1.0f))), 1.0f, 0.0f);
    _1126 = _bufferSizeAndInvSize.x;
    _1127 = _bufferSizeAndInvSize.y;
    _1130 = (_1126 * _1115) + -0.5f;
    _1131 = (_1127 * _1116) + -0.5f;
    _1134 = (int)(floor(_1130));
    _1135 = (int)(floor(_1131));
    _1136 = (float)((int)(_1134));
    _1137 = (float)((int)(_1135));
    _1140 = _bufferSizeAndInvSize.z;
    _1141 = _bufferSizeAndInvSize.w;
    _1142 = (_1136 + 0.5f) * _1140;
    _1143 = (_1137 + 0.5f) * _1141;
    _1146 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1142, _1143));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1169 = mad(((uint)((uint)(_1146.w)) >> 24), 16777216, mad(((uint)((uint)(_1146.z)) >> 24), 65536, mad(((uint)((uint)(_1146.y)) >> 24), 256, ((uint)((uint)(_1146.x)) >> 24))));
    if (_1037) {
      bool __defer_1170_1188 = false;
      if ((uint)_118 > (uint)50) {
        if (!or((_118 == 98), or(((_116.x & 125) == 105), ((uint)_118 < (uint)68)))) {
          __defer_1170_1188 = true;
        } else {
          _1199 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_209 == 14) {
              __defer_1170_1188 = true;
            } else {
              _1199 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1170_1188 = true;
            } else {
              _1199 = 0.0f;
            }
          }
        } else {
          __defer_1170_1188 = true;
        }
      }
      if (__defer_1170_1188) {
        _1190 = _diffViewPosAccurate.x;
        _1191 = _diffViewPosAccurate.y;
        _1192 = _diffViewPosAccurate.z;
        _1194 = _viewDir.x;
        _1195 = _viewDir.y;
        _1196 = _viewDir.z;
        _1199 = dot(float3(_1194, _1195, _1196), float3(_1190, _1191, _1192));
      }
    } else {
      _1199 = 0.0f;
    }
    _1205 = _screenPercentage.x;
    _1206 = _screenPercentage.y;
    _1207 = _1205 * 2.0f;
    _1208 = _1207 * abs(_110 + -0.5f);
    _1209 = _1206 * 2.0f;
    _1210 = _1209 * abs(_111 + -0.5f);
    _1214 = sqrt(dot(float2(_1208, _1210), float2(_1208, _1210)) + 1.0f) * _1112;
    _1231 = _1207 * abs(_1115 + -0.5f);
    _1232 = _1209 * abs(_1116 + -0.5f);
    _1235 = sqrt(dot(float2(_1231, _1232), float2(_1231, _1232)) + 1.0f);
    _1250 = or(_366, ((uint)((int)(_943) + (int)(-97)) < (uint)2));
    _1252 = _1112 * _1112;
    _1254 = (_1252 * select(_1250, 0.5f, 0.2f)) + 1.0f;
    _1258 = ((uint)((int)(_943) + (int)(-51)) < (uint)17);
    if (_1258) {
      _1261 = _diffViewPosAccurate.x;
      _1262 = _diffViewPosAccurate.y;
      _1263 = _diffViewPosAccurate.z;
      _1277 = (1000.0f - (saturate((float)((bool)((sqrt(((_1261 * _1261) + (_1262 * _1262)) + (_1263 * _1263)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1277 = 50.0f;
    }
    _1283 = _temporalReprojectionParams.y;
    _1285 = select(_1258, 0.0f, ((max(0.0f, (_1112 + -1.0f)) * 0.1f) * _1283));
    _1290 = max(0.0f, (abs(_1214 - (_1235 * ((_1110 / max(1e-07f, (((float)((uint)((uint)(_1146.x & 16777215)))) * 5.960465e-08f))) - _1199))) - _1285));
    _1291 = max(0.0f, (abs(_1214 - (_1235 * ((_1110 / max(1e-07f, (((float)((uint)((uint)(_1146.y & 16777215)))) * 5.960465e-08f))) - _1199))) - _1285));
    _1292 = max(0.0f, (abs(_1214 - (_1235 * ((_1110 / max(1e-07f, (((float)((uint)((uint)(_1146.z & 16777215)))) * 5.960465e-08f))) - _1199))) - _1285));
    _1293 = max(0.0f, (abs(_1214 - (_1235 * ((_1110 / max(1e-07f, (((float)((uint)((uint)(_1146.w & 16777215)))) * 5.960465e-08f))) - _1199))) - _1285));
    _1294 = _1290 * _1290;
    _1295 = _1291 * _1291;
    _1296 = _1292 * _1292;
    _1297 = _1293 * _1293;
    _1299 = (-1.442695f / ((_1252 * 0.1f) + 1.0f)) * select(_1250, 0.2f, _1277);
    _1312 = select((_1294 > _1254), 0.0f, exp2(_1294 * _1299));
    _1313 = select((_1295 > _1254), 0.0f, exp2(_1295 * _1299));
    _1314 = select((_1296 > _1254), 0.0f, exp2(_1296 * _1299));
    _1315 = select((_1297 > _1254), 0.0f, exp2(_1297 * _1299));
    if (!_987) {
      _1317 = _1169 & 127;
      _1318 = _1169 & 32512;
      _1319 = _1169 & 8323072;
      _1320 = _1169 & 2130706432;
      _1342 = ((uint)((int)(_1317) + (int)(-51)) < (uint)17);
      _1344 = ((uint)((uint)(_1169)) >> 8) & 127;
      _1346 = ((uint)((int)(_1344) + (int)(-51)) < (uint)17);
      _1348 = ((uint)((uint)(_1169)) >> 16) & 127;
      _1350 = ((uint)((int)(_1348) + (int)(-51)) < (uint)17);
      _1352 = ((uint)((uint)(_1169)) >> 24) & 127;
      _1354 = ((uint)((int)(_1352) + (int)(-51)) < (uint)17);
      _1367 = ((uint)((int)(_118) + (int)(-51)) < (uint)17);
      _1369 = or((_1036 != 0), _1367);
      _1378 = (_943 == 6);
      _1400 = ((uint)((int)(_943) + (int)(-105)) < (uint)3);
      _1458 = (_1312 * ((float)((bool)(and(or(_428, and((_1317 != 52), ((_1169 & 126) != 66))), (!or((_1369 ^ or(((_1169 & 128) != 0), _1342)), or((_1378 ^ (_1317 == 6)), or((_1367 ^ _1342), (_1400 ^ or((_1317 == 107), ((uint)((int)(_1317) + (int)(-105)) < (uint)2))))))))))));
      _1459 = (_1313 * ((float)((bool)(and(or(_428, and((_1318 != 13312), ((_1169 & 32256) != 16896))), (!or((_1369 ^ or(((_1169 & 32768) != 0), _1346)), or((_1378 ^ (_1318 == 1536)), or((_1367 ^ _1346), (_1400 ^ or(((_1169 & 32000) == 26880), (_1318 == 27136))))))))))));
      _1460 = (_1314 * ((float)((bool)(and(or(_428, and((_1319 != 3407872), ((_1169 & 8257536) != 4325376))), (!or((_1369 ^ or(((_1169 & 8388608) != 0), _1350)), or((_1378 ^ (_1319 == 393216)), or((_1367 ^ _1350), (_1400 ^ or(((_1169 & 8192000) == 6881280), (_1319 == 6946816))))))))))));
      _1461 = (_1315 * ((float)((bool)(and(or(_428, and((_1320 != 872415232), ((_1169 & 2113929216) != 1107296256))), (!or((_1369 ^ or(((int)_1169 < (int)0), _1354)), or((_1378 ^ (_1320 == 100663296)), or((_1367 ^ _1354), (_1400 ^ or(((_1169 & 2097152000) == 1761607680), (_1320 == 1778384896))))))))))));
      _1462 = ((int)(uint)((int)(or(or((_1320 == 671088640), ((uint)((int)(_1352) + (int)(-12)) < (uint)9)), or(or((_1319 == 2621440), ((uint)((int)(_1348) + (int)(-12)) < (uint)9)), or(or((_1317 == 40), ((uint)((int)(_1317) + (int)(-12)) < (uint)9)), or((_1318 == 10240), ((uint)((int)(_1344) + (int)(-12)) < (uint)9))))))));
    } else {
      _1458 = _1312;
      _1459 = _1313;
      _1460 = _1314;
      _1461 = _1315;
      _1462 = 0;
    }
    _1464 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1142, _1143));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1483 = min(1.0f, ((((float)((uint)((uint)(_1464.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1484 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1485 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1487 = rsqrt(dot(float3(_1483, _1484, _1485), float3(_1483, _1484, _1485)));  // [sem: invLength]
    _1492 = saturate(dot(float3(_375, _376, _377), float3((_1487 * _1483), (_1487 * _1484), (_1487 * _1485))));  // [sem: expr_sat]
    _1507 = min(1.0f, ((((float)((uint)((uint)(_1464.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1508 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1509 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1511 = rsqrt(dot(float3(_1507, _1508, _1509), float3(_1507, _1508, _1509)));  // [sem: invLength]
    _1516 = saturate(dot(float3(_375, _376, _377), float3((_1511 * _1507), (_1511 * _1508), (_1511 * _1509))));  // [sem: expr_sat]
    _1531 = min(1.0f, ((((float)((uint)((uint)(_1464.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1532 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1533 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1535 = rsqrt(dot(float3(_1531, _1532, _1533), float3(_1531, _1532, _1533)));  // [sem: invLength]
    _1540 = saturate(dot(float3(_375, _376, _377), float3((_1535 * _1531), (_1535 * _1532), (_1535 * _1533))));  // [sem: expr_sat]
    _1555 = min(1.0f, ((((float)((uint)((uint)(_1464.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1556 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1557 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1464.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1559 = rsqrt(dot(float3(_1555, _1556, _1557), float3(_1555, _1556, _1557)));  // [sem: invLength]
    _1564 = saturate(dot(float3(_375, _376, _377), float3((_1559 * _1555), (_1559 * _1556), (_1559 * _1557))));  // [sem: expr_sat]
    _1567 = select(or(_1025, or(_1024, _1250)), 0.01f, 1.0f);
    _1584 = _1130 - _1136;
    _1585 = _1131 - _1137;
    _1586 = 1.0f - _1584;
    _1587 = 1.0f - _1585;
    _1592 = (_1586 * _1585) * _1458;
    _1594 = (_1585 * _1584) * _1459;
    _1596 = (_1587 * _1584) * _1460;
    _1598 = (_1587 * _1586) * _1461;
    _1600 = saturate(select(_987, 1.0f, (pow(_1540, _1567))) * _1592);  // [sem: expr_sat]
    _1601 = saturate(select(_987, 1.0f, (pow(_1564, _1567))) * _1594);  // [sem: expr_sat]
    _1602 = saturate(select(_987, 1.0f, (pow(_1516, _1567))) * _1596);  // [sem: expr_sat]
    _1603 = saturate(select(_987, 1.0f, (pow(_1492, _1567))) * _1598);  // [sem: expr_sat]
    _1606 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1607 = WaveReadLaneFirst(_1606);
    [branch]
    if (!(_1607 == 0)) {
      _1615 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _1617 = (uint)((uint)(_1615)) >> 2;
      if (!(_1615 == 0)) {
        _1625 = max((saturate(dot(float3(_953, _954, _955), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1124);
        _1626 = _1617;
      } else {
        _1625 = _1124;
        _1626 = _1617;
      }
    } else {
      _1625 = _1124;
      _1626 = 0;
    }
    _1628 = _temporalReprojectionParams.w;
    _1630 = _environmentLightingHistory[1].w;
    _1633 = _renderParams.y;
    _1636 = saturate(max(_1625, ((_1630 + _1628) + _1633)));  // [sem: expr_sat]
    _1637 = (uint)((uint)(_1135)) + (uint)(1);
    _1639 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1134, _1637, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1644 = (uint)((uint)(_1134)) + (uint)(1);
    _1645 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1644, _1637, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1650 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1644, _1135, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1655 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1134, _1135, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1660 = dot(float4(_1600, _1601, _1602, _1603), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1669 = saturate(dot(float4(_1600, _1601, _1602, _1603), float4(float(_1639.w), float(_1645.w), float(_1650.w), float(_1655.w))) * (1.0f / max(1.0f, _1660)));
    _1674 = sqrt((_1108 * _1108) + (_1107 * _1107)) * 50.0f;
    if (_1258) {
      _1683 = saturate(1.0f - _1674);  // [sem: expr_sat]
    } else {
      _1683 = (1.0f - (saturate(_1674) * 0.5f));  // [sem: expr_sat]
    }
    _1685 = _bufferSizeAndInvSize.w;
    _1687 = max(1.0f, (_1685 * 2160.0f));
    _1688 = (_943 == 24);
    _1689 = select(_1688, 1.0f, _1669);
    _1692 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1697 = saturate(_1692.w);  // [sem: expr_sat]
    _1699 = 1.0f / max(1e-06f, _1660);
    _1701 = _1699 * _1600;
    _1702 = _1699 * _1601;
    _1703 = _1699 * _1602;
    _1704 = _1699 * _1603;
    if (!((_1699 * _1660) == 0.0f)) {
      _1717 = _renderParams.z;
      _1722 = saturate(saturate(max(_1636, (1.0f / ((min(31.0f, ((_1683 * 15.0f) * _1687)) * saturate((_1689 * _1689) * 4.0f)) + 1.0f))) + _1717));
    } else {
      _1722 = 1.0f;  // [sem: expr_sat]
    }
    _1763 = _exposure4.x;
    _1764 = 1.0f / _1763;
    _1765 = _exposure4.y;
    _1781 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1704 * float(_1655.x)) + ((_1703 * float(_1650.x)) + ((_1701 * float(_1639.x)) + (_1702 * float(_1645.x))))))) * _1765)))));
    _1782 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1704 * float(_1655.y)) + ((_1703 * float(_1650.y)) + ((_1701 * float(_1639.y)) + (_1702 * float(_1645.y))))))) * _1765)))));
    _1783 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1704 * float(_1655.z)) + ((_1703 * float(_1650.z)) + ((_1701 * float(_1639.z)) + (_1702 * float(_1645.z))))))) * _1765)))));
    bool __defer_1721_1813 = false;
    bool __defer_1721_1808 = false;
    if (_1633 == 0.0f) {
      if (_1024) {
        _1814 = _1781;
        _1815 = _1782;
        _1816 = _1783;
        _1817 = _1722;
        __defer_1721_1813 = true;
      } else {
        if (!_1025) {
          _1788 = dot(float3(_1781, _1782, _1783), float3(0.212671f, 0.71516f, 0.072169f));
          _1804 = ((min(_1788, _1692.y) / max(1e-06f, _1788)) * _1697) + saturate(1.0f - _1697);
          _1809 = saturate(((_1697 * 0.5f) * saturate(((_1692.x - _1788) * 2.0f) / max(1e-06f, _1692.x))) + _1722);  // [sem: expr_sat]
          _1810 = (_1804 * _1781);
          _1811 = (_1804 * _1782);
          _1812 = (_1804 * _1783);
        } else {
          _1809 = _1722;  // [sem: expr_sat]
          _1810 = _1781;
          _1811 = _1782;
          _1812 = _1783;
        }
        __defer_1721_1808 = true;
      }
    } else {
      _1809 = _1722;  // [sem: expr_sat]
      _1810 = _1781;
      _1811 = _1782;
      _1812 = _1783;
      __defer_1721_1808 = true;
    }
    if (__defer_1721_1808) {
      if (!_1688) {
        _1814 = _1810;
        _1815 = _1811;
        _1816 = _1812;
        _1817 = _1809;
        __defer_1721_1813 = true;
      } else {
        _1821 = _1810;
        _1822 = _1811;
        _1823 = _1812;
        _1824 = _1809;
        _1825 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1721_1813) {
      _1821 = _1814;
      _1822 = _1815;
      _1823 = _1816;
      _1824 = _1817;
      _1825 = saturate(_1669 + 0.0625f);  // [sem: expr_sat]
    }
    _1832 = (_1824 * (_953 - _1821)) + _1821;
    _1833 = (_1824 * (_954 - _1822)) + _1822;
    _1834 = (_1824 * (_955 - _1823)) + _1823;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_1832)), (half)(half(_1833)), (half)(half(_1834)), (half)(half(_1825)));
    _1842 = float(_1018);
    _1843 = float(_1019);
    _1844 = float(_1020);
    if ((_943 & -5) == 51) {
      _1851 = saturate(((_1843 + _1842) + _1844) * 1.2f);  // [sem: expr_sat]
    } else {
      _1851 = 1.0f;  // [sem: expr_sat]
    }
    _1852 = float(_1016);
    _1858 = (0.7f / min(max(max(max(_1842, _1843), _1844), 0.01f), 0.7f)) * _1851;
    _1868 = (((_1858 * _1842) + -0.04f) * _1852) + 0.04f;
    _1869 = (((_1858 * _1843) + -0.04f) * _1852) + 0.04f;
    _1870 = (((_1858 * _1844) + -0.04f) * _1852) + 0.04f;
    _1872 = select(_987, 1.0f, float(_957.y));
    if (!_987) {
      _1877 = (half)(saturate((half)(1.0h - (half)(_957.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1877 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1878 = float(_1877);
    _1884 = or((_943 == 98), or((_943 == 108), (_1023 == 96)));
    if (!_1884) {
      bool __branch_chain_1885;
      if ((uint)((int)(_943) + (int)(-105)) < (uint)2) {
        _1892 = _186;
        __branch_chain_1885 = true;
      } else {
        if (!((uint)((int)(_943) + (int)(-11)) < (uint)9)) {
          _1892 = false;
          __branch_chain_1885 = true;
        } else {
          _1935 = 0.0h;
          _1936 = _943;
          _1937 = 0.0f;
          _1938 = 0.0f;
          _1939 = 0.0f;
          __branch_chain_1885 = false;
        }
      }
      if (__branch_chain_1885) {
        _1894 = or((_943 == 107), _1892);
        _1897 = select(_1894, 0.0f, _1016);
        if (or(_1894, (!_981))) {
          bool __defer_1898_1917 = false;
          if (!(_943 == 33)) {
            if (_943 == 53) {
              if (!((((int)((uint)((_450 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1898_1917 = true;
              } else {
                _1935 = _1897;
                _1936 = 51;
                _1937 = 0.0f;
                _1938 = 0.0f;
                _1939 = 0.0f;
              }
            } else {
              if (_943 == 54) {
                _1935 = _1897;
                _1936 = select(((((int)((uint)((_450 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _1937 = 0.0f;
                _1938 = 0.0f;
                _1939 = 0.0f;
              } else {
                _1935 = _1897;
                _1936 = _943;
                _1937 = 0.0f;
                _1938 = 0.0f;
                _1939 = 0.0f;
              }
            }
          } else {
            __defer_1898_1917 = true;
          }
          if (__defer_1898_1917) {
            _1920 = (uint)((_450 * 255.0f) + 0.5f);
            _1922 = ((uint)((uint)(_1920)) >> 5) & 7;
            if (!(_1922 == 0)) {
              _1929 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1922) + (int)(1)))];
              _1930 = _1929.x;
              _1931 = _1929.y;
              _1935 = _1897;
              _1936 = _943;
              _1937 = min((1.0f - _1931), _1930);
              _1938 = (((float)((uint)((uint)(_1920 & 31)))) * 0.032258064f);
              _1939 = _1930;
            } else {
              _1935 = _1897;
              _1936 = _943;
              _1937 = 0.0f;
              _1938 = 0.0f;
              _1939 = 0.0f;
            }
          }
        } else {
          _1935 = 0.0h;
          _1936 = 65;
          _1937 = 0.0f;
          _1938 = 0.0f;
          _1939 = 0.0f;
        }
      }
    } else {
      _1935 = 0.0h;
      _1936 = _943;
      _1937 = 0.0f;
      _1938 = 0.0f;
      _1939 = 0.0f;
    }
    _1940 = float(_1017);
    _1941 = max(0.1f, _1940);
    _1945 = (_420 * _420) + (_418 * _418);
    _1948 = sqrt(_1945 + (_419 * _419)) * 2.0f;
    [branch]
    if (_1017 < 0.099975586h) {
      _1957 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _1957 = min(1000.0f, _1948);
    }
    _1960 = _nearFarProj.x;
    _1961 = _1960 / (_1957 + _122);
    _1963 = _projToPrevProj[0].x;
    _1964 = _projToPrevProj[1].x;
    _1965 = _projToPrevProj[3].x;
    _1967 = _projToPrevProj[0].y;
    _1968 = _projToPrevProj[1].y;
    _1969 = _projToPrevProj[3].y;
    _1971 = _projToPrevProj[0].z;
    _1972 = _projToPrevProj[1].z;
    _1973 = _projToPrevProj[3].z;
    _1975 = _projToPrevProj[0].w;
    _1976 = _projToPrevProj[1].w;
    _1977 = _projToPrevProj[3].w;
    _1979 = mad(_1967, _381, (_1963 * _379));
    _1983 = mad(_1968, _381, (_1964 * _379));
    _1987 = mad(_1969, _381, (_1965 * _379));
    _1989 = mad(_1973, _1961, _1987) + _1977;
    _1997 = mad(_1973, _113.x, _1987) + _1977;
    _1998 = (mad(_1971, _113.x, _1979) + _1975) / _1997;
    _1999 = (mad(_1972, _113.x, _1983) + _1976) / _1997;
    _2000 = _1998 - _379;
    _2001 = _1999 - _381;
    _2002 = ((mad(_1971, _1961, _1979) + _1975) / _1989) - _1998;
    _2003 = ((mad(_1972, _1961, _1983) + _1976) / _1989) - _1999;
    _2010 = _renderParams.y;
    _2012 = _1936 & -2;
    _2015 = (_1936 == 29);
    _2017 = select(or(_2015, or((_2012 == 24), (_2010 > 0.0f))), 1.0f, _1872);
    _2018 = _2017 * _352.x;
    _2019 = _2017 * _352.y;
    _2020 = _2017 * _352.z;
    _2021 = float(_1935);
    _2023 = _cavityParams.y;
    _2026 = min(max((_2023 + -1.0f), 0.0f), 2.0f);
    _2052 = saturate(saturate(1.0f - (((_2021 * _122) / max(0.001f, _1035)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2026 * 0.075f)) + max(0.02f, _1940)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2021) * 0.75f)));
    if (_1936 == 64) {
      _2061 = ((saturate(_122 * 0.25f) * (_2052 + -0.39990234f)) + 0.39990234f);
    } else {
      _2061 = _2052;
    }
    _2063 = (_2026 * 16.0f) + 16.0f;
    _2069 = select((_2026 > 1.0f), 0.0f, saturate((1.0f / _2063) * (_122 - _2063)));
    if (_1936 == 105) {
      _2080 = 1.0f;
      _2084 = select((_1936 == 65), 0.0f, _2080);
    } else {
      if (!((uint)(_1936 & 24) > (uint)23)) {
        _2080 = select((_1936 == 107), 1.0f, ((_2069 + _2061) - (_2069 * _2061)));
        _2084 = select((_1936 == 65), 0.0f, _2080);
      } else {
        _2084 = 0.0f;
      }
    }
    _2086 = _lightingParams.y;
    _2090 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    _2094 = saturate(1.0f - (select((_2086 == 0.0f), 0.0f, _2084) * _2090)) * saturate(sqrt((_2003 * _2003) + (_2002 * _2002)));
    bool __defer_2083_2105 = false;
    if ((uint)_1936 > (uint)50) {
      if ((uint)_1936 < (uint)68) {
        if (or((_1936 == 52), (_2012 == 66))) {
          __defer_2083_2105 = true;
        } else {
          _2108 = _1941;
        }
      } else {
        _2108 = _1941;
      }
    } else {
      if (_2012 == 66) {
        __defer_2083_2105 = true;
      } else {
        _2108 = _1941;
      }
    }
    if (__defer_2083_2105) {
      _2108 = max(0.9f, _1941);
    }
    _2109 = _2108 * _2108;
    _2110 = _2109 * _2109;
    _2123 = (((_2110 * _1540) - _1540) * _1540) + 1.0f;
    _2124 = (((_2110 * _1564) - _1564) * _1564) + 1.0f;
    _2125 = (((_2110 * _1516) - _1516) * _1516) + 1.0f;
    _2126 = (((_2110 * _1492) - _1492) * _1492) + 1.0f;
    _2143 = select(_2015, 1.0f, saturate((_2110 / (_2123 * _2123)) * _1540));
    _2144 = select(_2015, 1.0f, saturate((_2110 / (_2124 * _2124)) * _1564));
    _2145 = select(_2015, 1.0f, saturate((_2110 / (_2125 * _2125)) * _1516));
    _2146 = select(_2015, 1.0f, saturate((_2110 / (_2126 * _2126)) * _1492));
    _2166 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1644, _1637, 0))).x) * saturate(_1594)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1134, _1637, 0))).x) * saturate(_1592))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1644, _1135, 0))).x) * saturate(_1596))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1134, _1135, 0))).x) * saturate(_1598));
    _2175 = 1.0f - _1035;
    _2182 = exp2(log2(saturate(max(((1.0f - _1941) * 0.75f), _2175))) * 0.1f);
    _2184 = (_1941 * _1941) + 1.001f;
    _2200 = select(_2015, 1.0f, saturate((_1687 * _1687) * exp2(((((_2094 * 40.0f) * ((_2182 + _2184) / (_2184 - _2182))) + 1.0f) * 0.5f) * log2(saturate(_1941 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_1936)) + (uint)(-12))) < (uint)9), or((_1462 != 0), (_1936 == 40)))) {
      _2214 = ((saturate(_122 * 0.005f) * (_2200 + -1.0f)) + 1.0f);
      _2215 = false;
      _2216 = max(0.25f, _2166);
    } else {
      _2214 = _2200;
      _2215 = true;
      _2216 = _2166;
    }
    _2217 = _1107 - _2000;
    _2218 = _1108 - _2001;
    _2220 = ((uint)((int)((uint)((uint)(_1936)) + (uint)(-51))) < (uint)17);
    if (or(_2220, and(_1057, _2215))) {
      _2233 = (31.0f - (saturate(sqrt((_2218 * _2218) + (_2217 * _2217)) * 200.0f) * 24.0f));
    } else {
      _2233 = 63.0f;
    }
    _2238 = (_1941 * 3.0f) * saturate(1.0f - (_2094 * 20.0f));
    if (_2220) {
      _2242 = max(3.0f, _2238);
    } else {
      _2242 = _2238;
    }
    _2252 = _renderParams.z;
    if (_2252 > 0.0f) {
      _2259 = saturate((_2094 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2259 = 0.0f;  // [sem: expr_sat]
    }
    _2260 = max(max(saturate(_1636), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2242, ((_2216 * _2214) * _2233)) + 1.0f)))))), _2259);
    _2261 = _1936 & 24;
    _2262 = (_2261 == 24);
    [branch]
    if (_2262) {
      _2269 = _bufferSizeAndInvSize.x;
      _2270 = _bufferSizeAndInvSize.y;
      _2273 = (_2269 * ((_2000 * 0.5f) + _110)) + -0.5f;
      _2274 = (_2270 * (_111 - (_2001 * 0.5f))) + -0.5f;
      _2277 = (int)(floor(_2273));
      _2278 = (int)(floor(_2274));
      _2279 = (float)((int)(_2277));
      _2280 = (float)((int)(_2278));
      _2281 = _2273 - _2279;
      _2282 = _2274 - _2280;
      _2283 = 1.0f - _2281;
      _2284 = 1.0f - _2282;
      _2285 = _2284 * _2283;
      _2286 = _2284 * _2281;
      _2287 = _2283 * _2282;
      _2288 = _2282 * _2281;
      [branch]
      if (_2015) {
        _2291 = _bufferSizeAndInvSize.w;
        _2294 = _bufferSizeAndInvSize.z;
        _2310 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2279 + 0.5f) * _2294), ((_2280 + 0.5f) * _2291)));
        _2317 = mad(_2310.w, 16777216, mad(_2310.z, 65536, mad(_2310.y, 256, _2310.x)));
        _2346 = saturate(((float)((bool)(and(((uint)(_2317 & 24) > (uint)23), ((_2317 & 127) != 24))))) * saturate((_2143 * _1458) * _2287));
        _2347 = saturate(((float)((bool)(and(((uint)(_2317 & 6144) > (uint)5888), ((_2317 & 32512) != 6144))))) * saturate((_2144 * _1459) * _2288));
        _2348 = saturate(((float)((bool)(and(((uint)(_2317 & 1572864) > (uint)1507328), ((_2317 & 8323072) != 1572864))))) * saturate((_2145 * _1460) * _2286));
        _2349 = saturate(((float)((bool)(and(((uint)(_2317 & 402653184) > (uint)385875968), ((_2317 & 2130706432) != 402653184))))) * saturate((_2146 * _1461) * _2285));
        _2374 = max(saturate(min(max(((_1022 / (((_122 * _122) * 0.005f) + 1.0f)) + (_2094 * 500.0f)), 0.03125f), 0.5f) + _2260), saturate(1.0f - dot(float4(_2346, _2347, _2348, _2349), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2375 = _2277;
        _2376 = _2278;
        _2377 = _2346;  // [sem: expr_sat]
        _2378 = _2347;  // [sem: expr_sat]
        _2379 = _2348;  // [sem: expr_sat]
        _2380 = _2349;  // [sem: expr_sat]
      } else {
        _2374 = (saturate((sqrt((_2001 * _2001) + (_2000 * _2000)) * 50.0f) + 0.125f) * 0.875f);
        _2375 = _2277;
        _2376 = _2278;
        _2377 = _2287;  // [sem: expr_sat]
        _2378 = _2288;  // [sem: expr_sat]
        _2379 = _2286;  // [sem: expr_sat]
        _2380 = _2285;  // [sem: expr_sat]
      }
    } else {
      _2374 = _2260;
      _2375 = _1134;
      _2376 = _1135;
      _2377 = saturate(_2143 * _1592);  // [sem: expr_sat]
      _2378 = saturate(_2144 * _1594);  // [sem: expr_sat]
      _2379 = saturate(_2145 * _1596);  // [sem: expr_sat]
      _2380 = saturate(_2146 * _1598);  // [sem: expr_sat]
    }
    _2381 = (uint)((uint)(_2376)) + (uint)(1);
    _2383 = __3__36__0__0__g_specularResultPrev.Load(int3(_2375, _2381, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2396 = ((float)((bool)(!(_2262 ^ ((half)(_2383.w) < 0.0h))))) * _2377;
    _2402 = (uint)((uint)(_2375)) + (uint)(1);
    _2403 = __3__36__0__0__g_specularResultPrev.Load(int3(_2402, _2381, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2416 = ((float)((bool)(!(_2262 ^ ((half)(_2403.w) < 0.0h))))) * _2378;
    _2426 = __3__36__0__0__g_specularResultPrev.Load(int3(_2402, _2376, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2439 = ((float)((bool)(!(_2262 ^ ((half)(_2426.w) < 0.0h))))) * _2379;
    _2449 = __3__36__0__0__g_specularResultPrev.Load(int3(_2375, _2376, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2462 = ((float)((bool)(!(_2262 ^ ((half)(_2449.w) < 0.0h))))) * _2380;
    _2480 = -0.0f - min(0.0f, (-0.0f - ((((_2396 * float(_2383.x)) + (_2416 * float(_2403.x))) + (_2439 * float(_2426.x))) + (_2462 * float(_2449.x)))));
    _2481 = -0.0f - min(0.0f, (-0.0f - ((((_2396 * float(_2383.y)) + (_2416 * float(_2403.y))) + (_2439 * float(_2426.y))) + (_2462 * float(_2449.y)))));
    _2482 = -0.0f - min(0.0f, (-0.0f - ((((_2396 * float(_2383.z)) + (_2416 * float(_2403.z))) + (_2439 * float(_2426.z))) + (_2462 * float(_2449.z)))));
    _2491 = max(_2374, select(_2220, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1872) - _1878) * 2.0f))) * 0.25f)));
    if (_2010 == 0.0f) {
      if (and((_1936 != 52), and((_2261 != 24), (_2012 != 66)))) {
        _2500 = dot(float3(_2480, _2481, _2482), float3(0.212671f, 0.71516f, 0.072169f));
        _2501 = dot(float3(_2018, _2019, _2020), float3(0.212671f, 0.71516f, 0.072169f));
        _2503 = 1.0f / max(1e-06f, _2501);
        _2510 = ((min(_2500, _1692.z) / max(1e-09f, _2500)) * _1697) + saturate(1.0f - _1697);
        _2542 = max(max(max(_2491, ((_1697 * 0.5f) * saturate((((_1940 * 1000.0f) * _2094) * ((float(1.0h / ((half)(8.0h - ((half)(_1017 * 7.0h))))) * _1692.z) - _2500)) / max(1e-06f, _1692.z)))), (saturate(((_2500 - _2501) * _2094) * _2503) * 0.875f)), (saturate((_2500 - (_2501 * 4.0f)) * _2503) * 0.25f));
        _2543 = (_2510 * _2480);
        _2544 = (_2510 * _2481);
        _2545 = (_2510 * _2482);
      } else {
        _2542 = _2491;
        _2543 = _2480;
        _2544 = _2481;
        _2545 = _2482;
      }
    } else {
      _2542 = _2491;
      _2543 = _2480;
      _2544 = _2481;
      _2545 = _2482;
    }
    _2548 = _temporalReprojectionParams.w;
    _2550 = _environmentLightingHistory[1].w;
    _2557 = dot(float4(_2396, _2416, _2439, _2462), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2561 = (1.0f / max(((_2090 * 0.000999f) + 1e-06f), _2557)) * (1.0f - saturate(max(min(0.875f, _2542), (_2550 + _2548))));
    _2562 = _2561 * _1765;
    _2569 = saturate(1.0f - (_2561 * _2557));  // [sem: expr_sat]
    _2577 = (_2569 * max(0.001f, _1878)) - (_2561 * min(0.0f, (-0.0f - ((((_2396 * abs(float(_2383.w))) + (_2416 * abs(float(_2403.w)))) + (_2439 * abs(float(_2426.w)))) + (_2462 * abs(float(_2449.w)))))));
    _2587 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2562 * _2543) + (_2569 * _2018)))));
    _2588 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2562 * _2544) + (_2569 * _2019)))));
    _2589 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2562 * _2545) + (_2569 * _2020)))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_2587)), (half)(half(_2588)), (half)(half(_2589)), (half)(half(select(_2262, (-0.0f - _2577), _2577))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2216 * 0.984375f) + 0.015625f);
    _2601 = select(_2262, 0.0f, _2577);
    _2606 = float(half(lerp(_2601, 1.0f, _1940)));
    _2607 = (_2012 == 64);
    _2609 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_2607)) & _2609) == 0) {
      _2626 = saturate(exp2((_2606 * _2606) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2616 = _cavityParams.z;
      _2626 = select((_2616 > 0.0f), select(_187, 0.0f, _449), 1.0f);  // [sem: expr_sat]
    }
    _2628 = _cavityParams.x;
    _2629 = (_2628 == 0.0f);
    _2630 = select(_2629, 1.0f, _2626);
    _2631 = float(_205);
    _2632 = float(_206);
    _2633 = float(_207);
    if (_2607) {
      _2639 = (_2630 * _1868);
      _2640 = (_2630 * _1869);
      _2641 = (_2630 * _1870);
    } else {
      _2639 = _1868;
      _2640 = _1869;
      _2641 = _1870;
    }
    _2643 = _1842 * 0.875f;
    _2644 = _1843 * 0.875f;
    _2645 = _1844 * 0.875f;
    bool __defer_2638_2759 = false;
    if (!(_1936 == 37)) {
      _2647 = (_1936 == 54);
      _2648 = select(_2647, _2643, _2639);
      _2649 = select(_2647, _2644, _2640);
      _2650 = select(_2647, _2645, _2641);
      if (or((_1936 == 52), (_2012 == 66))) {
        _2665 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_940, _941, _942), float3(_423, _424, _425)))))), (1.0f - max(0.75f, (_2606 * 2.0f)))), 0.0f);
        _2671 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1035), (1.0f - _2606)), 0.0f);
        _2678 = ((_2671.x - _2665.x) * _938) + _2665.x;
        _2679 = ((_2671.y - _2665.y) * _938) + _2665.y;
        _2681 = (_2678 * 0.01f) + _2679;
        _2848 = _2678;
        _2849 = _2679;
        _2850 = _2681;
        _2851 = _2681;
        _2852 = _2681;
      } else {
        if ((uint)((int)((uint)((uint)(_1936)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2632) > 0.99f)) {
            _2689 = -0.0f - _2633;
            _2691 = rsqrt(dot(float3(_2689, 0.0f, _2631), float3(_2689, 0.0f, _2631)));  // [sem: invLength]
            _2695 = (_2691 * _2689);
            _2696 = (_2691 * _2631);
          } else {
            _2695 = 1.0f;
            _2696 = 0.0f;
          }
          _2698 = -0.0f - (_2632 * _2696);
          _2701 = (_2696 * _2631) - (_2695 * _2633);
          _2702 = _2695 * _2632;
          _2704 = rsqrt(dot(float3(_2698, _2701, _2702), float3(_2698, _2701, _2702)));  // [sem: invLength]
          _2709 = _viewPos.x;
          _2710 = _viewPos.y;
          _2711 = _viewPos.z;
          _2712 = _2709 + _418;
          _2713 = _2710 + _419;
          _2714 = _2711 + _420;
          _2719 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2695, 0.0f, _2696), float3(_2712, _2713, _2714)), dot(float3((_2704 * _2698), (_2701 * _2704), (_2704 * _2702)), float3(_2712, _2713, _2714))), 0.0f);
          _2723 = _2719.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2724 = _2719.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2725 = _2719.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2727 = rsqrt(dot(float3(_2723, _2724, _2725), float3(_2723, _2724, _2725)));  // [sem: invLength]
          _2731 = (_2723 * _2727) + _375;
          _2732 = (_2724 * _2727) + _376;
          _2733 = (_2725 * _2727) + _377;
          _2735 = rsqrt(dot(float3(_2731, _2732, _2733), float3(_2731, _2732, _2733)));  // [sem: invLength]
          _2748 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1035), (1.0f - _2606)), 0.0f);
          _2755 = _2748.y + (exp2(log2(saturate(dot(float3(_1027, _1028, _1029), float3((_2731 * _2735), (_2732 * _2735), (_2733 * _2735))))) * 32.0f) * 2.5f);
          _2848 = _2748.x;
          _2849 = _2748.y;
          _2850 = (_2755 + (_2748.x * _2648));
          _2851 = (_2755 + (_2748.x * _2649));
          _2852 = (_2755 + (_2748.x * _2650));
        } else {
          _2760 = _2648;
          _2761 = _2649;
          _2762 = _2650;
          __defer_2638_2759 = true;
        }
      }
    } else {
      _2760 = _2643;
      _2761 = _2644;
      _2762 = _2645;
      __defer_2638_2759 = true;
    }
    if (__defer_2638_2759) {
      bool __defer_2759_2830 = false;
      if (_2607) {
        if (_1936 == 65) {
          _2831 = _2760;
          _2832 = _2761;
          _2833 = _2762;
          __defer_2759_2830 = true;
        } else {
          _2768 = min(0.99f, _1035);
          _2773 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2768, saturate(1.0f - (_2606 * 1.33f))), 0.0f);
          _2778 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2768, saturate(1.0f - (_2606 * 0.47998047f))), 0.0f);
          _2782 = (_2778.x + _2773.x) * 0.5f;
          _2784 = (_2778.y + _2773.y) * 0.5f;
          _2848 = _2782;
          _2849 = _2784;
          _2850 = ((_2782 * _2760) + _2784);
          _2851 = ((_2782 * _2761) + _2784);
          _2852 = ((_2782 * _2762) + _2784);
        }
      } else {
        if (or((_1936 == 33), (_1936 == 53))) {
          _2801 = max(dot(float3(_1842, _1843, _1844), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2805 = sqrt(_1842) - _2801;
          _2806 = sqrt(_1843) - _2801;
          _2807 = sqrt(_1844) - _2801;
          _2814 = saturate(1.0f - (pow(_1035, 4.0f)));  // [sem: expr_sat]
          _2831 = ((((_2805 * _1937) + _2801) + (_2814 * (_2805 * (_1939 - _1937)))) * _1938);
          _2832 = ((((_2806 * _1937) + _2801) + ((_2806 * (_1939 - _1937)) * _2814)) * _1938);
          _2833 = ((((_2807 * _1937) + _2801) + ((_2807 * (_1939 - _1937)) * _2814)) * _1938);
        } else {
          _2831 = _2760;
          _2832 = _2761;
          _2833 = _2762;
        }
        __defer_2759_2830 = true;
      }
      if (__defer_2759_2830) {
        _2838 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1035), (1.0f - _2606)), 0.0f);
        _2848 = _2838.x;
        _2849 = _2838.y;
        _2850 = ((_2838.x * _2831) + _2838.y);
        _2851 = ((_2838.x * _2832) + _2838.y);
        _2852 = ((_2838.x * _2833) + _2838.y);
      }
    }
    _2855 = select(or(_2607, _2262), 1.0f, _2630) * _1764;
    _2857 = (_2850 * _2587) * _2855;
    _2859 = (_2851 * _2588) * _2855;
    _2861 = (_2852 * _2589) * _2855;
    _2862 = _1832 * _1764;
    _2863 = _1833 * _1764;
    _2864 = _1834 * _1764;
    bool __defer_2847_3122 = false;
    if (or(_1258, _987)) {
      _3123 = _1016;
      _3124 = _1017;
      _3125 = _1018;
      _3126 = _1019;
      _3127 = _1020;
      _3128 = _2601;
      __defer_2847_3122 = true;
    } else {
      if (!or((_943 == 6), or((_1023 == 106), or(((uint)((int)(_943) + (int)(-27)) < (uint)2), or((_943 == 105), (_943 == 26)))))) {
        if (!(_943 == 7)) {
          _2885 = exp2(log2(_2601) * (saturate(_122 * 0.03125f) + 1.0f));
          _2887 = _viewPos.x;
          _2888 = _viewPos.y;
          _2889 = _viewPos.z;
          _2895 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_2879;
          if (or((_943 == 15), or((_1023 == 12), ((_943 & -4) == 16)))) {
            _2914 = false;
            _2915 = true;
            __branch_chain_2879 = true;
          } else {
            if (!((uint)_943 > (uint)10)) {
              _2914 = true;
              _2915 = false;
              __branch_chain_2879 = true;
            } else {
              if ((uint)_943 < (uint)20) {
                _2914 = false;
                _2915 = false;
                __branch_chain_2879 = true;
              } else {
                if (!(_943 == 97)) {
                  _2914 = (_943 != 107);
                  _2915 = false;
                  __branch_chain_2879 = true;
                } else {
                  _3112 = _1852;
                  _3113 = _1940;
                  _3114 = _1842;
                  _3115 = _1843;
                  _3116 = _1844;
                  __branch_chain_2879 = false;
                }
              }
            }
          }
          if (__branch_chain_2879) {
            if (_2895.w < 1.0f) {
              _2919 = _weatherCheckFlag;
              if ((_2919 & 5) == 5) {
                if (_2895.y < 1.0f) {
                  _2925 = (_943 == 36);
                  if (!_2925) {
                    _2928 = _climateTextureSize.x;
                    _2929 = _climateTextureSize.y;
                    _2935 = _climateTextureOnePixelMeter.x;
                    _2936 = _climateTextureOnePixelMeter.y;
                    _2947 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2928) >> 1))) + ((_2887 + _418) / _2935)) / ((float)((int)(_2928)))), (1.0f - ((((float)((int)((int)(_2929) >> 1))) + ((_2889 + _420) / _2936)) / ((float)((int)(_2929)))))), 0.0f);
                    _2953 = _2947.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2954 = _2947.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2955 = _2947.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2956 = _2947.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2953 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2954 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2955 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2956 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2958 = _paramGlobalSand.x;
                  _2960 = _paramGlobalSand.y;
                  _2963 = 1.0f - saturate(((_2888 + _419) - _2958) / _2960);
                  if (!(_2963 <= 0.0f)) {
                    _2966 = saturate(_2885);  // [sem: _2885_sat]
                    _2979 = ((_2954 * 0.33951f) + (_2953 * 0.61312f)) + (_2955 * 0.04737f);
                    _2980 = ((_2954 * 0.91636f) + (_2953 * 0.0702f)) + (_2955 * 0.01345f);
                    _2981 = ((_2954 * 0.10958f) + (_2953 * 0.02062f)) + (_2955 * 0.8698f);
                    _2986 = select(_2915, 1.0f, ((float)((bool)(saturate(dot(float3(_375, _376, _377), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2988 = _enableSandAO;
                    bool __defer_2965_3021 = false;
                    if (_2988 == 1) {
                      _2991 = 1.0f - _2895.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2925) {
                        _3022 = ((((_2991 * 10.0f) * _2956) * _2963) * _2966);
                        __defer_2965_3021 = true;
                      } else {
                        _3002 = saturate(_2956 + -0.5f);  // [sem: expr_sat]
                        _3025 = _2979;
                        _3026 = _2980;
                        _3027 = _2981;
                        _3028 = ((((_3002 * 2.0f) * max((_2986 * _2895.x), min((_2966 * ((_2895.x * 7.0f) + 3.0f)), (_3002 * 40.0f)))) + (((_2991 * 10.0f) * _2966) * saturate((0.5f - _2956) * 2.0f))) * _2963);
                      }
                    } else {
                      _3020 = ((_2963 * _2956) * _2895.x) * _2986;
                      if (_2925) {
                        _3022 = _3020;
                        __defer_2965_3021 = true;
                      } else {
                        _3025 = _2979;
                        _3026 = _2980;
                        _3027 = _2981;
                        _3028 = _3020;  // [sem: _3022_sat]
                      }
                    }
                    if (__defer_2965_3021) {
                      _3025 = _2979;
                      _3026 = _2980;
                      _3027 = _2981;
                      _3028 = saturate(_3022);  // [sem: _3022_sat]
                    }
                  } else {
                    _3025 = 0.0f;
                    _3026 = 0.0f;
                    _3027 = 0.0f;
                    _3028 = 0.0f;  // [sem: _3022_sat]
                  }
                  _3032 = ((1.0f - _2895.w) * (1.0f - _2895.y)) * _3028;
                  _3033 = (_3032 > 0.0001f);
                  if (_3033) {
                    if (_2915) {
                      _3036 = saturate(_3032);  // [sem: _3032_sat]
                      _3063 = (((sqrt(_3025 * _1842) - _1842) * _3036) + _1842);
                      _3064 = (((sqrt(_3026 * _1843) - _1843) * _3036) + _1843);
                      _3065 = (((sqrt(_3027 * _1844) - _1844) * _3036) + _1844);
                    } else {
                      _3063 = ((_3032 * (_3025 - _1842)) + _1842);
                      _3064 = ((_3032 * (_3026 - _1843)) + _1843);
                      _3065 = ((_3032 * (_3027 - _1844)) + _1844);
                    }
                  } else {
                    _3063 = _1842;
                    _3064 = _1843;
                    _3065 = _1844;
                  }
                  if (and(_2925, _3033)) {
                    if (_2915) {
                      _3080 = (((sqrt(_1940 * 0.25f) - _1940) * saturate(_3032)) + _1940);
                      _3081 = _3063;
                      _3082 = _3064;
                      _3083 = _3065;
                    } else {
                      _3080 = ((_3032 * (0.25f - _1940)) + _1940);
                      _3081 = _3063;
                      _3082 = _3064;
                      _3083 = _3065;
                    }
                  } else {
                    _3080 = _1940;
                    _3081 = _3063;
                    _3082 = _3064;
                    _3083 = _3065;
                  }
                } else {
                  _3080 = _1940;
                  _3081 = _1842;
                  _3082 = _1843;
                  _3083 = _1844;
                }
                _3084 = saturate(_3081);  // [sem: _3081_sat]
                _3085 = saturate(_3082);  // [sem: _3082_sat]
                _3086 = saturate(_3083);  // [sem: _3083_sat]
                _3091 = (_3080 * (1.0f - _2885)) + _2885;
                _3094 = ((_3080 - _3091) * _2895.y) + _3091;
                _3101 = (((_2885 * _2885) * _2895.z) * ((float)((bool)(_2914)))) * saturate(dot(float3(_375, _376, _377), float3(0.0f, 1.0f, 0.0f)));
                _3102 = _3101 * -0.5f;
                _3112 = (_1852 - (_2885 * _1852));
                _3113 = (_3094 - (_3101 * _3094));
                _3114 = ((_3102 * _3084) + _3084);
                _3115 = ((_3102 * _3085) + _3085);
                _3116 = ((_3102 * _3086) + _3086);
              } else {
                _3112 = _1852;
                _3113 = _1940;
                _3114 = _1842;
                _3115 = _1843;
                _3116 = _1844;
              }
            } else {
              _3112 = _1852;
              _3113 = _1940;
              _3114 = _1842;
              _3115 = _1843;
              _3116 = _1844;
            }
          }
          _3123 = (half)(half(_3112));
          _3124 = (half)(half(_3113));
          _3125 = (half)(half(_3114));
          _3126 = (half)(half(_3115));
          _3127 = (half)(half(_3116));
          _3128 = _2885;
        } else {
          _3123 = _1016;
          _3124 = _1017;
          _3125 = _1018;
          _3126 = _1019;
          _3127 = _1020;
          _3128 = _2601;
        }
        __defer_2847_3122 = true;
      } else {
        _3134 = _2601;
        _3135 = _1018;
        _3136 = _1019;
        _3137 = _1020;
        _3138 = _1017;
        _3139 = _1016;
        _3140 = _2862;
        _3141 = _2863;
        _3142 = _2864;
        _3143 = 0.0f;
        _3144 = 0.0f;
        _3145 = 0.0f;
      }
    }
    if (__defer_2847_3122) {
      if (_1026) {
        _3134 = _3128;
        _3135 = _3125;
        _3136 = _3126;
        _3137 = _3127;
        _3138 = _3124;
        _3139 = _3123;
        _3140 = 0.0f;
        _3141 = 0.0f;
        _3142 = 0.0f;
        _3143 = (_2862 * _944);
        _3144 = (_2863 * _945);
        _3145 = (_2864 * _946);
      } else {
        _3134 = _3128;
        _3135 = _3125;
        _3136 = _3126;
        _3137 = _3127;
        _3138 = _3124;
        _3139 = _3123;
        _3140 = _2862;
        _3141 = _2863;
        _3142 = _2864;
        _3143 = 0.0f;
        _3144 = 0.0f;
        _3145 = 0.0f;
      }
    }
    _3147 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_987) {
      _3154 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3170 = min(1.0f, ((((float)((uint)((uint)(_3154.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3171 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3154.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3172 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3154.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3174 = rsqrt(dot(float3(_3170, _3171, _3172), float3(_3170, _3171, _3172)));  // [sem: invLength]
      _3182 = (half)(half(_3174 * _3170));
      _3183 = (half)(half(_3174 * _3171));
      _3184 = (half)(half(_3174 * _3172));
    } else {
      _3182 = _320;
      _3183 = _321;
      _3184 = _322;
    }
    _3186 = _sunDirection.y;
    _3187 = (_3186 > 0.0f);
    bool __branch_chain_3181;
    if (_3187) {
      __branch_chain_3181 = true;
    } else {
      _3190 = _moonDirection.y;
      if (_3186 > _3190) {
        __branch_chain_3181 = true;
      } else {
        __branch_chain_3181 = false;
      }
    }
    if (__branch_chain_3181) {
      _3193 = _sunDirection.x;
      _3194 = _sunDirection.z;
      _3199 = _3193;
      _3200 = _3186;
      _3201 = _3194;
    } else {
      _3196 = _moonDirection.x;
      _3197 = _moonDirection.z;
      _3199 = _3196;
      _3200 = _3190;
      _3201 = _3197;
    }
    bool __defer_3198_3206 = false;
    if (_3187) {
      __defer_3198_3206 = true;
    } else {
      _3204 = _moonDirection.y;
      if (_3186 > _3204) {
        __defer_3198_3206 = true;
      } else {
        _3242 = _precomputedAmbient7.w;
        _3244 = _underwaterLightExtinction;
        if (!(_3244 == 0.0f)) {
          _3248 = _atmosphereSeaBaseline;
          _3250 = _viewPos.y;
          _3251 = _underwaterExtinctionStartDepth;
          _3254 = _underwaterExtinctionEndDepth;
          _3259 = saturate(((_3248 - _3251) - _3250) / (_3254 - _3251));  // [sem: expr_sat]
        } else {
          _3259 = 0.0f;  // [sem: expr_sat]
        }
        _3261 = _underwatertExtinctionScale.x;
        _3266 = _exposure0.x;
        _3268 = _inverseExposureBoostMax;
        _3274 = _moonDirection.x;
        _3275 = _moonDirection.z;
        _3276 = _sunDirection.x;
        _3277 = _sunDirection.z;
        _3283 = ((exp2(((-0.0f - ((_3244 * _3259) * _3261)) / min(_3268, max(1.0f, _3266))) * 1.442695f) * _3242) * (0.5f - (dot(float3(_3276, _3186, _3277), float3(_3274, _3204, _3275)) * 0.5f)));
      }
    }
    if (__defer_3198_3206) {
      _3208 = _precomputedAmbient7.y;
      _3210 = _underwaterLightExtinction;
      if (!(_3210 == 0.0f)) {
        _3214 = _atmosphereSeaBaseline;
        _3216 = _viewPos.y;
        _3217 = _underwaterExtinctionStartDepth;
        _3220 = _underwaterExtinctionEndDepth;
        _3225 = saturate(((_3214 - _3217) - _3216) / (_3220 - _3217));  // [sem: expr_sat]
      } else {
        _3225 = 0.0f;  // [sem: expr_sat]
      }
      _3227 = _underwatertExtinctionScale.x;
      _3232 = _exposure0.x;
      _3234 = _inverseExposureBoostMax;
      _3283 = (exp2(((-0.0f - ((_3210 * _3225) * _3227)) / min(_3234, max(1.0f, _3232))) * 1.442695f) * _3208);
    }
    _3285 = _earthRadius;
    _3287 = _viewPos.x;
    _3288 = _viewPos.y;
    _3289 = _viewPos.z;
    _3290 = _3287 + _418;
    _3291 = _3288 + _419;
    _3292 = _3291 + _3285;
    _3293 = _3289 + _420;
    _3299 = sqrt(((_3290 * _3290) + (_3292 * _3292)) + (_3293 * _3293));
    _3304 = dot(float3((_3290 / _3299), (_3292 / _3299), (_3293 / _3299)), float3(_3199, _3200, _3201));
    _3306 = _atmosphereThickness;
    _3310 = min(max(((_3299 - _3285) / _3306), 16.0f), (_3306 + -16.0f));
    _3318 = max(_3310, 0.0f);
    _3325 = (-0.0f - sqrt((_3318 + (_3285 * 2.0f)) * _3318)) / (_3318 + _3285);
    if (_3304 > _3325) {
      _3348 = ((exp2(log2(saturate((_3304 - _3325) / (1.0f - _3325))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3348 = ((exp2(log2(saturate((_3325 - _3304) / (_3325 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3353 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3310 + -16.0f) / (_3306 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3348), 0.0f);
    _3357 = _rayleighScatteringColor;
    _3370 = _mieAerosolDensity;
    _3371 = _mieAerosolAbsorption;
    _3375 = ((_3353.y * 2e-05f) * _3370) * (_3371 + 1.0f);
    _3377 = _ozoneRatio;
    _3393 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3357)) >> 16) & 255)))) * 1.9607843e-07f) + (_3377 * 2.0556001e-06f)) * _3353.x) + _3375) * -1.442695f);
    _3394 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3357)) >> 8) & 255)))) * 1.9607843e-07f) + (_3377 * 4.9788005e-06f)) * _3353.x) + _3375) * -1.442695f);
    _3395 = exp2(((((_3377 * 2.1360002e-07f) + (((float)((uint)((uint)(_3357 & 255)))) * 1.9607843e-07f)) * _3353.x) + _3375) * -1.442695f);
    _3411 = sqrt(_1945);
    _3413 = _cloudAltitude;
    _3419 = (_3413 - (max(((_3411 * _3411) + -400000.0f), 0.0f) * 1e-06f)) - _3288;
    _3427 = _cloudThickness;
    _3431 = (_3427 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3200 > 0.0f))) - (int)((int)(uint)((int)(_3200 < 0.0f)))))) * 0.5f))) + _3419;
    if (_419 < _3419) {
      _3434 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3199, _3200, _3201));
      _3440 = select((abs(_3434) < 1e-08f), 1e+08f, ((_3431 - dot(float3(0.0f, 1.0f, 0.0f), float3(_418, _419, _420))) / _3434));
      _3446 = ((_3440 * _3199) + _418);
      _3447 = _3431;
      _3448 = ((_3440 * _3201) + _420);
    } else {
      _3446 = _418;
      _3447 = _419;
      _3448 = _420;
    }
    _3459 = _cloudScatteringCoefficient;
    _3460 = _distanceScale;
    _3468 = saturate(abs(_3200) * 4.0f);  // [sem: expr_sat]
    _3470 = (_3468 * _3468) * exp2(((_3460 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3446 * 5e-05f) + 0.5f), ((_3447 - _3419) / _3427), ((_3448 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3459 / _3460));
    _3477 = ((1.0f - _3470) * saturate(((_419 - _3427) - _3419) * 0.1f)) + _3470;
    _3478 = _3477 * (((_3394 * 0.33951f) + (_3393 * 0.61312f)) + (_3395 * 0.04737f));
    _3479 = _3477 * (((_3394 * 0.91636f) + (_3393 * 0.0702f)) + (_3395 * 0.01345f));
    _3480 = _3477 * (((_3394 * 0.10958f) + (_3393 * 0.02062f)) + (_3395 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3496 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3478 * _3283)
                : ((((_3478 * 0.61312f) + (_3479 * 0.33951f)) + (_3480 * 0.04737f)) * _3283);
    _3497 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3479 * _3283)
                : ((((_3478 * 0.0702f) + (_3479 * 0.91636f)) + (_3480 * 0.01345f)) * _3283);
    _3498 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3480 * _3283)
                : ((((_3478 * 0.02062f) + (_3479 * 0.10958f)) + (_3480 * 0.8698f)) * _3283);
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
          float3(_3496, _3497, _3498), DawnDuskFactor(_sunDirection.y));
      _3496 = _rndx_dd_direct.x;
      _3497 = _rndx_dd_direct.y;
      _3498 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3187 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3496, _3497, _3498), _sunDirection.y, _rndx_purkinje_is_moon);
      _3496 = _rndx_purkinje_light.x;
      _3497 = _rndx_purkinje_light.y;
      _3498 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3500 = _lightingParams.x;
    _3502 = _renderParams2.w;
    _3504 = float(_957.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3505 = float(_3147.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3506 = float(_3147.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3507 = float(_3147.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3508 = float(_3135);
    _3509 = float(_3136);
    _3510 = float(_3137);
    if (!_1884) {
      _3516 = and(_186, ((uint)((int)(_943) + (int)(-105)) < (uint)2));
    } else {
      _3516 = true;
    }
    _3518 = float(max(0.010002136h, _3138));
    _3519 = float(_3139);
    _3522 = (_943 == 107);
    _3525 = or(_981, or(((uint)((int)(_943) + (int)(-11)) < (uint)9), or(_3522, _3516)));
    if (or((_1023 == 26), or((_943 == 105), (_943 == 28)))) {
      _3537 = true;
      _3539 = _3537;
      _3540 = _3522;
    } else {
      _3534 = (_943 == 106);
      if (!(_943 == 19)) {
        _3537 = _3534;
        _3539 = _3537;
        _3540 = _3522;
      } else {
        _3539 = _3534;
        _3540 = true;
      }
    }
    _3547 = float(_3182);
    _3548 = float(_3183);
    _3549 = float(_3184);
    _3551 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_943 == 97) {
      _3563 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3551.x)) >> 2)))) * 0.015873017f);
      _3564 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3551.x) & 2)))) >> 1) + (int)(97));
      _3565 = 0.0f;
      _3566 = 0.0f;
      _3567 = 0.0f;
      _3568 = 0.0f;
    } else {
      _3563 = select(_3525, _3519, 0.0f);
      _3564 = _943;
      _3565 = _496;
      _3566 = _497;
      _3567 = _498;
      _3568 = _499;
    }
    _3571 = (_3564 == 40);
    _3575 = float(saturate(_206));
    _3576 = _3575 * _3575;
    _3577 = _3576 * _3576;
    _3578 = _3577 * _3577;
    _3580 = _bufferSizeAndInvSize.z;
    _3581 = _bufferSizeAndInvSize.w;
    _3589 = ((_3578 * _3578) * select(or(or((_943 == 29), or(_3539, _3540)), _3571), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3580 * _105), (_3581 * _106)), 0.0f))).y);
    _3594 = _3547 - (_3589 * _3547);
    _3595 = (_3589 * (1.0f - _3548)) + _3548;
    _3596 = _3549 - (_3589 * _3549);
    _3598 = rsqrt(dot(float3(_3594, _3595, _3596), float3(_3594, _3595, _3596)));  // [sem: invLength]
    _3599 = _3594 * _3598;
    _3600 = _3595 * _3598;
    _3601 = _3596 * _3598;
    _3602 = (_3564 == 37);
    if (!_3602) {
      _3606 = select(or(_3525, (_3564 == 54)), 0.0f, _3519);
      if ((_3564 & -5) == 51) {
        _3615 = _3606;
        _3616 = saturate(((_3509 + _3508) + _3510) * 1.2f);  // [sem: expr_sat]
      } else {
        _3615 = _3606;
        _3616 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3615 = 0.0f;
      _3616 = 1.0f;  // [sem: expr_sat]
    }
    _3622 = (0.7f / min(max(max(max(_3508, _3509), _3510), 0.01f), 0.7f)) * _3616;
    _3632 = (((_3622 * _3508) + -0.04f) * _3615) + 0.04f;
    _3633 = (((_3622 * _3509) + -0.04f) * _3615) + 0.04f;
    _3634 = (((_3622 * _3510) + -0.04f) * _3615) + 0.04f;
    _3635 = float(_3138);
    _3636 = _3564 & -2;
    _3637 = (_3636 == 64);
    _3640 = ((((int)(uint)(_3637)) & _2609) == 0);
    if (_3640) {
      _3653 = saturate(exp2((_3635 * _3635) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3643 = _cavityParams.z;
      _3653 = select((_3643 > 0.0f), select(_187, 0.0f, _449), 1.0f);  // [sem: expr_sat]
    }
    _3654 = select(_2629, 1.0f, _3653);
    if (_3637) {
      _3660 = (_3654 * _3632);
      _3661 = (_3654 * _3633);
      _3662 = (_3654 * _3634);
    } else {
      _3660 = _3632;
      _3661 = _3633;
      _3662 = _3634;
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
    float _rndx_spec_rough = _3518;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3599, _3600, _3601), _3518, SPECULAR_AA);
    }
    _3663 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3664 = _3663 * _3663;
    _3666 = ((uint)((int)(_3564) + (int)(-97)) < (uint)2);
    _3668 = select(_3666, 0.5f, (_3518 * 0.60009766f));
    _3669 = _3668 * _3668;
    _3670 = _3669 * _3669;
    _3671 = (_3564 == 108);
    _3674 = (_3564 == 98);
    bool __defer_3659_3687 = false;
    if (!or(_3674, or(_3671, (_3636 == 96)))) {
      if ((uint)((int)(_3564) + (int)(-105)) < (uint)2) {
        _3688 = _186;
        __defer_3659_3687 = true;
      } else {
        if ((uint)_3564 > (uint)11) {
          if (!or(((uint)_3564 < (uint)21), (_3564 == 107))) {
            _3688 = false;
            __defer_3659_3687 = true;
          } else {
            _3691 = false;
            _3692 = true;
          }
        } else {
          if (!(_3564 == 6)) {
            _3688 = false;
            __defer_3659_3687 = true;
          } else {
            _3691 = false;
            _3692 = true;
          }
        }
      }
    } else {
      _3688 = true;
      __defer_3659_3687 = true;
    }
    if (__defer_3659_3687) {
      _3691 = _3688;
      _3692 = (_3564 == 7);
    }
    _3697 = exp2(log2(float(_3147.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3690;
    if (_3187) {
      __branch_chain_3690 = true;
    } else {
      _3700 = _moonDirection.y;
      if (_3186 > _3700) {
        __branch_chain_3690 = true;
      } else {
        __branch_chain_3690 = false;
      }
    }
    if (__branch_chain_3690) {
      _3703 = _sunDirection.x;
      _3704 = _sunDirection.z;
      _3709 = _3703;
      _3710 = _3186;
      _3711 = _3704;
    } else {
      _3706 = _moonDirection.x;
      _3707 = _moonDirection.z;
      _3709 = _3706;
      _3710 = _3700;
      _3711 = _3707;
    }
    _3712 = _3496 * _3500;
    _3713 = _3497 * _3500;
    _3714 = _3498 * _3500;
    _3715 = _3709 - _423;
    _3716 = _3710 - _424;
    _3717 = _3711 - _425;
    _3719 = rsqrt(dot(float3(_3715, _3716, _3717), float3(_3715, _3716, _3717)));  // [sem: invLength]
    _3720 = _3719 * _3715;
    _3721 = _3719 * _3716;
    _3722 = _3719 * _3717;
    _3723 = dot(float3(float(select(_981, _205, _3182)), float(select(_981, _206, _3183)), float(select(_981, _207, _3184))), float3(_3709, _3710, _3711));
    _3724 = dot(float3(_3599, _3600, _3601), float3(_3709, _3710, _3711));
    _3726 = saturate(dot(float3(_3599, _3600, _3601), float3(_1027, _1028, _1029)));  // [sem: expr_sat]
    _3728 = saturate(dot(float3(_3599, _3600, _3601), float3(_3720, _3721, _3722)));  // [sem: expr_sat]
    _3729 = dot(float3(_1027, _1028, _1029), float3(_3720, _3721, _3722));
    _3731 = saturate(dot(float3(_3709, _3710, _3711), float3(_3720, _3721, _3722)));  // [sem: expr_sat]
    _3732 = (_3636 == 66);
    _3733 = (_3564 == 52);
    _3734 = or(_3733, _3732);
    bool __defer_3708_4058 = false;
    if (_3734) {
      _3736 = max(0.05f, _3518);
      _3738 = _bevelParams.y;
      if (_3733) {
        _3742 = _globalLightParams.z;
        _3746 = _globalLightParams.w;
        _3751 = (((asfloat(_3742) * _3518) + _3738) + (asfloat(_3746) * float(_278)));
      } else {
        _3751 = _3738;
      }
      _3765 = _1948 + 1.0f;
      _3769 = (_938 * 7.0f) + 1.0f;
      _3774 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_418, _419, _420), float3(((_942 * _2632) - (_941 * _2633)), ((_940 * _2633) - (_942 * _2631)), ((_941 * _2631) - (_940 * _2632)))) * 2.0f) / _3765) * _3769), (((dot(float3(_418, _419, _420), float3(_940, _941, _942)) * 0.5f) / _3765) * _3769)), 0.0f);
      _3781 = saturate((_3518 * 2.0f) + (_938 * 0.5f));  // [sem: expr_sat]
      _3782 = _3774.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3783 = _3774.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3784 = _3774.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3795 = dot(float3(_940, _941, _942), float3(_3709, _3710, _3711));
      _3796 = dot(float3(_940, _941, _942), float3(_1027, _1028, _1029));
      _3802 = cos(abs(asin(_3796) - asin(_3795)) * 0.5f);
      _3806 = _3709 - (_3795 * _940);
      _3807 = _3710 - (_3795 * _941);
      _3808 = _3711 - (_3795 * _942);
      _3812 = _1027 - (_3796 * _940);
      _3813 = _1028 - (_3796 * _941);
      _3814 = _1029 - (_3796 * _942);
      _3821 = rsqrt((dot(float3(_3812, _3813, _3814), float3(_3812, _3813, _3814)) * dot(float3(_3806, _3807, _3808), float3(_3806, _3807, _3808))) + 0.0001f) * dot(float3(_3806, _3807, _3808), float3(_3812, _3813, _3814));
      _3825 = sqrt(saturate((_3821 * 0.5f) + 0.5f));
      _3830 = _debugNormal.x;
      _3832 = _debugNormal.y;
      _3834 = _3736 * _3736;
      _3836 = _globalLightParams.y;
      _3841 = _variableRateShadingParams.z;
      _3843 = saturate(_3841 * _3834);  // [sem: expr_sat]
      _3844 = _variableRateShadingParams.w;
      _3846 = saturate(_3844 * _3834);  // [sem: expr_sat]
      _3847 = _3736 * 0.4f;
      _3848 = log2(_3508);
      _3849 = log2(_3509);
      _3850 = log2(_3510);
      _3854 = _3796 + _3795;
      _3855 = _3854 - (_3830 * _3751);
      _3856 = _3825 * 1.4142135f;
      _3857 = saturate(asfloat(_3836) * _3834) * _3856;
      _3859 = (_3855 * _3855) * -0.5f;
      _3865 = exp2((_3859 / (_3857 * _3857)) * 1.442695f) / (_3857 * 2.5066283f);
      _3871 = 1.0f - sqrt(saturate((dot(float3(_1027, _1028, _1029), float3(_3709, _3710, _3711)) * 0.5f) + 0.5f));
      _3872 = _3871 * _3871;
      _3878 = (_3825 * 0.25f) * (((_3872 * _3872) * (_3871 * 0.9534794f)) + 0.046520565f);
      if (_3564 == 66) {
        _3881 = (_3847 * _3847) * _3856;
        _3893 = (((exp2((_3859 / (_3881 * _3881)) * 1.442695f) / (_3881 * 2.5066283f)) + _3865) * _3878);
      } else {
        _3893 = (_3878 * _3865);
      }
      _3897 = _3854 - _3751;
      _3906 = 1.0f / ((1.19f / _3802) + (_3802 * 0.36f));
      _3911 = ((_3906 * (0.6f - (_3821 * 0.8f))) + 1.0f) * _3825;
      _3917 = 1.0f - (sqrt(saturate(1.0f - (_3911 * _3911))) * _3802);
      _3918 = _3917 * _3917;
      _3922 = 0.9534794f - ((_3918 * _3918) * (_3917 * 0.9534794f));
      _3923 = _3906 * _3911;
      _3928 = (sqrt(1.0f - (_3923 * _3923)) * 0.5f) / _3802;
      _3940 = ((_3922 * _3922) * (exp2((((_3897 * _3897) * -0.5f) / (_3843 * _3843)) * 1.442695f) / (_3843 * 2.5066283f))) * exp2(-5.741926f - (_3821 * 5.265837f));
      _3944 = _3854 - (_3832 * _3751);
      _3954 = 1.0f - (_3802 * 0.5f);
      _3955 = _3954 * _3954;
      _3959 = (_3955 * _3955) * (0.9534794f - (_3802 * 0.4767397f));
      _3961 = 0.9534794f - _3959;
      _3962 = 0.8f / _3802;
      _3978 = (((_3961 * _3961) * (_3959 + 0.046520565f)) * (exp2((((_3944 * _3944) * -0.5f) / (_3846 * _3846)) * 1.442695f) / (_3846 * 2.5066283f))) * exp2((_3821 * 24.525816f) + -24.208424f);
      _3985 = saturate(_3724);  // [sem: _3724_sat]
      _3995 = -0.0f - _3985;
      _4006 = saturate((_3724 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4011 = max(0.001f, dot(float3(_3508, _3509, _3510), float3(0.3f, 0.59f, 0.11f)));
      _4030 = ((((1.0f - abs(_3724)) - _4006) * 0.33f) + _4006) * 0.07957747f;
      _4032 = (exp2(log2(_3508 / _4011) * (1.0f - _3505)) * _4030) * sqrt(_3508);
      _4034 = (exp2(log2(_3509 / _4011) * (1.0f - _3506)) * _4030) * sqrt(_3509);
      _4036 = (exp2(log2(_3510 / _4011) * (1.0f - _3507)) * _4030) * sqrt(_3510);
      _4043 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3978 * exp2(log2(exp2(_3848)) * _3962)) + (_3940 * exp2(_3928 * _3848))) * _3995)))));
      _4044 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3978 * exp2(log2(exp2(_3849)) * _3962)) + (_3940 * exp2(_3928 * _3849))) * _3995)))));
      _4045 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3978 * exp2(log2(exp2(_3850)) * _3962)) + (_3940 * exp2(_3928 * _3850))) * _3995)))));
      _4055 = -0.0f - min(0.0f, ((_3505 * 0.31830987f) * min(0.0f, (-0.0f - ((_3893 * (lerp(_3782, 1.0f, _3781))) * _3985)))));
      _4056 = -0.0f - min(0.0f, ((_3506 * 0.31830987f) * min(0.0f, (-0.0f - ((_3893 * (lerp(_3783, 1.0f, _3781))) * _3985)))));
      _4057 = -0.0f - min(0.0f, ((_3507 * 0.31830987f) * min(0.0f, (-0.0f - ((_3893 * (lerp(_3784, 1.0f, _3781))) * _3985)))));
      if (!_3732) {
        _4059 = _4043;
        _4060 = _4044;
        _4061 = _4045;
        _4062 = _4055;
        _4063 = _4056;
        _4064 = _4057;
        _4065 = _4032;
        _4066 = _4034;
        _4067 = _4036;
        __defer_3708_4058 = true;
      } else {
        _4523 = _3729;
        _4524 = _3728;
        _4525 = _4043;
        _4526 = _4044;
        _4527 = _4045;
        _4528 = _4055;
        _4529 = _4056;
        _4530 = _4057;
        _4531 = _4032;
        _4532 = _4034;
        _4533 = _4036;
      }
    } else {
      _4059 = 0.0f;
      _4060 = 0.0f;
      _4061 = 0.0f;
      _4062 = 0.0f;
      _4063 = 0.0f;
      _4064 = 0.0f;
      _4065 = 0.0f;
      _4066 = 0.0f;
      _4067 = 0.0f;
      __defer_3708_4058 = true;
    }
    if (__defer_3708_4058) {
      if (!_3733) {
        _4069 = (_3564 == 33);
        _4070 = (_3564 == 53);
        _4071 = or(_4069, _4070);
        bool __defer_4068_4238 = false;
        if (_4071) {
          _4078 = _effectiveMetallicForVelvet;
          _4086 = (saturate(_3723) * 0.31830987f) * (((saturate(1.0f - _4078) + -1.0f) * _3568) + 1.0f);
          _4092 = max(dot(float3(_3508, _3509, _3510), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4093 = sqrt(_3508);
          _4094 = sqrt(_3509);
          _4095 = sqrt(_3510);
          _4096 = _4093 - _4092;
          _4097 = _4094 - _4092;
          _4098 = _4095 - _4092;
          _4105 = saturate(1.0f - (pow(_3726, 4.0f)));  // [sem: expr_sat]
          _4118 = (((_4097 * _3565) + _4092) + ((_4097 * (_3568 - _3565)) * _4105)) * _3566;
          _4121 = saturate(1.0f - saturate(_3729));  // [sem: expr_sat]
          _4122 = _4121 * _4121;
          _4124 = (_4122 * _4122) * _4121;
          _4127 = _4124 * saturate(_4118 * 50.0f);
          _4128 = 1.0f - _4124;
          _4129 = _4128 * _3566;
          _4133 = (_4129 * (((_4096 * _3565) + _4092) + (_4105 * (_4096 * (_3568 - _3565))))) + _4127;
          _4134 = (_4128 * _4118) + _4127;
          _4135 = (_4129 * (((_4098 * _3565) + _4092) + ((_4098 * (_3568 - _3565)) * _4105))) + _4127;
          _4136 = min(_3728, 0.9999f);
          _4137 = _4136 * _4136;
          _4138 = 1.0f - _4137;
          _4150 = (((exp2(((-0.0f - _4137) / (_4138 * _3664)) * 1.442695f) * 4.0f) / (_4138 * _4138)) + 1.0f) / ((_3664 * 12.566371f) + 3.1415927f);
          _4154 = ((_3726 + _3724) - (_3726 * _3724)) * 4.0f;
          _4158 = (_4133 * _4150) / _4154;
          _4159 = (_4134 * _4150) / _4154;
          _4160 = (_4135 * _4150) / _4154;
          _4161 = 1.0f - _3663;
          _4173 = (((_3728 * _3664) - _3728) * _3728) + 1.0f;
          _4177 = (_3664 / ((_4173 * _4173) * 3.1415927f)) * (0.5f / ((((_3726 * _4161) + _3663) * _3723) + (_3726 * ((_3723 * _4161) + _3663))));
          _4193 = saturate(_3724);  // [sem: _3724_sat]
          _4198 = (_3567 * 1.5f) + 2.5f;
          _4199 = _4198 * _4198;
          _4209 = (max(0.0f, (0.3f - _3723)) * 0.25f) * ((exp2(_4199 * -0.48089835f) * 3.0f) + exp2(_4199 * -1.442695f));
          _4234 = (((1.0f - _3568) * 0.4774648f) * saturate(_3567)) * saturate((pow(_3728, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3723))) * 3.0f));
          _4239 = (_4234 * _4093);
          _4240 = (_4234 * _4094);
          _4241 = (_4234 * _4095);
          _4242 = ((((max((_4177 * _4133), 0.0f) - _4158) * _3565) + _4158) * _4193);
          _4243 = ((((max((_4177 * _4134), 0.0f) - _4159) * _3565) + _4159) * _4193);
          _4244 = ((((max((_4177 * _4135), 0.0f) - _4160) * _3565) + _4160) * _4193);
          _4245 = (((_4093 * _3505) * _4209) + _4086);
          _4246 = (((_4094 * _3506) * _4209) + _4086);
          _4247 = (((_4095 * _3507) * _4209) + _4086);
          __defer_4068_4238 = true;
        } else {
          if (or((_3723 > 0.0f), (_3724 > 0.0f))) {
            _4239 = 0.0f;
            _4240 = 0.0f;
            _4241 = 0.0f;
            _4242 = 0.0f;
            _4243 = 0.0f;
            _4244 = 0.0f;
            _4245 = 0.0f;
            _4246 = 0.0f;
            _4247 = 0.0f;
            __defer_4068_4238 = true;
          } else {
            _4523 = _3729;
            _4524 = _3728;
            _4525 = _4059;
            _4526 = _4060;
            _4527 = _4061;
            _4528 = _4062;
            _4529 = _4063;
            _4530 = _4064;
            _4531 = _4065;
            _4532 = _4066;
            _4533 = _4067;
          }
        }
        if (__defer_4068_4238) {
          if (!_4069) {
            bool __defer_4248_4410 = false;
            if (_4070) {
              _4411 = _4062;
              _4412 = _4063;
              _4413 = _4064;
              _4414 = _4065;
              _4415 = _4066;
              _4416 = _4067;
              __defer_4248_4410 = true;
            } else {
              _4250 = saturate(_3723);  // [sem: _3723_sat]
              _4251 = 1.0f - _3664;
              _4252 = 1.0f - _3731;
              _4253 = _4252 * _4252;
              _4256 = ((_4253 * _4253) * _4252) + _3731;
              _4257 = 1.0f - _4250;
              _4258 = _4257 * _4257;
              _4263 = 1.0f - _3726;
              _4264 = _4263 * _4263;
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
              //               never reaches; (_3734 && !_4071) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFUSE_BRDF_MODE >= 1.0f && (_3734 && !_4071)) {
                float _eon_LdotV = dot(float3(_3709, _3710, _3711), float3(_1027, _1028, _1029));
                _4291 = _4250 * EON_DiffuseScalar(_4250, _3726, _eon_LdotV, _3518);
              } else {
                _4291 = (_4250 * 0.31830987f) * ((((_3731 * ((((_4251 * 34.5f) + -59.0f) * _4251) + 24.5f)) * exp2(-0.0f - (max(((_4251 * 73.2f) + -21.2f), 8.9f) * sqrt(_3728)))) + _4256) + ((((1.0f - ((_4258 * _4258) * (_4257 * 0.75f))) * (1.0f - ((_4264 * _4264) * (_4263 * 0.75f)))) - _4256) * saturate((_4251 * 2.2f) + -0.5f)));
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
              _4294 = saturate(1.0f - saturate(_3729));  // [sem: expr_sat]
              _4295 = _4294 * _4294;
              _4297 = (_4295 * _4295) * _4294;
              _4300 = _4297 * saturate(_3661 * 50.0f);
              _4301 = 1.0f - _4297;
              _4305 = (_4301 * _3660) + _4300;
              _4306 = (_4301 * _3661) + _4300;
              _4307 = (_4301 * _3662) + _4300;
              if (!(_3564 == 29)) {
                _4309 = saturate(_3724);  // [sem: _3724_sat]
                _4310 = 1.0f - _3663;
                _4322 = (((_3728 * _3664) - _3728) * _3728) + 1.0f;
                _4326 = (_3664 / ((_4322 * _4322) * 3.1415927f)) * (0.5f / ((((_3726 * _4310) + _3663) * _3724) + (_3726 * ((_3724 * _4310) + _3663))));
                _4337 = (max((_4326 * _4305), 0.0f) * _4309);
                _4338 = (max((_4326 * _4306), 0.0f) * _4309);
                _4339 = (max((_4326 * _4307), 0.0f) * _4309);
              } else {
                _4337 = 0.0f;
                _4338 = 0.0f;
                _4339 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3734 && _4071) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3734 && _4071)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4250, _3731, _3728, SMOOTH_TERMINATOR, 0.5f);
                _4291 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
                _4339 *= _rndx_c2;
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
              //               never reaches; (_3734 && !_4071) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFRACTION > 0.0f && (_3734 && !_4071) && _3615 > 0.0f) {
                float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                    _3728, _3726, _rndx_spec_rough,
                    float2(_100, _102), _122,
                    float3(_3720, _3721, _3722),
                    float3(_3599, _3600, _3601),
                    float3(_3508, _3509, _3510));
                float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3615);
                _4337 *= _rndx_dMod.x;
                _4338 *= _rndx_dMod.y;
                _4339 *= _rndx_dMod.z;
              }
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3734 && !_4071) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3734 && !_4071)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4250, _3731, _3728, SMOOTH_TERMINATOR, 0.5f);
                _4291 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
                _4339 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialDiffraction]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (!_3734 && _4071) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (!_3734 && _4071)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4250, _3731, _3728, SMOOTH_TERMINATOR, 0.5f);
                _4291 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
                _4339 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4250, _3731, _3728, SMOOTH_TERMINATOR, 0.5f);
                _4291 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
                _4339 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              bool __defer_4336_4382 = false;
              bool __defer_4336_4377 = false;
              if (_3637) {
                if (_3564 == 65) {
                  _4383 = _4337;
                  _4384 = _4338;
                  _4385 = _4339;
                  __defer_4336_4382 = true;
                } else {
                  _4347 = 1.0f - _3669;
                  _4359 = (((_3728 * _3670) - _3728) * _3728) + 1.0f;
                  _4363 = (_3670 / ((_4359 * _4359) * 3.1415927f)) * (0.5f / ((((_3726 * _4347) + _3669) * _3724) + (_3726 * ((_3724 * _4347) + _3669))));
                  _4370 = saturate(_3724) * 0.39990234f;
                  _4378 = ((max((_4363 * _4305), 0.0f) * _4370) + (_4337 * 0.60009766f));
                  _4379 = ((max((_4363 * _4306), 0.0f) * _4370) + (_4338 * 0.60009766f));
                  _4380 = ((max((_4363 * _4307), 0.0f) * _4370) + (_4339 * 0.60009766f));
                  __defer_4336_4377 = true;
                }
              } else {
                _4378 = _4337;
                _4379 = _4338;
                _4380 = _4339;
                __defer_4336_4377 = true;
              }
              if (__defer_4336_4377) {
                if (_3564 == 65) {
                  _4383 = _4378;
                  _4384 = _4379;
                  _4385 = _4380;
                  __defer_4336_4382 = true;
                } else {
                  _4411 = _4378;
                  _4412 = _4379;
                  _4413 = _4380;
                  _4414 = _4291;
                  _4415 = _4291;
                  _4416 = _4291;
                  __defer_4248_4410 = true;
                }
              }
              if (__defer_4336_4382) {
                _4387 = _exposure2.x;
                _4388 = max(1e-06f, _4387);
                _4397 = ((_4250 * 50.265484f) * (pow(_3726, 16.0f))) / (((_4388 * _4388) * 1e+06f) + 1.0f);
                _4484 = ((((_4397 * _3508) - _4291) * _3563) + _4291);
                _4485 = ((((_4397 * _3509) - _4291) * _3563) + _4291);
                _4486 = ((((_4397 * _3510) - _4291) * _3563) + _4291);
                _4487 = _3729;
                _4488 = _3728;
                _4489 = _4383;
                _4490 = _4384;
                _4491 = _4385;
              }
            }
            if (__defer_4248_4410) {
              if (or(_3602, (_3564 == 54))) {
                _4421 = dot(float3(_1027, _1028, _1029), float3(_3599, _3600, _3601)) * 2.0f;
                _4425 = _1027 - (_4421 * _3599);
                _4426 = _1028 - (_4421 * _3600);
                _4427 = _1029 - (_4421 * _3601);
                _4428 = _3709 - _4425;
                _4429 = _3710 - _4426;
                _4430 = _3711 - _4427;
                _4432 = rsqrt(dot(float3(_4428, _4429, _4430), float3(_4428, _4429, _4430)));  // [sem: invLength]
                _4433 = _4428 * _4432;
                _4434 = _4429 * _4432;
                _4435 = _4430 * _4432;
                _4436 = -0.0f - _4425;
                _4437 = -0.0f - _4426;
                _4438 = -0.0f - _4427;
                _4440 = saturate(dot(float3(_3599, _3600, _3601), float3(_4436, _4437, _4438)));  // [sem: expr_sat]
                _4442 = saturate(dot(float3(_3599, _3600, _3601), float3(_4433, _4434, _4435)));  // [sem: expr_sat]
                _4444 = saturate(_3724);  // [sem: _3724_sat]
                _4455 = 1.0f - ((_4442 * _4442) * 0.9f);
                _4458 = (0.03183099f / (_4455 * _4455)) * (0.5f / ((((_4440 * 0.9f) + 0.1f) * _3724) + (_4440 * ((_3724 * 0.9f) + 0.1f))));
                _4484 = _4414;
                _4485 = _4415;
                _4486 = _4416;
                _4487 = dot(float3(_4436, _4437, _4438), float3(_4433, _4434, _4435));
                _4488 = _4442;
                _4489 = (((float(half(max((_4458 * _3508), 0.0f) * _4444)) - _4411) * 0.875f) + _4411);
                _4490 = (((float(half(max((_4458 * _3509), 0.0f) * _4444)) - _4412) * 0.875f) + _4412);
                _4491 = (((float(half(max((_4458 * _3510), 0.0f) * _4444)) - _4413) * 0.875f) + _4413);
              } else {
                _4484 = _4414;
                _4485 = _4415;
                _4486 = _4416;
                _4487 = _3729;
                _4488 = _3728;
                _4489 = _4411;
                _4490 = _4412;
                _4491 = _4413;
              }
            }
          } else {
            _4484 = _4065;
            _4485 = _4066;
            _4486 = _4067;
            _4487 = _3729;
            _4488 = _3728;
            _4489 = _4062;
            _4490 = _4063;
            _4491 = _4064;
          }
          _4513 = select(_4071, _4242, _4489) * _3505;
          _4514 = select(_4071, _4243, _4490) * _3506;
          _4515 = select(_4071, _4244, _4491) * _3507;
          _4523 = _4487;
          _4524 = _4488;
          _4525 = select(_4071, 0.0f, _4059);
          _4526 = select(_4071, 0.0f, _4060);
          _4527 = select(_4071, 0.0f, _4061);
          _4528 = select(_4071, (_4513 + _4239), _4513);
          _4529 = select(_4071, (_4514 + _4240), _4514);
          _4530 = select(_4071, (_4515 + _4241), _4515);
          _4531 = (select(_4071, _4245, (-0.0f - min(-0.0f, (-0.0f - _4484)))) * _3505);
          _4532 = (select(_4071, _4246, (-0.0f - min(-0.0f, (-0.0f - _4485)))) * _3506);
          _4533 = (select(_4071, _4247, (-0.0f - min(-0.0f, (-0.0f - _4486)))) * _3507);
        }
      } else {
        _4523 = _3729;
        _4524 = _3728;
        _4525 = _4059;
        _4526 = _4060;
        _4527 = _4061;
        _4528 = _4062;
        _4529 = _4063;
        _4530 = _4064;
        _4531 = _4065;
        _4532 = _4066;
        _4533 = _4067;
      }
    }
    if (_3692) {
      _4537 = max(0.0f, (0.3f - _3723)) * 0.23190688f;
      _4545 = ((_4537 * _3505) + _4531);
      _4546 = ((_4537 * _3506) + _4532);
      _4547 = ((_4537 * _3507) + _4533);
    } else {
      _4545 = _4531;
      _4546 = _4532;
      _4547 = _4533;
    }
    if (_3571) {
      _4551 = max(0.0f, (0.3f - _3723)) * 0.23190688f;
      _4559 = ((_4551 * _3505) + _4545);
      _4560 = ((_4551 * _3506) + _4546);
      _4561 = ((_4551 * _3507) + _4547);
    } else {
      _4559 = _4545;
      _4560 = _4546;
      _4561 = _4547;
    }
    _4563 = 1.0f - (_4523 * 0.85f);
    bool __defer_4558_4925 = false;
    bool __defer_4558_4912 = false;
    bool __defer_4558_4898 = false;
    if (_3637) {
      _4567 = max(4.0f, _3697);
      _4568 = _4567 * _4567;
      _4570 = exp2(_4568 * -225.4211f);
      _4575 = exp2(_4568 * -29.807749f);
      _4583 = exp2(_4568 * -7.7149463f);
      _4589 = exp2(_4568 * -2.5444357f);
      _4591 = _4589 * 0.007f;
      _4596 = exp2(_4568 * -0.72497237f);
      _4611 = saturate(dot(float3(_3709, _3710, _3711), float3((-0.0f - _2631), (-0.0f - _2632), (-0.0f - _2633))) + 0.3f) * 0.31830987f;
      _4899 = ((_4611 * ((((((_4575 * 0.1f) + (_4570 * 0.233f)) + (_4583 * 0.118f)) + (_4589 * 0.113f)) + (_4596 * 0.358f)) + (exp2(_4568 * -0.19469568f) * 0.078f))) + _4559);
      _4900 = ((_4611 * (((((_4575 * 0.336f) + (_4570 * 0.455f)) + (_4583 * 0.198f)) + _4591) + (_4596 * 0.004f))) + _4560);
      _4901 = ((_4611 * (((_4575 * 0.344f) + (_4570 * 0.649f)) + _4591)) + _4561);
      __defer_4558_4898 = true;
    } else {
      bool __defer_4618_4879 = false;
      if (_3734) {
        _4621 = dot(float3(_3508, _3509, _3510), float3(0.212671f, 0.71516f, 0.072169f)) * _3502;
        _4624 = _4621 + (_3504 - (_4621 * _3504));
        _4631 = (pow(_3505, 1.2f));
        _4632 = (pow(_3506, 1.2f));
        _4633 = (pow(_3507, 1.2f));
        _4639 = saturate(abs(dot(float3(_3709, _3710, _3711), float3(_940, _941, _942))));  // [sem: expr_sat]
        _4648 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4639, _3518, saturate(sqrt(sqrt(_3508)))), 0.0f);
        _4651 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4639, _3518, saturate(sqrt(sqrt(_3509)))), 0.0f);
        _4654 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4639, _3518, saturate(sqrt(sqrt(_3510)))), 0.0f);
        _4663 = min(0.99f, _4648.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4664 = min(0.99f, _4651.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4665 = min(0.99f, _4654.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4666 = min(0.99f, _4648.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4667 = min(0.99f, _4651.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4668 = min(0.99f, _4654.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4669 = _4663 * _4663;
        _4670 = _4664 * _4664;
        _4671 = _4665 * _4665;
        _4672 = _4666 * _4666;
        _4673 = _4667 * _4667;
        _4674 = _4668 * _4668;
        _4675 = _4672 * _4666;
        _4676 = _4673 * _4667;
        _4677 = _4674 * _4668;
        _4678 = 1.0f - _4669;
        _4679 = 1.0f - _4670;
        _4680 = 1.0f - _4671;
        _4690 = _4678 * _4678;
        _4691 = _4679 * _4679;
        _4692 = _4680 * _4680;
        _4693 = _4690 * _4678;
        _4694 = _4691 * _4679;
        _4695 = _4692 * _4680;
        _4703 = min(max(_3518, 0.18f), 0.6f);
        _4704 = _4703 * _4703;
        _4705 = _4704 * 0.25f;
        _4706 = _4704 * 4.0f;
        _4708 = (_4664 + _4663) + _4665;
        _4709 = _4663 / _4708;
        _4710 = _4664 / _4708;
        _4711 = _4665 / _4708;
        _4712 = dot(float3(_4704, _4705, _4706), float3(_4709, _4710, _4711));
        _4713 = _4712 * _4712;
        _4717 = (asin(min(max(dot(float3(_940, _941, _942), float3(_1027, _1028, _1029)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_940, _941, _942), float3(_3709, _3710, _3711)), -1.0f), 1.0f))) * 0.5f;
        _4718 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4709, _4710, _4711));
        _4728 = _4718 * _4718;
        _4751 = (_4667 + _4666) + _4668;
        _4755 = dot(float3(_4704, _4705, _4706), float3((_4666 / _4751), (_4667 / _4751), (_4668 / _4751)));
        _4759 = sqrt((_4755 * _4755) + (_4713 * 2.0f));
        _4777 = (_4755 * 3.0f) + (_4712 * 2.0f);
        _4784 = (((_4675 + _4666) * ((_4669 * 0.7f) + 1.0f)) * _4759) / ((_4777 * _4675) + _4666);
        _4785 = (((_4676 + _4667) * ((_4670 * 0.7f) + 1.0f)) * _4759) / ((_4777 * _4676) + _4667);
        _4786 = (((_4677 + _4668) * ((_4671 * 0.7f) + 1.0f)) * _4759) / ((_4777 * _4677) + _4668);
        _4790 = _4717 - (((_4728 * (((_4669 * 4.0f) * _4672) + (_4690 * 2.0f))) * (1.0f - ((_4672 * 2.0f) / _4690))) / _4693);
        _4797 = _4717 - (((_4728 * (((_4670 * 4.0f) * _4673) + (_4691 * 2.0f))) * (1.0f - ((_4673 * 2.0f) / _4691))) / _4694);
        _4804 = _4717 - (((_4728 * (((_4671 * 4.0f) * _4674) + (_4692 * 2.0f))) * (1.0f - ((_4674 * 2.0f) / _4692))) / _4695);
        _4812 = (1.0f - _938) * 2.1f;
        _4833 = (_938 * 0.31830987f) * saturate(_3723);
        _4880 = _4631;
        _4881 = _4632;
        _4882 = _4633;
        _4883 = (((_4624 * _3712) * _4631) * ((((((_4675 * _4669) / _4693) + ((_4666 * _4669) / _4678)) * _4812) * exp2((((_4790 * _4790) * -0.5f) / ((_4784 * _4784) + _4713)) * 1.442695f)) + _4525));
        _4884 = (((_4624 * _3713) * _4632) * ((((((_4676 * _4670) / _4694) + ((_4667 * _4670) / _4679)) * _4812) * exp2((((_4797 * _4797) * -0.5f) / ((_4785 * _4785) + _4713)) * 1.442695f)) + _4526));
        _4885 = (((_4624 * _3714) * _4633) * ((((((_4677 * _4671) / _4695) + ((_4668 * _4671) / _4680)) * _4812) * exp2((((_4804 * _4804) * -0.5f) / ((_4786 * _4786) + _4713)) * 1.442695f)) + _4527));
        _4886 = (_4833 * _4631);
        _4887 = (_4833 * _4632);
        _4888 = (_4833 * _4633);
        __defer_4618_4879 = true;
      } else {
        if (_3691) {
          if (_3564 == 97) {
            _4926 = ((_4528 * _3712) * _3505);
            _4927 = ((_4529 * _3713) * _3506);
            _4928 = ((_4530 * _3714) * _3507);
            _4929 = (_4559 * _3712);
            _4930 = (_4560 * _3713);
            _4931 = (_4561 * _3714);
            _4932 = _4525;
            _4933 = _4526;
            _4934 = _4527;
            _4935 = _3505;
            _4936 = _3506;
            _4937 = _3507;
            __defer_4558_4925 = true;
          } else {
            if ((uint)((int)(_3564) + (int)(-105)) < (uint)2) {
              _4880 = _3505;
              _4881 = _3506;
              _4882 = _3507;
              _4883 = _4525;
              _4884 = _4526;
              _4885 = _4527;
              _4886 = _4559;
              _4887 = _4560;
              _4888 = _4561;
              __defer_4618_4879 = true;
            } else {
              if (!(_3697 >= 999.9f)) {
                _4864 = ((max(0.002f, _3697) * 0.4f) / ((_3563 * 100.0f) + 0.1f));
              } else {
                _4864 = 1000.0f;
              }
              _4865 = _4864 * _4864;
              _4875 = (((_3563 * 0.25f) * (0.022082746f / (_4563 * _4563))) * max(0.0f, (0.3f - _3723))) * ((exp2(_4865 * -0.48089835f) * 3.0f) + exp2(_4865 * -1.442695f));
              _4899 = (_4875 + _4559);
              _4900 = (_4875 + _4560);
              _4901 = (_4875 + _4561);
              __defer_4558_4898 = true;
            }
          }
        } else {
          _4899 = _4559;
          _4900 = _4560;
          _4901 = _4561;
          __defer_4558_4898 = true;
        }
      }
      if (__defer_4618_4879) {
        _4913 = ((_4528 * _3712) * _4880);
        _4914 = ((_4529 * _3713) * _4881);
        _4915 = ((_4530 * _3714) * _4882);
        _4916 = (_4886 * _3712);
        _4917 = (_4887 * _3713);
        _4918 = (_4888 * _3714);
        _4919 = _4883;
        _4920 = _4884;
        _4921 = _4885;
        _4922 = _4880;
        _4923 = _4881;
        _4924 = _4882;
        __defer_4558_4912 = true;
      }
    }
    if (__defer_4558_4898) {
      _4902 = _4899 * _3712;
      _4903 = _4900 * _3713;
      _4904 = _4901 * _3714;
      _4906 = (_4528 * _3712) * _3505;
      _4908 = (_4529 * _3713) * _3506;
      _4910 = (_4530 * _3714) * _3507;
      bool __branch_chain_4898;
      if (_3564 == 97) {
        _4926 = _4906;
        _4927 = _4908;
        _4928 = _4910;
        _4929 = _4902;
        _4930 = _4903;
        _4931 = _4904;
        _4932 = _4525;
        _4933 = _4526;
        _4934 = _4527;
        _4935 = _3505;
        _4936 = _3506;
        _4937 = _3507;
        __branch_chain_4898 = true;
      } else {
        _4913 = _4906;
        _4914 = _4908;
        _4915 = _4910;
        _4916 = _4902;
        _4917 = _4903;
        _4918 = _4904;
        _4919 = _4525;
        _4920 = _4526;
        _4921 = _4527;
        _4922 = _3505;
        _4923 = _3506;
        _4924 = _3507;
        if (_3674) {
          _4926 = _4913;
          _4927 = _4914;
          _4928 = _4915;
          _4929 = _4916;
          _4930 = _4917;
          _4931 = _4918;
          _4932 = _4919;
          _4933 = _4920;
          _4934 = _4921;
          _4935 = _4922;
          _4936 = _4923;
          _4937 = _4924;
          __branch_chain_4898 = true;
        } else {
          _5067 = _4916;
          _5068 = _4917;
          _5069 = _4918;
          _5070 = _4919;
          _5071 = _4920;
          _5072 = _4921;
          _5073 = _4913;
          _5074 = _4914;
          _5075 = _4915;
          __branch_chain_4898 = false;
        }
      }
      if (__branch_chain_4898) {
        __defer_4558_4925 = true;
      }
    }
    if (__defer_4558_4912) {
      if (_3674) {
        _4926 = _4913;
        _4927 = _4914;
        _4928 = _4915;
        _4929 = _4916;
        _4930 = _4917;
        _4931 = _4918;
        _4932 = _4919;
        _4933 = _4920;
        _4934 = _4921;
        _4935 = _4922;
        _4936 = _4923;
        _4937 = _4924;
        __defer_4558_4925 = true;
      } else {
        _5067 = _4916;
        _5068 = _4917;
        _5069 = _4918;
        _5070 = _4919;
        _5071 = _4920;
        _5072 = _4921;
        _5073 = _4913;
        _5074 = _4914;
        _5075 = _4915;
      }
    }
    if (__defer_4558_4925) {
      if (and((_122 < 1000.0f), (_3139 == 0.0h))) {
        if (!(abs(_2632) > 0.99f)) {
          _4945 = -0.0f - _2633;
          _4947 = rsqrt(dot(float3(_4945, 0.0f, _2631), float3(_4945, 0.0f, _2631)));  // [sem: invLength]
          _4951 = (_4947 * _4945);
          _4952 = (_4947 * _2631);
        } else {
          _4951 = 1.0f;
          _4952 = 0.0f;
        }
        _4954 = -0.0f - (_2632 * _4952);
        _4957 = (_4952 * _2631) - (_4951 * _2633);
        _4958 = _4951 * _2632;
        _4960 = rsqrt(dot(float3(_4954, _4957, _4958), float3(_4954, _4957, _4958)));  // [sem: invLength]
        _4968 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4951, 0.0f, _4952), float3(_3290, _3291, _3293)), dot(float3((_4960 * _4954), (_4957 * _4960), (_4960 * _4958)), float3(_3290, _3291, _3293))), 0.0f);
        _4972 = _4968.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4973 = _4968.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4974 = _4968.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4976 = rsqrt(dot(float3(_4972, _4973, _4974), float3(_4972, _4973, _4974)));  // [sem: invLength]
        _4980 = (_4972 * _4976) + _3599;
        _4981 = (_4973 * _4976) + _3600;
        _4982 = (_4974 * _4976) + _3601;
        _4984 = rsqrt(dot(float3(_4980, _4981, _4982), float3(_4980, _4981, _4982)));  // [sem: invLength]
        _4985 = _4980 * _4984;
        _4986 = _4981 * _4984;
        _4987 = _4982 * _4984;
        _4999 = abs(((_103 * 2.0f) * _3580) + -1.0f);
        _5000 = abs(1.0f - ((_104 * 2.0f) * _3581));
        _5003 = saturate(_4999 * _4999);  // [sem: expr_sat]
        _5004 = saturate(_5000 * _5000);  // [sem: expr_sat]
        _5018 = dot(float3((-0.0f - _4985), (-0.0f - _4986), (-0.0f - _4987)), float3(_3709, _3710, _3711));
        _5020 = saturate(dot(float3(_4985, _4986, _4987), float3(_1027, _1028, _1029)));  // [sem: expr_sat]
        _5022 = saturate(1.0f - _4523);  // [sem: expr_sat]
        _5023 = _5022 * _5022;
        _5025 = (_5023 * _5023) * _5022;
        _5041 = 1.0f - ((_4524 * _4524) * 0.9999f);
        _5048 = (max((((3.1830987e-05f / (_5041 * _5041)) * (0.5f / ((((_5020 * 0.9999f) + 0.0001f) * _5018) + (_5020 * ((_5018 * 0.9999f) + 0.0001f))))) * (lerp(_5025, 1.0f, 0.08f))), 0.0f) * saturate(_5018)) + (exp2(log2(saturate(dot(float3(_1027, _1028, _1029), float3(_4985, _4986, _4987)))) * 1024.0f) * 50.0f);
        _5053 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5004 * _5004) * (3.0f - (_5004 * 2.0f)))) * (1.0f - ((_5003 * _5003) * (3.0f - (_5003 * 2.0f)))));
        _5067 = _4929;
        _5068 = _4930;
        _5069 = _4931;
        _5070 = _4932;
        _5071 = _4933;
        _5072 = _4934;
        _5073 = ((((_5053 * _3712) * _4935) * _5048) + _4926);
        _5074 = ((((_5053 * _3713) * _4936) * _5048) + _4927);
        _5075 = ((((_5053 * _3714) * _4937) * _5048) + _4928);
      } else {
        _5067 = _4929;
        _5068 = _4930;
        _5069 = _4931;
        _5070 = _4932;
        _5071 = _4933;
        _5072 = _4934;
        _5073 = _4926;
        _5074 = _4927;
        _5075 = _4928;
      }
    }
    _5082 = _5067 + _3140;
    _5083 = _5068 + _3141;
    _5084 = _5069 + _3142;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_118 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1027, _1028, _1029),
          float3(_3709, _3710, _3711),
          float3(float(select(_981, _205, _3182)), float(select(_981, _206, _3183)), float(select(_981, _207, _3184))),
          _3723,
          float3(_3505, _3506, _3507),
          float3(_3712, _3713, _3714));
      _5082 += _rndx_ft.x;
      _5083 += _rndx_ft.y;
      _5084 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5086 = _frameNumber.x;
    _5087 = (uint)((uint)(_5086)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5087)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5087)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5082)), (half)(half(_5083)), (half)(half(_5084)), 1.0f);
    }
    _5102 = ((uint)(_3564 & 24) > (uint)23);
    if (_3640) {
      _5119 = saturate(exp2((_3635 * _3635) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5109 = _cavityParams.z;
      _5119 = select((_5109 > 0.0f), select(_187, 0.0f, _1021), 1.0f);  // [sem: expr_sat]
    }
    _5121 = _cavityParams.x;
    _5141 = _lightingParams.x;
    _5143 = _sunDirection.y;
    bool __branch_chain_5118;
    if (_5143 > 0.0f) {
      __branch_chain_5118 = true;
    } else {
      _5147 = _moonDirection.y;
      if (_5143 > _5147) {
        __branch_chain_5118 = true;
      } else {
        __branch_chain_5118 = false;
      }
    }
    if (__branch_chain_5118) {
      _5150 = _sunDirection.x;
      _5151 = _sunDirection.z;
      _5156 = _5150;
      _5157 = _5143;
      _5158 = _5151;
    } else {
      _5153 = _moonDirection.x;
      _5154 = _moonDirection.z;
      _5156 = _5153;
      _5157 = _5147;
      _5158 = _5154;
    }
    if (and((_449 > 0.0f), (_3564 == 55))) {
      _5164 = saturate(dot(float3(_3547, _3548, _3549), float3(_1027, _1028, _1029)));  // [sem: expr_sat]
      _5167 = 1.0f - saturate(dot(float3(_2631, _2632, _2633), float3(_1027, _1028, _1029)));
      _5168 = _5167 * _5167;
      _5172 = (1.0f - ((_5168 * _5168) * _5167)) * 0.96f;
      _5179 = sqrt(((_5164 * _5164) * 0.354308f) + 0.645692f) * ((_450 * 0.9071999f) + 0.898f);
      _5180 = _5179 * 2.2256844f;
      _5181 = _5179 * 1.9968051f;
      _5182 = _5179 * 1.805706f;
      _5183 = _5179 * 1.6498927f;
      _5200 = 8.570963f / _5179;
      _5201 = _5200 * 0.4493f;
      _5202 = _5200 * 0.5008f;
      _5203 = _5200 * 0.5538f;
      _5204 = _5200 * 0.6061f;
      _5205 = _5201 * abs(_5180 - floor(_5180 + 0.5f));
      _5206 = _5202 * abs(_5181 - floor(_5181 + 0.5f));
      _5207 = _5203 * abs(_5182 - floor(_5182 + 0.5f));
      _5208 = _5204 * abs(_5183 - floor(_5183 + 0.5f));
      _5209 = _5201 - _5205;
      _5210 = _5202 - _5206;
      _5211 = _5203 - _5207;
      _5212 = _5204 - _5208;
      _5237 = exp2((_5209 * _5209) * -1.442695f) + exp2((_5205 * _5205) * -1.442695f);
      _5238 = exp2((_5210 * _5210) * -1.442695f) + exp2((_5206 * _5206) * -1.442695f);
      _5239 = exp2((_5211 * _5211) * -1.442695f) + exp2((_5207 * _5207) * -1.442695f);
      _5240 = exp2((_5212 * _5212) * -1.442695f) + exp2((_5208 * _5208) * -1.442695f);
      _5253 = _5172 * _449;
      _5254 = saturate((dot(float4(_5237, _5238, _5239, _5240), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5253;
      _5255 = saturate((dot(float4(_5237, _5238, _5239, _5240), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5253;
      _5256 = saturate((dot(float4(_5237, _5238, _5239, _5240), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5253;
      _5257 = _5156 - _423;
      _5258 = _5157 - _424;
      _5259 = _5158 - _425;
      _5261 = rsqrt(dot(float3(_5257, _5258, _5259), float3(_5257, _5258, _5259)));  // [sem: invLength]
      _5266 = saturate(dot(float3(_3547, _3548, _3549), float3((_5261 * _5257), (_5261 * _5258), (_5261 * _5259))));  // [sem: expr_sat]
      _5268 = saturate(dot(float3(_3547, _3548, _3549), float3(_5156, _5157, _5158)));  // [sem: expr_sat]
      _5271 = 1.0f - ((_5266 * _5266) * 0.9919f);
      _5274 = (_5164 * 2.0f) * _5268;
      _5285 = 1.0f - saturate(dot(float3(_2631, _2632, _2633), float3(_5156, _5157, _5158)));
      _5286 = _5285 * _5285;
      _5292 = ((_5141 * 0.96f) * (((0.0012891551f / max(((((_5268 + _5164) - _5274) * 0.09f) + _5274), 1e-05f)) * _5268) / (_5271 * _5271))) * (1.0f - ((_5286 * _5286) * _5285));
      _5303 = saturate(0.9875406f - ((1.0f - _5164) * 0.00161676f)) * _5172;
      _5323 = ((1.0f - _5254) * _5082);
      _5324 = ((1.0f - _5255) * _5083);
      _5325 = ((1.0f - _5256) * _5084);
      _5326 = (((((_3496 * _3505) * _5292) + (_5303 * (max(_2857, 0.0f) / max(((_2848 * _1868) + _2849), 0.001f)))) * _5254) + _2857);
      _5327 = (((((_3497 * _3506) * _5292) + (_5303 * (max(_2859, 0.0f) / max(((_2848 * _1869) + _2849), 0.001f)))) * _5255) + _2859);
      _5328 = (((((_3498 * _3507) * _5292) + (_5303 * (max(_2861, 0.0f) / max(((_2848 * _1870) + _2849), 0.001f)))) * _5256) + _2861);
    } else {
      _5323 = _5082;
      _5324 = _5083;
      _5325 = _5084;
      _5326 = _2857;
      _5327 = _2859;
      _5328 = _2861;
    }
    _5330 = _underwaterLightExtinction;
    if (!(_5330 == 0.0f)) {
      _5334 = _atmosphereSeaBaseline;
      _5336 = _viewPos.y;
      _5337 = _underwaterExtinctionStartDepth;
      _5340 = _underwaterExtinctionEndDepth;
      _5345 = saturate(((_5334 - _5337) - _5336) / (_5340 - _5337));  // [sem: expr_sat]
    } else {
      _5345 = 0.0f;  // [sem: expr_sat]
    }
    _5347 = _underwatertExtinctionScale.x;
    _5352 = _exposure0.x;
    _5354 = _inverseExposureBoostMax;
    _5358 = exp2(((-0.0f - ((_5330 * _5345) * _5347)) / min(_5354, max(1.0f, _5352))) * 1.442695f);
    if (and((_185 == 2), (_3564 != 55))) {
      _5375 = (_3564 == 64);
      _5376 = select(_5375, 0.15f, 0.07f);
      _5378 = _3547 - _2631;
      _5379 = _3548 - _2632;
      _5380 = _3549 - _2633;
      _5389 = _979 + -0.5f;
      _5390 = _5389 * 0.4f;
      _5400 = ((_5390 + 0.2f) + (saturate(float(_278) * 10.0f) * 0.8f)) * select(_5375, 0.51f, 0.34f);
      _5403 = (((((_5390 + 0.1f) + (saturate(sqrt(((_5379 * _5379) + (_5378 * _5378)) + (_5380 * _5380)) * 3.3333333f) * 0.9f)) * 0.2f) - _5400) * _3519) + _5400;
      _5409 = saturate(_5389 * 2.5000002f);  // [sem: expr_sat]
      _5419 = (saturate(_5403 * 33.333336f) * (lerp(_5376, 0.7f, _3519))) * (1.0f - (((_5409 * _5409) * (1.0f - _3519)) * (3.0f - (_5409 * 2.0f))));
      if (!(_5419 <= 0.0f)) {
        _5425 = _3519 * (_3508 + -0.04f);
        _5426 = _3519 * (_3509 + -0.04f);
        _5427 = _3519 * (_3510 + -0.04f);
        _5434 = _2175 * _2175;
        _5436 = (_5434 * _5434) * _2175;
        _5440 = (_5425 + 0.04f) + ((0.96f - _5425) * _5436);
        _5441 = (_5426 + 0.04f) + ((0.96f - _5426) * _5436);
        _5442 = (_5427 + 0.04f) + ((0.96f - _5427) * _5436);
        _5446 = 1.0f / max(_5440, 0.0001f);
        _5447 = 1.0f / max(_5441, 0.0001f);
        _5448 = 1.0f / max(_5442, 0.0001f);
        _5449 = _5436 * 1.0054687f;
        _5451 = 1.0054687f - _5449;
        _5452 = _5451 * _5451;
        _5457 = 0.17f - (_3519 * 0.17f);
        _5458 = _5457 + (_3519 * _3508);
        _5459 = _5457 + (_3519 * _3509);
        _5460 = _5457 + (_3519 * _3510);
        _5461 = sqrt(_5458);
        _5462 = sqrt(_5459);
        _5463 = sqrt(_5460);
        _5464 = dot(float3(1.0f, _2175, _3519), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _5465 = dot(float3(1.0f, _2175, _3519), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _5466 = dot(float3(1.0f, _2175, _3519), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _5467 = dot(float3(1.0f, _2175, _3519), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _5499 = (dot(float3(1.0f, _2175, _3519), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _5452) - (_5465 * 0.5f);
        _5500 = (dot(float3(1.0f, _2175, _3519), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _5452) - (_5466 * 0.5f);
        _5501 = (dot(float3(1.0f, _2175, _3519), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _5452) - (_5467 * 0.5f);
        _5502 = (_5449 + -0.0054686805f) + ((dot(float3(1.0f, _2175, _3519), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _5452) - (_5464 * 0.5f));
        _5521 = dot(float3(1.0f, _2175, _3519), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _5522 = dot(float3(1.0f, _2175, _3519), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _5523 = dot(float3(1.0f, _2175, _3519), float3(-4.546882f, 0.117584586f, 7.106242f));
        _5524 = dot(float3(1.0f, _2175, _3519), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _5545 = 1.0f / ((_3519 * 0.026411017f) + 0.001f);
        _5546 = _5545 * -0.5f;
        _5551 = (_5545 * 0.01772913f) + 0.5f;
        _5560 = dot(float3(_3519, _2175, (_3519 * _2175)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _5562 = -0.13003345f - (_3519 * 0.6489883f);
        _5567 = sqrt(((_1035 * _1035) * 0.46277f) + 0.53723f) * _5403;
        _5574 = cos(dot(float3(_5567, _5458, saturate((_5546 * _5458) + _5551)), float3(30.282892f, _5562, 2.3884685f)) + _5560);
        _5575 = cos(dot(float3(_5567, _5459, saturate((_5546 * _5459) + _5551)), float3(34.52816f, _5562, 2.3884685f)) + _5560);
        _5576 = cos(dot(float3(_5567, _5460, saturate((_5546 * _5460) + _5551)), float3(41.511383f, _5562, 2.3884685f)) + _5560);
        _5589 = max((((((((_5501 * _5461) + _5500) * _5461) + _5499) * _5461) + _5502) + ((((((((_5524 * _5461) + _5523) * _5461) + _5522) * _5461) + _5521) + (_5574 * ((((((_5467 * _5461) + _5466) * _5461) + _5465) * _5461) + _5464))) * _5574)), 0.0f);
        _5590 = max((((((((_5501 * _5462) + _5500) * _5462) + _5499) * _5462) + _5502) + ((((((((_5524 * _5462) + _5523) * _5462) + _5522) * _5462) + _5521) + (_5575 * ((((((_5467 * _5462) + _5466) * _5462) + _5465) * _5462) + _5464))) * _5575)), 0.0f);
        _5591 = max((((((((_5501 * _5463) + _5500) * _5463) + _5499) * _5463) + _5502) + ((((((((_5524 * _5463) + _5523) * _5463) + _5522) * _5463) + _5521) + (_5576 * ((((((_5467 * _5463) + _5466) * _5463) + _5465) * _5463) + _5464))) * _5576)), 0.0f);
        _5595 = dot(float3(_5440, _5441, _5442), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_5589, _5590, _5591), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _5599 = ((min(_5595, 1.0f) - _5595) * _3519) + _5595;
        _5615 = max((((((_5589 * _5446) * _5599) + -1.0f) * _5419) + 1.0f), 0.0f);
        _5616 = max((((((_5590 * _5447) * _5599) + -1.0f) * _5419) + 1.0f), 0.0f);
        _5617 = max((((((_5591 * _5448) * _5599) + -1.0f) * _5419) + 1.0f), 0.0f);
        _5618 = _5615 * _5440;
        _5620 = _5617 * _5442;
        _5625 = max((min(_5615, _5617) - _5616), 0.0f) + _5616;
        _5627 = dot(float3(_5618, (_5625 * _5441), _5620), float3(0.2126f, 0.7152f, 0.0722f));
        _5630 = select((_5627 > 0.0001f), (dot(float3(_5618, (_5616 * _5441), _5620), float3(0.2126f, 0.7152f, 0.0722f)) / _5627), 1.0f);
        _5638 = min((_5630 * _5615), _5446);
        _5639 = min((_5630 * _5625), _5447);
        _5640 = min((_5630 * _5617), _5448);
      } else {
        _5638 = 1.0f;
        _5639 = 1.0f;
        _5640 = 1.0f;
      }
    } else {
      _5638 = 1.0f;
      _5639 = 1.0f;
      _5640 = 1.0f;
    }
    _5641 = select(_3637, 1.0f, (select((_5121 == 0.0f), 1.0f, _5119) * select(and(_186, _5102), (1.0f - _1021), 1.0f)));
    _5648 = min(60000.0f, (((_5326 - min(0.0f, (-0.0f - (_5073 * _5358)))) * _5641) * _5638));
    _5649 = min(60000.0f, (((_5327 - min(0.0f, (-0.0f - (_5074 * _5358)))) * _5641) * _5639));
    _5650 = min(60000.0f, (((_5328 - min(0.0f, (-0.0f - (_5075 * _5358)))) * _5641) * _5640));
    _5652 = _renderParams.x;
    _5653 = 1.0f - _5652;
    _5660 = half((_5652 * _3508) + _5653);
    _5661 = half((_5652 * _3509) + _5653);
    _5662 = half((_5652 * _3510) + _5653);
    _5663 = _3564 & -5;
    if (!or(((uint)((int)(_3564) + (int)(-53)) < (uint)2), (_5663 == 33))) {
      if (_5663 == 51) {
        _5679 = _3139;
        _5680 = saturate(((float(_5660) + float(_5661)) + float(_5662)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5679 = _3139;
        _5680 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5679 = 0.0h;
      _5680 = 1.0f;  // [sem: expr_sat]
    }
    _5681 = float(_5679);
    _5682 = float(_5660);
    _5683 = float(_5661);
    _5684 = float(_5662);
    _5690 = (0.7f / min(max(max(max(_5682, _5683), _5684), 0.01f), 0.7f)) * _5680;
    _5697 = ((_5690 * _5682) + -0.04f) * _5681;
    _5698 = ((_5690 * _5683) + -0.04f) * _5681;
    _5699 = ((_5690 * _5684) + -0.04f) * _5681;
    _5700 = _5697 + 0.04f;
    _5701 = _5698 + 0.04f;
    _5702 = _5699 + 0.04f;
    if (or(_3666, or(_3733, or(_3732, or((_3564 == 33), (_3564 == 53)))))) {
      _5714 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1035), (1.0f - _979)), 0.0f);
      _5718 = _5714.x;
      _5719 = _5714.y;
    } else {
      _5718 = _2848;
      _5719 = _2849;
    }
    _5723 = (_5718 * _5700) + _5719;
    _5724 = (_5718 * _5701) + _5719;
    _5725 = (_5718 * _5702) + _5719;
    _5727 = (1.0f - _5718) - _5719;
    _5734 = ((0.96f - _5697) * 0.04761905f) + _5700;
    _5735 = ((0.96f - _5698) * 0.04761905f) + _5701;
    _5736 = ((0.96f - _5699) * 0.04761905f) + _5702;
    _5753 = saturate(1.0f - _3134);  // [sem: expr_sat]
    _5754 = (((_5723 * _5734) / (1.0f - (_5727 * _5734))) * _5727) * _5753;
    _5755 = (((_5724 * _5735) / (1.0f - (_5727 * _5735))) * _5727) * _5753;
    _5756 = (((_5725 * _5736) / (1.0f - (_5727 * _5736))) * _5727) * _5753;
    _5767 = float(1.0h - _5679);
    _5777 = half(((_5767 * _5682) * saturate((1.0f - _5723) - _5754)) + _5754);
    _5778 = half(((_5767 * _5683) * saturate((1.0f - _5724) - _5755)) + _5755);
    _5779 = half(((_5767 * _5684) * saturate((1.0f - _5725) - _5756)) + _5756);
    _5780 = (_3564 == 65);
    if (_5780) {
      _5788 = _exposure2.x;
      _5789 = max(1e-06f, _5788);
      _5797 = (exp2(log2(saturate(dot(float3(_3547, _3548, _3549), float3(_1027, _1028, _1029)))) * 16.0f) * 50.265484f) / (((_5789 * _5789) * 1e+06f) + 1.0f);
      _5814 = (((((float(_5777) * _5323) * _5797) - _5323) * _985) + _5323);
      _5815 = (((((float(_5778) * _5324) * _5797) - _5324) * _985) + _5324);
      _5816 = (((((float(_5779) * _5325) * _5797) - _5325) * _985) + _5325);
    } else {
      _5814 = _5323;
      _5815 = _5324;
      _5816 = _5325;
    }
    _5821 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x) * 0.31830987f;
    _5829 = _renderParams2.x;
    if (and(_3637, (_5829 == 0.0f))) {
      _5843 = true;
      _5844 = (half)(exp2((half)((half)(log2(_5777)) * 0.5h)));
      _5845 = (half)(exp2((half)((half)(log2(_5778)) * 0.5h)));
      _5846 = (half)(exp2((half)((half)(log2(_5779)) * 0.5h)));
    } else {
      _5843 = false;
      _5844 = _5777;
      _5845 = _5778;
      _5846 = _5779;
    }
    _5847 = float(_5844);
    _5848 = float(_5845);
    _5849 = float(_5846);
    _5853 = (min(65535.0f, _5070) + _3143) + (_5847 * ((_5821 * _3496) + _5814));
    _5854 = (min(65535.0f, _5071) + _3144) + (_5848 * ((_5821 * _3497) + _5815));
    _5855 = (min(65535.0f, _5072) + _3145) + (_5849 * ((_5821 * _3498) + _5816));
    _5884 = exp2((saturate(_451) * 20.0f) + -8.0f) + -0.00390625f;
    _5885 = _5884 * select((_448 < 0.04045f), (_448 * 0.07739938f), exp2(log2((_448 + 0.055f) * 0.94786733f) * 2.4f));
    _5886 = _5884 * select((_449 < 0.04045f), (_449 * 0.07739938f), exp2(log2((_449 + 0.055f) * 0.94786733f) * 2.4f));
    _5887 = _5884 * select((_450 < 0.04045f), (_450 * 0.07739938f), exp2(log2((_450 + 0.055f) * 0.94786733f) * 2.4f));
    _5900 = ((_5885 * 0.61312f) + (_5886 * 0.33951f)) + (_5887 * 0.04737f);
    _5901 = ((_5885 * 0.0702f) + (_5886 * 0.91636f)) + (_5887 * 0.01345f);
    _5902 = ((_5885 * 0.02062f) + (_5886 * 0.10958f)) + (_5887 * 0.8698f);
    if (_374) {
      _5908 = (_5900 + _5853);
      _5909 = (_5901 + _5854);
      _5910 = (_5902 + _5855);
    } else {
      _5908 = _5853;
      _5909 = _5854;
      _5910 = _5855;
    }
    _5920 = (_5908 * select(_5843, _5847, 1.0f)) + (_5681 * _5648);
    _5921 = (_5909 * select(_5843, _5848, 1.0f)) + (_5681 * _5649);
    _5922 = (_5910 * select(_5843, _5849, 1.0f)) + (_5681 * _5650);
    if (!or(or(or(_130, _132), _134), _136)) {
      _5924 = QuadReadLaneAt(_5920, 0);
      _5925 = QuadReadLaneAt(_5921, 0);
      _5926 = QuadReadLaneAt(_5922, 0);
      _5927 = QuadReadLaneAt(_5920, 1);
      _5928 = QuadReadLaneAt(_5921, 1);
      _5929 = QuadReadLaneAt(_5922, 1);
      _5933 = QuadReadLaneAt(_5920, 2);
      _5934 = QuadReadLaneAt(_5921, 2);
      _5935 = QuadReadLaneAt(_5922, 2);
      _5939 = QuadReadLaneAt(_5920, 3);
      _5940 = QuadReadLaneAt(_5921, 3);
      _5941 = QuadReadLaneAt(_5922, 3);
      _5949 = ((((_5927 + _5924) + _5933) + _5939) * 0.25f);
      _5950 = ((((_5928 + _5925) + _5934) + _5940) * 0.25f);
      _5951 = ((((_5929 + _5926) + _5935) + _5941) * 0.25f);
    } else {
      _5949 = _5920;
      _5950 = _5921;
      _5951 = _5922;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _5956 = dot(float3(_5949, _5950, _5951), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _5949), min(60000.0f, _5950), min(60000.0f, _5951), min(60000.0f, select((_1626 != 0), (-0.0f - _5956), _5956)));
    }
    if (_5102) {
      _5977 = and((_5679 == 0.0h), and(and((_5844 < 0.010002136h), (_5845 < 0.010002136h)), (_5846 < 0.010002136h)));
    } else {
      _5977 = false;
    }
    _5978 = (_3564 == 96);
    if (or(or(_5102, or(_3671, or(_5978, _3637))), and((_122 <= 10.0f), _3666))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5648)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5649)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5650)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2601)))))));
      _6004 = _enableSpecularBlur;
      bool __defer_5985_6010 = false;
      if (or(_3637, (_6004 != 0))) {
        if (!_5780) {
          __defer_5985_6010 = true;
        } else {
          _6019 = _5908;
          _6020 = _5909;
          _6021 = _5910;
        }
      } else {
        if (or(_5978, _3671)) {
          __defer_5985_6010 = true;
        } else {
          _6019 = _5908;
          _6020 = _5909;
          _6021 = _5910;
        }
      }
      if (__defer_5985_6010) {
        _6019 = (_5908 + _5648);
        _6020 = (_5909 + _5649);
        _6021 = (_5910 + _5650);
      }
    } else {
      _6019 = (_5908 + _5648);
      _6020 = (_5909 + _5649);
      _6021 = (_5910 + _5650);
    }
    if (and(_374, ((uint)((int)(_3564) + (int)(-51)) > (uint)16))) {
      _6026 = dot(float3(_5900, _5901, _5902), float3(0.212671f, 0.71516f, 0.072169f));
      _6030 = max((max(_6026, 1.0f) / max(_6026, 0.1f)), 0.0f);
      _6041 = ((_6019 - _5900) + (_6030 * _5900));
      _6042 = ((_6020 - _5901) + (_6030 * _5901));
      _6043 = ((_6021 - _5902) + (_6030 * _5902));
    } else {
      _6041 = _6019;
      _6042 = _6020;
      _6043 = _6021;
    }
    _6044 = min(60000.0f, _6041);
    _6045 = min(60000.0f, _6042);
    _6046 = min(60000.0f, _6043);
    if (!_127) {
      [branch]
      if (_5977) {
        _6051 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _6052 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _6053 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _6058 = (_6051 + _6044);
        _6059 = (_6052 + _6045);
        _6060 = (_6053 + _6046);
      } else {
        _6058 = _6044;
        _6059 = _6045;
        _6060 = _6046;
      }
      _6062 = _renderParams.y;
      if (!(_6062 == 0.0f)) {
        _6066 = _exposure3.w;
        _6069 = dot(float3(_6058, _6059, _6060), float3(0.212671f, 0.71516f, 0.072169f));
        _6070 = min((max(0.01f, _6066) * 4096.0f), _6069);
        _6074 = max(1e-09f, _6069);
        _6079 = ((_6070 * _6058) / _6074);
        _6080 = ((_6070 * _6059) / _6074);
        _6081 = ((_6070 * _6060) / _6074);
      } else {
        _6079 = _6058;
        _6080 = _6059;
        _6081 = _6060;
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
        float _rndx_ao = lerp(1.0f, float(_957.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6079 *= _rndx_ao;
        _6080 *= _rndx_ao;
        _6081 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_6079, _6080, _6081, 1.0f);
    }
  }
}
