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

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t189, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t185, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t58, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t69, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t70, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t71, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t72, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t51, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t49, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t75, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t76, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t52, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t60, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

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
  int _469;
  half _511;
  half _512;
  half _513;
  half _514;
  half _522;
  half _523;
  half _524;
  half _525;
  int _526;
  int _527;
  float _528;
  float _529;
  bool _630;
  float _852;
  float _853;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1109;
  float _1110;
  float _1111;
  float _1112;
  int _1118;
  half _1119;
  float _1120;
  float _1121;
  float _1122;
  float _1123;
  float _1152;
  half _1153;
  float _1155;
  float _1181;
  float _1182;
  float _1189;
  float _1190;
  float _1191;
  float _1192;
  half _1193;
  float _1199;
  float _1200;
  float _1201;
  float _1202;
  half _1203;
  half _1264;
  float _1281;
  float _1697;
  half _1698;
  float _1699;
  float _1700;
  float _1701;
  int _1702;
  float _1703;
  float _1704;
  float _1705;
  float _1706;
  float _1707;
  float _1708;
  bool _1761;
  bool _1764;
  bool _1765;
  float _1783;
  float _1794;
  float _1795;
  float _1805;
  half _1806;
  half _1807;
  float _1808;
  half _1809;
  half _1810;
  half _1811;
  float _1823;
  bool _1846;
  float _1855;
  float _1896;
  float _1897;
  float _1985;
  float _2063;
  float _2234;
  float _2235;
  float _2236;
  float _2237;
  int _2238;
  float _2401;
  int _2402;
  float _2459;
  float _2471;
  float _2503;
  float _2590;
  float _2591;
  float _2592;
  float _2593;
  float _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2602;
  float _2603;
  float _2604;
  float _2605;
  float _2606;
  float _2631;
  float _2656;
  bool _2668;
  half _2711;
  int _2712;
  float _2713;
  float _2714;
  float _2715;
  float _2741;
  float _2908;
  float _2927;
  float _2931;
  half _2958;
  half _2961;
  half _2962;
  float _3067;
  float _3068;
  float _3087;
  float _3105;
  float _3207;
  int _3208;
  int _3209;
  float _3210;
  float _3211;
  float _3212;
  float _3213;
  float _3368;
  float _3369;
  float _3370;
  float _3371;
  float _3436;
  float _3449;
  float _3450;
  float _3451;
  float _3505;
  float _3506;
  float _3570;
  float _3571;
  float _3572;
  float _3641;
  float _3642;
  float _3643;
  float _3658;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  bool _3724;
  bool _3725;
  float _3763;
  float _3764;
  float _3765;
  float _3766;
  float _3832;
  float _3835;
  float _3836;
  float _3837;
  float _3838;
  float _3873;
  float _3874;
  float _3875;
  float _3890;
  float _3891;
  float _3892;
  float _3893;
  float _3922;
  float _3923;
  float _3924;
  float _3925;
  float _3926;
  half _3933;
  half _3934;
  half _3935;
  half _3936;
  half _3937;
  float _3938;
  float _3944;
  half _3945;
  half _3946;
  half _3947;
  half _3948;
  half _3949;
  float _3950;
  float _3951;
  float _3952;
  float _3953;
  float _3954;
  float _3955;
  half _3996;
  half _3997;
  half _3998;
  float _4013;
  float _4014;
  float _4015;
  float _4035;
  float _4100;
  float _4198;
  float _4199;
  float _4200;
  bool _4260;
  bool _4280;
  bool _4282;
  bool _4283;
  float _4300;
  int _4301;
  float _4302;
  float _4303;
  float _4304;
  float _4305;
  float _4349;
  float _4386;
  float _4393;
  float _4394;
  float _4395;
  bool _4419;
  bool _4422;
  bool _4423;
  float _4440;
  float _4441;
  float _4442;
  float _4483;
  float _4750;
  float _4751;
  float _4752;
  float _4753;
  float _4754;
  float _4755;
  float _4756;
  float _4757;
  float _4758;
  float _4930;
  float _4931;
  float _4932;
  float _4933;
  float _4934;
  float _4935;
  float _4936;
  float _4937;
  float _4938;
  float _5028;
  float _5029;
  float _5030;
  float _5069;
  float _5070;
  float _5071;
  float _5074;
  float _5075;
  float _5076;
  float _5104;
  float _5105;
  float _5106;
  float _5107;
  float _5108;
  float _5109;
  float _5175;
  float _5176;
  float _5177;
  float _5178;
  float _5179;
  float _5180;
  float _5181;
  float _5182;
  float _5214;
  float _5215;
  float _5216;
  float _5217;
  float _5218;
  float _5219;
  float _5220;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float _5236;
  float _5237;
  float _5238;
  float _5555;
  float _5581;
  float _5582;
  float _5583;
  float _5584;
  float _5585;
  float _5586;
  float _5587;
  float _5588;
  float _5589;
  float _5600;
  float _5601;
  float _5602;
  float _5603;
  float _5604;
  float _5605;
  float _5606;
  float _5607;
  float _5608;
  float _5609;
  float _5610;
  float _5611;
  float _5625;
  float _5626;
  float _5741;
  float _5742;
  float _5743;
  float _5744;
  float _5745;
  float _5746;
  float _5747;
  float _5748;
  float _5749;
  float _5793;
  half _5842;
  half _5843;
  half _5844;
  float _5859;
  float _5894;
  float _5895;
  float _5988;
  float _5989;
  float _5990;
  float _6049;
  float _6050;
  float _6051;
  float _6084;
  float _6085;
  float _6086;
  bool _6112;
  float _6145;
  float _6146;
  float _6147;
  float _6167;
  float _6168;
  float _6169;
  float _6184;
  float _6185;
  float _6186;
  float _6205;
  float _6206;
  float _6207;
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
  half _285;
  half _286;
  half _287;
  half _291;
  half _292;
  half _293;
  half _309;
  half _310;
  half _311;
  bool _316;
  half _318;
  uint _336;
  uint _344;
  uint _352;
  uint _360;
  uint _368;
  uint _376;
  uint _384;
  uint _392;
  uint _400;
  uint _408;
  uint _416;
  uint _424;
  uint _432;
  uint _440;
  uint _448;
  uint _456;
  int _498;
  int _499;
  int4 _532;
  int _537;
  int _541;
  int _545;
  int _549;
  float _576;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  int _589;
  int _590;
  int _591;
  int _592;
  float _632;
  float _637;
  float _639;
  bool _658;
  int4 _687;
  float _706;
  float _707;
  float _708;
  float _710;
  float _714;
  float _715;
  float _716;
  float _732;
  float _733;
  float _734;
  float _736;
  float _755;
  float _756;
  float _757;
  float _759;
  float _778;
  float _779;
  float _780;
  float _782;
  bool _787;
  float _788;
  float _801;
  float _802;
  float _803;
  float _804;
  float _809;
  float _812;
  float _815;
  float _818;
  float _821;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  float _861;
  bool _870;
  float _879;
  float _880;
  float _881;
  float _882;
  float _883;
  float _884;
  float _889;
  float _890;
  float _891;
  float _892;
  float _896;
  float _905;
  float _906;
  float _907;
  float _908;
  half4 _910;
  uint _920;
  half4 _921;
  uint _934;
  half4 _935;
  half4 _948;
  float _958;
  float _959;
  float _960;
  float4 _962;
  float4 _969;
  float4 _979;
  float4 _989;
  bool _1006;
  float _1008;
  float _1010;
  float _1046;
  float _1047;
  float _1048;
  float _1049;
  float _1051;
  float _1052;
  float _1053;
  float _1054;
  bool _1055;
  bool _1057;
  bool _1061;
  float4 _1066;
  uint _1094;
  int _1096;
  float4 _1103;
  bool _1127;
  float _1134;
  float _1165;
  float _1166;
  float _1168;
  float _1169;
  float _1170;
  float _1184;
  float4 _1205;
  float4 _1212;
  float4 _1222;
  float4 _1232;
  float _1245;
  float _1246;
  float _1247;
  float _1249;
  float _1250;
  float _1251;
  float _1252;
  float _1265;
  float _1282;
  float _1283;
  float _1284;
  float _1285;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1295;
  float _1299;
  float _1300;
  float _1301;
  float _1305;
  float _1306;
  float _1307;
  float _1314;
  float _1324;
  float _1325;
  float _1326;
  float _1327;
  float _1328;
  float _1329;
  float _1338;
  float _1343;
  float _1349;
  float _1350;
  float _1354;
  float _1355;
  float _1360;
  float _1361;
  float _1362;
  float _1363;
  float _1375;
  float _1379;
  float _1389;
  float _1390;
  float _1394;
  float _1396;
  float _1397;
  float _1410;
  float _1420;
  float _1421;
  float _1422;
  float _1431;
  float2 _1440;
  float2 _1443;
  float2 _1446;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  float _1457;
  float _1458;
  float _1459;
  float _1460;
  float _1461;
  float _1462;
  float _1463;
  float _1464;
  float _1465;
  float _1466;
  float _1467;
  float _1468;
  float _1469;
  float _1470;
  float _1480;
  float _1481;
  float _1482;
  float _1483;
  float _1484;
  float _1485;
  float _1493;
  float _1494;
  float _1495;
  float _1496;
  float _1498;
  float _1499;
  float _1500;
  float _1501;
  float _1502;
  float _1503;
  float _1506;
  float _1507;
  float _1508;
  float _1518;
  float _1541;
  float _1545;
  float _1549;
  float _1567;
  float _1574;
  float _1575;
  float _1576;
  float _1585;
  float _1592;
  float _1599;
  float _1627;
  float _1628;
  float _1629;
  float _1630;
  float _1631;
  float _1641;
  float _1642;
  float _1643;
  float4 _1645;
  float4 _1652;
  float4 _1662;
  float4 _1672;
  float _1715;
  float _1716;
  float _1717;
  half2 _1719;
  half2 _1726;
  half2 _1735;
  half2 _1744;
  float _1751;
  bool _1758;
  bool _1770;
  bool _1771;
  float _1773;
  bool _1776;
  bool _1778;
  uint _1785;
  half _1796;
  bool _1800;
  int _1812;
  bool _1813;
  bool _1814;
  bool _1815;
  float _1816;
  float _1817;
  float _1818;
  float _1819;
  float _1824;
  int _1825;
  bool _1826;
  float _1883;
  float2 _1890;
  float _1899;
  float _1902;
  float _1903;
  float _1911;
  float _1917;
  float _1918;
  int _1921;
  int _1922;
  float _1923;
  float _1924;
  float _1929;
  float _1930;
  int4 _1932;
  int _1955;
  float _1993;
  float _1994;
  float _1995;
  float _1996;
  float _2000;
  float _2017;
  float _2018;
  float _2021;
  bool _2036;
  float _2038;
  float _2040;
  bool _2044;
  float _2069;
  float _2074;
  float _2075;
  float _2076;
  float _2077;
  float _2078;
  float _2079;
  float _2080;
  float _2081;
  float _2083;
  float _2096;
  float _2097;
  float _2098;
  float _2099;
  int _2101;
  int _2102;
  int _2103;
  int _2104;
  bool _2126;
  int _2128;
  bool _2130;
  int _2132;
  bool _2134;
  int _2136;
  bool _2138;
  bool _2151;
  bool _2153;
  bool _2162;
  bool _2184;
  int4 _2240;
  float _2259;
  float _2260;
  float _2261;
  float _2263;
  float _2268;
  float _2283;
  float _2284;
  float _2285;
  float _2287;
  float _2292;
  float _2307;
  float _2308;
  float _2309;
  float _2311;
  float _2316;
  float _2331;
  float _2332;
  float _2333;
  float _2335;
  float _2340;
  float _2343;
  float _2360;
  float _2361;
  float _2362;
  float _2363;
  float _2368;
  float _2370;
  float _2372;
  float _2374;
  float _2376;
  float _2377;
  float _2378;
  float _2379;
  int _2382;
  int _2383;
  int _2391;
  int _2393;
  float _2412;
  uint _2413;
  half4 _2415;
  uint _2420;
  half4 _2421;
  half4 _2426;
  half4 _2431;
  float _2436;
  float _2445;
  float _2450;
  float _2463;
  float _2466;
  bool _2467;
  bool _2472;
  float _2473;
  float _2475;
  float4 _2478;
  float _2483;
  float _2485;
  float _2487;
  float _2488;
  float _2489;
  float _2490;
  float _2545;
  float _2562;
  float _2563;
  float _2564;
  float _2569;
  float _2585;
  float _2613;
  float _2614;
  float _2615;
  float _2622;
  float _2623;
  float _2624;
  float _2632;
  float _2638;
  float _2648;
  float _2649;
  float _2650;
  float _2651;
  bool _2657;
  bool _2660;
  bool _2670;
  half _2673;
  uint _2696;
  int _2698;
  float4 _2705;
  float _2717;
  float _2721;
  float _2722;
  float _2723;
  float _2729;
  float _2732;
  float _2742;
  float _2745;
  float _2746;
  float _2747;
  float _2748;
  float _2753;
  float _2758;
  float _2760;
  float _2762;
  float _2786;
  float _2790;
  float _2794;
  float _2798;
  float _2828;
  float _2844;
  float _2847;
  float _2848;
  float _2849;
  float _2850;
  int _2859;
  bool _2862;
  float _2864;
  float _2868;
  float _2873;
  float _2899;
  float _2910;
  float _2916;
  float _2937;
  float _2941;
  half _2947;
  half _2953;
  float _2963;
  float _2964;
  float _2965;
  float _2978;
  float _2979;
  float _2980;
  float _2981;
  float _3021;
  float _3026;
  float _3027;
  float _3028;
  float _3029;
  float _3030;
  float _3038;
  float _3040;
  float _3055;
  bool _3057;
  float _3069;
  float _3070;
  bool _3072;
  float _3106;
  bool _3108;
  float _3119;
  float _3120;
  int _3123;
  int _3124;
  float _3125;
  float _3126;
  int4 _3136;
  int _3143;
  float _3172;
  float _3173;
  float _3174;
  float _3175;
  float _3190;
  float _3191;
  float _3192;
  float _3193;
  bool _3214;
  uint _3215;
  half4 _3217;
  float _3230;
  uint _3236;
  half4 _3237;
  float _3250;
  half4 _3260;
  float _3273;
  half4 _3283;
  float _3296;
  float _3318;
  float _3320;
  float _3322;
  float _3324;
  float _3325;
  float _3333;
  float _3340;
  float _3347;
  float _3372;
  float _3373;
  float _3374;
  float _3387;
  float _3397;
  float _3398;
  float _3399;
  float _3411;
  float _3416;
  bool _3417;
  int _3419;
  bool _3439;
  float _3440;
  float _3441;
  float _3442;
  float _3443;
  float _3453;
  float _3454;
  float _3455;
  bool _3457;
  float _3458;
  float _3459;
  float _3460;
  float2 _3475;
  float2 _3481;
  float _3488;
  float _3489;
  float _3491;
  float _3499;
  float _3501;
  float _3508;
  float _3511;
  float _3512;
  float _3514;
  float _3522;
  float _3523;
  float _3524;
  float4 _3529;
  float _3533;
  float _3534;
  float _3535;
  float _3537;
  float _3541;
  float _3542;
  float _3543;
  float _3545;
  float2 _3558;
  float _3565;
  float _3578;
  float2 _3583;
  float2 _3588;
  float _3592;
  float _3594;
  float _3611;
  float _3615;
  float _3616;
  float _3617;
  float _3624;
  float2 _3648;
  float _3665;
  float _3672;
  float _3673;
  float _3674;
  float _3695;
  float4 _3705;
  bool _3735;
  float4 _3757;
  float _3773;
  float _3776;
  float _3789;
  float _3790;
  float _3791;
  float _3796;
  float _3801;
  float _3812;
  float _3830;
  float _3842;
  bool _3843;
  float _3846;
  float _3894;
  float _3895;
  float _3896;
  float _3901;
  float _3904;
  float _3911;
  float _3912;
  half4 _3957;
  float _3962;
  float _3963;
  float _3964;
  uint _3968;
  float _3984;
  float _3985;
  float _3986;
  float _3988;
  bool _4001;
  float _4042;
  float _4043;
  float _4044;
  float _4045;
  float _4051;
  float _4056;
  float _4062;
  float _4070;
  float _4077;
  float2 _4105;
  float _4127;
  float _4145;
  float _4146;
  float _4147;
  float _4163;
  float _4171;
  float _4183;
  float _4186;
  float _4192;
  float _4220;
  float _4222;
  float _4229;
  float _4230;
  float _4231;
  float _4232;
  float _4252;
  float _4253;
  float _4254;
  float _4262;
  float _4263;
  bool _4266;
  bool _4269;
  bool _4277;
  float _4284;
  float _4285;
  float _4286;
  uint16_t _4288;
  float _4310;
  float _4311;
  float _4312;
  float _4313;
  float _4324;
  float _4329;
  float _4330;
  float _4331;
  float _4333;
  float _4334;
  float _4335;
  float _4336;
  bool _4339;
  float _4341;
  bool _4342;
  float _4355;
  float _4365;
  float _4366;
  float _4367;
  float _4368;
  int _4369;
  bool _4370;
  bool _4373;
  float _4387;
  float _4396;
  float _4397;
  bool _4399;
  float _4401;
  float _4402;
  float _4403;
  float _4428;
  float _4443;
  float _4444;
  float _4445;
  float _4446;
  float _4447;
  float _4448;
  float _4449;
  float _4451;
  float _4452;
  float _4453;
  float _4454;
  float _4455;
  float _4456;
  float _4458;
  float _4460;
  float _4461;
  float _4463;
  bool _4464;
  bool _4465;
  bool _4466;
  float _4497;
  float _4501;
  float4 _4506;
  float _4510;
  float _4511;
  float _4512;
  float _4513;
  float _4524;
  float _4525;
  float _4531;
  float _4535;
  float _4536;
  float _4537;
  float _4541;
  float _4542;
  float _4543;
  float _4550;
  float _4554;
  float _4561;
  float _4562;
  float _4563;
  float _4564;
  float _4565;
  float _4566;
  float _4568;
  float _4582;
  float _4583;
  float _4590;
  float _4599;
  float _4604;
  float _4610;
  float _4611;
  float _4615;
  float _4616;
  float _4621;
  float _4622;
  float _4623;
  float _4624;
  float _4636;
  float _4640;
  float _4650;
  float _4651;
  float _4655;
  float _4657;
  float _4658;
  float _4671;
  float _4678;
  float _4679;
  float _4689;
  float _4700;
  float _4705;
  float _4724;
  float _4726;
  float _4728;
  float _4730;
  float _4737;
  float _4738;
  float _4739;
  float _4746;
  float _4747;
  float _4748;
  bool _4760;
  bool _4761;
  bool _4762;
  float _4777;
  float _4783;
  float _4784;
  float _4785;
  float _4786;
  float _4787;
  float _4788;
  float _4789;
  float _4796;
  float _4809;
  float _4812;
  float _4813;
  float _4815;
  float _4818;
  float _4819;
  float _4820;
  float _4824;
  float _4825;
  float _4826;
  float _4827;
  float _4828;
  float _4829;
  float _4841;
  float _4845;
  float _4849;
  float _4850;
  float _4851;
  float _4852;
  float _4864;
  float _4868;
  float _4884;
  float _4889;
  float _4890;
  float _4900;
  float _4925;
  float _4941;
  float _4942;
  float _4943;
  float _4944;
  float _4947;
  float _4948;
  float _4949;
  float _4954;
  float _4955;
  float _4982;
  float _4985;
  float _4986;
  float _4988;
  float _4991;
  float _4992;
  float _4996;
  float _4997;
  float _4998;
  float _5000;
  float _5001;
  float _5013;
  float _5017;
  float _5038;
  float _5050;
  float _5054;
  float _5061;
  float _5081;
  float _5090;
  float _5112;
  float _5116;
  float _5117;
  float _5118;
  float _5119;
  float _5120;
  float _5121;
  float _5123;
  float _5124;
  float _5125;
  float _5126;
  float _5127;
  float _5128;
  float _5129;
  float _5131;
  float _5133;
  float _5135;
  float _5146;
  float _5149;
  float _5204;
  float _5205;
  float _5206;
  float _5228;
  float _5240;
  float _5244;
  float _5245;
  float _5247;
  float _5252;
  float _5260;
  float _5266;
  float _5268;
  float _5273;
  float _5288;
  float _5298;
  float _5301;
  float _5303;
  float _5319;
  float _5320;
  float _5321;
  float _5328;
  float2 _5337;
  float2 _5340;
  float2 _5343;
  float _5352;
  float _5353;
  float _5354;
  float _5355;
  float _5356;
  float _5357;
  float _5358;
  float _5359;
  float _5360;
  float _5361;
  float _5362;
  float _5363;
  float _5364;
  float _5365;
  float _5366;
  float _5367;
  float _5368;
  float _5369;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5383;
  float _5384;
  float _5392;
  float _5393;
  float _5394;
  float _5395;
  float _5397;
  float _5398;
  float _5399;
  float _5400;
  float _5401;
  float _5402;
  float _5406;
  float _5407;
  float _5417;
  float _5440;
  float _5444;
  float _5448;
  float _5466;
  float _5473;
  float _5474;
  float _5475;
  float _5479;
  float _5486;
  float _5493;
  float _5503;
  float _5524;
  float _5556;
  float _5566;
  float _5590;
  float _5591;
  float _5592;
  float _5594;
  float _5596;
  float _5598;
  float _5619;
  float _5621;
  float _5628;
  float _5631;
  float _5632;
  float _5634;
  float4 _5642;
  float _5646;
  float _5647;
  float _5648;
  float _5650;
  float _5654;
  float _5655;
  float _5656;
  float _5658;
  float _5659;
  float _5660;
  float _5661;
  float _5673;
  float _5674;
  float _5677;
  float _5678;
  float _5692;
  float _5694;
  float _5696;
  float _5697;
  float _5699;
  float _5715;
  float _5722;
  float _5727;
  float _5756;
  float _5757;
  float _5758;
  uint _5761;
  bool _5776;
  float _5808;
  float _5812;
  float _5813;
  float _5814;
  float _5817;
  half _5824;
  half _5825;
  half _5826;
  half _5849;
  float _5850;
  float _5851;
  float _5852;
  float _5860;
  float _5866;
  float _5873;
  float _5874;
  float _5875;
  float _5876;
  float _5877;
  float _5878;
  float2 _5890;
  float _5899;
  float _5900;
  float _5901;
  float _5903;
  float _5910;
  float _5911;
  float _5912;
  float _5929;
  float _5930;
  float _5931;
  float _5932;
  float _5943;
  half _5953;
  half _5954;
  half _5955;
  float _5957;
  float _5958;
  float _5959;
  float _5963;
  float _5971;
  float _5994;
  float _5995;
  float _5996;
  float _6025;
  float _6026;
  float _6027;
  float _6028;
  float _6041;
  float _6042;
  float _6043;
  float _6055;
  float _6056;
  float _6057;
  float _6059;
  float _6060;
  float _6061;
  float _6062;
  float _6063;
  float _6064;
  float _6068;
  float _6069;
  float _6070;
  float _6074;
  float _6075;
  float _6076;
  float _6091;
  float _6152;
  float _6156;
  float _6170;
  float _6171;
  float _6172;
  float _6177;
  float _6178;
  float _6179;
  float _6195;
  float _6196;
  float _6200;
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
    _285 = _284 * _280;
    _286 = _284 * _281;
    _287 = _284 * _282;
    _291 = saturate((half)(_161 * _161));  // [sem: expr_sat]
    _292 = saturate((half)(_165 * _165));  // [sem: expr_sat]
    _293 = saturate((half)(_170 * _170));  // [sem: expr_sat]
    // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_292 * 0.3395996h)) + ((half)(_291 * 0.61328125h)))) + ((half)(_293 * 0.04736328h))));
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_292 * 0.9165039h)) + ((half)(_291 * 0.07019043h)))) + ((half)(_293 * 0.013450623h))));
    // [sem: expr_sat]
    _311 = saturate((half)(((half)(((half)(_292 * 0.109558105h)) + ((half)(_291 * 0.020614624h)))) + ((half)(_293 * 0.8696289h))));
    if ((uint)((int)(_119) + (int)(-65)) < (uint)2) {
      _511 = _174;
      _512 = _206;
      _513 = _207;
      _514 = _208;
      _522 = _511;
      _523 = _512;
      _524 = _513;
      _525 = _514;
      _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
      _528 = _111;
      _529 = _112;
    } else {
      _316 = (_119 == 29);
      _318 = select(((_119 == 24) || _316), 0.0f, _174);
      if (_316) {
        _336 = (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((int)(_103)))) + ((float)((int)(_101))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _344 = (uint)((uint)((((int)((uint)((uint)((uint)(_336)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_336)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_336)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
        _352 = (uint)((uint)((((int)((uint)((uint)((uint)(_344)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_344)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_344)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_336));
        _360 = (uint)((uint)((((int)((uint)((uint)((uint)(_352)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_352)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_352)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_344));
        _368 = (uint)((uint)((((int)((uint)((uint)((uint)(_360)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_360)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_360)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_352));
        _376 = (uint)((uint)((((int)((uint)((uint)((uint)(_368)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_368)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_368)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_360));
        _384 = (uint)((uint)((((int)((uint)((uint)((uint)(_376)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_376)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_376)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_368));
        _392 = (uint)((uint)((((int)((uint)((uint)((uint)(_384)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_384)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_384)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_376));
        _400 = (uint)((uint)((((int)((uint)((uint)((uint)(_392)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_392)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_392)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_384));
        _408 = (uint)((uint)((((int)((uint)((uint)((uint)(_400)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_400)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_400)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_392));
        _416 = (uint)((uint)((((int)((uint)((uint)((uint)(_408)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_408)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_408)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_400));
        _424 = (uint)((uint)((((int)((uint)((uint)((uint)(_416)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_416)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_416)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_408));
        _432 = (uint)((uint)((((int)((uint)((uint)((uint)(_424)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_424)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_424)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_416));
        _440 = (uint)((uint)((((int)((uint)((uint)((uint)(_432)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_432)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_432)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_424));
        _448 = (uint)((uint)((((int)((uint)((uint)((uint)(_440)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_440)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_440)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_432));
        _456 = (uint)((uint)((((int)((uint)((uint)((uint)(_448)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_448)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_448)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_440));
        if ((_448 & 16777215) == 0) {
          _469 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_456)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_456)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_456)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_448))));
        } else {
          _469 = _448;
        }
        _498 = (int)(min(max(((((saturate(1.0f - (_123 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_469)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.x * 0.5f) + -2.0f)));
        _499 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.y * 0.5f) + -2.0f)));
        _522 = _318;
        _523 = _285;
        _524 = _286;
        _525 = _287;
        _526 = _498;
        _527 = _499;
        _528 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((int)(_498))) + 0.5f));
        _529 = ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((int)(_499))) + 0.5f));
      } else {
        _511 = _318;
        _512 = _285;
        _513 = _286;
        _514 = _287;
        _522 = _511;
        _523 = _512;
        _524 = _513;
        _525 = _514;
        _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
        _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
        _528 = _111;
        _529 = _112;
      }
    }
    _532 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_528, _529));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _537 = (uint)((uint)(_532.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _541 = (uint)((uint)(_532.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _545 = (uint)((uint)(_532.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _549 = (uint)((uint)(_532.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _576 = (max(0.0f, (_123 + -1.0f)) * 0.05f) * _temporalReprojectionParams.y;
    _581 = max(0.0f, (abs(_123 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.w & 16777215)))) * 5.960465e-08f)))) - _576));
    _582 = max(0.0f, (abs(_123 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.z & 16777215)))) * 5.960465e-08f)))) - _576));
    _583 = max(0.0f, (abs(_123 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.x & 16777215)))) * 5.960465e-08f)))) - _576));
    _584 = max(0.0f, (abs(_123 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.y & 16777215)))) * 5.960465e-08f)))) - _576));
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _537 & 127;
    _590 = _541 & 127;
    _591 = _545 & 127;
    _592 = _549 & 127;
    if ((uint)_119 > (uint)11) {
      if (!(((uint)_119 < (uint)21) || (_119 == 107))) {
        _630 = (_119 == 7);
      } else {
        _630 = true;
      }
    } else {
      if (!(_119 == 6)) {
        _630 = (_119 == 7);
      } else {
        _630 = true;
      }
    }
    _632 = _123 * _123;
    _637 = (_632 * 0.2f) + 1.0f;
    _639 = select(_630, -7.213475f, -72.13475f) * (1.0f / ((select(_630, 0.05f, 0.01f) * _632) + 1.0f));
    _658 = (_209 == 66) || (_119 == 53);
    _687 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_528, _529));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _706 = min(1.0f, ((((float)((uint)((uint)(_687.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _707 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _708 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _710 = rsqrt(dot(float3(_706, _707, _708), float3(_706, _707, _708)));  // [sem: invLength]
    _714 = float(_523);
    _715 = float(_524);
    _716 = float(_525);
    _732 = min(1.0f, ((((float)((uint)((uint)(_687.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _733 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _734 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _736 = rsqrt(dot(float3(_732, _733, _734), float3(_732, _733, _734)));  // [sem: invLength]
    _755 = min(1.0f, ((((float)((uint)((uint)(_687.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _757 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _759 = rsqrt(dot(float3(_755, _756, _757), float3(_755, _756, _757)));  // [sem: invLength]
    _778 = min(1.0f, ((((float)((uint)((uint)(_687.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _780 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _782 = rsqrt(dot(float3(_778, _779, _780), float3(_778, _779, _780)));  // [sem: invLength]
    _787 = (_119 == 29);
    _788 = select(_787, 8192.0f, 256.0f);
    _801 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_710 * _706), (_710 * _707), (_710 * _708))))) * _788);
    _802 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_736 * _732), (_736 * _733), (_736 * _734))))) * _788);
    _803 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_759 * _755), (_759 * _756), (_759 * _757))))) * _788);
    _804 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_782 * _778), (_782 * _779), (_782 * _780))))) * _788);
    _809 = 1.0f / max(1e-06f, (((_802 + _801) + _803) + _804));
    _812 = ((select((_585 > _637), 0.0f, exp2(_639 * _585)) * ((float)((bool)(!(_658 ^ (((_537 & 126) == 66) || (_589 == 53))))))) * _801) * _809;
    _815 = ((select((_586 > _637), 0.0f, exp2(_639 * _586)) * ((float)((bool)(!(_658 ^ (((_541 & 126) == 66) || (_590 == 53))))))) * _802) * _809;
    _818 = ((select((_587 > _637), 0.0f, exp2(_639 * _587)) * ((float)((bool)(!(_658 ^ (((_545 & 126) == 66) || (_591 == 53))))))) * _803) * _809;
    _821 = ((select((_588 > _637), 0.0f, exp2(_639 * _588)) * ((float)((bool)(!(_658 ^ (((_549 & 126) == 66) || (_592 == 53))))))) * _804) * _809;
    if (_787) {
      _852 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_526))));
      _853 = abs(((((float)((int)(_103))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
    } else {
      _852 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_526)) << 1)) - (uint)((uint)(_frameNumber.x & 1))))) * 0.5f);
      _853 = (((float)((uint)((uint)((uint)((uint)(_103)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) * 0.5f);
    }
    _854 = saturate(_852);  // [sem: _852_sat]
    _855 = saturate(_853);  // [sem: _853_sat]
    _856 = 1.0f - _854;
    _857 = 1.0f - _855;
    _858 = _857 * _856;
    _859 = _857 * _854;
    _860 = _856 * _855;
    _861 = _855 * _854;
    _870 = (_119 != 29) && ((_821 == 0.0f) && ((_818 == 0.0f) && ((_812 == 0.0f) && (_815 == 0.0f))));
    _879 = saturate(_858 * select(_870, 1.0f, _812));  // [sem: expr_sat]
    _880 = saturate(_859 * select(_870, 1.0f, _815));  // [sem: expr_sat]
    _881 = saturate(_860 * select(_870, 1.0f, _818));  // [sem: expr_sat]
    _882 = saturate(_861 * select(_870, 1.0f, _821));  // [sem: expr_sat]
    _883 = dot(float4(_879, _880, _881, _882), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _884 = max(0.0f, _883);
    _889 = saturate(_879 / _884);  // [sem: expr_sat]
    _890 = saturate(_880 / _884);  // [sem: expr_sat]
    _891 = saturate(_881 / _884);  // [sem: expr_sat]
    _892 = saturate(_882 / _884);  // [sem: expr_sat]
    _896 = (float)((bool)(((((_592 == 6) || ((_592 == 107) || ((uint)((int)(_592) + (int)(-12)) < (uint)9))) || (((_591 == 6) || ((_591 == 107) || ((uint)((int)(_591) + (int)(-12)) < (uint)9))) || (((_589 == 6) || ((_589 == 107) || ((uint)((int)(_589) + (int)(-12)) < (uint)9))) || ((_590 == 6) || ((_590 == 107) || ((uint)((int)(_590) + (int)(-12)) < (uint)9)))))) || _630) && (_883 < 0.0001f)));
    _905 = ((_858 - _889) * _896) + _889;
    _906 = ((_859 - _890) * _896) + _890;
    _907 = ((_860 - _891) * _896) + _891;
    _908 = ((_861 - _892) * _896) + _892;
    half4 _910 = __3__36__0__0__g_diffuseResult.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _920 = (uint)((uint)(_526)) + (uint)(1);
    half4 _921 = __3__36__0__0__g_diffuseResult.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _934 = (uint)((uint)(_527)) + (uint)(1);
    half4 _935 = __3__36__0__0__g_diffuseResult.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    half4 _948 = __3__36__0__0__g_diffuseResult.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _958 = (((float(_921.x) * _906) + (float(_910.x) * _905)) + (float(_935.x) * _907)) + (float(_948.x) * _908);
    _959 = (((float(_921.y) * _906) + (float(_910.y) * _905)) + (float(_935.y) * _907)) + (float(_948.y) * _908);
    _960 = (((float(_921.z) * _906) + (float(_910.z) * _905)) + (float(_935.z) * _907)) + (float(_948.z) * _908);
    _962 = __3__36__0__0__g_specularResult.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _969 = __3__36__0__0__g_specularResult.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _979 = __3__36__0__0__g_specularResult.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _989 = __3__36__0__0__g_specularResult.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1006 = ((uint)((int)(_119) + (int)(-27)) < (uint)2) || ((_119 == 26) || (((uint)((int)(_119) + (int)(-105)) < (uint)2) || _188));
    _1008 = (_111 * 2.0f) + -1.0f;
    _1010 = 1.0f - (_112 * 2.0f);
    _1046 = mad((_invViewProjRelative[3].z), _122, mad((_invViewProjRelative[3].y), _1010, ((_invViewProjRelative[3].x) * _1008))) + (_invViewProjRelative[3].w);
    _1047 = (mad((_invViewProjRelative[0].z), _122, mad((_invViewProjRelative[0].y), _1010, ((_invViewProjRelative[0].x) * _1008))) + (_invViewProjRelative[0].w)) / _1046;
    _1048 = (mad((_invViewProjRelative[1].z), _122, mad((_invViewProjRelative[1].y), _1010, ((_invViewProjRelative[1].x) * _1008))) + (_invViewProjRelative[1].w)) / _1046;
    _1049 = (mad((_invViewProjRelative[2].z), _122, mad((_invViewProjRelative[2].y), _1010, ((_invViewProjRelative[2].x) * _1008))) + (_invViewProjRelative[2].w)) / _1046;
    _1051 = rsqrt(dot(float3(_1047, _1048, _1049), float3(_1047, _1048, _1049)));  // [sem: invLength]
    _1052 = _1051 * _1047;
    _1053 = _1051 * _1048;
    _1054 = _1051 * _1049;
    _1055 = (_119 == 33);
    _1057 = (_119 == 54);
    _1061 = (_119 == 55);
    if (((_209 == 64) || (_1057 || (_1055 || _658))) || (_1061 || _1006)) {
      _1066 = __3__36__0__0__g_character.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_character_load]
      _1072 = _1066.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1073 = _1066.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1074 = _1066.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1075 = _1066.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1072 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1073 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1074 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1075 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_1055) {
      if (_1057) {
        if ((((int)((uint)((_1074 * 255.0f) + 0.5f))) & 112) == 0) {
          _1118 = 52;
          _1119 = _522;
          _1120 = 0.0f;
          _1121 = 0.0f;
          _1122 = 0.0f;
          _1123 = 0.0f;
        } else {
          _1094 = (uint)((_1074 * 255.0f) + 0.5f);
          _1096 = ((uint)((uint)(_1094)) >> 4) & 7;
          if (!(_1096 == 0)) {
            _1103 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1096) + (int)(1)))];
            _1109 = min((1.0f - _1103.y), _1103.x);
            _1110 = (((float)((uint)((uint)(_1094 & 15)))) * 0.06666667f);
            _1111 = _1103.y;
            _1112 = _1103.x;
          } else {
            _1109 = 0.0f;
            _1110 = 0.0f;
            _1111 = 0.0f;
            _1112 = 0.0f;
          }
          _1118 = _119;
          _1119 = (half)(half(_effectiveMetallicForVelvet * _1112));
          _1120 = _1109;
          _1121 = _1110;
          _1122 = _1111;
          _1123 = _1112;
        }
      } else {
        if (_1061) {
          if ((((int)((uint)((_1074 * 255.0f) + 0.5f))) & 127) == 0) {
            _1118 = 52;
            _1119 = _522;
            _1120 = 0.0f;
            _1121 = 0.0f;
            _1122 = 0.0f;
            _1123 = 0.0f;
          } else {
            _1118 = 55;
            _1119 = _522;
            _1120 = 0.0f;
            _1121 = 0.0f;
            _1122 = 0.0f;
            _1123 = 0.0f;
          }
        } else {
          _1118 = _119;
          _1119 = _522;
          _1120 = 0.0f;
          _1121 = 0.0f;
          _1122 = 0.0f;
          _1123 = 0.0f;
        }
      }
    } else {
      _1094 = (uint)((_1074 * 255.0f) + 0.5f);
      _1096 = ((uint)((uint)(_1094)) >> 4) & 7;
      if (!(_1096 == 0)) {
        _1103 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1096) + (int)(1)))];
        _1109 = min((1.0f - _1103.y), _1103.x);
        _1110 = (((float)((uint)((uint)(_1094 & 15)))) * 0.06666667f);
        _1111 = _1103.y;
        _1112 = _1103.x;
      } else {
        _1109 = 0.0f;
        _1110 = 0.0f;
        _1111 = 0.0f;
        _1112 = 0.0f;
      }
      _1118 = _119;
      _1119 = (half)(half(_effectiveMetallicForVelvet * _1112));
      _1120 = _1109;
      _1121 = _1110;
      _1122 = _1111;
      _1123 = _1112;
    }
    if (_1118 == 66) {
      _1155 = float(_1119);
      _1189 = _1155;
      _1190 = ((_1072 * 2.0f) + -1.0f);
      _1191 = ((_1073 * 2.0f) + -1.0f);
      _1192 = ((_1074 * 2.0f) + -1.0f);
      _1193 = 0.0h;
      if ((_1118 == 53) || ((_1118 & 126) == 66)) {
        _1199 = _1189;
        _1200 = _1190;
        _1201 = _1191;
        _1202 = _1192;
        _1203 = _1193;
        _1205 = __3__36__0__0__g_bentCone.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1212 = __3__36__0__0__g_bentCone.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1222 = __3__36__0__0__g_bentCone.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1232 = __3__36__0__0__g_bentCone.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1245 = (((((_1212.x * _906) + (_1205.x * _905)) + (_1222.x * _907)) + (_1232.x * _908)) * 2.0f) + -1.0f;
        _1246 = (((((_1212.y * _906) + (_1205.y * _905)) + (_1222.y * _907)) + (_1232.y * _908)) * 2.0f) + -1.0f;
        _1247 = (((((_1212.z * _906) + (_1205.z * _905)) + (_1222.z * _907)) + (_1232.z * _908)) * 2.0f) + -1.0f;
        _1249 = rsqrt(dot(float3(_1245, _1246, _1247), float3(_1245, _1246, _1247)));  // [sem: invLength]
        _1250 = _1245 * _1249;
        _1251 = _1246 * _1249;
        _1252 = _1247 * _1249;
        if (!(_renderParams.z > 0.0f)) {
          if (!(_renderParams2.y > 0.0f)) {
            _1264 = (half)(saturate((half)(_279 + 0.15002441h)));
          } else {
            _1264 = _279;
          }
        } else {
          _1264 = _279;
        }
        _1265 = float(_1264);
        if (_1118 == 53) {
          _1281 = (((asfloat(_globalLightParams.z) * _1265) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
        } else {
          _1281 = _bevelParams.y;
        }
        _1282 = float(_309);
        _1283 = float(_310);
        _1284 = float(_311);
        _1285 = dot(float3(_1200, _1201, _1202), float3(_1250, _1251, _1252));
        _1286 = -0.0f - _1052;
        _1287 = -0.0f - _1053;
        _1288 = -0.0f - _1054;
        _1289 = dot(float3(_1200, _1201, _1202), float3(_1286, _1287, _1288));
        _1295 = cos(abs(asin(_1289) - asin(_1285)) * 0.5f);
        _1299 = _1250 - (_1285 * _1200);
        _1300 = _1251 - (_1285 * _1201);
        _1301 = _1252 - (_1285 * _1202);
        _1305 = _1286 - (_1289 * _1200);
        _1306 = _1287 - (_1289 * _1201);
        _1307 = _1288 - (_1289 * _1202);
        // [sem: invLength]
        _1314 = rsqrt((dot(float3(_1305, _1306, _1307), float3(_1305, _1306, _1307)) * dot(float3(_1299, _1300, _1301), float3(_1299, _1300, _1301))) + 0.0001f) * dot(float3(_1299, _1300, _1301), float3(_1305, _1306, _1307));
        _1324 = min(max(_1265, 0.09803922f), 1.0f);
        _1325 = _1324 * _1324;
        _1326 = _1325 * 0.5f;
        _1327 = _1325 * 2.0f;
        _1328 = _1289 + _1285;
        _1329 = _1328 - _1281;
        _1338 = 1.0f / ((1.19f / _1295) + (_1295 * 0.36f));
        _1343 = ((_1338 * (0.6f - (_1314 * 0.8f))) + 1.0f) * sqrt(saturate((_1314 * 0.5f) + 0.5f));
        _1349 = 1.0f - (sqrt(saturate(1.0f - (_1343 * _1343))) * _1295);
        _1350 = _1349 * _1349;
        _1354 = 0.9534794f - ((_1350 * _1350) * (_1349 * 0.9534794f));
        _1355 = _1338 * _1343;
        _1360 = (sqrt(1.0f - (_1355 * _1355)) * 0.5f) / _1295;
        _1361 = log2(_1282);
        _1362 = log2(_1283);
        _1363 = log2(_1284);
        _1375 = ((_1354 * _1354) * (exp2((((_1329 * _1329) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1325 * 1.2533141f))) * exp2(-5.741926f - (_1314 * 5.265837f));
        _1379 = _1328 - (_1281 * 4.0f);
        _1389 = 1.0f - (_1295 * 0.5f);
        _1390 = _1389 * _1389;
        _1394 = (_1390 * _1390) * (0.9534794f - (_1295 * 0.4767397f));
        _1396 = 0.9534794f - _1394;
        _1397 = 0.8f / _1295;
        _1410 = (((_1396 * _1396) * (_1394 + 0.046520565f)) * (exp2((((_1379 * _1379) * -0.5f) / (_1327 * _1327)) * 1.442695f) / (_1325 * 5.0132565f))) * exp2((_1314 * 24.525816f) + -24.208424f);
        _1420 = min(0.0f, (-0.0f - ((_1375 * exp2(_1361 * _1360)) + (_1410 * exp2(_1397 * _1361)))));
        _1421 = min(0.0f, (-0.0f - ((_1375 * exp2(_1362 * _1360)) + (_1410 * exp2(_1397 * _1362)))));
        _1422 = min(0.0f, (-0.0f - ((_1375 * exp2(_1363 * _1360)) + (_1410 * exp2(_1397 * _1363)))));
        _1431 = saturate(abs(dot(float3(_1250, _1251, _1252), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1440 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1443 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1446 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1363 * 1.5f)))), 0.0f);
        _1453 = min(0.99f, _1440.x);
        _1454 = min(0.99f, _1443.x);
        _1455 = min(0.99f, _1446.x);
        _1456 = min(0.99f, _1440.y);
        _1457 = min(0.99f, _1443.y);
        _1458 = min(0.99f, _1446.y);
        _1459 = _1453 * _1453;
        _1460 = _1454 * _1454;
        _1461 = _1455 * _1455;
        _1462 = _1456 * _1456;
        _1463 = _1457 * _1457;
        _1464 = _1458 * _1458;
        _1465 = _1462 * _1456;
        _1466 = _1463 * _1457;
        _1467 = _1464 * _1458;
        _1468 = 1.0f - _1459;
        _1469 = 1.0f - _1460;
        _1470 = 1.0f - _1461;
        _1480 = _1468 * _1468;
        _1481 = _1469 * _1469;
        _1482 = _1470 * _1470;
        _1483 = _1480 * _1468;
        _1484 = _1481 * _1469;
        _1485 = _1482 * _1470;
        _1493 = min(max(_1265, 0.18f), 0.6f);
        _1494 = _1493 * _1493;
        _1495 = _1494 * 0.25f;
        _1496 = _1494 * 4.0f;
        _1498 = (_1454 + _1453) + _1455;
        _1499 = _1453 / _1498;
        _1500 = _1454 / _1498;
        _1501 = _1455 / _1498;
        _1502 = dot(float3(_1494, _1495, _1496), float3(_1499, _1500, _1501));
        _1503 = _1502 * _1502;
        _1506 = asin(min(max(_1289, -1.0f), 1.0f)) + asin(min(max(_1285, -1.0f), 1.0f));
        _1507 = _1506 * 0.5f;
        _1508 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1499, _1500, _1501));
        _1518 = _1508 * _1508;
        _1541 = (_1457 + _1456) + _1458;
        _1545 = dot(float3(_1494, _1495, _1496), float3((_1456 / _1541), (_1457 / _1541), (_1458 / _1541)));
        _1549 = sqrt((_1545 * _1545) + (_1503 * 2.0f));
        _1567 = (_1545 * 3.0f) + (_1502 * 2.0f);
        _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1465) + _1456);
        _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1466) + _1457);
        _1576 = (((_1467 + _1458) * ((_1461 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1467) + _1458);
        _1585 = _1507 - (((_1518 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
        _1592 = _1507 - (((_1518 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
        _1599 = _1507 - (((_1518 * (((_1461 * 4.0f) * _1464) + (_1482 * 2.0f))) * (1.0f - ((_1464 * 2.0f) / _1482))) / _1485);
        _1627 = exp2((((_1506 * -0.25f) * _1507) / _1503) * 1.442695f) * 1.4f;
        _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1585 * _1585) * -0.5f) / ((_1574 * _1574) + _1503)) * 1.442695f)) + ((((_1440.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1627;
        _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1592 * _1592) * -0.5f) / ((_1575 * _1575) + _1503)) * 1.442695f)) + ((((_1443.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1627;
        _1630 = ((((((_1467 * _1461) / _1485) + ((_1458 * _1461) / _1470)) * 4.3982296f) * exp2((((_1599 * _1599) * -0.5f) / ((_1576 * _1576) + _1503)) * 1.442695f)) + ((((_1446.x + _1422) * 0.25f) - _1422) * 6.2831855f)) * _1627;
        _1631 = max(0.125f, _1199);
        _1641 = max(0.01f, ((_1631 * (_1282 - _1628)) + _1628));
        _1642 = max(0.01f, (lerp(_1629, _1283, _1631)));
        _1643 = max(0.01f, (lerp(_1630, _1284, _1631)));
        _1645 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1652 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1662 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1672 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1697 = _1199;
        _1698 = _1203;
        _1699 = _1200;
        _1700 = _1201;
        _1701 = _1202;
        _1702 = _1118;
        _1703 = (min(30000.0f, (_exposure4.x * (((((_1652.x * _906) + (_1645.x * _905)) + (_1662.x * _907)) + (_1672.x * _908)) / _1641))) + _958);
        _1704 = (min(30000.0f, (_exposure4.x * (((((_1652.y * _906) + (_1645.y * _905)) + (_1662.y * _907)) + (_1672.y * _908)) / _1642))) + _959);
        _1705 = (min(30000.0f, (_exposure4.x * (((((_1652.z * _906) + (_1645.z * _905)) + (_1662.z * _907)) + (_1672.z * _908)) / _1643))) + _960);
        _1706 = _1641;
        _1707 = _1642;
        _1708 = _1643;
      } else {
        _1697 = _1189;
        _1698 = _1193;
        _1699 = _1190;
        _1700 = _1191;
        _1701 = _1192;
        _1702 = _1118;
        _1703 = _958;
        _1704 = _959;
        _1705 = _960;
        _1706 = 0.0f;
        _1707 = 0.0f;
        _1708 = 0.0f;
      }
    } else {
      _1127 = (_1118 == 53);
      if ((_1118 == 67) || _1127) {
        _1134 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
        if (!(float(_1119) > (frac(frac(dot(float2(((_1134 * 32.665f) + _104), ((_1134 * 11.815f) + _105)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if ((_1118 & 126) == 66) {
            _1155 = 1.0f;
            _1189 = _1155;
            _1190 = ((_1072 * 2.0f) + -1.0f);
            _1191 = ((_1073 * 2.0f) + -1.0f);
            _1192 = ((_1074 * 2.0f) + -1.0f);
            _1193 = 0.0h;
            if ((_1118 == 53) || ((_1118 & 126) == 66)) {
              _1199 = _1189;
              _1200 = _1190;
              _1201 = _1191;
              _1202 = _1192;
              _1203 = _1193;
              _1205 = __3__36__0__0__g_bentCone.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1212 = __3__36__0__0__g_bentCone.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1222 = __3__36__0__0__g_bentCone.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1232 = __3__36__0__0__g_bentCone.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1245 = (((((_1212.x * _906) + (_1205.x * _905)) + (_1222.x * _907)) + (_1232.x * _908)) * 2.0f) + -1.0f;
              _1246 = (((((_1212.y * _906) + (_1205.y * _905)) + (_1222.y * _907)) + (_1232.y * _908)) * 2.0f) + -1.0f;
              _1247 = (((((_1212.z * _906) + (_1205.z * _905)) + (_1222.z * _907)) + (_1232.z * _908)) * 2.0f) + -1.0f;
              _1249 = rsqrt(dot(float3(_1245, _1246, _1247), float3(_1245, _1246, _1247)));  // [sem: invLength]
              _1250 = _1245 * _1249;
              _1251 = _1246 * _1249;
              _1252 = _1247 * _1249;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1264 = (half)(saturate((half)(_279 + 0.15002441h)));
                } else {
                  _1264 = _279;
                }
              } else {
                _1264 = _279;
              }
              _1265 = float(_1264);
              if (_1118 == 53) {
                _1281 = (((asfloat(_globalLightParams.z) * _1265) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
              } else {
                _1281 = _bevelParams.y;
              }
              _1282 = float(_309);
              _1283 = float(_310);
              _1284 = float(_311);
              _1285 = dot(float3(_1200, _1201, _1202), float3(_1250, _1251, _1252));
              _1286 = -0.0f - _1052;
              _1287 = -0.0f - _1053;
              _1288 = -0.0f - _1054;
              _1289 = dot(float3(_1200, _1201, _1202), float3(_1286, _1287, _1288));
              _1295 = cos(abs(asin(_1289) - asin(_1285)) * 0.5f);
              _1299 = _1250 - (_1285 * _1200);
              _1300 = _1251 - (_1285 * _1201);
              _1301 = _1252 - (_1285 * _1202);
              _1305 = _1286 - (_1289 * _1200);
              _1306 = _1287 - (_1289 * _1201);
              _1307 = _1288 - (_1289 * _1202);
              // [sem: invLength]
              _1314 = rsqrt((dot(float3(_1305, _1306, _1307), float3(_1305, _1306, _1307)) * dot(float3(_1299, _1300, _1301), float3(_1299, _1300, _1301))) + 0.0001f) * dot(float3(_1299, _1300, _1301), float3(_1305, _1306, _1307));
              _1324 = min(max(_1265, 0.09803922f), 1.0f);
              _1325 = _1324 * _1324;
              _1326 = _1325 * 0.5f;
              _1327 = _1325 * 2.0f;
              _1328 = _1289 + _1285;
              _1329 = _1328 - _1281;
              _1338 = 1.0f / ((1.19f / _1295) + (_1295 * 0.36f));
              _1343 = ((_1338 * (0.6f - (_1314 * 0.8f))) + 1.0f) * sqrt(saturate((_1314 * 0.5f) + 0.5f));
              _1349 = 1.0f - (sqrt(saturate(1.0f - (_1343 * _1343))) * _1295);
              _1350 = _1349 * _1349;
              _1354 = 0.9534794f - ((_1350 * _1350) * (_1349 * 0.9534794f));
              _1355 = _1338 * _1343;
              _1360 = (sqrt(1.0f - (_1355 * _1355)) * 0.5f) / _1295;
              _1361 = log2(_1282);
              _1362 = log2(_1283);
              _1363 = log2(_1284);
              _1375 = ((_1354 * _1354) * (exp2((((_1329 * _1329) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1325 * 1.2533141f))) * exp2(-5.741926f - (_1314 * 5.265837f));
              _1379 = _1328 - (_1281 * 4.0f);
              _1389 = 1.0f - (_1295 * 0.5f);
              _1390 = _1389 * _1389;
              _1394 = (_1390 * _1390) * (0.9534794f - (_1295 * 0.4767397f));
              _1396 = 0.9534794f - _1394;
              _1397 = 0.8f / _1295;
              _1410 = (((_1396 * _1396) * (_1394 + 0.046520565f)) * (exp2((((_1379 * _1379) * -0.5f) / (_1327 * _1327)) * 1.442695f) / (_1325 * 5.0132565f))) * exp2((_1314 * 24.525816f) + -24.208424f);
              _1420 = min(0.0f, (-0.0f - ((_1375 * exp2(_1361 * _1360)) + (_1410 * exp2(_1397 * _1361)))));
              _1421 = min(0.0f, (-0.0f - ((_1375 * exp2(_1362 * _1360)) + (_1410 * exp2(_1397 * _1362)))));
              _1422 = min(0.0f, (-0.0f - ((_1375 * exp2(_1363 * _1360)) + (_1410 * exp2(_1397 * _1363)))));
              _1431 = saturate(abs(dot(float3(_1250, _1251, _1252), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1440 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1443 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1446 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1363 * 1.5f)))), 0.0f);
              _1453 = min(0.99f, _1440.x);
              _1454 = min(0.99f, _1443.x);
              _1455 = min(0.99f, _1446.x);
              _1456 = min(0.99f, _1440.y);
              _1457 = min(0.99f, _1443.y);
              _1458 = min(0.99f, _1446.y);
              _1459 = _1453 * _1453;
              _1460 = _1454 * _1454;
              _1461 = _1455 * _1455;
              _1462 = _1456 * _1456;
              _1463 = _1457 * _1457;
              _1464 = _1458 * _1458;
              _1465 = _1462 * _1456;
              _1466 = _1463 * _1457;
              _1467 = _1464 * _1458;
              _1468 = 1.0f - _1459;
              _1469 = 1.0f - _1460;
              _1470 = 1.0f - _1461;
              _1480 = _1468 * _1468;
              _1481 = _1469 * _1469;
              _1482 = _1470 * _1470;
              _1483 = _1480 * _1468;
              _1484 = _1481 * _1469;
              _1485 = _1482 * _1470;
              _1493 = min(max(_1265, 0.18f), 0.6f);
              _1494 = _1493 * _1493;
              _1495 = _1494 * 0.25f;
              _1496 = _1494 * 4.0f;
              _1498 = (_1454 + _1453) + _1455;
              _1499 = _1453 / _1498;
              _1500 = _1454 / _1498;
              _1501 = _1455 / _1498;
              _1502 = dot(float3(_1494, _1495, _1496), float3(_1499, _1500, _1501));
              _1503 = _1502 * _1502;
              _1506 = asin(min(max(_1289, -1.0f), 1.0f)) + asin(min(max(_1285, -1.0f), 1.0f));
              _1507 = _1506 * 0.5f;
              _1508 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1499, _1500, _1501));
              _1518 = _1508 * _1508;
              _1541 = (_1457 + _1456) + _1458;
              _1545 = dot(float3(_1494, _1495, _1496), float3((_1456 / _1541), (_1457 / _1541), (_1458 / _1541)));
              _1549 = sqrt((_1545 * _1545) + (_1503 * 2.0f));
              _1567 = (_1545 * 3.0f) + (_1502 * 2.0f);
              _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1465) + _1456);
              _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1466) + _1457);
              _1576 = (((_1467 + _1458) * ((_1461 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1467) + _1458);
              _1585 = _1507 - (((_1518 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
              _1592 = _1507 - (((_1518 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
              _1599 = _1507 - (((_1518 * (((_1461 * 4.0f) * _1464) + (_1482 * 2.0f))) * (1.0f - ((_1464 * 2.0f) / _1482))) / _1485);
              _1627 = exp2((((_1506 * -0.25f) * _1507) / _1503) * 1.442695f) * 1.4f;
              _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1585 * _1585) * -0.5f) / ((_1574 * _1574) + _1503)) * 1.442695f)) + ((((_1440.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1627;
              _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1592 * _1592) * -0.5f) / ((_1575 * _1575) + _1503)) * 1.442695f)) + ((((_1443.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1627;
              _1630 = ((((((_1467 * _1461) / _1485) + ((_1458 * _1461) / _1470)) * 4.3982296f) * exp2((((_1599 * _1599) * -0.5f) / ((_1576 * _1576) + _1503)) * 1.442695f)) + ((((_1446.x + _1422) * 0.25f) - _1422) * 6.2831855f)) * _1627;
              _1631 = max(0.125f, _1199);
              _1641 = max(0.01f, ((_1631 * (_1282 - _1628)) + _1628));
              _1642 = max(0.01f, (lerp(_1629, _1283, _1631)));
              _1643 = max(0.01f, (lerp(_1630, _1284, _1631)));
              _1645 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1652 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1662 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1672 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1697 = _1199;
              _1698 = _1203;
              _1699 = _1200;
              _1700 = _1201;
              _1701 = _1202;
              _1702 = _1118;
              _1703 = (min(30000.0f, (_exposure4.x * (((((_1652.x * _906) + (_1645.x * _905)) + (_1662.x * _907)) + (_1672.x * _908)) / _1641))) + _958);
              _1704 = (min(30000.0f, (_exposure4.x * (((((_1652.y * _906) + (_1645.y * _905)) + (_1662.y * _907)) + (_1672.y * _908)) / _1642))) + _959);
              _1705 = (min(30000.0f, (_exposure4.x * (((((_1652.z * _906) + (_1645.z * _905)) + (_1662.z * _907)) + (_1672.z * _908)) / _1643))) + _960);
              _1706 = _1641;
              _1707 = _1642;
              _1708 = _1643;
            } else {
              _1697 = _1189;
              _1698 = _1193;
              _1699 = _1190;
              _1700 = _1191;
              _1701 = _1192;
              _1702 = _1118;
              _1703 = _958;
              _1704 = _959;
              _1705 = _960;
              _1706 = 0.0f;
              _1707 = 0.0f;
              _1708 = 0.0f;
            }
          } else {
            _1152 = 1.0f;
            _1153 = 0.0h;
            if (_1127) {
              _1165 = (_1072 * 2.0f) + -1.0f;
              _1166 = (_1073 * 2.0f) + -1.0f;
              _1168 = 1.0f - abs(_1165);
              _1169 = abs(_1166);
              _1170 = _1168 - _1169;
              if (!(_1170 >= 0.0f)) {
                _1181 = ((1.0f - _1169) * select((_1165 >= 0.0f), 1.0f, -1.0f));
                _1182 = (_1168 * select((_1166 >= 0.0f), 1.0f, -1.0f));
              } else {
                _1181 = _1165;
                _1182 = _1166;
              }
              _1184 = rsqrt(dot(float3(_1181, _1182, _1170), float3(_1181, _1182, _1170)));  // [sem: invLength]
              _1199 = _1152;
              _1200 = (_1184 * _1181);
              _1201 = (_1184 * _1182);
              _1202 = (_1184 * _1170);
              _1203 = 0.0h;
              _1205 = __3__36__0__0__g_bentCone.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1212 = __3__36__0__0__g_bentCone.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1222 = __3__36__0__0__g_bentCone.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1232 = __3__36__0__0__g_bentCone.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1245 = (((((_1212.x * _906) + (_1205.x * _905)) + (_1222.x * _907)) + (_1232.x * _908)) * 2.0f) + -1.0f;
              _1246 = (((((_1212.y * _906) + (_1205.y * _905)) + (_1222.y * _907)) + (_1232.y * _908)) * 2.0f) + -1.0f;
              _1247 = (((((_1212.z * _906) + (_1205.z * _905)) + (_1222.z * _907)) + (_1232.z * _908)) * 2.0f) + -1.0f;
              _1249 = rsqrt(dot(float3(_1245, _1246, _1247), float3(_1245, _1246, _1247)));  // [sem: invLength]
              _1250 = _1245 * _1249;
              _1251 = _1246 * _1249;
              _1252 = _1247 * _1249;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1264 = (half)(saturate((half)(_279 + 0.15002441h)));
                } else {
                  _1264 = _279;
                }
              } else {
                _1264 = _279;
              }
              _1265 = float(_1264);
              if (_1118 == 53) {
                _1281 = (((asfloat(_globalLightParams.z) * _1265) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
              } else {
                _1281 = _bevelParams.y;
              }
              _1282 = float(_309);
              _1283 = float(_310);
              _1284 = float(_311);
              _1285 = dot(float3(_1200, _1201, _1202), float3(_1250, _1251, _1252));
              _1286 = -0.0f - _1052;
              _1287 = -0.0f - _1053;
              _1288 = -0.0f - _1054;
              _1289 = dot(float3(_1200, _1201, _1202), float3(_1286, _1287, _1288));
              _1295 = cos(abs(asin(_1289) - asin(_1285)) * 0.5f);
              _1299 = _1250 - (_1285 * _1200);
              _1300 = _1251 - (_1285 * _1201);
              _1301 = _1252 - (_1285 * _1202);
              _1305 = _1286 - (_1289 * _1200);
              _1306 = _1287 - (_1289 * _1201);
              _1307 = _1288 - (_1289 * _1202);
              // [sem: invLength]
              _1314 = rsqrt((dot(float3(_1305, _1306, _1307), float3(_1305, _1306, _1307)) * dot(float3(_1299, _1300, _1301), float3(_1299, _1300, _1301))) + 0.0001f) * dot(float3(_1299, _1300, _1301), float3(_1305, _1306, _1307));
              _1324 = min(max(_1265, 0.09803922f), 1.0f);
              _1325 = _1324 * _1324;
              _1326 = _1325 * 0.5f;
              _1327 = _1325 * 2.0f;
              _1328 = _1289 + _1285;
              _1329 = _1328 - _1281;
              _1338 = 1.0f / ((1.19f / _1295) + (_1295 * 0.36f));
              _1343 = ((_1338 * (0.6f - (_1314 * 0.8f))) + 1.0f) * sqrt(saturate((_1314 * 0.5f) + 0.5f));
              _1349 = 1.0f - (sqrt(saturate(1.0f - (_1343 * _1343))) * _1295);
              _1350 = _1349 * _1349;
              _1354 = 0.9534794f - ((_1350 * _1350) * (_1349 * 0.9534794f));
              _1355 = _1338 * _1343;
              _1360 = (sqrt(1.0f - (_1355 * _1355)) * 0.5f) / _1295;
              _1361 = log2(_1282);
              _1362 = log2(_1283);
              _1363 = log2(_1284);
              _1375 = ((_1354 * _1354) * (exp2((((_1329 * _1329) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1325 * 1.2533141f))) * exp2(-5.741926f - (_1314 * 5.265837f));
              _1379 = _1328 - (_1281 * 4.0f);
              _1389 = 1.0f - (_1295 * 0.5f);
              _1390 = _1389 * _1389;
              _1394 = (_1390 * _1390) * (0.9534794f - (_1295 * 0.4767397f));
              _1396 = 0.9534794f - _1394;
              _1397 = 0.8f / _1295;
              _1410 = (((_1396 * _1396) * (_1394 + 0.046520565f)) * (exp2((((_1379 * _1379) * -0.5f) / (_1327 * _1327)) * 1.442695f) / (_1325 * 5.0132565f))) * exp2((_1314 * 24.525816f) + -24.208424f);
              _1420 = min(0.0f, (-0.0f - ((_1375 * exp2(_1361 * _1360)) + (_1410 * exp2(_1397 * _1361)))));
              _1421 = min(0.0f, (-0.0f - ((_1375 * exp2(_1362 * _1360)) + (_1410 * exp2(_1397 * _1362)))));
              _1422 = min(0.0f, (-0.0f - ((_1375 * exp2(_1363 * _1360)) + (_1410 * exp2(_1397 * _1363)))));
              _1431 = saturate(abs(dot(float3(_1250, _1251, _1252), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1440 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1443 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1446 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1363 * 1.5f)))), 0.0f);
              _1453 = min(0.99f, _1440.x);
              _1454 = min(0.99f, _1443.x);
              _1455 = min(0.99f, _1446.x);
              _1456 = min(0.99f, _1440.y);
              _1457 = min(0.99f, _1443.y);
              _1458 = min(0.99f, _1446.y);
              _1459 = _1453 * _1453;
              _1460 = _1454 * _1454;
              _1461 = _1455 * _1455;
              _1462 = _1456 * _1456;
              _1463 = _1457 * _1457;
              _1464 = _1458 * _1458;
              _1465 = _1462 * _1456;
              _1466 = _1463 * _1457;
              _1467 = _1464 * _1458;
              _1468 = 1.0f - _1459;
              _1469 = 1.0f - _1460;
              _1470 = 1.0f - _1461;
              _1480 = _1468 * _1468;
              _1481 = _1469 * _1469;
              _1482 = _1470 * _1470;
              _1483 = _1480 * _1468;
              _1484 = _1481 * _1469;
              _1485 = _1482 * _1470;
              _1493 = min(max(_1265, 0.18f), 0.6f);
              _1494 = _1493 * _1493;
              _1495 = _1494 * 0.25f;
              _1496 = _1494 * 4.0f;
              _1498 = (_1454 + _1453) + _1455;
              _1499 = _1453 / _1498;
              _1500 = _1454 / _1498;
              _1501 = _1455 / _1498;
              _1502 = dot(float3(_1494, _1495, _1496), float3(_1499, _1500, _1501));
              _1503 = _1502 * _1502;
              _1506 = asin(min(max(_1289, -1.0f), 1.0f)) + asin(min(max(_1285, -1.0f), 1.0f));
              _1507 = _1506 * 0.5f;
              _1508 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1499, _1500, _1501));
              _1518 = _1508 * _1508;
              _1541 = (_1457 + _1456) + _1458;
              _1545 = dot(float3(_1494, _1495, _1496), float3((_1456 / _1541), (_1457 / _1541), (_1458 / _1541)));
              _1549 = sqrt((_1545 * _1545) + (_1503 * 2.0f));
              _1567 = (_1545 * 3.0f) + (_1502 * 2.0f);
              _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1465) + _1456);
              _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1466) + _1457);
              _1576 = (((_1467 + _1458) * ((_1461 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1467) + _1458);
              _1585 = _1507 - (((_1518 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
              _1592 = _1507 - (((_1518 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
              _1599 = _1507 - (((_1518 * (((_1461 * 4.0f) * _1464) + (_1482 * 2.0f))) * (1.0f - ((_1464 * 2.0f) / _1482))) / _1485);
              _1627 = exp2((((_1506 * -0.25f) * _1507) / _1503) * 1.442695f) * 1.4f;
              _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1585 * _1585) * -0.5f) / ((_1574 * _1574) + _1503)) * 1.442695f)) + ((((_1440.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1627;
              _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1592 * _1592) * -0.5f) / ((_1575 * _1575) + _1503)) * 1.442695f)) + ((((_1443.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1627;
              _1630 = ((((((_1467 * _1461) / _1485) + ((_1458 * _1461) / _1470)) * 4.3982296f) * exp2((((_1599 * _1599) * -0.5f) / ((_1576 * _1576) + _1503)) * 1.442695f)) + ((((_1446.x + _1422) * 0.25f) - _1422) * 6.2831855f)) * _1627;
              _1631 = max(0.125f, _1199);
              _1641 = max(0.01f, ((_1631 * (_1282 - _1628)) + _1628));
              _1642 = max(0.01f, (lerp(_1629, _1283, _1631)));
              _1643 = max(0.01f, (lerp(_1630, _1284, _1631)));
              _1645 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1652 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1662 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1672 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1697 = _1199;
              _1698 = _1203;
              _1699 = _1200;
              _1700 = _1201;
              _1701 = _1202;
              _1702 = _1118;
              _1703 = (min(30000.0f, (_exposure4.x * (((((_1652.x * _906) + (_1645.x * _905)) + (_1662.x * _907)) + (_1672.x * _908)) / _1641))) + _958);
              _1704 = (min(30000.0f, (_exposure4.x * (((((_1652.y * _906) + (_1645.y * _905)) + (_1662.y * _907)) + (_1672.y * _908)) / _1642))) + _959);
              _1705 = (min(30000.0f, (_exposure4.x * (((((_1652.z * _906) + (_1645.z * _905)) + (_1662.z * _907)) + (_1672.z * _908)) / _1643))) + _960);
              _1706 = _1641;
              _1707 = _1642;
              _1708 = _1643;
            } else {
              _1189 = _1152;
              _1190 = _714;
              _1191 = _715;
              _1192 = _716;
              _1193 = _1153;
              if ((_1118 == 53) || ((_1118 & 126) == 66)) {
                _1199 = _1189;
                _1200 = _1190;
                _1201 = _1191;
                _1202 = _1192;
                _1203 = _1193;
                _1205 = __3__36__0__0__g_bentCone.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1212 = __3__36__0__0__g_bentCone.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1222 = __3__36__0__0__g_bentCone.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1232 = __3__36__0__0__g_bentCone.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1245 = (((((_1212.x * _906) + (_1205.x * _905)) + (_1222.x * _907)) + (_1232.x * _908)) * 2.0f) + -1.0f;
                _1246 = (((((_1212.y * _906) + (_1205.y * _905)) + (_1222.y * _907)) + (_1232.y * _908)) * 2.0f) + -1.0f;
                _1247 = (((((_1212.z * _906) + (_1205.z * _905)) + (_1222.z * _907)) + (_1232.z * _908)) * 2.0f) + -1.0f;
                _1249 = rsqrt(dot(float3(_1245, _1246, _1247), float3(_1245, _1246, _1247)));  // [sem: invLength]
                _1250 = _1245 * _1249;
                _1251 = _1246 * _1249;
                _1252 = _1247 * _1249;
                if (!(_renderParams.z > 0.0f)) {
                  if (!(_renderParams2.y > 0.0f)) {
                    _1264 = (half)(saturate((half)(_279 + 0.15002441h)));
                  } else {
                    _1264 = _279;
                  }
                } else {
                  _1264 = _279;
                }
                _1265 = float(_1264);
                if (_1118 == 53) {
                  _1281 = (((asfloat(_globalLightParams.z) * _1265) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
                } else {
                  _1281 = _bevelParams.y;
                }
                _1282 = float(_309);
                _1283 = float(_310);
                _1284 = float(_311);
                _1285 = dot(float3(_1200, _1201, _1202), float3(_1250, _1251, _1252));
                _1286 = -0.0f - _1052;
                _1287 = -0.0f - _1053;
                _1288 = -0.0f - _1054;
                _1289 = dot(float3(_1200, _1201, _1202), float3(_1286, _1287, _1288));
                _1295 = cos(abs(asin(_1289) - asin(_1285)) * 0.5f);
                _1299 = _1250 - (_1285 * _1200);
                _1300 = _1251 - (_1285 * _1201);
                _1301 = _1252 - (_1285 * _1202);
                _1305 = _1286 - (_1289 * _1200);
                _1306 = _1287 - (_1289 * _1201);
                _1307 = _1288 - (_1289 * _1202);
                // [sem: invLength]
                _1314 = rsqrt((dot(float3(_1305, _1306, _1307), float3(_1305, _1306, _1307)) * dot(float3(_1299, _1300, _1301), float3(_1299, _1300, _1301))) + 0.0001f) * dot(float3(_1299, _1300, _1301), float3(_1305, _1306, _1307));
                _1324 = min(max(_1265, 0.09803922f), 1.0f);
                _1325 = _1324 * _1324;
                _1326 = _1325 * 0.5f;
                _1327 = _1325 * 2.0f;
                _1328 = _1289 + _1285;
                _1329 = _1328 - _1281;
                _1338 = 1.0f / ((1.19f / _1295) + (_1295 * 0.36f));
                _1343 = ((_1338 * (0.6f - (_1314 * 0.8f))) + 1.0f) * sqrt(saturate((_1314 * 0.5f) + 0.5f));
                _1349 = 1.0f - (sqrt(saturate(1.0f - (_1343 * _1343))) * _1295);
                _1350 = _1349 * _1349;
                _1354 = 0.9534794f - ((_1350 * _1350) * (_1349 * 0.9534794f));
                _1355 = _1338 * _1343;
                _1360 = (sqrt(1.0f - (_1355 * _1355)) * 0.5f) / _1295;
                _1361 = log2(_1282);
                _1362 = log2(_1283);
                _1363 = log2(_1284);
                _1375 = ((_1354 * _1354) * (exp2((((_1329 * _1329) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1325 * 1.2533141f))) * exp2(-5.741926f - (_1314 * 5.265837f));
                _1379 = _1328 - (_1281 * 4.0f);
                _1389 = 1.0f - (_1295 * 0.5f);
                _1390 = _1389 * _1389;
                _1394 = (_1390 * _1390) * (0.9534794f - (_1295 * 0.4767397f));
                _1396 = 0.9534794f - _1394;
                _1397 = 0.8f / _1295;
                _1410 = (((_1396 * _1396) * (_1394 + 0.046520565f)) * (exp2((((_1379 * _1379) * -0.5f) / (_1327 * _1327)) * 1.442695f) / (_1325 * 5.0132565f))) * exp2((_1314 * 24.525816f) + -24.208424f);
                _1420 = min(0.0f, (-0.0f - ((_1375 * exp2(_1361 * _1360)) + (_1410 * exp2(_1397 * _1361)))));
                _1421 = min(0.0f, (-0.0f - ((_1375 * exp2(_1362 * _1360)) + (_1410 * exp2(_1397 * _1362)))));
                _1422 = min(0.0f, (-0.0f - ((_1375 * exp2(_1363 * _1360)) + (_1410 * exp2(_1397 * _1363)))));
                _1431 = saturate(abs(dot(float3(_1250, _1251, _1252), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _1440 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _1443 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _1446 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1363 * 1.5f)))), 0.0f);
                _1453 = min(0.99f, _1440.x);
                _1454 = min(0.99f, _1443.x);
                _1455 = min(0.99f, _1446.x);
                _1456 = min(0.99f, _1440.y);
                _1457 = min(0.99f, _1443.y);
                _1458 = min(0.99f, _1446.y);
                _1459 = _1453 * _1453;
                _1460 = _1454 * _1454;
                _1461 = _1455 * _1455;
                _1462 = _1456 * _1456;
                _1463 = _1457 * _1457;
                _1464 = _1458 * _1458;
                _1465 = _1462 * _1456;
                _1466 = _1463 * _1457;
                _1467 = _1464 * _1458;
                _1468 = 1.0f - _1459;
                _1469 = 1.0f - _1460;
                _1470 = 1.0f - _1461;
                _1480 = _1468 * _1468;
                _1481 = _1469 * _1469;
                _1482 = _1470 * _1470;
                _1483 = _1480 * _1468;
                _1484 = _1481 * _1469;
                _1485 = _1482 * _1470;
                _1493 = min(max(_1265, 0.18f), 0.6f);
                _1494 = _1493 * _1493;
                _1495 = _1494 * 0.25f;
                _1496 = _1494 * 4.0f;
                _1498 = (_1454 + _1453) + _1455;
                _1499 = _1453 / _1498;
                _1500 = _1454 / _1498;
                _1501 = _1455 / _1498;
                _1502 = dot(float3(_1494, _1495, _1496), float3(_1499, _1500, _1501));
                _1503 = _1502 * _1502;
                _1506 = asin(min(max(_1289, -1.0f), 1.0f)) + asin(min(max(_1285, -1.0f), 1.0f));
                _1507 = _1506 * 0.5f;
                _1508 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1499, _1500, _1501));
                _1518 = _1508 * _1508;
                _1541 = (_1457 + _1456) + _1458;
                _1545 = dot(float3(_1494, _1495, _1496), float3((_1456 / _1541), (_1457 / _1541), (_1458 / _1541)));
                _1549 = sqrt((_1545 * _1545) + (_1503 * 2.0f));
                _1567 = (_1545 * 3.0f) + (_1502 * 2.0f);
                _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1465) + _1456);
                _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1466) + _1457);
                _1576 = (((_1467 + _1458) * ((_1461 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1467) + _1458);
                _1585 = _1507 - (((_1518 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
                _1592 = _1507 - (((_1518 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
                _1599 = _1507 - (((_1518 * (((_1461 * 4.0f) * _1464) + (_1482 * 2.0f))) * (1.0f - ((_1464 * 2.0f) / _1482))) / _1485);
                _1627 = exp2((((_1506 * -0.25f) * _1507) / _1503) * 1.442695f) * 1.4f;
                _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1585 * _1585) * -0.5f) / ((_1574 * _1574) + _1503)) * 1.442695f)) + ((((_1440.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1627;
                _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1592 * _1592) * -0.5f) / ((_1575 * _1575) + _1503)) * 1.442695f)) + ((((_1443.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1627;
                _1630 = ((((((_1467 * _1461) / _1485) + ((_1458 * _1461) / _1470)) * 4.3982296f) * exp2((((_1599 * _1599) * -0.5f) / ((_1576 * _1576) + _1503)) * 1.442695f)) + ((((_1446.x + _1422) * 0.25f) - _1422) * 6.2831855f)) * _1627;
                _1631 = max(0.125f, _1199);
                _1641 = max(0.01f, ((_1631 * (_1282 - _1628)) + _1628));
                _1642 = max(0.01f, (lerp(_1629, _1283, _1631)));
                _1643 = max(0.01f, (lerp(_1630, _1284, _1631)));
                _1645 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
                _1652 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
                _1662 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
                _1672 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
                _1697 = _1199;
                _1698 = _1203;
                _1699 = _1200;
                _1700 = _1201;
                _1701 = _1202;
                _1702 = _1118;
                _1703 = (min(30000.0f, (_exposure4.x * (((((_1652.x * _906) + (_1645.x * _905)) + (_1662.x * _907)) + (_1672.x * _908)) / _1641))) + _958);
                _1704 = (min(30000.0f, (_exposure4.x * (((((_1652.y * _906) + (_1645.y * _905)) + (_1662.y * _907)) + (_1672.y * _908)) / _1642))) + _959);
                _1705 = (min(30000.0f, (_exposure4.x * (((((_1652.z * _906) + (_1645.z * _905)) + (_1662.z * _907)) + (_1672.z * _908)) / _1643))) + _960);
                _1706 = _1641;
                _1707 = _1642;
                _1708 = _1643;
              } else {
                _1697 = _1189;
                _1698 = _1193;
                _1699 = _1190;
                _1700 = _1191;
                _1701 = _1192;
                _1702 = _1118;
                _1703 = _958;
                _1704 = _959;
                _1705 = _960;
                _1706 = 0.0f;
                _1707 = 0.0f;
                _1708 = 0.0f;
              }
            }
          }
        } else {
          _1697 = 1.0f;
          _1698 = 0.0h;
          _1699 = _714;
          _1700 = _715;
          _1701 = _716;
          _1702 = 52;
          _1703 = _958;
          _1704 = _959;
          _1705 = _960;
          _1706 = 0.0f;
          _1707 = 0.0f;
          _1708 = 0.0f;
        }
      } else {
        _1152 = 0.0f;
        _1153 = _1119;
        if (_1127) {
          _1165 = (_1072 * 2.0f) + -1.0f;
          _1166 = (_1073 * 2.0f) + -1.0f;
          _1168 = 1.0f - abs(_1165);
          _1169 = abs(_1166);
          _1170 = _1168 - _1169;
          if (!(_1170 >= 0.0f)) {
            _1181 = ((1.0f - _1169) * select((_1165 >= 0.0f), 1.0f, -1.0f));
            _1182 = (_1168 * select((_1166 >= 0.0f), 1.0f, -1.0f));
          } else {
            _1181 = _1165;
            _1182 = _1166;
          }
          _1184 = rsqrt(dot(float3(_1181, _1182, _1170), float3(_1181, _1182, _1170)));  // [sem: invLength]
          _1199 = _1152;
          _1200 = (_1184 * _1181);
          _1201 = (_1184 * _1182);
          _1202 = (_1184 * _1170);
          _1203 = 0.0h;
          _1205 = __3__36__0__0__g_bentCone.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1212 = __3__36__0__0__g_bentCone.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1222 = __3__36__0__0__g_bentCone.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1232 = __3__36__0__0__g_bentCone.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1245 = (((((_1212.x * _906) + (_1205.x * _905)) + (_1222.x * _907)) + (_1232.x * _908)) * 2.0f) + -1.0f;
          _1246 = (((((_1212.y * _906) + (_1205.y * _905)) + (_1222.y * _907)) + (_1232.y * _908)) * 2.0f) + -1.0f;
          _1247 = (((((_1212.z * _906) + (_1205.z * _905)) + (_1222.z * _907)) + (_1232.z * _908)) * 2.0f) + -1.0f;
          _1249 = rsqrt(dot(float3(_1245, _1246, _1247), float3(_1245, _1246, _1247)));  // [sem: invLength]
          _1250 = _1245 * _1249;
          _1251 = _1246 * _1249;
          _1252 = _1247 * _1249;
          if (!(_renderParams.z > 0.0f)) {
            if (!(_renderParams2.y > 0.0f)) {
              _1264 = (half)(saturate((half)(_279 + 0.15002441h)));
            } else {
              _1264 = _279;
            }
          } else {
            _1264 = _279;
          }
          _1265 = float(_1264);
          if (_1118 == 53) {
            _1281 = (((asfloat(_globalLightParams.z) * _1265) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
          } else {
            _1281 = _bevelParams.y;
          }
          _1282 = float(_309);
          _1283 = float(_310);
          _1284 = float(_311);
          _1285 = dot(float3(_1200, _1201, _1202), float3(_1250, _1251, _1252));
          _1286 = -0.0f - _1052;
          _1287 = -0.0f - _1053;
          _1288 = -0.0f - _1054;
          _1289 = dot(float3(_1200, _1201, _1202), float3(_1286, _1287, _1288));
          _1295 = cos(abs(asin(_1289) - asin(_1285)) * 0.5f);
          _1299 = _1250 - (_1285 * _1200);
          _1300 = _1251 - (_1285 * _1201);
          _1301 = _1252 - (_1285 * _1202);
          _1305 = _1286 - (_1289 * _1200);
          _1306 = _1287 - (_1289 * _1201);
          _1307 = _1288 - (_1289 * _1202);
          // [sem: invLength]
          _1314 = rsqrt((dot(float3(_1305, _1306, _1307), float3(_1305, _1306, _1307)) * dot(float3(_1299, _1300, _1301), float3(_1299, _1300, _1301))) + 0.0001f) * dot(float3(_1299, _1300, _1301), float3(_1305, _1306, _1307));
          _1324 = min(max(_1265, 0.09803922f), 1.0f);
          _1325 = _1324 * _1324;
          _1326 = _1325 * 0.5f;
          _1327 = _1325 * 2.0f;
          _1328 = _1289 + _1285;
          _1329 = _1328 - _1281;
          _1338 = 1.0f / ((1.19f / _1295) + (_1295 * 0.36f));
          _1343 = ((_1338 * (0.6f - (_1314 * 0.8f))) + 1.0f) * sqrt(saturate((_1314 * 0.5f) + 0.5f));
          _1349 = 1.0f - (sqrt(saturate(1.0f - (_1343 * _1343))) * _1295);
          _1350 = _1349 * _1349;
          _1354 = 0.9534794f - ((_1350 * _1350) * (_1349 * 0.9534794f));
          _1355 = _1338 * _1343;
          _1360 = (sqrt(1.0f - (_1355 * _1355)) * 0.5f) / _1295;
          _1361 = log2(_1282);
          _1362 = log2(_1283);
          _1363 = log2(_1284);
          _1375 = ((_1354 * _1354) * (exp2((((_1329 * _1329) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1325 * 1.2533141f))) * exp2(-5.741926f - (_1314 * 5.265837f));
          _1379 = _1328 - (_1281 * 4.0f);
          _1389 = 1.0f - (_1295 * 0.5f);
          _1390 = _1389 * _1389;
          _1394 = (_1390 * _1390) * (0.9534794f - (_1295 * 0.4767397f));
          _1396 = 0.9534794f - _1394;
          _1397 = 0.8f / _1295;
          _1410 = (((_1396 * _1396) * (_1394 + 0.046520565f)) * (exp2((((_1379 * _1379) * -0.5f) / (_1327 * _1327)) * 1.442695f) / (_1325 * 5.0132565f))) * exp2((_1314 * 24.525816f) + -24.208424f);
          _1420 = min(0.0f, (-0.0f - ((_1375 * exp2(_1361 * _1360)) + (_1410 * exp2(_1397 * _1361)))));
          _1421 = min(0.0f, (-0.0f - ((_1375 * exp2(_1362 * _1360)) + (_1410 * exp2(_1397 * _1362)))));
          _1422 = min(0.0f, (-0.0f - ((_1375 * exp2(_1363 * _1360)) + (_1410 * exp2(_1397 * _1363)))));
          _1431 = saturate(abs(dot(float3(_1250, _1251, _1252), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1440 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1443 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1446 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1363 * 1.5f)))), 0.0f);
          _1453 = min(0.99f, _1440.x);
          _1454 = min(0.99f, _1443.x);
          _1455 = min(0.99f, _1446.x);
          _1456 = min(0.99f, _1440.y);
          _1457 = min(0.99f, _1443.y);
          _1458 = min(0.99f, _1446.y);
          _1459 = _1453 * _1453;
          _1460 = _1454 * _1454;
          _1461 = _1455 * _1455;
          _1462 = _1456 * _1456;
          _1463 = _1457 * _1457;
          _1464 = _1458 * _1458;
          _1465 = _1462 * _1456;
          _1466 = _1463 * _1457;
          _1467 = _1464 * _1458;
          _1468 = 1.0f - _1459;
          _1469 = 1.0f - _1460;
          _1470 = 1.0f - _1461;
          _1480 = _1468 * _1468;
          _1481 = _1469 * _1469;
          _1482 = _1470 * _1470;
          _1483 = _1480 * _1468;
          _1484 = _1481 * _1469;
          _1485 = _1482 * _1470;
          _1493 = min(max(_1265, 0.18f), 0.6f);
          _1494 = _1493 * _1493;
          _1495 = _1494 * 0.25f;
          _1496 = _1494 * 4.0f;
          _1498 = (_1454 + _1453) + _1455;
          _1499 = _1453 / _1498;
          _1500 = _1454 / _1498;
          _1501 = _1455 / _1498;
          _1502 = dot(float3(_1494, _1495, _1496), float3(_1499, _1500, _1501));
          _1503 = _1502 * _1502;
          _1506 = asin(min(max(_1289, -1.0f), 1.0f)) + asin(min(max(_1285, -1.0f), 1.0f));
          _1507 = _1506 * 0.5f;
          _1508 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1499, _1500, _1501));
          _1518 = _1508 * _1508;
          _1541 = (_1457 + _1456) + _1458;
          _1545 = dot(float3(_1494, _1495, _1496), float3((_1456 / _1541), (_1457 / _1541), (_1458 / _1541)));
          _1549 = sqrt((_1545 * _1545) + (_1503 * 2.0f));
          _1567 = (_1545 * 3.0f) + (_1502 * 2.0f);
          _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1465) + _1456);
          _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1466) + _1457);
          _1576 = (((_1467 + _1458) * ((_1461 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1467) + _1458);
          _1585 = _1507 - (((_1518 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
          _1592 = _1507 - (((_1518 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
          _1599 = _1507 - (((_1518 * (((_1461 * 4.0f) * _1464) + (_1482 * 2.0f))) * (1.0f - ((_1464 * 2.0f) / _1482))) / _1485);
          _1627 = exp2((((_1506 * -0.25f) * _1507) / _1503) * 1.442695f) * 1.4f;
          _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1585 * _1585) * -0.5f) / ((_1574 * _1574) + _1503)) * 1.442695f)) + ((((_1440.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1627;
          _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1592 * _1592) * -0.5f) / ((_1575 * _1575) + _1503)) * 1.442695f)) + ((((_1443.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1627;
          _1630 = ((((((_1467 * _1461) / _1485) + ((_1458 * _1461) / _1470)) * 4.3982296f) * exp2((((_1599 * _1599) * -0.5f) / ((_1576 * _1576) + _1503)) * 1.442695f)) + ((((_1446.x + _1422) * 0.25f) - _1422) * 6.2831855f)) * _1627;
          _1631 = max(0.125f, _1199);
          _1641 = max(0.01f, ((_1631 * (_1282 - _1628)) + _1628));
          _1642 = max(0.01f, (lerp(_1629, _1283, _1631)));
          _1643 = max(0.01f, (lerp(_1630, _1284, _1631)));
          _1645 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1652 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1662 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1672 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1697 = _1199;
          _1698 = _1203;
          _1699 = _1200;
          _1700 = _1201;
          _1701 = _1202;
          _1702 = _1118;
          _1703 = (min(30000.0f, (_exposure4.x * (((((_1652.x * _906) + (_1645.x * _905)) + (_1662.x * _907)) + (_1672.x * _908)) / _1641))) + _958);
          _1704 = (min(30000.0f, (_exposure4.x * (((((_1652.y * _906) + (_1645.y * _905)) + (_1662.y * _907)) + (_1672.y * _908)) / _1642))) + _959);
          _1705 = (min(30000.0f, (_exposure4.x * (((((_1652.z * _906) + (_1645.z * _905)) + (_1662.z * _907)) + (_1672.z * _908)) / _1643))) + _960);
          _1706 = _1641;
          _1707 = _1642;
          _1708 = _1643;
        } else {
          _1189 = _1152;
          _1190 = _714;
          _1191 = _715;
          _1192 = _716;
          _1193 = _1153;
          if ((_1118 == 53) || ((_1118 & 126) == 66)) {
            _1199 = _1189;
            _1200 = _1190;
            _1201 = _1191;
            _1202 = _1192;
            _1203 = _1193;
            _1205 = __3__36__0__0__g_bentCone.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1212 = __3__36__0__0__g_bentCone.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1222 = __3__36__0__0__g_bentCone.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1232 = __3__36__0__0__g_bentCone.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1245 = (((((_1212.x * _906) + (_1205.x * _905)) + (_1222.x * _907)) + (_1232.x * _908)) * 2.0f) + -1.0f;
            _1246 = (((((_1212.y * _906) + (_1205.y * _905)) + (_1222.y * _907)) + (_1232.y * _908)) * 2.0f) + -1.0f;
            _1247 = (((((_1212.z * _906) + (_1205.z * _905)) + (_1222.z * _907)) + (_1232.z * _908)) * 2.0f) + -1.0f;
            _1249 = rsqrt(dot(float3(_1245, _1246, _1247), float3(_1245, _1246, _1247)));  // [sem: invLength]
            _1250 = _1245 * _1249;
            _1251 = _1246 * _1249;
            _1252 = _1247 * _1249;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1264 = (half)(saturate((half)(_279 + 0.15002441h)));
              } else {
                _1264 = _279;
              }
            } else {
              _1264 = _279;
            }
            _1265 = float(_1264);
            if (_1118 == 53) {
              _1281 = (((asfloat(_globalLightParams.z) * _1265) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
            } else {
              _1281 = _bevelParams.y;
            }
            _1282 = float(_309);
            _1283 = float(_310);
            _1284 = float(_311);
            _1285 = dot(float3(_1200, _1201, _1202), float3(_1250, _1251, _1252));
            _1286 = -0.0f - _1052;
            _1287 = -0.0f - _1053;
            _1288 = -0.0f - _1054;
            _1289 = dot(float3(_1200, _1201, _1202), float3(_1286, _1287, _1288));
            _1295 = cos(abs(asin(_1289) - asin(_1285)) * 0.5f);
            _1299 = _1250 - (_1285 * _1200);
            _1300 = _1251 - (_1285 * _1201);
            _1301 = _1252 - (_1285 * _1202);
            _1305 = _1286 - (_1289 * _1200);
            _1306 = _1287 - (_1289 * _1201);
            _1307 = _1288 - (_1289 * _1202);
            // [sem: invLength]
            _1314 = rsqrt((dot(float3(_1305, _1306, _1307), float3(_1305, _1306, _1307)) * dot(float3(_1299, _1300, _1301), float3(_1299, _1300, _1301))) + 0.0001f) * dot(float3(_1299, _1300, _1301), float3(_1305, _1306, _1307));
            _1324 = min(max(_1265, 0.09803922f), 1.0f);
            _1325 = _1324 * _1324;
            _1326 = _1325 * 0.5f;
            _1327 = _1325 * 2.0f;
            _1328 = _1289 + _1285;
            _1329 = _1328 - _1281;
            _1338 = 1.0f / ((1.19f / _1295) + (_1295 * 0.36f));
            _1343 = ((_1338 * (0.6f - (_1314 * 0.8f))) + 1.0f) * sqrt(saturate((_1314 * 0.5f) + 0.5f));
            _1349 = 1.0f - (sqrt(saturate(1.0f - (_1343 * _1343))) * _1295);
            _1350 = _1349 * _1349;
            _1354 = 0.9534794f - ((_1350 * _1350) * (_1349 * 0.9534794f));
            _1355 = _1338 * _1343;
            _1360 = (sqrt(1.0f - (_1355 * _1355)) * 0.5f) / _1295;
            _1361 = log2(_1282);
            _1362 = log2(_1283);
            _1363 = log2(_1284);
            _1375 = ((_1354 * _1354) * (exp2((((_1329 * _1329) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1325 * 1.2533141f))) * exp2(-5.741926f - (_1314 * 5.265837f));
            _1379 = _1328 - (_1281 * 4.0f);
            _1389 = 1.0f - (_1295 * 0.5f);
            _1390 = _1389 * _1389;
            _1394 = (_1390 * _1390) * (0.9534794f - (_1295 * 0.4767397f));
            _1396 = 0.9534794f - _1394;
            _1397 = 0.8f / _1295;
            _1410 = (((_1396 * _1396) * (_1394 + 0.046520565f)) * (exp2((((_1379 * _1379) * -0.5f) / (_1327 * _1327)) * 1.442695f) / (_1325 * 5.0132565f))) * exp2((_1314 * 24.525816f) + -24.208424f);
            _1420 = min(0.0f, (-0.0f - ((_1375 * exp2(_1361 * _1360)) + (_1410 * exp2(_1397 * _1361)))));
            _1421 = min(0.0f, (-0.0f - ((_1375 * exp2(_1362 * _1360)) + (_1410 * exp2(_1397 * _1362)))));
            _1422 = min(0.0f, (-0.0f - ((_1375 * exp2(_1363 * _1360)) + (_1410 * exp2(_1397 * _1363)))));
            _1431 = saturate(abs(dot(float3(_1250, _1251, _1252), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1440 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1443 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1446 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1431, _1265, saturate(sqrt(exp2(_1363 * 1.5f)))), 0.0f);
            _1453 = min(0.99f, _1440.x);
            _1454 = min(0.99f, _1443.x);
            _1455 = min(0.99f, _1446.x);
            _1456 = min(0.99f, _1440.y);
            _1457 = min(0.99f, _1443.y);
            _1458 = min(0.99f, _1446.y);
            _1459 = _1453 * _1453;
            _1460 = _1454 * _1454;
            _1461 = _1455 * _1455;
            _1462 = _1456 * _1456;
            _1463 = _1457 * _1457;
            _1464 = _1458 * _1458;
            _1465 = _1462 * _1456;
            _1466 = _1463 * _1457;
            _1467 = _1464 * _1458;
            _1468 = 1.0f - _1459;
            _1469 = 1.0f - _1460;
            _1470 = 1.0f - _1461;
            _1480 = _1468 * _1468;
            _1481 = _1469 * _1469;
            _1482 = _1470 * _1470;
            _1483 = _1480 * _1468;
            _1484 = _1481 * _1469;
            _1485 = _1482 * _1470;
            _1493 = min(max(_1265, 0.18f), 0.6f);
            _1494 = _1493 * _1493;
            _1495 = _1494 * 0.25f;
            _1496 = _1494 * 4.0f;
            _1498 = (_1454 + _1453) + _1455;
            _1499 = _1453 / _1498;
            _1500 = _1454 / _1498;
            _1501 = _1455 / _1498;
            _1502 = dot(float3(_1494, _1495, _1496), float3(_1499, _1500, _1501));
            _1503 = _1502 * _1502;
            _1506 = asin(min(max(_1289, -1.0f), 1.0f)) + asin(min(max(_1285, -1.0f), 1.0f));
            _1507 = _1506 * 0.5f;
            _1508 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1499, _1500, _1501));
            _1518 = _1508 * _1508;
            _1541 = (_1457 + _1456) + _1458;
            _1545 = dot(float3(_1494, _1495, _1496), float3((_1456 / _1541), (_1457 / _1541), (_1458 / _1541)));
            _1549 = sqrt((_1545 * _1545) + (_1503 * 2.0f));
            _1567 = (_1545 * 3.0f) + (_1502 * 2.0f);
            _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1465) + _1456);
            _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1466) + _1457);
            _1576 = (((_1467 + _1458) * ((_1461 * 0.7f) + 1.0f)) * _1549) / ((_1567 * _1467) + _1458);
            _1585 = _1507 - (((_1518 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
            _1592 = _1507 - (((_1518 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
            _1599 = _1507 - (((_1518 * (((_1461 * 4.0f) * _1464) + (_1482 * 2.0f))) * (1.0f - ((_1464 * 2.0f) / _1482))) / _1485);
            _1627 = exp2((((_1506 * -0.25f) * _1507) / _1503) * 1.442695f) * 1.4f;
            _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1585 * _1585) * -0.5f) / ((_1574 * _1574) + _1503)) * 1.442695f)) + ((((_1440.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1627;
            _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1592 * _1592) * -0.5f) / ((_1575 * _1575) + _1503)) * 1.442695f)) + ((((_1443.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1627;
            _1630 = ((((((_1467 * _1461) / _1485) + ((_1458 * _1461) / _1470)) * 4.3982296f) * exp2((((_1599 * _1599) * -0.5f) / ((_1576 * _1576) + _1503)) * 1.442695f)) + ((((_1446.x + _1422) * 0.25f) - _1422) * 6.2831855f)) * _1627;
            _1631 = max(0.125f, _1199);
            _1641 = max(0.01f, ((_1631 * (_1282 - _1628)) + _1628));
            _1642 = max(0.01f, (lerp(_1629, _1283, _1631)));
            _1643 = max(0.01f, (lerp(_1630, _1284, _1631)));
            _1645 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1652 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1662 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1672 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1697 = _1199;
            _1698 = _1203;
            _1699 = _1200;
            _1700 = _1201;
            _1701 = _1202;
            _1702 = _1118;
            _1703 = (min(30000.0f, (_exposure4.x * (((((_1652.x * _906) + (_1645.x * _905)) + (_1662.x * _907)) + (_1672.x * _908)) / _1641))) + _958);
            _1704 = (min(30000.0f, (_exposure4.x * (((((_1652.y * _906) + (_1645.y * _905)) + (_1662.y * _907)) + (_1672.y * _908)) / _1642))) + _959);
            _1705 = (min(30000.0f, (_exposure4.x * (((((_1652.z * _906) + (_1645.z * _905)) + (_1662.z * _907)) + (_1672.z * _908)) / _1643))) + _960);
            _1706 = _1641;
            _1707 = _1642;
            _1708 = _1643;
          } else {
            _1697 = _1189;
            _1698 = _1193;
            _1699 = _1190;
            _1700 = _1191;
            _1701 = _1192;
            _1702 = _1118;
            _1703 = _958;
            _1704 = _959;
            _1705 = _960;
            _1706 = 0.0f;
            _1707 = 0.0f;
            _1708 = 0.0f;
          }
        }
      }
    }
    _1715 = -0.0f - min(0.0f, (-0.0f - _1703));
    _1716 = -0.0f - min(0.0f, (-0.0f - _1704));
    _1717 = -0.0f - min(0.0f, (-0.0f - _1705));
    half2 _1719 = __3__36__0__0__g_sceneAO.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1726 = __3__36__0__0__g_sceneAO.Load(int3(_920, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1735 = __3__36__0__0__g_sceneAO.Load(int3(_526, _934, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1744 = __3__36__0__0__g_sceneAO.Load(int3(_920, _934, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1751 = (((float(_1726.x) * _906) + (float(_1719.x) * _905)) + (float(_1735.x) * _907)) + (float(_1744.x) * _908);
    if ((uint)_1702 > (uint)11) {
      _1758 = ((uint)_1702 < (uint)19);
      if (!((uint)_1702 < (uint)20)) {
        _1761 = _1758;
        _1764 = _1761;
        _1765 = (_1702 == 107);
      } else {
        _1764 = _1758;
        _1765 = true;
      }
    } else {
      if (!((uint)_1702 > (uint)10)) {
        _1761 = false;
        _1764 = _1761;
        _1765 = (_1702 == 107);
      } else {
        _1764 = false;
        _1765 = true;
      }
    }
    _1770 = (_1702 == 65);
    _1771 = _1770 || (_1764 || ((_1702 == 96) || _1765));
    _1773 = select(_1771, float(_1698), 0.0f);
    _1776 = ((uint)(_1702 & 24) > (uint)23);
    if (_1776) {
      _1778 = (_1702 == 29);
      if (_1778) {
        _1783 = float(saturate(_279));
      } else {
        _1783 = 0.0f;
      }
      _1785 = (uint)((half)(_278 * 255.0h));
      if (_187) {
        _1794 = select(((_1785 & 128) != 0), 1.0f, 0.0f);
        _1795 = (((float)((uint)((uint)(_1785 & 127)))) * 0.007874016f);
      } else {
        _1794 = 0.0f;
        _1795 = 0.0f;
      }
      _1796 = half(_1795);
      _1800 = (_1796 > 0.99902344h);
      _1805 = _1794;
      _1806 = _1796;
      _1807 = (half)(select(((_1702 == 24) || _1778), 0.010002136f, _279));
      _1808 = _1783;
      _1809 = (half)(select(_1800, 1.0f, _309));
      _1810 = (half)(select(_1800, 1.0f, _310));
      _1811 = (half)(select(_1800, 1.0f, _311));
    } else {
      _1805 = 0.0f;
      _1806 = (half)(select(_1771, 0.0f, _1698));
      _1807 = _279;
      _1808 = 0.0f;
      _1809 = _309;
      _1810 = _310;
      _1811 = _311;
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
      float3 _rndx_fcBaseColor = float3(float(_1809), float(_1810), float(_1811));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1809 = half(_rndx_fscColor.x);
      _1810 = half(_rndx_fscColor.y);
      _1811 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1812 = _1702 & -2;
    _1813 = (_1812 == 66);
    _1814 = (_1702 == 53);
    _1815 = _1814 || _1813;
    _1816 = -0.0f - _1052;
    _1817 = -0.0f - _1053;
    _1818 = -0.0f - _1054;
    _1819 = dot(float3(_1816, _1817, _1818), float3(_714, _715, _716));
    if (_1815) {
      _1823 = abs(_1819);
    } else {
      _1823 = _1819;
    }
    _1824 = saturate(_1823);  // [sem: _1823_sat]
    _1825 = _117.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1826 = (_1825 == 0);
    if (_1826) {
      if ((uint)_119 > (uint)51) {
        if (!(((_117.x & 125) == 105) || ((uint)_119 < (uint)68))) {
          _1846 = (_119 == 98);
        } else {
          _1846 = true;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              _1846 = (_119 == 98);
            } else {
              _1846 = true;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              _1846 = (_119 == 98);
            } else {
              _1846 = true;
            }
          }
        } else {
          _1846 = (_119 == 98);
        }
      }
    } else {
      _1846 = true;
    }
    [branch]
    if (_1776) {
      _1855 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_101, _103, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1855 = _114.x;
    }
    _1883 = mad((_projToPrevProj[3].z), _1855, mad((_projToPrevProj[3].y), _1010, ((_projToPrevProj[3].x) * _1008))) + (_projToPrevProj[3].w);
    if (_1846) {
      _1890 = __3__36__0__0__g_velocity.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1896 = (_1890.x * 2.0f);
      _1897 = (_1890.y * 2.0f);
    } else {
      _1896 = (((mad((_projToPrevProj[0].z), _1855, mad((_projToPrevProj[0].y), _1010, ((_projToPrevProj[0].x) * _1008))) + (_projToPrevProj[0].w)) / _1883) - _1008);
      _1897 = (((mad((_projToPrevProj[1].z), _1855, mad((_projToPrevProj[1].y), _1010, ((_projToPrevProj[1].x) * _1008))) + (_projToPrevProj[1].w)) / _1883) - _1010);
    }
    _1899 = _nearFarProj.x / max(1e-07f, _1855);
    _1902 = (_1896 * 0.5f) + _111;
    _1903 = _112 - (_1897 * 0.5f);
    _1911 = select((((_1902 < 0.0f) || (_1902 > 1.0f)) || ((_1903 < 0.0f) || (_1903 > 1.0f))), 1.0f, 0.0f);
    _1917 = (_bufferSizeAndInvSize.x * _1902) + -0.5f;
    _1918 = (_bufferSizeAndInvSize.y * _1903) + -0.5f;
    _1921 = (int)(floor(_1917));
    _1922 = (int)(floor(_1918));
    _1923 = (float)((int)(_1921));
    _1924 = (float)((int)(_1922));
    _1929 = (_1923 + 0.5f) * _bufferSizeAndInvSize.z;
    _1930 = (_1924 + 0.5f) * _bufferSizeAndInvSize.w;
    _1932 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1929, _1930));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1955 = mad(((uint)((uint)(_1932.w)) >> 24), 16777216, mad(((uint)((uint)(_1932.z)) >> 24), 65536, mad(((uint)((uint)(_1932.y)) >> 24), 256, ((uint)((uint)(_1932.x)) >> 24))));
    if (_1826) {
      if ((uint)_119 > (uint)51) {
        if (!((_119 == 98) || (((_117.x & 125) == 105) || ((uint)_119 < (uint)68)))) {
          _1985 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1985 = 0.0f;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              _1985 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1985 = 0.0f;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              _1985 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1985 = 0.0f;
            }
          }
        } else {
          _1985 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1985 = 0.0f;
    }
    _1993 = _screenPercentage.x * 2.0f;
    _1994 = _1993 * abs(_111 + -0.5f);
    _1995 = _screenPercentage.y * 2.0f;
    _1996 = _1995 * abs(_112 + -0.5f);
    _2000 = sqrt(dot(float2(_1994, _1996), float2(_1994, _1996)) + 1.0f) * _1899;
    _2017 = _1993 * abs(_1902 + -0.5f);
    _2018 = _1995 * abs(_1903 + -0.5f);
    _2021 = sqrt(dot(float2(_2017, _2018), float2(_2017, _2018)) + 1.0f);
    _2036 = _630 || ((uint)((int)(_1702) + (int)(-97)) < (uint)2);
    _2038 = _1899 * _1899;
    _2040 = (_2038 * select(_2036, 0.5f, 0.2f)) + 1.0f;
    _2044 = ((uint)((int)(_1702) + (int)(-52)) < (uint)16);
    if (_2044) {
      _2063 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2063 = 50.0f;
    }
    _2069 = select(_2044, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1899 + -1.0f))));
    _2074 = max(0.0f, (abs(_2000 - (_2021 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1932.x & 16777215)))) * 5.960465e-08f))) - _1985))) - _2069));
    _2075 = max(0.0f, (abs(_2000 - (_2021 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1932.y & 16777215)))) * 5.960465e-08f))) - _1985))) - _2069));
    _2076 = max(0.0f, (abs(_2000 - (_2021 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1932.z & 16777215)))) * 5.960465e-08f))) - _1985))) - _2069));
    _2077 = max(0.0f, (abs(_2000 - (_2021 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1932.w & 16777215)))) * 5.960465e-08f))) - _1985))) - _2069));
    _2078 = _2074 * _2074;
    _2079 = _2075 * _2075;
    _2080 = _2076 * _2076;
    _2081 = _2077 * _2077;
    _2083 = (-1.442695f / ((_2038 * 0.1f) + 1.0f)) * select(_2036, 0.2f, _2063);
    _2096 = select((_2078 > _2040), 0.0f, exp2(_2083 * _2078));
    _2097 = select((_2079 > _2040), 0.0f, exp2(_2079 * _2083));
    _2098 = select((_2080 > _2040), 0.0f, exp2(_2080 * _2083));
    _2099 = select((_2081 > _2040), 0.0f, exp2(_2081 * _2083));
    if (!_1776) {
      _2101 = _1955 & 127;
      _2102 = _1955 & 32512;
      _2103 = _1955 & 8323072;
      _2104 = _1955 & 2130706432;
      _2126 = ((uint)((int)(_2101) + (int)(-52)) < (uint)16);
      _2128 = ((uint)((uint)(_1955)) >> 8) & 127;
      _2130 = ((uint)((int)(_2128) + (int)(-52)) < (uint)16);
      _2132 = ((uint)((uint)(_1955)) >> 16) & 127;
      _2134 = ((uint)((int)(_2132) + (int)(-52)) < (uint)16);
      _2136 = ((uint)((uint)(_1955)) >> 24) & 127;
      _2138 = ((uint)((int)(_2136) + (int)(-52)) < (uint)16);
      _2151 = ((uint)((int)(_119) + (int)(-52)) < (uint)16);
      _2153 = (_1825 != 0) || _2151;
      _2162 = (_1702 == 6);
      _2184 = ((uint)((int)(_1702) + (int)(-105)) < (uint)3);
      _2234 = (_2096 * ((float)((bool)((_658 || ((_2101 != 53) && ((_1955 & 126) != 66))) && (!((_2153 ^ (((_1955 & 128) != 0) || _2126)) || ((_2162 ^ (_2101 == 6)) || ((_2151 ^ _2126) || (_2184 ^ ((_2101 == 107) || ((uint)((int)(_2101) + (int)(-105)) < (uint)2)))))))))));
      _2235 = (_2097 * ((float)((bool)((_658 || ((_2102 != 13568) && ((_1955 & 32256) != 16896))) && (!((_2153 ^ (((_1955 & 32768) != 0) || _2130)) || ((_2162 ^ (_2102 == 1536)) || ((_2151 ^ _2130) || (_2184 ^ (((_1955 & 32000) == 26880) || (_2102 == 27136)))))))))));
      _2236 = (_2098 * ((float)((bool)((_658 || ((_2103 != 3473408) && ((_1955 & 8257536) != 4325376))) && (!((_2153 ^ (((_1955 & 8388608) != 0) || _2134)) || ((_2162 ^ (_2103 == 393216)) || ((_2151 ^ _2134) || (_2184 ^ (((_1955 & 8192000) == 6881280) || (_2103 == 6946816)))))))))));
      _2237 = (_2099 * ((float)((bool)((_658 || ((_2104 != 889192448) && ((_1955 & 2113929216) != 1107296256))) && (!((_2153 ^ (((int)_1955 < (int)0) || _2138)) || ((_2162 ^ (_2104 == 100663296)) || ((_2151 ^ _2138) || (_2184 ^ (((_1955 & 2097152000) == 1761607680) || (_2104 == 1778384896)))))))))));
      _2238 = ((int)(uint)((int)(((uint)((int)(_2136) + (int)(-12)) < (uint)9) || (((uint)((int)(_2132) + (int)(-12)) < (uint)9) || (((uint)((int)(_2101) + (int)(-12)) < (uint)9) || ((uint)((int)(_2128) + (int)(-12)) < (uint)9))))));
    } else {
      _2234 = _2096;
      _2235 = _2097;
      _2236 = _2098;
      _2237 = _2099;
      _2238 = 0;
    }
    _2240 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1929, _1930));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2259 = min(1.0f, ((((float)((uint)((uint)(_2240.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2260 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2261 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2263 = rsqrt(dot(float3(_2259, _2260, _2261), float3(_2259, _2260, _2261)));  // [sem: invLength]
    _2268 = saturate(dot(float3(_714, _715, _716), float3((_2263 * _2259), (_2263 * _2260), (_2263 * _2261))));  // [sem: expr_sat]
    _2283 = min(1.0f, ((((float)((uint)((uint)(_2240.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2284 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2285 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2287 = rsqrt(dot(float3(_2283, _2284, _2285), float3(_2283, _2284, _2285)));  // [sem: invLength]
    _2292 = saturate(dot(float3(_714, _715, _716), float3((_2287 * _2283), (_2287 * _2284), (_2287 * _2285))));  // [sem: expr_sat]
    _2307 = min(1.0f, ((((float)((uint)((uint)(_2240.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2308 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2309 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2311 = rsqrt(dot(float3(_2307, _2308, _2309), float3(_2307, _2308, _2309)));  // [sem: invLength]
    _2316 = saturate(dot(float3(_714, _715, _716), float3((_2311 * _2307), (_2311 * _2308), (_2311 * _2309))));  // [sem: expr_sat]
    _2331 = min(1.0f, ((((float)((uint)((uint)(_2240.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2332 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2333 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2240.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2335 = rsqrt(dot(float3(_2331, _2332, _2333), float3(_2331, _2332, _2333)));  // [sem: invLength]
    _2340 = saturate(dot(float3(_714, _715, _716), float3((_2335 * _2331), (_2335 * _2332), (_2335 * _2333))));  // [sem: expr_sat]
    _2343 = select((_1814 || (_1813 || _2036)), 0.01f, 1.0f);
    _2360 = _1917 - _1923;
    _2361 = _1918 - _1924;
    _2362 = 1.0f - _2360;
    _2363 = 1.0f - _2361;
    _2368 = (_2362 * _2361) * _2234;
    _2370 = (_2361 * _2360) * _2235;
    _2372 = (_2363 * _2360) * _2236;
    _2374 = (_2363 * _2362) * _2237;
    _2376 = saturate(select(_1776, 1.0f, (pow(_2316, _2343))) * _2368);  // [sem: expr_sat]
    _2377 = saturate(select(_1776, 1.0f, (pow(_2340, _2343))) * _2370);  // [sem: expr_sat]
    _2378 = saturate(select(_1776, 1.0f, (pow(_2292, _2343))) * _2372);  // [sem: expr_sat]
    _2379 = saturate(select(_1776, 1.0f, (pow(_2268, _2343))) * _2374);  // [sem: expr_sat]
    _2382 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2383 = WaveReadLaneFirst(_2382);
    [branch]
    if (!(_2383 == 0)) {
      _2391 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_101) >> 5), ((int)(_103) >> 5), 0)))).x) & 4;
      _2393 = (uint)((uint)(_2391)) >> 2;
      if (!(_2391 == 0)) {
        _2401 = max((saturate(dot(float3(_1715, _1716, _1717), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1911);
        _2402 = _2393;
      } else {
        _2401 = _1911;
        _2402 = _2393;
      }
    } else {
      _2401 = _1911;
      _2402 = 0;
    }
    // [sem: expr_sat]
    _2412 = saturate(max(_2401, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _2413 = (uint)((uint)(_1922)) + (uint)(1);
    half4 _2415 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1921, _2413, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2420 = (uint)((uint)(_1921)) + (uint)(1);
    half4 _2421 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2420, _2413, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2426 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2420, _1922, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2431 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1921, _1922, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2436 = dot(float4(_2376, _2377, _2378, _2379), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2445 = saturate(dot(float4(_2376, _2377, _2378, _2379), float4(float(_2415.w), float(_2421.w), float(_2426.w), float(_2431.w))) * (1.0f / max(1.0f, _2436)));
    _2450 = sqrt((_1897 * _1897) + (_1896 * _1896)) * 50.0f;
    if (_2044) {
      _2459 = saturate(1.0f - _2450);  // [sem: expr_sat]
    } else {
      _2459 = (1.0f - (saturate(_2450) * 0.5f));  // [sem: expr_sat]
    }
    _2463 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _2466 = min(31.0f, ((_2459 * 15.0f) * _2463));
    _2467 = (_1702 == 29);
    if (_2467) {
      _2471 = min(2.0f, _2466);
    } else {
      _2471 = _2466;
    }
    _2472 = (_1702 == 24);
    _2473 = select(_2472, 1.0f, _2445);
    _2475 = (_2473 * _2473) * 4.0f;
    _2478 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_111, _112), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2483 = saturate(_2478.w);  // [sem: expr_sat]
    _2485 = 1.0f / max(1e-06f, _2436);
    _2487 = _2485 * _2376;
    _2488 = _2485 * _2377;
    _2489 = _2485 * _2378;
    _2490 = _2485 * _2379;
    if (!((_2485 * _2436) == 0.0f)) {
      _2503 = saturate(saturate(max(_2412, (1.0f / ((saturate(_2475) * _2471) + 1.0f))) + _renderParams.z));  // [sem: expr_sat]
    } else {
      _2503 = 1.0f;  // [sem: expr_sat]
    }
    _2545 = 1.0f / _exposure4.x;
    _2562 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2490 * float(_2431.x)) + ((_2489 * float(_2426.x)) + ((_2487 * float(_2415.x)) + (_2488 * float(_2421.x))))))) * _exposure4.y)))));
    _2563 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2490 * float(_2431.y)) + ((_2489 * float(_2426.y)) + ((_2487 * float(_2415.y)) + (_2488 * float(_2421.y))))))) * _exposure4.y)))));
    _2564 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2490 * float(_2431.z)) + ((_2489 * float(_2426.z)) + ((_2487 * float(_2415.z)) + (_2488 * float(_2421.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1813) {
        _2595 = _2562;
        _2596 = _2563;
        _2597 = _2564;
        _2598 = _2503;
        _2602 = _2595;
        _2603 = _2596;
        _2604 = _2597;
        _2605 = _2598;
        _2606 = saturate(_2445 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1814) {
          _2569 = dot(float3(_2562, _2563, _2564), float3(0.212671f, 0.71516f, 0.072169f));
          _2585 = ((min(_2569, _2478.y) / max(1e-06f, _2569)) * _2483) + saturate(1.0f - _2483);
          _2590 = saturate(((_2483 * 0.5f) * saturate(((_2478.x - _2569) * 2.0f) / max(1e-06f, _2478.x))) + _2503);  // [sem: expr_sat]
          _2591 = (_2585 * _2562);
          _2592 = (_2585 * _2563);
          _2593 = (_2585 * _2564);
        } else {
          _2590 = _2503;  // [sem: expr_sat]
          _2591 = _2562;
          _2592 = _2563;
          _2593 = _2564;
        }
        if (!_2472) {
          _2595 = _2591;
          _2596 = _2592;
          _2597 = _2593;
          _2598 = _2590;
          _2602 = _2595;
          _2603 = _2596;
          _2604 = _2597;
          _2605 = _2598;
          _2606 = saturate(_2445 + 0.0625f);  // [sem: expr_sat]
        } else {
          _2602 = _2591;
          _2603 = _2592;
          _2604 = _2593;
          _2605 = _2590;
          _2606 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _2590 = _2503;  // [sem: expr_sat]
      _2591 = _2562;
      _2592 = _2563;
      _2593 = _2564;
      if (!_2472) {
        _2595 = _2591;
        _2596 = _2592;
        _2597 = _2593;
        _2598 = _2590;
        _2602 = _2595;
        _2603 = _2596;
        _2604 = _2597;
        _2605 = _2598;
        _2606 = saturate(_2445 + 0.0625f);  // [sem: expr_sat]
      } else {
        _2602 = _2591;
        _2603 = _2592;
        _2604 = _2593;
        _2605 = _2590;
        _2606 = 0.0f;  // [sem: expr_sat]
      }
    }
    _2613 = (_2605 * (_1715 - _2602)) + _2602;
    _2614 = (_2605 * (_1716 - _2603)) + _2603;
    _2615 = (_2605 * (_1717 - _2604)) + _2604;
    __3__38__0__1__g_diffuseResultUAV[int2(_101, _103)] = float4((half)(half(_2613)), (half)(half(_2614)), (half)(half(_2615)), (half)(half(_2606)));
    _2622 = float(_1809);
    _2623 = float(_1810);
    _2624 = float(_1811);
    if (_1702 == 52) {
      _2631 = saturate(((_2623 + _2622) + _2624) * 1.2f);  // [sem: expr_sat]
    } else {
      _2631 = 1.0f;  // [sem: expr_sat]
    }
    _2632 = float(_1806);
    _2638 = (0.7f / min(max(max(max(_2622, _2623), _2624), 0.01f), 0.7f)) * _2631;
    _2648 = (((_2638 * _2622) + -0.04f) * _2632) + 0.04f;
    _2649 = (((_2638 * _2623) + -0.04f) * _2632) + 0.04f;
    _2650 = (((_2638 * _2624) + -0.04f) * _2632) + 0.04f;
    _2651 = select(_1776, 1.0f, ((((float(_1726.y) * _906) + (float(_1719.y) * _905)) + (float(_1735.y) * _907)) + (float(_1744.y) * _908)));
    if (!_1776) {
      _2656 = saturate(1.0f - _1751);  // [sem: expr_sat]
    } else {
      _2656 = 1.0f;  // [sem: expr_sat]
    }
    _2657 = (_2238 != 0);
    _2660 = (_1702 == 98) || (_1812 == 96);
    if (!_2660) {
      bool __branch_chain_2661;
      if ((uint)((int)(_1702) + (int)(-105)) < (uint)2) {
        _2668 = _187;
        __branch_chain_2661 = true;
      } else {
        if (!((uint)((int)(_1702) + (int)(-11)) < (uint)9)) {
          _2668 = false;
          __branch_chain_2661 = true;
        } else {
          _2711 = 0.0h;
          _2712 = _1702;
          _2713 = 0.0f;
          _2714 = 0.0f;
          _2715 = 0.0f;
          __branch_chain_2661 = false;
        }
      }
      if (__branch_chain_2661) {
        _2670 = (_1702 == 107) || _2668;
        _2673 = select(_2670, 0.0f, _1806);
        if (_2670 || (!_1770)) {
          if (!(_1702 == 33)) {
            if (_1702 == 54) {
              if (!((((int)((uint)((_1074 * 255.0f) + 0.5f))) & 112) == 0)) {
                _2696 = (uint)((_1074 * 255.0f) + 0.5f);
                _2698 = ((uint)((uint)(_2696)) >> 4) & 7;
                if (!(_2698 == 0)) {
                  _2705 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2698) + (int)(1)))];
                  _2711 = _2673;
                  _2712 = _1702;
                  _2713 = min((1.0f - _2705.y), _2705.x);
                  _2714 = (((float)((uint)((uint)(_2696 & 15)))) * 0.06666667f);
                  _2715 = _2705.x;
                } else {
                  _2711 = _2673;
                  _2712 = _1702;
                  _2713 = 0.0f;
                  _2714 = 0.0f;
                  _2715 = 0.0f;
                }
              } else {
                _2711 = _2673;
                _2712 = 52;
                _2713 = 0.0f;
                _2714 = 0.0f;
                _2715 = 0.0f;
              }
            } else {
              if (_1702 == 55) {
                _2711 = _2673;
                _2712 = select(((((int)((uint)((_1074 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2713 = 0.0f;
                _2714 = 0.0f;
                _2715 = 0.0f;
              } else {
                _2711 = _2673;
                _2712 = _1702;
                _2713 = 0.0f;
                _2714 = 0.0f;
                _2715 = 0.0f;
              }
            }
          } else {
            _2696 = (uint)((_1074 * 255.0f) + 0.5f);
            _2698 = ((uint)((uint)(_2696)) >> 4) & 7;
            if (!(_2698 == 0)) {
              _2705 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2698) + (int)(1)))];
              _2711 = _2673;
              _2712 = _1702;
              _2713 = min((1.0f - _2705.y), _2705.x);
              _2714 = (((float)((uint)((uint)(_2696 & 15)))) * 0.06666667f);
              _2715 = _2705.x;
            } else {
              _2711 = _2673;
              _2712 = _1702;
              _2713 = 0.0f;
              _2714 = 0.0f;
              _2715 = 0.0f;
            }
          }
        } else {
          _2711 = 0.0h;
          _2712 = 65;
          _2713 = 0.0f;
          _2714 = 0.0f;
          _2715 = 0.0f;
        }
      }
    } else {
      _2711 = 0.0h;
      _2712 = _1702;
      _2713 = 0.0f;
      _2714 = 0.0f;
      _2715 = 0.0f;
    }
    _2717 = dot(float3(_1052, _1053, _1054), float3(_714, _715, _716)) * 2.0f;
    _2721 = _1052 - (_2717 * _714);
    _2722 = _1053 - (_2717 * _715);
    _2723 = _1054 - (_2717 * _716);
    _2729 = (_1049 * _1049) + (_1047 * _1047);
    _2732 = sqrt(_2729 + (_1048 * _1048)) * 2.0f;
    [branch]
    if (_1807 < 0.099975586h) {
      _2741 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x);
    } else {
      _2741 = min(1000.0f, _2732);
    }
    _2742 = float(_1807);
    _2745 = select((_2742 < 0.8f), _2741, 0.0f) * rsqrt(dot(float3(_2721, _2722, _2723), float3(_2721, _2722, _2723)));
    _2746 = _2745 * _2721;
    _2747 = _2745 * _2722;
    _2748 = _2745 * _2723;
    _2753 = dot(float3(_2746, _2747, _2748), float3((-0.0f - _714), (-0.0f - _715), (-0.0f - _716))) * 2.0f;
    _2758 = (_2746 + _1047) + (_2753 * _714);
    _2760 = (_2747 + _1048) + (_2753 * _715);
    _2762 = (_2748 + _1049) + (_2753 * _716);
    _2786 = mad((_viewProjRelative[0].z), _2762, mad((_viewProjRelative[0].y), _2760, (_2758 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w);
    _2790 = mad((_viewProjRelative[1].z), _2762, mad((_viewProjRelative[1].y), _2760, (_2758 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w);
    _2794 = mad((_viewProjRelative[2].z), _2762, mad((_viewProjRelative[2].y), _2760, (_2758 * (_viewProjRelative[2].x)))) + (_viewProjRelative[2].w);
    _2798 = mad((_viewProjRelative[3].z), _2762, mad((_viewProjRelative[3].y), _2760, (_2758 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
    _2828 = mad((_projToPrevProj[3].w), _2798, mad((_projToPrevProj[3].z), _2794, mad((_projToPrevProj[3].y), _2790, ((_projToPrevProj[3].x) * _2786))));
    _2844 = mad((_projToPrevProj[3].z), _114.x, mad((_projToPrevProj[3].y), _1010, ((_projToPrevProj[3].x) * _1008))) + (_projToPrevProj[3].w);
    _2847 = ((mad((_projToPrevProj[0].z), _114.x, mad((_projToPrevProj[0].y), _1010, ((_projToPrevProj[0].x) * _1008))) + (_projToPrevProj[0].w)) / _2844) - _1008;
    _2848 = ((mad((_projToPrevProj[1].z), _114.x, mad((_projToPrevProj[1].y), _1010, ((_projToPrevProj[1].x) * _1008))) + (_projToPrevProj[1].w)) / _2844) - _1010;
    _2849 = ((mad((_projToPrevProj[0].w), _2798, mad((_projToPrevProj[0].z), _2794, mad((_projToPrevProj[0].y), _2790, ((_projToPrevProj[0].x) * _2786)))) / _2828) - (_2786 / _2798)) - _2847;
    _2850 = ((mad((_projToPrevProj[1].w), _2798, mad((_projToPrevProj[1].z), _2794, mad((_projToPrevProj[1].y), _2790, ((_projToPrevProj[1].x) * _2786)))) / _2828) - (_2790 / _2798)) - _2848;
    _2859 = _2712 & -2;
    _2862 = (_2712 == 29);
    _2864 = select((_2862 || ((_2859 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2651);
    _2868 = float(_2711);
    _2873 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2899 = saturate(saturate(1.0f - (((_2868 * _123) / max(0.001f, _1824)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2873 * 0.075f)) + max(0.02f, _2742)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2868) * 0.75f)));
    if (_2712 == 64) {
      _2908 = ((saturate(_123 * 0.25f) * (_2899 + -0.39990234f)) + 0.39990234f);
    } else {
      _2908 = _2899;
    }
    _2910 = (_2873 * 16.0f) + 16.0f;
    _2916 = select((_2873 > 1.0f), 0.0f, saturate((1.0f / _2910) * (_123 - _2910)));
    if (_2712 == 105) {
      _2927 = 1.0f;
      _2931 = select((_2712 == 65), 0.0f, _2927);
    } else {
      if (!((uint)(_2712 & 24) > (uint)23)) {
        _2927 = select((_2712 == 107), 1.0f, ((_2916 + _2908) - (_2916 * _2908)));
        _2931 = select((_2712 == 65), 0.0f, _2927);
      } else {
        _2931 = 0.0f;
      }
    }
    _2937 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2941 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2931) * _2937)) * saturate(sqrt((_2850 * _2850) + (_2849 * _2849)));
    if ((uint)_2712 > (uint)51) {
      if ((uint)_2712 < (uint)68) {
        if (_2712 == 66) {
          _2958 = (half)(max(0.099975586h, _1807));
          _2961 = _2958;
          _2962 = (half)(max(0.89990234h, _1807));
        } else {
          _2953 = max(0.099975586h, _1807);
          if ((_2712 == 53) || (_2859 == 66)) {
            _2958 = _2953;
            _2961 = _2958;
            _2962 = (half)(max(0.89990234h, _1807));
          } else {
            _2961 = _2953;
            _2962 = _2953;
          }
        }
      } else {
        _2947 = max(0.099975586h, _1807);
        _2961 = _2947;
        _2962 = _2947;
      }
    } else {
      _2953 = max(0.099975586h, _1807);
      if ((_2712 == 53) || (_2859 == 66)) {
        _2958 = _2953;
        _2961 = _2958;
        _2962 = (half)(max(0.89990234h, _1807));
      } else {
        _2961 = _2953;
        _2962 = _2953;
      }
    }
    _2963 = float(_2962);
    _2964 = _2963 * _2963;
    _2965 = _2964 * _2964;
    _2978 = (((_2965 * _2316) - _2316) * _2316) + 1.0f;
    _2979 = (((_2965 * _2340) - _2340) * _2340) + 1.0f;
    _2980 = (((_2965 * _2292) - _2292) * _2292) + 1.0f;
    _2981 = (((_2965 * _2268) - _2268) * _2268) + 1.0f;
    _3021 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2420, _2413, 0))).x) * saturate(_2370)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1921, _2413, 0))).x) * saturate(_2368))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2420, _1922, 0))).x) * saturate(_2372))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1921, _1922, 0))).x) * saturate(_2374));
    _3026 = saturate(select(_2862, 1.0f, saturate((_2965 / (_2978 * _2978)) * _2316)) * _2368);  // [sem: expr_sat]
    _3027 = saturate(select(_2862, 1.0f, saturate((_2965 / (_2979 * _2979)) * _2340)) * _2370);  // [sem: expr_sat]
    _3028 = saturate(select(_2862, 1.0f, saturate((_2965 / (_2980 * _2980)) * _2292)) * _2372);  // [sem: expr_sat]
    _3029 = saturate(select(_2862, 1.0f, saturate((_2965 / (_2981 * _2981)) * _2268)) * _2374);  // [sem: expr_sat]
    _3030 = float(_2961);
    _3038 = exp2(log2(saturate(max(((1.0f - _3030) * 0.75f), (1.0f - _1824)))) * 0.1f);
    _3040 = (_3030 * _3030) + 1.001f;
    _3055 = select(_2862, 1.0f, saturate(((_2463 * _2463) * _2475) * exp2((log2(_3030) * 0.5f) * (((_2941 * 25.0f) * ((_3038 + _3040) / (_3040 - _3038))) + 1.0f))));
    _3057 = ((uint)((int)((uint)((uint)(_2712)) + (uint)(-12))) < (uint)9);
    if (_2657 || _3057) {
      _3067 = ((saturate(_123 * 0.005f) * (_3055 + -1.0f)) + 1.0f);
      _3068 = max(0.25f, _3021);
    } else {
      _3067 = _3055;
      _3068 = _3021;
    }
    _3069 = _1896 - _2847;
    _3070 = _1897 - _2848;
    _3072 = ((uint)((int)((uint)((uint)(_2712)) + (uint)(-52))) < (uint)16);
    if (_3072 || (_1846 && (!(_2657 || _3057)))) {
      _3087 = (31.0f - (saturate(sqrt((_3070 * _3070) + (_3069 * _3069)) * 200.0f) * 24.0f));
    } else {
      _3087 = 63.0f;
    }
    if (_renderParams.z > 0.0f) {
      _3105 = saturate((_2941 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _3105 = 0.0f;  // [sem: expr_sat]
    }
    _3106 = max(max(saturate(_2412), min(0.75f, saturate(max(0.0f, (1.0f / (max(select(_3072, 3.0f, 0.0f), ((_3068 * _3067) * _3087)) + 1.0f)))))), _3105);
    _3108 = ((uint)(_2712 & 24) > (uint)23);
    [branch]
    if (_3108) {
      _3119 = (_bufferSizeAndInvSize.x * ((_2847 * 0.5f) + _111)) + -0.5f;
      _3120 = (_bufferSizeAndInvSize.y * (_112 - (_2848 * 0.5f))) + -0.5f;
      _3123 = (int)(floor(_3119));
      _3124 = (int)(floor(_3120));
      _3125 = (float)((int)(_3123));
      _3126 = (float)((int)(_3124));
      [branch]
      if (_2862) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3136 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3125 + 0.5f) * _bufferSizeAndInvSize.z), ((_3126 + 0.5f) * _bufferSizeAndInvSize.w)));
        _3143 = mad(_3136.w, 16777216, mad(_3136.z, 65536, mad(_3136.y, 256, _3136.x)));
        _3172 = saturate(((float)((bool)(((uint)(_3143 & 24) > (uint)23) && ((_3143 & 127) != 24)))) * _3026);  // [sem: expr_sat]
        _3173 = saturate(((float)((bool)(((uint)(_3143 & 6144) > (uint)5888) && ((_3143 & 32512) != 6144)))) * _3027);  // [sem: expr_sat]
        // [sem: expr_sat]
        _3174 = saturate(((float)((bool)(((uint)(_3143 & 1572864) > (uint)1507328) && ((_3143 & 8323072) != 1572864)))) * _3028);
        // [sem: expr_sat]
        _3175 = saturate(((float)((bool)(((uint)(_3143 & 402653184) > (uint)385875968) && ((_3143 & 2130706432) != 402653184)))) * _3029);
        _3207 = max(saturate(min(max(((_1808 / ((_632 * 0.005f) + 1.0f)) + (_2941 * 500.0f)), 0.03125f), 0.5f) + _3106), saturate(1.0f - dot(float4(_3172, _3173, _3174, _3175), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3208 = _3123;
        _3209 = _3124;
        _3210 = _3172;
        _3211 = _3173;
        _3212 = _3174;
        _3213 = _3175;
      } else {
        _3190 = _3119 - _3125;
        _3191 = _3120 - _3126;
        _3192 = 1.0f - _3190;
        _3193 = 1.0f - _3191;
        _3207 = (saturate((sqrt((_2848 * _2848) + (_2847 * _2847)) * 50.0f) + 0.125f) * 0.875f);
        _3208 = _3123;
        _3209 = _3124;
        _3210 = (_3192 * _3191);
        _3211 = (_3191 * _3190);
        _3212 = (_3193 * _3190);
        _3213 = (_3193 * _3192);
      }
    } else {
      _3207 = _3106;
      _3208 = _1921;
      _3209 = _1922;
      _3210 = _3026;
      _3211 = _3027;
      _3212 = _3028;
      _3213 = _3029;
    }
    _3214 = (_2868 > 0.2f);
    _3215 = (uint)((uint)(_3209)) + (uint)(1);
    half4 _3217 = __3__36__0__0__g_specularResultPrev.Load(int3(_3208, _3215, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3230 = ((float)((bool)(!(_3214 ^ ((half)(_3217.w) < 0.0h))))) * _3210;
    _3236 = (uint)((uint)(_3208)) + (uint)(1);
    half4 _3237 = __3__36__0__0__g_specularResultPrev.Load(int3(_3236, _3215, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3250 = ((float)((bool)(!(_3214 ^ ((half)(_3237.w) < 0.0h))))) * _3211;
    half4 _3260 = __3__36__0__0__g_specularResultPrev.Load(int3(_3236, _3209, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3273 = ((float)((bool)(!(_3214 ^ ((half)(_3260.w) < 0.0h))))) * _3212;
    half4 _3283 = __3__36__0__0__g_specularResultPrev.Load(int3(_3208, _3209, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3296 = ((float)((bool)(!(_3214 ^ ((half)(_3283.w) < 0.0h))))) * _3213;
    _3318 = 1.0f / max(((_2937 * 0.000999f) + 1e-06f), dot(float4(_3230, _3250, _3273, _3296), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3320 = -0.0f - (min(0.0f, (-0.0f - ((((_3230 * float(_3217.x)) + (_3250 * float(_3237.x))) + (_3273 * float(_3260.x))) + (_3296 * float(_3283.x))))) * _3318);
    _3322 = -0.0f - (min(0.0f, (-0.0f - ((((_3230 * float(_3217.y)) + (_3250 * float(_3237.y))) + (_3273 * float(_3260.y))) + (_3296 * float(_3283.y))))) * _3318);
    _3324 = -0.0f - (min(0.0f, (-0.0f - ((((_3230 * float(_3217.z)) + (_3250 * float(_3237.z))) + (_3273 * float(_3260.z))) + (_3296 * float(_3283.z))))) * _3318);
    _3325 = _3318 * min(0.0f, (-0.0f - ((((_3230 * abs(float(_3217.w))) + (_3250 * abs(float(_3237.w)))) + (_3273 * abs(float(_3260.w)))) + (_3296 * abs(float(_3283.w))))));
    _3333 = max(_3207, select(_3072, 0.0f, saturate(max(0.0f, saturate(((1.0f - _2651) - _2656) * 2.0f)))));
    if ((_2712 != 53) && ((_2859 != 66) && (_renderParams.y == 0.0f))) {
      _3340 = dot(float3(_3320, _3322, _3324), float3(0.212671f, 0.71516f, 0.072169f));
      _3347 = ((min(_3340, _2478.z) / max(1e-09f, _3340)) * _2483) + saturate(1.0f - _2483);
      // [sem: expr_sat]
      _3368 = saturate(((_2483 * 0.5f) * saturate((((_2742 * 1000.0f) * _2941) * ((float(1.0h / ((half)(8.0h - ((half)(_1807 * 7.0h))))) * _2478.z) - _3340)) / max(1e-06f, _2478.z))) + _3333);
      _3369 = (_3347 * _3320);
      _3370 = (_3347 * _3322);
      _3371 = (_3347 * _3324);
    } else {
      _3368 = _3333;  // [sem: expr_sat]
      _3369 = _3320;
      _3370 = _3322;
      _3371 = _3324;
    }
    _3372 = _3369 * _exposure4.y;
    _3373 = _3370 * _exposure4.y;
    _3374 = _3371 * _exposure4.y;
    _3387 = ((max(0.001f, _2656) + _3325) * _3368) - _3325;
    _3397 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2864 * ((((_969.x * _906) + (_962.x * _905)) + (_979.x * _907)) + (_989.x * _908))) - _3372) * _3368) + _3372))));
    _3398 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2864 * ((((_969.y * _906) + (_962.y * _905)) + (_979.y * _907)) + (_989.y * _908))) - _3373) * _3368) + _3373))));
    _3399 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2864 * ((((_969.z * _906) + (_962.z * _905)) + (_979.z * _907)) + (_989.z * _908))) - _3374) * _3368) + _3374))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_3397)), (half)(half(_3398)), (half)(half(_3399)), (half)(half(select(_3214, (-0.0f - _3387), _3387))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_3068 * 0.984375f) + 0.015625f);
    _3411 = select(_3108, 0.0f, _3387);
    _3416 = float(half(lerp(_3411, 1.0f, _2742)));
    _3417 = (_2859 == 64);
    _3419 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_3417)) & _3419) == 0) {
      _3436 = saturate(exp2((_3416 * _3416) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3436 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1073), 1.0f);  // [sem: expr_sat]
    }
    _3439 = (_cavityParams.x == 0.0f);
    _3440 = select(_3439, 1.0f, _3436);
    _3441 = float(_206);
    _3442 = float(_207);
    _3443 = float(_208);
    if (_3417) {
      _3449 = (_3440 * _2648);
      _3450 = (_3440 * _2649);
      _3451 = (_3440 * _2650);
    } else {
      _3449 = _2648;
      _3450 = _2649;
      _3451 = _2650;
    }
    _3453 = _2622 * 0.875f;
    _3454 = _2623 * 0.875f;
    _3455 = _2624 * 0.875f;
    if (!(_2712 == 37)) {
      _3457 = (_2712 == 55);
      _3458 = select(_3457, _3453, _3449);
      _3459 = select(_3457, _3454, _3450);
      _3460 = select(_3457, _3455, _3451);
      if ((_2712 == 53) || (_2859 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3475 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1699, _1700, _1701), float3(_1052, _1053, _1054)))))), (1.0f - max(0.75f, (_3416 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3481 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3416)), 0.0f);
        _3488 = ((_3481.x - _3475.x) * _1697) + _3475.x;
        _3489 = ((_3481.y - _3475.y) * _1697) + _3475.y;
        _3491 = (_3488 * 0.01f) + _3489;
        _3658 = _3488;
        _3659 = _3489;
        _3660 = _3491;
        _3661 = _3491;
        _3662 = _3491;
      } else {
        if ((uint)((int)((uint)((uint)(_2712)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3442) > 0.99f)) {
            _3499 = -0.0f - _3443;
            _3501 = rsqrt(dot(float3(_3499, 0.0f, _3441), float3(_3499, 0.0f, _3441)));  // [sem: invLength]
            _3505 = (_3501 * _3499);
            _3506 = (_3501 * _3441);
          } else {
            _3505 = 1.0f;
            _3506 = 0.0f;
          }
          _3508 = -0.0f - (_3442 * _3506);
          _3511 = (_3506 * _3441) - (_3505 * _3443);
          _3512 = _3505 * _3442;
          _3514 = rsqrt(dot(float3(_3508, _3511, _3512), float3(_3508, _3511, _3512)));  // [sem: invLength]
          _3522 = _viewPos.x + _1047;
          _3523 = _viewPos.y + _1048;
          _3524 = _viewPos.z + _1049;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3529 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3505, 0.0f, _3506), float3(_3522, _3523, _3524)), dot(float3((_3514 * _3508), (_3511 * _3514), (_3514 * _3512)), float3(_3522, _3523, _3524))), 0.0f);
          _3533 = _3529.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3534 = _3529.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3535 = _3529.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3537 = rsqrt(dot(float3(_3533, _3534, _3535), float3(_3533, _3534, _3535)));  // [sem: invLength]
          _3541 = (_3533 * _3537) + _714;
          _3542 = (_3534 * _3537) + _715;
          _3543 = (_3535 * _3537) + _716;
          _3545 = rsqrt(dot(float3(_3541, _3542, _3543), float3(_3541, _3542, _3543)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3558 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3416)), 0.0f);
          _3565 = _3558.y + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3((_3541 * _3545), (_3542 * _3545), (_3543 * _3545))))) * 32.0f) * 2.5f);
          _3658 = _3558.x;
          _3659 = _3558.y;
          _3660 = (_3565 + (_3558.x * _3458));
          _3661 = (_3565 + (_3558.x * _3459));
          _3662 = (_3565 + (_3558.x * _3460));
        } else {
          _3570 = _3458;
          _3571 = _3459;
          _3572 = _3460;
          if (_3417) {
            if (_2712 == 65) {
              _3641 = _3570;
              _3642 = _3571;
              _3643 = _3572;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3648 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3416)), 0.0f);
              _3658 = _3648.x;
              _3659 = _3648.y;
              _3660 = ((_3648.x * _3641) + _3648.y);
              _3661 = ((_3648.x * _3642) + _3648.y);
              _3662 = ((_3648.x * _3643) + _3648.y);
            } else {
              _3578 = min(0.99f, _1824);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3583 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3578, saturate(1.0f - (_3416 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3588 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3578, saturate(1.0f - (_3416 * 0.47998047f))), 0.0f);
              _3592 = (_3588.x + _3583.x) * 0.5f;
              _3594 = (_3588.y + _3583.y) * 0.5f;
              _3658 = _3592;
              _3659 = _3594;
              _3660 = ((_3592 * _3570) + _3594);
              _3661 = ((_3592 * _3571) + _3594);
              _3662 = ((_3592 * _3572) + _3594);
            }
          } else {
            if ((_2712 == 33) || (_2712 == 54)) {
              _3611 = max(dot(float3(_2622, _2623, _2624), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3615 = sqrt(_2622) - _3611;
              _3616 = sqrt(_2623) - _3611;
              _3617 = sqrt(_2624) - _3611;
              _3624 = saturate(1.0f - (pow(_1824, 4.0f)));  // [sem: expr_sat]
              _3641 = ((((_3615 * _2713) + _3611) + (_3624 * (_3615 * (_2715 - _2713)))) * _2714);
              _3642 = ((((_3616 * _2713) + _3611) + ((_3616 * (_2715 - _2713)) * _3624)) * _2714);
              _3643 = ((((_3617 * _2713) + _3611) + ((_3617 * (_2715 - _2713)) * _3624)) * _2714);
            } else {
              _3641 = _3570;
              _3642 = _3571;
              _3643 = _3572;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3648 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3416)), 0.0f);
            _3658 = _3648.x;
            _3659 = _3648.y;
            _3660 = ((_3648.x * _3641) + _3648.y);
            _3661 = ((_3648.x * _3642) + _3648.y);
            _3662 = ((_3648.x * _3643) + _3648.y);
          }
        }
      }
    } else {
      _3570 = _3453;
      _3571 = _3454;
      _3572 = _3455;
      if (_3417) {
        if (_2712 == 65) {
          _3641 = _3570;
          _3642 = _3571;
          _3643 = _3572;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3648 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3416)), 0.0f);
          _3658 = _3648.x;
          _3659 = _3648.y;
          _3660 = ((_3648.x * _3641) + _3648.y);
          _3661 = ((_3648.x * _3642) + _3648.y);
          _3662 = ((_3648.x * _3643) + _3648.y);
        } else {
          _3578 = min(0.99f, _1824);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3583 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3578, saturate(1.0f - (_3416 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3588 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3578, saturate(1.0f - (_3416 * 0.47998047f))), 0.0f);
          _3592 = (_3588.x + _3583.x) * 0.5f;
          _3594 = (_3588.y + _3583.y) * 0.5f;
          _3658 = _3592;
          _3659 = _3594;
          _3660 = ((_3592 * _3570) + _3594);
          _3661 = ((_3592 * _3571) + _3594);
          _3662 = ((_3592 * _3572) + _3594);
        }
      } else {
        if ((_2712 == 33) || (_2712 == 54)) {
          _3611 = max(dot(float3(_2622, _2623, _2624), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3615 = sqrt(_2622) - _3611;
          _3616 = sqrt(_2623) - _3611;
          _3617 = sqrt(_2624) - _3611;
          _3624 = saturate(1.0f - (pow(_1824, 4.0f)));  // [sem: expr_sat]
          _3641 = ((((_3615 * _2713) + _3611) + (_3624 * (_3615 * (_2715 - _2713)))) * _2714);
          _3642 = ((((_3616 * _2713) + _3611) + ((_3616 * (_2715 - _2713)) * _3624)) * _2714);
          _3643 = ((((_3617 * _2713) + _3611) + ((_3617 * (_2715 - _2713)) * _3624)) * _2714);
        } else {
          _3641 = _3570;
          _3642 = _3571;
          _3643 = _3572;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3648 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3416)), 0.0f);
        _3658 = _3648.x;
        _3659 = _3648.y;
        _3660 = ((_3648.x * _3641) + _3648.y);
        _3661 = ((_3648.x * _3642) + _3648.y);
        _3662 = ((_3648.x * _3643) + _3648.y);
      }
    }
    _3665 = select((_3417 || _3108), 1.0f, _3440) * _2545;
    _3672 = _2613 * _2545;
    _3673 = _2614 * _2545;
    _3674 = _2615 * _2545;
    if (_2044 || _1776) {
      _3933 = _1806;
      _3934 = _1807;
      _3935 = _1809;
      _3936 = _1810;
      _3937 = _1811;
      _3938 = _3411;
      if (_1815) {
        _3944 = _3938;
        _3945 = _3935;
        _3946 = _3936;
        _3947 = _3937;
        _3948 = _3934;
        _3949 = _3933;
        _3950 = 0.0f;
        _3951 = 0.0f;
        _3952 = 0.0f;
        _3953 = (_3672 * _1706);
        _3954 = (_3673 * _1707);
        _3955 = (_3674 * _1708);
      } else {
        _3944 = _3938;
        _3945 = _3935;
        _3946 = _3936;
        _3947 = _3937;
        _3948 = _3934;
        _3949 = _3933;
        _3950 = _3672;
        _3951 = _3673;
        _3952 = _3674;
        _3953 = 0.0f;
        _3954 = 0.0f;
        _3955 = 0.0f;
      }
    } else {
      if (!((_1702 == 6) || ((_1812 == 106) || (((uint)((int)(_1702) + (int)(-27)) < (uint)2) || ((_1702 == 105) || (_1702 == 26)))))) {
        if (!(_1702 == 7)) {
          _3695 = exp2(log2(_3411) * (saturate(_123 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3705 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_3689;
          if ((_1702 == 15) || ((_1812 == 12) || ((_1702 & -4) == 16))) {
            _3724 = false;
            _3725 = true;
            __branch_chain_3689 = true;
          } else {
            if (!((uint)_1702 > (uint)10)) {
              _3724 = true;
              _3725 = false;
              __branch_chain_3689 = true;
            } else {
              if ((uint)_1702 < (uint)20) {
                _3724 = false;
                _3725 = false;
                __branch_chain_3689 = true;
              } else {
                if (!(_1702 == 97)) {
                  _3724 = (_1702 != 107);
                  _3725 = false;
                  __branch_chain_3689 = true;
                } else {
                  _3922 = _2632;
                  _3923 = _2742;
                  _3924 = _2622;
                  _3925 = _2623;
                  _3926 = _2624;
                  __branch_chain_3689 = false;
                }
              }
            }
          }
          if (__branch_chain_3689) {
            if (_3705.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3705.y < 1.0f) {
                  _3735 = (_1702 == 36);
                  if (!_3735) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3757 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1047) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1049) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3763 = _3757.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3764 = _3757.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3765 = _3757.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3766 = _3757.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3763 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3764 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3765 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3766 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3773 = 1.0f - saturate(((_viewPos.y + _1048) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3773 <= 0.0f)) {
                    _3776 = saturate(_3695);  // [sem: _3695_sat]
                    _3789 = ((_3764 * 0.33951f) + (_3763 * 0.61312f)) + (_3765 * 0.04737f);
                    _3790 = ((_3764 * 0.91636f) + (_3763 * 0.0702f)) + (_3765 * 0.01345f);
                    _3791 = ((_3764 * 0.10958f) + (_3763 * 0.02062f)) + (_3765 * 0.8698f);
                    _3796 = select(_3725, 1.0f, ((float)((bool)(saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3801 = 1.0f - _3705.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3735) {
                        _3832 = ((((_3801 * 10.0f) * _3766) * _3773) * _3776);
                        _3835 = _3789;
                        _3836 = _3790;
                        _3837 = _3791;
                        _3838 = saturate(_3832);  // [sem: _3832_sat]
                      } else {
                        _3812 = saturate(_3766 + -0.5f);  // [sem: expr_sat]
                        _3835 = _3789;
                        _3836 = _3790;
                        _3837 = _3791;
                        // [sem: _3832_sat]
                        _3838 = ((((_3812 * 2.0f) * max((_3796 * _3705.x), min((_3776 * ((_3705.x * 7.0f) + 3.0f)), (_3812 * 40.0f)))) + (((_3801 * 10.0f) * _3776) * saturate((0.5f - _3766) * 2.0f))) * _3773);
                      }
                    } else {
                      _3830 = ((_3773 * _3766) * _3705.x) * _3796;
                      if (_3735) {
                        _3832 = _3830;
                        _3835 = _3789;
                        _3836 = _3790;
                        _3837 = _3791;
                        _3838 = saturate(_3832);  // [sem: _3832_sat]
                      } else {
                        _3835 = _3789;
                        _3836 = _3790;
                        _3837 = _3791;
                        _3838 = _3830;  // [sem: _3832_sat]
                      }
                    }
                  } else {
                    _3835 = 0.0f;
                    _3836 = 0.0f;
                    _3837 = 0.0f;
                    _3838 = 0.0f;  // [sem: _3832_sat]
                  }
                  _3842 = ((1.0f - _3705.w) * (1.0f - _3705.y)) * _3838;
                  _3843 = (_3842 > 0.0001f);
                  if (_3843) {
                    if (_3725) {
                      _3846 = saturate(_3842);  // [sem: _3842_sat]
                      _3873 = (((sqrt(_3835 * _2622) - _2622) * _3846) + _2622);
                      _3874 = (((sqrt(_3836 * _2623) - _2623) * _3846) + _2623);
                      _3875 = (((sqrt(_3837 * _2624) - _2624) * _3846) + _2624);
                    } else {
                      _3873 = ((_3842 * (_3835 - _2622)) + _2622);
                      _3874 = ((_3842 * (_3836 - _2623)) + _2623);
                      _3875 = ((_3842 * (_3837 - _2624)) + _2624);
                    }
                  } else {
                    _3873 = _2622;
                    _3874 = _2623;
                    _3875 = _2624;
                  }
                  if (_3735 && _3843) {
                    if (_3725) {
                      _3890 = (((sqrt(_2742 * 0.25f) - _2742) * saturate(_3842)) + _2742);
                      _3891 = _3873;
                      _3892 = _3874;
                      _3893 = _3875;
                    } else {
                      _3890 = ((_3842 * (0.25f - _2742)) + _2742);
                      _3891 = _3873;
                      _3892 = _3874;
                      _3893 = _3875;
                    }
                  } else {
                    _3890 = _2742;
                    _3891 = _3873;
                    _3892 = _3874;
                    _3893 = _3875;
                  }
                } else {
                  _3890 = _2742;
                  _3891 = _2622;
                  _3892 = _2623;
                  _3893 = _2624;
                }
                _3894 = saturate(_3891);  // [sem: _3891_sat]
                _3895 = saturate(_3892);  // [sem: _3892_sat]
                _3896 = saturate(_3893);  // [sem: _3893_sat]
                _3901 = (_3890 * (1.0f - _3695)) + _3695;
                _3904 = ((_3890 - _3901) * _3705.y) + _3901;
                _3911 = (((_3695 * _3695) * _3705.z) * ((float)((bool)(_3724)))) * saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f)));
                _3912 = _3911 * -0.5f;
                _3922 = (_2632 - (_3695 * _2632));
                _3923 = (_3904 - (_3911 * _3904));
                _3924 = ((_3912 * _3894) + _3894);
                _3925 = ((_3912 * _3895) + _3895);
                _3926 = ((_3912 * _3896) + _3896);
              } else {
                _3922 = _2632;
                _3923 = _2742;
                _3924 = _2622;
                _3925 = _2623;
                _3926 = _2624;
              }
            } else {
              _3922 = _2632;
              _3923 = _2742;
              _3924 = _2622;
              _3925 = _2623;
              _3926 = _2624;
            }
          }
          _3933 = (half)(half(_3922));
          _3934 = (half)(half(_3923));
          _3935 = (half)(half(_3924));
          _3936 = (half)(half(_3925));
          _3937 = (half)(half(_3926));
          _3938 = _3695;
        } else {
          _3933 = _1806;
          _3934 = _1807;
          _3935 = _1809;
          _3936 = _1810;
          _3937 = _1811;
          _3938 = _3411;
        }
        if (_1815) {
          _3944 = _3938;
          _3945 = _3935;
          _3946 = _3936;
          _3947 = _3937;
          _3948 = _3934;
          _3949 = _3933;
          _3950 = 0.0f;
          _3951 = 0.0f;
          _3952 = 0.0f;
          _3953 = (_3672 * _1706);
          _3954 = (_3673 * _1707);
          _3955 = (_3674 * _1708);
        } else {
          _3944 = _3938;
          _3945 = _3935;
          _3946 = _3936;
          _3947 = _3937;
          _3948 = _3934;
          _3949 = _3933;
          _3950 = _3672;
          _3951 = _3673;
          _3952 = _3674;
          _3953 = 0.0f;
          _3954 = 0.0f;
          _3955 = 0.0f;
        }
      } else {
        _3944 = _3411;
        _3945 = _1809;
        _3946 = _1810;
        _3947 = _1811;
        _3948 = _1807;
        _3949 = _1806;
        _3950 = _3672;
        _3951 = _3673;
        _3952 = _3674;
        _3953 = 0.0f;
        _3954 = 0.0f;
        _3955 = 0.0f;
      }
    }
    half4 _3957 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3962 = float(_3957.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3963 = float(_3957.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3964 = float(_3957.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1776) {
      _3968 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3984 = min(1.0f, ((((float)((uint)((uint)(_3968.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3985 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3968.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3986 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3968.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3988 = rsqrt(dot(float3(_3984, _3985, _3986), float3(_3984, _3985, _3986)));  // [sem: invLength]
      _3996 = (half)(half(_3988 * _3984));
      _3997 = (half)(half(_3988 * _3985));
      _3998 = (half)(half(_3988 * _3986));
    } else {
      _3996 = _523;
      _3997 = _524;
      _3998 = _525;
    }
    _4001 = (_sunDirection.y > 0.0f);
    if ((_4001) || ((!(_4001)) && (_sunDirection.y > _moonDirection.y))) {
      _4013 = _sunDirection.x;
      _4014 = _sunDirection.y;
      _4015 = _sunDirection.z;
    } else {
      _4013 = _moonDirection.x;
      _4014 = _moonDirection.y;
      _4015 = _moonDirection.z;
    }
    if ((_4001) || ((!(_4001)) && (_sunDirection.y > _moonDirection.y))) {
      _4035 = _precomputedAmbient7.y;
    } else {
      _4035 = ((0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)) * _precomputedAmbient7.w);
    }
    _4042 = _viewPos.x + _1047;
    _4043 = _viewPos.y + _1048;
    _4044 = _4043 + _earthRadius;
    _4045 = _viewPos.z + _1049;
    _4051 = sqrt(((_4042 * _4042) + (_4044 * _4044)) + (_4045 * _4045));
    _4056 = dot(float3((_4042 / _4051), (_4044 / _4051), (_4045 / _4051)), float3(_4013, _4014, _4015));
    _4062 = min(max(((_4051 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _4070 = max(_4062, 0.0f);
    _4077 = (-0.0f - sqrt((_4070 + (_earthRadius * 2.0f)) * _4070)) / (_4070 + _earthRadius);
    if (_4056 > _4077) {
      _4100 = ((exp2(log2(saturate((_4056 - _4077) / (1.0f - _4077))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4100 = ((exp2(log2(saturate((_4077 - _4056) / (_4077 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4105 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4062 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4100), 0.0f);
    _4127 = ((_4105.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4145 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4105.x) + _4127) * -1.442695f);
    _4146 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4105.x) + _4127) * -1.442695f);
    _4147 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4105.x) + _4127) * -1.442695f);
    _4163 = sqrt(_2729);
    _4171 = (_cloudAltitude - (max(((_4163 * _4163) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4183 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_4014 > 0.0f))) - (int)((int)(uint)((int)(_4014 < 0.0f)))))) * 0.5f))) + _4171;
    if (_1048 < _4171) {
      _4186 = dot(float3(0.0f, 1.0f, 0.0f), float3(_4013, _4014, _4015));
      _4192 = select((abs(_4186) < 1e-08f), 1e+08f, ((_4183 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1047, _1048, _1049))) / _4186));
      _4198 = ((_4192 * _4013) + _1047);
      _4199 = _4183;
      _4200 = ((_4192 * _4015) + _1049);
    } else {
      _4198 = _1047;
      _4199 = _1048;
      _4200 = _1049;
    }
    _4220 = saturate(abs(_4014) * 4.0f);  // [sem: expr_sat]
    _4222 = (_4220 * _4220) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4198 * 5e-05f) + 0.5f), ((_4199 - _4171) / _cloudThickness), ((_4200 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4229 = ((1.0f - _4222) * saturate(((_1048 - _cloudThickness) - _4171) * 0.1f)) + _4222;
    _4230 = _4229 * (((_4146 * 0.33951f) + (_4145 * 0.61312f)) + (_4147 * 0.04737f));
    _4231 = _4229 * (((_4146 * 0.91636f) + (_4145 * 0.0702f)) + (_4147 * 0.01345f));
    _4232 = _4229 * (((_4146 * 0.10958f) + (_4145 * 0.02062f)) + (_4147 * 0.8698f));
    _4252 = float(_3945);
    _4253 = float(_3946);
    _4254 = float(_3947);
    if (!_2660) {
      _4260 = (_187 && ((uint)((int)(_1702) + (int)(-105)) < (uint)2));
    } else {
      _4260 = true;
    }
    _4262 = float(max(0.010002136h, _3948));
    _4263 = float(_3949);
    _4266 = (_1702 == 107);
    _4269 = _1770 || (((uint)((int)(_1702) + (int)(-11)) < (uint)9) || (_4266 || _4260));
    if ((_1812 == 26) || ((_1702 == 105) || (_1702 == 28))) {
      _4280 = true;
      _4282 = _4280;
      _4283 = _4266;
    } else {
      _4277 = (_1702 == 106);
      if (!(_1702 == 19)) {
        _4280 = _4277;
        _4282 = _4280;
        _4283 = _4266;
      } else {
        _4282 = _4277;
        _4283 = true;
      }
    }
    _4284 = float(_3996);
    _4285 = float(_3997);
    _4286 = float(_3998);
    _4288 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1702 == 97) {
      _4300 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4288.x)) >> 2)))) * 0.015873017f);
      _4301 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4288.x) & 2)))) >> 1) + (int)(97));
      _4302 = 0.0f;
      _4303 = 0.0f;
      _4304 = 0.0f;
      _4305 = 0.0f;
    } else {
      _4300 = select(_4269, _4263, 0.0f);
      _4301 = _1702;
      _4302 = _1120;
      _4303 = _1121;
      _4304 = _1122;
      _4305 = _1123;
    }
    _4310 = float(saturate(_207));
    _4311 = _4310 * _4310;
    _4312 = _4311 * _4311;
    _4313 = _4312 * _4312;
    _4324 = ((_4313 * _4313) * select((_2467 || (_4282 || _4283)), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _106), (_bufferSizeAndInvSize.w * _107)), 0.0f))).y);
    _4329 = _4284 - (_4324 * _4284);
    _4330 = (_4324 * (1.0f - _4285)) + _4285;
    _4331 = _4286 - (_4324 * _4286);
    _4333 = rsqrt(dot(float3(_4329, _4330, _4331), float3(_4329, _4330, _4331)));  // [sem: invLength]
    _4334 = _4329 * _4333;
    _4335 = _4330 * _4333;
    _4336 = _4331 * _4333;
    _4339 = (_4301 == 37) || (_4301 == 55);
    _4341 = select((_4269 || _4339), 0.0f, _4263);
    _4342 = (_4301 == 52);
    if (_4342) {
      _4349 = saturate(((_4253 + _4252) + _4254) * 1.2f);  // [sem: expr_sat]
    } else {
      _4349 = 1.0f;  // [sem: expr_sat]
    }
    _4355 = (0.7f / min(max(max(max(_4252, _4253), _4254), 0.01f), 0.7f)) * _4349;
    _4365 = (((_4355 * _4252) + -0.04f) * _4341) + 0.04f;
    _4366 = (((_4355 * _4253) + -0.04f) * _4341) + 0.04f;
    _4367 = (((_4355 * _4254) + -0.04f) * _4341) + 0.04f;
    _4368 = float(_3948);
    _4369 = _4301 & -2;
    _4370 = (_4369 == 64);
    _4373 = ((((int)(uint)(_4370)) & _3419) == 0);
    if (_4373) {
      _4386 = saturate(exp2((_4368 * _4368) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4386 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1073), 1.0f);  // [sem: expr_sat]
    }
    _4387 = select(_3439, 1.0f, _4386);
    if (_4370) {
      _4393 = (_4387 * _4365);
      _4394 = (_4387 * _4366);
      _4395 = (_4387 * _4367);
    } else {
      _4393 = _4365;
      _4394 = _4366;
      _4395 = _4367;
    }
    _4396 = _4262 * _4262;
    _4397 = _4396 * _4396;
    _4399 = ((uint)((int)(_4301) + (int)(-97)) < (uint)2);
    _4401 = select(_4399, 0.5f, (_4262 * 0.60009766f));
    _4402 = _4401 * _4401;
    _4403 = _4402 * _4402;
    if (!((_4301 == 98) || (_4369 == 96))) {
      if ((uint)((int)(_4301) + (int)(-105)) < (uint)2) {
        _4419 = _187;
        _4422 = _4419;
        _4423 = (_4301 == 7);
      } else {
        if ((uint)_4301 > (uint)11) {
          if (!(((uint)_4301 < (uint)21) || (_4301 == 107))) {
            _4419 = false;
            _4422 = _4419;
            _4423 = (_4301 == 7);
          } else {
            _4422 = false;
            _4423 = true;
          }
        } else {
          if (!(_4301 == 6)) {
            _4419 = false;
            _4422 = _4419;
            _4423 = (_4301 == 7);
          } else {
            _4422 = false;
            _4423 = true;
          }
        }
      }
    } else {
      _4419 = true;
      _4422 = _4419;
      _4423 = (_4301 == 7);
    }
    _4428 = exp2(log2(float(_3957.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_4001) || ((!(_4001)) && (_sunDirection.y > _moonDirection.y))) {
      _4440 = _sunDirection.x;
      _4441 = _sunDirection.y;
      _4442 = _sunDirection.z;
    } else {
      _4440 = _moonDirection.x;
      _4441 = _moonDirection.y;
      _4442 = _moonDirection.z;
    }
    _4443 = _lightingParams.x * _4035;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4230/_4231/_4232 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4444 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4230 * _4443) : ((((_4230 * 0.61312f) + (_4231 * 0.33951f)) + (_4232 * 0.04737f)) * _4443);
    _4445 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4231 * _4443) : ((((_4230 * 0.0702f) + (_4231 * 0.91636f)) + (_4232 * 0.01345f)) * _4443);
    _4446 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4232 * _4443) : ((((_4230 * 0.02062f) + (_4231 * 0.10958f)) + (_4232 * 0.8698f)) * _4443);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4447 = _4440 - _1052;
    _4448 = _4441 - _1053;
    _4449 = _4442 - _1054;
    _4451 = rsqrt(dot(float3(_4447, _4448, _4449), float3(_4447, _4448, _4449)));  // [sem: invLength]
    _4452 = _4451 * _4447;
    _4453 = _4451 * _4448;
    _4454 = _4451 * _4449;
    _4455 = dot(float3(_4284, _4285, _4286), float3(_4440, _4441, _4442));
    _4456 = dot(float3(_4334, _4335, _4336), float3(_4440, _4441, _4442));
    _4458 = saturate(dot(float3(_4284, _4285, _4286), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
    _4460 = saturate(dot(float3(_4334, _4335, _4336), float3(_4452, _4453, _4454)));  // [sem: expr_sat]
    _4461 = dot(float3(_1816, _1817, _1818), float3(_4452, _4453, _4454));
    _4463 = saturate(dot(float3(_4440, _4441, _4442), float3(_4452, _4453, _4454)));  // [sem: expr_sat]
    _4464 = (_4369 == 66);
    _4465 = (_4301 == 53);
    _4466 = _4465 || _4464;
    if (_4466) {
      if (_4465) {
        _4483 = (((asfloat(_globalLightParams.z) * _4262) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
      } else {
        _4483 = _bevelParams.y;
      }
      _4497 = _2732 + 1.0f;
      _4501 = (_1697 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4506 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1047, _1048, _1049), float3(((_1701 * _3442) - (_1700 * _3443)), ((_1699 * _3443) - (_1701 * _3441)), ((_1700 * _3441) - (_1699 * _3442)))) * 2.0f) / _4497) * _4501), (((dot(float3(_1047, _1048, _1049), float3(_1699, _1700, _1701)) * 0.5f) / _4497) * _4501)), 0.0f);
      _4510 = _1697 * 0.5f;
      _4511 = _4506.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4512 = _4506.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4513 = _4506.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4524 = dot(float3(_1699, _1700, _1701), float3(_4440, _4441, _4442));
      _4525 = dot(float3(_1699, _1700, _1701), float3(_1816, _1817, _1818));
      _4531 = cos(abs(asin(_4525) - asin(_4524)) * 0.5f);
      _4535 = _4440 - (_4524 * _1699);
      _4536 = _4441 - (_4524 * _1700);
      _4537 = _4442 - (_4524 * _1701);
      _4541 = _1816 - (_4525 * _1699);
      _4542 = _1817 - (_4525 * _1700);
      _4543 = _1818 - (_4525 * _1701);
      // [sem: invLength]
      _4550 = rsqrt((dot(float3(_4541, _4542, _4543), float3(_4541, _4542, _4543)) * dot(float3(_4535, _4536, _4537), float3(_4535, _4536, _4537))) + 0.0001f) * dot(float3(_4535, _4536, _4537), float3(_4541, _4542, _4543));
      _4554 = sqrt(saturate((_4550 * 0.5f) + 0.5f));
      _4561 = min(max(max(0.05f, _4262), 0.09803922f), 1.0f);
      _4562 = _4561 * _4561;
      _4563 = _4562 * 0.5f;
      _4564 = _4562 * 2.0f;
      _4565 = _4525 + _4524;
      _4566 = _4565 + (_4483 * 2.0f);
      _4568 = (_4554 * 1.4142135f) * _4562;
      _4582 = 1.0f - sqrt(saturate((dot(float3(_1816, _1817, _1818), float3(_4440, _4441, _4442)) * 0.5f) + 0.5f));
      _4583 = _4582 * _4582;
      _4590 = _4565 - _4483;
      _4599 = 1.0f / ((1.19f / _4531) + (_4531 * 0.36f));
      _4604 = ((_4599 * (0.6f - (_4550 * 0.8f))) + 1.0f) * _4554;
      _4610 = 1.0f - (sqrt(saturate(1.0f - (_4604 * _4604))) * _4531);
      _4611 = _4610 * _4610;
      _4615 = 0.9534794f - ((_4611 * _4611) * (_4610 * 0.9534794f));
      _4616 = _4599 * _4604;
      _4621 = (sqrt(1.0f - (_4616 * _4616)) * 0.5f) / _4531;
      _4622 = log2(_4252);
      _4623 = log2(_4253);
      _4624 = log2(_4254);
      _4636 = ((_4615 * _4615) * (exp2((((_4590 * _4590) * -0.5f) / (_4563 * _4563)) * 1.442695f) / (_4562 * 1.2533141f))) * exp2(-5.741926f - (_4550 * 5.265837f));
      _4640 = _4565 - (_4483 * 4.0f);
      _4650 = 1.0f - (_4531 * 0.5f);
      _4651 = _4650 * _4650;
      _4655 = (_4651 * _4651) * (0.9534794f - (_4531 * 0.4767397f));
      _4657 = 0.9534794f - _4655;
      _4658 = 0.8f / _4531;
      _4671 = (((_4657 * _4657) * (_4655 + 0.046520565f)) * (exp2((((_4640 * _4640) * -0.5f) / (_4564 * _4564)) * 1.442695f) / (_4562 * 5.0132565f))) * exp2((_4550 * 24.525816f) + -24.208424f);
      _4678 = saturate(_4456);  // [sem: _4456_sat]
      _4679 = (((_4554 * 0.25f) * (exp2((((_4566 * _4566) * -0.5f) / (_4568 * _4568)) * 1.442695f) / (_4568 * 2.5066283f))) * (((_4583 * _4583) * (_4582 * 0.9534794f)) + 0.046520565f)) * _4678;
      _4689 = -0.0f - _4678;
      _4700 = saturate((_4456 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4705 = max(0.001f, dot(float3(_4252, _4253, _4254), float3(0.3f, 0.59f, 0.11f)));
      _4724 = ((((1.0f - abs(_4456)) - _4700) * 0.33f) + _4700) * 0.07957747f;
      _4726 = (exp2(log2(_4252 / _4705) * (1.0f - _3962)) * _4724) * sqrt(_4252);
      _4728 = (exp2(log2(_4253 / _4705) * (1.0f - _3963)) * _4724) * sqrt(_4253);
      _4730 = (exp2(log2(_4254 / _4705) * (1.0f - _3964)) * _4724) * sqrt(_4254);
      _4737 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4671 * exp2(_4658 * _4622)) + (_4636 * exp2(_4622 * _4621))) * _4689)))));
      _4738 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4671 * exp2(_4658 * _4623)) + (_4636 * exp2(_4623 * _4621))) * _4689)))));
      _4739 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4671 * exp2(_4658 * _4624)) + (_4636 * exp2(_4624 * _4621))) * _4689)))));
      _4746 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4511, 1.0f, _4510)) * _4679))) * _3962));
      _4747 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4512, 1.0f, _4510)) * _4679))) * _3963));
      _4748 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4513, 1.0f, _4510)) * _4679))) * _3964));
      if (!_4464) {
        _4750 = _4737;
        _4751 = _4738;
        _4752 = _4739;
        _4753 = _4746;
        _4754 = _4747;
        _4755 = _4748;
        _4756 = _4726;
        _4757 = _4728;
        _4758 = _4730;
        if (!_4465) {
          _4760 = (_4301 == 33);
          _4761 = (_4301 == 54);
          _4762 = _4760 || _4761;
          if (_4762) {
            _4777 = (saturate(_4455) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4305) + 1.0f);
            _4783 = max(dot(float3(_4252, _4253, _4254), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4784 = sqrt(_4252);
            _4785 = sqrt(_4253);
            _4786 = sqrt(_4254);
            _4787 = _4784 - _4783;
            _4788 = _4785 - _4783;
            _4789 = _4786 - _4783;
            _4796 = saturate(1.0f - (pow(_4458, 4.0f)));  // [sem: expr_sat]
            _4809 = (((_4788 * _4302) + _4783) + ((_4788 * (_4305 - _4302)) * _4796)) * _4303;
            _4812 = saturate(1.0f - saturate(_4461));  // [sem: expr_sat]
            _4813 = _4812 * _4812;
            _4815 = (_4813 * _4813) * _4812;
            _4818 = _4815 * saturate(_4809 * 50.0f);
            _4819 = 1.0f - _4815;
            _4820 = _4819 * _4303;
            _4824 = (_4820 * (((_4787 * _4302) + _4783) + (_4796 * (_4787 * (_4305 - _4302))))) + _4818;
            _4825 = (_4819 * _4809) + _4818;
            _4826 = (_4820 * (((_4789 * _4302) + _4783) + ((_4789 * (_4305 - _4302)) * _4796))) + _4818;
            _4827 = min(_4460, 0.9999f);
            _4828 = _4827 * _4827;
            _4829 = 1.0f - _4828;
            _4841 = (((exp2(((-0.0f - _4828) / (_4829 * _4397)) * 1.442695f) * 4.0f) / (_4829 * _4829)) + 1.0f) / ((_4397 * 12.566371f) + 3.1415927f);
            _4845 = ((_4458 + _4456) - (_4458 * _4456)) * 4.0f;
            _4849 = (_4824 * _4841) / _4845;
            _4850 = (_4825 * _4841) / _4845;
            _4851 = (_4826 * _4841) / _4845;
            _4852 = 1.0f - _4396;
            _4864 = (((_4460 * _4397) - _4460) * _4460) + 1.0f;
            _4868 = (_4397 / ((_4864 * _4864) * 3.1415927f)) * (0.5f / ((((_4458 * _4852) + _4396) * _4455) + (_4458 * ((_4455 * _4852) + _4396))));
            _4884 = saturate(_4456);  // [sem: _4456_sat]
            _4889 = (_4304 * 1.5f) + 2.5f;
            _4890 = _4889 * _4889;
            _4900 = (max(0.0f, (0.3f - _4455)) * 0.25f) * ((exp2(_4890 * -0.48089835f) * 3.0f) + exp2(_4890 * -1.442695f));
            _4925 = (((1.0f - _4305) * 0.4774648f) * saturate(_4304)) * saturate((pow(_4460, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4455))) * 3.0f));
            _4930 = (_4925 * _4784);
            _4931 = (_4925 * _4785);
            _4932 = (_4925 * _4786);
            _4933 = ((((max((_4868 * _4824), 0.0f) - _4849) * _4302) + _4849) * _4884);
            _4934 = ((((max((_4868 * _4825), 0.0f) - _4850) * _4302) + _4850) * _4884);
            _4935 = ((((max((_4868 * _4826), 0.0f) - _4851) * _4302) + _4851) * _4884);
            _4936 = (((_4784 * _3962) * _4900) + _4777);
            _4937 = (((_4785 * _3963) * _4900) + _4777);
            _4938 = (((_4786 * _3964) * _4900) + _4777);
            if (!_4760) {
              if (_4761) {
                _5104 = _4753;
                _5105 = _4754;
                _5106 = _4755;
                _5107 = _4756;
                _5108 = _4757;
                _5109 = _4758;
                if (_4339) {
                  _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                  _5116 = _1816 - (_5112 * _4334);
                  _5117 = _1817 - (_5112 * _4335);
                  _5118 = _1818 - (_5112 * _4336);
                  _5119 = _4440 - _5116;
                  _5120 = _4441 - _5117;
                  _5121 = _4442 - _5118;
                  _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                  _5124 = _5119 * _5123;
                  _5125 = _5120 * _5123;
                  _5126 = _5121 * _5123;
                  _5127 = -0.0f - _5116;
                  _5128 = -0.0f - _5117;
                  _5129 = -0.0f - _5118;
                  _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                  _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                  _5135 = saturate(_4456);  // [sem: _4456_sat]
                  _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                  _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = _5109;
                  _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                  _5179 = _5133;
                  _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                  _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                  _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                } else {
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = _5109;
                  _5178 = _4461;
                  _5179 = _4460;
                  _5180 = _5104;
                  _5181 = _5105;
                  _5182 = _5106;
                }
              } else {
                _4941 = saturate(_4455);  // [sem: _4455_sat]
                _4942 = 1.0f - _4397;
                _4943 = 1.0f - _4463;
                _4944 = _4943 * _4943;
                _4947 = ((_4944 * _4944) * _4943) + _4463;
                _4948 = 1.0f - _4941;
                _4949 = _4948 * _4948;
                _4954 = 1.0f - _4458;
                _4955 = _4954 * _4954;
                _4982 = (_4941 * 0.31830987f) * ((((_4463 * ((((_4942 * 34.5f) + -59.0f) * _4942) + 24.5f)) * exp2(-0.0f - (max(((_4942 * 73.2f) + -21.2f), 8.9f) * sqrt(_4460)))) + _4947) + ((((1.0f - ((_4949 * _4949) * (_4948 * 0.75f))) * (1.0f - ((_4955 * _4955) * (_4954 * 0.75f)))) - _4947) * saturate((_4942 * 2.2f) + -0.5f)));
                _4985 = saturate(1.0f - saturate(_4461));  // [sem: expr_sat]
                _4986 = _4985 * _4985;
                _4988 = (_4986 * _4986) * _4985;
                _4991 = _4988 * saturate(_4394 * 50.0f);
                _4992 = 1.0f - _4988;
                _4996 = (_4992 * _4393) + _4991;
                _4997 = (_4992 * _4394) + _4991;
                _4998 = (_4992 * _4395) + _4991;
                if (!(_4301 == 29)) {
                  _5000 = saturate(_4456);  // [sem: _4456_sat]
                  _5001 = 1.0f - _4396;
                  _5013 = (((_4460 * _4397) - _4460) * _4460) + 1.0f;
                  _5017 = (_4397 / ((_5013 * _5013) * 3.1415927f)) * (0.5f / ((((_4458 * _5001) + _4396) * _4456) + (_4458 * ((_4456 * _5001) + _4396))));
                  _5028 = (max((_5017 * _4996), 0.0f) * _5000);
                  _5029 = (max((_5017 * _4997), 0.0f) * _5000);
                  _5030 = (max((_5017 * _4998), 0.0f) * _5000);
                } else {
                  _5028 = 0.0f;
                  _5029 = 0.0f;
                  _5030 = 0.0f;
                }
                if (_4370) {
                  if (_4301 == 65) {
                    _5074 = _5028;
                    _5075 = _5029;
                    _5076 = _5030;
                    _5081 = max(1e-06f, _exposure2.x);
                    _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                    _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                    _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                    _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                    _5178 = _4461;
                    _5179 = _4460;
                    _5180 = _5074;
                    _5181 = _5075;
                    _5182 = _5076;
                  } else {
                    _5038 = 1.0f - _4402;
                    _5050 = (((_4460 * _4403) - _4460) * _4460) + 1.0f;
                    _5054 = (_4403 / ((_5050 * _5050) * 3.1415927f)) * (0.5f / ((((_4458 * _5038) + _4402) * _4456) + (_4458 * ((_4456 * _5038) + _4402))));
                    _5061 = saturate(_4456) * 0.39990234f;
                    _5069 = ((max((_5054 * _4996), 0.0f) * _5061) + (_5028 * 0.60009766f));
                    _5070 = ((max((_5054 * _4997), 0.0f) * _5061) + (_5029 * 0.60009766f));
                    _5071 = ((max((_5054 * _4998), 0.0f) * _5061) + (_5030 * 0.60009766f));
                    if (_4301 == 65) {
                      _5074 = _5069;
                      _5075 = _5070;
                      _5076 = _5071;
                      _5081 = max(1e-06f, _exposure2.x);
                      _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                      _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                      _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                      _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                      _5178 = _4461;
                      _5179 = _4460;
                      _5180 = _5074;
                      _5181 = _5075;
                      _5182 = _5076;
                    } else {
                      _5104 = _5069;
                      _5105 = _5070;
                      _5106 = _5071;
                      _5107 = _4982;
                      _5108 = _4982;
                      _5109 = _4982;
                      if (_4339) {
                        _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                        _5116 = _1816 - (_5112 * _4334);
                        _5117 = _1817 - (_5112 * _4335);
                        _5118 = _1818 - (_5112 * _4336);
                        _5119 = _4440 - _5116;
                        _5120 = _4441 - _5117;
                        _5121 = _4442 - _5118;
                        _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                        _5124 = _5119 * _5123;
                        _5125 = _5120 * _5123;
                        _5126 = _5121 * _5123;
                        _5127 = -0.0f - _5116;
                        _5128 = -0.0f - _5117;
                        _5129 = -0.0f - _5118;
                        _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                        _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                        _5135 = saturate(_4456);  // [sem: _4456_sat]
                        _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                        _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _5109;
                        _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                        _5179 = _5133;
                        _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                        _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                        _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                      } else {
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _5109;
                        _5178 = _4461;
                        _5179 = _4460;
                        _5180 = _5104;
                        _5181 = _5105;
                        _5182 = _5106;
                      }
                    }
                  }
                } else {
                  _5069 = _5028;
                  _5070 = _5029;
                  _5071 = _5030;
                  if (_4301 == 65) {
                    _5074 = _5069;
                    _5075 = _5070;
                    _5076 = _5071;
                    _5081 = max(1e-06f, _exposure2.x);
                    _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                    _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                    _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                    _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                    _5178 = _4461;
                    _5179 = _4460;
                    _5180 = _5074;
                    _5181 = _5075;
                    _5182 = _5076;
                  } else {
                    _5104 = _5069;
                    _5105 = _5070;
                    _5106 = _5071;
                    _5107 = _4982;
                    _5108 = _4982;
                    _5109 = _4982;
                    if (_4339) {
                      _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                      _5116 = _1816 - (_5112 * _4334);
                      _5117 = _1817 - (_5112 * _4335);
                      _5118 = _1818 - (_5112 * _4336);
                      _5119 = _4440 - _5116;
                      _5120 = _4441 - _5117;
                      _5121 = _4442 - _5118;
                      _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                      _5124 = _5119 * _5123;
                      _5125 = _5120 * _5123;
                      _5126 = _5121 * _5123;
                      _5127 = -0.0f - _5116;
                      _5128 = -0.0f - _5117;
                      _5129 = -0.0f - _5118;
                      _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                      _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                      _5135 = saturate(_4456);  // [sem: _4456_sat]
                      _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                      _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _5109;
                      _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                      _5179 = _5133;
                      _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                      _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                      _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                    } else {
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _5109;
                      _5178 = _4461;
                      _5179 = _4460;
                      _5180 = _5104;
                      _5181 = _5105;
                      _5182 = _5106;
                    }
                  }
                }
              }
            } else {
              _5175 = _4756;
              _5176 = _4757;
              _5177 = _4758;
              _5178 = _4461;
              _5179 = _4460;
              _5180 = _4753;
              _5181 = _4754;
              _5182 = _4755;
            }
            _5204 = select(_4762, _4933, _5180) * _3962;
            _5205 = select(_4762, _4934, _5181) * _3963;
            _5206 = select(_4762, _4935, _5182) * _3964;
            _5214 = _5178;
            _5215 = _5179;
            _5216 = select(_4762, 0.0f, _4750);
            _5217 = select(_4762, 0.0f, _4751);
            _5218 = select(_4762, 0.0f, _4752);
            _5219 = select(_4762, (_5204 + _4930), _5204);
            _5220 = select(_4762, (_5205 + _4931), _5205);
            _5221 = select(_4762, (_5206 + _4932), _5206);
            _5222 = (select(_4762, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
            _5223 = (select(_4762, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
            _5224 = (select(_4762, _4938, (-0.0f - min(-0.0f, (-0.0f - _5177)))) * _3964);
          } else {
            if ((_4455 > 0.0f) || (_4456 > 0.0f)) {
              _4930 = 0.0f;
              _4931 = 0.0f;
              _4932 = 0.0f;
              _4933 = 0.0f;
              _4934 = 0.0f;
              _4935 = 0.0f;
              _4936 = 0.0f;
              _4937 = 0.0f;
              _4938 = 0.0f;
              if (!_4760) {
                if (_4761) {
                  _5104 = _4753;
                  _5105 = _4754;
                  _5106 = _4755;
                  _5107 = _4756;
                  _5108 = _4757;
                  _5109 = _4758;
                  if (_4339) {
                    _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                    _5116 = _1816 - (_5112 * _4334);
                    _5117 = _1817 - (_5112 * _4335);
                    _5118 = _1818 - (_5112 * _4336);
                    _5119 = _4440 - _5116;
                    _5120 = _4441 - _5117;
                    _5121 = _4442 - _5118;
                    _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                    _5124 = _5119 * _5123;
                    _5125 = _5120 * _5123;
                    _5126 = _5121 * _5123;
                    _5127 = -0.0f - _5116;
                    _5128 = -0.0f - _5117;
                    _5129 = -0.0f - _5118;
                    _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                    _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                    _5135 = saturate(_4456);  // [sem: _4456_sat]
                    _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                    _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = _5109;
                    _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                    _5179 = _5133;
                    _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                    _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                    _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                  } else {
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = _5109;
                    _5178 = _4461;
                    _5179 = _4460;
                    _5180 = _5104;
                    _5181 = _5105;
                    _5182 = _5106;
                  }
                } else {
                  _4941 = saturate(_4455);  // [sem: _4455_sat]
                  _4942 = 1.0f - _4397;
                  _4943 = 1.0f - _4463;
                  _4944 = _4943 * _4943;
                  _4947 = ((_4944 * _4944) * _4943) + _4463;
                  _4948 = 1.0f - _4941;
                  _4949 = _4948 * _4948;
                  _4954 = 1.0f - _4458;
                  _4955 = _4954 * _4954;
                  _4982 = (_4941 * 0.31830987f) * ((((_4463 * ((((_4942 * 34.5f) + -59.0f) * _4942) + 24.5f)) * exp2(-0.0f - (max(((_4942 * 73.2f) + -21.2f), 8.9f) * sqrt(_4460)))) + _4947) + ((((1.0f - ((_4949 * _4949) * (_4948 * 0.75f))) * (1.0f - ((_4955 * _4955) * (_4954 * 0.75f)))) - _4947) * saturate((_4942 * 2.2f) + -0.5f)));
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
                        float3(_1816, _1817, _1818),
                        float3(_4440, _4441, _4442),
                        float3(_4284, _4285, _4286),
                        _4455,
                        float3(_4252, _4253, _4254),
                        float3(_4230, _4231, _4232),
                        float3(_4444, _4445, _4446),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4982 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4982 = max(0.0f, (_4455 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: FoliageTransmission]
                  _4985 = saturate(1.0f - saturate(_4461));  // [sem: expr_sat]
                  _4986 = _4985 * _4985;
                  _4988 = (_4986 * _4986) * _4985;
                  _4991 = _4988 * saturate(_4394 * 50.0f);
                  _4992 = 1.0f - _4988;
                  _4996 = (_4992 * _4393) + _4991;
                  _4997 = (_4992 * _4394) + _4991;
                  _4998 = (_4992 * _4395) + _4991;
                  if (!(_4301 == 29)) {
                    _5000 = saturate(_4456);  // [sem: _4456_sat]
                    _5001 = 1.0f - _4396;
                    _5013 = (((_4460 * _4397) - _4460) * _4460) + 1.0f;
                    _5017 = (_4397 / ((_5013 * _5013) * 3.1415927f)) * (0.5f / ((((_4458 * _5001) + _4396) * _4456) + (_4458 * ((_4456 * _5001) + _4396))));
                    _5028 = (max((_5017 * _4996), 0.0f) * _5000);
                    _5029 = (max((_5017 * _4997), 0.0f) * _5000);
                    _5030 = (max((_5017 * _4998), 0.0f) * _5000);
                  } else {
                    _5028 = 0.0f;
                    _5029 = 0.0f;
                    _5030 = 0.0f;
                  }
                  if (_4370) {
                    if (_4301 == 65) {
                      _5074 = _5028;
                      _5075 = _5029;
                      _5076 = _5030;
                      _5081 = max(1e-06f, _exposure2.x);
                      _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                      _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                      _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                      _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                      _5178 = _4461;
                      _5179 = _4460;
                      _5180 = _5074;
                      _5181 = _5075;
                      _5182 = _5076;
                    } else {
                      _5038 = 1.0f - _4402;
                      _5050 = (((_4460 * _4403) - _4460) * _4460) + 1.0f;
                      _5054 = (_4403 / ((_5050 * _5050) * 3.1415927f)) * (0.5f / ((((_4458 * _5038) + _4402) * _4456) + (_4458 * ((_4456 * _5038) + _4402))));
                      _5061 = saturate(_4456) * 0.39990234f;
                      _5069 = ((max((_5054 * _4996), 0.0f) * _5061) + (_5028 * 0.60009766f));
                      _5070 = ((max((_5054 * _4997), 0.0f) * _5061) + (_5029 * 0.60009766f));
                      _5071 = ((max((_5054 * _4998), 0.0f) * _5061) + (_5030 * 0.60009766f));
                      if (_4301 == 65) {
                        _5074 = _5069;
                        _5075 = _5070;
                        _5076 = _5071;
                        _5081 = max(1e-06f, _exposure2.x);
                        _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                        _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                        _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                        _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                        _5178 = _4461;
                        _5179 = _4460;
                        _5180 = _5074;
                        _5181 = _5075;
                        _5182 = _5076;
                      } else {
                        _5104 = _5069;
                        _5105 = _5070;
                        _5106 = _5071;
                        _5107 = _4982;
                        _5108 = _4982;
                        _5109 = _4982;
                        if (_4339) {
                          _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                          _5116 = _1816 - (_5112 * _4334);
                          _5117 = _1817 - (_5112 * _4335);
                          _5118 = _1818 - (_5112 * _4336);
                          _5119 = _4440 - _5116;
                          _5120 = _4441 - _5117;
                          _5121 = _4442 - _5118;
                          _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                          _5124 = _5119 * _5123;
                          _5125 = _5120 * _5123;
                          _5126 = _5121 * _5123;
                          _5127 = -0.0f - _5116;
                          _5128 = -0.0f - _5117;
                          _5129 = -0.0f - _5118;
                          _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                          _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                          _5135 = saturate(_4456);  // [sem: _4456_sat]
                          _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                          _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                          _5175 = _5107;
                          _5176 = _5108;
                          _5177 = _5109;
                          _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                          _5179 = _5133;
                          _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                          _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                          _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                        } else {
                          _5175 = _5107;
                          _5176 = _5108;
                          _5177 = _5109;
                          _5178 = _4461;
                          _5179 = _4460;
                          _5180 = _5104;
                          _5181 = _5105;
                          _5182 = _5106;
                        }
                      }
                    }
                  } else {
                    _5069 = _5028;
                    _5070 = _5029;
                    _5071 = _5030;
                    if (_4301 == 65) {
                      _5074 = _5069;
                      _5075 = _5070;
                      _5076 = _5071;
                      _5081 = max(1e-06f, _exposure2.x);
                      _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                      _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                      _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                      _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                      _5178 = _4461;
                      _5179 = _4460;
                      _5180 = _5074;
                      _5181 = _5075;
                      _5182 = _5076;
                    } else {
                      _5104 = _5069;
                      _5105 = _5070;
                      _5106 = _5071;
                      _5107 = _4982;
                      _5108 = _4982;
                      _5109 = _4982;
                      if (_4339) {
                        _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                        _5116 = _1816 - (_5112 * _4334);
                        _5117 = _1817 - (_5112 * _4335);
                        _5118 = _1818 - (_5112 * _4336);
                        _5119 = _4440 - _5116;
                        _5120 = _4441 - _5117;
                        _5121 = _4442 - _5118;
                        _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                        _5124 = _5119 * _5123;
                        _5125 = _5120 * _5123;
                        _5126 = _5121 * _5123;
                        _5127 = -0.0f - _5116;
                        _5128 = -0.0f - _5117;
                        _5129 = -0.0f - _5118;
                        _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                        _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                        _5135 = saturate(_4456);  // [sem: _4456_sat]
                        _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                        _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _5109;
                        _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                        _5179 = _5133;
                        _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                        _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                        _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                      } else {
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _5109;
                        _5178 = _4461;
                        _5179 = _4460;
                        _5180 = _5104;
                        _5181 = _5105;
                        _5182 = _5106;
                      }
                    }
                  }
                }
              } else {
                _5175 = _4756;
                _5176 = _4757;
                _5177 = _4758;
                _5178 = _4461;
                _5179 = _4460;
                _5180 = _4753;
                _5181 = _4754;
                _5182 = _4755;
              }
              _5204 = select(_4762, _4933, _5180) * _3962;
              _5205 = select(_4762, _4934, _5181) * _3963;
              _5206 = select(_4762, _4935, _5182) * _3964;
              _5214 = _5178;
              _5215 = _5179;
              _5216 = select(_4762, 0.0f, _4750);
              _5217 = select(_4762, 0.0f, _4751);
              _5218 = select(_4762, 0.0f, _4752);
              _5219 = select(_4762, (_5204 + _4930), _5204);
              _5220 = select(_4762, (_5205 + _4931), _5205);
              _5221 = select(_4762, (_5206 + _4932), _5206);
              _5222 = (select(_4762, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
              _5223 = (select(_4762, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
              _5224 = (select(_4762, _4938, (-0.0f - min(-0.0f, (-0.0f - _5177)))) * _3964);
            } else {
              _5214 = _4461;
              _5215 = _4460;
              _5216 = _4750;
              _5217 = _4751;
              _5218 = _4752;
              _5219 = _4753;
              _5220 = _4754;
              _5221 = _4755;
              _5222 = _4756;
              _5223 = _4757;
              _5224 = _4758;
            }
          }
        } else {
          _5214 = _4461;
          _5215 = _4460;
          _5216 = _4750;
          _5217 = _4751;
          _5218 = _4752;
          _5219 = _4753;
          _5220 = _4754;
          _5221 = _4755;
          _5222 = _4756;
          _5223 = _4757;
          _5224 = _4758;
        }
      } else {
        _5214 = _4461;
        _5215 = _4460;
        _5216 = _4737;
        _5217 = _4738;
        _5218 = _4739;
        _5219 = _4746;
        _5220 = _4747;
        _5221 = _4748;
        _5222 = _4726;
        _5223 = _4728;
        _5224 = _4730;
      }
    } else {
      _4750 = 0.0f;
      _4751 = 0.0f;
      _4752 = 0.0f;
      _4753 = 0.0f;
      _4754 = 0.0f;
      _4755 = 0.0f;
      _4756 = 0.0f;
      _4757 = 0.0f;
      _4758 = 0.0f;
      if (!_4465) {
        _4760 = (_4301 == 33);
        _4761 = (_4301 == 54);
        _4762 = _4760 || _4761;
        if (_4762) {
          _4777 = (saturate(_4455) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4305) + 1.0f);
          _4783 = max(dot(float3(_4252, _4253, _4254), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4784 = sqrt(_4252);
          _4785 = sqrt(_4253);
          _4786 = sqrt(_4254);
          _4787 = _4784 - _4783;
          _4788 = _4785 - _4783;
          _4789 = _4786 - _4783;
          _4796 = saturate(1.0f - (pow(_4458, 4.0f)));  // [sem: expr_sat]
          _4809 = (((_4788 * _4302) + _4783) + ((_4788 * (_4305 - _4302)) * _4796)) * _4303;
          _4812 = saturate(1.0f - saturate(_4461));  // [sem: expr_sat]
          _4813 = _4812 * _4812;
          _4815 = (_4813 * _4813) * _4812;
          _4818 = _4815 * saturate(_4809 * 50.0f);
          _4819 = 1.0f - _4815;
          _4820 = _4819 * _4303;
          _4824 = (_4820 * (((_4787 * _4302) + _4783) + (_4796 * (_4787 * (_4305 - _4302))))) + _4818;
          _4825 = (_4819 * _4809) + _4818;
          _4826 = (_4820 * (((_4789 * _4302) + _4783) + ((_4789 * (_4305 - _4302)) * _4796))) + _4818;
          _4827 = min(_4460, 0.9999f);
          _4828 = _4827 * _4827;
          _4829 = 1.0f - _4828;
          _4841 = (((exp2(((-0.0f - _4828) / (_4829 * _4397)) * 1.442695f) * 4.0f) / (_4829 * _4829)) + 1.0f) / ((_4397 * 12.566371f) + 3.1415927f);
          _4845 = ((_4458 + _4456) - (_4458 * _4456)) * 4.0f;
          _4849 = (_4824 * _4841) / _4845;
          _4850 = (_4825 * _4841) / _4845;
          _4851 = (_4826 * _4841) / _4845;
          _4852 = 1.0f - _4396;
          _4864 = (((_4460 * _4397) - _4460) * _4460) + 1.0f;
          _4868 = (_4397 / ((_4864 * _4864) * 3.1415927f)) * (0.5f / ((((_4458 * _4852) + _4396) * _4455) + (_4458 * ((_4455 * _4852) + _4396))));
          _4884 = saturate(_4456);  // [sem: _4456_sat]
          _4889 = (_4304 * 1.5f) + 2.5f;
          _4890 = _4889 * _4889;
          _4900 = (max(0.0f, (0.3f - _4455)) * 0.25f) * ((exp2(_4890 * -0.48089835f) * 3.0f) + exp2(_4890 * -1.442695f));
          _4925 = (((1.0f - _4305) * 0.4774648f) * saturate(_4304)) * saturate((pow(_4460, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4455))) * 3.0f));
          _4930 = (_4925 * _4784);
          _4931 = (_4925 * _4785);
          _4932 = (_4925 * _4786);
          _4933 = ((((max((_4868 * _4824), 0.0f) - _4849) * _4302) + _4849) * _4884);
          _4934 = ((((max((_4868 * _4825), 0.0f) - _4850) * _4302) + _4850) * _4884);
          _4935 = ((((max((_4868 * _4826), 0.0f) - _4851) * _4302) + _4851) * _4884);
          _4936 = (((_4784 * _3962) * _4900) + _4777);
          _4937 = (((_4785 * _3963) * _4900) + _4777);
          _4938 = (((_4786 * _3964) * _4900) + _4777);
          if (!_4760) {
            if (_4761) {
              _5104 = _4753;
              _5105 = _4754;
              _5106 = _4755;
              _5107 = _4756;
              _5108 = _4757;
              _5109 = _4758;
              if (_4339) {
                _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                _5116 = _1816 - (_5112 * _4334);
                _5117 = _1817 - (_5112 * _4335);
                _5118 = _1818 - (_5112 * _4336);
                _5119 = _4440 - _5116;
                _5120 = _4441 - _5117;
                _5121 = _4442 - _5118;
                _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                _5124 = _5119 * _5123;
                _5125 = _5120 * _5123;
                _5126 = _5121 * _5123;
                _5127 = -0.0f - _5116;
                _5128 = -0.0f - _5117;
                _5129 = -0.0f - _5118;
                _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                _5135 = saturate(_4456);  // [sem: _4456_sat]
                _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                _5175 = _5107;
                _5176 = _5108;
                _5177 = _5109;
                _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                _5179 = _5133;
                _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
              } else {
                _5175 = _5107;
                _5176 = _5108;
                _5177 = _5109;
                _5178 = _4461;
                _5179 = _4460;
                _5180 = _5104;
                _5181 = _5105;
                _5182 = _5106;
              }
            } else {
              _4941 = saturate(_4455);  // [sem: _4455_sat]
              _4942 = 1.0f - _4397;
              _4943 = 1.0f - _4463;
              _4944 = _4943 * _4943;
              _4947 = ((_4944 * _4944) * _4943) + _4463;
              _4948 = 1.0f - _4941;
              _4949 = _4948 * _4948;
              _4954 = 1.0f - _4458;
              _4955 = _4954 * _4954;
              _4982 = (_4941 * 0.31830987f) * ((((_4463 * ((((_4942 * 34.5f) + -59.0f) * _4942) + 24.5f)) * exp2(-0.0f - (max(((_4942 * 73.2f) + -21.2f), 8.9f) * sqrt(_4460)))) + _4947) + ((((1.0f - ((_4949 * _4949) * (_4948 * 0.75f))) * (1.0f - ((_4955 * _4955) * (_4954 * 0.75f)))) - _4947) * saturate((_4942 * 2.2f) + -0.5f)));
              _4985 = saturate(1.0f - saturate(_4461));  // [sem: expr_sat]
              _4986 = _4985 * _4985;
              _4988 = (_4986 * _4986) * _4985;
              _4991 = _4988 * saturate(_4394 * 50.0f);
              _4992 = 1.0f - _4988;
              _4996 = (_4992 * _4393) + _4991;
              _4997 = (_4992 * _4394) + _4991;
              _4998 = (_4992 * _4395) + _4991;
              if (!(_4301 == 29)) {
                _5000 = saturate(_4456);  // [sem: _4456_sat]
                _5001 = 1.0f - _4396;
                _5013 = (((_4460 * _4397) - _4460) * _4460) + 1.0f;
                _5017 = (_4397 / ((_5013 * _5013) * 3.1415927f)) * (0.5f / ((((_4458 * _5001) + _4396) * _4456) + (_4458 * ((_4456 * _5001) + _4396))));
                _5028 = (max((_5017 * _4996), 0.0f) * _5000);
                _5029 = (max((_5017 * _4997), 0.0f) * _5000);
                _5030 = (max((_5017 * _4998), 0.0f) * _5000);
              } else {
                _5028 = 0.0f;
                _5029 = 0.0f;
                _5030 = 0.0f;
              }
              if (_4370) {
                if (_4301 == 65) {
                  _5074 = _5028;
                  _5075 = _5029;
                  _5076 = _5030;
                  _5081 = max(1e-06f, _exposure2.x);
                  _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                  _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                  _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                  _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                  _5178 = _4461;
                  _5179 = _4460;
                  _5180 = _5074;
                  _5181 = _5075;
                  _5182 = _5076;
                } else {
                  _5038 = 1.0f - _4402;
                  _5050 = (((_4460 * _4403) - _4460) * _4460) + 1.0f;
                  _5054 = (_4403 / ((_5050 * _5050) * 3.1415927f)) * (0.5f / ((((_4458 * _5038) + _4402) * _4456) + (_4458 * ((_4456 * _5038) + _4402))));
                  _5061 = saturate(_4456) * 0.39990234f;
                  _5069 = ((max((_5054 * _4996), 0.0f) * _5061) + (_5028 * 0.60009766f));
                  _5070 = ((max((_5054 * _4997), 0.0f) * _5061) + (_5029 * 0.60009766f));
                  _5071 = ((max((_5054 * _4998), 0.0f) * _5061) + (_5030 * 0.60009766f));
                  if (_4301 == 65) {
                    _5074 = _5069;
                    _5075 = _5070;
                    _5076 = _5071;
                    _5081 = max(1e-06f, _exposure2.x);
                    _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                    _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                    _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                    _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                    _5178 = _4461;
                    _5179 = _4460;
                    _5180 = _5074;
                    _5181 = _5075;
                    _5182 = _5076;
                  } else {
                    _5104 = _5069;
                    _5105 = _5070;
                    _5106 = _5071;
                    _5107 = _4982;
                    _5108 = _4982;
                    _5109 = _4982;
                    if (_4339) {
                      _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                      _5116 = _1816 - (_5112 * _4334);
                      _5117 = _1817 - (_5112 * _4335);
                      _5118 = _1818 - (_5112 * _4336);
                      _5119 = _4440 - _5116;
                      _5120 = _4441 - _5117;
                      _5121 = _4442 - _5118;
                      _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                      _5124 = _5119 * _5123;
                      _5125 = _5120 * _5123;
                      _5126 = _5121 * _5123;
                      _5127 = -0.0f - _5116;
                      _5128 = -0.0f - _5117;
                      _5129 = -0.0f - _5118;
                      _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                      _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                      _5135 = saturate(_4456);  // [sem: _4456_sat]
                      _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                      _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _5109;
                      _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                      _5179 = _5133;
                      _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                      _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                      _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                    } else {
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _5109;
                      _5178 = _4461;
                      _5179 = _4460;
                      _5180 = _5104;
                      _5181 = _5105;
                      _5182 = _5106;
                    }
                  }
                }
              } else {
                _5069 = _5028;
                _5070 = _5029;
                _5071 = _5030;
                if (_4301 == 65) {
                  _5074 = _5069;
                  _5075 = _5070;
                  _5076 = _5071;
                  _5081 = max(1e-06f, _exposure2.x);
                  _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                  _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                  _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                  _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                  _5178 = _4461;
                  _5179 = _4460;
                  _5180 = _5074;
                  _5181 = _5075;
                  _5182 = _5076;
                } else {
                  _5104 = _5069;
                  _5105 = _5070;
                  _5106 = _5071;
                  _5107 = _4982;
                  _5108 = _4982;
                  _5109 = _4982;
                  if (_4339) {
                    _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                    _5116 = _1816 - (_5112 * _4334);
                    _5117 = _1817 - (_5112 * _4335);
                    _5118 = _1818 - (_5112 * _4336);
                    _5119 = _4440 - _5116;
                    _5120 = _4441 - _5117;
                    _5121 = _4442 - _5118;
                    _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                    _5124 = _5119 * _5123;
                    _5125 = _5120 * _5123;
                    _5126 = _5121 * _5123;
                    _5127 = -0.0f - _5116;
                    _5128 = -0.0f - _5117;
                    _5129 = -0.0f - _5118;
                    _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                    _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                    _5135 = saturate(_4456);  // [sem: _4456_sat]
                    _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                    _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = _5109;
                    _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                    _5179 = _5133;
                    _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                    _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                    _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                  } else {
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = _5109;
                    _5178 = _4461;
                    _5179 = _4460;
                    _5180 = _5104;
                    _5181 = _5105;
                    _5182 = _5106;
                  }
                }
              }
            }
          } else {
            _5175 = _4756;
            _5176 = _4757;
            _5177 = _4758;
            _5178 = _4461;
            _5179 = _4460;
            _5180 = _4753;
            _5181 = _4754;
            _5182 = _4755;
          }
          _5204 = select(_4762, _4933, _5180) * _3962;
          _5205 = select(_4762, _4934, _5181) * _3963;
          _5206 = select(_4762, _4935, _5182) * _3964;
          _5214 = _5178;
          _5215 = _5179;
          _5216 = select(_4762, 0.0f, _4750);
          _5217 = select(_4762, 0.0f, _4751);
          _5218 = select(_4762, 0.0f, _4752);
          _5219 = select(_4762, (_5204 + _4930), _5204);
          _5220 = select(_4762, (_5205 + _4931), _5205);
          _5221 = select(_4762, (_5206 + _4932), _5206);
          _5222 = (select(_4762, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
          _5223 = (select(_4762, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
          _5224 = (select(_4762, _4938, (-0.0f - min(-0.0f, (-0.0f - _5177)))) * _3964);
        } else {
          if ((_4455 > 0.0f) || (_4456 > 0.0f)) {
            _4930 = 0.0f;
            _4931 = 0.0f;
            _4932 = 0.0f;
            _4933 = 0.0f;
            _4934 = 0.0f;
            _4935 = 0.0f;
            _4936 = 0.0f;
            _4937 = 0.0f;
            _4938 = 0.0f;
            if (!_4760) {
              if (_4761) {
                _5104 = _4753;
                _5105 = _4754;
                _5106 = _4755;
                _5107 = _4756;
                _5108 = _4757;
                _5109 = _4758;
                if (_4339) {
                  _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                  _5116 = _1816 - (_5112 * _4334);
                  _5117 = _1817 - (_5112 * _4335);
                  _5118 = _1818 - (_5112 * _4336);
                  _5119 = _4440 - _5116;
                  _5120 = _4441 - _5117;
                  _5121 = _4442 - _5118;
                  _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                  _5124 = _5119 * _5123;
                  _5125 = _5120 * _5123;
                  _5126 = _5121 * _5123;
                  _5127 = -0.0f - _5116;
                  _5128 = -0.0f - _5117;
                  _5129 = -0.0f - _5118;
                  _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                  _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                  _5135 = saturate(_4456);  // [sem: _4456_sat]
                  _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                  _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = _5109;
                  _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                  _5179 = _5133;
                  _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                  _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                  _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                } else {
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = _5109;
                  _5178 = _4461;
                  _5179 = _4460;
                  _5180 = _5104;
                  _5181 = _5105;
                  _5182 = _5106;
                }
              } else {
                _4941 = saturate(_4455);  // [sem: _4455_sat]
                _4942 = 1.0f - _4397;
                _4943 = 1.0f - _4463;
                _4944 = _4943 * _4943;
                _4947 = ((_4944 * _4944) * _4943) + _4463;
                _4948 = 1.0f - _4941;
                _4949 = _4948 * _4948;
                _4954 = 1.0f - _4458;
                _4955 = _4954 * _4954;
                _4982 = (_4941 * 0.31830987f) * ((((_4463 * ((((_4942 * 34.5f) + -59.0f) * _4942) + 24.5f)) * exp2(-0.0f - (max(((_4942 * 73.2f) + -21.2f), 8.9f) * sqrt(_4460)))) + _4947) + ((((1.0f - ((_4949 * _4949) * (_4948 * 0.75f))) * (1.0f - ((_4955 * _4955) * (_4954 * 0.75f)))) - _4947) * saturate((_4942 * 2.2f) + -0.5f)));
                _4985 = saturate(1.0f - saturate(_4461));  // [sem: expr_sat]
                _4986 = _4985 * _4985;
                _4988 = (_4986 * _4986) * _4985;
                _4991 = _4988 * saturate(_4394 * 50.0f);
                _4992 = 1.0f - _4988;
                _4996 = (_4992 * _4393) + _4991;
                _4997 = (_4992 * _4394) + _4991;
                _4998 = (_4992 * _4395) + _4991;
                if (!(_4301 == 29)) {
                  _5000 = saturate(_4456);  // [sem: _4456_sat]
                  _5001 = 1.0f - _4396;
                  _5013 = (((_4460 * _4397) - _4460) * _4460) + 1.0f;
                  _5017 = (_4397 / ((_5013 * _5013) * 3.1415927f)) * (0.5f / ((((_4458 * _5001) + _4396) * _4456) + (_4458 * ((_4456 * _5001) + _4396))));
                  _5028 = (max((_5017 * _4996), 0.0f) * _5000);
                  _5029 = (max((_5017 * _4997), 0.0f) * _5000);
                  _5030 = (max((_5017 * _4998), 0.0f) * _5000);
                } else {
                  _5028 = 0.0f;
                  _5029 = 0.0f;
                  _5030 = 0.0f;
                }
                if (_4370) {
                  if (_4301 == 65) {
                    _5074 = _5028;
                    _5075 = _5029;
                    _5076 = _5030;
                    _5081 = max(1e-06f, _exposure2.x);
                    _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                    _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                    _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                    _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                    _5178 = _4461;
                    _5179 = _4460;
                    _5180 = _5074;
                    _5181 = _5075;
                    _5182 = _5076;
                  } else {
                    _5038 = 1.0f - _4402;
                    _5050 = (((_4460 * _4403) - _4460) * _4460) + 1.0f;
                    _5054 = (_4403 / ((_5050 * _5050) * 3.1415927f)) * (0.5f / ((((_4458 * _5038) + _4402) * _4456) + (_4458 * ((_4456 * _5038) + _4402))));
                    _5061 = saturate(_4456) * 0.39990234f;
                    _5069 = ((max((_5054 * _4996), 0.0f) * _5061) + (_5028 * 0.60009766f));
                    _5070 = ((max((_5054 * _4997), 0.0f) * _5061) + (_5029 * 0.60009766f));
                    _5071 = ((max((_5054 * _4998), 0.0f) * _5061) + (_5030 * 0.60009766f));
                    if (_4301 == 65) {
                      _5074 = _5069;
                      _5075 = _5070;
                      _5076 = _5071;
                      _5081 = max(1e-06f, _exposure2.x);
                      _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                      _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                      _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                      _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                      _5178 = _4461;
                      _5179 = _4460;
                      _5180 = _5074;
                      _5181 = _5075;
                      _5182 = _5076;
                    } else {
                      _5104 = _5069;
                      _5105 = _5070;
                      _5106 = _5071;
                      _5107 = _4982;
                      _5108 = _4982;
                      _5109 = _4982;
                      if (_4339) {
                        _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                        _5116 = _1816 - (_5112 * _4334);
                        _5117 = _1817 - (_5112 * _4335);
                        _5118 = _1818 - (_5112 * _4336);
                        _5119 = _4440 - _5116;
                        _5120 = _4441 - _5117;
                        _5121 = _4442 - _5118;
                        _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                        _5124 = _5119 * _5123;
                        _5125 = _5120 * _5123;
                        _5126 = _5121 * _5123;
                        _5127 = -0.0f - _5116;
                        _5128 = -0.0f - _5117;
                        _5129 = -0.0f - _5118;
                        _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                        _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                        _5135 = saturate(_4456);  // [sem: _4456_sat]
                        _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                        _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _5109;
                        _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                        _5179 = _5133;
                        _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                        _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                        _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                      } else {
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _5109;
                        _5178 = _4461;
                        _5179 = _4460;
                        _5180 = _5104;
                        _5181 = _5105;
                        _5182 = _5106;
                      }
                    }
                  }
                } else {
                  _5069 = _5028;
                  _5070 = _5029;
                  _5071 = _5030;
                  if (_4301 == 65) {
                    _5074 = _5069;
                    _5075 = _5070;
                    _5076 = _5071;
                    _5081 = max(1e-06f, _exposure2.x);
                    _5090 = ((_4941 * 50.265484f) * exp2(log2(saturate(dot(float3(_4334, _4335, _4336), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5081 * _5081) * 1e+06f) + 1.0f);
                    _5175 = ((((_5090 * _4252) - _4982) * _4300) + _4982);
                    _5176 = ((((_5090 * _4253) - _4982) * _4300) + _4982);
                    _5177 = ((((_5090 * _4254) - _4982) * _4300) + _4982);
                    _5178 = _4461;
                    _5179 = _4460;
                    _5180 = _5074;
                    _5181 = _5075;
                    _5182 = _5076;
                  } else {
                    _5104 = _5069;
                    _5105 = _5070;
                    _5106 = _5071;
                    _5107 = _4982;
                    _5108 = _4982;
                    _5109 = _4982;
                    if (_4339) {
                      _5112 = dot(float3(_1816, _1817, _1818), float3(_4334, _4335, _4336)) * 2.0f;
                      _5116 = _1816 - (_5112 * _4334);
                      _5117 = _1817 - (_5112 * _4335);
                      _5118 = _1818 - (_5112 * _4336);
                      _5119 = _4440 - _5116;
                      _5120 = _4441 - _5117;
                      _5121 = _4442 - _5118;
                      _5123 = rsqrt(dot(float3(_5119, _5120, _5121), float3(_5119, _5120, _5121)));  // [sem: invLength]
                      _5124 = _5119 * _5123;
                      _5125 = _5120 * _5123;
                      _5126 = _5121 * _5123;
                      _5127 = -0.0f - _5116;
                      _5128 = -0.0f - _5117;
                      _5129 = -0.0f - _5118;
                      _5131 = saturate(dot(float3(_4284, _4285, _4286), float3(_5127, _5128, _5129)));  // [sem: expr_sat]
                      _5133 = saturate(dot(float3(_4334, _4335, _4336), float3(_5124, _5125, _5126)));  // [sem: expr_sat]
                      _5135 = saturate(_4456);  // [sem: _4456_sat]
                      _5146 = 1.0f - ((_5133 * _5133) * 0.9f);
                      _5149 = (0.03183099f / (_5146 * _5146)) * (0.5f / ((((_5131 * 0.9f) + 0.1f) * _4456) + (_5131 * ((_4456 * 0.9f) + 0.1f))));
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _5109;
                      _5178 = dot(float3(_5127, _5128, _5129), float3(_5124, _5125, _5126));
                      _5179 = _5133;
                      _5180 = (((float(half(max((_5149 * _4252), 0.0f) * _5135)) - _5104) * 0.875f) + _5104);
                      _5181 = (((float(half(max((_5149 * _4253), 0.0f) * _5135)) - _5105) * 0.875f) + _5105);
                      _5182 = (((float(half(max((_5149 * _4254), 0.0f) * _5135)) - _5106) * 0.875f) + _5106);
                    } else {
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _5109;
                      _5178 = _4461;
                      _5179 = _4460;
                      _5180 = _5104;
                      _5181 = _5105;
                      _5182 = _5106;
                    }
                  }
                }
              }
            } else {
              _5175 = _4756;
              _5176 = _4757;
              _5177 = _4758;
              _5178 = _4461;
              _5179 = _4460;
              _5180 = _4753;
              _5181 = _4754;
              _5182 = _4755;
            }
            _5204 = select(_4762, _4933, _5180) * _3962;
            _5205 = select(_4762, _4934, _5181) * _3963;
            _5206 = select(_4762, _4935, _5182) * _3964;
            _5214 = _5178;
            _5215 = _5179;
            _5216 = select(_4762, 0.0f, _4750);
            _5217 = select(_4762, 0.0f, _4751);
            _5218 = select(_4762, 0.0f, _4752);
            _5219 = select(_4762, (_5204 + _4930), _5204);
            _5220 = select(_4762, (_5205 + _4931), _5205);
            _5221 = select(_4762, (_5206 + _4932), _5206);
            _5222 = (select(_4762, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
            _5223 = (select(_4762, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
            _5224 = (select(_4762, _4938, (-0.0f - min(-0.0f, (-0.0f - _5177)))) * _3964);
          } else {
            _5214 = _4461;
            _5215 = _4460;
            _5216 = _4750;
            _5217 = _4751;
            _5218 = _4752;
            _5219 = _4753;
            _5220 = _4754;
            _5221 = _4755;
            _5222 = _4756;
            _5223 = _4757;
            _5224 = _4758;
          }
        }
      } else {
        _5214 = _4461;
        _5215 = _4460;
        _5216 = _4750;
        _5217 = _4751;
        _5218 = _4752;
        _5219 = _4753;
        _5220 = _4754;
        _5221 = _4755;
        _5222 = _4756;
        _5223 = _4757;
        _5224 = _4758;
      }
    }
    if (_4423) {
      _5228 = max(0.0f, (0.3f - _4455)) * 0.23190688f;
      _5236 = ((_5228 * _3962) + _5222);
      _5237 = ((_5228 * _3963) + _5223);
      _5238 = ((_5228 * _3964) + _5224);
    } else {
      _5236 = _5222;
      _5237 = _5223;
      _5238 = _5224;
    }
    _5240 = 1.0f - (_5214 * 0.85f);
    if (_4370) {
      _5244 = max(4.0f, _4428);
      _5245 = _5244 * _5244;
      _5247 = exp2(_5245 * -225.4211f);
      _5252 = exp2(_5245 * -29.807749f);
      _5260 = exp2(_5245 * -7.7149463f);
      _5266 = exp2(_5245 * -2.5444357f);
      _5268 = _5266 * 0.007f;
      _5273 = exp2(_5245 * -0.72497237f);
      _5288 = saturate(dot(float3(_4440, _4441, _4442), float3((-0.0f - _3441), (-0.0f - _3442), (-0.0f - _3443))) + 0.3f) * 0.31830987f;
      _5581 = _3962;
      _5582 = _3963;
      _5583 = _3964;
      _5584 = _5216;
      _5585 = _5217;
      _5586 = _5218;
      _5587 = ((_5288 * ((((((_5252 * 0.1f) + (_5247 * 0.233f)) + (_5260 * 0.118f)) + (_5266 * 0.113f)) + (_5273 * 0.358f)) + (exp2(_5245 * -0.19469568f) * 0.078f))) + _5236);
      _5588 = ((_5288 * (((((_5252 * 0.336f) + (_5247 * 0.455f)) + (_5260 * 0.198f)) + _5268) + (_5273 * 0.004f))) + _5237);
      _5589 = ((_5288 * (((_5252 * 0.344f) + (_5247 * 0.649f)) + _5268)) + _5238);
      _5590 = _5587 * _4444;
      _5591 = _5588 * _4445;
      _5592 = _5589 * _4446;
      _5594 = (_5219 * _4444) * _5581;
      _5596 = (_5220 * _4445) * _5582;
      _5598 = (_5221 * _4446) * _5583;
      if (_4399) {
        _5600 = _5594;
        _5601 = _5596;
        _5602 = _5598;
        _5603 = _5590;
        _5604 = _5591;
        _5605 = _5592;
        _5606 = _5584;
        _5607 = _5585;
        _5608 = _5586;
        _5609 = _5581;
        _5610 = _5582;
        _5611 = _5583;
        if ((_123 < 1000.0f) && (_3949 == 0.0h)) {
          if (!(abs(_3442) > 0.99f)) {
            _5619 = -0.0f - _3443;
            _5621 = rsqrt(dot(float3(_5619, 0.0f, _3441), float3(_5619, 0.0f, _3441)));  // [sem: invLength]
            _5625 = (_5621 * _5619);
            _5626 = (_5621 * _3441);
          } else {
            _5625 = 1.0f;
            _5626 = 0.0f;
          }
          _5628 = -0.0f - (_3442 * _5626);
          _5631 = (_5626 * _3441) - (_5625 * _3443);
          _5632 = _5625 * _3442;
          _5634 = rsqrt(dot(float3(_5628, _5631, _5632), float3(_5628, _5631, _5632)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5642 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5625, 0.0f, _5626), float3(_4042, _4043, _4045)), dot(float3((_5634 * _5628), (_5631 * _5634), (_5634 * _5632)), float3(_4042, _4043, _4045))), 0.0f);
          _5646 = _5642.x + -0.5f;
          _5647 = _5642.y + -0.5f;
          _5648 = _5642.z + -0.5f;
          _5650 = rsqrt(dot(float3(_5646, _5647, _5648), float3(_5646, _5647, _5648)));  // [sem: invLength]
          _5654 = (_5646 * _5650) + _4334;
          _5655 = (_5647 * _5650) + _4335;
          _5656 = (_5648 * _5650) + _4336;
          _5658 = rsqrt(dot(float3(_5654, _5655, _5656), float3(_5654, _5655, _5656)));  // [sem: invLength]
          _5659 = _5654 * _5658;
          _5660 = _5655 * _5658;
          _5661 = _5656 * _5658;
          _5673 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5674 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
          _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
          _5678 = saturate(_5674 * _5674);  // [sem: expr_sat]
          _5692 = dot(float3((-0.0f - _5659), (-0.0f - _5660), (-0.0f - _5661)), float3(_4440, _4441, _4442));
          _5694 = saturate(dot(float3(_5659, _5660, _5661), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
          _5696 = saturate(1.0f - _5214);  // [sem: expr_sat]
          _5697 = _5696 * _5696;
          _5699 = (_5697 * _5697) * _5696;
          _5715 = 1.0f - ((_5215 * _5215) * 0.9999f);
          _5722 = (max((((3.1830987e-05f / (_5715 * _5715)) * (0.5f / ((((_5694 * 0.9999f) + 0.0001f) * _5692) + (_5694 * ((_5692 * 0.9999f) + 0.0001f))))) * (lerp(_5699, 1.0f, 0.08f))), 0.0f) * saturate(_5692)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5659, _5660, _5661)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5727 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5678 * _5678) * (3.0f - (_5678 * 2.0f)))) * (1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))));
          _5741 = _5603;
          _5742 = _5604;
          _5743 = _5605;
          _5744 = _5606;
          _5745 = _5607;
          _5746 = _5608;
          _5747 = ((((_5727 * _4444) * _5609) * _5722) + _5600);
          _5748 = ((((_5727 * _4445) * _5610) * _5722) + _5601);
          _5749 = ((((_5727 * _4446) * _5611) * _5722) + _5602);
        } else {
          _5741 = _5603;
          _5742 = _5604;
          _5743 = _5605;
          _5744 = _5606;
          _5745 = _5607;
          _5746 = _5608;
          _5747 = _5600;
          _5748 = _5601;
          _5749 = _5602;
        }
      } else {
        _5741 = _5590;
        _5742 = _5591;
        _5743 = _5592;
        _5744 = _5584;
        _5745 = _5585;
        _5746 = _5586;
        _5747 = _5594;
        _5748 = _5596;
        _5749 = _5598;
      }
    } else {
      if (_4466) {
        _5298 = dot(float3(_4252, _4253, _4254), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5301 = _5298 + (_1751 - (_5298 * _1751));
        _5303 = saturate(_123 + -7.0f);  // [sem: expr_sat]
        _5319 = (((pow(_3962, 1.2f)) - _3962) * _5303) + _3962;
        _5320 = (((pow(_3963, 1.2f)) - _3963) * _5303) + _3963;
        _5321 = (((pow(_3964, 1.2f)) - _3964) * _5303) + _3964;
        _5328 = saturate(abs(dot(float3(_4440, _4441, _4442), float3(_1699, _1700, _1701))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5337 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5328, _4262, saturate(sqrt(sqrt(_4252)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5340 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5328, _4262, saturate(sqrt(sqrt(_4253)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5343 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5328, _4262, saturate(sqrt(sqrt(_4254)))), 0.0f);
        _5352 = min(0.99f, _5337.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5353 = min(0.99f, _5340.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5354 = min(0.99f, _5343.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5355 = min(0.99f, _5337.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5356 = min(0.99f, _5340.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5357 = min(0.99f, _5343.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5358 = _5352 * _5352;
        _5359 = _5353 * _5353;
        _5360 = _5354 * _5354;
        _5361 = _5355 * _5355;
        _5362 = _5356 * _5356;
        _5363 = _5357 * _5357;
        _5364 = _5361 * _5355;
        _5365 = _5362 * _5356;
        _5366 = _5363 * _5357;
        _5367 = 1.0f - _5358;
        _5368 = 1.0f - _5359;
        _5369 = 1.0f - _5360;
        _5379 = _5367 * _5367;
        _5380 = _5368 * _5368;
        _5381 = _5369 * _5369;
        _5382 = _5379 * _5367;
        _5383 = _5380 * _5368;
        _5384 = _5381 * _5369;
        _5392 = min(max(_4262, 0.18f), 0.6f);
        _5393 = _5392 * _5392;
        _5394 = _5393 * 0.25f;
        _5395 = _5393 * 4.0f;
        _5397 = (_5353 + _5352) + _5354;
        _5398 = _5352 / _5397;
        _5399 = _5353 / _5397;
        _5400 = _5354 / _5397;
        _5401 = dot(float3(_5393, _5394, _5395), float3(_5398, _5399, _5400));
        _5402 = _5401 * _5401;
        _5406 = (asin(min(max(dot(float3(_1699, _1700, _1701), float3(_1816, _1817, _1818)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1699, _1700, _1701), float3(_4440, _4441, _4442)), -1.0f), 1.0f))) * 0.5f;
        _5407 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5398, _5399, _5400));
        _5417 = _5407 * _5407;
        _5440 = (_5356 + _5355) + _5357;
        _5444 = dot(float3(_5393, _5394, _5395), float3((_5355 / _5440), (_5356 / _5440), (_5357 / _5440)));
        _5448 = sqrt((_5444 * _5444) + (_5402 * 2.0f));
        _5466 = (_5444 * 3.0f) + (_5401 * 2.0f);
        _5473 = (((_5364 + _5355) * ((_5358 * 0.7f) + 1.0f)) * _5448) / ((_5466 * _5364) + _5355);
        _5474 = (((_5365 + _5356) * ((_5359 * 0.7f) + 1.0f)) * _5448) / ((_5466 * _5365) + _5356);
        _5475 = (((_5366 + _5357) * ((_5360 * 0.7f) + 1.0f)) * _5448) / ((_5466 * _5366) + _5357);
        _5479 = _5406 - (((_5417 * (((_5358 * 4.0f) * _5361) + (_5379 * 2.0f))) * (1.0f - ((_5361 * 2.0f) / _5379))) / _5382);
        _5486 = _5406 - (((_5417 * (((_5359 * 4.0f) * _5362) + (_5380 * 2.0f))) * (1.0f - ((_5362 * 2.0f) / _5380))) / _5383);
        _5493 = _5406 - (((_5417 * (((_5360 * 4.0f) * _5363) + (_5381 * 2.0f))) * (1.0f - ((_5363 * 2.0f) / _5381))) / _5384);
        _5503 = ((1.0f - _1697) * 2.1f) * ((_5303 * 0.75f) + 0.25f);
        _5524 = (_1697 * 0.31830987f) * saturate(_4455);
        _5581 = _5319;
        _5582 = _5320;
        _5583 = _5321;
        _5584 = (((_5301 * _4444) * _5319) * ((((((_5364 * _5358) / _5382) + ((_5355 * _5358) / _5367)) * _5503) * exp2((((_5479 * _5479) * -0.5f) / ((_5473 * _5473) + _5402)) * 1.442695f)) + _5216));
        _5585 = (((_5301 * _4445) * _5320) * ((((((_5365 * _5359) / _5383) + ((_5356 * _5359) / _5368)) * _5503) * exp2((((_5486 * _5486) * -0.5f) / ((_5474 * _5474) + _5402)) * 1.442695f)) + _5217));
        _5586 = (((_5301 * _4446) * _5321) * ((((((_5366 * _5360) / _5384) + ((_5357 * _5360) / _5369)) * _5503) * exp2((((_5493 * _5493) * -0.5f) / ((_5475 * _5475) + _5402)) * 1.442695f)) + _5218));
        _5587 = (_5524 * _5319);
        _5588 = (_5524 * _5320);
        _5589 = (_5524 * _5321);
        _5590 = _5587 * _4444;
        _5591 = _5588 * _4445;
        _5592 = _5589 * _4446;
        _5594 = (_5219 * _4444) * _5581;
        _5596 = (_5220 * _4445) * _5582;
        _5598 = (_5221 * _4446) * _5583;
        if (_4399) {
          _5600 = _5594;
          _5601 = _5596;
          _5602 = _5598;
          _5603 = _5590;
          _5604 = _5591;
          _5605 = _5592;
          _5606 = _5584;
          _5607 = _5585;
          _5608 = _5586;
          _5609 = _5581;
          _5610 = _5582;
          _5611 = _5583;
          if ((_123 < 1000.0f) && (_3949 == 0.0h)) {
            if (!(abs(_3442) > 0.99f)) {
              _5619 = -0.0f - _3443;
              _5621 = rsqrt(dot(float3(_5619, 0.0f, _3441), float3(_5619, 0.0f, _3441)));  // [sem: invLength]
              _5625 = (_5621 * _5619);
              _5626 = (_5621 * _3441);
            } else {
              _5625 = 1.0f;
              _5626 = 0.0f;
            }
            _5628 = -0.0f - (_3442 * _5626);
            _5631 = (_5626 * _3441) - (_5625 * _3443);
            _5632 = _5625 * _3442;
            _5634 = rsqrt(dot(float3(_5628, _5631, _5632), float3(_5628, _5631, _5632)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5642 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5625, 0.0f, _5626), float3(_4042, _4043, _4045)), dot(float3((_5634 * _5628), (_5631 * _5634), (_5634 * _5632)), float3(_4042, _4043, _4045))), 0.0f);
            _5646 = _5642.x + -0.5f;
            _5647 = _5642.y + -0.5f;
            _5648 = _5642.z + -0.5f;
            _5650 = rsqrt(dot(float3(_5646, _5647, _5648), float3(_5646, _5647, _5648)));  // [sem: invLength]
            _5654 = (_5646 * _5650) + _4334;
            _5655 = (_5647 * _5650) + _4335;
            _5656 = (_5648 * _5650) + _4336;
            _5658 = rsqrt(dot(float3(_5654, _5655, _5656), float3(_5654, _5655, _5656)));  // [sem: invLength]
            _5659 = _5654 * _5658;
            _5660 = _5655 * _5658;
            _5661 = _5656 * _5658;
            _5673 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5674 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
            _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
            _5678 = saturate(_5674 * _5674);  // [sem: expr_sat]
            _5692 = dot(float3((-0.0f - _5659), (-0.0f - _5660), (-0.0f - _5661)), float3(_4440, _4441, _4442));
            _5694 = saturate(dot(float3(_5659, _5660, _5661), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
            _5696 = saturate(1.0f - _5214);  // [sem: expr_sat]
            _5697 = _5696 * _5696;
            _5699 = (_5697 * _5697) * _5696;
            _5715 = 1.0f - ((_5215 * _5215) * 0.9999f);
            _5722 = (max((((3.1830987e-05f / (_5715 * _5715)) * (0.5f / ((((_5694 * 0.9999f) + 0.0001f) * _5692) + (_5694 * ((_5692 * 0.9999f) + 0.0001f))))) * (lerp(_5699, 1.0f, 0.08f))), 0.0f) * saturate(_5692)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5659, _5660, _5661)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5727 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5678 * _5678) * (3.0f - (_5678 * 2.0f)))) * (1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))));
            _5741 = _5603;
            _5742 = _5604;
            _5743 = _5605;
            _5744 = _5606;
            _5745 = _5607;
            _5746 = _5608;
            _5747 = ((((_5727 * _4444) * _5609) * _5722) + _5600);
            _5748 = ((((_5727 * _4445) * _5610) * _5722) + _5601);
            _5749 = ((((_5727 * _4446) * _5611) * _5722) + _5602);
          } else {
            _5741 = _5603;
            _5742 = _5604;
            _5743 = _5605;
            _5744 = _5606;
            _5745 = _5607;
            _5746 = _5608;
            _5747 = _5600;
            _5748 = _5601;
            _5749 = _5602;
          }
        } else {
          _5741 = _5590;
          _5742 = _5591;
          _5743 = _5592;
          _5744 = _5584;
          _5745 = _5585;
          _5746 = _5586;
          _5747 = _5594;
          _5748 = _5596;
          _5749 = _5598;
        }
      } else {
        if (_4422) {
          if (_4301 == 97) {
            _5600 = ((_5219 * _4444) * _3962);
            _5601 = ((_5220 * _4445) * _3963);
            _5602 = ((_5221 * _4446) * _3964);
            _5603 = (_5236 * _4444);
            _5604 = (_5237 * _4445);
            _5605 = (_5238 * _4446);
            _5606 = _5216;
            _5607 = _5217;
            _5608 = _5218;
            _5609 = _3962;
            _5610 = _3963;
            _5611 = _3964;
            if ((_123 < 1000.0f) && (_3949 == 0.0h)) {
              if (!(abs(_3442) > 0.99f)) {
                _5619 = -0.0f - _3443;
                _5621 = rsqrt(dot(float3(_5619, 0.0f, _3441), float3(_5619, 0.0f, _3441)));  // [sem: invLength]
                _5625 = (_5621 * _5619);
                _5626 = (_5621 * _3441);
              } else {
                _5625 = 1.0f;
                _5626 = 0.0f;
              }
              _5628 = -0.0f - (_3442 * _5626);
              _5631 = (_5626 * _3441) - (_5625 * _3443);
              _5632 = _5625 * _3442;
              _5634 = rsqrt(dot(float3(_5628, _5631, _5632), float3(_5628, _5631, _5632)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5642 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5625, 0.0f, _5626), float3(_4042, _4043, _4045)), dot(float3((_5634 * _5628), (_5631 * _5634), (_5634 * _5632)), float3(_4042, _4043, _4045))), 0.0f);
              _5646 = _5642.x + -0.5f;
              _5647 = _5642.y + -0.5f;
              _5648 = _5642.z + -0.5f;
              _5650 = rsqrt(dot(float3(_5646, _5647, _5648), float3(_5646, _5647, _5648)));  // [sem: invLength]
              _5654 = (_5646 * _5650) + _4334;
              _5655 = (_5647 * _5650) + _4335;
              _5656 = (_5648 * _5650) + _4336;
              _5658 = rsqrt(dot(float3(_5654, _5655, _5656), float3(_5654, _5655, _5656)));  // [sem: invLength]
              _5659 = _5654 * _5658;
              _5660 = _5655 * _5658;
              _5661 = _5656 * _5658;
              _5673 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5674 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
              _5678 = saturate(_5674 * _5674);  // [sem: expr_sat]
              _5692 = dot(float3((-0.0f - _5659), (-0.0f - _5660), (-0.0f - _5661)), float3(_4440, _4441, _4442));
              _5694 = saturate(dot(float3(_5659, _5660, _5661), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
              _5696 = saturate(1.0f - _5214);  // [sem: expr_sat]
              _5697 = _5696 * _5696;
              _5699 = (_5697 * _5697) * _5696;
              _5715 = 1.0f - ((_5215 * _5215) * 0.9999f);
              _5722 = (max((((3.1830987e-05f / (_5715 * _5715)) * (0.5f / ((((_5694 * 0.9999f) + 0.0001f) * _5692) + (_5694 * ((_5692 * 0.9999f) + 0.0001f))))) * (lerp(_5699, 1.0f, 0.08f))), 0.0f) * saturate(_5692)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5659, _5660, _5661)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5727 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5678 * _5678) * (3.0f - (_5678 * 2.0f)))) * (1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))));
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = _5608;
              _5747 = ((((_5727 * _4444) * _5609) * _5722) + _5600);
              _5748 = ((((_5727 * _4445) * _5610) * _5722) + _5601);
              _5749 = ((((_5727 * _4446) * _5611) * _5722) + _5602);
            } else {
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = _5608;
              _5747 = _5600;
              _5748 = _5601;
              _5749 = _5602;
            }
          } else {
            if ((uint)((int)(_4301) + (int)(-105)) < (uint)2) {
              _5741 = (_5236 * _4444);
              _5742 = (_5237 * _4445);
              _5743 = (_5238 * _4446);
              _5744 = _5216;
              _5745 = _5217;
              _5746 = _5218;
              _5747 = ((_5219 * _4444) * _3962);
              _5748 = ((_5220 * _4445) * _3963);
              _5749 = ((_5221 * _4446) * _3964);
            } else {
              if (!(_4428 >= 999.9f)) {
                _5555 = ((max(0.002f, _4428) * 0.4f) / ((_4300 * 100.0f) + 0.1f));
              } else {
                _5555 = 1000.0f;
              }
              _5556 = _5555 * _5555;
              _5566 = (((_4300 * 0.25f) * (0.022082746f / (_5240 * _5240))) * max(0.0f, (0.3f - _4455))) * ((exp2(_5556 * -0.48089835f) * 3.0f) + exp2(_5556 * -1.442695f));
              _5581 = _3962;
              _5582 = _3963;
              _5583 = _3964;
              _5584 = _5216;
              _5585 = _5217;
              _5586 = _5218;
              _5587 = (_5566 + _5236);
              _5588 = (_5566 + _5237);
              _5589 = (_5566 + _5238);
              _5590 = _5587 * _4444;
              _5591 = _5588 * _4445;
              _5592 = _5589 * _4446;
              _5594 = (_5219 * _4444) * _5581;
              _5596 = (_5220 * _4445) * _5582;
              _5598 = (_5221 * _4446) * _5583;
              if (_4399) {
                _5600 = _5594;
                _5601 = _5596;
                _5602 = _5598;
                _5603 = _5590;
                _5604 = _5591;
                _5605 = _5592;
                _5606 = _5584;
                _5607 = _5585;
                _5608 = _5586;
                _5609 = _5581;
                _5610 = _5582;
                _5611 = _5583;
                if ((_123 < 1000.0f) && (_3949 == 0.0h)) {
                  if (!(abs(_3442) > 0.99f)) {
                    _5619 = -0.0f - _3443;
                    _5621 = rsqrt(dot(float3(_5619, 0.0f, _3441), float3(_5619, 0.0f, _3441)));  // [sem: invLength]
                    _5625 = (_5621 * _5619);
                    _5626 = (_5621 * _3441);
                  } else {
                    _5625 = 1.0f;
                    _5626 = 0.0f;
                  }
                  _5628 = -0.0f - (_3442 * _5626);
                  _5631 = (_5626 * _3441) - (_5625 * _3443);
                  _5632 = _5625 * _3442;
                  _5634 = rsqrt(dot(float3(_5628, _5631, _5632), float3(_5628, _5631, _5632)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5642 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5625, 0.0f, _5626), float3(_4042, _4043, _4045)), dot(float3((_5634 * _5628), (_5631 * _5634), (_5634 * _5632)), float3(_4042, _4043, _4045))), 0.0f);
                  _5646 = _5642.x + -0.5f;
                  _5647 = _5642.y + -0.5f;
                  _5648 = _5642.z + -0.5f;
                  _5650 = rsqrt(dot(float3(_5646, _5647, _5648), float3(_5646, _5647, _5648)));  // [sem: invLength]
                  _5654 = (_5646 * _5650) + _4334;
                  _5655 = (_5647 * _5650) + _4335;
                  _5656 = (_5648 * _5650) + _4336;
                  _5658 = rsqrt(dot(float3(_5654, _5655, _5656), float3(_5654, _5655, _5656)));  // [sem: invLength]
                  _5659 = _5654 * _5658;
                  _5660 = _5655 * _5658;
                  _5661 = _5656 * _5658;
                  _5673 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5674 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
                  _5678 = saturate(_5674 * _5674);  // [sem: expr_sat]
                  _5692 = dot(float3((-0.0f - _5659), (-0.0f - _5660), (-0.0f - _5661)), float3(_4440, _4441, _4442));
                  _5694 = saturate(dot(float3(_5659, _5660, _5661), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
                  _5696 = saturate(1.0f - _5214);  // [sem: expr_sat]
                  _5697 = _5696 * _5696;
                  _5699 = (_5697 * _5697) * _5696;
                  _5715 = 1.0f - ((_5215 * _5215) * 0.9999f);
                  _5722 = (max((((3.1830987e-05f / (_5715 * _5715)) * (0.5f / ((((_5694 * 0.9999f) + 0.0001f) * _5692) + (_5694 * ((_5692 * 0.9999f) + 0.0001f))))) * (lerp(_5699, 1.0f, 0.08f))), 0.0f) * saturate(_5692)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5659, _5660, _5661)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5727 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5678 * _5678) * (3.0f - (_5678 * 2.0f)))) * (1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))));
                  _5741 = _5603;
                  _5742 = _5604;
                  _5743 = _5605;
                  _5744 = _5606;
                  _5745 = _5607;
                  _5746 = _5608;
                  _5747 = ((((_5727 * _4444) * _5609) * _5722) + _5600);
                  _5748 = ((((_5727 * _4445) * _5610) * _5722) + _5601);
                  _5749 = ((((_5727 * _4446) * _5611) * _5722) + _5602);
                } else {
                  _5741 = _5603;
                  _5742 = _5604;
                  _5743 = _5605;
                  _5744 = _5606;
                  _5745 = _5607;
                  _5746 = _5608;
                  _5747 = _5600;
                  _5748 = _5601;
                  _5749 = _5602;
                }
              } else {
                _5741 = _5590;
                _5742 = _5591;
                _5743 = _5592;
                _5744 = _5584;
                _5745 = _5585;
                _5746 = _5586;
                _5747 = _5594;
                _5748 = _5596;
                _5749 = _5598;
              }
            }
          }
        } else {
          _5581 = _3962;
          _5582 = _3963;
          _5583 = _3964;
          _5584 = _5216;
          _5585 = _5217;
          _5586 = _5218;
          _5587 = _5236;
          _5588 = _5237;
          _5589 = _5238;
          _5590 = _5587 * _4444;
          _5591 = _5588 * _4445;
          _5592 = _5589 * _4446;
          _5594 = (_5219 * _4444) * _5581;
          _5596 = (_5220 * _4445) * _5582;
          _5598 = (_5221 * _4446) * _5583;
          if (_4399) {
            _5600 = _5594;
            _5601 = _5596;
            _5602 = _5598;
            _5603 = _5590;
            _5604 = _5591;
            _5605 = _5592;
            _5606 = _5584;
            _5607 = _5585;
            _5608 = _5586;
            _5609 = _5581;
            _5610 = _5582;
            _5611 = _5583;
            if ((_123 < 1000.0f) && (_3949 == 0.0h)) {
              if (!(abs(_3442) > 0.99f)) {
                _5619 = -0.0f - _3443;
                _5621 = rsqrt(dot(float3(_5619, 0.0f, _3441), float3(_5619, 0.0f, _3441)));  // [sem: invLength]
                _5625 = (_5621 * _5619);
                _5626 = (_5621 * _3441);
              } else {
                _5625 = 1.0f;
                _5626 = 0.0f;
              }
              _5628 = -0.0f - (_3442 * _5626);
              _5631 = (_5626 * _3441) - (_5625 * _3443);
              _5632 = _5625 * _3442;
              _5634 = rsqrt(dot(float3(_5628, _5631, _5632), float3(_5628, _5631, _5632)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5642 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5625, 0.0f, _5626), float3(_4042, _4043, _4045)), dot(float3((_5634 * _5628), (_5631 * _5634), (_5634 * _5632)), float3(_4042, _4043, _4045))), 0.0f);
              _5646 = _5642.x + -0.5f;
              _5647 = _5642.y + -0.5f;
              _5648 = _5642.z + -0.5f;
              _5650 = rsqrt(dot(float3(_5646, _5647, _5648), float3(_5646, _5647, _5648)));  // [sem: invLength]
              _5654 = (_5646 * _5650) + _4334;
              _5655 = (_5647 * _5650) + _4335;
              _5656 = (_5648 * _5650) + _4336;
              _5658 = rsqrt(dot(float3(_5654, _5655, _5656), float3(_5654, _5655, _5656)));  // [sem: invLength]
              _5659 = _5654 * _5658;
              _5660 = _5655 * _5658;
              _5661 = _5656 * _5658;
              _5673 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5674 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
              _5678 = saturate(_5674 * _5674);  // [sem: expr_sat]
              _5692 = dot(float3((-0.0f - _5659), (-0.0f - _5660), (-0.0f - _5661)), float3(_4440, _4441, _4442));
              _5694 = saturate(dot(float3(_5659, _5660, _5661), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
              _5696 = saturate(1.0f - _5214);  // [sem: expr_sat]
              _5697 = _5696 * _5696;
              _5699 = (_5697 * _5697) * _5696;
              _5715 = 1.0f - ((_5215 * _5215) * 0.9999f);
              _5722 = (max((((3.1830987e-05f / (_5715 * _5715)) * (0.5f / ((((_5694 * 0.9999f) + 0.0001f) * _5692) + (_5694 * ((_5692 * 0.9999f) + 0.0001f))))) * (lerp(_5699, 1.0f, 0.08f))), 0.0f) * saturate(_5692)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5659, _5660, _5661)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5727 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5678 * _5678) * (3.0f - (_5678 * 2.0f)))) * (1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))));
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = _5608;
              _5747 = ((((_5727 * _4444) * _5609) * _5722) + _5600);
              _5748 = ((((_5727 * _4445) * _5610) * _5722) + _5601);
              _5749 = ((((_5727 * _4446) * _5611) * _5722) + _5602);
            } else {
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = _5608;
              _5747 = _5600;
              _5748 = _5601;
              _5749 = _5602;
            }
          } else {
            _5741 = _5590;
            _5742 = _5591;
            _5743 = _5592;
            _5744 = _5584;
            _5745 = _5585;
            _5746 = _5586;
            _5747 = _5594;
            _5748 = _5596;
            _5749 = _5598;
          }
        }
      }
    }
    _5756 = _5741 + _3950;
    _5757 = _5742 + _3951;
    _5758 = _5743 + _3952;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5756 += _rndx_foliageTransR;
    _5757 += _rndx_foliageTransG;
    _5758 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5761 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5761)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5761)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5756)), (half)(half(_5757)), (half)(half(_5758)), 1.0f);
    }
    _5776 = ((uint)(_4301 & 24) > (uint)23);
    if (_4373) {
      _5793 = saturate(exp2((_4368 * _4368) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5793 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1805), 1.0f);  // [sem: expr_sat]
    }
    _5808 = select(_4370, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5793) * select((_187 && _5776), (1.0f - _1805), 1.0f)));
    _5812 = min(60000.0f, (_5808 * (((_3660 * _3397) * _3665) - min(0.0f, (-0.0f - _5747)))));
    _5813 = min(60000.0f, (_5808 * (((_3661 * _3398) * _3665) - min(0.0f, (-0.0f - _5748)))));
    _5814 = min(60000.0f, (_5808 * (((_3662 * _3399) * _3665) - min(0.0f, (-0.0f - _5749)))));
    _5817 = 1.0f - _renderParams.x;
    _5824 = half((_renderParams.x * _4252) + _5817);
    _5825 = half((_renderParams.x * _4253) + _5817);
    _5826 = half((_renderParams.x * _4254) + _5817);
    if (_4370 && (_renderParams2.x == 0.0f)) {
      _5842 = (half)(exp2((half)((half)(log2(_5824)) * 0.5h)));
      _5843 = (half)(exp2((half)((half)(log2(_5825)) * 0.5h)));
      _5844 = (half)(exp2((half)((half)(log2(_5826)) * 0.5h)));
    } else {
      _5842 = _5824;
      _5843 = _5825;
      _5844 = _5826;
    }
    _5849 = select(((_4369 == 54) || ((_4301 & -5) == 33)), 0.0f, _3949);
    _5850 = float(_5842);
    _5851 = float(_5843);
    _5852 = float(_5844);
    if (_4342) {
      _5859 = saturate(((_5851 + _5850) + _5852) * 1.2f);  // [sem: expr_sat]
    } else {
      _5859 = 1.0f;  // [sem: expr_sat]
    }
    _5860 = float(_5849);
    _5866 = (0.7f / min(max(max(max(_5850, _5851), _5852), 0.01f), 0.7f)) * _5859;
    _5873 = ((_5866 * _5850) + -0.04f) * _5860;
    _5874 = ((_5866 * _5851) + -0.04f) * _5860;
    _5875 = ((_5866 * _5852) + -0.04f) * _5860;
    _5876 = _5873 + 0.04f;
    _5877 = _5874 + 0.04f;
    _5878 = _5875 + 0.04f;
    if (_4399 || (_4465 || (_4464 || ((_4301 == 33) || (_4301 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5890 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1824), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _5894 = _5890.x;
      _5895 = _5890.y;
    } else {
      _5894 = _3658;
      _5895 = _3659;
    }
    _5899 = (_5894 * _5876) + _5895;
    _5900 = (_5894 * _5877) + _5895;
    _5901 = (_5894 * _5878) + _5895;
    _5903 = (1.0f - _5894) - _5895;
    _5910 = ((0.96f - _5873) * 0.04761905f) + _5876;
    _5911 = ((0.96f - _5874) * 0.04761905f) + _5877;
    _5912 = ((0.96f - _5875) * 0.04761905f) + _5878;
    _5929 = saturate(1.0f - _3944);  // [sem: expr_sat]
    _5930 = (((_5899 * _5910) / (1.0f - (_5903 * _5910))) * _5903) * _5929;
    _5931 = (((_5900 * _5911) / (1.0f - (_5903 * _5911))) * _5903) * _5929;
    _5932 = (((_5901 * _5912) / (1.0f - (_5903 * _5912))) * _5903) * _5929;
    _5943 = float(1.0h - _5849);
    _5953 = half(((_5850 * _5943) * saturate((1.0f - _5899) - _5930)) + _5930);
    _5954 = half(((_5851 * _5943) * saturate((1.0f - _5900) - _5931)) + _5931);
    _5955 = half(((_5852 * _5943) * saturate((1.0f - _5901) - _5932)) + _5932);
    _5957 = float(_5953);
    _5958 = float(_5954);
    _5959 = float(_5955);
    if (_4301 == 65) {
      _5963 = max(1e-06f, _exposure2.x);
      _5971 = ((pow(_4458, 16.0f)) * 50.265484f) / (((_5963 * _5963) * 1e+06f) + 1.0f);
      _5988 = (((((_5957 * _5756) * _5971) - _5756) * _1773) + _5756);
      _5989 = (((((_5958 * _5757) * _5971) - _5757) * _1773) + _5757);
      _5990 = (((((_5959 * _5758) * _5971) - _5758) * _1773) + _5758);
    } else {
      _5988 = _5756;
      _5989 = _5757;
      _5990 = _5758;
    }
    _5994 = (min(65535.0f, _5744) + _3953) + (_5988 * _5957);
    _5995 = (min(65535.0f, _5745) + _3954) + (_5989 * _5958);
    _5996 = (min(65535.0f, _5746) + _3955) + (_5990 * _5959);
    _6025 = exp2((saturate(_1075) * 20.0f) + -8.0f) + -0.00390625f;
    _6026 = _6025 * select((_1072 < 0.04045f), (_1072 * 0.07739938f), exp2(log2((_1072 + 0.055f) * 0.94786733f) * 2.4f));
    _6027 = _6025 * select((_1073 < 0.04045f), (_1073 * 0.07739938f), exp2(log2((_1073 + 0.055f) * 0.94786733f) * 2.4f));
    _6028 = _6025 * select((_1074 < 0.04045f), (_1074 * 0.07739938f), exp2(log2((_1074 + 0.055f) * 0.94786733f) * 2.4f));
    _6041 = ((_6026 * 0.61312f) + (_6027 * 0.33951f)) + (_6028 * 0.04737f);
    _6042 = ((_6026 * 0.0702f) + (_6027 * 0.91636f)) + (_6028 * 0.01345f);
    _6043 = ((_6026 * 0.02062f) + (_6027 * 0.10958f)) + (_6028 * 0.8698f);
    if (_1006) {
      _6049 = (_6041 + _5994);
      _6050 = (_6042 + _5995);
      _6051 = (_6043 + _5996);
    } else {
      _6049 = _5994;
      _6050 = _5995;
      _6051 = _5996;
    }
    _6055 = _6049 + (_5812 * _5860);
    _6056 = _6050 + (_5813 * _5860);
    _6057 = _6051 + (_5814 * _5860);
    if (!(((_131 || _133) || _135) || _137)) {
      _6059 = QuadReadLaneAt(_6055, 0);
      _6060 = QuadReadLaneAt(_6056, 0);
      _6061 = QuadReadLaneAt(_6057, 0);
      _6062 = QuadReadLaneAt(_6055, 1);
      _6063 = QuadReadLaneAt(_6056, 1);
      _6064 = QuadReadLaneAt(_6057, 1);
      _6068 = QuadReadLaneAt(_6055, 2);
      _6069 = QuadReadLaneAt(_6056, 2);
      _6070 = QuadReadLaneAt(_6057, 2);
      _6074 = QuadReadLaneAt(_6055, 3);
      _6075 = QuadReadLaneAt(_6056, 3);
      _6076 = QuadReadLaneAt(_6057, 3);
      _6084 = ((((_6062 + _6059) + _6068) + _6074) * 0.25f);
      _6085 = ((((_6063 + _6060) + _6069) + _6075) * 0.25f);
      _6086 = ((((_6064 + _6061) + _6070) + _6076) * 0.25f);
    } else {
      _6084 = _6055;
      _6085 = _6056;
      _6086 = _6057;
    }
    [branch]
    if ((((int)(_103) | (int)(_101)) & 1) == 0) {
      _6091 = dot(float3(_6084, _6085, _6086), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _6084), min(60000.0f, _6085), min(60000.0f, _6086), min(60000.0f, select((_2402 != 0), (-0.0f - _6091), _6091)));
    }
    if (_5776) {
      _6112 = ((_5849 == 0.0h) && (((_5953 < 0.010002136h) && (_5954 < 0.010002136h)) && (_5955 < 0.010002136h)));
    } else {
      _6112 = false;
    }
    if ((_5776 || ((_4301 == 96) || (_4465 || ((_4301 & -4) == 64)))) || ((_123 <= 10.0f) && _4399)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5812)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5813)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5814)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3411)))))));
      _6145 = _6049;
      _6146 = _6050;
      _6147 = _6051;
    } else {
      _6145 = (_6049 + _5812);
      _6146 = (_6050 + _5813);
      _6147 = (_6051 + _5814);
    }
    if (_1006 && ((uint)((int)(_4301) + (int)(-52)) > (uint)15)) {
      _6152 = dot(float3(_6041, _6042, _6043), float3(0.212671f, 0.71516f, 0.072169f));
      _6156 = max((max(_6152, 1.0f) / max(_6152, 0.1f)), 0.0f);
      _6167 = ((_6145 - _6041) + (_6156 * _6041));
      _6168 = ((_6146 - _6042) + (_6156 * _6042));
      _6169 = ((_6147 - _6043) + (_6156 * _6043));
    } else {
      _6167 = _6145;
      _6168 = _6146;
      _6169 = _6147;
    }
    _6170 = min(60000.0f, _6167);
    _6171 = min(60000.0f, _6168);
    _6172 = min(60000.0f, _6169);
    if (!_128) {
      [branch]
      if (_6112) {
        _6177 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _6178 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _6179 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _6184 = (_6177 + _6170);
        _6185 = (_6178 + _6171);
        _6186 = (_6179 + _6172);
      } else {
        _6184 = _6170;
        _6185 = _6171;
        _6186 = _6172;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6195 = dot(float3(_6184, _6185, _6186), float3(0.212671f, 0.71516f, 0.072169f));
        _6196 = min((max(0.01f, _exposure3.w) * 4096.0f), _6195);
        _6200 = max(1e-09f, _6195);
        _6205 = ((_6196 * _6184) / _6200);
        _6206 = ((_6196 * _6185) / _6200);
        _6207 = ((_6196 * _6186) / _6200);
      } else {
        _6205 = _6184;
        _6206 = _6185;
        _6207 = _6186;
      }
      // RenoDX: >>> [Patch: FoliageFinalAO] [Version: 1.16.00]
      // Description: Applies RenoDX foliage ambient-occlusion darkening to the final direct-lit scene
      //              color for foliage stencil materials (stencil ids 12..18). Vanilla leaves the
      //              direct sun contribution on foliage almost entirely unoccluded, so dense canopies
      //              read flat and over-bright. The occlusion factor is the shader's own blended
      //              multi-tap scene-AO accumulator, and it is mixed in proportionally to how directly
      //              lit the pixel is, taken from the shadow-map colour, so already shadowed foliage is
      //              not darkened twice. Gated by FOLIAGE_AO_STRENGTH; at 0 the block does not
      //              execute, and the lerp keeps the multiplier at exactly 1.0 for fully shadowed
      //              pixels.
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_119 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1751), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6205 *= _rndx_ao;
        _6206 *= _rndx_ao;
        _6207 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_6205, _6206, _6207, 1.0f);
    }
  }
}
