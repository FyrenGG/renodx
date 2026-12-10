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

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t94, space36);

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
  bool _4254;
  bool _4274;
  bool _4276;
  bool _4277;
  float _4300;
  int _4301;
  float _4302;
  float _4303;
  float _4304;
  float _4305;
  float _4352;
  float _4353;
  float _4390;
  float _4397;
  float _4398;
  float _4399;
  bool _4425;
  bool _4428;
  bool _4429;
  float _4446;
  float _4447;
  float _4448;
  float _4489;
  float _4631;
  float _4797;
  float _4798;
  float _4799;
  float _4800;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4977;
  float _4978;
  float _4979;
  float _4980;
  float _4981;
  float _4982;
  float _4983;
  float _4984;
  float _4985;
  float _5075;
  float _5076;
  float _5077;
  float _5116;
  float _5117;
  float _5118;
  float _5121;
  float _5122;
  float _5123;
  float _5149;
  float _5150;
  float _5151;
  float _5152;
  float _5153;
  float _5154;
  float _5222;
  float _5223;
  float _5224;
  float _5225;
  float _5226;
  float _5227;
  float _5228;
  float _5229;
  float _5261;
  float _5262;
  float _5263;
  float _5264;
  float _5265;
  float _5266;
  float _5267;
  float _5268;
  float _5269;
  float _5270;
  float _5271;
  float _5283;
  float _5284;
  float _5285;
  float _5297;
  float _5298;
  float _5299;
  float _5613;
  float _5639;
  float _5640;
  float _5641;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5647;
  float _5658;
  float _5659;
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
  float _5683;
  float _5684;
  float _5799;
  float _5800;
  float _5801;
  float _5802;
  float _5803;
  float _5804;
  float _5805;
  float _5806;
  float _5807;
  float _5851;
  float _5873;
  half _5934;
  float _5935;
  float _5973;
  float _5974;
  float _6069;
  float _6070;
  float _6071;
  bool _6087;
  half _6088;
  half _6089;
  half _6090;
  float _6152;
  float _6153;
  float _6154;
  float _6193;
  float _6194;
  float _6195;
  float _6238;
  float _6239;
  float _6240;
  float _6397;
  float _6398;
  float _6399;
  bool _6411;
  float _6453;
  float _6454;
  float _6455;
  float _6475;
  float _6476;
  float _6477;
  float _6492;
  float _6493;
  float _6494;
  float _6513;
  float _6514;
  float _6515;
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
  bool _1706;
  bool _1711;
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
  float _4243;
  float _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4256;
  float _4257;
  bool _4260;
  bool _4263;
  bool _4271;
  float _4284;
  float _4285;
  float _4286;
  uint16_t _4288;
  bool _4308;
  float _4312;
  float _4313;
  float _4314;
  float _4315;
  float _4317;
  float _4318;
  float _4326;
  float _4331;
  float _4332;
  float _4333;
  float _4335;
  float _4336;
  float _4337;
  float _4338;
  bool _4339;
  float _4343;
  float _4359;
  float _4369;
  float _4370;
  float _4371;
  float _4372;
  int _4373;
  bool _4374;
  bool _4377;
  float _4380;
  float _4391;
  float _4400;
  float _4401;
  bool _4403;
  float _4405;
  float _4406;
  float _4407;
  bool _4408;
  float _4434;
  float _4437;
  float _4440;
  float _4441;
  float _4443;
  float _4444;
  float _4449;
  float _4450;
  float _4451;
  float _4452;
  float _4453;
  float _4454;
  float _4455;
  float _4457;
  float _4458;
  float _4459;
  float _4460;
  float _4461;
  float _4462;
  float _4464;
  float _4466;
  float _4467;
  float _4469;
  bool _4470;
  bool _4471;
  bool _4472;
  float _4474;
  float _4476;
  int _4480;
  int _4484;
  float _4503;
  float _4507;
  float4 _4512;
  float _4519;
  float _4520;
  float _4521;
  float _4522;
  float _4533;
  float _4534;
  float _4540;
  float _4544;
  float _4545;
  float _4546;
  float _4550;
  float _4551;
  float _4552;
  float _4559;
  float _4563;
  float _4568;
  float _4570;
  float _4572;
  int _4574;
  float _4579;
  float _4581;
  float _4582;
  float _4584;
  float _4585;
  float _4586;
  float _4587;
  float _4588;
  float _4592;
  float _4593;
  float _4594;
  float _4595;
  float _4597;
  float _4603;
  float _4609;
  float _4610;
  float _4616;
  float _4619;
  float _4635;
  float _4644;
  float _4649;
  float _4655;
  float _4656;
  float _4660;
  float _4661;
  float _4666;
  float _4678;
  float _4682;
  float _4692;
  float _4693;
  float _4697;
  float _4699;
  float _4700;
  float _4716;
  float _4723;
  float _4733;
  float _4744;
  float _4749;
  float _4768;
  float _4770;
  float _4772;
  float _4774;
  float _4781;
  float _4782;
  float _4783;
  float _4793;
  float _4794;
  float _4795;
  bool _4807;
  bool _4808;
  bool _4809;
  float _4816;
  float _4824;
  float _4830;
  float _4831;
  float _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4836;
  float _4843;
  float _4856;
  float _4859;
  float _4860;
  float _4862;
  float _4865;
  float _4866;
  float _4867;
  float _4871;
  float _4872;
  float _4873;
  float _4874;
  float _4875;
  float _4876;
  float _4888;
  float _4892;
  float _4896;
  float _4897;
  float _4898;
  float _4899;
  float _4911;
  float _4915;
  float _4931;
  float _4936;
  float _4937;
  float _4947;
  float _4972;
  float _4988;
  float _4989;
  float _4990;
  float _4991;
  float _4994;
  float _4995;
  float _4996;
  float _5001;
  float _5002;
  float _5029;
  float _5032;
  float _5033;
  float _5035;
  float _5038;
  float _5039;
  float _5043;
  float _5044;
  float _5045;
  float _5047;
  float _5048;
  float _5060;
  float _5064;
  float _5085;
  float _5097;
  float _5101;
  float _5108;
  float _5125;
  float _5126;
  float _5135;
  float _5159;
  float _5163;
  float _5164;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5170;
  float _5171;
  float _5172;
  float _5173;
  float _5174;
  float _5175;
  float _5176;
  float _5178;
  float _5180;
  float _5182;
  float _5193;
  float _5196;
  float _5251;
  float _5252;
  float _5253;
  float _5275;
  float _5289;
  float _5301;
  float _5305;
  float _5306;
  float _5308;
  float _5313;
  float _5321;
  float _5327;
  float _5329;
  float _5334;
  float _5349;
  float _5359;
  float _5362;
  float _5364;
  float _5380;
  float _5381;
  float _5382;
  float _5388;
  float2 _5397;
  float2 _5400;
  float2 _5403;
  float _5412;
  float _5413;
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
  float _5439;
  float _5440;
  float _5441;
  float _5442;
  float _5443;
  float _5444;
  float _5452;
  float _5453;
  float _5454;
  float _5455;
  float _5457;
  float _5458;
  float _5459;
  float _5460;
  float _5461;
  float _5462;
  float _5466;
  float _5467;
  float _5477;
  float _5500;
  float _5504;
  float _5508;
  float _5526;
  float _5533;
  float _5534;
  float _5535;
  float _5539;
  float _5546;
  float _5553;
  float _5561;
  float _5582;
  float _5614;
  float _5624;
  float _5648;
  float _5649;
  float _5650;
  float _5652;
  float _5654;
  float _5656;
  float _5677;
  float _5679;
  float _5686;
  float _5689;
  float _5690;
  float _5692;
  float4 _5700;
  float _5704;
  float _5705;
  float _5706;
  float _5708;
  float _5712;
  float _5713;
  float _5714;
  float _5716;
  float _5717;
  float _5718;
  float _5719;
  float _5731;
  float _5732;
  float _5735;
  float _5736;
  float _5750;
  float _5752;
  float _5754;
  float _5755;
  float _5757;
  float _5773;
  float _5780;
  float _5785;
  float _5814;
  float _5815;
  float _5816;
  int _5818;
  uint _5819;
  bool _5834;
  float _5841;
  float _5853;
  float _5858;
  float _5862;
  float _5864;
  float _5865;
  float _5868;
  float _5875;
  float _5880;
  float _5882;
  float _5886;
  float _5899;
  float _5903;
  float _5904;
  float _5905;
  float _5907;
  float _5908;
  half _5915;
  half _5916;
  half _5917;
  int _5918;
  float _5936;
  float _5937;
  float _5938;
  float _5939;
  float _5945;
  float _5952;
  float _5953;
  float _5954;
  float _5955;
  float _5956;
  float _5957;
  float2 _5969;
  float _5978;
  float _5979;
  float _5980;
  float _5982;
  float _5989;
  float _5990;
  float _5991;
  float _6008;
  float _6009;
  float _6010;
  float _6011;
  float _6022;
  half _6032;
  half _6033;
  half _6034;
  bool _6035;
  float _6043;
  float _6044;
  float _6052;
  float _6073;
  float _6091;
  float _6092;
  float _6093;
  float _6097;
  float _6098;
  float _6099;
  float _6128;
  float _6129;
  float _6130;
  float _6131;
  float _6144;
  float _6145;
  float _6146;
  float _6164;
  float _6165;
  float _6166;
  float _6168;
  float _6169;
  float _6170;
  float _6171;
  float _6172;
  float _6173;
  float _6177;
  float _6178;
  float _6179;
  float _6183;
  float _6184;
  float _6185;
  bool _6198;
  float _6200;
  float _6213;
  float _6214;
  float _6215;
  float _6216;
  float _6217;
  float _6218;
  float _6222;
  float _6223;
  float _6224;
  float _6228;
  float _6229;
  float _6230;
  int _6255;
  float _6260;
  float _6263;
  float _6264;
  float _6271;
  float _6272;
  float _6273;
  float _6279;
  float _6283;
  float _6287;
  float _6288;
  float _6292;
  float _6293;
  int _6295;
  int _6296;
  float _6297;
  float _6298;
  float _6299;
  float _6301;
  int _6305;
  int _6306;
  float _6326;
  float _6327;
  float _6329;
  float _6339;
  float3 _6341;
  float _6351;
  float _6352;
  float _6353;
  float _6359;
  float _6363;
  float _6370;
  float _6371;
  float _6372;
  float3 _6377;
  float _6384;
  float _6385;
  float _6386;
  bool _6412;
  int _6438;
  float _6460;
  float _6464;
  float _6478;
  float _6479;
  float _6480;
  float _6485;
  float _6486;
  float _6487;
  float _6496;
  float _6500;
  float _6503;
  float _6504;
  float _6508;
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
    _311 = saturate((half)(((half)(((half)(_294 * 0.3395996h)) + ((half)(_293 * 0.61328125h)))) + ((half)(_295 * 0.04736328h))));
    _312 = saturate((half)(((half)(((half)(_294 * 0.9165039h)) + ((half)(_293 * 0.07019043h)))) + ((half)(_295 * 0.013450623h))));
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
      if (_189) {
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_121 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1762), float(_1763), float(_1764));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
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
    _1780 = _119.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1781 = (_1780 == 0);
    if (_1781) {
      bool __defer_1782_1798 = false;
      if ((uint)_121 > (uint)50) {
        if (!or(((_119.x & 125) == 105), ((uint)_121 < (uint)68))) {
          __defer_1782_1798 = true;
        } else {
          _1801 = true;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              __defer_1782_1798 = true;
            } else {
              _1801 = true;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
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
        _1801 = (_121 == 98);
      }
    } else {
      _1801 = true;
    }
    [branch]
    if (_1731) {
      _1810 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_103, _105, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1810 = _116.x;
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
      _1845 = __3__36__0__0__g_velocity.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1851 = (_1845.x * 2.0f);
      _1852 = (_1845.y * 2.0f);
    } else {
      _1851 = (((mad(_1820, _1810, mad(_1816, _1039, (_1812 * _1037))) + _1824) / _1838) - _1037);
      _1852 = (((mad(_1821, _1810, mad(_1817, _1039, (_1813 * _1037))) + _1825) / _1838) - _1039);
    }
    _1854 = _556 / max(1e-07f, _1810);
    _1855 = _1851 * 0.5f;
    _1856 = _1852 * 0.5f;
    _1857 = _1855 + _113;
    _1858 = _114 - _1856;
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
      if ((uint)_121 > (uint)50) {
        if (!or((_121 == 98), or(((_119.x & 125) == 105), ((uint)_121 < (uint)68)))) {
          __defer_1911_1929 = true;
        } else {
          _1940 = 0.0f;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              __defer_1911_1929 = true;
            } else {
              _1940 = 0.0f;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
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
    _1949 = _1948 * abs(_113 + -0.5f);
    _1950 = _1947 * 2.0f;
    _1951 = _1950 * abs(_114 + -0.5f);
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
      _2106 = ((uint)((int)(_121) + (int)(-51)) < (uint)17);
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
      _2354 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_103) >> 5), ((int)(_105) >> 5), 0)))).x) & 4;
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
    _2439 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_113, _114), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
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
    __3__38__0__1__g_diffuseResultUAV[int2(_103, _105)] = float4((half)(half(_2577)), (half)(half(_2578)), (half)(half(_2579)), (half)(half(_2570)));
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
        _2635 = _189;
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
      _2700 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x);
    } else {
      _2700 = min(1000.0f, _2691);
    }
    _2703 = _nearFarProj.x;
    _2704 = _2703 / (_2700 + _125);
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
    _2740 = mad(_2716, _116.x, _2730) + _2720;
    _2741 = (mad(_2714, _116.x, _2722) + _2718) / _2740;
    _2742 = (mad(_2715, _116.x, _2726) + _2719) / _2740;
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
    _2795 = saturate(saturate(1.0f - (((_2764 * _125) / max(0.001f, _1779)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2769 * 0.075f)) + max(0.02f, _2683)) + (saturate(_125 * 0.025f) * 0.1f)) * min(max((_125 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2764) * 0.75f)));
    if (_2679 == 64) {
      _2804 = ((saturate(_125 * 0.25f) * (_2795 + -0.39990234f)) + 0.39990234f);
    } else {
      _2804 = _2795;
    }
    _2806 = (_2769 * 16.0f) + 16.0f;
    _2812 = select((_2769 > 1.0f), 0.0f, saturate((1.0f / _2806) * (_125 - _2806)));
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
    _2833 = saturate(_125 * 0.0625f);  // [sem: expr_sat]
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
    _2925 = exp2(log2(saturate(max(((1.0f - _2684) * 0.75f), (1.0f - _1779)))) * 0.1f);
    _2927 = (_2684 * _2684) + 1.001f;
    _2943 = select(_2758, 1.0f, saturate((_2426 * _2426) * exp2(((((_2837 * 40.0f) * ((_2925 + _2927) / (_2927 - _2925))) + 1.0f) * 0.5f) * log2(saturate(_2684 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2679)) + (uint)(-12))) < (uint)9), or((_2201 != 0), (_2679 == 40)))) {
      _2957 = ((saturate(_125 * 0.005f) * (_2943 + -1.0f)) + 1.0f);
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
      _3016 = (_3012 * ((_2743 * 0.5f) + _113)) + -0.5f;
      _3017 = (_3013 * (_114 - (_2744 * 0.5f))) + -0.5f;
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
    __3__38__0__1__g_specularResultUAV[int2(_103, _105)] = float4((half)(half(_3329)), (half)(half(_3330)), (half)(half(_3331)), (half)(half(select(_3005, (-0.0f - _3319), _3319))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_103, _105)] = saturate((_2959 * 0.984375f) + 0.015625f);
    _3343 = select(_3005, 0.0f, _3319);
    _3348 = float(half(lerp(_3343, 1.0f, _2683)));
    _3349 = (_2755 == 64);
    _3351 = ((int)(uint)(_190)) ^ 1;
    if ((((int)(uint)(_3349)) & _3351) == 0) {
      _3368 = saturate(exp2((_3348 * _3348) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3358 = _cavityParams.z;
      _3368 = select((_3358 > 0.0f), select(_190, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _3370 = _cavityParams.x;
    _3371 = (_3370 == 0.0f);
    _3372 = select(_3371, 1.0f, _3368);
    _3373 = float(_208);
    _3374 = float(_209);
    _3375 = float(_210);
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
          _3627 = exp2(log2(_3343) * (saturate(_125 * 0.03125f) + 1.0f));
          _3629 = _viewPos.x;
          _3630 = _viewPos.y;
          _3631 = _viewPos.z;
          _3637 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f);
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
    _3889 = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3894 = float(_3889.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3895 = float(_3889.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3896 = float(_3889.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1731) {
      _3900 = __3__36__0__0__g_sceneNormal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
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
    _4243 = _lightingParams.x;
    _4245 = _renderParams2.w;
    _4246 = float(_3877);
    _4247 = float(_3878);
    _4248 = float(_3879);
    if (!_2627) {
      _4254 = and(_189, ((uint)((int)(_1653) + (int)(-105)) < (uint)2));
    } else {
      _4254 = true;
    }
    _4256 = float(max(0.010002136h, _3880));
    _4257 = float(_3881);
    _4260 = (_1653 == 107);
    _4263 = or(_1725, or(((uint)((int)(_1653) + (int)(-11)) < (uint)9), or(_4260, _4254)));
    if (or((_1767 == 26), or((_1653 == 105), (_1653 == 28)))) {
      _4274 = true;
      _4276 = _4274;
      _4277 = _4260;
    } else {
      _4271 = (_1653 == 106);
      if (!(_1653 == 19)) {
        _4274 = _4271;
        _4276 = _4274;
        _4277 = _4260;
      } else {
        _4276 = _4271;
        _4277 = true;
      }
    }
    _4284 = float(_3928);
    _4285 = float(_3929);
    _4286 = float(_3930);
    _4288 = __3__36__0__0__g_sceneDecalMask.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1653 == 97) {
      _4300 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4288.x)) >> 2)))) * 0.015873017f);
      _4301 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4288.x) & 2)))) >> 1) + (int)(97));
      _4302 = 0.0f;
      _4303 = 0.0f;
      _4304 = 0.0f;
      _4305 = 0.0f;
    } else {
      _4300 = select(_4263, _4257, 0.0f);
      _4301 = _1653;
      _4302 = _1151;
      _4303 = _1152;
      _4304 = _1153;
      _4305 = _1154;
    }
    _4308 = (_4301 == 40);
    _4312 = float(saturate(_209));
    _4313 = _4312 * _4312;
    _4314 = _4313 * _4313;
    _4315 = _4314 * _4314;
    _4317 = _bufferSizeAndInvSize.z;
    _4318 = _bufferSizeAndInvSize.w;
    _4326 = ((_4315 * _4315) * select(or(or(_2430, or(_4276, _4277)), _4308), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4317 * _108), (_4318 * _109)), 0.0f))).y);
    _4331 = _4284 - (_4326 * _4284);
    _4332 = (_4326 * (1.0f - _4285)) + _4285;
    _4333 = _4286 - (_4326 * _4286);
    _4335 = rsqrt(dot(float3(_4331, _4332, _4333), float3(_4331, _4332, _4333)));  // [sem: invLength]
    _4336 = _4331 * _4335;
    _4337 = _4332 * _4335;
    _4338 = _4333 * _4335;
    _4339 = (_4301 == 37);
    if (!_4339) {
      _4343 = select(or(_4263, (_4301 == 54)), 0.0f, _4257);
      if ((_4301 & -5) == 51) {
        _4352 = _4343;
        _4353 = saturate(((_4247 + _4246) + _4248) * 1.2f);  // [sem: expr_sat]
      } else {
        _4352 = _4343;
        _4353 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4352 = 0.0f;
      _4353 = 1.0f;  // [sem: expr_sat]
    }
    _4359 = (0.7f / min(max(max(max(_4246, _4247), _4248), 0.01f), 0.7f)) * _4353;
    _4369 = (((_4359 * _4246) + -0.04f) * _4352) + 0.04f;
    _4370 = (((_4359 * _4247) + -0.04f) * _4352) + 0.04f;
    _4371 = (((_4359 * _4248) + -0.04f) * _4352) + 0.04f;
    _4372 = float(_3880);
    _4373 = _4301 & -2;
    _4374 = (_4373 == 64);
    _4377 = ((((int)(uint)(_4374)) & _3351) == 0);
    if (_4377) {
      _4390 = saturate(exp2((_4372 * _4372) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4380 = _cavityParams.z;
      _4390 = select((_4380 > 0.0f), select(_190, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _4391 = select(_3371, 1.0f, _4390);
    if (_4374) {
      _4397 = (_4391 * _4369);
      _4398 = (_4391 * _4370);
      _4399 = (_4391 * _4371);
    } else {
      _4397 = _4369;
      _4398 = _4370;
      _4399 = _4371;
    }
    _4400 = _4256 * _4256;
    _4401 = _4400 * _4400;
    _4403 = ((uint)((int)(_4301) + (int)(-97)) < (uint)2);
    _4405 = select(_4403, 0.5f, (_4256 * 0.60009766f));
    _4406 = _4405 * _4405;
    _4407 = _4406 * _4406;
    _4408 = (_4301 == 108);
    bool __defer_4396_4424 = false;
    if (!or((_4301 == 98), or(_4408, (_4373 == 96)))) {
      if ((uint)((int)(_4301) + (int)(-105)) < (uint)2) {
        _4425 = _189;
        __defer_4396_4424 = true;
      } else {
        if ((uint)_4301 > (uint)11) {
          if (!or(((uint)_4301 < (uint)21), (_4301 == 107))) {
            _4425 = false;
            __defer_4396_4424 = true;
          } else {
            _4428 = false;
            _4429 = true;
          }
        } else {
          if (!(_4301 == 6)) {
            _4425 = false;
            __defer_4396_4424 = true;
          } else {
            _4428 = false;
            _4429 = true;
          }
        }
      }
    } else {
      _4425 = true;
      __defer_4396_4424 = true;
    }
    if (__defer_4396_4424) {
      _4428 = _4425;
      _4429 = (_4301 == 7);
    }
    _4434 = exp2(log2(float(_3889.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4427;
    if (_3933) {
      __branch_chain_4427 = true;
    } else {
      _4437 = _moonDirection.y;
      if (_3932 > _4437) {
        __branch_chain_4427 = true;
      } else {
        __branch_chain_4427 = false;
      }
    }
    if (__branch_chain_4427) {
      _4440 = _sunDirection.x;
      _4441 = _sunDirection.z;
      _4446 = _4440;
      _4447 = _3932;
      _4448 = _4441;
    } else {
      _4443 = _moonDirection.x;
      _4444 = _moonDirection.z;
      _4446 = _4443;
      _4447 = _4437;
      _4448 = _4444;
    }
    _4449 = _4243 * _4029;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4224/_4225/_4226 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4450 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4224 * _4449) : ((((_4224 * 0.61312f) + (_4225 * 0.33951f)) + (_4226 * 0.04737f)) * _4449);
    _4451 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4225 * _4449) : ((((_4224 * 0.0702f) + (_4225 * 0.91636f)) + (_4226 * 0.01345f)) * _4449);
    _4452 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4226 * _4449) : ((((_4224 * 0.02062f) + (_4225 * 0.10958f)) + (_4226 * 0.8698f)) * _4449);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4453 = _4446 - _1081;
    _4454 = _4447 - _1082;
    _4455 = _4448 - _1083;
    _4457 = rsqrt(dot(float3(_4453, _4454, _4455), float3(_4453, _4454, _4455)));  // [sem: invLength]
    _4458 = _4457 * _4453;
    _4459 = _4457 * _4454;
    _4460 = _4457 * _4455;
    _4461 = dot(float3(float(select(_1725, _208, _3928)), float(select(_1725, _209, _3929)), float(select(_1725, _210, _3930))), float3(_4446, _4447, _4448));
    _4462 = dot(float3(_4336, _4337, _4338), float3(_4446, _4447, _4448));
    _4464 = saturate(dot(float3(_4336, _4337, _4338), float3(_1771, _1772, _1773)));  // [sem: expr_sat]
    _4466 = saturate(dot(float3(_4336, _4337, _4338), float3(_4458, _4459, _4460)));  // [sem: expr_sat]
    _4467 = dot(float3(_1771, _1772, _1773), float3(_4458, _4459, _4460));
    _4469 = saturate(dot(float3(_4446, _4447, _4448), float3(_4458, _4459, _4460)));  // [sem: expr_sat]
    _4470 = (_4373 == 66);
    _4471 = (_4301 == 52);
    _4472 = or(_4471, _4470);
    bool __defer_4445_4796 = false;
    if (_4472) {
      _4474 = max(0.05f, _4256);
      _4476 = _bevelParams.y;
      if (_4471) {
        _4480 = _globalLightParams.z;
        _4484 = _globalLightParams.w;
        _4489 = (((asfloat(_4480) * _4256) + _4476) + (asfloat(_4484) * float(_280)));
      } else {
        _4489 = _4476;
      }
      _4503 = _2691 + 1.0f;
      _4507 = (_1648 * 7.0f) + 1.0f;
      _4512 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1076, _1077, _1078), float3(((_1652 * _3374) - (_1651 * _3375)), ((_1650 * _3375) - (_1652 * _3373)), ((_1651 * _3373) - (_1650 * _3374)))) * 2.0f) / _4503) * _4507), (((dot(float3(_1076, _1077, _1078), float3(_1650, _1651, _1652)) * 0.5f) / _4503) * _4507)), 0.0f);
      _4519 = saturate((_4256 * 2.0f) + (_1648 * 0.5f));  // [sem: expr_sat]
      _4520 = _4512.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4521 = _4512.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4522 = _4512.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4533 = dot(float3(_1650, _1651, _1652), float3(_4446, _4447, _4448));
      _4534 = dot(float3(_1650, _1651, _1652), float3(_1771, _1772, _1773));
      _4540 = cos(abs(asin(_4534) - asin(_4533)) * 0.5f);
      _4544 = _4446 - (_4533 * _1650);
      _4545 = _4447 - (_4533 * _1651);
      _4546 = _4448 - (_4533 * _1652);
      _4550 = _1771 - (_4534 * _1650);
      _4551 = _1772 - (_4534 * _1651);
      _4552 = _1773 - (_4534 * _1652);
      _4559 = rsqrt((dot(float3(_4550, _4551, _4552), float3(_4550, _4551, _4552)) * dot(float3(_4544, _4545, _4546), float3(_4544, _4545, _4546))) + 0.0001f) * dot(float3(_4544, _4545, _4546), float3(_4550, _4551, _4552));
      _4563 = sqrt(saturate((_4559 * 0.5f) + 0.5f));
      _4568 = _debugNormal.x;
      _4570 = _debugNormal.y;
      _4572 = _4474 * _4474;
      _4574 = _globalLightParams.y;
      _4579 = _variableRateShadingParams.z;
      _4581 = saturate(_4579 * _4572);  // [sem: expr_sat]
      _4582 = _variableRateShadingParams.w;
      _4584 = saturate(_4582 * _4572);  // [sem: expr_sat]
      _4585 = _4474 * 0.4f;
      _4586 = log2(_4246);
      _4587 = log2(_4247);
      _4588 = log2(_4248);
      _4592 = _4534 + _4533;
      _4593 = _4592 - (_4568 * _4489);
      _4594 = _4563 * 1.4142135f;
      _4595 = saturate(asfloat(_4574) * _4572) * _4594;
      _4597 = (_4593 * _4593) * -0.5f;
      _4603 = exp2((_4597 / (_4595 * _4595)) * 1.442695f) / (_4595 * 2.5066283f);
      _4609 = 1.0f - sqrt(saturate((dot(float3(_1771, _1772, _1773), float3(_4446, _4447, _4448)) * 0.5f) + 0.5f));
      _4610 = _4609 * _4609;
      _4616 = (_4563 * 0.25f) * (((_4610 * _4610) * (_4609 * 0.9534794f)) + 0.046520565f);
      if (_4301 == 66) {
        _4619 = (_4585 * _4585) * _4594;
        _4631 = (((exp2((_4597 / (_4619 * _4619)) * 1.442695f) / (_4619 * 2.5066283f)) + _4603) * _4616);
      } else {
        _4631 = (_4616 * _4603);
      }
      _4635 = _4592 - _4489;
      _4644 = 1.0f / ((1.19f / _4540) + (_4540 * 0.36f));
      _4649 = ((_4644 * (0.6f - (_4559 * 0.8f))) + 1.0f) * _4563;
      _4655 = 1.0f - (sqrt(saturate(1.0f - (_4649 * _4649))) * _4540);
      _4656 = _4655 * _4655;
      _4660 = 0.9534794f - ((_4656 * _4656) * (_4655 * 0.9534794f));
      _4661 = _4644 * _4649;
      _4666 = (sqrt(1.0f - (_4661 * _4661)) * 0.5f) / _4540;
      _4678 = ((_4660 * _4660) * (exp2((((_4635 * _4635) * -0.5f) / (_4581 * _4581)) * 1.442695f) / (_4581 * 2.5066283f))) * exp2(-5.741926f - (_4559 * 5.265837f));
      _4682 = _4592 - (_4570 * _4489);
      _4692 = 1.0f - (_4540 * 0.5f);
      _4693 = _4692 * _4692;
      _4697 = (_4693 * _4693) * (0.9534794f - (_4540 * 0.4767397f));
      _4699 = 0.9534794f - _4697;
      _4700 = 0.8f / _4540;
      _4716 = (((_4699 * _4699) * (_4697 + 0.046520565f)) * (exp2((((_4682 * _4682) * -0.5f) / (_4584 * _4584)) * 1.442695f) / (_4584 * 2.5066283f))) * exp2((_4559 * 24.525816f) + -24.208424f);
      _4723 = saturate(_4462);  // [sem: _4462_sat]
      _4733 = -0.0f - _4723;
      _4744 = saturate((_4462 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4749 = max(0.001f, dot(float3(_4246, _4247, _4248), float3(0.3f, 0.59f, 0.11f)));
      _4768 = ((((1.0f - abs(_4462)) - _4744) * 0.33f) + _4744) * 0.07957747f;
      _4770 = (exp2(log2(_4246 / _4749) * (1.0f - _3894)) * _4768) * sqrt(_4246);
      _4772 = (exp2(log2(_4247 / _4749) * (1.0f - _3895)) * _4768) * sqrt(_4247);
      _4774 = (exp2(log2(_4248 / _4749) * (1.0f - _3896)) * _4768) * sqrt(_4248);
      _4781 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4716 * exp2(log2(exp2(_4586)) * _4700)) + (_4678 * exp2(_4666 * _4586))) * _4733)))));
      _4782 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4716 * exp2(log2(exp2(_4587)) * _4700)) + (_4678 * exp2(_4666 * _4587))) * _4733)))));
      _4783 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4716 * exp2(log2(exp2(_4588)) * _4700)) + (_4678 * exp2(_4666 * _4588))) * _4733)))));
      _4793 = -0.0f - min(0.0f, ((_3894 * 0.31830987f) * min(0.0f, (-0.0f - ((_4631 * (lerp(_4520, 1.0f, _4519))) * _4723)))));
      _4794 = -0.0f - min(0.0f, ((_3895 * 0.31830987f) * min(0.0f, (-0.0f - ((_4631 * (lerp(_4521, 1.0f, _4519))) * _4723)))));
      _4795 = -0.0f - min(0.0f, ((_3896 * 0.31830987f) * min(0.0f, (-0.0f - ((_4631 * (lerp(_4522, 1.0f, _4519))) * _4723)))));
      if (!_4470) {
        _4797 = _4781;
        _4798 = _4782;
        _4799 = _4783;
        _4800 = _4793;
        _4801 = _4794;
        _4802 = _4795;
        _4803 = _4770;
        _4804 = _4772;
        _4805 = _4774;
        __defer_4445_4796 = true;
      } else {
        _5261 = _4467;
        _5262 = _4466;
        _5263 = _4781;
        _5264 = _4782;
        _5265 = _4783;
        _5266 = _4793;
        _5267 = _4794;
        _5268 = _4795;
        _5269 = _4770;
        _5270 = _4772;
        _5271 = _4774;
      }
    } else {
      _4797 = 0.0f;
      _4798 = 0.0f;
      _4799 = 0.0f;
      _4800 = 0.0f;
      _4801 = 0.0f;
      _4802 = 0.0f;
      _4803 = 0.0f;
      _4804 = 0.0f;
      _4805 = 0.0f;
      __defer_4445_4796 = true;
    }
    if (__defer_4445_4796) {
      if (!_4471) {
        _4807 = (_4301 == 33);
        _4808 = (_4301 == 53);
        _4809 = or(_4807, _4808);
        bool __defer_4806_4976 = false;
        if (_4809) {
          _4816 = _effectiveMetallicForVelvet;
          _4824 = (saturate(_4461) * 0.31830987f) * (((saturate(1.0f - _4816) + -1.0f) * _4305) + 1.0f);
          _4830 = max(dot(float3(_4246, _4247, _4248), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4831 = sqrt(_4246);
          _4832 = sqrt(_4247);
          _4833 = sqrt(_4248);
          _4834 = _4831 - _4830;
          _4835 = _4832 - _4830;
          _4836 = _4833 - _4830;
          _4843 = saturate(1.0f - (pow(_4464, 4.0f)));  // [sem: expr_sat]
          _4856 = (((_4835 * _4302) + _4830) + ((_4835 * (_4305 - _4302)) * _4843)) * _4303;
          _4859 = saturate(1.0f - saturate(_4467));  // [sem: expr_sat]
          _4860 = _4859 * _4859;
          _4862 = (_4860 * _4860) * _4859;
          _4865 = _4862 * saturate(_4856 * 50.0f);
          _4866 = 1.0f - _4862;
          _4867 = _4866 * _4303;
          _4871 = (_4867 * (((_4834 * _4302) + _4830) + (_4843 * (_4834 * (_4305 - _4302))))) + _4865;
          _4872 = (_4866 * _4856) + _4865;
          _4873 = (_4867 * (((_4836 * _4302) + _4830) + ((_4836 * (_4305 - _4302)) * _4843))) + _4865;
          _4874 = min(_4466, 0.9999f);
          _4875 = _4874 * _4874;
          _4876 = 1.0f - _4875;
          _4888 = (((exp2(((-0.0f - _4875) / (_4876 * _4401)) * 1.442695f) * 4.0f) / (_4876 * _4876)) + 1.0f) / ((_4401 * 12.566371f) + 3.1415927f);
          _4892 = ((_4464 + _4462) - (_4464 * _4462)) * 4.0f;
          _4896 = (_4871 * _4888) / _4892;
          _4897 = (_4872 * _4888) / _4892;
          _4898 = (_4873 * _4888) / _4892;
          _4899 = 1.0f - _4400;
          _4911 = (((_4466 * _4401) - _4466) * _4466) + 1.0f;
          _4915 = (_4401 / ((_4911 * _4911) * 3.1415927f)) * (0.5f / ((((_4464 * _4899) + _4400) * _4461) + (_4464 * ((_4461 * _4899) + _4400))));
          _4931 = saturate(_4462);  // [sem: _4462_sat]
          _4936 = (_4304 * 1.5f) + 2.5f;
          _4937 = _4936 * _4936;
          _4947 = (max(0.0f, (0.3f - _4461)) * 0.25f) * ((exp2(_4937 * -0.48089835f) * 3.0f) + exp2(_4937 * -1.442695f));
          _4972 = (((1.0f - _4305) * 0.4774648f) * saturate(_4304)) * saturate((pow(_4466, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4461))) * 3.0f));
          _4977 = (_4972 * _4831);
          _4978 = (_4972 * _4832);
          _4979 = (_4972 * _4833);
          _4980 = ((((max((_4915 * _4871), 0.0f) - _4896) * _4302) + _4896) * _4931);
          _4981 = ((((max((_4915 * _4872), 0.0f) - _4897) * _4302) + _4897) * _4931);
          _4982 = ((((max((_4915 * _4873), 0.0f) - _4898) * _4302) + _4898) * _4931);
          _4983 = (((_4831 * _3894) * _4947) + _4824);
          _4984 = (((_4832 * _3895) * _4947) + _4824);
          _4985 = (((_4833 * _3896) * _4947) + _4824);
          __defer_4806_4976 = true;
        } else {
          if (or((_4461 > 0.0f), (_4462 > 0.0f))) {
            _4977 = 0.0f;
            _4978 = 0.0f;
            _4979 = 0.0f;
            _4980 = 0.0f;
            _4981 = 0.0f;
            _4982 = 0.0f;
            _4983 = 0.0f;
            _4984 = 0.0f;
            _4985 = 0.0f;
            __defer_4806_4976 = true;
          } else {
            _5261 = _4467;
            _5262 = _4466;
            _5263 = _4797;
            _5264 = _4798;
            _5265 = _4799;
            _5266 = _4800;
            _5267 = _4801;
            _5268 = _4802;
            _5269 = _4803;
            _5270 = _4804;
            _5271 = _4805;
          }
        }
        if (__defer_4806_4976) {
          if (!_4807) {
            bool __defer_4986_5148 = false;
            if (_4808) {
              _5149 = _4800;
              _5150 = _4801;
              _5151 = _4802;
              _5152 = _4803;
              _5153 = _4804;
              _5154 = _4805;
              __defer_4986_5148 = true;
            } else {
              _4988 = saturate(_4461);  // [sem: _4461_sat]
              _4989 = 1.0f - _4401;
              _4990 = 1.0f - _4469;
              _4991 = _4990 * _4990;
              _4994 = ((_4991 * _4991) * _4990) + _4469;
              _4995 = 1.0f - _4988;
              _4996 = _4995 * _4995;
              _5001 = 1.0f - _4464;
              _5002 = _5001 * _5001;
              _5029 = (_4988 * 0.31830987f) * ((((_4469 * ((((_4989 * 34.5f) + -59.0f) * _4989) + 24.5f)) * exp2(-0.0f - (max(((_4989 * 73.2f) + -21.2f), 8.9f) * sqrt(_4466)))) + _4994) + ((((1.0f - ((_4996 * _4996) * (_4995 * 0.75f))) * (1.0f - ((_5002 * _5002) * (_5001 * 0.75f)))) - _4994) * saturate((_4989 * 2.2f) + -0.5f)));
              _5032 = saturate(1.0f - saturate(_4467));  // [sem: expr_sat]
              _5033 = _5032 * _5032;
              _5035 = (_5033 * _5033) * _5032;
              _5038 = _5035 * saturate(_4398 * 50.0f);
              _5039 = 1.0f - _5035;
              _5043 = (_5039 * _4397) + _5038;
              _5044 = (_5039 * _4398) + _5038;
              _5045 = (_5039 * _4399) + _5038;
              if (!(_4301 == 29)) {
                _5047 = saturate(_4462);  // [sem: _4462_sat]
                _5048 = 1.0f - _4400;
                _5060 = (((_4466 * _4401) - _4466) * _4466) + 1.0f;
                _5064 = (_4401 / ((_5060 * _5060) * 3.1415927f)) * (0.5f / ((((_4464 * _5048) + _4400) * _4462) + (_4464 * ((_4462 * _5048) + _4400))));
                _5075 = (max((_5064 * _5043), 0.0f) * _5047);
                _5076 = (max((_5064 * _5044), 0.0f) * _5047);
                _5077 = (max((_5064 * _5045), 0.0f) * _5047);
              } else {
                _5075 = 0.0f;
                _5076 = 0.0f;
                _5077 = 0.0f;
              }
              bool __defer_5074_5120 = false;
              bool __defer_5074_5115 = false;
              if (_4374) {
                if (_4301 == 65) {
                  _5121 = _5075;
                  _5122 = _5076;
                  _5123 = _5077;
                  __defer_5074_5120 = true;
                } else {
                  _5085 = 1.0f - _4406;
                  _5097 = (((_4466 * _4407) - _4466) * _4466) + 1.0f;
                  _5101 = (_4407 / ((_5097 * _5097) * 3.1415927f)) * (0.5f / ((((_4464 * _5085) + _4406) * _4462) + (_4464 * ((_4462 * _5085) + _4406))));
                  _5108 = saturate(_4462) * 0.39990234f;
                  _5116 = ((max((_5101 * _5043), 0.0f) * _5108) + (_5075 * 0.60009766f));
                  _5117 = ((max((_5101 * _5044), 0.0f) * _5108) + (_5076 * 0.60009766f));
                  _5118 = ((max((_5101 * _5045), 0.0f) * _5108) + (_5077 * 0.60009766f));
                  __defer_5074_5115 = true;
                }
              } else {
                _5116 = _5075;
                _5117 = _5076;
                _5118 = _5077;
                __defer_5074_5115 = true;
              }
              if (__defer_5074_5115) {
                if (_4301 == 65) {
                  _5121 = _5116;
                  _5122 = _5117;
                  _5123 = _5118;
                  __defer_5074_5120 = true;
                } else {
                  _5149 = _5116;
                  _5150 = _5117;
                  _5151 = _5118;
                  _5152 = _5029;
                  _5153 = _5029;
                  _5154 = _5029;
                  __defer_4986_5148 = true;
                }
              }
              if (__defer_5074_5120) {
                _5125 = _exposure2.x;
                _5126 = max(1e-06f, _5125);
                _5135 = ((_4988 * 50.265484f) * (pow(_4464, 16.0f))) / (((_5126 * _5126) * 1e+06f) + 1.0f);
                _5222 = ((((_5135 * _4246) - _5029) * _4300) + _5029);
                _5223 = ((((_5135 * _4247) - _5029) * _4300) + _5029);
                _5224 = ((((_5135 * _4248) - _5029) * _4300) + _5029);
                _5225 = _4467;
                _5226 = _4466;
                _5227 = _5121;
                _5228 = _5122;
                _5229 = _5123;
              }
            }
            if (__defer_4986_5148) {
              if (or(_4339, (_4301 == 54))) {
                _5159 = dot(float3(_1771, _1772, _1773), float3(_4336, _4337, _4338)) * 2.0f;
                _5163 = _1771 - (_5159 * _4336);
                _5164 = _1772 - (_5159 * _4337);
                _5165 = _1773 - (_5159 * _4338);
                _5166 = _4446 - _5163;
                _5167 = _4447 - _5164;
                _5168 = _4448 - _5165;
                _5170 = rsqrt(dot(float3(_5166, _5167, _5168), float3(_5166, _5167, _5168)));  // [sem: invLength]
                _5171 = _5166 * _5170;
                _5172 = _5167 * _5170;
                _5173 = _5168 * _5170;
                _5174 = -0.0f - _5163;
                _5175 = -0.0f - _5164;
                _5176 = -0.0f - _5165;
                _5178 = saturate(dot(float3(_4336, _4337, _4338), float3(_5174, _5175, _5176)));  // [sem: expr_sat]
                _5180 = saturate(dot(float3(_4336, _4337, _4338), float3(_5171, _5172, _5173)));  // [sem: expr_sat]
                _5182 = saturate(_4462);  // [sem: _4462_sat]
                _5193 = 1.0f - ((_5180 * _5180) * 0.9f);
                _5196 = (0.03183099f / (_5193 * _5193)) * (0.5f / ((((_5178 * 0.9f) + 0.1f) * _4462) + (_5178 * ((_4462 * 0.9f) + 0.1f))));
                _5222 = _5152;
                _5223 = _5153;
                _5224 = _5154;
                _5225 = dot(float3(_5174, _5175, _5176), float3(_5171, _5172, _5173));
                _5226 = _5180;
                _5227 = (((float(half(max((_5196 * _4246), 0.0f) * _5182)) - _5149) * 0.875f) + _5149);
                _5228 = (((float(half(max((_5196 * _4247), 0.0f) * _5182)) - _5150) * 0.875f) + _5150);
                _5229 = (((float(half(max((_5196 * _4248), 0.0f) * _5182)) - _5151) * 0.875f) + _5151);
              } else {
                _5222 = _5152;
                _5223 = _5153;
                _5224 = _5154;
                _5225 = _4467;
                _5226 = _4466;
                _5227 = _5149;
                _5228 = _5150;
                _5229 = _5151;
              }
            }
          } else {
            _5222 = _4803;
            _5223 = _4804;
            _5224 = _4805;
            _5225 = _4467;
            _5226 = _4466;
            _5227 = _4800;
            _5228 = _4801;
            _5229 = _4802;
          }
          _5251 = select(_4809, _4980, _5227) * _3894;
          _5252 = select(_4809, _4981, _5228) * _3895;
          _5253 = select(_4809, _4982, _5229) * _3896;
          _5261 = _5225;
          _5262 = _5226;
          _5263 = select(_4809, 0.0f, _4797);
          _5264 = select(_4809, 0.0f, _4798);
          _5265 = select(_4809, 0.0f, _4799);
          _5266 = select(_4809, (_5251 + _4977), _5251);
          _5267 = select(_4809, (_5252 + _4978), _5252);
          _5268 = select(_4809, (_5253 + _4979), _5253);
          _5269 = (select(_4809, _4983, (-0.0f - min(-0.0f, (-0.0f - _5222)))) * _3894);
          _5270 = (select(_4809, _4984, (-0.0f - min(-0.0f, (-0.0f - _5223)))) * _3895);
          _5271 = (select(_4809, _4985, (-0.0f - min(-0.0f, (-0.0f - _5224)))) * _3896);
        }
      } else {
        _5261 = _4467;
        _5262 = _4466;
        _5263 = _4797;
        _5264 = _4798;
        _5265 = _4799;
        _5266 = _4800;
        _5267 = _4801;
        _5268 = _4802;
        _5269 = _4803;
        _5270 = _4804;
        _5271 = _4805;
      }
    }
    if (_4429) {
      _5275 = max(0.0f, (0.3f - _4461)) * 0.23190688f;
      _5283 = ((_5275 * _3894) + _5269);
      _5284 = ((_5275 * _3895) + _5270);
      _5285 = ((_5275 * _3896) + _5271);
    } else {
      _5283 = _5269;
      _5284 = _5270;
      _5285 = _5271;
    }
    if (_4308) {
      _5289 = max(0.0f, (0.3f - _4461)) * 0.23190688f;
      _5297 = ((_5289 * _3894) + _5283);
      _5298 = ((_5289 * _3895) + _5284);
      _5299 = ((_5289 * _3896) + _5285);
    } else {
      _5297 = _5283;
      _5298 = _5284;
      _5299 = _5285;
    }
    _5301 = 1.0f - (_5261 * 0.85f);
    bool __defer_5296_5657 = false;
    bool __defer_5296_5638 = false;
    if (_4374) {
      _5305 = max(4.0f, _4434);
      _5306 = _5305 * _5305;
      _5308 = exp2(_5306 * -225.4211f);
      _5313 = exp2(_5306 * -29.807749f);
      _5321 = exp2(_5306 * -7.7149463f);
      _5327 = exp2(_5306 * -2.5444357f);
      _5329 = _5327 * 0.007f;
      _5334 = exp2(_5306 * -0.72497237f);
      _5349 = saturate(dot(float3(_4446, _4447, _4448), float3((-0.0f - _3373), (-0.0f - _3374), (-0.0f - _3375))) + 0.3f) * 0.31830987f;
      _5639 = _3894;
      _5640 = _3895;
      _5641 = _3896;
      _5642 = _5263;
      _5643 = _5264;
      _5644 = _5265;
      _5645 = ((_5349 * ((((((_5313 * 0.1f) + (_5308 * 0.233f)) + (_5321 * 0.118f)) + (_5327 * 0.113f)) + (_5334 * 0.358f)) + (exp2(_5306 * -0.19469568f) * 0.078f))) + _5297);
      _5646 = ((_5349 * (((((_5313 * 0.336f) + (_5308 * 0.455f)) + (_5321 * 0.198f)) + _5329) + (_5334 * 0.004f))) + _5298);
      _5647 = ((_5349 * (((_5313 * 0.344f) + (_5308 * 0.649f)) + _5329)) + _5299);
      __defer_5296_5638 = true;
    } else {
      if (_4472) {
        _5359 = dot(float3(_4246, _4247, _4248), float3(0.212671f, 0.71516f, 0.072169f)) * _4245;
        _5362 = _5359 + (_1702 - (_5359 * _1702));
        _5364 = saturate(_125 + -7.0f);  // [sem: expr_sat]
        _5380 = (((pow(_3894, 1.2f)) - _3894) * _5364) + _3894;
        _5381 = (((pow(_3895, 1.2f)) - _3895) * _5364) + _3895;
        _5382 = (((pow(_3896, 1.2f)) - _3896) * _5364) + _3896;
        _5388 = saturate(abs(dot(float3(_4446, _4447, _4448), float3(_1650, _1651, _1652))));  // [sem: expr_sat]
        _5397 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5388, _4256, saturate(sqrt(sqrt(_4246)))), 0.0f);
        _5400 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5388, _4256, saturate(sqrt(sqrt(_4247)))), 0.0f);
        _5403 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5388, _4256, saturate(sqrt(sqrt(_4248)))), 0.0f);
        _5412 = min(0.99f, _5397.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5413 = min(0.99f, _5400.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5414 = min(0.99f, _5403.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5415 = min(0.99f, _5397.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5416 = min(0.99f, _5400.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5417 = min(0.99f, _5403.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5418 = _5412 * _5412;
        _5419 = _5413 * _5413;
        _5420 = _5414 * _5414;
        _5421 = _5415 * _5415;
        _5422 = _5416 * _5416;
        _5423 = _5417 * _5417;
        _5424 = _5421 * _5415;
        _5425 = _5422 * _5416;
        _5426 = _5423 * _5417;
        _5427 = 1.0f - _5418;
        _5428 = 1.0f - _5419;
        _5429 = 1.0f - _5420;
        _5439 = _5427 * _5427;
        _5440 = _5428 * _5428;
        _5441 = _5429 * _5429;
        _5442 = _5439 * _5427;
        _5443 = _5440 * _5428;
        _5444 = _5441 * _5429;
        _5452 = min(max(_4256, 0.18f), 0.6f);
        _5453 = _5452 * _5452;
        _5454 = _5453 * 0.25f;
        _5455 = _5453 * 4.0f;
        _5457 = (_5413 + _5412) + _5414;
        _5458 = _5412 / _5457;
        _5459 = _5413 / _5457;
        _5460 = _5414 / _5457;
        _5461 = dot(float3(_5453, _5454, _5455), float3(_5458, _5459, _5460));
        _5462 = _5461 * _5461;
        _5466 = (asin(min(max(dot(float3(_1650, _1651, _1652), float3(_1771, _1772, _1773)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1650, _1651, _1652), float3(_4446, _4447, _4448)), -1.0f), 1.0f))) * 0.5f;
        _5467 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5458, _5459, _5460));
        _5477 = _5467 * _5467;
        _5500 = (_5416 + _5415) + _5417;
        _5504 = dot(float3(_5453, _5454, _5455), float3((_5415 / _5500), (_5416 / _5500), (_5417 / _5500)));
        _5508 = sqrt((_5504 * _5504) + (_5462 * 2.0f));
        _5526 = (_5504 * 3.0f) + (_5461 * 2.0f);
        _5533 = (((_5424 + _5415) * ((_5418 * 0.7f) + 1.0f)) * _5508) / ((_5526 * _5424) + _5415);
        _5534 = (((_5425 + _5416) * ((_5419 * 0.7f) + 1.0f)) * _5508) / ((_5526 * _5425) + _5416);
        _5535 = (((_5426 + _5417) * ((_5420 * 0.7f) + 1.0f)) * _5508) / ((_5526 * _5426) + _5417);
        _5539 = _5466 - (((_5477 * (((_5418 * 4.0f) * _5421) + (_5439 * 2.0f))) * (1.0f - ((_5421 * 2.0f) / _5439))) / _5442);
        _5546 = _5466 - (((_5477 * (((_5419 * 4.0f) * _5422) + (_5440 * 2.0f))) * (1.0f - ((_5422 * 2.0f) / _5440))) / _5443);
        _5553 = _5466 - (((_5477 * (((_5420 * 4.0f) * _5423) + (_5441 * 2.0f))) * (1.0f - ((_5423 * 2.0f) / _5441))) / _5444);
        _5561 = (1.0f - _1648) * 2.1f;
        _5582 = (_1648 * 0.31830987f) * saturate(_4461);
        _5639 = _5380;
        _5640 = _5381;
        _5641 = _5382;
        _5642 = (((_5362 * _4450) * _5380) * ((((((_5424 * _5418) / _5442) + ((_5415 * _5418) / _5427)) * _5561) * exp2((((_5539 * _5539) * -0.5f) / ((_5533 * _5533) + _5462)) * 1.442695f)) + _5263));
        _5643 = (((_5362 * _4451) * _5381) * ((((((_5425 * _5419) / _5443) + ((_5416 * _5419) / _5428)) * _5561) * exp2((((_5546 * _5546) * -0.5f) / ((_5534 * _5534) + _5462)) * 1.442695f)) + _5264));
        _5644 = (((_5362 * _4452) * _5382) * ((((((_5426 * _5420) / _5444) + ((_5417 * _5420) / _5429)) * _5561) * exp2((((_5553 * _5553) * -0.5f) / ((_5535 * _5535) + _5462)) * 1.442695f)) + _5265));
        _5645 = (_5582 * _5380);
        _5646 = (_5582 * _5381);
        _5647 = (_5582 * _5382);
        __defer_5296_5638 = true;
      } else {
        if (_4428) {
          if (_4301 == 97) {
            _5658 = ((_5266 * _4450) * _3894);
            _5659 = ((_5267 * _4451) * _3895);
            _5660 = ((_5268 * _4452) * _3896);
            _5661 = (_5297 * _4450);
            _5662 = (_5298 * _4451);
            _5663 = (_5299 * _4452);
            _5664 = _5263;
            _5665 = _5264;
            _5666 = _5265;
            _5667 = _3894;
            _5668 = _3895;
            _5669 = _3896;
            __defer_5296_5657 = true;
          } else {
            if ((uint)((int)(_4301) + (int)(-105)) < (uint)2) {
              _5799 = (_5297 * _4450);
              _5800 = (_5298 * _4451);
              _5801 = (_5299 * _4452);
              _5802 = _5263;
              _5803 = _5264;
              _5804 = _5265;
              _5805 = ((_5266 * _4450) * _3894);
              _5806 = ((_5267 * _4451) * _3895);
              _5807 = ((_5268 * _4452) * _3896);
            } else {
              if (!(_4434 >= 999.9f)) {
                _5613 = ((max(0.002f, _4434) * 0.4f) / ((_4300 * 100.0f) + 0.1f));
              } else {
                _5613 = 1000.0f;
              }
              _5614 = _5613 * _5613;
              _5624 = (((_4300 * 0.25f) * (0.022082746f / (_5301 * _5301))) * max(0.0f, (0.3f - _4461))) * ((exp2(_5614 * -0.48089835f) * 3.0f) + exp2(_5614 * -1.442695f));
              _5639 = _3894;
              _5640 = _3895;
              _5641 = _3896;
              _5642 = _5263;
              _5643 = _5264;
              _5644 = _5265;
              _5645 = (_5624 + _5297);
              _5646 = (_5624 + _5298);
              _5647 = (_5624 + _5299);
              __defer_5296_5638 = true;
            }
          }
        } else {
          _5639 = _3894;
          _5640 = _3895;
          _5641 = _3896;
          _5642 = _5263;
          _5643 = _5264;
          _5644 = _5265;
          _5645 = _5297;
          _5646 = _5298;
          _5647 = _5299;
          __defer_5296_5638 = true;
        }
      }
    }
    if (__defer_5296_5638) {
      _5648 = _5645 * _4450;
      _5649 = _5646 * _4451;
      _5650 = _5647 * _4452;
      _5652 = (_5266 * _4450) * _5639;
      _5654 = (_5267 * _4451) * _5640;
      _5656 = (_5268 * _4452) * _5641;
      if (_4403) {
        _5658 = _5652;
        _5659 = _5654;
        _5660 = _5656;
        _5661 = _5648;
        _5662 = _5649;
        _5663 = _5650;
        _5664 = _5642;
        _5665 = _5643;
        _5666 = _5644;
        _5667 = _5639;
        _5668 = _5640;
        _5669 = _5641;
        __defer_5296_5657 = true;
      } else {
        _5799 = _5648;
        _5800 = _5649;
        _5801 = _5650;
        _5802 = _5642;
        _5803 = _5643;
        _5804 = _5644;
        _5805 = _5652;
        _5806 = _5654;
        _5807 = _5656;
      }
    }
    if (__defer_5296_5657) {
      if (and((_125 < 1000.0f), (_3881 == 0.0h))) {
        if (!(abs(_3374) > 0.99f)) {
          _5677 = -0.0f - _3375;
          _5679 = rsqrt(dot(float3(_5677, 0.0f, _3373), float3(_5677, 0.0f, _3373)));  // [sem: invLength]
          _5683 = (_5679 * _5677);
          _5684 = (_5679 * _3373);
        } else {
          _5683 = 1.0f;
          _5684 = 0.0f;
        }
        _5686 = -0.0f - (_3374 * _5684);
        _5689 = (_5684 * _3373) - (_5683 * _3375);
        _5690 = _5683 * _3374;
        _5692 = rsqrt(dot(float3(_5686, _5689, _5690), float3(_5686, _5689, _5690)));  // [sem: invLength]
        _5700 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5683, 0.0f, _5684), float3(_4036, _4037, _4039)), dot(float3((_5692 * _5686), (_5689 * _5692), (_5692 * _5690)), float3(_4036, _4037, _4039))), 0.0f);
        _5704 = _5700.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5705 = _5700.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5706 = _5700.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5708 = rsqrt(dot(float3(_5704, _5705, _5706), float3(_5704, _5705, _5706)));  // [sem: invLength]
        _5712 = (_5704 * _5708) + _4336;
        _5713 = (_5705 * _5708) + _4337;
        _5714 = (_5706 * _5708) + _4338;
        _5716 = rsqrt(dot(float3(_5712, _5713, _5714), float3(_5712, _5713, _5714)));  // [sem: invLength]
        _5717 = _5712 * _5716;
        _5718 = _5713 * _5716;
        _5719 = _5714 * _5716;
        _5731 = abs(((_106 * 2.0f) * _4317) + -1.0f);
        _5732 = abs(1.0f - ((_107 * 2.0f) * _4318));
        _5735 = saturate(_5731 * _5731);  // [sem: expr_sat]
        _5736 = saturate(_5732 * _5732);  // [sem: expr_sat]
        _5750 = dot(float3((-0.0f - _5717), (-0.0f - _5718), (-0.0f - _5719)), float3(_4446, _4447, _4448));
        _5752 = saturate(dot(float3(_5717, _5718, _5719), float3(_1771, _1772, _1773)));  // [sem: expr_sat]
        _5754 = saturate(1.0f - _5261);  // [sem: expr_sat]
        _5755 = _5754 * _5754;
        _5757 = (_5755 * _5755) * _5754;
        _5773 = 1.0f - ((_5262 * _5262) * 0.9999f);
        _5780 = (max((((3.1830987e-05f / (_5773 * _5773)) * (0.5f / ((((_5752 * 0.9999f) + 0.0001f) * _5750) + (_5752 * ((_5750 * 0.9999f) + 0.0001f))))) * (lerp(_5757, 1.0f, 0.08f))), 0.0f) * saturate(_5750)) + (exp2(log2(saturate(dot(float3(_1771, _1772, _1773), float3(_5717, _5718, _5719)))) * 1024.0f) * 50.0f);
        _5785 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5736 * _5736) * (3.0f - (_5736 * 2.0f)))) * (1.0f - ((_5735 * _5735) * (3.0f - (_5735 * 2.0f)))));
        _5799 = _5661;
        _5800 = _5662;
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5666;
        _5805 = ((((_5785 * _4450) * _5667) * _5780) + _5658);
        _5806 = ((((_5785 * _4451) * _5668) * _5780) + _5659);
        _5807 = ((((_5785 * _4452) * _5669) * _5780) + _5660);
      } else {
        _5799 = _5661;
        _5800 = _5662;
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5666;
        _5805 = _5658;
        _5806 = _5659;
        _5807 = _5660;
      }
    }
    _5814 = _5799 + _3882;
    _5815 = _5800 + _3883;
    _5816 = _5801 + _3884;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_121 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1771, _1772, _1773),
          float3(_4446, _4447, _4448),
          float3(float(select(_1725, _208, _3928)), float(select(_1725, _209, _3929)), float(select(_1725, _210, _3930))),
          _4461,
          float3(_3894, _3895, _3896),
          float3(_4450, _4451, _4452));
      _5814 += _rndx_ft.x;
      _5815 += _rndx_ft.y;
      _5816 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5818 = _frameNumber.x;
    _5819 = (uint)((uint)(_5818)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5819)) + (uint)((uint)(_103)))) | (int)((int)((uint)((uint)(_5819)) + (uint)((uint)(_105))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_103) >> 5), ((int)(_105) >> 5))] = float4((half)(half(_5814)), (half)(half(_5815)), (half)(half(_5816)), 1.0f);
    }
    _5834 = ((uint)(_4301 & 24) > (uint)23);
    if (_4377) {
      _5851 = saturate(exp2((_4372 * _4372) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5841 = _cavityParams.z;
      _5851 = select((_5841 > 0.0f), select(_190, 0.0f, _1765), 1.0f);  // [sem: expr_sat]
    }
    _5853 = _cavityParams.x;
    _5858 = _underwaterLightExtinction;
    if (!(_5858 == 0.0f)) {
      _5862 = _atmosphereSeaBaseline;
      _5864 = _viewPos.y;
      _5865 = _underwaterExtinctionStartDepth;
      _5868 = _underwaterExtinctionEndDepth;
      _5873 = saturate(((_5862 - _5865) - _5864) / (_5868 - _5865));  // [sem: expr_sat]
    } else {
      _5873 = 0.0f;  // [sem: expr_sat]
    }
    _5875 = _underwatertExtinctionScale.x;
    _5880 = _exposure0.x;
    _5882 = _inverseExposureBoostMax;
    _5886 = exp2(((-0.0f - ((_5858 * _5873) * _5875)) / min(_5882, max(1.0f, _5880))) * 1.442695f);
    _5899 = select(_4374, 1.0f, (select((_5853 == 0.0f), 1.0f, _5851) * select(and(_189, _5834), (1.0f - _1765), 1.0f)));
    _5903 = min(60000.0f, ((((_3592 * _3329) * _3597) - min(0.0f, (-0.0f - (_5805 * _5886)))) * _5899));
    _5904 = min(60000.0f, ((((_3593 * _3330) * _3597) - min(0.0f, (-0.0f - (_5806 * _5886)))) * _5899));
    _5905 = min(60000.0f, ((((_3594 * _3331) * _3597) - min(0.0f, (-0.0f - (_5807 * _5886)))) * _5899));
    _5907 = _renderParams.x;
    _5908 = 1.0f - _5907;
    _5915 = half((_5907 * _4246) + _5908);
    _5916 = half((_5907 * _4247) + _5908);
    _5917 = half((_5907 * _4248) + _5908);
    _5918 = _4301 & -5;
    if (!or(((uint)((int)(_4301) + (int)(-53)) < (uint)2), (_5918 == 33))) {
      if (_5918 == 51) {
        _5934 = _3881;
        _5935 = saturate(((float(_5915) + float(_5916)) + float(_5917)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5934 = _3881;
        _5935 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5934 = 0.0h;
      _5935 = 1.0f;  // [sem: expr_sat]
    }
    _5936 = float(_5934);
    _5937 = float(_5915);
    _5938 = float(_5916);
    _5939 = float(_5917);
    _5945 = (0.7f / min(max(max(max(_5937, _5938), _5939), 0.01f), 0.7f)) * _5935;
    _5952 = ((_5945 * _5937) + -0.04f) * _5936;
    _5953 = ((_5945 * _5938) + -0.04f) * _5936;
    _5954 = ((_5945 * _5939) + -0.04f) * _5936;
    _5955 = _5952 + 0.04f;
    _5956 = _5953 + 0.04f;
    _5957 = _5954 + 0.04f;
    if (or(_4403, or(_4471, or(_4470, or((_4301 == 33), (_4301 == 53)))))) {
      _5969 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1779), (1.0f - max(0.02f, float(_281)))), 0.0f);
      _5973 = _5969.x;
      _5974 = _5969.y;
    } else {
      _5973 = _3590;
      _5974 = _3591;
    }
    _5978 = (_5973 * _5955) + _5974;
    _5979 = (_5973 * _5956) + _5974;
    _5980 = (_5973 * _5957) + _5974;
    _5982 = (1.0f - _5973) - _5974;
    _5989 = ((0.96f - _5952) * 0.04761905f) + _5955;
    _5990 = ((0.96f - _5953) * 0.04761905f) + _5956;
    _5991 = ((0.96f - _5954) * 0.04761905f) + _5957;
    _6008 = saturate(1.0f - _3876);  // [sem: expr_sat]
    _6009 = (((_5978 * _5989) / (1.0f - (_5982 * _5989))) * _5982) * _6008;
    _6010 = (((_5979 * _5990) / (1.0f - (_5982 * _5990))) * _5982) * _6008;
    _6011 = (((_5980 * _5991) / (1.0f - (_5982 * _5991))) * _5982) * _6008;
    _6022 = float(1.0h - _5934);
    _6032 = half(((_6022 * _5937) * saturate((1.0f - _5978) - _6009)) + _6009);
    _6033 = half(((_6022 * _5938) * saturate((1.0f - _5979) - _6010)) + _6010);
    _6034 = half(((_6022 * _5939) * saturate((1.0f - _5980) - _6011)) + _6011);
    _6035 = (_4301 == 65);
    if (_6035) {
      _6043 = _exposure2.x;
      _6044 = max(1e-06f, _6043);
      _6052 = (exp2(log2(saturate(dot(float3(_4284, _4285, _4286), float3(_1771, _1772, _1773)))) * 16.0f) * 50.265484f) / (((_6044 * _6044) * 1e+06f) + 1.0f);
      _6069 = (((((float(_6032) * _5814) * _6052) - _5814) * _1729) + _5814);
      _6070 = (((((float(_6033) * _5815) * _6052) - _5815) * _1729) + _5815);
      _6071 = (((((float(_6034) * _5816) * _6052) - _5816) * _1729) + _5816);
    } else {
      _6069 = _5814;
      _6070 = _5815;
      _6071 = _5816;
    }
    _6073 = _renderParams2.x;
    if (and(_4374, (_6073 == 0.0f))) {
      _6087 = true;
      _6088 = (half)(exp2((half)((half)(log2(_6032)) * 0.5h)));
      _6089 = (half)(exp2((half)((half)(log2(_6033)) * 0.5h)));
      _6090 = (half)(exp2((half)((half)(log2(_6034)) * 0.5h)));
    } else {
      _6087 = false;
      _6088 = _6032;
      _6089 = _6033;
      _6090 = _6034;
    }
    _6091 = float(_6088);
    _6092 = float(_6089);
    _6093 = float(_6090);
    _6097 = (min(65535.0f, _5802) + _3885) + (_6091 * _6069);
    _6098 = (min(65535.0f, _5803) + _3886) + (_6092 * _6070);
    _6099 = (min(65535.0f, _5804) + _3887) + (_6093 * _6071);
    _6128 = exp2((saturate(_1106) * 20.0f) + -8.0f) + -0.00390625f;
    _6129 = _6128 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6130 = _6128 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6131 = _6128 * select((_1105 < 0.04045f), (_1105 * 0.07739938f), exp2(log2((_1105 + 0.055f) * 0.94786733f) * 2.4f));
    _6144 = ((_6129 * 0.61312f) + (_6130 * 0.33951f)) + (_6131 * 0.04737f);
    _6145 = ((_6129 * 0.0702f) + (_6130 * 0.91636f)) + (_6131 * 0.01345f);
    _6146 = ((_6129 * 0.02062f) + (_6130 * 0.10958f)) + (_6131 * 0.8698f);
    if (_1035) {
      _6152 = (_6144 + _6097);
      _6153 = (_6145 + _6098);
      _6154 = (_6146 + _6099);
    } else {
      _6152 = _6097;
      _6153 = _6098;
      _6154 = _6099;
    }
    _6164 = (_6152 * select(_6087, _6091, 1.0f)) + (_5936 * _5903);
    _6165 = (_6153 * select(_6087, _6092, 1.0f)) + (_5936 * _5904);
    _6166 = (_6154 * select(_6087, _6093, 1.0f)) + (_5936 * _5905);
    if (!_146) {
      _6168 = QuadReadLaneAt(_6164, 0);
      _6169 = QuadReadLaneAt(_6165, 0);
      _6170 = QuadReadLaneAt(_6166, 0);
      _6171 = QuadReadLaneAt(_6164, 1);
      _6172 = QuadReadLaneAt(_6165, 1);
      _6173 = QuadReadLaneAt(_6166, 1);
      _6177 = QuadReadLaneAt(_6164, 2);
      _6178 = QuadReadLaneAt(_6165, 2);
      _6179 = QuadReadLaneAt(_6166, 2);
      _6183 = QuadReadLaneAt(_6164, 3);
      _6184 = QuadReadLaneAt(_6165, 3);
      _6185 = QuadReadLaneAt(_6166, 3);
      _6193 = ((((_6171 + _6168) + _6177) + _6183) * 0.25f);
      _6194 = ((((_6172 + _6169) + _6178) + _6184) * 0.25f);
      _6195 = ((((_6173 + _6170) + _6179) + _6185) * 0.25f);
    } else {
      _6193 = _6164;
      _6194 = _6165;
      _6195 = _6166;
    }
    _6198 = ((((int)(_103) | (int)(_105)) & 1) == 0);
    [branch]
    if (_6198) {
      _6200 = dot(float3(_6193, _6194, _6195), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_103) >> 1), ((int)(_105) >> 1))] = float4(min(60000.0f, _6193), min(60000.0f, _6194), min(60000.0f, _6195), min(60000.0f, select((_2365 != 0), (-0.0f - _6200), _6200)));
    }
    if (!_146) {
      _6213 = QuadReadLaneAt(_5903, 0);
      _6214 = QuadReadLaneAt(_5904, 0);
      _6215 = QuadReadLaneAt(_5905, 0);
      _6216 = QuadReadLaneAt(_5903, 1);
      _6217 = QuadReadLaneAt(_5904, 1);
      _6218 = QuadReadLaneAt(_5905, 1);
      _6222 = QuadReadLaneAt(_5903, 2);
      _6223 = QuadReadLaneAt(_5904, 2);
      _6224 = QuadReadLaneAt(_5905, 2);
      _6228 = QuadReadLaneAt(_5903, 3);
      _6229 = QuadReadLaneAt(_5904, 3);
      _6230 = QuadReadLaneAt(_5905, 3);
      _6238 = ((((_6216 + _6213) + _6222) + _6228) * 0.25f);
      _6239 = ((((_6217 + _6214) + _6223) + _6229) * 0.25f);
      _6240 = ((((_6218 + _6215) + _6224) + _6230) * 0.25f);
    } else {
      _6238 = _5903;
      _6239 = _5904;
      _6240 = _5905;
    }
    _6255 = _isPhotosensitiveMode_isAllolwBlood;
    _6260 = _exposure0.y;
    _6263 = (min(_6260, 20.0f) * 0.04f) * select(((_6255 & 2) != 0), 0.02f, 1.0f);
    _6264 = _6263 * 0.25f;
    _6271 = max(min(60000.0f, (_6264 * (pow(_6238, 1.25f)))), 1e-05f);
    _6272 = max(min(60000.0f, (_6264 * (pow(_6239, 1.25f)))), 1e-05f);
    _6273 = max(min(60000.0f, (_6264 * (pow(_6240, 1.25f)))), 1e-05f);
    _6279 = (max(max(_6271, _6272), _6273) + min(min(_6271, _6272), _6273)) * 0.5f;
    _6283 = min(_6279, 100.0f);
    _6287 = (float)((int)(_103));
    _6288 = (float)((int)(_105));
    _6292 = _bufferSizeAndInvSize.z;
    _6293 = _bufferSizeAndInvSize.w;
    _6295 = _glareSourceSpecularSize.x;
    _6296 = _glareSourceSpecularSize.y;
    _6297 = (float)((uint)((uint)(_6295)));
    _6298 = (float)((uint)((uint)(_6296)));
    _6299 = _6297 * _6292;
    _6301 = _6298 * _6293;
    _6305 = (int)(floor(_6299 * (_6287 + 1.0f)));
    _6306 = (int)(floor(_6301 * (_6288 + 1.0f)));
    if (_6198) {
      [branch]
      if (and((_6306 != ((int)(floor(_6301 * (_6288 + -1.0f))))), (_6305 != ((int)(floor(_6299 * (_6287 + -1.0f))))))) {
        _6326 = ((((float)((int)(_6305))) + 0.5f) / _6297) + _1855;
        _6327 = ((((float)((int)(_6306))) + 0.5f) / _6298) - _1856;
        _6329 = _glareSourceSpecularHistoryWeight;
        _6339 = select(or(or((_6326 < 0.0f), (_6326 > 1.0f)), or((_6327 < 0.0f), (_6327 > 1.0f))), 1.0f, saturate(max(_6329, max(_2569, saturate(1.0f - (saturate(_2399) * 2.0f))))));
        _6341 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6305, _6306, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6351 = max(min(60000.0f, (_6341.x * _6263)), 1e-05f);
        _6352 = max(min(60000.0f, (_6341.y * _6263)), 1e-05f);
        _6353 = max(min(60000.0f, (_6341.z * _6263)), 1e-05f);
        _6359 = (max(max(_6351, _6352), _6353) + min(min(_6351, _6352), _6353)) * 0.5f;
        _6363 = min(_6359, 100.0f);
        _6370 = min(60000.0f, ((_6363 * (_6351 / _6359)) + (_6283 * (_6271 / _6279))));
        _6371 = min(60000.0f, ((_6363 * (_6352 / _6359)) + (_6283 * (_6272 / _6279))));
        _6372 = min(60000.0f, ((_6363 * (_6353 / _6359)) + (_6283 * (_6273 / _6279))));
        [branch]
        if (_6339 < 1.0f) {
          _6377 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6326, _6327), 0.0f);
          _6384 = min(0.0f, (-0.0f - _6377.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6385 = min(0.0f, (-0.0f - _6377.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6386 = min(0.0f, (-0.0f - _6377.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6397 = (((_6384 + _6370) * _6339) - _6384);
          _6398 = (((_6385 + _6371) * _6339) - _6385);
          _6399 = (((_6386 + _6372) * _6339) - _6386);
        } else {
          _6397 = _6370;
          _6398 = _6371;
          _6399 = _6372;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6305, _6306)] = float3(_6397, _6398, _6399);
      }
    }
    if (_5834) {
      _6411 = and((_5934 == 0.0h), and(and((_6088 < 0.010002136h), (_6089 < 0.010002136h)), (_6090 < 0.010002136h)));
    } else {
      _6411 = false;
    }
    _6412 = (_4301 == 96);
    if (or(or(_5834, or(_4408, or(_6412, _4374))), and((_125 <= 10.0f), _4403))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_103, _105)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5903)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5904)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5905)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3343)))))));
      _6438 = _enableSpecularBlur;
      bool __defer_6419_6444 = false;
      if (or(_4374, (_6438 != 0))) {
        if (!_6035) {
          __defer_6419_6444 = true;
        } else {
          _6453 = _6152;
          _6454 = _6153;
          _6455 = _6154;
        }
      } else {
        if (or(_6412, _4408)) {
          __defer_6419_6444 = true;
        } else {
          _6453 = _6152;
          _6454 = _6153;
          _6455 = _6154;
        }
      }
      if (__defer_6419_6444) {
        _6453 = (_6152 + _5903);
        _6454 = (_6153 + _5904);
        _6455 = (_6154 + _5905);
      }
    } else {
      _6453 = (_6152 + _5903);
      _6454 = (_6153 + _5904);
      _6455 = (_6154 + _5905);
    }
    if (and(_1035, ((uint)((int)(_4301) + (int)(-51)) > (uint)16))) {
      _6460 = dot(float3(_6144, _6145, _6146), float3(0.212671f, 0.71516f, 0.072169f));
      _6464 = max((max(_6460, 1.0f) / max(_6460, 0.1f)), 0.0f);
      _6475 = ((_6453 - _6144) + (_6464 * _6144));
      _6476 = ((_6454 - _6145) + (_6464 * _6145));
      _6477 = ((_6455 - _6146) + (_6464 * _6146));
    } else {
      _6475 = _6453;
      _6476 = _6454;
      _6477 = _6455;
    }
    _6478 = min(60000.0f, _6475);
    _6479 = min(60000.0f, _6476);
    _6480 = min(60000.0f, _6477);
    if (!_130) {
      [branch]
      if (_6411) {
        _6485 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].x;
        _6486 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].y;
        _6487 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].z;
        _6492 = (_6485 + _6478);
        _6493 = (_6486 + _6479);
        _6494 = (_6487 + _6480);
      } else {
        _6492 = _6478;
        _6493 = _6479;
        _6494 = _6480;
      }
      _6496 = _renderParams.y;
      if (!(_6496 == 0.0f)) {
        _6500 = _exposure3.w;
        _6503 = dot(float3(_6492, _6493, _6494), float3(0.212671f, 0.71516f, 0.072169f));
        _6504 = min((max(0.01f, _6500) * 4096.0f), _6503);
        _6508 = max(1e-09f, _6503);
        _6513 = ((_6504 * _6492) / _6508);
        _6514 = ((_6504 * _6493) / _6508);
        _6515 = ((_6504 * _6494) / _6508);
      } else {
        _6513 = _6492;
        _6514 = _6493;
        _6515 = _6494;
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
        _6513 *= _rndx_ao;
        _6514 *= _rndx_ao;
        _6515 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_103, _105)] = float4(_6513, _6514, _6515, 1.0f);
    }
  }
}
