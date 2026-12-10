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
  half _281;
  half _282;
  half _283;
  half _284;
  half _285;
  int _472;
  half _514;
  half _515;
  half _516;
  half _517;
  half _525;
  half _526;
  half _527;
  half _528;
  int _529;
  int _530;
  float _531;
  float _532;
  bool _643;
  bool _644;
  float _874;
  float _875;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  float _1141;
  float _1142;
  float _1143;
  float _1144;
  int _1150;
  half _1151;
  float _1152;
  float _1153;
  float _1154;
  float _1155;
  float _1183;
  half _1184;
  float _1193;
  float _1212;
  float _1213;
  float _1220;
  half _1221;
  float _1222;
  float _1223;
  float _1224;
  float _1226;
  half _1227;
  float _1228;
  float _1229;
  float _1230;
  half _1242;
  float _1264;
  float _1583;
  float _1649;
  half _1650;
  float _1651;
  float _1652;
  float _1653;
  int _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  bool _1715;
  bool _1716;
  bool _1719;
  bool _1720;
  bool _1721;
  float _1739;
  float _1750;
  float _1751;
  half _1761;
  half _1762;
  half _1763;
  half _1764;
  half _1765;
  float _1766;
  float _1767;
  float _1779;
  bool _1802;
  float _1811;
  float _1852;
  float _1853;
  float _1941;
  float _2019;
  float _2198;
  float _2199;
  float _2200;
  float _2201;
  int _2202;
  float _2365;
  int _2366;
  float _2423;
  float _2435;
  float _2468;
  float _2555;
  float _2556;
  float _2557;
  float _2558;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2567;
  float _2568;
  float _2569;
  float _2570;
  float _2571;
  float _2597;
  float _2622;
  bool _2636;
  half _2679;
  int _2680;
  float _2681;
  float _2682;
  float _2683;
  float _2701;
  float _2805;
  float _2824;
  float _2828;
  float _2852;
  float _2958;
  bool _2959;
  float _2960;
  float _2977;
  float _2986;
  float _3003;
  float _3117;
  int _3118;
  int _3119;
  float _3120;
  float _3121;
  float _3122;
  float _3123;
  float _3285;
  float _3286;
  float _3287;
  float _3288;
  float _3369;
  float _3382;
  float _3383;
  float _3384;
  float _3438;
  float _3439;
  float _3503;
  float _3504;
  float _3505;
  float _3574;
  float _3575;
  float _3576;
  float _3591;
  float _3592;
  float _3593;
  float _3594;
  float _3595;
  bool _3657;
  bool _3658;
  float _3696;
  float _3697;
  float _3698;
  float _3699;
  float _3765;
  float _3768;
  float _3769;
  float _3770;
  float _3771;
  float _3806;
  float _3807;
  float _3808;
  float _3823;
  float _3824;
  float _3825;
  float _3826;
  float _3855;
  float _3856;
  float _3857;
  float _3858;
  float _3859;
  half _3866;
  half _3867;
  half _3868;
  half _3869;
  half _3870;
  float _3871;
  float _3877;
  half _3878;
  half _3879;
  half _3880;
  half _3881;
  half _3882;
  float _3883;
  float _3884;
  float _3885;
  float _3886;
  float _3887;
  float _3888;
  half _3929;
  half _3930;
  half _3931;
  float _3946;
  float _3947;
  float _3948;
  float _3972;
  float _4006;
  float _4030;
  float _4095;
  float _4193;
  float _4194;
  float _4195;
  bool _4258;
  bool _4278;
  bool _4280;
  bool _4281;
  float _4304;
  int _4305;
  float _4306;
  float _4307;
  float _4308;
  float _4309;
  float _4356;
  float _4357;
  float _4394;
  float _4401;
  float _4402;
  float _4403;
  bool _4429;
  bool _4432;
  bool _4433;
  float _4450;
  float _4451;
  float _4452;
  float _4492;
  float _4634;
  float _4800;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4806;
  float _4807;
  float _4808;
  float _4980;
  float _4981;
  float _4982;
  float _4983;
  float _4984;
  float _4985;
  float _4986;
  float _4987;
  float _4988;
  float _5078;
  float _5079;
  float _5080;
  float _5119;
  float _5120;
  float _5121;
  float _5124;
  float _5125;
  float _5126;
  float _5152;
  float _5153;
  float _5154;
  float _5155;
  float _5156;
  float _5157;
  float _5225;
  float _5226;
  float _5227;
  float _5228;
  float _5229;
  float _5230;
  float _5231;
  float _5232;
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
  float _5274;
  float _5286;
  float _5287;
  float _5288;
  float _5300;
  float _5301;
  float _5302;
  float _5616;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5647;
  float _5648;
  float _5649;
  float _5650;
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
  float _5672;
  float _5686;
  float _5687;
  float _5802;
  float _5803;
  float _5804;
  float _5805;
  float _5806;
  float _5807;
  float _5808;
  float _5809;
  float _5810;
  float _5854;
  float _5891;
  float _5892;
  float _5893;
  float _6058;
  float _6059;
  float _6060;
  float _6061;
  float _6062;
  float _6063;
  float _6080;
  float _6373;
  float _6374;
  float _6375;
  half _6414;
  float _6415;
  float _6453;
  float _6454;
  float _6549;
  float _6550;
  float _6551;
  bool _6567;
  half _6568;
  half _6569;
  half _6570;
  float _6632;
  float _6633;
  float _6634;
  float _6673;
  float _6674;
  float _6675;
  float _6718;
  float _6719;
  float _6720;
  float _6877;
  float _6878;
  float _6879;
  bool _6891;
  float _6933;
  float _6934;
  float _6935;
  float _6955;
  float _6956;
  float _6957;
  float _6972;
  float _6973;
  float _6974;
  float _6993;
  float _6994;
  float _6995;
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
  int _212;
  half _226;
  half _227;
  float _232;
  float _233;
  float _237;
  float _239;
  float _246;
  float _247;
  float _248;
  float _250;
  float _253;
  float _254;
  float _255;
  float _256;
  float _263;
  float _264;
  float _265;
  half _287;
  half _288;
  half _289;
  half _290;
  half _294;
  half _295;
  half _296;
  half _312;
  half _313;
  half _314;
  bool _319;
  half _321;
  int _324;
  float _327;
  uint _339;
  uint _347;
  uint _355;
  uint _363;
  uint _371;
  uint _379;
  uint _387;
  uint _395;
  uint _403;
  uint _411;
  uint _419;
  uint _427;
  uint _435;
  uint _443;
  uint _451;
  uint _459;
  float _483;
  int _501;
  int _502;
  float _507;
  float _508;
  int4 _535;
  int _540;
  int _544;
  int _548;
  int _552;
  float _557;
  float _562;
  float _563;
  float _564;
  float _565;
  float _578;
  float _579;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _590;
  float _591;
  int _592;
  int _593;
  int _594;
  int _595;
  float _646;
  float _651;
  float _653;
  bool _680;
  int4 _709;
  float _728;
  float _729;
  float _730;
  float _732;
  float _736;
  float _737;
  float _738;
  float _754;
  float _755;
  float _756;
  float _758;
  float _777;
  float _778;
  float _779;
  float _781;
  float _800;
  float _801;
  float _802;
  float _804;
  bool _809;
  float _810;
  float _823;
  float _824;
  float _825;
  float _826;
  float _831;
  float _834;
  float _837;
  float _840;
  float _843;
  int _863;
  float _876;
  float _877;
  float _878;
  float _879;
  float _880;
  float _881;
  float _882;
  float _883;
  bool _892;
  float _909;
  float _910;
  float _911;
  float _912;
  float _913;
  float _914;
  float _919;
  float _920;
  float _921;
  float _922;
  float _926;
  float _935;
  float _936;
  float _937;
  float _938;
  half4 _940;
  uint _950;
  half4 _951;
  uint _964;
  half4 _965;
  half4 _978;
  float _988;
  float _989;
  float _990;
  float4 _992;
  float4 _999;
  float4 _1009;
  float4 _1019;
  bool _1036;
  float _1038;
  float _1040;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1047;
  float _1048;
  float _1049;
  float _1050;
  float _1052;
  float _1053;
  float _1054;
  float _1055;
  float _1057;
  float _1058;
  float _1059;
  float _1060;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1081;
  float _1082;
  float _1083;
  float _1084;
  bool _1085;
  bool _1087;
  bool _1091;
  float4 _1098;
  uint _1126;
  int _1128;
  float4 _1135;
  float _1136;
  float _1137;
  float _1146;
  bool _1157;
  bool _1158;
  bool _1159;
  int _1162;
  float _1165;
  float _1168;
  float _1196;
  float _1197;
  float _1199;
  float _1200;
  float _1201;
  float _1215;
  float _1232;
  float _1236;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1248;
  float _1249;
  float _1251;
  int _1255;
  int _1259;
  float _1265;
  float _1269;
  float _1270;
  float _1271;
  float _1272;
  float _1276;
  float _1282;
  float _1284;
  float _1286;
  float _1288;
  float _1289;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1298;
  float _1299;
  float _1310;
  float _1315;
  float _1316;
  float _1320;
  float _1321;
  float _1325;
  float _1337;
  float _1341;
  float _1363;
  float _1373;
  float _1374;
  float _1375;
  float _1384;
  float2 _1393;
  float2 _1396;
  float2 _1399;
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
  float _1421;
  float _1431;
  float _1432;
  float _1433;
  float _1434;
  float _1435;
  float _1436;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  float _1466;
  float _1489;
  float _1493;
  float _1497;
  float _1515;
  float _1522;
  float _1523;
  float _1524;
  float _1533;
  float _1540;
  float _1547;
  float _1575;
  float _1576;
  float _1577;
  float _1578;
  float _1593;
  float _1594;
  float _1595;
  float4 _1597;
  float4 _1604;
  float4 _1614;
  float4 _1624;
  float _1638;
  float _1667;
  float _1668;
  float _1669;
  half2 _1671;
  half2 _1678;
  half2 _1687;
  half2 _1696;
  float _1703;
  bool _1707;
  bool _1712;
  float _1724;
  bool _1726;
  bool _1727;
  float _1730;
  bool _1732;
  bool _1734;
  uint _1741;
  half _1752;
  bool _1756;
  int _1768;
  bool _1769;
  bool _1770;
  bool _1771;
  float _1772;
  float _1773;
  float _1774;
  float _1775;
  float _1780;
  int _1781;
  bool _1782;
  float _1813;
  float _1814;
  float _1815;
  float _1817;
  float _1818;
  float _1819;
  float _1821;
  float _1822;
  float _1823;
  float _1825;
  float _1826;
  float _1827;
  float _1839;
  float2 _1846;
  float _1855;
  float _1856;
  float _1857;
  float _1858;
  float _1859;
  float _1867;
  float _1869;
  float _1870;
  float _1873;
  float _1874;
  int _1877;
  int _1878;
  float _1879;
  float _1880;
  float _1883;
  float _1884;
  float _1885;
  float _1886;
  int4 _1888;
  int _1911;
  float _1932;
  float _1933;
  float _1934;
  float _1936;
  float _1937;
  float _1938;
  float _1947;
  float _1948;
  float _1949;
  float _1950;
  float _1951;
  float _1952;
  float _1956;
  float _1973;
  float _1974;
  float _1977;
  bool _1992;
  float _1994;
  float _1996;
  bool _2000;
  float _2003;
  float _2004;
  float _2005;
  float _2025;
  float _2030;
  float _2031;
  float _2032;
  float _2033;
  float _2034;
  float _2035;
  float _2036;
  float _2037;
  float _2039;
  float _2052;
  float _2053;
  float _2054;
  float _2055;
  int _2057;
  int _2058;
  int _2059;
  int _2060;
  bool _2082;
  int _2084;
  bool _2086;
  int _2088;
  bool _2090;
  int _2092;
  bool _2094;
  bool _2107;
  bool _2109;
  bool _2118;
  bool _2140;
  int4 _2204;
  float _2223;
  float _2224;
  float _2225;
  float _2227;
  float _2232;
  float _2247;
  float _2248;
  float _2249;
  float _2251;
  float _2256;
  float _2271;
  float _2272;
  float _2273;
  float _2275;
  float _2280;
  float _2295;
  float _2296;
  float _2297;
  float _2299;
  float _2304;
  float _2307;
  float _2324;
  float _2325;
  float _2326;
  float _2327;
  float _2332;
  float _2334;
  float _2336;
  float _2338;
  float _2340;
  float _2341;
  float _2342;
  float _2343;
  int _2346;
  int _2347;
  int _2355;
  int _2357;
  float _2368;
  float _2370;
  float _2373;
  float _2376;
  uint _2377;
  half4 _2379;
  uint _2384;
  half4 _2385;
  half4 _2390;
  half4 _2395;
  float _2400;
  float _2409;
  float _2414;
  float _2425;
  float _2427;
  float _2430;
  bool _2431;
  bool _2436;
  float _2437;
  float4 _2440;
  float _2445;
  float _2448;
  float _2450;
  float _2451;
  float _2452;
  float _2453;
  float _2463;
  float _2509;
  float _2510;
  float _2511;
  float _2527;
  float _2528;
  float _2529;
  float _2534;
  float _2550;
  float _2578;
  float _2579;
  float _2580;
  float _2588;
  float _2589;
  float _2590;
  float _2598;
  float _2604;
  float _2614;
  float _2615;
  float _2616;
  float _2617;
  bool _2628;
  bool _2638;
  half _2641;
  uint _2664;
  int _2666;
  float4 _2673;
  float _2674;
  float _2675;
  float _2684;
  float _2685;
  float _2689;
  float _2692;
  float _2704;
  float _2705;
  float _2707;
  float _2708;
  float _2709;
  float _2711;
  float _2712;
  float _2713;
  float _2715;
  float _2716;
  float _2717;
  float _2719;
  float _2720;
  float _2721;
  float _2723;
  float _2727;
  float _2731;
  float _2733;
  float _2741;
  float _2742;
  float _2743;
  float _2744;
  float _2745;
  float _2746;
  float _2747;
  float _2754;
  int _2756;
  bool _2759;
  float _2761;
  float _2762;
  float _2763;
  float _2764;
  float _2765;
  float _2767;
  float _2770;
  float _2796;
  float _2807;
  float _2813;
  float _2830;
  float _2834;
  float _2838;
  float _2853;
  float _2854;
  float _2867;
  float _2868;
  float _2869;
  float _2870;
  float _2887;
  float _2888;
  float _2889;
  float _2890;
  float _2910;
  float _2919;
  float _2926;
  float _2928;
  float _2944;
  float _2961;
  float _2962;
  bool _2964;
  float _2982;
  float _2996;
  float _3004;
  int _3005;
  bool _3006;
  float _3013;
  float _3014;
  float _3017;
  float _3018;
  int _3021;
  int _3022;
  float _3023;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  float _3028;
  float _3029;
  float _3030;
  float _3031;
  float _3032;
  float _3035;
  float _3038;
  int4 _3054;
  int _3061;
  float _3090;
  float _3091;
  float _3092;
  float _3093;
  uint _3124;
  half4 _3126;
  float _3139;
  uint _3145;
  half4 _3146;
  float _3159;
  half4 _3169;
  float _3182;
  half4 _3192;
  float _3205;
  float _3223;
  float _3224;
  float _3225;
  float _3234;
  float _3243;
  float _3244;
  float _3246;
  float _3253;
  float _3291;
  float _3293;
  float _3300;
  float _3304;
  float _3305;
  float _3312;
  float _3320;
  float _3330;
  float _3331;
  float _3332;
  float _3344;
  float _3349;
  bool _3350;
  int _3352;
  float _3359;
  float _3371;
  bool _3372;
  float _3373;
  float _3374;
  float _3375;
  float _3376;
  float _3386;
  float _3387;
  float _3388;
  bool _3390;
  float _3391;
  float _3392;
  float _3393;
  float2 _3408;
  float2 _3414;
  float _3421;
  float _3422;
  float _3424;
  float _3432;
  float _3434;
  float _3441;
  float _3444;
  float _3445;
  float _3447;
  float _3452;
  float _3453;
  float _3454;
  float _3455;
  float _3456;
  float _3457;
  float4 _3462;
  float _3466;
  float _3467;
  float _3468;
  float _3470;
  float _3474;
  float _3475;
  float _3476;
  float _3478;
  float2 _3491;
  float _3498;
  float _3511;
  float2 _3516;
  float2 _3521;
  float _3525;
  float _3527;
  float _3544;
  float _3548;
  float _3549;
  float _3550;
  float _3557;
  float2 _3581;
  float _3598;
  float _3600;
  float _3602;
  float _3604;
  float _3605;
  float _3606;
  float _3607;
  float _3628;
  float _3630;
  float _3631;
  float _3632;
  float4 _3638;
  int _3662;
  bool _3668;
  int _3671;
  int _3672;
  float _3678;
  float _3679;
  float4 _3690;
  float _3701;
  float _3703;
  float _3706;
  float _3709;
  float _3722;
  float _3723;
  float _3724;
  float _3729;
  int _3731;
  float _3734;
  float _3745;
  float _3763;
  float _3775;
  bool _3776;
  float _3779;
  float _3827;
  float _3828;
  float _3829;
  float _3834;
  float _3837;
  float _3844;
  float _3845;
  half4 _3890;
  float _3895;
  float _3896;
  float _3897;
  uint _3901;
  float _3917;
  float _3918;
  float _3919;
  float _3921;
  float _3933;
  bool _3934;
  float _3937;
  float _3940;
  float _3941;
  float _3943;
  float _3944;
  float _3951;
  float _3955;
  float _3957;
  float _3961;
  float _3963;
  float _3964;
  float _3967;
  float _3974;
  float _3979;
  float _3981;
  float _3989;
  float _3991;
  float _3995;
  float _3997;
  float _3998;
  float _4001;
  float _4008;
  float _4013;
  float _4015;
  float _4021;
  float _4022;
  float _4023;
  float _4024;
  float _4032;
  float _4034;
  float _4035;
  float _4036;
  float _4037;
  float _4038;
  float _4039;
  float _4040;
  float _4046;
  float _4051;
  float _4053;
  float _4057;
  float _4065;
  float _4072;
  float2 _4100;
  int _4104;
  float _4117;
  float _4118;
  float _4122;
  float _4124;
  float _4140;
  float _4141;
  float _4142;
  float _4158;
  float _4160;
  float _4166;
  float _4174;
  float _4178;
  float _4181;
  float _4187;
  float _4206;
  float _4207;
  float _4215;
  float _4217;
  float _4224;
  float _4225;
  float _4226;
  float _4227;
  float _4243;
  float _4244;
  float _4245;
  float _4247;
  float _4249;
  float _4250;
  float _4251;
  float _4252;
  float _4260;
  float _4261;
  bool _4264;
  bool _4267;
  bool _4275;
  float _4288;
  float _4289;
  float _4290;
  uint16_t _4292;
  bool _4312;
  float _4316;
  float _4317;
  float _4318;
  float _4319;
  float _4321;
  float _4322;
  float _4330;
  float _4335;
  float _4336;
  float _4337;
  float _4339;
  float _4340;
  float _4341;
  float _4342;
  bool _4343;
  float _4347;
  float _4363;
  float _4373;
  float _4374;
  float _4375;
  float _4376;
  int _4377;
  bool _4378;
  bool _4381;
  float _4384;
  float _4395;
  float _4404;
  float _4405;
  bool _4407;
  float _4409;
  float _4410;
  float _4411;
  bool _4412;
  float _4438;
  float _4441;
  float _4444;
  float _4445;
  float _4447;
  float _4448;
  float _4453;
  float _4454;
  float _4455;
  float _4456;
  float _4457;
  float _4458;
  float _4460;
  float _4461;
  float _4462;
  float _4463;
  float _4464;
  float _4465;
  float _4467;
  float _4469;
  float _4470;
  float _4472;
  bool _4473;
  bool _4474;
  bool _4475;
  float _4477;
  float _4479;
  int _4483;
  int _4487;
  float _4506;
  float _4510;
  float4 _4515;
  float _4522;
  float _4523;
  float _4524;
  float _4525;
  float _4536;
  float _4537;
  float _4543;
  float _4547;
  float _4548;
  float _4549;
  float _4553;
  float _4554;
  float _4555;
  float _4562;
  float _4566;
  float _4571;
  float _4573;
  float _4575;
  int _4577;
  float _4582;
  float _4584;
  float _4585;
  float _4587;
  float _4588;
  float _4589;
  float _4590;
  float _4591;
  float _4595;
  float _4596;
  float _4597;
  float _4598;
  float _4600;
  float _4606;
  float _4612;
  float _4613;
  float _4619;
  float _4622;
  float _4638;
  float _4647;
  float _4652;
  float _4658;
  float _4659;
  float _4663;
  float _4664;
  float _4669;
  float _4681;
  float _4685;
  float _4695;
  float _4696;
  float _4700;
  float _4702;
  float _4703;
  float _4719;
  float _4726;
  float _4736;
  float _4747;
  float _4752;
  float _4771;
  float _4773;
  float _4775;
  float _4777;
  float _4784;
  float _4785;
  float _4786;
  float _4796;
  float _4797;
  float _4798;
  bool _4810;
  bool _4811;
  bool _4812;
  float _4819;
  float _4827;
  float _4833;
  float _4834;
  float _4835;
  float _4836;
  float _4837;
  float _4838;
  float _4839;
  float _4846;
  float _4859;
  float _4862;
  float _4863;
  float _4865;
  float _4868;
  float _4869;
  float _4870;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4878;
  float _4879;
  float _4891;
  float _4895;
  float _4899;
  float _4900;
  float _4901;
  float _4902;
  float _4914;
  float _4918;
  float _4934;
  float _4939;
  float _4940;
  float _4950;
  float _4975;
  float _4991;
  float _4992;
  float _4993;
  float _4994;
  float _4997;
  float _4998;
  float _4999;
  float _5004;
  float _5005;
  float _5032;
  float _5035;
  float _5036;
  float _5038;
  float _5041;
  float _5042;
  float _5046;
  float _5047;
  float _5048;
  float _5050;
  float _5051;
  float _5063;
  float _5067;
  float _5088;
  float _5100;
  float _5104;
  float _5111;
  float _5128;
  float _5129;
  float _5138;
  float _5162;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5170;
  float _5171;
  float _5173;
  float _5174;
  float _5175;
  float _5176;
  float _5177;
  float _5178;
  float _5179;
  float _5181;
  float _5183;
  float _5185;
  float _5196;
  float _5199;
  float _5254;
  float _5255;
  float _5256;
  float _5278;
  float _5292;
  float _5304;
  float _5308;
  float _5309;
  float _5311;
  float _5316;
  float _5324;
  float _5330;
  float _5332;
  float _5337;
  float _5352;
  float _5362;
  float _5365;
  float _5367;
  float _5383;
  float _5384;
  float _5385;
  float _5391;
  float2 _5400;
  float2 _5403;
  float2 _5406;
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
  float _5432;
  float _5442;
  float _5443;
  float _5444;
  float _5445;
  float _5446;
  float _5447;
  float _5455;
  float _5456;
  float _5457;
  float _5458;
  float _5460;
  float _5461;
  float _5462;
  float _5463;
  float _5464;
  float _5465;
  float _5469;
  float _5470;
  float _5480;
  float _5503;
  float _5507;
  float _5511;
  float _5529;
  float _5536;
  float _5537;
  float _5538;
  float _5542;
  float _5549;
  float _5556;
  float _5564;
  float _5585;
  float _5617;
  float _5627;
  float _5651;
  float _5652;
  float _5653;
  float _5655;
  float _5657;
  float _5659;
  float _5680;
  float _5682;
  float _5689;
  float _5692;
  float _5693;
  float _5695;
  float4 _5703;
  float _5707;
  float _5708;
  float _5709;
  float _5711;
  float _5715;
  float _5716;
  float _5717;
  float _5719;
  float _5720;
  float _5721;
  float _5722;
  float _5734;
  float _5735;
  float _5738;
  float _5739;
  float _5753;
  float _5755;
  float _5757;
  float _5758;
  float _5760;
  float _5776;
  float _5783;
  float _5788;
  float _5817;
  float _5818;
  float _5819;
  int _5821;
  uint _5822;
  bool _5837;
  float _5844;
  float _5856;
  float _5876;
  float _5878;
  float _5882;
  float _5885;
  float _5886;
  float _5888;
  float _5889;
  float _5899;
  float _5902;
  float _5903;
  float _5907;
  float _5914;
  float _5915;
  float _5916;
  float _5917;
  float _5918;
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
  float _5947;
  float _5972;
  float _5973;
  float _5974;
  float _5975;
  float _5988;
  float _5989;
  float _5990;
  float _5991;
  float _5992;
  float _5993;
  float _5994;
  float _5996;
  float _6001;
  float _6003;
  float _6006;
  float _6009;
  float _6020;
  float _6021;
  float _6027;
  float _6038;
  float _6065;
  float _6069;
  float _6071;
  float _6072;
  float _6075;
  float _6082;
  float _6087;
  float _6089;
  float _6093;
  bool _6110;
  float _6111;
  float _6113;
  float _6114;
  float _6115;
  float _6124;
  float _6125;
  float _6135;
  float _6138;
  float _6144;
  float _6154;
  float _6160;
  float _6161;
  float _6162;
  float _6169;
  float _6171;
  float _6175;
  float _6176;
  float _6177;
  float _6181;
  float _6182;
  float _6183;
  float _6184;
  float _6186;
  float _6187;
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
  float _6202;
  float _6234;
  float _6235;
  float _6236;
  float _6237;
  float _6256;
  float _6257;
  float _6258;
  float _6259;
  float _6280;
  float _6281;
  float _6286;
  float _6295;
  float _6297;
  float _6302;
  float _6309;
  float _6310;
  float _6311;
  float _6324;
  float _6325;
  float _6326;
  float _6330;
  float _6334;
  float _6350;
  float _6351;
  float _6352;
  float _6353;
  float _6355;
  float _6360;
  float _6362;
  float _6365;
  float _6376;
  float _6383;
  float _6384;
  float _6385;
  float _6387;
  float _6388;
  half _6395;
  half _6396;
  half _6397;
  int _6398;
  float _6416;
  float _6417;
  float _6418;
  float _6419;
  float _6425;
  float _6432;
  float _6433;
  float _6434;
  float _6435;
  float _6436;
  float _6437;
  float2 _6449;
  float _6458;
  float _6459;
  float _6460;
  float _6462;
  float _6469;
  float _6470;
  float _6471;
  float _6488;
  float _6489;
  float _6490;
  float _6491;
  float _6502;
  half _6512;
  half _6513;
  half _6514;
  bool _6515;
  float _6523;
  float _6524;
  float _6532;
  float _6553;
  float _6571;
  float _6572;
  float _6573;
  float _6577;
  float _6578;
  float _6579;
  float _6608;
  float _6609;
  float _6610;
  float _6611;
  float _6624;
  float _6625;
  float _6626;
  float _6644;
  float _6645;
  float _6646;
  float _6648;
  float _6649;
  float _6650;
  float _6651;
  float _6652;
  float _6653;
  float _6657;
  float _6658;
  float _6659;
  float _6663;
  float _6664;
  float _6665;
  bool _6678;
  float _6680;
  float _6693;
  float _6694;
  float _6695;
  float _6696;
  float _6697;
  float _6698;
  float _6702;
  float _6703;
  float _6704;
  float _6708;
  float _6709;
  float _6710;
  int _6735;
  float _6740;
  float _6743;
  float _6744;
  float _6751;
  float _6752;
  float _6753;
  float _6759;
  float _6763;
  float _6767;
  float _6768;
  float _6772;
  float _6773;
  int _6775;
  int _6776;
  float _6777;
  float _6778;
  float _6779;
  float _6781;
  int _6785;
  int _6786;
  float _6806;
  float _6807;
  float _6809;
  float _6819;
  float3 _6821;
  float _6831;
  float _6832;
  float _6833;
  float _6839;
  float _6843;
  float _6850;
  float _6851;
  float _6852;
  float3 _6857;
  float _6864;
  float _6865;
  float _6866;
  bool _6892;
  int _6918;
  float _6940;
  float _6944;
  float _6958;
  float _6959;
  float _6960;
  float _6965;
  float _6966;
  float _6967;
  float _6976;
  float _6980;
  float _6983;
  float _6984;
  float _6988;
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
    _212 = _119.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_212 == 24)) {
      _226 = ((half)(_181 * 2.0h)) + -1.0h;
      _227 = ((half)(_185 * 2.0h)) + -1.0h;
      _232 = float(_226 + _227) * 0.5f;
      _233 = float(_226 - _227) * 0.5f;
      _237 = (1.0f - abs(_232)) - abs(_233);
      _239 = rsqrt(dot(float3(_232, _233, _237), float3(_232, _233, _237)));  // [sem: invLength]
      _246 = float(_208);
      _247 = float(_209);
      _248 = float(_210);
      _250 = select((_210 >= 0.0h), 1.0f, -1.0f);
      _253 = -0.0f - (1.0f / (_250 + _248));
      _254 = _247 * _253;
      _255 = _254 * _246;
      _256 = _250 * _246;
      _263 = float(half(_239 * _232));
      _264 = float(half(_239 * _233));
      _265 = float(half(_239 * _237));
      _281 = (half)(half(((float)((uint)((uint)(_148.z & 255)))) * 0.003921569f));
      _282 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_148.z)) >> 8) & 255)))) * 0.003921569f));
      _283 = (half)(half(mad(_265, _246, mad(_264, _255, (_263 * (((_256 * _246) * _253) + 1.0f))))));
      _284 = (half)(half(mad(_265, _247, mad(_264, ((_254 * _247) + _250), ((_263 * _250) * _255)))));
      _285 = (half)(half(mad(_265, _248, mad(_264, (-0.0f - _247), (-0.0f - (_256 * _263))))));
    } else {
      _281 = _185;
      _282 = _181;
      _283 = _208;
      _284 = _209;
      _285 = _210;
    }
    _287 = rsqrt((half)(dot(half3(_283, _284, _285), half3(_283, _284, _285))));  // [sem: invLength]
    _288 = _287 * _283;
    _289 = _287 * _284;
    _290 = _287 * _285;
    _294 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    _295 = saturate((half)(_167 * _167));  // [sem: expr_sat]
    _296 = saturate((half)(_172 * _172));  // [sem: expr_sat]
    _312 = saturate((half)(((half)(((half)(_295 * 0.3395996h)) + ((half)(_294 * 0.61328125h)))) + ((half)(_296 * 0.04736328h))));
    _313 = saturate((half)(((half)(((half)(_295 * 0.9165039h)) + ((half)(_294 * 0.07019043h)))) + ((half)(_296 * 0.013450623h))));
    _314 = saturate((half)(((half)(((half)(_295 * 0.109558105h)) + ((half)(_294 * 0.020614624h)))) + ((half)(_296 * 0.8696289h))));
    bool __defer_280_513 = false;
    if ((uint)((int)(_121) + (int)(-65)) < (uint)2) {
      _514 = _176;
      _515 = _208;
      _516 = _209;
      _517 = _210;
      __defer_280_513 = true;
    } else {
      _319 = (_121 == 29);
      _321 = select(or((_121 == 24), _319), 0.0f, _176);
      if (_319) {
        _324 = _frameNumber.x;
        _327 = _bufferSizeAndInvSize.x;
        _339 = (uint)((uint)((_327 * ((float)((int)(_105)))) + ((float)((int)(_103))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_324)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_324)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_324)) >> 5) + (int)(-939442524))));
        _347 = (uint)((uint)((((int)((uint)((uint)((uint)(_339)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_339)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_339)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_324));
        _355 = (uint)((uint)((((int)((uint)((uint)((uint)(_347)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_347)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_347)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_339));
        _363 = (uint)((uint)((((int)((uint)((uint)((uint)(_355)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_355)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_355)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_347));
        _371 = (uint)((uint)((((int)((uint)((uint)((uint)(_363)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_363)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_363)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_355));
        _379 = (uint)((uint)((((int)((uint)((uint)((uint)(_371)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_371)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_371)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_363));
        _387 = (uint)((uint)((((int)((uint)((uint)((uint)(_379)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_379)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_379)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_371));
        _395 = (uint)((uint)((((int)((uint)((uint)((uint)(_387)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_387)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_387)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_379));
        _403 = (uint)((uint)((((int)((uint)((uint)((uint)(_395)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_395)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_395)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_387));
        _411 = (uint)((uint)((((int)((uint)((uint)((uint)(_403)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_403)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_403)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_395));
        _419 = (uint)((uint)((((int)((uint)((uint)((uint)(_411)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_411)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_411)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_403));
        _427 = (uint)((uint)((((int)((uint)((uint)((uint)(_419)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_419)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_419)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_411));
        _435 = (uint)((uint)((((int)((uint)((uint)((uint)(_427)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_427)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_427)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_419));
        _443 = (uint)((uint)((((int)((uint)((uint)((uint)(_435)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_435)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_435)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_427));
        _451 = (uint)((uint)((((int)((uint)((uint)((uint)(_443)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_443)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_443)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_435));
        _459 = (uint)((uint)((((int)((uint)((uint)((uint)(_451)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_451)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_451)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_443));
        if ((_451 & 16777215) == 0) {
          _472 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_459)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_459)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_459)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_451))));
        } else {
          _472 = _451;
        }
        _483 = _bufferSizeAndInvSize.y;
        _501 = (int)(min(max(((((saturate(1.0f - (_125 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_472)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_327 * 0.5f) + -2.0f)));
        _502 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_105)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_483 * 0.5f) + -2.0f)));
        _507 = _bufferSizeAndInvSize.z;
        _508 = _bufferSizeAndInvSize.w;
        _525 = _321;
        _526 = _288;
        _527 = _289;
        _528 = _290;
        _529 = _501;
        _530 = _502;
        _531 = ((_507 * 2.0f) * (((float)((int)(_501))) + 0.5f));
        _532 = ((_508 * 2.0f) * (((float)((int)(_502))) + 0.5f));
      } else {
        _514 = _321;
        _515 = _288;
        _516 = _289;
        _517 = _290;
        __defer_280_513 = true;
      }
    }
    if (__defer_280_513) {
      _525 = _514;
      _526 = _515;
      _527 = _516;
      _528 = _517;
      _529 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
      _530 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_105)))) + (uint)(-1))) >> 1);
      _531 = _113;
      _532 = _114;
    }
    _535 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_531, _532));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _540 = (uint)((uint)(_535.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _544 = (uint)((uint)(_535.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _548 = (uint)((uint)(_535.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _552 = (uint)((uint)(_535.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _557 = _nearFarProj.x;
    _562 = _557 / max(1e-07f, (((float)((uint)((uint)(_535.w & 16777215)))) * 5.960465e-08f));
    _563 = _557 / max(1e-07f, (((float)((uint)((uint)(_535.z & 16777215)))) * 5.960465e-08f));
    _564 = _557 / max(1e-07f, (((float)((uint)((uint)(_535.x & 16777215)))) * 5.960465e-08f));
    _565 = _557 / max(1e-07f, (((float)((uint)((uint)(_535.y & 16777215)))) * 5.960465e-08f));
    _578 = _temporalReprojectionParams.y;
    _579 = (max(0.0f, (_125 + -1.0f)) * 0.05f) * _578;
    _584 = max(0.0f, (abs(_125 - _562) - _579));
    _585 = max(0.0f, (abs(_125 - _563) - _579));
    _586 = max(0.0f, (abs(_125 - _564) - _579));
    _587 = max(0.0f, (abs(_125 - _565) - _579));
    _588 = _584 * _584;
    _589 = _585 * _585;
    _590 = _586 * _586;
    _591 = _587 * _587;
    _592 = _540 & 127;
    _593 = _544 & 127;
    _594 = _548 & 127;
    _595 = _552 & 127;
    bool __defer_524_640 = false;
    if ((uint)_121 > (uint)11) {
      if (!or((_121 == 40), or(((uint)_121 < (uint)21), (_121 == 107)))) {
        __defer_524_640 = true;
      } else {
        _643 = true;
        _644 = true;
      }
    } else {
      if (!(_212 == 6)) {
        __defer_524_640 = true;
      } else {
        _643 = true;
        _644 = true;
      }
    }
    if (__defer_524_640) {
      _643 = false;
      _644 = (_121 == 29);
    }
    _646 = _125 * _125;
    _651 = (_646 * 0.2f) + 1.0f;
    _653 = select(_644, -7.213475f, -72.13475f) * (1.0f / ((select(_644, 0.05f, 0.01f) * _646) + 1.0f));
    _680 = or((_212 == 66), (_121 == 52));
    _709 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_531, _532));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _728 = min(1.0f, ((((float)((uint)((uint)(_709.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _729 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _730 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _732 = rsqrt(dot(float3(_728, _729, _730), float3(_728, _729, _730)));  // [sem: invLength]
    _736 = float(_526);
    _737 = float(_527);
    _738 = float(_528);
    _754 = min(1.0f, ((((float)((uint)((uint)(_709.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _755 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _758 = rsqrt(dot(float3(_754, _755, _756), float3(_754, _755, _756)));  // [sem: invLength]
    _777 = min(1.0f, ((((float)((uint)((uint)(_709.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _778 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _781 = rsqrt(dot(float3(_777, _778, _779), float3(_777, _778, _779)));  // [sem: invLength]
    _800 = min(1.0f, ((((float)((uint)((uint)(_709.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _801 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _802 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_709.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _804 = rsqrt(dot(float3(_800, _801, _802), float3(_800, _801, _802)));  // [sem: invLength]
    _809 = (_121 == 29);
    _810 = select(_809, 8192.0f, 256.0f);
    _823 = exp2(log2(saturate(dot(float3(_736, _737, _738), float3((_732 * _728), (_732 * _729), (_732 * _730))))) * _810);
    _824 = exp2(log2(saturate(dot(float3(_736, _737, _738), float3((_758 * _754), (_758 * _755), (_758 * _756))))) * _810);
    _825 = exp2(log2(saturate(dot(float3(_736, _737, _738), float3((_781 * _777), (_781 * _778), (_781 * _779))))) * _810);
    _826 = exp2(log2(saturate(dot(float3(_736, _737, _738), float3((_804 * _800), (_804 * _801), (_804 * _802))))) * _810);
    _831 = 1.0f / max(1e-06f, (((_824 + _823) + _825) + _826));
    _834 = ((select(or((_562 > 1e+06f), (_588 > _651)), 0.0f, exp2(_653 * _588)) * ((float)((bool)(!(_680 ^ or(((_540 & 126) == 66), (_592 == 52))))))) * _823) * _831;
    _837 = ((select(or((_563 > 1e+06f), (_589 > _651)), 0.0f, exp2(_653 * _589)) * ((float)((bool)(!(_680 ^ or(((_544 & 126) == 66), (_593 == 52))))))) * _824) * _831;
    _840 = ((select(or((_564 > 1e+06f), (_590 > _651)), 0.0f, exp2(_653 * _590)) * ((float)((bool)(!(_680 ^ or(((_548 & 126) == 66), (_594 == 52))))))) * _825) * _831;
    _843 = ((select(or((_565 > 1e+06f), (_591 > _651)), 0.0f, exp2(_653 * _591)) * ((float)((bool)(!(_680 ^ or(((_552 & 126) == 66), (_595 == 52))))))) * _826) * _831;
    if (_809) {
      _874 = abs(((((float)((int)(_103))) * 0.5f) + -0.25f) - ((float)((int)(_529))));
      _875 = abs(((((float)((int)(_105))) * 0.5f) + -0.25f) - ((float)((int)(_530))));
    } else {
      _863 = _frameNumber.x;
      _874 = (((float)((uint)((uint)((uint)((uint)(_103)) - (uint)((uint)((uint)(_529)) << 1)) - (uint)((uint)(_863 & 1))))) * 0.5f);
      _875 = (((float)((uint)((uint)((uint)((uint)(_105)) - (uint)((uint)((uint)(_530)) << 1)) - (uint)((uint)(((uint)((uint)(_863)) >> 1) & 1))))) * 0.5f);
    }
    _876 = saturate(_874);  // [sem: _874_sat]
    _877 = saturate(_875);  // [sem: _875_sat]
    _878 = 1.0f - _876;
    _879 = 1.0f - _877;
    _880 = _879 * _878;
    _881 = _879 * _876;
    _882 = _878 * _877;
    _883 = _877 * _876;
    _892 = and((_121 != 29), and((_843 == 0.0f), and((_840 == 0.0f), and((_834 == 0.0f), (_837 == 0.0f)))));
    _909 = saturate(_880 * select(_892, ((float)((bool)(_562 < 1e+06f))), _834));  // [sem: expr_sat]
    _910 = saturate(_881 * select(_892, ((float)((bool)(_563 < 1e+06f))), _837));  // [sem: expr_sat]
    _911 = saturate(_882 * select(_892, ((float)((bool)(_564 < 1e+06f))), _840));  // [sem: expr_sat]
    _912 = saturate(_883 * select(_892, ((float)((bool)(_565 < 1e+06f))), _843));  // [sem: expr_sat]
    _913 = dot(float4(_909, _910, _911, _912), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _914 = max(0.0f, _913);
    _919 = saturate(_909 / _914);  // [sem: expr_sat]
    _920 = saturate(_910 / _914);  // [sem: expr_sat]
    _921 = saturate(_911 / _914);  // [sem: expr_sat]
    _922 = saturate(_912 / _914);  // [sem: expr_sat]
    _926 = (float)((bool)(and(or(or(or((_595 == 40), or((_595 == 6), or((_595 == 107), ((uint)((int)(_595) + (int)(-12)) < (uint)9)))), or(or((_594 == 40), or((_594 == 6), or((_594 == 107), ((uint)((int)(_594) + (int)(-12)) < (uint)9)))), or(or((_592 == 40), or((_592 == 6), or((_592 == 107), ((uint)((int)(_592) + (int)(-12)) < (uint)9)))), or((_593 == 40), or((_593 == 6), or((_593 == 107), ((uint)((int)(_593) + (int)(-12)) < (uint)9))))))), _643), (_913 < 0.0001f))));
    _935 = ((_880 - _919) * _926) + _919;
    _936 = ((_881 - _920) * _926) + _920;
    _937 = ((_882 - _921) * _926) + _921;
    _938 = ((_883 - _922) * _926) + _922;
    _940 = __3__36__0__0__g_diffuseResult.Load(int3(_529, _530, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _950 = (uint)((uint)(_529)) + (uint)(1);
    _951 = __3__36__0__0__g_diffuseResult.Load(int3(_950, _530, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _964 = (uint)((uint)(_530)) + (uint)(1);
    _965 = __3__36__0__0__g_diffuseResult.Load(int3(_529, _964, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _978 = __3__36__0__0__g_diffuseResult.Load(int3(_950, _964, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _988 = (((float(_951.x) * _936) + (float(_940.x) * _935)) + (float(_965.x) * _937)) + (float(_978.x) * _938);
    _989 = (((float(_951.y) * _936) + (float(_940.y) * _935)) + (float(_965.y) * _937)) + (float(_978.y) * _938);
    _990 = (((float(_951.z) * _936) + (float(_940.z) * _935)) + (float(_965.z) * _937)) + (float(_978.z) * _938);
    _992 = __3__36__0__0__g_specularResult.Load(int3(_529, _530, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _999 = __3__36__0__0__g_specularResult.Load(int3(_950, _530, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1009 = __3__36__0__0__g_specularResult.Load(int3(_529, _964, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1019 = __3__36__0__0__g_specularResult.Load(int3(_950, _964, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1036 = or(((uint)((int)(_121) + (int)(-27)) < (uint)2), or((_121 == 26), or(((uint)((int)(_121) + (int)(-105)) < (uint)2), _190)));
    _1038 = (_113 * 2.0f) + -1.0f;
    _1040 = 1.0f - (_114 * 2.0f);
    _1042 = _invViewProjRelative[0].x;
    _1043 = _invViewProjRelative[1].x;
    _1044 = _invViewProjRelative[2].x;
    _1045 = _invViewProjRelative[3].x;
    _1047 = _invViewProjRelative[0].y;
    _1048 = _invViewProjRelative[1].y;
    _1049 = _invViewProjRelative[2].y;
    _1050 = _invViewProjRelative[3].y;
    _1052 = _invViewProjRelative[0].z;
    _1053 = _invViewProjRelative[1].z;
    _1054 = _invViewProjRelative[2].z;
    _1055 = _invViewProjRelative[3].z;
    _1057 = _invViewProjRelative[0].w;
    _1058 = _invViewProjRelative[1].w;
    _1059 = _invViewProjRelative[2].w;
    _1060 = _invViewProjRelative[3].w;
    _1076 = mad(_1055, _124, mad(_1050, _1040, (_1045 * _1038))) + _1060;
    _1077 = (mad(_1052, _124, mad(_1047, _1040, (_1042 * _1038))) + _1057) / _1076;
    _1078 = (mad(_1053, _124, mad(_1048, _1040, (_1043 * _1038))) + _1058) / _1076;
    _1079 = (mad(_1054, _124, mad(_1049, _1040, (_1044 * _1038))) + _1059) / _1076;
    _1081 = rsqrt(dot(float3(_1077, _1078, _1079), float3(_1077, _1078, _1079)));  // [sem: invLength]
    _1082 = _1081 * _1077;
    _1083 = _1081 * _1078;
    _1084 = _1081 * _1079;
    _1085 = (_121 == 33);
    _1087 = (_121 == 53);
    _1091 = (_121 == 54);
    if (or(or(_1091, or((_212 == 64), or(_1087, or(_1085, _680)))), or((_121 == 55), _1036))) {
      _1098 = __3__36__0__0__g_character.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_character_load]
      _1104 = _1098.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = _1098.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1106 = _1098.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1107 = _1098.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1104 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1106 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1107 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1103_1123 = false;
    if (!_1085) {
      if (_1087) {
        if ((((int)((uint)((_1106 * 255.0f) + 0.5f))) & 224) == 0) {
          _1150 = 51;
          _1151 = _525;
          _1152 = 0.0f;
          _1153 = 0.0f;
          _1154 = 0.0f;
          _1155 = 0.0f;
        } else {
          __defer_1103_1123 = true;
        }
      } else {
        if (_1091) {
          if ((((int)((uint)((_1106 * 255.0f) + 0.5f))) & 127) == 0) {
            _1150 = 51;
            _1151 = _525;
            _1152 = 0.0f;
            _1153 = 0.0f;
            _1154 = 0.0f;
            _1155 = 0.0f;
          } else {
            _1150 = 54;
            _1151 = _525;
            _1152 = 0.0f;
            _1153 = 0.0f;
            _1154 = 0.0f;
            _1155 = 0.0f;
          }
        } else {
          _1150 = _121;
          _1151 = _525;
          _1152 = 0.0f;
          _1153 = 0.0f;
          _1154 = 0.0f;
          _1155 = 0.0f;
        }
      }
    } else {
      __defer_1103_1123 = true;
    }
    if (__defer_1103_1123) {
      _1126 = (uint)((_1106 * 255.0f) + 0.5f);
      _1128 = ((uint)((uint)(_1126)) >> 5) & 7;
      if (!(_1128 == 0)) {
        _1135 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1128) + (int)(1)))];
        _1136 = _1135.x;
        _1137 = _1135.y;
        _1141 = min((1.0f - _1137), _1136);
        _1142 = (((float)((uint)((uint)(_1126 & 31)))) * 0.032258064f);
        _1143 = _1137;
        _1144 = _1136;
      } else {
        _1141 = 0.0f;
        _1142 = 0.0f;
        _1143 = 0.0f;
        _1144 = 0.0f;
      }
      _1146 = _effectiveMetallicForVelvet;
      _1150 = _121;
      _1151 = (half)(half(_1146 * _1144));
      _1152 = _1141;
      _1153 = _1142;
      _1154 = _1143;
      _1155 = _1144;
    }
    _1157 = ((_1150 & 126) == 66);
    _1158 = (_1150 == 52);
    _1159 = or(_1158, _1157);
    bool __defer_1149_1225 = false;
    bool __defer_1149_1219 = false;
    bool __defer_1149_1192 = false;
    bool __defer_1149_1182 = false;
    if (_1159) {
      _1162 = _frameNumber.x;
      _1165 = (float)((uint)((uint)(((int)((uint)((uint)(_1162)) * (uint)(73))) & 127)));
      _1168 = float(_1151);
      bool __defer_1160_1181 = false;
      if (or(_1158, (_1150 == 67))) {
        if (!(_1168 > (frac(frac(dot(float2(((_1165 * 32.665f) + _106), ((_1165 * 11.815f) + _107)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1158) {
            _1193 = 1.0f;
            __defer_1149_1192 = true;
          } else {
            __defer_1160_1181 = true;
          }
        } else {
          _1649 = _1168;
          _1650 = 0.0h;
          _1651 = _736;
          _1652 = _737;
          _1653 = _738;
          _1654 = 51;
          _1655 = _988;
          _1656 = _989;
          _1657 = _990;
          _1658 = 0.0f;
          _1659 = 0.0f;
          _1660 = 0.0f;
        }
      } else {
        __defer_1160_1181 = true;
      }
      if (__defer_1160_1181) {
        if (_1157) {
          _1220 = _1168;
          _1221 = 0.0h;
          _1222 = ((_1104 * 2.0f) + -1.0f);
          _1223 = ((_1105 * 2.0f) + -1.0f);
          _1224 = ((_1106 * 2.0f) + -1.0f);
          __defer_1149_1219 = true;
        } else {
          _1183 = _1168;
          _1184 = 0.0h;
          __defer_1149_1182 = true;
        }
      }
    } else {
      _1183 = 0.0f;
      _1184 = _1151;
      __defer_1149_1182 = true;
    }
    if (__defer_1149_1182) {
      if (_1158) {
        _1193 = _1183;
        __defer_1149_1192 = true;
      } else {
        _1220 = _1183;
        _1221 = _1184;
        _1222 = _736;
        _1223 = _737;
        _1224 = _738;
        __defer_1149_1219 = true;
      }
    }
    if (__defer_1149_1192) {
      _1196 = (_1104 * 2.0f) + -1.0f;
      _1197 = (_1105 * 2.0f) + -1.0f;
      _1199 = 1.0f - abs(_1196);
      _1200 = abs(_1197);
      _1201 = _1199 - _1200;
      if (!(_1201 >= 0.0f)) {
        _1212 = ((1.0f - _1200) * select((_1196 >= 0.0f), 1.0f, -1.0f));
        _1213 = (_1199 * select((_1197 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1212 = _1196;
        _1213 = _1197;
      }
      _1215 = rsqrt(dot(float3(_1212, _1213, _1201), float3(_1212, _1213, _1201)));  // [sem: invLength]
      _1226 = _1193;
      _1227 = 0.0h;
      _1228 = (_1215 * _1212);
      _1229 = (_1215 * _1213);
      _1230 = (_1215 * _1201);
      __defer_1149_1225 = true;
    }
    if (__defer_1149_1219) {
      if (_1159) {
        _1226 = _1220;
        _1227 = _1221;
        _1228 = _1222;
        _1229 = _1223;
        _1230 = _1224;
        __defer_1149_1225 = true;
      } else {
        _1649 = _1220;
        _1650 = _1221;
        _1651 = _1222;
        _1652 = _1223;
        _1653 = _1224;
        _1654 = _1150;
        _1655 = _988;
        _1656 = _989;
        _1657 = _990;
        _1658 = 0.0f;
        _1659 = 0.0f;
        _1660 = 0.0f;
      }
    }
    if (__defer_1149_1225) {
      _1232 = _renderParams.z;
      if (!(_1232 > 0.0f)) {
        _1236 = _renderParams2.y;
        if (!(_1236 > 0.0f)) {
          _1242 = (half)(saturate((half)(_282 + 0.15002441h)));
        } else {
          _1242 = _282;
        }
      } else {
        _1242 = _282;
      }
      _1243 = float(_1242);
      _1244 = float(_312);
      _1245 = float(_313);
      _1246 = float(_314);
      _1247 = -0.0f - _1082;
      _1248 = -0.0f - _1083;
      _1249 = -0.0f - _1084;
      _1251 = _bevelParams.y;
      if (_1158) {
        _1255 = _globalLightParams.z;
        _1259 = _globalLightParams.w;
        _1264 = (((asfloat(_1255) * _1243) + _1251) + (asfloat(_1259) * float(_281)));
      } else {
        _1264 = _1251;
      }
      _1265 = dot(float3(_1228, _1229, _1230), float3(_1247, _1248, _1249));
      _1269 = _1247 - (_1265 * _1228);
      _1270 = _1248 - (_1265 * _1229);
      _1271 = _1249 - (_1265 * _1230);
      _1272 = dot(float3(_1269, _1270, _1271), float3(_1269, _1270, _1271));
      _1276 = rsqrt((_1272 * _1272) + 0.0001f) * _1272;
      _1282 = _debugNormal.y;
      _1284 = _1243 * _1243;
      _1286 = _variableRateShadingParams.z;
      _1288 = saturate(_1286 * _1284);  // [sem: expr_sat]
      _1289 = _variableRateShadingParams.w;
      _1291 = saturate(_1289 * _1284);  // [sem: expr_sat]
      _1292 = log2(_1244);
      _1293 = log2(_1245);
      _1294 = log2(_1246);
      _1298 = _1265 * 2.0f;
      _1299 = _1298 - _1264;
      _1310 = (1.3870968f - (_1276 * 0.516129f)) * sqrt(saturate((_1276 * 0.5f) + 0.5f));
      _1315 = 1.0f - sqrt(saturate(1.0f - (_1310 * _1310)));
      _1316 = _1315 * _1315;
      _1320 = 0.9534794f - ((_1316 * _1316) * (_1315 * 0.9534794f));
      _1321 = _1310 * 0.6451613f;
      _1325 = sqrt(1.0f - (_1321 * _1321)) * 0.5f;
      _1337 = ((_1320 * _1320) * (exp2((((_1299 * _1299) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f))) * exp2(-5.741926f - (_1276 * 5.265837f));
      _1341 = _1298 - (_1282 * _1264);
      _1363 = ((exp2((((_1341 * _1341) * -0.5f) / (_1291 * _1291)) * 1.442695f) / (_1291 * 2.5066283f)) * 0.06511277f) * exp2((_1276 * 24.525816f) + -24.208424f);
      _1373 = min(0.0f, (-0.0f - ((_1337 * exp2(_1325 * _1292)) + (_1363 * exp2(log2(exp2(_1292)) * 0.8f)))));
      _1374 = min(0.0f, (-0.0f - ((_1337 * exp2(_1325 * _1293)) + (_1363 * exp2(log2(exp2(_1293)) * 0.8f)))));
      _1375 = min(0.0f, (-0.0f - ((_1337 * exp2(_1325 * _1294)) + (_1363 * exp2(log2(exp2(_1294)) * 0.8f)))));
      _1384 = saturate(abs(dot(float3(_1247, _1248, _1249), float3(_1228, _1229, _1230))));  // [sem: expr_sat]
      _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1384, _1243, saturate(sqrt(exp2(_1292 * 1.5f)))), 0.0f);
      _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1384, _1243, saturate(sqrt(exp2(_1293 * 1.5f)))), 0.0f);
      _1399 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1384, _1243, saturate(sqrt(exp2(_1294 * 1.5f)))), 0.0f);
      _1404 = min(0.99f, _1393.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = min(0.99f, _1396.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1406 = min(0.99f, _1399.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1407 = min(0.99f, _1393.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1408 = min(0.99f, _1396.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1409 = min(0.99f, _1399.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1410 = _1404 * _1404;
      _1411 = _1405 * _1405;
      _1412 = _1406 * _1406;
      _1413 = _1407 * _1407;
      _1414 = _1408 * _1408;
      _1415 = _1409 * _1409;
      _1416 = _1413 * _1407;
      _1417 = _1414 * _1408;
      _1418 = _1415 * _1409;
      _1419 = 1.0f - _1410;
      _1420 = 1.0f - _1411;
      _1421 = 1.0f - _1412;
      _1431 = _1419 * _1419;
      _1432 = _1420 * _1420;
      _1433 = _1421 * _1421;
      _1434 = _1431 * _1419;
      _1435 = _1432 * _1420;
      _1436 = _1433 * _1421;
      _1444 = min(max(_1243, 0.18f), 0.6f);
      _1445 = _1444 * _1444;
      _1446 = _1445 * 0.25f;
      _1447 = _1445 * 4.0f;
      _1449 = (_1405 + _1404) + _1406;
      _1450 = _1404 / _1449;
      _1451 = _1405 / _1449;
      _1452 = _1406 / _1449;
      _1453 = dot(float3(_1445, _1446, _1447), float3(_1450, _1451, _1452));
      _1454 = _1453 * _1453;
      _1455 = asin(min(max(_1265, -1.0f), 1.0f));
      _1456 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1450, _1451, _1452));
      _1466 = _1456 * _1456;
      _1489 = (_1408 + _1407) + _1409;
      _1493 = dot(float3(_1445, _1446, _1447), float3((_1407 / _1489), (_1408 / _1489), (_1409 / _1489)));
      _1497 = sqrt((_1493 * _1493) + (_1454 * 2.0f));
      _1515 = (_1493 * 3.0f) + (_1453 * 2.0f);
      _1522 = (((_1416 + _1407) * ((_1410 * 0.7f) + 1.0f)) * _1497) / ((_1515 * _1416) + _1407);
      _1523 = (((_1417 + _1408) * ((_1411 * 0.7f) + 1.0f)) * _1497) / ((_1515 * _1417) + _1408);
      _1524 = (((_1418 + _1409) * ((_1412 * 0.7f) + 1.0f)) * _1497) / ((_1515 * _1418) + _1409);
      _1533 = _1455 - (((_1466 * (((_1410 * 4.0f) * _1413) + (_1431 * 2.0f))) * (1.0f - ((_1413 * 2.0f) / _1431))) / _1434);
      _1540 = _1455 - (((_1466 * (((_1411 * 4.0f) * _1414) + (_1432 * 2.0f))) * (1.0f - ((_1414 * 2.0f) / _1432))) / _1435);
      _1547 = _1455 - (((_1466 * (((_1412 * 4.0f) * _1415) + (_1433 * 2.0f))) * (1.0f - ((_1415 * 2.0f) / _1433))) / _1436);
      _1575 = exp2((((_1455 * _1455) * -0.5f) / _1454) * 1.442695f) * 0.7f;
      _1576 = ((((((_1416 * _1410) / _1434) + ((_1407 * _1410) / _1419)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1522 * _1522) + _1454)) * 1.442695f)) + ((((_1393.x + _1373) * 0.25f) - _1373) * 6.2831855f)) * _1575;
      _1577 = ((((((_1417 * _1411) / _1435) + ((_1408 * _1411) / _1420)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1523 * _1523) + _1454)) * 1.442695f)) + ((((_1396.x + _1374) * 0.25f) - _1374) * 6.2831855f)) * _1575;
      _1578 = ((((((_1418 * _1412) / _1436) + ((_1409 * _1412) / _1421)) * 4.3982296f) * exp2((((_1547 * _1547) * -0.5f) / ((_1524 * _1524) + _1454)) * 1.442695f)) + ((((_1399.x + _1375) * 0.25f) - _1375) * 6.2831855f)) * _1575;
      if (!(_1150 == 67)) {
        _1583 = max(0.1f, _1226);
      } else {
        _1583 = 1.0f;
      }
      _1593 = max(0.01f, ((_1583 * (_1244 - _1576)) + _1576));
      _1594 = max(0.01f, ((_1583 * (_1245 - _1577)) + _1577));
      _1595 = max(0.01f, ((_1583 * (_1246 - _1578)) + _1578));
      _1597 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_529, _530, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1604 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_950, _530, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1614 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_529, _964, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1624 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_950, _964, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1638 = _exposure4.x;
      _1649 = _1226;
      _1650 = _1227;
      _1651 = _1228;
      _1652 = _1229;
      _1653 = _1230;
      _1654 = _1150;
      _1655 = (min(30000.0f, (_1638 * (((((_1604.x * _936) + (_1597.x * _935)) + (_1614.x * _937)) + (_1624.x * _938)) / _1593))) + _988);
      _1656 = (min(30000.0f, (_1638 * (((((_1604.y * _936) + (_1597.y * _935)) + (_1614.y * _937)) + (_1624.y * _938)) / _1594))) + _989);
      _1657 = (min(30000.0f, (_1638 * (((((_1604.z * _936) + (_1597.z * _935)) + (_1614.z * _937)) + (_1624.z * _938)) / _1595))) + _990);
      _1658 = _1593;
      _1659 = _1594;
      _1660 = _1595;
    }
    _1667 = -0.0f - min(0.0f, (-0.0f - _1655));
    _1668 = -0.0f - min(0.0f, (-0.0f - _1656));
    _1669 = -0.0f - min(0.0f, (-0.0f - _1657));
    _1671 = __3__36__0__0__g_sceneAO.Load(int3(_529, _530, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1678 = __3__36__0__0__g_sceneAO.Load(int3(_950, _530, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1687 = __3__36__0__0__g_sceneAO.Load(int3(_529, _964, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1696 = __3__36__0__0__g_sceneAO.Load(int3(_950, _964, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1703 = (((float(_1678.x) * _936) + (float(_1671.x) * _935)) + (float(_1687.x) * _937)) + (float(_1696.x) * _938);
    bool __defer_1648_1714 = false;
    if (!(_1654 == 96)) {
      _1707 = (_1654 == 108);
      if ((uint)_1654 > (uint)11) {
        _1712 = ((uint)_1654 < (uint)19);
        if (!((uint)_1654 < (uint)20)) {
          _1715 = _1712;
          _1716 = _1707;
          __defer_1648_1714 = true;
        } else {
          _1719 = _1712;
          _1720 = _1707;
          _1721 = true;
        }
      } else {
        if (!((uint)_1654 > (uint)10)) {
          _1715 = false;
          _1716 = _1707;
          __defer_1648_1714 = true;
        } else {
          _1719 = false;
          _1720 = _1707;
          _1721 = true;
        }
      }
    } else {
      _1715 = false;
      _1716 = true;
      __defer_1648_1714 = true;
    }
    if (__defer_1648_1714) {
      _1719 = _1715;
      _1720 = _1716;
      _1721 = (_1654 == 107);
    }
    _1724 = max(0.02f, float(_282));
    _1726 = (_1654 == 65);
    _1727 = or(_1726, or(_1719, or(_1720, _1721)));
    _1730 = select(_1727, float(_1650), 0.0f);
    _1732 = ((uint)(_1654 & 24) > (uint)23);
    if (_1732) {
      _1734 = (_1654 == 29);
      if (_1734) {
        _1739 = float(saturate(_282));
      } else {
        _1739 = 0.0f;
      }
      _1741 = (uint)((half)(_281 * 255.0h));
      if (_189) {
        _1750 = select(((_1741 & 128) != 0), 1.0f, 0.0f);
        _1751 = (((float)((uint)((uint)(_1741 & 127)))) * 0.007874016f);
      } else {
        _1750 = 0.0f;
        _1751 = 0.0f;
      }
      _1752 = half(_1751);
      _1756 = (_1752 > 0.99902344h);
      _1761 = _1752;
      _1762 = (half)(select(or((_1654 == 24), _1734), 0.010002136f, _282));
      _1763 = (half)(select(_1756, 1.0f, _312));
      _1764 = (half)(select(_1756, 1.0f, _313));
      _1765 = (half)(select(_1756, 1.0f, _314));
      _1766 = _1750;
      _1767 = _1739;
    } else {
      _1761 = (half)(select(_1727, 0.0f, _1650));
      _1762 = _282;
      _1763 = _312;
      _1764 = _313;
      _1765 = _314;
      _1766 = 0.0f;
      _1767 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1763), float(_1764), float(_1765));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1763 = half(_rndx_fscColor.x);
      _1764 = half(_rndx_fscColor.y);
      _1765 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1768 = _1654 & -2;
    _1769 = (_1768 == 66);
    _1770 = (_1654 == 52);
    _1771 = or(_1770, _1769);
    _1772 = -0.0f - _1082;
    _1773 = -0.0f - _1083;
    _1774 = -0.0f - _1084;
    _1775 = dot(float3(_1772, _1773, _1774), float3(_736, _737, _738));
    if (_1771) {
      _1779 = abs(_1775);
    } else {
      _1779 = _1775;
    }
    _1780 = saturate(_1779);  // [sem: _1779_sat]
    _1781 = _119.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1782 = (_1781 == 0);
    if (_1782) {
      bool __defer_1783_1799 = false;
      if ((uint)_121 > (uint)50) {
        if (!or(((_119.x & 125) == 105), ((uint)_121 < (uint)68))) {
          __defer_1783_1799 = true;
        } else {
          _1802 = true;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_212 == 14) {
              __defer_1783_1799 = true;
            } else {
              _1802 = true;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1783_1799 = true;
            } else {
              _1802 = true;
            }
          }
        } else {
          __defer_1783_1799 = true;
        }
      }
      if (__defer_1783_1799) {
        _1802 = (_121 == 98);
      }
    } else {
      _1802 = true;
    }
    [branch]
    if (_1732) {
      _1811 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_103, _105, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1811 = _116.x;
    }
    _1813 = _projToPrevProj[0].x;
    _1814 = _projToPrevProj[1].x;
    _1815 = _projToPrevProj[3].x;
    _1817 = _projToPrevProj[0].y;
    _1818 = _projToPrevProj[1].y;
    _1819 = _projToPrevProj[3].y;
    _1821 = _projToPrevProj[0].z;
    _1822 = _projToPrevProj[1].z;
    _1823 = _projToPrevProj[3].z;
    _1825 = _projToPrevProj[0].w;
    _1826 = _projToPrevProj[1].w;
    _1827 = _projToPrevProj[3].w;
    _1839 = mad(_1823, _1811, mad(_1819, _1040, (_1815 * _1038))) + _1827;
    if (_1802) {
      _1846 = __3__36__0__0__g_velocity.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1852 = (_1846.x * 2.0f);
      _1853 = (_1846.y * 2.0f);
    } else {
      _1852 = (((mad(_1821, _1811, mad(_1817, _1040, (_1813 * _1038))) + _1825) / _1839) - _1038);
      _1853 = (((mad(_1822, _1811, mad(_1818, _1040, (_1814 * _1038))) + _1826) / _1839) - _1040);
    }
    _1855 = _557 / max(1e-07f, _1811);
    _1856 = _1852 * 0.5f;
    _1857 = _1853 * 0.5f;
    _1858 = _1856 + _113;
    _1859 = _114 - _1857;
    _1867 = select(or(or((_1858 < 0.0f), (_1858 > 1.0f)), or((_1859 < 0.0f), (_1859 > 1.0f))), 1.0f, 0.0f);
    _1869 = _bufferSizeAndInvSize.x;
    _1870 = _bufferSizeAndInvSize.y;
    _1873 = (_1869 * _1858) + -0.5f;
    _1874 = (_1870 * _1859) + -0.5f;
    _1877 = (int)(floor(_1873));
    _1878 = (int)(floor(_1874));
    _1879 = (float)((int)(_1877));
    _1880 = (float)((int)(_1878));
    _1883 = _bufferSizeAndInvSize.z;
    _1884 = _bufferSizeAndInvSize.w;
    _1885 = (_1879 + 0.5f) * _1883;
    _1886 = (_1880 + 0.5f) * _1884;
    _1888 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1885, _1886));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1911 = mad(((uint)((uint)(_1888.w)) >> 24), 16777216, mad(((uint)((uint)(_1888.z)) >> 24), 65536, mad(((uint)((uint)(_1888.y)) >> 24), 256, ((uint)((uint)(_1888.x)) >> 24))));
    if (_1782) {
      bool __defer_1912_1930 = false;
      if ((uint)_121 > (uint)50) {
        if (!or((_121 == 98), or(((_119.x & 125) == 105), ((uint)_121 < (uint)68)))) {
          __defer_1912_1930 = true;
        } else {
          _1941 = 0.0f;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_212 == 14) {
              __defer_1912_1930 = true;
            } else {
              _1941 = 0.0f;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              __defer_1912_1930 = true;
            } else {
              _1941 = 0.0f;
            }
          }
        } else {
          __defer_1912_1930 = true;
        }
      }
      if (__defer_1912_1930) {
        _1932 = _diffViewPosAccurate.x;
        _1933 = _diffViewPosAccurate.y;
        _1934 = _diffViewPosAccurate.z;
        _1936 = _viewDir.x;
        _1937 = _viewDir.y;
        _1938 = _viewDir.z;
        _1941 = dot(float3(_1936, _1937, _1938), float3(_1932, _1933, _1934));
      }
    } else {
      _1941 = 0.0f;
    }
    _1947 = _screenPercentage.x;
    _1948 = _screenPercentage.y;
    _1949 = _1947 * 2.0f;
    _1950 = _1949 * abs(_113 + -0.5f);
    _1951 = _1948 * 2.0f;
    _1952 = _1951 * abs(_114 + -0.5f);
    _1956 = sqrt(dot(float2(_1950, _1952), float2(_1950, _1952)) + 1.0f) * _1855;
    _1973 = _1949 * abs(_1858 + -0.5f);
    _1974 = _1951 * abs(_1859 + -0.5f);
    _1977 = sqrt(dot(float2(_1973, _1974), float2(_1973, _1974)) + 1.0f);
    _1992 = or(_643, ((uint)((int)(_1654) + (int)(-97)) < (uint)2));
    _1994 = _1855 * _1855;
    _1996 = (_1994 * select(_1992, 0.5f, 0.2f)) + 1.0f;
    _2000 = ((uint)((int)(_1654) + (int)(-51)) < (uint)17);
    if (_2000) {
      _2003 = _diffViewPosAccurate.x;
      _2004 = _diffViewPosAccurate.y;
      _2005 = _diffViewPosAccurate.z;
      _2019 = (1000.0f - (saturate((float)((bool)((sqrt(((_2003 * _2003) + (_2004 * _2004)) + (_2005 * _2005)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2019 = 50.0f;
    }
    _2025 = select(_2000, 0.0f, ((_578 * 0.1f) * max(0.0f, (_1855 + -1.0f))));
    _2030 = max(0.0f, (abs(_1956 - (_1977 * ((_557 / max(1e-07f, (((float)((uint)((uint)(_1888.x & 16777215)))) * 5.960465e-08f))) - _1941))) - _2025));
    _2031 = max(0.0f, (abs(_1956 - (_1977 * ((_557 / max(1e-07f, (((float)((uint)((uint)(_1888.y & 16777215)))) * 5.960465e-08f))) - _1941))) - _2025));
    _2032 = max(0.0f, (abs(_1956 - (_1977 * ((_557 / max(1e-07f, (((float)((uint)((uint)(_1888.z & 16777215)))) * 5.960465e-08f))) - _1941))) - _2025));
    _2033 = max(0.0f, (abs(_1956 - (_1977 * ((_557 / max(1e-07f, (((float)((uint)((uint)(_1888.w & 16777215)))) * 5.960465e-08f))) - _1941))) - _2025));
    _2034 = _2030 * _2030;
    _2035 = _2031 * _2031;
    _2036 = _2032 * _2032;
    _2037 = _2033 * _2033;
    _2039 = (-1.442695f / ((_1994 * 0.1f) + 1.0f)) * select(_1992, 0.2f, _2019);
    _2052 = select((_2034 > _1996), 0.0f, exp2(_2039 * _2034));
    _2053 = select((_2035 > _1996), 0.0f, exp2(_2035 * _2039));
    _2054 = select((_2036 > _1996), 0.0f, exp2(_2036 * _2039));
    _2055 = select((_2037 > _1996), 0.0f, exp2(_2037 * _2039));
    if (!_1732) {
      _2057 = _1911 & 127;
      _2058 = _1911 & 32512;
      _2059 = _1911 & 8323072;
      _2060 = _1911 & 2130706432;
      _2082 = ((uint)((int)(_2057) + (int)(-51)) < (uint)17);
      _2084 = ((uint)((uint)(_1911)) >> 8) & 127;
      _2086 = ((uint)((int)(_2084) + (int)(-51)) < (uint)17);
      _2088 = ((uint)((uint)(_1911)) >> 16) & 127;
      _2090 = ((uint)((int)(_2088) + (int)(-51)) < (uint)17);
      _2092 = ((uint)((uint)(_1911)) >> 24) & 127;
      _2094 = ((uint)((int)(_2092) + (int)(-51)) < (uint)17);
      _2107 = ((uint)((int)(_121) + (int)(-51)) < (uint)17);
      _2109 = or((_1781 != 0), _2107);
      _2118 = (_1654 == 6);
      _2140 = ((uint)((int)(_1654) + (int)(-105)) < (uint)3);
      _2198 = (_2052 * ((float)((bool)(and(or(_680, and((_2057 != 52), ((_1911 & 126) != 66))), (!or((_2109 ^ or(((_1911 & 128) != 0), _2082)), or((_2118 ^ (_2057 == 6)), or((_2107 ^ _2082), (_2140 ^ or((_2057 == 107), ((uint)((int)(_2057) + (int)(-105)) < (uint)2))))))))))));
      _2199 = (_2053 * ((float)((bool)(and(or(_680, and((_2058 != 13312), ((_1911 & 32256) != 16896))), (!or((_2109 ^ or(((_1911 & 32768) != 0), _2086)), or((_2118 ^ (_2058 == 1536)), or((_2107 ^ _2086), (_2140 ^ or(((_1911 & 32000) == 26880), (_2058 == 27136))))))))))));
      _2200 = (_2054 * ((float)((bool)(and(or(_680, and((_2059 != 3407872), ((_1911 & 8257536) != 4325376))), (!or((_2109 ^ or(((_1911 & 8388608) != 0), _2090)), or((_2118 ^ (_2059 == 393216)), or((_2107 ^ _2090), (_2140 ^ or(((_1911 & 8192000) == 6881280), (_2059 == 6946816))))))))))));
      _2201 = (_2055 * ((float)((bool)(and(or(_680, and((_2060 != 872415232), ((_1911 & 2113929216) != 1107296256))), (!or((_2109 ^ or(((int)_1911 < (int)0), _2094)), or((_2118 ^ (_2060 == 100663296)), or((_2107 ^ _2094), (_2140 ^ or(((_1911 & 2097152000) == 1761607680), (_2060 == 1778384896))))))))))));
      _2202 = ((int)(uint)((int)(or(or((_2060 == 671088640), ((uint)((int)(_2092) + (int)(-12)) < (uint)9)), or(or((_2059 == 2621440), ((uint)((int)(_2088) + (int)(-12)) < (uint)9)), or(or((_2057 == 40), ((uint)((int)(_2057) + (int)(-12)) < (uint)9)), or((_2058 == 10240), ((uint)((int)(_2084) + (int)(-12)) < (uint)9))))))));
    } else {
      _2198 = _2052;
      _2199 = _2053;
      _2200 = _2054;
      _2201 = _2055;
      _2202 = 0;
    }
    _2204 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1885, _1886));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2223 = min(1.0f, ((((float)((uint)((uint)(_2204.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2224 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2225 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2227 = rsqrt(dot(float3(_2223, _2224, _2225), float3(_2223, _2224, _2225)));  // [sem: invLength]
    _2232 = saturate(dot(float3(_736, _737, _738), float3((_2227 * _2223), (_2227 * _2224), (_2227 * _2225))));  // [sem: expr_sat]
    _2247 = min(1.0f, ((((float)((uint)((uint)(_2204.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2248 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2249 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2251 = rsqrt(dot(float3(_2247, _2248, _2249), float3(_2247, _2248, _2249)));  // [sem: invLength]
    _2256 = saturate(dot(float3(_736, _737, _738), float3((_2251 * _2247), (_2251 * _2248), (_2251 * _2249))));  // [sem: expr_sat]
    _2271 = min(1.0f, ((((float)((uint)((uint)(_2204.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2272 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2273 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2275 = rsqrt(dot(float3(_2271, _2272, _2273), float3(_2271, _2272, _2273)));  // [sem: invLength]
    _2280 = saturate(dot(float3(_736, _737, _738), float3((_2275 * _2271), (_2275 * _2272), (_2275 * _2273))));  // [sem: expr_sat]
    _2295 = min(1.0f, ((((float)((uint)((uint)(_2204.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2296 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2297 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2204.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2299 = rsqrt(dot(float3(_2295, _2296, _2297), float3(_2295, _2296, _2297)));  // [sem: invLength]
    _2304 = saturate(dot(float3(_736, _737, _738), float3((_2299 * _2295), (_2299 * _2296), (_2299 * _2297))));  // [sem: expr_sat]
    _2307 = select(or(_1770, or(_1769, _1992)), 0.01f, 1.0f);
    _2324 = _1873 - _1879;
    _2325 = _1874 - _1880;
    _2326 = 1.0f - _2324;
    _2327 = 1.0f - _2325;
    _2332 = (_2326 * _2325) * _2198;
    _2334 = (_2325 * _2324) * _2199;
    _2336 = (_2327 * _2324) * _2200;
    _2338 = (_2327 * _2326) * _2201;
    _2340 = saturate(select(_1732, 1.0f, (pow(_2280, _2307))) * _2332);  // [sem: expr_sat]
    _2341 = saturate(select(_1732, 1.0f, (pow(_2304, _2307))) * _2334);  // [sem: expr_sat]
    _2342 = saturate(select(_1732, 1.0f, (pow(_2256, _2307))) * _2336);  // [sem: expr_sat]
    _2343 = saturate(select(_1732, 1.0f, (pow(_2232, _2307))) * _2338);  // [sem: expr_sat]
    _2346 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2347 = WaveReadLaneFirst(_2346);
    [branch]
    if (!(_2347 == 0)) {
      _2355 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_103) >> 5), ((int)(_105) >> 5), 0)))).x) & 4;
      _2357 = (uint)((uint)(_2355)) >> 2;
      if (!(_2355 == 0)) {
        _2365 = max((saturate(dot(float3(_1667, _1668, _1669), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1867);
        _2366 = _2357;
      } else {
        _2365 = _1867;
        _2366 = _2357;
      }
    } else {
      _2365 = _1867;
      _2366 = 0;
    }
    _2368 = _temporalReprojectionParams.w;
    _2370 = _environmentLightingHistory[1].w;
    _2373 = _renderParams.y;
    _2376 = saturate(max(_2365, ((_2370 + _2368) + _2373)));  // [sem: expr_sat]
    _2377 = (uint)((uint)(_1878)) + (uint)(1);
    _2379 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1877, _2377, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2384 = (uint)((uint)(_1877)) + (uint)(1);
    _2385 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2384, _2377, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2390 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2384, _1878, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2395 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1877, _1878, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2400 = dot(float4(_2340, _2341, _2342, _2343), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2409 = saturate(dot(float4(_2340, _2341, _2342, _2343), float4(float(_2379.w), float(_2385.w), float(_2390.w), float(_2395.w))) * (1.0f / max(1.0f, _2400)));
    _2414 = sqrt((_1853 * _1853) + (_1852 * _1852)) * 50.0f;
    if (_2000) {
      _2423 = saturate(1.0f - _2414);  // [sem: expr_sat]
    } else {
      _2423 = (1.0f - (saturate(_2414) * 0.5f));  // [sem: expr_sat]
    }
    _2425 = _bufferSizeAndInvSize.w;
    _2427 = max(1.0f, (_2425 * 2160.0f));
    _2430 = min(31.0f, ((_2423 * 15.0f) * _2427));
    _2431 = (_1654 == 29);
    if (_2431) {
      _2435 = min(2.0f, _2430);
    } else {
      _2435 = _2430;
    }
    _2436 = (_1654 == 24);
    _2437 = select(_2436, 1.0f, _2409);
    _2440 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_113, _114), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2445 = saturate(_2440.w);  // [sem: expr_sat]
    _2448 = 1.0f / max(1e-06f, _2400);
    _2450 = _2448 * _2340;
    _2451 = _2448 * _2341;
    _2452 = _2448 * _2342;
    _2453 = _2448 * _2343;
    if (!((_2448 * _2400) == 0.0f)) {
      _2463 = _renderParams.z;
      _2468 = saturate(saturate(max(_2376, (1.0f / ((saturate((_2437 * _2437) * 4.0f) * _2435) + 1.0f))) + _2463));  // [sem: expr_sat]
    } else {
      _2468 = 1.0f;  // [sem: expr_sat]
    }
    _2509 = _exposure4.x;
    _2510 = 1.0f / _2509;
    _2511 = _exposure4.y;
    _2527 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2453 * float(_2395.x)) + ((_2452 * float(_2390.x)) + ((_2450 * float(_2379.x)) + (_2451 * float(_2385.x))))))) * _2511)))));
    _2528 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2453 * float(_2395.y)) + ((_2452 * float(_2390.y)) + ((_2450 * float(_2379.y)) + (_2451 * float(_2385.y))))))) * _2511)))));
    _2529 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2453 * float(_2395.z)) + ((_2452 * float(_2390.z)) + ((_2450 * float(_2379.z)) + (_2451 * float(_2385.z))))))) * _2511)))));
    bool __defer_2467_2559 = false;
    bool __defer_2467_2554 = false;
    if (_2373 == 0.0f) {
      if (_1769) {
        _2560 = _2527;
        _2561 = _2528;
        _2562 = _2529;
        _2563 = _2468;
        __defer_2467_2559 = true;
      } else {
        if (!_1770) {
          _2534 = dot(float3(_2527, _2528, _2529), float3(0.212671f, 0.71516f, 0.072169f));
          _2550 = ((min(_2534, _2440.y) / max(1e-06f, _2534)) * _2445) + saturate(1.0f - _2445);
          _2555 = saturate(((_2445 * 0.5f) * saturate(((_2440.x - _2534) * 2.0f) / max(1e-06f, _2440.x))) + _2468);  // [sem: expr_sat]
          _2556 = (_2550 * _2527);
          _2557 = (_2550 * _2528);
          _2558 = (_2550 * _2529);
        } else {
          _2555 = _2468;  // [sem: expr_sat]
          _2556 = _2527;
          _2557 = _2528;
          _2558 = _2529;
        }
        __defer_2467_2554 = true;
      }
    } else {
      _2555 = _2468;  // [sem: expr_sat]
      _2556 = _2527;
      _2557 = _2528;
      _2558 = _2529;
      __defer_2467_2554 = true;
    }
    if (__defer_2467_2554) {
      if (!_2436) {
        _2560 = _2556;
        _2561 = _2557;
        _2562 = _2558;
        _2563 = _2555;
        __defer_2467_2559 = true;
      } else {
        _2567 = _2556;
        _2568 = _2557;
        _2569 = _2558;
        _2570 = _2555;
        _2571 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2467_2559) {
      _2567 = _2560;
      _2568 = _2561;
      _2569 = _2562;
      _2570 = _2563;
      _2571 = saturate(_2409 + 0.0625f);  // [sem: expr_sat]
    }
    _2578 = (_2570 * (_1667 - _2567)) + _2567;
    _2579 = (_2570 * (_1668 - _2568)) + _2568;
    _2580 = (_2570 * (_1669 - _2569)) + _2569;
    __3__38__0__1__g_diffuseResultUAV[int2(_103, _105)] = float4((half)(half(_2578)), (half)(half(_2579)), (half)(half(_2580)), (half)(half(_2571)));
    _2588 = float(_1763);
    _2589 = float(_1764);
    _2590 = float(_1765);
    if ((_1654 & -5) == 51) {
      _2597 = saturate(((_2589 + _2588) + _2590) * 1.2f);  // [sem: expr_sat]
    } else {
      _2597 = 1.0f;  // [sem: expr_sat]
    }
    _2598 = float(_1761);
    _2604 = (0.7f / min(max(max(max(_2588, _2589), _2590), 0.01f), 0.7f)) * _2597;
    _2614 = (((_2604 * _2588) + -0.04f) * _2598) + 0.04f;
    _2615 = (((_2604 * _2589) + -0.04f) * _2598) + 0.04f;
    _2616 = (((_2604 * _2590) + -0.04f) * _2598) + 0.04f;
    _2617 = select(_1732, 1.0f, ((((float(_1678.y) * _936) + (float(_1671.y) * _935)) + (float(_1687.y) * _937)) + (float(_1696.y) * _938)));
    if (!_1732) {
      _2622 = saturate(1.0f - _1703);  // [sem: expr_sat]
    } else {
      _2622 = 1.0f;  // [sem: expr_sat]
    }
    _2628 = or((_1654 == 98), or((_1654 == 108), (_1768 == 96)));
    if (!_2628) {
      bool __branch_chain_2629;
      if ((uint)((int)(_1654) + (int)(-105)) < (uint)2) {
        _2636 = _189;
        __branch_chain_2629 = true;
      } else {
        if (!((uint)((int)(_1654) + (int)(-11)) < (uint)9)) {
          _2636 = false;
          __branch_chain_2629 = true;
        } else {
          _2679 = 0.0h;
          _2680 = _1654;
          _2681 = 0.0f;
          _2682 = 0.0f;
          _2683 = 0.0f;
          __branch_chain_2629 = false;
        }
      }
      if (__branch_chain_2629) {
        _2638 = or((_1654 == 107), _2636);
        _2641 = select(_2638, 0.0f, _1761);
        if (or(_2638, (!_1726))) {
          bool __defer_2642_2661 = false;
          if (!(_1654 == 33)) {
            if (_1654 == 53) {
              if (!((((int)((uint)((_1106 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2642_2661 = true;
              } else {
                _2679 = _2641;
                _2680 = 51;
                _2681 = 0.0f;
                _2682 = 0.0f;
                _2683 = 0.0f;
              }
            } else {
              if (_1654 == 54) {
                _2679 = _2641;
                _2680 = select(((((int)((uint)((_1106 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2681 = 0.0f;
                _2682 = 0.0f;
                _2683 = 0.0f;
              } else {
                _2679 = _2641;
                _2680 = _1654;
                _2681 = 0.0f;
                _2682 = 0.0f;
                _2683 = 0.0f;
              }
            }
          } else {
            __defer_2642_2661 = true;
          }
          if (__defer_2642_2661) {
            _2664 = (uint)((_1106 * 255.0f) + 0.5f);
            _2666 = ((uint)((uint)(_2664)) >> 5) & 7;
            if (!(_2666 == 0)) {
              _2673 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2666) + (int)(1)))];
              _2674 = _2673.x;
              _2675 = _2673.y;
              _2679 = _2641;
              _2680 = _1654;
              _2681 = min((1.0f - _2675), _2674);
              _2682 = (((float)((uint)((uint)(_2664 & 31)))) * 0.032258064f);
              _2683 = _2674;
            } else {
              _2679 = _2641;
              _2680 = _1654;
              _2681 = 0.0f;
              _2682 = 0.0f;
              _2683 = 0.0f;
            }
          }
        } else {
          _2679 = 0.0h;
          _2680 = 65;
          _2681 = 0.0f;
          _2682 = 0.0f;
          _2683 = 0.0f;
        }
      }
    } else {
      _2679 = 0.0h;
      _2680 = _1654;
      _2681 = 0.0f;
      _2682 = 0.0f;
      _2683 = 0.0f;
    }
    _2684 = float(_1762);
    _2685 = max(0.1f, _2684);
    _2689 = (_1079 * _1079) + (_1077 * _1077);
    _2692 = sqrt(_2689 + (_1078 * _1078)) * 2.0f;
    [branch]
    if (_1762 < 0.099975586h) {
      _2701 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x);
    } else {
      _2701 = min(1000.0f, _2692);
    }
    _2704 = _nearFarProj.x;
    _2705 = _2704 / (_2701 + _125);
    _2707 = _projToPrevProj[0].x;
    _2708 = _projToPrevProj[1].x;
    _2709 = _projToPrevProj[3].x;
    _2711 = _projToPrevProj[0].y;
    _2712 = _projToPrevProj[1].y;
    _2713 = _projToPrevProj[3].y;
    _2715 = _projToPrevProj[0].z;
    _2716 = _projToPrevProj[1].z;
    _2717 = _projToPrevProj[3].z;
    _2719 = _projToPrevProj[0].w;
    _2720 = _projToPrevProj[1].w;
    _2721 = _projToPrevProj[3].w;
    _2723 = mad(_2711, _1040, (_2707 * _1038));
    _2727 = mad(_2712, _1040, (_2708 * _1038));
    _2731 = mad(_2713, _1040, (_2709 * _1038));
    _2733 = mad(_2717, _2705, _2731) + _2721;
    _2741 = mad(_2717, _116.x, _2731) + _2721;
    _2742 = (mad(_2715, _116.x, _2723) + _2719) / _2741;
    _2743 = (mad(_2716, _116.x, _2727) + _2720) / _2741;
    _2744 = _2742 - _1038;
    _2745 = _2743 - _1040;
    _2746 = ((mad(_2715, _2705, _2723) + _2719) / _2733) - _2742;
    _2747 = ((mad(_2716, _2705, _2727) + _2720) / _2733) - _2743;
    _2754 = _renderParams.y;
    _2756 = _2680 & -2;
    _2759 = (_2680 == 29);
    _2761 = select(or(_2759, or((_2756 == 24), (_2754 > 0.0f))), 1.0f, _2617);
    _2762 = _2761 * ((((_999.x * _936) + (_992.x * _935)) + (_1009.x * _937)) + (_1019.x * _938));
    _2763 = _2761 * ((((_999.y * _936) + (_992.y * _935)) + (_1009.y * _937)) + (_1019.y * _938));
    _2764 = _2761 * ((((_999.z * _936) + (_992.z * _935)) + (_1009.z * _937)) + (_1019.z * _938));
    _2765 = float(_2679);
    _2767 = _cavityParams.y;
    _2770 = min(max((_2767 + -1.0f), 0.0f), 2.0f);
    _2796 = saturate(saturate(1.0f - (((_2765 * _125) / max(0.001f, _1780)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2770 * 0.075f)) + max(0.02f, _2684)) + (saturate(_125 * 0.025f) * 0.1f)) * min(max((_125 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2765) * 0.75f)));
    if (_2680 == 64) {
      _2805 = ((saturate(_125 * 0.25f) * (_2796 + -0.39990234f)) + 0.39990234f);
    } else {
      _2805 = _2796;
    }
    _2807 = (_2770 * 16.0f) + 16.0f;
    _2813 = select((_2770 > 1.0f), 0.0f, saturate((1.0f / _2807) * (_125 - _2807)));
    if (_2680 == 105) {
      _2824 = 1.0f;
      _2828 = select((_2680 == 65), 0.0f, _2824);
    } else {
      if (!((uint)(_2680 & 24) > (uint)23)) {
        _2824 = select((_2680 == 107), 1.0f, ((_2813 + _2805) - (_2813 * _2805)));
        _2828 = select((_2680 == 65), 0.0f, _2824);
      } else {
        _2828 = 0.0f;
      }
    }
    _2830 = _lightingParams.y;
    _2834 = saturate(_125 * 0.0625f);  // [sem: expr_sat]
    _2838 = saturate(1.0f - (select((_2830 == 0.0f), 0.0f, _2828) * _2834)) * saturate(sqrt((_2747 * _2747) + (_2746 * _2746)));
    bool __defer_2827_2849 = false;
    if ((uint)_2680 > (uint)50) {
      if ((uint)_2680 < (uint)68) {
        if (or((_2680 == 52), (_2756 == 66))) {
          __defer_2827_2849 = true;
        } else {
          _2852 = _2685;
        }
      } else {
        _2852 = _2685;
      }
    } else {
      if (_2756 == 66) {
        __defer_2827_2849 = true;
      } else {
        _2852 = _2685;
      }
    }
    if (__defer_2827_2849) {
      _2852 = max(0.9f, _2685);
    }
    _2853 = _2852 * _2852;
    _2854 = _2853 * _2853;
    _2867 = (((_2854 * _2280) - _2280) * _2280) + 1.0f;
    _2868 = (((_2854 * _2304) - _2304) * _2304) + 1.0f;
    _2869 = (((_2854 * _2256) - _2256) * _2256) + 1.0f;
    _2870 = (((_2854 * _2232) - _2232) * _2232) + 1.0f;
    _2887 = select(_2759, 1.0f, saturate((_2854 / (_2867 * _2867)) * _2280));
    _2888 = select(_2759, 1.0f, saturate((_2854 / (_2868 * _2868)) * _2304));
    _2889 = select(_2759, 1.0f, saturate((_2854 / (_2869 * _2869)) * _2256));
    _2890 = select(_2759, 1.0f, saturate((_2854 / (_2870 * _2870)) * _2232));
    _2910 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2384, _2377, 0))).x) * saturate(_2334)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1877, _2377, 0))).x) * saturate(_2332))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2384, _1878, 0))).x) * saturate(_2336))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1877, _1878, 0))).x) * saturate(_2338));
    _2919 = 1.0f - _1780;
    _2926 = exp2(log2(saturate(max(((1.0f - _2685) * 0.75f), _2919))) * 0.1f);
    _2928 = (_2685 * _2685) + 1.001f;
    _2944 = select(_2759, 1.0f, saturate((_2427 * _2427) * exp2(((((_2838 * 40.0f) * ((_2926 + _2928) / (_2928 - _2926))) + 1.0f) * 0.5f) * log2(saturate(_2685 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2680)) + (uint)(-12))) < (uint)9), or((_2202 != 0), (_2680 == 40)))) {
      _2958 = ((saturate(_125 * 0.005f) * (_2944 + -1.0f)) + 1.0f);
      _2959 = false;
      _2960 = max(0.25f, _2910);
    } else {
      _2958 = _2944;
      _2959 = true;
      _2960 = _2910;
    }
    _2961 = _1852 - _2744;
    _2962 = _1853 - _2745;
    _2964 = ((uint)((int)((uint)((uint)(_2680)) + (uint)(-51))) < (uint)17);
    if (or(_2964, and(_1802, _2959))) {
      _2977 = (31.0f - (saturate(sqrt((_2962 * _2962) + (_2961 * _2961)) * 200.0f) * 24.0f));
    } else {
      _2977 = 63.0f;
    }
    _2982 = (_2685 * 3.0f) * saturate(1.0f - (_2838 * 20.0f));
    if (_2964) {
      _2986 = max(3.0f, _2982);
    } else {
      _2986 = _2982;
    }
    _2996 = _renderParams.z;
    if (_2996 > 0.0f) {
      _3003 = saturate((_2838 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _3003 = 0.0f;  // [sem: expr_sat]
    }
    _3004 = max(max(saturate(_2376), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2986, ((_2960 * _2958) * _2977)) + 1.0f)))))), _3003);
    _3005 = _2680 & 24;
    _3006 = (_3005 == 24);
    [branch]
    if (_3006) {
      _3013 = _bufferSizeAndInvSize.x;
      _3014 = _bufferSizeAndInvSize.y;
      _3017 = (_3013 * ((_2744 * 0.5f) + _113)) + -0.5f;
      _3018 = (_3014 * (_114 - (_2745 * 0.5f))) + -0.5f;
      _3021 = (int)(floor(_3017));
      _3022 = (int)(floor(_3018));
      _3023 = (float)((int)(_3021));
      _3024 = (float)((int)(_3022));
      _3025 = _3017 - _3023;
      _3026 = _3018 - _3024;
      _3027 = 1.0f - _3025;
      _3028 = 1.0f - _3026;
      _3029 = _3028 * _3027;
      _3030 = _3028 * _3025;
      _3031 = _3027 * _3026;
      _3032 = _3026 * _3025;
      [branch]
      if (_2759) {
        _3035 = _bufferSizeAndInvSize.w;
        _3038 = _bufferSizeAndInvSize.z;
        _3054 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3023 + 0.5f) * _3038), ((_3024 + 0.5f) * _3035)));
        _3061 = mad(_3054.w, 16777216, mad(_3054.z, 65536, mad(_3054.y, 256, _3054.x)));
        _3090 = saturate(((float)((bool)(and(((uint)(_3061 & 24) > (uint)23), ((_3061 & 127) != 24))))) * saturate((_2887 * _2198) * _3031));
        _3091 = saturate(((float)((bool)(and(((uint)(_3061 & 6144) > (uint)5888), ((_3061 & 32512) != 6144))))) * saturate((_2888 * _2199) * _3032));
        _3092 = saturate(((float)((bool)(and(((uint)(_3061 & 1572864) > (uint)1507328), ((_3061 & 8323072) != 1572864))))) * saturate((_2889 * _2200) * _3030));
        _3093 = saturate(((float)((bool)(and(((uint)(_3061 & 402653184) > (uint)385875968), ((_3061 & 2130706432) != 402653184))))) * saturate((_2890 * _2201) * _3029));
        _3117 = max(saturate(min(max(((_1767 / ((_646 * 0.005f) + 1.0f)) + (_2838 * 500.0f)), 0.03125f), 0.5f) + _3004), saturate(1.0f - dot(float4(_3090, _3091, _3092, _3093), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3118 = _3021;
        _3119 = _3022;
        _3120 = _3090;  // [sem: expr_sat]
        _3121 = _3091;  // [sem: expr_sat]
        _3122 = _3092;  // [sem: expr_sat]
        _3123 = _3093;  // [sem: expr_sat]
      } else {
        _3117 = (saturate((sqrt((_2745 * _2745) + (_2744 * _2744)) * 50.0f) + 0.125f) * 0.875f);
        _3118 = _3021;
        _3119 = _3022;
        _3120 = _3031;  // [sem: expr_sat]
        _3121 = _3032;  // [sem: expr_sat]
        _3122 = _3030;  // [sem: expr_sat]
        _3123 = _3029;  // [sem: expr_sat]
      }
    } else {
      _3117 = _3004;
      _3118 = _1877;
      _3119 = _1878;
      _3120 = saturate(_2887 * _2332);  // [sem: expr_sat]
      _3121 = saturate(_2888 * _2334);  // [sem: expr_sat]
      _3122 = saturate(_2889 * _2336);  // [sem: expr_sat]
      _3123 = saturate(_2890 * _2338);  // [sem: expr_sat]
    }
    _3124 = (uint)((uint)(_3119)) + (uint)(1);
    _3126 = __3__36__0__0__g_specularResultPrev.Load(int3(_3118, _3124, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3139 = ((float)((bool)(!(_3006 ^ ((half)(_3126.w) < 0.0h))))) * _3120;
    _3145 = (uint)((uint)(_3118)) + (uint)(1);
    _3146 = __3__36__0__0__g_specularResultPrev.Load(int3(_3145, _3124, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3159 = ((float)((bool)(!(_3006 ^ ((half)(_3146.w) < 0.0h))))) * _3121;
    _3169 = __3__36__0__0__g_specularResultPrev.Load(int3(_3145, _3119, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3182 = ((float)((bool)(!(_3006 ^ ((half)(_3169.w) < 0.0h))))) * _3122;
    _3192 = __3__36__0__0__g_specularResultPrev.Load(int3(_3118, _3119, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3205 = ((float)((bool)(!(_3006 ^ ((half)(_3192.w) < 0.0h))))) * _3123;
    _3223 = -0.0f - min(0.0f, (-0.0f - ((((_3139 * float(_3126.x)) + (_3159 * float(_3146.x))) + (_3182 * float(_3169.x))) + (_3205 * float(_3192.x)))));
    _3224 = -0.0f - min(0.0f, (-0.0f - ((((_3139 * float(_3126.y)) + (_3159 * float(_3146.y))) + (_3182 * float(_3169.y))) + (_3205 * float(_3192.y)))));
    _3225 = -0.0f - min(0.0f, (-0.0f - ((((_3139 * float(_3126.z)) + (_3159 * float(_3146.z))) + (_3182 * float(_3169.z))) + (_3205 * float(_3192.z)))));
    _3234 = max(_3117, select(_2964, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2617) - _2622) * 2.0f))) * 0.25f)));
    if (_2754 == 0.0f) {
      if (and((_2680 != 52), and((_3005 != 24), (_2756 != 66)))) {
        _3243 = dot(float3(_3223, _3224, _3225), float3(0.212671f, 0.71516f, 0.072169f));
        _3244 = dot(float3(_2762, _2763, _2764), float3(0.212671f, 0.71516f, 0.072169f));
        _3246 = 1.0f / max(1e-06f, _3244);
        _3253 = ((min(_3243, _2440.z) / max(1e-09f, _3243)) * _2445) + saturate(1.0f - _2445);
        _3285 = max(max(max(_3234, ((_2445 * 0.5f) * saturate((((_2684 * 1000.0f) * _2838) * ((float(1.0h / ((half)(8.0h - ((half)(_1762 * 7.0h))))) * _2440.z) - _3243)) / max(1e-06f, _2440.z)))), (saturate(((_3243 - _3244) * _2838) * _3246) * 0.875f)), (saturate((_3243 - (_3244 * 4.0f)) * _3246) * 0.25f));
        _3286 = (_3253 * _3223);
        _3287 = (_3253 * _3224);
        _3288 = (_3253 * _3225);
      } else {
        _3285 = _3234;
        _3286 = _3223;
        _3287 = _3224;
        _3288 = _3225;
      }
    } else {
      _3285 = _3234;
      _3286 = _3223;
      _3287 = _3224;
      _3288 = _3225;
    }
    _3291 = _temporalReprojectionParams.w;
    _3293 = _environmentLightingHistory[1].w;
    _3300 = dot(float4(_3139, _3159, _3182, _3205), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3304 = (1.0f / max(((_2834 * 0.000999f) + 1e-06f), _3300)) * (1.0f - saturate(max(min(0.875f, _3285), (_3293 + _3291))));
    _3305 = _3304 * _2511;
    _3312 = saturate(1.0f - (_3304 * _3300));  // [sem: expr_sat]
    _3320 = (_3312 * max(0.001f, _2622)) - (_3304 * min(0.0f, (-0.0f - ((((_3139 * abs(float(_3126.w))) + (_3159 * abs(float(_3146.w)))) + (_3182 * abs(float(_3169.w)))) + (_3205 * abs(float(_3192.w)))))));
    _3330 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3305 * _3286) + (_3312 * _2762)))));
    _3331 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3305 * _3287) + (_3312 * _2763)))));
    _3332 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3305 * _3288) + (_3312 * _2764)))));
    __3__38__0__1__g_specularResultUAV[int2(_103, _105)] = float4((half)(half(_3330)), (half)(half(_3331)), (half)(half(_3332)), (half)(half(select(_3006, (-0.0f - _3320), _3320))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_103, _105)] = saturate((_2960 * 0.984375f) + 0.015625f);
    _3344 = select(_3006, 0.0f, _3320);
    _3349 = float(half(lerp(_3344, 1.0f, _2684)));
    _3350 = (_2756 == 64);
    _3352 = ((int)(uint)(_190)) ^ 1;
    if ((((int)(uint)(_3350)) & _3352) == 0) {
      _3369 = saturate(exp2((_3349 * _3349) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3359 = _cavityParams.z;
      _3369 = select((_3359 > 0.0f), select(_190, 0.0f, _1105), 1.0f);  // [sem: expr_sat]
    }
    _3371 = _cavityParams.x;
    _3372 = (_3371 == 0.0f);
    _3373 = select(_3372, 1.0f, _3369);
    _3374 = float(_208);
    _3375 = float(_209);
    _3376 = float(_210);
    if (_3350) {
      _3382 = (_3373 * _2614);
      _3383 = (_3373 * _2615);
      _3384 = (_3373 * _2616);
    } else {
      _3382 = _2614;
      _3383 = _2615;
      _3384 = _2616;
    }
    _3386 = _2588 * 0.875f;
    _3387 = _2589 * 0.875f;
    _3388 = _2590 * 0.875f;
    bool __defer_3381_3502 = false;
    if (!(_2680 == 37)) {
      _3390 = (_2680 == 54);
      _3391 = select(_3390, _3386, _3382);
      _3392 = select(_3390, _3387, _3383);
      _3393 = select(_3390, _3388, _3384);
      if (or((_2680 == 52), (_2756 == 66))) {
        _3408 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1651, _1652, _1653), float3(_1082, _1083, _1084)))))), (1.0f - max(0.75f, (_3349 * 2.0f)))), 0.0f);
        _3414 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1780), (1.0f - _3349)), 0.0f);
        _3421 = ((_3414.x - _3408.x) * _1649) + _3408.x;
        _3422 = ((_3414.y - _3408.y) * _1649) + _3408.y;
        _3424 = (_3421 * 0.01f) + _3422;
        _3591 = _3421;
        _3592 = _3422;
        _3593 = _3424;
        _3594 = _3424;
        _3595 = _3424;
      } else {
        if ((uint)((int)((uint)((uint)(_2680)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3375) > 0.99f)) {
            _3432 = -0.0f - _3376;
            _3434 = rsqrt(dot(float3(_3432, 0.0f, _3374), float3(_3432, 0.0f, _3374)));  // [sem: invLength]
            _3438 = (_3434 * _3432);
            _3439 = (_3434 * _3374);
          } else {
            _3438 = 1.0f;
            _3439 = 0.0f;
          }
          _3441 = -0.0f - (_3375 * _3439);
          _3444 = (_3439 * _3374) - (_3438 * _3376);
          _3445 = _3438 * _3375;
          _3447 = rsqrt(dot(float3(_3441, _3444, _3445), float3(_3441, _3444, _3445)));  // [sem: invLength]
          _3452 = _viewPos.x;
          _3453 = _viewPos.y;
          _3454 = _viewPos.z;
          _3455 = _3452 + _1077;
          _3456 = _3453 + _1078;
          _3457 = _3454 + _1079;
          _3462 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3438, 0.0f, _3439), float3(_3455, _3456, _3457)), dot(float3((_3447 * _3441), (_3444 * _3447), (_3447 * _3445)), float3(_3455, _3456, _3457))), 0.0f);
          _3466 = _3462.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3467 = _3462.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3468 = _3462.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3470 = rsqrt(dot(float3(_3466, _3467, _3468), float3(_3466, _3467, _3468)));  // [sem: invLength]
          _3474 = (_3466 * _3470) + _736;
          _3475 = (_3467 * _3470) + _737;
          _3476 = (_3468 * _3470) + _738;
          _3478 = rsqrt(dot(float3(_3474, _3475, _3476), float3(_3474, _3475, _3476)));  // [sem: invLength]
          _3491 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1780), (1.0f - _3349)), 0.0f);
          _3498 = _3491.y + (exp2(log2(saturate(dot(float3(_1772, _1773, _1774), float3((_3474 * _3478), (_3475 * _3478), (_3476 * _3478))))) * 32.0f) * 2.5f);
          _3591 = _3491.x;
          _3592 = _3491.y;
          _3593 = (_3498 + (_3491.x * _3391));
          _3594 = (_3498 + (_3491.x * _3392));
          _3595 = (_3498 + (_3491.x * _3393));
        } else {
          _3503 = _3391;
          _3504 = _3392;
          _3505 = _3393;
          __defer_3381_3502 = true;
        }
      }
    } else {
      _3503 = _3386;
      _3504 = _3387;
      _3505 = _3388;
      __defer_3381_3502 = true;
    }
    if (__defer_3381_3502) {
      bool __defer_3502_3573 = false;
      if (_3350) {
        if (_2680 == 65) {
          _3574 = _3503;
          _3575 = _3504;
          _3576 = _3505;
          __defer_3502_3573 = true;
        } else {
          _3511 = min(0.99f, _1780);
          _3516 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3511, saturate(1.0f - (_3349 * 1.33f))), 0.0f);
          _3521 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3511, saturate(1.0f - (_3349 * 0.47998047f))), 0.0f);
          _3525 = (_3521.x + _3516.x) * 0.5f;
          _3527 = (_3521.y + _3516.y) * 0.5f;
          _3591 = _3525;
          _3592 = _3527;
          _3593 = ((_3525 * _3503) + _3527);
          _3594 = ((_3525 * _3504) + _3527);
          _3595 = ((_3525 * _3505) + _3527);
        }
      } else {
        if (or((_2680 == 33), (_2680 == 53))) {
          _3544 = max(dot(float3(_2588, _2589, _2590), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3548 = sqrt(_2588) - _3544;
          _3549 = sqrt(_2589) - _3544;
          _3550 = sqrt(_2590) - _3544;
          _3557 = saturate(1.0f - (pow(_1780, 4.0f)));  // [sem: expr_sat]
          _3574 = ((((_3548 * _2681) + _3544) + (_3557 * (_3548 * (_2683 - _2681)))) * _2682);
          _3575 = ((((_3549 * _2681) + _3544) + ((_3549 * (_2683 - _2681)) * _3557)) * _2682);
          _3576 = ((((_3550 * _2681) + _3544) + ((_3550 * (_2683 - _2681)) * _3557)) * _2682);
        } else {
          _3574 = _3503;
          _3575 = _3504;
          _3576 = _3505;
        }
        __defer_3502_3573 = true;
      }
      if (__defer_3502_3573) {
        _3581 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1780), (1.0f - _3349)), 0.0f);
        _3591 = _3581.x;
        _3592 = _3581.y;
        _3593 = ((_3581.x * _3574) + _3581.y);
        _3594 = ((_3581.x * _3575) + _3581.y);
        _3595 = ((_3581.x * _3576) + _3581.y);
      }
    }
    _3598 = select(or(_3350, _3006), 1.0f, _3373) * _2510;
    _3600 = (_3593 * _3330) * _3598;
    _3602 = (_3594 * _3331) * _3598;
    _3604 = (_3595 * _3332) * _3598;
    _3605 = _2578 * _2510;
    _3606 = _2579 * _2510;
    _3607 = _2580 * _2510;
    bool __defer_3590_3865 = false;
    if (or(_2000, _1732)) {
      _3866 = _1761;
      _3867 = _1762;
      _3868 = _1763;
      _3869 = _1764;
      _3870 = _1765;
      _3871 = _3344;
      __defer_3590_3865 = true;
    } else {
      if (!or((_1654 == 6), or((_1768 == 106), or(((uint)((int)(_1654) + (int)(-27)) < (uint)2), or((_1654 == 105), (_1654 == 26)))))) {
        if (!(_1654 == 7)) {
          _3628 = exp2(log2(_3344) * (saturate(_125 * 0.03125f) + 1.0f));
          _3630 = _viewPos.x;
          _3631 = _viewPos.y;
          _3632 = _viewPos.z;
          _3638 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f);
          bool __branch_chain_3622;
          if (or((_1654 == 15), or((_1768 == 12), ((_1654 & -4) == 16)))) {
            _3657 = false;
            _3658 = true;
            __branch_chain_3622 = true;
          } else {
            if (!((uint)_1654 > (uint)10)) {
              _3657 = true;
              _3658 = false;
              __branch_chain_3622 = true;
            } else {
              if ((uint)_1654 < (uint)20) {
                _3657 = false;
                _3658 = false;
                __branch_chain_3622 = true;
              } else {
                if (!(_1654 == 97)) {
                  _3657 = (_1654 != 107);
                  _3658 = false;
                  __branch_chain_3622 = true;
                } else {
                  _3855 = _2598;
                  _3856 = _2684;
                  _3857 = _2588;
                  _3858 = _2589;
                  _3859 = _2590;
                  __branch_chain_3622 = false;
                }
              }
            }
          }
          if (__branch_chain_3622) {
            if (_3638.w < 1.0f) {
              _3662 = _weatherCheckFlag;
              if ((_3662 & 5) == 5) {
                if (_3638.y < 1.0f) {
                  _3668 = (_1654 == 36);
                  if (!_3668) {
                    _3671 = _climateTextureSize.x;
                    _3672 = _climateTextureSize.y;
                    _3678 = _climateTextureOnePixelMeter.x;
                    _3679 = _climateTextureOnePixelMeter.y;
                    _3690 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3671) >> 1))) + ((_3630 + _1077) / _3678)) / ((float)((int)(_3671)))), (1.0f - ((((float)((int)((int)(_3672) >> 1))) + ((_3632 + _1079) / _3679)) / ((float)((int)(_3672)))))), 0.0f);
                    _3696 = _3690.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3697 = _3690.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3698 = _3690.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3699 = _3690.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3696 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3697 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3698 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3699 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3701 = _paramGlobalSand.x;
                  _3703 = _paramGlobalSand.y;
                  _3706 = 1.0f - saturate(((_3631 + _1078) - _3701) / _3703);
                  if (!(_3706 <= 0.0f)) {
                    _3709 = saturate(_3628);  // [sem: _3628_sat]
                    _3722 = ((_3697 * 0.33951f) + (_3696 * 0.61312f)) + (_3698 * 0.04737f);
                    _3723 = ((_3697 * 0.91636f) + (_3696 * 0.0702f)) + (_3698 * 0.01345f);
                    _3724 = ((_3697 * 0.10958f) + (_3696 * 0.02062f)) + (_3698 * 0.8698f);
                    _3729 = select(_3658, 1.0f, ((float)((bool)(saturate(dot(float3(_736, _737, _738), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3731 = _enableSandAO;
                    bool __defer_3708_3764 = false;
                    if (_3731 == 1) {
                      _3734 = 1.0f - _3638.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3668) {
                        _3765 = ((((_3734 * 10.0f) * _3699) * _3706) * _3709);
                        __defer_3708_3764 = true;
                      } else {
                        _3745 = saturate(_3699 + -0.5f);  // [sem: expr_sat]
                        _3768 = _3722;
                        _3769 = _3723;
                        _3770 = _3724;
                        _3771 = ((((_3745 * 2.0f) * max((_3729 * _3638.x), min((_3709 * ((_3638.x * 7.0f) + 3.0f)), (_3745 * 40.0f)))) + (((_3734 * 10.0f) * _3709) * saturate((0.5f - _3699) * 2.0f))) * _3706);
                      }
                    } else {
                      _3763 = ((_3706 * _3699) * _3638.x) * _3729;
                      if (_3668) {
                        _3765 = _3763;
                        __defer_3708_3764 = true;
                      } else {
                        _3768 = _3722;
                        _3769 = _3723;
                        _3770 = _3724;
                        _3771 = _3763;  // [sem: _3765_sat]
                      }
                    }
                    if (__defer_3708_3764) {
                      _3768 = _3722;
                      _3769 = _3723;
                      _3770 = _3724;
                      _3771 = saturate(_3765);  // [sem: _3765_sat]
                    }
                  } else {
                    _3768 = 0.0f;
                    _3769 = 0.0f;
                    _3770 = 0.0f;
                    _3771 = 0.0f;  // [sem: _3765_sat]
                  }
                  _3775 = ((1.0f - _3638.w) * (1.0f - _3638.y)) * _3771;
                  _3776 = (_3775 > 0.0001f);
                  if (_3776) {
                    if (_3658) {
                      _3779 = saturate(_3775);  // [sem: _3775_sat]
                      _3806 = (((sqrt(_3768 * _2588) - _2588) * _3779) + _2588);
                      _3807 = (((sqrt(_3769 * _2589) - _2589) * _3779) + _2589);
                      _3808 = (((sqrt(_3770 * _2590) - _2590) * _3779) + _2590);
                    } else {
                      _3806 = ((_3775 * (_3768 - _2588)) + _2588);
                      _3807 = ((_3775 * (_3769 - _2589)) + _2589);
                      _3808 = ((_3775 * (_3770 - _2590)) + _2590);
                    }
                  } else {
                    _3806 = _2588;
                    _3807 = _2589;
                    _3808 = _2590;
                  }
                  if (and(_3668, _3776)) {
                    if (_3658) {
                      _3823 = (((sqrt(_2684 * 0.25f) - _2684) * saturate(_3775)) + _2684);
                      _3824 = _3806;
                      _3825 = _3807;
                      _3826 = _3808;
                    } else {
                      _3823 = ((_3775 * (0.25f - _2684)) + _2684);
                      _3824 = _3806;
                      _3825 = _3807;
                      _3826 = _3808;
                    }
                  } else {
                    _3823 = _2684;
                    _3824 = _3806;
                    _3825 = _3807;
                    _3826 = _3808;
                  }
                } else {
                  _3823 = _2684;
                  _3824 = _2588;
                  _3825 = _2589;
                  _3826 = _2590;
                }
                _3827 = saturate(_3824);  // [sem: _3824_sat]
                _3828 = saturate(_3825);  // [sem: _3825_sat]
                _3829 = saturate(_3826);  // [sem: _3826_sat]
                _3834 = (_3823 * (1.0f - _3628)) + _3628;
                _3837 = ((_3823 - _3834) * _3638.y) + _3834;
                _3844 = (((_3628 * _3628) * _3638.z) * ((float)((bool)(_3657)))) * saturate(dot(float3(_736, _737, _738), float3(0.0f, 1.0f, 0.0f)));
                _3845 = _3844 * -0.5f;
                _3855 = (_2598 - (_3628 * _2598));
                _3856 = (_3837 - (_3844 * _3837));
                _3857 = ((_3845 * _3827) + _3827);
                _3858 = ((_3845 * _3828) + _3828);
                _3859 = ((_3845 * _3829) + _3829);
              } else {
                _3855 = _2598;
                _3856 = _2684;
                _3857 = _2588;
                _3858 = _2589;
                _3859 = _2590;
              }
            } else {
              _3855 = _2598;
              _3856 = _2684;
              _3857 = _2588;
              _3858 = _2589;
              _3859 = _2590;
            }
          }
          _3866 = (half)(half(_3855));
          _3867 = (half)(half(_3856));
          _3868 = (half)(half(_3857));
          _3869 = (half)(half(_3858));
          _3870 = (half)(half(_3859));
          _3871 = _3628;
        } else {
          _3866 = _1761;
          _3867 = _1762;
          _3868 = _1763;
          _3869 = _1764;
          _3870 = _1765;
          _3871 = _3344;
        }
        __defer_3590_3865 = true;
      } else {
        _3877 = _3344;
        _3878 = _1763;
        _3879 = _1764;
        _3880 = _1765;
        _3881 = _1762;
        _3882 = _1761;
        _3883 = _3605;
        _3884 = _3606;
        _3885 = _3607;
        _3886 = 0.0f;
        _3887 = 0.0f;
        _3888 = 0.0f;
      }
    }
    if (__defer_3590_3865) {
      if (_1771) {
        _3877 = _3871;
        _3878 = _3868;
        _3879 = _3869;
        _3880 = _3870;
        _3881 = _3867;
        _3882 = _3866;
        _3883 = 0.0f;
        _3884 = 0.0f;
        _3885 = 0.0f;
        _3886 = (_3605 * _1658);
        _3887 = (_3606 * _1659);
        _3888 = (_3607 * _1660);
      } else {
        _3877 = _3871;
        _3878 = _3868;
        _3879 = _3869;
        _3880 = _3870;
        _3881 = _3867;
        _3882 = _3866;
        _3883 = _3605;
        _3884 = _3606;
        _3885 = _3607;
        _3886 = 0.0f;
        _3887 = 0.0f;
        _3888 = 0.0f;
      }
    }
    _3890 = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3895 = float(_3890.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3896 = float(_3890.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3897 = float(_3890.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1732) {
      _3901 = __3__36__0__0__g_sceneNormal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3917 = min(1.0f, ((((float)((uint)((uint)(_3901.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3918 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3901.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3919 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3901.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3921 = rsqrt(dot(float3(_3917, _3918, _3919), float3(_3917, _3918, _3919)));  // [sem: invLength]
      _3929 = (half)(half(_3921 * _3917));
      _3930 = (half)(half(_3921 * _3918));
      _3931 = (half)(half(_3921 * _3919));
    } else {
      _3929 = _526;
      _3930 = _527;
      _3931 = _528;
    }
    _3933 = _sunDirection.y;
    _3934 = (_3933 > 0.0f);
    bool __branch_chain_3928;
    if (_3934) {
      __branch_chain_3928 = true;
    } else {
      _3937 = _moonDirection.y;
      if (_3933 > _3937) {
        __branch_chain_3928 = true;
      } else {
        __branch_chain_3928 = false;
      }
    }
    if (__branch_chain_3928) {
      _3940 = _sunDirection.x;
      _3941 = _sunDirection.z;
      _3946 = _3940;
      _3947 = _3933;
      _3948 = _3941;
    } else {
      _3943 = _moonDirection.x;
      _3944 = _moonDirection.z;
      _3946 = _3943;
      _3947 = _3937;
      _3948 = _3944;
    }
    bool __defer_3945_3953 = false;
    if (_3934) {
      __defer_3945_3953 = true;
    } else {
      _3951 = _moonDirection.y;
      if (_3933 > _3951) {
        __defer_3945_3953 = true;
      } else {
        _3989 = _precomputedAmbient7.w;
        _3991 = _underwaterLightExtinction;
        if (!(_3991 == 0.0f)) {
          _3995 = _atmosphereSeaBaseline;
          _3997 = _viewPos.y;
          _3998 = _underwaterExtinctionStartDepth;
          _4001 = _underwaterExtinctionEndDepth;
          _4006 = saturate(((_3995 - _3998) - _3997) / (_4001 - _3998));  // [sem: expr_sat]
        } else {
          _4006 = 0.0f;  // [sem: expr_sat]
        }
        _4008 = _underwatertExtinctionScale.x;
        _4013 = _exposure0.x;
        _4015 = _inverseExposureBoostMax;
        _4021 = _moonDirection.x;
        _4022 = _moonDirection.z;
        _4023 = _sunDirection.x;
        _4024 = _sunDirection.z;
        _4030 = ((exp2(((-0.0f - ((_3991 * _4006) * _4008)) / min(_4015, max(1.0f, _4013))) * 1.442695f) * _3989) * (0.5f - (dot(float3(_4023, _3933, _4024), float3(_4021, _3951, _4022)) * 0.5f)));
      }
    }
    if (__defer_3945_3953) {
      _3955 = _precomputedAmbient7.y;
      _3957 = _underwaterLightExtinction;
      if (!(_3957 == 0.0f)) {
        _3961 = _atmosphereSeaBaseline;
        _3963 = _viewPos.y;
        _3964 = _underwaterExtinctionStartDepth;
        _3967 = _underwaterExtinctionEndDepth;
        _3972 = saturate(((_3961 - _3964) - _3963) / (_3967 - _3964));  // [sem: expr_sat]
      } else {
        _3972 = 0.0f;  // [sem: expr_sat]
      }
      _3974 = _underwatertExtinctionScale.x;
      _3979 = _exposure0.x;
      _3981 = _inverseExposureBoostMax;
      _4030 = (exp2(((-0.0f - ((_3957 * _3972) * _3974)) / min(_3981, max(1.0f, _3979))) * 1.442695f) * _3955);
    }
    _4032 = _earthRadius;
    _4034 = _viewPos.x;
    _4035 = _viewPos.y;
    _4036 = _viewPos.z;
    _4037 = _4034 + _1077;
    _4038 = _4035 + _1078;
    _4039 = _4038 + _4032;
    _4040 = _4036 + _1079;
    _4046 = sqrt(((_4037 * _4037) + (_4039 * _4039)) + (_4040 * _4040));
    _4051 = dot(float3((_4037 / _4046), (_4039 / _4046), (_4040 / _4046)), float3(_3946, _3947, _3948));
    _4053 = _atmosphereThickness;
    _4057 = min(max(((_4046 - _4032) / _4053), 16.0f), (_4053 + -16.0f));
    _4065 = max(_4057, 0.0f);
    _4072 = (-0.0f - sqrt((_4065 + (_4032 * 2.0f)) * _4065)) / (_4065 + _4032);
    if (_4051 > _4072) {
      _4095 = ((exp2(log2(saturate((_4051 - _4072) / (1.0f - _4072))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4095 = ((exp2(log2(saturate((_4072 - _4051) / (_4072 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4100 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4057 + -16.0f) / (_4053 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4095), 0.0f);
    _4104 = _rayleighScatteringColor;
    _4117 = _mieAerosolDensity;
    _4118 = _mieAerosolAbsorption;
    _4122 = ((_4100.y * 2e-05f) * _4117) * (_4118 + 1.0f);
    _4124 = _ozoneRatio;
    _4140 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4104)) >> 16) & 255)))) * 1.9607843e-07f) + (_4124 * 2.0556001e-06f)) * _4100.x) + _4122) * -1.442695f);
    _4141 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4104)) >> 8) & 255)))) * 1.9607843e-07f) + (_4124 * 4.9788005e-06f)) * _4100.x) + _4122) * -1.442695f);
    _4142 = exp2(((((_4124 * 2.1360002e-07f) + (((float)((uint)((uint)(_4104 & 255)))) * 1.9607843e-07f)) * _4100.x) + _4122) * -1.442695f);
    _4158 = sqrt(_2689);
    _4160 = _cloudAltitude;
    _4166 = (_4160 - (max(((_4158 * _4158) + -400000.0f), 0.0f) * 1e-06f)) - _4035;
    _4174 = _cloudThickness;
    _4178 = (_4174 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3947 > 0.0f))) - (int)((int)(uint)((int)(_3947 < 0.0f)))))) * 0.5f))) + _4166;
    if (_1078 < _4166) {
      _4181 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3946, _3947, _3948));
      _4187 = select((abs(_4181) < 1e-08f), 1e+08f, ((_4178 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1077, _1078, _1079))) / _4181));
      _4193 = ((_4187 * _3946) + _1077);
      _4194 = _4178;
      _4195 = ((_4187 * _3948) + _1079);
    } else {
      _4193 = _1077;
      _4194 = _1078;
      _4195 = _1079;
    }
    _4206 = _cloudScatteringCoefficient;
    _4207 = _distanceScale;
    _4215 = saturate(abs(_3947) * 4.0f);  // [sem: expr_sat]
    _4217 = (_4215 * _4215) * exp2(((_4207 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4193 * 5e-05f) + 0.5f), ((_4194 - _4166) / _4174), ((_4195 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4206 / _4207));
    _4224 = ((1.0f - _4217) * saturate(((_1078 - _4174) - _4166) * 0.1f)) + _4217;
    _4225 = _4224 * (((_4141 * 0.33951f) + (_4140 * 0.61312f)) + (_4142 * 0.04737f));
    _4226 = _4224 * (((_4141 * 0.91636f) + (_4140 * 0.0702f)) + (_4142 * 0.01345f));
    _4227 = _4224 * (((_4141 * 0.10958f) + (_4140 * 0.02062f)) + (_4142 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4225/_4226/_4227 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4243 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4225 * _4030) : ((((_4225 * 0.61312f) + (_4226 * 0.33951f)) + (_4227 * 0.04737f)) * _4030);
    _4244 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4226 * _4030) : ((((_4225 * 0.0702f) + (_4226 * 0.91636f)) + (_4227 * 0.01345f)) * _4030);
    _4245 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4227 * _4030) : ((((_4225 * 0.02062f) + (_4226 * 0.10958f)) + (_4227 * 0.8698f)) * _4030);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4247 = _lightingParams.x;
    _4249 = _renderParams2.w;
    _4250 = float(_3878);
    _4251 = float(_3879);
    _4252 = float(_3880);
    if (!_2628) {
      _4258 = and(_189, ((uint)((int)(_1654) + (int)(-105)) < (uint)2));
    } else {
      _4258 = true;
    }
    _4260 = float(max(0.010002136h, _3881));
    _4261 = float(_3882);
    _4264 = (_1654 == 107);
    _4267 = or(_1726, or(((uint)((int)(_1654) + (int)(-11)) < (uint)9), or(_4264, _4258)));
    if (or((_1768 == 26), or((_1654 == 105), (_1654 == 28)))) {
      _4278 = true;
      _4280 = _4278;
      _4281 = _4264;
    } else {
      _4275 = (_1654 == 106);
      if (!(_1654 == 19)) {
        _4278 = _4275;
        _4280 = _4278;
        _4281 = _4264;
      } else {
        _4280 = _4275;
        _4281 = true;
      }
    }
    _4288 = float(_3929);
    _4289 = float(_3930);
    _4290 = float(_3931);
    _4292 = __3__36__0__0__g_sceneDecalMask.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1654 == 97) {
      _4304 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4292.x)) >> 2)))) * 0.015873017f);
      _4305 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4292.x) & 2)))) >> 1) + (int)(97));
      _4306 = 0.0f;
      _4307 = 0.0f;
      _4308 = 0.0f;
      _4309 = 0.0f;
    } else {
      _4304 = select(_4267, _4261, 0.0f);
      _4305 = _1654;
      _4306 = _1152;
      _4307 = _1153;
      _4308 = _1154;
      _4309 = _1155;
    }
    _4312 = (_4305 == 40);
    _4316 = float(saturate(_209));
    _4317 = _4316 * _4316;
    _4318 = _4317 * _4317;
    _4319 = _4318 * _4318;
    _4321 = _bufferSizeAndInvSize.z;
    _4322 = _bufferSizeAndInvSize.w;
    _4330 = ((_4319 * _4319) * select(or(or(_2431, or(_4280, _4281)), _4312), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4321 * _108), (_4322 * _109)), 0.0f))).y);
    _4335 = _4288 - (_4330 * _4288);
    _4336 = (_4330 * (1.0f - _4289)) + _4289;
    _4337 = _4290 - (_4330 * _4290);
    _4339 = rsqrt(dot(float3(_4335, _4336, _4337), float3(_4335, _4336, _4337)));  // [sem: invLength]
    _4340 = _4335 * _4339;
    _4341 = _4336 * _4339;
    _4342 = _4337 * _4339;
    _4343 = (_4305 == 37);
    if (!_4343) {
      _4347 = select(or(_4267, (_4305 == 54)), 0.0f, _4261);
      if ((_4305 & -5) == 51) {
        _4356 = _4347;
        _4357 = saturate(((_4251 + _4250) + _4252) * 1.2f);  // [sem: expr_sat]
      } else {
        _4356 = _4347;
        _4357 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4356 = 0.0f;
      _4357 = 1.0f;  // [sem: expr_sat]
    }
    _4363 = (0.7f / min(max(max(max(_4250, _4251), _4252), 0.01f), 0.7f)) * _4357;
    _4373 = (((_4363 * _4250) + -0.04f) * _4356) + 0.04f;
    _4374 = (((_4363 * _4251) + -0.04f) * _4356) + 0.04f;
    _4375 = (((_4363 * _4252) + -0.04f) * _4356) + 0.04f;
    _4376 = float(_3881);
    _4377 = _4305 & -2;
    _4378 = (_4377 == 64);
    _4381 = ((((int)(uint)(_4378)) & _3352) == 0);
    if (_4381) {
      _4394 = saturate(exp2((_4376 * _4376) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4384 = _cavityParams.z;
      _4394 = select((_4384 > 0.0f), select(_190, 0.0f, _1105), 1.0f);  // [sem: expr_sat]
    }
    _4395 = select(_3372, 1.0f, _4394);
    if (_4378) {
      _4401 = (_4395 * _4373);
      _4402 = (_4395 * _4374);
      _4403 = (_4395 * _4375);
    } else {
      _4401 = _4373;
      _4402 = _4374;
      _4403 = _4375;
    }
    _4404 = _4260 * _4260;
    _4405 = _4404 * _4404;
    _4407 = ((uint)((int)(_4305) + (int)(-97)) < (uint)2);
    _4409 = select(_4407, 0.5f, (_4260 * 0.60009766f));
    _4410 = _4409 * _4409;
    _4411 = _4410 * _4410;
    _4412 = (_4305 == 108);
    bool __defer_4400_4428 = false;
    if (!or((_4305 == 98), or(_4412, (_4377 == 96)))) {
      if ((uint)((int)(_4305) + (int)(-105)) < (uint)2) {
        _4429 = _189;
        __defer_4400_4428 = true;
      } else {
        if ((uint)_4305 > (uint)11) {
          if (!or(((uint)_4305 < (uint)21), (_4305 == 107))) {
            _4429 = false;
            __defer_4400_4428 = true;
          } else {
            _4432 = false;
            _4433 = true;
          }
        } else {
          if (!(_4305 == 6)) {
            _4429 = false;
            __defer_4400_4428 = true;
          } else {
            _4432 = false;
            _4433 = true;
          }
        }
      }
    } else {
      _4429 = true;
      __defer_4400_4428 = true;
    }
    if (__defer_4400_4428) {
      _4432 = _4429;
      _4433 = (_4305 == 7);
    }
    _4438 = exp2(log2(float(_3890.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4431;
    if (_3934) {
      __branch_chain_4431 = true;
    } else {
      _4441 = _moonDirection.y;
      if (_3933 > _4441) {
        __branch_chain_4431 = true;
      } else {
        __branch_chain_4431 = false;
      }
    }
    if (__branch_chain_4431) {
      _4444 = _sunDirection.x;
      _4445 = _sunDirection.z;
      _4450 = _4444;
      _4451 = _3933;
      _4452 = _4445;
    } else {
      _4447 = _moonDirection.x;
      _4448 = _moonDirection.z;
      _4450 = _4447;
      _4451 = _4441;
      _4452 = _4448;
    }
    _4453 = _4243 * _4247;
    _4454 = _4244 * _4247;
    _4455 = _4245 * _4247;
    _4456 = _4450 - _1082;
    _4457 = _4451 - _1083;
    _4458 = _4452 - _1084;
    _4460 = rsqrt(dot(float3(_4456, _4457, _4458), float3(_4456, _4457, _4458)));  // [sem: invLength]
    _4461 = _4460 * _4456;
    _4462 = _4460 * _4457;
    _4463 = _4460 * _4458;
    _4464 = dot(float3(float(select(_1726, _208, _3929)), float(select(_1726, _209, _3930)), float(select(_1726, _210, _3931))), float3(_4450, _4451, _4452));
    _4465 = dot(float3(_4340, _4341, _4342), float3(_4450, _4451, _4452));
    _4467 = saturate(dot(float3(_4340, _4341, _4342), float3(_1772, _1773, _1774)));  // [sem: expr_sat]
    _4469 = saturate(dot(float3(_4340, _4341, _4342), float3(_4461, _4462, _4463)));  // [sem: expr_sat]
    _4470 = dot(float3(_1772, _1773, _1774), float3(_4461, _4462, _4463));
    _4472 = saturate(dot(float3(_4450, _4451, _4452), float3(_4461, _4462, _4463)));  // [sem: expr_sat]
    _4473 = (_4377 == 66);
    _4474 = (_4305 == 52);
    _4475 = or(_4474, _4473);
    bool __defer_4449_4799 = false;
    if (_4475) {
      _4477 = max(0.05f, _4260);
      _4479 = _bevelParams.y;
      if (_4474) {
        _4483 = _globalLightParams.z;
        _4487 = _globalLightParams.w;
        _4492 = (((asfloat(_4483) * _4260) + _4479) + (asfloat(_4487) * float(_281)));
      } else {
        _4492 = _4479;
      }
      _4506 = _2692 + 1.0f;
      _4510 = (_1649 * 7.0f) + 1.0f;
      _4515 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1077, _1078, _1079), float3(((_1653 * _3375) - (_1652 * _3376)), ((_1651 * _3376) - (_1653 * _3374)), ((_1652 * _3374) - (_1651 * _3375)))) * 2.0f) / _4506) * _4510), (((dot(float3(_1077, _1078, _1079), float3(_1651, _1652, _1653)) * 0.5f) / _4506) * _4510)), 0.0f);
      _4522 = saturate((_4260 * 2.0f) + (_1649 * 0.5f));  // [sem: expr_sat]
      _4523 = _4515.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4524 = _4515.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4525 = _4515.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4536 = dot(float3(_1651, _1652, _1653), float3(_4450, _4451, _4452));
      _4537 = dot(float3(_1651, _1652, _1653), float3(_1772, _1773, _1774));
      _4543 = cos(abs(asin(_4537) - asin(_4536)) * 0.5f);
      _4547 = _4450 - (_4536 * _1651);
      _4548 = _4451 - (_4536 * _1652);
      _4549 = _4452 - (_4536 * _1653);
      _4553 = _1772 - (_4537 * _1651);
      _4554 = _1773 - (_4537 * _1652);
      _4555 = _1774 - (_4537 * _1653);
      _4562 = rsqrt((dot(float3(_4553, _4554, _4555), float3(_4553, _4554, _4555)) * dot(float3(_4547, _4548, _4549), float3(_4547, _4548, _4549))) + 0.0001f) * dot(float3(_4547, _4548, _4549), float3(_4553, _4554, _4555));
      _4566 = sqrt(saturate((_4562 * 0.5f) + 0.5f));
      _4571 = _debugNormal.x;
      _4573 = _debugNormal.y;
      _4575 = _4477 * _4477;
      _4577 = _globalLightParams.y;
      _4582 = _variableRateShadingParams.z;
      _4584 = saturate(_4582 * _4575);  // [sem: expr_sat]
      _4585 = _variableRateShadingParams.w;
      _4587 = saturate(_4585 * _4575);  // [sem: expr_sat]
      _4588 = _4477 * 0.4f;
      _4589 = log2(_4250);
      _4590 = log2(_4251);
      _4591 = log2(_4252);
      _4595 = _4537 + _4536;
      _4596 = _4595 - (_4571 * _4492);
      _4597 = _4566 * 1.4142135f;
      _4598 = saturate(asfloat(_4577) * _4575) * _4597;
      _4600 = (_4596 * _4596) * -0.5f;
      _4606 = exp2((_4600 / (_4598 * _4598)) * 1.442695f) / (_4598 * 2.5066283f);
      _4612 = 1.0f - sqrt(saturate((dot(float3(_1772, _1773, _1774), float3(_4450, _4451, _4452)) * 0.5f) + 0.5f));
      _4613 = _4612 * _4612;
      _4619 = (_4566 * 0.25f) * (((_4613 * _4613) * (_4612 * 0.9534794f)) + 0.046520565f);
      if (_4305 == 66) {
        _4622 = (_4588 * _4588) * _4597;
        _4634 = (((exp2((_4600 / (_4622 * _4622)) * 1.442695f) / (_4622 * 2.5066283f)) + _4606) * _4619);
      } else {
        _4634 = (_4619 * _4606);
      }
      _4638 = _4595 - _4492;
      _4647 = 1.0f / ((1.19f / _4543) + (_4543 * 0.36f));
      _4652 = ((_4647 * (0.6f - (_4562 * 0.8f))) + 1.0f) * _4566;
      _4658 = 1.0f - (sqrt(saturate(1.0f - (_4652 * _4652))) * _4543);
      _4659 = _4658 * _4658;
      _4663 = 0.9534794f - ((_4659 * _4659) * (_4658 * 0.9534794f));
      _4664 = _4647 * _4652;
      _4669 = (sqrt(1.0f - (_4664 * _4664)) * 0.5f) / _4543;
      _4681 = ((_4663 * _4663) * (exp2((((_4638 * _4638) * -0.5f) / (_4584 * _4584)) * 1.442695f) / (_4584 * 2.5066283f))) * exp2(-5.741926f - (_4562 * 5.265837f));
      _4685 = _4595 - (_4573 * _4492);
      _4695 = 1.0f - (_4543 * 0.5f);
      _4696 = _4695 * _4695;
      _4700 = (_4696 * _4696) * (0.9534794f - (_4543 * 0.4767397f));
      _4702 = 0.9534794f - _4700;
      _4703 = 0.8f / _4543;
      _4719 = (((_4702 * _4702) * (_4700 + 0.046520565f)) * (exp2((((_4685 * _4685) * -0.5f) / (_4587 * _4587)) * 1.442695f) / (_4587 * 2.5066283f))) * exp2((_4562 * 24.525816f) + -24.208424f);
      _4726 = saturate(_4465);  // [sem: _4465_sat]
      _4736 = -0.0f - _4726;
      _4747 = saturate((_4465 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4752 = max(0.001f, dot(float3(_4250, _4251, _4252), float3(0.3f, 0.59f, 0.11f)));
      _4771 = ((((1.0f - abs(_4465)) - _4747) * 0.33f) + _4747) * 0.07957747f;
      _4773 = (exp2(log2(_4250 / _4752) * (1.0f - _3895)) * _4771) * sqrt(_4250);
      _4775 = (exp2(log2(_4251 / _4752) * (1.0f - _3896)) * _4771) * sqrt(_4251);
      _4777 = (exp2(log2(_4252 / _4752) * (1.0f - _3897)) * _4771) * sqrt(_4252);
      _4784 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4719 * exp2(log2(exp2(_4589)) * _4703)) + (_4681 * exp2(_4669 * _4589))) * _4736)))));
      _4785 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4719 * exp2(log2(exp2(_4590)) * _4703)) + (_4681 * exp2(_4669 * _4590))) * _4736)))));
      _4786 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4719 * exp2(log2(exp2(_4591)) * _4703)) + (_4681 * exp2(_4669 * _4591))) * _4736)))));
      _4796 = -0.0f - min(0.0f, ((_3895 * 0.31830987f) * min(0.0f, (-0.0f - ((_4634 * (lerp(_4523, 1.0f, _4522))) * _4726)))));
      _4797 = -0.0f - min(0.0f, ((_3896 * 0.31830987f) * min(0.0f, (-0.0f - ((_4634 * (lerp(_4524, 1.0f, _4522))) * _4726)))));
      _4798 = -0.0f - min(0.0f, ((_3897 * 0.31830987f) * min(0.0f, (-0.0f - ((_4634 * (lerp(_4525, 1.0f, _4522))) * _4726)))));
      if (!_4473) {
        _4800 = _4784;
        _4801 = _4785;
        _4802 = _4786;
        _4803 = _4796;
        _4804 = _4797;
        _4805 = _4798;
        _4806 = _4773;
        _4807 = _4775;
        _4808 = _4777;
        __defer_4449_4799 = true;
      } else {
        _5264 = _4470;
        _5265 = _4469;
        _5266 = _4784;
        _5267 = _4785;
        _5268 = _4786;
        _5269 = _4796;
        _5270 = _4797;
        _5271 = _4798;
        _5272 = _4773;
        _5273 = _4775;
        _5274 = _4777;
      }
    } else {
      _4800 = 0.0f;
      _4801 = 0.0f;
      _4802 = 0.0f;
      _4803 = 0.0f;
      _4804 = 0.0f;
      _4805 = 0.0f;
      _4806 = 0.0f;
      _4807 = 0.0f;
      _4808 = 0.0f;
      __defer_4449_4799 = true;
    }
    if (__defer_4449_4799) {
      if (!_4474) {
        _4810 = (_4305 == 33);
        _4811 = (_4305 == 53);
        _4812 = or(_4810, _4811);
        bool __defer_4809_4979 = false;
        if (_4812) {
          _4819 = _effectiveMetallicForVelvet;
          _4827 = (saturate(_4464) * 0.31830987f) * (((saturate(1.0f - _4819) + -1.0f) * _4309) + 1.0f);
          _4833 = max(dot(float3(_4250, _4251, _4252), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4834 = sqrt(_4250);
          _4835 = sqrt(_4251);
          _4836 = sqrt(_4252);
          _4837 = _4834 - _4833;
          _4838 = _4835 - _4833;
          _4839 = _4836 - _4833;
          _4846 = saturate(1.0f - (pow(_4467, 4.0f)));  // [sem: expr_sat]
          _4859 = (((_4838 * _4306) + _4833) + ((_4838 * (_4309 - _4306)) * _4846)) * _4307;
          _4862 = saturate(1.0f - saturate(_4470));  // [sem: expr_sat]
          _4863 = _4862 * _4862;
          _4865 = (_4863 * _4863) * _4862;
          _4868 = _4865 * saturate(_4859 * 50.0f);
          _4869 = 1.0f - _4865;
          _4870 = _4869 * _4307;
          _4874 = (_4870 * (((_4837 * _4306) + _4833) + (_4846 * (_4837 * (_4309 - _4306))))) + _4868;
          _4875 = (_4869 * _4859) + _4868;
          _4876 = (_4870 * (((_4839 * _4306) + _4833) + ((_4839 * (_4309 - _4306)) * _4846))) + _4868;
          _4877 = min(_4469, 0.9999f);
          _4878 = _4877 * _4877;
          _4879 = 1.0f - _4878;
          _4891 = (((exp2(((-0.0f - _4878) / (_4879 * _4405)) * 1.442695f) * 4.0f) / (_4879 * _4879)) + 1.0f) / ((_4405 * 12.566371f) + 3.1415927f);
          _4895 = ((_4467 + _4465) - (_4467 * _4465)) * 4.0f;
          _4899 = (_4874 * _4891) / _4895;
          _4900 = (_4875 * _4891) / _4895;
          _4901 = (_4876 * _4891) / _4895;
          _4902 = 1.0f - _4404;
          _4914 = (((_4469 * _4405) - _4469) * _4469) + 1.0f;
          _4918 = (_4405 / ((_4914 * _4914) * 3.1415927f)) * (0.5f / ((((_4467 * _4902) + _4404) * _4464) + (_4467 * ((_4464 * _4902) + _4404))));
          _4934 = saturate(_4465);  // [sem: _4465_sat]
          _4939 = (_4308 * 1.5f) + 2.5f;
          _4940 = _4939 * _4939;
          _4950 = (max(0.0f, (0.3f - _4464)) * 0.25f) * ((exp2(_4940 * -0.48089835f) * 3.0f) + exp2(_4940 * -1.442695f));
          _4975 = (((1.0f - _4309) * 0.4774648f) * saturate(_4308)) * saturate((pow(_4469, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4464))) * 3.0f));
          _4980 = (_4975 * _4834);
          _4981 = (_4975 * _4835);
          _4982 = (_4975 * _4836);
          _4983 = ((((max((_4918 * _4874), 0.0f) - _4899) * _4306) + _4899) * _4934);
          _4984 = ((((max((_4918 * _4875), 0.0f) - _4900) * _4306) + _4900) * _4934);
          _4985 = ((((max((_4918 * _4876), 0.0f) - _4901) * _4306) + _4901) * _4934);
          _4986 = (((_4834 * _3895) * _4950) + _4827);
          _4987 = (((_4835 * _3896) * _4950) + _4827);
          _4988 = (((_4836 * _3897) * _4950) + _4827);
          __defer_4809_4979 = true;
        } else {
          if (or((_4464 > 0.0f), (_4465 > 0.0f))) {
            _4980 = 0.0f;
            _4981 = 0.0f;
            _4982 = 0.0f;
            _4983 = 0.0f;
            _4984 = 0.0f;
            _4985 = 0.0f;
            _4986 = 0.0f;
            _4987 = 0.0f;
            _4988 = 0.0f;
            __defer_4809_4979 = true;
          } else {
            _5264 = _4470;
            _5265 = _4469;
            _5266 = _4800;
            _5267 = _4801;
            _5268 = _4802;
            _5269 = _4803;
            _5270 = _4804;
            _5271 = _4805;
            _5272 = _4806;
            _5273 = _4807;
            _5274 = _4808;
          }
        }
        if (__defer_4809_4979) {
          if (!_4810) {
            bool __defer_4989_5151 = false;
            if (_4811) {
              _5152 = _4803;
              _5153 = _4804;
              _5154 = _4805;
              _5155 = _4806;
              _5156 = _4807;
              _5157 = _4808;
              __defer_4989_5151 = true;
            } else {
              _4991 = saturate(_4464);  // [sem: _4464_sat]
              _4992 = 1.0f - _4405;
              _4993 = 1.0f - _4472;
              _4994 = _4993 * _4993;
              _4997 = ((_4994 * _4994) * _4993) + _4472;
              _4998 = 1.0f - _4991;
              _4999 = _4998 * _4998;
              _5004 = 1.0f - _4467;
              _5005 = _5004 * _5004;
              _5032 = (_4991 * 0.31830987f) * ((((_4472 * ((((_4992 * 34.5f) + -59.0f) * _4992) + 24.5f)) * exp2(-0.0f - (max(((_4992 * 73.2f) + -21.2f), 8.9f) * sqrt(_4469)))) + _4997) + ((((1.0f - ((_4999 * _4999) * (_4998 * 0.75f))) * (1.0f - ((_5005 * _5005) * (_5004 * 0.75f)))) - _4997) * saturate((_4992 * 2.2f) + -0.5f)));
              _5035 = saturate(1.0f - saturate(_4470));  // [sem: expr_sat]
              _5036 = _5035 * _5035;
              _5038 = (_5036 * _5036) * _5035;
              _5041 = _5038 * saturate(_4402 * 50.0f);
              _5042 = 1.0f - _5038;
              _5046 = (_5042 * _4401) + _5041;
              _5047 = (_5042 * _4402) + _5041;
              _5048 = (_5042 * _4403) + _5041;
              if (!(_4305 == 29)) {
                _5050 = saturate(_4465);  // [sem: _4465_sat]
                _5051 = 1.0f - _4404;
                _5063 = (((_4469 * _4405) - _4469) * _4469) + 1.0f;
                _5067 = (_4405 / ((_5063 * _5063) * 3.1415927f)) * (0.5f / ((((_4467 * _5051) + _4404) * _4465) + (_4467 * ((_4465 * _5051) + _4404))));
                _5078 = (max((_5067 * _5046), 0.0f) * _5050);
                _5079 = (max((_5067 * _5047), 0.0f) * _5050);
                _5080 = (max((_5067 * _5048), 0.0f) * _5050);
              } else {
                _5078 = 0.0f;
                _5079 = 0.0f;
                _5080 = 0.0f;
              }
              bool __defer_5077_5123 = false;
              bool __defer_5077_5118 = false;
              if (_4378) {
                if (_4305 == 65) {
                  _5124 = _5078;
                  _5125 = _5079;
                  _5126 = _5080;
                  __defer_5077_5123 = true;
                } else {
                  _5088 = 1.0f - _4410;
                  _5100 = (((_4469 * _4411) - _4469) * _4469) + 1.0f;
                  _5104 = (_4411 / ((_5100 * _5100) * 3.1415927f)) * (0.5f / ((((_4467 * _5088) + _4410) * _4465) + (_4467 * ((_4465 * _5088) + _4410))));
                  _5111 = saturate(_4465) * 0.39990234f;
                  _5119 = ((max((_5104 * _5046), 0.0f) * _5111) + (_5078 * 0.60009766f));
                  _5120 = ((max((_5104 * _5047), 0.0f) * _5111) + (_5079 * 0.60009766f));
                  _5121 = ((max((_5104 * _5048), 0.0f) * _5111) + (_5080 * 0.60009766f));
                  __defer_5077_5118 = true;
                }
              } else {
                _5119 = _5078;
                _5120 = _5079;
                _5121 = _5080;
                __defer_5077_5118 = true;
              }
              if (__defer_5077_5118) {
                if (_4305 == 65) {
                  _5124 = _5119;
                  _5125 = _5120;
                  _5126 = _5121;
                  __defer_5077_5123 = true;
                } else {
                  _5152 = _5119;
                  _5153 = _5120;
                  _5154 = _5121;
                  _5155 = _5032;
                  _5156 = _5032;
                  _5157 = _5032;
                  __defer_4989_5151 = true;
                }
              }
              if (__defer_5077_5123) {
                _5128 = _exposure2.x;
                _5129 = max(1e-06f, _5128);
                _5138 = ((_4991 * 50.265484f) * (pow(_4467, 16.0f))) / (((_5129 * _5129) * 1e+06f) + 1.0f);
                _5225 = ((((_5138 * _4250) - _5032) * _4304) + _5032);
                _5226 = ((((_5138 * _4251) - _5032) * _4304) + _5032);
                _5227 = ((((_5138 * _4252) - _5032) * _4304) + _5032);
                _5228 = _4470;
                _5229 = _4469;
                _5230 = _5124;
                _5231 = _5125;
                _5232 = _5126;
              }
            }
            if (__defer_4989_5151) {
              if (or(_4343, (_4305 == 54))) {
                _5162 = dot(float3(_1772, _1773, _1774), float3(_4340, _4341, _4342)) * 2.0f;
                _5166 = _1772 - (_5162 * _4340);
                _5167 = _1773 - (_5162 * _4341);
                _5168 = _1774 - (_5162 * _4342);
                _5169 = _4450 - _5166;
                _5170 = _4451 - _5167;
                _5171 = _4452 - _5168;
                _5173 = rsqrt(dot(float3(_5169, _5170, _5171), float3(_5169, _5170, _5171)));  // [sem: invLength]
                _5174 = _5169 * _5173;
                _5175 = _5170 * _5173;
                _5176 = _5171 * _5173;
                _5177 = -0.0f - _5166;
                _5178 = -0.0f - _5167;
                _5179 = -0.0f - _5168;
                _5181 = saturate(dot(float3(_4340, _4341, _4342), float3(_5177, _5178, _5179)));  // [sem: expr_sat]
                _5183 = saturate(dot(float3(_4340, _4341, _4342), float3(_5174, _5175, _5176)));  // [sem: expr_sat]
                _5185 = saturate(_4465);  // [sem: _4465_sat]
                _5196 = 1.0f - ((_5183 * _5183) * 0.9f);
                _5199 = (0.03183099f / (_5196 * _5196)) * (0.5f / ((((_5181 * 0.9f) + 0.1f) * _4465) + (_5181 * ((_4465 * 0.9f) + 0.1f))));
                _5225 = _5155;
                _5226 = _5156;
                _5227 = _5157;
                _5228 = dot(float3(_5177, _5178, _5179), float3(_5174, _5175, _5176));
                _5229 = _5183;
                _5230 = (((float(half(max((_5199 * _4250), 0.0f) * _5185)) - _5152) * 0.875f) + _5152);
                _5231 = (((float(half(max((_5199 * _4251), 0.0f) * _5185)) - _5153) * 0.875f) + _5153);
                _5232 = (((float(half(max((_5199 * _4252), 0.0f) * _5185)) - _5154) * 0.875f) + _5154);
              } else {
                _5225 = _5155;
                _5226 = _5156;
                _5227 = _5157;
                _5228 = _4470;
                _5229 = _4469;
                _5230 = _5152;
                _5231 = _5153;
                _5232 = _5154;
              }
            }
          } else {
            _5225 = _4806;
            _5226 = _4807;
            _5227 = _4808;
            _5228 = _4470;
            _5229 = _4469;
            _5230 = _4803;
            _5231 = _4804;
            _5232 = _4805;
          }
          _5254 = select(_4812, _4983, _5230) * _3895;
          _5255 = select(_4812, _4984, _5231) * _3896;
          _5256 = select(_4812, _4985, _5232) * _3897;
          _5264 = _5228;
          _5265 = _5229;
          _5266 = select(_4812, 0.0f, _4800);
          _5267 = select(_4812, 0.0f, _4801);
          _5268 = select(_4812, 0.0f, _4802);
          _5269 = select(_4812, (_5254 + _4980), _5254);
          _5270 = select(_4812, (_5255 + _4981), _5255);
          _5271 = select(_4812, (_5256 + _4982), _5256);
          _5272 = (select(_4812, _4986, (-0.0f - min(-0.0f, (-0.0f - _5225)))) * _3895);
          _5273 = (select(_4812, _4987, (-0.0f - min(-0.0f, (-0.0f - _5226)))) * _3896);
          _5274 = (select(_4812, _4988, (-0.0f - min(-0.0f, (-0.0f - _5227)))) * _3897);
        }
      } else {
        _5264 = _4470;
        _5265 = _4469;
        _5266 = _4800;
        _5267 = _4801;
        _5268 = _4802;
        _5269 = _4803;
        _5270 = _4804;
        _5271 = _4805;
        _5272 = _4806;
        _5273 = _4807;
        _5274 = _4808;
      }
    }
    if (_4433) {
      _5278 = max(0.0f, (0.3f - _4464)) * 0.23190688f;
      _5286 = ((_5278 * _3895) + _5272);
      _5287 = ((_5278 * _3896) + _5273);
      _5288 = ((_5278 * _3897) + _5274);
    } else {
      _5286 = _5272;
      _5287 = _5273;
      _5288 = _5274;
    }
    if (_4312) {
      _5292 = max(0.0f, (0.3f - _4464)) * 0.23190688f;
      _5300 = ((_5292 * _3895) + _5286);
      _5301 = ((_5292 * _3896) + _5287);
      _5302 = ((_5292 * _3897) + _5288);
    } else {
      _5300 = _5286;
      _5301 = _5287;
      _5302 = _5288;
    }
    _5304 = 1.0f - (_5264 * 0.85f);
    bool __defer_5299_5660 = false;
    bool __defer_5299_5641 = false;
    if (_4378) {
      _5308 = max(4.0f, _4438);
      _5309 = _5308 * _5308;
      _5311 = exp2(_5309 * -225.4211f);
      _5316 = exp2(_5309 * -29.807749f);
      _5324 = exp2(_5309 * -7.7149463f);
      _5330 = exp2(_5309 * -2.5444357f);
      _5332 = _5330 * 0.007f;
      _5337 = exp2(_5309 * -0.72497237f);
      _5352 = saturate(dot(float3(_4450, _4451, _4452), float3((-0.0f - _3374), (-0.0f - _3375), (-0.0f - _3376))) + 0.3f) * 0.31830987f;
      _5642 = _3895;
      _5643 = _3896;
      _5644 = _3897;
      _5645 = _5266;
      _5646 = _5267;
      _5647 = _5268;
      _5648 = ((_5352 * ((((((_5316 * 0.1f) + (_5311 * 0.233f)) + (_5324 * 0.118f)) + (_5330 * 0.113f)) + (_5337 * 0.358f)) + (exp2(_5309 * -0.19469568f) * 0.078f))) + _5300);
      _5649 = ((_5352 * (((((_5316 * 0.336f) + (_5311 * 0.455f)) + (_5324 * 0.198f)) + _5332) + (_5337 * 0.004f))) + _5301);
      _5650 = ((_5352 * (((_5316 * 0.344f) + (_5311 * 0.649f)) + _5332)) + _5302);
      __defer_5299_5641 = true;
    } else {
      if (_4475) {
        _5362 = dot(float3(_4250, _4251, _4252), float3(0.212671f, 0.71516f, 0.072169f)) * _4249;
        _5365 = _5362 + (_1703 - (_5362 * _1703));
        _5367 = saturate(_125 + -7.0f);  // [sem: expr_sat]
        _5383 = (((pow(_3895, 1.2f)) - _3895) * _5367) + _3895;
        _5384 = (((pow(_3896, 1.2f)) - _3896) * _5367) + _3896;
        _5385 = (((pow(_3897, 1.2f)) - _3897) * _5367) + _3897;
        _5391 = saturate(abs(dot(float3(_4450, _4451, _4452), float3(_1651, _1652, _1653))));  // [sem: expr_sat]
        _5400 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5391, _4260, saturate(sqrt(sqrt(_4250)))), 0.0f);
        _5403 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5391, _4260, saturate(sqrt(sqrt(_4251)))), 0.0f);
        _5406 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5391, _4260, saturate(sqrt(sqrt(_4252)))), 0.0f);
        _5415 = min(0.99f, _5400.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5416 = min(0.99f, _5403.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5417 = min(0.99f, _5406.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5418 = min(0.99f, _5400.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5419 = min(0.99f, _5403.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5420 = min(0.99f, _5406.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5421 = _5415 * _5415;
        _5422 = _5416 * _5416;
        _5423 = _5417 * _5417;
        _5424 = _5418 * _5418;
        _5425 = _5419 * _5419;
        _5426 = _5420 * _5420;
        _5427 = _5424 * _5418;
        _5428 = _5425 * _5419;
        _5429 = _5426 * _5420;
        _5430 = 1.0f - _5421;
        _5431 = 1.0f - _5422;
        _5432 = 1.0f - _5423;
        _5442 = _5430 * _5430;
        _5443 = _5431 * _5431;
        _5444 = _5432 * _5432;
        _5445 = _5442 * _5430;
        _5446 = _5443 * _5431;
        _5447 = _5444 * _5432;
        _5455 = min(max(_4260, 0.18f), 0.6f);
        _5456 = _5455 * _5455;
        _5457 = _5456 * 0.25f;
        _5458 = _5456 * 4.0f;
        _5460 = (_5416 + _5415) + _5417;
        _5461 = _5415 / _5460;
        _5462 = _5416 / _5460;
        _5463 = _5417 / _5460;
        _5464 = dot(float3(_5456, _5457, _5458), float3(_5461, _5462, _5463));
        _5465 = _5464 * _5464;
        _5469 = (asin(min(max(dot(float3(_1651, _1652, _1653), float3(_1772, _1773, _1774)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1651, _1652, _1653), float3(_4450, _4451, _4452)), -1.0f), 1.0f))) * 0.5f;
        _5470 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5461, _5462, _5463));
        _5480 = _5470 * _5470;
        _5503 = (_5419 + _5418) + _5420;
        _5507 = dot(float3(_5456, _5457, _5458), float3((_5418 / _5503), (_5419 / _5503), (_5420 / _5503)));
        _5511 = sqrt((_5507 * _5507) + (_5465 * 2.0f));
        _5529 = (_5507 * 3.0f) + (_5464 * 2.0f);
        _5536 = (((_5427 + _5418) * ((_5421 * 0.7f) + 1.0f)) * _5511) / ((_5529 * _5427) + _5418);
        _5537 = (((_5428 + _5419) * ((_5422 * 0.7f) + 1.0f)) * _5511) / ((_5529 * _5428) + _5419);
        _5538 = (((_5429 + _5420) * ((_5423 * 0.7f) + 1.0f)) * _5511) / ((_5529 * _5429) + _5420);
        _5542 = _5469 - (((_5480 * (((_5421 * 4.0f) * _5424) + (_5442 * 2.0f))) * (1.0f - ((_5424 * 2.0f) / _5442))) / _5445);
        _5549 = _5469 - (((_5480 * (((_5422 * 4.0f) * _5425) + (_5443 * 2.0f))) * (1.0f - ((_5425 * 2.0f) / _5443))) / _5446);
        _5556 = _5469 - (((_5480 * (((_5423 * 4.0f) * _5426) + (_5444 * 2.0f))) * (1.0f - ((_5426 * 2.0f) / _5444))) / _5447);
        _5564 = (1.0f - _1649) * 2.1f;
        _5585 = (_1649 * 0.31830987f) * saturate(_4464);
        _5642 = _5383;
        _5643 = _5384;
        _5644 = _5385;
        _5645 = (((_5365 * _4453) * _5383) * ((((((_5427 * _5421) / _5445) + ((_5418 * _5421) / _5430)) * _5564) * exp2((((_5542 * _5542) * -0.5f) / ((_5536 * _5536) + _5465)) * 1.442695f)) + _5266));
        _5646 = (((_5365 * _4454) * _5384) * ((((((_5428 * _5422) / _5446) + ((_5419 * _5422) / _5431)) * _5564) * exp2((((_5549 * _5549) * -0.5f) / ((_5537 * _5537) + _5465)) * 1.442695f)) + _5267));
        _5647 = (((_5365 * _4455) * _5385) * ((((((_5429 * _5423) / _5447) + ((_5420 * _5423) / _5432)) * _5564) * exp2((((_5556 * _5556) * -0.5f) / ((_5538 * _5538) + _5465)) * 1.442695f)) + _5268));
        _5648 = (_5585 * _5383);
        _5649 = (_5585 * _5384);
        _5650 = (_5585 * _5385);
        __defer_5299_5641 = true;
      } else {
        if (_4432) {
          if (_4305 == 97) {
            _5661 = ((_5269 * _4453) * _3895);
            _5662 = ((_5270 * _4454) * _3896);
            _5663 = ((_5271 * _4455) * _3897);
            _5664 = (_5300 * _4453);
            _5665 = (_5301 * _4454);
            _5666 = (_5302 * _4455);
            _5667 = _5266;
            _5668 = _5267;
            _5669 = _5268;
            _5670 = _3895;
            _5671 = _3896;
            _5672 = _3897;
            __defer_5299_5660 = true;
          } else {
            if ((uint)((int)(_4305) + (int)(-105)) < (uint)2) {
              _5802 = (_5300 * _4453);
              _5803 = (_5301 * _4454);
              _5804 = (_5302 * _4455);
              _5805 = _5266;
              _5806 = _5267;
              _5807 = _5268;
              _5808 = ((_5269 * _4453) * _3895);
              _5809 = ((_5270 * _4454) * _3896);
              _5810 = ((_5271 * _4455) * _3897);
            } else {
              if (!(_4438 >= 999.9f)) {
                _5616 = ((max(0.002f, _4438) * 0.4f) / ((_4304 * 100.0f) + 0.1f));
              } else {
                _5616 = 1000.0f;
              }
              _5617 = _5616 * _5616;
              _5627 = (((_4304 * 0.25f) * (0.022082746f / (_5304 * _5304))) * max(0.0f, (0.3f - _4464))) * ((exp2(_5617 * -0.48089835f) * 3.0f) + exp2(_5617 * -1.442695f));
              _5642 = _3895;
              _5643 = _3896;
              _5644 = _3897;
              _5645 = _5266;
              _5646 = _5267;
              _5647 = _5268;
              _5648 = (_5627 + _5300);
              _5649 = (_5627 + _5301);
              _5650 = (_5627 + _5302);
              __defer_5299_5641 = true;
            }
          }
        } else {
          _5642 = _3895;
          _5643 = _3896;
          _5644 = _3897;
          _5645 = _5266;
          _5646 = _5267;
          _5647 = _5268;
          _5648 = _5300;
          _5649 = _5301;
          _5650 = _5302;
          __defer_5299_5641 = true;
        }
      }
    }
    if (__defer_5299_5641) {
      _5651 = _5648 * _4453;
      _5652 = _5649 * _4454;
      _5653 = _5650 * _4455;
      _5655 = (_5269 * _4453) * _5642;
      _5657 = (_5270 * _4454) * _5643;
      _5659 = (_5271 * _4455) * _5644;
      if (_4407) {
        _5661 = _5655;
        _5662 = _5657;
        _5663 = _5659;
        _5664 = _5651;
        _5665 = _5652;
        _5666 = _5653;
        _5667 = _5645;
        _5668 = _5646;
        _5669 = _5647;
        _5670 = _5642;
        _5671 = _5643;
        _5672 = _5644;
        __defer_5299_5660 = true;
      } else {
        _5802 = _5651;
        _5803 = _5652;
        _5804 = _5653;
        _5805 = _5645;
        _5806 = _5646;
        _5807 = _5647;
        _5808 = _5655;
        _5809 = _5657;
        _5810 = _5659;
      }
    }
    if (__defer_5299_5660) {
      if (and((_125 < 1000.0f), (_3882 == 0.0h))) {
        if (!(abs(_3375) > 0.99f)) {
          _5680 = -0.0f - _3376;
          _5682 = rsqrt(dot(float3(_5680, 0.0f, _3374), float3(_5680, 0.0f, _3374)));  // [sem: invLength]
          _5686 = (_5682 * _5680);
          _5687 = (_5682 * _3374);
        } else {
          _5686 = 1.0f;
          _5687 = 0.0f;
        }
        _5689 = -0.0f - (_3375 * _5687);
        _5692 = (_5687 * _3374) - (_5686 * _3376);
        _5693 = _5686 * _3375;
        _5695 = rsqrt(dot(float3(_5689, _5692, _5693), float3(_5689, _5692, _5693)));  // [sem: invLength]
        _5703 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5686, 0.0f, _5687), float3(_4037, _4038, _4040)), dot(float3((_5695 * _5689), (_5692 * _5695), (_5695 * _5693)), float3(_4037, _4038, _4040))), 0.0f);
        _5707 = _5703.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5708 = _5703.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5709 = _5703.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5711 = rsqrt(dot(float3(_5707, _5708, _5709), float3(_5707, _5708, _5709)));  // [sem: invLength]
        _5715 = (_5707 * _5711) + _4340;
        _5716 = (_5708 * _5711) + _4341;
        _5717 = (_5709 * _5711) + _4342;
        _5719 = rsqrt(dot(float3(_5715, _5716, _5717), float3(_5715, _5716, _5717)));  // [sem: invLength]
        _5720 = _5715 * _5719;
        _5721 = _5716 * _5719;
        _5722 = _5717 * _5719;
        _5734 = abs(((_106 * 2.0f) * _4321) + -1.0f);
        _5735 = abs(1.0f - ((_107 * 2.0f) * _4322));
        _5738 = saturate(_5734 * _5734);  // [sem: expr_sat]
        _5739 = saturate(_5735 * _5735);  // [sem: expr_sat]
        _5753 = dot(float3((-0.0f - _5720), (-0.0f - _5721), (-0.0f - _5722)), float3(_4450, _4451, _4452));
        _5755 = saturate(dot(float3(_5720, _5721, _5722), float3(_1772, _1773, _1774)));  // [sem: expr_sat]
        _5757 = saturate(1.0f - _5264);  // [sem: expr_sat]
        _5758 = _5757 * _5757;
        _5760 = (_5758 * _5758) * _5757;
        _5776 = 1.0f - ((_5265 * _5265) * 0.9999f);
        _5783 = (max((((3.1830987e-05f / (_5776 * _5776)) * (0.5f / ((((_5755 * 0.9999f) + 0.0001f) * _5753) + (_5755 * ((_5753 * 0.9999f) + 0.0001f))))) * (lerp(_5760, 1.0f, 0.08f))), 0.0f) * saturate(_5753)) + (exp2(log2(saturate(dot(float3(_1772, _1773, _1774), float3(_5720, _5721, _5722)))) * 1024.0f) * 50.0f);
        _5788 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5739 * _5739) * (3.0f - (_5739 * 2.0f)))) * (1.0f - ((_5738 * _5738) * (3.0f - (_5738 * 2.0f)))));
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5666;
        _5805 = _5667;
        _5806 = _5668;
        _5807 = _5669;
        _5808 = ((((_5788 * _4453) * _5670) * _5783) + _5661);
        _5809 = ((((_5788 * _4454) * _5671) * _5783) + _5662);
        _5810 = ((((_5788 * _4455) * _5672) * _5783) + _5663);
      } else {
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5666;
        _5805 = _5667;
        _5806 = _5668;
        _5807 = _5669;
        _5808 = _5661;
        _5809 = _5662;
        _5810 = _5663;
      }
    }
    _5817 = _5802 + _3883;
    _5818 = _5803 + _3884;
    _5819 = _5804 + _3885;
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
          float3(_1772, _1773, _1774),
          float3(_4450, _4451, _4452),
          float3(float(select(_1726, _208, _3929)), float(select(_1726, _209, _3930)), float(select(_1726, _210, _3931))),
          _4464,
          float3(_3895, _3896, _3897),
          float3(_4453, _4454, _4455));
      _5817 += _rndx_ft.x;
      _5818 += _rndx_ft.y;
      _5819 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5821 = _frameNumber.x;
    _5822 = (uint)((uint)(_5821)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5822)) + (uint)((uint)(_103)))) | (int)((int)((uint)((uint)(_5822)) + (uint)((uint)(_105))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_103) >> 5), ((int)(_105) >> 5))] = float4((half)(half(_5817)), (half)(half(_5818)), (half)(half(_5819)), 1.0f);
    }
    _5837 = ((uint)(_4305 & 24) > (uint)23);
    if (_4381) {
      _5854 = saturate(exp2((_4376 * _4376) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5844 = _cavityParams.z;
      _5854 = select((_5844 > 0.0f), select(_190, 0.0f, _1766), 1.0f);  // [sem: expr_sat]
    }
    _5856 = _cavityParams.x;
    _5876 = _lightingParams.x;
    _5878 = _sunDirection.y;
    bool __branch_chain_5853;
    if (_5878 > 0.0f) {
      __branch_chain_5853 = true;
    } else {
      _5882 = _moonDirection.y;
      if (_5878 > _5882) {
        __branch_chain_5853 = true;
      } else {
        __branch_chain_5853 = false;
      }
    }
    if (__branch_chain_5853) {
      _5885 = _sunDirection.x;
      _5886 = _sunDirection.z;
      _5891 = _5885;
      _5892 = _5878;
      _5893 = _5886;
    } else {
      _5888 = _moonDirection.x;
      _5889 = _moonDirection.z;
      _5891 = _5888;
      _5892 = _5882;
      _5893 = _5889;
    }
    if (and((_1105 > 0.0f), (_4305 == 55))) {
      _5899 = saturate(dot(float3(_4288, _4289, _4290), float3(_1772, _1773, _1774)));  // [sem: expr_sat]
      _5902 = 1.0f - saturate(dot(float3(_3374, _3375, _3376), float3(_1772, _1773, _1774)));
      _5903 = _5902 * _5902;
      _5907 = (1.0f - ((_5903 * _5903) * _5902)) * 0.96f;
      _5914 = sqrt(((_5899 * _5899) * 0.354308f) + 0.645692f) * ((_1106 * 0.9071999f) + 0.898f);
      _5915 = _5914 * 2.2256844f;
      _5916 = _5914 * 1.9968051f;
      _5917 = _5914 * 1.805706f;
      _5918 = _5914 * 1.6498927f;
      _5935 = 8.570963f / _5914;
      _5936 = _5935 * 0.4493f;
      _5937 = _5935 * 0.5008f;
      _5938 = _5935 * 0.5538f;
      _5939 = _5935 * 0.6061f;
      _5940 = _5936 * abs(_5915 - floor(_5915 + 0.5f));
      _5941 = _5937 * abs(_5916 - floor(_5916 + 0.5f));
      _5942 = _5938 * abs(_5917 - floor(_5917 + 0.5f));
      _5943 = _5939 * abs(_5918 - floor(_5918 + 0.5f));
      _5944 = _5936 - _5940;
      _5945 = _5937 - _5941;
      _5946 = _5938 - _5942;
      _5947 = _5939 - _5943;
      _5972 = exp2((_5944 * _5944) * -1.442695f) + exp2((_5940 * _5940) * -1.442695f);
      _5973 = exp2((_5945 * _5945) * -1.442695f) + exp2((_5941 * _5941) * -1.442695f);
      _5974 = exp2((_5946 * _5946) * -1.442695f) + exp2((_5942 * _5942) * -1.442695f);
      _5975 = exp2((_5947 * _5947) * -1.442695f) + exp2((_5943 * _5943) * -1.442695f);
      _5988 = _5907 * _1105;
      _5989 = saturate((dot(float4(_5972, _5973, _5974, _5975), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5988;
      _5990 = saturate((dot(float4(_5972, _5973, _5974, _5975), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5988;
      _5991 = saturate((dot(float4(_5972, _5973, _5974, _5975), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5988;
      _5992 = _5891 - _1082;
      _5993 = _5892 - _1083;
      _5994 = _5893 - _1084;
      _5996 = rsqrt(dot(float3(_5992, _5993, _5994), float3(_5992, _5993, _5994)));  // [sem: invLength]
      _6001 = saturate(dot(float3(_4288, _4289, _4290), float3((_5996 * _5992), (_5996 * _5993), (_5996 * _5994))));  // [sem: expr_sat]
      _6003 = saturate(dot(float3(_4288, _4289, _4290), float3(_5891, _5892, _5893)));  // [sem: expr_sat]
      _6006 = 1.0f - ((_6001 * _6001) * 0.9919f);
      _6009 = (_5899 * 2.0f) * _6003;
      _6020 = 1.0f - saturate(dot(float3(_3374, _3375, _3376), float3(_5891, _5892, _5893)));
      _6021 = _6020 * _6020;
      _6027 = ((_5876 * 0.96f) * (((0.0012891551f / max(((((_6003 + _5899) - _6009) * 0.09f) + _6009), 1e-05f)) * _6003) / (_6006 * _6006))) * (1.0f - ((_6021 * _6021) * _6020));
      _6038 = saturate(0.9875406f - ((1.0f - _5899) * 0.00161676f)) * _5907;
      _6058 = ((1.0f - _5989) * _5817);
      _6059 = ((1.0f - _5990) * _5818);
      _6060 = ((1.0f - _5991) * _5819);
      _6061 = (((((_4243 * _3895) * _6027) + (_6038 * (max(_3600, 0.0f) / max(((_3591 * _2614) + _3592), 0.001f)))) * _5989) + _3600);
      _6062 = (((((_4244 * _3896) * _6027) + (_6038 * (max(_3602, 0.0f) / max(((_3591 * _2615) + _3592), 0.001f)))) * _5990) + _3602);
      _6063 = (((((_4245 * _3897) * _6027) + (_6038 * (max(_3604, 0.0f) / max(((_3591 * _2616) + _3592), 0.001f)))) * _5991) + _3604);
    } else {
      _6058 = _5817;
      _6059 = _5818;
      _6060 = _5819;
      _6061 = _3600;
      _6062 = _3602;
      _6063 = _3604;
    }
    _6065 = _underwaterLightExtinction;
    if (!(_6065 == 0.0f)) {
      _6069 = _atmosphereSeaBaseline;
      _6071 = _viewPos.y;
      _6072 = _underwaterExtinctionStartDepth;
      _6075 = _underwaterExtinctionEndDepth;
      _6080 = saturate(((_6069 - _6072) - _6071) / (_6075 - _6072));  // [sem: expr_sat]
    } else {
      _6080 = 0.0f;  // [sem: expr_sat]
    }
    _6082 = _underwatertExtinctionScale.x;
    _6087 = _exposure0.x;
    _6089 = _inverseExposureBoostMax;
    _6093 = exp2(((-0.0f - ((_6065 * _6080) * _6082)) / min(_6089, max(1.0f, _6087))) * 1.442695f);
    if (and((_188 == 2), (_4305 != 55))) {
      _6110 = (_4305 == 64);
      _6111 = select(_6110, 0.15f, 0.07f);
      _6113 = _4288 - _3374;
      _6114 = _4289 - _3375;
      _6115 = _4290 - _3376;
      _6124 = _1724 + -0.5f;
      _6125 = _6124 * 0.4f;
      _6135 = ((_6125 + 0.2f) + (saturate(float(_281) * 10.0f) * 0.8f)) * select(_6110, 0.51f, 0.34f);
      _6138 = (((((_6125 + 0.1f) + (saturate(sqrt(((_6114 * _6114) + (_6113 * _6113)) + (_6115 * _6115)) * 3.3333333f) * 0.9f)) * 0.2f) - _6135) * _4261) + _6135;
      _6144 = saturate(_6124 * 2.5000002f);  // [sem: expr_sat]
      _6154 = (saturate(_6138 * 33.333336f) * (lerp(_6111, 0.7f, _4261))) * (1.0f - (((_6144 * _6144) * (1.0f - _4261)) * (3.0f - (_6144 * 2.0f))));
      if (!(_6154 <= 0.0f)) {
        _6160 = _4261 * (_4250 + -0.04f);
        _6161 = _4261 * (_4251 + -0.04f);
        _6162 = _4261 * (_4252 + -0.04f);
        _6169 = _2919 * _2919;
        _6171 = (_6169 * _6169) * _2919;
        _6175 = (_6160 + 0.04f) + ((0.96f - _6160) * _6171);
        _6176 = (_6161 + 0.04f) + ((0.96f - _6161) * _6171);
        _6177 = (_6162 + 0.04f) + ((0.96f - _6162) * _6171);
        _6181 = 1.0f / max(_6175, 0.0001f);
        _6182 = 1.0f / max(_6176, 0.0001f);
        _6183 = 1.0f / max(_6177, 0.0001f);
        _6184 = _6171 * 1.0054687f;
        _6186 = 1.0054687f - _6184;
        _6187 = _6186 * _6186;
        _6192 = 0.17f - (_4261 * 0.17f);
        _6193 = _6192 + (_4261 * _4250);
        _6194 = _6192 + (_4261 * _4251);
        _6195 = _6192 + (_4261 * _4252);
        _6196 = sqrt(_6193);
        _6197 = sqrt(_6194);
        _6198 = sqrt(_6195);
        _6199 = dot(float3(1.0f, _2919, _4261), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _6200 = dot(float3(1.0f, _2919, _4261), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _6201 = dot(float3(1.0f, _2919, _4261), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _6202 = dot(float3(1.0f, _2919, _4261), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _6234 = (dot(float3(1.0f, _2919, _4261), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _6187) - (_6200 * 0.5f);
        _6235 = (dot(float3(1.0f, _2919, _4261), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _6187) - (_6201 * 0.5f);
        _6236 = (dot(float3(1.0f, _2919, _4261), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _6187) - (_6202 * 0.5f);
        _6237 = (_6184 + -0.0054686805f) + ((dot(float3(1.0f, _2919, _4261), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _6187) - (_6199 * 0.5f));
        _6256 = dot(float3(1.0f, _2919, _4261), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _6257 = dot(float3(1.0f, _2919, _4261), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _6258 = dot(float3(1.0f, _2919, _4261), float3(-4.546882f, 0.117584586f, 7.106242f));
        _6259 = dot(float3(1.0f, _2919, _4261), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _6280 = 1.0f / ((_4261 * 0.026411017f) + 0.001f);
        _6281 = _6280 * -0.5f;
        _6286 = (_6280 * 0.01772913f) + 0.5f;
        _6295 = dot(float3(_4261, _2919, (_4261 * _2919)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _6297 = -0.13003345f - (_4261 * 0.6489883f);
        _6302 = sqrt(((_1780 * _1780) * 0.46277f) + 0.53723f) * _6138;
        _6309 = cos(dot(float3(_6302, _6193, saturate((_6281 * _6193) + _6286)), float3(30.282892f, _6297, 2.3884685f)) + _6295);
        _6310 = cos(dot(float3(_6302, _6194, saturate((_6281 * _6194) + _6286)), float3(34.52816f, _6297, 2.3884685f)) + _6295);
        _6311 = cos(dot(float3(_6302, _6195, saturate((_6281 * _6195) + _6286)), float3(41.511383f, _6297, 2.3884685f)) + _6295);
        _6324 = max((((((((_6236 * _6196) + _6235) * _6196) + _6234) * _6196) + _6237) + ((((((((_6259 * _6196) + _6258) * _6196) + _6257) * _6196) + _6256) + (_6309 * ((((((_6202 * _6196) + _6201) * _6196) + _6200) * _6196) + _6199))) * _6309)), 0.0f);
        _6325 = max((((((((_6236 * _6197) + _6235) * _6197) + _6234) * _6197) + _6237) + ((((((((_6259 * _6197) + _6258) * _6197) + _6257) * _6197) + _6256) + (_6310 * ((((((_6202 * _6197) + _6201) * _6197) + _6200) * _6197) + _6199))) * _6310)), 0.0f);
        _6326 = max((((((((_6236 * _6198) + _6235) * _6198) + _6234) * _6198) + _6237) + ((((((((_6259 * _6198) + _6258) * _6198) + _6257) * _6198) + _6256) + (_6311 * ((((((_6202 * _6198) + _6201) * _6198) + _6200) * _6198) + _6199))) * _6311)), 0.0f);
        _6330 = dot(float3(_6175, _6176, _6177), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_6324, _6325, _6326), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _6334 = ((min(_6330, 1.0f) - _6330) * _4261) + _6330;
        _6350 = max((((((_6324 * _6181) * _6334) + -1.0f) * _6154) + 1.0f), 0.0f);
        _6351 = max((((((_6325 * _6182) * _6334) + -1.0f) * _6154) + 1.0f), 0.0f);
        _6352 = max((((((_6326 * _6183) * _6334) + -1.0f) * _6154) + 1.0f), 0.0f);
        _6353 = _6350 * _6175;
        _6355 = _6352 * _6177;
        _6360 = max((min(_6350, _6352) - _6351), 0.0f) + _6351;
        _6362 = dot(float3(_6353, (_6360 * _6176), _6355), float3(0.2126f, 0.7152f, 0.0722f));
        _6365 = select((_6362 > 0.0001f), (dot(float3(_6353, (_6351 * _6176), _6355), float3(0.2126f, 0.7152f, 0.0722f)) / _6362), 1.0f);
        _6373 = min((_6365 * _6350), _6181);
        _6374 = min((_6365 * _6360), _6182);
        _6375 = min((_6365 * _6352), _6183);
      } else {
        _6373 = 1.0f;
        _6374 = 1.0f;
        _6375 = 1.0f;
      }
    } else {
      _6373 = 1.0f;
      _6374 = 1.0f;
      _6375 = 1.0f;
    }
    _6376 = select(_4378, 1.0f, (select((_5856 == 0.0f), 1.0f, _5854) * select(and(_189, _5837), (1.0f - _1766), 1.0f)));
    _6383 = min(60000.0f, (((_6061 - min(0.0f, (-0.0f - (_5808 * _6093)))) * _6376) * _6373));
    _6384 = min(60000.0f, (((_6062 - min(0.0f, (-0.0f - (_5809 * _6093)))) * _6376) * _6374));
    _6385 = min(60000.0f, (((_6063 - min(0.0f, (-0.0f - (_5810 * _6093)))) * _6376) * _6375));
    _6387 = _renderParams.x;
    _6388 = 1.0f - _6387;
    _6395 = half((_6387 * _4250) + _6388);
    _6396 = half((_6387 * _4251) + _6388);
    _6397 = half((_6387 * _4252) + _6388);
    _6398 = _4305 & -5;
    if (!or(((uint)((int)(_4305) + (int)(-53)) < (uint)2), (_6398 == 33))) {
      if (_6398 == 51) {
        _6414 = _3882;
        _6415 = saturate(((float(_6395) + float(_6396)) + float(_6397)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6414 = _3882;
        _6415 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6414 = 0.0h;
      _6415 = 1.0f;  // [sem: expr_sat]
    }
    _6416 = float(_6414);
    _6417 = float(_6395);
    _6418 = float(_6396);
    _6419 = float(_6397);
    _6425 = (0.7f / min(max(max(max(_6417, _6418), _6419), 0.01f), 0.7f)) * _6415;
    _6432 = ((_6425 * _6417) + -0.04f) * _6416;
    _6433 = ((_6425 * _6418) + -0.04f) * _6416;
    _6434 = ((_6425 * _6419) + -0.04f) * _6416;
    _6435 = _6432 + 0.04f;
    _6436 = _6433 + 0.04f;
    _6437 = _6434 + 0.04f;
    if (or(_4407, or(_4474, or(_4473, or((_4305 == 33), (_4305 == 53)))))) {
      _6449 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1780), (1.0f - _1724)), 0.0f);
      _6453 = _6449.x;
      _6454 = _6449.y;
    } else {
      _6453 = _3591;
      _6454 = _3592;
    }
    _6458 = (_6453 * _6435) + _6454;
    _6459 = (_6453 * _6436) + _6454;
    _6460 = (_6453 * _6437) + _6454;
    _6462 = (1.0f - _6453) - _6454;
    _6469 = ((0.96f - _6432) * 0.04761905f) + _6435;
    _6470 = ((0.96f - _6433) * 0.04761905f) + _6436;
    _6471 = ((0.96f - _6434) * 0.04761905f) + _6437;
    _6488 = saturate(1.0f - _3877);  // [sem: expr_sat]
    _6489 = (((_6458 * _6469) / (1.0f - (_6462 * _6469))) * _6462) * _6488;
    _6490 = (((_6459 * _6470) / (1.0f - (_6462 * _6470))) * _6462) * _6488;
    _6491 = (((_6460 * _6471) / (1.0f - (_6462 * _6471))) * _6462) * _6488;
    _6502 = float(1.0h - _6414);
    _6512 = half(((_6502 * _6417) * saturate((1.0f - _6458) - _6489)) + _6489);
    _6513 = half(((_6502 * _6418) * saturate((1.0f - _6459) - _6490)) + _6490);
    _6514 = half(((_6502 * _6419) * saturate((1.0f - _6460) - _6491)) + _6491);
    _6515 = (_4305 == 65);
    if (_6515) {
      _6523 = _exposure2.x;
      _6524 = max(1e-06f, _6523);
      _6532 = (exp2(log2(saturate(dot(float3(_4288, _4289, _4290), float3(_1772, _1773, _1774)))) * 16.0f) * 50.265484f) / (((_6524 * _6524) * 1e+06f) + 1.0f);
      _6549 = (((((float(_6512) * _6058) * _6532) - _6058) * _1730) + _6058);
      _6550 = (((((float(_6513) * _6059) * _6532) - _6059) * _1730) + _6059);
      _6551 = (((((float(_6514) * _6060) * _6532) - _6060) * _1730) + _6060);
    } else {
      _6549 = _6058;
      _6550 = _6059;
      _6551 = _6060;
    }
    _6553 = _renderParams2.x;
    if (and(_4378, (_6553 == 0.0f))) {
      _6567 = true;
      _6568 = (half)(exp2((half)((half)(log2(_6512)) * 0.5h)));
      _6569 = (half)(exp2((half)((half)(log2(_6513)) * 0.5h)));
      _6570 = (half)(exp2((half)((half)(log2(_6514)) * 0.5h)));
    } else {
      _6567 = false;
      _6568 = _6512;
      _6569 = _6513;
      _6570 = _6514;
    }
    _6571 = float(_6568);
    _6572 = float(_6569);
    _6573 = float(_6570);
    _6577 = (min(65535.0f, _5805) + _3886) + (_6571 * _6549);
    _6578 = (min(65535.0f, _5806) + _3887) + (_6572 * _6550);
    _6579 = (min(65535.0f, _5807) + _3888) + (_6573 * _6551);
    _6608 = exp2((saturate(_1107) * 20.0f) + -8.0f) + -0.00390625f;
    _6609 = _6608 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6610 = _6608 * select((_1105 < 0.04045f), (_1105 * 0.07739938f), exp2(log2((_1105 + 0.055f) * 0.94786733f) * 2.4f));
    _6611 = _6608 * select((_1106 < 0.04045f), (_1106 * 0.07739938f), exp2(log2((_1106 + 0.055f) * 0.94786733f) * 2.4f));
    _6624 = ((_6609 * 0.61312f) + (_6610 * 0.33951f)) + (_6611 * 0.04737f);
    _6625 = ((_6609 * 0.0702f) + (_6610 * 0.91636f)) + (_6611 * 0.01345f);
    _6626 = ((_6609 * 0.02062f) + (_6610 * 0.10958f)) + (_6611 * 0.8698f);
    if (_1036) {
      _6632 = (_6624 + _6577);
      _6633 = (_6625 + _6578);
      _6634 = (_6626 + _6579);
    } else {
      _6632 = _6577;
      _6633 = _6578;
      _6634 = _6579;
    }
    _6644 = (_6632 * select(_6567, _6571, 1.0f)) + (_6416 * _6383);
    _6645 = (_6633 * select(_6567, _6572, 1.0f)) + (_6416 * _6384);
    _6646 = (_6634 * select(_6567, _6573, 1.0f)) + (_6416 * _6385);
    if (!_146) {
      _6648 = QuadReadLaneAt(_6644, 0);
      _6649 = QuadReadLaneAt(_6645, 0);
      _6650 = QuadReadLaneAt(_6646, 0);
      _6651 = QuadReadLaneAt(_6644, 1);
      _6652 = QuadReadLaneAt(_6645, 1);
      _6653 = QuadReadLaneAt(_6646, 1);
      _6657 = QuadReadLaneAt(_6644, 2);
      _6658 = QuadReadLaneAt(_6645, 2);
      _6659 = QuadReadLaneAt(_6646, 2);
      _6663 = QuadReadLaneAt(_6644, 3);
      _6664 = QuadReadLaneAt(_6645, 3);
      _6665 = QuadReadLaneAt(_6646, 3);
      _6673 = ((((_6651 + _6648) + _6657) + _6663) * 0.25f);
      _6674 = ((((_6652 + _6649) + _6658) + _6664) * 0.25f);
      _6675 = ((((_6653 + _6650) + _6659) + _6665) * 0.25f);
    } else {
      _6673 = _6644;
      _6674 = _6645;
      _6675 = _6646;
    }
    _6678 = ((((int)(_103) | (int)(_105)) & 1) == 0);
    [branch]
    if (_6678) {
      _6680 = dot(float3(_6673, _6674, _6675), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_103) >> 1), ((int)(_105) >> 1))] = float4(min(60000.0f, _6673), min(60000.0f, _6674), min(60000.0f, _6675), min(60000.0f, select((_2366 != 0), (-0.0f - _6680), _6680)));
    }
    if (!_146) {
      _6693 = QuadReadLaneAt(_6383, 0);
      _6694 = QuadReadLaneAt(_6384, 0);
      _6695 = QuadReadLaneAt(_6385, 0);
      _6696 = QuadReadLaneAt(_6383, 1);
      _6697 = QuadReadLaneAt(_6384, 1);
      _6698 = QuadReadLaneAt(_6385, 1);
      _6702 = QuadReadLaneAt(_6383, 2);
      _6703 = QuadReadLaneAt(_6384, 2);
      _6704 = QuadReadLaneAt(_6385, 2);
      _6708 = QuadReadLaneAt(_6383, 3);
      _6709 = QuadReadLaneAt(_6384, 3);
      _6710 = QuadReadLaneAt(_6385, 3);
      _6718 = ((((_6696 + _6693) + _6702) + _6708) * 0.25f);
      _6719 = ((((_6697 + _6694) + _6703) + _6709) * 0.25f);
      _6720 = ((((_6698 + _6695) + _6704) + _6710) * 0.25f);
    } else {
      _6718 = _6383;
      _6719 = _6384;
      _6720 = _6385;
    }
    _6735 = _isPhotosensitiveMode_isAllolwBlood;
    _6740 = _exposure0.y;
    _6743 = (min(_6740, 20.0f) * 0.04f) * select(((_6735 & 2) != 0), 0.02f, 1.0f);
    _6744 = _6743 * 0.25f;
    _6751 = max(min(60000.0f, (_6744 * (pow(_6718, 1.25f)))), 1e-05f);
    _6752 = max(min(60000.0f, (_6744 * (pow(_6719, 1.25f)))), 1e-05f);
    _6753 = max(min(60000.0f, (_6744 * (pow(_6720, 1.25f)))), 1e-05f);
    _6759 = (max(max(_6751, _6752), _6753) + min(min(_6751, _6752), _6753)) * 0.5f;
    _6763 = min(_6759, 100.0f);
    _6767 = (float)((int)(_103));
    _6768 = (float)((int)(_105));
    _6772 = _bufferSizeAndInvSize.z;
    _6773 = _bufferSizeAndInvSize.w;
    _6775 = _glareSourceSpecularSize.x;
    _6776 = _glareSourceSpecularSize.y;
    _6777 = (float)((uint)((uint)(_6775)));
    _6778 = (float)((uint)((uint)(_6776)));
    _6779 = _6777 * _6772;
    _6781 = _6778 * _6773;
    _6785 = (int)(floor(_6779 * (_6767 + 1.0f)));
    _6786 = (int)(floor(_6781 * (_6768 + 1.0f)));
    if (_6678) {
      [branch]
      if (and((_6786 != ((int)(floor(_6781 * (_6768 + -1.0f))))), (_6785 != ((int)(floor(_6779 * (_6767 + -1.0f))))))) {
        _6806 = ((((float)((int)(_6785))) + 0.5f) / _6777) + _1856;
        _6807 = ((((float)((int)(_6786))) + 0.5f) / _6778) - _1857;
        _6809 = _glareSourceSpecularHistoryWeight;
        _6819 = select(or(or((_6806 < 0.0f), (_6806 > 1.0f)), or((_6807 < 0.0f), (_6807 > 1.0f))), 1.0f, saturate(max(_6809, max(_2570, saturate(1.0f - (saturate(_2400) * 2.0f))))));
        _6821 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6785, _6786, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6831 = max(min(60000.0f, (_6821.x * _6743)), 1e-05f);
        _6832 = max(min(60000.0f, (_6821.y * _6743)), 1e-05f);
        _6833 = max(min(60000.0f, (_6821.z * _6743)), 1e-05f);
        _6839 = (max(max(_6831, _6832), _6833) + min(min(_6831, _6832), _6833)) * 0.5f;
        _6843 = min(_6839, 100.0f);
        _6850 = min(60000.0f, ((_6843 * (_6831 / _6839)) + (_6763 * (_6751 / _6759))));
        _6851 = min(60000.0f, ((_6843 * (_6832 / _6839)) + (_6763 * (_6752 / _6759))));
        _6852 = min(60000.0f, ((_6843 * (_6833 / _6839)) + (_6763 * (_6753 / _6759))));
        [branch]
        if (_6819 < 1.0f) {
          _6857 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6806, _6807), 0.0f);
          _6864 = min(0.0f, (-0.0f - _6857.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6865 = min(0.0f, (-0.0f - _6857.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6866 = min(0.0f, (-0.0f - _6857.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6877 = (((_6864 + _6850) * _6819) - _6864);
          _6878 = (((_6865 + _6851) * _6819) - _6865);
          _6879 = (((_6866 + _6852) * _6819) - _6866);
        } else {
          _6877 = _6850;
          _6878 = _6851;
          _6879 = _6852;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6785, _6786)] = float3(_6877, _6878, _6879);
      }
    }
    if (_5837) {
      _6891 = and((_6414 == 0.0h), and(and((_6568 < 0.010002136h), (_6569 < 0.010002136h)), (_6570 < 0.010002136h)));
    } else {
      _6891 = false;
    }
    _6892 = (_4305 == 96);
    if (or(or(_5837, or(_4412, or(_6892, _4378))), and((_125 <= 10.0f), _4407))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_103, _105)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6383)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6384)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6385)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3344)))))));
      _6918 = _enableSpecularBlur;
      bool __defer_6899_6924 = false;
      if (or(_4378, (_6918 != 0))) {
        if (!_6515) {
          __defer_6899_6924 = true;
        } else {
          _6933 = _6632;
          _6934 = _6633;
          _6935 = _6634;
        }
      } else {
        if (or(_6892, _4412)) {
          __defer_6899_6924 = true;
        } else {
          _6933 = _6632;
          _6934 = _6633;
          _6935 = _6634;
        }
      }
      if (__defer_6899_6924) {
        _6933 = (_6632 + _6383);
        _6934 = (_6633 + _6384);
        _6935 = (_6634 + _6385);
      }
    } else {
      _6933 = (_6632 + _6383);
      _6934 = (_6633 + _6384);
      _6935 = (_6634 + _6385);
    }
    if (and(_1036, ((uint)((int)(_4305) + (int)(-51)) > (uint)16))) {
      _6940 = dot(float3(_6624, _6625, _6626), float3(0.212671f, 0.71516f, 0.072169f));
      _6944 = max((max(_6940, 1.0f) / max(_6940, 0.1f)), 0.0f);
      _6955 = ((_6933 - _6624) + (_6944 * _6624));
      _6956 = ((_6934 - _6625) + (_6944 * _6625));
      _6957 = ((_6935 - _6626) + (_6944 * _6626));
    } else {
      _6955 = _6933;
      _6956 = _6934;
      _6957 = _6935;
    }
    _6958 = min(60000.0f, _6955);
    _6959 = min(60000.0f, _6956);
    _6960 = min(60000.0f, _6957);
    if (!_130) {
      [branch]
      if (_6891) {
        _6965 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].x;
        _6966 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].y;
        _6967 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].z;
        _6972 = (_6965 + _6958);
        _6973 = (_6966 + _6959);
        _6974 = (_6967 + _6960);
      } else {
        _6972 = _6958;
        _6973 = _6959;
        _6974 = _6960;
      }
      _6976 = _renderParams.y;
      if (!(_6976 == 0.0f)) {
        _6980 = _exposure3.w;
        _6983 = dot(float3(_6972, _6973, _6974), float3(0.212671f, 0.71516f, 0.072169f));
        _6984 = min((max(0.01f, _6980) * 4096.0f), _6983);
        _6988 = max(1e-09f, _6983);
        _6993 = ((_6984 * _6972) / _6988);
        _6994 = ((_6984 * _6973) / _6988);
        _6995 = ((_6984 * _6974) / _6988);
      } else {
        _6993 = _6972;
        _6994 = _6973;
        _6995 = _6974;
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
        float _rndx_ao = lerp(1.0f, saturate(_1703), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6993 *= _rndx_ao;
        _6994 *= _rndx_ao;
        _6995 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_103, _105)] = float4(_6993, _6994, _6995, 1.0f);
    }
  }
}
