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
  float _2892;
  float _2911;
  float _2915;
  half _2942;
  half _2945;
  half _2946;
  float _3051;
  float _3052;
  float _3087;
  float _3105;
  float _3207;
  int _3208;
  int _3209;
  float _3210;
  float _3211;
  float _3212;
  float _3213;
  float _3367;
  float _3368;
  float _3369;
  float _3370;
  float _3435;
  float _3448;
  float _3449;
  float _3450;
  float _3504;
  float _3505;
  float _3569;
  float _3570;
  float _3571;
  float _3640;
  float _3641;
  float _3642;
  float _3657;
  float _3658;
  float _3659;
  float _3660;
  float _3661;
  bool _3723;
  bool _3724;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  float _3831;
  float _3834;
  float _3835;
  float _3836;
  float _3837;
  float _3872;
  float _3873;
  float _3874;
  float _3889;
  float _3890;
  float _3891;
  float _3892;
  float _3921;
  float _3922;
  float _3923;
  float _3924;
  float _3925;
  half _3932;
  half _3933;
  half _3934;
  half _3935;
  half _3936;
  float _3937;
  float _3943;
  half _3944;
  half _3945;
  half _3946;
  half _3947;
  half _3948;
  float _3949;
  float _3950;
  float _3951;
  float _3952;
  float _3953;
  float _3954;
  half _3995;
  half _3996;
  half _3997;
  float _4012;
  float _4013;
  float _4014;
  float _4034;
  float _4099;
  float _4197;
  float _4198;
  float _4199;
  bool _4259;
  bool _4279;
  bool _4281;
  bool _4282;
  float _4299;
  int _4300;
  float _4301;
  float _4302;
  float _4303;
  float _4304;
  float _4348;
  float _4385;
  float _4392;
  float _4393;
  float _4394;
  bool _4418;
  bool _4421;
  bool _4422;
  float _4439;
  float _4440;
  float _4441;
  float _4482;
  float _4749;
  float _4750;
  float _4751;
  float _4752;
  float _4753;
  float _4754;
  float _4755;
  float _4756;
  float _4757;
  float _4929;
  float _4930;
  float _4931;
  float _4932;
  float _4933;
  float _4934;
  float _4935;
  float _4936;
  float _4937;
  float _5027;
  float _5028;
  float _5029;
  float _5068;
  float _5069;
  float _5070;
  float _5073;
  float _5074;
  float _5075;
  float _5103;
  float _5104;
  float _5105;
  float _5106;
  float _5107;
  float _5108;
  float _5174;
  float _5175;
  float _5176;
  float _5177;
  float _5178;
  float _5179;
  float _5180;
  float _5181;
  float _5213;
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
  float _5235;
  float _5236;
  float _5237;
  float _5554;
  float _5580;
  float _5581;
  float _5582;
  float _5583;
  float _5584;
  float _5585;
  float _5586;
  float _5587;
  float _5588;
  float _5599;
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
  float _5624;
  float _5625;
  float _5740;
  float _5741;
  float _5742;
  float _5743;
  float _5744;
  float _5745;
  float _5746;
  float _5747;
  float _5748;
  float _5792;
  half _5841;
  half _5842;
  half _5843;
  float _5858;
  float _5893;
  float _5894;
  float _5987;
  float _5988;
  float _5989;
  float _6048;
  float _6049;
  float _6050;
  float _6083;
  float _6084;
  float _6085;
  bool _6111;
  float _6144;
  float _6145;
  float _6146;
  float _6166;
  float _6167;
  float _6168;
  float _6183;
  float _6184;
  float _6185;
  float _6204;
  float _6205;
  float _6206;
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
  float _2833;
  float _2834;
  int _2843;
  bool _2846;
  float _2848;
  float _2852;
  float _2857;
  float _2883;
  float _2894;
  float _2900;
  float _2921;
  float _2925;
  half _2931;
  half _2937;
  float _2947;
  float _2948;
  float _2949;
  float _2962;
  float _2963;
  float _2964;
  float _2965;
  float _3005;
  float _3010;
  float _3011;
  float _3012;
  float _3013;
  float _3014;
  float _3022;
  float _3024;
  float _3039;
  bool _3041;
  float _3064;
  float _3067;
  float _3068;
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
  float _3332;
  float _3339;
  float _3346;
  float _3371;
  float _3372;
  float _3373;
  float _3386;
  float _3396;
  float _3397;
  float _3398;
  float _3410;
  float _3415;
  bool _3416;
  int _3418;
  bool _3438;
  float _3439;
  float _3440;
  float _3441;
  float _3442;
  float _3452;
  float _3453;
  float _3454;
  bool _3456;
  float _3457;
  float _3458;
  float _3459;
  float2 _3474;
  float2 _3480;
  float _3487;
  float _3488;
  float _3490;
  float _3498;
  float _3500;
  float _3507;
  float _3510;
  float _3511;
  float _3513;
  float _3521;
  float _3522;
  float _3523;
  float4 _3528;
  float _3532;
  float _3533;
  float _3534;
  float _3536;
  float _3540;
  float _3541;
  float _3542;
  float _3544;
  float2 _3557;
  float _3564;
  float _3577;
  float2 _3582;
  float2 _3587;
  float _3591;
  float _3593;
  float _3610;
  float _3614;
  float _3615;
  float _3616;
  float _3623;
  float2 _3647;
  float _3664;
  float _3671;
  float _3672;
  float _3673;
  float _3694;
  float4 _3704;
  bool _3734;
  float4 _3756;
  float _3772;
  float _3775;
  float _3788;
  float _3789;
  float _3790;
  float _3795;
  float _3800;
  float _3811;
  float _3829;
  float _3841;
  bool _3842;
  float _3845;
  float _3893;
  float _3894;
  float _3895;
  float _3900;
  float _3903;
  float _3910;
  float _3911;
  half4 _3956;
  float _3961;
  float _3962;
  float _3963;
  uint _3967;
  float _3983;
  float _3984;
  float _3985;
  float _3987;
  bool _4000;
  float _4041;
  float _4042;
  float _4043;
  float _4044;
  float _4050;
  float _4055;
  float _4061;
  float _4069;
  float _4076;
  float2 _4104;
  float _4126;
  float _4144;
  float _4145;
  float _4146;
  float _4162;
  float _4170;
  float _4182;
  float _4185;
  float _4191;
  float _4219;
  float _4221;
  float _4228;
  float _4229;
  float _4230;
  float _4231;
  float _4251;
  float _4252;
  float _4253;
  float _4261;
  float _4262;
  bool _4265;
  bool _4268;
  bool _4276;
  float _4283;
  float _4284;
  float _4285;
  uint16_t _4287;
  float _4309;
  float _4310;
  float _4311;
  float _4312;
  float _4323;
  float _4328;
  float _4329;
  float _4330;
  float _4332;
  float _4333;
  float _4334;
  float _4335;
  bool _4338;
  float _4340;
  bool _4341;
  float _4354;
  float _4364;
  float _4365;
  float _4366;
  float _4367;
  int _4368;
  bool _4369;
  bool _4372;
  float _4386;
  float _4395;
  float _4396;
  bool _4398;
  float _4400;
  float _4401;
  float _4402;
  float _4427;
  float _4442;
  float _4443;
  float _4444;
  float _4445;
  float _4446;
  float _4447;
  float _4448;
  float _4450;
  float _4451;
  float _4452;
  float _4453;
  float _4454;
  float _4455;
  float _4457;
  float _4459;
  float _4460;
  float _4462;
  bool _4463;
  bool _4464;
  bool _4465;
  float _4496;
  float _4500;
  float4 _4505;
  float _4509;
  float _4510;
  float _4511;
  float _4512;
  float _4523;
  float _4524;
  float _4530;
  float _4534;
  float _4535;
  float _4536;
  float _4540;
  float _4541;
  float _4542;
  float _4549;
  float _4553;
  float _4560;
  float _4561;
  float _4562;
  float _4563;
  float _4564;
  float _4565;
  float _4567;
  float _4581;
  float _4582;
  float _4589;
  float _4598;
  float _4603;
  float _4609;
  float _4610;
  float _4614;
  float _4615;
  float _4620;
  float _4621;
  float _4622;
  float _4623;
  float _4635;
  float _4639;
  float _4649;
  float _4650;
  float _4654;
  float _4656;
  float _4657;
  float _4670;
  float _4677;
  float _4678;
  float _4688;
  float _4699;
  float _4704;
  float _4723;
  float _4725;
  float _4727;
  float _4729;
  float _4736;
  float _4737;
  float _4738;
  float _4745;
  float _4746;
  float _4747;
  bool _4759;
  bool _4760;
  bool _4761;
  float _4776;
  float _4782;
  float _4783;
  float _4784;
  float _4785;
  float _4786;
  float _4787;
  float _4788;
  float _4795;
  float _4808;
  float _4811;
  float _4812;
  float _4814;
  float _4817;
  float _4818;
  float _4819;
  float _4823;
  float _4824;
  float _4825;
  float _4826;
  float _4827;
  float _4828;
  float _4840;
  float _4844;
  float _4848;
  float _4849;
  float _4850;
  float _4851;
  float _4863;
  float _4867;
  float _4883;
  float _4888;
  float _4889;
  float _4899;
  float _4924;
  float _4940;
  float _4941;
  float _4942;
  float _4943;
  float _4946;
  float _4947;
  float _4948;
  float _4953;
  float _4954;
  float _4981;
  float _4984;
  float _4985;
  float _4987;
  float _4990;
  float _4991;
  float _4995;
  float _4996;
  float _4997;
  float _4999;
  float _5000;
  float _5012;
  float _5016;
  float _5037;
  float _5049;
  float _5053;
  float _5060;
  float _5080;
  float _5089;
  float _5111;
  float _5115;
  float _5116;
  float _5117;
  float _5118;
  float _5119;
  float _5120;
  float _5122;
  float _5123;
  float _5124;
  float _5125;
  float _5126;
  float _5127;
  float _5128;
  float _5130;
  float _5132;
  float _5134;
  float _5145;
  float _5148;
  float _5203;
  float _5204;
  float _5205;
  float _5227;
  float _5239;
  float _5243;
  float _5244;
  float _5246;
  float _5251;
  float _5259;
  float _5265;
  float _5267;
  float _5272;
  float _5287;
  float _5297;
  float _5300;
  float _5302;
  float _5318;
  float _5319;
  float _5320;
  float _5327;
  float2 _5336;
  float2 _5339;
  float2 _5342;
  float _5351;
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
  float _5378;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5383;
  float _5391;
  float _5392;
  float _5393;
  float _5394;
  float _5396;
  float _5397;
  float _5398;
  float _5399;
  float _5400;
  float _5401;
  float _5405;
  float _5406;
  float _5416;
  float _5439;
  float _5443;
  float _5447;
  float _5465;
  float _5472;
  float _5473;
  float _5474;
  float _5478;
  float _5485;
  float _5492;
  float _5502;
  float _5523;
  float _5555;
  float _5565;
  float _5589;
  float _5590;
  float _5591;
  float _5593;
  float _5595;
  float _5597;
  float _5618;
  float _5620;
  float _5627;
  float _5630;
  float _5631;
  float _5633;
  float4 _5641;
  float _5645;
  float _5646;
  float _5647;
  float _5649;
  float _5653;
  float _5654;
  float _5655;
  float _5657;
  float _5658;
  float _5659;
  float _5660;
  float _5672;
  float _5673;
  float _5676;
  float _5677;
  float _5691;
  float _5693;
  float _5695;
  float _5696;
  float _5698;
  float _5714;
  float _5721;
  float _5726;
  float _5755;
  float _5756;
  float _5757;
  uint _5760;
  bool _5775;
  float _5807;
  float _5811;
  float _5812;
  float _5813;
  float _5816;
  half _5823;
  half _5824;
  half _5825;
  half _5848;
  float _5849;
  float _5850;
  float _5851;
  float _5859;
  float _5865;
  float _5872;
  float _5873;
  float _5874;
  float _5875;
  float _5876;
  float _5877;
  float2 _5889;
  float _5898;
  float _5899;
  float _5900;
  float _5902;
  float _5909;
  float _5910;
  float _5911;
  float _5928;
  float _5929;
  float _5930;
  float _5931;
  float _5942;
  half _5952;
  half _5953;
  half _5954;
  float _5956;
  float _5957;
  float _5958;
  float _5962;
  float _5970;
  float _5993;
  float _5994;
  float _5995;
  float _6024;
  float _6025;
  float _6026;
  float _6027;
  float _6040;
  float _6041;
  float _6042;
  float _6054;
  float _6055;
  float _6056;
  float _6058;
  float _6059;
  float _6060;
  float _6061;
  float _6062;
  float _6063;
  float _6067;
  float _6068;
  float _6069;
  float _6073;
  float _6074;
  float _6075;
  float _6090;
  float _6151;
  float _6155;
  float _6169;
  float _6170;
  float _6171;
  float _6176;
  float _6177;
  float _6178;
  float _6194;
  float _6195;
  float _6199;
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
    _2833 = ((mad((_projToPrevProj[0].w), _2798, mad((_projToPrevProj[0].z), _2794, mad((_projToPrevProj[0].y), _2790, ((_projToPrevProj[0].x) * _2786)))) / _2828) - (_2786 / _2798)) - _1896;
    _2834 = ((mad((_projToPrevProj[1].w), _2798, mad((_projToPrevProj[1].z), _2794, mad((_projToPrevProj[1].y), _2790, ((_projToPrevProj[1].x) * _2786)))) / _2828) - (_2790 / _2798)) - _1897;
    _2843 = _2712 & -2;
    _2846 = (_2712 == 29);
    _2848 = select((_2846 || ((_2843 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2651);
    _2852 = float(_2711);
    _2857 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2883 = saturate(saturate(1.0f - (((_2852 * _123) / max(0.001f, _1824)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2857 * 0.075f)) + max(0.02f, _2742)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2852) * 0.75f)));
    if (_2712 == 64) {
      _2892 = ((saturate(_123 * 0.25f) * (_2883 + -0.39990234f)) + 0.39990234f);
    } else {
      _2892 = _2883;
    }
    _2894 = (_2857 * 16.0f) + 16.0f;
    _2900 = select((_2857 > 1.0f), 0.0f, saturate((1.0f / _2894) * (_123 - _2894)));
    if (_2712 == 105) {
      _2911 = 1.0f;
      _2915 = select((_2712 == 65), 0.0f, _2911);
    } else {
      if (!((uint)(_2712 & 24) > (uint)23)) {
        _2911 = select((_2712 == 107), 1.0f, ((_2900 + _2892) - (_2900 * _2892)));
        _2915 = select((_2712 == 65), 0.0f, _2911);
      } else {
        _2915 = 0.0f;
      }
    }
    _2921 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2925 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2915) * _2921)) * saturate(sqrt((_2834 * _2834) + (_2833 * _2833)));
    if ((uint)_2712 > (uint)51) {
      if ((uint)_2712 < (uint)68) {
        if (_2712 == 66) {
          _2942 = (half)(max(0.099975586h, _1807));
          _2945 = _2942;
          _2946 = (half)(max(0.89990234h, _1807));
        } else {
          _2937 = max(0.099975586h, _1807);
          if ((_2712 == 53) || (_2843 == 66)) {
            _2942 = _2937;
            _2945 = _2942;
            _2946 = (half)(max(0.89990234h, _1807));
          } else {
            _2945 = _2937;
            _2946 = _2937;
          }
        }
      } else {
        _2931 = max(0.099975586h, _1807);
        _2945 = _2931;
        _2946 = _2931;
      }
    } else {
      _2937 = max(0.099975586h, _1807);
      if ((_2712 == 53) || (_2843 == 66)) {
        _2942 = _2937;
        _2945 = _2942;
        _2946 = (half)(max(0.89990234h, _1807));
      } else {
        _2945 = _2937;
        _2946 = _2937;
      }
    }
    _2947 = float(_2946);
    _2948 = _2947 * _2947;
    _2949 = _2948 * _2948;
    _2962 = (((_2949 * _2316) - _2316) * _2316) + 1.0f;
    _2963 = (((_2949 * _2340) - _2340) * _2340) + 1.0f;
    _2964 = (((_2949 * _2292) - _2292) * _2292) + 1.0f;
    _2965 = (((_2949 * _2268) - _2268) * _2268) + 1.0f;
    _3005 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2420, _2413, 0))).x) * saturate(_2370)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1921, _2413, 0))).x) * saturate(_2368))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2420, _1922, 0))).x) * saturate(_2372))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1921, _1922, 0))).x) * saturate(_2374));
    _3010 = saturate(select(_2846, 1.0f, saturate((_2949 / (_2962 * _2962)) * _2316)) * _2368);  // [sem: expr_sat]
    _3011 = saturate(select(_2846, 1.0f, saturate((_2949 / (_2963 * _2963)) * _2340)) * _2370);  // [sem: expr_sat]
    _3012 = saturate(select(_2846, 1.0f, saturate((_2949 / (_2964 * _2964)) * _2292)) * _2372);  // [sem: expr_sat]
    _3013 = saturate(select(_2846, 1.0f, saturate((_2949 / (_2965 * _2965)) * _2268)) * _2374);  // [sem: expr_sat]
    _3014 = float(_2945);
    _3022 = exp2(log2(saturate(max(((1.0f - _3014) * 0.75f), (1.0f - _1824)))) * 0.1f);
    _3024 = (_3014 * _3014) + 1.001f;
    _3039 = select(_2846, 1.0f, saturate(((_2463 * _2463) * _2475) * exp2((log2(_3014) * 0.5f) * (((_2925 * 25.0f) * ((_3022 + _3024) / (_3024 - _3022))) + 1.0f))));
    _3041 = ((uint)((int)((uint)((uint)(_2712)) + (uint)(-12))) < (uint)9);
    if (_2657 || _3041) {
      _3051 = ((saturate(_123 * 0.005f) * (_3039 + -1.0f)) + 1.0f);
      _3052 = max(0.25f, _3005);
    } else {
      _3051 = _3039;
      _3052 = _3005;
    }
    _3064 = mad((_projToPrevProj[3].z), _114.x, mad((_projToPrevProj[3].y), _1010, ((_projToPrevProj[3].x) * _1008))) + (_projToPrevProj[3].w);
    _3067 = ((mad((_projToPrevProj[0].z), _114.x, mad((_projToPrevProj[0].y), _1010, ((_projToPrevProj[0].x) * _1008))) + (_projToPrevProj[0].w)) / _3064) - _1008;
    _3068 = ((mad((_projToPrevProj[1].z), _114.x, mad((_projToPrevProj[1].y), _1010, ((_projToPrevProj[1].x) * _1008))) + (_projToPrevProj[1].w)) / _3064) - _1010;
    _3069 = _1896 - _3067;
    _3070 = _1897 - _3068;
    _3072 = ((uint)((int)((uint)((uint)(_2712)) + (uint)(-52))) < (uint)16);
    if (_3072 || (_1846 && (!(_2657 || _3041)))) {
      _3087 = (31.0f - (saturate(sqrt((_3070 * _3070) + (_3069 * _3069)) * 500.0f) * 24.0f));
    } else {
      _3087 = 63.0f;
    }
    if (_renderParams.z > 0.0f) {
      _3105 = saturate((_2925 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _3105 = 0.0f;  // [sem: expr_sat]
    }
    _3106 = max(max(saturate(_2412), min(0.875f, saturate(max(0.0f, (1.0f / (max(select(_3072, 3.0f, 0.0f), ((_3052 * _3051) * _3087)) + 1.0f)))))), _3105);
    _3108 = ((uint)(_2712 & 24) > (uint)23);
    [branch]
    if (_3108) {
      _3119 = (_bufferSizeAndInvSize.x * ((_3067 * 0.5f) + _111)) + -0.5f;
      _3120 = (_bufferSizeAndInvSize.y * (_112 - (_3068 * 0.5f))) + -0.5f;
      _3123 = (int)(floor(_3119));
      _3124 = (int)(floor(_3120));
      _3125 = (float)((int)(_3123));
      _3126 = (float)((int)(_3124));
      [branch]
      if (_2846) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3136 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3125 + 0.5f) * _bufferSizeAndInvSize.z), ((_3126 + 0.5f) * _bufferSizeAndInvSize.w)));
        _3143 = mad(_3136.w, 16777216, mad(_3136.z, 65536, mad(_3136.y, 256, _3136.x)));
        _3172 = saturate(((float)((bool)(((uint)(_3143 & 24) > (uint)23) && ((_3143 & 127) != 24)))) * _3010);  // [sem: expr_sat]
        _3173 = saturate(((float)((bool)(((uint)(_3143 & 6144) > (uint)5888) && ((_3143 & 32512) != 6144)))) * _3011);  // [sem: expr_sat]
        // [sem: expr_sat]
        _3174 = saturate(((float)((bool)(((uint)(_3143 & 1572864) > (uint)1507328) && ((_3143 & 8323072) != 1572864)))) * _3012);
        // [sem: expr_sat]
        _3175 = saturate(((float)((bool)(((uint)(_3143 & 402653184) > (uint)385875968) && ((_3143 & 2130706432) != 402653184)))) * _3013);
        _3207 = max(saturate(min(max(((_1808 / ((_632 * 0.005f) + 1.0f)) + (_2925 * 500.0f)), 0.03125f), 0.5f) + _3106), saturate(1.0f - dot(float4(_3172, _3173, _3174, _3175), float4(1.0f, 1.0f, 1.0f, 1.0f))));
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
        _3207 = (saturate((sqrt((_3068 * _3068) + (_3067 * _3067)) * 50.0f) + 0.125f) * 0.875f);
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
      _3210 = _3010;
      _3211 = _3011;
      _3212 = _3012;
      _3213 = _3013;
    }
    _3214 = (_2852 > 0.2f);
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
    _3318 = 1.0f / max(((_2921 * 0.000999f) + 1e-06f), dot(float4(_3230, _3250, _3273, _3296), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3320 = -0.0f - (min(0.0f, (-0.0f - ((((_3230 * float(_3217.x)) + (_3250 * float(_3237.x))) + (_3273 * float(_3260.x))) + (_3296 * float(_3283.x))))) * _3318);
    _3322 = -0.0f - (min(0.0f, (-0.0f - ((((_3230 * float(_3217.y)) + (_3250 * float(_3237.y))) + (_3273 * float(_3260.y))) + (_3296 * float(_3283.y))))) * _3318);
    _3324 = -0.0f - (min(0.0f, (-0.0f - ((((_3230 * float(_3217.z)) + (_3250 * float(_3237.z))) + (_3273 * float(_3260.z))) + (_3296 * float(_3283.z))))) * _3318);
    _3325 = _3318 * min(0.0f, (-0.0f - ((((_3230 * abs(float(_3217.w))) + (_3250 * abs(float(_3237.w)))) + (_3273 * abs(float(_3260.w)))) + (_3296 * abs(float(_3283.w))))));
    _3332 = max(_3207, saturate(max(0.0f, saturate(((1.0f - _2651) - _2656) * 2.0f))));
    if ((_2712 != 53) && ((_2843 != 66) && (_renderParams.y == 0.0f))) {
      _3339 = dot(float3(_3320, _3322, _3324), float3(0.212671f, 0.71516f, 0.072169f));
      _3346 = ((min(_3339, _2478.z) / max(1e-09f, _3339)) * _2483) + saturate(1.0f - _2483);
      // [sem: expr_sat]
      _3367 = saturate(((_2483 * 0.5f) * saturate((((_2742 * 1000.0f) * _2925) * ((float(1.0h / ((half)(8.0h - ((half)(_1807 * 7.0h))))) * _2478.z) - _3339)) / max(1e-06f, _2478.z))) + _3332);
      _3368 = (_3346 * _3320);
      _3369 = (_3346 * _3322);
      _3370 = (_3346 * _3324);
    } else {
      _3367 = _3332;  // [sem: expr_sat]
      _3368 = _3320;
      _3369 = _3322;
      _3370 = _3324;
    }
    _3371 = _3368 * _exposure4.y;
    _3372 = _3369 * _exposure4.y;
    _3373 = _3370 * _exposure4.y;
    _3386 = ((max(0.001f, _2656) + _3325) * _3367) - _3325;
    _3396 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2848 * ((((_969.x * _906) + (_962.x * _905)) + (_979.x * _907)) + (_989.x * _908))) - _3371) * _3367) + _3371))));
    _3397 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2848 * ((((_969.y * _906) + (_962.y * _905)) + (_979.y * _907)) + (_989.y * _908))) - _3372) * _3367) + _3372))));
    _3398 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2848 * ((((_969.z * _906) + (_962.z * _905)) + (_979.z * _907)) + (_989.z * _908))) - _3373) * _3367) + _3373))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_3396)), (half)(half(_3397)), (half)(half(_3398)), (half)(half(select(_3214, (-0.0f - _3386), _3386))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_3052 * 0.984375f) + 0.015625f);
    _3410 = select(_3108, 0.0f, _3386);
    _3415 = float(half(lerp(_3410, 1.0f, _2742)));
    _3416 = (_2843 == 64);
    _3418 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_3416)) & _3418) == 0) {
      _3435 = saturate(exp2((_3415 * _3415) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3435 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1073), 1.0f);  // [sem: expr_sat]
    }
    _3438 = (_cavityParams.x == 0.0f);
    _3439 = select(_3438, 1.0f, _3435);
    _3440 = float(_206);
    _3441 = float(_207);
    _3442 = float(_208);
    if (_3416) {
      _3448 = (_3439 * _2648);
      _3449 = (_3439 * _2649);
      _3450 = (_3439 * _2650);
    } else {
      _3448 = _2648;
      _3449 = _2649;
      _3450 = _2650;
    }
    _3452 = _2622 * 0.875f;
    _3453 = _2623 * 0.875f;
    _3454 = _2624 * 0.875f;
    if (!(_2712 == 37)) {
      _3456 = (_2712 == 55);
      _3457 = select(_3456, _3452, _3448);
      _3458 = select(_3456, _3453, _3449);
      _3459 = select(_3456, _3454, _3450);
      if ((_2712 == 53) || (_2843 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3474 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1699, _1700, _1701), float3(_1052, _1053, _1054)))))), (1.0f - max(0.75f, (_3415 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3480 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3415)), 0.0f);
        _3487 = ((_3480.x - _3474.x) * _1697) + _3474.x;
        _3488 = ((_3480.y - _3474.y) * _1697) + _3474.y;
        _3490 = (_3487 * 0.01f) + _3488;
        _3657 = _3487;
        _3658 = _3488;
        _3659 = _3490;
        _3660 = _3490;
        _3661 = _3490;
      } else {
        if ((uint)((int)((uint)((uint)(_2712)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3441) > 0.99f)) {
            _3498 = -0.0f - _3442;
            _3500 = rsqrt(dot(float3(_3498, 0.0f, _3440), float3(_3498, 0.0f, _3440)));  // [sem: invLength]
            _3504 = (_3500 * _3498);
            _3505 = (_3500 * _3440);
          } else {
            _3504 = 1.0f;
            _3505 = 0.0f;
          }
          _3507 = -0.0f - (_3441 * _3505);
          _3510 = (_3505 * _3440) - (_3504 * _3442);
          _3511 = _3504 * _3441;
          _3513 = rsqrt(dot(float3(_3507, _3510, _3511), float3(_3507, _3510, _3511)));  // [sem: invLength]
          _3521 = _viewPos.x + _1047;
          _3522 = _viewPos.y + _1048;
          _3523 = _viewPos.z + _1049;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3528 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3504, 0.0f, _3505), float3(_3521, _3522, _3523)), dot(float3((_3513 * _3507), (_3510 * _3513), (_3513 * _3511)), float3(_3521, _3522, _3523))), 0.0f);
          _3532 = _3528.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3533 = _3528.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3534 = _3528.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3536 = rsqrt(dot(float3(_3532, _3533, _3534), float3(_3532, _3533, _3534)));  // [sem: invLength]
          _3540 = (_3532 * _3536) + _714;
          _3541 = (_3533 * _3536) + _715;
          _3542 = (_3534 * _3536) + _716;
          _3544 = rsqrt(dot(float3(_3540, _3541, _3542), float3(_3540, _3541, _3542)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3557 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3415)), 0.0f);
          _3564 = _3557.y + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3((_3540 * _3544), (_3541 * _3544), (_3542 * _3544))))) * 512.0f) * 20.0f);
          _3657 = _3557.x;
          _3658 = _3557.y;
          _3659 = (_3564 + (_3557.x * _3457));
          _3660 = (_3564 + (_3557.x * _3458));
          _3661 = (_3564 + (_3557.x * _3459));
        } else {
          _3569 = _3457;
          _3570 = _3458;
          _3571 = _3459;
          if (_3416) {
            if (_2712 == 65) {
              _3640 = _3569;
              _3641 = _3570;
              _3642 = _3571;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3647 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3415)), 0.0f);
              _3657 = _3647.x;
              _3658 = _3647.y;
              _3659 = ((_3647.x * _3640) + _3647.y);
              _3660 = ((_3647.x * _3641) + _3647.y);
              _3661 = ((_3647.x * _3642) + _3647.y);
            } else {
              _3577 = min(0.99f, _1824);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3582 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3577, saturate(1.0f - (_3415 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3587 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3577, saturate(1.0f - (_3415 * 0.47998047f))), 0.0f);
              _3591 = (_3587.x + _3582.x) * 0.5f;
              _3593 = (_3587.y + _3582.y) * 0.5f;
              _3657 = _3591;
              _3658 = _3593;
              _3659 = ((_3591 * _3569) + _3593);
              _3660 = ((_3591 * _3570) + _3593);
              _3661 = ((_3591 * _3571) + _3593);
            }
          } else {
            if ((_2712 == 33) || (_2712 == 54)) {
              _3610 = max(dot(float3(_2622, _2623, _2624), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3614 = sqrt(_2622) - _3610;
              _3615 = sqrt(_2623) - _3610;
              _3616 = sqrt(_2624) - _3610;
              _3623 = saturate(1.0f - (pow(_1824, 4.0f)));  // [sem: expr_sat]
              _3640 = ((((_3614 * _2713) + _3610) + (_3623 * (_3614 * (_2715 - _2713)))) * _2714);
              _3641 = ((((_3615 * _2713) + _3610) + ((_3615 * (_2715 - _2713)) * _3623)) * _2714);
              _3642 = ((((_3616 * _2713) + _3610) + ((_3616 * (_2715 - _2713)) * _3623)) * _2714);
            } else {
              _3640 = _3569;
              _3641 = _3570;
              _3642 = _3571;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3647 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3415)), 0.0f);
            _3657 = _3647.x;
            _3658 = _3647.y;
            _3659 = ((_3647.x * _3640) + _3647.y);
            _3660 = ((_3647.x * _3641) + _3647.y);
            _3661 = ((_3647.x * _3642) + _3647.y);
          }
        }
      }
    } else {
      _3569 = _3452;
      _3570 = _3453;
      _3571 = _3454;
      if (_3416) {
        if (_2712 == 65) {
          _3640 = _3569;
          _3641 = _3570;
          _3642 = _3571;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3647 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3415)), 0.0f);
          _3657 = _3647.x;
          _3658 = _3647.y;
          _3659 = ((_3647.x * _3640) + _3647.y);
          _3660 = ((_3647.x * _3641) + _3647.y);
          _3661 = ((_3647.x * _3642) + _3647.y);
        } else {
          _3577 = min(0.99f, _1824);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3582 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3577, saturate(1.0f - (_3415 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3587 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3577, saturate(1.0f - (_3415 * 0.47998047f))), 0.0f);
          _3591 = (_3587.x + _3582.x) * 0.5f;
          _3593 = (_3587.y + _3582.y) * 0.5f;
          _3657 = _3591;
          _3658 = _3593;
          _3659 = ((_3591 * _3569) + _3593);
          _3660 = ((_3591 * _3570) + _3593);
          _3661 = ((_3591 * _3571) + _3593);
        }
      } else {
        if ((_2712 == 33) || (_2712 == 54)) {
          _3610 = max(dot(float3(_2622, _2623, _2624), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3614 = sqrt(_2622) - _3610;
          _3615 = sqrt(_2623) - _3610;
          _3616 = sqrt(_2624) - _3610;
          _3623 = saturate(1.0f - (pow(_1824, 4.0f)));  // [sem: expr_sat]
          _3640 = ((((_3614 * _2713) + _3610) + (_3623 * (_3614 * (_2715 - _2713)))) * _2714);
          _3641 = ((((_3615 * _2713) + _3610) + ((_3615 * (_2715 - _2713)) * _3623)) * _2714);
          _3642 = ((((_3616 * _2713) + _3610) + ((_3616 * (_2715 - _2713)) * _3623)) * _2714);
        } else {
          _3640 = _3569;
          _3641 = _3570;
          _3642 = _3571;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3647 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1824), (1.0f - _3415)), 0.0f);
        _3657 = _3647.x;
        _3658 = _3647.y;
        _3659 = ((_3647.x * _3640) + _3647.y);
        _3660 = ((_3647.x * _3641) + _3647.y);
        _3661 = ((_3647.x * _3642) + _3647.y);
      }
    }
    _3664 = select((_3416 || _3108), 1.0f, _3439) * _2545;
    _3671 = _2613 * _2545;
    _3672 = _2614 * _2545;
    _3673 = _2615 * _2545;
    if (_2044 || _1776) {
      _3932 = _1806;
      _3933 = _1807;
      _3934 = _1809;
      _3935 = _1810;
      _3936 = _1811;
      _3937 = _3410;
      if (_1815) {
        _3943 = _3937;
        _3944 = _3934;
        _3945 = _3935;
        _3946 = _3936;
        _3947 = _3933;
        _3948 = _3932;
        _3949 = 0.0f;
        _3950 = 0.0f;
        _3951 = 0.0f;
        _3952 = (_3671 * _1706);
        _3953 = (_3672 * _1707);
        _3954 = (_3673 * _1708);
      } else {
        _3943 = _3937;
        _3944 = _3934;
        _3945 = _3935;
        _3946 = _3936;
        _3947 = _3933;
        _3948 = _3932;
        _3949 = _3671;
        _3950 = _3672;
        _3951 = _3673;
        _3952 = 0.0f;
        _3953 = 0.0f;
        _3954 = 0.0f;
      }
    } else {
      if (!((_1702 == 6) || ((_1812 == 106) || (((uint)((int)(_1702) + (int)(-27)) < (uint)2) || ((_1702 == 105) || (_1702 == 26)))))) {
        if (!(_1702 == 7)) {
          _3694 = exp2(log2(_3410) * (saturate(_123 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3704 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_3688;
          if ((_1702 == 15) || ((_1812 == 12) || ((_1702 & -4) == 16))) {
            _3723 = false;
            _3724 = true;
            __branch_chain_3688 = true;
          } else {
            if (!((uint)_1702 > (uint)10)) {
              _3723 = true;
              _3724 = false;
              __branch_chain_3688 = true;
            } else {
              if ((uint)_1702 < (uint)20) {
                _3723 = false;
                _3724 = false;
                __branch_chain_3688 = true;
              } else {
                if (!(_1702 == 97)) {
                  _3723 = (_1702 != 107);
                  _3724 = false;
                  __branch_chain_3688 = true;
                } else {
                  _3921 = _2632;
                  _3922 = _2742;
                  _3923 = _2622;
                  _3924 = _2623;
                  _3925 = _2624;
                  __branch_chain_3688 = false;
                }
              }
            }
          }
          if (__branch_chain_3688) {
            if (_3704.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3704.y < 1.0f) {
                  _3734 = (_1702 == 36);
                  if (!_3734) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3756 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1047) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1049) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3762 = _3756.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3763 = _3756.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3764 = _3756.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3765 = _3756.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3762 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3763 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3764 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3765 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3772 = 1.0f - saturate(((_viewPos.y + _1048) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3772 <= 0.0f)) {
                    _3775 = saturate(_3694);  // [sem: _3694_sat]
                    _3788 = ((_3763 * 0.33951f) + (_3762 * 0.61312f)) + (_3764 * 0.04737f);
                    _3789 = ((_3763 * 0.91636f) + (_3762 * 0.0702f)) + (_3764 * 0.01345f);
                    _3790 = ((_3763 * 0.10958f) + (_3762 * 0.02062f)) + (_3764 * 0.8698f);
                    _3795 = select(_3724, 1.0f, ((float)((bool)(saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3800 = 1.0f - _3704.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3734) {
                        _3831 = ((((_3800 * 10.0f) * _3765) * _3772) * _3775);
                        _3834 = _3788;
                        _3835 = _3789;
                        _3836 = _3790;
                        _3837 = saturate(_3831);  // [sem: _3831_sat]
                      } else {
                        _3811 = saturate(_3765 + -0.5f);  // [sem: expr_sat]
                        _3834 = _3788;
                        _3835 = _3789;
                        _3836 = _3790;
                        // [sem: _3831_sat]
                        _3837 = ((((_3811 * 2.0f) * max((_3795 * _3704.x), min((_3775 * ((_3704.x * 7.0f) + 3.0f)), (_3811 * 40.0f)))) + (((_3800 * 10.0f) * _3775) * saturate((0.5f - _3765) * 2.0f))) * _3772);
                      }
                    } else {
                      _3829 = ((_3772 * _3765) * _3704.x) * _3795;
                      if (_3734) {
                        _3831 = _3829;
                        _3834 = _3788;
                        _3835 = _3789;
                        _3836 = _3790;
                        _3837 = saturate(_3831);  // [sem: _3831_sat]
                      } else {
                        _3834 = _3788;
                        _3835 = _3789;
                        _3836 = _3790;
                        _3837 = _3829;  // [sem: _3831_sat]
                      }
                    }
                  } else {
                    _3834 = 0.0f;
                    _3835 = 0.0f;
                    _3836 = 0.0f;
                    _3837 = 0.0f;  // [sem: _3831_sat]
                  }
                  _3841 = ((1.0f - _3704.w) * (1.0f - _3704.y)) * _3837;
                  _3842 = (_3841 > 0.0001f);
                  if (_3842) {
                    if (_3724) {
                      _3845 = saturate(_3841);  // [sem: _3841_sat]
                      _3872 = (((sqrt(_3834 * _2622) - _2622) * _3845) + _2622);
                      _3873 = (((sqrt(_3835 * _2623) - _2623) * _3845) + _2623);
                      _3874 = (((sqrt(_3836 * _2624) - _2624) * _3845) + _2624);
                    } else {
                      _3872 = ((_3841 * (_3834 - _2622)) + _2622);
                      _3873 = ((_3841 * (_3835 - _2623)) + _2623);
                      _3874 = ((_3841 * (_3836 - _2624)) + _2624);
                    }
                  } else {
                    _3872 = _2622;
                    _3873 = _2623;
                    _3874 = _2624;
                  }
                  if (_3734 && _3842) {
                    if (_3724) {
                      _3889 = (((sqrt(_2742 * 0.25f) - _2742) * saturate(_3841)) + _2742);
                      _3890 = _3872;
                      _3891 = _3873;
                      _3892 = _3874;
                    } else {
                      _3889 = ((_3841 * (0.25f - _2742)) + _2742);
                      _3890 = _3872;
                      _3891 = _3873;
                      _3892 = _3874;
                    }
                  } else {
                    _3889 = _2742;
                    _3890 = _3872;
                    _3891 = _3873;
                    _3892 = _3874;
                  }
                } else {
                  _3889 = _2742;
                  _3890 = _2622;
                  _3891 = _2623;
                  _3892 = _2624;
                }
                _3893 = saturate(_3890);  // [sem: _3890_sat]
                _3894 = saturate(_3891);  // [sem: _3891_sat]
                _3895 = saturate(_3892);  // [sem: _3892_sat]
                _3900 = (_3889 * (1.0f - _3694)) + _3694;
                _3903 = ((_3889 - _3900) * _3704.y) + _3900;
                _3910 = (((_3694 * _3694) * _3704.z) * ((float)((bool)(_3723)))) * saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f)));
                _3911 = _3910 * -0.5f;
                _3921 = (_2632 - (_3694 * _2632));
                _3922 = (_3903 - (_3910 * _3903));
                _3923 = ((_3911 * _3893) + _3893);
                _3924 = ((_3911 * _3894) + _3894);
                _3925 = ((_3911 * _3895) + _3895);
              } else {
                _3921 = _2632;
                _3922 = _2742;
                _3923 = _2622;
                _3924 = _2623;
                _3925 = _2624;
              }
            } else {
              _3921 = _2632;
              _3922 = _2742;
              _3923 = _2622;
              _3924 = _2623;
              _3925 = _2624;
            }
          }
          _3932 = (half)(half(_3921));
          _3933 = (half)(half(_3922));
          _3934 = (half)(half(_3923));
          _3935 = (half)(half(_3924));
          _3936 = (half)(half(_3925));
          _3937 = _3694;
        } else {
          _3932 = _1806;
          _3933 = _1807;
          _3934 = _1809;
          _3935 = _1810;
          _3936 = _1811;
          _3937 = _3410;
        }
        if (_1815) {
          _3943 = _3937;
          _3944 = _3934;
          _3945 = _3935;
          _3946 = _3936;
          _3947 = _3933;
          _3948 = _3932;
          _3949 = 0.0f;
          _3950 = 0.0f;
          _3951 = 0.0f;
          _3952 = (_3671 * _1706);
          _3953 = (_3672 * _1707);
          _3954 = (_3673 * _1708);
        } else {
          _3943 = _3937;
          _3944 = _3934;
          _3945 = _3935;
          _3946 = _3936;
          _3947 = _3933;
          _3948 = _3932;
          _3949 = _3671;
          _3950 = _3672;
          _3951 = _3673;
          _3952 = 0.0f;
          _3953 = 0.0f;
          _3954 = 0.0f;
        }
      } else {
        _3943 = _3410;
        _3944 = _1809;
        _3945 = _1810;
        _3946 = _1811;
        _3947 = _1807;
        _3948 = _1806;
        _3949 = _3671;
        _3950 = _3672;
        _3951 = _3673;
        _3952 = 0.0f;
        _3953 = 0.0f;
        _3954 = 0.0f;
      }
    }
    half4 _3956 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3961 = float(_3956.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3962 = float(_3956.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3963 = float(_3956.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1776) {
      _3967 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3983 = min(1.0f, ((((float)((uint)((uint)(_3967.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3984 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3967.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3985 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3967.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3987 = rsqrt(dot(float3(_3983, _3984, _3985), float3(_3983, _3984, _3985)));  // [sem: invLength]
      _3995 = (half)(half(_3987 * _3983));
      _3996 = (half)(half(_3987 * _3984));
      _3997 = (half)(half(_3987 * _3985));
    } else {
      _3995 = _523;
      _3996 = _524;
      _3997 = _525;
    }
    _4000 = (_sunDirection.y > 0.0f);
    if ((_4000) || ((!(_4000)) && (_sunDirection.y > _moonDirection.y))) {
      _4012 = _sunDirection.x;
      _4013 = _sunDirection.y;
      _4014 = _sunDirection.z;
    } else {
      _4012 = _moonDirection.x;
      _4013 = _moonDirection.y;
      _4014 = _moonDirection.z;
    }
    if ((_4000) || ((!(_4000)) && (_sunDirection.y > _moonDirection.y))) {
      _4034 = _precomputedAmbient7.y;
    } else {
      _4034 = ((0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)) * _precomputedAmbient7.w);
    }
    _4041 = _viewPos.x + _1047;
    _4042 = _viewPos.y + _1048;
    _4043 = _4042 + _earthRadius;
    _4044 = _viewPos.z + _1049;
    _4050 = sqrt(((_4041 * _4041) + (_4043 * _4043)) + (_4044 * _4044));
    _4055 = dot(float3((_4041 / _4050), (_4043 / _4050), (_4044 / _4050)), float3(_4012, _4013, _4014));
    _4061 = min(max(((_4050 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _4069 = max(_4061, 0.0f);
    _4076 = (-0.0f - sqrt((_4069 + (_earthRadius * 2.0f)) * _4069)) / (_4069 + _earthRadius);
    if (_4055 > _4076) {
      _4099 = ((exp2(log2(saturate((_4055 - _4076) / (1.0f - _4076))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4099 = ((exp2(log2(saturate((_4076 - _4055) / (_4076 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4104 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4061 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4099), 0.0f);
    _4126 = ((_4104.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4144 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4104.x) + _4126) * -1.442695f);
    _4145 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4104.x) + _4126) * -1.442695f);
    _4146 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4104.x) + _4126) * -1.442695f);
    _4162 = sqrt(_2729);
    _4170 = (_cloudAltitude - (max(((_4162 * _4162) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4182 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_4013 > 0.0f))) - (int)((int)(uint)((int)(_4013 < 0.0f)))))) * 0.5f))) + _4170;
    if (_1048 < _4170) {
      _4185 = dot(float3(0.0f, 1.0f, 0.0f), float3(_4012, _4013, _4014));
      _4191 = select((abs(_4185) < 1e-08f), 1e+08f, ((_4182 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1047, _1048, _1049))) / _4185));
      _4197 = ((_4191 * _4012) + _1047);
      _4198 = _4182;
      _4199 = ((_4191 * _4014) + _1049);
    } else {
      _4197 = _1047;
      _4198 = _1048;
      _4199 = _1049;
    }
    _4219 = saturate(abs(_4013) * 4.0f);  // [sem: expr_sat]
    _4221 = (_4219 * _4219) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4197 * 5e-05f) + 0.5f), ((_4198 - _4170) / _cloudThickness), ((_4199 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4228 = ((1.0f - _4221) * saturate(((_1048 - _cloudThickness) - _4170) * 0.1f)) + _4221;
    _4229 = _4228 * (((_4145 * 0.33951f) + (_4144 * 0.61312f)) + (_4146 * 0.04737f));
    _4230 = _4228 * (((_4145 * 0.91636f) + (_4144 * 0.0702f)) + (_4146 * 0.01345f));
    _4231 = _4228 * (((_4145 * 0.10958f) + (_4144 * 0.02062f)) + (_4146 * 0.8698f));
    _4251 = float(_3944);
    _4252 = float(_3945);
    _4253 = float(_3946);
    if (!_2660) {
      _4259 = (_187 && ((uint)((int)(_1702) + (int)(-105)) < (uint)2));
    } else {
      _4259 = true;
    }
    _4261 = float(max(0.010002136h, _3947));
    _4262 = float(_3948);
    _4265 = (_1702 == 107);
    _4268 = _1770 || (((uint)((int)(_1702) + (int)(-11)) < (uint)9) || (_4265 || _4259));
    if ((_1812 == 26) || ((_1702 == 105) || (_1702 == 28))) {
      _4279 = true;
      _4281 = _4279;
      _4282 = _4265;
    } else {
      _4276 = (_1702 == 106);
      if (!(_1702 == 19)) {
        _4279 = _4276;
        _4281 = _4279;
        _4282 = _4265;
      } else {
        _4281 = _4276;
        _4282 = true;
      }
    }
    _4283 = float(_3995);
    _4284 = float(_3996);
    _4285 = float(_3997);
    _4287 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1702 == 97) {
      _4299 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4287.x)) >> 2)))) * 0.015873017f);
      _4300 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4287.x) & 2)))) >> 1) + (int)(97));
      _4301 = 0.0f;
      _4302 = 0.0f;
      _4303 = 0.0f;
      _4304 = 0.0f;
    } else {
      _4299 = select(_4268, _4262, 0.0f);
      _4300 = _1702;
      _4301 = _1120;
      _4302 = _1121;
      _4303 = _1122;
      _4304 = _1123;
    }
    _4309 = float(saturate(_207));
    _4310 = _4309 * _4309;
    _4311 = _4310 * _4310;
    _4312 = _4311 * _4311;
    _4323 = ((_4312 * _4312) * select((_2467 || (_4281 || _4282)), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _106), (_bufferSizeAndInvSize.w * _107)), 0.0f))).y);
    _4328 = _4283 - (_4323 * _4283);
    _4329 = (_4323 * (1.0f - _4284)) + _4284;
    _4330 = _4285 - (_4323 * _4285);
    _4332 = rsqrt(dot(float3(_4328, _4329, _4330), float3(_4328, _4329, _4330)));  // [sem: invLength]
    _4333 = _4328 * _4332;
    _4334 = _4329 * _4332;
    _4335 = _4330 * _4332;
    _4338 = (_4300 == 37) || (_4300 == 55);
    _4340 = select((_4268 || _4338), 0.0f, _4262);
    _4341 = (_4300 == 52);
    if (_4341) {
      _4348 = saturate(((_4252 + _4251) + _4253) * 1.2f);  // [sem: expr_sat]
    } else {
      _4348 = 1.0f;  // [sem: expr_sat]
    }
    _4354 = (0.7f / min(max(max(max(_4251, _4252), _4253), 0.01f), 0.7f)) * _4348;
    _4364 = (((_4354 * _4251) + -0.04f) * _4340) + 0.04f;
    _4365 = (((_4354 * _4252) + -0.04f) * _4340) + 0.04f;
    _4366 = (((_4354 * _4253) + -0.04f) * _4340) + 0.04f;
    _4367 = float(_3947);
    _4368 = _4300 & -2;
    _4369 = (_4368 == 64);
    _4372 = ((((int)(uint)(_4369)) & _3418) == 0);
    if (_4372) {
      _4385 = saturate(exp2((_4367 * _4367) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4385 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1073), 1.0f);  // [sem: expr_sat]
    }
    _4386 = select(_3438, 1.0f, _4385);
    if (_4369) {
      _4392 = (_4386 * _4364);
      _4393 = (_4386 * _4365);
      _4394 = (_4386 * _4366);
    } else {
      _4392 = _4364;
      _4393 = _4365;
      _4394 = _4366;
    }
    _4395 = _4261 * _4261;
    _4396 = _4395 * _4395;
    _4398 = ((uint)((int)(_4300) + (int)(-97)) < (uint)2);
    _4400 = select(_4398, 0.5f, (_4261 * 0.60009766f));
    _4401 = _4400 * _4400;
    _4402 = _4401 * _4401;
    if (!((_4300 == 98) || (_4368 == 96))) {
      if ((uint)((int)(_4300) + (int)(-105)) < (uint)2) {
        _4418 = _187;
        _4421 = _4418;
        _4422 = (_4300 == 7);
      } else {
        if ((uint)_4300 > (uint)11) {
          if (!(((uint)_4300 < (uint)21) || (_4300 == 107))) {
            _4418 = false;
            _4421 = _4418;
            _4422 = (_4300 == 7);
          } else {
            _4421 = false;
            _4422 = true;
          }
        } else {
          if (!(_4300 == 6)) {
            _4418 = false;
            _4421 = _4418;
            _4422 = (_4300 == 7);
          } else {
            _4421 = false;
            _4422 = true;
          }
        }
      }
    } else {
      _4418 = true;
      _4421 = _4418;
      _4422 = (_4300 == 7);
    }
    _4427 = exp2(log2(float(_3956.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_4000) || ((!(_4000)) && (_sunDirection.y > _moonDirection.y))) {
      _4439 = _sunDirection.x;
      _4440 = _sunDirection.y;
      _4441 = _sunDirection.z;
    } else {
      _4439 = _moonDirection.x;
      _4440 = _moonDirection.y;
      _4441 = _moonDirection.z;
    }
    _4442 = _lightingParams.x * _4034;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4229/_4230/_4231 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4443 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4229 * _4442) : ((((_4229 * 0.61312f) + (_4230 * 0.33951f)) + (_4231 * 0.04737f)) * _4442);
    _4444 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4230 * _4442) : ((((_4229 * 0.0702f) + (_4230 * 0.91636f)) + (_4231 * 0.01345f)) * _4442);
    _4445 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4231 * _4442) : ((((_4229 * 0.02062f) + (_4230 * 0.10958f)) + (_4231 * 0.8698f)) * _4442);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4446 = _4439 - _1052;
    _4447 = _4440 - _1053;
    _4448 = _4441 - _1054;
    _4450 = rsqrt(dot(float3(_4446, _4447, _4448), float3(_4446, _4447, _4448)));  // [sem: invLength]
    _4451 = _4450 * _4446;
    _4452 = _4450 * _4447;
    _4453 = _4450 * _4448;
    _4454 = dot(float3(_4283, _4284, _4285), float3(_4439, _4440, _4441));
    _4455 = dot(float3(_4333, _4334, _4335), float3(_4439, _4440, _4441));
    _4457 = saturate(dot(float3(_4283, _4284, _4285), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
    _4459 = saturate(dot(float3(_4333, _4334, _4335), float3(_4451, _4452, _4453)));  // [sem: expr_sat]
    _4460 = dot(float3(_1816, _1817, _1818), float3(_4451, _4452, _4453));
    _4462 = saturate(dot(float3(_4439, _4440, _4441), float3(_4451, _4452, _4453)));  // [sem: expr_sat]
    _4463 = (_4368 == 66);
    _4464 = (_4300 == 53);
    _4465 = _4464 || _4463;
    if (_4465) {
      if (_4464) {
        _4482 = (((asfloat(_globalLightParams.z) * _4261) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
      } else {
        _4482 = _bevelParams.y;
      }
      _4496 = _2732 + 1.0f;
      _4500 = (_1697 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4505 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1047, _1048, _1049), float3(((_1701 * _3441) - (_1700 * _3442)), ((_1699 * _3442) - (_1701 * _3440)), ((_1700 * _3440) - (_1699 * _3441)))) * 2.0f) / _4496) * _4500), (((dot(float3(_1047, _1048, _1049), float3(_1699, _1700, _1701)) * 0.5f) / _4496) * _4500)), 0.0f);
      _4509 = _1697 * 0.5f;
      _4510 = _4505.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4511 = _4505.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4512 = _4505.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4523 = dot(float3(_1699, _1700, _1701), float3(_4439, _4440, _4441));
      _4524 = dot(float3(_1699, _1700, _1701), float3(_1816, _1817, _1818));
      _4530 = cos(abs(asin(_4524) - asin(_4523)) * 0.5f);
      _4534 = _4439 - (_4523 * _1699);
      _4535 = _4440 - (_4523 * _1700);
      _4536 = _4441 - (_4523 * _1701);
      _4540 = _1816 - (_4524 * _1699);
      _4541 = _1817 - (_4524 * _1700);
      _4542 = _1818 - (_4524 * _1701);
      // [sem: invLength]
      _4549 = rsqrt((dot(float3(_4540, _4541, _4542), float3(_4540, _4541, _4542)) * dot(float3(_4534, _4535, _4536), float3(_4534, _4535, _4536))) + 0.0001f) * dot(float3(_4534, _4535, _4536), float3(_4540, _4541, _4542));
      _4553 = sqrt(saturate((_4549 * 0.5f) + 0.5f));
      _4560 = min(max(max(0.05f, _4261), 0.09803922f), 1.0f);
      _4561 = _4560 * _4560;
      _4562 = _4561 * 0.5f;
      _4563 = _4561 * 2.0f;
      _4564 = _4524 + _4523;
      _4565 = _4564 + (_4482 * 2.0f);
      _4567 = (_4553 * 1.4142135f) * _4561;
      _4581 = 1.0f - sqrt(saturate((dot(float3(_1816, _1817, _1818), float3(_4439, _4440, _4441)) * 0.5f) + 0.5f));
      _4582 = _4581 * _4581;
      _4589 = _4564 - _4482;
      _4598 = 1.0f / ((1.19f / _4530) + (_4530 * 0.36f));
      _4603 = ((_4598 * (0.6f - (_4549 * 0.8f))) + 1.0f) * _4553;
      _4609 = 1.0f - (sqrt(saturate(1.0f - (_4603 * _4603))) * _4530);
      _4610 = _4609 * _4609;
      _4614 = 0.9534794f - ((_4610 * _4610) * (_4609 * 0.9534794f));
      _4615 = _4598 * _4603;
      _4620 = (sqrt(1.0f - (_4615 * _4615)) * 0.5f) / _4530;
      _4621 = log2(_4251);
      _4622 = log2(_4252);
      _4623 = log2(_4253);
      _4635 = ((_4614 * _4614) * (exp2((((_4589 * _4589) * -0.5f) / (_4562 * _4562)) * 1.442695f) / (_4561 * 1.2533141f))) * exp2(-5.741926f - (_4549 * 5.265837f));
      _4639 = _4564 - (_4482 * 4.0f);
      _4649 = 1.0f - (_4530 * 0.5f);
      _4650 = _4649 * _4649;
      _4654 = (_4650 * _4650) * (0.9534794f - (_4530 * 0.4767397f));
      _4656 = 0.9534794f - _4654;
      _4657 = 0.8f / _4530;
      _4670 = (((_4656 * _4656) * (_4654 + 0.046520565f)) * (exp2((((_4639 * _4639) * -0.5f) / (_4563 * _4563)) * 1.442695f) / (_4561 * 5.0132565f))) * exp2((_4549 * 24.525816f) + -24.208424f);
      _4677 = saturate(_4455);  // [sem: _4455_sat]
      _4678 = (((_4553 * 0.25f) * (exp2((((_4565 * _4565) * -0.5f) / (_4567 * _4567)) * 1.442695f) / (_4567 * 2.5066283f))) * (((_4582 * _4582) * (_4581 * 0.9534794f)) + 0.046520565f)) * _4677;
      _4688 = -0.0f - _4677;
      _4699 = saturate((_4455 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4704 = max(0.001f, dot(float3(_4251, _4252, _4253), float3(0.3f, 0.59f, 0.11f)));
      _4723 = ((((1.0f - abs(_4455)) - _4699) * 0.33f) + _4699) * 0.07957747f;
      _4725 = (exp2(log2(_4251 / _4704) * (1.0f - _3961)) * _4723) * sqrt(_4251);
      _4727 = (exp2(log2(_4252 / _4704) * (1.0f - _3962)) * _4723) * sqrt(_4252);
      _4729 = (exp2(log2(_4253 / _4704) * (1.0f - _3963)) * _4723) * sqrt(_4253);
      _4736 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4670 * exp2(_4657 * _4621)) + (_4635 * exp2(_4621 * _4620))) * _4688)))));
      _4737 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4670 * exp2(_4657 * _4622)) + (_4635 * exp2(_4622 * _4620))) * _4688)))));
      _4738 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4670 * exp2(_4657 * _4623)) + (_4635 * exp2(_4623 * _4620))) * _4688)))));
      _4745 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4510, 1.0f, _4509)) * _4678))) * _3961));
      _4746 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4511, 1.0f, _4509)) * _4678))) * _3962));
      _4747 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4512, 1.0f, _4509)) * _4678))) * _3963));
      if (!_4463) {
        _4749 = _4736;
        _4750 = _4737;
        _4751 = _4738;
        _4752 = _4745;
        _4753 = _4746;
        _4754 = _4747;
        _4755 = _4725;
        _4756 = _4727;
        _4757 = _4729;
        if (!_4464) {
          _4759 = (_4300 == 33);
          _4760 = (_4300 == 54);
          _4761 = _4759 || _4760;
          if (_4761) {
            _4776 = (saturate(_4454) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4304) + 1.0f);
            _4782 = max(dot(float3(_4251, _4252, _4253), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4783 = sqrt(_4251);
            _4784 = sqrt(_4252);
            _4785 = sqrt(_4253);
            _4786 = _4783 - _4782;
            _4787 = _4784 - _4782;
            _4788 = _4785 - _4782;
            _4795 = saturate(1.0f - (pow(_4457, 4.0f)));  // [sem: expr_sat]
            _4808 = (((_4787 * _4301) + _4782) + ((_4787 * (_4304 - _4301)) * _4795)) * _4302;
            _4811 = saturate(1.0f - saturate(_4460));  // [sem: expr_sat]
            _4812 = _4811 * _4811;
            _4814 = (_4812 * _4812) * _4811;
            _4817 = _4814 * saturate(_4808 * 50.0f);
            _4818 = 1.0f - _4814;
            _4819 = _4818 * _4302;
            _4823 = (_4819 * (((_4786 * _4301) + _4782) + (_4795 * (_4786 * (_4304 - _4301))))) + _4817;
            _4824 = (_4818 * _4808) + _4817;
            _4825 = (_4819 * (((_4788 * _4301) + _4782) + ((_4788 * (_4304 - _4301)) * _4795))) + _4817;
            _4826 = min(_4459, 0.9999f);
            _4827 = _4826 * _4826;
            _4828 = 1.0f - _4827;
            _4840 = (((exp2(((-0.0f - _4827) / (_4828 * _4396)) * 1.442695f) * 4.0f) / (_4828 * _4828)) + 1.0f) / ((_4396 * 12.566371f) + 3.1415927f);
            _4844 = ((_4457 + _4455) - (_4457 * _4455)) * 4.0f;
            _4848 = (_4823 * _4840) / _4844;
            _4849 = (_4824 * _4840) / _4844;
            _4850 = (_4825 * _4840) / _4844;
            _4851 = 1.0f - _4395;
            _4863 = (((_4459 * _4396) - _4459) * _4459) + 1.0f;
            _4867 = (_4396 / ((_4863 * _4863) * 3.1415927f)) * (0.5f / ((((_4457 * _4851) + _4395) * _4454) + (_4457 * ((_4454 * _4851) + _4395))));
            _4883 = saturate(_4455);  // [sem: _4455_sat]
            _4888 = (_4303 * 1.5f) + 2.5f;
            _4889 = _4888 * _4888;
            _4899 = (max(0.0f, (0.3f - _4454)) * 0.25f) * ((exp2(_4889 * -0.48089835f) * 3.0f) + exp2(_4889 * -1.442695f));
            _4924 = (((1.0f - _4304) * 0.4774648f) * saturate(_4303)) * saturate((pow(_4459, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4454))) * 3.0f));
            _4929 = (_4924 * _4783);
            _4930 = (_4924 * _4784);
            _4931 = (_4924 * _4785);
            _4932 = ((((max((_4867 * _4823), 0.0f) - _4848) * _4301) + _4848) * _4883);
            _4933 = ((((max((_4867 * _4824), 0.0f) - _4849) * _4301) + _4849) * _4883);
            _4934 = ((((max((_4867 * _4825), 0.0f) - _4850) * _4301) + _4850) * _4883);
            _4935 = (((_4783 * _3961) * _4899) + _4776);
            _4936 = (((_4784 * _3962) * _4899) + _4776);
            _4937 = (((_4785 * _3963) * _4899) + _4776);
            if (!_4759) {
              if (_4760) {
                _5103 = _4752;
                _5104 = _4753;
                _5105 = _4754;
                _5106 = _4755;
                _5107 = _4756;
                _5108 = _4757;
                if (_4338) {
                  _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                  _5115 = _1816 - (_5111 * _4333);
                  _5116 = _1817 - (_5111 * _4334);
                  _5117 = _1818 - (_5111 * _4335);
                  _5118 = _4439 - _5115;
                  _5119 = _4440 - _5116;
                  _5120 = _4441 - _5117;
                  _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                  _5123 = _5118 * _5122;
                  _5124 = _5119 * _5122;
                  _5125 = _5120 * _5122;
                  _5126 = -0.0f - _5115;
                  _5127 = -0.0f - _5116;
                  _5128 = -0.0f - _5117;
                  _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                  _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                  _5134 = saturate(_4455);  // [sem: _4455_sat]
                  _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                  _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                  _5174 = _5106;
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                  _5178 = _5132;
                  _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                  _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                  _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                } else {
                  _5174 = _5106;
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = _4460;
                  _5178 = _4459;
                  _5179 = _5103;
                  _5180 = _5104;
                  _5181 = _5105;
                }
              } else {
                _4940 = saturate(_4454);  // [sem: _4454_sat]
                _4941 = 1.0f - _4396;
                _4942 = 1.0f - _4462;
                _4943 = _4942 * _4942;
                _4946 = ((_4943 * _4943) * _4942) + _4462;
                _4947 = 1.0f - _4940;
                _4948 = _4947 * _4947;
                _4953 = 1.0f - _4457;
                _4954 = _4953 * _4953;
                _4981 = (_4940 * 0.31830987f) * ((((_4462 * ((((_4941 * 34.5f) + -59.0f) * _4941) + 24.5f)) * exp2(-0.0f - (max(((_4941 * 73.2f) + -21.2f), 8.9f) * sqrt(_4459)))) + _4946) + ((((1.0f - ((_4948 * _4948) * (_4947 * 0.75f))) * (1.0f - ((_4954 * _4954) * (_4953 * 0.75f)))) - _4946) * saturate((_4941 * 2.2f) + -0.5f)));
                _4984 = saturate(1.0f - saturate(_4460));  // [sem: expr_sat]
                _4985 = _4984 * _4984;
                _4987 = (_4985 * _4985) * _4984;
                _4990 = _4987 * saturate(_4393 * 50.0f);
                _4991 = 1.0f - _4987;
                _4995 = (_4991 * _4392) + _4990;
                _4996 = (_4991 * _4393) + _4990;
                _4997 = (_4991 * _4394) + _4990;
                if (!(_4300 == 29)) {
                  _4999 = saturate(_4455);  // [sem: _4455_sat]
                  _5000 = 1.0f - _4395;
                  _5012 = (((_4459 * _4396) - _4459) * _4459) + 1.0f;
                  _5016 = (_4396 / ((_5012 * _5012) * 3.1415927f)) * (0.5f / ((((_4457 * _5000) + _4395) * _4455) + (_4457 * ((_4455 * _5000) + _4395))));
                  _5027 = (max((_5016 * _4995), 0.0f) * _4999);
                  _5028 = (max((_5016 * _4996), 0.0f) * _4999);
                  _5029 = (max((_5016 * _4997), 0.0f) * _4999);
                } else {
                  _5027 = 0.0f;
                  _5028 = 0.0f;
                  _5029 = 0.0f;
                }
                if (_4369) {
                  if (_4300 == 65) {
                    _5073 = _5027;
                    _5074 = _5028;
                    _5075 = _5029;
                    _5080 = max(1e-06f, _exposure2.x);
                    _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                    _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                    _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                    _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                    _5177 = _4460;
                    _5178 = _4459;
                    _5179 = _5073;
                    _5180 = _5074;
                    _5181 = _5075;
                  } else {
                    _5037 = 1.0f - _4401;
                    _5049 = (((_4459 * _4402) - _4459) * _4459) + 1.0f;
                    _5053 = (_4402 / ((_5049 * _5049) * 3.1415927f)) * (0.5f / ((((_4457 * _5037) + _4401) * _4455) + (_4457 * ((_4455 * _5037) + _4401))));
                    _5060 = saturate(_4455) * 0.39990234f;
                    _5068 = ((max((_5053 * _4995), 0.0f) * _5060) + (_5027 * 0.60009766f));
                    _5069 = ((max((_5053 * _4996), 0.0f) * _5060) + (_5028 * 0.60009766f));
                    _5070 = ((max((_5053 * _4997), 0.0f) * _5060) + (_5029 * 0.60009766f));
                    if (_4300 == 65) {
                      _5073 = _5068;
                      _5074 = _5069;
                      _5075 = _5070;
                      _5080 = max(1e-06f, _exposure2.x);
                      _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                      _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                      _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                      _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                      _5177 = _4460;
                      _5178 = _4459;
                      _5179 = _5073;
                      _5180 = _5074;
                      _5181 = _5075;
                    } else {
                      _5103 = _5068;
                      _5104 = _5069;
                      _5105 = _5070;
                      _5106 = _4981;
                      _5107 = _4981;
                      _5108 = _4981;
                      if (_4338) {
                        _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                        _5115 = _1816 - (_5111 * _4333);
                        _5116 = _1817 - (_5111 * _4334);
                        _5117 = _1818 - (_5111 * _4335);
                        _5118 = _4439 - _5115;
                        _5119 = _4440 - _5116;
                        _5120 = _4441 - _5117;
                        _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                        _5123 = _5118 * _5122;
                        _5124 = _5119 * _5122;
                        _5125 = _5120 * _5122;
                        _5126 = -0.0f - _5115;
                        _5127 = -0.0f - _5116;
                        _5128 = -0.0f - _5117;
                        _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                        _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                        _5134 = saturate(_4455);  // [sem: _4455_sat]
                        _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                        _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                        _5174 = _5106;
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                        _5178 = _5132;
                        _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                        _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                        _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                      } else {
                        _5174 = _5106;
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _4460;
                        _5178 = _4459;
                        _5179 = _5103;
                        _5180 = _5104;
                        _5181 = _5105;
                      }
                    }
                  }
                } else {
                  _5068 = _5027;
                  _5069 = _5028;
                  _5070 = _5029;
                  if (_4300 == 65) {
                    _5073 = _5068;
                    _5074 = _5069;
                    _5075 = _5070;
                    _5080 = max(1e-06f, _exposure2.x);
                    _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                    _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                    _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                    _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                    _5177 = _4460;
                    _5178 = _4459;
                    _5179 = _5073;
                    _5180 = _5074;
                    _5181 = _5075;
                  } else {
                    _5103 = _5068;
                    _5104 = _5069;
                    _5105 = _5070;
                    _5106 = _4981;
                    _5107 = _4981;
                    _5108 = _4981;
                    if (_4338) {
                      _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                      _5115 = _1816 - (_5111 * _4333);
                      _5116 = _1817 - (_5111 * _4334);
                      _5117 = _1818 - (_5111 * _4335);
                      _5118 = _4439 - _5115;
                      _5119 = _4440 - _5116;
                      _5120 = _4441 - _5117;
                      _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                      _5123 = _5118 * _5122;
                      _5124 = _5119 * _5122;
                      _5125 = _5120 * _5122;
                      _5126 = -0.0f - _5115;
                      _5127 = -0.0f - _5116;
                      _5128 = -0.0f - _5117;
                      _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                      _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                      _5134 = saturate(_4455);  // [sem: _4455_sat]
                      _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                      _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                      _5174 = _5106;
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                      _5178 = _5132;
                      _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                      _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                      _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                    } else {
                      _5174 = _5106;
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _4460;
                      _5178 = _4459;
                      _5179 = _5103;
                      _5180 = _5104;
                      _5181 = _5105;
                    }
                  }
                }
              }
            } else {
              _5174 = _4755;
              _5175 = _4756;
              _5176 = _4757;
              _5177 = _4460;
              _5178 = _4459;
              _5179 = _4752;
              _5180 = _4753;
              _5181 = _4754;
            }
            _5203 = select(_4761, _4932, _5179) * _3961;
            _5204 = select(_4761, _4933, _5180) * _3962;
            _5205 = select(_4761, _4934, _5181) * _3963;
            _5213 = _5177;
            _5214 = _5178;
            _5215 = select(_4761, 0.0f, _4749);
            _5216 = select(_4761, 0.0f, _4750);
            _5217 = select(_4761, 0.0f, _4751);
            _5218 = select(_4761, (_5203 + _4929), _5203);
            _5219 = select(_4761, (_5204 + _4930), _5204);
            _5220 = select(_4761, (_5205 + _4931), _5205);
            _5221 = (select(_4761, _4935, (-0.0f - min(-0.0f, (-0.0f - _5174)))) * _3961);
            _5222 = (select(_4761, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
            _5223 = (select(_4761, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
          } else {
            if ((_4454 > 0.0f) || (_4455 > 0.0f)) {
              _4929 = 0.0f;
              _4930 = 0.0f;
              _4931 = 0.0f;
              _4932 = 0.0f;
              _4933 = 0.0f;
              _4934 = 0.0f;
              _4935 = 0.0f;
              _4936 = 0.0f;
              _4937 = 0.0f;
              if (!_4759) {
                if (_4760) {
                  _5103 = _4752;
                  _5104 = _4753;
                  _5105 = _4754;
                  _5106 = _4755;
                  _5107 = _4756;
                  _5108 = _4757;
                  if (_4338) {
                    _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                    _5115 = _1816 - (_5111 * _4333);
                    _5116 = _1817 - (_5111 * _4334);
                    _5117 = _1818 - (_5111 * _4335);
                    _5118 = _4439 - _5115;
                    _5119 = _4440 - _5116;
                    _5120 = _4441 - _5117;
                    _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                    _5123 = _5118 * _5122;
                    _5124 = _5119 * _5122;
                    _5125 = _5120 * _5122;
                    _5126 = -0.0f - _5115;
                    _5127 = -0.0f - _5116;
                    _5128 = -0.0f - _5117;
                    _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                    _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                    _5134 = saturate(_4455);  // [sem: _4455_sat]
                    _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                    _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                    _5174 = _5106;
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                    _5178 = _5132;
                    _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                    _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                    _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                  } else {
                    _5174 = _5106;
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = _4460;
                    _5178 = _4459;
                    _5179 = _5103;
                    _5180 = _5104;
                    _5181 = _5105;
                  }
                } else {
                  _4940 = saturate(_4454);  // [sem: _4454_sat]
                  _4941 = 1.0f - _4396;
                  _4942 = 1.0f - _4462;
                  _4943 = _4942 * _4942;
                  _4946 = ((_4943 * _4943) * _4942) + _4462;
                  _4947 = 1.0f - _4940;
                  _4948 = _4947 * _4947;
                  _4953 = 1.0f - _4457;
                  _4954 = _4953 * _4953;
                  _4981 = (_4940 * 0.31830987f) * ((((_4462 * ((((_4941 * 34.5f) + -59.0f) * _4941) + 24.5f)) * exp2(-0.0f - (max(((_4941 * 73.2f) + -21.2f), 8.9f) * sqrt(_4459)))) + _4946) + ((((1.0f - ((_4948 * _4948) * (_4947 * 0.75f))) * (1.0f - ((_4954 * _4954) * (_4953 * 0.75f)))) - _4946) * saturate((_4941 * 2.2f) + -0.5f)));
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
                        float3(_4439, _4440, _4441),
                        float3(_4283, _4284, _4285),
                        _4454,
                        float3(_4251, _4252, _4253),
                        float3(_4229, _4230, _4231),
                        float3(_4443, _4444, _4445),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4981 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4981 = max(0.0f, (_4454 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: FoliageTransmission]
                  _4984 = saturate(1.0f - saturate(_4460));  // [sem: expr_sat]
                  _4985 = _4984 * _4984;
                  _4987 = (_4985 * _4985) * _4984;
                  _4990 = _4987 * saturate(_4393 * 50.0f);
                  _4991 = 1.0f - _4987;
                  _4995 = (_4991 * _4392) + _4990;
                  _4996 = (_4991 * _4393) + _4990;
                  _4997 = (_4991 * _4394) + _4990;
                  if (!(_4300 == 29)) {
                    _4999 = saturate(_4455);  // [sem: _4455_sat]
                    _5000 = 1.0f - _4395;
                    _5012 = (((_4459 * _4396) - _4459) * _4459) + 1.0f;
                    _5016 = (_4396 / ((_5012 * _5012) * 3.1415927f)) * (0.5f / ((((_4457 * _5000) + _4395) * _4455) + (_4457 * ((_4455 * _5000) + _4395))));
                    _5027 = (max((_5016 * _4995), 0.0f) * _4999);
                    _5028 = (max((_5016 * _4996), 0.0f) * _4999);
                    _5029 = (max((_5016 * _4997), 0.0f) * _4999);
                  } else {
                    _5027 = 0.0f;
                    _5028 = 0.0f;
                    _5029 = 0.0f;
                  }
                  if (_4369) {
                    if (_4300 == 65) {
                      _5073 = _5027;
                      _5074 = _5028;
                      _5075 = _5029;
                      _5080 = max(1e-06f, _exposure2.x);
                      _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                      _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                      _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                      _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                      _5177 = _4460;
                      _5178 = _4459;
                      _5179 = _5073;
                      _5180 = _5074;
                      _5181 = _5075;
                    } else {
                      _5037 = 1.0f - _4401;
                      _5049 = (((_4459 * _4402) - _4459) * _4459) + 1.0f;
                      _5053 = (_4402 / ((_5049 * _5049) * 3.1415927f)) * (0.5f / ((((_4457 * _5037) + _4401) * _4455) + (_4457 * ((_4455 * _5037) + _4401))));
                      _5060 = saturate(_4455) * 0.39990234f;
                      _5068 = ((max((_5053 * _4995), 0.0f) * _5060) + (_5027 * 0.60009766f));
                      _5069 = ((max((_5053 * _4996), 0.0f) * _5060) + (_5028 * 0.60009766f));
                      _5070 = ((max((_5053 * _4997), 0.0f) * _5060) + (_5029 * 0.60009766f));
                      if (_4300 == 65) {
                        _5073 = _5068;
                        _5074 = _5069;
                        _5075 = _5070;
                        _5080 = max(1e-06f, _exposure2.x);
                        _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                        _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                        _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                        _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                        _5177 = _4460;
                        _5178 = _4459;
                        _5179 = _5073;
                        _5180 = _5074;
                        _5181 = _5075;
                      } else {
                        _5103 = _5068;
                        _5104 = _5069;
                        _5105 = _5070;
                        _5106 = _4981;
                        _5107 = _4981;
                        _5108 = _4981;
                        if (_4338) {
                          _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                          _5115 = _1816 - (_5111 * _4333);
                          _5116 = _1817 - (_5111 * _4334);
                          _5117 = _1818 - (_5111 * _4335);
                          _5118 = _4439 - _5115;
                          _5119 = _4440 - _5116;
                          _5120 = _4441 - _5117;
                          _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                          _5123 = _5118 * _5122;
                          _5124 = _5119 * _5122;
                          _5125 = _5120 * _5122;
                          _5126 = -0.0f - _5115;
                          _5127 = -0.0f - _5116;
                          _5128 = -0.0f - _5117;
                          _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                          _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                          _5134 = saturate(_4455);  // [sem: _4455_sat]
                          _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                          _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                          _5174 = _5106;
                          _5175 = _5107;
                          _5176 = _5108;
                          _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                          _5178 = _5132;
                          _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                          _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                          _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                        } else {
                          _5174 = _5106;
                          _5175 = _5107;
                          _5176 = _5108;
                          _5177 = _4460;
                          _5178 = _4459;
                          _5179 = _5103;
                          _5180 = _5104;
                          _5181 = _5105;
                        }
                      }
                    }
                  } else {
                    _5068 = _5027;
                    _5069 = _5028;
                    _5070 = _5029;
                    if (_4300 == 65) {
                      _5073 = _5068;
                      _5074 = _5069;
                      _5075 = _5070;
                      _5080 = max(1e-06f, _exposure2.x);
                      _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                      _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                      _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                      _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                      _5177 = _4460;
                      _5178 = _4459;
                      _5179 = _5073;
                      _5180 = _5074;
                      _5181 = _5075;
                    } else {
                      _5103 = _5068;
                      _5104 = _5069;
                      _5105 = _5070;
                      _5106 = _4981;
                      _5107 = _4981;
                      _5108 = _4981;
                      if (_4338) {
                        _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                        _5115 = _1816 - (_5111 * _4333);
                        _5116 = _1817 - (_5111 * _4334);
                        _5117 = _1818 - (_5111 * _4335);
                        _5118 = _4439 - _5115;
                        _5119 = _4440 - _5116;
                        _5120 = _4441 - _5117;
                        _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                        _5123 = _5118 * _5122;
                        _5124 = _5119 * _5122;
                        _5125 = _5120 * _5122;
                        _5126 = -0.0f - _5115;
                        _5127 = -0.0f - _5116;
                        _5128 = -0.0f - _5117;
                        _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                        _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                        _5134 = saturate(_4455);  // [sem: _4455_sat]
                        _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                        _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                        _5174 = _5106;
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                        _5178 = _5132;
                        _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                        _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                        _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                      } else {
                        _5174 = _5106;
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _4460;
                        _5178 = _4459;
                        _5179 = _5103;
                        _5180 = _5104;
                        _5181 = _5105;
                      }
                    }
                  }
                }
              } else {
                _5174 = _4755;
                _5175 = _4756;
                _5176 = _4757;
                _5177 = _4460;
                _5178 = _4459;
                _5179 = _4752;
                _5180 = _4753;
                _5181 = _4754;
              }
              _5203 = select(_4761, _4932, _5179) * _3961;
              _5204 = select(_4761, _4933, _5180) * _3962;
              _5205 = select(_4761, _4934, _5181) * _3963;
              _5213 = _5177;
              _5214 = _5178;
              _5215 = select(_4761, 0.0f, _4749);
              _5216 = select(_4761, 0.0f, _4750);
              _5217 = select(_4761, 0.0f, _4751);
              _5218 = select(_4761, (_5203 + _4929), _5203);
              _5219 = select(_4761, (_5204 + _4930), _5204);
              _5220 = select(_4761, (_5205 + _4931), _5205);
              _5221 = (select(_4761, _4935, (-0.0f - min(-0.0f, (-0.0f - _5174)))) * _3961);
              _5222 = (select(_4761, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
              _5223 = (select(_4761, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
            } else {
              _5213 = _4460;
              _5214 = _4459;
              _5215 = _4749;
              _5216 = _4750;
              _5217 = _4751;
              _5218 = _4752;
              _5219 = _4753;
              _5220 = _4754;
              _5221 = _4755;
              _5222 = _4756;
              _5223 = _4757;
            }
          }
        } else {
          _5213 = _4460;
          _5214 = _4459;
          _5215 = _4749;
          _5216 = _4750;
          _5217 = _4751;
          _5218 = _4752;
          _5219 = _4753;
          _5220 = _4754;
          _5221 = _4755;
          _5222 = _4756;
          _5223 = _4757;
        }
      } else {
        _5213 = _4460;
        _5214 = _4459;
        _5215 = _4736;
        _5216 = _4737;
        _5217 = _4738;
        _5218 = _4745;
        _5219 = _4746;
        _5220 = _4747;
        _5221 = _4725;
        _5222 = _4727;
        _5223 = _4729;
      }
    } else {
      _4749 = 0.0f;
      _4750 = 0.0f;
      _4751 = 0.0f;
      _4752 = 0.0f;
      _4753 = 0.0f;
      _4754 = 0.0f;
      _4755 = 0.0f;
      _4756 = 0.0f;
      _4757 = 0.0f;
      if (!_4464) {
        _4759 = (_4300 == 33);
        _4760 = (_4300 == 54);
        _4761 = _4759 || _4760;
        if (_4761) {
          _4776 = (saturate(_4454) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4304) + 1.0f);
          _4782 = max(dot(float3(_4251, _4252, _4253), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4783 = sqrt(_4251);
          _4784 = sqrt(_4252);
          _4785 = sqrt(_4253);
          _4786 = _4783 - _4782;
          _4787 = _4784 - _4782;
          _4788 = _4785 - _4782;
          _4795 = saturate(1.0f - (pow(_4457, 4.0f)));  // [sem: expr_sat]
          _4808 = (((_4787 * _4301) + _4782) + ((_4787 * (_4304 - _4301)) * _4795)) * _4302;
          _4811 = saturate(1.0f - saturate(_4460));  // [sem: expr_sat]
          _4812 = _4811 * _4811;
          _4814 = (_4812 * _4812) * _4811;
          _4817 = _4814 * saturate(_4808 * 50.0f);
          _4818 = 1.0f - _4814;
          _4819 = _4818 * _4302;
          _4823 = (_4819 * (((_4786 * _4301) + _4782) + (_4795 * (_4786 * (_4304 - _4301))))) + _4817;
          _4824 = (_4818 * _4808) + _4817;
          _4825 = (_4819 * (((_4788 * _4301) + _4782) + ((_4788 * (_4304 - _4301)) * _4795))) + _4817;
          _4826 = min(_4459, 0.9999f);
          _4827 = _4826 * _4826;
          _4828 = 1.0f - _4827;
          _4840 = (((exp2(((-0.0f - _4827) / (_4828 * _4396)) * 1.442695f) * 4.0f) / (_4828 * _4828)) + 1.0f) / ((_4396 * 12.566371f) + 3.1415927f);
          _4844 = ((_4457 + _4455) - (_4457 * _4455)) * 4.0f;
          _4848 = (_4823 * _4840) / _4844;
          _4849 = (_4824 * _4840) / _4844;
          _4850 = (_4825 * _4840) / _4844;
          _4851 = 1.0f - _4395;
          _4863 = (((_4459 * _4396) - _4459) * _4459) + 1.0f;
          _4867 = (_4396 / ((_4863 * _4863) * 3.1415927f)) * (0.5f / ((((_4457 * _4851) + _4395) * _4454) + (_4457 * ((_4454 * _4851) + _4395))));
          _4883 = saturate(_4455);  // [sem: _4455_sat]
          _4888 = (_4303 * 1.5f) + 2.5f;
          _4889 = _4888 * _4888;
          _4899 = (max(0.0f, (0.3f - _4454)) * 0.25f) * ((exp2(_4889 * -0.48089835f) * 3.0f) + exp2(_4889 * -1.442695f));
          _4924 = (((1.0f - _4304) * 0.4774648f) * saturate(_4303)) * saturate((pow(_4459, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4454))) * 3.0f));
          _4929 = (_4924 * _4783);
          _4930 = (_4924 * _4784);
          _4931 = (_4924 * _4785);
          _4932 = ((((max((_4867 * _4823), 0.0f) - _4848) * _4301) + _4848) * _4883);
          _4933 = ((((max((_4867 * _4824), 0.0f) - _4849) * _4301) + _4849) * _4883);
          _4934 = ((((max((_4867 * _4825), 0.0f) - _4850) * _4301) + _4850) * _4883);
          _4935 = (((_4783 * _3961) * _4899) + _4776);
          _4936 = (((_4784 * _3962) * _4899) + _4776);
          _4937 = (((_4785 * _3963) * _4899) + _4776);
          if (!_4759) {
            if (_4760) {
              _5103 = _4752;
              _5104 = _4753;
              _5105 = _4754;
              _5106 = _4755;
              _5107 = _4756;
              _5108 = _4757;
              if (_4338) {
                _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                _5115 = _1816 - (_5111 * _4333);
                _5116 = _1817 - (_5111 * _4334);
                _5117 = _1818 - (_5111 * _4335);
                _5118 = _4439 - _5115;
                _5119 = _4440 - _5116;
                _5120 = _4441 - _5117;
                _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                _5123 = _5118 * _5122;
                _5124 = _5119 * _5122;
                _5125 = _5120 * _5122;
                _5126 = -0.0f - _5115;
                _5127 = -0.0f - _5116;
                _5128 = -0.0f - _5117;
                _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                _5134 = saturate(_4455);  // [sem: _4455_sat]
                _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                _5174 = _5106;
                _5175 = _5107;
                _5176 = _5108;
                _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                _5178 = _5132;
                _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
              } else {
                _5174 = _5106;
                _5175 = _5107;
                _5176 = _5108;
                _5177 = _4460;
                _5178 = _4459;
                _5179 = _5103;
                _5180 = _5104;
                _5181 = _5105;
              }
            } else {
              _4940 = saturate(_4454);  // [sem: _4454_sat]
              _4941 = 1.0f - _4396;
              _4942 = 1.0f - _4462;
              _4943 = _4942 * _4942;
              _4946 = ((_4943 * _4943) * _4942) + _4462;
              _4947 = 1.0f - _4940;
              _4948 = _4947 * _4947;
              _4953 = 1.0f - _4457;
              _4954 = _4953 * _4953;
              _4981 = (_4940 * 0.31830987f) * ((((_4462 * ((((_4941 * 34.5f) + -59.0f) * _4941) + 24.5f)) * exp2(-0.0f - (max(((_4941 * 73.2f) + -21.2f), 8.9f) * sqrt(_4459)))) + _4946) + ((((1.0f - ((_4948 * _4948) * (_4947 * 0.75f))) * (1.0f - ((_4954 * _4954) * (_4953 * 0.75f)))) - _4946) * saturate((_4941 * 2.2f) + -0.5f)));
              _4984 = saturate(1.0f - saturate(_4460));  // [sem: expr_sat]
              _4985 = _4984 * _4984;
              _4987 = (_4985 * _4985) * _4984;
              _4990 = _4987 * saturate(_4393 * 50.0f);
              _4991 = 1.0f - _4987;
              _4995 = (_4991 * _4392) + _4990;
              _4996 = (_4991 * _4393) + _4990;
              _4997 = (_4991 * _4394) + _4990;
              if (!(_4300 == 29)) {
                _4999 = saturate(_4455);  // [sem: _4455_sat]
                _5000 = 1.0f - _4395;
                _5012 = (((_4459 * _4396) - _4459) * _4459) + 1.0f;
                _5016 = (_4396 / ((_5012 * _5012) * 3.1415927f)) * (0.5f / ((((_4457 * _5000) + _4395) * _4455) + (_4457 * ((_4455 * _5000) + _4395))));
                _5027 = (max((_5016 * _4995), 0.0f) * _4999);
                _5028 = (max((_5016 * _4996), 0.0f) * _4999);
                _5029 = (max((_5016 * _4997), 0.0f) * _4999);
              } else {
                _5027 = 0.0f;
                _5028 = 0.0f;
                _5029 = 0.0f;
              }
              if (_4369) {
                if (_4300 == 65) {
                  _5073 = _5027;
                  _5074 = _5028;
                  _5075 = _5029;
                  _5080 = max(1e-06f, _exposure2.x);
                  _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                  _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                  _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                  _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                  _5177 = _4460;
                  _5178 = _4459;
                  _5179 = _5073;
                  _5180 = _5074;
                  _5181 = _5075;
                } else {
                  _5037 = 1.0f - _4401;
                  _5049 = (((_4459 * _4402) - _4459) * _4459) + 1.0f;
                  _5053 = (_4402 / ((_5049 * _5049) * 3.1415927f)) * (0.5f / ((((_4457 * _5037) + _4401) * _4455) + (_4457 * ((_4455 * _5037) + _4401))));
                  _5060 = saturate(_4455) * 0.39990234f;
                  _5068 = ((max((_5053 * _4995), 0.0f) * _5060) + (_5027 * 0.60009766f));
                  _5069 = ((max((_5053 * _4996), 0.0f) * _5060) + (_5028 * 0.60009766f));
                  _5070 = ((max((_5053 * _4997), 0.0f) * _5060) + (_5029 * 0.60009766f));
                  if (_4300 == 65) {
                    _5073 = _5068;
                    _5074 = _5069;
                    _5075 = _5070;
                    _5080 = max(1e-06f, _exposure2.x);
                    _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                    _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                    _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                    _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                    _5177 = _4460;
                    _5178 = _4459;
                    _5179 = _5073;
                    _5180 = _5074;
                    _5181 = _5075;
                  } else {
                    _5103 = _5068;
                    _5104 = _5069;
                    _5105 = _5070;
                    _5106 = _4981;
                    _5107 = _4981;
                    _5108 = _4981;
                    if (_4338) {
                      _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                      _5115 = _1816 - (_5111 * _4333);
                      _5116 = _1817 - (_5111 * _4334);
                      _5117 = _1818 - (_5111 * _4335);
                      _5118 = _4439 - _5115;
                      _5119 = _4440 - _5116;
                      _5120 = _4441 - _5117;
                      _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                      _5123 = _5118 * _5122;
                      _5124 = _5119 * _5122;
                      _5125 = _5120 * _5122;
                      _5126 = -0.0f - _5115;
                      _5127 = -0.0f - _5116;
                      _5128 = -0.0f - _5117;
                      _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                      _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                      _5134 = saturate(_4455);  // [sem: _4455_sat]
                      _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                      _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                      _5174 = _5106;
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                      _5178 = _5132;
                      _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                      _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                      _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                    } else {
                      _5174 = _5106;
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _4460;
                      _5178 = _4459;
                      _5179 = _5103;
                      _5180 = _5104;
                      _5181 = _5105;
                    }
                  }
                }
              } else {
                _5068 = _5027;
                _5069 = _5028;
                _5070 = _5029;
                if (_4300 == 65) {
                  _5073 = _5068;
                  _5074 = _5069;
                  _5075 = _5070;
                  _5080 = max(1e-06f, _exposure2.x);
                  _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                  _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                  _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                  _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                  _5177 = _4460;
                  _5178 = _4459;
                  _5179 = _5073;
                  _5180 = _5074;
                  _5181 = _5075;
                } else {
                  _5103 = _5068;
                  _5104 = _5069;
                  _5105 = _5070;
                  _5106 = _4981;
                  _5107 = _4981;
                  _5108 = _4981;
                  if (_4338) {
                    _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                    _5115 = _1816 - (_5111 * _4333);
                    _5116 = _1817 - (_5111 * _4334);
                    _5117 = _1818 - (_5111 * _4335);
                    _5118 = _4439 - _5115;
                    _5119 = _4440 - _5116;
                    _5120 = _4441 - _5117;
                    _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                    _5123 = _5118 * _5122;
                    _5124 = _5119 * _5122;
                    _5125 = _5120 * _5122;
                    _5126 = -0.0f - _5115;
                    _5127 = -0.0f - _5116;
                    _5128 = -0.0f - _5117;
                    _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                    _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                    _5134 = saturate(_4455);  // [sem: _4455_sat]
                    _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                    _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                    _5174 = _5106;
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                    _5178 = _5132;
                    _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                    _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                    _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                  } else {
                    _5174 = _5106;
                    _5175 = _5107;
                    _5176 = _5108;
                    _5177 = _4460;
                    _5178 = _4459;
                    _5179 = _5103;
                    _5180 = _5104;
                    _5181 = _5105;
                  }
                }
              }
            }
          } else {
            _5174 = _4755;
            _5175 = _4756;
            _5176 = _4757;
            _5177 = _4460;
            _5178 = _4459;
            _5179 = _4752;
            _5180 = _4753;
            _5181 = _4754;
          }
          _5203 = select(_4761, _4932, _5179) * _3961;
          _5204 = select(_4761, _4933, _5180) * _3962;
          _5205 = select(_4761, _4934, _5181) * _3963;
          _5213 = _5177;
          _5214 = _5178;
          _5215 = select(_4761, 0.0f, _4749);
          _5216 = select(_4761, 0.0f, _4750);
          _5217 = select(_4761, 0.0f, _4751);
          _5218 = select(_4761, (_5203 + _4929), _5203);
          _5219 = select(_4761, (_5204 + _4930), _5204);
          _5220 = select(_4761, (_5205 + _4931), _5205);
          _5221 = (select(_4761, _4935, (-0.0f - min(-0.0f, (-0.0f - _5174)))) * _3961);
          _5222 = (select(_4761, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
          _5223 = (select(_4761, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
        } else {
          if ((_4454 > 0.0f) || (_4455 > 0.0f)) {
            _4929 = 0.0f;
            _4930 = 0.0f;
            _4931 = 0.0f;
            _4932 = 0.0f;
            _4933 = 0.0f;
            _4934 = 0.0f;
            _4935 = 0.0f;
            _4936 = 0.0f;
            _4937 = 0.0f;
            if (!_4759) {
              if (_4760) {
                _5103 = _4752;
                _5104 = _4753;
                _5105 = _4754;
                _5106 = _4755;
                _5107 = _4756;
                _5108 = _4757;
                if (_4338) {
                  _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                  _5115 = _1816 - (_5111 * _4333);
                  _5116 = _1817 - (_5111 * _4334);
                  _5117 = _1818 - (_5111 * _4335);
                  _5118 = _4439 - _5115;
                  _5119 = _4440 - _5116;
                  _5120 = _4441 - _5117;
                  _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                  _5123 = _5118 * _5122;
                  _5124 = _5119 * _5122;
                  _5125 = _5120 * _5122;
                  _5126 = -0.0f - _5115;
                  _5127 = -0.0f - _5116;
                  _5128 = -0.0f - _5117;
                  _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                  _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                  _5134 = saturate(_4455);  // [sem: _4455_sat]
                  _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                  _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                  _5174 = _5106;
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                  _5178 = _5132;
                  _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                  _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                  _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                } else {
                  _5174 = _5106;
                  _5175 = _5107;
                  _5176 = _5108;
                  _5177 = _4460;
                  _5178 = _4459;
                  _5179 = _5103;
                  _5180 = _5104;
                  _5181 = _5105;
                }
              } else {
                _4940 = saturate(_4454);  // [sem: _4454_sat]
                _4941 = 1.0f - _4396;
                _4942 = 1.0f - _4462;
                _4943 = _4942 * _4942;
                _4946 = ((_4943 * _4943) * _4942) + _4462;
                _4947 = 1.0f - _4940;
                _4948 = _4947 * _4947;
                _4953 = 1.0f - _4457;
                _4954 = _4953 * _4953;
                _4981 = (_4940 * 0.31830987f) * ((((_4462 * ((((_4941 * 34.5f) + -59.0f) * _4941) + 24.5f)) * exp2(-0.0f - (max(((_4941 * 73.2f) + -21.2f), 8.9f) * sqrt(_4459)))) + _4946) + ((((1.0f - ((_4948 * _4948) * (_4947 * 0.75f))) * (1.0f - ((_4954 * _4954) * (_4953 * 0.75f)))) - _4946) * saturate((_4941 * 2.2f) + -0.5f)));
                _4984 = saturate(1.0f - saturate(_4460));  // [sem: expr_sat]
                _4985 = _4984 * _4984;
                _4987 = (_4985 * _4985) * _4984;
                _4990 = _4987 * saturate(_4393 * 50.0f);
                _4991 = 1.0f - _4987;
                _4995 = (_4991 * _4392) + _4990;
                _4996 = (_4991 * _4393) + _4990;
                _4997 = (_4991 * _4394) + _4990;
                if (!(_4300 == 29)) {
                  _4999 = saturate(_4455);  // [sem: _4455_sat]
                  _5000 = 1.0f - _4395;
                  _5012 = (((_4459 * _4396) - _4459) * _4459) + 1.0f;
                  _5016 = (_4396 / ((_5012 * _5012) * 3.1415927f)) * (0.5f / ((((_4457 * _5000) + _4395) * _4455) + (_4457 * ((_4455 * _5000) + _4395))));
                  _5027 = (max((_5016 * _4995), 0.0f) * _4999);
                  _5028 = (max((_5016 * _4996), 0.0f) * _4999);
                  _5029 = (max((_5016 * _4997), 0.0f) * _4999);
                } else {
                  _5027 = 0.0f;
                  _5028 = 0.0f;
                  _5029 = 0.0f;
                }
                if (_4369) {
                  if (_4300 == 65) {
                    _5073 = _5027;
                    _5074 = _5028;
                    _5075 = _5029;
                    _5080 = max(1e-06f, _exposure2.x);
                    _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                    _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                    _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                    _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                    _5177 = _4460;
                    _5178 = _4459;
                    _5179 = _5073;
                    _5180 = _5074;
                    _5181 = _5075;
                  } else {
                    _5037 = 1.0f - _4401;
                    _5049 = (((_4459 * _4402) - _4459) * _4459) + 1.0f;
                    _5053 = (_4402 / ((_5049 * _5049) * 3.1415927f)) * (0.5f / ((((_4457 * _5037) + _4401) * _4455) + (_4457 * ((_4455 * _5037) + _4401))));
                    _5060 = saturate(_4455) * 0.39990234f;
                    _5068 = ((max((_5053 * _4995), 0.0f) * _5060) + (_5027 * 0.60009766f));
                    _5069 = ((max((_5053 * _4996), 0.0f) * _5060) + (_5028 * 0.60009766f));
                    _5070 = ((max((_5053 * _4997), 0.0f) * _5060) + (_5029 * 0.60009766f));
                    if (_4300 == 65) {
                      _5073 = _5068;
                      _5074 = _5069;
                      _5075 = _5070;
                      _5080 = max(1e-06f, _exposure2.x);
                      _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                      _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                      _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                      _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                      _5177 = _4460;
                      _5178 = _4459;
                      _5179 = _5073;
                      _5180 = _5074;
                      _5181 = _5075;
                    } else {
                      _5103 = _5068;
                      _5104 = _5069;
                      _5105 = _5070;
                      _5106 = _4981;
                      _5107 = _4981;
                      _5108 = _4981;
                      if (_4338) {
                        _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                        _5115 = _1816 - (_5111 * _4333);
                        _5116 = _1817 - (_5111 * _4334);
                        _5117 = _1818 - (_5111 * _4335);
                        _5118 = _4439 - _5115;
                        _5119 = _4440 - _5116;
                        _5120 = _4441 - _5117;
                        _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                        _5123 = _5118 * _5122;
                        _5124 = _5119 * _5122;
                        _5125 = _5120 * _5122;
                        _5126 = -0.0f - _5115;
                        _5127 = -0.0f - _5116;
                        _5128 = -0.0f - _5117;
                        _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                        _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                        _5134 = saturate(_4455);  // [sem: _4455_sat]
                        _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                        _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                        _5174 = _5106;
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                        _5178 = _5132;
                        _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                        _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                        _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                      } else {
                        _5174 = _5106;
                        _5175 = _5107;
                        _5176 = _5108;
                        _5177 = _4460;
                        _5178 = _4459;
                        _5179 = _5103;
                        _5180 = _5104;
                        _5181 = _5105;
                      }
                    }
                  }
                } else {
                  _5068 = _5027;
                  _5069 = _5028;
                  _5070 = _5029;
                  if (_4300 == 65) {
                    _5073 = _5068;
                    _5074 = _5069;
                    _5075 = _5070;
                    _5080 = max(1e-06f, _exposure2.x);
                    _5089 = ((_4940 * 50.265484f) * exp2(log2(saturate(dot(float3(_4333, _4334, _4335), float3(_1816, _1817, _1818)))) * 16.0f)) / (((_5080 * _5080) * 1e+06f) + 1.0f);
                    _5174 = ((((_5089 * _4251) - _4981) * _4299) + _4981);
                    _5175 = ((((_5089 * _4252) - _4981) * _4299) + _4981);
                    _5176 = ((((_5089 * _4253) - _4981) * _4299) + _4981);
                    _5177 = _4460;
                    _5178 = _4459;
                    _5179 = _5073;
                    _5180 = _5074;
                    _5181 = _5075;
                  } else {
                    _5103 = _5068;
                    _5104 = _5069;
                    _5105 = _5070;
                    _5106 = _4981;
                    _5107 = _4981;
                    _5108 = _4981;
                    if (_4338) {
                      _5111 = dot(float3(_1816, _1817, _1818), float3(_4333, _4334, _4335)) * 2.0f;
                      _5115 = _1816 - (_5111 * _4333);
                      _5116 = _1817 - (_5111 * _4334);
                      _5117 = _1818 - (_5111 * _4335);
                      _5118 = _4439 - _5115;
                      _5119 = _4440 - _5116;
                      _5120 = _4441 - _5117;
                      _5122 = rsqrt(dot(float3(_5118, _5119, _5120), float3(_5118, _5119, _5120)));  // [sem: invLength]
                      _5123 = _5118 * _5122;
                      _5124 = _5119 * _5122;
                      _5125 = _5120 * _5122;
                      _5126 = -0.0f - _5115;
                      _5127 = -0.0f - _5116;
                      _5128 = -0.0f - _5117;
                      _5130 = saturate(dot(float3(_4283, _4284, _4285), float3(_5126, _5127, _5128)));  // [sem: expr_sat]
                      _5132 = saturate(dot(float3(_4333, _4334, _4335), float3(_5123, _5124, _5125)));  // [sem: expr_sat]
                      _5134 = saturate(_4455);  // [sem: _4455_sat]
                      _5145 = 1.0f - ((_5132 * _5132) * 0.9f);
                      _5148 = (0.03183099f / (_5145 * _5145)) * (0.5f / ((((_5130 * 0.9f) + 0.1f) * _4455) + (_5130 * ((_4455 * 0.9f) + 0.1f))));
                      _5174 = _5106;
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = dot(float3(_5126, _5127, _5128), float3(_5123, _5124, _5125));
                      _5178 = _5132;
                      _5179 = (((float(half(max((_5148 * _4251), 0.0f) * _5134)) - _5103) * 0.875f) + _5103);
                      _5180 = (((float(half(max((_5148 * _4252), 0.0f) * _5134)) - _5104) * 0.875f) + _5104);
                      _5181 = (((float(half(max((_5148 * _4253), 0.0f) * _5134)) - _5105) * 0.875f) + _5105);
                    } else {
                      _5174 = _5106;
                      _5175 = _5107;
                      _5176 = _5108;
                      _5177 = _4460;
                      _5178 = _4459;
                      _5179 = _5103;
                      _5180 = _5104;
                      _5181 = _5105;
                    }
                  }
                }
              }
            } else {
              _5174 = _4755;
              _5175 = _4756;
              _5176 = _4757;
              _5177 = _4460;
              _5178 = _4459;
              _5179 = _4752;
              _5180 = _4753;
              _5181 = _4754;
            }
            _5203 = select(_4761, _4932, _5179) * _3961;
            _5204 = select(_4761, _4933, _5180) * _3962;
            _5205 = select(_4761, _4934, _5181) * _3963;
            _5213 = _5177;
            _5214 = _5178;
            _5215 = select(_4761, 0.0f, _4749);
            _5216 = select(_4761, 0.0f, _4750);
            _5217 = select(_4761, 0.0f, _4751);
            _5218 = select(_4761, (_5203 + _4929), _5203);
            _5219 = select(_4761, (_5204 + _4930), _5204);
            _5220 = select(_4761, (_5205 + _4931), _5205);
            _5221 = (select(_4761, _4935, (-0.0f - min(-0.0f, (-0.0f - _5174)))) * _3961);
            _5222 = (select(_4761, _4936, (-0.0f - min(-0.0f, (-0.0f - _5175)))) * _3962);
            _5223 = (select(_4761, _4937, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3963);
          } else {
            _5213 = _4460;
            _5214 = _4459;
            _5215 = _4749;
            _5216 = _4750;
            _5217 = _4751;
            _5218 = _4752;
            _5219 = _4753;
            _5220 = _4754;
            _5221 = _4755;
            _5222 = _4756;
            _5223 = _4757;
          }
        }
      } else {
        _5213 = _4460;
        _5214 = _4459;
        _5215 = _4749;
        _5216 = _4750;
        _5217 = _4751;
        _5218 = _4752;
        _5219 = _4753;
        _5220 = _4754;
        _5221 = _4755;
        _5222 = _4756;
        _5223 = _4757;
      }
    }
    if (_4422) {
      _5227 = max(0.0f, (0.3f - _4454)) * 0.23190688f;
      _5235 = ((_5227 * _3961) + _5221);
      _5236 = ((_5227 * _3962) + _5222);
      _5237 = ((_5227 * _3963) + _5223);
    } else {
      _5235 = _5221;
      _5236 = _5222;
      _5237 = _5223;
    }
    _5239 = 1.0f - (_5213 * 0.85f);
    if (_4369) {
      _5243 = max(4.0f, _4427);
      _5244 = _5243 * _5243;
      _5246 = exp2(_5244 * -225.4211f);
      _5251 = exp2(_5244 * -29.807749f);
      _5259 = exp2(_5244 * -7.7149463f);
      _5265 = exp2(_5244 * -2.5444357f);
      _5267 = _5265 * 0.007f;
      _5272 = exp2(_5244 * -0.72497237f);
      _5287 = saturate(dot(float3(_4439, _4440, _4441), float3((-0.0f - _3440), (-0.0f - _3441), (-0.0f - _3442))) + 0.3f) * 0.31830987f;
      _5580 = _3961;
      _5581 = _3962;
      _5582 = _3963;
      _5583 = _5215;
      _5584 = _5216;
      _5585 = _5217;
      _5586 = ((_5287 * ((((((_5251 * 0.1f) + (_5246 * 0.233f)) + (_5259 * 0.118f)) + (_5265 * 0.113f)) + (_5272 * 0.358f)) + (exp2(_5244 * -0.19469568f) * 0.078f))) + _5235);
      _5587 = ((_5287 * (((((_5251 * 0.336f) + (_5246 * 0.455f)) + (_5259 * 0.198f)) + _5267) + (_5272 * 0.004f))) + _5236);
      _5588 = ((_5287 * (((_5251 * 0.344f) + (_5246 * 0.649f)) + _5267)) + _5237);
      _5589 = _5586 * _4443;
      _5590 = _5587 * _4444;
      _5591 = _5588 * _4445;
      _5593 = (_5218 * _4443) * _5580;
      _5595 = (_5219 * _4444) * _5581;
      _5597 = (_5220 * _4445) * _5582;
      if (_4398) {
        _5599 = _5593;
        _5600 = _5595;
        _5601 = _5597;
        _5602 = _5589;
        _5603 = _5590;
        _5604 = _5591;
        _5605 = _5583;
        _5606 = _5584;
        _5607 = _5585;
        _5608 = _5580;
        _5609 = _5581;
        _5610 = _5582;
        if ((_123 < 1000.0f) && (_3948 == 0.0h)) {
          if (!(abs(_3441) > 0.99f)) {
            _5618 = -0.0f - _3442;
            _5620 = rsqrt(dot(float3(_5618, 0.0f, _3440), float3(_5618, 0.0f, _3440)));  // [sem: invLength]
            _5624 = (_5620 * _5618);
            _5625 = (_5620 * _3440);
          } else {
            _5624 = 1.0f;
            _5625 = 0.0f;
          }
          _5627 = -0.0f - (_3441 * _5625);
          _5630 = (_5625 * _3440) - (_5624 * _3442);
          _5631 = _5624 * _3441;
          _5633 = rsqrt(dot(float3(_5627, _5630, _5631), float3(_5627, _5630, _5631)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5641 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5624, 0.0f, _5625), float3(_4041, _4042, _4044)), dot(float3((_5633 * _5627), (_5630 * _5633), (_5633 * _5631)), float3(_4041, _4042, _4044))), 0.0f);
          _5645 = _5641.x + -0.5f;
          _5646 = _5641.y + -0.5f;
          _5647 = _5641.z + -0.5f;
          _5649 = rsqrt(dot(float3(_5645, _5646, _5647), float3(_5645, _5646, _5647)));  // [sem: invLength]
          _5653 = (_5645 * _5649) + _4333;
          _5654 = (_5646 * _5649) + _4334;
          _5655 = (_5647 * _5649) + _4335;
          _5657 = rsqrt(dot(float3(_5653, _5654, _5655), float3(_5653, _5654, _5655)));  // [sem: invLength]
          _5658 = _5653 * _5657;
          _5659 = _5654 * _5657;
          _5660 = _5655 * _5657;
          _5672 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5673 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
          _5676 = saturate(_5672 * _5672);  // [sem: expr_sat]
          _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
          _5691 = dot(float3((-0.0f - _5658), (-0.0f - _5659), (-0.0f - _5660)), float3(_4439, _4440, _4441));
          _5693 = saturate(dot(float3(_5658, _5659, _5660), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
          _5695 = saturate(1.0f - _5213);  // [sem: expr_sat]
          _5696 = _5695 * _5695;
          _5698 = (_5696 * _5696) * _5695;
          _5714 = 1.0f - ((_5214 * _5214) * 0.9999f);
          _5721 = (max((((3.1830987e-05f / (_5714 * _5714)) * (0.5f / ((((_5693 * 0.9999f) + 0.0001f) * _5691) + (_5693 * ((_5691 * 0.9999f) + 0.0001f))))) * (lerp(_5698, 1.0f, 0.08f))), 0.0f) * saturate(_5691)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5658, _5659, _5660)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5726 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))) * (1.0f - ((_5676 * _5676) * (3.0f - (_5676 * 2.0f)))));
          _5740 = _5602;
          _5741 = _5603;
          _5742 = _5604;
          _5743 = _5605;
          _5744 = _5606;
          _5745 = _5607;
          _5746 = ((((_5726 * _4443) * _5608) * _5721) + _5599);
          _5747 = ((((_5726 * _4444) * _5609) * _5721) + _5600);
          _5748 = ((((_5726 * _4445) * _5610) * _5721) + _5601);
        } else {
          _5740 = _5602;
          _5741 = _5603;
          _5742 = _5604;
          _5743 = _5605;
          _5744 = _5606;
          _5745 = _5607;
          _5746 = _5599;
          _5747 = _5600;
          _5748 = _5601;
        }
      } else {
        _5740 = _5589;
        _5741 = _5590;
        _5742 = _5591;
        _5743 = _5583;
        _5744 = _5584;
        _5745 = _5585;
        _5746 = _5593;
        _5747 = _5595;
        _5748 = _5597;
      }
    } else {
      if (_4465) {
        _5297 = dot(float3(_4251, _4252, _4253), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5300 = _5297 + (_1751 - (_5297 * _1751));
        _5302 = saturate(_123 + -7.0f);  // [sem: expr_sat]
        _5318 = (((pow(_3961, 1.2f)) - _3961) * _5302) + _3961;
        _5319 = (((pow(_3962, 1.2f)) - _3962) * _5302) + _3962;
        _5320 = (((pow(_3963, 1.2f)) - _3963) * _5302) + _3963;
        _5327 = saturate(abs(dot(float3(_4439, _4440, _4441), float3(_1699, _1700, _1701))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5336 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5327, _4261, saturate(sqrt(sqrt(_4251)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5339 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5327, _4261, saturate(sqrt(sqrt(_4252)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5342 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5327, _4261, saturate(sqrt(sqrt(_4253)))), 0.0f);
        _5351 = min(0.99f, _5336.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5352 = min(0.99f, _5339.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5353 = min(0.99f, _5342.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5354 = min(0.99f, _5336.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5355 = min(0.99f, _5339.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5356 = min(0.99f, _5342.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5357 = _5351 * _5351;
        _5358 = _5352 * _5352;
        _5359 = _5353 * _5353;
        _5360 = _5354 * _5354;
        _5361 = _5355 * _5355;
        _5362 = _5356 * _5356;
        _5363 = _5360 * _5354;
        _5364 = _5361 * _5355;
        _5365 = _5362 * _5356;
        _5366 = 1.0f - _5357;
        _5367 = 1.0f - _5358;
        _5368 = 1.0f - _5359;
        _5378 = _5366 * _5366;
        _5379 = _5367 * _5367;
        _5380 = _5368 * _5368;
        _5381 = _5378 * _5366;
        _5382 = _5379 * _5367;
        _5383 = _5380 * _5368;
        _5391 = min(max(_4261, 0.18f), 0.6f);
        _5392 = _5391 * _5391;
        _5393 = _5392 * 0.25f;
        _5394 = _5392 * 4.0f;
        _5396 = (_5352 + _5351) + _5353;
        _5397 = _5351 / _5396;
        _5398 = _5352 / _5396;
        _5399 = _5353 / _5396;
        _5400 = dot(float3(_5392, _5393, _5394), float3(_5397, _5398, _5399));
        _5401 = _5400 * _5400;
        _5405 = (asin(min(max(dot(float3(_1699, _1700, _1701), float3(_1816, _1817, _1818)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1699, _1700, _1701), float3(_4439, _4440, _4441)), -1.0f), 1.0f))) * 0.5f;
        _5406 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5397, _5398, _5399));
        _5416 = _5406 * _5406;
        _5439 = (_5355 + _5354) + _5356;
        _5443 = dot(float3(_5392, _5393, _5394), float3((_5354 / _5439), (_5355 / _5439), (_5356 / _5439)));
        _5447 = sqrt((_5443 * _5443) + (_5401 * 2.0f));
        _5465 = (_5443 * 3.0f) + (_5400 * 2.0f);
        _5472 = (((_5363 + _5354) * ((_5357 * 0.7f) + 1.0f)) * _5447) / ((_5465 * _5363) + _5354);
        _5473 = (((_5364 + _5355) * ((_5358 * 0.7f) + 1.0f)) * _5447) / ((_5465 * _5364) + _5355);
        _5474 = (((_5365 + _5356) * ((_5359 * 0.7f) + 1.0f)) * _5447) / ((_5465 * _5365) + _5356);
        _5478 = _5405 - (((_5416 * (((_5357 * 4.0f) * _5360) + (_5378 * 2.0f))) * (1.0f - ((_5360 * 2.0f) / _5378))) / _5381);
        _5485 = _5405 - (((_5416 * (((_5358 * 4.0f) * _5361) + (_5379 * 2.0f))) * (1.0f - ((_5361 * 2.0f) / _5379))) / _5382);
        _5492 = _5405 - (((_5416 * (((_5359 * 4.0f) * _5362) + (_5380 * 2.0f))) * (1.0f - ((_5362 * 2.0f) / _5380))) / _5383);
        _5502 = ((1.0f - _1697) * 2.1f) * ((_5302 * 0.75f) + 0.25f);
        _5523 = (_1697 * 0.31830987f) * saturate(_4454);
        _5580 = _5318;
        _5581 = _5319;
        _5582 = _5320;
        _5583 = (((_5300 * _4443) * _5318) * ((((((_5363 * _5357) / _5381) + ((_5354 * _5357) / _5366)) * _5502) * exp2((((_5478 * _5478) * -0.5f) / ((_5472 * _5472) + _5401)) * 1.442695f)) + _5215));
        _5584 = (((_5300 * _4444) * _5319) * ((((((_5364 * _5358) / _5382) + ((_5355 * _5358) / _5367)) * _5502) * exp2((((_5485 * _5485) * -0.5f) / ((_5473 * _5473) + _5401)) * 1.442695f)) + _5216));
        _5585 = (((_5300 * _4445) * _5320) * ((((((_5365 * _5359) / _5383) + ((_5356 * _5359) / _5368)) * _5502) * exp2((((_5492 * _5492) * -0.5f) / ((_5474 * _5474) + _5401)) * 1.442695f)) + _5217));
        _5586 = (_5523 * _5318);
        _5587 = (_5523 * _5319);
        _5588 = (_5523 * _5320);
        _5589 = _5586 * _4443;
        _5590 = _5587 * _4444;
        _5591 = _5588 * _4445;
        _5593 = (_5218 * _4443) * _5580;
        _5595 = (_5219 * _4444) * _5581;
        _5597 = (_5220 * _4445) * _5582;
        if (_4398) {
          _5599 = _5593;
          _5600 = _5595;
          _5601 = _5597;
          _5602 = _5589;
          _5603 = _5590;
          _5604 = _5591;
          _5605 = _5583;
          _5606 = _5584;
          _5607 = _5585;
          _5608 = _5580;
          _5609 = _5581;
          _5610 = _5582;
          if ((_123 < 1000.0f) && (_3948 == 0.0h)) {
            if (!(abs(_3441) > 0.99f)) {
              _5618 = -0.0f - _3442;
              _5620 = rsqrt(dot(float3(_5618, 0.0f, _3440), float3(_5618, 0.0f, _3440)));  // [sem: invLength]
              _5624 = (_5620 * _5618);
              _5625 = (_5620 * _3440);
            } else {
              _5624 = 1.0f;
              _5625 = 0.0f;
            }
            _5627 = -0.0f - (_3441 * _5625);
            _5630 = (_5625 * _3440) - (_5624 * _3442);
            _5631 = _5624 * _3441;
            _5633 = rsqrt(dot(float3(_5627, _5630, _5631), float3(_5627, _5630, _5631)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5641 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5624, 0.0f, _5625), float3(_4041, _4042, _4044)), dot(float3((_5633 * _5627), (_5630 * _5633), (_5633 * _5631)), float3(_4041, _4042, _4044))), 0.0f);
            _5645 = _5641.x + -0.5f;
            _5646 = _5641.y + -0.5f;
            _5647 = _5641.z + -0.5f;
            _5649 = rsqrt(dot(float3(_5645, _5646, _5647), float3(_5645, _5646, _5647)));  // [sem: invLength]
            _5653 = (_5645 * _5649) + _4333;
            _5654 = (_5646 * _5649) + _4334;
            _5655 = (_5647 * _5649) + _4335;
            _5657 = rsqrt(dot(float3(_5653, _5654, _5655), float3(_5653, _5654, _5655)));  // [sem: invLength]
            _5658 = _5653 * _5657;
            _5659 = _5654 * _5657;
            _5660 = _5655 * _5657;
            _5672 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5673 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
            _5676 = saturate(_5672 * _5672);  // [sem: expr_sat]
            _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
            _5691 = dot(float3((-0.0f - _5658), (-0.0f - _5659), (-0.0f - _5660)), float3(_4439, _4440, _4441));
            _5693 = saturate(dot(float3(_5658, _5659, _5660), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
            _5695 = saturate(1.0f - _5213);  // [sem: expr_sat]
            _5696 = _5695 * _5695;
            _5698 = (_5696 * _5696) * _5695;
            _5714 = 1.0f - ((_5214 * _5214) * 0.9999f);
            _5721 = (max((((3.1830987e-05f / (_5714 * _5714)) * (0.5f / ((((_5693 * 0.9999f) + 0.0001f) * _5691) + (_5693 * ((_5691 * 0.9999f) + 0.0001f))))) * (lerp(_5698, 1.0f, 0.08f))), 0.0f) * saturate(_5691)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5658, _5659, _5660)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5726 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))) * (1.0f - ((_5676 * _5676) * (3.0f - (_5676 * 2.0f)))));
            _5740 = _5602;
            _5741 = _5603;
            _5742 = _5604;
            _5743 = _5605;
            _5744 = _5606;
            _5745 = _5607;
            _5746 = ((((_5726 * _4443) * _5608) * _5721) + _5599);
            _5747 = ((((_5726 * _4444) * _5609) * _5721) + _5600);
            _5748 = ((((_5726 * _4445) * _5610) * _5721) + _5601);
          } else {
            _5740 = _5602;
            _5741 = _5603;
            _5742 = _5604;
            _5743 = _5605;
            _5744 = _5606;
            _5745 = _5607;
            _5746 = _5599;
            _5747 = _5600;
            _5748 = _5601;
          }
        } else {
          _5740 = _5589;
          _5741 = _5590;
          _5742 = _5591;
          _5743 = _5583;
          _5744 = _5584;
          _5745 = _5585;
          _5746 = _5593;
          _5747 = _5595;
          _5748 = _5597;
        }
      } else {
        if (_4421) {
          if (_4300 == 97) {
            _5599 = ((_5218 * _4443) * _3961);
            _5600 = ((_5219 * _4444) * _3962);
            _5601 = ((_5220 * _4445) * _3963);
            _5602 = (_5235 * _4443);
            _5603 = (_5236 * _4444);
            _5604 = (_5237 * _4445);
            _5605 = _5215;
            _5606 = _5216;
            _5607 = _5217;
            _5608 = _3961;
            _5609 = _3962;
            _5610 = _3963;
            if ((_123 < 1000.0f) && (_3948 == 0.0h)) {
              if (!(abs(_3441) > 0.99f)) {
                _5618 = -0.0f - _3442;
                _5620 = rsqrt(dot(float3(_5618, 0.0f, _3440), float3(_5618, 0.0f, _3440)));  // [sem: invLength]
                _5624 = (_5620 * _5618);
                _5625 = (_5620 * _3440);
              } else {
                _5624 = 1.0f;
                _5625 = 0.0f;
              }
              _5627 = -0.0f - (_3441 * _5625);
              _5630 = (_5625 * _3440) - (_5624 * _3442);
              _5631 = _5624 * _3441;
              _5633 = rsqrt(dot(float3(_5627, _5630, _5631), float3(_5627, _5630, _5631)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5641 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5624, 0.0f, _5625), float3(_4041, _4042, _4044)), dot(float3((_5633 * _5627), (_5630 * _5633), (_5633 * _5631)), float3(_4041, _4042, _4044))), 0.0f);
              _5645 = _5641.x + -0.5f;
              _5646 = _5641.y + -0.5f;
              _5647 = _5641.z + -0.5f;
              _5649 = rsqrt(dot(float3(_5645, _5646, _5647), float3(_5645, _5646, _5647)));  // [sem: invLength]
              _5653 = (_5645 * _5649) + _4333;
              _5654 = (_5646 * _5649) + _4334;
              _5655 = (_5647 * _5649) + _4335;
              _5657 = rsqrt(dot(float3(_5653, _5654, _5655), float3(_5653, _5654, _5655)));  // [sem: invLength]
              _5658 = _5653 * _5657;
              _5659 = _5654 * _5657;
              _5660 = _5655 * _5657;
              _5672 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5673 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _5676 = saturate(_5672 * _5672);  // [sem: expr_sat]
              _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
              _5691 = dot(float3((-0.0f - _5658), (-0.0f - _5659), (-0.0f - _5660)), float3(_4439, _4440, _4441));
              _5693 = saturate(dot(float3(_5658, _5659, _5660), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
              _5695 = saturate(1.0f - _5213);  // [sem: expr_sat]
              _5696 = _5695 * _5695;
              _5698 = (_5696 * _5696) * _5695;
              _5714 = 1.0f - ((_5214 * _5214) * 0.9999f);
              _5721 = (max((((3.1830987e-05f / (_5714 * _5714)) * (0.5f / ((((_5693 * 0.9999f) + 0.0001f) * _5691) + (_5693 * ((_5691 * 0.9999f) + 0.0001f))))) * (lerp(_5698, 1.0f, 0.08f))), 0.0f) * saturate(_5691)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5658, _5659, _5660)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5726 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))) * (1.0f - ((_5676 * _5676) * (3.0f - (_5676 * 2.0f)))));
              _5740 = _5602;
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = ((((_5726 * _4443) * _5608) * _5721) + _5599);
              _5747 = ((((_5726 * _4444) * _5609) * _5721) + _5600);
              _5748 = ((((_5726 * _4445) * _5610) * _5721) + _5601);
            } else {
              _5740 = _5602;
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = _5599;
              _5747 = _5600;
              _5748 = _5601;
            }
          } else {
            if ((uint)((int)(_4300) + (int)(-105)) < (uint)2) {
              _5740 = (_5235 * _4443);
              _5741 = (_5236 * _4444);
              _5742 = (_5237 * _4445);
              _5743 = _5215;
              _5744 = _5216;
              _5745 = _5217;
              _5746 = ((_5218 * _4443) * _3961);
              _5747 = ((_5219 * _4444) * _3962);
              _5748 = ((_5220 * _4445) * _3963);
            } else {
              if (!(_4427 >= 999.9f)) {
                _5554 = ((max(0.002f, _4427) * 0.4f) / ((_4299 * 100.0f) + 0.1f));
              } else {
                _5554 = 1000.0f;
              }
              _5555 = _5554 * _5554;
              _5565 = (((_4299 * 0.25f) * (0.022082746f / (_5239 * _5239))) * max(0.0f, (0.3f - _4454))) * ((exp2(_5555 * -0.48089835f) * 3.0f) + exp2(_5555 * -1.442695f));
              _5580 = _3961;
              _5581 = _3962;
              _5582 = _3963;
              _5583 = _5215;
              _5584 = _5216;
              _5585 = _5217;
              _5586 = (_5565 + _5235);
              _5587 = (_5565 + _5236);
              _5588 = (_5565 + _5237);
              _5589 = _5586 * _4443;
              _5590 = _5587 * _4444;
              _5591 = _5588 * _4445;
              _5593 = (_5218 * _4443) * _5580;
              _5595 = (_5219 * _4444) * _5581;
              _5597 = (_5220 * _4445) * _5582;
              if (_4398) {
                _5599 = _5593;
                _5600 = _5595;
                _5601 = _5597;
                _5602 = _5589;
                _5603 = _5590;
                _5604 = _5591;
                _5605 = _5583;
                _5606 = _5584;
                _5607 = _5585;
                _5608 = _5580;
                _5609 = _5581;
                _5610 = _5582;
                if ((_123 < 1000.0f) && (_3948 == 0.0h)) {
                  if (!(abs(_3441) > 0.99f)) {
                    _5618 = -0.0f - _3442;
                    _5620 = rsqrt(dot(float3(_5618, 0.0f, _3440), float3(_5618, 0.0f, _3440)));  // [sem: invLength]
                    _5624 = (_5620 * _5618);
                    _5625 = (_5620 * _3440);
                  } else {
                    _5624 = 1.0f;
                    _5625 = 0.0f;
                  }
                  _5627 = -0.0f - (_3441 * _5625);
                  _5630 = (_5625 * _3440) - (_5624 * _3442);
                  _5631 = _5624 * _3441;
                  _5633 = rsqrt(dot(float3(_5627, _5630, _5631), float3(_5627, _5630, _5631)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5641 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5624, 0.0f, _5625), float3(_4041, _4042, _4044)), dot(float3((_5633 * _5627), (_5630 * _5633), (_5633 * _5631)), float3(_4041, _4042, _4044))), 0.0f);
                  _5645 = _5641.x + -0.5f;
                  _5646 = _5641.y + -0.5f;
                  _5647 = _5641.z + -0.5f;
                  _5649 = rsqrt(dot(float3(_5645, _5646, _5647), float3(_5645, _5646, _5647)));  // [sem: invLength]
                  _5653 = (_5645 * _5649) + _4333;
                  _5654 = (_5646 * _5649) + _4334;
                  _5655 = (_5647 * _5649) + _4335;
                  _5657 = rsqrt(dot(float3(_5653, _5654, _5655), float3(_5653, _5654, _5655)));  // [sem: invLength]
                  _5658 = _5653 * _5657;
                  _5659 = _5654 * _5657;
                  _5660 = _5655 * _5657;
                  _5672 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5673 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5676 = saturate(_5672 * _5672);  // [sem: expr_sat]
                  _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
                  _5691 = dot(float3((-0.0f - _5658), (-0.0f - _5659), (-0.0f - _5660)), float3(_4439, _4440, _4441));
                  _5693 = saturate(dot(float3(_5658, _5659, _5660), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
                  _5695 = saturate(1.0f - _5213);  // [sem: expr_sat]
                  _5696 = _5695 * _5695;
                  _5698 = (_5696 * _5696) * _5695;
                  _5714 = 1.0f - ((_5214 * _5214) * 0.9999f);
                  _5721 = (max((((3.1830987e-05f / (_5714 * _5714)) * (0.5f / ((((_5693 * 0.9999f) + 0.0001f) * _5691) + (_5693 * ((_5691 * 0.9999f) + 0.0001f))))) * (lerp(_5698, 1.0f, 0.08f))), 0.0f) * saturate(_5691)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5658, _5659, _5660)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5726 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))) * (1.0f - ((_5676 * _5676) * (3.0f - (_5676 * 2.0f)))));
                  _5740 = _5602;
                  _5741 = _5603;
                  _5742 = _5604;
                  _5743 = _5605;
                  _5744 = _5606;
                  _5745 = _5607;
                  _5746 = ((((_5726 * _4443) * _5608) * _5721) + _5599);
                  _5747 = ((((_5726 * _4444) * _5609) * _5721) + _5600);
                  _5748 = ((((_5726 * _4445) * _5610) * _5721) + _5601);
                } else {
                  _5740 = _5602;
                  _5741 = _5603;
                  _5742 = _5604;
                  _5743 = _5605;
                  _5744 = _5606;
                  _5745 = _5607;
                  _5746 = _5599;
                  _5747 = _5600;
                  _5748 = _5601;
                }
              } else {
                _5740 = _5589;
                _5741 = _5590;
                _5742 = _5591;
                _5743 = _5583;
                _5744 = _5584;
                _5745 = _5585;
                _5746 = _5593;
                _5747 = _5595;
                _5748 = _5597;
              }
            }
          }
        } else {
          _5580 = _3961;
          _5581 = _3962;
          _5582 = _3963;
          _5583 = _5215;
          _5584 = _5216;
          _5585 = _5217;
          _5586 = _5235;
          _5587 = _5236;
          _5588 = _5237;
          _5589 = _5586 * _4443;
          _5590 = _5587 * _4444;
          _5591 = _5588 * _4445;
          _5593 = (_5218 * _4443) * _5580;
          _5595 = (_5219 * _4444) * _5581;
          _5597 = (_5220 * _4445) * _5582;
          if (_4398) {
            _5599 = _5593;
            _5600 = _5595;
            _5601 = _5597;
            _5602 = _5589;
            _5603 = _5590;
            _5604 = _5591;
            _5605 = _5583;
            _5606 = _5584;
            _5607 = _5585;
            _5608 = _5580;
            _5609 = _5581;
            _5610 = _5582;
            if ((_123 < 1000.0f) && (_3948 == 0.0h)) {
              if (!(abs(_3441) > 0.99f)) {
                _5618 = -0.0f - _3442;
                _5620 = rsqrt(dot(float3(_5618, 0.0f, _3440), float3(_5618, 0.0f, _3440)));  // [sem: invLength]
                _5624 = (_5620 * _5618);
                _5625 = (_5620 * _3440);
              } else {
                _5624 = 1.0f;
                _5625 = 0.0f;
              }
              _5627 = -0.0f - (_3441 * _5625);
              _5630 = (_5625 * _3440) - (_5624 * _3442);
              _5631 = _5624 * _3441;
              _5633 = rsqrt(dot(float3(_5627, _5630, _5631), float3(_5627, _5630, _5631)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5641 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5624, 0.0f, _5625), float3(_4041, _4042, _4044)), dot(float3((_5633 * _5627), (_5630 * _5633), (_5633 * _5631)), float3(_4041, _4042, _4044))), 0.0f);
              _5645 = _5641.x + -0.5f;
              _5646 = _5641.y + -0.5f;
              _5647 = _5641.z + -0.5f;
              _5649 = rsqrt(dot(float3(_5645, _5646, _5647), float3(_5645, _5646, _5647)));  // [sem: invLength]
              _5653 = (_5645 * _5649) + _4333;
              _5654 = (_5646 * _5649) + _4334;
              _5655 = (_5647 * _5649) + _4335;
              _5657 = rsqrt(dot(float3(_5653, _5654, _5655), float3(_5653, _5654, _5655)));  // [sem: invLength]
              _5658 = _5653 * _5657;
              _5659 = _5654 * _5657;
              _5660 = _5655 * _5657;
              _5672 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5673 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _5676 = saturate(_5672 * _5672);  // [sem: expr_sat]
              _5677 = saturate(_5673 * _5673);  // [sem: expr_sat]
              _5691 = dot(float3((-0.0f - _5658), (-0.0f - _5659), (-0.0f - _5660)), float3(_4439, _4440, _4441));
              _5693 = saturate(dot(float3(_5658, _5659, _5660), float3(_1816, _1817, _1818)));  // [sem: expr_sat]
              _5695 = saturate(1.0f - _5213);  // [sem: expr_sat]
              _5696 = _5695 * _5695;
              _5698 = (_5696 * _5696) * _5695;
              _5714 = 1.0f - ((_5214 * _5214) * 0.9999f);
              _5721 = (max((((3.1830987e-05f / (_5714 * _5714)) * (0.5f / ((((_5693 * 0.9999f) + 0.0001f) * _5691) + (_5693 * ((_5691 * 0.9999f) + 0.0001f))))) * (lerp(_5698, 1.0f, 0.08f))), 0.0f) * saturate(_5691)) + (exp2(log2(saturate(dot(float3(_1816, _1817, _1818), float3(_5658, _5659, _5660)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5726 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5677 * _5677) * (3.0f - (_5677 * 2.0f)))) * (1.0f - ((_5676 * _5676) * (3.0f - (_5676 * 2.0f)))));
              _5740 = _5602;
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = ((((_5726 * _4443) * _5608) * _5721) + _5599);
              _5747 = ((((_5726 * _4444) * _5609) * _5721) + _5600);
              _5748 = ((((_5726 * _4445) * _5610) * _5721) + _5601);
            } else {
              _5740 = _5602;
              _5741 = _5603;
              _5742 = _5604;
              _5743 = _5605;
              _5744 = _5606;
              _5745 = _5607;
              _5746 = _5599;
              _5747 = _5600;
              _5748 = _5601;
            }
          } else {
            _5740 = _5589;
            _5741 = _5590;
            _5742 = _5591;
            _5743 = _5583;
            _5744 = _5584;
            _5745 = _5585;
            _5746 = _5593;
            _5747 = _5595;
            _5748 = _5597;
          }
        }
      }
    }
    _5755 = _5740 + _3949;
    _5756 = _5741 + _3950;
    _5757 = _5742 + _3951;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5755 += _rndx_foliageTransR;
    _5756 += _rndx_foliageTransG;
    _5757 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5760 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5760)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5760)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5755)), (half)(half(_5756)), (half)(half(_5757)), 1.0f);
    }
    _5775 = ((uint)(_4300 & 24) > (uint)23);
    if (_4372) {
      _5792 = saturate(exp2((_4367 * _4367) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5792 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1805), 1.0f);  // [sem: expr_sat]
    }
    _5807 = select(_4369, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5792) * select((_187 && _5775), (1.0f - _1805), 1.0f)));
    _5811 = min(60000.0f, (_5807 * (((_3659 * _3396) * _3664) - min(0.0f, (-0.0f - _5746)))));
    _5812 = min(60000.0f, (_5807 * (((_3660 * _3397) * _3664) - min(0.0f, (-0.0f - _5747)))));
    _5813 = min(60000.0f, (_5807 * (((_3661 * _3398) * _3664) - min(0.0f, (-0.0f - _5748)))));
    _5816 = 1.0f - _renderParams.x;
    _5823 = half((_renderParams.x * _4251) + _5816);
    _5824 = half((_renderParams.x * _4252) + _5816);
    _5825 = half((_renderParams.x * _4253) + _5816);
    if (_4369 && (_renderParams2.x == 0.0f)) {
      _5841 = (half)(exp2((half)((half)(log2(_5823)) * 0.5h)));
      _5842 = (half)(exp2((half)((half)(log2(_5824)) * 0.5h)));
      _5843 = (half)(exp2((half)((half)(log2(_5825)) * 0.5h)));
    } else {
      _5841 = _5823;
      _5842 = _5824;
      _5843 = _5825;
    }
    _5848 = select(((_4368 == 54) || ((_4300 & -5) == 33)), 0.0f, _3948);
    _5849 = float(_5841);
    _5850 = float(_5842);
    _5851 = float(_5843);
    if (_4341) {
      _5858 = saturate(((_5850 + _5849) + _5851) * 1.2f);  // [sem: expr_sat]
    } else {
      _5858 = 1.0f;  // [sem: expr_sat]
    }
    _5859 = float(_5848);
    _5865 = (0.7f / min(max(max(max(_5849, _5850), _5851), 0.01f), 0.7f)) * _5858;
    _5872 = ((_5865 * _5849) + -0.04f) * _5859;
    _5873 = ((_5865 * _5850) + -0.04f) * _5859;
    _5874 = ((_5865 * _5851) + -0.04f) * _5859;
    _5875 = _5872 + 0.04f;
    _5876 = _5873 + 0.04f;
    _5877 = _5874 + 0.04f;
    if (_4398 || (_4464 || (_4463 || ((_4300 == 33) || (_4300 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5889 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1824), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _5893 = _5889.x;
      _5894 = _5889.y;
    } else {
      _5893 = _3657;
      _5894 = _3658;
    }
    _5898 = (_5893 * _5875) + _5894;
    _5899 = (_5893 * _5876) + _5894;
    _5900 = (_5893 * _5877) + _5894;
    _5902 = (1.0f - _5893) - _5894;
    _5909 = ((0.96f - _5872) * 0.04761905f) + _5875;
    _5910 = ((0.96f - _5873) * 0.04761905f) + _5876;
    _5911 = ((0.96f - _5874) * 0.04761905f) + _5877;
    _5928 = saturate(1.0f - _3943);  // [sem: expr_sat]
    _5929 = (((_5898 * _5909) / (1.0f - (_5902 * _5909))) * _5902) * _5928;
    _5930 = (((_5899 * _5910) / (1.0f - (_5902 * _5910))) * _5902) * _5928;
    _5931 = (((_5900 * _5911) / (1.0f - (_5902 * _5911))) * _5902) * _5928;
    _5942 = float(1.0h - _5848);
    _5952 = half(((_5849 * _5942) * saturate((1.0f - _5898) - _5929)) + _5929);
    _5953 = half(((_5850 * _5942) * saturate((1.0f - _5899) - _5930)) + _5930);
    _5954 = half(((_5851 * _5942) * saturate((1.0f - _5900) - _5931)) + _5931);
    _5956 = float(_5952);
    _5957 = float(_5953);
    _5958 = float(_5954);
    if (_4300 == 65) {
      _5962 = max(1e-06f, _exposure2.x);
      _5970 = ((pow(_4457, 16.0f)) * 50.265484f) / (((_5962 * _5962) * 1e+06f) + 1.0f);
      _5987 = (((((_5956 * _5755) * _5970) - _5755) * _1773) + _5755);
      _5988 = (((((_5957 * _5756) * _5970) - _5756) * _1773) + _5756);
      _5989 = (((((_5958 * _5757) * _5970) - _5757) * _1773) + _5757);
    } else {
      _5987 = _5755;
      _5988 = _5756;
      _5989 = _5757;
    }
    _5993 = (min(65535.0f, _5743) + _3952) + (_5987 * _5956);
    _5994 = (min(65535.0f, _5744) + _3953) + (_5988 * _5957);
    _5995 = (min(65535.0f, _5745) + _3954) + (_5989 * _5958);
    _6024 = exp2((saturate(_1075) * 20.0f) + -8.0f) + -0.00390625f;
    _6025 = _6024 * select((_1072 < 0.04045f), (_1072 * 0.07739938f), exp2(log2((_1072 + 0.055f) * 0.94786733f) * 2.4f));
    _6026 = _6024 * select((_1073 < 0.04045f), (_1073 * 0.07739938f), exp2(log2((_1073 + 0.055f) * 0.94786733f) * 2.4f));
    _6027 = _6024 * select((_1074 < 0.04045f), (_1074 * 0.07739938f), exp2(log2((_1074 + 0.055f) * 0.94786733f) * 2.4f));
    _6040 = ((_6025 * 0.61312f) + (_6026 * 0.33951f)) + (_6027 * 0.04737f);
    _6041 = ((_6025 * 0.0702f) + (_6026 * 0.91636f)) + (_6027 * 0.01345f);
    _6042 = ((_6025 * 0.02062f) + (_6026 * 0.10958f)) + (_6027 * 0.8698f);
    if (_1006) {
      _6048 = (_6040 + _5993);
      _6049 = (_6041 + _5994);
      _6050 = (_6042 + _5995);
    } else {
      _6048 = _5993;
      _6049 = _5994;
      _6050 = _5995;
    }
    _6054 = _6048 + (_5811 * _5859);
    _6055 = _6049 + (_5812 * _5859);
    _6056 = _6050 + (_5813 * _5859);
    if (!(((_131 || _133) || _135) || _137)) {
      _6058 = QuadReadLaneAt(_6054, 0);
      _6059 = QuadReadLaneAt(_6055, 0);
      _6060 = QuadReadLaneAt(_6056, 0);
      _6061 = QuadReadLaneAt(_6054, 1);
      _6062 = QuadReadLaneAt(_6055, 1);
      _6063 = QuadReadLaneAt(_6056, 1);
      _6067 = QuadReadLaneAt(_6054, 2);
      _6068 = QuadReadLaneAt(_6055, 2);
      _6069 = QuadReadLaneAt(_6056, 2);
      _6073 = QuadReadLaneAt(_6054, 3);
      _6074 = QuadReadLaneAt(_6055, 3);
      _6075 = QuadReadLaneAt(_6056, 3);
      _6083 = ((((_6061 + _6058) + _6067) + _6073) * 0.25f);
      _6084 = ((((_6062 + _6059) + _6068) + _6074) * 0.25f);
      _6085 = ((((_6063 + _6060) + _6069) + _6075) * 0.25f);
    } else {
      _6083 = _6054;
      _6084 = _6055;
      _6085 = _6056;
    }
    [branch]
    if ((((int)(_103) | (int)(_101)) & 1) == 0) {
      _6090 = dot(float3(_6083, _6084, _6085), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _6083), min(60000.0f, _6084), min(60000.0f, _6085), min(60000.0f, select((_2402 != 0), (-0.0f - _6090), _6090)));
    }
    if (_5775) {
      _6111 = ((_5848 == 0.0h) && (((_5952 < 0.010002136h) && (_5953 < 0.010002136h)) && (_5954 < 0.010002136h)));
    } else {
      _6111 = false;
    }
    if ((_5775 || ((_4300 == 96) || (_4464 || ((_4300 & -4) == 64)))) || ((_123 <= 10.0f) && _4398)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5811)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5812)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5813)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3410)))))));
      _6144 = _6048;
      _6145 = _6049;
      _6146 = _6050;
    } else {
      _6144 = (_6048 + _5811);
      _6145 = (_6049 + _5812);
      _6146 = (_6050 + _5813);
    }
    if (_1006 && ((uint)((int)(_4300) + (int)(-52)) > (uint)15)) {
      _6151 = dot(float3(_6040, _6041, _6042), float3(0.212671f, 0.71516f, 0.072169f));
      _6155 = max((max(_6151, 1.0f) / max(_6151, 0.1f)), 0.0f);
      _6166 = ((_6144 - _6040) + (_6155 * _6040));
      _6167 = ((_6145 - _6041) + (_6155 * _6041));
      _6168 = ((_6146 - _6042) + (_6155 * _6042));
    } else {
      _6166 = _6144;
      _6167 = _6145;
      _6168 = _6146;
    }
    _6169 = min(60000.0f, _6166);
    _6170 = min(60000.0f, _6167);
    _6171 = min(60000.0f, _6168);
    if (!_128) {
      [branch]
      if (_6111) {
        _6176 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _6177 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _6178 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _6183 = (_6176 + _6169);
        _6184 = (_6177 + _6170);
        _6185 = (_6178 + _6171);
      } else {
        _6183 = _6169;
        _6184 = _6170;
        _6185 = _6171;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6194 = dot(float3(_6183, _6184, _6185), float3(0.212671f, 0.71516f, 0.072169f));
        _6195 = min((max(0.01f, _exposure3.w) * 4096.0f), _6194);
        _6199 = max(1e-09f, _6194);
        _6204 = ((_6195 * _6183) / _6199);
        _6205 = ((_6195 * _6184) / _6199);
        _6206 = ((_6195 * _6185) / _6199);
      } else {
        _6204 = _6183;
        _6205 = _6184;
        _6206 = _6185;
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
        _6204 *= _rndx_ao;
        _6205 *= _rndx_ao;
        _6206 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_6204, _6205, _6206, 1.0f);
    }
  }
}
