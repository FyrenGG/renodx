// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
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

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t74, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t178, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t75, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t77, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t78, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t59, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t64, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t80, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t65, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t62, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t84, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t85, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t66, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t19, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t86, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t21, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t25, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t68, space36);

Texture2D<float3> __3__36__0__0__g_glareSourceSpecularPrev : register(t93, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u12, space38);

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
  bool _1714;
  bool _1715;
  bool _1718;
  bool _1719;
  bool _1720;
  float _1738;
  float _1749;
  float _1750;
  half _1760;
  half _1761;
  half _1762;
  half _1763;
  half _1764;
  float _1765;
  float _1766;
  float _1778;
  bool _1801;
  float _1810;
  float _1851;
  float _1852;
  float _1940;
  float _2018;
  float _2197;
  float _2198;
  float _2199;
  float _2200;
  int _2201;
  float _2364;
  int _2365;
  float _2422;
  float _2434;
  float _2467;
  float _2554;
  float _2555;
  float _2556;
  float _2557;
  float _2559;
  float _2560;
  float _2561;
  float _2562;
  float _2566;
  float _2567;
  float _2568;
  float _2569;
  float _2570;
  float _2596;
  float _2621;
  bool _2635;
  half _2678;
  int _2679;
  float _2680;
  float _2681;
  float _2682;
  float _2700;
  float _2804;
  float _2823;
  float _2827;
  float _2851;
  float _2957;
  bool _2958;
  float _2959;
  float _2976;
  float _2985;
  float _3002;
  float _3116;
  int _3117;
  int _3118;
  float _3119;
  float _3120;
  float _3121;
  float _3122;
  float _3284;
  float _3285;
  float _3286;
  float _3287;
  float _3368;
  float _3381;
  float _3382;
  float _3383;
  float _3437;
  float _3438;
  float _3502;
  float _3503;
  float _3504;
  float _3573;
  float _3574;
  float _3575;
  float _3590;
  float _3591;
  float _3592;
  float _3593;
  float _3594;
  bool _3656;
  bool _3657;
  float _3695;
  float _3696;
  float _3697;
  float _3698;
  float _3764;
  float _3767;
  float _3768;
  float _3769;
  float _3770;
  float _3805;
  float _3806;
  float _3807;
  float _3822;
  float _3823;
  float _3824;
  float _3825;
  float _3854;
  float _3855;
  float _3856;
  float _3857;
  float _3858;
  half _3865;
  half _3866;
  half _3867;
  half _3868;
  half _3869;
  float _3870;
  float _3876;
  half _3877;
  half _3878;
  half _3879;
  half _3880;
  half _3881;
  float _3882;
  float _3883;
  float _3884;
  float _3885;
  float _3886;
  float _3887;
  half _3928;
  half _3929;
  half _3930;
  float _3945;
  float _3946;
  float _3947;
  float _3971;
  float _4005;
  float _4029;
  float _4094;
  float _4192;
  float _4193;
  float _4194;
  bool _4257;
  bool _4277;
  bool _4279;
  bool _4280;
  float _4303;
  int _4304;
  float _4305;
  float _4306;
  float _4307;
  float _4308;
  float _4355;
  float _4356;
  float _4393;
  float _4400;
  float _4401;
  float _4402;
  bool _4428;
  bool _4431;
  bool _4432;
  float _4449;
  float _4450;
  float _4451;
  float _4491;
  float _4633;
  float _4799;
  float _4800;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4806;
  float _4807;
  float _4979;
  float _4980;
  float _4981;
  float _4982;
  float _4983;
  float _4984;
  float _4985;
  float _4986;
  float _4987;
  float _5077;
  float _5078;
  float _5079;
  float _5118;
  float _5119;
  float _5120;
  float _5123;
  float _5124;
  float _5125;
  float _5151;
  float _5152;
  float _5153;
  float _5154;
  float _5155;
  float _5156;
  float _5224;
  float _5225;
  float _5226;
  float _5227;
  float _5228;
  float _5229;
  float _5230;
  float _5231;
  float _5263;
  float _5264;
  float _5265;
  float _5266;
  float _5267;
  float _5268;
  float _5269;
  float _5270;
  float _5271;
  float _5272;
  float _5273;
  float _5285;
  float _5286;
  float _5287;
  float _5299;
  float _5300;
  float _5301;
  float _5615;
  float _5641;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5647;
  float _5648;
  float _5649;
  float _5660;
  float _5661;
  float _5662;
  float _5663;
  float _5664;
  float _5665;
  float _5666;
  float _5667;
  float _5668;
  float _5669;
  float _5670;
  float _5671;
  float _5685;
  float _5686;
  float _5801;
  float _5802;
  float _5803;
  float _5804;
  float _5805;
  float _5806;
  float _5807;
  float _5808;
  float _5809;
  float _5853;
  float _5890;
  float _5891;
  float _5892;
  float _6057;
  float _6058;
  float _6059;
  float _6060;
  float _6061;
  float _6062;
  float _6079;
  float _6372;
  float _6373;
  float _6374;
  half _6413;
  float _6414;
  float _6452;
  float _6453;
  float _6548;
  float _6549;
  float _6550;
  bool _6566;
  half _6567;
  half _6568;
  half _6569;
  float _6631;
  float _6632;
  float _6633;
  float _6672;
  float _6673;
  float _6674;
  float _6717;
  float _6718;
  float _6719;
  float _6842;
  float _6843;
  float _6844;
  bool _6856;
  float _6898;
  float _6899;
  float _6900;
  float _6920;
  float _6921;
  float _6922;
  float _6937;
  float _6938;
  float _6939;
  float _6958;
  float _6959;
  float _6960;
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
  bool _1706;
  bool _1711;
  float _1723;
  bool _1725;
  bool _1726;
  float _1729;
  bool _1731;
  bool _1733;
  uint _1740;
  half _1751;
  bool _1755;
  int _1767;
  bool _1768;
  bool _1769;
  bool _1770;
  float _1771;
  float _1772;
  float _1773;
  float _1774;
  float _1779;
  int _1780;
  bool _1781;
  float _1812;
  float _1813;
  float _1814;
  float _1816;
  float _1817;
  float _1818;
  float _1820;
  float _1821;
  float _1822;
  float _1824;
  float _1825;
  float _1826;
  float _1838;
  float2 _1845;
  float _1854;
  float _1855;
  float _1856;
  float _1857;
  float _1858;
  float _1866;
  float _1868;
  float _1869;
  float _1872;
  float _1873;
  int _1876;
  int _1877;
  float _1878;
  float _1879;
  float _1882;
  float _1883;
  float _1884;
  float _1885;
  int4 _1887;
  int _1910;
  float _1931;
  float _1932;
  float _1933;
  float _1935;
  float _1936;
  float _1937;
  float _1946;
  float _1947;
  float _1948;
  float _1949;
  float _1950;
  float _1951;
  float _1955;
  float _1972;
  float _1973;
  float _1976;
  bool _1991;
  float _1993;
  float _1995;
  bool _1999;
  float _2002;
  float _2003;
  float _2004;
  float _2024;
  float _2029;
  float _2030;
  float _2031;
  float _2032;
  float _2033;
  float _2034;
  float _2035;
  float _2036;
  float _2038;
  float _2051;
  float _2052;
  float _2053;
  float _2054;
  int _2056;
  int _2057;
  int _2058;
  int _2059;
  bool _2081;
  int _2083;
  bool _2085;
  int _2087;
  bool _2089;
  int _2091;
  bool _2093;
  bool _2106;
  bool _2108;
  bool _2117;
  bool _2139;
  int4 _2203;
  float _2222;
  float _2223;
  float _2224;
  float _2226;
  float _2231;
  float _2246;
  float _2247;
  float _2248;
  float _2250;
  float _2255;
  float _2270;
  float _2271;
  float _2272;
  float _2274;
  float _2279;
  float _2294;
  float _2295;
  float _2296;
  float _2298;
  float _2303;
  float _2306;
  float _2323;
  float _2324;
  float _2325;
  float _2326;
  float _2331;
  float _2333;
  float _2335;
  float _2337;
  float _2339;
  float _2340;
  float _2341;
  float _2342;
  int _2345;
  int _2346;
  int _2354;
  int _2356;
  float _2367;
  float _2369;
  float _2372;
  float _2375;
  uint _2376;
  half4 _2378;
  uint _2383;
  half4 _2384;
  half4 _2389;
  half4 _2394;
  float _2399;
  float _2408;
  float _2413;
  float _2424;
  float _2426;
  float _2429;
  bool _2430;
  bool _2435;
  float _2436;
  float4 _2439;
  float _2444;
  float _2447;
  float _2449;
  float _2450;
  float _2451;
  float _2452;
  float _2462;
  float _2508;
  float _2509;
  float _2510;
  float _2526;
  float _2527;
  float _2528;
  float _2533;
  float _2549;
  float _2577;
  float _2578;
  float _2579;
  float _2587;
  float _2588;
  float _2589;
  float _2597;
  float _2603;
  float _2613;
  float _2614;
  float _2615;
  float _2616;
  bool _2627;
  bool _2637;
  half _2640;
  uint _2663;
  int _2665;
  float4 _2672;
  float _2673;
  float _2674;
  float _2683;
  float _2684;
  float _2688;
  float _2691;
  float _2703;
  float _2704;
  float _2706;
  float _2707;
  float _2708;
  float _2710;
  float _2711;
  float _2712;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2719;
  float _2720;
  float _2722;
  float _2726;
  float _2730;
  float _2732;
  float _2740;
  float _2741;
  float _2742;
  float _2743;
  float _2744;
  float _2745;
  float _2746;
  float _2753;
  int _2755;
  bool _2758;
  float _2760;
  float _2761;
  float _2762;
  float _2763;
  float _2764;
  float _2766;
  float _2769;
  float _2795;
  float _2806;
  float _2812;
  float _2829;
  float _2833;
  float _2837;
  float _2852;
  float _2853;
  float _2866;
  float _2867;
  float _2868;
  float _2869;
  float _2886;
  float _2887;
  float _2888;
  float _2889;
  float _2909;
  float _2918;
  float _2925;
  float _2927;
  float _2943;
  float _2960;
  float _2961;
  bool _2963;
  float _2981;
  float _2995;
  float _3003;
  int _3004;
  bool _3005;
  float _3012;
  float _3013;
  float _3016;
  float _3017;
  int _3020;
  int _3021;
  float _3022;
  float _3023;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  float _3028;
  float _3029;
  float _3030;
  float _3031;
  float _3034;
  float _3037;
  int4 _3053;
  int _3060;
  float _3089;
  float _3090;
  float _3091;
  float _3092;
  uint _3123;
  half4 _3125;
  float _3138;
  uint _3144;
  half4 _3145;
  float _3158;
  half4 _3168;
  float _3181;
  half4 _3191;
  float _3204;
  float _3222;
  float _3223;
  float _3224;
  float _3233;
  float _3242;
  float _3243;
  float _3245;
  float _3252;
  float _3290;
  float _3292;
  float _3299;
  float _3303;
  float _3304;
  float _3311;
  float _3319;
  float _3329;
  float _3330;
  float _3331;
  float _3343;
  float _3348;
  bool _3349;
  int _3351;
  float _3358;
  float _3370;
  bool _3371;
  float _3372;
  float _3373;
  float _3374;
  float _3375;
  float _3385;
  float _3386;
  float _3387;
  bool _3389;
  float _3390;
  float _3391;
  float _3392;
  float2 _3407;
  float2 _3413;
  float _3420;
  float _3421;
  float _3423;
  float _3431;
  float _3433;
  float _3440;
  float _3443;
  float _3444;
  float _3446;
  float _3451;
  float _3452;
  float _3453;
  float _3454;
  float _3455;
  float _3456;
  float4 _3461;
  float _3465;
  float _3466;
  float _3467;
  float _3469;
  float _3473;
  float _3474;
  float _3475;
  float _3477;
  float2 _3490;
  float _3497;
  float _3510;
  float2 _3515;
  float2 _3520;
  float _3524;
  float _3526;
  float _3543;
  float _3547;
  float _3548;
  float _3549;
  float _3556;
  float2 _3580;
  float _3597;
  float _3599;
  float _3601;
  float _3603;
  float _3604;
  float _3605;
  float _3606;
  float _3627;
  float _3629;
  float _3630;
  float _3631;
  float4 _3637;
  int _3661;
  bool _3667;
  int _3670;
  int _3671;
  float _3677;
  float _3678;
  float4 _3689;
  float _3700;
  float _3702;
  float _3705;
  float _3708;
  float _3721;
  float _3722;
  float _3723;
  float _3728;
  int _3730;
  float _3733;
  float _3744;
  float _3762;
  float _3774;
  bool _3775;
  float _3778;
  float _3826;
  float _3827;
  float _3828;
  float _3833;
  float _3836;
  float _3843;
  float _3844;
  half4 _3889;
  float _3894;
  float _3895;
  float _3896;
  uint _3900;
  float _3916;
  float _3917;
  float _3918;
  float _3920;
  float _3932;
  bool _3933;
  float _3936;
  float _3939;
  float _3940;
  float _3942;
  float _3943;
  float _3950;
  float _3954;
  float _3956;
  float _3960;
  float _3962;
  float _3963;
  float _3966;
  float _3973;
  float _3978;
  float _3980;
  float _3988;
  float _3990;
  float _3994;
  float _3996;
  float _3997;
  float _4000;
  float _4007;
  float _4012;
  float _4014;
  float _4020;
  float _4021;
  float _4022;
  float _4023;
  float _4031;
  float _4033;
  float _4034;
  float _4035;
  float _4036;
  float _4037;
  float _4038;
  float _4039;
  float _4045;
  float _4050;
  float _4052;
  float _4056;
  float _4064;
  float _4071;
  float2 _4099;
  int _4103;
  float _4116;
  float _4117;
  float _4121;
  float _4123;
  float _4139;
  float _4140;
  float _4141;
  float _4157;
  float _4159;
  float _4165;
  float _4173;
  float _4177;
  float _4180;
  float _4186;
  float _4205;
  float _4206;
  float _4214;
  float _4216;
  float _4223;
  float _4224;
  float _4225;
  float _4226;
  float _4242;
  float _4243;
  float _4244;
  float _4246;
  float _4248;
  float _4249;
  float _4250;
  float _4251;
  float _4259;
  float _4260;
  bool _4263;
  bool _4266;
  bool _4274;
  float _4287;
  float _4288;
  float _4289;
  uint16_t _4291;
  bool _4311;
  float _4315;
  float _4316;
  float _4317;
  float _4318;
  float _4320;
  float _4321;
  float _4329;
  float _4334;
  float _4335;
  float _4336;
  float _4338;
  float _4339;
  float _4340;
  float _4341;
  bool _4342;
  float _4346;
  float _4362;
  float _4372;
  float _4373;
  float _4374;
  float _4375;
  int _4376;
  bool _4377;
  bool _4380;
  float _4383;
  float _4394;
  float _4403;
  float _4404;
  bool _4406;
  float _4408;
  float _4409;
  float _4410;
  bool _4411;
  float _4437;
  float _4440;
  float _4443;
  float _4444;
  float _4446;
  float _4447;
  float _4452;
  float _4453;
  float _4454;
  float _4455;
  float _4456;
  float _4457;
  float _4459;
  float _4460;
  float _4461;
  float _4462;
  float _4463;
  float _4464;
  float _4466;
  float _4468;
  float _4469;
  float _4471;
  bool _4472;
  bool _4473;
  bool _4474;
  float _4476;
  float _4478;
  int _4482;
  int _4486;
  float _4505;
  float _4509;
  float4 _4514;
  float _4521;
  float _4522;
  float _4523;
  float _4524;
  float _4535;
  float _4536;
  float _4542;
  float _4546;
  float _4547;
  float _4548;
  float _4552;
  float _4553;
  float _4554;
  float _4561;
  float _4565;
  float _4570;
  float _4572;
  float _4574;
  int _4576;
  float _4581;
  float _4583;
  float _4584;
  float _4586;
  float _4587;
  float _4588;
  float _4589;
  float _4590;
  float _4594;
  float _4595;
  float _4596;
  float _4597;
  float _4599;
  float _4605;
  float _4611;
  float _4612;
  float _4618;
  float _4621;
  float _4637;
  float _4646;
  float _4651;
  float _4657;
  float _4658;
  float _4662;
  float _4663;
  float _4668;
  float _4680;
  float _4684;
  float _4694;
  float _4695;
  float _4699;
  float _4701;
  float _4702;
  float _4718;
  float _4725;
  float _4735;
  float _4746;
  float _4751;
  float _4770;
  float _4772;
  float _4774;
  float _4776;
  float _4783;
  float _4784;
  float _4785;
  float _4795;
  float _4796;
  float _4797;
  bool _4809;
  bool _4810;
  bool _4811;
  float _4818;
  float _4826;
  float _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4836;
  float _4837;
  float _4838;
  float _4845;
  float _4858;
  float _4861;
  float _4862;
  float _4864;
  float _4867;
  float _4868;
  float _4869;
  float _4873;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4878;
  float _4890;
  float _4894;
  float _4898;
  float _4899;
  float _4900;
  float _4901;
  float _4913;
  float _4917;
  float _4933;
  float _4938;
  float _4939;
  float _4949;
  float _4974;
  float _4990;
  float _4991;
  float _4992;
  float _4993;
  float _4996;
  float _4997;
  float _4998;
  float _5003;
  float _5004;
  float _5031;
  float _5034;
  float _5035;
  float _5037;
  float _5040;
  float _5041;
  float _5045;
  float _5046;
  float _5047;
  float _5049;
  float _5050;
  float _5062;
  float _5066;
  float _5087;
  float _5099;
  float _5103;
  float _5110;
  float _5127;
  float _5128;
  float _5137;
  float _5161;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5170;
  float _5172;
  float _5173;
  float _5174;
  float _5175;
  float _5176;
  float _5177;
  float _5178;
  float _5180;
  float _5182;
  float _5184;
  float _5195;
  float _5198;
  float _5253;
  float _5254;
  float _5255;
  float _5277;
  float _5291;
  float _5303;
  float _5307;
  float _5308;
  float _5310;
  float _5315;
  float _5323;
  float _5329;
  float _5331;
  float _5336;
  float _5351;
  float _5361;
  float _5364;
  float _5366;
  float _5382;
  float _5383;
  float _5384;
  float _5390;
  float2 _5399;
  float2 _5402;
  float2 _5405;
  float _5414;
  float _5415;
  float _5416;
  float _5417;
  float _5418;
  float _5419;
  float _5420;
  float _5421;
  float _5422;
  float _5423;
  float _5424;
  float _5425;
  float _5426;
  float _5427;
  float _5428;
  float _5429;
  float _5430;
  float _5431;
  float _5441;
  float _5442;
  float _5443;
  float _5444;
  float _5445;
  float _5446;
  float _5454;
  float _5455;
  float _5456;
  float _5457;
  float _5459;
  float _5460;
  float _5461;
  float _5462;
  float _5463;
  float _5464;
  float _5468;
  float _5469;
  float _5479;
  float _5502;
  float _5506;
  float _5510;
  float _5528;
  float _5535;
  float _5536;
  float _5537;
  float _5541;
  float _5548;
  float _5555;
  float _5563;
  float _5584;
  float _5616;
  float _5626;
  float _5650;
  float _5651;
  float _5652;
  float _5654;
  float _5656;
  float _5658;
  float _5679;
  float _5681;
  float _5688;
  float _5691;
  float _5692;
  float _5694;
  float4 _5702;
  float _5706;
  float _5707;
  float _5708;
  float _5710;
  float _5714;
  float _5715;
  float _5716;
  float _5718;
  float _5719;
  float _5720;
  float _5721;
  float _5733;
  float _5734;
  float _5737;
  float _5738;
  float _5752;
  float _5754;
  float _5756;
  float _5757;
  float _5759;
  float _5775;
  float _5782;
  float _5787;
  float _5816;
  float _5817;
  float _5818;
  int _5820;
  uint _5821;
  bool _5836;
  float _5843;
  float _5855;
  float _5875;
  float _5877;
  float _5881;
  float _5884;
  float _5885;
  float _5887;
  float _5888;
  float _5898;
  float _5901;
  float _5902;
  float _5906;
  float _5913;
  float _5914;
  float _5915;
  float _5916;
  float _5917;
  float _5934;
  float _5935;
  float _5936;
  float _5937;
  float _5938;
  float _5939;
  float _5940;
  float _5941;
  float _5942;
  float _5943;
  float _5944;
  float _5945;
  float _5946;
  float _5971;
  float _5972;
  float _5973;
  float _5974;
  float _5987;
  float _5988;
  float _5989;
  float _5990;
  float _5991;
  float _5992;
  float _5993;
  float _5995;
  float _6000;
  float _6002;
  float _6005;
  float _6008;
  float _6019;
  float _6020;
  float _6026;
  float _6037;
  float _6064;
  float _6068;
  float _6070;
  float _6071;
  float _6074;
  float _6081;
  float _6086;
  float _6088;
  float _6092;
  bool _6109;
  float _6110;
  float _6112;
  float _6113;
  float _6114;
  float _6123;
  float _6124;
  float _6134;
  float _6137;
  float _6143;
  float _6153;
  float _6159;
  float _6160;
  float _6161;
  float _6168;
  float _6170;
  float _6174;
  float _6175;
  float _6176;
  float _6180;
  float _6181;
  float _6182;
  float _6183;
  float _6185;
  float _6186;
  float _6191;
  float _6192;
  float _6193;
  float _6194;
  float _6195;
  float _6196;
  float _6197;
  float _6198;
  float _6199;
  float _6200;
  float _6201;
  float _6233;
  float _6234;
  float _6235;
  float _6236;
  float _6255;
  float _6256;
  float _6257;
  float _6258;
  float _6279;
  float _6280;
  float _6285;
  float _6294;
  float _6296;
  float _6301;
  float _6308;
  float _6309;
  float _6310;
  float _6323;
  float _6324;
  float _6325;
  float _6329;
  float _6333;
  float _6349;
  float _6350;
  float _6351;
  float _6352;
  float _6354;
  float _6359;
  float _6361;
  float _6364;
  float _6375;
  float _6382;
  float _6383;
  float _6384;
  float _6386;
  float _6387;
  half _6394;
  half _6395;
  half _6396;
  int _6397;
  float _6415;
  float _6416;
  float _6417;
  float _6418;
  float _6424;
  float _6431;
  float _6432;
  float _6433;
  float _6434;
  float _6435;
  float _6436;
  float2 _6448;
  float _6457;
  float _6458;
  float _6459;
  float _6461;
  float _6468;
  float _6469;
  float _6470;
  float _6487;
  float _6488;
  float _6489;
  float _6490;
  float _6501;
  half _6511;
  half _6512;
  half _6513;
  bool _6514;
  float _6522;
  float _6523;
  float _6531;
  float _6552;
  float _6570;
  float _6571;
  float _6572;
  float _6576;
  float _6577;
  float _6578;
  float _6607;
  float _6608;
  float _6609;
  float _6610;
  float _6623;
  float _6624;
  float _6625;
  float _6643;
  float _6644;
  float _6645;
  float _6647;
  float _6648;
  float _6649;
  float _6650;
  float _6651;
  float _6652;
  float _6656;
  float _6657;
  float _6658;
  float _6662;
  float _6663;
  float _6664;
  bool _6677;
  float _6679;
  float _6692;
  float _6693;
  float _6694;
  float _6695;
  float _6696;
  float _6697;
  float _6701;
  float _6702;
  float _6703;
  float _6707;
  float _6708;
  float _6709;
  int _6734;
  float _6739;
  float _6742;
  float _6749;
  float _6750;
  float _6751;
  float _6757;
  float _6761;
  float _6762;
  float _6763;
  float _6764;
  float _6765;
  float _6766;
  float _6770;
  float _6771;
  int _6773;
  int _6774;
  float _6775;
  float _6776;
  float _6777;
  float _6779;
  int _6783;
  int _6784;
  float _6804;
  float _6805;
  float _6807;
  float _6817;
  float3 _6822;
  float _6829;
  float _6830;
  float _6831;
  bool _6857;
  int _6883;
  float _6905;
  float _6909;
  float _6923;
  float _6924;
  float _6925;
  float _6930;
  float _6931;
  float _6932;
  float _6941;
  float _6945;
  float _6948;
  float _6949;
  float _6953;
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
    _211 = _118.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_211 == 24)) {
      _225 = ((half)(_180 * 2.0h)) + -1.0h;
      _226 = ((half)(_184 * 2.0h)) + -1.0h;
      _231 = float(_225 + _226) * 0.5f;
      _232 = float(_225 - _226) * 0.5f;
      _236 = (1.0f - abs(_231)) - abs(_232);
      _238 = rsqrt(dot(float3(_231, _232, _236), float3(_231, _232, _236)));  // [sem: invLength]
      _245 = float(_207);
      _246 = float(_208);
      _247 = float(_209);
      _249 = select((_209 >= 0.0h), 1.0f, -1.0f);
      _252 = -0.0f - (1.0f / (_249 + _247));
      _253 = _246 * _252;
      _254 = _253 * _245;
      _255 = _249 * _245;
      _262 = float(half(_238 * _231));
      _263 = float(half(_238 * _232));
      _264 = float(half(_238 * _236));
      _280 = (half)(half(((float)((uint)((uint)(_147.z & 255)))) * 0.003921569f));
      _281 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_147.z)) >> 8) & 255)))) * 0.003921569f));
      _282 = (half)(half(mad(_264, _245, mad(_263, _254, (_262 * (((_255 * _245) * _252) + 1.0f))))));
      _283 = (half)(half(mad(_264, _246, mad(_263, ((_253 * _246) + _249), ((_262 * _249) * _254)))));
      _284 = (half)(half(mad(_264, _247, mad(_263, (-0.0f - _246), (-0.0f - (_255 * _262))))));
    } else {
      _280 = _184;
      _281 = _180;
      _282 = _207;
      _283 = _208;
      _284 = _209;
    }
    _286 = rsqrt((half)(dot(half3(_282, _283, _284), half3(_282, _283, _284))));  // [sem: invLength]
    _287 = _286 * _282;
    _288 = _286 * _283;
    _289 = _286 * _284;
    _293 = saturate((half)(_162 * _162));  // [sem: expr_sat]
    _294 = saturate((half)(_166 * _166));  // [sem: expr_sat]
    _295 = saturate((half)(_171 * _171));  // [sem: expr_sat]
    _311 = saturate((half)(((half)(((half)(_294 * 0.3395996h)) + ((half)(_293 * 0.61328125h)))) + ((half)(_295 * 0.04736328h))));
    _312 = saturate((half)(((half)(((half)(_294 * 0.9165039h)) + ((half)(_293 * 0.07019043h)))) + ((half)(_295 * 0.013450623h))));
    _313 = saturate((half)(((half)(((half)(_294 * 0.109558105h)) + ((half)(_293 * 0.020614624h)))) + ((half)(_295 * 0.8696289h))));
    bool __defer_279_512 = false;
    if ((uint)((int)(_120) + (int)(-65)) < (uint)2) {
      _513 = _175;
      _514 = _207;
      _515 = _208;
      _516 = _209;
      __defer_279_512 = true;
    } else {
      _318 = (_120 == 29);
      _320 = select(or((_120 == 24), _318), 0.0f, _175);
      if (_318) {
        _323 = _frameNumber.x;
        _326 = _bufferSizeAndInvSize.x;
        _338 = (uint)((uint)((_326 * ((float)((int)(_104)))) + ((float)((int)(_102))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_323)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_323)) >> 5) + (int)(-939442524))));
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
        _500 = (int)(min(max(((((saturate(1.0f - (_124 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_471)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_326 * 0.5f) + -2.0f)));
        _501 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_482 * 0.5f) + -2.0f)));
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
      _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
      _529 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))) >> 1);
      _530 = _112;
      _531 = _113;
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
    _578 = (max(0.0f, (_124 + -1.0f)) * 0.05f) * _577;
    _583 = max(0.0f, (abs(_124 - _561) - _578));
    _584 = max(0.0f, (abs(_124 - _562) - _578));
    _585 = max(0.0f, (abs(_124 - _563) - _578));
    _586 = max(0.0f, (abs(_124 - _564) - _578));
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _585 * _585;
    _590 = _586 * _586;
    _591 = _539 & 127;
    _592 = _543 & 127;
    _593 = _547 & 127;
    _594 = _551 & 127;
    bool __defer_523_639 = false;
    if ((uint)_120 > (uint)11) {
      if (!or((_120 == 40), or(((uint)_120 < (uint)21), (_120 == 107)))) {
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
      _643 = (_120 == 29);
    }
    _645 = _124 * _124;
    _650 = (_645 * 0.2f) + 1.0f;
    _652 = select(_643, -7.213475f, -72.13475f) * (1.0f / ((select(_643, 0.05f, 0.01f) * _645) + 1.0f));
    _679 = or((_211 == 66), (_120 == 52));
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
    _808 = (_120 == 29);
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
      _873 = abs(((((float)((int)(_102))) * 0.5f) + -0.25f) - ((float)((int)(_528))));
      _874 = abs(((((float)((int)(_104))) * 0.5f) + -0.25f) - ((float)((int)(_529))));
    } else {
      _862 = _frameNumber.x;
      _873 = (((float)((uint)((uint)((uint)((uint)(_102)) - (uint)((uint)((uint)(_528)) << 1)) - (uint)((uint)(_862 & 1))))) * 0.5f);
      _874 = (((float)((uint)((uint)((uint)((uint)(_104)) - (uint)((uint)((uint)(_529)) << 1)) - (uint)((uint)(((uint)((uint)(_862)) >> 1) & 1))))) * 0.5f);
    }
    _875 = saturate(_873);  // [sem: _873_sat]
    _876 = saturate(_874);  // [sem: _874_sat]
    _877 = 1.0f - _875;
    _878 = 1.0f - _876;
    _879 = _878 * _877;
    _880 = _878 * _875;
    _881 = _877 * _876;
    _882 = _876 * _875;
    _891 = and((_120 != 29), and((_842 == 0.0f), and((_839 == 0.0f), and((_833 == 0.0f), (_836 == 0.0f)))));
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
    _1035 = or(((uint)((int)(_120) + (int)(-27)) < (uint)2), or((_120 == 26), or(((uint)((int)(_120) + (int)(-105)) < (uint)2), _189)));
    _1037 = (_112 * 2.0f) + -1.0f;
    _1039 = 1.0f - (_113 * 2.0f);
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
    _1075 = mad(_1054, _123, mad(_1049, _1039, (_1044 * _1037))) + _1059;
    _1076 = (mad(_1051, _123, mad(_1046, _1039, (_1041 * _1037))) + _1056) / _1075;
    _1077 = (mad(_1052, _123, mad(_1047, _1039, (_1042 * _1037))) + _1057) / _1075;
    _1078 = (mad(_1053, _123, mad(_1048, _1039, (_1043 * _1037))) + _1058) / _1075;
    _1080 = rsqrt(dot(float3(_1076, _1077, _1078), float3(_1076, _1077, _1078)));  // [sem: invLength]
    _1081 = _1080 * _1076;
    _1082 = _1080 * _1077;
    _1083 = _1080 * _1078;
    _1084 = (_120 == 33);
    _1086 = (_120 == 53);
    _1090 = (_120 == 54);
    if (or(or(_1090, or((_211 == 64), or(_1086, or(_1084, _679)))), or((_120 == 55), _1035))) {
      _1097 = __3__36__0__0__g_character.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_character_load]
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
          _1149 = _120;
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
      _1149 = _120;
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
        if (!(_1167 > (frac(frac(dot(float2(((_1164 * 32.665f) + _105), ((_1164 * 11.815f) + _106)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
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
      _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1383, _1242, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
      _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1383, _1242, saturate(sqrt(exp2(_1292 * 1.5f)))), 0.0f);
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
    bool __defer_1647_1713 = false;
    if (!(_1653 == 96)) {
      _1706 = (_1653 == 108);
      if ((uint)_1653 > (uint)11) {
        _1711 = ((uint)_1653 < (uint)19);
        if (!((uint)_1653 < (uint)20)) {
          _1714 = _1711;
          _1715 = _1706;
          __defer_1647_1713 = true;
        } else {
          _1718 = _1711;
          _1719 = _1706;
          _1720 = true;
        }
      } else {
        if (!((uint)_1653 > (uint)10)) {
          _1714 = false;
          _1715 = _1706;
          __defer_1647_1713 = true;
        } else {
          _1718 = false;
          _1719 = _1706;
          _1720 = true;
        }
      }
    } else {
      _1714 = false;
      _1715 = true;
      __defer_1647_1713 = true;
    }
    if (__defer_1647_1713) {
      _1718 = _1714;
      _1719 = _1715;
      _1720 = (_1653 == 107);
    }
    _1723 = max(0.02f, float(_281));
    _1725 = (_1653 == 65);
    _1726 = or(_1725, or(_1718, or(_1719, _1720)));
    _1729 = select(_1726, float(_1649), 0.0f);
    _1731 = ((uint)(_1653 & 24) > (uint)23);
    if (_1731) {
      _1733 = (_1653 == 29);
      if (_1733) {
        _1738 = float(saturate(_281));
      } else {
        _1738 = 0.0f;
      }
      _1740 = (uint)((half)(_280 * 255.0h));
      if (_188) {
        _1749 = select(((_1740 & 128) != 0), 1.0f, 0.0f);
        _1750 = (((float)((uint)((uint)(_1740 & 127)))) * 0.007874016f);
      } else {
        _1749 = 0.0f;
        _1750 = 0.0f;
      }
      _1751 = half(_1750);
      _1755 = (_1751 > 0.99902344h);
      _1760 = _1751;
      _1761 = (half)(select(or((_1653 == 24), _1733), 0.010002136f, _281));
      _1762 = (half)(select(_1755, 1.0f, _311));
      _1763 = (half)(select(_1755, 1.0f, _312));
      _1764 = (half)(select(_1755, 1.0f, _313));
      _1765 = _1749;
      _1766 = _1738;
    } else {
      _1760 = (half)(select(_1726, 0.0f, _1649));
      _1761 = _281;
      _1762 = _311;
      _1763 = _312;
      _1764 = _313;
      _1765 = 0.0f;
      _1766 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1762), float(_1763), float(_1764));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1762 = half(_rndx_fscColor.x);
      _1763 = half(_rndx_fscColor.y);
      _1764 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1767 = _1653 & -2;
    _1768 = (_1767 == 66);
    _1769 = (_1653 == 52);
    _1770 = or(_1769, _1768);
    _1771 = -0.0f - _1081;
    _1772 = -0.0f - _1082;
    _1773 = -0.0f - _1083;
    _1774 = dot(float3(_1771, _1772, _1773), float3(_735, _736, _737));
    if (_1770) {
      _1778 = abs(_1774);
    } else {
      _1778 = _1774;
    }
    _1779 = saturate(_1778);  // [sem: _1778_sat]
    _1780 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1781 = (_1780 == 0);
    if (_1781) {
      bool __defer_1782_1798 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1782_1798 = true;
        } else {
          _1801 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_211 == 14) {
              __defer_1782_1798 = true;
            } else {
              _1801 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1782_1798 = true;
            } else {
              _1801 = true;
            }
          }
        } else {
          __defer_1782_1798 = true;
        }
      }
      if (__defer_1782_1798) {
        _1801 = (_120 == 98);
      }
    } else {
      _1801 = true;
    }
    [branch]
    if (_1731) {
      _1810 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1810 = _115.x;
    }
    _1812 = _projToPrevProj[0].x;
    _1813 = _projToPrevProj[1].x;
    _1814 = _projToPrevProj[3].x;
    _1816 = _projToPrevProj[0].y;
    _1817 = _projToPrevProj[1].y;
    _1818 = _projToPrevProj[3].y;
    _1820 = _projToPrevProj[0].z;
    _1821 = _projToPrevProj[1].z;
    _1822 = _projToPrevProj[3].z;
    _1824 = _projToPrevProj[0].w;
    _1825 = _projToPrevProj[1].w;
    _1826 = _projToPrevProj[3].w;
    _1838 = mad(_1822, _1810, mad(_1818, _1039, (_1814 * _1037))) + _1826;
    if (_1801) {
      _1845 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1851 = (_1845.x * 2.0f);
      _1852 = (_1845.y * 2.0f);
    } else {
      _1851 = (((mad(_1820, _1810, mad(_1816, _1039, (_1812 * _1037))) + _1824) / _1838) - _1037);
      _1852 = (((mad(_1821, _1810, mad(_1817, _1039, (_1813 * _1037))) + _1825) / _1838) - _1039);
    }
    _1854 = _556 / max(1e-07f, _1810);
    _1855 = _1851 * 0.5f;
    _1856 = _1852 * 0.5f;
    _1857 = _1855 + _112;
    _1858 = _113 - _1856;
    _1866 = select(or(or((_1857 < 0.0f), (_1857 > 1.0f)), or((_1858 < 0.0f), (_1858 > 1.0f))), 1.0f, 0.0f);
    _1868 = _bufferSizeAndInvSize.x;
    _1869 = _bufferSizeAndInvSize.y;
    _1872 = (_1868 * _1857) + -0.5f;
    _1873 = (_1869 * _1858) + -0.5f;
    _1876 = (int)(floor(_1872));
    _1877 = (int)(floor(_1873));
    _1878 = (float)((int)(_1876));
    _1879 = (float)((int)(_1877));
    _1882 = _bufferSizeAndInvSize.z;
    _1883 = _bufferSizeAndInvSize.w;
    _1884 = (_1878 + 0.5f) * _1882;
    _1885 = (_1879 + 0.5f) * _1883;
    _1887 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1884, _1885));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1910 = mad(((uint)((uint)(_1887.w)) >> 24), 16777216, mad(((uint)((uint)(_1887.z)) >> 24), 65536, mad(((uint)((uint)(_1887.y)) >> 24), 256, ((uint)((uint)(_1887.x)) >> 24))));
    if (_1781) {
      bool __defer_1911_1929 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1911_1929 = true;
        } else {
          _1940 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_211 == 14) {
              __defer_1911_1929 = true;
            } else {
              _1940 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1911_1929 = true;
            } else {
              _1940 = 0.0f;
            }
          }
        } else {
          __defer_1911_1929 = true;
        }
      }
      if (__defer_1911_1929) {
        _1931 = _diffViewPosAccurate.x;
        _1932 = _diffViewPosAccurate.y;
        _1933 = _diffViewPosAccurate.z;
        _1935 = _viewDir.x;
        _1936 = _viewDir.y;
        _1937 = _viewDir.z;
        _1940 = dot(float3(_1935, _1936, _1937), float3(_1931, _1932, _1933));
      }
    } else {
      _1940 = 0.0f;
    }
    _1946 = _screenPercentage.x;
    _1947 = _screenPercentage.y;
    _1948 = _1946 * 2.0f;
    _1949 = _1948 * abs(_112 + -0.5f);
    _1950 = _1947 * 2.0f;
    _1951 = _1950 * abs(_113 + -0.5f);
    _1955 = sqrt(dot(float2(_1949, _1951), float2(_1949, _1951)) + 1.0f) * _1854;
    _1972 = _1948 * abs(_1857 + -0.5f);
    _1973 = _1950 * abs(_1858 + -0.5f);
    _1976 = sqrt(dot(float2(_1972, _1973), float2(_1972, _1973)) + 1.0f);
    _1991 = or(_642, ((uint)((int)(_1653) + (int)(-97)) < (uint)2));
    _1993 = _1854 * _1854;
    _1995 = (_1993 * select(_1991, 0.5f, 0.2f)) + 1.0f;
    _1999 = ((uint)((int)(_1653) + (int)(-51)) < (uint)17);
    if (_1999) {
      _2002 = _diffViewPosAccurate.x;
      _2003 = _diffViewPosAccurate.y;
      _2004 = _diffViewPosAccurate.z;
      _2018 = (1000.0f - (saturate((float)((bool)((sqrt(((_2002 * _2002) + (_2003 * _2003)) + (_2004 * _2004)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2018 = 50.0f;
    }
    _2024 = select(_1999, 0.0f, ((_577 * 0.1f) * max(0.0f, (_1854 + -1.0f))));
    _2029 = max(0.0f, (abs(_1955 - (_1976 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1887.x & 16777215)))) * 5.960465e-08f))) - _1940))) - _2024));
    _2030 = max(0.0f, (abs(_1955 - (_1976 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1887.y & 16777215)))) * 5.960465e-08f))) - _1940))) - _2024));
    _2031 = max(0.0f, (abs(_1955 - (_1976 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1887.z & 16777215)))) * 5.960465e-08f))) - _1940))) - _2024));
    _2032 = max(0.0f, (abs(_1955 - (_1976 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1887.w & 16777215)))) * 5.960465e-08f))) - _1940))) - _2024));
    _2033 = _2029 * _2029;
    _2034 = _2030 * _2030;
    _2035 = _2031 * _2031;
    _2036 = _2032 * _2032;
    _2038 = (-1.442695f / ((_1993 * 0.1f) + 1.0f)) * select(_1991, 0.2f, _2018);
    _2051 = select((_2033 > _1995), 0.0f, exp2(_2038 * _2033));
    _2052 = select((_2034 > _1995), 0.0f, exp2(_2034 * _2038));
    _2053 = select((_2035 > _1995), 0.0f, exp2(_2035 * _2038));
    _2054 = select((_2036 > _1995), 0.0f, exp2(_2036 * _2038));
    if (!_1731) {
      _2056 = _1910 & 127;
      _2057 = _1910 & 32512;
      _2058 = _1910 & 8323072;
      _2059 = _1910 & 2130706432;
      _2081 = ((uint)((int)(_2056) + (int)(-51)) < (uint)17);
      _2083 = ((uint)((uint)(_1910)) >> 8) & 127;
      _2085 = ((uint)((int)(_2083) + (int)(-51)) < (uint)17);
      _2087 = ((uint)((uint)(_1910)) >> 16) & 127;
      _2089 = ((uint)((int)(_2087) + (int)(-51)) < (uint)17);
      _2091 = ((uint)((uint)(_1910)) >> 24) & 127;
      _2093 = ((uint)((int)(_2091) + (int)(-51)) < (uint)17);
      _2106 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _2108 = or((_1780 != 0), _2106);
      _2117 = (_1653 == 6);
      _2139 = ((uint)((int)(_1653) + (int)(-105)) < (uint)3);
      _2197 = (_2051 * ((float)((bool)(and(or(_679, and((_2056 != 52), ((_1910 & 126) != 66))), (!or((_2108 ^ or(((_1910 & 128) != 0), _2081)), or((_2117 ^ (_2056 == 6)), or((_2106 ^ _2081), (_2139 ^ or((_2056 == 107), ((uint)((int)(_2056) + (int)(-105)) < (uint)2))))))))))));
      _2198 = (_2052 * ((float)((bool)(and(or(_679, and((_2057 != 13312), ((_1910 & 32256) != 16896))), (!or((_2108 ^ or(((_1910 & 32768) != 0), _2085)), or((_2117 ^ (_2057 == 1536)), or((_2106 ^ _2085), (_2139 ^ or(((_1910 & 32000) == 26880), (_2057 == 27136))))))))))));
      _2199 = (_2053 * ((float)((bool)(and(or(_679, and((_2058 != 3407872), ((_1910 & 8257536) != 4325376))), (!or((_2108 ^ or(((_1910 & 8388608) != 0), _2089)), or((_2117 ^ (_2058 == 393216)), or((_2106 ^ _2089), (_2139 ^ or(((_1910 & 8192000) == 6881280), (_2058 == 6946816))))))))))));
      _2200 = (_2054 * ((float)((bool)(and(or(_679, and((_2059 != 872415232), ((_1910 & 2113929216) != 1107296256))), (!or((_2108 ^ or(((int)_1910 < (int)0), _2093)), or((_2117 ^ (_2059 == 100663296)), or((_2106 ^ _2093), (_2139 ^ or(((_1910 & 2097152000) == 1761607680), (_2059 == 1778384896))))))))))));
      _2201 = ((int)(uint)((int)(or(or((_2059 == 671088640), ((uint)((int)(_2091) + (int)(-12)) < (uint)9)), or(or((_2058 == 2621440), ((uint)((int)(_2087) + (int)(-12)) < (uint)9)), or(or((_2056 == 40), ((uint)((int)(_2056) + (int)(-12)) < (uint)9)), or((_2057 == 10240), ((uint)((int)(_2083) + (int)(-12)) < (uint)9))))))));
    } else {
      _2197 = _2051;
      _2198 = _2052;
      _2199 = _2053;
      _2200 = _2054;
      _2201 = 0;
    }
    _2203 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1884, _1885));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2222 = min(1.0f, ((((float)((uint)((uint)(_2203.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2223 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2224 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2226 = rsqrt(dot(float3(_2222, _2223, _2224), float3(_2222, _2223, _2224)));  // [sem: invLength]
    _2231 = saturate(dot(float3(_735, _736, _737), float3((_2226 * _2222), (_2226 * _2223), (_2226 * _2224))));  // [sem: expr_sat]
    _2246 = min(1.0f, ((((float)((uint)((uint)(_2203.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2247 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2248 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2250 = rsqrt(dot(float3(_2246, _2247, _2248), float3(_2246, _2247, _2248)));  // [sem: invLength]
    _2255 = saturate(dot(float3(_735, _736, _737), float3((_2250 * _2246), (_2250 * _2247), (_2250 * _2248))));  // [sem: expr_sat]
    _2270 = min(1.0f, ((((float)((uint)((uint)(_2203.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2271 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2272 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2274 = rsqrt(dot(float3(_2270, _2271, _2272), float3(_2270, _2271, _2272)));  // [sem: invLength]
    _2279 = saturate(dot(float3(_735, _736, _737), float3((_2274 * _2270), (_2274 * _2271), (_2274 * _2272))));  // [sem: expr_sat]
    _2294 = min(1.0f, ((((float)((uint)((uint)(_2203.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2295 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2296 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2203.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2298 = rsqrt(dot(float3(_2294, _2295, _2296), float3(_2294, _2295, _2296)));  // [sem: invLength]
    _2303 = saturate(dot(float3(_735, _736, _737), float3((_2298 * _2294), (_2298 * _2295), (_2298 * _2296))));  // [sem: expr_sat]
    _2306 = select(or(_1769, or(_1768, _1991)), 0.01f, 1.0f);
    _2323 = _1872 - _1878;
    _2324 = _1873 - _1879;
    _2325 = 1.0f - _2323;
    _2326 = 1.0f - _2324;
    _2331 = (_2325 * _2324) * _2197;
    _2333 = (_2324 * _2323) * _2198;
    _2335 = (_2326 * _2323) * _2199;
    _2337 = (_2326 * _2325) * _2200;
    _2339 = saturate(select(_1731, 1.0f, (pow(_2279, _2306))) * _2331);  // [sem: expr_sat]
    _2340 = saturate(select(_1731, 1.0f, (pow(_2303, _2306))) * _2333);  // [sem: expr_sat]
    _2341 = saturate(select(_1731, 1.0f, (pow(_2255, _2306))) * _2335);  // [sem: expr_sat]
    _2342 = saturate(select(_1731, 1.0f, (pow(_2231, _2306))) * _2337);  // [sem: expr_sat]
    _2345 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2346 = WaveReadLaneFirst(_2345);
    [branch]
    if (!(_2346 == 0)) {
      _2354 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _2356 = (uint)((uint)(_2354)) >> 2;
      if (!(_2354 == 0)) {
        _2364 = max((saturate(dot(float3(_1666, _1667, _1668), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1866);
        _2365 = _2356;
      } else {
        _2364 = _1866;
        _2365 = _2356;
      }
    } else {
      _2364 = _1866;
      _2365 = 0;
    }
    _2367 = _temporalReprojectionParams.w;
    _2369 = _environmentLightingHistory[1].w;
    _2372 = _renderParams.y;
    _2375 = saturate(max(_2364, ((_2369 + _2367) + _2372)));  // [sem: expr_sat]
    _2376 = (uint)((uint)(_1877)) + (uint)(1);
    _2378 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1876, _2376, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2383 = (uint)((uint)(_1876)) + (uint)(1);
    _2384 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2383, _2376, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2389 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2383, _1877, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2394 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1876, _1877, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2399 = dot(float4(_2339, _2340, _2341, _2342), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2408 = saturate(dot(float4(_2339, _2340, _2341, _2342), float4(float(_2378.w), float(_2384.w), float(_2389.w), float(_2394.w))) * (1.0f / max(1.0f, _2399)));
    _2413 = sqrt((_1852 * _1852) + (_1851 * _1851)) * 50.0f;
    if (_1999) {
      _2422 = saturate(1.0f - _2413);  // [sem: expr_sat]
    } else {
      _2422 = (1.0f - (saturate(_2413) * 0.5f));  // [sem: expr_sat]
    }
    _2424 = _bufferSizeAndInvSize.w;
    _2426 = max(1.0f, (_2424 * 2160.0f));
    _2429 = min(31.0f, ((_2422 * 15.0f) * _2426));
    _2430 = (_1653 == 29);
    if (_2430) {
      _2434 = min(2.0f, _2429);
    } else {
      _2434 = _2429;
    }
    _2435 = (_1653 == 24);
    _2436 = select(_2435, 1.0f, _2408);
    _2439 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2444 = saturate(_2439.w);  // [sem: expr_sat]
    _2447 = 1.0f / max(1e-06f, _2399);
    _2449 = _2447 * _2339;
    _2450 = _2447 * _2340;
    _2451 = _2447 * _2341;
    _2452 = _2447 * _2342;
    if (!((_2447 * _2399) == 0.0f)) {
      _2462 = _renderParams.z;
      _2467 = saturate(saturate(max(_2375, (1.0f / ((saturate((_2436 * _2436) * 4.0f) * _2434) + 1.0f))) + _2462));  // [sem: expr_sat]
    } else {
      _2467 = 1.0f;  // [sem: expr_sat]
    }
    _2508 = _exposure4.x;
    _2509 = 1.0f / _2508;
    _2510 = _exposure4.y;
    _2526 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2452 * float(_2394.x)) + ((_2451 * float(_2389.x)) + ((_2449 * float(_2378.x)) + (_2450 * float(_2384.x))))))) * _2510)))));
    _2527 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2452 * float(_2394.y)) + ((_2451 * float(_2389.y)) + ((_2449 * float(_2378.y)) + (_2450 * float(_2384.y))))))) * _2510)))));
    _2528 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2452 * float(_2394.z)) + ((_2451 * float(_2389.z)) + ((_2449 * float(_2378.z)) + (_2450 * float(_2384.z))))))) * _2510)))));
    bool __defer_2466_2558 = false;
    bool __defer_2466_2553 = false;
    if (_2372 == 0.0f) {
      if (_1768) {
        _2559 = _2526;
        _2560 = _2527;
        _2561 = _2528;
        _2562 = _2467;
        __defer_2466_2558 = true;
      } else {
        if (!_1769) {
          _2533 = dot(float3(_2526, _2527, _2528), float3(0.212671f, 0.71516f, 0.072169f));
          _2549 = ((min(_2533, _2439.y) / max(1e-06f, _2533)) * _2444) + saturate(1.0f - _2444);
          _2554 = saturate(((_2444 * 0.5f) * saturate(((_2439.x - _2533) * 2.0f) / max(1e-06f, _2439.x))) + _2467);  // [sem: expr_sat]
          _2555 = (_2549 * _2526);
          _2556 = (_2549 * _2527);
          _2557 = (_2549 * _2528);
        } else {
          _2554 = _2467;  // [sem: expr_sat]
          _2555 = _2526;
          _2556 = _2527;
          _2557 = _2528;
        }
        __defer_2466_2553 = true;
      }
    } else {
      _2554 = _2467;  // [sem: expr_sat]
      _2555 = _2526;
      _2556 = _2527;
      _2557 = _2528;
      __defer_2466_2553 = true;
    }
    if (__defer_2466_2553) {
      if (!_2435) {
        _2559 = _2555;
        _2560 = _2556;
        _2561 = _2557;
        _2562 = _2554;
        __defer_2466_2558 = true;
      } else {
        _2566 = _2555;
        _2567 = _2556;
        _2568 = _2557;
        _2569 = _2554;
        _2570 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2466_2558) {
      _2566 = _2559;
      _2567 = _2560;
      _2568 = _2561;
      _2569 = _2562;
      _2570 = saturate(_2408 + 0.0625f);  // [sem: expr_sat]
    }
    _2577 = (_2569 * (_1666 - _2566)) + _2566;
    _2578 = (_2569 * (_1667 - _2567)) + _2567;
    _2579 = (_2569 * (_1668 - _2568)) + _2568;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2577)), (half)(half(_2578)), (half)(half(_2579)), (half)(half(_2570)));
    _2587 = float(_1762);
    _2588 = float(_1763);
    _2589 = float(_1764);
    if ((_1653 & -5) == 51) {
      _2596 = saturate(((_2588 + _2587) + _2589) * 1.2f);  // [sem: expr_sat]
    } else {
      _2596 = 1.0f;  // [sem: expr_sat]
    }
    _2597 = float(_1760);
    _2603 = (0.7f / min(max(max(max(_2587, _2588), _2589), 0.01f), 0.7f)) * _2596;
    _2613 = (((_2603 * _2587) + -0.04f) * _2597) + 0.04f;
    _2614 = (((_2603 * _2588) + -0.04f) * _2597) + 0.04f;
    _2615 = (((_2603 * _2589) + -0.04f) * _2597) + 0.04f;
    _2616 = select(_1731, 1.0f, ((((float(_1677.y) * _935) + (float(_1670.y) * _934)) + (float(_1686.y) * _936)) + (float(_1695.y) * _937)));
    if (!_1731) {
      _2621 = saturate(1.0f - _1702);  // [sem: expr_sat]
    } else {
      _2621 = 1.0f;  // [sem: expr_sat]
    }
    _2627 = or((_1653 == 98), or((_1653 == 108), (_1767 == 96)));
    if (!_2627) {
      bool __branch_chain_2628;
      if ((uint)((int)(_1653) + (int)(-105)) < (uint)2) {
        _2635 = _188;
        __branch_chain_2628 = true;
      } else {
        if (!((uint)((int)(_1653) + (int)(-11)) < (uint)9)) {
          _2635 = false;
          __branch_chain_2628 = true;
        } else {
          _2678 = 0.0h;
          _2679 = _1653;
          _2680 = 0.0f;
          _2681 = 0.0f;
          _2682 = 0.0f;
          __branch_chain_2628 = false;
        }
      }
      if (__branch_chain_2628) {
        _2637 = or((_1653 == 107), _2635);
        _2640 = select(_2637, 0.0f, _1760);
        if (or(_2637, (!_1725))) {
          bool __defer_2641_2660 = false;
          if (!(_1653 == 33)) {
            if (_1653 == 53) {
              if (!((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2641_2660 = true;
              } else {
                _2678 = _2640;
                _2679 = 51;
                _2680 = 0.0f;
                _2681 = 0.0f;
                _2682 = 0.0f;
              }
            } else {
              if (_1653 == 54) {
                _2678 = _2640;
                _2679 = select(((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2680 = 0.0f;
                _2681 = 0.0f;
                _2682 = 0.0f;
              } else {
                _2678 = _2640;
                _2679 = _1653;
                _2680 = 0.0f;
                _2681 = 0.0f;
                _2682 = 0.0f;
              }
            }
          } else {
            __defer_2641_2660 = true;
          }
          if (__defer_2641_2660) {
            _2663 = (uint)((_1105 * 255.0f) + 0.5f);
            _2665 = ((uint)((uint)(_2663)) >> 5) & 7;
            if (!(_2665 == 0)) {
              _2672 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2665) + (int)(1)))];
              _2673 = _2672.x;
              _2674 = _2672.y;
              _2678 = _2640;
              _2679 = _1653;
              _2680 = min((1.0f - _2674), _2673);
              _2681 = (((float)((uint)((uint)(_2663 & 31)))) * 0.032258064f);
              _2682 = _2673;
            } else {
              _2678 = _2640;
              _2679 = _1653;
              _2680 = 0.0f;
              _2681 = 0.0f;
              _2682 = 0.0f;
            }
          }
        } else {
          _2678 = 0.0h;
          _2679 = 65;
          _2680 = 0.0f;
          _2681 = 0.0f;
          _2682 = 0.0f;
        }
      }
    } else {
      _2678 = 0.0h;
      _2679 = _1653;
      _2680 = 0.0f;
      _2681 = 0.0f;
      _2682 = 0.0f;
    }
    _2683 = float(_1761);
    _2684 = max(0.1f, _2683);
    _2688 = (_1078 * _1078) + (_1076 * _1076);
    _2691 = sqrt(_2688 + (_1077 * _1077)) * 2.0f;
    [branch]
    if (_1761 < 0.099975586h) {
      _2700 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2700 = min(1000.0f, _2691);
    }
    _2703 = _nearFarProj.x;
    _2704 = _2703 / (_2700 + _124);
    _2706 = _projToPrevProj[0].x;
    _2707 = _projToPrevProj[1].x;
    _2708 = _projToPrevProj[3].x;
    _2710 = _projToPrevProj[0].y;
    _2711 = _projToPrevProj[1].y;
    _2712 = _projToPrevProj[3].y;
    _2714 = _projToPrevProj[0].z;
    _2715 = _projToPrevProj[1].z;
    _2716 = _projToPrevProj[3].z;
    _2718 = _projToPrevProj[0].w;
    _2719 = _projToPrevProj[1].w;
    _2720 = _projToPrevProj[3].w;
    _2722 = mad(_2710, _1039, (_2706 * _1037));
    _2726 = mad(_2711, _1039, (_2707 * _1037));
    _2730 = mad(_2712, _1039, (_2708 * _1037));
    _2732 = mad(_2716, _2704, _2730) + _2720;
    _2740 = mad(_2716, _115.x, _2730) + _2720;
    _2741 = (mad(_2714, _115.x, _2722) + _2718) / _2740;
    _2742 = (mad(_2715, _115.x, _2726) + _2719) / _2740;
    _2743 = _2741 - _1037;
    _2744 = _2742 - _1039;
    _2745 = ((mad(_2714, _2704, _2722) + _2718) / _2732) - _2741;
    _2746 = ((mad(_2715, _2704, _2726) + _2719) / _2732) - _2742;
    _2753 = _renderParams.y;
    _2755 = _2679 & -2;
    _2758 = (_2679 == 29);
    _2760 = select(or(_2758, or((_2755 == 24), (_2753 > 0.0f))), 1.0f, _2616);
    _2761 = _2760 * ((((_998.x * _935) + (_991.x * _934)) + (_1008.x * _936)) + (_1018.x * _937));
    _2762 = _2760 * ((((_998.y * _935) + (_991.y * _934)) + (_1008.y * _936)) + (_1018.y * _937));
    _2763 = _2760 * ((((_998.z * _935) + (_991.z * _934)) + (_1008.z * _936)) + (_1018.z * _937));
    _2764 = float(_2678);
    _2766 = _cavityParams.y;
    _2769 = min(max((_2766 + -1.0f), 0.0f), 2.0f);
    _2795 = saturate(saturate(1.0f - (((_2764 * _124) / max(0.001f, _1779)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2769 * 0.075f)) + max(0.02f, _2683)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2764) * 0.75f)));
    if (_2679 == 64) {
      _2804 = ((saturate(_124 * 0.25f) * (_2795 + -0.39990234f)) + 0.39990234f);
    } else {
      _2804 = _2795;
    }
    _2806 = (_2769 * 16.0f) + 16.0f;
    _2812 = select((_2769 > 1.0f), 0.0f, saturate((1.0f / _2806) * (_124 - _2806)));
    if (_2679 == 105) {
      _2823 = 1.0f;
      _2827 = select((_2679 == 65), 0.0f, _2823);
    } else {
      if (!((uint)(_2679 & 24) > (uint)23)) {
        _2823 = select((_2679 == 107), 1.0f, ((_2812 + _2804) - (_2812 * _2804)));
        _2827 = select((_2679 == 65), 0.0f, _2823);
      } else {
        _2827 = 0.0f;
      }
    }
    _2829 = _lightingParams.y;
    _2833 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    _2837 = saturate(1.0f - (select((_2829 == 0.0f), 0.0f, _2827) * _2833)) * saturate(sqrt((_2746 * _2746) + (_2745 * _2745)));
    bool __defer_2826_2848 = false;
    if ((uint)_2679 > (uint)50) {
      if ((uint)_2679 < (uint)68) {
        if (or((_2679 == 52), (_2755 == 66))) {
          __defer_2826_2848 = true;
        } else {
          _2851 = _2684;
        }
      } else {
        _2851 = _2684;
      }
    } else {
      if (_2755 == 66) {
        __defer_2826_2848 = true;
      } else {
        _2851 = _2684;
      }
    }
    if (__defer_2826_2848) {
      _2851 = max(0.9f, _2684);
    }
    _2852 = _2851 * _2851;
    _2853 = _2852 * _2852;
    _2866 = (((_2853 * _2279) - _2279) * _2279) + 1.0f;
    _2867 = (((_2853 * _2303) - _2303) * _2303) + 1.0f;
    _2868 = (((_2853 * _2255) - _2255) * _2255) + 1.0f;
    _2869 = (((_2853 * _2231) - _2231) * _2231) + 1.0f;
    _2886 = select(_2758, 1.0f, saturate((_2853 / (_2866 * _2866)) * _2279));
    _2887 = select(_2758, 1.0f, saturate((_2853 / (_2867 * _2867)) * _2303));
    _2888 = select(_2758, 1.0f, saturate((_2853 / (_2868 * _2868)) * _2255));
    _2889 = select(_2758, 1.0f, saturate((_2853 / (_2869 * _2869)) * _2231));
    _2909 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2383, _2376, 0))).x) * saturate(_2333)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1876, _2376, 0))).x) * saturate(_2331))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2383, _1877, 0))).x) * saturate(_2335))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1876, _1877, 0))).x) * saturate(_2337));
    _2918 = 1.0f - _1779;
    _2925 = exp2(log2(saturate(max(((1.0f - _2684) * 0.75f), _2918))) * 0.1f);
    _2927 = (_2684 * _2684) + 1.001f;
    _2943 = select(_2758, 1.0f, saturate((_2426 * _2426) * exp2(((((_2837 * 40.0f) * ((_2925 + _2927) / (_2927 - _2925))) + 1.0f) * 0.5f) * log2(saturate(_2684 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2679)) + (uint)(-12))) < (uint)9), or((_2201 != 0), (_2679 == 40)))) {
      _2957 = ((saturate(_124 * 0.005f) * (_2943 + -1.0f)) + 1.0f);
      _2958 = false;
      _2959 = max(0.25f, _2909);
    } else {
      _2957 = _2943;
      _2958 = true;
      _2959 = _2909;
    }
    _2960 = _1851 - _2743;
    _2961 = _1852 - _2744;
    _2963 = ((uint)((int)((uint)((uint)(_2679)) + (uint)(-51))) < (uint)17);
    if (or(_2963, and(_1801, _2958))) {
      _2976 = (31.0f - (saturate(sqrt((_2961 * _2961) + (_2960 * _2960)) * 200.0f) * 24.0f));
    } else {
      _2976 = 63.0f;
    }
    _2981 = (_2684 * 3.0f) * saturate(1.0f - (_2837 * 20.0f));
    if (_2963) {
      _2985 = max(3.0f, _2981);
    } else {
      _2985 = _2981;
    }
    _2995 = _renderParams.z;
    if (_2995 > 0.0f) {
      _3002 = saturate((_2837 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _3002 = 0.0f;  // [sem: expr_sat]
    }
    _3003 = max(max(saturate(_2375), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2985, ((_2959 * _2957) * _2976)) + 1.0f)))))), _3002);
    _3004 = _2679 & 24;
    _3005 = (_3004 == 24);
    [branch]
    if (_3005) {
      _3012 = _bufferSizeAndInvSize.x;
      _3013 = _bufferSizeAndInvSize.y;
      _3016 = (_3012 * ((_2743 * 0.5f) + _112)) + -0.5f;
      _3017 = (_3013 * (_113 - (_2744 * 0.5f))) + -0.5f;
      _3020 = (int)(floor(_3016));
      _3021 = (int)(floor(_3017));
      _3022 = (float)((int)(_3020));
      _3023 = (float)((int)(_3021));
      _3024 = _3016 - _3022;
      _3025 = _3017 - _3023;
      _3026 = 1.0f - _3024;
      _3027 = 1.0f - _3025;
      _3028 = _3027 * _3026;
      _3029 = _3027 * _3024;
      _3030 = _3026 * _3025;
      _3031 = _3025 * _3024;
      [branch]
      if (_2758) {
        _3034 = _bufferSizeAndInvSize.w;
        _3037 = _bufferSizeAndInvSize.z;
        _3053 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3022 + 0.5f) * _3037), ((_3023 + 0.5f) * _3034)));
        _3060 = mad(_3053.w, 16777216, mad(_3053.z, 65536, mad(_3053.y, 256, _3053.x)));
        _3089 = saturate(((float)((bool)(and(((uint)(_3060 & 24) > (uint)23), ((_3060 & 127) != 24))))) * saturate((_2886 * _2197) * _3030));
        _3090 = saturate(((float)((bool)(and(((uint)(_3060 & 6144) > (uint)5888), ((_3060 & 32512) != 6144))))) * saturate((_2887 * _2198) * _3031));
        _3091 = saturate(((float)((bool)(and(((uint)(_3060 & 1572864) > (uint)1507328), ((_3060 & 8323072) != 1572864))))) * saturate((_2888 * _2199) * _3029));
        _3092 = saturate(((float)((bool)(and(((uint)(_3060 & 402653184) > (uint)385875968), ((_3060 & 2130706432) != 402653184))))) * saturate((_2889 * _2200) * _3028));
        _3116 = max(saturate(min(max(((_1766 / ((_645 * 0.005f) + 1.0f)) + (_2837 * 500.0f)), 0.03125f), 0.5f) + _3003), saturate(1.0f - dot(float4(_3089, _3090, _3091, _3092), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3117 = _3020;
        _3118 = _3021;
        _3119 = _3089;  // [sem: expr_sat]
        _3120 = _3090;  // [sem: expr_sat]
        _3121 = _3091;  // [sem: expr_sat]
        _3122 = _3092;  // [sem: expr_sat]
      } else {
        _3116 = (saturate((sqrt((_2744 * _2744) + (_2743 * _2743)) * 50.0f) + 0.125f) * 0.875f);
        _3117 = _3020;
        _3118 = _3021;
        _3119 = _3030;  // [sem: expr_sat]
        _3120 = _3031;  // [sem: expr_sat]
        _3121 = _3029;  // [sem: expr_sat]
        _3122 = _3028;  // [sem: expr_sat]
      }
    } else {
      _3116 = _3003;
      _3117 = _1876;
      _3118 = _1877;
      _3119 = saturate(_2886 * _2331);  // [sem: expr_sat]
      _3120 = saturate(_2887 * _2333);  // [sem: expr_sat]
      _3121 = saturate(_2888 * _2335);  // [sem: expr_sat]
      _3122 = saturate(_2889 * _2337);  // [sem: expr_sat]
    }
    _3123 = (uint)((uint)(_3118)) + (uint)(1);
    _3125 = __3__36__0__0__g_specularResultPrev.Load(int3(_3117, _3123, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3138 = ((float)((bool)(!(_3005 ^ ((half)(_3125.w) < 0.0h))))) * _3119;
    _3144 = (uint)((uint)(_3117)) + (uint)(1);
    _3145 = __3__36__0__0__g_specularResultPrev.Load(int3(_3144, _3123, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3158 = ((float)((bool)(!(_3005 ^ ((half)(_3145.w) < 0.0h))))) * _3120;
    _3168 = __3__36__0__0__g_specularResultPrev.Load(int3(_3144, _3118, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3181 = ((float)((bool)(!(_3005 ^ ((half)(_3168.w) < 0.0h))))) * _3121;
    _3191 = __3__36__0__0__g_specularResultPrev.Load(int3(_3117, _3118, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3204 = ((float)((bool)(!(_3005 ^ ((half)(_3191.w) < 0.0h))))) * _3122;
    _3222 = -0.0f - min(0.0f, (-0.0f - ((((_3138 * float(_3125.x)) + (_3158 * float(_3145.x))) + (_3181 * float(_3168.x))) + (_3204 * float(_3191.x)))));
    _3223 = -0.0f - min(0.0f, (-0.0f - ((((_3138 * float(_3125.y)) + (_3158 * float(_3145.y))) + (_3181 * float(_3168.y))) + (_3204 * float(_3191.y)))));
    _3224 = -0.0f - min(0.0f, (-0.0f - ((((_3138 * float(_3125.z)) + (_3158 * float(_3145.z))) + (_3181 * float(_3168.z))) + (_3204 * float(_3191.z)))));
    _3233 = max(_3116, select(_2963, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2616) - _2621) * 2.0f))) * 0.25f)));
    if (_2753 == 0.0f) {
      if (and((_2679 != 52), and((_3004 != 24), (_2755 != 66)))) {
        _3242 = dot(float3(_3222, _3223, _3224), float3(0.212671f, 0.71516f, 0.072169f));
        _3243 = dot(float3(_2761, _2762, _2763), float3(0.212671f, 0.71516f, 0.072169f));
        _3245 = 1.0f / max(1e-06f, _3243);
        _3252 = ((min(_3242, _2439.z) / max(1e-09f, _3242)) * _2444) + saturate(1.0f - _2444);
        _3284 = max(max(max(_3233, ((_2444 * 0.5f) * saturate((((_2683 * 1000.0f) * _2837) * ((float(1.0h / ((half)(8.0h - ((half)(_1761 * 7.0h))))) * _2439.z) - _3242)) / max(1e-06f, _2439.z)))), (saturate(((_3242 - _3243) * _2837) * _3245) * 0.875f)), (saturate((_3242 - (_3243 * 4.0f)) * _3245) * 0.25f));
        _3285 = (_3252 * _3222);
        _3286 = (_3252 * _3223);
        _3287 = (_3252 * _3224);
      } else {
        _3284 = _3233;
        _3285 = _3222;
        _3286 = _3223;
        _3287 = _3224;
      }
    } else {
      _3284 = _3233;
      _3285 = _3222;
      _3286 = _3223;
      _3287 = _3224;
    }
    _3290 = _temporalReprojectionParams.w;
    _3292 = _environmentLightingHistory[1].w;
    _3299 = dot(float4(_3138, _3158, _3181, _3204), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3303 = (1.0f / max(((_2833 * 0.000999f) + 1e-06f), _3299)) * (1.0f - saturate(max(min(0.875f, _3284), (_3292 + _3290))));
    _3304 = _3303 * _2510;
    _3311 = saturate(1.0f - (_3303 * _3299));  // [sem: expr_sat]
    _3319 = (_3311 * max(0.001f, _2621)) - (_3303 * min(0.0f, (-0.0f - ((((_3138 * abs(float(_3125.w))) + (_3158 * abs(float(_3145.w)))) + (_3181 * abs(float(_3168.w)))) + (_3204 * abs(float(_3191.w)))))));
    _3329 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3304 * _3285) + (_3311 * _2761)))));
    _3330 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3304 * _3286) + (_3311 * _2762)))));
    _3331 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3304 * _3287) + (_3311 * _2763)))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3329)), (half)(half(_3330)), (half)(half(_3331)), (half)(half(select(_3005, (-0.0f - _3319), _3319))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2959 * 0.984375f) + 0.015625f);
    _3343 = select(_3005, 0.0f, _3319);
    _3348 = float(half(lerp(_3343, 1.0f, _2683)));
    _3349 = (_2755 == 64);
    _3351 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3349)) & _3351) == 0) {
      _3368 = saturate(exp2((_3348 * _3348) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3358 = _cavityParams.z;
      _3368 = select((_3358 > 0.0f), select(_189, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _3370 = _cavityParams.x;
    _3371 = (_3370 == 0.0f);
    _3372 = select(_3371, 1.0f, _3368);
    _3373 = float(_207);
    _3374 = float(_208);
    _3375 = float(_209);
    if (_3349) {
      _3381 = (_3372 * _2613);
      _3382 = (_3372 * _2614);
      _3383 = (_3372 * _2615);
    } else {
      _3381 = _2613;
      _3382 = _2614;
      _3383 = _2615;
    }
    _3385 = _2587 * 0.875f;
    _3386 = _2588 * 0.875f;
    _3387 = _2589 * 0.875f;
    bool __defer_3380_3501 = false;
    if (!(_2679 == 37)) {
      _3389 = (_2679 == 54);
      _3390 = select(_3389, _3385, _3381);
      _3391 = select(_3389, _3386, _3382);
      _3392 = select(_3389, _3387, _3383);
      if (or((_2679 == 52), (_2755 == 66))) {
        _3407 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1650, _1651, _1652), float3(_1081, _1082, _1083)))))), (1.0f - max(0.75f, (_3348 * 2.0f)))), 0.0f);
        _3413 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1779), (1.0f - _3348)), 0.0f);
        _3420 = ((_3413.x - _3407.x) * _1648) + _3407.x;
        _3421 = ((_3413.y - _3407.y) * _1648) + _3407.y;
        _3423 = (_3420 * 0.01f) + _3421;
        _3590 = _3420;
        _3591 = _3421;
        _3592 = _3423;
        _3593 = _3423;
        _3594 = _3423;
      } else {
        if ((uint)((int)((uint)((uint)(_2679)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3374) > 0.99f)) {
            _3431 = -0.0f - _3375;
            _3433 = rsqrt(dot(float3(_3431, 0.0f, _3373), float3(_3431, 0.0f, _3373)));  // [sem: invLength]
            _3437 = (_3433 * _3431);
            _3438 = (_3433 * _3373);
          } else {
            _3437 = 1.0f;
            _3438 = 0.0f;
          }
          _3440 = -0.0f - (_3374 * _3438);
          _3443 = (_3438 * _3373) - (_3437 * _3375);
          _3444 = _3437 * _3374;
          _3446 = rsqrt(dot(float3(_3440, _3443, _3444), float3(_3440, _3443, _3444)));  // [sem: invLength]
          _3451 = _viewPos.x;
          _3452 = _viewPos.y;
          _3453 = _viewPos.z;
          _3454 = _3451 + _1076;
          _3455 = _3452 + _1077;
          _3456 = _3453 + _1078;
          _3461 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3437, 0.0f, _3438), float3(_3454, _3455, _3456)), dot(float3((_3446 * _3440), (_3443 * _3446), (_3446 * _3444)), float3(_3454, _3455, _3456))), 0.0f);
          _3465 = _3461.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3466 = _3461.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3467 = _3461.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3469 = rsqrt(dot(float3(_3465, _3466, _3467), float3(_3465, _3466, _3467)));  // [sem: invLength]
          _3473 = (_3465 * _3469) + _735;
          _3474 = (_3466 * _3469) + _736;
          _3475 = (_3467 * _3469) + _737;
          _3477 = rsqrt(dot(float3(_3473, _3474, _3475), float3(_3473, _3474, _3475)));  // [sem: invLength]
          _3490 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1779), (1.0f - _3348)), 0.0f);
          _3497 = _3490.y + (exp2(log2(saturate(dot(float3(_1771, _1772, _1773), float3((_3473 * _3477), (_3474 * _3477), (_3475 * _3477))))) * 32.0f) * 2.5f);
          _3590 = _3490.x;
          _3591 = _3490.y;
          _3592 = (_3497 + (_3490.x * _3390));
          _3593 = (_3497 + (_3490.x * _3391));
          _3594 = (_3497 + (_3490.x * _3392));
        } else {
          _3502 = _3390;
          _3503 = _3391;
          _3504 = _3392;
          __defer_3380_3501 = true;
        }
      }
    } else {
      _3502 = _3385;
      _3503 = _3386;
      _3504 = _3387;
      __defer_3380_3501 = true;
    }
    if (__defer_3380_3501) {
      bool __defer_3501_3572 = false;
      if (_3349) {
        if (_2679 == 65) {
          _3573 = _3502;
          _3574 = _3503;
          _3575 = _3504;
          __defer_3501_3572 = true;
        } else {
          _3510 = min(0.99f, _1779);
          _3515 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3510, saturate(1.0f - (_3348 * 1.33f))), 0.0f);
          _3520 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3510, saturate(1.0f - (_3348 * 0.47998047f))), 0.0f);
          _3524 = (_3520.x + _3515.x) * 0.5f;
          _3526 = (_3520.y + _3515.y) * 0.5f;
          _3590 = _3524;
          _3591 = _3526;
          _3592 = ((_3524 * _3502) + _3526);
          _3593 = ((_3524 * _3503) + _3526);
          _3594 = ((_3524 * _3504) + _3526);
        }
      } else {
        if (or((_2679 == 33), (_2679 == 53))) {
          _3543 = max(dot(float3(_2587, _2588, _2589), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3547 = sqrt(_2587) - _3543;
          _3548 = sqrt(_2588) - _3543;
          _3549 = sqrt(_2589) - _3543;
          _3556 = saturate(1.0f - (pow(_1779, 4.0f)));  // [sem: expr_sat]
          _3573 = ((((_3547 * _2680) + _3543) + (_3556 * (_3547 * (_2682 - _2680)))) * _2681);
          _3574 = ((((_3548 * _2680) + _3543) + ((_3548 * (_2682 - _2680)) * _3556)) * _2681);
          _3575 = ((((_3549 * _2680) + _3543) + ((_3549 * (_2682 - _2680)) * _3556)) * _2681);
        } else {
          _3573 = _3502;
          _3574 = _3503;
          _3575 = _3504;
        }
        __defer_3501_3572 = true;
      }
      if (__defer_3501_3572) {
        _3580 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1779), (1.0f - _3348)), 0.0f);
        _3590 = _3580.x;
        _3591 = _3580.y;
        _3592 = ((_3580.x * _3573) + _3580.y);
        _3593 = ((_3580.x * _3574) + _3580.y);
        _3594 = ((_3580.x * _3575) + _3580.y);
      }
    }
    _3597 = select(or(_3349, _3005), 1.0f, _3372) * _2509;
    _3599 = (_3592 * _3329) * _3597;
    _3601 = (_3593 * _3330) * _3597;
    _3603 = (_3594 * _3331) * _3597;
    _3604 = _2577 * _2509;
    _3605 = _2578 * _2509;
    _3606 = _2579 * _2509;
    bool __defer_3589_3864 = false;
    if (or(_1999, _1731)) {
      _3865 = _1760;
      _3866 = _1761;
      _3867 = _1762;
      _3868 = _1763;
      _3869 = _1764;
      _3870 = _3343;
      __defer_3589_3864 = true;
    } else {
      if (!or((_1653 == 6), or((_1767 == 106), or(((uint)((int)(_1653) + (int)(-27)) < (uint)2), or((_1653 == 105), (_1653 == 26)))))) {
        if (!(_1653 == 7)) {
          _3627 = exp2(log2(_3343) * (saturate(_124 * 0.03125f) + 1.0f));
          _3629 = _viewPos.x;
          _3630 = _viewPos.y;
          _3631 = _viewPos.z;
          _3637 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_3621;
          if (or((_1653 == 15), or((_1767 == 12), ((_1653 & -4) == 16)))) {
            _3656 = false;
            _3657 = true;
            __branch_chain_3621 = true;
          } else {
            if (!((uint)_1653 > (uint)10)) {
              _3656 = true;
              _3657 = false;
              __branch_chain_3621 = true;
            } else {
              if ((uint)_1653 < (uint)20) {
                _3656 = false;
                _3657 = false;
                __branch_chain_3621 = true;
              } else {
                if (!(_1653 == 97)) {
                  _3656 = (_1653 != 107);
                  _3657 = false;
                  __branch_chain_3621 = true;
                } else {
                  _3854 = _2597;
                  _3855 = _2683;
                  _3856 = _2587;
                  _3857 = _2588;
                  _3858 = _2589;
                  __branch_chain_3621 = false;
                }
              }
            }
          }
          if (__branch_chain_3621) {
            if (_3637.w < 1.0f) {
              _3661 = _weatherCheckFlag;
              if ((_3661 & 5) == 5) {
                if (_3637.y < 1.0f) {
                  _3667 = (_1653 == 36);
                  if (!_3667) {
                    _3670 = _climateTextureSize.x;
                    _3671 = _climateTextureSize.y;
                    _3677 = _climateTextureOnePixelMeter.x;
                    _3678 = _climateTextureOnePixelMeter.y;
                    _3689 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3670) >> 1))) + ((_3629 + _1076) / _3677)) / ((float)((int)(_3670)))), (1.0f - ((((float)((int)((int)(_3671) >> 1))) + ((_3631 + _1078) / _3678)) / ((float)((int)(_3671)))))), 0.0f);
                    _3695 = _3689.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3696 = _3689.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3697 = _3689.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3698 = _3689.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3695 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3696 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3697 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3698 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3700 = _paramGlobalSand.x;
                  _3702 = _paramGlobalSand.y;
                  _3705 = 1.0f - saturate(((_3630 + _1077) - _3700) / _3702);
                  if (!(_3705 <= 0.0f)) {
                    _3708 = saturate(_3627);  // [sem: _3627_sat]
                    _3721 = ((_3696 * 0.33951f) + (_3695 * 0.61312f)) + (_3697 * 0.04737f);
                    _3722 = ((_3696 * 0.91636f) + (_3695 * 0.0702f)) + (_3697 * 0.01345f);
                    _3723 = ((_3696 * 0.10958f) + (_3695 * 0.02062f)) + (_3697 * 0.8698f);
                    _3728 = select(_3657, 1.0f, ((float)((bool)(saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3730 = _enableSandAO;
                    bool __defer_3707_3763 = false;
                    if (_3730 == 1) {
                      _3733 = 1.0f - _3637.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3667) {
                        _3764 = ((((_3733 * 10.0f) * _3698) * _3705) * _3708);
                        __defer_3707_3763 = true;
                      } else {
                        _3744 = saturate(_3698 + -0.5f);  // [sem: expr_sat]
                        _3767 = _3721;
                        _3768 = _3722;
                        _3769 = _3723;
                        _3770 = ((((_3744 * 2.0f) * max((_3728 * _3637.x), min((_3708 * ((_3637.x * 7.0f) + 3.0f)), (_3744 * 40.0f)))) + (((_3733 * 10.0f) * _3708) * saturate((0.5f - _3698) * 2.0f))) * _3705);
                      }
                    } else {
                      _3762 = ((_3705 * _3698) * _3637.x) * _3728;
                      if (_3667) {
                        _3764 = _3762;
                        __defer_3707_3763 = true;
                      } else {
                        _3767 = _3721;
                        _3768 = _3722;
                        _3769 = _3723;
                        _3770 = _3762;  // [sem: _3764_sat]
                      }
                    }
                    if (__defer_3707_3763) {
                      _3767 = _3721;
                      _3768 = _3722;
                      _3769 = _3723;
                      _3770 = saturate(_3764);  // [sem: _3764_sat]
                    }
                  } else {
                    _3767 = 0.0f;
                    _3768 = 0.0f;
                    _3769 = 0.0f;
                    _3770 = 0.0f;  // [sem: _3764_sat]
                  }
                  _3774 = ((1.0f - _3637.w) * (1.0f - _3637.y)) * _3770;
                  _3775 = (_3774 > 0.0001f);
                  if (_3775) {
                    if (_3657) {
                      _3778 = saturate(_3774);  // [sem: _3774_sat]
                      _3805 = (((sqrt(_3767 * _2587) - _2587) * _3778) + _2587);
                      _3806 = (((sqrt(_3768 * _2588) - _2588) * _3778) + _2588);
                      _3807 = (((sqrt(_3769 * _2589) - _2589) * _3778) + _2589);
                    } else {
                      _3805 = ((_3774 * (_3767 - _2587)) + _2587);
                      _3806 = ((_3774 * (_3768 - _2588)) + _2588);
                      _3807 = ((_3774 * (_3769 - _2589)) + _2589);
                    }
                  } else {
                    _3805 = _2587;
                    _3806 = _2588;
                    _3807 = _2589;
                  }
                  if (and(_3667, _3775)) {
                    if (_3657) {
                      _3822 = (((sqrt(_2683 * 0.25f) - _2683) * saturate(_3774)) + _2683);
                      _3823 = _3805;
                      _3824 = _3806;
                      _3825 = _3807;
                    } else {
                      _3822 = ((_3774 * (0.25f - _2683)) + _2683);
                      _3823 = _3805;
                      _3824 = _3806;
                      _3825 = _3807;
                    }
                  } else {
                    _3822 = _2683;
                    _3823 = _3805;
                    _3824 = _3806;
                    _3825 = _3807;
                  }
                } else {
                  _3822 = _2683;
                  _3823 = _2587;
                  _3824 = _2588;
                  _3825 = _2589;
                }
                _3826 = saturate(_3823);  // [sem: _3823_sat]
                _3827 = saturate(_3824);  // [sem: _3824_sat]
                _3828 = saturate(_3825);  // [sem: _3825_sat]
                _3833 = (_3822 * (1.0f - _3627)) + _3627;
                _3836 = ((_3822 - _3833) * _3637.y) + _3833;
                _3843 = (((_3627 * _3627) * _3637.z) * ((float)((bool)(_3656)))) * saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f)));
                _3844 = _3843 * -0.5f;
                _3854 = (_2597 - (_3627 * _2597));
                _3855 = (_3836 - (_3843 * _3836));
                _3856 = ((_3844 * _3826) + _3826);
                _3857 = ((_3844 * _3827) + _3827);
                _3858 = ((_3844 * _3828) + _3828);
              } else {
                _3854 = _2597;
                _3855 = _2683;
                _3856 = _2587;
                _3857 = _2588;
                _3858 = _2589;
              }
            } else {
              _3854 = _2597;
              _3855 = _2683;
              _3856 = _2587;
              _3857 = _2588;
              _3858 = _2589;
            }
          }
          _3865 = (half)(half(_3854));
          _3866 = (half)(half(_3855));
          _3867 = (half)(half(_3856));
          _3868 = (half)(half(_3857));
          _3869 = (half)(half(_3858));
          _3870 = _3627;
        } else {
          _3865 = _1760;
          _3866 = _1761;
          _3867 = _1762;
          _3868 = _1763;
          _3869 = _1764;
          _3870 = _3343;
        }
        __defer_3589_3864 = true;
      } else {
        _3876 = _3343;
        _3877 = _1762;
        _3878 = _1763;
        _3879 = _1764;
        _3880 = _1761;
        _3881 = _1760;
        _3882 = _3604;
        _3883 = _3605;
        _3884 = _3606;
        _3885 = 0.0f;
        _3886 = 0.0f;
        _3887 = 0.0f;
      }
    }
    if (__defer_3589_3864) {
      if (_1770) {
        _3876 = _3870;
        _3877 = _3867;
        _3878 = _3868;
        _3879 = _3869;
        _3880 = _3866;
        _3881 = _3865;
        _3882 = 0.0f;
        _3883 = 0.0f;
        _3884 = 0.0f;
        _3885 = (_3604 * _1657);
        _3886 = (_3605 * _1658);
        _3887 = (_3606 * _1659);
      } else {
        _3876 = _3870;
        _3877 = _3867;
        _3878 = _3868;
        _3879 = _3869;
        _3880 = _3866;
        _3881 = _3865;
        _3882 = _3604;
        _3883 = _3605;
        _3884 = _3606;
        _3885 = 0.0f;
        _3886 = 0.0f;
        _3887 = 0.0f;
      }
    }
    _3889 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3894 = float(_3889.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3895 = float(_3889.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3896 = float(_3889.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1731) {
      _3900 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3916 = min(1.0f, ((((float)((uint)((uint)(_3900.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3917 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3900.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3918 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3900.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3920 = rsqrt(dot(float3(_3916, _3917, _3918), float3(_3916, _3917, _3918)));  // [sem: invLength]
      _3928 = (half)(half(_3920 * _3916));
      _3929 = (half)(half(_3920 * _3917));
      _3930 = (half)(half(_3920 * _3918));
    } else {
      _3928 = _525;
      _3929 = _526;
      _3930 = _527;
    }
    _3932 = _sunDirection.y;
    _3933 = (_3932 > 0.0f);
    bool __branch_chain_3927;
    if (_3933) {
      __branch_chain_3927 = true;
    } else {
      _3936 = _moonDirection.y;
      if (_3932 > _3936) {
        __branch_chain_3927 = true;
      } else {
        __branch_chain_3927 = false;
      }
    }
    if (__branch_chain_3927) {
      _3939 = _sunDirection.x;
      _3940 = _sunDirection.z;
      _3945 = _3939;
      _3946 = _3932;
      _3947 = _3940;
    } else {
      _3942 = _moonDirection.x;
      _3943 = _moonDirection.z;
      _3945 = _3942;
      _3946 = _3936;
      _3947 = _3943;
    }
    bool __defer_3944_3952 = false;
    if (_3933) {
      __defer_3944_3952 = true;
    } else {
      _3950 = _moonDirection.y;
      if (_3932 > _3950) {
        __defer_3944_3952 = true;
      } else {
        _3988 = _precomputedAmbient7.w;
        _3990 = _underwaterLightExtinction;
        if (!(_3990 == 0.0f)) {
          _3994 = _atmosphereSeaBaseline;
          _3996 = _viewPos.y;
          _3997 = _underwaterExtinctionStartDepth;
          _4000 = _underwaterExtinctionEndDepth;
          _4005 = saturate(((_3994 - _3997) - _3996) / (_4000 - _3997));  // [sem: expr_sat]
        } else {
          _4005 = 0.0f;  // [sem: expr_sat]
        }
        _4007 = _underwatertExtinctionScale.x;
        _4012 = _exposure0.x;
        _4014 = _inverseExposureBoostMax;
        _4020 = _moonDirection.x;
        _4021 = _moonDirection.z;
        _4022 = _sunDirection.x;
        _4023 = _sunDirection.z;
        _4029 = ((exp2(((-0.0f - ((_3990 * _4005) * _4007)) / min(_4014, max(1.0f, _4012))) * 1.442695f) * _3988) * (0.5f - (dot(float3(_4022, _3932, _4023), float3(_4020, _3950, _4021)) * 0.5f)));
      }
    }
    if (__defer_3944_3952) {
      _3954 = _precomputedAmbient7.y;
      _3956 = _underwaterLightExtinction;
      if (!(_3956 == 0.0f)) {
        _3960 = _atmosphereSeaBaseline;
        _3962 = _viewPos.y;
        _3963 = _underwaterExtinctionStartDepth;
        _3966 = _underwaterExtinctionEndDepth;
        _3971 = saturate(((_3960 - _3963) - _3962) / (_3966 - _3963));  // [sem: expr_sat]
      } else {
        _3971 = 0.0f;  // [sem: expr_sat]
      }
      _3973 = _underwatertExtinctionScale.x;
      _3978 = _exposure0.x;
      _3980 = _inverseExposureBoostMax;
      _4029 = (exp2(((-0.0f - ((_3956 * _3971) * _3973)) / min(_3980, max(1.0f, _3978))) * 1.442695f) * _3954);
    }
    _4031 = _earthRadius;
    _4033 = _viewPos.x;
    _4034 = _viewPos.y;
    _4035 = _viewPos.z;
    _4036 = _4033 + _1076;
    _4037 = _4034 + _1077;
    _4038 = _4037 + _4031;
    _4039 = _4035 + _1078;
    _4045 = sqrt(((_4036 * _4036) + (_4038 * _4038)) + (_4039 * _4039));
    _4050 = dot(float3((_4036 / _4045), (_4038 / _4045), (_4039 / _4045)), float3(_3945, _3946, _3947));
    _4052 = _atmosphereThickness;
    _4056 = min(max(((_4045 - _4031) / _4052), 16.0f), (_4052 + -16.0f));
    _4064 = max(_4056, 0.0f);
    _4071 = (-0.0f - sqrt((_4064 + (_4031 * 2.0f)) * _4064)) / (_4064 + _4031);
    if (_4050 > _4071) {
      _4094 = ((exp2(log2(saturate((_4050 - _4071) / (1.0f - _4071))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4094 = ((exp2(log2(saturate((_4071 - _4050) / (_4071 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4099 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4056 + -16.0f) / (_4052 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4094), 0.0f);
    _4103 = _rayleighScatteringColor;
    _4116 = _mieAerosolDensity;
    _4117 = _mieAerosolAbsorption;
    _4121 = ((_4099.y * 2e-05f) * _4116) * (_4117 + 1.0f);
    _4123 = _ozoneRatio;
    _4139 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4103)) >> 16) & 255)))) * 1.9607843e-07f) + (_4123 * 2.0556001e-06f)) * _4099.x) + _4121) * -1.442695f);
    _4140 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4103)) >> 8) & 255)))) * 1.9607843e-07f) + (_4123 * 4.9788005e-06f)) * _4099.x) + _4121) * -1.442695f);
    _4141 = exp2(((((_4123 * 2.1360002e-07f) + (((float)((uint)((uint)(_4103 & 255)))) * 1.9607843e-07f)) * _4099.x) + _4121) * -1.442695f);
    _4157 = sqrt(_2688);
    _4159 = _cloudAltitude;
    _4165 = (_4159 - (max(((_4157 * _4157) + -400000.0f), 0.0f) * 1e-06f)) - _4034;
    _4173 = _cloudThickness;
    _4177 = (_4173 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3946 > 0.0f))) - (int)((int)(uint)((int)(_3946 < 0.0f)))))) * 0.5f))) + _4165;
    if (_1077 < _4165) {
      _4180 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3945, _3946, _3947));
      _4186 = select((abs(_4180) < 1e-08f), 1e+08f, ((_4177 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1076, _1077, _1078))) / _4180));
      _4192 = ((_4186 * _3945) + _1076);
      _4193 = _4177;
      _4194 = ((_4186 * _3947) + _1078);
    } else {
      _4192 = _1076;
      _4193 = _1077;
      _4194 = _1078;
    }
    _4205 = _cloudScatteringCoefficient;
    _4206 = _distanceScale;
    _4214 = saturate(abs(_3946) * 4.0f);  // [sem: expr_sat]
    _4216 = (_4214 * _4214) * exp2(((_4206 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4192 * 5e-05f) + 0.5f), ((_4193 - _4165) / _4173), ((_4194 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4205 / _4206));
    _4223 = ((1.0f - _4216) * saturate(((_1077 - _4173) - _4165) * 0.1f)) + _4216;
    _4224 = _4223 * (((_4140 * 0.33951f) + (_4139 * 0.61312f)) + (_4141 * 0.04737f));
    _4225 = _4223 * (((_4140 * 0.91636f) + (_4139 * 0.0702f)) + (_4141 * 0.01345f));
    _4226 = _4223 * (((_4140 * 0.10958f) + (_4139 * 0.02062f)) + (_4141 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4224/_4225/_4226 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4242 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4224 * _4029) : ((((_4224 * 0.61312f) + (_4225 * 0.33951f)) + (_4226 * 0.04737f)) * _4029);
    _4243 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4225 * _4029) : ((((_4224 * 0.0702f) + (_4225 * 0.91636f)) + (_4226 * 0.01345f)) * _4029);
    _4244 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4226 * _4029) : ((((_4224 * 0.02062f) + (_4225 * 0.10958f)) + (_4226 * 0.8698f)) * _4029);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4246 = _lightingParams.x;
    _4248 = _renderParams2.w;
    _4249 = float(_3877);
    _4250 = float(_3878);
    _4251 = float(_3879);
    if (!_2627) {
      _4257 = and(_188, ((uint)((int)(_1653) + (int)(-105)) < (uint)2));
    } else {
      _4257 = true;
    }
    _4259 = float(max(0.010002136h, _3880));
    _4260 = float(_3881);
    _4263 = (_1653 == 107);
    _4266 = or(_1725, or(((uint)((int)(_1653) + (int)(-11)) < (uint)9), or(_4263, _4257)));
    if (or((_1767 == 26), or((_1653 == 105), (_1653 == 28)))) {
      _4277 = true;
      _4279 = _4277;
      _4280 = _4263;
    } else {
      _4274 = (_1653 == 106);
      if (!(_1653 == 19)) {
        _4277 = _4274;
        _4279 = _4277;
        _4280 = _4263;
      } else {
        _4279 = _4274;
        _4280 = true;
      }
    }
    _4287 = float(_3928);
    _4288 = float(_3929);
    _4289 = float(_3930);
    _4291 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1653 == 97) {
      _4303 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4291.x)) >> 2)))) * 0.015873017f);
      _4304 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4291.x) & 2)))) >> 1) + (int)(97));
      _4305 = 0.0f;
      _4306 = 0.0f;
      _4307 = 0.0f;
      _4308 = 0.0f;
    } else {
      _4303 = select(_4266, _4260, 0.0f);
      _4304 = _1653;
      _4305 = _1151;
      _4306 = _1152;
      _4307 = _1153;
      _4308 = _1154;
    }
    _4311 = (_4304 == 40);
    _4315 = float(saturate(_208));
    _4316 = _4315 * _4315;
    _4317 = _4316 * _4316;
    _4318 = _4317 * _4317;
    _4320 = _bufferSizeAndInvSize.z;
    _4321 = _bufferSizeAndInvSize.w;
    _4329 = ((_4318 * _4318) * select(or(or(_2430, or(_4279, _4280)), _4311), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4320 * _107), (_4321 * _108)), 0.0f))).y);
    _4334 = _4287 - (_4329 * _4287);
    _4335 = (_4329 * (1.0f - _4288)) + _4288;
    _4336 = _4289 - (_4329 * _4289);
    _4338 = rsqrt(dot(float3(_4334, _4335, _4336), float3(_4334, _4335, _4336)));  // [sem: invLength]
    _4339 = _4334 * _4338;
    _4340 = _4335 * _4338;
    _4341 = _4336 * _4338;
    _4342 = (_4304 == 37);
    if (!_4342) {
      _4346 = select(or(_4266, (_4304 == 54)), 0.0f, _4260);
      if ((_4304 & -5) == 51) {
        _4355 = _4346;
        _4356 = saturate(((_4250 + _4249) + _4251) * 1.2f);  // [sem: expr_sat]
      } else {
        _4355 = _4346;
        _4356 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4355 = 0.0f;
      _4356 = 1.0f;  // [sem: expr_sat]
    }
    _4362 = (0.7f / min(max(max(max(_4249, _4250), _4251), 0.01f), 0.7f)) * _4356;
    _4372 = (((_4362 * _4249) + -0.04f) * _4355) + 0.04f;
    _4373 = (((_4362 * _4250) + -0.04f) * _4355) + 0.04f;
    _4374 = (((_4362 * _4251) + -0.04f) * _4355) + 0.04f;
    _4375 = float(_3880);
    _4376 = _4304 & -2;
    _4377 = (_4376 == 64);
    _4380 = ((((int)(uint)(_4377)) & _3351) == 0);
    if (_4380) {
      _4393 = saturate(exp2((_4375 * _4375) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4383 = _cavityParams.z;
      _4393 = select((_4383 > 0.0f), select(_189, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _4394 = select(_3371, 1.0f, _4393);
    if (_4377) {
      _4400 = (_4394 * _4372);
      _4401 = (_4394 * _4373);
      _4402 = (_4394 * _4374);
    } else {
      _4400 = _4372;
      _4401 = _4373;
      _4402 = _4374;
    }
    _4403 = _4259 * _4259;
    _4404 = _4403 * _4403;
    _4406 = ((uint)((int)(_4304) + (int)(-97)) < (uint)2);
    _4408 = select(_4406, 0.5f, (_4259 * 0.60009766f));
    _4409 = _4408 * _4408;
    _4410 = _4409 * _4409;
    _4411 = (_4304 == 108);
    bool __defer_4399_4427 = false;
    if (!or((_4304 == 98), or(_4411, (_4376 == 96)))) {
      if ((uint)((int)(_4304) + (int)(-105)) < (uint)2) {
        _4428 = _188;
        __defer_4399_4427 = true;
      } else {
        if ((uint)_4304 > (uint)11) {
          if (!or(((uint)_4304 < (uint)21), (_4304 == 107))) {
            _4428 = false;
            __defer_4399_4427 = true;
          } else {
            _4431 = false;
            _4432 = true;
          }
        } else {
          if (!(_4304 == 6)) {
            _4428 = false;
            __defer_4399_4427 = true;
          } else {
            _4431 = false;
            _4432 = true;
          }
        }
      }
    } else {
      _4428 = true;
      __defer_4399_4427 = true;
    }
    if (__defer_4399_4427) {
      _4431 = _4428;
      _4432 = (_4304 == 7);
    }
    _4437 = exp2(log2(float(_3889.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4430;
    if (_3933) {
      __branch_chain_4430 = true;
    } else {
      _4440 = _moonDirection.y;
      if (_3932 > _4440) {
        __branch_chain_4430 = true;
      } else {
        __branch_chain_4430 = false;
      }
    }
    if (__branch_chain_4430) {
      _4443 = _sunDirection.x;
      _4444 = _sunDirection.z;
      _4449 = _4443;
      _4450 = _3932;
      _4451 = _4444;
    } else {
      _4446 = _moonDirection.x;
      _4447 = _moonDirection.z;
      _4449 = _4446;
      _4450 = _4440;
      _4451 = _4447;
    }
    _4452 = _4242 * _4246;
    _4453 = _4243 * _4246;
    _4454 = _4244 * _4246;
    _4455 = _4449 - _1081;
    _4456 = _4450 - _1082;
    _4457 = _4451 - _1083;
    _4459 = rsqrt(dot(float3(_4455, _4456, _4457), float3(_4455, _4456, _4457)));  // [sem: invLength]
    _4460 = _4459 * _4455;
    _4461 = _4459 * _4456;
    _4462 = _4459 * _4457;
    _4463 = dot(float3(float(select(_1725, _207, _3928)), float(select(_1725, _208, _3929)), float(select(_1725, _209, _3930))), float3(_4449, _4450, _4451));
    _4464 = dot(float3(_4339, _4340, _4341), float3(_4449, _4450, _4451));
    _4466 = saturate(dot(float3(_4339, _4340, _4341), float3(_1771, _1772, _1773)));  // [sem: expr_sat]
    _4468 = saturate(dot(float3(_4339, _4340, _4341), float3(_4460, _4461, _4462)));  // [sem: expr_sat]
    _4469 = dot(float3(_1771, _1772, _1773), float3(_4460, _4461, _4462));
    _4471 = saturate(dot(float3(_4449, _4450, _4451), float3(_4460, _4461, _4462)));  // [sem: expr_sat]
    _4472 = (_4376 == 66);
    _4473 = (_4304 == 52);
    _4474 = or(_4473, _4472);
    bool __defer_4448_4798 = false;
    if (_4474) {
      _4476 = max(0.05f, _4259);
      _4478 = _bevelParams.y;
      if (_4473) {
        _4482 = _globalLightParams.z;
        _4486 = _globalLightParams.w;
        _4491 = (((asfloat(_4482) * _4259) + _4478) + (asfloat(_4486) * float(_280)));
      } else {
        _4491 = _4478;
      }
      _4505 = _2691 + 1.0f;
      _4509 = (_1648 * 7.0f) + 1.0f;
      _4514 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1076, _1077, _1078), float3(((_1652 * _3374) - (_1651 * _3375)), ((_1650 * _3375) - (_1652 * _3373)), ((_1651 * _3373) - (_1650 * _3374)))) * 2.0f) / _4505) * _4509), (((dot(float3(_1076, _1077, _1078), float3(_1650, _1651, _1652)) * 0.5f) / _4505) * _4509)), 0.0f);
      _4521 = saturate((_4259 * 2.0f) + (_1648 * 0.5f));  // [sem: expr_sat]
      _4522 = _4514.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4523 = _4514.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4524 = _4514.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4535 = dot(float3(_1650, _1651, _1652), float3(_4449, _4450, _4451));
      _4536 = dot(float3(_1650, _1651, _1652), float3(_1771, _1772, _1773));
      _4542 = cos(abs(asin(_4536) - asin(_4535)) * 0.5f);
      _4546 = _4449 - (_4535 * _1650);
      _4547 = _4450 - (_4535 * _1651);
      _4548 = _4451 - (_4535 * _1652);
      _4552 = _1771 - (_4536 * _1650);
      _4553 = _1772 - (_4536 * _1651);
      _4554 = _1773 - (_4536 * _1652);
      _4561 = rsqrt((dot(float3(_4552, _4553, _4554), float3(_4552, _4553, _4554)) * dot(float3(_4546, _4547, _4548), float3(_4546, _4547, _4548))) + 0.0001f) * dot(float3(_4546, _4547, _4548), float3(_4552, _4553, _4554));
      _4565 = sqrt(saturate((_4561 * 0.5f) + 0.5f));
      _4570 = _debugNormal.x;
      _4572 = _debugNormal.y;
      _4574 = _4476 * _4476;
      _4576 = _globalLightParams.y;
      _4581 = _variableRateShadingParams.z;
      _4583 = saturate(_4581 * _4574);  // [sem: expr_sat]
      _4584 = _variableRateShadingParams.w;
      _4586 = saturate(_4584 * _4574);  // [sem: expr_sat]
      _4587 = _4476 * 0.4f;
      _4588 = log2(_4249);
      _4589 = log2(_4250);
      _4590 = log2(_4251);
      _4594 = _4536 + _4535;
      _4595 = _4594 - (_4570 * _4491);
      _4596 = _4565 * 1.4142135f;
      _4597 = saturate(asfloat(_4576) * _4574) * _4596;
      _4599 = (_4595 * _4595) * -0.5f;
      _4605 = exp2((_4599 / (_4597 * _4597)) * 1.442695f) / (_4597 * 2.5066283f);
      _4611 = 1.0f - sqrt(saturate((dot(float3(_1771, _1772, _1773), float3(_4449, _4450, _4451)) * 0.5f) + 0.5f));
      _4612 = _4611 * _4611;
      _4618 = (_4565 * 0.25f) * (((_4612 * _4612) * (_4611 * 0.9534794f)) + 0.046520565f);
      if (_4304 == 66) {
        _4621 = (_4587 * _4587) * _4596;
        _4633 = (((exp2((_4599 / (_4621 * _4621)) * 1.442695f) / (_4621 * 2.5066283f)) + _4605) * _4618);
      } else {
        _4633 = (_4618 * _4605);
      }
      _4637 = _4594 - _4491;
      _4646 = 1.0f / ((1.19f / _4542) + (_4542 * 0.36f));
      _4651 = ((_4646 * (0.6f - (_4561 * 0.8f))) + 1.0f) * _4565;
      _4657 = 1.0f - (sqrt(saturate(1.0f - (_4651 * _4651))) * _4542);
      _4658 = _4657 * _4657;
      _4662 = 0.9534794f - ((_4658 * _4658) * (_4657 * 0.9534794f));
      _4663 = _4646 * _4651;
      _4668 = (sqrt(1.0f - (_4663 * _4663)) * 0.5f) / _4542;
      _4680 = ((_4662 * _4662) * (exp2((((_4637 * _4637) * -0.5f) / (_4583 * _4583)) * 1.442695f) / (_4583 * 2.5066283f))) * exp2(-5.741926f - (_4561 * 5.265837f));
      _4684 = _4594 - (_4572 * _4491);
      _4694 = 1.0f - (_4542 * 0.5f);
      _4695 = _4694 * _4694;
      _4699 = (_4695 * _4695) * (0.9534794f - (_4542 * 0.4767397f));
      _4701 = 0.9534794f - _4699;
      _4702 = 0.8f / _4542;
      _4718 = (((_4701 * _4701) * (_4699 + 0.046520565f)) * (exp2((((_4684 * _4684) * -0.5f) / (_4586 * _4586)) * 1.442695f) / (_4586 * 2.5066283f))) * exp2((_4561 * 24.525816f) + -24.208424f);
      _4725 = saturate(_4464);  // [sem: _4464_sat]
      _4735 = -0.0f - _4725;
      _4746 = saturate((_4464 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4751 = max(0.001f, dot(float3(_4249, _4250, _4251), float3(0.3f, 0.59f, 0.11f)));
      _4770 = ((((1.0f - abs(_4464)) - _4746) * 0.33f) + _4746) * 0.07957747f;
      _4772 = (exp2(log2(_4249 / _4751) * (1.0f - _3894)) * _4770) * sqrt(_4249);
      _4774 = (exp2(log2(_4250 / _4751) * (1.0f - _3895)) * _4770) * sqrt(_4250);
      _4776 = (exp2(log2(_4251 / _4751) * (1.0f - _3896)) * _4770) * sqrt(_4251);
      _4783 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4718 * exp2(log2(exp2(_4588)) * _4702)) + (_4680 * exp2(_4668 * _4588))) * _4735)))));
      _4784 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4718 * exp2(log2(exp2(_4589)) * _4702)) + (_4680 * exp2(_4668 * _4589))) * _4735)))));
      _4785 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4718 * exp2(log2(exp2(_4590)) * _4702)) + (_4680 * exp2(_4668 * _4590))) * _4735)))));
      _4795 = -0.0f - min(0.0f, ((_3894 * 0.31830987f) * min(0.0f, (-0.0f - ((_4633 * (lerp(_4522, 1.0f, _4521))) * _4725)))));
      _4796 = -0.0f - min(0.0f, ((_3895 * 0.31830987f) * min(0.0f, (-0.0f - ((_4633 * (lerp(_4523, 1.0f, _4521))) * _4725)))));
      _4797 = -0.0f - min(0.0f, ((_3896 * 0.31830987f) * min(0.0f, (-0.0f - ((_4633 * (lerp(_4524, 1.0f, _4521))) * _4725)))));
      if (!_4472) {
        _4799 = _4783;
        _4800 = _4784;
        _4801 = _4785;
        _4802 = _4795;
        _4803 = _4796;
        _4804 = _4797;
        _4805 = _4772;
        _4806 = _4774;
        _4807 = _4776;
        __defer_4448_4798 = true;
      } else {
        _5263 = _4469;
        _5264 = _4468;
        _5265 = _4783;
        _5266 = _4784;
        _5267 = _4785;
        _5268 = _4795;
        _5269 = _4796;
        _5270 = _4797;
        _5271 = _4772;
        _5272 = _4774;
        _5273 = _4776;
      }
    } else {
      _4799 = 0.0f;
      _4800 = 0.0f;
      _4801 = 0.0f;
      _4802 = 0.0f;
      _4803 = 0.0f;
      _4804 = 0.0f;
      _4805 = 0.0f;
      _4806 = 0.0f;
      _4807 = 0.0f;
      __defer_4448_4798 = true;
    }
    if (__defer_4448_4798) {
      if (!_4473) {
        _4809 = (_4304 == 33);
        _4810 = (_4304 == 53);
        _4811 = or(_4809, _4810);
        bool __defer_4808_4978 = false;
        if (_4811) {
          _4818 = _effectiveMetallicForVelvet;
          _4826 = (saturate(_4463) * 0.31830987f) * (((saturate(1.0f - _4818) + -1.0f) * _4308) + 1.0f);
          _4832 = max(dot(float3(_4249, _4250, _4251), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4833 = sqrt(_4249);
          _4834 = sqrt(_4250);
          _4835 = sqrt(_4251);
          _4836 = _4833 - _4832;
          _4837 = _4834 - _4832;
          _4838 = _4835 - _4832;
          _4845 = saturate(1.0f - (pow(_4466, 4.0f)));  // [sem: expr_sat]
          _4858 = (((_4837 * _4305) + _4832) + ((_4837 * (_4308 - _4305)) * _4845)) * _4306;
          _4861 = saturate(1.0f - saturate(_4469));  // [sem: expr_sat]
          _4862 = _4861 * _4861;
          _4864 = (_4862 * _4862) * _4861;
          _4867 = _4864 * saturate(_4858 * 50.0f);
          _4868 = 1.0f - _4864;
          _4869 = _4868 * _4306;
          _4873 = (_4869 * (((_4836 * _4305) + _4832) + (_4845 * (_4836 * (_4308 - _4305))))) + _4867;
          _4874 = (_4868 * _4858) + _4867;
          _4875 = (_4869 * (((_4838 * _4305) + _4832) + ((_4838 * (_4308 - _4305)) * _4845))) + _4867;
          _4876 = min(_4468, 0.9999f);
          _4877 = _4876 * _4876;
          _4878 = 1.0f - _4877;
          _4890 = (((exp2(((-0.0f - _4877) / (_4878 * _4404)) * 1.442695f) * 4.0f) / (_4878 * _4878)) + 1.0f) / ((_4404 * 12.566371f) + 3.1415927f);
          _4894 = ((_4466 + _4464) - (_4466 * _4464)) * 4.0f;
          _4898 = (_4873 * _4890) / _4894;
          _4899 = (_4874 * _4890) / _4894;
          _4900 = (_4875 * _4890) / _4894;
          _4901 = 1.0f - _4403;
          _4913 = (((_4468 * _4404) - _4468) * _4468) + 1.0f;
          _4917 = (_4404 / ((_4913 * _4913) * 3.1415927f)) * (0.5f / ((((_4466 * _4901) + _4403) * _4463) + (_4466 * ((_4463 * _4901) + _4403))));
          _4933 = saturate(_4464);  // [sem: _4464_sat]
          _4938 = (_4307 * 1.5f) + 2.5f;
          _4939 = _4938 * _4938;
          _4949 = (max(0.0f, (0.3f - _4463)) * 0.25f) * ((exp2(_4939 * -0.48089835f) * 3.0f) + exp2(_4939 * -1.442695f));
          _4974 = (((1.0f - _4308) * 0.4774648f) * saturate(_4307)) * saturate((pow(_4468, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4463))) * 3.0f));
          _4979 = (_4974 * _4833);
          _4980 = (_4974 * _4834);
          _4981 = (_4974 * _4835);
          _4982 = ((((max((_4917 * _4873), 0.0f) - _4898) * _4305) + _4898) * _4933);
          _4983 = ((((max((_4917 * _4874), 0.0f) - _4899) * _4305) + _4899) * _4933);
          _4984 = ((((max((_4917 * _4875), 0.0f) - _4900) * _4305) + _4900) * _4933);
          _4985 = (((_4833 * _3894) * _4949) + _4826);
          _4986 = (((_4834 * _3895) * _4949) + _4826);
          _4987 = (((_4835 * _3896) * _4949) + _4826);
          __defer_4808_4978 = true;
        } else {
          if (or((_4463 > 0.0f), (_4464 > 0.0f))) {
            _4979 = 0.0f;
            _4980 = 0.0f;
            _4981 = 0.0f;
            _4982 = 0.0f;
            _4983 = 0.0f;
            _4984 = 0.0f;
            _4985 = 0.0f;
            _4986 = 0.0f;
            _4987 = 0.0f;
            __defer_4808_4978 = true;
          } else {
            _5263 = _4469;
            _5264 = _4468;
            _5265 = _4799;
            _5266 = _4800;
            _5267 = _4801;
            _5268 = _4802;
            _5269 = _4803;
            _5270 = _4804;
            _5271 = _4805;
            _5272 = _4806;
            _5273 = _4807;
          }
        }
        if (__defer_4808_4978) {
          if (!_4809) {
            bool __defer_4988_5150 = false;
            if (_4810) {
              _5151 = _4802;
              _5152 = _4803;
              _5153 = _4804;
              _5154 = _4805;
              _5155 = _4806;
              _5156 = _4807;
              __defer_4988_5150 = true;
            } else {
              _4990 = saturate(_4463);  // [sem: _4463_sat]
              _4991 = 1.0f - _4404;
              _4992 = 1.0f - _4471;
              _4993 = _4992 * _4992;
              _4996 = ((_4993 * _4993) * _4992) + _4471;
              _4997 = 1.0f - _4990;
              _4998 = _4997 * _4997;
              _5003 = 1.0f - _4466;
              _5004 = _5003 * _5003;
              _5031 = (_4990 * 0.31830987f) * ((((_4471 * ((((_4991 * 34.5f) + -59.0f) * _4991) + 24.5f)) * exp2(-0.0f - (max(((_4991 * 73.2f) + -21.2f), 8.9f) * sqrt(_4468)))) + _4996) + ((((1.0f - ((_4998 * _4998) * (_4997 * 0.75f))) * (1.0f - ((_5004 * _5004) * (_5003 * 0.75f)))) - _4996) * saturate((_4991 * 2.2f) + -0.5f)));
              _5034 = saturate(1.0f - saturate(_4469));  // [sem: expr_sat]
              _5035 = _5034 * _5034;
              _5037 = (_5035 * _5035) * _5034;
              _5040 = _5037 * saturate(_4401 * 50.0f);
              _5041 = 1.0f - _5037;
              _5045 = (_5041 * _4400) + _5040;
              _5046 = (_5041 * _4401) + _5040;
              _5047 = (_5041 * _4402) + _5040;
              if (!(_4304 == 29)) {
                _5049 = saturate(_4464);  // [sem: _4464_sat]
                _5050 = 1.0f - _4403;
                _5062 = (((_4468 * _4404) - _4468) * _4468) + 1.0f;
                _5066 = (_4404 / ((_5062 * _5062) * 3.1415927f)) * (0.5f / ((((_4466 * _5050) + _4403) * _4464) + (_4466 * ((_4464 * _5050) + _4403))));
                _5077 = (max((_5066 * _5045), 0.0f) * _5049);
                _5078 = (max((_5066 * _5046), 0.0f) * _5049);
                _5079 = (max((_5066 * _5047), 0.0f) * _5049);
              } else {
                _5077 = 0.0f;
                _5078 = 0.0f;
                _5079 = 0.0f;
              }
              bool __defer_5076_5122 = false;
              bool __defer_5076_5117 = false;
              if (_4377) {
                if (_4304 == 65) {
                  _5123 = _5077;
                  _5124 = _5078;
                  _5125 = _5079;
                  __defer_5076_5122 = true;
                } else {
                  _5087 = 1.0f - _4409;
                  _5099 = (((_4468 * _4410) - _4468) * _4468) + 1.0f;
                  _5103 = (_4410 / ((_5099 * _5099) * 3.1415927f)) * (0.5f / ((((_4466 * _5087) + _4409) * _4464) + (_4466 * ((_4464 * _5087) + _4409))));
                  _5110 = saturate(_4464) * 0.39990234f;
                  _5118 = ((max((_5103 * _5045), 0.0f) * _5110) + (_5077 * 0.60009766f));
                  _5119 = ((max((_5103 * _5046), 0.0f) * _5110) + (_5078 * 0.60009766f));
                  _5120 = ((max((_5103 * _5047), 0.0f) * _5110) + (_5079 * 0.60009766f));
                  __defer_5076_5117 = true;
                }
              } else {
                _5118 = _5077;
                _5119 = _5078;
                _5120 = _5079;
                __defer_5076_5117 = true;
              }
              if (__defer_5076_5117) {
                if (_4304 == 65) {
                  _5123 = _5118;
                  _5124 = _5119;
                  _5125 = _5120;
                  __defer_5076_5122 = true;
                } else {
                  _5151 = _5118;
                  _5152 = _5119;
                  _5153 = _5120;
                  _5154 = _5031;
                  _5155 = _5031;
                  _5156 = _5031;
                  __defer_4988_5150 = true;
                }
              }
              if (__defer_5076_5122) {
                _5127 = _exposure2.x;
                _5128 = max(1e-06f, _5127);
                _5137 = ((_4990 * 50.265484f) * (pow(_4466, 16.0f))) / (((_5128 * _5128) * 1e+06f) + 1.0f);
                _5224 = ((((_5137 * _4249) - _5031) * _4303) + _5031);
                _5225 = ((((_5137 * _4250) - _5031) * _4303) + _5031);
                _5226 = ((((_5137 * _4251) - _5031) * _4303) + _5031);
                _5227 = _4469;
                _5228 = _4468;
                _5229 = _5123;
                _5230 = _5124;
                _5231 = _5125;
              }
            }
            if (__defer_4988_5150) {
              if (or(_4342, (_4304 == 54))) {
                _5161 = dot(float3(_1771, _1772, _1773), float3(_4339, _4340, _4341)) * 2.0f;
                _5165 = _1771 - (_5161 * _4339);
                _5166 = _1772 - (_5161 * _4340);
                _5167 = _1773 - (_5161 * _4341);
                _5168 = _4449 - _5165;
                _5169 = _4450 - _5166;
                _5170 = _4451 - _5167;
                _5172 = rsqrt(dot(float3(_5168, _5169, _5170), float3(_5168, _5169, _5170)));  // [sem: invLength]
                _5173 = _5168 * _5172;
                _5174 = _5169 * _5172;
                _5175 = _5170 * _5172;
                _5176 = -0.0f - _5165;
                _5177 = -0.0f - _5166;
                _5178 = -0.0f - _5167;
                _5180 = saturate(dot(float3(_4339, _4340, _4341), float3(_5176, _5177, _5178)));  // [sem: expr_sat]
                _5182 = saturate(dot(float3(_4339, _4340, _4341), float3(_5173, _5174, _5175)));  // [sem: expr_sat]
                _5184 = saturate(_4464);  // [sem: _4464_sat]
                _5195 = 1.0f - ((_5182 * _5182) * 0.9f);
                _5198 = (0.03183099f / (_5195 * _5195)) * (0.5f / ((((_5180 * 0.9f) + 0.1f) * _4464) + (_5180 * ((_4464 * 0.9f) + 0.1f))));
                _5224 = _5154;
                _5225 = _5155;
                _5226 = _5156;
                _5227 = dot(float3(_5176, _5177, _5178), float3(_5173, _5174, _5175));
                _5228 = _5182;
                _5229 = (((float(half(max((_5198 * _4249), 0.0f) * _5184)) - _5151) * 0.875f) + _5151);
                _5230 = (((float(half(max((_5198 * _4250), 0.0f) * _5184)) - _5152) * 0.875f) + _5152);
                _5231 = (((float(half(max((_5198 * _4251), 0.0f) * _5184)) - _5153) * 0.875f) + _5153);
              } else {
                _5224 = _5154;
                _5225 = _5155;
                _5226 = _5156;
                _5227 = _4469;
                _5228 = _4468;
                _5229 = _5151;
                _5230 = _5152;
                _5231 = _5153;
              }
            }
          } else {
            _5224 = _4805;
            _5225 = _4806;
            _5226 = _4807;
            _5227 = _4469;
            _5228 = _4468;
            _5229 = _4802;
            _5230 = _4803;
            _5231 = _4804;
          }
          _5253 = select(_4811, _4982, _5229) * _3894;
          _5254 = select(_4811, _4983, _5230) * _3895;
          _5255 = select(_4811, _4984, _5231) * _3896;
          _5263 = _5227;
          _5264 = _5228;
          _5265 = select(_4811, 0.0f, _4799);
          _5266 = select(_4811, 0.0f, _4800);
          _5267 = select(_4811, 0.0f, _4801);
          _5268 = select(_4811, (_5253 + _4979), _5253);
          _5269 = select(_4811, (_5254 + _4980), _5254);
          _5270 = select(_4811, (_5255 + _4981), _5255);
          _5271 = (select(_4811, _4985, (-0.0f - min(-0.0f, (-0.0f - _5224)))) * _3894);
          _5272 = (select(_4811, _4986, (-0.0f - min(-0.0f, (-0.0f - _5225)))) * _3895);
          _5273 = (select(_4811, _4987, (-0.0f - min(-0.0f, (-0.0f - _5226)))) * _3896);
        }
      } else {
        _5263 = _4469;
        _5264 = _4468;
        _5265 = _4799;
        _5266 = _4800;
        _5267 = _4801;
        _5268 = _4802;
        _5269 = _4803;
        _5270 = _4804;
        _5271 = _4805;
        _5272 = _4806;
        _5273 = _4807;
      }
    }
    if (_4432) {
      _5277 = max(0.0f, (0.3f - _4463)) * 0.23190688f;
      _5285 = ((_5277 * _3894) + _5271);
      _5286 = ((_5277 * _3895) + _5272);
      _5287 = ((_5277 * _3896) + _5273);
    } else {
      _5285 = _5271;
      _5286 = _5272;
      _5287 = _5273;
    }
    if (_4311) {
      _5291 = max(0.0f, (0.3f - _4463)) * 0.23190688f;
      _5299 = ((_5291 * _3894) + _5285);
      _5300 = ((_5291 * _3895) + _5286);
      _5301 = ((_5291 * _3896) + _5287);
    } else {
      _5299 = _5285;
      _5300 = _5286;
      _5301 = _5287;
    }
    _5303 = 1.0f - (_5263 * 0.85f);
    bool __defer_5298_5659 = false;
    bool __defer_5298_5640 = false;
    if (_4377) {
      _5307 = max(4.0f, _4437);
      _5308 = _5307 * _5307;
      _5310 = exp2(_5308 * -225.4211f);
      _5315 = exp2(_5308 * -29.807749f);
      _5323 = exp2(_5308 * -7.7149463f);
      _5329 = exp2(_5308 * -2.5444357f);
      _5331 = _5329 * 0.007f;
      _5336 = exp2(_5308 * -0.72497237f);
      _5351 = saturate(dot(float3(_4449, _4450, _4451), float3((-0.0f - _3373), (-0.0f - _3374), (-0.0f - _3375))) + 0.3f) * 0.31830987f;
      _5641 = _3894;
      _5642 = _3895;
      _5643 = _3896;
      _5644 = _5265;
      _5645 = _5266;
      _5646 = _5267;
      _5647 = ((_5351 * ((((((_5315 * 0.1f) + (_5310 * 0.233f)) + (_5323 * 0.118f)) + (_5329 * 0.113f)) + (_5336 * 0.358f)) + (exp2(_5308 * -0.19469568f) * 0.078f))) + _5299);
      _5648 = ((_5351 * (((((_5315 * 0.336f) + (_5310 * 0.455f)) + (_5323 * 0.198f)) + _5331) + (_5336 * 0.004f))) + _5300);
      _5649 = ((_5351 * (((_5315 * 0.344f) + (_5310 * 0.649f)) + _5331)) + _5301);
      __defer_5298_5640 = true;
    } else {
      if (_4474) {
        _5361 = dot(float3(_4249, _4250, _4251), float3(0.212671f, 0.71516f, 0.072169f)) * _4248;
        _5364 = _5361 + (_1702 - (_5361 * _1702));
        _5366 = saturate(_124 + -7.0f);  // [sem: expr_sat]
        _5382 = (((pow(_3894, 1.2f)) - _3894) * _5366) + _3894;
        _5383 = (((pow(_3895, 1.2f)) - _3895) * _5366) + _3895;
        _5384 = (((pow(_3896, 1.2f)) - _3896) * _5366) + _3896;
        _5390 = saturate(abs(dot(float3(_4449, _4450, _4451), float3(_1650, _1651, _1652))));  // [sem: expr_sat]
        _5399 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5390, _4259, saturate(sqrt(sqrt(_4249)))), 0.0f);
        _5402 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5390, _4259, saturate(sqrt(sqrt(_4250)))), 0.0f);
        _5405 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5390, _4259, saturate(sqrt(sqrt(_4251)))), 0.0f);
        _5414 = min(0.99f, _5399.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5415 = min(0.99f, _5402.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5416 = min(0.99f, _5405.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5417 = min(0.99f, _5399.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5418 = min(0.99f, _5402.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5419 = min(0.99f, _5405.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5420 = _5414 * _5414;
        _5421 = _5415 * _5415;
        _5422 = _5416 * _5416;
        _5423 = _5417 * _5417;
        _5424 = _5418 * _5418;
        _5425 = _5419 * _5419;
        _5426 = _5423 * _5417;
        _5427 = _5424 * _5418;
        _5428 = _5425 * _5419;
        _5429 = 1.0f - _5420;
        _5430 = 1.0f - _5421;
        _5431 = 1.0f - _5422;
        _5441 = _5429 * _5429;
        _5442 = _5430 * _5430;
        _5443 = _5431 * _5431;
        _5444 = _5441 * _5429;
        _5445 = _5442 * _5430;
        _5446 = _5443 * _5431;
        _5454 = min(max(_4259, 0.18f), 0.6f);
        _5455 = _5454 * _5454;
        _5456 = _5455 * 0.25f;
        _5457 = _5455 * 4.0f;
        _5459 = (_5415 + _5414) + _5416;
        _5460 = _5414 / _5459;
        _5461 = _5415 / _5459;
        _5462 = _5416 / _5459;
        _5463 = dot(float3(_5455, _5456, _5457), float3(_5460, _5461, _5462));
        _5464 = _5463 * _5463;
        _5468 = (asin(min(max(dot(float3(_1650, _1651, _1652), float3(_1771, _1772, _1773)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1650, _1651, _1652), float3(_4449, _4450, _4451)), -1.0f), 1.0f))) * 0.5f;
        _5469 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5460, _5461, _5462));
        _5479 = _5469 * _5469;
        _5502 = (_5418 + _5417) + _5419;
        _5506 = dot(float3(_5455, _5456, _5457), float3((_5417 / _5502), (_5418 / _5502), (_5419 / _5502)));
        _5510 = sqrt((_5506 * _5506) + (_5464 * 2.0f));
        _5528 = (_5506 * 3.0f) + (_5463 * 2.0f);
        _5535 = (((_5426 + _5417) * ((_5420 * 0.7f) + 1.0f)) * _5510) / ((_5528 * _5426) + _5417);
        _5536 = (((_5427 + _5418) * ((_5421 * 0.7f) + 1.0f)) * _5510) / ((_5528 * _5427) + _5418);
        _5537 = (((_5428 + _5419) * ((_5422 * 0.7f) + 1.0f)) * _5510) / ((_5528 * _5428) + _5419);
        _5541 = _5468 - (((_5479 * (((_5420 * 4.0f) * _5423) + (_5441 * 2.0f))) * (1.0f - ((_5423 * 2.0f) / _5441))) / _5444);
        _5548 = _5468 - (((_5479 * (((_5421 * 4.0f) * _5424) + (_5442 * 2.0f))) * (1.0f - ((_5424 * 2.0f) / _5442))) / _5445);
        _5555 = _5468 - (((_5479 * (((_5422 * 4.0f) * _5425) + (_5443 * 2.0f))) * (1.0f - ((_5425 * 2.0f) / _5443))) / _5446);
        _5563 = (1.0f - _1648) * 2.1f;
        _5584 = (_1648 * 0.31830987f) * saturate(_4463);
        _5641 = _5382;
        _5642 = _5383;
        _5643 = _5384;
        _5644 = (((_5364 * _4452) * _5382) * ((((((_5426 * _5420) / _5444) + ((_5417 * _5420) / _5429)) * _5563) * exp2((((_5541 * _5541) * -0.5f) / ((_5535 * _5535) + _5464)) * 1.442695f)) + _5265));
        _5645 = (((_5364 * _4453) * _5383) * ((((((_5427 * _5421) / _5445) + ((_5418 * _5421) / _5430)) * _5563) * exp2((((_5548 * _5548) * -0.5f) / ((_5536 * _5536) + _5464)) * 1.442695f)) + _5266));
        _5646 = (((_5364 * _4454) * _5384) * ((((((_5428 * _5422) / _5446) + ((_5419 * _5422) / _5431)) * _5563) * exp2((((_5555 * _5555) * -0.5f) / ((_5537 * _5537) + _5464)) * 1.442695f)) + _5267));
        _5647 = (_5584 * _5382);
        _5648 = (_5584 * _5383);
        _5649 = (_5584 * _5384);
        __defer_5298_5640 = true;
      } else {
        if (_4431) {
          if (_4304 == 97) {
            _5660 = ((_5268 * _4452) * _3894);
            _5661 = ((_5269 * _4453) * _3895);
            _5662 = ((_5270 * _4454) * _3896);
            _5663 = (_5299 * _4452);
            _5664 = (_5300 * _4453);
            _5665 = (_5301 * _4454);
            _5666 = _5265;
            _5667 = _5266;
            _5668 = _5267;
            _5669 = _3894;
            _5670 = _3895;
            _5671 = _3896;
            __defer_5298_5659 = true;
          } else {
            if ((uint)((int)(_4304) + (int)(-105)) < (uint)2) {
              _5801 = (_5299 * _4452);
              _5802 = (_5300 * _4453);
              _5803 = (_5301 * _4454);
              _5804 = _5265;
              _5805 = _5266;
              _5806 = _5267;
              _5807 = ((_5268 * _4452) * _3894);
              _5808 = ((_5269 * _4453) * _3895);
              _5809 = ((_5270 * _4454) * _3896);
            } else {
              if (!(_4437 >= 999.9f)) {
                _5615 = ((max(0.002f, _4437) * 0.4f) / ((_4303 * 100.0f) + 0.1f));
              } else {
                _5615 = 1000.0f;
              }
              _5616 = _5615 * _5615;
              _5626 = (((_4303 * 0.25f) * (0.022082746f / (_5303 * _5303))) * max(0.0f, (0.3f - _4463))) * ((exp2(_5616 * -0.48089835f) * 3.0f) + exp2(_5616 * -1.442695f));
              _5641 = _3894;
              _5642 = _3895;
              _5643 = _3896;
              _5644 = _5265;
              _5645 = _5266;
              _5646 = _5267;
              _5647 = (_5626 + _5299);
              _5648 = (_5626 + _5300);
              _5649 = (_5626 + _5301);
              __defer_5298_5640 = true;
            }
          }
        } else {
          _5641 = _3894;
          _5642 = _3895;
          _5643 = _3896;
          _5644 = _5265;
          _5645 = _5266;
          _5646 = _5267;
          _5647 = _5299;
          _5648 = _5300;
          _5649 = _5301;
          __defer_5298_5640 = true;
        }
      }
    }
    if (__defer_5298_5640) {
      _5650 = _5647 * _4452;
      _5651 = _5648 * _4453;
      _5652 = _5649 * _4454;
      _5654 = (_5268 * _4452) * _5641;
      _5656 = (_5269 * _4453) * _5642;
      _5658 = (_5270 * _4454) * _5643;
      if (_4406) {
        _5660 = _5654;
        _5661 = _5656;
        _5662 = _5658;
        _5663 = _5650;
        _5664 = _5651;
        _5665 = _5652;
        _5666 = _5644;
        _5667 = _5645;
        _5668 = _5646;
        _5669 = _5641;
        _5670 = _5642;
        _5671 = _5643;
        __defer_5298_5659 = true;
      } else {
        _5801 = _5650;
        _5802 = _5651;
        _5803 = _5652;
        _5804 = _5644;
        _5805 = _5645;
        _5806 = _5646;
        _5807 = _5654;
        _5808 = _5656;
        _5809 = _5658;
      }
    }
    if (__defer_5298_5659) {
      if (and((_124 < 1000.0f), (_3881 == 0.0h))) {
        if (!(abs(_3374) > 0.99f)) {
          _5679 = -0.0f - _3375;
          _5681 = rsqrt(dot(float3(_5679, 0.0f, _3373), float3(_5679, 0.0f, _3373)));  // [sem: invLength]
          _5685 = (_5681 * _5679);
          _5686 = (_5681 * _3373);
        } else {
          _5685 = 1.0f;
          _5686 = 0.0f;
        }
        _5688 = -0.0f - (_3374 * _5686);
        _5691 = (_5686 * _3373) - (_5685 * _3375);
        _5692 = _5685 * _3374;
        _5694 = rsqrt(dot(float3(_5688, _5691, _5692), float3(_5688, _5691, _5692)));  // [sem: invLength]
        _5702 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5685, 0.0f, _5686), float3(_4036, _4037, _4039)), dot(float3((_5694 * _5688), (_5691 * _5694), (_5694 * _5692)), float3(_4036, _4037, _4039))), 0.0f);
        _5706 = _5702.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5707 = _5702.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5708 = _5702.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5710 = rsqrt(dot(float3(_5706, _5707, _5708), float3(_5706, _5707, _5708)));  // [sem: invLength]
        _5714 = (_5706 * _5710) + _4339;
        _5715 = (_5707 * _5710) + _4340;
        _5716 = (_5708 * _5710) + _4341;
        _5718 = rsqrt(dot(float3(_5714, _5715, _5716), float3(_5714, _5715, _5716)));  // [sem: invLength]
        _5719 = _5714 * _5718;
        _5720 = _5715 * _5718;
        _5721 = _5716 * _5718;
        _5733 = abs(((_105 * 2.0f) * _4320) + -1.0f);
        _5734 = abs(1.0f - ((_106 * 2.0f) * _4321));
        _5737 = saturate(_5733 * _5733);  // [sem: expr_sat]
        _5738 = saturate(_5734 * _5734);  // [sem: expr_sat]
        _5752 = dot(float3((-0.0f - _5719), (-0.0f - _5720), (-0.0f - _5721)), float3(_4449, _4450, _4451));
        _5754 = saturate(dot(float3(_5719, _5720, _5721), float3(_1771, _1772, _1773)));  // [sem: expr_sat]
        _5756 = saturate(1.0f - _5263);  // [sem: expr_sat]
        _5757 = _5756 * _5756;
        _5759 = (_5757 * _5757) * _5756;
        _5775 = 1.0f - ((_5264 * _5264) * 0.9999f);
        _5782 = (max((((3.1830987e-05f / (_5775 * _5775)) * (0.5f / ((((_5754 * 0.9999f) + 0.0001f) * _5752) + (_5754 * ((_5752 * 0.9999f) + 0.0001f))))) * (lerp(_5759, 1.0f, 0.08f))), 0.0f) * saturate(_5752)) + (exp2(log2(saturate(dot(float3(_1771, _1772, _1773), float3(_5719, _5720, _5721)))) * 1024.0f) * 50.0f);
        _5787 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5738 * _5738) * (3.0f - (_5738 * 2.0f)))) * (1.0f - ((_5737 * _5737) * (3.0f - (_5737 * 2.0f)))));
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5666;
        _5805 = _5667;
        _5806 = _5668;
        _5807 = ((((_5787 * _4452) * _5669) * _5782) + _5660);
        _5808 = ((((_5787 * _4453) * _5670) * _5782) + _5661);
        _5809 = ((((_5787 * _4454) * _5671) * _5782) + _5662);
      } else {
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5666;
        _5805 = _5667;
        _5806 = _5668;
        _5807 = _5660;
        _5808 = _5661;
        _5809 = _5662;
      }
    }
    _5816 = _5801 + _3882;
    _5817 = _5802 + _3883;
    _5818 = _5803 + _3884;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_120 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1771, _1772, _1773),
          float3(_4449, _4450, _4451),
          float3(float(select(_1725, _207, _3928)), float(select(_1725, _208, _3929)), float(select(_1725, _209, _3930))),
          _4463,
          float3(_3894, _3895, _3896),
          float3(_4452, _4453, _4454));
      _5816 += _rndx_ft.x;
      _5817 += _rndx_ft.y;
      _5818 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5820 = _frameNumber.x;
    _5821 = (uint)((uint)(_5820)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5821)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5821)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5816)), (half)(half(_5817)), (half)(half(_5818)), 1.0f);
    }
    _5836 = ((uint)(_4304 & 24) > (uint)23);
    if (_4380) {
      _5853 = saturate(exp2((_4375 * _4375) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5843 = _cavityParams.z;
      _5853 = select((_5843 > 0.0f), select(_189, 0.0f, _1765), 1.0f);  // [sem: expr_sat]
    }
    _5855 = _cavityParams.x;
    _5875 = _lightingParams.x;
    _5877 = _sunDirection.y;
    bool __branch_chain_5852;
    if (_5877 > 0.0f) {
      __branch_chain_5852 = true;
    } else {
      _5881 = _moonDirection.y;
      if (_5877 > _5881) {
        __branch_chain_5852 = true;
      } else {
        __branch_chain_5852 = false;
      }
    }
    if (__branch_chain_5852) {
      _5884 = _sunDirection.x;
      _5885 = _sunDirection.z;
      _5890 = _5884;
      _5891 = _5877;
      _5892 = _5885;
    } else {
      _5887 = _moonDirection.x;
      _5888 = _moonDirection.z;
      _5890 = _5887;
      _5891 = _5881;
      _5892 = _5888;
    }
    if (and((_1104 > 0.0f), (_4304 == 55))) {
      _5898 = saturate(dot(float3(_4287, _4288, _4289), float3(_1771, _1772, _1773)));  // [sem: expr_sat]
      _5901 = 1.0f - saturate(dot(float3(_3373, _3374, _3375), float3(_1771, _1772, _1773)));
      _5902 = _5901 * _5901;
      _5906 = (1.0f - ((_5902 * _5902) * _5901)) * 0.96f;
      _5913 = sqrt(((_5898 * _5898) * 0.354308f) + 0.645692f) * ((_1105 * 0.9071999f) + 0.898f);
      _5914 = _5913 * 2.2256844f;
      _5915 = _5913 * 1.9968051f;
      _5916 = _5913 * 1.805706f;
      _5917 = _5913 * 1.6498927f;
      _5934 = 8.570963f / _5913;
      _5935 = _5934 * 0.4493f;
      _5936 = _5934 * 0.5008f;
      _5937 = _5934 * 0.5538f;
      _5938 = _5934 * 0.6061f;
      _5939 = _5935 * abs(_5914 - floor(_5914 + 0.5f));
      _5940 = _5936 * abs(_5915 - floor(_5915 + 0.5f));
      _5941 = _5937 * abs(_5916 - floor(_5916 + 0.5f));
      _5942 = _5938 * abs(_5917 - floor(_5917 + 0.5f));
      _5943 = _5935 - _5939;
      _5944 = _5936 - _5940;
      _5945 = _5937 - _5941;
      _5946 = _5938 - _5942;
      _5971 = exp2((_5943 * _5943) * -1.442695f) + exp2((_5939 * _5939) * -1.442695f);
      _5972 = exp2((_5944 * _5944) * -1.442695f) + exp2((_5940 * _5940) * -1.442695f);
      _5973 = exp2((_5945 * _5945) * -1.442695f) + exp2((_5941 * _5941) * -1.442695f);
      _5974 = exp2((_5946 * _5946) * -1.442695f) + exp2((_5942 * _5942) * -1.442695f);
      _5987 = _5906 * _1104;
      _5988 = saturate((dot(float4(_5971, _5972, _5973, _5974), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5987;
      _5989 = saturate((dot(float4(_5971, _5972, _5973, _5974), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5987;
      _5990 = saturate((dot(float4(_5971, _5972, _5973, _5974), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5987;
      _5991 = _5890 - _1081;
      _5992 = _5891 - _1082;
      _5993 = _5892 - _1083;
      _5995 = rsqrt(dot(float3(_5991, _5992, _5993), float3(_5991, _5992, _5993)));  // [sem: invLength]
      _6000 = saturate(dot(float3(_4287, _4288, _4289), float3((_5995 * _5991), (_5995 * _5992), (_5995 * _5993))));  // [sem: expr_sat]
      _6002 = saturate(dot(float3(_4287, _4288, _4289), float3(_5890, _5891, _5892)));  // [sem: expr_sat]
      _6005 = 1.0f - ((_6000 * _6000) * 0.9919f);
      _6008 = (_5898 * 2.0f) * _6002;
      _6019 = 1.0f - saturate(dot(float3(_3373, _3374, _3375), float3(_5890, _5891, _5892)));
      _6020 = _6019 * _6019;
      _6026 = ((_5875 * 0.96f) * (((0.0012891551f / max(((((_6002 + _5898) - _6008) * 0.09f) + _6008), 1e-05f)) * _6002) / (_6005 * _6005))) * (1.0f - ((_6020 * _6020) * _6019));
      _6037 = saturate(0.9875406f - ((1.0f - _5898) * 0.00161676f)) * _5906;
      _6057 = ((1.0f - _5988) * _5816);
      _6058 = ((1.0f - _5989) * _5817);
      _6059 = ((1.0f - _5990) * _5818);
      _6060 = (((((_4242 * _3894) * _6026) + (_6037 * (max(_3599, 0.0f) / max(((_3590 * _2613) + _3591), 0.001f)))) * _5988) + _3599);
      _6061 = (((((_4243 * _3895) * _6026) + (_6037 * (max(_3601, 0.0f) / max(((_3590 * _2614) + _3591), 0.001f)))) * _5989) + _3601);
      _6062 = (((((_4244 * _3896) * _6026) + (_6037 * (max(_3603, 0.0f) / max(((_3590 * _2615) + _3591), 0.001f)))) * _5990) + _3603);
    } else {
      _6057 = _5816;
      _6058 = _5817;
      _6059 = _5818;
      _6060 = _3599;
      _6061 = _3601;
      _6062 = _3603;
    }
    _6064 = _underwaterLightExtinction;
    if (!(_6064 == 0.0f)) {
      _6068 = _atmosphereSeaBaseline;
      _6070 = _viewPos.y;
      _6071 = _underwaterExtinctionStartDepth;
      _6074 = _underwaterExtinctionEndDepth;
      _6079 = saturate(((_6068 - _6071) - _6070) / (_6074 - _6071));  // [sem: expr_sat]
    } else {
      _6079 = 0.0f;  // [sem: expr_sat]
    }
    _6081 = _underwatertExtinctionScale.x;
    _6086 = _exposure0.x;
    _6088 = _inverseExposureBoostMax;
    _6092 = exp2(((-0.0f - ((_6064 * _6079) * _6081)) / min(_6088, max(1.0f, _6086))) * 1.442695f);
    if (and((_187 == 2), (_4304 != 55))) {
      _6109 = (_4304 == 64);
      _6110 = select(_6109, 0.15f, 0.07f);
      _6112 = _4287 - _3373;
      _6113 = _4288 - _3374;
      _6114 = _4289 - _3375;
      _6123 = _1723 + -0.5f;
      _6124 = _6123 * 0.4f;
      _6134 = ((_6124 + 0.2f) + (saturate(float(_280) * 10.0f) * 0.8f)) * select(_6109, 0.51f, 0.34f);
      _6137 = (((((_6124 + 0.1f) + (saturate(sqrt(((_6113 * _6113) + (_6112 * _6112)) + (_6114 * _6114)) * 3.3333333f) * 0.9f)) * 0.2f) - _6134) * _4260) + _6134;
      _6143 = saturate(_6123 * 2.5000002f);  // [sem: expr_sat]
      _6153 = (saturate(_6137 * 33.333336f) * (lerp(_6110, 0.7f, _4260))) * (1.0f - (((_6143 * _6143) * (1.0f - _4260)) * (3.0f - (_6143 * 2.0f))));
      if (!(_6153 <= 0.0f)) {
        _6159 = _4260 * (_4249 + -0.04f);
        _6160 = _4260 * (_4250 + -0.04f);
        _6161 = _4260 * (_4251 + -0.04f);
        _6168 = _2918 * _2918;
        _6170 = (_6168 * _6168) * _2918;
        _6174 = (_6159 + 0.04f) + ((0.96f - _6159) * _6170);
        _6175 = (_6160 + 0.04f) + ((0.96f - _6160) * _6170);
        _6176 = (_6161 + 0.04f) + ((0.96f - _6161) * _6170);
        _6180 = 1.0f / max(_6174, 0.0001f);
        _6181 = 1.0f / max(_6175, 0.0001f);
        _6182 = 1.0f / max(_6176, 0.0001f);
        _6183 = _6170 * 1.0054687f;
        _6185 = 1.0054687f - _6183;
        _6186 = _6185 * _6185;
        _6191 = 0.17f - (_4260 * 0.17f);
        _6192 = _6191 + (_4260 * _4249);
        _6193 = _6191 + (_4260 * _4250);
        _6194 = _6191 + (_4260 * _4251);
        _6195 = sqrt(_6192);
        _6196 = sqrt(_6193);
        _6197 = sqrt(_6194);
        _6198 = dot(float3(1.0f, _2918, _4260), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _6199 = dot(float3(1.0f, _2918, _4260), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _6200 = dot(float3(1.0f, _2918, _4260), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _6201 = dot(float3(1.0f, _2918, _4260), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _6233 = (dot(float3(1.0f, _2918, _4260), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _6186) - (_6199 * 0.5f);
        _6234 = (dot(float3(1.0f, _2918, _4260), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _6186) - (_6200 * 0.5f);
        _6235 = (dot(float3(1.0f, _2918, _4260), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _6186) - (_6201 * 0.5f);
        _6236 = (_6183 + -0.0054686805f) + ((dot(float3(1.0f, _2918, _4260), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _6186) - (_6198 * 0.5f));
        _6255 = dot(float3(1.0f, _2918, _4260), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _6256 = dot(float3(1.0f, _2918, _4260), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _6257 = dot(float3(1.0f, _2918, _4260), float3(-4.546882f, 0.117584586f, 7.106242f));
        _6258 = dot(float3(1.0f, _2918, _4260), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _6279 = 1.0f / ((_4260 * 0.026411017f) + 0.001f);
        _6280 = _6279 * -0.5f;
        _6285 = (_6279 * 0.01772913f) + 0.5f;
        _6294 = dot(float3(_4260, _2918, (_4260 * _2918)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _6296 = -0.13003345f - (_4260 * 0.6489883f);
        _6301 = sqrt(((_1779 * _1779) * 0.46277f) + 0.53723f) * _6137;
        _6308 = cos(dot(float3(_6301, _6192, saturate((_6280 * _6192) + _6285)), float3(30.282892f, _6296, 2.3884685f)) + _6294);
        _6309 = cos(dot(float3(_6301, _6193, saturate((_6280 * _6193) + _6285)), float3(34.52816f, _6296, 2.3884685f)) + _6294);
        _6310 = cos(dot(float3(_6301, _6194, saturate((_6280 * _6194) + _6285)), float3(41.511383f, _6296, 2.3884685f)) + _6294);
        _6323 = max((((((((_6235 * _6195) + _6234) * _6195) + _6233) * _6195) + _6236) + ((((((((_6258 * _6195) + _6257) * _6195) + _6256) * _6195) + _6255) + (_6308 * ((((((_6201 * _6195) + _6200) * _6195) + _6199) * _6195) + _6198))) * _6308)), 0.0f);
        _6324 = max((((((((_6235 * _6196) + _6234) * _6196) + _6233) * _6196) + _6236) + ((((((((_6258 * _6196) + _6257) * _6196) + _6256) * _6196) + _6255) + (_6309 * ((((((_6201 * _6196) + _6200) * _6196) + _6199) * _6196) + _6198))) * _6309)), 0.0f);
        _6325 = max((((((((_6235 * _6197) + _6234) * _6197) + _6233) * _6197) + _6236) + ((((((((_6258 * _6197) + _6257) * _6197) + _6256) * _6197) + _6255) + (_6310 * ((((((_6201 * _6197) + _6200) * _6197) + _6199) * _6197) + _6198))) * _6310)), 0.0f);
        _6329 = dot(float3(_6174, _6175, _6176), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_6323, _6324, _6325), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _6333 = ((min(_6329, 1.0f) - _6329) * _4260) + _6329;
        _6349 = max((((((_6323 * _6180) * _6333) + -1.0f) * _6153) + 1.0f), 0.0f);
        _6350 = max((((((_6324 * _6181) * _6333) + -1.0f) * _6153) + 1.0f), 0.0f);
        _6351 = max((((((_6325 * _6182) * _6333) + -1.0f) * _6153) + 1.0f), 0.0f);
        _6352 = _6349 * _6174;
        _6354 = _6351 * _6176;
        _6359 = max((min(_6349, _6351) - _6350), 0.0f) + _6350;
        _6361 = dot(float3(_6352, (_6359 * _6175), _6354), float3(0.2126f, 0.7152f, 0.0722f));
        _6364 = select((_6361 > 0.0001f), (dot(float3(_6352, (_6350 * _6175), _6354), float3(0.2126f, 0.7152f, 0.0722f)) / _6361), 1.0f);
        _6372 = min((_6364 * _6349), _6180);
        _6373 = min((_6364 * _6359), _6181);
        _6374 = min((_6364 * _6351), _6182);
      } else {
        _6372 = 1.0f;
        _6373 = 1.0f;
        _6374 = 1.0f;
      }
    } else {
      _6372 = 1.0f;
      _6373 = 1.0f;
      _6374 = 1.0f;
    }
    _6375 = select(_4377, 1.0f, (select((_5855 == 0.0f), 1.0f, _5853) * select(and(_188, _5836), (1.0f - _1765), 1.0f)));
    _6382 = min(60000.0f, (((_6060 - min(0.0f, (-0.0f - (_5807 * _6092)))) * _6375) * _6372));
    _6383 = min(60000.0f, (((_6061 - min(0.0f, (-0.0f - (_5808 * _6092)))) * _6375) * _6373));
    _6384 = min(60000.0f, (((_6062 - min(0.0f, (-0.0f - (_5809 * _6092)))) * _6375) * _6374));
    _6386 = _renderParams.x;
    _6387 = 1.0f - _6386;
    _6394 = half((_6386 * _4249) + _6387);
    _6395 = half((_6386 * _4250) + _6387);
    _6396 = half((_6386 * _4251) + _6387);
    _6397 = _4304 & -5;
    if (!or(((uint)((int)(_4304) + (int)(-53)) < (uint)2), (_6397 == 33))) {
      if (_6397 == 51) {
        _6413 = _3881;
        _6414 = saturate(((float(_6394) + float(_6395)) + float(_6396)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6413 = _3881;
        _6414 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6413 = 0.0h;
      _6414 = 1.0f;  // [sem: expr_sat]
    }
    _6415 = float(_6413);
    _6416 = float(_6394);
    _6417 = float(_6395);
    _6418 = float(_6396);
    _6424 = (0.7f / min(max(max(max(_6416, _6417), _6418), 0.01f), 0.7f)) * _6414;
    _6431 = ((_6424 * _6416) + -0.04f) * _6415;
    _6432 = ((_6424 * _6417) + -0.04f) * _6415;
    _6433 = ((_6424 * _6418) + -0.04f) * _6415;
    _6434 = _6431 + 0.04f;
    _6435 = _6432 + 0.04f;
    _6436 = _6433 + 0.04f;
    if (or(_4406, or(_4473, or(_4472, or((_4304 == 33), (_4304 == 53)))))) {
      _6448 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1779), (1.0f - _1723)), 0.0f);
      _6452 = _6448.x;
      _6453 = _6448.y;
    } else {
      _6452 = _3590;
      _6453 = _3591;
    }
    _6457 = (_6452 * _6434) + _6453;
    _6458 = (_6452 * _6435) + _6453;
    _6459 = (_6452 * _6436) + _6453;
    _6461 = (1.0f - _6452) - _6453;
    _6468 = ((0.96f - _6431) * 0.04761905f) + _6434;
    _6469 = ((0.96f - _6432) * 0.04761905f) + _6435;
    _6470 = ((0.96f - _6433) * 0.04761905f) + _6436;
    _6487 = saturate(1.0f - _3876);  // [sem: expr_sat]
    _6488 = (((_6457 * _6468) / (1.0f - (_6461 * _6468))) * _6461) * _6487;
    _6489 = (((_6458 * _6469) / (1.0f - (_6461 * _6469))) * _6461) * _6487;
    _6490 = (((_6459 * _6470) / (1.0f - (_6461 * _6470))) * _6461) * _6487;
    _6501 = float(1.0h - _6413);
    _6511 = half(((_6501 * _6416) * saturate((1.0f - _6457) - _6488)) + _6488);
    _6512 = half(((_6501 * _6417) * saturate((1.0f - _6458) - _6489)) + _6489);
    _6513 = half(((_6501 * _6418) * saturate((1.0f - _6459) - _6490)) + _6490);
    _6514 = (_4304 == 65);
    if (_6514) {
      _6522 = _exposure2.x;
      _6523 = max(1e-06f, _6522);
      _6531 = (exp2(log2(saturate(dot(float3(_4287, _4288, _4289), float3(_1771, _1772, _1773)))) * 16.0f) * 50.265484f) / (((_6523 * _6523) * 1e+06f) + 1.0f);
      _6548 = (((((float(_6511) * _6057) * _6531) - _6057) * _1729) + _6057);
      _6549 = (((((float(_6512) * _6058) * _6531) - _6058) * _1729) + _6058);
      _6550 = (((((float(_6513) * _6059) * _6531) - _6059) * _1729) + _6059);
    } else {
      _6548 = _6057;
      _6549 = _6058;
      _6550 = _6059;
    }
    _6552 = _renderParams2.x;
    if (and(_4377, (_6552 == 0.0f))) {
      _6566 = true;
      _6567 = (half)(exp2((half)((half)(log2(_6511)) * 0.5h)));
      _6568 = (half)(exp2((half)((half)(log2(_6512)) * 0.5h)));
      _6569 = (half)(exp2((half)((half)(log2(_6513)) * 0.5h)));
    } else {
      _6566 = false;
      _6567 = _6511;
      _6568 = _6512;
      _6569 = _6513;
    }
    _6570 = float(_6567);
    _6571 = float(_6568);
    _6572 = float(_6569);
    _6576 = (min(65535.0f, _5804) + _3885) + (_6570 * _6548);
    _6577 = (min(65535.0f, _5805) + _3886) + (_6571 * _6549);
    _6578 = (min(65535.0f, _5806) + _3887) + (_6572 * _6550);
    _6607 = exp2((saturate(_1106) * 20.0f) + -8.0f) + -0.00390625f;
    _6608 = _6607 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6609 = _6607 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6610 = _6607 * select((_1105 < 0.04045f), (_1105 * 0.07739938f), exp2(log2((_1105 + 0.055f) * 0.94786733f) * 2.4f));
    _6623 = ((_6608 * 0.61312f) + (_6609 * 0.33951f)) + (_6610 * 0.04737f);
    _6624 = ((_6608 * 0.0702f) + (_6609 * 0.91636f)) + (_6610 * 0.01345f);
    _6625 = ((_6608 * 0.02062f) + (_6609 * 0.10958f)) + (_6610 * 0.8698f);
    if (_1035) {
      _6631 = (_6623 + _6576);
      _6632 = (_6624 + _6577);
      _6633 = (_6625 + _6578);
    } else {
      _6631 = _6576;
      _6632 = _6577;
      _6633 = _6578;
    }
    _6643 = (_6631 * select(_6566, _6570, 1.0f)) + (_6415 * _6382);
    _6644 = (_6632 * select(_6566, _6571, 1.0f)) + (_6415 * _6383);
    _6645 = (_6633 * select(_6566, _6572, 1.0f)) + (_6415 * _6384);
    if (!_145) {
      _6647 = QuadReadLaneAt(_6643, 0);
      _6648 = QuadReadLaneAt(_6644, 0);
      _6649 = QuadReadLaneAt(_6645, 0);
      _6650 = QuadReadLaneAt(_6643, 1);
      _6651 = QuadReadLaneAt(_6644, 1);
      _6652 = QuadReadLaneAt(_6645, 1);
      _6656 = QuadReadLaneAt(_6643, 2);
      _6657 = QuadReadLaneAt(_6644, 2);
      _6658 = QuadReadLaneAt(_6645, 2);
      _6662 = QuadReadLaneAt(_6643, 3);
      _6663 = QuadReadLaneAt(_6644, 3);
      _6664 = QuadReadLaneAt(_6645, 3);
      _6672 = ((((_6650 + _6647) + _6656) + _6662) * 0.25f);
      _6673 = ((((_6651 + _6648) + _6657) + _6663) * 0.25f);
      _6674 = ((((_6652 + _6649) + _6658) + _6664) * 0.25f);
    } else {
      _6672 = _6643;
      _6673 = _6644;
      _6674 = _6645;
    }
    _6677 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6677) {
      _6679 = dot(float3(_6672, _6673, _6674), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6672), min(60000.0f, _6673), min(60000.0f, _6674), min(60000.0f, select((_2365 != 0), (-0.0f - _6679), _6679)));
    }
    if (!_145) {
      _6692 = QuadReadLaneAt(_6382, 0);
      _6693 = QuadReadLaneAt(_6383, 0);
      _6694 = QuadReadLaneAt(_6384, 0);
      _6695 = QuadReadLaneAt(_6382, 1);
      _6696 = QuadReadLaneAt(_6383, 1);
      _6697 = QuadReadLaneAt(_6384, 1);
      _6701 = QuadReadLaneAt(_6382, 2);
      _6702 = QuadReadLaneAt(_6383, 2);
      _6703 = QuadReadLaneAt(_6384, 2);
      _6707 = QuadReadLaneAt(_6382, 3);
      _6708 = QuadReadLaneAt(_6383, 3);
      _6709 = QuadReadLaneAt(_6384, 3);
      _6717 = ((((_6695 + _6692) + _6701) + _6707) * 0.25f);
      _6718 = ((((_6696 + _6693) + _6702) + _6708) * 0.25f);
      _6719 = ((((_6697 + _6694) + _6703) + _6709) * 0.25f);
    } else {
      _6717 = _6382;
      _6718 = _6383;
      _6719 = _6384;
    }
    _6734 = _isPhotosensitiveMode_isAllolwBlood;
    _6739 = _exposure0.y;
    _6742 = (min(_6739, 20.0f) * 0.01f) * select(((_6734 & 2) != 0), 0.02f, 1.0f);
    _6749 = max(min(60000.0f, (_6742 * (pow(_6717, 1.25f)))), 1e-05f);
    _6750 = max(min(60000.0f, (_6742 * (pow(_6718, 1.25f)))), 1e-05f);
    _6751 = max(min(60000.0f, (_6742 * (pow(_6719, 1.25f)))), 1e-05f);
    _6757 = (max(max(_6749, _6750), _6751) + min(min(_6749, _6750), _6751)) * 0.5f;
    _6761 = min(_6757, 100.0f);
    _6762 = _6761 * (_6749 / _6757);
    _6763 = _6761 * (_6750 / _6757);
    _6764 = _6761 * (_6751 / _6757);
    _6765 = (float)((int)(_102));
    _6766 = (float)((int)(_104));
    _6770 = _bufferSizeAndInvSize.z;
    _6771 = _bufferSizeAndInvSize.w;
    _6773 = _glareSourceSpecularSize.x;
    _6774 = _glareSourceSpecularSize.y;
    _6775 = (float)((uint)((uint)(_6773)));
    _6776 = (float)((uint)((uint)(_6774)));
    _6777 = _6775 * _6770;
    _6779 = _6776 * _6771;
    _6783 = (int)(floor(_6777 * (_6765 + 1.0f)));
    _6784 = (int)(floor(_6779 * (_6766 + 1.0f)));
    if (_6677) {
      [branch]
      if (and((_6784 != ((int)(floor(_6779 * (_6766 + -1.0f))))), (_6783 != ((int)(floor(_6777 * (_6765 + -1.0f))))))) {
        _6804 = ((((float)((int)(_6783))) + 0.5f) / _6775) + _1855;
        _6805 = ((((float)((int)(_6784))) + 0.5f) / _6776) - _1856;
        _6807 = _glareSourceSpecularHistoryWeight;
        _6817 = select(or(or((_6804 < 0.0f), (_6804 > 1.0f)), or((_6805 < 0.0f), (_6805 > 1.0f))), 1.0f, saturate(max(_6807, max(_2569, saturate(1.0f - (saturate(_2399) * 2.0f))))));
        [branch]
        if (_6817 < 1.0f) {
          _6822 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6804, _6805), 0.0f);
          _6829 = min(0.0f, (-0.0f - _6822.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6830 = min(0.0f, (-0.0f - _6822.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6831 = min(0.0f, (-0.0f - _6822.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6842 = (((_6829 + _6762) * _6817) - _6829);
          _6843 = (((_6830 + _6763) * _6817) - _6830);
          _6844 = (((_6831 + _6764) * _6817) - _6831);
        } else {
          _6842 = _6762;
          _6843 = _6763;
          _6844 = _6764;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6783, _6784)] = float3(_6842, _6843, _6844);
      }
    }
    if (_5836) {
      _6856 = and((_6413 == 0.0h), and(and((_6567 < 0.010002136h), (_6568 < 0.010002136h)), (_6569 < 0.010002136h)));
    } else {
      _6856 = false;
    }
    _6857 = (_4304 == 96);
    if (or(or(_5836, or(_4411, or(_6857, _4377))), and((_124 <= 10.0f), _4406))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6382)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6383)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6384)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3343)))))));
      _6883 = _enableSpecularBlur;
      bool __defer_6864_6889 = false;
      if (or(_4377, (_6883 != 0))) {
        if (!_6514) {
          __defer_6864_6889 = true;
        } else {
          _6898 = _6631;
          _6899 = _6632;
          _6900 = _6633;
        }
      } else {
        if (or(_6857, _4411)) {
          __defer_6864_6889 = true;
        } else {
          _6898 = _6631;
          _6899 = _6632;
          _6900 = _6633;
        }
      }
      if (__defer_6864_6889) {
        _6898 = (_6631 + _6382);
        _6899 = (_6632 + _6383);
        _6900 = (_6633 + _6384);
      }
    } else {
      _6898 = (_6631 + _6382);
      _6899 = (_6632 + _6383);
      _6900 = (_6633 + _6384);
    }
    if (and(_1035, ((uint)((int)(_4304) + (int)(-51)) > (uint)16))) {
      _6905 = dot(float3(_6623, _6624, _6625), float3(0.212671f, 0.71516f, 0.072169f));
      _6909 = max((max(_6905, 1.0f) / max(_6905, 0.1f)), 0.0f);
      _6920 = ((_6898 - _6623) + (_6909 * _6623));
      _6921 = ((_6899 - _6624) + (_6909 * _6624));
      _6922 = ((_6900 - _6625) + (_6909 * _6625));
    } else {
      _6920 = _6898;
      _6921 = _6899;
      _6922 = _6900;
    }
    _6923 = min(60000.0f, _6920);
    _6924 = min(60000.0f, _6921);
    _6925 = min(60000.0f, _6922);
    if (!_129) {
      [branch]
      if (_6856) {
        _6930 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6931 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6932 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6937 = (_6930 + _6923);
        _6938 = (_6931 + _6924);
        _6939 = (_6932 + _6925);
      } else {
        _6937 = _6923;
        _6938 = _6924;
        _6939 = _6925;
      }
      _6941 = _renderParams.y;
      if (!(_6941 == 0.0f)) {
        _6945 = _exposure3.w;
        _6948 = dot(float3(_6937, _6938, _6939), float3(0.212671f, 0.71516f, 0.072169f));
        _6949 = min((max(0.01f, _6945) * 4096.0f), _6948);
        _6953 = max(1e-09f, _6948);
        _6958 = ((_6949 * _6937) / _6953);
        _6959 = ((_6949 * _6938) / _6953);
        _6960 = ((_6949 * _6939) / _6953);
      } else {
        _6958 = _6937;
        _6959 = _6938;
        _6960 = _6939;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_120 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1702), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6958 *= _rndx_ao;
        _6959 *= _rndx_ao;
        _6960 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6958, _6959, _6960, 1.0f);
    }
  }
}
