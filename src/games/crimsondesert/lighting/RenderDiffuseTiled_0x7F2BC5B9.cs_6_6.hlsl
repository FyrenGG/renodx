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

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u17, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u9, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u10, space38);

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
  float _1717;
  float _1804;
  float _1805;
  float _1806;
  float _1807;
  float _1809;
  float _1810;
  float _1811;
  float _1812;
  float _1816;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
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
  float _2538;
  float _2539;
  float _2540;
  float _2541;
  float _2614;
  float _2627;
  float _2628;
  float _2629;
  float _2683;
  float _2684;
  float _2748;
  float _2749;
  float _2750;
  float _2819;
  float _2820;
  float _2821;
  float _2836;
  float _2837;
  float _2838;
  float _2839;
  float _2840;
  bool _2902;
  bool _2903;
  float _2941;
  float _2942;
  float _2943;
  float _2944;
  float _3010;
  float _3013;
  float _3014;
  float _3015;
  float _3016;
  float _3051;
  float _3052;
  float _3053;
  float _3068;
  float _3069;
  float _3070;
  float _3071;
  float _3100;
  float _3101;
  float _3102;
  float _3103;
  float _3104;
  half _3111;
  half _3112;
  half _3113;
  half _3114;
  half _3115;
  float _3116;
  float _3122;
  half _3123;
  half _3124;
  half _3125;
  half _3126;
  half _3127;
  float _3128;
  float _3129;
  float _3130;
  float _3131;
  float _3132;
  float _3133;
  half _3170;
  half _3171;
  half _3172;
  float _3187;
  float _3188;
  float _3189;
  float _3213;
  float _3247;
  float _3271;
  float _3336;
  float _3434;
  float _3435;
  float _3436;
  bool _3504;
  bool _3525;
  bool _3527;
  bool _3528;
  float _3551;
  int _3552;
  float _3553;
  float _3554;
  float _3555;
  float _3556;
  float _3603;
  float _3604;
  float _3641;
  float _3648;
  float _3649;
  float _3650;
  bool _3674;
  bool _3677;
  bool _3678;
  float _3695;
  float _3696;
  float _3697;
  float _3737;
  float _3879;
  float _4045;
  float _4046;
  float _4047;
  float _4048;
  float _4049;
  float _4050;
  float _4051;
  float _4052;
  float _4053;
  float _4225;
  float _4226;
  float _4227;
  float _4228;
  float _4229;
  float _4230;
  float _4231;
  float _4232;
  float _4233;
  float _4323;
  float _4324;
  float _4325;
  float _4364;
  float _4365;
  float _4366;
  float _4369;
  float _4370;
  float _4371;
  float _4397;
  float _4398;
  float _4399;
  float _4400;
  float _4401;
  float _4402;
  float _4470;
  float _4471;
  float _4472;
  float _4473;
  float _4474;
  float _4475;
  float _4476;
  float _4477;
  float _4509;
  float _4510;
  float _4511;
  float _4512;
  float _4513;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4518;
  float _4519;
  float _4531;
  float _4532;
  float _4533;
  float _4545;
  float _4546;
  float _4547;
  float _4850;
  float _4866;
  float _4867;
  float _4868;
  float _4869;
  float _4870;
  float _4871;
  float _4872;
  float _4873;
  float _4874;
  float _4885;
  float _4886;
  float _4887;
  float _4899;
  float _4900;
  float _4901;
  float _4902;
  float _4903;
  float _4904;
  float _4905;
  float _4906;
  float _4907;
  float _4908;
  float _4909;
  float _4910;
  float _4912;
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
  float _4937;
  float _4938;
  float _5053;
  float _5054;
  float _5055;
  float _5056;
  float _5057;
  float _5058;
  float _5059;
  float _5060;
  float _5061;
  float _5105;
  float _5142;
  float _5143;
  float _5144;
  float _5309;
  float _5310;
  float _5311;
  float _5312;
  float _5313;
  float _5314;
  float _5332;
  half _5392;
  float _5393;
  float _5431;
  float _5432;
  float _5527;
  float _5528;
  float _5529;
  bool _5556;
  half _5557;
  half _5558;
  half _5559;
  float _5621;
  float _5622;
  float _5623;
  float _5662;
  float _5663;
  float _5664;
  bool _5690;
  float _5729;
  float _5730;
  float _5731;
  float _5751;
  float _5752;
  float _5753;
  float _5768;
  float _5769;
  float _5770;
  float _5789;
  float _5790;
  float _5791;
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
  float _332;
  bool _333;
  half4 _336;
  float4 _351;
  bool _373;
  float _374;
  float _375;
  float _376;
  float _378;
  float _380;
  float _382;
  float _383;
  float _384;
  float _385;
  float _387;
  float _388;
  float _389;
  float _390;
  float _392;
  float _393;
  float _394;
  float _395;
  float _397;
  float _398;
  float _399;
  float _400;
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
  float4 _441;
  uint _469;
  int _471;
  float4 _478;
  float _479;
  float _480;
  float _489;
  bool _500;
  bool _501;
  bool _502;
  int _505;
  float _508;
  float _511;
  float _539;
  float _540;
  float _542;
  float _543;
  float _544;
  float _558;
  float _575;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _591;
  int _595;
  int _599;
  float _605;
  float _609;
  float _610;
  float _611;
  float _612;
  float _616;
  float _622;
  float _624;
  float _626;
  float _628;
  float _629;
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
  float _1063;
  float _1064;
  float _1065;
  float _1067;
  float _1068;
  float _1069;
  float _1071;
  float _1072;
  float _1073;
  float _1075;
  float _1076;
  float _1077;
  float _1089;
  float2 _1096;
  float _1105;
  float _1107;
  float _1110;
  float _1111;
  float _1119;
  float _1121;
  float _1122;
  float _1125;
  float _1126;
  int _1129;
  int _1130;
  float _1131;
  float _1132;
  float _1135;
  float _1136;
  float _1137;
  float _1138;
  int4 _1141;
  int _1164;
  float _1185;
  float _1186;
  float _1187;
  float _1189;
  float _1190;
  float _1191;
  float _1200;
  float _1201;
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
  float _1256;
  float _1257;
  float _1258;
  float _1278;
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
  float _1623;
  float _1625;
  float _1628;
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
  float _1680;
  float _1682;
  bool _1683;
  float _1684;
  float4 _1687;
  float _1692;
  float _1694;
  float _1696;
  float _1697;
  float _1698;
  float _1699;
  float _1712;
  float _1758;
  float _1759;
  float _1760;
  float _1776;
  float _1777;
  float _1778;
  float _1783;
  float _1799;
  float _1827;
  float _1828;
  float _1829;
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
  float _1923;
  float _1924;
  float _1933;
  float _1934;
  float _1938;
  float _1941;
  float _1953;
  float _1954;
  float _1956;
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
  float _2003;
  int _2005;
  bool _2008;
  float _2010;
  float _2011;
  float _2012;
  float _2013;
  float _2014;
  float _2016;
  float _2019;
  float _2045;
  float _2056;
  float _2062;
  float _2079;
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
  float _2245;
  float _2253;
  bool _2255;
  float _2262;
  float _2263;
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
  float _2284;
  float _2287;
  int4 _2303;
  int _2310;
  float _2339;
  float _2340;
  float _2341;
  float _2342;
  uint _2374;
  half4 _2376;
  float _2382;
  uint _2383;
  half4 _2384;
  float _2390;
  half4 _2391;
  float _2397;
  half4 _2398;
  float _2404;
  float _2473;
  float _2475;
  float _2477;
  float _2479;
  float _2480;
  float _2489;
  float _2496;
  float _2497;
  float _2499;
  float _2506;
  float _2544;
  float _2546;
  float _2549;
  float _2550;
  float _2551;
  float _2552;
  float _2565;
  float _2575;
  float _2576;
  float _2577;
  float _2589;
  float _2594;
  bool _2595;
  int _2597;
  float _2604;
  float _2616;
  bool _2617;
  float _2618;
  float _2619;
  float _2620;
  float _2621;
  float _2631;
  float _2632;
  float _2633;
  bool _2635;
  float _2636;
  float _2637;
  float _2638;
  float2 _2653;
  float2 _2659;
  float _2666;
  float _2667;
  float _2669;
  float _2677;
  float _2679;
  float _2686;
  float _2689;
  float _2690;
  float _2692;
  float _2697;
  float _2698;
  float _2699;
  float _2700;
  float _2701;
  float _2702;
  float4 _2707;
  float _2711;
  float _2712;
  float _2713;
  float _2715;
  float _2719;
  float _2720;
  float _2721;
  float _2723;
  float2 _2736;
  float _2743;
  float _2756;
  float2 _2761;
  float2 _2766;
  float _2770;
  float _2772;
  float _2789;
  float _2793;
  float _2794;
  float _2795;
  float _2802;
  float2 _2826;
  float _2843;
  float _2845;
  float _2847;
  float _2849;
  float _2850;
  float _2851;
  float _2852;
  float _2873;
  float _2875;
  float _2876;
  float _2877;
  float4 _2883;
  int _2907;
  bool _2913;
  int _2916;
  int _2917;
  float _2923;
  float _2924;
  float4 _2935;
  float _2946;
  float _2948;
  float _2951;
  float _2954;
  float _2967;
  float _2968;
  float _2969;
  float _2974;
  int _2976;
  float _2979;
  float _2990;
  float _3008;
  float _3020;
  bool _3021;
  float _3024;
  float _3072;
  float _3073;
  float _3074;
  float _3079;
  float _3082;
  float _3089;
  float _3090;
  half4 _3135;
  uint _3142;
  float _3158;
  float _3159;
  float _3160;
  float _3162;
  float _3174;
  bool _3175;
  float _3178;
  float _3181;
  float _3182;
  float _3184;
  float _3185;
  float _3192;
  float _3196;
  float _3198;
  float _3202;
  float _3204;
  float _3205;
  float _3208;
  float _3215;
  float _3220;
  float _3222;
  float _3230;
  float _3232;
  float _3236;
  float _3238;
  float _3239;
  float _3242;
  float _3249;
  float _3254;
  float _3256;
  float _3262;
  float _3263;
  float _3264;
  float _3265;
  float _3273;
  float _3275;
  float _3276;
  float _3277;
  float _3278;
  float _3279;
  float _3280;
  float _3281;
  float _3287;
  float _3292;
  float _3294;
  float _3298;
  float _3306;
  float _3313;
  float2 _3341;
  int _3345;
  float _3358;
  float _3359;
  float _3363;
  float _3365;
  float _3381;
  float _3382;
  float _3383;
  float _3399;
  float _3401;
  float _3407;
  float _3415;
  float _3419;
  float _3422;
  float _3428;
  float _3447;
  float _3448;
  float _3456;
  float _3458;
  float _3465;
  float _3466;
  float _3467;
  float _3468;
  float _3484;
  float _3485;
  float _3486;
  float _3488;
  float _3490;
  float _3492;
  float _3493;
  float _3494;
  float _3495;
  float _3496;
  float _3497;
  float _3498;
  float _3506;
  float _3507;
  bool _3510;
  bool _3513;
  bool _3522;
  float _3535;
  float _3536;
  float _3537;
  uint16_t _3539;
  bool _3559;
  float _3563;
  float _3564;
  float _3565;
  float _3566;
  float _3568;
  float _3569;
  float _3577;
  float _3582;
  float _3583;
  float _3584;
  float _3586;
  float _3587;
  float _3588;
  float _3589;
  bool _3590;
  float _3594;
  float _3610;
  float _3620;
  float _3621;
  float _3622;
  float _3623;
  int _3624;
  bool _3625;
  bool _3628;
  float _3631;
  float _3642;
  float _3651;
  float _3652;
  bool _3654;
  float _3656;
  float _3657;
  float _3658;
  bool _3660;
  float _3683;
  float _3686;
  float _3689;
  float _3690;
  float _3692;
  float _3693;
  float _3698;
  float _3699;
  float _3700;
  float _3701;
  float _3702;
  float _3703;
  float _3705;
  float _3706;
  float _3707;
  float _3708;
  float _3709;
  float _3710;
  float _3712;
  float _3714;
  float _3715;
  float _3717;
  bool _3718;
  bool _3719;
  bool _3720;
  float _3722;
  float _3724;
  int _3728;
  int _3732;
  float _3751;
  float _3755;
  float4 _3760;
  float _3767;
  float _3768;
  float _3769;
  float _3770;
  float _3781;
  float _3782;
  float _3788;
  float _3792;
  float _3793;
  float _3794;
  float _3798;
  float _3799;
  float _3800;
  float _3807;
  float _3811;
  float _3816;
  float _3818;
  float _3820;
  int _3822;
  float _3827;
  float _3829;
  float _3830;
  float _3832;
  float _3833;
  float _3834;
  float _3835;
  float _3836;
  float _3840;
  float _3841;
  float _3842;
  float _3843;
  float _3845;
  float _3851;
  float _3857;
  float _3858;
  float _3864;
  float _3867;
  float _3883;
  float _3892;
  float _3897;
  float _3903;
  float _3904;
  float _3908;
  float _3909;
  float _3914;
  float _3926;
  float _3930;
  float _3940;
  float _3941;
  float _3945;
  float _3947;
  float _3948;
  float _3964;
  float _3971;
  float _3981;
  float _3992;
  float _3997;
  float _4016;
  float _4018;
  float _4020;
  float _4022;
  float _4029;
  float _4030;
  float _4031;
  float _4041;
  float _4042;
  float _4043;
  bool _4055;
  bool _4056;
  bool _4057;
  float _4064;
  float _4072;
  float _4078;
  float _4079;
  float _4080;
  float _4081;
  float _4082;
  float _4083;
  float _4084;
  float _4091;
  float _4104;
  float _4107;
  float _4108;
  float _4110;
  float _4113;
  float _4114;
  float _4115;
  float _4119;
  float _4120;
  float _4121;
  float _4122;
  float _4123;
  float _4124;
  float _4136;
  float _4140;
  float _4144;
  float _4145;
  float _4146;
  float _4147;
  float _4159;
  float _4163;
  float _4179;
  float _4184;
  float _4185;
  float _4195;
  float _4220;
  float _4236;
  float _4237;
  float _4238;
  float _4239;
  float _4242;
  float _4243;
  float _4244;
  float _4249;
  float _4250;
  float _4277;
  float _4280;
  float _4281;
  float _4283;
  float _4286;
  float _4287;
  float _4291;
  float _4292;
  float _4293;
  float _4295;
  float _4296;
  float _4308;
  float _4312;
  float _4333;
  float _4345;
  float _4349;
  float _4356;
  float _4373;
  float _4374;
  float _4383;
  float _4407;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4415;
  float _4416;
  float _4418;
  float _4419;
  float _4420;
  float _4421;
  float _4422;
  float _4423;
  float _4424;
  float _4426;
  float _4428;
  float _4430;
  float _4441;
  float _4444;
  float _4499;
  float _4500;
  float _4501;
  float _4523;
  float _4537;
  float _4549;
  float _4553;
  float _4554;
  float _4556;
  float _4561;
  float _4569;
  float _4575;
  float _4577;
  float _4582;
  float _4597;
  float _4607;
  float _4610;
  float _4617;
  float _4618;
  float _4619;
  float _4625;
  float2 _4634;
  float2 _4637;
  float2 _4640;
  float _4649;
  float _4650;
  float _4651;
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
  float _4676;
  float _4677;
  float _4678;
  float _4679;
  float _4680;
  float _4681;
  float _4689;
  float _4690;
  float _4691;
  float _4692;
  float _4694;
  float _4695;
  float _4696;
  float _4697;
  float _4698;
  float _4699;
  float _4703;
  float _4704;
  float _4714;
  float _4737;
  float _4741;
  float _4745;
  float _4763;
  float _4770;
  float _4771;
  float _4772;
  float _4776;
  float _4783;
  float _4790;
  float _4798;
  float _4819;
  float _4851;
  float _4861;
  float _4888;
  float _4889;
  float _4890;
  float _4892;
  float _4894;
  float _4896;
  float _4931;
  float _4933;
  float _4940;
  float _4943;
  float _4944;
  float _4946;
  float4 _4954;
  float _4958;
  float _4959;
  float _4960;
  float _4962;
  float _4966;
  float _4967;
  float _4968;
  float _4970;
  float _4971;
  float _4972;
  float _4973;
  float _4985;
  float _4986;
  float _4989;
  float _4990;
  float _5004;
  float _5006;
  float _5008;
  float _5009;
  float _5011;
  float _5027;
  float _5034;
  float _5039;
  float _5068;
  float _5069;
  float _5070;
  int _5072;
  uint _5073;
  bool _5088;
  float _5095;
  float _5107;
  float _5127;
  float _5129;
  float _5133;
  float _5136;
  float _5137;
  float _5139;
  float _5140;
  float _5150;
  float _5153;
  float _5154;
  float _5158;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5186;
  float _5187;
  float _5188;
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
  float _5223;
  float _5224;
  float _5225;
  float _5226;
  float _5239;
  float _5240;
  float _5241;
  float _5242;
  float _5243;
  float _5244;
  float _5245;
  float _5247;
  float _5252;
  float _5254;
  float _5257;
  float _5260;
  float _5271;
  float _5272;
  float _5278;
  float _5289;
  float _5316;
  float _5320;
  float _5322;
  float _5323;
  float _5326;
  float _5334;
  float _5338;
  float _5340;
  float _5344;
  float _5357;
  float _5361;
  float _5362;
  float _5363;
  float _5365;
  float _5366;
  half _5373;
  half _5374;
  half _5375;
  int _5376;
  float _5394;
  float _5395;
  float _5396;
  float _5397;
  float _5403;
  float _5410;
  float _5411;
  float _5412;
  float _5413;
  float _5414;
  float _5415;
  float2 _5427;
  float _5436;
  float _5437;
  float _5438;
  float _5440;
  float _5447;
  float _5448;
  float _5449;
  float _5466;
  float _5467;
  float _5468;
  float _5469;
  float _5480;
  half _5490;
  half _5491;
  half _5492;
  float _5501;
  float _5502;
  float _5510;
  float _5534;
  float _5542;
  float _5560;
  float _5561;
  float _5562;
  float _5566;
  float _5567;
  float _5568;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5613;
  float _5614;
  float _5615;
  float _5633;
  float _5634;
  float _5635;
  float _5637;
  float _5638;
  float _5639;
  float _5640;
  float _5641;
  float _5642;
  float _5646;
  float _5647;
  float _5648;
  float _5652;
  float _5653;
  float _5654;
  float _5669;
  bool _5691;
  int _5716;
  float _5736;
  float _5740;
  float _5754;
  float _5755;
  float _5756;
  float _5761;
  float _5762;
  float _5763;
  float _5772;
  float _5776;
  float _5779;
  float _5780;
  float _5784;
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
      _322 = (half)(select(or((_118 == 24), (_118 == 29)), 0.0f, _173));
    } else {
      _319 = _205;
      _320 = _206;
      _321 = _207;
      _322 = _173;
    }
    _324 = __3__36__0__0__g_diffuseResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _328 = float(_324.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _329 = float(_324.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _330 = float(_324.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _332 = _renderParams2.y;
    _333 = (_332 > 0.0f);
    [branch]
    if (_333) {
      _336 = __3__36__0__0__g_sceneDiffuse.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _347 = (float(_336.x) + _328);
      _348 = (float(_336.y) + _329);
      _349 = (float(_336.z) + _330);
    } else {
      _347 = _328;
      _348 = _329;
      _349 = _330;
    }
    _351 = __3__36__0__0__g_specularResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    bool __defer_346_362 = false;
    if ((uint)_118 > (uint)11) {
      if (!or(((uint)_118 < (uint)21), (_118 == 107))) {
        __defer_346_362 = true;
      } else {
        _365 = true;
      }
    } else {
      if (!(_208 == 6)) {
        __defer_346_362 = true;
      } else {
        _365 = true;
      }
    }
    if (__defer_346_362) {
      _365 = (_118 == 40);
    }
    _373 = or(((uint)((int)(_118) + (int)(-27)) < (uint)2), or((_118 == 26), or(((uint)((int)(_118) + (int)(-105)) < (uint)2), _187)));
    _374 = float(_319);
    _375 = float(_320);
    _376 = float(_321);
    _378 = (_110 * 2.0f) + -1.0f;
    _380 = 1.0f - (_111 * 2.0f);
    _382 = _invViewProjRelative[0].x;
    _383 = _invViewProjRelative[1].x;
    _384 = _invViewProjRelative[2].x;
    _385 = _invViewProjRelative[3].x;
    _387 = _invViewProjRelative[0].y;
    _388 = _invViewProjRelative[1].y;
    _389 = _invViewProjRelative[2].y;
    _390 = _invViewProjRelative[3].y;
    _392 = _invViewProjRelative[0].z;
    _393 = _invViewProjRelative[1].z;
    _394 = _invViewProjRelative[2].z;
    _395 = _invViewProjRelative[3].z;
    _397 = _invViewProjRelative[0].w;
    _398 = _invViewProjRelative[1].w;
    _399 = _invViewProjRelative[2].w;
    _400 = _invViewProjRelative[3].w;
    _416 = mad(_395, _121, mad(_390, _380, (_385 * _378))) + _400;
    _417 = (mad(_392, _121, mad(_387, _380, (_382 * _378))) + _397) / _416;
    _418 = (mad(_393, _121, mad(_388, _380, (_383 * _378))) + _398) / _416;
    _419 = (mad(_394, _121, mad(_389, _380, (_384 * _378))) + _399) / _416;
    _421 = rsqrt(dot(float3(_417, _418, _419), float3(_417, _418, _419)));  // [sem: invLength]
    _422 = _421 * _417;
    _423 = _421 * _418;
    _424 = _421 * _419;
    _427 = or((_208 == 66), (_118 == 52));
    _428 = (_118 == 33);
    _430 = (_118 == 53);
    _434 = (_118 == 54);
    if (or(or(_434, or((_208 == 64), or(_430, or(_428, _427)))), or((_118 == 55), _373))) {
      _441 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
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
    bool __defer_446_466 = false;
    if (!_428) {
      if (_430) {
        if ((((int)((uint)((_449 * 255.0f) + 0.5f))) & 224) == 0) {
          _493 = 51;
          _494 = _322;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
        } else {
          __defer_446_466 = true;
        }
      } else {
        if (_434) {
          if ((((int)((uint)((_449 * 255.0f) + 0.5f))) & 127) == 0) {
            _493 = 51;
            _494 = _322;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
          } else {
            _493 = 54;
            _494 = _322;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
          }
        } else {
          _493 = _118;
          _494 = _322;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
        }
      }
    } else {
      __defer_446_466 = true;
    }
    if (__defer_446_466) {
      _469 = (uint)((_449 * 255.0f) + 0.5f);
      _471 = ((uint)((uint)(_469)) >> 5) & 7;
      if (!(_471 == 0)) {
        _478 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_471) + (int)(1)))];
        _479 = _478.x;
        _480 = _478.y;
        _484 = min((1.0f - _480), _479);
        _485 = (((float)((uint)((uint)(_469 & 31)))) * 0.032258064f);
        _486 = _480;
        _487 = _479;
      } else {
        _484 = 0.0f;
        _485 = 0.0f;
        _486 = 0.0f;
        _487 = 0.0f;
      }
      _489 = _effectiveMetallicForVelvet;
      _493 = _118;
      _494 = (half)(half(_489 * _487));
      _495 = _484;
      _496 = _485;
      _497 = _486;
      _498 = _487;
    }
    _500 = ((_493 & 126) == 66);
    _501 = (_493 == 52);
    _502 = or(_501, _500);
    bool __defer_492_568 = false;
    bool __defer_492_562 = false;
    bool __defer_492_535 = false;
    bool __defer_492_525 = false;
    if (_502) {
      _505 = _frameNumber.x;
      _508 = (float)((uint)((uint)(((int)((uint)((uint)(_505)) * (uint)(73))) & 127)));
      _511 = float(_494);
      bool __defer_503_524 = false;
      if (or(_501, (_493 == 67))) {
        if (!(_511 > (frac(frac(dot(float2(((_508 * 32.665f) + _103), ((_508 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_501) {
            _536 = 1.0f;
            __defer_492_535 = true;
          } else {
            __defer_503_524 = true;
          }
        } else {
          _937 = _511;
          _938 = 0.0h;
          _939 = _374;
          _940 = _375;
          _941 = _376;
          _942 = 51;
          _943 = 0.0f;
          _944 = 0.0f;
          _945 = 0.0f;
        }
      } else {
        __defer_503_524 = true;
      }
      if (__defer_503_524) {
        if (_500) {
          _563 = _511;
          _564 = 0.0h;
          _565 = ((_447 * 2.0f) + -1.0f);
          _566 = ((_448 * 2.0f) + -1.0f);
          _567 = ((_449 * 2.0f) + -1.0f);
          __defer_492_562 = true;
        } else {
          _526 = _511;
          _527 = 0.0h;
          __defer_492_525 = true;
        }
      }
    } else {
      _526 = 0.0f;
      _527 = _494;
      __defer_492_525 = true;
    }
    if (__defer_492_525) {
      if (_501) {
        _536 = _526;
        __defer_492_535 = true;
      } else {
        _563 = _526;
        _564 = _527;
        _565 = _374;
        _566 = _375;
        _567 = _376;
        __defer_492_562 = true;
      }
    }
    if (__defer_492_535) {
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
      __defer_492_568 = true;
    }
    if (__defer_492_562) {
      if (_502) {
        _569 = _563;
        _570 = _564;
        _571 = _565;
        _572 = _566;
        _573 = _567;
        __defer_492_568 = true;
      } else {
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
    if (__defer_492_568) {
      _575 = _renderParams.z;
      if (!or((_575 > 0.0f), _333)) {
        _582 = (half)(saturate((half)(_278 + 0.15002441h)));
      } else {
        _582 = _278;
      }
      _583 = float(_582);
      _584 = float(_305);
      _585 = float(_306);
      _586 = float(_307);
      _587 = -0.0f - _422;
      _588 = -0.0f - _423;
      _589 = -0.0f - _424;
      _591 = _bevelParams.y;
      if (_501) {
        _595 = _globalLightParams.z;
        _599 = _globalLightParams.w;
        _604 = (((asfloat(_595) * _583) + _591) + (asfloat(_599) * float(_277)));
      } else {
        _604 = _591;
      }
      _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
      _609 = _587 - (_605 * _571);
      _610 = _588 - (_605 * _572);
      _611 = _589 - (_605 * _573);
      _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
      _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
      _622 = _debugNormal.y;
      _624 = _583 * _583;
      _626 = _variableRateShadingParams.z;
      _628 = saturate(_626 * _624);  // [sem: expr_sat]
      _629 = _variableRateShadingParams.w;
      _631 = saturate(_629 * _624);  // [sem: expr_sat]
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
      _681 = _638 - (_622 * _604);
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
      _744 = min(0.99f, _733.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _745 = min(0.99f, _736.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _746 = min(0.99f, _739.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _747 = min(0.99f, _733.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _748 = min(0.99f, _736.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _749 = min(0.99f, _739.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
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
    _952 = -0.0f - min(0.0f, (-0.0f - _347));
    _953 = -0.0f - min(0.0f, (-0.0f - _348));
    _954 = -0.0f - min(0.0f, (-0.0f - _349));
    _956 = __3__36__0__0__g_sceneAO.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_936_966 = false;
    if ((uint)_942 > (uint)11) {
      _964 = ((uint)_942 < (uint)19);
      if (!((uint)_942 < (uint)20)) {
        _967 = _964;
        __defer_936_966 = true;
      } else {
        _970 = _964;
        _971 = true;
      }
    } else {
      if (!((uint)_942 > (uint)10)) {
        _967 = false;
        __defer_936_966 = true;
      } else {
        _970 = false;
        _971 = true;
      }
    }
    if (__defer_936_966) {
      _970 = _967;
      _971 = (_942 == 107);
    }
    _976 = (_942 == 65);
    _977 = or(_976, or(_970, or((_942 == 96), _971)));
    _980 = select(_977, float(_938), 0.0f);
    _982 = ((uint)(_942 & 24) > (uint)23);
    if (_982) {
      _984 = (_942 == 29);
      if (_984) {
        _989 = float(saturate(_278));
      } else {
        _989 = 0.0f;
      }
      _991 = (uint)((half)(_277 * 255.0h));
      if (_186) {
        _1000 = select(((_991 & 128) != 0), 1.0f, 0.0f);
        _1001 = (((float)((uint)((uint)(_991 & 127)))) * 0.007874016f);
      } else {
        _1000 = 0.0f;
        _1001 = 0.0f;
      }
      _1002 = half(_1001);
      _1006 = (_1002 > 0.99902344h);
      _1011 = _1002;
      _1012 = (half)(select(or((_942 == 24), _984), 0.010002136f, _278));
      _1013 = (half)(select(_1006, 1.0f, _305));
      _1014 = (half)(select(_1006, 1.0f, _306));
      _1015 = (half)(select(_1006, 1.0f, _307));
      _1016 = _1000;
      _1017 = _989;
    } else {
      _1011 = (half)(select(_977, 0.0f, _938));
      _1012 = _278;
      _1013 = _305;
      _1014 = _306;
      _1015 = _307;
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_118 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1013), float(_1014), float(_1015));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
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
    _1020 = (_942 == 52);
    _1021 = or(_1020, _1019);
    _1022 = -0.0f - _422;
    _1023 = -0.0f - _423;
    _1024 = -0.0f - _424;
    _1025 = dot(float3(_1022, _1023, _1024), float3(_374, _375, _376));
    if (_1021) {
      _1029 = abs(_1025);
    } else {
      _1029 = _1025;
    }
    _1030 = saturate(_1029);  // [sem: _1029_sat]
    _1031 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1032 = (_1031 == 0);
    if (_1032) {
      bool __defer_1033_1049 = false;
      if ((uint)_118 > (uint)50) {
        if (!or(((_116.x & 125) == 105), ((uint)_118 < (uint)68))) {
          __defer_1033_1049 = true;
        } else {
          _1052 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1033_1049 = true;
            } else {
              _1052 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1033_1049 = true;
            } else {
              _1052 = true;
            }
          }
        } else {
          __defer_1033_1049 = true;
        }
      }
      if (__defer_1033_1049) {
        _1052 = (_118 == 98);
      }
    } else {
      _1052 = true;
    }
    [branch]
    if (_982) {
      _1061 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1061 = _113.x;
    }
    _1063 = _projToPrevProj[0].x;
    _1064 = _projToPrevProj[1].x;
    _1065 = _projToPrevProj[3].x;
    _1067 = _projToPrevProj[0].y;
    _1068 = _projToPrevProj[1].y;
    _1069 = _projToPrevProj[3].y;
    _1071 = _projToPrevProj[0].z;
    _1072 = _projToPrevProj[1].z;
    _1073 = _projToPrevProj[3].z;
    _1075 = _projToPrevProj[0].w;
    _1076 = _projToPrevProj[1].w;
    _1077 = _projToPrevProj[3].w;
    _1089 = mad(_1073, _1061, mad(_1069, _380, (_1065 * _378))) + _1077;
    if (_1052) {
      _1096 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1102 = (_1096.x * 2.0f);
      _1103 = (_1096.y * 2.0f);
    } else {
      _1102 = (((mad(_1071, _1061, mad(_1067, _380, (_1063 * _378))) + _1075) / _1089) - _378);
      _1103 = (((mad(_1072, _1061, mad(_1068, _380, (_1064 * _378))) + _1076) / _1089) - _380);
    }
    _1105 = _nearFarProj.x;
    _1107 = _1105 / max(1e-07f, _1061);
    _1110 = (_1102 * 0.5f) + _110;
    _1111 = _111 - (_1103 * 0.5f);
    _1119 = select(or(or((_1110 < 0.0f), (_1110 > 1.0f)), or((_1111 < 0.0f), (_1111 > 1.0f))), 1.0f, 0.0f);
    _1121 = _bufferSizeAndInvSize.x;
    _1122 = _bufferSizeAndInvSize.y;
    _1125 = (_1121 * _1110) + -0.5f;
    _1126 = (_1122 * _1111) + -0.5f;
    _1129 = (int)(floor(_1125));
    _1130 = (int)(floor(_1126));
    _1131 = (float)((int)(_1129));
    _1132 = (float)((int)(_1130));
    _1135 = _bufferSizeAndInvSize.z;
    _1136 = _bufferSizeAndInvSize.w;
    _1137 = (_1131 + 0.5f) * _1135;
    _1138 = (_1132 + 0.5f) * _1136;
    _1141 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1137, _1138));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1164 = mad(((uint)((uint)(_1141.w)) >> 24), 16777216, mad(((uint)((uint)(_1141.z)) >> 24), 65536, mad(((uint)((uint)(_1141.y)) >> 24), 256, ((uint)((uint)(_1141.x)) >> 24))));
    if (_1032) {
      bool __defer_1165_1183 = false;
      if ((uint)_118 > (uint)50) {
        if (!or((_118 == 98), or(((_116.x & 125) == 105), ((uint)_118 < (uint)68)))) {
          __defer_1165_1183 = true;
        } else {
          _1194 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1165_1183 = true;
            } else {
              _1194 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1165_1183 = true;
            } else {
              _1194 = 0.0f;
            }
          }
        } else {
          __defer_1165_1183 = true;
        }
      }
      if (__defer_1165_1183) {
        _1185 = _diffViewPosAccurate.x;
        _1186 = _diffViewPosAccurate.y;
        _1187 = _diffViewPosAccurate.z;
        _1189 = _viewDir.x;
        _1190 = _viewDir.y;
        _1191 = _viewDir.z;
        _1194 = dot(float3(_1189, _1190, _1191), float3(_1185, _1186, _1187));
      }
    } else {
      _1194 = 0.0f;
    }
    _1200 = _screenPercentage.x;
    _1201 = _screenPercentage.y;
    _1202 = _1200 * 2.0f;
    _1203 = _1202 * abs(_110 + -0.5f);
    _1204 = _1201 * 2.0f;
    _1205 = _1204 * abs(_111 + -0.5f);
    _1209 = sqrt(dot(float2(_1203, _1205), float2(_1203, _1205)) + 1.0f) * _1107;
    _1226 = _1202 * abs(_1110 + -0.5f);
    _1227 = _1204 * abs(_1111 + -0.5f);
    _1230 = sqrt(dot(float2(_1226, _1227), float2(_1226, _1227)) + 1.0f);
    _1245 = or(_365, ((uint)((int)(_942) + (int)(-97)) < (uint)2));
    _1247 = _1107 * _1107;
    _1249 = (_1247 * select(_1245, 0.5f, 0.2f)) + 1.0f;
    _1253 = ((uint)((int)(_942) + (int)(-51)) < (uint)17);
    if (_1253) {
      _1256 = _diffViewPosAccurate.x;
      _1257 = _diffViewPosAccurate.y;
      _1258 = _diffViewPosAccurate.z;
      _1272 = (1000.0f - (saturate((float)((bool)((sqrt(((_1256 * _1256) + (_1257 * _1257)) + (_1258 * _1258)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1272 = 50.0f;
    }
    _1278 = _temporalReprojectionParams.y;
    _1280 = select(_1253, 0.0f, ((max(0.0f, (_1107 + -1.0f)) * 0.1f) * _1278));
    _1285 = max(0.0f, (abs(_1209 - (_1230 * ((_1105 / max(1e-07f, (((float)((uint)((uint)(_1141.x & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
    _1286 = max(0.0f, (abs(_1209 - (_1230 * ((_1105 / max(1e-07f, (((float)((uint)((uint)(_1141.y & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
    _1287 = max(0.0f, (abs(_1209 - (_1230 * ((_1105 / max(1e-07f, (((float)((uint)((uint)(_1141.z & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
    _1288 = max(0.0f, (abs(_1209 - (_1230 * ((_1105 / max(1e-07f, (((float)((uint)((uint)(_1141.w & 16777215)))) * 5.960465e-08f))) - _1194))) - _1280));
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
      _1337 = ((uint)((int)(_1312) + (int)(-51)) < (uint)17);
      _1339 = ((uint)((uint)(_1164)) >> 8) & 127;
      _1341 = ((uint)((int)(_1339) + (int)(-51)) < (uint)17);
      _1343 = ((uint)((uint)(_1164)) >> 16) & 127;
      _1345 = ((uint)((int)(_1343) + (int)(-51)) < (uint)17);
      _1347 = ((uint)((uint)(_1164)) >> 24) & 127;
      _1349 = ((uint)((int)(_1347) + (int)(-51)) < (uint)17);
      _1362 = ((uint)((int)(_118) + (int)(-51)) < (uint)17);
      _1364 = or((_1031 != 0), _1362);
      _1373 = (_942 == 6);
      _1395 = ((uint)((int)(_942) + (int)(-105)) < (uint)3);
      _1453 = (_1307 * ((float)((bool)(and(or(_427, and((_1312 != 52), ((_1164 & 126) != 66))), (!or((_1364 ^ or(((_1164 & 128) != 0), _1337)), or((_1373 ^ (_1312 == 6)), or((_1362 ^ _1337), (_1395 ^ or((_1312 == 107), ((uint)((int)(_1312) + (int)(-105)) < (uint)2))))))))))));
      _1454 = (_1308 * ((float)((bool)(and(or(_427, and((_1313 != 13312), ((_1164 & 32256) != 16896))), (!or((_1364 ^ or(((_1164 & 32768) != 0), _1341)), or((_1373 ^ (_1313 == 1536)), or((_1362 ^ _1341), (_1395 ^ or(((_1164 & 32000) == 26880), (_1313 == 27136))))))))))));
      _1455 = (_1309 * ((float)((bool)(and(or(_427, and((_1314 != 3407872), ((_1164 & 8257536) != 4325376))), (!or((_1364 ^ or(((_1164 & 8388608) != 0), _1345)), or((_1373 ^ (_1314 == 393216)), or((_1362 ^ _1345), (_1395 ^ or(((_1164 & 8192000) == 6881280), (_1314 == 6946816))))))))))));
      _1456 = (_1310 * ((float)((bool)(and(or(_427, and((_1315 != 872415232), ((_1164 & 2113929216) != 1107296256))), (!or((_1364 ^ or(((int)_1164 < (int)0), _1349)), or((_1373 ^ (_1315 == 100663296)), or((_1362 ^ _1349), (_1395 ^ or(((_1164 & 2097152000) == 1761607680), (_1315 == 1778384896))))))))))));
      _1457 = ((int)(uint)((int)(or(or((_1315 == 671088640), ((uint)((int)(_1347) + (int)(-12)) < (uint)9)), or(or((_1314 == 2621440), ((uint)((int)(_1343) + (int)(-12)) < (uint)9)), or(or((_1312 == 40), ((uint)((int)(_1312) + (int)(-12)) < (uint)9)), or((_1313 == 10240), ((uint)((int)(_1339) + (int)(-12)) < (uint)9))))))));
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
    _1487 = saturate(dot(float3(_374, _375, _376), float3((_1482 * _1478), (_1482 * _1479), (_1482 * _1480))));  // [sem: expr_sat]
    _1502 = min(1.0f, ((((float)((uint)((uint)(_1459.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1503 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1504 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1506 = rsqrt(dot(float3(_1502, _1503, _1504), float3(_1502, _1503, _1504)));  // [sem: invLength]
    _1511 = saturate(dot(float3(_374, _375, _376), float3((_1506 * _1502), (_1506 * _1503), (_1506 * _1504))));  // [sem: expr_sat]
    _1526 = min(1.0f, ((((float)((uint)((uint)(_1459.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1527 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1528 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1530 = rsqrt(dot(float3(_1526, _1527, _1528), float3(_1526, _1527, _1528)));  // [sem: invLength]
    _1535 = saturate(dot(float3(_374, _375, _376), float3((_1530 * _1526), (_1530 * _1527), (_1530 * _1528))));  // [sem: expr_sat]
    _1550 = min(1.0f, ((((float)((uint)((uint)(_1459.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1551 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1552 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1459.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1554 = rsqrt(dot(float3(_1550, _1551, _1552), float3(_1550, _1551, _1552)));  // [sem: invLength]
    _1559 = saturate(dot(float3(_374, _375, _376), float3((_1554 * _1550), (_1554 * _1551), (_1554 * _1552))));  // [sem: expr_sat]
    _1562 = select(or(_1020, or(_1019, _1245)), 0.01f, 1.0f);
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
      _1610 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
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
    _1623 = _temporalReprojectionParams.w;
    _1625 = _environmentLightingHistory[1].w;
    _1628 = _renderParams.y;
    _1631 = saturate(max(_1620, ((_1625 + _1623) + _1628)));  // [sem: expr_sat]
    _1632 = (uint)((uint)(_1130)) + (uint)(1);
    _1634 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1129, _1632, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1639 = (uint)((uint)(_1129)) + (uint)(1);
    _1640 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1639, _1632, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1645 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1639, _1130, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1650 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1129, _1130, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1655 = dot(float4(_1595, _1596, _1597, _1598), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1664 = saturate(dot(float4(_1595, _1596, _1597, _1598), float4(float(_1634.w), float(_1640.w), float(_1645.w), float(_1650.w))) * (1.0f / max(1.0f, _1655)));
    _1669 = sqrt((_1103 * _1103) + (_1102 * _1102)) * 50.0f;
    if (_1253) {
      _1678 = saturate(1.0f - _1669);  // [sem: expr_sat]
    } else {
      _1678 = (1.0f - (saturate(_1669) * 0.5f));  // [sem: expr_sat]
    }
    _1680 = _bufferSizeAndInvSize.w;
    _1682 = max(1.0f, (_1680 * 2160.0f));
    _1683 = (_942 == 24);
    _1684 = select(_1683, 1.0f, _1664);
    _1687 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1692 = saturate(_1687.w);  // [sem: expr_sat]
    _1694 = 1.0f / max(1e-06f, _1655);
    _1696 = _1694 * _1595;
    _1697 = _1694 * _1596;
    _1698 = _1694 * _1597;
    _1699 = _1694 * _1598;
    if (!((_1694 * _1655) == 0.0f)) {
      _1712 = _renderParams.z;
      // [sem: expr_sat]
      _1717 = saturate(saturate(max(_1631, (1.0f / ((min(31.0f, ((_1678 * 15.0f) * _1682)) * saturate((_1684 * _1684) * 4.0f)) + 1.0f))) + _1712));
    } else {
      _1717 = 1.0f;  // [sem: expr_sat]
    }
    _1758 = _exposure4.x;
    _1759 = 1.0f / _1758;
    _1760 = _exposure4.y;
    _1776 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1699 * float(_1650.x)) + ((_1698 * float(_1645.x)) + ((_1696 * float(_1634.x)) + (_1697 * float(_1640.x))))))) * _1760)))));
    _1777 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1699 * float(_1650.y)) + ((_1698 * float(_1645.y)) + ((_1696 * float(_1634.y)) + (_1697 * float(_1640.y))))))) * _1760)))));
    _1778 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1699 * float(_1650.z)) + ((_1698 * float(_1645.z)) + ((_1696 * float(_1634.z)) + (_1697 * float(_1640.z))))))) * _1760)))));
    bool __defer_1716_1808 = false;
    bool __defer_1716_1803 = false;
    if (_1628 == 0.0f) {
      if (_1019) {
        _1809 = _1776;
        _1810 = _1777;
        _1811 = _1778;
        _1812 = _1717;
        __defer_1716_1808 = true;
      } else {
        if (!_1020) {
          _1783 = dot(float3(_1776, _1777, _1778), float3(0.212671f, 0.71516f, 0.072169f));
          _1799 = ((min(_1783, _1687.y) / max(1e-06f, _1783)) * _1692) + saturate(1.0f - _1692);
          _1804 = saturate(((_1692 * 0.5f) * saturate(((_1687.x - _1783) * 2.0f) / max(1e-06f, _1687.x))) + _1717);  // [sem: expr_sat]
          _1805 = (_1799 * _1776);
          _1806 = (_1799 * _1777);
          _1807 = (_1799 * _1778);
        } else {
          _1804 = _1717;  // [sem: expr_sat]
          _1805 = _1776;
          _1806 = _1777;
          _1807 = _1778;
        }
        __defer_1716_1803 = true;
      }
    } else {
      _1804 = _1717;  // [sem: expr_sat]
      _1805 = _1776;
      _1806 = _1777;
      _1807 = _1778;
      __defer_1716_1803 = true;
    }
    if (__defer_1716_1803) {
      if (!_1683) {
        _1809 = _1805;
        _1810 = _1806;
        _1811 = _1807;
        _1812 = _1804;
        __defer_1716_1808 = true;
      } else {
        _1816 = _1805;
        _1817 = _1806;
        _1818 = _1807;
        _1819 = _1804;
        _1820 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1716_1808) {
      _1816 = _1809;
      _1817 = _1810;
      _1818 = _1811;
      _1819 = _1812;
      _1820 = saturate(_1664 + 0.0625f);  // [sem: expr_sat]
    }
    _1827 = (_1819 * (_952 - _1816)) + _1816;
    _1828 = (_1819 * (_953 - _1817)) + _1817;
    _1829 = (_1819 * (_954 - _1818)) + _1818;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_1827)), (half)(half(_1828)), (half)(half(_1829)), (half)(half(_1820)));
    _1837 = float(_1013);
    _1838 = float(_1014);
    _1839 = float(_1015);
    if ((_942 & -5) == 51) {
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
    _1877 = or((_942 == 98), (_1018 == 96));
    if (!_1877) {
      bool __branch_chain_1878;
      if ((uint)((int)(_942) + (int)(-105)) < (uint)2) {
        _1885 = _186;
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
        _1887 = or((_942 == 107), _1885);
        _1890 = select(_1887, 0.0f, _1011);
        if (or(_1887, (!_976))) {
          bool __defer_1891_1910 = false;
          if (!(_942 == 33)) {
            if (_942 == 53) {
              if (!((((int)((uint)((_449 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1891_1910 = true;
              } else {
                _1928 = _1890;
                _1929 = 51;
                _1930 = 0.0f;
                _1931 = 0.0f;
                _1932 = 0.0f;
              }
            } else {
              if (_942 == 54) {
                _1928 = _1890;
                _1929 = select(((((int)((uint)((_449 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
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
            __defer_1891_1910 = true;
          }
          if (__defer_1891_1910) {
            _1913 = (uint)((_449 * 255.0f) + 0.5f);
            _1915 = ((uint)((uint)(_1913)) >> 5) & 7;
            if (!(_1915 == 0)) {
              _1922 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1915) + (int)(1)))];
              _1923 = _1922.x;
              _1924 = _1922.y;
              _1928 = _1890;
              _1929 = _942;
              _1930 = min((1.0f - _1924), _1923);
              _1931 = (((float)((uint)((uint)(_1913 & 31)))) * 0.032258064f);
              _1932 = _1923;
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
    _1938 = (_419 * _419) + (_417 * _417);
    _1941 = sqrt(_1938 + (_418 * _418)) * 2.0f;
    [branch]
    if (_1012 < 0.099975586h) {
      _1950 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _1950 = min(1000.0f, _1941);
    }
    _1953 = _nearFarProj.x;
    _1954 = _1953 / (_1950 + _122);
    _1956 = _projToPrevProj[0].x;
    _1957 = _projToPrevProj[1].x;
    _1958 = _projToPrevProj[3].x;
    _1960 = _projToPrevProj[0].y;
    _1961 = _projToPrevProj[1].y;
    _1962 = _projToPrevProj[3].y;
    _1964 = _projToPrevProj[0].z;
    _1965 = _projToPrevProj[1].z;
    _1966 = _projToPrevProj[3].z;
    _1968 = _projToPrevProj[0].w;
    _1969 = _projToPrevProj[1].w;
    _1970 = _projToPrevProj[3].w;
    _1972 = mad(_1960, _380, (_1956 * _378));
    _1976 = mad(_1961, _380, (_1957 * _378));
    _1980 = mad(_1962, _380, (_1958 * _378));
    _1982 = mad(_1966, _1954, _1980) + _1970;
    _1990 = mad(_1966, _113.x, _1980) + _1970;
    _1991 = (mad(_1964, _113.x, _1972) + _1968) / _1990;
    _1992 = (mad(_1965, _113.x, _1976) + _1969) / _1990;
    _1993 = _1991 - _378;
    _1994 = _1992 - _380;
    _1995 = ((mad(_1964, _1954, _1972) + _1968) / _1982) - _1991;
    _1996 = ((mad(_1965, _1954, _1976) + _1969) / _1982) - _1992;
    _2003 = _renderParams.y;
    _2005 = _1929 & -2;
    _2008 = (_1929 == 29);
    _2010 = select(or(_2008, or((_2005 == 24), (_2003 > 0.0f))), 1.0f, _1867);
    _2011 = _2010 * _351.x;
    _2012 = _2010 * _351.y;
    _2013 = _2010 * _351.z;
    _2014 = float(_1928);
    _2016 = _cavityParams.y;
    _2019 = min(max((_2016 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2045 = saturate(saturate(1.0f - (((_2014 * _122) / max(0.001f, _1030)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2019 * 0.075f)) + max(0.02f, _1933)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2014) * 0.75f)));
    if (_1929 == 64) {
      _2054 = ((saturate(_122 * 0.25f) * (_2045 + -0.39990234f)) + 0.39990234f);
    } else {
      _2054 = _2045;
    }
    _2056 = (_2019 * 16.0f) + 16.0f;
    _2062 = select((_2019 > 1.0f), 0.0f, saturate((1.0f / _2056) * (_122 - _2056)));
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
    _2079 = _lightingParams.y;
    _2083 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2087 = saturate(1.0f - (select((_2079 == 0.0f), 0.0f, _2077) * _2083)) * saturate(sqrt((_1996 * _1996) + (_1995 * _1995)));
    bool __defer_2076_2098 = false;
    if ((uint)_1929 > (uint)50) {
      if ((uint)_1929 < (uint)68) {
        if (or((_1929 == 52), (_2005 == 66))) {
          __defer_2076_2098 = true;
        } else {
          _2101 = _1934;
        }
      } else {
        _2101 = _1934;
      }
    } else {
      if (_2005 == 66) {
        __defer_2076_2098 = true;
      } else {
        _2101 = _1934;
      }
    }
    if (__defer_2076_2098) {
      _2101 = max(0.9f, _1934);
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
    if (or(((uint)((int)((uint)((uint)(_1929)) + (uint)(-12))) < (uint)9), or((_1457 != 0), (_1929 == 40)))) {
      _2207 = ((saturate(_122 * 0.005f) * (_2193 + -1.0f)) + 1.0f);
      _2208 = false;
      _2209 = max(0.25f, _2159);
    } else {
      _2207 = _2193;
      _2208 = true;
      _2209 = _2159;
    }
    _2210 = _1102 - _1993;
    _2211 = _1103 - _1994;
    _2213 = ((uint)((int)((uint)((uint)(_1929)) + (uint)(-51))) < (uint)17);
    if (or(_2213, and(_1052, _2208))) {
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
    _2245 = _renderParams.z;
    if (_2245 > 0.0f) {
      _2252 = saturate((_2087 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2252 = 0.0f;  // [sem: expr_sat]
    }
    _2253 = max(max(saturate(_1631), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2235, ((_2209 * _2207) * _2226)) + 1.0f)))))), _2252);
    _2255 = ((uint)(_1929 & 24) > (uint)23);
    [branch]
    if (_2255) {
      _2262 = _bufferSizeAndInvSize.x;
      _2263 = _bufferSizeAndInvSize.y;
      _2266 = (_2262 * ((_1993 * 0.5f) + _110)) + -0.5f;
      _2267 = (_2263 * (_111 - (_1994 * 0.5f))) + -0.5f;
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
        _2284 = _bufferSizeAndInvSize.w;
        _2287 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2303 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2272 + 0.5f) * _2287), ((_2273 + 0.5f) * _2284)));
        _2310 = mad(_2303.w, 16777216, mad(_2303.z, 65536, mad(_2303.y, 256, _2303.x)));
        // [sem: expr_sat]
        _2339 = saturate(((float)((bool)(and(((uint)(_2310 & 24) > (uint)23), ((_2310 & 127) != 24))))) * saturate((_2136 * _1453) * _2280));
        // [sem: expr_sat]
        _2340 = saturate(((float)((bool)(and(((uint)(_2310 & 6144) > (uint)5888), ((_2310 & 32512) != 6144))))) * saturate((_2137 * _1454) * _2281));
        // [sem: expr_sat]
        _2341 = saturate(((float)((bool)(and(((uint)(_2310 & 1572864) > (uint)1507328), ((_2310 & 8323072) != 1572864))))) * saturate((_2138 * _1455) * _2279));
        // [sem: expr_sat]
        _2342 = saturate(((float)((bool)(and(((uint)(_2310 & 402653184) > (uint)385875968), ((_2310 & 2130706432) != 402653184))))) * saturate((_2139 * _1456) * _2278));
        _2367 = max(saturate(min(max(((_1017 / (((_122 * _122) * 0.005f) + 1.0f)) + (_2087 * 500.0f)), 0.03125f), 0.5f) + _2253), saturate(1.0f - dot(float4(_2339, _2340, _2341, _2342), float4(1.0f, 1.0f, 1.0f, 1.0f))));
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
    _2376 = __3__36__0__0__g_specularResultPrev.Load(int3(_2368, _2374, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2382 = ((float)((bool)(!(_2255 ^ ((half)(_2376.w) < 0.0h))))) * _2370;
    _2383 = (uint)((uint)(_2368)) + (uint)(1);
    _2384 = __3__36__0__0__g_specularResultPrev.Load(int3(_2383, _2374, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2390 = ((float)((bool)(!(_2255 ^ ((half)(_2384.w) < 0.0h))))) * _2371;
    _2391 = __3__36__0__0__g_specularResultPrev.Load(int3(_2383, _2369, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2397 = ((float)((bool)(!(_2255 ^ ((half)(_2391.w) < 0.0h))))) * _2372;
    _2398 = __3__36__0__0__g_specularResultPrev.Load(int3(_2368, _2369, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2404 = ((float)((bool)(!(_2255 ^ ((half)(_2398.w) < 0.0h))))) * _2373;
    _2473 = 1.0f / max(((_2083 * 0.000999f) + 1e-06f), dot(float4(_2382, _2390, _2397, _2404), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2475 = -0.0f - (min(0.0f, (-0.0f - ((((_2382 * float(_2376.x)) + (_2390 * float(_2384.x))) + (_2397 * float(_2391.x))) + (_2404 * float(_2398.x))))) * _2473);
    _2477 = -0.0f - (min(0.0f, (-0.0f - ((((_2382 * float(_2376.y)) + (_2390 * float(_2384.y))) + (_2397 * float(_2391.y))) + (_2404 * float(_2398.y))))) * _2473);
    _2479 = -0.0f - (min(0.0f, (-0.0f - ((((_2382 * float(_2376.z)) + (_2390 * float(_2384.z))) + (_2397 * float(_2391.z))) + (_2404 * float(_2398.z))))) * _2473);
    _2480 = _2473 * min(0.0f, (-0.0f - ((((_2382 * float(_2376.w)) + (_2390 * float(_2384.w))) + (_2397 * float(_2391.w))) + (_2404 * float(_2398.w)))));
    _2489 = max(_2367, select(_2213, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1867) - _1873) * 2.0f))) * 0.25f)));
    if (and((_1929 != 52), and((_2005 != 66), (_2003 == 0.0f)))) {
      _2496 = dot(float3(_2475, _2477, _2479), float3(0.212671f, 0.71516f, 0.072169f));
      _2497 = dot(float3(_2011, _2012, _2013), float3(0.212671f, 0.71516f, 0.072169f));
      _2499 = 1.0f / max(1e-06f, _2497);
      _2506 = ((min(_2496, _1687.z) / max(1e-09f, _2496)) * _1692) + saturate(1.0f - _1692);
      _2538 = max(max(max(_2489, ((_1692 * 0.5f) * saturate((((_1933 * 1000.0f) * _2087) * ((float(1.0h / ((half)(8.0h - ((half)(_1012 * 7.0h))))) * _1687.z) - _2496)) / max(1e-06f, _1687.z)))), (saturate(((_2496 - _2497) * _2087) * _2499) * 0.875f)), (saturate((_2496 - (_2497 * 4.0f)) * _2499) * 0.25f));
      _2539 = (_2506 * _2475);
      _2540 = (_2506 * _2477);
      _2541 = (_2506 * _2479);
    } else {
      _2538 = _2489;
      _2539 = _2475;
      _2540 = _2477;
      _2541 = _2479;
    }
    _2544 = _temporalReprojectionParams.w;
    _2546 = _environmentLightingHistory[1].w;
    _2549 = saturate(max(min(0.875f, _2538), (_2546 + _2544)));  // [sem: expr_sat]
    _2550 = _2539 * _1760;
    _2551 = _2540 * _1760;
    _2552 = _2541 * _1760;
    _2565 = ((max(0.001f, _1873) + _2480) * _2549) - _2480;
    _2575 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2549 * (_2011 - _2550)) + _2550))));
    _2576 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2549 * (_2012 - _2551)) + _2551))));
    _2577 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2549 * (_2013 - _2552)) + _2552))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_2575)), (half)(half(_2576)), (half)(half(_2577)), (half)(half(select(_2255, (-0.0f - _2565), _2565))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2209 * 0.984375f) + 0.015625f);
    _2589 = select(_2255, 0.0f, _2565);
    _2594 = float(half(lerp(_2589, 1.0f, _1933)));
    _2595 = (_2005 == 64);
    _2597 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_2595)) & _2597) == 0) {
      _2614 = saturate(exp2((_2594 * _2594) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2604 = _cavityParams.z;
      _2614 = select((_2604 > 0.0f), select(_187, 0.0f, _448), 1.0f);  // [sem: expr_sat]
    }
    _2616 = _cavityParams.x;
    _2617 = (_2616 == 0.0f);
    _2618 = select(_2617, 1.0f, _2614);
    _2619 = float(_205);
    _2620 = float(_206);
    _2621 = float(_207);
    if (_2595) {
      _2627 = (_2618 * _1863);
      _2628 = (_2618 * _1864);
      _2629 = (_2618 * _1865);
    } else {
      _2627 = _1863;
      _2628 = _1864;
      _2629 = _1865;
    }
    _2631 = _1837 * 0.875f;
    _2632 = _1838 * 0.875f;
    _2633 = _1839 * 0.875f;
    bool __defer_2626_2747 = false;
    if (!(_1929 == 37)) {
      _2635 = (_1929 == 54);
      _2636 = select(_2635, _2631, _2627);
      _2637 = select(_2635, _2632, _2628);
      _2638 = select(_2635, _2633, _2629);
      if (or((_1929 == 52), (_2005 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _2653 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_939, _940, _941), float3(_422, _423, _424)))))), (1.0f - max(0.75f, (_2594 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2659 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2594)), 0.0f);
        _2666 = ((_2659.x - _2653.x) * _937) + _2653.x;
        _2667 = ((_2659.y - _2653.y) * _937) + _2653.y;
        _2669 = (_2666 * 0.01f) + _2667;
        _2836 = _2666;
        _2837 = _2667;
        _2838 = _2669;
        _2839 = _2669;
        _2840 = _2669;
      } else {
        if ((uint)((int)((uint)((uint)(_1929)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2620) > 0.99f)) {
            _2677 = -0.0f - _2621;
            _2679 = rsqrt(dot(float3(_2677, 0.0f, _2619), float3(_2677, 0.0f, _2619)));  // [sem: invLength]
            _2683 = (_2679 * _2677);
            _2684 = (_2679 * _2619);
          } else {
            _2683 = 1.0f;
            _2684 = 0.0f;
          }
          _2686 = -0.0f - (_2620 * _2684);
          _2689 = (_2684 * _2619) - (_2683 * _2621);
          _2690 = _2683 * _2620;
          _2692 = rsqrt(dot(float3(_2686, _2689, _2690), float3(_2686, _2689, _2690)));  // [sem: invLength]
          _2697 = _viewPos.x;
          _2698 = _viewPos.y;
          _2699 = _viewPos.z;
          _2700 = _2697 + _417;
          _2701 = _2698 + _418;
          _2702 = _2699 + _419;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _2707 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2683, 0.0f, _2684), float3(_2700, _2701, _2702)), dot(float3((_2692 * _2686), (_2689 * _2692), (_2692 * _2690)), float3(_2700, _2701, _2702))), 0.0f);
          _2711 = _2707.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2712 = _2707.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2713 = _2707.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2715 = rsqrt(dot(float3(_2711, _2712, _2713), float3(_2711, _2712, _2713)));  // [sem: invLength]
          _2719 = (_2711 * _2715) + _374;
          _2720 = (_2712 * _2715) + _375;
          _2721 = (_2713 * _2715) + _376;
          _2723 = rsqrt(dot(float3(_2719, _2720, _2721), float3(_2719, _2720, _2721)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2736 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2594)), 0.0f);
          _2743 = _2736.y + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3((_2719 * _2723), (_2720 * _2723), (_2721 * _2723))))) * 32.0f) * 2.5f);
          _2836 = _2736.x;
          _2837 = _2736.y;
          _2838 = (_2743 + (_2736.x * _2636));
          _2839 = (_2743 + (_2736.x * _2637));
          _2840 = (_2743 + (_2736.x * _2638));
        } else {
          _2748 = _2636;
          _2749 = _2637;
          _2750 = _2638;
          __defer_2626_2747 = true;
        }
      }
    } else {
      _2748 = _2631;
      _2749 = _2632;
      _2750 = _2633;
      __defer_2626_2747 = true;
    }
    if (__defer_2626_2747) {
      bool __defer_2747_2818 = false;
      if (_2595) {
        if (_1929 == 65) {
          _2819 = _2748;
          _2820 = _2749;
          _2821 = _2750;
          __defer_2747_2818 = true;
        } else {
          _2756 = min(0.99f, _1030);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2761 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2756, saturate(1.0f - (_2594 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _2766 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2756, saturate(1.0f - (_2594 * 0.47998047f))), 0.0f);
          _2770 = (_2766.x + _2761.x) * 0.5f;
          _2772 = (_2766.y + _2761.y) * 0.5f;
          _2836 = _2770;
          _2837 = _2772;
          _2838 = ((_2770 * _2748) + _2772);
          _2839 = ((_2770 * _2749) + _2772);
          _2840 = ((_2770 * _2750) + _2772);
        }
      } else {
        if (or((_1929 == 33), (_1929 == 53))) {
          _2789 = max(dot(float3(_1837, _1838, _1839), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2793 = sqrt(_1837) - _2789;
          _2794 = sqrt(_1838) - _2789;
          _2795 = sqrt(_1839) - _2789;
          _2802 = saturate(1.0f - (pow(_1030, 4.0f)));  // [sem: expr_sat]
          _2819 = ((((_2793 * _1930) + _2789) + (_2802 * (_2793 * (_1932 - _1930)))) * _1931);
          _2820 = ((((_2794 * _1930) + _2789) + ((_2794 * (_1932 - _1930)) * _2802)) * _1931);
          _2821 = ((((_2795 * _1930) + _2789) + ((_2795 * (_1932 - _1930)) * _2802)) * _1931);
        } else {
          _2819 = _2748;
          _2820 = _2749;
          _2821 = _2750;
        }
        __defer_2747_2818 = true;
      }
      if (__defer_2747_2818) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _2826 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1030), (1.0f - _2594)), 0.0f);
        _2836 = _2826.x;
        _2837 = _2826.y;
        _2838 = ((_2826.x * _2819) + _2826.y);
        _2839 = ((_2826.x * _2820) + _2826.y);
        _2840 = ((_2826.x * _2821) + _2826.y);
      }
    }
    _2843 = select(or(_2595, _2255), 1.0f, _2618) * _1759;
    _2845 = (_2838 * _2575) * _2843;
    _2847 = (_2839 * _2576) * _2843;
    _2849 = (_2840 * _2577) * _2843;
    _2850 = _1827 * _1759;
    _2851 = _1828 * _1759;
    _2852 = _1829 * _1759;
    bool __defer_2835_3110 = false;
    if (or(_1253, _982)) {
      _3111 = _1011;
      _3112 = _1012;
      _3113 = _1013;
      _3114 = _1014;
      _3115 = _1015;
      _3116 = _2589;
      __defer_2835_3110 = true;
    } else {
      if (!or((_942 == 6), or((_1018 == 106), or(((uint)((int)(_942) + (int)(-27)) < (uint)2), or((_942 == 105), (_942 == 26)))))) {
        if (!(_942 == 7)) {
          _2873 = exp2(log2(_2589) * (saturate(_122 * 0.03125f) + 1.0f));
          _2875 = _viewPos.x;
          _2876 = _viewPos.y;
          _2877 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _2883 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_2867;
          if (or((_942 == 15), or((_1018 == 12), ((_942 & -4) == 16)))) {
            _2902 = false;
            _2903 = true;
            __branch_chain_2867 = true;
          } else {
            if (!((uint)_942 > (uint)10)) {
              _2902 = true;
              _2903 = false;
              __branch_chain_2867 = true;
            } else {
              if ((uint)_942 < (uint)20) {
                _2902 = false;
                _2903 = false;
                __branch_chain_2867 = true;
              } else {
                if (!(_942 == 97)) {
                  _2902 = (_942 != 107);
                  _2903 = false;
                  __branch_chain_2867 = true;
                } else {
                  _3100 = _1847;
                  _3101 = _1933;
                  _3102 = _1837;
                  _3103 = _1838;
                  _3104 = _1839;
                  __branch_chain_2867 = false;
                }
              }
            }
          }
          if (__branch_chain_2867) {
            if (_2883.w < 1.0f) {
              _2907 = _weatherCheckFlag;
              if ((_2907 & 5) == 5) {
                if (_2883.y < 1.0f) {
                  _2913 = (_942 == 36);
                  if (!_2913) {
                    _2916 = _climateTextureSize.x;
                    _2917 = _climateTextureSize.y;
                    _2923 = _climateTextureOnePixelMeter.x;
                    _2924 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _2935 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2916) >> 1))) + ((_2875 + _417) / _2923)) / ((float)((int)(_2916)))), (1.0f - ((((float)((int)((int)(_2917) >> 1))) + ((_2877 + _419) / _2924)) / ((float)((int)(_2917)))))), 0.0f);
                    _2941 = _2935.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2942 = _2935.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2943 = _2935.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2944 = _2935.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2941 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2942 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2943 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2944 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2946 = _paramGlobalSand.x;
                  _2948 = _paramGlobalSand.y;
                  _2951 = 1.0f - saturate(((_2876 + _418) - _2946) / _2948);
                  if (!(_2951 <= 0.0f)) {
                    _2954 = saturate(_2873);  // [sem: _2873_sat]
                    _2967 = ((_2942 * 0.33951f) + (_2941 * 0.61312f)) + (_2943 * 0.04737f);
                    _2968 = ((_2942 * 0.91636f) + (_2941 * 0.0702f)) + (_2943 * 0.01345f);
                    _2969 = ((_2942 * 0.10958f) + (_2941 * 0.02062f)) + (_2943 * 0.8698f);
                    _2974 = select(_2903, 1.0f, ((float)((bool)(saturate(dot(float3(_374, _375, _376), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2976 = _enableSandAO;
                    bool __defer_2953_3009 = false;
                    if (_2976 == 1) {
                      _2979 = 1.0f - _2883.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2913) {
                        _3010 = ((((_2979 * 10.0f) * _2944) * _2951) * _2954);
                        __defer_2953_3009 = true;
                      } else {
                        _2990 = saturate(_2944 + -0.5f);  // [sem: expr_sat]
                        _3013 = _2967;
                        _3014 = _2968;
                        _3015 = _2969;
                        // [sem: _3010_sat]
                        _3016 = ((((_2990 * 2.0f) * max((_2974 * _2883.x), min((_2954 * ((_2883.x * 7.0f) + 3.0f)), (_2990 * 40.0f)))) + (((_2979 * 10.0f) * _2954) * saturate((0.5f - _2944) * 2.0f))) * _2951);
                      }
                    } else {
                      _3008 = ((_2951 * _2944) * _2883.x) * _2974;
                      if (_2913) {
                        _3010 = _3008;
                        __defer_2953_3009 = true;
                      } else {
                        _3013 = _2967;
                        _3014 = _2968;
                        _3015 = _2969;
                        _3016 = _3008;  // [sem: _3010_sat]
                      }
                    }
                    if (__defer_2953_3009) {
                      _3013 = _2967;
                      _3014 = _2968;
                      _3015 = _2969;
                      _3016 = saturate(_3010);  // [sem: _3010_sat]
                    }
                  } else {
                    _3013 = 0.0f;
                    _3014 = 0.0f;
                    _3015 = 0.0f;
                    _3016 = 0.0f;  // [sem: _3010_sat]
                  }
                  _3020 = ((1.0f - _2883.w) * (1.0f - _2883.y)) * _3016;
                  _3021 = (_3020 > 0.0001f);
                  if (_3021) {
                    if (_2903) {
                      _3024 = saturate(_3020);  // [sem: _3020_sat]
                      _3051 = (((sqrt(_3013 * _1837) - _1837) * _3024) + _1837);
                      _3052 = (((sqrt(_3014 * _1838) - _1838) * _3024) + _1838);
                      _3053 = (((sqrt(_3015 * _1839) - _1839) * _3024) + _1839);
                    } else {
                      _3051 = ((_3020 * (_3013 - _1837)) + _1837);
                      _3052 = ((_3020 * (_3014 - _1838)) + _1838);
                      _3053 = ((_3020 * (_3015 - _1839)) + _1839);
                    }
                  } else {
                    _3051 = _1837;
                    _3052 = _1838;
                    _3053 = _1839;
                  }
                  if (and(_2913, _3021)) {
                    if (_2903) {
                      _3068 = (((sqrt(_1933 * 0.25f) - _1933) * saturate(_3020)) + _1933);
                      _3069 = _3051;
                      _3070 = _3052;
                      _3071 = _3053;
                    } else {
                      _3068 = ((_3020 * (0.25f - _1933)) + _1933);
                      _3069 = _3051;
                      _3070 = _3052;
                      _3071 = _3053;
                    }
                  } else {
                    _3068 = _1933;
                    _3069 = _3051;
                    _3070 = _3052;
                    _3071 = _3053;
                  }
                } else {
                  _3068 = _1933;
                  _3069 = _1837;
                  _3070 = _1838;
                  _3071 = _1839;
                }
                _3072 = saturate(_3069);  // [sem: _3069_sat]
                _3073 = saturate(_3070);  // [sem: _3070_sat]
                _3074 = saturate(_3071);  // [sem: _3071_sat]
                _3079 = (_3068 * (1.0f - _2873)) + _2873;
                _3082 = ((_3068 - _3079) * _2883.y) + _3079;
                _3089 = (((_2873 * _2873) * _2883.z) * ((float)((bool)(_2902)))) * saturate(dot(float3(_374, _375, _376), float3(0.0f, 1.0f, 0.0f)));
                _3090 = _3089 * -0.5f;
                _3100 = (_1847 - (_2873 * _1847));
                _3101 = (_3082 - (_3089 * _3082));
                _3102 = ((_3090 * _3072) + _3072);
                _3103 = ((_3090 * _3073) + _3073);
                _3104 = ((_3090 * _3074) + _3074);
              } else {
                _3100 = _1847;
                _3101 = _1933;
                _3102 = _1837;
                _3103 = _1838;
                _3104 = _1839;
              }
            } else {
              _3100 = _1847;
              _3101 = _1933;
              _3102 = _1837;
              _3103 = _1838;
              _3104 = _1839;
            }
          }
          _3111 = (half)(half(_3100));
          _3112 = (half)(half(_3101));
          _3113 = (half)(half(_3102));
          _3114 = (half)(half(_3103));
          _3115 = (half)(half(_3104));
          _3116 = _2873;
        } else {
          _3111 = _1011;
          _3112 = _1012;
          _3113 = _1013;
          _3114 = _1014;
          _3115 = _1015;
          _3116 = _2589;
        }
        __defer_2835_3110 = true;
      } else {
        _3122 = _2589;
        _3123 = _1013;
        _3124 = _1014;
        _3125 = _1015;
        _3126 = _1012;
        _3127 = _1011;
        _3128 = _2850;
        _3129 = _2851;
        _3130 = _2852;
        _3131 = 0.0f;
        _3132 = 0.0f;
        _3133 = 0.0f;
      }
    }
    if (__defer_2835_3110) {
      if (_1021) {
        _3122 = _3116;
        _3123 = _3113;
        _3124 = _3114;
        _3125 = _3115;
        _3126 = _3112;
        _3127 = _3111;
        _3128 = 0.0f;
        _3129 = 0.0f;
        _3130 = 0.0f;
        _3131 = (_2850 * _943);
        _3132 = (_2851 * _944);
        _3133 = (_2852 * _945);
      } else {
        _3122 = _3116;
        _3123 = _3113;
        _3124 = _3114;
        _3125 = _3115;
        _3126 = _3112;
        _3127 = _3111;
        _3128 = _2850;
        _3129 = _2851;
        _3130 = _2852;
        _3131 = 0.0f;
        _3132 = 0.0f;
        _3133 = 0.0f;
      }
    }
    _3135 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_982) {
      _3142 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3158 = min(1.0f, ((((float)((uint)((uint)(_3142.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3159 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3142.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3160 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3142.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3162 = rsqrt(dot(float3(_3158, _3159, _3160), float3(_3158, _3159, _3160)));  // [sem: invLength]
      _3170 = (half)(half(_3162 * _3158));
      _3171 = (half)(half(_3162 * _3159));
      _3172 = (half)(half(_3162 * _3160));
    } else {
      _3170 = _319;
      _3171 = _320;
      _3172 = _321;
    }
    _3174 = _sunDirection.y;
    _3175 = (_3174 > 0.0f);
    bool __branch_chain_3169;
    if (_3175) {
      __branch_chain_3169 = true;
    } else {
      _3178 = _moonDirection.y;
      if (_3174 > _3178) {
        __branch_chain_3169 = true;
      } else {
        __branch_chain_3169 = false;
      }
    }
    if (__branch_chain_3169) {
      _3181 = _sunDirection.x;
      _3182 = _sunDirection.z;
      _3187 = _3181;
      _3188 = _3174;
      _3189 = _3182;
    } else {
      _3184 = _moonDirection.x;
      _3185 = _moonDirection.z;
      _3187 = _3184;
      _3188 = _3178;
      _3189 = _3185;
    }
    bool __defer_3186_3194 = false;
    if (_3175) {
      __defer_3186_3194 = true;
    } else {
      _3192 = _moonDirection.y;
      if (_3174 > _3192) {
        __defer_3186_3194 = true;
      } else {
        _3230 = _precomputedAmbient7.w;
        _3232 = _underwaterLightExtinction;
        if (!(_3232 == 0.0f)) {
          _3236 = _atmosphereSeaBaseline;
          _3238 = _viewPos.y;
          _3239 = _underwaterExtinctionStartDepth;
          _3242 = _underwaterExtinctionEndDepth;
          _3247 = saturate(((_3236 - _3239) - _3238) / (_3242 - _3239));  // [sem: expr_sat]
        } else {
          _3247 = 0.0f;  // [sem: expr_sat]
        }
        _3249 = _underwatertExtinctionScale.x;
        _3254 = _exposure0.x;
        _3256 = _inverseExposureBoostMax;
        _3262 = _moonDirection.x;
        _3263 = _moonDirection.z;
        _3264 = _sunDirection.x;
        _3265 = _sunDirection.z;
        _3271 = ((exp2(((-0.0f - ((_3232 * _3247) * _3249)) / min(_3256, max(1.0f, _3254))) * 1.442695f) * _3230) * (0.5f - (dot(float3(_3264, _3174, _3265), float3(_3262, _3192, _3263)) * 0.5f)));
      }
    }
    if (__defer_3186_3194) {
      _3196 = _precomputedAmbient7.y;
      _3198 = _underwaterLightExtinction;
      if (!(_3198 == 0.0f)) {
        _3202 = _atmosphereSeaBaseline;
        _3204 = _viewPos.y;
        _3205 = _underwaterExtinctionStartDepth;
        _3208 = _underwaterExtinctionEndDepth;
        _3213 = saturate(((_3202 - _3205) - _3204) / (_3208 - _3205));  // [sem: expr_sat]
      } else {
        _3213 = 0.0f;  // [sem: expr_sat]
      }
      _3215 = _underwatertExtinctionScale.x;
      _3220 = _exposure0.x;
      _3222 = _inverseExposureBoostMax;
      _3271 = (exp2(((-0.0f - ((_3198 * _3213) * _3215)) / min(_3222, max(1.0f, _3220))) * 1.442695f) * _3196);
    }
    _3273 = _earthRadius;
    _3275 = _viewPos.x;
    _3276 = _viewPos.y;
    _3277 = _viewPos.z;
    _3278 = _3275 + _417;
    _3279 = _3276 + _418;
    _3280 = _3279 + _3273;
    _3281 = _3277 + _419;
    _3287 = sqrt(((_3278 * _3278) + (_3280 * _3280)) + (_3281 * _3281));
    _3292 = dot(float3((_3278 / _3287), (_3280 / _3287), (_3281 / _3287)), float3(_3187, _3188, _3189));
    _3294 = _atmosphereThickness;
    _3298 = min(max(((_3287 - _3273) / _3294), 16.0f), (_3294 + -16.0f));
    _3306 = max(_3298, 0.0f);
    _3313 = (-0.0f - sqrt((_3306 + (_3273 * 2.0f)) * _3306)) / (_3306 + _3273);
    if (_3292 > _3313) {
      _3336 = ((exp2(log2(saturate((_3292 - _3313) / (1.0f - _3313))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3336 = ((exp2(log2(saturate((_3313 - _3292) / (_3313 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3341 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3298 + -16.0f) / (_3294 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3336), 0.0f);
    _3345 = _rayleighScatteringColor;
    _3358 = _mieAerosolDensity;
    _3359 = _mieAerosolAbsorption;
    _3363 = ((_3341.y * 2e-05f) * _3358) * (_3359 + 1.0f);
    _3365 = _ozoneRatio;
    _3381 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3345)) >> 16) & 255)))) * 1.9607843e-07f) + (_3365 * 2.0556001e-06f)) * _3341.x) + _3363) * -1.442695f);
    _3382 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3345)) >> 8) & 255)))) * 1.9607843e-07f) + (_3365 * 4.9788005e-06f)) * _3341.x) + _3363) * -1.442695f);
    _3383 = exp2(((((_3365 * 2.1360002e-07f) + (((float)((uint)((uint)(_3345 & 255)))) * 1.9607843e-07f)) * _3341.x) + _3363) * -1.442695f);
    _3399 = sqrt(_1938);
    _3401 = _cloudAltitude;
    _3407 = (_3401 - (max(((_3399 * _3399) + -400000.0f), 0.0f) * 1e-06f)) - _3276;
    _3415 = _cloudThickness;
    _3419 = (_3415 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3188 > 0.0f))) - (int)((int)(uint)((int)(_3188 < 0.0f)))))) * 0.5f))) + _3407;
    if (_418 < _3407) {
      _3422 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3187, _3188, _3189));
      _3428 = select((abs(_3422) < 1e-08f), 1e+08f, ((_3419 - dot(float3(0.0f, 1.0f, 0.0f), float3(_417, _418, _419))) / _3422));
      _3434 = ((_3428 * _3187) + _417);
      _3435 = _3419;
      _3436 = ((_3428 * _3189) + _419);
    } else {
      _3434 = _417;
      _3435 = _418;
      _3436 = _419;
    }
    _3447 = _cloudScatteringCoefficient;
    _3448 = _distanceScale;
    _3456 = saturate(abs(_3188) * 4.0f);  // [sem: expr_sat]
    _3458 = (_3456 * _3456) * exp2(((_3448 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3434 * 5e-05f) + 0.5f), ((_3435 - _3407) / _3415), ((_3436 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3447 / _3448));
    _3465 = ((1.0f - _3458) * saturate(((_418 - _3415) - _3407) * 0.1f)) + _3458;
    _3466 = _3465 * (((_3382 * 0.33951f) + (_3381 * 0.61312f)) + (_3383 * 0.04737f));
    _3467 = _3465 * (((_3382 * 0.91636f) + (_3381 * 0.0702f)) + (_3383 * 0.01345f));
    _3468 = _3465 * (((_3382 * 0.10958f) + (_3381 * 0.02062f)) + (_3383 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3484 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3466 * _3271)
                : ((((_3466 * 0.61312f) + (_3467 * 0.33951f)) + (_3468 * 0.04737f)) * _3271);
    _3485 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3467 * _3271)
                : ((((_3466 * 0.0702f) + (_3467 * 0.91636f)) + (_3468 * 0.01345f)) * _3271);
    _3486 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3468 * _3271)
                : ((((_3466 * 0.02062f) + (_3467 * 0.10958f)) + (_3468 * 0.8698f)) * _3271);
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
          float3(_3484, _3485, _3486), DawnDuskFactor(_sunDirection.y));
      _3484 = _rndx_dd_direct.x;
      _3485 = _rndx_dd_direct.y;
      _3486 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3175 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3484, _3485, _3486), _sunDirection.y, _rndx_purkinje_is_moon);
      _3484 = _rndx_purkinje_light.x;
      _3485 = _rndx_purkinje_light.y;
      _3486 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3488 = _lightingParams.x;
    _3490 = _renderParams2.w;
    _3492 = float(_956.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3493 = float(_3135.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3494 = float(_3135.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3495 = float(_3135.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3496 = float(_3123);
    _3497 = float(_3124);
    _3498 = float(_3125);
    if (!_1877) {
      _3504 = and(_186, ((uint)((int)(_942) + (int)(-105)) < (uint)2));
    } else {
      _3504 = true;
    }
    _3506 = float(max(0.010002136h, _3126));
    _3507 = float(_3127);
    _3510 = (_942 == 107);
    _3513 = or(_976, or(((uint)((int)(_942) + (int)(-11)) < (uint)9), or(_3510, _3504)));
    if (or((_1018 == 26), or((_942 == 105), (_942 == 28)))) {
      _3525 = true;
      _3527 = _3525;
      _3528 = _3510;
    } else {
      _3522 = (_942 == 106);
      if (!(_942 == 19)) {
        _3525 = _3522;
        _3527 = _3525;
        _3528 = _3510;
      } else {
        _3527 = _3522;
        _3528 = true;
      }
    }
    _3535 = float(_3170);
    _3536 = float(_3171);
    _3537 = float(_3172);
    _3539 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_942 == 97) {
      _3551 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3539.x)) >> 2)))) * 0.015873017f);
      _3552 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3539.x) & 2)))) >> 1) + (int)(97));
      _3553 = 0.0f;
      _3554 = 0.0f;
      _3555 = 0.0f;
      _3556 = 0.0f;
    } else {
      _3551 = select(_3513, _3507, 0.0f);
      _3552 = _942;
      _3553 = _495;
      _3554 = _496;
      _3555 = _497;
      _3556 = _498;
    }
    _3559 = (_3552 == 40);
    _3563 = float(saturate(_206));
    _3564 = _3563 * _3563;
    _3565 = _3564 * _3564;
    _3566 = _3565 * _3565;
    _3568 = _bufferSizeAndInvSize.z;
    _3569 = _bufferSizeAndInvSize.w;
    _3577 = ((_3566 * _3566) * select(or(or((_942 == 29), or(_3527, _3528)), _3559), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3568 * _105), (_3569 * _106)), 0.0f))).y);
    _3582 = _3535 - (_3577 * _3535);
    _3583 = (_3577 * (1.0f - _3536)) + _3536;
    _3584 = _3537 - (_3577 * _3537);
    _3586 = rsqrt(dot(float3(_3582, _3583, _3584), float3(_3582, _3583, _3584)));  // [sem: invLength]
    _3587 = _3582 * _3586;
    _3588 = _3583 * _3586;
    _3589 = _3584 * _3586;
    _3590 = (_3552 == 37);
    if (!_3590) {
      _3594 = select(or(_3513, (_3552 == 54)), 0.0f, _3507);
      if ((_3552 & -5) == 51) {
        _3603 = _3594;
        _3604 = saturate(((_3497 + _3496) + _3498) * 1.2f);  // [sem: expr_sat]
      } else {
        _3603 = _3594;
        _3604 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3603 = 0.0f;
      _3604 = 1.0f;  // [sem: expr_sat]
    }
    _3610 = (0.7f / min(max(max(max(_3496, _3497), _3498), 0.01f), 0.7f)) * _3604;
    _3620 = (((_3610 * _3496) + -0.04f) * _3603) + 0.04f;
    _3621 = (((_3610 * _3497) + -0.04f) * _3603) + 0.04f;
    _3622 = (((_3610 * _3498) + -0.04f) * _3603) + 0.04f;
    _3623 = float(_3126);
    _3624 = _3552 & -2;
    _3625 = (_3624 == 64);
    _3628 = ((((int)(uint)(_3625)) & _2597) == 0);
    if (_3628) {
      _3641 = saturate(exp2((_3623 * _3623) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3631 = _cavityParams.z;
      _3641 = select((_3631 > 0.0f), select(_187, 0.0f, _448), 1.0f);  // [sem: expr_sat]
    }
    _3642 = select(_2617, 1.0f, _3641);
    if (_3625) {
      _3648 = (_3642 * _3620);
      _3649 = (_3642 * _3621);
      _3650 = (_3642 * _3622);
    } else {
      _3648 = _3620;
      _3649 = _3621;
      _3650 = _3622;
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
    float _rndx_spec_rough = _3506;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3587, _3588, _3589), _3506, SPECULAR_AA);
    }
    _3651 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3652 = _3651 * _3651;
    _3654 = ((uint)((int)(_3552) + (int)(-97)) < (uint)2);
    _3656 = select(_3654, 0.5f, (_3506 * 0.60009766f));
    _3657 = _3656 * _3656;
    _3658 = _3657 * _3657;
    _3660 = (_3552 == 98);
    bool __defer_3647_3673 = false;
    if (!or(_3660, (_3624 == 96))) {
      if ((uint)((int)(_3552) + (int)(-105)) < (uint)2) {
        _3674 = _186;
        __defer_3647_3673 = true;
      } else {
        if ((uint)_3552 > (uint)11) {
          if (!or(((uint)_3552 < (uint)21), (_3552 == 107))) {
            _3674 = false;
            __defer_3647_3673 = true;
          } else {
            _3677 = false;
            _3678 = true;
          }
        } else {
          if (!(_3552 == 6)) {
            _3674 = false;
            __defer_3647_3673 = true;
          } else {
            _3677 = false;
            _3678 = true;
          }
        }
      }
    } else {
      _3674 = true;
      __defer_3647_3673 = true;
    }
    if (__defer_3647_3673) {
      _3677 = _3674;
      _3678 = (_3552 == 7);
    }
    _3683 = exp2(log2(float(_3135.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3676;
    if (_3175) {
      __branch_chain_3676 = true;
    } else {
      _3686 = _moonDirection.y;
      if (_3174 > _3686) {
        __branch_chain_3676 = true;
      } else {
        __branch_chain_3676 = false;
      }
    }
    if (__branch_chain_3676) {
      _3689 = _sunDirection.x;
      _3690 = _sunDirection.z;
      _3695 = _3689;
      _3696 = _3174;
      _3697 = _3690;
    } else {
      _3692 = _moonDirection.x;
      _3693 = _moonDirection.z;
      _3695 = _3692;
      _3696 = _3686;
      _3697 = _3693;
    }
    _3698 = _3484 * _3488;
    _3699 = _3485 * _3488;
    _3700 = _3486 * _3488;
    _3701 = _3695 - _422;
    _3702 = _3696 - _423;
    _3703 = _3697 - _424;
    _3705 = rsqrt(dot(float3(_3701, _3702, _3703), float3(_3701, _3702, _3703)));  // [sem: invLength]
    _3706 = _3705 * _3701;
    _3707 = _3705 * _3702;
    _3708 = _3705 * _3703;
    _3709 = dot(float3(float(select(_976, _205, _3170)), float(select(_976, _206, _3171)), float(select(_976, _207, _3172))), float3(_3695, _3696, _3697));
    _3710 = dot(float3(_3587, _3588, _3589), float3(_3695, _3696, _3697));
    _3712 = saturate(dot(float3(_3587, _3588, _3589), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
    _3714 = saturate(dot(float3(_3587, _3588, _3589), float3(_3706, _3707, _3708)));  // [sem: expr_sat]
    _3715 = dot(float3(_1022, _1023, _1024), float3(_3706, _3707, _3708));
    _3717 = saturate(dot(float3(_3695, _3696, _3697), float3(_3706, _3707, _3708)));  // [sem: expr_sat]
    _3718 = (_3624 == 66);
    _3719 = (_3552 == 52);
    _3720 = or(_3719, _3718);
    bool __defer_3694_4044 = false;
    if (_3720) {
      _3722 = max(0.05f, _3506);
      _3724 = _bevelParams.y;
      if (_3719) {
        _3728 = _globalLightParams.z;
        _3732 = _globalLightParams.w;
        _3737 = (((asfloat(_3728) * _3506) + _3724) + (asfloat(_3732) * float(_277)));
      } else {
        _3737 = _3724;
      }
      _3751 = _1941 + 1.0f;
      _3755 = (_937 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _3760 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_417, _418, _419), float3(((_941 * _2620) - (_940 * _2621)), ((_939 * _2621) - (_941 * _2619)), ((_940 * _2619) - (_939 * _2620)))) * 2.0f) / _3751) * _3755), (((dot(float3(_417, _418, _419), float3(_939, _940, _941)) * 0.5f) / _3751) * _3755)), 0.0f);
      _3767 = saturate((_3506 * 2.0f) + (_937 * 0.5f));  // [sem: expr_sat]
      _3768 = _3760.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3769 = _3760.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3770 = _3760.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3781 = dot(float3(_939, _940, _941), float3(_3695, _3696, _3697));
      _3782 = dot(float3(_939, _940, _941), float3(_1022, _1023, _1024));
      _3788 = cos(abs(asin(_3782) - asin(_3781)) * 0.5f);
      _3792 = _3695 - (_3781 * _939);
      _3793 = _3696 - (_3781 * _940);
      _3794 = _3697 - (_3781 * _941);
      _3798 = _1022 - (_3782 * _939);
      _3799 = _1023 - (_3782 * _940);
      _3800 = _1024 - (_3782 * _941);
      // [sem: invLength]
      _3807 = rsqrt((dot(float3(_3798, _3799, _3800), float3(_3798, _3799, _3800)) * dot(float3(_3792, _3793, _3794), float3(_3792, _3793, _3794))) + 0.0001f) * dot(float3(_3792, _3793, _3794), float3(_3798, _3799, _3800));
      _3811 = sqrt(saturate((_3807 * 0.5f) + 0.5f));
      _3816 = _debugNormal.x;
      _3818 = _debugNormal.y;
      _3820 = _3722 * _3722;
      _3822 = _globalLightParams.y;
      _3827 = _variableRateShadingParams.z;
      _3829 = saturate(_3827 * _3820);  // [sem: expr_sat]
      _3830 = _variableRateShadingParams.w;
      _3832 = saturate(_3830 * _3820);  // [sem: expr_sat]
      _3833 = _3722 * 0.4f;
      _3834 = log2(_3496);
      _3835 = log2(_3497);
      _3836 = log2(_3498);
      _3840 = _3782 + _3781;
      _3841 = _3840 - (_3816 * _3737);
      _3842 = _3811 * 1.4142135f;
      _3843 = saturate(asfloat(_3822) * _3820) * _3842;
      _3845 = (_3841 * _3841) * -0.5f;
      _3851 = exp2((_3845 / (_3843 * _3843)) * 1.442695f) / (_3843 * 2.5066283f);
      _3857 = 1.0f - sqrt(saturate((dot(float3(_1022, _1023, _1024), float3(_3695, _3696, _3697)) * 0.5f) + 0.5f));
      _3858 = _3857 * _3857;
      _3864 = (_3811 * 0.25f) * (((_3858 * _3858) * (_3857 * 0.9534794f)) + 0.046520565f);
      if (_3552 == 66) {
        _3867 = (_3833 * _3833) * _3842;
        _3879 = (((exp2((_3845 / (_3867 * _3867)) * 1.442695f) / (_3867 * 2.5066283f)) + _3851) * _3864);
      } else {
        _3879 = (_3864 * _3851);
      }
      _3883 = _3840 - _3737;
      _3892 = 1.0f / ((1.19f / _3788) + (_3788 * 0.36f));
      _3897 = ((_3892 * (0.6f - (_3807 * 0.8f))) + 1.0f) * _3811;
      _3903 = 1.0f - (sqrt(saturate(1.0f - (_3897 * _3897))) * _3788);
      _3904 = _3903 * _3903;
      _3908 = 0.9534794f - ((_3904 * _3904) * (_3903 * 0.9534794f));
      _3909 = _3892 * _3897;
      _3914 = (sqrt(1.0f - (_3909 * _3909)) * 0.5f) / _3788;
      _3926 = ((_3908 * _3908) * (exp2((((_3883 * _3883) * -0.5f) / (_3829 * _3829)) * 1.442695f) / (_3829 * 2.5066283f))) * exp2(-5.741926f - (_3807 * 5.265837f));
      _3930 = _3840 - (_3818 * _3737);
      _3940 = 1.0f - (_3788 * 0.5f);
      _3941 = _3940 * _3940;
      _3945 = (_3941 * _3941) * (0.9534794f - (_3788 * 0.4767397f));
      _3947 = 0.9534794f - _3945;
      _3948 = 0.8f / _3788;
      _3964 = (((_3947 * _3947) * (_3945 + 0.046520565f)) * (exp2((((_3930 * _3930) * -0.5f) / (_3832 * _3832)) * 1.442695f) / (_3832 * 2.5066283f))) * exp2((_3807 * 24.525816f) + -24.208424f);
      _3971 = saturate(_3710);  // [sem: _3710_sat]
      _3981 = -0.0f - _3971;
      _3992 = saturate((_3710 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _3997 = max(0.001f, dot(float3(_3496, _3497, _3498), float3(0.3f, 0.59f, 0.11f)));
      _4016 = ((((1.0f - abs(_3710)) - _3992) * 0.33f) + _3992) * 0.07957747f;
      _4018 = (exp2(log2(_3496 / _3997) * (1.0f - _3493)) * _4016) * sqrt(_3496);
      _4020 = (exp2(log2(_3497 / _3997) * (1.0f - _3494)) * _4016) * sqrt(_3497);
      _4022 = (exp2(log2(_3498 / _3997) * (1.0f - _3495)) * _4016) * sqrt(_3498);
      _4029 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3964 * exp2(log2(exp2(_3834)) * _3948)) + (_3926 * exp2(_3914 * _3834))) * _3981)))));
      _4030 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3964 * exp2(log2(exp2(_3835)) * _3948)) + (_3926 * exp2(_3914 * _3835))) * _3981)))));
      _4031 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3964 * exp2(log2(exp2(_3836)) * _3948)) + (_3926 * exp2(_3914 * _3836))) * _3981)))));
      _4041 = -0.0f - min(0.0f, ((_3493 * 0.31830987f) * min(0.0f, (-0.0f - ((_3879 * (lerp(_3768, 1.0f, _3767))) * _3971)))));
      _4042 = -0.0f - min(0.0f, ((_3494 * 0.31830987f) * min(0.0f, (-0.0f - ((_3879 * (lerp(_3769, 1.0f, _3767))) * _3971)))));
      _4043 = -0.0f - min(0.0f, ((_3495 * 0.31830987f) * min(0.0f, (-0.0f - ((_3879 * (lerp(_3770, 1.0f, _3767))) * _3971)))));
      if (!_3718) {
        _4045 = _4029;
        _4046 = _4030;
        _4047 = _4031;
        _4048 = _4041;
        _4049 = _4042;
        _4050 = _4043;
        _4051 = _4018;
        _4052 = _4020;
        _4053 = _4022;
        __defer_3694_4044 = true;
      } else {
        _4509 = _3715;
        _4510 = _3714;
        _4511 = _4029;
        _4512 = _4030;
        _4513 = _4031;
        _4514 = _4041;
        _4515 = _4042;
        _4516 = _4043;
        _4517 = _4018;
        _4518 = _4020;
        _4519 = _4022;
      }
    } else {
      _4045 = 0.0f;
      _4046 = 0.0f;
      _4047 = 0.0f;
      _4048 = 0.0f;
      _4049 = 0.0f;
      _4050 = 0.0f;
      _4051 = 0.0f;
      _4052 = 0.0f;
      _4053 = 0.0f;
      __defer_3694_4044 = true;
    }
    if (__defer_3694_4044) {
      if (!_3719) {
        _4055 = (_3552 == 33);
        _4056 = (_3552 == 53);
        _4057 = or(_4055, _4056);
        bool __defer_4054_4224 = false;
        if (_4057) {
          _4064 = _effectiveMetallicForVelvet;
          _4072 = (saturate(_3709) * 0.31830987f) * (((saturate(1.0f - _4064) + -1.0f) * _3556) + 1.0f);
          _4078 = max(dot(float3(_3496, _3497, _3498), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4079 = sqrt(_3496);
          _4080 = sqrt(_3497);
          _4081 = sqrt(_3498);
          _4082 = _4079 - _4078;
          _4083 = _4080 - _4078;
          _4084 = _4081 - _4078;
          _4091 = saturate(1.0f - (pow(_3712, 4.0f)));  // [sem: expr_sat]
          _4104 = (((_4083 * _3553) + _4078) + ((_4083 * (_3556 - _3553)) * _4091)) * _3554;
          _4107 = saturate(1.0f - saturate(_3715));  // [sem: expr_sat]
          _4108 = _4107 * _4107;
          _4110 = (_4108 * _4108) * _4107;
          _4113 = _4110 * saturate(_4104 * 50.0f);
          _4114 = 1.0f - _4110;
          _4115 = _4114 * _3554;
          _4119 = (_4115 * (((_4082 * _3553) + _4078) + (_4091 * (_4082 * (_3556 - _3553))))) + _4113;
          _4120 = (_4114 * _4104) + _4113;
          _4121 = (_4115 * (((_4084 * _3553) + _4078) + ((_4084 * (_3556 - _3553)) * _4091))) + _4113;
          _4122 = min(_3714, 0.9999f);
          _4123 = _4122 * _4122;
          _4124 = 1.0f - _4123;
          _4136 = (((exp2(((-0.0f - _4123) / (_4124 * _3652)) * 1.442695f) * 4.0f) / (_4124 * _4124)) + 1.0f) / ((_3652 * 12.566371f) + 3.1415927f);
          _4140 = ((_3712 + _3710) - (_3712 * _3710)) * 4.0f;
          _4144 = (_4119 * _4136) / _4140;
          _4145 = (_4120 * _4136) / _4140;
          _4146 = (_4121 * _4136) / _4140;
          _4147 = 1.0f - _3651;
          _4159 = (((_3714 * _3652) - _3714) * _3714) + 1.0f;
          _4163 = (_3652 / ((_4159 * _4159) * 3.1415927f)) * (0.5f / ((((_3712 * _4147) + _3651) * _3709) + (_3712 * ((_3709 * _4147) + _3651))));
          _4179 = saturate(_3710);  // [sem: _3710_sat]
          _4184 = (_3555 * 1.5f) + 2.5f;
          _4185 = _4184 * _4184;
          _4195 = (max(0.0f, (0.3f - _3709)) * 0.25f) * ((exp2(_4185 * -0.48089835f) * 3.0f) + exp2(_4185 * -1.442695f));
          _4220 = (((1.0f - _3556) * 0.4774648f) * saturate(_3555)) * saturate((pow(_3714, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3709))) * 3.0f));
          _4225 = (_4220 * _4079);
          _4226 = (_4220 * _4080);
          _4227 = (_4220 * _4081);
          _4228 = ((((max((_4163 * _4119), 0.0f) - _4144) * _3553) + _4144) * _4179);
          _4229 = ((((max((_4163 * _4120), 0.0f) - _4145) * _3553) + _4145) * _4179);
          _4230 = ((((max((_4163 * _4121), 0.0f) - _4146) * _3553) + _4146) * _4179);
          _4231 = (((_4079 * _3493) * _4195) + _4072);
          _4232 = (((_4080 * _3494) * _4195) + _4072);
          _4233 = (((_4081 * _3495) * _4195) + _4072);
          __defer_4054_4224 = true;
        } else {
          if (or((_3709 > 0.0f), (_3710 > 0.0f))) {
            _4225 = 0.0f;
            _4226 = 0.0f;
            _4227 = 0.0f;
            _4228 = 0.0f;
            _4229 = 0.0f;
            _4230 = 0.0f;
            _4231 = 0.0f;
            _4232 = 0.0f;
            _4233 = 0.0f;
            __defer_4054_4224 = true;
          } else {
            _4509 = _3715;
            _4510 = _3714;
            _4511 = _4045;
            _4512 = _4046;
            _4513 = _4047;
            _4514 = _4048;
            _4515 = _4049;
            _4516 = _4050;
            _4517 = _4051;
            _4518 = _4052;
            _4519 = _4053;
          }
        }
        if (__defer_4054_4224) {
          if (!_4055) {
            bool __defer_4234_4396 = false;
            if (_4056) {
              _4397 = _4048;
              _4398 = _4049;
              _4399 = _4050;
              _4400 = _4051;
              _4401 = _4052;
              _4402 = _4053;
              __defer_4234_4396 = true;
            } else {
              _4236 = saturate(_3709);  // [sem: _3709_sat]
              _4237 = 1.0f - _3652;
              _4238 = 1.0f - _3717;
              _4239 = _4238 * _4238;
              _4242 = ((_4239 * _4239) * _4238) + _3717;
              _4243 = 1.0f - _4236;
              _4244 = _4243 * _4243;
              _4249 = 1.0f - _3712;
              _4250 = _4249 * _4249;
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
              //               never reaches; (_3720 && !_4057) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFUSE_BRDF_MODE >= 1.0f && (_3720 && !_4057)) {
                float _eon_LdotV = dot(float3(_3695, _3696, _3697), float3(_1022, _1023, _1024));
                _4277 = _4236 * EON_DiffuseScalar(_4236, _3712, _eon_LdotV, _3506);
              } else {
                _4277 = (_4236 * 0.31830987f) * ((((_3717 * ((((_4237 * 34.5f) + -59.0f) * _4237) + 24.5f)) * exp2(-0.0f - (max(((_4237 * 73.2f) + -21.2f), 8.9f) * sqrt(_3714)))) + _4242) + ((((1.0f - ((_4244 * _4244) * (_4243 * 0.75f))) * (1.0f - ((_4250 * _4250) * (_4249 * 0.75f)))) - _4242) * saturate((_4237 * 2.2f) + -0.5f)));
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
              _4280 = saturate(1.0f - saturate(_3715));  // [sem: expr_sat]
              _4281 = _4280 * _4280;
              _4283 = (_4281 * _4281) * _4280;
              _4286 = _4283 * saturate(_3649 * 50.0f);
              _4287 = 1.0f - _4283;
              _4291 = (_4287 * _3648) + _4286;
              _4292 = (_4287 * _3649) + _4286;
              _4293 = (_4287 * _3650) + _4286;
              if (!(_3552 == 29)) {
                _4295 = saturate(_3710);  // [sem: _3710_sat]
                _4296 = 1.0f - _3651;
                _4308 = (((_3714 * _3652) - _3714) * _3714) + 1.0f;
                _4312 = (_3652 / ((_4308 * _4308) * 3.1415927f)) * (0.5f / ((((_3712 * _4296) + _3651) * _3710) + (_3712 * ((_3710 * _4296) + _3651))));
                _4323 = (max((_4312 * _4291), 0.0f) * _4295);
                _4324 = (max((_4312 * _4292), 0.0f) * _4295);
                _4325 = (max((_4312 * _4293), 0.0f) * _4295);
              } else {
                _4323 = 0.0f;
                _4324 = 0.0f;
                _4325 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3720 && _4057) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3720 && _4057)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4236, _3717, _3714, SMOOTH_TERMINATOR, 0.5f);
                _4277 *= _rndx_c2;
                _4323 *= _rndx_c2;
                _4324 *= _rndx_c2;
                _4325 *= _rndx_c2;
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
              //               never reaches; (_3720 && !_4057) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFRACTION > 0.0f && (_3720 && !_4057) && _3603 > 0.0f) {
                float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                    _3714, _3712, _rndx_spec_rough,
                    float2(_100, _102), _122,
                    float3(_3706, _3707, _3708),
                    float3(_3587, _3588, _3589),
                    float3(_3496, _3497, _3498));
                float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3603);
                _4323 *= _rndx_dMod.x;
                _4324 *= _rndx_dMod.y;
                _4325 *= _rndx_dMod.z;
              }
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3720 && !_4057) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3720 && !_4057)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4236, _3717, _3714, SMOOTH_TERMINATOR, 0.5f);
                _4277 *= _rndx_c2;
                _4323 *= _rndx_c2;
                _4324 *= _rndx_c2;
                _4325 *= _rndx_c2;
              }
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3720 && !_4057) is that clone's condition and keeps the hook off here
              //               as before.
              if (FOLIAGE_TRANSMISSION > 0.0f && (_3720 && !_4057) && (((uint)(_118 - 12) < 7u))) {
                // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                //              transmission term keeps the base normal that _3709 was derived from.
                float3 _rndx_ftBaseN = float3(float(select(_976, _205, _3170)), float(select(_976, _206, _3171)), float(select(_976, _207, _3172)));
                FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                    float3(_1022, _1023, _1024),
                    float3(_3695, _3696, _3697),
                    _rndx_ftBaseN,
                    _3709,
                    float3(_3496, _3497, _3498),
                    float3(_3466, _3467, _3468),
                    float3(_3698, _3699, _3700),
                    FOLIAGE_TRANSMISSION_THICKNESS);
                _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                if (_rndx_ftResult.diffuseScale > 0.0f) {
                  _4277 *= _rndx_ftResult.diffuseScale;
                } else {
                  float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                  _4277 = max(0.0f, (_3709 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                }
              }
              // RenoDX: <<< [Patch: MaterialDiffraction]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (!_3720 && _4057) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (!_3720 && _4057)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4236, _3717, _3714, SMOOTH_TERMINATOR, 0.5f);
                _4277 *= _rndx_c2;
                _4323 *= _rndx_c2;
                _4324 *= _rndx_c2;
                _4325 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4236, _3717, _3714, SMOOTH_TERMINATOR, 0.5f);
                _4277 *= _rndx_c2;
                _4323 *= _rndx_c2;
                _4324 *= _rndx_c2;
                _4325 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              bool __defer_4322_4368 = false;
              bool __defer_4322_4363 = false;
              if (_3625) {
                if (_3552 == 65) {
                  _4369 = _4323;
                  _4370 = _4324;
                  _4371 = _4325;
                  __defer_4322_4368 = true;
                } else {
                  _4333 = 1.0f - _3657;
                  _4345 = (((_3714 * _3658) - _3714) * _3714) + 1.0f;
                  _4349 = (_3658 / ((_4345 * _4345) * 3.1415927f)) * (0.5f / ((((_3712 * _4333) + _3657) * _3710) + (_3712 * ((_3710 * _4333) + _3657))));
                  _4356 = saturate(_3710) * 0.39990234f;
                  _4364 = ((max((_4349 * _4291), 0.0f) * _4356) + (_4323 * 0.60009766f));
                  _4365 = ((max((_4349 * _4292), 0.0f) * _4356) + (_4324 * 0.60009766f));
                  _4366 = ((max((_4349 * _4293), 0.0f) * _4356) + (_4325 * 0.60009766f));
                  __defer_4322_4363 = true;
                }
              } else {
                _4364 = _4323;
                _4365 = _4324;
                _4366 = _4325;
                __defer_4322_4363 = true;
              }
              if (__defer_4322_4363) {
                if (_3552 == 65) {
                  _4369 = _4364;
                  _4370 = _4365;
                  _4371 = _4366;
                  __defer_4322_4368 = true;
                } else {
                  _4397 = _4364;
                  _4398 = _4365;
                  _4399 = _4366;
                  _4400 = _4277;
                  _4401 = _4277;
                  _4402 = _4277;
                  __defer_4234_4396 = true;
                }
              }
              if (__defer_4322_4368) {
                _4373 = _exposure2.x;
                _4374 = max(1e-06f, _4373);
                _4383 = ((_4236 * 50.265484f) * (pow(_3712, 16.0f))) / (((_4374 * _4374) * 1e+06f) + 1.0f);
                _4470 = ((((_4383 * _3496) - _4277) * _3551) + _4277);
                _4471 = ((((_4383 * _3497) - _4277) * _3551) + _4277);
                _4472 = ((((_4383 * _3498) - _4277) * _3551) + _4277);
                _4473 = _3715;
                _4474 = _3714;
                _4475 = _4369;
                _4476 = _4370;
                _4477 = _4371;
              }
            }
            if (__defer_4234_4396) {
              if (or(_3590, (_3552 == 54))) {
                _4407 = dot(float3(_1022, _1023, _1024), float3(_3587, _3588, _3589)) * 2.0f;
                _4411 = _1022 - (_4407 * _3587);
                _4412 = _1023 - (_4407 * _3588);
                _4413 = _1024 - (_4407 * _3589);
                _4414 = _3695 - _4411;
                _4415 = _3696 - _4412;
                _4416 = _3697 - _4413;
                _4418 = rsqrt(dot(float3(_4414, _4415, _4416), float3(_4414, _4415, _4416)));  // [sem: invLength]
                _4419 = _4414 * _4418;
                _4420 = _4415 * _4418;
                _4421 = _4416 * _4418;
                _4422 = -0.0f - _4411;
                _4423 = -0.0f - _4412;
                _4424 = -0.0f - _4413;
                _4426 = saturate(dot(float3(_3587, _3588, _3589), float3(_4422, _4423, _4424)));  // [sem: expr_sat]
                _4428 = saturate(dot(float3(_3587, _3588, _3589), float3(_4419, _4420, _4421)));  // [sem: expr_sat]
                _4430 = saturate(_3710);  // [sem: _3710_sat]
                _4441 = 1.0f - ((_4428 * _4428) * 0.9f);
                _4444 = (0.03183099f / (_4441 * _4441)) * (0.5f / ((((_4426 * 0.9f) + 0.1f) * _3710) + (_4426 * ((_3710 * 0.9f) + 0.1f))));
                _4470 = _4400;
                _4471 = _4401;
                _4472 = _4402;
                _4473 = dot(float3(_4422, _4423, _4424), float3(_4419, _4420, _4421));
                _4474 = _4428;
                _4475 = (((float(half(max((_4444 * _3496), 0.0f) * _4430)) - _4397) * 0.875f) + _4397);
                _4476 = (((float(half(max((_4444 * _3497), 0.0f) * _4430)) - _4398) * 0.875f) + _4398);
                _4477 = (((float(half(max((_4444 * _3498), 0.0f) * _4430)) - _4399) * 0.875f) + _4399);
              } else {
                _4470 = _4400;
                _4471 = _4401;
                _4472 = _4402;
                _4473 = _3715;
                _4474 = _3714;
                _4475 = _4397;
                _4476 = _4398;
                _4477 = _4399;
              }
            }
          } else {
            _4470 = _4051;
            _4471 = _4052;
            _4472 = _4053;
            _4473 = _3715;
            _4474 = _3714;
            _4475 = _4048;
            _4476 = _4049;
            _4477 = _4050;
          }
          _4499 = select(_4057, _4228, _4475) * _3493;
          _4500 = select(_4057, _4229, _4476) * _3494;
          _4501 = select(_4057, _4230, _4477) * _3495;
          _4509 = _4473;
          _4510 = _4474;
          _4511 = select(_4057, 0.0f, _4045);
          _4512 = select(_4057, 0.0f, _4046);
          _4513 = select(_4057, 0.0f, _4047);
          _4514 = select(_4057, (_4499 + _4225), _4499);
          _4515 = select(_4057, (_4500 + _4226), _4500);
          _4516 = select(_4057, (_4501 + _4227), _4501);
          _4517 = (select(_4057, _4231, (-0.0f - min(-0.0f, (-0.0f - _4470)))) * _3493);
          _4518 = (select(_4057, _4232, (-0.0f - min(-0.0f, (-0.0f - _4471)))) * _3494);
          _4519 = (select(_4057, _4233, (-0.0f - min(-0.0f, (-0.0f - _4472)))) * _3495);
        }
      } else {
        _4509 = _3715;
        _4510 = _3714;
        _4511 = _4045;
        _4512 = _4046;
        _4513 = _4047;
        _4514 = _4048;
        _4515 = _4049;
        _4516 = _4050;
        _4517 = _4051;
        _4518 = _4052;
        _4519 = _4053;
      }
    }
    if (_3678) {
      _4523 = max(0.0f, (0.3f - _3709)) * 0.23190688f;
      _4531 = ((_4523 * _3493) + _4517);
      _4532 = ((_4523 * _3494) + _4518);
      _4533 = ((_4523 * _3495) + _4519);
    } else {
      _4531 = _4517;
      _4532 = _4518;
      _4533 = _4519;
    }
    if (_3559) {
      _4537 = max(0.0f, (0.3f - _3709)) * 0.23190688f;
      _4545 = ((_4537 * _3493) + _4531);
      _4546 = ((_4537 * _3494) + _4532);
      _4547 = ((_4537 * _3495) + _4533);
    } else {
      _4545 = _4531;
      _4546 = _4532;
      _4547 = _4533;
    }
    _4549 = 1.0f - (_4509 * 0.85f);
    bool __defer_4544_4911 = false;
    bool __defer_4544_4898 = false;
    bool __defer_4544_4884 = false;
    if (_3625) {
      _4553 = max(4.0f, _3683);
      _4554 = _4553 * _4553;
      _4556 = exp2(_4554 * -225.4211f);
      _4561 = exp2(_4554 * -29.807749f);
      _4569 = exp2(_4554 * -7.7149463f);
      _4575 = exp2(_4554 * -2.5444357f);
      _4577 = _4575 * 0.007f;
      _4582 = exp2(_4554 * -0.72497237f);
      _4597 = saturate(dot(float3(_3695, _3696, _3697), float3((-0.0f - _2619), (-0.0f - _2620), (-0.0f - _2621))) + 0.3f) * 0.31830987f;
      _4885 = ((_4597 * ((((((_4561 * 0.1f) + (_4556 * 0.233f)) + (_4569 * 0.118f)) + (_4575 * 0.113f)) + (_4582 * 0.358f)) + (exp2(_4554 * -0.19469568f) * 0.078f))) + _4545);
      _4886 = ((_4597 * (((((_4561 * 0.336f) + (_4556 * 0.455f)) + (_4569 * 0.198f)) + _4577) + (_4582 * 0.004f))) + _4546);
      _4887 = ((_4597 * (((_4561 * 0.344f) + (_4556 * 0.649f)) + _4577)) + _4547);
      __defer_4544_4884 = true;
    } else {
      bool __defer_4604_4865 = false;
      if (_3720) {
        _4607 = dot(float3(_3496, _3497, _3498), float3(0.212671f, 0.71516f, 0.072169f)) * _3490;
        _4610 = _4607 + (_3492 - (_4607 * _3492));
        _4617 = (pow(_3493, 1.2f));
        _4618 = (pow(_3494, 1.2f));
        _4619 = (pow(_3495, 1.2f));
        _4625 = saturate(abs(dot(float3(_3695, _3696, _3697), float3(_939, _940, _941))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4634 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4625, _3506, saturate(sqrt(sqrt(_3496)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4637 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4625, _3506, saturate(sqrt(sqrt(_3497)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _4640 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4625, _3506, saturate(sqrt(sqrt(_3498)))), 0.0f);
        _4649 = min(0.99f, _4634.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4650 = min(0.99f, _4637.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4651 = min(0.99f, _4640.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4652 = min(0.99f, _4634.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4653 = min(0.99f, _4637.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4654 = min(0.99f, _4640.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4655 = _4649 * _4649;
        _4656 = _4650 * _4650;
        _4657 = _4651 * _4651;
        _4658 = _4652 * _4652;
        _4659 = _4653 * _4653;
        _4660 = _4654 * _4654;
        _4661 = _4658 * _4652;
        _4662 = _4659 * _4653;
        _4663 = _4660 * _4654;
        _4664 = 1.0f - _4655;
        _4665 = 1.0f - _4656;
        _4666 = 1.0f - _4657;
        _4676 = _4664 * _4664;
        _4677 = _4665 * _4665;
        _4678 = _4666 * _4666;
        _4679 = _4676 * _4664;
        _4680 = _4677 * _4665;
        _4681 = _4678 * _4666;
        _4689 = min(max(_3506, 0.18f), 0.6f);
        _4690 = _4689 * _4689;
        _4691 = _4690 * 0.25f;
        _4692 = _4690 * 4.0f;
        _4694 = (_4650 + _4649) + _4651;
        _4695 = _4649 / _4694;
        _4696 = _4650 / _4694;
        _4697 = _4651 / _4694;
        _4698 = dot(float3(_4690, _4691, _4692), float3(_4695, _4696, _4697));
        _4699 = _4698 * _4698;
        _4703 = (asin(min(max(dot(float3(_939, _940, _941), float3(_1022, _1023, _1024)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_939, _940, _941), float3(_3695, _3696, _3697)), -1.0f), 1.0f))) * 0.5f;
        _4704 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4695, _4696, _4697));
        _4714 = _4704 * _4704;
        _4737 = (_4653 + _4652) + _4654;
        _4741 = dot(float3(_4690, _4691, _4692), float3((_4652 / _4737), (_4653 / _4737), (_4654 / _4737)));
        _4745 = sqrt((_4741 * _4741) + (_4699 * 2.0f));
        _4763 = (_4741 * 3.0f) + (_4698 * 2.0f);
        _4770 = (((_4661 + _4652) * ((_4655 * 0.7f) + 1.0f)) * _4745) / ((_4763 * _4661) + _4652);
        _4771 = (((_4662 + _4653) * ((_4656 * 0.7f) + 1.0f)) * _4745) / ((_4763 * _4662) + _4653);
        _4772 = (((_4663 + _4654) * ((_4657 * 0.7f) + 1.0f)) * _4745) / ((_4763 * _4663) + _4654);
        _4776 = _4703 - (((_4714 * (((_4655 * 4.0f) * _4658) + (_4676 * 2.0f))) * (1.0f - ((_4658 * 2.0f) / _4676))) / _4679);
        _4783 = _4703 - (((_4714 * (((_4656 * 4.0f) * _4659) + (_4677 * 2.0f))) * (1.0f - ((_4659 * 2.0f) / _4677))) / _4680);
        _4790 = _4703 - (((_4714 * (((_4657 * 4.0f) * _4660) + (_4678 * 2.0f))) * (1.0f - ((_4660 * 2.0f) / _4678))) / _4681);
        _4798 = (1.0f - _937) * 2.1f;
        _4819 = (_937 * 0.31830987f) * saturate(_3709);
        _4866 = _4617;
        _4867 = _4618;
        _4868 = _4619;
        _4869 = (((_4610 * _3698) * _4617) * ((((((_4661 * _4655) / _4679) + ((_4652 * _4655) / _4664)) * _4798) * exp2((((_4776 * _4776) * -0.5f) / ((_4770 * _4770) + _4699)) * 1.442695f)) + _4511));
        _4870 = (((_4610 * _3699) * _4618) * ((((((_4662 * _4656) / _4680) + ((_4653 * _4656) / _4665)) * _4798) * exp2((((_4783 * _4783) * -0.5f) / ((_4771 * _4771) + _4699)) * 1.442695f)) + _4512));
        _4871 = (((_4610 * _3700) * _4619) * ((((((_4663 * _4657) / _4681) + ((_4654 * _4657) / _4666)) * _4798) * exp2((((_4790 * _4790) * -0.5f) / ((_4772 * _4772) + _4699)) * 1.442695f)) + _4513));
        _4872 = (_4819 * _4617);
        _4873 = (_4819 * _4618);
        _4874 = (_4819 * _4619);
        __defer_4604_4865 = true;
      } else {
        if (_3677) {
          if (_3552 == 97) {
            _4912 = ((_4514 * _3698) * _3493);
            _4913 = ((_4515 * _3699) * _3494);
            _4914 = ((_4516 * _3700) * _3495);
            _4915 = (_4545 * _3698);
            _4916 = (_4546 * _3699);
            _4917 = (_4547 * _3700);
            _4918 = _4511;
            _4919 = _4512;
            _4920 = _4513;
            _4921 = _3493;
            _4922 = _3494;
            _4923 = _3495;
            __defer_4544_4911 = true;
          } else {
            if ((uint)((int)(_3552) + (int)(-105)) < (uint)2) {
              _4866 = _3493;
              _4867 = _3494;
              _4868 = _3495;
              _4869 = _4511;
              _4870 = _4512;
              _4871 = _4513;
              _4872 = _4545;
              _4873 = _4546;
              _4874 = _4547;
              __defer_4604_4865 = true;
            } else {
              if (!(_3683 >= 999.9f)) {
                _4850 = ((max(0.002f, _3683) * 0.4f) / ((_3551 * 100.0f) + 0.1f));
              } else {
                _4850 = 1000.0f;
              }
              _4851 = _4850 * _4850;
              _4861 = (((_3551 * 0.25f) * (0.022082746f / (_4549 * _4549))) * max(0.0f, (0.3f - _3709))) * ((exp2(_4851 * -0.48089835f) * 3.0f) + exp2(_4851 * -1.442695f));
              _4885 = (_4861 + _4545);
              _4886 = (_4861 + _4546);
              _4887 = (_4861 + _4547);
              __defer_4544_4884 = true;
            }
          }
        } else {
          _4885 = _4545;
          _4886 = _4546;
          _4887 = _4547;
          __defer_4544_4884 = true;
        }
      }
      if (__defer_4604_4865) {
        _4899 = ((_4514 * _3698) * _4866);
        _4900 = ((_4515 * _3699) * _4867);
        _4901 = ((_4516 * _3700) * _4868);
        _4902 = (_4872 * _3698);
        _4903 = (_4873 * _3699);
        _4904 = (_4874 * _3700);
        _4905 = _4869;
        _4906 = _4870;
        _4907 = _4871;
        _4908 = _4866;
        _4909 = _4867;
        _4910 = _4868;
        __defer_4544_4898 = true;
      }
    }
    if (__defer_4544_4884) {
      _4888 = _4885 * _3698;
      _4889 = _4886 * _3699;
      _4890 = _4887 * _3700;
      _4892 = (_4514 * _3698) * _3493;
      _4894 = (_4515 * _3699) * _3494;
      _4896 = (_4516 * _3700) * _3495;
      bool __branch_chain_4884;
      if (_3552 == 97) {
        _4912 = _4892;
        _4913 = _4894;
        _4914 = _4896;
        _4915 = _4888;
        _4916 = _4889;
        _4917 = _4890;
        _4918 = _4511;
        _4919 = _4512;
        _4920 = _4513;
        _4921 = _3493;
        _4922 = _3494;
        _4923 = _3495;
        __branch_chain_4884 = true;
      } else {
        _4899 = _4892;
        _4900 = _4894;
        _4901 = _4896;
        _4902 = _4888;
        _4903 = _4889;
        _4904 = _4890;
        _4905 = _4511;
        _4906 = _4512;
        _4907 = _4513;
        _4908 = _3493;
        _4909 = _3494;
        _4910 = _3495;
        if (_3660) {
          _4912 = _4899;
          _4913 = _4900;
          _4914 = _4901;
          _4915 = _4902;
          _4916 = _4903;
          _4917 = _4904;
          _4918 = _4905;
          _4919 = _4906;
          _4920 = _4907;
          _4921 = _4908;
          _4922 = _4909;
          _4923 = _4910;
          __branch_chain_4884 = true;
        } else {
          _5053 = _4902;
          _5054 = _4903;
          _5055 = _4904;
          _5056 = _4905;
          _5057 = _4906;
          _5058 = _4907;
          _5059 = _4899;
          _5060 = _4900;
          _5061 = _4901;
          __branch_chain_4884 = false;
        }
      }
      if (__branch_chain_4884) {
        __defer_4544_4911 = true;
      }
    }
    if (__defer_4544_4898) {
      if (_3660) {
        _4912 = _4899;
        _4913 = _4900;
        _4914 = _4901;
        _4915 = _4902;
        _4916 = _4903;
        _4917 = _4904;
        _4918 = _4905;
        _4919 = _4906;
        _4920 = _4907;
        _4921 = _4908;
        _4922 = _4909;
        _4923 = _4910;
        __defer_4544_4911 = true;
      } else {
        _5053 = _4902;
        _5054 = _4903;
        _5055 = _4904;
        _5056 = _4905;
        _5057 = _4906;
        _5058 = _4907;
        _5059 = _4899;
        _5060 = _4900;
        _5061 = _4901;
      }
    }
    if (__defer_4544_4911) {
      if (and((_122 < 1000.0f), (_3127 == 0.0h))) {
        if (!(abs(_2620) > 0.99f)) {
          _4931 = -0.0f - _2621;
          _4933 = rsqrt(dot(float3(_4931, 0.0f, _2619), float3(_4931, 0.0f, _2619)));  // [sem: invLength]
          _4937 = (_4933 * _4931);
          _4938 = (_4933 * _2619);
        } else {
          _4937 = 1.0f;
          _4938 = 0.0f;
        }
        _4940 = -0.0f - (_2620 * _4938);
        _4943 = (_4938 * _2619) - (_4937 * _2621);
        _4944 = _4937 * _2620;
        _4946 = rsqrt(dot(float3(_4940, _4943, _4944), float3(_4940, _4943, _4944)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _4954 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4937, 0.0f, _4938), float3(_3278, _3279, _3281)), dot(float3((_4946 * _4940), (_4943 * _4946), (_4946 * _4944)), float3(_3278, _3279, _3281))), 0.0f);
        _4958 = _4954.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4959 = _4954.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4960 = _4954.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4962 = rsqrt(dot(float3(_4958, _4959, _4960), float3(_4958, _4959, _4960)));  // [sem: invLength]
        _4966 = (_4958 * _4962) + _3587;
        _4967 = (_4959 * _4962) + _3588;
        _4968 = (_4960 * _4962) + _3589;
        _4970 = rsqrt(dot(float3(_4966, _4967, _4968), float3(_4966, _4967, _4968)));  // [sem: invLength]
        _4971 = _4966 * _4970;
        _4972 = _4967 * _4970;
        _4973 = _4968 * _4970;
        _4985 = abs(((_103 * 2.0f) * _3568) + -1.0f);
        _4986 = abs(1.0f - ((_104 * 2.0f) * _3569));
        _4989 = saturate(_4985 * _4985);  // [sem: expr_sat]
        _4990 = saturate(_4986 * _4986);  // [sem: expr_sat]
        _5004 = dot(float3((-0.0f - _4971), (-0.0f - _4972), (-0.0f - _4973)), float3(_3695, _3696, _3697));
        _5006 = saturate(dot(float3(_4971, _4972, _4973), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
        _5008 = saturate(1.0f - _4509);  // [sem: expr_sat]
        _5009 = _5008 * _5008;
        _5011 = (_5009 * _5009) * _5008;
        _5027 = 1.0f - ((_4510 * _4510) * 0.9999f);
        _5034 = (max((((3.1830987e-05f / (_5027 * _5027)) * (0.5f / ((((_5006 * 0.9999f) + 0.0001f) * _5004) + (_5006 * ((_5004 * 0.9999f) + 0.0001f))))) * (lerp(_5011, 1.0f, 0.08f))), 0.0f) * saturate(_5004)) + (exp2(log2(saturate(dot(float3(_1022, _1023, _1024), float3(_4971, _4972, _4973)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5039 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_4990 * _4990) * (3.0f - (_4990 * 2.0f)))) * (1.0f - ((_4989 * _4989) * (3.0f - (_4989 * 2.0f)))));
        _5053 = _4915;
        _5054 = _4916;
        _5055 = _4917;
        _5056 = _4918;
        _5057 = _4919;
        _5058 = _4920;
        _5059 = ((((_5039 * _3698) * _4921) * _5034) + _4912);
        _5060 = ((((_5039 * _3699) * _4922) * _5034) + _4913);
        _5061 = ((((_5039 * _3700) * _4923) * _5034) + _4914);
      } else {
        _5053 = _4915;
        _5054 = _4916;
        _5055 = _4917;
        _5056 = _4918;
        _5057 = _4919;
        _5058 = _4920;
        _5059 = _4912;
        _5060 = _4913;
        _5061 = _4914;
      }
    }
    _5068 = _5053 + _3128;
    _5069 = _5054 + _3129;
    _5070 = _5055 + _3130;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5068 += _rndx_foliageTransR;
    _5069 += _rndx_foliageTransG;
    _5070 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5072 = _frameNumber.x;
    _5073 = (uint)((uint)(_5072)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5073)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5073)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5068)), (half)(half(_5069)), (half)(half(_5070)), 1.0f);
    }
    _5088 = ((uint)(_3552 & 24) > (uint)23);
    if (_3628) {
      _5105 = saturate(exp2((_3623 * _3623) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5095 = _cavityParams.z;
      _5105 = select((_5095 > 0.0f), select(_187, 0.0f, _1016), 1.0f);  // [sem: expr_sat]
    }
    _5107 = _cavityParams.x;
    _5127 = _lightingParams.x;
    _5129 = _sunDirection.y;
    bool __branch_chain_5104;
    if (_5129 > 0.0f) {
      __branch_chain_5104 = true;
    } else {
      _5133 = _moonDirection.y;
      if (_5129 > _5133) {
        __branch_chain_5104 = true;
      } else {
        __branch_chain_5104 = false;
      }
    }
    if (__branch_chain_5104) {
      _5136 = _sunDirection.x;
      _5137 = _sunDirection.z;
      _5142 = _5136;
      _5143 = _5129;
      _5144 = _5137;
    } else {
      _5139 = _moonDirection.x;
      _5140 = _moonDirection.z;
      _5142 = _5139;
      _5143 = _5133;
      _5144 = _5140;
    }
    if (and((_448 > 0.0f), (_3552 == 55))) {
      _5150 = saturate(dot(float3(_3535, _3536, _3537), float3(_1022, _1023, _1024)));  // [sem: expr_sat]
      _5153 = 1.0f - saturate(dot(float3(_2619, _2620, _2621), float3(_1022, _1023, _1024)));
      _5154 = _5153 * _5153;
      _5158 = (1.0f - ((_5154 * _5154) * _5153)) * 0.96f;
      _5165 = sqrt(((_5150 * _5150) * 0.354308f) + 0.645692f) * ((_449 * 0.9071999f) + 0.898f);
      _5166 = _5165 * 2.2256844f;
      _5167 = _5165 * 1.9968051f;
      _5168 = _5165 * 1.805706f;
      _5169 = _5165 * 1.6498927f;
      _5186 = 8.570963f / _5165;
      _5187 = _5186 * 0.4493f;
      _5188 = _5186 * 0.5008f;
      _5189 = _5186 * 0.5538f;
      _5190 = _5186 * 0.6061f;
      _5191 = _5187 * abs(_5166 - floor(_5166 + 0.5f));
      _5192 = _5188 * abs(_5167 - floor(_5167 + 0.5f));
      _5193 = _5189 * abs(_5168 - floor(_5168 + 0.5f));
      _5194 = _5190 * abs(_5169 - floor(_5169 + 0.5f));
      _5195 = _5187 - _5191;
      _5196 = _5188 - _5192;
      _5197 = _5189 - _5193;
      _5198 = _5190 - _5194;
      _5223 = exp2((_5195 * _5195) * -1.442695f) + exp2((_5191 * _5191) * -1.442695f);
      _5224 = exp2((_5196 * _5196) * -1.442695f) + exp2((_5192 * _5192) * -1.442695f);
      _5225 = exp2((_5197 * _5197) * -1.442695f) + exp2((_5193 * _5193) * -1.442695f);
      _5226 = exp2((_5198 * _5198) * -1.442695f) + exp2((_5194 * _5194) * -1.442695f);
      _5239 = _5158 * _448;
      _5240 = saturate((dot(float4(_5223, _5224, _5225, _5226), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5239;
      _5241 = saturate((dot(float4(_5223, _5224, _5225, _5226), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5239;
      _5242 = saturate((dot(float4(_5223, _5224, _5225, _5226), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5239;
      _5243 = _5142 - _422;
      _5244 = _5143 - _423;
      _5245 = _5144 - _424;
      _5247 = rsqrt(dot(float3(_5243, _5244, _5245), float3(_5243, _5244, _5245)));  // [sem: invLength]
      _5252 = saturate(dot(float3(_3535, _3536, _3537), float3((_5247 * _5243), (_5247 * _5244), (_5247 * _5245))));  // [sem: expr_sat]
      _5254 = saturate(dot(float3(_3535, _3536, _3537), float3(_5142, _5143, _5144)));  // [sem: expr_sat]
      _5257 = 1.0f - ((_5252 * _5252) * 0.9919f);
      _5260 = (_5150 * 2.0f) * _5254;
      _5271 = 1.0f - saturate(dot(float3(_2619, _2620, _2621), float3(_5142, _5143, _5144)));
      _5272 = _5271 * _5271;
      _5278 = ((_5127 * 0.96f) * (((0.0012891551f / max(((((_5254 + _5150) - _5260) * 0.09f) + _5260), 1e-05f)) * _5254) / (_5257 * _5257))) * (1.0f - ((_5272 * _5272) * _5271));
      _5289 = saturate(0.9875406f - ((1.0f - _5150) * 0.00161676f)) * _5158;
      _5309 = ((1.0f - _5240) * _5068);
      _5310 = ((1.0f - _5241) * _5069);
      _5311 = ((1.0f - _5242) * _5070);
      _5312 = (((((_3484 * _3493) * _5278) + (_5289 * (max(_2845, 0.0f) / max(((_2836 * _1863) + _2837), 0.001f)))) * _5240) + _2845);
      _5313 = (((((_3485 * _3494) * _5278) + (_5289 * (max(_2847, 0.0f) / max(((_2836 * _1864) + _2837), 0.001f)))) * _5241) + _2847);
      _5314 = (((((_3486 * _3495) * _5278) + (_5289 * (max(_2849, 0.0f) / max(((_2836 * _1865) + _2837), 0.001f)))) * _5242) + _2849);
    } else {
      _5309 = _5068;
      _5310 = _5069;
      _5311 = _5070;
      _5312 = _2845;
      _5313 = _2847;
      _5314 = _2849;
    }
    _5316 = _underwaterLightExtinction;
    if (!(_5316 == 0.0f)) {
      _5320 = _atmosphereSeaBaseline;
      _5322 = _viewPos.y;
      _5323 = _underwaterExtinctionStartDepth;
      _5326 = _underwaterExtinctionEndDepth;
      _5332 = (-0.0f - saturate(((_5320 - _5323) - _5322) / (_5326 - _5323)));
    } else {
      _5332 = -0.0f;
    }
    _5334 = _underwatertExtinctionScale.x;
    _5338 = _exposure0.x;
    _5340 = _inverseExposureBoostMax;
    _5344 = exp2((((_5332 * _5316) * _5334) / min(_5340, max(1.0f, _5338))) * 1.442695f);
    _5357 = select(_3625, 1.0f, (select((_5107 == 0.0f), 1.0f, _5105) * select(and(_186, _5088), (1.0f - _1016), 1.0f)));
    _5361 = min(60000.0f, ((_5312 - min(0.0f, (-0.0f - (_5059 * _5344)))) * _5357));
    _5362 = min(60000.0f, ((_5313 - min(0.0f, (-0.0f - (_5060 * _5344)))) * _5357));
    _5363 = min(60000.0f, ((_5314 - min(0.0f, (-0.0f - (_5061 * _5344)))) * _5357));
    _5365 = _renderParams.x;
    _5366 = 1.0f - _5365;
    _5373 = half((_5365 * _3496) + _5366);
    _5374 = half((_5365 * _3497) + _5366);
    _5375 = half((_5365 * _3498) + _5366);
    _5376 = _3552 & -5;
    if (!or(((uint)((int)(_3552) + (int)(-53)) < (uint)2), (_5376 == 33))) {
      if (_5376 == 51) {
        _5392 = _3127;
        _5393 = saturate(((float(_5373) + float(_5374)) + float(_5375)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5392 = _3127;
        _5393 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5392 = 0.0h;
      _5393 = 1.0f;  // [sem: expr_sat]
    }
    _5394 = float(_5392);
    _5395 = float(_5373);
    _5396 = float(_5374);
    _5397 = float(_5375);
    _5403 = (0.7f / min(max(max(max(_5395, _5396), _5397), 0.01f), 0.7f)) * _5393;
    _5410 = ((_5403 * _5395) + -0.04f) * _5394;
    _5411 = ((_5403 * _5396) + -0.04f) * _5394;
    _5412 = ((_5403 * _5397) + -0.04f) * _5394;
    _5413 = _5410 + 0.04f;
    _5414 = _5411 + 0.04f;
    _5415 = _5412 + 0.04f;
    if (or(_3654, or(_3719, or(_3718, or((_3552 == 33), (_3552 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5427 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1030), (1.0f - max(0.02f, float(_278)))), 0.0f);
      _5431 = _5427.x;
      _5432 = _5427.y;
    } else {
      _5431 = _2836;
      _5432 = _2837;
    }
    _5436 = (_5431 * _5413) + _5432;
    _5437 = (_5431 * _5414) + _5432;
    _5438 = (_5431 * _5415) + _5432;
    _5440 = (1.0f - _5431) - _5432;
    _5447 = ((0.96f - _5410) * 0.04761905f) + _5413;
    _5448 = ((0.96f - _5411) * 0.04761905f) + _5414;
    _5449 = ((0.96f - _5412) * 0.04761905f) + _5415;
    _5466 = saturate(1.0f - _3122);  // [sem: expr_sat]
    _5467 = (((_5436 * _5447) / (1.0f - (_5440 * _5447))) * _5440) * _5466;
    _5468 = (((_5437 * _5448) / (1.0f - (_5440 * _5448))) * _5440) * _5466;
    _5469 = (((_5438 * _5449) / (1.0f - (_5440 * _5449))) * _5440) * _5466;
    _5480 = float(1.0h - _5392);
    _5490 = half(((_5480 * _5395) * saturate((1.0f - _5436) - _5467)) + _5467);
    _5491 = half(((_5480 * _5396) * saturate((1.0f - _5437) - _5468)) + _5468);
    _5492 = half(((_5480 * _5397) * saturate((1.0f - _5438) - _5469)) + _5469);
    if (_3552 == 65) {
      _5501 = _exposure2.x;
      _5502 = max(1e-06f, _5501);
      _5510 = (exp2(log2(saturate(dot(float3(_3535, _3536, _3537), float3(_1022, _1023, _1024)))) * 16.0f) * 50.265484f) / (((_5502 * _5502) * 1e+06f) + 1.0f);
      _5527 = (((((float(_5490) * _5309) * _5510) - _5309) * _980) + _5309);
      _5528 = (((((float(_5491) * _5310) * _5510) - _5310) * _980) + _5310);
      _5529 = (((((float(_5492) * _5311) * _5510) - _5311) * _980) + _5311);
    } else {
      _5527 = _5309;
      _5528 = _5310;
      _5529 = _5311;
    }
    _5534 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x) * 0.31830987f;
    _5542 = _renderParams2.x;
    if (and(_3625, (_5542 == 0.0f))) {
      _5556 = true;
      _5557 = (half)(exp2((half)((half)(log2(_5490)) * 0.5h)));
      _5558 = (half)(exp2((half)((half)(log2(_5491)) * 0.5h)));
      _5559 = (half)(exp2((half)((half)(log2(_5492)) * 0.5h)));
    } else {
      _5556 = false;
      _5557 = _5490;
      _5558 = _5491;
      _5559 = _5492;
    }
    _5560 = float(_5557);
    _5561 = float(_5558);
    _5562 = float(_5559);
    _5566 = (min(65535.0f, _5056) + _3131) + (_5560 * ((_5534 * _3484) + _5527));
    _5567 = (min(65535.0f, _5057) + _3132) + (_5561 * ((_5534 * _3485) + _5528));
    _5568 = (min(65535.0f, _5058) + _3133) + (_5562 * ((_5534 * _3486) + _5529));
    _5597 = exp2((saturate(_450) * 20.0f) + -8.0f) + -0.00390625f;
    _5598 = _5597 * select((_447 < 0.04045f), (_447 * 0.07739938f), exp2(log2((_447 + 0.055f) * 0.94786733f) * 2.4f));
    _5599 = _5597 * select((_448 < 0.04045f), (_448 * 0.07739938f), exp2(log2((_448 + 0.055f) * 0.94786733f) * 2.4f));
    _5600 = _5597 * select((_449 < 0.04045f), (_449 * 0.07739938f), exp2(log2((_449 + 0.055f) * 0.94786733f) * 2.4f));
    _5613 = ((_5598 * 0.61312f) + (_5599 * 0.33951f)) + (_5600 * 0.04737f);
    _5614 = ((_5598 * 0.0702f) + (_5599 * 0.91636f)) + (_5600 * 0.01345f);
    _5615 = ((_5598 * 0.02062f) + (_5599 * 0.10958f)) + (_5600 * 0.8698f);
    if (_373) {
      _5621 = (_5613 + _5566);
      _5622 = (_5614 + _5567);
      _5623 = (_5615 + _5568);
    } else {
      _5621 = _5566;
      _5622 = _5567;
      _5623 = _5568;
    }
    _5633 = (_5621 * select(_5556, _5560, 1.0f)) + (_5394 * _5361);
    _5634 = (_5622 * select(_5556, _5561, 1.0f)) + (_5394 * _5362);
    _5635 = (_5623 * select(_5556, _5562, 1.0f)) + (_5394 * _5363);
    if (!or(or(or(_130, _132), _134), _136)) {
      _5637 = QuadReadLaneAt(_5633, 0);
      _5638 = QuadReadLaneAt(_5634, 0);
      _5639 = QuadReadLaneAt(_5635, 0);
      _5640 = QuadReadLaneAt(_5633, 1);
      _5641 = QuadReadLaneAt(_5634, 1);
      _5642 = QuadReadLaneAt(_5635, 1);
      _5646 = QuadReadLaneAt(_5633, 2);
      _5647 = QuadReadLaneAt(_5634, 2);
      _5648 = QuadReadLaneAt(_5635, 2);
      _5652 = QuadReadLaneAt(_5633, 3);
      _5653 = QuadReadLaneAt(_5634, 3);
      _5654 = QuadReadLaneAt(_5635, 3);
      _5662 = ((((_5640 + _5637) + _5646) + _5652) * 0.25f);
      _5663 = ((((_5641 + _5638) + _5647) + _5653) * 0.25f);
      _5664 = ((((_5642 + _5639) + _5648) + _5654) * 0.25f);
    } else {
      _5662 = _5633;
      _5663 = _5634;
      _5664 = _5635;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _5669 = dot(float3(_5662, _5663, _5664), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _5662), min(60000.0f, _5663), min(60000.0f, _5664), min(60000.0f, select((_1621 != 0), (-0.0f - _5669), _5669)));
    }
    if (_5088) {
      _5690 = and((_5392 == 0.0h), and(and((_5557 < 0.010002136h), (_5558 < 0.010002136h)), (_5559 < 0.010002136h)));
    } else {
      _5690 = false;
    }
    _5691 = (_3552 == 96);
    if (or(or(_5088, or(_5691, _3625)), and((_122 <= 10.0f), _3654))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5361)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5362)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5363)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2589)))))));
      _5716 = _enableSpecularBlur;
      if (or(_5691, or(_3625, (_5716 != 0)))) {
        _5729 = (_5621 + _5361);
        _5730 = (_5622 + _5362);
        _5731 = (_5623 + _5363);
      } else {
        _5729 = _5621;
        _5730 = _5622;
        _5731 = _5623;
      }
    } else {
      _5729 = (_5621 + _5361);
      _5730 = (_5622 + _5362);
      _5731 = (_5623 + _5363);
    }
    if (and(_373, ((uint)((int)(_3552) + (int)(-51)) > (uint)16))) {
      _5736 = dot(float3(_5613, _5614, _5615), float3(0.212671f, 0.71516f, 0.072169f));
      _5740 = max((max(_5736, 1.0f) / max(_5736, 0.1f)), 0.0f);
      _5751 = ((_5729 - _5613) + (_5740 * _5613));
      _5752 = ((_5730 - _5614) + (_5740 * _5614));
      _5753 = ((_5731 - _5615) + (_5740 * _5615));
    } else {
      _5751 = _5729;
      _5752 = _5730;
      _5753 = _5731;
    }
    _5754 = min(60000.0f, _5751);
    _5755 = min(60000.0f, _5752);
    _5756 = min(60000.0f, _5753);
    if (!_127) {
      [branch]
      if (_5690) {
        _5761 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _5762 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _5763 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _5768 = (_5761 + _5754);
        _5769 = (_5762 + _5755);
        _5770 = (_5763 + _5756);
      } else {
        _5768 = _5754;
        _5769 = _5755;
        _5770 = _5756;
      }
      _5772 = _renderParams.y;
      if (!(_5772 == 0.0f)) {
        _5776 = _exposure3.w;
        _5779 = dot(float3(_5768, _5769, _5770), float3(0.212671f, 0.71516f, 0.072169f));
        _5780 = min((max(0.01f, _5776) * 4096.0f), _5779);
        _5784 = max(1e-09f, _5779);
        _5789 = ((_5780 * _5768) / _5784);
        _5790 = ((_5780 * _5769) / _5784);
        _5791 = ((_5780 * _5770) / _5784);
      } else {
        _5789 = _5768;
        _5790 = _5769;
        _5791 = _5770;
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
        float _rndx_ao = lerp(1.0f, float(_956.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5789 *= _rndx_ao;
        _5790 *= _rndx_ao;
        _5791 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_5789, _5790, _5791, 1.0f);
    }
  }
}
