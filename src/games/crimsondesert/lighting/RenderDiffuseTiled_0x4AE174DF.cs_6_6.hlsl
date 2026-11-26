// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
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

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t189, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t66, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t190, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t67, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t68, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t69, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t70, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t58, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t57, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t74, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t75, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t59, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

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
  int _471;
  half _513;
  half _514;
  half _515;
  half _516;
  half _524;
  half _525;
  half _526;
  half _527;
  int _528;
  int _529;
  float _530;
  float _531;
  bool _642;
  bool _643;
  float _873;
  float _874;
  float _1103;
  float _1104;
  float _1105;
  float _1106;
  float _1140;
  float _1141;
  float _1142;
  float _1143;
  int _1149;
  half _1150;
  float _1151;
  float _1152;
  float _1153;
  float _1154;
  float _1182;
  half _1183;
  float _1192;
  float _1211;
  float _1212;
  float _1219;
  half _1220;
  float _1221;
  float _1222;
  float _1223;
  float _1225;
  half _1226;
  float _1227;
  float _1228;
  float _1229;
  half _1241;
  float _1263;
  float _1582;
  float _1648;
  half _1649;
  float _1650;
  float _1651;
  float _1652;
  int _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  bool _1712;
  bool _1715;
  bool _1716;
  float _1734;
  float _1745;
  float _1746;
  half _1756;
  half _1757;
  half _1758;
  half _1759;
  half _1760;
  float _1761;
  float _1762;
  float _1774;
  bool _1797;
  float _1806;
  float _1847;
  float _1848;
  float _1936;
  float _2014;
  float _2193;
  float _2194;
  float _2195;
  float _2196;
  int _2197;
  float _2360;
  int _2361;
  float _2418;
  float _2430;
  float _2463;
  float _2550;
  float _2551;
  float _2552;
  float _2553;
  float _2555;
  float _2556;
  float _2557;
  float _2558;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2592;
  float _2617;
  bool _2629;
  half _2672;
  int _2673;
  float _2674;
  float _2675;
  float _2676;
  float _2694;
  float _2798;
  float _2817;
  float _2821;
  float _2845;
  float _2951;
  bool _2952;
  float _2953;
  float _2970;
  float _2979;
  float _2996;
  float _3110;
  int _3111;
  int _3112;
  float _3113;
  float _3114;
  float _3115;
  float _3116;
  float _3281;
  float _3282;
  float _3283;
  float _3284;
  float _3357;
  float _3370;
  float _3371;
  float _3372;
  float _3426;
  float _3427;
  float _3491;
  float _3492;
  float _3493;
  float _3562;
  float _3563;
  float _3564;
  float _3579;
  float _3580;
  float _3581;
  float _3582;
  float _3583;
  bool _3645;
  bool _3646;
  float _3684;
  float _3685;
  float _3686;
  float _3687;
  float _3753;
  float _3756;
  float _3757;
  float _3758;
  float _3759;
  float _3794;
  float _3795;
  float _3796;
  float _3811;
  float _3812;
  float _3813;
  float _3814;
  float _3843;
  float _3844;
  float _3845;
  float _3846;
  float _3847;
  half _3854;
  half _3855;
  half _3856;
  half _3857;
  half _3858;
  float _3859;
  float _3865;
  half _3866;
  half _3867;
  half _3868;
  half _3869;
  half _3870;
  float _3871;
  float _3872;
  float _3873;
  float _3874;
  float _3875;
  float _3876;
  half _3917;
  half _3918;
  half _3919;
  float _3934;
  float _3935;
  float _3936;
  float _3960;
  float _3994;
  float _4018;
  float _4083;
  float _4181;
  float _4182;
  float _4183;
  bool _4246;
  bool _4266;
  bool _4268;
  bool _4269;
  float _4292;
  int _4293;
  float _4294;
  float _4295;
  float _4296;
  float _4297;
  float _4344;
  float _4345;
  float _4382;
  float _4389;
  float _4390;
  float _4391;
  bool _4415;
  bool _4418;
  bool _4419;
  float _4436;
  float _4437;
  float _4438;
  float _4478;
  float _4620;
  float _4786;
  float _4787;
  float _4788;
  float _4789;
  float _4790;
  float _4791;
  float _4792;
  float _4793;
  float _4794;
  float _4966;
  float _4967;
  float _4968;
  float _4969;
  float _4970;
  float _4971;
  float _4972;
  float _4973;
  float _4974;
  float _5064;
  float _5065;
  float _5066;
  float _5105;
  float _5106;
  float _5107;
  float _5110;
  float _5111;
  float _5112;
  float _5138;
  float _5139;
  float _5140;
  float _5141;
  float _5142;
  float _5143;
  float _5211;
  float _5212;
  float _5213;
  float _5214;
  float _5215;
  float _5216;
  float _5217;
  float _5218;
  float _5250;
  float _5251;
  float _5252;
  float _5253;
  float _5254;
  float _5255;
  float _5256;
  float _5257;
  float _5258;
  float _5259;
  float _5260;
  float _5272;
  float _5273;
  float _5274;
  float _5286;
  float _5287;
  float _5288;
  float _5602;
  float _5628;
  float _5629;
  float _5630;
  float _5631;
  float _5632;
  float _5633;
  float _5634;
  float _5635;
  float _5636;
  float _5647;
  float _5648;
  float _5649;
  float _5650;
  float _5651;
  float _5652;
  float _5653;
  float _5654;
  float _5655;
  float _5656;
  float _5657;
  float _5658;
  float _5672;
  float _5673;
  float _5788;
  float _5789;
  float _5790;
  float _5791;
  float _5792;
  float _5793;
  float _5794;
  float _5795;
  float _5796;
  float _5840;
  float _5877;
  float _5878;
  float _5879;
  float _6044;
  float _6045;
  float _6046;
  float _6047;
  float _6048;
  float _6049;
  float _6066;
  half _6127;
  float _6128;
  float _6166;
  float _6167;
  float _6262;
  float _6263;
  float _6264;
  bool _6280;
  half _6281;
  half _6282;
  half _6283;
  float _6345;
  float _6346;
  float _6347;
  float _6386;
  float _6387;
  float _6388;
  float _6431;
  float _6432;
  float _6433;
  float _6590;
  float _6591;
  float _6592;
  bool _6604;
  float _6643;
  float _6644;
  float _6645;
  float _6665;
  float _6666;
  float _6667;
  float _6682;
  float _6683;
  float _6684;
  float _6703;
  float _6704;
  float _6705;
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
  half _287;
  half _288;
  half _289;
  half _293;
  half _294;
  half _295;
  half _311;
  half _312;
  half _313;
  bool _318;
  half _320;
  int _323;
  float _326;
  uint _338;
  uint _346;
  uint _354;
  uint _362;
  uint _370;
  uint _378;
  uint _386;
  uint _394;
  uint _402;
  uint _410;
  uint _418;
  uint _426;
  uint _434;
  uint _442;
  uint _450;
  uint _458;
  float _482;
  int _500;
  int _501;
  float _506;
  float _507;
  int4 _534;
  int _539;
  int _543;
  int _547;
  int _551;
  float _556;
  float _561;
  float _562;
  float _563;
  float _564;
  float _577;
  float _578;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _590;
  int _591;
  int _592;
  int _593;
  int _594;
  float _645;
  float _650;
  float _652;
  bool _679;
  int4 _708;
  float _727;
  float _728;
  float _729;
  float _731;
  float _735;
  float _736;
  float _737;
  float _753;
  float _754;
  float _755;
  float _757;
  float _776;
  float _777;
  float _778;
  float _780;
  float _799;
  float _800;
  float _801;
  float _803;
  bool _808;
  float _809;
  float _822;
  float _823;
  float _824;
  float _825;
  float _830;
  float _833;
  float _836;
  float _839;
  float _842;
  int _862;
  float _875;
  float _876;
  float _877;
  float _878;
  float _879;
  float _880;
  float _881;
  float _882;
  bool _891;
  float _908;
  float _909;
  float _910;
  float _911;
  float _912;
  float _913;
  float _918;
  float _919;
  float _920;
  float _921;
  float _925;
  float _934;
  float _935;
  float _936;
  float _937;
  half4 _939;
  uint _949;
  half4 _950;
  uint _963;
  half4 _964;
  half4 _977;
  float _987;
  float _988;
  float _989;
  float4 _991;
  float4 _998;
  float4 _1008;
  float4 _1018;
  bool _1035;
  float _1037;
  float _1039;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  float _1046;
  float _1047;
  float _1048;
  float _1049;
  float _1051;
  float _1052;
  float _1053;
  float _1054;
  float _1056;
  float _1057;
  float _1058;
  float _1059;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1080;
  float _1081;
  float _1082;
  float _1083;
  bool _1084;
  bool _1086;
  bool _1090;
  float4 _1097;
  uint _1125;
  int _1127;
  float4 _1134;
  float _1135;
  float _1136;
  float _1145;
  bool _1156;
  bool _1157;
  bool _1158;
  int _1161;
  float _1164;
  float _1167;
  float _1195;
  float _1196;
  float _1198;
  float _1199;
  float _1200;
  float _1214;
  float _1231;
  float _1235;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1248;
  float _1250;
  int _1254;
  int _1258;
  float _1264;
  float _1268;
  float _1269;
  float _1270;
  float _1271;
  float _1275;
  float _1281;
  float _1283;
  float _1285;
  float _1287;
  float _1288;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1297;
  float _1298;
  float _1309;
  float _1314;
  float _1315;
  float _1319;
  float _1320;
  float _1324;
  float _1336;
  float _1340;
  float _1362;
  float _1372;
  float _1373;
  float _1374;
  float _1383;
  float2 _1392;
  float2 _1395;
  float2 _1398;
  float _1403;
  float _1404;
  float _1405;
  float _1406;
  float _1407;
  float _1408;
  float _1409;
  float _1410;
  float _1411;
  float _1412;
  float _1413;
  float _1414;
  float _1415;
  float _1416;
  float _1417;
  float _1418;
  float _1419;
  float _1420;
  float _1430;
  float _1431;
  float _1432;
  float _1433;
  float _1434;
  float _1435;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1453;
  float _1454;
  float _1455;
  float _1465;
  float _1488;
  float _1492;
  float _1496;
  float _1514;
  float _1521;
  float _1522;
  float _1523;
  float _1532;
  float _1539;
  float _1546;
  float _1574;
  float _1575;
  float _1576;
  float _1577;
  float _1592;
  float _1593;
  float _1594;
  float4 _1596;
  float4 _1603;
  float4 _1613;
  float4 _1623;
  float _1637;
  float _1666;
  float _1667;
  float _1668;
  half2 _1670;
  half2 _1677;
  half2 _1686;
  half2 _1695;
  float _1702;
  bool _1709;
  bool _1721;
  bool _1722;
  float _1725;
  bool _1727;
  bool _1729;
  uint _1736;
  half _1747;
  bool _1751;
  int _1763;
  bool _1764;
  bool _1765;
  bool _1766;
  float _1767;
  float _1768;
  float _1769;
  float _1770;
  float _1775;
  int _1776;
  bool _1777;
  float _1808;
  float _1809;
  float _1810;
  float _1812;
  float _1813;
  float _1814;
  float _1816;
  float _1817;
  float _1818;
  float _1820;
  float _1821;
  float _1822;
  float _1834;
  float2 _1841;
  float _1850;
  float _1851;
  float _1852;
  float _1853;
  float _1854;
  float _1862;
  float _1864;
  float _1865;
  float _1868;
  float _1869;
  int _1872;
  int _1873;
  float _1874;
  float _1875;
  float _1878;
  float _1879;
  float _1880;
  float _1881;
  int4 _1883;
  int _1906;
  float _1927;
  float _1928;
  float _1929;
  float _1931;
  float _1932;
  float _1933;
  float _1942;
  float _1943;
  float _1944;
  float _1945;
  float _1946;
  float _1947;
  float _1951;
  float _1968;
  float _1969;
  float _1972;
  bool _1987;
  float _1989;
  float _1991;
  bool _1995;
  float _1998;
  float _1999;
  float _2000;
  float _2020;
  float _2025;
  float _2026;
  float _2027;
  float _2028;
  float _2029;
  float _2030;
  float _2031;
  float _2032;
  float _2034;
  float _2047;
  float _2048;
  float _2049;
  float _2050;
  int _2052;
  int _2053;
  int _2054;
  int _2055;
  bool _2077;
  int _2079;
  bool _2081;
  int _2083;
  bool _2085;
  int _2087;
  bool _2089;
  bool _2102;
  bool _2104;
  bool _2113;
  bool _2135;
  int4 _2199;
  float _2218;
  float _2219;
  float _2220;
  float _2222;
  float _2227;
  float _2242;
  float _2243;
  float _2244;
  float _2246;
  float _2251;
  float _2266;
  float _2267;
  float _2268;
  float _2270;
  float _2275;
  float _2290;
  float _2291;
  float _2292;
  float _2294;
  float _2299;
  float _2302;
  float _2319;
  float _2320;
  float _2321;
  float _2322;
  float _2327;
  float _2329;
  float _2331;
  float _2333;
  float _2335;
  float _2336;
  float _2337;
  float _2338;
  int _2341;
  int _2342;
  int _2350;
  int _2352;
  float _2363;
  float _2365;
  float _2368;
  float _2371;
  uint _2372;
  half4 _2374;
  uint _2379;
  half4 _2380;
  half4 _2385;
  half4 _2390;
  float _2395;
  float _2404;
  float _2409;
  float _2420;
  float _2422;
  float _2425;
  bool _2426;
  bool _2431;
  float _2432;
  float4 _2435;
  float _2440;
  float _2443;
  float _2445;
  float _2446;
  float _2447;
  float _2448;
  float _2458;
  float _2504;
  float _2505;
  float _2506;
  float _2522;
  float _2523;
  float _2524;
  float _2529;
  float _2545;
  float _2573;
  float _2574;
  float _2575;
  float _2583;
  float _2584;
  float _2585;
  float _2593;
  float _2599;
  float _2609;
  float _2610;
  float _2611;
  float _2612;
  bool _2621;
  bool _2631;
  half _2634;
  uint _2657;
  int _2659;
  float4 _2666;
  float _2667;
  float _2668;
  float _2677;
  float _2678;
  float _2682;
  float _2685;
  float _2697;
  float _2698;
  float _2700;
  float _2701;
  float _2702;
  float _2704;
  float _2705;
  float _2706;
  float _2708;
  float _2709;
  float _2710;
  float _2712;
  float _2713;
  float _2714;
  float _2716;
  float _2720;
  float _2724;
  float _2726;
  float _2734;
  float _2735;
  float _2736;
  float _2737;
  float _2738;
  float _2739;
  float _2740;
  float _2747;
  int _2749;
  bool _2752;
  float _2754;
  float _2755;
  float _2756;
  float _2757;
  float _2758;
  float _2760;
  float _2763;
  float _2789;
  float _2800;
  float _2806;
  float _2823;
  float _2827;
  float _2831;
  float _2846;
  float _2847;
  float _2860;
  float _2861;
  float _2862;
  float _2863;
  float _2880;
  float _2881;
  float _2882;
  float _2883;
  float _2903;
  float _2919;
  float _2921;
  float _2937;
  float _2954;
  float _2955;
  bool _2957;
  float _2975;
  float _2989;
  float _2997;
  bool _2999;
  float _3006;
  float _3007;
  float _3010;
  float _3011;
  int _3014;
  int _3015;
  float _3016;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3022;
  float _3023;
  float _3024;
  float _3025;
  float _3028;
  float _3031;
  int4 _3047;
  int _3054;
  float _3083;
  float _3084;
  float _3085;
  float _3086;
  uint _3117;
  half4 _3119;
  float _3125;
  uint _3126;
  half4 _3127;
  float _3133;
  half4 _3134;
  float _3140;
  half4 _3141;
  float _3147;
  float _3216;
  float _3218;
  float _3220;
  float _3222;
  float _3223;
  float _3232;
  float _3239;
  float _3240;
  float _3242;
  float _3249;
  float _3287;
  float _3289;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3308;
  float _3318;
  float _3319;
  float _3320;
  float _3332;
  float _3337;
  bool _3338;
  int _3340;
  float _3347;
  float _3359;
  bool _3360;
  float _3361;
  float _3362;
  float _3363;
  float _3364;
  float _3374;
  float _3375;
  float _3376;
  bool _3378;
  float _3379;
  float _3380;
  float _3381;
  float2 _3396;
  float2 _3402;
  float _3409;
  float _3410;
  float _3412;
  float _3420;
  float _3422;
  float _3429;
  float _3432;
  float _3433;
  float _3435;
  float _3440;
  float _3441;
  float _3442;
  float _3443;
  float _3444;
  float _3445;
  float4 _3450;
  float _3454;
  float _3455;
  float _3456;
  float _3458;
  float _3462;
  float _3463;
  float _3464;
  float _3466;
  float2 _3479;
  float _3486;
  float _3499;
  float2 _3504;
  float2 _3509;
  float _3513;
  float _3515;
  float _3532;
  float _3536;
  float _3537;
  float _3538;
  float _3545;
  float2 _3569;
  float _3586;
  float _3588;
  float _3590;
  float _3592;
  float _3593;
  float _3594;
  float _3595;
  float _3616;
  float _3618;
  float _3619;
  float _3620;
  float4 _3626;
  int _3650;
  bool _3656;
  int _3659;
  int _3660;
  float _3666;
  float _3667;
  float4 _3678;
  float _3689;
  float _3691;
  float _3694;
  float _3697;
  float _3710;
  float _3711;
  float _3712;
  float _3717;
  int _3719;
  float _3722;
  float _3733;
  float _3751;
  float _3763;
  bool _3764;
  float _3767;
  float _3815;
  float _3816;
  float _3817;
  float _3822;
  float _3825;
  float _3832;
  float _3833;
  half4 _3878;
  float _3883;
  float _3884;
  float _3885;
  uint _3889;
  float _3905;
  float _3906;
  float _3907;
  float _3909;
  float _3921;
  bool _3922;
  float _3925;
  float _3928;
  float _3929;
  float _3931;
  float _3932;
  float _3939;
  float _3943;
  float _3945;
  float _3949;
  float _3951;
  float _3952;
  float _3955;
  float _3962;
  float _3967;
  float _3969;
  float _3977;
  float _3979;
  float _3983;
  float _3985;
  float _3986;
  float _3989;
  float _3996;
  float _4001;
  float _4003;
  float _4009;
  float _4010;
  float _4011;
  float _4012;
  float _4020;
  float _4022;
  float _4023;
  float _4024;
  float _4025;
  float _4026;
  float _4027;
  float _4028;
  float _4034;
  float _4039;
  float _4041;
  float _4045;
  float _4053;
  float _4060;
  float2 _4088;
  int _4092;
  float _4105;
  float _4106;
  float _4110;
  float _4112;
  float _4128;
  float _4129;
  float _4130;
  float _4146;
  float _4148;
  float _4154;
  float _4162;
  float _4166;
  float _4169;
  float _4175;
  float _4194;
  float _4195;
  float _4203;
  float _4205;
  float _4212;
  float _4213;
  float _4214;
  float _4215;
  float _4231;
  float _4232;
  float _4233;
  float _4235;
  float _4237;
  float _4238;
  float _4239;
  float _4240;
  float _4248;
  float _4249;
  bool _4252;
  bool _4255;
  bool _4263;
  float _4276;
  float _4277;
  float _4278;
  uint16_t _4280;
  bool _4300;
  float _4304;
  float _4305;
  float _4306;
  float _4307;
  float _4309;
  float _4310;
  float _4318;
  float _4323;
  float _4324;
  float _4325;
  float _4327;
  float _4328;
  float _4329;
  float _4330;
  bool _4331;
  float _4335;
  float _4351;
  float _4361;
  float _4362;
  float _4363;
  float _4364;
  int _4365;
  bool _4366;
  bool _4369;
  float _4372;
  float _4383;
  float _4392;
  float _4393;
  bool _4395;
  float _4397;
  float _4398;
  float _4399;
  float _4424;
  float _4427;
  float _4430;
  float _4431;
  float _4433;
  float _4434;
  float _4439;
  float _4440;
  float _4441;
  float _4442;
  float _4443;
  float _4444;
  float _4446;
  float _4447;
  float _4448;
  float _4449;
  float _4450;
  float _4451;
  float _4453;
  float _4455;
  float _4456;
  float _4458;
  bool _4459;
  bool _4460;
  bool _4461;
  float _4463;
  float _4465;
  int _4469;
  int _4473;
  float _4492;
  float _4496;
  float4 _4501;
  float _4508;
  float _4509;
  float _4510;
  float _4511;
  float _4522;
  float _4523;
  float _4529;
  float _4533;
  float _4534;
  float _4535;
  float _4539;
  float _4540;
  float _4541;
  float _4548;
  float _4552;
  float _4557;
  float _4559;
  float _4561;
  int _4563;
  float _4568;
  float _4570;
  float _4571;
  float _4573;
  float _4574;
  float _4575;
  float _4576;
  float _4577;
  float _4581;
  float _4582;
  float _4583;
  float _4584;
  float _4586;
  float _4592;
  float _4598;
  float _4599;
  float _4605;
  float _4608;
  float _4624;
  float _4633;
  float _4638;
  float _4644;
  float _4645;
  float _4649;
  float _4650;
  float _4655;
  float _4667;
  float _4671;
  float _4681;
  float _4682;
  float _4686;
  float _4688;
  float _4689;
  float _4705;
  float _4712;
  float _4722;
  float _4733;
  float _4738;
  float _4757;
  float _4759;
  float _4761;
  float _4763;
  float _4770;
  float _4771;
  float _4772;
  float _4782;
  float _4783;
  float _4784;
  bool _4796;
  bool _4797;
  bool _4798;
  float _4805;
  float _4813;
  float _4819;
  float _4820;
  float _4821;
  float _4822;
  float _4823;
  float _4824;
  float _4825;
  float _4832;
  float _4845;
  float _4848;
  float _4849;
  float _4851;
  float _4854;
  float _4855;
  float _4856;
  float _4860;
  float _4861;
  float _4862;
  float _4863;
  float _4864;
  float _4865;
  float _4877;
  float _4881;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4900;
  float _4904;
  float _4920;
  float _4925;
  float _4926;
  float _4936;
  float _4961;
  float _4977;
  float _4978;
  float _4979;
  float _4980;
  float _4983;
  float _4984;
  float _4985;
  float _4990;
  float _4991;
  float _5018;
  float _5021;
  float _5022;
  float _5024;
  float _5027;
  float _5028;
  float _5032;
  float _5033;
  float _5034;
  float _5036;
  float _5037;
  float _5049;
  float _5053;
  float _5074;
  float _5086;
  float _5090;
  float _5097;
  float _5114;
  float _5115;
  float _5124;
  float _5148;
  float _5152;
  float _5153;
  float _5154;
  float _5155;
  float _5156;
  float _5157;
  float _5159;
  float _5160;
  float _5161;
  float _5162;
  float _5163;
  float _5164;
  float _5165;
  float _5167;
  float _5169;
  float _5171;
  float _5182;
  float _5185;
  float _5240;
  float _5241;
  float _5242;
  float _5264;
  float _5278;
  float _5290;
  float _5294;
  float _5295;
  float _5297;
  float _5302;
  float _5310;
  float _5316;
  float _5318;
  float _5323;
  float _5338;
  float _5348;
  float _5351;
  float _5353;
  float _5369;
  float _5370;
  float _5371;
  float _5377;
  float2 _5386;
  float2 _5389;
  float2 _5392;
  float _5401;
  float _5402;
  float _5403;
  float _5404;
  float _5405;
  float _5406;
  float _5407;
  float _5408;
  float _5409;
  float _5410;
  float _5411;
  float _5412;
  float _5413;
  float _5414;
  float _5415;
  float _5416;
  float _5417;
  float _5418;
  float _5428;
  float _5429;
  float _5430;
  float _5431;
  float _5432;
  float _5433;
  float _5441;
  float _5442;
  float _5443;
  float _5444;
  float _5446;
  float _5447;
  float _5448;
  float _5449;
  float _5450;
  float _5451;
  float _5455;
  float _5456;
  float _5466;
  float _5489;
  float _5493;
  float _5497;
  float _5515;
  float _5522;
  float _5523;
  float _5524;
  float _5528;
  float _5535;
  float _5542;
  float _5550;
  float _5571;
  float _5603;
  float _5613;
  float _5637;
  float _5638;
  float _5639;
  float _5641;
  float _5643;
  float _5645;
  float _5666;
  float _5668;
  float _5675;
  float _5678;
  float _5679;
  float _5681;
  float4 _5689;
  float _5693;
  float _5694;
  float _5695;
  float _5697;
  float _5701;
  float _5702;
  float _5703;
  float _5705;
  float _5706;
  float _5707;
  float _5708;
  float _5720;
  float _5721;
  float _5724;
  float _5725;
  float _5739;
  float _5741;
  float _5743;
  float _5744;
  float _5746;
  float _5762;
  float _5769;
  float _5774;
  float _5803;
  float _5804;
  float _5805;
  int _5807;
  uint _5808;
  bool _5823;
  float _5830;
  float _5842;
  float _5862;
  float _5864;
  float _5868;
  float _5871;
  float _5872;
  float _5874;
  float _5875;
  float _5885;
  float _5888;
  float _5889;
  float _5893;
  float _5900;
  float _5901;
  float _5902;
  float _5903;
  float _5904;
  float _5921;
  float _5922;
  float _5923;
  float _5924;
  float _5925;
  float _5926;
  float _5927;
  float _5928;
  float _5929;
  float _5930;
  float _5931;
  float _5932;
  float _5933;
  float _5958;
  float _5959;
  float _5960;
  float _5961;
  float _5974;
  float _5975;
  float _5976;
  float _5977;
  float _5978;
  float _5979;
  float _5980;
  float _5982;
  float _5987;
  float _5989;
  float _5992;
  float _5995;
  float _6006;
  float _6007;
  float _6013;
  float _6024;
  float _6051;
  float _6055;
  float _6057;
  float _6058;
  float _6061;
  float _6068;
  float _6073;
  float _6075;
  float _6079;
  float _6092;
  float _6096;
  float _6097;
  float _6098;
  float _6100;
  float _6101;
  half _6108;
  half _6109;
  half _6110;
  int _6111;
  float _6129;
  float _6130;
  float _6131;
  float _6132;
  float _6138;
  float _6145;
  float _6146;
  float _6147;
  float _6148;
  float _6149;
  float _6150;
  float2 _6162;
  float _6171;
  float _6172;
  float _6173;
  float _6175;
  float _6182;
  float _6183;
  float _6184;
  float _6201;
  float _6202;
  float _6203;
  float _6204;
  float _6215;
  half _6225;
  half _6226;
  half _6227;
  float _6236;
  float _6237;
  float _6245;
  float _6266;
  float _6284;
  float _6285;
  float _6286;
  float _6290;
  float _6291;
  float _6292;
  float _6321;
  float _6322;
  float _6323;
  float _6324;
  float _6337;
  float _6338;
  float _6339;
  float _6357;
  float _6358;
  float _6359;
  float _6361;
  float _6362;
  float _6363;
  float _6364;
  float _6365;
  float _6366;
  float _6370;
  float _6371;
  float _6372;
  float _6376;
  float _6377;
  float _6378;
  bool _6391;
  float _6393;
  float _6406;
  float _6407;
  float _6408;
  float _6409;
  float _6410;
  float _6411;
  float _6415;
  float _6416;
  float _6417;
  float _6421;
  float _6422;
  float _6423;
  int _6448;
  float _6453;
  float _6456;
  float _6457;
  float _6464;
  float _6465;
  float _6466;
  float _6472;
  float _6476;
  float _6480;
  float _6481;
  float _6485;
  float _6486;
  int _6488;
  int _6489;
  float _6490;
  float _6491;
  float _6492;
  float _6494;
  int _6498;
  int _6499;
  float _6519;
  float _6520;
  float _6522;
  float _6532;
  float3 _6534;
  float _6544;
  float _6545;
  float _6546;
  float _6552;
  float _6556;
  float _6563;
  float _6564;
  float _6565;
  float3 _6570;
  float _6577;
  float _6578;
  float _6579;
  bool _6605;
  int _6630;
  float _6650;
  float _6654;
  float _6668;
  float _6669;
  float _6670;
  float _6675;
  float _6676;
  float _6677;
  float _6686;
  float _6690;
  float _6693;
  float _6694;
  float _6698;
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
    _287 = _286 * _282;
    _288 = _286 * _283;
    _289 = _286 * _284;
    _293 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    _294 = saturate((half)(_167 * _167));  // [sem: expr_sat]
    _295 = saturate((half)(_172 * _172));  // [sem: expr_sat]
    // [sem: expr_sat]
    _311 = saturate((half)(((half)(((half)(_294 * 0.3395996h)) + ((half)(_293 * 0.61328125h)))) + ((half)(_295 * 0.04736328h))));
    // [sem: expr_sat]
    _312 = saturate((half)(((half)(((half)(_294 * 0.9165039h)) + ((half)(_293 * 0.07019043h)))) + ((half)(_295 * 0.013450623h))));
    // [sem: expr_sat]
    _313 = saturate((half)(((half)(((half)(_294 * 0.109558105h)) + ((half)(_293 * 0.020614624h)))) + ((half)(_295 * 0.8696289h))));
    bool __defer_279_512 = false;
    if ((uint)((int)(_121) + (int)(-65)) < (uint)2) {
      _513 = _176;
      _514 = _208;
      _515 = _209;
      _516 = _210;
      __defer_279_512 = true;
    } else {
      _318 = (_121 == 29);
      _320 = select(or((_121 == 24), _318), 0.0f, _176);
      if (_318) {
        _323 = _frameNumber.x;
        _326 = _bufferSizeAndInvSize.x;
        _338 = (uint)((uint)((_326 * ((float)((int)(_105)))) + ((float)((int)(_103))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_323)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_323)) >> 5) + (int)(-939442524))));
        _346 = (uint)((uint)((((int)((uint)((uint)((uint)(_338)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_338)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_338)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_323));
        _354 = (uint)((uint)((((int)((uint)((uint)((uint)(_346)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_346)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_346)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_338));
        _362 = (uint)((uint)((((int)((uint)((uint)((uint)(_354)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_354)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_354)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_346));
        _370 = (uint)((uint)((((int)((uint)((uint)((uint)(_362)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_362)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_362)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_354));
        _378 = (uint)((uint)((((int)((uint)((uint)((uint)(_370)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_370)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_370)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_362));
        _386 = (uint)((uint)((((int)((uint)((uint)((uint)(_378)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_378)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_378)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_370));
        _394 = (uint)((uint)((((int)((uint)((uint)((uint)(_386)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_386)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_386)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_378));
        _402 = (uint)((uint)((((int)((uint)((uint)((uint)(_394)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_394)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_394)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_386));
        _410 = (uint)((uint)((((int)((uint)((uint)((uint)(_402)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_402)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_402)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_394));
        _418 = (uint)((uint)((((int)((uint)((uint)((uint)(_410)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_410)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_410)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_402));
        _426 = (uint)((uint)((((int)((uint)((uint)((uint)(_418)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_418)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_418)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_410));
        _434 = (uint)((uint)((((int)((uint)((uint)((uint)(_426)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_426)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_426)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_418));
        _442 = (uint)((uint)((((int)((uint)((uint)((uint)(_434)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_434)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_434)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_426));
        _450 = (uint)((uint)((((int)((uint)((uint)((uint)(_442)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_442)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_442)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_434));
        _458 = (uint)((uint)((((int)((uint)((uint)((uint)(_450)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_450)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_450)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_442));
        if ((_450 & 16777215) == 0) {
          _471 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_458)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_458)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_458)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_450))));
        } else {
          _471 = _450;
        }
        _482 = _bufferSizeAndInvSize.y;
        _500 = (int)(min(max(((((saturate(1.0f - (_125 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_471)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_326 * 0.5f) + -2.0f)));
        _501 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_105)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_482 * 0.5f) + -2.0f)));
        _506 = _bufferSizeAndInvSize.z;
        _507 = _bufferSizeAndInvSize.w;
        _524 = _320;
        _525 = _287;
        _526 = _288;
        _527 = _289;
        _528 = _500;
        _529 = _501;
        _530 = ((_506 * 2.0f) * (((float)((int)(_500))) + 0.5f));
        _531 = ((_507 * 2.0f) * (((float)((int)(_501))) + 0.5f));
      } else {
        _513 = _320;
        _514 = _287;
        _515 = _288;
        _516 = _289;
        __defer_279_512 = true;
      }
    }
    if (__defer_279_512) {
      _524 = _513;
      _525 = _514;
      _526 = _515;
      _527 = _516;
      _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
      _529 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_105)))) + (uint)(-1))) >> 1);
      _530 = _113;
      _531 = _114;
    }
    _534 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_530, _531));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _539 = (uint)((uint)(_534.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _543 = (uint)((uint)(_534.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _547 = (uint)((uint)(_534.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _551 = (uint)((uint)(_534.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _556 = _nearFarProj.x;
    _561 = _556 / max(1e-07f, (((float)((uint)((uint)(_534.w & 16777215)))) * 5.960465e-08f));
    _562 = _556 / max(1e-07f, (((float)((uint)((uint)(_534.z & 16777215)))) * 5.960465e-08f));
    _563 = _556 / max(1e-07f, (((float)((uint)((uint)(_534.x & 16777215)))) * 5.960465e-08f));
    _564 = _556 / max(1e-07f, (((float)((uint)((uint)(_534.y & 16777215)))) * 5.960465e-08f));
    _577 = _temporalReprojectionParams.y;
    _578 = (max(0.0f, (_125 + -1.0f)) * 0.05f) * _577;
    _583 = max(0.0f, (abs(_125 - _561) - _578));
    _584 = max(0.0f, (abs(_125 - _562) - _578));
    _585 = max(0.0f, (abs(_125 - _563) - _578));
    _586 = max(0.0f, (abs(_125 - _564) - _578));
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _585 * _585;
    _590 = _586 * _586;
    _591 = _539 & 127;
    _592 = _543 & 127;
    _593 = _547 & 127;
    _594 = _551 & 127;
    bool __defer_523_639 = false;
    if ((uint)_121 > (uint)11) {
      if (!or((_121 == 40), or(((uint)_121 < (uint)21), (_121 == 107)))) {
        __defer_523_639 = true;
      } else {
        _642 = true;
        _643 = true;
      }
    } else {
      if (!(_211 == 6)) {
        __defer_523_639 = true;
      } else {
        _642 = true;
        _643 = true;
      }
    }
    if (__defer_523_639) {
      _642 = false;
      _643 = (_121 == 29);
    }
    _645 = _125 * _125;
    _650 = (_645 * 0.2f) + 1.0f;
    _652 = select(_643, -7.213475f, -72.13475f) * (1.0f / ((select(_643, 0.05f, 0.01f) * _645) + 1.0f));
    _679 = or((_211 == 66), (_121 == 52));
    _708 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_530, _531));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _727 = min(1.0f, ((((float)((uint)((uint)(_708.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _728 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _729 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _731 = rsqrt(dot(float3(_727, _728, _729), float3(_727, _728, _729)));  // [sem: invLength]
    _735 = float(_525);
    _736 = float(_526);
    _737 = float(_527);
    _753 = min(1.0f, ((((float)((uint)((uint)(_708.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _754 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _755 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _757 = rsqrt(dot(float3(_753, _754, _755), float3(_753, _754, _755)));  // [sem: invLength]
    _776 = min(1.0f, ((((float)((uint)((uint)(_708.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _777 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _778 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _780 = rsqrt(dot(float3(_776, _777, _778), float3(_776, _777, _778)));  // [sem: invLength]
    _799 = min(1.0f, ((((float)((uint)((uint)(_708.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _800 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _801 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_708.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _803 = rsqrt(dot(float3(_799, _800, _801), float3(_799, _800, _801)));  // [sem: invLength]
    _808 = (_121 == 29);
    _809 = select(_808, 8192.0f, 256.0f);
    _822 = exp2(log2(saturate(dot(float3(_735, _736, _737), float3((_731 * _727), (_731 * _728), (_731 * _729))))) * _809);
    _823 = exp2(log2(saturate(dot(float3(_735, _736, _737), float3((_757 * _753), (_757 * _754), (_757 * _755))))) * _809);
    _824 = exp2(log2(saturate(dot(float3(_735, _736, _737), float3((_780 * _776), (_780 * _777), (_780 * _778))))) * _809);
    _825 = exp2(log2(saturate(dot(float3(_735, _736, _737), float3((_803 * _799), (_803 * _800), (_803 * _801))))) * _809);
    _830 = 1.0f / max(1e-06f, (((_823 + _822) + _824) + _825));
    _833 = ((select(or((_561 > 1e+06f), (_587 > _650)), 0.0f, exp2(_652 * _587)) * ((float)((bool)(!(_679 ^ or(((_539 & 126) == 66), (_591 == 52))))))) * _822) * _830;
    _836 = ((select(or((_562 > 1e+06f), (_588 > _650)), 0.0f, exp2(_652 * _588)) * ((float)((bool)(!(_679 ^ or(((_543 & 126) == 66), (_592 == 52))))))) * _823) * _830;
    _839 = ((select(or((_563 > 1e+06f), (_589 > _650)), 0.0f, exp2(_652 * _589)) * ((float)((bool)(!(_679 ^ or(((_547 & 126) == 66), (_593 == 52))))))) * _824) * _830;
    _842 = ((select(or((_564 > 1e+06f), (_590 > _650)), 0.0f, exp2(_652 * _590)) * ((float)((bool)(!(_679 ^ or(((_551 & 126) == 66), (_594 == 52))))))) * _825) * _830;
    if (_808) {
      _873 = abs(((((float)((int)(_103))) * 0.5f) + -0.25f) - ((float)((int)(_528))));
      _874 = abs(((((float)((int)(_105))) * 0.5f) + -0.25f) - ((float)((int)(_529))));
    } else {
      _862 = _frameNumber.x;
      _873 = (((float)((uint)((uint)((uint)((uint)(_103)) - (uint)((uint)((uint)(_528)) << 1)) - (uint)((uint)(_862 & 1))))) * 0.5f);
      _874 = (((float)((uint)((uint)((uint)((uint)(_105)) - (uint)((uint)((uint)(_529)) << 1)) - (uint)((uint)(((uint)((uint)(_862)) >> 1) & 1))))) * 0.5f);
    }
    _875 = saturate(_873);  // [sem: _873_sat]
    _876 = saturate(_874);  // [sem: _874_sat]
    _877 = 1.0f - _875;
    _878 = 1.0f - _876;
    _879 = _878 * _877;
    _880 = _878 * _875;
    _881 = _877 * _876;
    _882 = _876 * _875;
    _891 = and((_121 != 29), and((_842 == 0.0f), and((_839 == 0.0f), and((_833 == 0.0f), (_836 == 0.0f)))));
    _908 = saturate(_879 * select(_891, ((float)((bool)(_561 < 1e+06f))), _833));  // [sem: expr_sat]
    _909 = saturate(_880 * select(_891, ((float)((bool)(_562 < 1e+06f))), _836));  // [sem: expr_sat]
    _910 = saturate(_881 * select(_891, ((float)((bool)(_563 < 1e+06f))), _839));  // [sem: expr_sat]
    _911 = saturate(_882 * select(_891, ((float)((bool)(_564 < 1e+06f))), _842));  // [sem: expr_sat]
    _912 = dot(float4(_908, _909, _910, _911), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _913 = max(0.0f, _912);
    _918 = saturate(_908 / _913);  // [sem: expr_sat]
    _919 = saturate(_909 / _913);  // [sem: expr_sat]
    _920 = saturate(_910 / _913);  // [sem: expr_sat]
    _921 = saturate(_911 / _913);  // [sem: expr_sat]
    _925 = (float)((bool)(and(or(or(or((_594 == 40), or((_594 == 6), or((_594 == 107), ((uint)((int)(_594) + (int)(-12)) < (uint)9)))), or(or((_593 == 40), or((_593 == 6), or((_593 == 107), ((uint)((int)(_593) + (int)(-12)) < (uint)9)))), or(or((_591 == 40), or((_591 == 6), or((_591 == 107), ((uint)((int)(_591) + (int)(-12)) < (uint)9)))), or((_592 == 40), or((_592 == 6), or((_592 == 107), ((uint)((int)(_592) + (int)(-12)) < (uint)9))))))), _642), (_912 < 0.0001f))));
    _934 = ((_879 - _918) * _925) + _918;
    _935 = ((_880 - _919) * _925) + _919;
    _936 = ((_881 - _920) * _925) + _920;
    _937 = ((_882 - _921) * _925) + _921;
    _939 = __3__36__0__0__g_diffuseResult.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _949 = (uint)((uint)(_528)) + (uint)(1);
    _950 = __3__36__0__0__g_diffuseResult.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _963 = (uint)((uint)(_529)) + (uint)(1);
    _964 = __3__36__0__0__g_diffuseResult.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _977 = __3__36__0__0__g_diffuseResult.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _987 = (((float(_950.x) * _935) + (float(_939.x) * _934)) + (float(_964.x) * _936)) + (float(_977.x) * _937);
    _988 = (((float(_950.y) * _935) + (float(_939.y) * _934)) + (float(_964.y) * _936)) + (float(_977.y) * _937);
    _989 = (((float(_950.z) * _935) + (float(_939.z) * _934)) + (float(_964.z) * _936)) + (float(_977.z) * _937);
    _991 = __3__36__0__0__g_specularResult.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _998 = __3__36__0__0__g_specularResult.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1008 = __3__36__0__0__g_specularResult.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1018 = __3__36__0__0__g_specularResult.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1035 = or(((uint)((int)(_121) + (int)(-27)) < (uint)2), or((_121 == 26), or(((uint)((int)(_121) + (int)(-105)) < (uint)2), _190)));
    _1037 = (_113 * 2.0f) + -1.0f;
    _1039 = 1.0f - (_114 * 2.0f);
    _1041 = _invViewProjRelative[0].x;
    _1042 = _invViewProjRelative[1].x;
    _1043 = _invViewProjRelative[2].x;
    _1044 = _invViewProjRelative[3].x;
    _1046 = _invViewProjRelative[0].y;
    _1047 = _invViewProjRelative[1].y;
    _1048 = _invViewProjRelative[2].y;
    _1049 = _invViewProjRelative[3].y;
    _1051 = _invViewProjRelative[0].z;
    _1052 = _invViewProjRelative[1].z;
    _1053 = _invViewProjRelative[2].z;
    _1054 = _invViewProjRelative[3].z;
    _1056 = _invViewProjRelative[0].w;
    _1057 = _invViewProjRelative[1].w;
    _1058 = _invViewProjRelative[2].w;
    _1059 = _invViewProjRelative[3].w;
    _1075 = mad(_1054, _124, mad(_1049, _1039, (_1044 * _1037))) + _1059;
    _1076 = (mad(_1051, _124, mad(_1046, _1039, (_1041 * _1037))) + _1056) / _1075;
    _1077 = (mad(_1052, _124, mad(_1047, _1039, (_1042 * _1037))) + _1057) / _1075;
    _1078 = (mad(_1053, _124, mad(_1048, _1039, (_1043 * _1037))) + _1058) / _1075;
    _1080 = rsqrt(dot(float3(_1076, _1077, _1078), float3(_1076, _1077, _1078)));  // [sem: invLength]
    _1081 = _1080 * _1076;
    _1082 = _1080 * _1077;
    _1083 = _1080 * _1078;
    _1084 = (_121 == 33);
    _1086 = (_121 == 53);
    _1090 = (_121 == 54);
    if (or(or(_1090, or((_211 == 64), or(_1086, or(_1084, _679)))), or((_121 == 55), _1035))) {
      _1097 = __3__36__0__0__g_character.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_character_load]
      _1103 = _1097.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = _1097.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = _1097.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1106 = _1097.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1103 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1106 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1102_1122 = false;
    if (!_1084) {
      if (_1086) {
        if ((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 224) == 0) {
          _1149 = 51;
          _1150 = _524;
          _1151 = 0.0f;
          _1152 = 0.0f;
          _1153 = 0.0f;
          _1154 = 0.0f;
        } else {
          __defer_1102_1122 = true;
        }
      } else {
        if (_1090) {
          if ((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 127) == 0) {
            _1149 = 51;
            _1150 = _524;
            _1151 = 0.0f;
            _1152 = 0.0f;
            _1153 = 0.0f;
            _1154 = 0.0f;
          } else {
            _1149 = 54;
            _1150 = _524;
            _1151 = 0.0f;
            _1152 = 0.0f;
            _1153 = 0.0f;
            _1154 = 0.0f;
          }
        } else {
          _1149 = _121;
          _1150 = _524;
          _1151 = 0.0f;
          _1152 = 0.0f;
          _1153 = 0.0f;
          _1154 = 0.0f;
        }
      }
    } else {
      __defer_1102_1122 = true;
    }
    if (__defer_1102_1122) {
      _1125 = (uint)((_1105 * 255.0f) + 0.5f);
      _1127 = ((uint)((uint)(_1125)) >> 5) & 7;
      if (!(_1127 == 0)) {
        _1134 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1127) + (int)(1)))];
        _1135 = _1134.x;
        _1136 = _1134.y;
        _1140 = min((1.0f - _1136), _1135);
        _1141 = (((float)((uint)((uint)(_1125 & 31)))) * 0.032258064f);
        _1142 = _1136;
        _1143 = _1135;
      } else {
        _1140 = 0.0f;
        _1141 = 0.0f;
        _1142 = 0.0f;
        _1143 = 0.0f;
      }
      _1145 = _effectiveMetallicForVelvet;
      _1149 = _121;
      _1150 = (half)(half(_1145 * _1143));
      _1151 = _1140;
      _1152 = _1141;
      _1153 = _1142;
      _1154 = _1143;
    }
    _1156 = ((_1149 & 126) == 66);
    _1157 = (_1149 == 52);
    _1158 = or(_1157, _1156);
    bool __defer_1148_1224 = false;
    bool __defer_1148_1218 = false;
    bool __defer_1148_1191 = false;
    bool __defer_1148_1181 = false;
    if (_1158) {
      _1161 = _frameNumber.x;
      _1164 = (float)((uint)((uint)(((int)((uint)((uint)(_1161)) * (uint)(73))) & 127)));
      _1167 = float(_1150);
      bool __defer_1159_1180 = false;
      if (or(_1157, (_1149 == 67))) {
        if (!(_1167 > (frac(frac(dot(float2(((_1164 * 32.665f) + _106), ((_1164 * 11.815f) + _107)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1157) {
            _1192 = 1.0f;
            __defer_1148_1191 = true;
          } else {
            __defer_1159_1180 = true;
          }
        } else {
          _1648 = _1167;
          _1649 = 0.0h;
          _1650 = _735;
          _1651 = _736;
          _1652 = _737;
          _1653 = 51;
          _1654 = _987;
          _1655 = _988;
          _1656 = _989;
          _1657 = 0.0f;
          _1658 = 0.0f;
          _1659 = 0.0f;
        }
      } else {
        __defer_1159_1180 = true;
      }
      if (__defer_1159_1180) {
        if (_1156) {
          _1219 = _1167;
          _1220 = 0.0h;
          _1221 = ((_1103 * 2.0f) + -1.0f);
          _1222 = ((_1104 * 2.0f) + -1.0f);
          _1223 = ((_1105 * 2.0f) + -1.0f);
          __defer_1148_1218 = true;
        } else {
          _1182 = _1167;
          _1183 = 0.0h;
          __defer_1148_1181 = true;
        }
      }
    } else {
      _1182 = 0.0f;
      _1183 = _1150;
      __defer_1148_1181 = true;
    }
    if (__defer_1148_1181) {
      if (_1157) {
        _1192 = _1182;
        __defer_1148_1191 = true;
      } else {
        _1219 = _1182;
        _1220 = _1183;
        _1221 = _735;
        _1222 = _736;
        _1223 = _737;
        __defer_1148_1218 = true;
      }
    }
    if (__defer_1148_1191) {
      _1195 = (_1103 * 2.0f) + -1.0f;
      _1196 = (_1104 * 2.0f) + -1.0f;
      _1198 = 1.0f - abs(_1195);
      _1199 = abs(_1196);
      _1200 = _1198 - _1199;
      if (!(_1200 >= 0.0f)) {
        _1211 = ((1.0f - _1199) * select((_1195 >= 0.0f), 1.0f, -1.0f));
        _1212 = (_1198 * select((_1196 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1211 = _1195;
        _1212 = _1196;
      }
      _1214 = rsqrt(dot(float3(_1211, _1212, _1200), float3(_1211, _1212, _1200)));  // [sem: invLength]
      _1225 = _1192;
      _1226 = 0.0h;
      _1227 = (_1214 * _1211);
      _1228 = (_1214 * _1212);
      _1229 = (_1214 * _1200);
      __defer_1148_1224 = true;
    }
    if (__defer_1148_1218) {
      if (_1158) {
        _1225 = _1219;
        _1226 = _1220;
        _1227 = _1221;
        _1228 = _1222;
        _1229 = _1223;
        __defer_1148_1224 = true;
      } else {
        _1648 = _1219;
        _1649 = _1220;
        _1650 = _1221;
        _1651 = _1222;
        _1652 = _1223;
        _1653 = _1149;
        _1654 = _987;
        _1655 = _988;
        _1656 = _989;
        _1657 = 0.0f;
        _1658 = 0.0f;
        _1659 = 0.0f;
      }
    }
    if (__defer_1148_1224) {
      _1231 = _renderParams.z;
      if (!(_1231 > 0.0f)) {
        _1235 = _renderParams2.y;
        if (!(_1235 > 0.0f)) {
          _1241 = (half)(saturate((half)(_281 + 0.15002441h)));
        } else {
          _1241 = _281;
        }
      } else {
        _1241 = _281;
      }
      _1242 = float(_1241);
      _1243 = float(_311);
      _1244 = float(_312);
      _1245 = float(_313);
      _1246 = -0.0f - _1081;
      _1247 = -0.0f - _1082;
      _1248 = -0.0f - _1083;
      _1250 = _bevelParams.y;
      if (_1157) {
        _1254 = _globalLightParams.z;
        _1258 = _globalLightParams.w;
        _1263 = (((asfloat(_1254) * _1242) + _1250) + (asfloat(_1258) * float(_280)));
      } else {
        _1263 = _1250;
      }
      _1264 = dot(float3(_1227, _1228, _1229), float3(_1246, _1247, _1248));
      _1268 = _1246 - (_1264 * _1227);
      _1269 = _1247 - (_1264 * _1228);
      _1270 = _1248 - (_1264 * _1229);
      _1271 = dot(float3(_1268, _1269, _1270), float3(_1268, _1269, _1270));
      _1275 = rsqrt((_1271 * _1271) + 0.0001f) * _1271;
      _1281 = _debugNormal.y;
      _1283 = _1242 * _1242;
      _1285 = _variableRateShadingParams.z;
      _1287 = saturate(_1285 * _1283);  // [sem: expr_sat]
      _1288 = _variableRateShadingParams.w;
      _1290 = saturate(_1288 * _1283);  // [sem: expr_sat]
      _1291 = log2(_1243);
      _1292 = log2(_1244);
      _1293 = log2(_1245);
      _1297 = _1264 * 2.0f;
      _1298 = _1297 - _1263;
      _1309 = (1.3870968f - (_1275 * 0.516129f)) * sqrt(saturate((_1275 * 0.5f) + 0.5f));
      _1314 = 1.0f - sqrt(saturate(1.0f - (_1309 * _1309)));
      _1315 = _1314 * _1314;
      _1319 = 0.9534794f - ((_1315 * _1315) * (_1314 * 0.9534794f));
      _1320 = _1309 * 0.6451613f;
      _1324 = sqrt(1.0f - (_1320 * _1320)) * 0.5f;
      _1336 = ((_1319 * _1319) * (exp2((((_1298 * _1298) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f))) * exp2(-5.741926f - (_1275 * 5.265837f));
      _1340 = _1297 - (_1281 * _1263);
      _1362 = ((exp2((((_1340 * _1340) * -0.5f) / (_1290 * _1290)) * 1.442695f) / (_1290 * 2.5066283f)) * 0.06511277f) * exp2((_1275 * 24.525816f) + -24.208424f);
      _1372 = min(0.0f, (-0.0f - ((_1336 * exp2(_1324 * _1291)) + (_1362 * exp2(log2(exp2(_1291)) * 0.8f)))));
      _1373 = min(0.0f, (-0.0f - ((_1336 * exp2(_1324 * _1292)) + (_1362 * exp2(log2(exp2(_1292)) * 0.8f)))));
      _1374 = min(0.0f, (-0.0f - ((_1336 * exp2(_1324 * _1293)) + (_1362 * exp2(log2(exp2(_1293)) * 0.8f)))));
      _1383 = saturate(abs(dot(float3(_1246, _1247, _1248), float3(_1227, _1228, _1229))));  // [sem: expr_sat]
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1383, _1242, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1383, _1242, saturate(sqrt(exp2(_1292 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1398 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1383, _1242, saturate(sqrt(exp2(_1293 * 1.5f)))), 0.0f);
      _1403 = min(0.99f, _1392.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1395.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = min(0.99f, _1398.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1406 = min(0.99f, _1392.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1407 = min(0.99f, _1395.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1408 = min(0.99f, _1398.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1409 = _1403 * _1403;
      _1410 = _1404 * _1404;
      _1411 = _1405 * _1405;
      _1412 = _1406 * _1406;
      _1413 = _1407 * _1407;
      _1414 = _1408 * _1408;
      _1415 = _1412 * _1406;
      _1416 = _1413 * _1407;
      _1417 = _1414 * _1408;
      _1418 = 1.0f - _1409;
      _1419 = 1.0f - _1410;
      _1420 = 1.0f - _1411;
      _1430 = _1418 * _1418;
      _1431 = _1419 * _1419;
      _1432 = _1420 * _1420;
      _1433 = _1430 * _1418;
      _1434 = _1431 * _1419;
      _1435 = _1432 * _1420;
      _1443 = min(max(_1242, 0.18f), 0.6f);
      _1444 = _1443 * _1443;
      _1445 = _1444 * 0.25f;
      _1446 = _1444 * 4.0f;
      _1448 = (_1404 + _1403) + _1405;
      _1449 = _1403 / _1448;
      _1450 = _1404 / _1448;
      _1451 = _1405 / _1448;
      _1452 = dot(float3(_1444, _1445, _1446), float3(_1449, _1450, _1451));
      _1453 = _1452 * _1452;
      _1454 = asin(min(max(_1264, -1.0f), 1.0f));
      _1455 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1449, _1450, _1451));
      _1465 = _1455 * _1455;
      _1488 = (_1407 + _1406) + _1408;
      _1492 = dot(float3(_1444, _1445, _1446), float3((_1406 / _1488), (_1407 / _1488), (_1408 / _1488)));
      _1496 = sqrt((_1492 * _1492) + (_1453 * 2.0f));
      _1514 = (_1492 * 3.0f) + (_1452 * 2.0f);
      _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1496) / ((_1514 * _1415) + _1406);
      _1522 = (((_1416 + _1407) * ((_1410 * 0.7f) + 1.0f)) * _1496) / ((_1514 * _1416) + _1407);
      _1523 = (((_1417 + _1408) * ((_1411 * 0.7f) + 1.0f)) * _1496) / ((_1514 * _1417) + _1408);
      _1532 = _1454 - (((_1465 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
      _1539 = _1454 - (((_1465 * (((_1410 * 4.0f) * _1413) + (_1431 * 2.0f))) * (1.0f - ((_1413 * 2.0f) / _1431))) / _1434);
      _1546 = _1454 - (((_1465 * (((_1411 * 4.0f) * _1414) + (_1432 * 2.0f))) * (1.0f - ((_1414 * 2.0f) / _1432))) / _1435);
      _1574 = exp2((((_1454 * _1454) * -0.5f) / _1453) * 1.442695f) * 0.7f;
      _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1532 * _1532) * -0.5f) / ((_1521 * _1521) + _1453)) * 1.442695f)) + ((((_1392.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1574;
      _1576 = ((((((_1416 * _1410) / _1434) + ((_1407 * _1410) / _1419)) * 4.3982296f) * exp2((((_1539 * _1539) * -0.5f) / ((_1522 * _1522) + _1453)) * 1.442695f)) + ((((_1395.x + _1373) * 0.25f) - _1373) * 6.2831855f)) * _1574;
      _1577 = ((((((_1417 * _1411) / _1435) + ((_1408 * _1411) / _1420)) * 4.3982296f) * exp2((((_1546 * _1546) * -0.5f) / ((_1523 * _1523) + _1453)) * 1.442695f)) + ((((_1398.x + _1374) * 0.25f) - _1374) * 6.2831855f)) * _1574;
      if (!(_1149 == 67)) {
        _1582 = max(0.1f, _1225);
      } else {
        _1582 = 1.0f;
      }
      _1592 = max(0.01f, ((_1582 * (_1243 - _1575)) + _1575));
      _1593 = max(0.01f, ((_1582 * (_1244 - _1576)) + _1576));
      _1594 = max(0.01f, ((_1582 * (_1245 - _1577)) + _1577));
      _1596 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1603 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1613 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1623 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1637 = _exposure4.x;
      _1648 = _1225;
      _1649 = _1226;
      _1650 = _1227;
      _1651 = _1228;
      _1652 = _1229;
      _1653 = _1149;
      _1654 = (min(30000.0f, (_1637 * (((((_1603.x * _935) + (_1596.x * _934)) + (_1613.x * _936)) + (_1623.x * _937)) / _1592))) + _987);
      _1655 = (min(30000.0f, (_1637 * (((((_1603.y * _935) + (_1596.y * _934)) + (_1613.y * _936)) + (_1623.y * _937)) / _1593))) + _988);
      _1656 = (min(30000.0f, (_1637 * (((((_1603.z * _935) + (_1596.z * _934)) + (_1613.z * _936)) + (_1623.z * _937)) / _1594))) + _989);
      _1657 = _1592;
      _1658 = _1593;
      _1659 = _1594;
    }
    _1666 = -0.0f - min(0.0f, (-0.0f - _1654));
    _1667 = -0.0f - min(0.0f, (-0.0f - _1655));
    _1668 = -0.0f - min(0.0f, (-0.0f - _1656));
    _1670 = __3__36__0__0__g_sceneAO.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1677 = __3__36__0__0__g_sceneAO.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1686 = __3__36__0__0__g_sceneAO.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1695 = __3__36__0__0__g_sceneAO.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1702 = (((float(_1677.x) * _935) + (float(_1670.x) * _934)) + (float(_1686.x) * _936)) + (float(_1695.x) * _937);
    bool __defer_1647_1711 = false;
    if ((uint)_1653 > (uint)11) {
      _1709 = ((uint)_1653 < (uint)19);
      if (!((uint)_1653 < (uint)20)) {
        _1712 = _1709;
        __defer_1647_1711 = true;
      } else {
        _1715 = _1709;
        _1716 = true;
      }
    } else {
      if (!((uint)_1653 > (uint)10)) {
        _1712 = false;
        __defer_1647_1711 = true;
      } else {
        _1715 = false;
        _1716 = true;
      }
    }
    if (__defer_1647_1711) {
      _1715 = _1712;
      _1716 = (_1653 == 107);
    }
    _1721 = (_1653 == 65);
    _1722 = or(_1721, or(_1715, or((_1653 == 96), _1716)));
    _1725 = select(_1722, float(_1649), 0.0f);
    _1727 = ((uint)(_1653 & 24) > (uint)23);
    if (_1727) {
      _1729 = (_1653 == 29);
      if (_1729) {
        _1734 = float(saturate(_281));
      } else {
        _1734 = 0.0f;
      }
      _1736 = (uint)((half)(_280 * 255.0h));
      if (_189) {
        _1745 = select(((_1736 & 128) != 0), 1.0f, 0.0f);
        _1746 = (((float)((uint)((uint)(_1736 & 127)))) * 0.007874016f);
      } else {
        _1745 = 0.0f;
        _1746 = 0.0f;
      }
      _1747 = half(_1746);
      _1751 = (_1747 > 0.99902344h);
      _1756 = _1747;
      _1757 = (half)(select(or((_1653 == 24), _1729), 0.010002136f, _281));
      _1758 = (half)(select(_1751, 1.0f, _311));
      _1759 = (half)(select(_1751, 1.0f, _312));
      _1760 = (half)(select(_1751, 1.0f, _313));
      _1761 = _1745;
      _1762 = _1734;
    } else {
      _1756 = (half)(select(_1722, 0.0f, _1649));
      _1757 = _281;
      _1758 = _311;
      _1759 = _312;
      _1760 = _313;
      _1761 = 0.0f;
      _1762 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1758), float(_1759), float(_1760));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1758 = half(_rndx_fscColor.x);
      _1759 = half(_rndx_fscColor.y);
      _1760 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1763 = _1653 & -2;
    _1764 = (_1763 == 66);
    _1765 = (_1653 == 52);
    _1766 = or(_1765, _1764);
    _1767 = -0.0f - _1081;
    _1768 = -0.0f - _1082;
    _1769 = -0.0f - _1083;
    _1770 = dot(float3(_1767, _1768, _1769), float3(_735, _736, _737));
    if (_1766) {
      _1774 = abs(_1770);
    } else {
      _1774 = _1770;
    }
    _1775 = saturate(_1774);  // [sem: _1774_sat]
    _1776 = _119.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1777 = (_1776 == 0);
    if (_1777) {
      bool __defer_1778_1794 = false;
      if ((uint)_121 > (uint)50) {
        if (!or(((_119.x & 125) == 105), ((uint)_121 < (uint)68))) {
          __defer_1778_1794 = true;
        } else {
          _1797 = true;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              __defer_1778_1794 = true;
            } else {
              _1797 = true;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1778_1794 = true;
            } else {
              _1797 = true;
            }
          }
        } else {
          __defer_1778_1794 = true;
        }
      }
      if (__defer_1778_1794) {
        _1797 = (_121 == 98);
      }
    } else {
      _1797 = true;
    }
    [branch]
    if (_1727) {
      _1806 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_103, _105, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1806 = _116.x;
    }
    _1808 = _projToPrevProj[0].x;
    _1809 = _projToPrevProj[1].x;
    _1810 = _projToPrevProj[3].x;
    _1812 = _projToPrevProj[0].y;
    _1813 = _projToPrevProj[1].y;
    _1814 = _projToPrevProj[3].y;
    _1816 = _projToPrevProj[0].z;
    _1817 = _projToPrevProj[1].z;
    _1818 = _projToPrevProj[3].z;
    _1820 = _projToPrevProj[0].w;
    _1821 = _projToPrevProj[1].w;
    _1822 = _projToPrevProj[3].w;
    _1834 = mad(_1818, _1806, mad(_1814, _1039, (_1810 * _1037))) + _1822;
    if (_1797) {
      _1841 = __3__36__0__0__g_velocity.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1847 = (_1841.x * 2.0f);
      _1848 = (_1841.y * 2.0f);
    } else {
      _1847 = (((mad(_1816, _1806, mad(_1812, _1039, (_1808 * _1037))) + _1820) / _1834) - _1037);
      _1848 = (((mad(_1817, _1806, mad(_1813, _1039, (_1809 * _1037))) + _1821) / _1834) - _1039);
    }
    _1850 = _556 / max(1e-07f, _1806);
    _1851 = _1847 * 0.5f;
    _1852 = _1848 * 0.5f;
    _1853 = _1851 + _113;
    _1854 = _114 - _1852;
    _1862 = select(or(or((_1853 < 0.0f), (_1853 > 1.0f)), or((_1854 < 0.0f), (_1854 > 1.0f))), 1.0f, 0.0f);
    _1864 = _bufferSizeAndInvSize.x;
    _1865 = _bufferSizeAndInvSize.y;
    _1868 = (_1864 * _1853) + -0.5f;
    _1869 = (_1865 * _1854) + -0.5f;
    _1872 = (int)(floor(_1868));
    _1873 = (int)(floor(_1869));
    _1874 = (float)((int)(_1872));
    _1875 = (float)((int)(_1873));
    _1878 = _bufferSizeAndInvSize.z;
    _1879 = _bufferSizeAndInvSize.w;
    _1880 = (_1874 + 0.5f) * _1878;
    _1881 = (_1875 + 0.5f) * _1879;
    _1883 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1880, _1881));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1906 = mad(((uint)((uint)(_1883.w)) >> 24), 16777216, mad(((uint)((uint)(_1883.z)) >> 24), 65536, mad(((uint)((uint)(_1883.y)) >> 24), 256, ((uint)((uint)(_1883.x)) >> 24))));
    if (_1777) {
      bool __defer_1907_1925 = false;
      if ((uint)_121 > (uint)50) {
        if (!or((_121 == 98), or(((_119.x & 125) == 105), ((uint)_121 < (uint)68)))) {
          __defer_1907_1925 = true;
        } else {
          _1936 = 0.0f;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              __defer_1907_1925 = true;
            } else {
              _1936 = 0.0f;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1907_1925 = true;
            } else {
              _1936 = 0.0f;
            }
          }
        } else {
          __defer_1907_1925 = true;
        }
      }
      if (__defer_1907_1925) {
        _1927 = _diffViewPosAccurate.x;
        _1928 = _diffViewPosAccurate.y;
        _1929 = _diffViewPosAccurate.z;
        _1931 = _viewDir.x;
        _1932 = _viewDir.y;
        _1933 = _viewDir.z;
        _1936 = dot(float3(_1931, _1932, _1933), float3(_1927, _1928, _1929));
      }
    } else {
      _1936 = 0.0f;
    }
    _1942 = _screenPercentage.x;
    _1943 = _screenPercentage.y;
    _1944 = _1942 * 2.0f;
    _1945 = _1944 * abs(_113 + -0.5f);
    _1946 = _1943 * 2.0f;
    _1947 = _1946 * abs(_114 + -0.5f);
    _1951 = sqrt(dot(float2(_1945, _1947), float2(_1945, _1947)) + 1.0f) * _1850;
    _1968 = _1944 * abs(_1853 + -0.5f);
    _1969 = _1946 * abs(_1854 + -0.5f);
    _1972 = sqrt(dot(float2(_1968, _1969), float2(_1968, _1969)) + 1.0f);
    _1987 = or(_642, ((uint)((int)(_1653) + (int)(-97)) < (uint)2));
    _1989 = _1850 * _1850;
    _1991 = (_1989 * select(_1987, 0.5f, 0.2f)) + 1.0f;
    _1995 = ((uint)((int)(_1653) + (int)(-51)) < (uint)17);
    if (_1995) {
      _1998 = _diffViewPosAccurate.x;
      _1999 = _diffViewPosAccurate.y;
      _2000 = _diffViewPosAccurate.z;
      _2014 = (1000.0f - (saturate((float)((bool)((sqrt(((_1998 * _1998) + (_1999 * _1999)) + (_2000 * _2000)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2014 = 50.0f;
    }
    _2020 = select(_1995, 0.0f, ((_577 * 0.1f) * max(0.0f, (_1850 + -1.0f))));
    _2025 = max(0.0f, (abs(_1951 - (_1972 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1883.x & 16777215)))) * 5.960465e-08f))) - _1936))) - _2020));
    _2026 = max(0.0f, (abs(_1951 - (_1972 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1883.y & 16777215)))) * 5.960465e-08f))) - _1936))) - _2020));
    _2027 = max(0.0f, (abs(_1951 - (_1972 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1883.z & 16777215)))) * 5.960465e-08f))) - _1936))) - _2020));
    _2028 = max(0.0f, (abs(_1951 - (_1972 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1883.w & 16777215)))) * 5.960465e-08f))) - _1936))) - _2020));
    _2029 = _2025 * _2025;
    _2030 = _2026 * _2026;
    _2031 = _2027 * _2027;
    _2032 = _2028 * _2028;
    _2034 = (-1.442695f / ((_1989 * 0.1f) + 1.0f)) * select(_1987, 0.2f, _2014);
    _2047 = select((_2029 > _1991), 0.0f, exp2(_2034 * _2029));
    _2048 = select((_2030 > _1991), 0.0f, exp2(_2030 * _2034));
    _2049 = select((_2031 > _1991), 0.0f, exp2(_2031 * _2034));
    _2050 = select((_2032 > _1991), 0.0f, exp2(_2032 * _2034));
    if (!_1727) {
      _2052 = _1906 & 127;
      _2053 = _1906 & 32512;
      _2054 = _1906 & 8323072;
      _2055 = _1906 & 2130706432;
      _2077 = ((uint)((int)(_2052) + (int)(-51)) < (uint)17);
      _2079 = ((uint)((uint)(_1906)) >> 8) & 127;
      _2081 = ((uint)((int)(_2079) + (int)(-51)) < (uint)17);
      _2083 = ((uint)((uint)(_1906)) >> 16) & 127;
      _2085 = ((uint)((int)(_2083) + (int)(-51)) < (uint)17);
      _2087 = ((uint)((uint)(_1906)) >> 24) & 127;
      _2089 = ((uint)((int)(_2087) + (int)(-51)) < (uint)17);
      _2102 = ((uint)((int)(_121) + (int)(-51)) < (uint)17);
      _2104 = or((_1776 != 0), _2102);
      _2113 = (_1653 == 6);
      _2135 = ((uint)((int)(_1653) + (int)(-105)) < (uint)3);
      _2193 = (_2047 * ((float)((bool)(and(or(_679, and((_2052 != 52), ((_1906 & 126) != 66))), (!or((_2104 ^ or(((_1906 & 128) != 0), _2077)), or((_2113 ^ (_2052 == 6)), or((_2102 ^ _2077), (_2135 ^ or((_2052 == 107), ((uint)((int)(_2052) + (int)(-105)) < (uint)2))))))))))));
      _2194 = (_2048 * ((float)((bool)(and(or(_679, and((_2053 != 13312), ((_1906 & 32256) != 16896))), (!or((_2104 ^ or(((_1906 & 32768) != 0), _2081)), or((_2113 ^ (_2053 == 1536)), or((_2102 ^ _2081), (_2135 ^ or(((_1906 & 32000) == 26880), (_2053 == 27136))))))))))));
      _2195 = (_2049 * ((float)((bool)(and(or(_679, and((_2054 != 3407872), ((_1906 & 8257536) != 4325376))), (!or((_2104 ^ or(((_1906 & 8388608) != 0), _2085)), or((_2113 ^ (_2054 == 393216)), or((_2102 ^ _2085), (_2135 ^ or(((_1906 & 8192000) == 6881280), (_2054 == 6946816))))))))))));
      _2196 = (_2050 * ((float)((bool)(and(or(_679, and((_2055 != 872415232), ((_1906 & 2113929216) != 1107296256))), (!or((_2104 ^ or(((int)_1906 < (int)0), _2089)), or((_2113 ^ (_2055 == 100663296)), or((_2102 ^ _2089), (_2135 ^ or(((_1906 & 2097152000) == 1761607680), (_2055 == 1778384896))))))))))));
      _2197 = ((int)(uint)((int)(or(or((_2055 == 671088640), ((uint)((int)(_2087) + (int)(-12)) < (uint)9)), or(or((_2054 == 2621440), ((uint)((int)(_2083) + (int)(-12)) < (uint)9)), or(or((_2052 == 40), ((uint)((int)(_2052) + (int)(-12)) < (uint)9)), or((_2053 == 10240), ((uint)((int)(_2079) + (int)(-12)) < (uint)9))))))));
    } else {
      _2193 = _2047;
      _2194 = _2048;
      _2195 = _2049;
      _2196 = _2050;
      _2197 = 0;
    }
    _2199 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1880, _1881));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2218 = min(1.0f, ((((float)((uint)((uint)(_2199.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2219 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2220 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2222 = rsqrt(dot(float3(_2218, _2219, _2220), float3(_2218, _2219, _2220)));  // [sem: invLength]
    _2227 = saturate(dot(float3(_735, _736, _737), float3((_2222 * _2218), (_2222 * _2219), (_2222 * _2220))));  // [sem: expr_sat]
    _2242 = min(1.0f, ((((float)((uint)((uint)(_2199.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2243 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2244 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2246 = rsqrt(dot(float3(_2242, _2243, _2244), float3(_2242, _2243, _2244)));  // [sem: invLength]
    _2251 = saturate(dot(float3(_735, _736, _737), float3((_2246 * _2242), (_2246 * _2243), (_2246 * _2244))));  // [sem: expr_sat]
    _2266 = min(1.0f, ((((float)((uint)((uint)(_2199.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2267 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2268 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2270 = rsqrt(dot(float3(_2266, _2267, _2268), float3(_2266, _2267, _2268)));  // [sem: invLength]
    _2275 = saturate(dot(float3(_735, _736, _737), float3((_2270 * _2266), (_2270 * _2267), (_2270 * _2268))));  // [sem: expr_sat]
    _2290 = min(1.0f, ((((float)((uint)((uint)(_2199.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2291 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2292 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2199.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2294 = rsqrt(dot(float3(_2290, _2291, _2292), float3(_2290, _2291, _2292)));  // [sem: invLength]
    _2299 = saturate(dot(float3(_735, _736, _737), float3((_2294 * _2290), (_2294 * _2291), (_2294 * _2292))));  // [sem: expr_sat]
    _2302 = select(or(_1765, or(_1764, _1987)), 0.01f, 1.0f);
    _2319 = _1868 - _1874;
    _2320 = _1869 - _1875;
    _2321 = 1.0f - _2319;
    _2322 = 1.0f - _2320;
    _2327 = (_2321 * _2320) * _2193;
    _2329 = (_2320 * _2319) * _2194;
    _2331 = (_2322 * _2319) * _2195;
    _2333 = (_2322 * _2321) * _2196;
    _2335 = saturate(select(_1727, 1.0f, (pow(_2275, _2302))) * _2327);  // [sem: expr_sat]
    _2336 = saturate(select(_1727, 1.0f, (pow(_2299, _2302))) * _2329);  // [sem: expr_sat]
    _2337 = saturate(select(_1727, 1.0f, (pow(_2251, _2302))) * _2331);  // [sem: expr_sat]
    _2338 = saturate(select(_1727, 1.0f, (pow(_2227, _2302))) * _2333);  // [sem: expr_sat]
    _2341 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2342 = WaveReadLaneFirst(_2341);
    [branch]
    if (!(_2342 == 0)) {
      _2350 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_103) >> 5), ((int)(_105) >> 5), 0)))).x) & 4;
      _2352 = (uint)((uint)(_2350)) >> 2;
      if (!(_2350 == 0)) {
        _2360 = max((saturate(dot(float3(_1666, _1667, _1668), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1862);
        _2361 = _2352;
      } else {
        _2360 = _1862;
        _2361 = _2352;
      }
    } else {
      _2360 = _1862;
      _2361 = 0;
    }
    _2363 = _temporalReprojectionParams.w;
    _2365 = _environmentLightingHistory[1].w;
    _2368 = _renderParams.y;
    _2371 = saturate(max(_2360, ((_2365 + _2363) + _2368)));  // [sem: expr_sat]
    _2372 = (uint)((uint)(_1873)) + (uint)(1);
    _2374 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1872, _2372, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2379 = (uint)((uint)(_1872)) + (uint)(1);
    _2380 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2379, _2372, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2385 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2379, _1873, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2390 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1872, _1873, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2395 = dot(float4(_2335, _2336, _2337, _2338), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2404 = saturate(dot(float4(_2335, _2336, _2337, _2338), float4(float(_2374.w), float(_2380.w), float(_2385.w), float(_2390.w))) * (1.0f / max(1.0f, _2395)));
    _2409 = sqrt((_1848 * _1848) + (_1847 * _1847)) * 50.0f;
    if (_1995) {
      _2418 = saturate(1.0f - _2409);  // [sem: expr_sat]
    } else {
      _2418 = (1.0f - (saturate(_2409) * 0.5f));  // [sem: expr_sat]
    }
    _2420 = _bufferSizeAndInvSize.w;
    _2422 = max(1.0f, (_2420 * 2160.0f));
    _2425 = min(31.0f, ((_2418 * 15.0f) * _2422));
    _2426 = (_1653 == 29);
    if (_2426) {
      _2430 = min(2.0f, _2425);
    } else {
      _2430 = _2425;
    }
    _2431 = (_1653 == 24);
    _2432 = select(_2431, 1.0f, _2404);
    _2435 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_113, _114), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2440 = saturate(_2435.w);  // [sem: expr_sat]
    _2443 = 1.0f / max(1e-06f, _2395);
    _2445 = _2443 * _2335;
    _2446 = _2443 * _2336;
    _2447 = _2443 * _2337;
    _2448 = _2443 * _2338;
    if (!((_2443 * _2395) == 0.0f)) {
      _2458 = _renderParams.z;
      _2463 = saturate(saturate(max(_2371, (1.0f / ((saturate((_2432 * _2432) * 4.0f) * _2430) + 1.0f))) + _2458));  // [sem: expr_sat]
    } else {
      _2463 = 1.0f;  // [sem: expr_sat]
    }
    _2504 = _exposure4.x;
    _2505 = 1.0f / _2504;
    _2506 = _exposure4.y;
    _2522 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2448 * float(_2390.x)) + ((_2447 * float(_2385.x)) + ((_2445 * float(_2374.x)) + (_2446 * float(_2380.x))))))) * _2506)))));
    _2523 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2448 * float(_2390.y)) + ((_2447 * float(_2385.y)) + ((_2445 * float(_2374.y)) + (_2446 * float(_2380.y))))))) * _2506)))));
    _2524 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2448 * float(_2390.z)) + ((_2447 * float(_2385.z)) + ((_2445 * float(_2374.z)) + (_2446 * float(_2380.z))))))) * _2506)))));
    bool __defer_2462_2554 = false;
    bool __defer_2462_2549 = false;
    if (_2368 == 0.0f) {
      if (_1764) {
        _2555 = _2522;
        _2556 = _2523;
        _2557 = _2524;
        _2558 = _2463;
        __defer_2462_2554 = true;
      } else {
        if (!_1765) {
          _2529 = dot(float3(_2522, _2523, _2524), float3(0.212671f, 0.71516f, 0.072169f));
          _2545 = ((min(_2529, _2435.y) / max(1e-06f, _2529)) * _2440) + saturate(1.0f - _2440);
          _2550 = saturate(((_2440 * 0.5f) * saturate(((_2435.x - _2529) * 2.0f) / max(1e-06f, _2435.x))) + _2463);  // [sem: expr_sat]
          _2551 = (_2545 * _2522);
          _2552 = (_2545 * _2523);
          _2553 = (_2545 * _2524);
        } else {
          _2550 = _2463;  // [sem: expr_sat]
          _2551 = _2522;
          _2552 = _2523;
          _2553 = _2524;
        }
        __defer_2462_2549 = true;
      }
    } else {
      _2550 = _2463;  // [sem: expr_sat]
      _2551 = _2522;
      _2552 = _2523;
      _2553 = _2524;
      __defer_2462_2549 = true;
    }
    if (__defer_2462_2549) {
      if (!_2431) {
        _2555 = _2551;
        _2556 = _2552;
        _2557 = _2553;
        _2558 = _2550;
        __defer_2462_2554 = true;
      } else {
        _2562 = _2551;
        _2563 = _2552;
        _2564 = _2553;
        _2565 = _2550;
        _2566 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2462_2554) {
      _2562 = _2555;
      _2563 = _2556;
      _2564 = _2557;
      _2565 = _2558;
      _2566 = saturate(_2404 + 0.0625f);  // [sem: expr_sat]
    }
    _2573 = (_2565 * (_1666 - _2562)) + _2562;
    _2574 = (_2565 * (_1667 - _2563)) + _2563;
    _2575 = (_2565 * (_1668 - _2564)) + _2564;
    __3__38__0__1__g_diffuseResultUAV[int2(_103, _105)] = float4((half)(half(_2573)), (half)(half(_2574)), (half)(half(_2575)), (half)(half(_2566)));
    _2583 = float(_1758);
    _2584 = float(_1759);
    _2585 = float(_1760);
    if ((_1653 & -5) == 51) {
      _2592 = saturate(((_2584 + _2583) + _2585) * 1.2f);  // [sem: expr_sat]
    } else {
      _2592 = 1.0f;  // [sem: expr_sat]
    }
    _2593 = float(_1756);
    _2599 = (0.7f / min(max(max(max(_2583, _2584), _2585), 0.01f), 0.7f)) * _2592;
    _2609 = (((_2599 * _2583) + -0.04f) * _2593) + 0.04f;
    _2610 = (((_2599 * _2584) + -0.04f) * _2593) + 0.04f;
    _2611 = (((_2599 * _2585) + -0.04f) * _2593) + 0.04f;
    _2612 = select(_1727, 1.0f, ((((float(_1677.y) * _935) + (float(_1670.y) * _934)) + (float(_1686.y) * _936)) + (float(_1695.y) * _937)));
    if (!_1727) {
      _2617 = saturate(1.0f - _1702);  // [sem: expr_sat]
    } else {
      _2617 = 1.0f;  // [sem: expr_sat]
    }
    _2621 = or((_1653 == 98), (_1763 == 96));
    if (!_2621) {
      bool __branch_chain_2622;
      if ((uint)((int)(_1653) + (int)(-105)) < (uint)2) {
        _2629 = _189;
        __branch_chain_2622 = true;
      } else {
        if (!((uint)((int)(_1653) + (int)(-11)) < (uint)9)) {
          _2629 = false;
          __branch_chain_2622 = true;
        } else {
          _2672 = 0.0h;
          _2673 = _1653;
          _2674 = 0.0f;
          _2675 = 0.0f;
          _2676 = 0.0f;
          __branch_chain_2622 = false;
        }
      }
      if (__branch_chain_2622) {
        _2631 = or((_1653 == 107), _2629);
        _2634 = select(_2631, 0.0f, _1756);
        if (or(_2631, (!_1721))) {
          bool __defer_2635_2654 = false;
          if (!(_1653 == 33)) {
            if (_1653 == 53) {
              if (!((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2635_2654 = true;
              } else {
                _2672 = _2634;
                _2673 = 51;
                _2674 = 0.0f;
                _2675 = 0.0f;
                _2676 = 0.0f;
              }
            } else {
              if (_1653 == 54) {
                _2672 = _2634;
                _2673 = select(((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2674 = 0.0f;
                _2675 = 0.0f;
                _2676 = 0.0f;
              } else {
                _2672 = _2634;
                _2673 = _1653;
                _2674 = 0.0f;
                _2675 = 0.0f;
                _2676 = 0.0f;
              }
            }
          } else {
            __defer_2635_2654 = true;
          }
          if (__defer_2635_2654) {
            _2657 = (uint)((_1105 * 255.0f) + 0.5f);
            _2659 = ((uint)((uint)(_2657)) >> 5) & 7;
            if (!(_2659 == 0)) {
              _2666 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2659) + (int)(1)))];
              _2667 = _2666.x;
              _2668 = _2666.y;
              _2672 = _2634;
              _2673 = _1653;
              _2674 = min((1.0f - _2668), _2667);
              _2675 = (((float)((uint)((uint)(_2657 & 31)))) * 0.032258064f);
              _2676 = _2667;
            } else {
              _2672 = _2634;
              _2673 = _1653;
              _2674 = 0.0f;
              _2675 = 0.0f;
              _2676 = 0.0f;
            }
          }
        } else {
          _2672 = 0.0h;
          _2673 = 65;
          _2674 = 0.0f;
          _2675 = 0.0f;
          _2676 = 0.0f;
        }
      }
    } else {
      _2672 = 0.0h;
      _2673 = _1653;
      _2674 = 0.0f;
      _2675 = 0.0f;
      _2676 = 0.0f;
    }
    _2677 = float(_1757);
    _2678 = max(0.1f, _2677);
    _2682 = (_1078 * _1078) + (_1076 * _1076);
    _2685 = sqrt(_2682 + (_1077 * _1077)) * 2.0f;
    [branch]
    if (_1757 < 0.099975586h) {
      _2694 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x);
    } else {
      _2694 = min(1000.0f, _2685);
    }
    _2697 = _nearFarProj.x;
    _2698 = _2697 / (_2694 + _125);
    _2700 = _projToPrevProj[0].x;
    _2701 = _projToPrevProj[1].x;
    _2702 = _projToPrevProj[3].x;
    _2704 = _projToPrevProj[0].y;
    _2705 = _projToPrevProj[1].y;
    _2706 = _projToPrevProj[3].y;
    _2708 = _projToPrevProj[0].z;
    _2709 = _projToPrevProj[1].z;
    _2710 = _projToPrevProj[3].z;
    _2712 = _projToPrevProj[0].w;
    _2713 = _projToPrevProj[1].w;
    _2714 = _projToPrevProj[3].w;
    _2716 = mad(_2704, _1039, (_2700 * _1037));
    _2720 = mad(_2705, _1039, (_2701 * _1037));
    _2724 = mad(_2706, _1039, (_2702 * _1037));
    _2726 = mad(_2710, _2698, _2724) + _2714;
    _2734 = mad(_2710, _116.x, _2724) + _2714;
    _2735 = (mad(_2708, _116.x, _2716) + _2712) / _2734;
    _2736 = (mad(_2709, _116.x, _2720) + _2713) / _2734;
    _2737 = _2735 - _1037;
    _2738 = _2736 - _1039;
    _2739 = ((mad(_2708, _2698, _2716) + _2712) / _2726) - _2735;
    _2740 = ((mad(_2709, _2698, _2720) + _2713) / _2726) - _2736;
    _2747 = _renderParams.y;
    _2749 = _2673 & -2;
    _2752 = (_2673 == 29);
    _2754 = select(or(_2752, or((_2749 == 24), (_2747 > 0.0f))), 1.0f, _2612);
    _2755 = _2754 * ((((_998.x * _935) + (_991.x * _934)) + (_1008.x * _936)) + (_1018.x * _937));
    _2756 = _2754 * ((((_998.y * _935) + (_991.y * _934)) + (_1008.y * _936)) + (_1018.y * _937));
    _2757 = _2754 * ((((_998.z * _935) + (_991.z * _934)) + (_1008.z * _936)) + (_1018.z * _937));
    _2758 = float(_2672);
    _2760 = _cavityParams.y;
    _2763 = min(max((_2760 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2789 = saturate(saturate(1.0f - (((_2758 * _125) / max(0.001f, _1775)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2763 * 0.075f)) + max(0.02f, _2677)) + (saturate(_125 * 0.025f) * 0.1f)) * min(max((_125 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2758) * 0.75f)));
    if (_2673 == 64) {
      _2798 = ((saturate(_125 * 0.25f) * (_2789 + -0.39990234f)) + 0.39990234f);
    } else {
      _2798 = _2789;
    }
    _2800 = (_2763 * 16.0f) + 16.0f;
    _2806 = select((_2763 > 1.0f), 0.0f, saturate((1.0f / _2800) * (_125 - _2800)));
    if (_2673 == 105) {
      _2817 = 1.0f;
      _2821 = select((_2673 == 65), 0.0f, _2817);
    } else {
      if (!((uint)(_2673 & 24) > (uint)23)) {
        _2817 = select((_2673 == 107), 1.0f, ((_2806 + _2798) - (_2806 * _2798)));
        _2821 = select((_2673 == 65), 0.0f, _2817);
      } else {
        _2821 = 0.0f;
      }
    }
    _2823 = _lightingParams.y;
    _2827 = saturate(_125 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2831 = saturate(1.0f - (select((_2823 == 0.0f), 0.0f, _2821) * _2827)) * saturate(sqrt((_2740 * _2740) + (_2739 * _2739)));
    bool __defer_2820_2842 = false;
    if ((uint)_2673 > (uint)50) {
      if ((uint)_2673 < (uint)68) {
        if (or((_2673 == 52), (_2749 == 66))) {
          __defer_2820_2842 = true;
        } else {
          _2845 = _2678;
        }
      } else {
        _2845 = _2678;
      }
    } else {
      if (_2749 == 66) {
        __defer_2820_2842 = true;
      } else {
        _2845 = _2678;
      }
    }
    if (__defer_2820_2842) {
      _2845 = max(0.9f, _2678);
    }
    _2846 = _2845 * _2845;
    _2847 = _2846 * _2846;
    _2860 = (((_2847 * _2275) - _2275) * _2275) + 1.0f;
    _2861 = (((_2847 * _2299) - _2299) * _2299) + 1.0f;
    _2862 = (((_2847 * _2251) - _2251) * _2251) + 1.0f;
    _2863 = (((_2847 * _2227) - _2227) * _2227) + 1.0f;
    _2880 = select(_2752, 1.0f, saturate((_2847 / (_2860 * _2860)) * _2275));
    _2881 = select(_2752, 1.0f, saturate((_2847 / (_2861 * _2861)) * _2299));
    _2882 = select(_2752, 1.0f, saturate((_2847 / (_2862 * _2862)) * _2251));
    _2883 = select(_2752, 1.0f, saturate((_2847 / (_2863 * _2863)) * _2227));
    _2903 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2379, _2372, 0))).x) * saturate(_2329)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1872, _2372, 0))).x) * saturate(_2327))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2379, _1873, 0))).x) * saturate(_2331))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1872, _1873, 0))).x) * saturate(_2333));
    _2919 = exp2(log2(saturate(max(((1.0f - _2678) * 0.75f), (1.0f - _1775)))) * 0.1f);
    _2921 = (_2678 * _2678) + 1.001f;
    _2937 = select(_2752, 1.0f, saturate((_2422 * _2422) * exp2(((((_2831 * 40.0f) * ((_2919 + _2921) / (_2921 - _2919))) + 1.0f) * 0.5f) * log2(saturate(_2678 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2673)) + (uint)(-12))) < (uint)9), or((_2197 != 0), (_2673 == 40)))) {
      _2951 = ((saturate(_125 * 0.005f) * (_2937 + -1.0f)) + 1.0f);
      _2952 = false;
      _2953 = max(0.25f, _2903);
    } else {
      _2951 = _2937;
      _2952 = true;
      _2953 = _2903;
    }
    _2954 = _1847 - _2737;
    _2955 = _1848 - _2738;
    _2957 = ((uint)((int)((uint)((uint)(_2673)) + (uint)(-51))) < (uint)17);
    if (or(_2957, and(_1797, _2952))) {
      _2970 = (31.0f - (saturate(sqrt((_2955 * _2955) + (_2954 * _2954)) * 200.0f) * 24.0f));
    } else {
      _2970 = 63.0f;
    }
    _2975 = (_2678 * 3.0f) * saturate(1.0f - (_2831 * 20.0f));
    if (_2957) {
      _2979 = max(3.0f, _2975);
    } else {
      _2979 = _2975;
    }
    _2989 = _renderParams.z;
    if (_2989 > 0.0f) {
      _2996 = saturate((_2831 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2996 = 0.0f;  // [sem: expr_sat]
    }
    _2997 = max(max(saturate(_2371), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2979, ((_2953 * _2951) * _2970)) + 1.0f)))))), _2996);
    _2999 = ((uint)(_2673 & 24) > (uint)23);
    [branch]
    if (_2999) {
      _3006 = _bufferSizeAndInvSize.x;
      _3007 = _bufferSizeAndInvSize.y;
      _3010 = (_3006 * ((_2737 * 0.5f) + _113)) + -0.5f;
      _3011 = (_3007 * (_114 - (_2738 * 0.5f))) + -0.5f;
      _3014 = (int)(floor(_3010));
      _3015 = (int)(floor(_3011));
      _3016 = (float)((int)(_3014));
      _3017 = (float)((int)(_3015));
      _3018 = _3010 - _3016;
      _3019 = _3011 - _3017;
      _3020 = 1.0f - _3018;
      _3021 = 1.0f - _3019;
      _3022 = _3021 * _3020;
      _3023 = _3021 * _3018;
      _3024 = _3020 * _3019;
      _3025 = _3019 * _3018;
      [branch]
      if (_2752) {
        _3028 = _bufferSizeAndInvSize.w;
        _3031 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3047 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3016 + 0.5f) * _3031), ((_3017 + 0.5f) * _3028)));
        _3054 = mad(_3047.w, 16777216, mad(_3047.z, 65536, mad(_3047.y, 256, _3047.x)));
        // [sem: expr_sat]
        _3083 = saturate(((float)((bool)(and(((uint)(_3054 & 24) > (uint)23), ((_3054 & 127) != 24))))) * saturate((_2880 * _2193) * _3024));
        // [sem: expr_sat]
        _3084 = saturate(((float)((bool)(and(((uint)(_3054 & 6144) > (uint)5888), ((_3054 & 32512) != 6144))))) * saturate((_2881 * _2194) * _3025));
        // [sem: expr_sat]
        _3085 = saturate(((float)((bool)(and(((uint)(_3054 & 1572864) > (uint)1507328), ((_3054 & 8323072) != 1572864))))) * saturate((_2882 * _2195) * _3023));
        // [sem: expr_sat]
        _3086 = saturate(((float)((bool)(and(((uint)(_3054 & 402653184) > (uint)385875968), ((_3054 & 2130706432) != 402653184))))) * saturate((_2883 * _2196) * _3022));
        _3110 = max(saturate(min(max(((_1762 / ((_645 * 0.005f) + 1.0f)) + (_2831 * 500.0f)), 0.03125f), 0.5f) + _2997), saturate(1.0f - dot(float4(_3083, _3084, _3085, _3086), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3111 = _3014;
        _3112 = _3015;
        _3113 = _3083;  // [sem: expr_sat]
        _3114 = _3084;  // [sem: expr_sat]
        _3115 = _3085;  // [sem: expr_sat]
        _3116 = _3086;  // [sem: expr_sat]
      } else {
        _3110 = (saturate((sqrt((_2738 * _2738) + (_2737 * _2737)) * 50.0f) + 0.125f) * 0.875f);
        _3111 = _3014;
        _3112 = _3015;
        _3113 = _3024;  // [sem: expr_sat]
        _3114 = _3025;  // [sem: expr_sat]
        _3115 = _3023;  // [sem: expr_sat]
        _3116 = _3022;  // [sem: expr_sat]
      }
    } else {
      _3110 = _2997;
      _3111 = _1872;
      _3112 = _1873;
      _3113 = saturate(_2880 * _2327);  // [sem: expr_sat]
      _3114 = saturate(_2881 * _2329);  // [sem: expr_sat]
      _3115 = saturate(_2882 * _2331);  // [sem: expr_sat]
      _3116 = saturate(_2883 * _2333);  // [sem: expr_sat]
    }
    _3117 = (uint)((uint)(_3112)) + (uint)(1);
    _3119 = __3__36__0__0__g_specularResultPrev.Load(int3(_3111, _3117, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3125 = ((float)((bool)(!(_2999 ^ ((half)(_3119.w) < 0.0h))))) * _3113;
    _3126 = (uint)((uint)(_3111)) + (uint)(1);
    _3127 = __3__36__0__0__g_specularResultPrev.Load(int3(_3126, _3117, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3133 = ((float)((bool)(!(_2999 ^ ((half)(_3127.w) < 0.0h))))) * _3114;
    _3134 = __3__36__0__0__g_specularResultPrev.Load(int3(_3126, _3112, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3140 = ((float)((bool)(!(_2999 ^ ((half)(_3134.w) < 0.0h))))) * _3115;
    _3141 = __3__36__0__0__g_specularResultPrev.Load(int3(_3111, _3112, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3147 = ((float)((bool)(!(_2999 ^ ((half)(_3141.w) < 0.0h))))) * _3116;
    _3216 = 1.0f / max(((_2827 * 0.000999f) + 1e-06f), dot(float4(_3125, _3133, _3140, _3147), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3218 = -0.0f - (min(0.0f, (-0.0f - ((((_3125 * float(_3119.x)) + (_3133 * float(_3127.x))) + (_3140 * float(_3134.x))) + (_3147 * float(_3141.x))))) * _3216);
    _3220 = -0.0f - (min(0.0f, (-0.0f - ((((_3125 * float(_3119.y)) + (_3133 * float(_3127.y))) + (_3140 * float(_3134.y))) + (_3147 * float(_3141.y))))) * _3216);
    _3222 = -0.0f - (min(0.0f, (-0.0f - ((((_3125 * float(_3119.z)) + (_3133 * float(_3127.z))) + (_3140 * float(_3134.z))) + (_3147 * float(_3141.z))))) * _3216);
    _3223 = _3216 * min(0.0f, (-0.0f - ((((_3125 * float(_3119.w)) + (_3133 * float(_3127.w))) + (_3140 * float(_3134.w))) + (_3147 * float(_3141.w)))));
    _3232 = max(_3110, select(_2957, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2612) - _2617) * 2.0f))) * 0.25f)));
    if (and((_2673 != 52), and((_2749 != 66), (_2747 == 0.0f)))) {
      _3239 = dot(float3(_3218, _3220, _3222), float3(0.212671f, 0.71516f, 0.072169f));
      _3240 = dot(float3(_2755, _2756, _2757), float3(0.212671f, 0.71516f, 0.072169f));
      _3242 = 1.0f / max(1e-06f, _3240);
      _3249 = ((min(_3239, _2435.z) / max(1e-09f, _3239)) * _2440) + saturate(1.0f - _2440);
      _3281 = max(max(max(_3232, ((_2440 * 0.5f) * saturate((((_2677 * 1000.0f) * _2831) * ((float(1.0h / ((half)(8.0h - ((half)(_1757 * 7.0h))))) * _2435.z) - _3239)) / max(1e-06f, _2435.z)))), (saturate(((_3239 - _3240) * _2831) * _3242) * 0.875f)), (saturate((_3239 - (_3240 * 4.0f)) * _3242) * 0.25f));
      _3282 = (_3249 * _3218);
      _3283 = (_3249 * _3220);
      _3284 = (_3249 * _3222);
    } else {
      _3281 = _3232;
      _3282 = _3218;
      _3283 = _3220;
      _3284 = _3222;
    }
    _3287 = _temporalReprojectionParams.w;
    _3289 = _environmentLightingHistory[1].w;
    _3292 = saturate(max(min(0.875f, _3281), (_3289 + _3287)));  // [sem: expr_sat]
    _3293 = _3282 * _2506;
    _3294 = _3283 * _2506;
    _3295 = _3284 * _2506;
    _3308 = ((max(0.001f, _2617) + _3223) * _3292) - _3223;
    _3318 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3292 * (_2755 - _3293)) + _3293))));
    _3319 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3292 * (_2756 - _3294)) + _3294))));
    _3320 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3292 * (_2757 - _3295)) + _3295))));
    __3__38__0__1__g_specularResultUAV[int2(_103, _105)] = float4((half)(half(_3318)), (half)(half(_3319)), (half)(half(_3320)), (half)(half(select(_2999, (-0.0f - _3308), _3308))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_103, _105)] = saturate((_2953 * 0.984375f) + 0.015625f);
    _3332 = select(_2999, 0.0f, _3308);
    _3337 = float(half(lerp(_3332, 1.0f, _2677)));
    _3338 = (_2749 == 64);
    _3340 = ((int)(uint)(_190)) ^ 1;
    if ((((int)(uint)(_3338)) & _3340) == 0) {
      _3357 = saturate(exp2((_3337 * _3337) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3347 = _cavityParams.z;
      _3357 = select((_3347 > 0.0f), select(_190, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _3359 = _cavityParams.x;
    _3360 = (_3359 == 0.0f);
    _3361 = select(_3360, 1.0f, _3357);
    _3362 = float(_208);
    _3363 = float(_209);
    _3364 = float(_210);
    if (_3338) {
      _3370 = (_3361 * _2609);
      _3371 = (_3361 * _2610);
      _3372 = (_3361 * _2611);
    } else {
      _3370 = _2609;
      _3371 = _2610;
      _3372 = _2611;
    }
    _3374 = _2583 * 0.875f;
    _3375 = _2584 * 0.875f;
    _3376 = _2585 * 0.875f;
    bool __defer_3369_3490 = false;
    if (!(_2673 == 37)) {
      _3378 = (_2673 == 54);
      _3379 = select(_3378, _3374, _3370);
      _3380 = select(_3378, _3375, _3371);
      _3381 = select(_3378, _3376, _3372);
      if (or((_2673 == 52), (_2749 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3396 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1650, _1651, _1652), float3(_1081, _1082, _1083)))))), (1.0f - max(0.75f, (_3337 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3402 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1775), (1.0f - _3337)), 0.0f);
        _3409 = ((_3402.x - _3396.x) * _1648) + _3396.x;
        _3410 = ((_3402.y - _3396.y) * _1648) + _3396.y;
        _3412 = (_3409 * 0.01f) + _3410;
        _3579 = _3409;
        _3580 = _3410;
        _3581 = _3412;
        _3582 = _3412;
        _3583 = _3412;
      } else {
        if ((uint)((int)((uint)((uint)(_2673)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3363) > 0.99f)) {
            _3420 = -0.0f - _3364;
            _3422 = rsqrt(dot(float3(_3420, 0.0f, _3362), float3(_3420, 0.0f, _3362)));  // [sem: invLength]
            _3426 = (_3422 * _3420);
            _3427 = (_3422 * _3362);
          } else {
            _3426 = 1.0f;
            _3427 = 0.0f;
          }
          _3429 = -0.0f - (_3363 * _3427);
          _3432 = (_3427 * _3362) - (_3426 * _3364);
          _3433 = _3426 * _3363;
          _3435 = rsqrt(dot(float3(_3429, _3432, _3433), float3(_3429, _3432, _3433)));  // [sem: invLength]
          _3440 = _viewPos.x;
          _3441 = _viewPos.y;
          _3442 = _viewPos.z;
          _3443 = _3440 + _1076;
          _3444 = _3441 + _1077;
          _3445 = _3442 + _1078;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3450 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3426, 0.0f, _3427), float3(_3443, _3444, _3445)), dot(float3((_3435 * _3429), (_3432 * _3435), (_3435 * _3433)), float3(_3443, _3444, _3445))), 0.0f);
          _3454 = _3450.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3455 = _3450.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3456 = _3450.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3458 = rsqrt(dot(float3(_3454, _3455, _3456), float3(_3454, _3455, _3456)));  // [sem: invLength]
          _3462 = (_3454 * _3458) + _735;
          _3463 = (_3455 * _3458) + _736;
          _3464 = (_3456 * _3458) + _737;
          _3466 = rsqrt(dot(float3(_3462, _3463, _3464), float3(_3462, _3463, _3464)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3479 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1775), (1.0f - _3337)), 0.0f);
          _3486 = _3479.y + (exp2(log2(saturate(dot(float3(_1767, _1768, _1769), float3((_3462 * _3466), (_3463 * _3466), (_3464 * _3466))))) * 32.0f) * 2.5f);
          _3579 = _3479.x;
          _3580 = _3479.y;
          _3581 = (_3486 + (_3479.x * _3379));
          _3582 = (_3486 + (_3479.x * _3380));
          _3583 = (_3486 + (_3479.x * _3381));
        } else {
          _3491 = _3379;
          _3492 = _3380;
          _3493 = _3381;
          __defer_3369_3490 = true;
        }
      }
    } else {
      _3491 = _3374;
      _3492 = _3375;
      _3493 = _3376;
      __defer_3369_3490 = true;
    }
    if (__defer_3369_3490) {
      bool __defer_3490_3561 = false;
      if (_3338) {
        if (_2673 == 65) {
          _3562 = _3491;
          _3563 = _3492;
          _3564 = _3493;
          __defer_3490_3561 = true;
        } else {
          _3499 = min(0.99f, _1775);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3504 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3499, saturate(1.0f - (_3337 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3509 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3499, saturate(1.0f - (_3337 * 0.47998047f))), 0.0f);
          _3513 = (_3509.x + _3504.x) * 0.5f;
          _3515 = (_3509.y + _3504.y) * 0.5f;
          _3579 = _3513;
          _3580 = _3515;
          _3581 = ((_3513 * _3491) + _3515);
          _3582 = ((_3513 * _3492) + _3515);
          _3583 = ((_3513 * _3493) + _3515);
        }
      } else {
        if (or((_2673 == 33), (_2673 == 53))) {
          _3532 = max(dot(float3(_2583, _2584, _2585), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3536 = sqrt(_2583) - _3532;
          _3537 = sqrt(_2584) - _3532;
          _3538 = sqrt(_2585) - _3532;
          _3545 = saturate(1.0f - (pow(_1775, 4.0f)));  // [sem: expr_sat]
          _3562 = ((((_3536 * _2674) + _3532) + (_3545 * (_3536 * (_2676 - _2674)))) * _2675);
          _3563 = ((((_3537 * _2674) + _3532) + ((_3537 * (_2676 - _2674)) * _3545)) * _2675);
          _3564 = ((((_3538 * _2674) + _3532) + ((_3538 * (_2676 - _2674)) * _3545)) * _2675);
        } else {
          _3562 = _3491;
          _3563 = _3492;
          _3564 = _3493;
        }
        __defer_3490_3561 = true;
      }
      if (__defer_3490_3561) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3569 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1775), (1.0f - _3337)), 0.0f);
        _3579 = _3569.x;
        _3580 = _3569.y;
        _3581 = ((_3569.x * _3562) + _3569.y);
        _3582 = ((_3569.x * _3563) + _3569.y);
        _3583 = ((_3569.x * _3564) + _3569.y);
      }
    }
    _3586 = select(or(_3338, _2999), 1.0f, _3361) * _2505;
    _3588 = (_3581 * _3318) * _3586;
    _3590 = (_3582 * _3319) * _3586;
    _3592 = (_3583 * _3320) * _3586;
    _3593 = _2573 * _2505;
    _3594 = _2574 * _2505;
    _3595 = _2575 * _2505;
    bool __defer_3578_3853 = false;
    if (or(_1995, _1727)) {
      _3854 = _1756;
      _3855 = _1757;
      _3856 = _1758;
      _3857 = _1759;
      _3858 = _1760;
      _3859 = _3332;
      __defer_3578_3853 = true;
    } else {
      if (!or((_1653 == 6), or((_1763 == 106), or(((uint)((int)(_1653) + (int)(-27)) < (uint)2), or((_1653 == 105), (_1653 == 26)))))) {
        if (!(_1653 == 7)) {
          _3616 = exp2(log2(_3332) * (saturate(_125 * 0.03125f) + 1.0f));
          _3618 = _viewPos.x;
          _3619 = _viewPos.y;
          _3620 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3626 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f);
          bool __branch_chain_3610;
          if (or((_1653 == 15), or((_1763 == 12), ((_1653 & -4) == 16)))) {
            _3645 = false;
            _3646 = true;
            __branch_chain_3610 = true;
          } else {
            if (!((uint)_1653 > (uint)10)) {
              _3645 = true;
              _3646 = false;
              __branch_chain_3610 = true;
            } else {
              if ((uint)_1653 < (uint)20) {
                _3645 = false;
                _3646 = false;
                __branch_chain_3610 = true;
              } else {
                if (!(_1653 == 97)) {
                  _3645 = (_1653 != 107);
                  _3646 = false;
                  __branch_chain_3610 = true;
                } else {
                  _3843 = _2593;
                  _3844 = _2677;
                  _3845 = _2583;
                  _3846 = _2584;
                  _3847 = _2585;
                  __branch_chain_3610 = false;
                }
              }
            }
          }
          if (__branch_chain_3610) {
            if (_3626.w < 1.0f) {
              _3650 = _weatherCheckFlag;
              if ((_3650 & 5) == 5) {
                if (_3626.y < 1.0f) {
                  _3656 = (_1653 == 36);
                  if (!_3656) {
                    _3659 = _climateTextureSize.x;
                    _3660 = _climateTextureSize.y;
                    _3666 = _climateTextureOnePixelMeter.x;
                    _3667 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3678 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3659) >> 1))) + ((_3618 + _1076) / _3666)) / ((float)((int)(_3659)))), (1.0f - ((((float)((int)((int)(_3660) >> 1))) + ((_3620 + _1078) / _3667)) / ((float)((int)(_3660)))))), 0.0f);
                    _3684 = _3678.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3685 = _3678.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3686 = _3678.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3687 = _3678.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3684 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3685 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3686 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3687 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3689 = _paramGlobalSand.x;
                  _3691 = _paramGlobalSand.y;
                  _3694 = 1.0f - saturate(((_3619 + _1077) - _3689) / _3691);
                  if (!(_3694 <= 0.0f)) {
                    _3697 = saturate(_3616);  // [sem: _3616_sat]
                    _3710 = ((_3685 * 0.33951f) + (_3684 * 0.61312f)) + (_3686 * 0.04737f);
                    _3711 = ((_3685 * 0.91636f) + (_3684 * 0.0702f)) + (_3686 * 0.01345f);
                    _3712 = ((_3685 * 0.10958f) + (_3684 * 0.02062f)) + (_3686 * 0.8698f);
                    _3717 = select(_3646, 1.0f, ((float)((bool)(saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3719 = _enableSandAO;
                    bool __defer_3696_3752 = false;
                    if (_3719 == 1) {
                      _3722 = 1.0f - _3626.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3656) {
                        _3753 = ((((_3722 * 10.0f) * _3687) * _3694) * _3697);
                        __defer_3696_3752 = true;
                      } else {
                        _3733 = saturate(_3687 + -0.5f);  // [sem: expr_sat]
                        _3756 = _3710;
                        _3757 = _3711;
                        _3758 = _3712;
                        // [sem: _3753_sat]
                        _3759 = ((((_3733 * 2.0f) * max((_3717 * _3626.x), min((_3697 * ((_3626.x * 7.0f) + 3.0f)), (_3733 * 40.0f)))) + (((_3722 * 10.0f) * _3697) * saturate((0.5f - _3687) * 2.0f))) * _3694);
                      }
                    } else {
                      _3751 = ((_3694 * _3687) * _3626.x) * _3717;
                      if (_3656) {
                        _3753 = _3751;
                        __defer_3696_3752 = true;
                      } else {
                        _3756 = _3710;
                        _3757 = _3711;
                        _3758 = _3712;
                        _3759 = _3751;  // [sem: _3753_sat]
                      }
                    }
                    if (__defer_3696_3752) {
                      _3756 = _3710;
                      _3757 = _3711;
                      _3758 = _3712;
                      _3759 = saturate(_3753);  // [sem: _3753_sat]
                    }
                  } else {
                    _3756 = 0.0f;
                    _3757 = 0.0f;
                    _3758 = 0.0f;
                    _3759 = 0.0f;  // [sem: _3753_sat]
                  }
                  _3763 = ((1.0f - _3626.w) * (1.0f - _3626.y)) * _3759;
                  _3764 = (_3763 > 0.0001f);
                  if (_3764) {
                    if (_3646) {
                      _3767 = saturate(_3763);  // [sem: _3763_sat]
                      _3794 = (((sqrt(_3756 * _2583) - _2583) * _3767) + _2583);
                      _3795 = (((sqrt(_3757 * _2584) - _2584) * _3767) + _2584);
                      _3796 = (((sqrt(_3758 * _2585) - _2585) * _3767) + _2585);
                    } else {
                      _3794 = ((_3763 * (_3756 - _2583)) + _2583);
                      _3795 = ((_3763 * (_3757 - _2584)) + _2584);
                      _3796 = ((_3763 * (_3758 - _2585)) + _2585);
                    }
                  } else {
                    _3794 = _2583;
                    _3795 = _2584;
                    _3796 = _2585;
                  }
                  if (and(_3656, _3764)) {
                    if (_3646) {
                      _3811 = (((sqrt(_2677 * 0.25f) - _2677) * saturate(_3763)) + _2677);
                      _3812 = _3794;
                      _3813 = _3795;
                      _3814 = _3796;
                    } else {
                      _3811 = ((_3763 * (0.25f - _2677)) + _2677);
                      _3812 = _3794;
                      _3813 = _3795;
                      _3814 = _3796;
                    }
                  } else {
                    _3811 = _2677;
                    _3812 = _3794;
                    _3813 = _3795;
                    _3814 = _3796;
                  }
                } else {
                  _3811 = _2677;
                  _3812 = _2583;
                  _3813 = _2584;
                  _3814 = _2585;
                }
                _3815 = saturate(_3812);  // [sem: _3812_sat]
                _3816 = saturate(_3813);  // [sem: _3813_sat]
                _3817 = saturate(_3814);  // [sem: _3814_sat]
                _3822 = (_3811 * (1.0f - _3616)) + _3616;
                _3825 = ((_3811 - _3822) * _3626.y) + _3822;
                _3832 = (((_3616 * _3616) * _3626.z) * ((float)((bool)(_3645)))) * saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f)));
                _3833 = _3832 * -0.5f;
                _3843 = (_2593 - (_3616 * _2593));
                _3844 = (_3825 - (_3832 * _3825));
                _3845 = ((_3833 * _3815) + _3815);
                _3846 = ((_3833 * _3816) + _3816);
                _3847 = ((_3833 * _3817) + _3817);
              } else {
                _3843 = _2593;
                _3844 = _2677;
                _3845 = _2583;
                _3846 = _2584;
                _3847 = _2585;
              }
            } else {
              _3843 = _2593;
              _3844 = _2677;
              _3845 = _2583;
              _3846 = _2584;
              _3847 = _2585;
            }
          }
          _3854 = (half)(half(_3843));
          _3855 = (half)(half(_3844));
          _3856 = (half)(half(_3845));
          _3857 = (half)(half(_3846));
          _3858 = (half)(half(_3847));
          _3859 = _3616;
        } else {
          _3854 = _1756;
          _3855 = _1757;
          _3856 = _1758;
          _3857 = _1759;
          _3858 = _1760;
          _3859 = _3332;
        }
        __defer_3578_3853 = true;
      } else {
        _3865 = _3332;
        _3866 = _1758;
        _3867 = _1759;
        _3868 = _1760;
        _3869 = _1757;
        _3870 = _1756;
        _3871 = _3593;
        _3872 = _3594;
        _3873 = _3595;
        _3874 = 0.0f;
        _3875 = 0.0f;
        _3876 = 0.0f;
      }
    }
    if (__defer_3578_3853) {
      if (_1766) {
        _3865 = _3859;
        _3866 = _3856;
        _3867 = _3857;
        _3868 = _3858;
        _3869 = _3855;
        _3870 = _3854;
        _3871 = 0.0f;
        _3872 = 0.0f;
        _3873 = 0.0f;
        _3874 = (_3593 * _1657);
        _3875 = (_3594 * _1658);
        _3876 = (_3595 * _1659);
      } else {
        _3865 = _3859;
        _3866 = _3856;
        _3867 = _3857;
        _3868 = _3858;
        _3869 = _3855;
        _3870 = _3854;
        _3871 = _3593;
        _3872 = _3594;
        _3873 = _3595;
        _3874 = 0.0f;
        _3875 = 0.0f;
        _3876 = 0.0f;
      }
    }
    _3878 = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3883 = float(_3878.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3884 = float(_3878.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3885 = float(_3878.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1727) {
      _3889 = __3__36__0__0__g_sceneNormal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3905 = min(1.0f, ((((float)((uint)((uint)(_3889.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3906 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3889.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3907 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3889.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3909 = rsqrt(dot(float3(_3905, _3906, _3907), float3(_3905, _3906, _3907)));  // [sem: invLength]
      _3917 = (half)(half(_3909 * _3905));
      _3918 = (half)(half(_3909 * _3906));
      _3919 = (half)(half(_3909 * _3907));
    } else {
      _3917 = _525;
      _3918 = _526;
      _3919 = _527;
    }
    _3921 = _sunDirection.y;
    _3922 = (_3921 > 0.0f);
    bool __branch_chain_3916;
    if (_3922) {
      __branch_chain_3916 = true;
    } else {
      _3925 = _moonDirection.y;
      if (_3921 > _3925) {
        __branch_chain_3916 = true;
      } else {
        __branch_chain_3916 = false;
      }
    }
    if (__branch_chain_3916) {
      _3928 = _sunDirection.x;
      _3929 = _sunDirection.z;
      _3934 = _3928;
      _3935 = _3921;
      _3936 = _3929;
    } else {
      _3931 = _moonDirection.x;
      _3932 = _moonDirection.z;
      _3934 = _3931;
      _3935 = _3925;
      _3936 = _3932;
    }
    bool __defer_3933_3941 = false;
    if (_3922) {
      __defer_3933_3941 = true;
    } else {
      _3939 = _moonDirection.y;
      if (_3921 > _3939) {
        __defer_3933_3941 = true;
      } else {
        _3977 = _precomputedAmbient7.w;
        _3979 = _underwaterLightExtinction;
        if (!(_3979 == 0.0f)) {
          _3983 = _atmosphereSeaBaseline;
          _3985 = _viewPos.y;
          _3986 = _underwaterExtinctionStartDepth;
          _3989 = _underwaterExtinctionEndDepth;
          _3994 = saturate(((_3983 - _3986) - _3985) / (_3989 - _3986));  // [sem: expr_sat]
        } else {
          _3994 = 0.0f;  // [sem: expr_sat]
        }
        _3996 = _underwatertExtinctionScale.x;
        _4001 = _exposure0.x;
        _4003 = _inverseExposureBoostMax;
        _4009 = _moonDirection.x;
        _4010 = _moonDirection.z;
        _4011 = _sunDirection.x;
        _4012 = _sunDirection.z;
        _4018 = ((exp2(((-0.0f - ((_3979 * _3994) * _3996)) / min(_4003, max(1.0f, _4001))) * 1.442695f) * _3977) * (0.5f - (dot(float3(_4011, _3921, _4012), float3(_4009, _3939, _4010)) * 0.5f)));
      }
    }
    if (__defer_3933_3941) {
      _3943 = _precomputedAmbient7.y;
      _3945 = _underwaterLightExtinction;
      if (!(_3945 == 0.0f)) {
        _3949 = _atmosphereSeaBaseline;
        _3951 = _viewPos.y;
        _3952 = _underwaterExtinctionStartDepth;
        _3955 = _underwaterExtinctionEndDepth;
        _3960 = saturate(((_3949 - _3952) - _3951) / (_3955 - _3952));  // [sem: expr_sat]
      } else {
        _3960 = 0.0f;  // [sem: expr_sat]
      }
      _3962 = _underwatertExtinctionScale.x;
      _3967 = _exposure0.x;
      _3969 = _inverseExposureBoostMax;
      _4018 = (exp2(((-0.0f - ((_3945 * _3960) * _3962)) / min(_3969, max(1.0f, _3967))) * 1.442695f) * _3943);
    }
    _4020 = _earthRadius;
    _4022 = _viewPos.x;
    _4023 = _viewPos.y;
    _4024 = _viewPos.z;
    _4025 = _4022 + _1076;
    _4026 = _4023 + _1077;
    _4027 = _4026 + _4020;
    _4028 = _4024 + _1078;
    _4034 = sqrt(((_4025 * _4025) + (_4027 * _4027)) + (_4028 * _4028));
    _4039 = dot(float3((_4025 / _4034), (_4027 / _4034), (_4028 / _4034)), float3(_3934, _3935, _3936));
    _4041 = _atmosphereThickness;
    _4045 = min(max(((_4034 - _4020) / _4041), 16.0f), (_4041 + -16.0f));
    _4053 = max(_4045, 0.0f);
    _4060 = (-0.0f - sqrt((_4053 + (_4020 * 2.0f)) * _4053)) / (_4053 + _4020);
    if (_4039 > _4060) {
      _4083 = ((exp2(log2(saturate((_4039 - _4060) / (1.0f - _4060))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4083 = ((exp2(log2(saturate((_4060 - _4039) / (_4060 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4088 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4045 + -16.0f) / (_4041 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4083), 0.0f);
    _4092 = _rayleighScatteringColor;
    _4105 = _mieAerosolDensity;
    _4106 = _mieAerosolAbsorption;
    _4110 = ((_4088.y * 2e-05f) * _4105) * (_4106 + 1.0f);
    _4112 = _ozoneRatio;
    _4128 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4092)) >> 16) & 255)))) * 1.9607843e-07f) + (_4112 * 2.0556001e-06f)) * _4088.x) + _4110) * -1.442695f);
    _4129 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4092)) >> 8) & 255)))) * 1.9607843e-07f) + (_4112 * 4.9788005e-06f)) * _4088.x) + _4110) * -1.442695f);
    _4130 = exp2(((((_4112 * 2.1360002e-07f) + (((float)((uint)((uint)(_4092 & 255)))) * 1.9607843e-07f)) * _4088.x) + _4110) * -1.442695f);
    _4146 = sqrt(_2682);
    _4148 = _cloudAltitude;
    _4154 = (_4148 - (max(((_4146 * _4146) + -400000.0f), 0.0f) * 1e-06f)) - _4023;
    _4162 = _cloudThickness;
    _4166 = (_4162 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3935 > 0.0f))) - (int)((int)(uint)((int)(_3935 < 0.0f)))))) * 0.5f))) + _4154;
    if (_1077 < _4154) {
      _4169 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3934, _3935, _3936));
      _4175 = select((abs(_4169) < 1e-08f), 1e+08f, ((_4166 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1076, _1077, _1078))) / _4169));
      _4181 = ((_4175 * _3934) + _1076);
      _4182 = _4166;
      _4183 = ((_4175 * _3936) + _1078);
    } else {
      _4181 = _1076;
      _4182 = _1077;
      _4183 = _1078;
    }
    _4194 = _cloudScatteringCoefficient;
    _4195 = _distanceScale;
    _4203 = saturate(abs(_3935) * 4.0f);  // [sem: expr_sat]
    _4205 = (_4203 * _4203) * exp2(((_4195 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4181 * 5e-05f) + 0.5f), ((_4182 - _4154) / _4162), ((_4183 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4194 / _4195));
    _4212 = ((1.0f - _4205) * saturate(((_1077 - _4162) - _4154) * 0.1f)) + _4205;
    _4213 = _4212 * (((_4129 * 0.33951f) + (_4128 * 0.61312f)) + (_4130 * 0.04737f));
    _4214 = _4212 * (((_4129 * 0.91636f) + (_4128 * 0.0702f)) + (_4130 * 0.01345f));
    _4215 = _4212 * (((_4129 * 0.10958f) + (_4128 * 0.02062f)) + (_4130 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4213/_4214/_4215 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4231 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4213 * _4018) : ((((_4213 * 0.61312f) + (_4214 * 0.33951f)) + (_4215 * 0.04737f)) * _4018);
    _4232 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4214 * _4018) : ((((_4213 * 0.0702f) + (_4214 * 0.91636f)) + (_4215 * 0.01345f)) * _4018);
    _4233 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4215 * _4018) : ((((_4213 * 0.02062f) + (_4214 * 0.10958f)) + (_4215 * 0.8698f)) * _4018);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4235 = _lightingParams.x;
    _4237 = _renderParams2.w;
    _4238 = float(_3866);
    _4239 = float(_3867);
    _4240 = float(_3868);
    if (!_2621) {
      _4246 = and(_189, ((uint)((int)(_1653) + (int)(-105)) < (uint)2));
    } else {
      _4246 = true;
    }
    _4248 = float(max(0.010002136h, _3869));
    _4249 = float(_3870);
    _4252 = (_1653 == 107);
    _4255 = or(_1721, or(((uint)((int)(_1653) + (int)(-11)) < (uint)9), or(_4252, _4246)));
    if (or((_1763 == 26), or((_1653 == 105), (_1653 == 28)))) {
      _4266 = true;
      _4268 = _4266;
      _4269 = _4252;
    } else {
      _4263 = (_1653 == 106);
      if (!(_1653 == 19)) {
        _4266 = _4263;
        _4268 = _4266;
        _4269 = _4252;
      } else {
        _4268 = _4263;
        _4269 = true;
      }
    }
    _4276 = float(_3917);
    _4277 = float(_3918);
    _4278 = float(_3919);
    _4280 = __3__36__0__0__g_sceneDecalMask.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1653 == 97) {
      _4292 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4280.x)) >> 2)))) * 0.015873017f);
      _4293 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4280.x) & 2)))) >> 1) + (int)(97));
      _4294 = 0.0f;
      _4295 = 0.0f;
      _4296 = 0.0f;
      _4297 = 0.0f;
    } else {
      _4292 = select(_4255, _4249, 0.0f);
      _4293 = _1653;
      _4294 = _1151;
      _4295 = _1152;
      _4296 = _1153;
      _4297 = _1154;
    }
    _4300 = (_4293 == 40);
    _4304 = float(saturate(_209));
    _4305 = _4304 * _4304;
    _4306 = _4305 * _4305;
    _4307 = _4306 * _4306;
    _4309 = _bufferSizeAndInvSize.z;
    _4310 = _bufferSizeAndInvSize.w;
    _4318 = ((_4307 * _4307) * select(or(or(_2426, or(_4268, _4269)), _4300), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4309 * _108), (_4310 * _109)), 0.0f))).y);
    _4323 = _4276 - (_4318 * _4276);
    _4324 = (_4318 * (1.0f - _4277)) + _4277;
    _4325 = _4278 - (_4318 * _4278);
    _4327 = rsqrt(dot(float3(_4323, _4324, _4325), float3(_4323, _4324, _4325)));  // [sem: invLength]
    _4328 = _4323 * _4327;
    _4329 = _4324 * _4327;
    _4330 = _4325 * _4327;
    _4331 = (_4293 == 37);
    if (!_4331) {
      _4335 = select(or(_4255, (_4293 == 54)), 0.0f, _4249);
      if ((_4293 & -5) == 51) {
        _4344 = _4335;
        _4345 = saturate(((_4239 + _4238) + _4240) * 1.2f);  // [sem: expr_sat]
      } else {
        _4344 = _4335;
        _4345 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4344 = 0.0f;
      _4345 = 1.0f;  // [sem: expr_sat]
    }
    _4351 = (0.7f / min(max(max(max(_4238, _4239), _4240), 0.01f), 0.7f)) * _4345;
    _4361 = (((_4351 * _4238) + -0.04f) * _4344) + 0.04f;
    _4362 = (((_4351 * _4239) + -0.04f) * _4344) + 0.04f;
    _4363 = (((_4351 * _4240) + -0.04f) * _4344) + 0.04f;
    _4364 = float(_3869);
    _4365 = _4293 & -2;
    _4366 = (_4365 == 64);
    _4369 = ((((int)(uint)(_4366)) & _3340) == 0);
    if (_4369) {
      _4382 = saturate(exp2((_4364 * _4364) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4372 = _cavityParams.z;
      _4382 = select((_4372 > 0.0f), select(_190, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _4383 = select(_3360, 1.0f, _4382);
    if (_4366) {
      _4389 = (_4383 * _4361);
      _4390 = (_4383 * _4362);
      _4391 = (_4383 * _4363);
    } else {
      _4389 = _4361;
      _4390 = _4362;
      _4391 = _4363;
    }
    _4392 = _4248 * _4248;
    _4393 = _4392 * _4392;
    _4395 = ((uint)((int)(_4293) + (int)(-97)) < (uint)2);
    _4397 = select(_4395, 0.5f, (_4248 * 0.60009766f));
    _4398 = _4397 * _4397;
    _4399 = _4398 * _4398;
    bool __defer_4388_4414 = false;
    if (!or((_4293 == 98), (_4365 == 96))) {
      if ((uint)((int)(_4293) + (int)(-105)) < (uint)2) {
        _4415 = _189;
        __defer_4388_4414 = true;
      } else {
        if ((uint)_4293 > (uint)11) {
          if (!or(((uint)_4293 < (uint)21), (_4293 == 107))) {
            _4415 = false;
            __defer_4388_4414 = true;
          } else {
            _4418 = false;
            _4419 = true;
          }
        } else {
          if (!(_4293 == 6)) {
            _4415 = false;
            __defer_4388_4414 = true;
          } else {
            _4418 = false;
            _4419 = true;
          }
        }
      }
    } else {
      _4415 = true;
      __defer_4388_4414 = true;
    }
    if (__defer_4388_4414) {
      _4418 = _4415;
      _4419 = (_4293 == 7);
    }
    _4424 = exp2(log2(float(_3878.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4417;
    if (_3922) {
      __branch_chain_4417 = true;
    } else {
      _4427 = _moonDirection.y;
      if (_3921 > _4427) {
        __branch_chain_4417 = true;
      } else {
        __branch_chain_4417 = false;
      }
    }
    if (__branch_chain_4417) {
      _4430 = _sunDirection.x;
      _4431 = _sunDirection.z;
      _4436 = _4430;
      _4437 = _3921;
      _4438 = _4431;
    } else {
      _4433 = _moonDirection.x;
      _4434 = _moonDirection.z;
      _4436 = _4433;
      _4437 = _4427;
      _4438 = _4434;
    }
    _4439 = _4231 * _4235;
    _4440 = _4232 * _4235;
    _4441 = _4233 * _4235;
    _4442 = _4436 - _1081;
    _4443 = _4437 - _1082;
    _4444 = _4438 - _1083;
    _4446 = rsqrt(dot(float3(_4442, _4443, _4444), float3(_4442, _4443, _4444)));  // [sem: invLength]
    _4447 = _4446 * _4442;
    _4448 = _4446 * _4443;
    _4449 = _4446 * _4444;
    _4450 = dot(float3(float(select(_1721, _208, _3917)), float(select(_1721, _209, _3918)), float(select(_1721, _210, _3919))), float3(_4436, _4437, _4438));
    _4451 = dot(float3(_4328, _4329, _4330), float3(_4436, _4437, _4438));
    _4453 = saturate(dot(float3(_4328, _4329, _4330), float3(_1767, _1768, _1769)));  // [sem: expr_sat]
    _4455 = saturate(dot(float3(_4328, _4329, _4330), float3(_4447, _4448, _4449)));  // [sem: expr_sat]
    _4456 = dot(float3(_1767, _1768, _1769), float3(_4447, _4448, _4449));
    _4458 = saturate(dot(float3(_4436, _4437, _4438), float3(_4447, _4448, _4449)));  // [sem: expr_sat]
    _4459 = (_4365 == 66);
    _4460 = (_4293 == 52);
    _4461 = or(_4460, _4459);
    bool __defer_4435_4785 = false;
    if (_4461) {
      _4463 = max(0.05f, _4248);
      _4465 = _bevelParams.y;
      if (_4460) {
        _4469 = _globalLightParams.z;
        _4473 = _globalLightParams.w;
        _4478 = (((asfloat(_4469) * _4248) + _4465) + (asfloat(_4473) * float(_280)));
      } else {
        _4478 = _4465;
      }
      _4492 = _2685 + 1.0f;
      _4496 = (_1648 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4501 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1076, _1077, _1078), float3(((_1652 * _3363) - (_1651 * _3364)), ((_1650 * _3364) - (_1652 * _3362)), ((_1651 * _3362) - (_1650 * _3363)))) * 2.0f) / _4492) * _4496), (((dot(float3(_1076, _1077, _1078), float3(_1650, _1651, _1652)) * 0.5f) / _4492) * _4496)), 0.0f);
      _4508 = saturate((_4248 * 2.0f) + (_1648 * 0.5f));  // [sem: expr_sat]
      _4509 = _4501.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4510 = _4501.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4511 = _4501.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4522 = dot(float3(_1650, _1651, _1652), float3(_4436, _4437, _4438));
      _4523 = dot(float3(_1650, _1651, _1652), float3(_1767, _1768, _1769));
      _4529 = cos(abs(asin(_4523) - asin(_4522)) * 0.5f);
      _4533 = _4436 - (_4522 * _1650);
      _4534 = _4437 - (_4522 * _1651);
      _4535 = _4438 - (_4522 * _1652);
      _4539 = _1767 - (_4523 * _1650);
      _4540 = _1768 - (_4523 * _1651);
      _4541 = _1769 - (_4523 * _1652);
      // [sem: invLength]
      _4548 = rsqrt((dot(float3(_4539, _4540, _4541), float3(_4539, _4540, _4541)) * dot(float3(_4533, _4534, _4535), float3(_4533, _4534, _4535))) + 0.0001f) * dot(float3(_4533, _4534, _4535), float3(_4539, _4540, _4541));
      _4552 = sqrt(saturate((_4548 * 0.5f) + 0.5f));
      _4557 = _debugNormal.x;
      _4559 = _debugNormal.y;
      _4561 = _4463 * _4463;
      _4563 = _globalLightParams.y;
      _4568 = _variableRateShadingParams.z;
      _4570 = saturate(_4568 * _4561);  // [sem: expr_sat]
      _4571 = _variableRateShadingParams.w;
      _4573 = saturate(_4571 * _4561);  // [sem: expr_sat]
      _4574 = _4463 * 0.4f;
      _4575 = log2(_4238);
      _4576 = log2(_4239);
      _4577 = log2(_4240);
      _4581 = _4523 + _4522;
      _4582 = _4581 - (_4557 * _4478);
      _4583 = _4552 * 1.4142135f;
      _4584 = saturate(asfloat(_4563) * _4561) * _4583;
      _4586 = (_4582 * _4582) * -0.5f;
      _4592 = exp2((_4586 / (_4584 * _4584)) * 1.442695f) / (_4584 * 2.5066283f);
      _4598 = 1.0f - sqrt(saturate((dot(float3(_1767, _1768, _1769), float3(_4436, _4437, _4438)) * 0.5f) + 0.5f));
      _4599 = _4598 * _4598;
      _4605 = (_4552 * 0.25f) * (((_4599 * _4599) * (_4598 * 0.9534794f)) + 0.046520565f);
      if (_4293 == 66) {
        _4608 = (_4574 * _4574) * _4583;
        _4620 = (((exp2((_4586 / (_4608 * _4608)) * 1.442695f) / (_4608 * 2.5066283f)) + _4592) * _4605);
      } else {
        _4620 = (_4605 * _4592);
      }
      _4624 = _4581 - _4478;
      _4633 = 1.0f / ((1.19f / _4529) + (_4529 * 0.36f));
      _4638 = ((_4633 * (0.6f - (_4548 * 0.8f))) + 1.0f) * _4552;
      _4644 = 1.0f - (sqrt(saturate(1.0f - (_4638 * _4638))) * _4529);
      _4645 = _4644 * _4644;
      _4649 = 0.9534794f - ((_4645 * _4645) * (_4644 * 0.9534794f));
      _4650 = _4633 * _4638;
      _4655 = (sqrt(1.0f - (_4650 * _4650)) * 0.5f) / _4529;
      _4667 = ((_4649 * _4649) * (exp2((((_4624 * _4624) * -0.5f) / (_4570 * _4570)) * 1.442695f) / (_4570 * 2.5066283f))) * exp2(-5.741926f - (_4548 * 5.265837f));
      _4671 = _4581 - (_4559 * _4478);
      _4681 = 1.0f - (_4529 * 0.5f);
      _4682 = _4681 * _4681;
      _4686 = (_4682 * _4682) * (0.9534794f - (_4529 * 0.4767397f));
      _4688 = 0.9534794f - _4686;
      _4689 = 0.8f / _4529;
      _4705 = (((_4688 * _4688) * (_4686 + 0.046520565f)) * (exp2((((_4671 * _4671) * -0.5f) / (_4573 * _4573)) * 1.442695f) / (_4573 * 2.5066283f))) * exp2((_4548 * 24.525816f) + -24.208424f);
      _4712 = saturate(_4451);  // [sem: _4451_sat]
      _4722 = -0.0f - _4712;
      _4733 = saturate((_4451 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4738 = max(0.001f, dot(float3(_4238, _4239, _4240), float3(0.3f, 0.59f, 0.11f)));
      _4757 = ((((1.0f - abs(_4451)) - _4733) * 0.33f) + _4733) * 0.07957747f;
      _4759 = (exp2(log2(_4238 / _4738) * (1.0f - _3883)) * _4757) * sqrt(_4238);
      _4761 = (exp2(log2(_4239 / _4738) * (1.0f - _3884)) * _4757) * sqrt(_4239);
      _4763 = (exp2(log2(_4240 / _4738) * (1.0f - _3885)) * _4757) * sqrt(_4240);
      _4770 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4705 * exp2(log2(exp2(_4575)) * _4689)) + (_4667 * exp2(_4655 * _4575))) * _4722)))));
      _4771 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4705 * exp2(log2(exp2(_4576)) * _4689)) + (_4667 * exp2(_4655 * _4576))) * _4722)))));
      _4772 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4705 * exp2(log2(exp2(_4577)) * _4689)) + (_4667 * exp2(_4655 * _4577))) * _4722)))));
      _4782 = -0.0f - min(0.0f, ((_3883 * 0.31830987f) * min(0.0f, (-0.0f - ((_4620 * (lerp(_4509, 1.0f, _4508))) * _4712)))));
      _4783 = -0.0f - min(0.0f, ((_3884 * 0.31830987f) * min(0.0f, (-0.0f - ((_4620 * (lerp(_4510, 1.0f, _4508))) * _4712)))));
      _4784 = -0.0f - min(0.0f, ((_3885 * 0.31830987f) * min(0.0f, (-0.0f - ((_4620 * (lerp(_4511, 1.0f, _4508))) * _4712)))));
      if (!_4459) {
        _4786 = _4770;
        _4787 = _4771;
        _4788 = _4772;
        _4789 = _4782;
        _4790 = _4783;
        _4791 = _4784;
        _4792 = _4759;
        _4793 = _4761;
        _4794 = _4763;
        __defer_4435_4785 = true;
      } else {
        _5250 = _4456;
        _5251 = _4455;
        _5252 = _4770;
        _5253 = _4771;
        _5254 = _4772;
        _5255 = _4782;
        _5256 = _4783;
        _5257 = _4784;
        _5258 = _4759;
        _5259 = _4761;
        _5260 = _4763;
      }
    } else {
      _4786 = 0.0f;
      _4787 = 0.0f;
      _4788 = 0.0f;
      _4789 = 0.0f;
      _4790 = 0.0f;
      _4791 = 0.0f;
      _4792 = 0.0f;
      _4793 = 0.0f;
      _4794 = 0.0f;
      __defer_4435_4785 = true;
    }
    if (__defer_4435_4785) {
      if (!_4460) {
        _4796 = (_4293 == 33);
        _4797 = (_4293 == 53);
        _4798 = or(_4796, _4797);
        bool __defer_4795_4965 = false;
        if (_4798) {
          _4805 = _effectiveMetallicForVelvet;
          _4813 = (saturate(_4450) * 0.31830987f) * (((saturate(1.0f - _4805) + -1.0f) * _4297) + 1.0f);
          _4819 = max(dot(float3(_4238, _4239, _4240), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4820 = sqrt(_4238);
          _4821 = sqrt(_4239);
          _4822 = sqrt(_4240);
          _4823 = _4820 - _4819;
          _4824 = _4821 - _4819;
          _4825 = _4822 - _4819;
          _4832 = saturate(1.0f - (pow(_4453, 4.0f)));  // [sem: expr_sat]
          _4845 = (((_4824 * _4294) + _4819) + ((_4824 * (_4297 - _4294)) * _4832)) * _4295;
          _4848 = saturate(1.0f - saturate(_4456));  // [sem: expr_sat]
          _4849 = _4848 * _4848;
          _4851 = (_4849 * _4849) * _4848;
          _4854 = _4851 * saturate(_4845 * 50.0f);
          _4855 = 1.0f - _4851;
          _4856 = _4855 * _4295;
          _4860 = (_4856 * (((_4823 * _4294) + _4819) + (_4832 * (_4823 * (_4297 - _4294))))) + _4854;
          _4861 = (_4855 * _4845) + _4854;
          _4862 = (_4856 * (((_4825 * _4294) + _4819) + ((_4825 * (_4297 - _4294)) * _4832))) + _4854;
          _4863 = min(_4455, 0.9999f);
          _4864 = _4863 * _4863;
          _4865 = 1.0f - _4864;
          _4877 = (((exp2(((-0.0f - _4864) / (_4865 * _4393)) * 1.442695f) * 4.0f) / (_4865 * _4865)) + 1.0f) / ((_4393 * 12.566371f) + 3.1415927f);
          _4881 = ((_4453 + _4451) - (_4453 * _4451)) * 4.0f;
          _4885 = (_4860 * _4877) / _4881;
          _4886 = (_4861 * _4877) / _4881;
          _4887 = (_4862 * _4877) / _4881;
          _4888 = 1.0f - _4392;
          _4900 = (((_4455 * _4393) - _4455) * _4455) + 1.0f;
          _4904 = (_4393 / ((_4900 * _4900) * 3.1415927f)) * (0.5f / ((((_4453 * _4888) + _4392) * _4450) + (_4453 * ((_4450 * _4888) + _4392))));
          _4920 = saturate(_4451);  // [sem: _4451_sat]
          _4925 = (_4296 * 1.5f) + 2.5f;
          _4926 = _4925 * _4925;
          _4936 = (max(0.0f, (0.3f - _4450)) * 0.25f) * ((exp2(_4926 * -0.48089835f) * 3.0f) + exp2(_4926 * -1.442695f));
          _4961 = (((1.0f - _4297) * 0.4774648f) * saturate(_4296)) * saturate((pow(_4455, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4450))) * 3.0f));
          _4966 = (_4961 * _4820);
          _4967 = (_4961 * _4821);
          _4968 = (_4961 * _4822);
          _4969 = ((((max((_4904 * _4860), 0.0f) - _4885) * _4294) + _4885) * _4920);
          _4970 = ((((max((_4904 * _4861), 0.0f) - _4886) * _4294) + _4886) * _4920);
          _4971 = ((((max((_4904 * _4862), 0.0f) - _4887) * _4294) + _4887) * _4920);
          _4972 = (((_4820 * _3883) * _4936) + _4813);
          _4973 = (((_4821 * _3884) * _4936) + _4813);
          _4974 = (((_4822 * _3885) * _4936) + _4813);
          __defer_4795_4965 = true;
        } else {
          if (or((_4450 > 0.0f), (_4451 > 0.0f))) {
            _4966 = 0.0f;
            _4967 = 0.0f;
            _4968 = 0.0f;
            _4969 = 0.0f;
            _4970 = 0.0f;
            _4971 = 0.0f;
            _4972 = 0.0f;
            _4973 = 0.0f;
            _4974 = 0.0f;
            __defer_4795_4965 = true;
          } else {
            _5250 = _4456;
            _5251 = _4455;
            _5252 = _4786;
            _5253 = _4787;
            _5254 = _4788;
            _5255 = _4789;
            _5256 = _4790;
            _5257 = _4791;
            _5258 = _4792;
            _5259 = _4793;
            _5260 = _4794;
          }
        }
        if (__defer_4795_4965) {
          if (!_4796) {
            bool __defer_4975_5137 = false;
            if (_4797) {
              _5138 = _4789;
              _5139 = _4790;
              _5140 = _4791;
              _5141 = _4792;
              _5142 = _4793;
              _5143 = _4794;
              __defer_4975_5137 = true;
            } else {
              _4977 = saturate(_4450);  // [sem: _4450_sat]
              _4978 = 1.0f - _4393;
              _4979 = 1.0f - _4458;
              _4980 = _4979 * _4979;
              _4983 = ((_4980 * _4980) * _4979) + _4458;
              _4984 = 1.0f - _4977;
              _4985 = _4984 * _4984;
              _4990 = 1.0f - _4453;
              _4991 = _4990 * _4990;
              _5018 = (_4977 * 0.31830987f) * ((((_4458 * ((((_4978 * 34.5f) + -59.0f) * _4978) + 24.5f)) * exp2(-0.0f - (max(((_4978 * 73.2f) + -21.2f), 8.9f) * sqrt(_4455)))) + _4983) + ((((1.0f - ((_4985 * _4985) * (_4984 * 0.75f))) * (1.0f - ((_4991 * _4991) * (_4990 * 0.75f)))) - _4983) * saturate((_4978 * 2.2f) + -0.5f)));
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
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_4461 && !_4798) is that clone's condition and keeps the hook off here
              //               as before.
              if (FOLIAGE_TRANSMISSION > 0.0f && (_4461 && !_4798) && (((uint)(_121 - 12) < 7u))) {
                // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                //              transmission term keeps the base normal that _4450 was derived from.
                float3 _rndx_ftBaseN = float3(float(select(_1721, _208, _3917)), float(select(_1721, _209, _3918)), float(select(_1721, _210, _3919)));
                FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                    float3(_1767, _1768, _1769),
                    float3(_4436, _4437, _4438),
                    _rndx_ftBaseN,
                    _4450,
                    float3(_4238, _4239, _4240),
                    float3(_4213, _4214, _4215),
                    float3(_4439, _4440, _4441),
                    FOLIAGE_TRANSMISSION_THICKNESS);
                _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                if (_rndx_ftResult.diffuseScale > 0.0f) {
                  _5018 *= _rndx_ftResult.diffuseScale;
                } else {
                  float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                  _5018 = max(0.0f, (_4450 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                }
              }
              // RenoDX: <<< [Patch: FoliageTransmission]
              _5021 = saturate(1.0f - saturate(_4456));  // [sem: expr_sat]
              _5022 = _5021 * _5021;
              _5024 = (_5022 * _5022) * _5021;
              _5027 = _5024 * saturate(_4390 * 50.0f);
              _5028 = 1.0f - _5024;
              _5032 = (_5028 * _4389) + _5027;
              _5033 = (_5028 * _4390) + _5027;
              _5034 = (_5028 * _4391) + _5027;
              if (!(_4293 == 29)) {
                _5036 = saturate(_4451);  // [sem: _4451_sat]
                _5037 = 1.0f - _4392;
                _5049 = (((_4455 * _4393) - _4455) * _4455) + 1.0f;
                _5053 = (_4393 / ((_5049 * _5049) * 3.1415927f)) * (0.5f / ((((_4453 * _5037) + _4392) * _4451) + (_4453 * ((_4451 * _5037) + _4392))));
                _5064 = (max((_5053 * _5032), 0.0f) * _5036);
                _5065 = (max((_5053 * _5033), 0.0f) * _5036);
                _5066 = (max((_5053 * _5034), 0.0f) * _5036);
              } else {
                _5064 = 0.0f;
                _5065 = 0.0f;
                _5066 = 0.0f;
              }
              bool __defer_5063_5109 = false;
              bool __defer_5063_5104 = false;
              if (_4366) {
                if (_4293 == 65) {
                  _5110 = _5064;
                  _5111 = _5065;
                  _5112 = _5066;
                  __defer_5063_5109 = true;
                } else {
                  _5074 = 1.0f - _4398;
                  _5086 = (((_4455 * _4399) - _4455) * _4455) + 1.0f;
                  _5090 = (_4399 / ((_5086 * _5086) * 3.1415927f)) * (0.5f / ((((_4453 * _5074) + _4398) * _4451) + (_4453 * ((_4451 * _5074) + _4398))));
                  _5097 = saturate(_4451) * 0.39990234f;
                  _5105 = ((max((_5090 * _5032), 0.0f) * _5097) + (_5064 * 0.60009766f));
                  _5106 = ((max((_5090 * _5033), 0.0f) * _5097) + (_5065 * 0.60009766f));
                  _5107 = ((max((_5090 * _5034), 0.0f) * _5097) + (_5066 * 0.60009766f));
                  __defer_5063_5104 = true;
                }
              } else {
                _5105 = _5064;
                _5106 = _5065;
                _5107 = _5066;
                __defer_5063_5104 = true;
              }
              if (__defer_5063_5104) {
                if (_4293 == 65) {
                  _5110 = _5105;
                  _5111 = _5106;
                  _5112 = _5107;
                  __defer_5063_5109 = true;
                } else {
                  _5138 = _5105;
                  _5139 = _5106;
                  _5140 = _5107;
                  _5141 = _5018;
                  _5142 = _5018;
                  _5143 = _5018;
                  __defer_4975_5137 = true;
                }
              }
              if (__defer_5063_5109) {
                _5114 = _exposure2.x;
                _5115 = max(1e-06f, _5114);
                _5124 = ((_4977 * 50.265484f) * (pow(_4453, 16.0f))) / (((_5115 * _5115) * 1e+06f) + 1.0f);
                _5211 = ((((_5124 * _4238) - _5018) * _4292) + _5018);
                _5212 = ((((_5124 * _4239) - _5018) * _4292) + _5018);
                _5213 = ((((_5124 * _4240) - _5018) * _4292) + _5018);
                _5214 = _4456;
                _5215 = _4455;
                _5216 = _5110;
                _5217 = _5111;
                _5218 = _5112;
              }
            }
            if (__defer_4975_5137) {
              if (or(_4331, (_4293 == 54))) {
                _5148 = dot(float3(_1767, _1768, _1769), float3(_4328, _4329, _4330)) * 2.0f;
                _5152 = _1767 - (_5148 * _4328);
                _5153 = _1768 - (_5148 * _4329);
                _5154 = _1769 - (_5148 * _4330);
                _5155 = _4436 - _5152;
                _5156 = _4437 - _5153;
                _5157 = _4438 - _5154;
                _5159 = rsqrt(dot(float3(_5155, _5156, _5157), float3(_5155, _5156, _5157)));  // [sem: invLength]
                _5160 = _5155 * _5159;
                _5161 = _5156 * _5159;
                _5162 = _5157 * _5159;
                _5163 = -0.0f - _5152;
                _5164 = -0.0f - _5153;
                _5165 = -0.0f - _5154;
                _5167 = saturate(dot(float3(_4328, _4329, _4330), float3(_5163, _5164, _5165)));  // [sem: expr_sat]
                _5169 = saturate(dot(float3(_4328, _4329, _4330), float3(_5160, _5161, _5162)));  // [sem: expr_sat]
                _5171 = saturate(_4451);  // [sem: _4451_sat]
                _5182 = 1.0f - ((_5169 * _5169) * 0.9f);
                _5185 = (0.03183099f / (_5182 * _5182)) * (0.5f / ((((_5167 * 0.9f) + 0.1f) * _4451) + (_5167 * ((_4451 * 0.9f) + 0.1f))));
                _5211 = _5141;
                _5212 = _5142;
                _5213 = _5143;
                _5214 = dot(float3(_5163, _5164, _5165), float3(_5160, _5161, _5162));
                _5215 = _5169;
                _5216 = (((float(half(max((_5185 * _4238), 0.0f) * _5171)) - _5138) * 0.875f) + _5138);
                _5217 = (((float(half(max((_5185 * _4239), 0.0f) * _5171)) - _5139) * 0.875f) + _5139);
                _5218 = (((float(half(max((_5185 * _4240), 0.0f) * _5171)) - _5140) * 0.875f) + _5140);
              } else {
                _5211 = _5141;
                _5212 = _5142;
                _5213 = _5143;
                _5214 = _4456;
                _5215 = _4455;
                _5216 = _5138;
                _5217 = _5139;
                _5218 = _5140;
              }
            }
          } else {
            _5211 = _4792;
            _5212 = _4793;
            _5213 = _4794;
            _5214 = _4456;
            _5215 = _4455;
            _5216 = _4789;
            _5217 = _4790;
            _5218 = _4791;
          }
          _5240 = select(_4798, _4969, _5216) * _3883;
          _5241 = select(_4798, _4970, _5217) * _3884;
          _5242 = select(_4798, _4971, _5218) * _3885;
          _5250 = _5214;
          _5251 = _5215;
          _5252 = select(_4798, 0.0f, _4786);
          _5253 = select(_4798, 0.0f, _4787);
          _5254 = select(_4798, 0.0f, _4788);
          _5255 = select(_4798, (_5240 + _4966), _5240);
          _5256 = select(_4798, (_5241 + _4967), _5241);
          _5257 = select(_4798, (_5242 + _4968), _5242);
          _5258 = (select(_4798, _4972, (-0.0f - min(-0.0f, (-0.0f - _5211)))) * _3883);
          _5259 = (select(_4798, _4973, (-0.0f - min(-0.0f, (-0.0f - _5212)))) * _3884);
          _5260 = (select(_4798, _4974, (-0.0f - min(-0.0f, (-0.0f - _5213)))) * _3885);
        }
      } else {
        _5250 = _4456;
        _5251 = _4455;
        _5252 = _4786;
        _5253 = _4787;
        _5254 = _4788;
        _5255 = _4789;
        _5256 = _4790;
        _5257 = _4791;
        _5258 = _4792;
        _5259 = _4793;
        _5260 = _4794;
      }
    }
    if (_4419) {
      _5264 = max(0.0f, (0.3f - _4450)) * 0.23190688f;
      _5272 = ((_5264 * _3883) + _5258);
      _5273 = ((_5264 * _3884) + _5259);
      _5274 = ((_5264 * _3885) + _5260);
    } else {
      _5272 = _5258;
      _5273 = _5259;
      _5274 = _5260;
    }
    if (_4300) {
      _5278 = max(0.0f, (0.3f - _4450)) * 0.23190688f;
      _5286 = ((_5278 * _3883) + _5272);
      _5287 = ((_5278 * _3884) + _5273);
      _5288 = ((_5278 * _3885) + _5274);
    } else {
      _5286 = _5272;
      _5287 = _5273;
      _5288 = _5274;
    }
    _5290 = 1.0f - (_5250 * 0.85f);
    bool __defer_5285_5646 = false;
    bool __defer_5285_5627 = false;
    if (_4366) {
      _5294 = max(4.0f, _4424);
      _5295 = _5294 * _5294;
      _5297 = exp2(_5295 * -225.4211f);
      _5302 = exp2(_5295 * -29.807749f);
      _5310 = exp2(_5295 * -7.7149463f);
      _5316 = exp2(_5295 * -2.5444357f);
      _5318 = _5316 * 0.007f;
      _5323 = exp2(_5295 * -0.72497237f);
      _5338 = saturate(dot(float3(_4436, _4437, _4438), float3((-0.0f - _3362), (-0.0f - _3363), (-0.0f - _3364))) + 0.3f) * 0.31830987f;
      _5628 = _3883;
      _5629 = _3884;
      _5630 = _3885;
      _5631 = _5252;
      _5632 = _5253;
      _5633 = _5254;
      _5634 = ((_5338 * ((((((_5302 * 0.1f) + (_5297 * 0.233f)) + (_5310 * 0.118f)) + (_5316 * 0.113f)) + (_5323 * 0.358f)) + (exp2(_5295 * -0.19469568f) * 0.078f))) + _5286);
      _5635 = ((_5338 * (((((_5302 * 0.336f) + (_5297 * 0.455f)) + (_5310 * 0.198f)) + _5318) + (_5323 * 0.004f))) + _5287);
      _5636 = ((_5338 * (((_5302 * 0.344f) + (_5297 * 0.649f)) + _5318)) + _5288);
      __defer_5285_5627 = true;
    } else {
      if (_4461) {
        _5348 = dot(float3(_4238, _4239, _4240), float3(0.212671f, 0.71516f, 0.072169f)) * _4237;
        _5351 = _5348 + (_1702 - (_5348 * _1702));
        _5353 = saturate(_125 + -7.0f);  // [sem: expr_sat]
        _5369 = (((pow(_3883, 1.2f)) - _3883) * _5353) + _3883;
        _5370 = (((pow(_3884, 1.2f)) - _3884) * _5353) + _3884;
        _5371 = (((pow(_3885, 1.2f)) - _3885) * _5353) + _3885;
        _5377 = saturate(abs(dot(float3(_4436, _4437, _4438), float3(_1650, _1651, _1652))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5377, _4248, saturate(sqrt(sqrt(_4238)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5377, _4248, saturate(sqrt(sqrt(_4239)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5377, _4248, saturate(sqrt(sqrt(_4240)))), 0.0f);
        _5401 = min(0.99f, _5386.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5402 = min(0.99f, _5389.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5403 = min(0.99f, _5392.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5404 = min(0.99f, _5386.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5405 = min(0.99f, _5389.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5406 = min(0.99f, _5392.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5407 = _5401 * _5401;
        _5408 = _5402 * _5402;
        _5409 = _5403 * _5403;
        _5410 = _5404 * _5404;
        _5411 = _5405 * _5405;
        _5412 = _5406 * _5406;
        _5413 = _5410 * _5404;
        _5414 = _5411 * _5405;
        _5415 = _5412 * _5406;
        _5416 = 1.0f - _5407;
        _5417 = 1.0f - _5408;
        _5418 = 1.0f - _5409;
        _5428 = _5416 * _5416;
        _5429 = _5417 * _5417;
        _5430 = _5418 * _5418;
        _5431 = _5428 * _5416;
        _5432 = _5429 * _5417;
        _5433 = _5430 * _5418;
        _5441 = min(max(_4248, 0.18f), 0.6f);
        _5442 = _5441 * _5441;
        _5443 = _5442 * 0.25f;
        _5444 = _5442 * 4.0f;
        _5446 = (_5402 + _5401) + _5403;
        _5447 = _5401 / _5446;
        _5448 = _5402 / _5446;
        _5449 = _5403 / _5446;
        _5450 = dot(float3(_5442, _5443, _5444), float3(_5447, _5448, _5449));
        _5451 = _5450 * _5450;
        _5455 = (asin(min(max(dot(float3(_1650, _1651, _1652), float3(_1767, _1768, _1769)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1650, _1651, _1652), float3(_4436, _4437, _4438)), -1.0f), 1.0f))) * 0.5f;
        _5456 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5447, _5448, _5449));
        _5466 = _5456 * _5456;
        _5489 = (_5405 + _5404) + _5406;
        _5493 = dot(float3(_5442, _5443, _5444), float3((_5404 / _5489), (_5405 / _5489), (_5406 / _5489)));
        _5497 = sqrt((_5493 * _5493) + (_5451 * 2.0f));
        _5515 = (_5493 * 3.0f) + (_5450 * 2.0f);
        _5522 = (((_5413 + _5404) * ((_5407 * 0.7f) + 1.0f)) * _5497) / ((_5515 * _5413) + _5404);
        _5523 = (((_5414 + _5405) * ((_5408 * 0.7f) + 1.0f)) * _5497) / ((_5515 * _5414) + _5405);
        _5524 = (((_5415 + _5406) * ((_5409 * 0.7f) + 1.0f)) * _5497) / ((_5515 * _5415) + _5406);
        _5528 = _5455 - (((_5466 * (((_5407 * 4.0f) * _5410) + (_5428 * 2.0f))) * (1.0f - ((_5410 * 2.0f) / _5428))) / _5431);
        _5535 = _5455 - (((_5466 * (((_5408 * 4.0f) * _5411) + (_5429 * 2.0f))) * (1.0f - ((_5411 * 2.0f) / _5429))) / _5432);
        _5542 = _5455 - (((_5466 * (((_5409 * 4.0f) * _5412) + (_5430 * 2.0f))) * (1.0f - ((_5412 * 2.0f) / _5430))) / _5433);
        _5550 = (1.0f - _1648) * 2.1f;
        _5571 = (_1648 * 0.31830987f) * saturate(_4450);
        _5628 = _5369;
        _5629 = _5370;
        _5630 = _5371;
        _5631 = (((_5351 * _4439) * _5369) * ((((((_5413 * _5407) / _5431) + ((_5404 * _5407) / _5416)) * _5550) * exp2((((_5528 * _5528) * -0.5f) / ((_5522 * _5522) + _5451)) * 1.442695f)) + _5252));
        _5632 = (((_5351 * _4440) * _5370) * ((((((_5414 * _5408) / _5432) + ((_5405 * _5408) / _5417)) * _5550) * exp2((((_5535 * _5535) * -0.5f) / ((_5523 * _5523) + _5451)) * 1.442695f)) + _5253));
        _5633 = (((_5351 * _4441) * _5371) * ((((((_5415 * _5409) / _5433) + ((_5406 * _5409) / _5418)) * _5550) * exp2((((_5542 * _5542) * -0.5f) / ((_5524 * _5524) + _5451)) * 1.442695f)) + _5254));
        _5634 = (_5571 * _5369);
        _5635 = (_5571 * _5370);
        _5636 = (_5571 * _5371);
        __defer_5285_5627 = true;
      } else {
        if (_4418) {
          if (_4293 == 97) {
            _5647 = ((_5255 * _4439) * _3883);
            _5648 = ((_5256 * _4440) * _3884);
            _5649 = ((_5257 * _4441) * _3885);
            _5650 = (_5286 * _4439);
            _5651 = (_5287 * _4440);
            _5652 = (_5288 * _4441);
            _5653 = _5252;
            _5654 = _5253;
            _5655 = _5254;
            _5656 = _3883;
            _5657 = _3884;
            _5658 = _3885;
            __defer_5285_5646 = true;
          } else {
            if ((uint)((int)(_4293) + (int)(-105)) < (uint)2) {
              _5788 = (_5286 * _4439);
              _5789 = (_5287 * _4440);
              _5790 = (_5288 * _4441);
              _5791 = _5252;
              _5792 = _5253;
              _5793 = _5254;
              _5794 = ((_5255 * _4439) * _3883);
              _5795 = ((_5256 * _4440) * _3884);
              _5796 = ((_5257 * _4441) * _3885);
            } else {
              if (!(_4424 >= 999.9f)) {
                _5602 = ((max(0.002f, _4424) * 0.4f) / ((_4292 * 100.0f) + 0.1f));
              } else {
                _5602 = 1000.0f;
              }
              _5603 = _5602 * _5602;
              _5613 = (((_4292 * 0.25f) * (0.022082746f / (_5290 * _5290))) * max(0.0f, (0.3f - _4450))) * ((exp2(_5603 * -0.48089835f) * 3.0f) + exp2(_5603 * -1.442695f));
              _5628 = _3883;
              _5629 = _3884;
              _5630 = _3885;
              _5631 = _5252;
              _5632 = _5253;
              _5633 = _5254;
              _5634 = (_5613 + _5286);
              _5635 = (_5613 + _5287);
              _5636 = (_5613 + _5288);
              __defer_5285_5627 = true;
            }
          }
        } else {
          _5628 = _3883;
          _5629 = _3884;
          _5630 = _3885;
          _5631 = _5252;
          _5632 = _5253;
          _5633 = _5254;
          _5634 = _5286;
          _5635 = _5287;
          _5636 = _5288;
          __defer_5285_5627 = true;
        }
      }
    }
    if (__defer_5285_5627) {
      _5637 = _5634 * _4439;
      _5638 = _5635 * _4440;
      _5639 = _5636 * _4441;
      _5641 = (_5255 * _4439) * _5628;
      _5643 = (_5256 * _4440) * _5629;
      _5645 = (_5257 * _4441) * _5630;
      if (_4395) {
        _5647 = _5641;
        _5648 = _5643;
        _5649 = _5645;
        _5650 = _5637;
        _5651 = _5638;
        _5652 = _5639;
        _5653 = _5631;
        _5654 = _5632;
        _5655 = _5633;
        _5656 = _5628;
        _5657 = _5629;
        _5658 = _5630;
        __defer_5285_5646 = true;
      } else {
        _5788 = _5637;
        _5789 = _5638;
        _5790 = _5639;
        _5791 = _5631;
        _5792 = _5632;
        _5793 = _5633;
        _5794 = _5641;
        _5795 = _5643;
        _5796 = _5645;
      }
    }
    if (__defer_5285_5646) {
      if (and((_125 < 1000.0f), (_3870 == 0.0h))) {
        if (!(abs(_3363) > 0.99f)) {
          _5666 = -0.0f - _3364;
          _5668 = rsqrt(dot(float3(_5666, 0.0f, _3362), float3(_5666, 0.0f, _3362)));  // [sem: invLength]
          _5672 = (_5668 * _5666);
          _5673 = (_5668 * _3362);
        } else {
          _5672 = 1.0f;
          _5673 = 0.0f;
        }
        _5675 = -0.0f - (_3363 * _5673);
        _5678 = (_5673 * _3362) - (_5672 * _3364);
        _5679 = _5672 * _3363;
        _5681 = rsqrt(dot(float3(_5675, _5678, _5679), float3(_5675, _5678, _5679)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5689 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5672, 0.0f, _5673), float3(_4025, _4026, _4028)), dot(float3((_5681 * _5675), (_5678 * _5681), (_5681 * _5679)), float3(_4025, _4026, _4028))), 0.0f);
        _5693 = _5689.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5694 = _5689.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5695 = _5689.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5697 = rsqrt(dot(float3(_5693, _5694, _5695), float3(_5693, _5694, _5695)));  // [sem: invLength]
        _5701 = (_5693 * _5697) + _4328;
        _5702 = (_5694 * _5697) + _4329;
        _5703 = (_5695 * _5697) + _4330;
        _5705 = rsqrt(dot(float3(_5701, _5702, _5703), float3(_5701, _5702, _5703)));  // [sem: invLength]
        _5706 = _5701 * _5705;
        _5707 = _5702 * _5705;
        _5708 = _5703 * _5705;
        _5720 = abs(((_106 * 2.0f) * _4309) + -1.0f);
        _5721 = abs(1.0f - ((_107 * 2.0f) * _4310));
        _5724 = saturate(_5720 * _5720);  // [sem: expr_sat]
        _5725 = saturate(_5721 * _5721);  // [sem: expr_sat]
        _5739 = dot(float3((-0.0f - _5706), (-0.0f - _5707), (-0.0f - _5708)), float3(_4436, _4437, _4438));
        _5741 = saturate(dot(float3(_5706, _5707, _5708), float3(_1767, _1768, _1769)));  // [sem: expr_sat]
        _5743 = saturate(1.0f - _5250);  // [sem: expr_sat]
        _5744 = _5743 * _5743;
        _5746 = (_5744 * _5744) * _5743;
        _5762 = 1.0f - ((_5251 * _5251) * 0.9999f);
        _5769 = (max((((3.1830987e-05f / (_5762 * _5762)) * (0.5f / ((((_5741 * 0.9999f) + 0.0001f) * _5739) + (_5741 * ((_5739 * 0.9999f) + 0.0001f))))) * (lerp(_5746, 1.0f, 0.08f))), 0.0f) * saturate(_5739)) + (exp2(log2(saturate(dot(float3(_1767, _1768, _1769), float3(_5706, _5707, _5708)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5774 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5725 * _5725) * (3.0f - (_5725 * 2.0f)))) * (1.0f - ((_5724 * _5724) * (3.0f - (_5724 * 2.0f)))));
        _5788 = _5650;
        _5789 = _5651;
        _5790 = _5652;
        _5791 = _5653;
        _5792 = _5654;
        _5793 = _5655;
        _5794 = ((((_5774 * _4439) * _5656) * _5769) + _5647);
        _5795 = ((((_5774 * _4440) * _5657) * _5769) + _5648);
        _5796 = ((((_5774 * _4441) * _5658) * _5769) + _5649);
      } else {
        _5788 = _5650;
        _5789 = _5651;
        _5790 = _5652;
        _5791 = _5653;
        _5792 = _5654;
        _5793 = _5655;
        _5794 = _5647;
        _5795 = _5648;
        _5796 = _5649;
      }
    }
    _5803 = _5788 + _3871;
    _5804 = _5789 + _3872;
    _5805 = _5790 + _3873;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5803 += _rndx_foliageTransR;
    _5804 += _rndx_foliageTransG;
    _5805 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5807 = _frameNumber.x;
    _5808 = (uint)((uint)(_5807)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5808)) + (uint)((uint)(_103)))) | (int)((int)((uint)((uint)(_5808)) + (uint)((uint)(_105))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_103) >> 5), ((int)(_105) >> 5))] = float4((half)(half(_5803)), (half)(half(_5804)), (half)(half(_5805)), 1.0f);
    }
    _5823 = ((uint)(_4293 & 24) > (uint)23);
    if (_4369) {
      _5840 = saturate(exp2((_4364 * _4364) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5830 = _cavityParams.z;
      _5840 = select((_5830 > 0.0f), select(_190, 0.0f, _1761), 1.0f);  // [sem: expr_sat]
    }
    _5842 = _cavityParams.x;
    _5862 = _lightingParams.x;
    _5864 = _sunDirection.y;
    bool __branch_chain_5839;
    if (_5864 > 0.0f) {
      __branch_chain_5839 = true;
    } else {
      _5868 = _moonDirection.y;
      if (_5864 > _5868) {
        __branch_chain_5839 = true;
      } else {
        __branch_chain_5839 = false;
      }
    }
    if (__branch_chain_5839) {
      _5871 = _sunDirection.x;
      _5872 = _sunDirection.z;
      _5877 = _5871;
      _5878 = _5864;
      _5879 = _5872;
    } else {
      _5874 = _moonDirection.x;
      _5875 = _moonDirection.z;
      _5877 = _5874;
      _5878 = _5868;
      _5879 = _5875;
    }
    if (and((_1104 > 0.0f), (_4293 == 55))) {
      _5885 = saturate(dot(float3(_4276, _4277, _4278), float3(_1767, _1768, _1769)));  // [sem: expr_sat]
      _5888 = 1.0f - saturate(dot(float3(_3362, _3363, _3364), float3(_1767, _1768, _1769)));
      _5889 = _5888 * _5888;
      _5893 = (1.0f - ((_5889 * _5889) * _5888)) * 0.96f;
      _5900 = sqrt(((_5885 * _5885) * 0.354308f) + 0.645692f) * ((_1105 * 0.9071999f) + 0.898f);
      _5901 = _5900 * 2.2256844f;
      _5902 = _5900 * 1.9968051f;
      _5903 = _5900 * 1.805706f;
      _5904 = _5900 * 1.6498927f;
      _5921 = 8.570963f / _5900;
      _5922 = _5921 * 0.4493f;
      _5923 = _5921 * 0.5008f;
      _5924 = _5921 * 0.5538f;
      _5925 = _5921 * 0.6061f;
      _5926 = _5922 * abs(_5901 - floor(_5901 + 0.5f));
      _5927 = _5923 * abs(_5902 - floor(_5902 + 0.5f));
      _5928 = _5924 * abs(_5903 - floor(_5903 + 0.5f));
      _5929 = _5925 * abs(_5904 - floor(_5904 + 0.5f));
      _5930 = _5922 - _5926;
      _5931 = _5923 - _5927;
      _5932 = _5924 - _5928;
      _5933 = _5925 - _5929;
      _5958 = exp2((_5930 * _5930) * -1.442695f) + exp2((_5926 * _5926) * -1.442695f);
      _5959 = exp2((_5931 * _5931) * -1.442695f) + exp2((_5927 * _5927) * -1.442695f);
      _5960 = exp2((_5932 * _5932) * -1.442695f) + exp2((_5928 * _5928) * -1.442695f);
      _5961 = exp2((_5933 * _5933) * -1.442695f) + exp2((_5929 * _5929) * -1.442695f);
      _5974 = _5893 * _1104;
      _5975 = saturate((dot(float4(_5958, _5959, _5960, _5961), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5974;
      _5976 = saturate((dot(float4(_5958, _5959, _5960, _5961), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5974;
      _5977 = saturate((dot(float4(_5958, _5959, _5960, _5961), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5974;
      _5978 = _5877 - _1081;
      _5979 = _5878 - _1082;
      _5980 = _5879 - _1083;
      _5982 = rsqrt(dot(float3(_5978, _5979, _5980), float3(_5978, _5979, _5980)));  // [sem: invLength]
      _5987 = saturate(dot(float3(_4276, _4277, _4278), float3((_5982 * _5978), (_5982 * _5979), (_5982 * _5980))));  // [sem: expr_sat]
      _5989 = saturate(dot(float3(_4276, _4277, _4278), float3(_5877, _5878, _5879)));  // [sem: expr_sat]
      _5992 = 1.0f - ((_5987 * _5987) * 0.9919f);
      _5995 = (_5885 * 2.0f) * _5989;
      _6006 = 1.0f - saturate(dot(float3(_3362, _3363, _3364), float3(_5877, _5878, _5879)));
      _6007 = _6006 * _6006;
      _6013 = ((_5862 * 0.96f) * (((0.0012891551f / max(((((_5989 + _5885) - _5995) * 0.09f) + _5995), 1e-05f)) * _5989) / (_5992 * _5992))) * (1.0f - ((_6007 * _6007) * _6006));
      _6024 = saturate(0.9875406f - ((1.0f - _5885) * 0.00161676f)) * _5893;
      _6044 = ((1.0f - _5975) * _5803);
      _6045 = ((1.0f - _5976) * _5804);
      _6046 = ((1.0f - _5977) * _5805);
      _6047 = (((((_4231 * _3883) * _6013) + (_6024 * (max(_3588, 0.0f) / max(((_3579 * _2609) + _3580), 0.001f)))) * _5975) + _3588);
      _6048 = (((((_4232 * _3884) * _6013) + (_6024 * (max(_3590, 0.0f) / max(((_3579 * _2610) + _3580), 0.001f)))) * _5976) + _3590);
      _6049 = (((((_4233 * _3885) * _6013) + (_6024 * (max(_3592, 0.0f) / max(((_3579 * _2611) + _3580), 0.001f)))) * _5977) + _3592);
    } else {
      _6044 = _5803;
      _6045 = _5804;
      _6046 = _5805;
      _6047 = _3588;
      _6048 = _3590;
      _6049 = _3592;
    }
    _6051 = _underwaterLightExtinction;
    if (!(_6051 == 0.0f)) {
      _6055 = _atmosphereSeaBaseline;
      _6057 = _viewPos.y;
      _6058 = _underwaterExtinctionStartDepth;
      _6061 = _underwaterExtinctionEndDepth;
      _6066 = saturate(((_6055 - _6058) - _6057) / (_6061 - _6058));  // [sem: expr_sat]
    } else {
      _6066 = 0.0f;  // [sem: expr_sat]
    }
    _6068 = _underwatertExtinctionScale.x;
    _6073 = _exposure0.x;
    _6075 = _inverseExposureBoostMax;
    _6079 = exp2(((-0.0f - ((_6051 * _6066) * _6068)) / min(_6075, max(1.0f, _6073))) * 1.442695f);
    _6092 = select(_4366, 1.0f, (select((_5842 == 0.0f), 1.0f, _5840) * select(and(_189, _5823), (1.0f - _1761), 1.0f)));
    _6096 = min(60000.0f, ((_6047 - min(0.0f, (-0.0f - (_5794 * _6079)))) * _6092));
    _6097 = min(60000.0f, ((_6048 - min(0.0f, (-0.0f - (_5795 * _6079)))) * _6092));
    _6098 = min(60000.0f, ((_6049 - min(0.0f, (-0.0f - (_5796 * _6079)))) * _6092));
    _6100 = _renderParams.x;
    _6101 = 1.0f - _6100;
    _6108 = half((_6100 * _4238) + _6101);
    _6109 = half((_6100 * _4239) + _6101);
    _6110 = half((_6100 * _4240) + _6101);
    _6111 = _4293 & -5;
    if (!or(((uint)((int)(_4293) + (int)(-53)) < (uint)2), (_6111 == 33))) {
      if (_6111 == 51) {
        _6127 = _3870;
        _6128 = saturate(((float(_6108) + float(_6109)) + float(_6110)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6127 = _3870;
        _6128 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6127 = 0.0h;
      _6128 = 1.0f;  // [sem: expr_sat]
    }
    _6129 = float(_6127);
    _6130 = float(_6108);
    _6131 = float(_6109);
    _6132 = float(_6110);
    _6138 = (0.7f / min(max(max(max(_6130, _6131), _6132), 0.01f), 0.7f)) * _6128;
    _6145 = ((_6138 * _6130) + -0.04f) * _6129;
    _6146 = ((_6138 * _6131) + -0.04f) * _6129;
    _6147 = ((_6138 * _6132) + -0.04f) * _6129;
    _6148 = _6145 + 0.04f;
    _6149 = _6146 + 0.04f;
    _6150 = _6147 + 0.04f;
    if (or(_4395, or(_4460, or(_4459, or((_4293 == 33), (_4293 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _6162 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1775), (1.0f - max(0.02f, float(_281)))), 0.0f);
      _6166 = _6162.x;
      _6167 = _6162.y;
    } else {
      _6166 = _3579;
      _6167 = _3580;
    }
    _6171 = (_6166 * _6148) + _6167;
    _6172 = (_6166 * _6149) + _6167;
    _6173 = (_6166 * _6150) + _6167;
    _6175 = (1.0f - _6166) - _6167;
    _6182 = ((0.96f - _6145) * 0.04761905f) + _6148;
    _6183 = ((0.96f - _6146) * 0.04761905f) + _6149;
    _6184 = ((0.96f - _6147) * 0.04761905f) + _6150;
    _6201 = saturate(1.0f - _3865);  // [sem: expr_sat]
    _6202 = (((_6171 * _6182) / (1.0f - (_6175 * _6182))) * _6175) * _6201;
    _6203 = (((_6172 * _6183) / (1.0f - (_6175 * _6183))) * _6175) * _6201;
    _6204 = (((_6173 * _6184) / (1.0f - (_6175 * _6184))) * _6175) * _6201;
    _6215 = float(1.0h - _6127);
    _6225 = half(((_6215 * _6130) * saturate((1.0f - _6171) - _6202)) + _6202);
    _6226 = half(((_6215 * _6131) * saturate((1.0f - _6172) - _6203)) + _6203);
    _6227 = half(((_6215 * _6132) * saturate((1.0f - _6173) - _6204)) + _6204);
    if (_4293 == 65) {
      _6236 = _exposure2.x;
      _6237 = max(1e-06f, _6236);
      _6245 = (exp2(log2(saturate(dot(float3(_4276, _4277, _4278), float3(_1767, _1768, _1769)))) * 16.0f) * 50.265484f) / (((_6237 * _6237) * 1e+06f) + 1.0f);
      _6262 = (((((float(_6225) * _6044) * _6245) - _6044) * _1725) + _6044);
      _6263 = (((((float(_6226) * _6045) * _6245) - _6045) * _1725) + _6045);
      _6264 = (((((float(_6227) * _6046) * _6245) - _6046) * _1725) + _6046);
    } else {
      _6262 = _6044;
      _6263 = _6045;
      _6264 = _6046;
    }
    _6266 = _renderParams2.x;
    if (and(_4366, (_6266 == 0.0f))) {
      _6280 = true;
      _6281 = (half)(exp2((half)((half)(log2(_6225)) * 0.5h)));
      _6282 = (half)(exp2((half)((half)(log2(_6226)) * 0.5h)));
      _6283 = (half)(exp2((half)((half)(log2(_6227)) * 0.5h)));
    } else {
      _6280 = false;
      _6281 = _6225;
      _6282 = _6226;
      _6283 = _6227;
    }
    _6284 = float(_6281);
    _6285 = float(_6282);
    _6286 = float(_6283);
    _6290 = (min(65535.0f, _5791) + _3874) + (_6284 * _6262);
    _6291 = (min(65535.0f, _5792) + _3875) + (_6285 * _6263);
    _6292 = (min(65535.0f, _5793) + _3876) + (_6286 * _6264);
    _6321 = exp2((saturate(_1106) * 20.0f) + -8.0f) + -0.00390625f;
    _6322 = _6321 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6323 = _6321 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6324 = _6321 * select((_1105 < 0.04045f), (_1105 * 0.07739938f), exp2(log2((_1105 + 0.055f) * 0.94786733f) * 2.4f));
    _6337 = ((_6322 * 0.61312f) + (_6323 * 0.33951f)) + (_6324 * 0.04737f);
    _6338 = ((_6322 * 0.0702f) + (_6323 * 0.91636f)) + (_6324 * 0.01345f);
    _6339 = ((_6322 * 0.02062f) + (_6323 * 0.10958f)) + (_6324 * 0.8698f);
    if (_1035) {
      _6345 = (_6337 + _6290);
      _6346 = (_6338 + _6291);
      _6347 = (_6339 + _6292);
    } else {
      _6345 = _6290;
      _6346 = _6291;
      _6347 = _6292;
    }
    _6357 = (_6345 * select(_6280, _6284, 1.0f)) + (_6129 * _6096);
    _6358 = (_6346 * select(_6280, _6285, 1.0f)) + (_6129 * _6097);
    _6359 = (_6347 * select(_6280, _6286, 1.0f)) + (_6129 * _6098);
    if (!_146) {
      _6361 = QuadReadLaneAt(_6357, 0);
      _6362 = QuadReadLaneAt(_6358, 0);
      _6363 = QuadReadLaneAt(_6359, 0);
      _6364 = QuadReadLaneAt(_6357, 1);
      _6365 = QuadReadLaneAt(_6358, 1);
      _6366 = QuadReadLaneAt(_6359, 1);
      _6370 = QuadReadLaneAt(_6357, 2);
      _6371 = QuadReadLaneAt(_6358, 2);
      _6372 = QuadReadLaneAt(_6359, 2);
      _6376 = QuadReadLaneAt(_6357, 3);
      _6377 = QuadReadLaneAt(_6358, 3);
      _6378 = QuadReadLaneAt(_6359, 3);
      _6386 = ((((_6364 + _6361) + _6370) + _6376) * 0.25f);
      _6387 = ((((_6365 + _6362) + _6371) + _6377) * 0.25f);
      _6388 = ((((_6366 + _6363) + _6372) + _6378) * 0.25f);
    } else {
      _6386 = _6357;
      _6387 = _6358;
      _6388 = _6359;
    }
    _6391 = ((((int)(_103) | (int)(_105)) & 1) == 0);
    [branch]
    if (_6391) {
      _6393 = dot(float3(_6386, _6387, _6388), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_103) >> 1), ((int)(_105) >> 1))] = float4(min(60000.0f, _6386), min(60000.0f, _6387), min(60000.0f, _6388), min(60000.0f, select((_2361 != 0), (-0.0f - _6393), _6393)));
    }
    if (!_146) {
      _6406 = QuadReadLaneAt(_6096, 0);
      _6407 = QuadReadLaneAt(_6097, 0);
      _6408 = QuadReadLaneAt(_6098, 0);
      _6409 = QuadReadLaneAt(_6096, 1);
      _6410 = QuadReadLaneAt(_6097, 1);
      _6411 = QuadReadLaneAt(_6098, 1);
      _6415 = QuadReadLaneAt(_6096, 2);
      _6416 = QuadReadLaneAt(_6097, 2);
      _6417 = QuadReadLaneAt(_6098, 2);
      _6421 = QuadReadLaneAt(_6096, 3);
      _6422 = QuadReadLaneAt(_6097, 3);
      _6423 = QuadReadLaneAt(_6098, 3);
      _6431 = ((((_6409 + _6406) + _6415) + _6421) * 0.25f);
      _6432 = ((((_6410 + _6407) + _6416) + _6422) * 0.25f);
      _6433 = ((((_6411 + _6408) + _6417) + _6423) * 0.25f);
    } else {
      _6431 = _6096;
      _6432 = _6097;
      _6433 = _6098;
    }
    _6448 = _isPhotosensitiveMode_isAllolwBlood;
    _6453 = _exposure0.y;
    _6456 = (min(_6453, 20.0f) * 0.04f) * select(((_6448 & 2) != 0), 0.02f, 1.0f);
    _6457 = _6456 * 0.25f;
    _6464 = max(min(60000.0f, (_6457 * (pow(_6431, 1.25f)))), 1e-05f);
    _6465 = max(min(60000.0f, (_6457 * (pow(_6432, 1.25f)))), 1e-05f);
    _6466 = max(min(60000.0f, (_6457 * (pow(_6433, 1.25f)))), 1e-05f);
    _6472 = (max(max(_6464, _6465), _6466) + min(min(_6464, _6465), _6466)) * 0.5f;
    _6476 = min(_6472, 100.0f);
    _6480 = (float)((int)(_103));
    _6481 = (float)((int)(_105));
    _6485 = _bufferSizeAndInvSize.z;
    _6486 = _bufferSizeAndInvSize.w;
    _6488 = _glareSourceSpecularSize.x;
    _6489 = _glareSourceSpecularSize.y;
    _6490 = (float)((uint)((uint)(_6488)));
    _6491 = (float)((uint)((uint)(_6489)));
    _6492 = _6490 * _6485;
    _6494 = _6491 * _6486;
    _6498 = (int)(floor(_6492 * (_6480 + 1.0f)));
    _6499 = (int)(floor(_6494 * (_6481 + 1.0f)));
    if (_6391) {
      [branch]
      if (and((_6499 != ((int)(floor(_6494 * (_6481 + -1.0f))))), (_6498 != ((int)(floor(_6492 * (_6480 + -1.0f))))))) {
        _6519 = ((((float)((int)(_6498))) + 0.5f) / _6490) + _1851;
        _6520 = ((((float)((int)(_6499))) + 0.5f) / _6491) - _1852;
        _6522 = _glareSourceSpecularHistoryWeight;
        _6532 = select(or(or((_6519 < 0.0f), (_6519 > 1.0f)), or((_6520 < 0.0f), (_6520 > 1.0f))), 1.0f, saturate(max(_6522, max(_2565, saturate(1.0f - (saturate(_2395) * 2.0f))))));
        _6534 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6498, _6499, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6544 = max(min(60000.0f, (_6534.x * _6456)), 1e-05f);
        _6545 = max(min(60000.0f, (_6534.y * _6456)), 1e-05f);
        _6546 = max(min(60000.0f, (_6534.z * _6456)), 1e-05f);
        _6552 = (max(max(_6544, _6545), _6546) + min(min(_6544, _6545), _6546)) * 0.5f;
        _6556 = min(_6552, 100.0f);
        _6563 = min(60000.0f, ((_6556 * (_6544 / _6552)) + (_6476 * (_6464 / _6472))));
        _6564 = min(60000.0f, ((_6556 * (_6545 / _6552)) + (_6476 * (_6465 / _6472))));
        _6565 = min(60000.0f, ((_6556 * (_6546 / _6552)) + (_6476 * (_6466 / _6472))));
        [branch]
        if (_6532 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6570 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6519, _6520), 0.0f);
          _6577 = min(0.0f, (-0.0f - _6570.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6578 = min(0.0f, (-0.0f - _6570.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6579 = min(0.0f, (-0.0f - _6570.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6590 = (((_6577 + _6563) * _6532) - _6577);
          _6591 = (((_6578 + _6564) * _6532) - _6578);
          _6592 = (((_6579 + _6565) * _6532) - _6579);
        } else {
          _6590 = _6563;
          _6591 = _6564;
          _6592 = _6565;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6498, _6499)] = float3(_6590, _6591, _6592);
      }
    }
    if (_5823) {
      _6604 = and((_6127 == 0.0h), and(and((_6281 < 0.010002136h), (_6282 < 0.010002136h)), (_6283 < 0.010002136h)));
    } else {
      _6604 = false;
    }
    _6605 = (_4293 == 96);
    if (or(or(_5823, or(_6605, _4366)), and((_125 <= 10.0f), _4395))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_103, _105)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6096)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6097)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6098)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3332)))))));
      _6630 = _enableSpecularBlur;
      if (or(_6605, or(_4366, (_6630 != 0)))) {
        _6643 = (_6345 + _6096);
        _6644 = (_6346 + _6097);
        _6645 = (_6347 + _6098);
      } else {
        _6643 = _6345;
        _6644 = _6346;
        _6645 = _6347;
      }
    } else {
      _6643 = (_6345 + _6096);
      _6644 = (_6346 + _6097);
      _6645 = (_6347 + _6098);
    }
    if (and(_1035, ((uint)((int)(_4293) + (int)(-51)) > (uint)16))) {
      _6650 = dot(float3(_6337, _6338, _6339), float3(0.212671f, 0.71516f, 0.072169f));
      _6654 = max((max(_6650, 1.0f) / max(_6650, 0.1f)), 0.0f);
      _6665 = ((_6643 - _6337) + (_6654 * _6337));
      _6666 = ((_6644 - _6338) + (_6654 * _6338));
      _6667 = ((_6645 - _6339) + (_6654 * _6339));
    } else {
      _6665 = _6643;
      _6666 = _6644;
      _6667 = _6645;
    }
    _6668 = min(60000.0f, _6665);
    _6669 = min(60000.0f, _6666);
    _6670 = min(60000.0f, _6667);
    if (!_130) {
      [branch]
      if (_6604) {
        _6675 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].x;
        _6676 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].y;
        _6677 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].z;
        _6682 = (_6675 + _6668);
        _6683 = (_6676 + _6669);
        _6684 = (_6677 + _6670);
      } else {
        _6682 = _6668;
        _6683 = _6669;
        _6684 = _6670;
      }
      _6686 = _renderParams.y;
      if (!(_6686 == 0.0f)) {
        _6690 = _exposure3.w;
        _6693 = dot(float3(_6682, _6683, _6684), float3(0.212671f, 0.71516f, 0.072169f));
        _6694 = min((max(0.01f, _6690) * 4096.0f), _6693);
        _6698 = max(1e-09f, _6693);
        _6703 = ((_6694 * _6682) / _6698);
        _6704 = ((_6694 * _6683) / _6698);
        _6705 = ((_6694 * _6684) / _6698);
      } else {
        _6703 = _6682;
        _6704 = _6683;
        _6705 = _6684;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_121 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1702), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6703 *= _rndx_ao;
        _6704 *= _rndx_ao;
        _6705 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_103, _105)] = float4(_6703, _6704, _6705, 1.0f);
    }
  }
}
