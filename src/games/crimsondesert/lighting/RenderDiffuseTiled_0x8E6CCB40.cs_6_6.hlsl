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
  half _279;
  half _280;
  half _281;
  half _282;
  half _283;
  int _470;
  half _512;
  half _513;
  half _514;
  half _515;
  half _523;
  half _524;
  half _525;
  half _526;
  int _527;
  int _528;
  float _529;
  float _530;
  bool _641;
  bool _642;
  float _872;
  float _873;
  float _1102;
  float _1103;
  float _1104;
  float _1105;
  float _1139;
  float _1140;
  float _1141;
  float _1142;
  int _1148;
  half _1149;
  float _1150;
  float _1151;
  float _1152;
  float _1153;
  float _1181;
  half _1182;
  float _1191;
  float _1210;
  float _1211;
  float _1218;
  float _1219;
  float _1220;
  float _1221;
  half _1222;
  float _1224;
  float _1225;
  float _1226;
  float _1227;
  half _1228;
  half _1240;
  float _1262;
  float _1581;
  float _1647;
  half _1648;
  float _1649;
  float _1650;
  float _1651;
  int _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  bool _1713;
  bool _1714;
  bool _1717;
  bool _1718;
  bool _1719;
  float _1737;
  float _1748;
  float _1749;
  float _1759;
  float _1760;
  half _1761;
  half _1762;
  half _1763;
  half _1764;
  half _1765;
  float _1777;
  bool _1800;
  float _1809;
  float _1850;
  float _1851;
  float _1939;
  float _2017;
  float _2196;
  float _2197;
  float _2198;
  float _2199;
  int _2200;
  float _2363;
  int _2364;
  float _2421;
  float _2433;
  float _2466;
  float _2553;
  float _2554;
  float _2555;
  float _2556;
  float _2558;
  float _2559;
  float _2560;
  float _2561;
  float _2565;
  float _2566;
  float _2567;
  float _2568;
  float _2569;
  float _2595;
  float _2620;
  bool _2634;
  half _2677;
  int _2678;
  float _2679;
  float _2680;
  float _2681;
  float _2699;
  float _2803;
  float _2822;
  float _2826;
  float _2850;
  float _2956;
  bool _2957;
  float _2958;
  float _2975;
  float _2984;
  float _3001;
  float _3115;
  int _3116;
  int _3117;
  float _3118;
  float _3119;
  float _3120;
  float _3121;
  float _3283;
  float _3284;
  float _3285;
  float _3286;
  float _3367;
  float _3380;
  float _3381;
  float _3382;
  float _3436;
  float _3437;
  float _3501;
  float _3502;
  float _3503;
  float _3572;
  float _3573;
  float _3574;
  float _3589;
  float _3590;
  float _3591;
  float _3592;
  float _3593;
  bool _3655;
  bool _3656;
  float _3694;
  float _3695;
  float _3696;
  float _3697;
  float _3763;
  float _3766;
  float _3767;
  float _3768;
  float _3769;
  float _3804;
  float _3805;
  float _3806;
  float _3821;
  float _3822;
  float _3823;
  float _3824;
  float _3853;
  float _3854;
  float _3855;
  float _3856;
  float _3857;
  half _3864;
  half _3865;
  half _3866;
  half _3867;
  half _3868;
  float _3869;
  float _3875;
  half _3876;
  half _3877;
  half _3878;
  half _3879;
  half _3880;
  float _3881;
  float _3882;
  float _3883;
  float _3884;
  float _3885;
  float _3886;
  half _3927;
  half _3928;
  half _3929;
  float _3944;
  float _3945;
  float _3946;
  float _3970;
  float _4004;
  float _4028;
  float _4093;
  float _4191;
  float _4192;
  float _4193;
  bool _4253;
  bool _4273;
  bool _4275;
  bool _4276;
  float _4299;
  int _4300;
  float _4301;
  float _4302;
  float _4303;
  float _4304;
  float _4351;
  float _4352;
  float _4389;
  float _4396;
  float _4397;
  float _4398;
  bool _4424;
  bool _4427;
  bool _4428;
  float _4445;
  float _4446;
  float _4447;
  float _4488;
  float _4630;
  float _4796;
  float _4797;
  float _4798;
  float _4799;
  float _4800;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4976;
  float _4977;
  float _4978;
  float _4979;
  float _4980;
  float _4981;
  float _4982;
  float _4983;
  float _4984;
  float _5074;
  float _5075;
  float _5076;
  float _5115;
  float _5116;
  float _5117;
  float _5120;
  float _5121;
  float _5122;
  float _5148;
  float _5149;
  float _5150;
  float _5151;
  float _5152;
  float _5153;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float _5225;
  float _5226;
  float _5227;
  float _5228;
  float _5260;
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
  float _5282;
  float _5283;
  float _5284;
  float _5296;
  float _5297;
  float _5298;
  float _5612;
  float _5638;
  float _5639;
  float _5640;
  float _5641;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5657;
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
  float _5682;
  float _5683;
  float _5798;
  float _5799;
  float _5800;
  float _5801;
  float _5802;
  float _5803;
  float _5804;
  float _5805;
  float _5806;
  float _5850;
  float _5872;
  half _5933;
  float _5934;
  float _5972;
  float _5973;
  float _6068;
  float _6069;
  float _6070;
  bool _6086;
  half _6087;
  half _6088;
  half _6089;
  float _6151;
  float _6152;
  float _6153;
  float _6192;
  float _6193;
  float _6194;
  float _6237;
  float _6238;
  float _6239;
  float _6362;
  float _6363;
  float _6364;
  bool _6376;
  float _6418;
  float _6419;
  float _6420;
  float _6440;
  float _6441;
  float _6442;
  float _6457;
  float _6458;
  float _6459;
  float _6478;
  float _6479;
  float _6480;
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
  int _210;
  half _224;
  half _225;
  float _230;
  float _231;
  float _235;
  float _237;
  float _244;
  float _245;
  float _246;
  float _248;
  float _251;
  float _252;
  float _253;
  float _254;
  float _261;
  float _262;
  float _263;
  half _285;
  half _286;
  half _287;
  half _288;
  half _292;
  half _293;
  half _294;
  half _310;
  half _311;
  half _312;
  bool _317;
  half _319;
  int _322;
  float _325;
  uint _337;
  uint _345;
  uint _353;
  uint _361;
  uint _369;
  uint _377;
  uint _385;
  uint _393;
  uint _401;
  uint _409;
  uint _417;
  uint _425;
  uint _433;
  uint _441;
  uint _449;
  uint _457;
  float _481;
  int _499;
  int _500;
  float _505;
  float _506;
  int4 _533;
  int _538;
  int _542;
  int _546;
  int _550;
  float _555;
  float _560;
  float _561;
  float _562;
  float _563;
  float _576;
  float _577;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  int _590;
  int _591;
  int _592;
  int _593;
  float _644;
  float _649;
  float _651;
  bool _678;
  int4 _707;
  float _726;
  float _727;
  float _728;
  float _730;
  float _734;
  float _735;
  float _736;
  float _752;
  float _753;
  float _754;
  float _756;
  float _775;
  float _776;
  float _777;
  float _779;
  float _798;
  float _799;
  float _800;
  float _802;
  bool _807;
  float _808;
  float _821;
  float _822;
  float _823;
  float _824;
  float _829;
  float _832;
  float _835;
  float _838;
  float _841;
  int _861;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  float _879;
  float _880;
  float _881;
  bool _890;
  float _907;
  float _908;
  float _909;
  float _910;
  float _911;
  float _912;
  float _917;
  float _918;
  float _919;
  float _920;
  float _924;
  float _933;
  float _934;
  float _935;
  float _936;
  half4 _938;
  uint _948;
  half4 _949;
  uint _962;
  half4 _963;
  half4 _976;
  float _986;
  float _987;
  float _988;
  float4 _990;
  float4 _997;
  float4 _1007;
  float4 _1017;
  bool _1034;
  float _1036;
  float _1038;
  float _1040;
  float _1041;
  float _1042;
  float _1043;
  float _1045;
  float _1046;
  float _1047;
  float _1048;
  float _1050;
  float _1051;
  float _1052;
  float _1053;
  float _1055;
  float _1056;
  float _1057;
  float _1058;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1079;
  float _1080;
  float _1081;
  float _1082;
  bool _1083;
  bool _1085;
  bool _1089;
  float4 _1096;
  uint _1124;
  int _1126;
  float4 _1133;
  float _1134;
  float _1135;
  float _1144;
  bool _1155;
  bool _1156;
  bool _1157;
  int _1160;
  float _1163;
  float _1166;
  float _1194;
  float _1195;
  float _1197;
  float _1198;
  float _1199;
  float _1213;
  float _1230;
  float _1234;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1249;
  int _1253;
  int _1257;
  float _1263;
  float _1267;
  float _1268;
  float _1269;
  float _1270;
  float _1274;
  float _1280;
  float _1282;
  float _1284;
  float _1286;
  float _1287;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1296;
  float _1297;
  float _1308;
  float _1313;
  float _1314;
  float _1318;
  float _1319;
  float _1323;
  float _1335;
  float _1339;
  float _1361;
  float _1371;
  float _1372;
  float _1373;
  float _1382;
  float2 _1391;
  float2 _1394;
  float2 _1397;
  float _1402;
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
  float _1429;
  float _1430;
  float _1431;
  float _1432;
  float _1433;
  float _1434;
  float _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1453;
  float _1454;
  float _1464;
  float _1487;
  float _1491;
  float _1495;
  float _1513;
  float _1520;
  float _1521;
  float _1522;
  float _1531;
  float _1538;
  float _1545;
  float _1573;
  float _1574;
  float _1575;
  float _1576;
  float _1591;
  float _1592;
  float _1593;
  float4 _1595;
  float4 _1602;
  float4 _1612;
  float4 _1622;
  float _1636;
  float _1665;
  float _1666;
  float _1667;
  half2 _1669;
  half2 _1676;
  half2 _1685;
  half2 _1694;
  float _1701;
  bool _1705;
  bool _1710;
  bool _1724;
  bool _1725;
  float _1727;
  bool _1730;
  bool _1732;
  uint _1739;
  half _1750;
  bool _1754;
  int _1766;
  bool _1767;
  bool _1768;
  bool _1769;
  float _1770;
  float _1771;
  float _1772;
  float _1773;
  float _1778;
  int _1779;
  bool _1780;
  float _1811;
  float _1812;
  float _1813;
  float _1815;
  float _1816;
  float _1817;
  float _1819;
  float _1820;
  float _1821;
  float _1823;
  float _1824;
  float _1825;
  float _1837;
  float2 _1844;
  float _1853;
  float _1854;
  float _1855;
  float _1856;
  float _1857;
  float _1865;
  float _1867;
  float _1868;
  float _1871;
  float _1872;
  int _1875;
  int _1876;
  float _1877;
  float _1878;
  float _1881;
  float _1882;
  float _1883;
  float _1884;
  int4 _1886;
  int _1909;
  float _1930;
  float _1931;
  float _1932;
  float _1934;
  float _1935;
  float _1936;
  float _1945;
  float _1946;
  float _1947;
  float _1948;
  float _1949;
  float _1950;
  float _1954;
  float _1971;
  float _1972;
  float _1975;
  bool _1990;
  float _1992;
  float _1994;
  bool _1998;
  float _2001;
  float _2002;
  float _2003;
  float _2023;
  float _2028;
  float _2029;
  float _2030;
  float _2031;
  float _2032;
  float _2033;
  float _2034;
  float _2035;
  float _2037;
  float _2050;
  float _2051;
  float _2052;
  float _2053;
  int _2055;
  int _2056;
  int _2057;
  int _2058;
  bool _2080;
  int _2082;
  bool _2084;
  int _2086;
  bool _2088;
  int _2090;
  bool _2092;
  bool _2105;
  bool _2107;
  bool _2116;
  bool _2138;
  int4 _2202;
  float _2221;
  float _2222;
  float _2223;
  float _2225;
  float _2230;
  float _2245;
  float _2246;
  float _2247;
  float _2249;
  float _2254;
  float _2269;
  float _2270;
  float _2271;
  float _2273;
  float _2278;
  float _2293;
  float _2294;
  float _2295;
  float _2297;
  float _2302;
  float _2305;
  float _2322;
  float _2323;
  float _2324;
  float _2325;
  float _2330;
  float _2332;
  float _2334;
  float _2336;
  float _2338;
  float _2339;
  float _2340;
  float _2341;
  int _2344;
  int _2345;
  int _2353;
  int _2355;
  float _2366;
  float _2368;
  float _2371;
  float _2374;
  uint _2375;
  half4 _2377;
  uint _2382;
  half4 _2383;
  half4 _2388;
  half4 _2393;
  float _2398;
  float _2407;
  float _2412;
  float _2423;
  float _2425;
  float _2428;
  bool _2429;
  bool _2434;
  float _2435;
  float4 _2438;
  float _2443;
  float _2446;
  float _2448;
  float _2449;
  float _2450;
  float _2451;
  float _2461;
  float _2507;
  float _2508;
  float _2509;
  float _2525;
  float _2526;
  float _2527;
  float _2532;
  float _2548;
  float _2576;
  float _2577;
  float _2578;
  float _2586;
  float _2587;
  float _2588;
  float _2596;
  float _2602;
  float _2612;
  float _2613;
  float _2614;
  float _2615;
  bool _2626;
  bool _2636;
  half _2639;
  uint _2662;
  int _2664;
  float4 _2671;
  float _2672;
  float _2673;
  float _2682;
  float _2683;
  float _2687;
  float _2690;
  float _2702;
  float _2703;
  float _2705;
  float _2706;
  float _2707;
  float _2709;
  float _2710;
  float _2711;
  float _2713;
  float _2714;
  float _2715;
  float _2717;
  float _2718;
  float _2719;
  float _2721;
  float _2725;
  float _2729;
  float _2731;
  float _2739;
  float _2740;
  float _2741;
  float _2742;
  float _2743;
  float _2744;
  float _2745;
  float _2752;
  int _2754;
  bool _2757;
  float _2759;
  float _2760;
  float _2761;
  float _2762;
  float _2763;
  float _2765;
  float _2768;
  float _2794;
  float _2805;
  float _2811;
  float _2828;
  float _2832;
  float _2836;
  float _2851;
  float _2852;
  float _2865;
  float _2866;
  float _2867;
  float _2868;
  float _2885;
  float _2886;
  float _2887;
  float _2888;
  float _2908;
  float _2924;
  float _2926;
  float _2942;
  float _2959;
  float _2960;
  bool _2962;
  float _2980;
  float _2994;
  float _3002;
  int _3003;
  bool _3004;
  float _3011;
  float _3012;
  float _3015;
  float _3016;
  int _3019;
  int _3020;
  float _3021;
  float _3022;
  float _3023;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  float _3028;
  float _3029;
  float _3030;
  float _3033;
  float _3036;
  int4 _3052;
  int _3059;
  float _3088;
  float _3089;
  float _3090;
  float _3091;
  uint _3122;
  half4 _3124;
  float _3137;
  uint _3143;
  half4 _3144;
  float _3157;
  half4 _3167;
  float _3180;
  half4 _3190;
  float _3203;
  float _3221;
  float _3222;
  float _3223;
  float _3232;
  float _3241;
  float _3242;
  float _3244;
  float _3251;
  float _3289;
  float _3291;
  float _3298;
  float _3302;
  float _3303;
  float _3310;
  float _3318;
  float _3328;
  float _3329;
  float _3330;
  float _3342;
  float _3347;
  bool _3348;
  int _3350;
  float _3357;
  float _3369;
  bool _3370;
  float _3371;
  float _3372;
  float _3373;
  float _3374;
  float _3384;
  float _3385;
  float _3386;
  bool _3388;
  float _3389;
  float _3390;
  float _3391;
  float2 _3406;
  float2 _3412;
  float _3419;
  float _3420;
  float _3422;
  float _3430;
  float _3432;
  float _3439;
  float _3442;
  float _3443;
  float _3445;
  float _3450;
  float _3451;
  float _3452;
  float _3453;
  float _3454;
  float _3455;
  float4 _3460;
  float _3464;
  float _3465;
  float _3466;
  float _3468;
  float _3472;
  float _3473;
  float _3474;
  float _3476;
  float2 _3489;
  float _3496;
  float _3509;
  float2 _3514;
  float2 _3519;
  float _3523;
  float _3525;
  float _3542;
  float _3546;
  float _3547;
  float _3548;
  float _3555;
  float2 _3579;
  float _3596;
  float _3603;
  float _3604;
  float _3605;
  float _3626;
  float _3628;
  float _3629;
  float _3630;
  float4 _3636;
  int _3660;
  bool _3666;
  int _3669;
  int _3670;
  float _3676;
  float _3677;
  float4 _3688;
  float _3699;
  float _3701;
  float _3704;
  float _3707;
  float _3720;
  float _3721;
  float _3722;
  float _3727;
  int _3729;
  float _3732;
  float _3743;
  float _3761;
  float _3773;
  bool _3774;
  float _3777;
  float _3825;
  float _3826;
  float _3827;
  float _3832;
  float _3835;
  float _3842;
  float _3843;
  half4 _3888;
  float _3893;
  float _3894;
  float _3895;
  uint _3899;
  float _3915;
  float _3916;
  float _3917;
  float _3919;
  float _3931;
  bool _3932;
  float _3935;
  float _3938;
  float _3939;
  float _3941;
  float _3942;
  float _3949;
  float _3953;
  float _3955;
  float _3959;
  float _3961;
  float _3962;
  float _3965;
  float _3972;
  float _3977;
  float _3979;
  float _3987;
  float _3989;
  float _3993;
  float _3995;
  float _3996;
  float _3999;
  float _4006;
  float _4011;
  float _4013;
  float _4019;
  float _4020;
  float _4021;
  float _4022;
  float _4030;
  float _4032;
  float _4033;
  float _4034;
  float _4035;
  float _4036;
  float _4037;
  float _4038;
  float _4044;
  float _4049;
  float _4051;
  float _4055;
  float _4063;
  float _4070;
  float2 _4098;
  int _4102;
  float _4115;
  float _4116;
  float _4120;
  float _4122;
  float _4138;
  float _4139;
  float _4140;
  float _4156;
  float _4158;
  float _4164;
  float _4172;
  float _4176;
  float _4179;
  float _4185;
  float _4204;
  float _4205;
  float _4213;
  float _4215;
  float _4222;
  float _4223;
  float _4224;
  float _4225;
  float _4242;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4255;
  float _4256;
  bool _4259;
  bool _4262;
  bool _4270;
  float _4283;
  float _4284;
  float _4285;
  uint16_t _4287;
  bool _4307;
  float _4311;
  float _4312;
  float _4313;
  float _4314;
  float _4316;
  float _4317;
  float _4325;
  float _4330;
  float _4331;
  float _4332;
  float _4334;
  float _4335;
  float _4336;
  float _4337;
  bool _4338;
  float _4342;
  float _4358;
  float _4368;
  float _4369;
  float _4370;
  float _4371;
  int _4372;
  bool _4373;
  bool _4376;
  float _4379;
  float _4390;
  float _4399;
  float _4400;
  bool _4402;
  float _4404;
  float _4405;
  float _4406;
  bool _4407;
  float _4433;
  float _4436;
  float _4439;
  float _4440;
  float _4442;
  float _4443;
  float _4448;
  float _4449;
  float _4450;
  float _4451;
  float _4452;
  float _4453;
  float _4454;
  float _4456;
  float _4457;
  float _4458;
  float _4459;
  float _4460;
  float _4461;
  float _4463;
  float _4465;
  float _4466;
  float _4468;
  bool _4469;
  bool _4470;
  bool _4471;
  float _4473;
  float _4475;
  int _4479;
  int _4483;
  float _4502;
  float _4506;
  float4 _4511;
  float _4518;
  float _4519;
  float _4520;
  float _4521;
  float _4532;
  float _4533;
  float _4539;
  float _4543;
  float _4544;
  float _4545;
  float _4549;
  float _4550;
  float _4551;
  float _4558;
  float _4562;
  float _4567;
  float _4569;
  float _4571;
  int _4573;
  float _4578;
  float _4580;
  float _4581;
  float _4583;
  float _4584;
  float _4585;
  float _4586;
  float _4587;
  float _4591;
  float _4592;
  float _4593;
  float _4594;
  float _4596;
  float _4602;
  float _4608;
  float _4609;
  float _4615;
  float _4618;
  float _4634;
  float _4643;
  float _4648;
  float _4654;
  float _4655;
  float _4659;
  float _4660;
  float _4665;
  float _4677;
  float _4681;
  float _4691;
  float _4692;
  float _4696;
  float _4698;
  float _4699;
  float _4715;
  float _4722;
  float _4732;
  float _4743;
  float _4748;
  float _4767;
  float _4769;
  float _4771;
  float _4773;
  float _4780;
  float _4781;
  float _4782;
  float _4792;
  float _4793;
  float _4794;
  bool _4806;
  bool _4807;
  bool _4808;
  float _4815;
  float _4823;
  float _4829;
  float _4830;
  float _4831;
  float _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4842;
  float _4855;
  float _4858;
  float _4859;
  float _4861;
  float _4864;
  float _4865;
  float _4866;
  float _4870;
  float _4871;
  float _4872;
  float _4873;
  float _4874;
  float _4875;
  float _4887;
  float _4891;
  float _4895;
  float _4896;
  float _4897;
  float _4898;
  float _4910;
  float _4914;
  float _4930;
  float _4935;
  float _4936;
  float _4946;
  float _4971;
  float _4987;
  float _4988;
  float _4989;
  float _4990;
  float _4993;
  float _4994;
  float _4995;
  float _5000;
  float _5001;
  float _5028;
  float _5031;
  float _5032;
  float _5034;
  float _5037;
  float _5038;
  float _5042;
  float _5043;
  float _5044;
  float _5046;
  float _5047;
  float _5059;
  float _5063;
  float _5084;
  float _5096;
  float _5100;
  float _5107;
  float _5124;
  float _5125;
  float _5134;
  float _5158;
  float _5162;
  float _5163;
  float _5164;
  float _5165;
  float _5166;
  float _5167;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5173;
  float _5174;
  float _5175;
  float _5177;
  float _5179;
  float _5181;
  float _5192;
  float _5195;
  float _5250;
  float _5251;
  float _5252;
  float _5274;
  float _5288;
  float _5300;
  float _5304;
  float _5305;
  float _5307;
  float _5312;
  float _5320;
  float _5326;
  float _5328;
  float _5333;
  float _5348;
  float _5358;
  float _5361;
  float _5363;
  float _5379;
  float _5380;
  float _5381;
  float _5387;
  float2 _5396;
  float2 _5399;
  float2 _5402;
  float _5411;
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
  float _5438;
  float _5439;
  float _5440;
  float _5441;
  float _5442;
  float _5443;
  float _5451;
  float _5452;
  float _5453;
  float _5454;
  float _5456;
  float _5457;
  float _5458;
  float _5459;
  float _5460;
  float _5461;
  float _5465;
  float _5466;
  float _5476;
  float _5499;
  float _5503;
  float _5507;
  float _5525;
  float _5532;
  float _5533;
  float _5534;
  float _5538;
  float _5545;
  float _5552;
  float _5560;
  float _5581;
  float _5613;
  float _5623;
  float _5647;
  float _5648;
  float _5649;
  float _5651;
  float _5653;
  float _5655;
  float _5676;
  float _5678;
  float _5685;
  float _5688;
  float _5689;
  float _5691;
  float4 _5699;
  float _5703;
  float _5704;
  float _5705;
  float _5707;
  float _5711;
  float _5712;
  float _5713;
  float _5715;
  float _5716;
  float _5717;
  float _5718;
  float _5730;
  float _5731;
  float _5734;
  float _5735;
  float _5749;
  float _5751;
  float _5753;
  float _5754;
  float _5756;
  float _5772;
  float _5779;
  float _5784;
  float _5813;
  float _5814;
  float _5815;
  int _5817;
  uint _5818;
  bool _5833;
  float _5840;
  float _5852;
  float _5857;
  float _5861;
  float _5863;
  float _5864;
  float _5867;
  float _5874;
  float _5879;
  float _5881;
  float _5885;
  float _5898;
  float _5902;
  float _5903;
  float _5904;
  float _5906;
  float _5907;
  half _5914;
  half _5915;
  half _5916;
  int _5917;
  float _5935;
  float _5936;
  float _5937;
  float _5938;
  float _5944;
  float _5951;
  float _5952;
  float _5953;
  float _5954;
  float _5955;
  float _5956;
  float2 _5968;
  float _5977;
  float _5978;
  float _5979;
  float _5981;
  float _5988;
  float _5989;
  float _5990;
  float _6007;
  float _6008;
  float _6009;
  float _6010;
  float _6021;
  half _6031;
  half _6032;
  half _6033;
  bool _6034;
  float _6042;
  float _6043;
  float _6051;
  float _6072;
  float _6090;
  float _6091;
  float _6092;
  float _6096;
  float _6097;
  float _6098;
  float _6127;
  float _6128;
  float _6129;
  float _6130;
  float _6143;
  float _6144;
  float _6145;
  float _6163;
  float _6164;
  float _6165;
  float _6167;
  float _6168;
  float _6169;
  float _6170;
  float _6171;
  float _6172;
  float _6176;
  float _6177;
  float _6178;
  float _6182;
  float _6183;
  float _6184;
  bool _6197;
  float _6199;
  float _6212;
  float _6213;
  float _6214;
  float _6215;
  float _6216;
  float _6217;
  float _6221;
  float _6222;
  float _6223;
  float _6227;
  float _6228;
  float _6229;
  int _6254;
  float _6259;
  float _6262;
  float _6269;
  float _6270;
  float _6271;
  float _6277;
  float _6281;
  float _6282;
  float _6283;
  float _6284;
  float _6285;
  float _6286;
  float _6290;
  float _6291;
  int _6293;
  int _6294;
  float _6295;
  float _6296;
  float _6297;
  float _6299;
  int _6303;
  int _6304;
  float _6324;
  float _6325;
  float _6327;
  float _6337;
  float3 _6342;
  float _6349;
  float _6350;
  float _6351;
  bool _6377;
  int _6403;
  float _6425;
  float _6429;
  float _6443;
  float _6444;
  float _6445;
  float _6450;
  float _6451;
  float _6452;
  float _6461;
  float _6465;
  float _6468;
  float _6469;
  float _6473;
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
    _210 = _118.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_210 == 24)) {
      _224 = ((half)(_180 * 2.0h)) + -1.0h;
      _225 = ((half)(_184 * 2.0h)) + -1.0h;
      _230 = float(_224 + _225) * 0.5f;
      _231 = float(_224 - _225) * 0.5f;
      _235 = (1.0f - abs(_230)) - abs(_231);
      _237 = rsqrt(dot(float3(_230, _231, _235), float3(_230, _231, _235)));  // [sem: invLength]
      _244 = float(_207);
      _245 = float(_208);
      _246 = float(_209);
      _248 = select((_209 >= 0.0h), 1.0f, -1.0f);
      _251 = -0.0f - (1.0f / (_248 + _246));
      _252 = _245 * _251;
      _253 = _252 * _244;
      _254 = _248 * _244;
      _261 = float(half(_237 * _230));
      _262 = float(half(_237 * _231));
      _263 = float(half(_237 * _235));
      _279 = (half)(half(((float)((uint)((uint)(_147.z & 255)))) * 0.003921569f));
      _280 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_147.z)) >> 8) & 255)))) * 0.003921569f));
      _281 = (half)(half(mad(_263, _244, mad(_262, _253, (_261 * (((_254 * _244) * _251) + 1.0f))))));
      _282 = (half)(half(mad(_263, _245, mad(_262, ((_252 * _245) + _248), ((_261 * _248) * _253)))));
      _283 = (half)(half(mad(_263, _246, mad(_262, (-0.0f - _245), (-0.0f - (_254 * _261))))));
    } else {
      _279 = _184;
      _280 = _180;
      _281 = _207;
      _282 = _208;
      _283 = _209;
    }
    _285 = rsqrt((half)(dot(half3(_281, _282, _283), half3(_281, _282, _283))));  // [sem: invLength]
    _286 = _285 * _281;
    _287 = _285 * _282;
    _288 = _285 * _283;
    _292 = saturate((half)(_162 * _162));  // [sem: expr_sat]
    _293 = saturate((half)(_166 * _166));  // [sem: expr_sat]
    _294 = saturate((half)(_171 * _171));  // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_293 * 0.3395996h)) + ((half)(_292 * 0.61328125h)))) + ((half)(_294 * 0.04736328h))));
    _311 = saturate((half)(((half)(((half)(_293 * 0.9165039h)) + ((half)(_292 * 0.07019043h)))) + ((half)(_294 * 0.013450623h))));
    _312 = saturate((half)(((half)(((half)(_293 * 0.109558105h)) + ((half)(_292 * 0.020614624h)))) + ((half)(_294 * 0.8696289h))));
    bool __defer_278_511 = false;
    if ((uint)((int)(_120) + (int)(-65)) < (uint)2) {
      _512 = _175;
      _513 = _207;
      _514 = _208;
      _515 = _209;
      __defer_278_511 = true;
    } else {
      _317 = (_120 == 29);
      _319 = select(or((_120 == 24), _317), 0.0f, _175);
      if (_317) {
        _322 = _frameNumber.x;
        _325 = _bufferSizeAndInvSize.x;
        _337 = (uint)((uint)((_325 * ((float)((int)(_104)))) + ((float)((int)(_102))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_322)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_322)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_322)) >> 5) + (int)(-939442524))));
        _345 = (uint)((uint)((((int)((uint)((uint)((uint)(_337)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_337)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_337)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_322));
        _353 = (uint)((uint)((((int)((uint)((uint)((uint)(_345)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_345)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_345)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_337));
        _361 = (uint)((uint)((((int)((uint)((uint)((uint)(_353)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_353)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_353)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_345));
        _369 = (uint)((uint)((((int)((uint)((uint)((uint)(_361)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_361)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_361)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_353));
        _377 = (uint)((uint)((((int)((uint)((uint)((uint)(_369)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_369)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_369)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_361));
        _385 = (uint)((uint)((((int)((uint)((uint)((uint)(_377)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_377)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_377)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_369));
        _393 = (uint)((uint)((((int)((uint)((uint)((uint)(_385)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_385)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_385)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_377));
        _401 = (uint)((uint)((((int)((uint)((uint)((uint)(_393)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_393)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_393)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_385));
        _409 = (uint)((uint)((((int)((uint)((uint)((uint)(_401)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_401)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_401)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_393));
        _417 = (uint)((uint)((((int)((uint)((uint)((uint)(_409)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_409)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_409)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_401));
        _425 = (uint)((uint)((((int)((uint)((uint)((uint)(_417)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_417)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_417)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_409));
        _433 = (uint)((uint)((((int)((uint)((uint)((uint)(_425)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_425)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_425)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_417));
        _441 = (uint)((uint)((((int)((uint)((uint)((uint)(_433)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_433)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_433)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_425));
        _449 = (uint)((uint)((((int)((uint)((uint)((uint)(_441)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_441)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_441)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_433));
        _457 = (uint)((uint)((((int)((uint)((uint)((uint)(_449)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_449)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_449)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_441));
        if ((_449 & 16777215) == 0) {
          _470 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_457)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_457)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_457)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_449))));
        } else {
          _470 = _449;
        }
        _481 = _bufferSizeAndInvSize.y;
        _499 = (int)(min(max(((((saturate(1.0f - (_124 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_470)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_325 * 0.5f) + -2.0f)));
        _500 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_481 * 0.5f) + -2.0f)));
        _505 = _bufferSizeAndInvSize.z;
        _506 = _bufferSizeAndInvSize.w;
        _523 = _319;
        _524 = _286;
        _525 = _287;
        _526 = _288;
        _527 = _499;
        _528 = _500;
        _529 = ((_505 * 2.0f) * (((float)((int)(_499))) + 0.5f));
        _530 = ((_506 * 2.0f) * (((float)((int)(_500))) + 0.5f));
      } else {
        _512 = _319;
        _513 = _286;
        _514 = _287;
        _515 = _288;
        __defer_278_511 = true;
      }
    }
    if (__defer_278_511) {
      _523 = _512;
      _524 = _513;
      _525 = _514;
      _526 = _515;
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
      _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))) >> 1);
      _529 = _112;
      _530 = _113;
    }
    _533 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_529, _530));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _538 = (uint)((uint)(_533.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _542 = (uint)((uint)(_533.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _546 = (uint)((uint)(_533.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _550 = (uint)((uint)(_533.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _555 = _nearFarProj.x;
    _560 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.w & 16777215)))) * 5.960465e-08f));
    _561 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.z & 16777215)))) * 5.960465e-08f));
    _562 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.x & 16777215)))) * 5.960465e-08f));
    _563 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.y & 16777215)))) * 5.960465e-08f));
    _576 = _temporalReprojectionParams.y;
    _577 = (max(0.0f, (_124 + -1.0f)) * 0.05f) * _576;
    _582 = max(0.0f, (abs(_124 - _560) - _577));
    _583 = max(0.0f, (abs(_124 - _561) - _577));
    _584 = max(0.0f, (abs(_124 - _562) - _577));
    _585 = max(0.0f, (abs(_124 - _563) - _577));
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _585 * _585;
    _590 = _538 & 127;
    _591 = _542 & 127;
    _592 = _546 & 127;
    _593 = _550 & 127;
    bool __defer_522_638 = false;
    if ((uint)_120 > (uint)11) {
      if (!or((_120 == 40), or(((uint)_120 < (uint)21), (_120 == 107)))) {
        __defer_522_638 = true;
      } else {
        _641 = true;
        _642 = true;
      }
    } else {
      if (!(_210 == 6)) {
        __defer_522_638 = true;
      } else {
        _641 = true;
        _642 = true;
      }
    }
    if (__defer_522_638) {
      _641 = false;
      _642 = (_120 == 29);
    }
    _644 = _124 * _124;
    _649 = (_644 * 0.2f) + 1.0f;
    _651 = select(_642, -7.213475f, -72.13475f) * (1.0f / ((select(_642, 0.05f, 0.01f) * _644) + 1.0f));
    _678 = or((_210 == 66), (_120 == 52));
    _707 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_529, _530));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _726 = min(1.0f, ((((float)((uint)((uint)(_707.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _727 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _728 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _730 = rsqrt(dot(float3(_726, _727, _728), float3(_726, _727, _728)));  // [sem: invLength]
    _734 = float(_524);
    _735 = float(_525);
    _736 = float(_526);
    _752 = min(1.0f, ((((float)((uint)((uint)(_707.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _753 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _754 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = rsqrt(dot(float3(_752, _753, _754), float3(_752, _753, _754)));  // [sem: invLength]
    _775 = min(1.0f, ((((float)((uint)((uint)(_707.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _776 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _777 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = rsqrt(dot(float3(_775, _776, _777), float3(_775, _776, _777)));  // [sem: invLength]
    _798 = min(1.0f, ((((float)((uint)((uint)(_707.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _799 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _800 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _802 = rsqrt(dot(float3(_798, _799, _800), float3(_798, _799, _800)));  // [sem: invLength]
    _807 = (_120 == 29);
    _808 = select(_807, 8192.0f, 256.0f);
    _821 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_730 * _726), (_730 * _727), (_730 * _728))))) * _808);
    _822 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_756 * _752), (_756 * _753), (_756 * _754))))) * _808);
    _823 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_779 * _775), (_779 * _776), (_779 * _777))))) * _808);
    _824 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_802 * _798), (_802 * _799), (_802 * _800))))) * _808);
    _829 = 1.0f / max(1e-06f, (((_822 + _821) + _823) + _824));
    _832 = ((select(or((_560 > 1e+06f), (_586 > _649)), 0.0f, exp2(_651 * _586)) * ((float)((bool)(!(_678 ^ or(((_538 & 126) == 66), (_590 == 52))))))) * _821) * _829;
    _835 = ((select(or((_561 > 1e+06f), (_587 > _649)), 0.0f, exp2(_651 * _587)) * ((float)((bool)(!(_678 ^ or(((_542 & 126) == 66), (_591 == 52))))))) * _822) * _829;
    _838 = ((select(or((_562 > 1e+06f), (_588 > _649)), 0.0f, exp2(_651 * _588)) * ((float)((bool)(!(_678 ^ or(((_546 & 126) == 66), (_592 == 52))))))) * _823) * _829;
    _841 = ((select(or((_563 > 1e+06f), (_589 > _649)), 0.0f, exp2(_651 * _589)) * ((float)((bool)(!(_678 ^ or(((_550 & 126) == 66), (_593 == 52))))))) * _824) * _829;
    if (_807) {
      _872 = abs(((((float)((int)(_102))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
      _873 = abs(((((float)((int)(_104))) * 0.5f) + -0.25f) - ((float)((int)(_528))));
    } else {
      _861 = _frameNumber.x;
      _872 = (((float)((uint)((uint)((uint)((uint)(_102)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(_861 & 1))))) * 0.5f);
      _873 = (((float)((uint)((uint)((uint)((uint)(_104)) - (uint)((uint)((uint)(_528)) << 1)) - (uint)((uint)(((uint)((uint)(_861)) >> 1) & 1))))) * 0.5f);
    }
    _874 = saturate(_872);  // [sem: _872_sat]
    _875 = saturate(_873);  // [sem: _873_sat]
    _876 = 1.0f - _874;
    _877 = 1.0f - _875;
    _878 = _877 * _876;
    _879 = _877 * _874;
    _880 = _876 * _875;
    _881 = _875 * _874;
    _890 = and((_120 != 29), and((_841 == 0.0f), and((_838 == 0.0f), and((_832 == 0.0f), (_835 == 0.0f)))));
    _907 = saturate(_878 * select(_890, ((float)((bool)(_560 < 1e+06f))), _832));  // [sem: expr_sat]
    _908 = saturate(_879 * select(_890, ((float)((bool)(_561 < 1e+06f))), _835));  // [sem: expr_sat]
    _909 = saturate(_880 * select(_890, ((float)((bool)(_562 < 1e+06f))), _838));  // [sem: expr_sat]
    _910 = saturate(_881 * select(_890, ((float)((bool)(_563 < 1e+06f))), _841));  // [sem: expr_sat]
    _911 = dot(float4(_907, _908, _909, _910), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _912 = max(0.0f, _911);
    _917 = saturate(_907 / _912);  // [sem: expr_sat]
    _918 = saturate(_908 / _912);  // [sem: expr_sat]
    _919 = saturate(_909 / _912);  // [sem: expr_sat]
    _920 = saturate(_910 / _912);  // [sem: expr_sat]
    _924 = (float)((bool)(and(or(or(or((_593 == 40), or((_593 == 6), or((_593 == 107), ((uint)((int)(_593) + (int)(-12)) < (uint)9)))), or(or((_592 == 40), or((_592 == 6), or((_592 == 107), ((uint)((int)(_592) + (int)(-12)) < (uint)9)))), or(or((_590 == 40), or((_590 == 6), or((_590 == 107), ((uint)((int)(_590) + (int)(-12)) < (uint)9)))), or((_591 == 40), or((_591 == 6), or((_591 == 107), ((uint)((int)(_591) + (int)(-12)) < (uint)9))))))), _641), (_911 < 0.0001f))));
    _933 = ((_878 - _917) * _924) + _917;
    _934 = ((_879 - _918) * _924) + _918;
    _935 = ((_880 - _919) * _924) + _919;
    _936 = ((_881 - _920) * _924) + _920;
    _938 = __3__36__0__0__g_diffuseResult.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _948 = (uint)((uint)(_527)) + (uint)(1);
    _949 = __3__36__0__0__g_diffuseResult.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _962 = (uint)((uint)(_528)) + (uint)(1);
    _963 = __3__36__0__0__g_diffuseResult.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _976 = __3__36__0__0__g_diffuseResult.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _986 = (((float(_949.x) * _934) + (float(_938.x) * _933)) + (float(_963.x) * _935)) + (float(_976.x) * _936);
    _987 = (((float(_949.y) * _934) + (float(_938.y) * _933)) + (float(_963.y) * _935)) + (float(_976.y) * _936);
    _988 = (((float(_949.z) * _934) + (float(_938.z) * _933)) + (float(_963.z) * _935)) + (float(_976.z) * _936);
    _990 = __3__36__0__0__g_specularResult.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _997 = __3__36__0__0__g_specularResult.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1007 = __3__36__0__0__g_specularResult.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1017 = __3__36__0__0__g_specularResult.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1034 = or(((uint)((int)(_120) + (int)(-27)) < (uint)2), or((_120 == 26), or(((uint)((int)(_120) + (int)(-105)) < (uint)2), _189)));
    _1036 = (_112 * 2.0f) + -1.0f;
    _1038 = 1.0f - (_113 * 2.0f);
    _1040 = _invViewProjRelative[0].x;
    _1041 = _invViewProjRelative[1].x;
    _1042 = _invViewProjRelative[2].x;
    _1043 = _invViewProjRelative[3].x;
    _1045 = _invViewProjRelative[0].y;
    _1046 = _invViewProjRelative[1].y;
    _1047 = _invViewProjRelative[2].y;
    _1048 = _invViewProjRelative[3].y;
    _1050 = _invViewProjRelative[0].z;
    _1051 = _invViewProjRelative[1].z;
    _1052 = _invViewProjRelative[2].z;
    _1053 = _invViewProjRelative[3].z;
    _1055 = _invViewProjRelative[0].w;
    _1056 = _invViewProjRelative[1].w;
    _1057 = _invViewProjRelative[2].w;
    _1058 = _invViewProjRelative[3].w;
    _1074 = mad(_1053, _123, mad(_1048, _1038, (_1043 * _1036))) + _1058;
    _1075 = (mad(_1050, _123, mad(_1045, _1038, (_1040 * _1036))) + _1055) / _1074;
    _1076 = (mad(_1051, _123, mad(_1046, _1038, (_1041 * _1036))) + _1056) / _1074;
    _1077 = (mad(_1052, _123, mad(_1047, _1038, (_1042 * _1036))) + _1057) / _1074;
    _1079 = rsqrt(dot(float3(_1075, _1076, _1077), float3(_1075, _1076, _1077)));  // [sem: invLength]
    _1080 = _1079 * _1075;
    _1081 = _1079 * _1076;
    _1082 = _1079 * _1077;
    _1083 = (_120 == 33);
    _1085 = (_120 == 53);
    _1089 = (_120 == 54);
    if (or(or(_1089, or((_210 == 64), or(_1085, or(_1083, _678)))), or((_120 == 55), _1034))) {
      _1096 = __3__36__0__0__g_character.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_character_load]
      _1102 = _1096.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = _1096.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = _1096.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = _1096.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1102 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1101_1121 = false;
    if (!_1083) {
      if (_1085) {
        if ((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 224) == 0) {
          _1148 = 51;
          _1149 = _523;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
          _1153 = 0.0f;
        } else {
          __defer_1101_1121 = true;
        }
      } else {
        if (_1089) {
          if ((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 127) == 0) {
            _1148 = 51;
            _1149 = _523;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
            _1153 = 0.0f;
          } else {
            _1148 = 54;
            _1149 = _523;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
            _1153 = 0.0f;
          }
        } else {
          _1148 = _120;
          _1149 = _523;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
          _1153 = 0.0f;
        }
      }
    } else {
      __defer_1101_1121 = true;
    }
    if (__defer_1101_1121) {
      _1124 = (uint)((_1104 * 255.0f) + 0.5f);
      _1126 = ((uint)((uint)(_1124)) >> 5) & 7;
      if (!(_1126 == 0)) {
        _1133 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1126) + (int)(1)))];
        _1134 = _1133.x;
        _1135 = _1133.y;
        _1139 = min((1.0f - _1135), _1134);
        _1140 = (((float)((uint)((uint)(_1124 & 31)))) * 0.032258064f);
        _1141 = _1135;
        _1142 = _1134;
      } else {
        _1139 = 0.0f;
        _1140 = 0.0f;
        _1141 = 0.0f;
        _1142 = 0.0f;
      }
      _1144 = _effectiveMetallicForVelvet;
      _1148 = _120;
      _1149 = (half)(half(_1144 * _1142));
      _1150 = _1139;
      _1151 = _1140;
      _1152 = _1141;
      _1153 = _1142;
    }
    _1155 = ((_1148 & 126) == 66);
    _1156 = (_1148 == 52);
    _1157 = or(_1156, _1155);
    bool __defer_1147_1223 = false;
    bool __defer_1147_1217 = false;
    bool __defer_1147_1190 = false;
    bool __defer_1147_1180 = false;
    if (_1157) {
      _1160 = _frameNumber.x;
      _1163 = (float)((uint)((uint)(((int)((uint)((uint)(_1160)) * (uint)(73))) & 127)));
      _1166 = float(_1149);
      bool __defer_1158_1179 = false;
      if (or(_1156, (_1148 == 67))) {
        if (!(_1166 > (frac(frac(dot(float2(((_1163 * 32.665f) + _105), ((_1163 * 11.815f) + _106)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1156) {
            _1191 = 1.0f;
            __defer_1147_1190 = true;
          } else {
            __defer_1158_1179 = true;
          }
        } else {
          _1647 = _1166;
          _1648 = 0.0h;
          _1649 = _734;
          _1650 = _735;
          _1651 = _736;
          _1652 = 51;
          _1653 = _986;
          _1654 = _987;
          _1655 = _988;
          _1656 = 0.0f;
          _1657 = 0.0f;
          _1658 = 0.0f;
        }
      } else {
        __defer_1158_1179 = true;
      }
      if (__defer_1158_1179) {
        if (_1155) {
          _1218 = _1166;
          _1219 = ((_1102 * 2.0f) + -1.0f);
          _1220 = ((_1103 * 2.0f) + -1.0f);
          _1221 = ((_1104 * 2.0f) + -1.0f);
          _1222 = 0.0h;
          __defer_1147_1217 = true;
        } else {
          _1181 = _1166;
          _1182 = 0.0h;
          __defer_1147_1180 = true;
        }
      }
    } else {
      _1181 = 0.0f;
      _1182 = _1149;
      __defer_1147_1180 = true;
    }
    if (__defer_1147_1180) {
      if (_1156) {
        _1191 = _1181;
        __defer_1147_1190 = true;
      } else {
        _1218 = _1181;
        _1219 = _734;
        _1220 = _735;
        _1221 = _736;
        _1222 = _1182;
        __defer_1147_1217 = true;
      }
    }
    if (__defer_1147_1190) {
      _1194 = (_1102 * 2.0f) + -1.0f;
      _1195 = (_1103 * 2.0f) + -1.0f;
      _1197 = 1.0f - abs(_1194);
      _1198 = abs(_1195);
      _1199 = _1197 - _1198;
      if (!(_1199 >= 0.0f)) {
        _1210 = ((1.0f - _1198) * select((_1194 >= 0.0f), 1.0f, -1.0f));
        _1211 = (_1197 * select((_1195 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1210 = _1194;
        _1211 = _1195;
      }
      _1213 = rsqrt(dot(float3(_1210, _1211, _1199), float3(_1210, _1211, _1199)));  // [sem: invLength]
      _1224 = _1191;
      _1225 = (_1213 * _1210);
      _1226 = (_1213 * _1211);
      _1227 = (_1213 * _1199);
      _1228 = 0.0h;
      __defer_1147_1223 = true;
    }
    if (__defer_1147_1217) {
      if (_1157) {
        _1224 = _1218;
        _1225 = _1219;
        _1226 = _1220;
        _1227 = _1221;
        _1228 = _1222;
        __defer_1147_1223 = true;
      } else {
        _1647 = _1218;
        _1648 = _1222;
        _1649 = _1219;
        _1650 = _1220;
        _1651 = _1221;
        _1652 = _1148;
        _1653 = _986;
        _1654 = _987;
        _1655 = _988;
        _1656 = 0.0f;
        _1657 = 0.0f;
        _1658 = 0.0f;
      }
    }
    if (__defer_1147_1223) {
      _1230 = _renderParams.z;
      if (!(_1230 > 0.0f)) {
        _1234 = _renderParams2.y;
        if (!(_1234 > 0.0f)) {
          _1240 = (half)(saturate((half)(_280 + 0.15002441h)));
        } else {
          _1240 = _280;
        }
      } else {
        _1240 = _280;
      }
      _1241 = float(_1240);
      _1242 = float(_310);
      _1243 = float(_311);
      _1244 = float(_312);
      _1245 = -0.0f - _1080;
      _1246 = -0.0f - _1081;
      _1247 = -0.0f - _1082;
      _1249 = _bevelParams.y;
      if (_1156) {
        _1253 = _globalLightParams.z;
        _1257 = _globalLightParams.w;
        _1262 = (((asfloat(_1253) * _1241) + _1249) + (asfloat(_1257) * float(_279)));
      } else {
        _1262 = _1249;
      }
      _1263 = dot(float3(_1225, _1226, _1227), float3(_1245, _1246, _1247));
      _1267 = _1245 - (_1263 * _1225);
      _1268 = _1246 - (_1263 * _1226);
      _1269 = _1247 - (_1263 * _1227);
      _1270 = dot(float3(_1267, _1268, _1269), float3(_1267, _1268, _1269));
      _1274 = rsqrt((_1270 * _1270) + 0.0001f) * _1270;
      _1280 = _debugNormal.y;
      _1282 = _1241 * _1241;
      _1284 = _variableRateShadingParams.z;
      _1286 = saturate(_1284 * _1282);  // [sem: expr_sat]
      _1287 = _variableRateShadingParams.w;
      _1289 = saturate(_1287 * _1282);  // [sem: expr_sat]
      _1290 = log2(_1242);
      _1291 = log2(_1243);
      _1292 = log2(_1244);
      _1296 = _1263 * 2.0f;
      _1297 = _1296 - _1262;
      _1308 = (1.3870968f - (_1274 * 0.516129f)) * sqrt(saturate((_1274 * 0.5f) + 0.5f));
      _1313 = 1.0f - sqrt(saturate(1.0f - (_1308 * _1308)));
      _1314 = _1313 * _1313;
      _1318 = 0.9534794f - ((_1314 * _1314) * (_1313 * 0.9534794f));
      _1319 = _1308 * 0.6451613f;
      _1323 = sqrt(1.0f - (_1319 * _1319)) * 0.5f;
      _1335 = ((_1318 * _1318) * (exp2((((_1297 * _1297) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f))) * exp2(-5.741926f - (_1274 * 5.265837f));
      _1339 = _1296 - (_1280 * _1262);
      _1361 = ((exp2((((_1339 * _1339) * -0.5f) / (_1289 * _1289)) * 1.442695f) / (_1289 * 2.5066283f)) * 0.06511277f) * exp2((_1274 * 24.525816f) + -24.208424f);
      _1371 = min(0.0f, (-0.0f - ((_1335 * exp2(_1323 * _1290)) + (_1361 * exp2(log2(exp2(_1290)) * 0.8f)))));
      _1372 = min(0.0f, (-0.0f - ((_1335 * exp2(_1323 * _1291)) + (_1361 * exp2(log2(exp2(_1291)) * 0.8f)))));
      _1373 = min(0.0f, (-0.0f - ((_1335 * exp2(_1323 * _1292)) + (_1361 * exp2(log2(exp2(_1292)) * 0.8f)))));
      _1382 = saturate(abs(dot(float3(_1245, _1246, _1247), float3(_1225, _1226, _1227))));  // [sem: expr_sat]
      _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
      _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
      _1397 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1292 * 1.5f)))), 0.0f);
      _1402 = min(0.99f, _1391.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1394.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1397.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = min(0.99f, _1391.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1406 = min(0.99f, _1394.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1407 = min(0.99f, _1397.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1408 = _1402 * _1402;
      _1409 = _1403 * _1403;
      _1410 = _1404 * _1404;
      _1411 = _1405 * _1405;
      _1412 = _1406 * _1406;
      _1413 = _1407 * _1407;
      _1414 = _1411 * _1405;
      _1415 = _1412 * _1406;
      _1416 = _1413 * _1407;
      _1417 = 1.0f - _1408;
      _1418 = 1.0f - _1409;
      _1419 = 1.0f - _1410;
      _1429 = _1417 * _1417;
      _1430 = _1418 * _1418;
      _1431 = _1419 * _1419;
      _1432 = _1429 * _1417;
      _1433 = _1430 * _1418;
      _1434 = _1431 * _1419;
      _1442 = min(max(_1241, 0.18f), 0.6f);
      _1443 = _1442 * _1442;
      _1444 = _1443 * 0.25f;
      _1445 = _1443 * 4.0f;
      _1447 = (_1403 + _1402) + _1404;
      _1448 = _1402 / _1447;
      _1449 = _1403 / _1447;
      _1450 = _1404 / _1447;
      _1451 = dot(float3(_1443, _1444, _1445), float3(_1448, _1449, _1450));
      _1452 = _1451 * _1451;
      _1453 = asin(min(max(_1263, -1.0f), 1.0f));
      _1454 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1448, _1449, _1450));
      _1464 = _1454 * _1454;
      _1487 = (_1406 + _1405) + _1407;
      _1491 = dot(float3(_1443, _1444, _1445), float3((_1405 / _1487), (_1406 / _1487), (_1407 / _1487)));
      _1495 = sqrt((_1491 * _1491) + (_1452 * 2.0f));
      _1513 = (_1491 * 3.0f) + (_1451 * 2.0f);
      _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1495) / ((_1513 * _1414) + _1405);
      _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1495) / ((_1513 * _1415) + _1406);
      _1522 = (((_1416 + _1407) * ((_1410 * 0.7f) + 1.0f)) * _1495) / ((_1513 * _1416) + _1407);
      _1531 = _1453 - (((_1464 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
      _1538 = _1453 - (((_1464 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
      _1545 = _1453 - (((_1464 * (((_1410 * 4.0f) * _1413) + (_1431 * 2.0f))) * (1.0f - ((_1413 * 2.0f) / _1431))) / _1434);
      _1573 = exp2((((_1453 * _1453) * -0.5f) / _1452) * 1.442695f) * 0.7f;
      _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1531 * _1531) * -0.5f) / ((_1520 * _1520) + _1452)) * 1.442695f)) + ((((_1391.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1573;
      _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1538 * _1538) * -0.5f) / ((_1521 * _1521) + _1452)) * 1.442695f)) + ((((_1394.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1573;
      _1576 = ((((((_1416 * _1410) / _1434) + ((_1407 * _1410) / _1419)) * 4.3982296f) * exp2((((_1545 * _1545) * -0.5f) / ((_1522 * _1522) + _1452)) * 1.442695f)) + ((((_1397.x + _1373) * 0.25f) - _1373) * 6.2831855f)) * _1573;
      if (!(_1148 == 67)) {
        _1581 = max(0.1f, _1224);
      } else {
        _1581 = 1.0f;
      }
      _1591 = max(0.01f, ((_1581 * (_1242 - _1574)) + _1574));
      _1592 = max(0.01f, ((_1581 * (_1243 - _1575)) + _1575));
      _1593 = max(0.01f, ((_1581 * (_1244 - _1576)) + _1576));
      _1595 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1602 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1612 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1622 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1636 = _exposure4.x;
      _1647 = _1224;
      _1648 = _1228;
      _1649 = _1225;
      _1650 = _1226;
      _1651 = _1227;
      _1652 = _1148;
      _1653 = (min(30000.0f, (_1636 * (((((_1602.x * _934) + (_1595.x * _933)) + (_1612.x * _935)) + (_1622.x * _936)) / _1591))) + _986);
      _1654 = (min(30000.0f, (_1636 * (((((_1602.y * _934) + (_1595.y * _933)) + (_1612.y * _935)) + (_1622.y * _936)) / _1592))) + _987);
      _1655 = (min(30000.0f, (_1636 * (((((_1602.z * _934) + (_1595.z * _933)) + (_1612.z * _935)) + (_1622.z * _936)) / _1593))) + _988);
      _1656 = _1591;
      _1657 = _1592;
      _1658 = _1593;
    }
    _1665 = -0.0f - min(0.0f, (-0.0f - _1653));
    _1666 = -0.0f - min(0.0f, (-0.0f - _1654));
    _1667 = -0.0f - min(0.0f, (-0.0f - _1655));
    _1669 = __3__36__0__0__g_sceneAO.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1676 = __3__36__0__0__g_sceneAO.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1685 = __3__36__0__0__g_sceneAO.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1694 = __3__36__0__0__g_sceneAO.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1701 = (((float(_1676.x) * _934) + (float(_1669.x) * _933)) + (float(_1685.x) * _935)) + (float(_1694.x) * _936);
    bool __defer_1646_1712 = false;
    if (!(_1652 == 96)) {
      _1705 = (_1652 == 108);
      if ((uint)_1652 > (uint)11) {
        _1710 = ((uint)_1652 < (uint)19);
        if (!((uint)_1652 < (uint)20)) {
          _1713 = _1710;
          _1714 = _1705;
          __defer_1646_1712 = true;
        } else {
          _1717 = _1710;
          _1718 = _1705;
          _1719 = true;
        }
      } else {
        if (!((uint)_1652 > (uint)10)) {
          _1713 = false;
          _1714 = _1705;
          __defer_1646_1712 = true;
        } else {
          _1717 = false;
          _1718 = _1705;
          _1719 = true;
        }
      }
    } else {
      _1713 = false;
      _1714 = true;
      __defer_1646_1712 = true;
    }
    if (__defer_1646_1712) {
      _1717 = _1713;
      _1718 = _1714;
      _1719 = (_1652 == 107);
    }
    _1724 = (_1652 == 65);
    _1725 = or(_1724, or(_1717, or(_1718, _1719)));
    _1727 = select(_1725, float(_1648), 0.0f);
    _1730 = ((uint)(_1652 & 24) > (uint)23);
    if (_1730) {
      _1732 = (_1652 == 29);
      if (_1732) {
        _1737 = float(saturate(_280));
      } else {
        _1737 = 0.0f;
      }
      _1739 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1748 = select(((_1739 & 128) != 0), 1.0f, 0.0f);
        _1749 = (((float)((uint)((uint)(_1739 & 127)))) * 0.007874016f);
      } else {
        _1748 = 0.0f;
        _1749 = 0.0f;
      }
      _1750 = half(_1749);
      _1754 = (_1750 > 0.99902344h);
      _1759 = _1748;
      _1760 = _1737;
      _1761 = _1750;
      _1762 = (half)(select(or((_1652 == 24), _1732), 0.010002136f, _280));
      _1763 = (half)(select(_1754, 1.0f, _310));
      _1764 = (half)(select(_1754, 1.0f, _311));
      _1765 = (half)(select(_1754, 1.0f, _312));
    } else {
      _1759 = 0.0f;
      _1760 = 0.0f;
      _1761 = (half)(select(_1725, 0.0f, _1648));
      _1762 = _280;
      _1763 = _310;
      _1764 = _311;
      _1765 = _312;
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
      float3 _rndx_fcBaseColor = float3(float(_1763), float(_1764), float(_1765));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1763 = half(_rndx_fscColor.x);
      _1764 = half(_rndx_fscColor.y);
      _1765 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1766 = _1652 & -2;
    _1767 = (_1766 == 66);
    _1768 = (_1652 == 52);
    _1769 = or(_1768, _1767);
    _1770 = -0.0f - _1080;
    _1771 = -0.0f - _1081;
    _1772 = -0.0f - _1082;
    _1773 = dot(float3(_1770, _1771, _1772), float3(_734, _735, _736));
    if (_1769) {
      _1777 = abs(_1773);
    } else {
      _1777 = _1773;
    }
    _1778 = saturate(_1777);  // [sem: _1777_sat]
    _1779 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1780 = (_1779 == 0);
    if (_1780) {
      bool __defer_1781_1797 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1781_1797 = true;
        } else {
          _1800 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1781_1797 = true;
            } else {
              _1800 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1781_1797 = true;
            } else {
              _1800 = true;
            }
          }
        } else {
          __defer_1781_1797 = true;
        }
      }
      if (__defer_1781_1797) {
        _1800 = (_120 == 98);
      }
    } else {
      _1800 = true;
    }
    [branch]
    if (_1730) {
      _1809 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1809 = _115.x;
    }
    _1811 = _projToPrevProj[0].x;
    _1812 = _projToPrevProj[1].x;
    _1813 = _projToPrevProj[3].x;
    _1815 = _projToPrevProj[0].y;
    _1816 = _projToPrevProj[1].y;
    _1817 = _projToPrevProj[3].y;
    _1819 = _projToPrevProj[0].z;
    _1820 = _projToPrevProj[1].z;
    _1821 = _projToPrevProj[3].z;
    _1823 = _projToPrevProj[0].w;
    _1824 = _projToPrevProj[1].w;
    _1825 = _projToPrevProj[3].w;
    _1837 = mad(_1821, _1809, mad(_1817, _1038, (_1813 * _1036))) + _1825;
    if (_1800) {
      _1844 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1850 = (_1844.x * 2.0f);
      _1851 = (_1844.y * 2.0f);
    } else {
      _1850 = (((mad(_1819, _1809, mad(_1815, _1038, (_1811 * _1036))) + _1823) / _1837) - _1036);
      _1851 = (((mad(_1820, _1809, mad(_1816, _1038, (_1812 * _1036))) + _1824) / _1837) - _1038);
    }
    _1853 = _555 / max(1e-07f, _1809);
    _1854 = _1850 * 0.5f;
    _1855 = _1851 * 0.5f;
    _1856 = _1854 + _112;
    _1857 = _113 - _1855;
    _1865 = select(or(or((_1856 < 0.0f), (_1856 > 1.0f)), or((_1857 < 0.0f), (_1857 > 1.0f))), 1.0f, 0.0f);
    _1867 = _bufferSizeAndInvSize.x;
    _1868 = _bufferSizeAndInvSize.y;
    _1871 = (_1867 * _1856) + -0.5f;
    _1872 = (_1868 * _1857) + -0.5f;
    _1875 = (int)(floor(_1871));
    _1876 = (int)(floor(_1872));
    _1877 = (float)((int)(_1875));
    _1878 = (float)((int)(_1876));
    _1881 = _bufferSizeAndInvSize.z;
    _1882 = _bufferSizeAndInvSize.w;
    _1883 = (_1877 + 0.5f) * _1881;
    _1884 = (_1878 + 0.5f) * _1882;
    _1886 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1883, _1884));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1909 = mad(((uint)((uint)(_1886.w)) >> 24), 16777216, mad(((uint)((uint)(_1886.z)) >> 24), 65536, mad(((uint)((uint)(_1886.y)) >> 24), 256, ((uint)((uint)(_1886.x)) >> 24))));
    if (_1780) {
      bool __defer_1910_1928 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1910_1928 = true;
        } else {
          _1939 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1910_1928 = true;
            } else {
              _1939 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1910_1928 = true;
            } else {
              _1939 = 0.0f;
            }
          }
        } else {
          __defer_1910_1928 = true;
        }
      }
      if (__defer_1910_1928) {
        _1930 = _diffViewPosAccurate.x;
        _1931 = _diffViewPosAccurate.y;
        _1932 = _diffViewPosAccurate.z;
        _1934 = _viewDir.x;
        _1935 = _viewDir.y;
        _1936 = _viewDir.z;
        _1939 = dot(float3(_1934, _1935, _1936), float3(_1930, _1931, _1932));
      }
    } else {
      _1939 = 0.0f;
    }
    _1945 = _screenPercentage.x;
    _1946 = _screenPercentage.y;
    _1947 = _1945 * 2.0f;
    _1948 = _1947 * abs(_112 + -0.5f);
    _1949 = _1946 * 2.0f;
    _1950 = _1949 * abs(_113 + -0.5f);
    _1954 = sqrt(dot(float2(_1948, _1950), float2(_1948, _1950)) + 1.0f) * _1853;
    _1971 = _1947 * abs(_1856 + -0.5f);
    _1972 = _1949 * abs(_1857 + -0.5f);
    _1975 = sqrt(dot(float2(_1971, _1972), float2(_1971, _1972)) + 1.0f);
    _1990 = or(_641, ((uint)((int)(_1652) + (int)(-97)) < (uint)2));
    _1992 = _1853 * _1853;
    _1994 = (_1992 * select(_1990, 0.5f, 0.2f)) + 1.0f;
    _1998 = ((uint)((int)(_1652) + (int)(-51)) < (uint)17);
    if (_1998) {
      _2001 = _diffViewPosAccurate.x;
      _2002 = _diffViewPosAccurate.y;
      _2003 = _diffViewPosAccurate.z;
      _2017 = (1000.0f - (saturate((float)((bool)((sqrt(((_2001 * _2001) + (_2002 * _2002)) + (_2003 * _2003)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2017 = 50.0f;
    }
    _2023 = select(_1998, 0.0f, ((_576 * 0.1f) * max(0.0f, (_1853 + -1.0f))));
    _2028 = max(0.0f, (abs(_1954 - (_1975 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1886.x & 16777215)))) * 5.960465e-08f))) - _1939))) - _2023));
    _2029 = max(0.0f, (abs(_1954 - (_1975 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1886.y & 16777215)))) * 5.960465e-08f))) - _1939))) - _2023));
    _2030 = max(0.0f, (abs(_1954 - (_1975 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1886.z & 16777215)))) * 5.960465e-08f))) - _1939))) - _2023));
    _2031 = max(0.0f, (abs(_1954 - (_1975 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1886.w & 16777215)))) * 5.960465e-08f))) - _1939))) - _2023));
    _2032 = _2028 * _2028;
    _2033 = _2029 * _2029;
    _2034 = _2030 * _2030;
    _2035 = _2031 * _2031;
    _2037 = (-1.442695f / ((_1992 * 0.1f) + 1.0f)) * select(_1990, 0.2f, _2017);
    _2050 = select((_2032 > _1994), 0.0f, exp2(_2037 * _2032));
    _2051 = select((_2033 > _1994), 0.0f, exp2(_2033 * _2037));
    _2052 = select((_2034 > _1994), 0.0f, exp2(_2034 * _2037));
    _2053 = select((_2035 > _1994), 0.0f, exp2(_2035 * _2037));
    if (!_1730) {
      _2055 = _1909 & 127;
      _2056 = _1909 & 32512;
      _2057 = _1909 & 8323072;
      _2058 = _1909 & 2130706432;
      _2080 = ((uint)((int)(_2055) + (int)(-51)) < (uint)17);
      _2082 = ((uint)((uint)(_1909)) >> 8) & 127;
      _2084 = ((uint)((int)(_2082) + (int)(-51)) < (uint)17);
      _2086 = ((uint)((uint)(_1909)) >> 16) & 127;
      _2088 = ((uint)((int)(_2086) + (int)(-51)) < (uint)17);
      _2090 = ((uint)((uint)(_1909)) >> 24) & 127;
      _2092 = ((uint)((int)(_2090) + (int)(-51)) < (uint)17);
      _2105 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _2107 = or((_1779 != 0), _2105);
      _2116 = (_1652 == 6);
      _2138 = ((uint)((int)(_1652) + (int)(-105)) < (uint)3);
      _2196 = (_2050 * ((float)((bool)(and(or(_678, and((_2055 != 52), ((_1909 & 126) != 66))), (!or((_2107 ^ or(((_1909 & 128) != 0), _2080)), or((_2116 ^ (_2055 == 6)), or((_2105 ^ _2080), (_2138 ^ or((_2055 == 107), ((uint)((int)(_2055) + (int)(-105)) < (uint)2))))))))))));
      _2197 = (_2051 * ((float)((bool)(and(or(_678, and((_2056 != 13312), ((_1909 & 32256) != 16896))), (!or((_2107 ^ or(((_1909 & 32768) != 0), _2084)), or((_2116 ^ (_2056 == 1536)), or((_2105 ^ _2084), (_2138 ^ or(((_1909 & 32000) == 26880), (_2056 == 27136))))))))))));
      _2198 = (_2052 * ((float)((bool)(and(or(_678, and((_2057 != 3407872), ((_1909 & 8257536) != 4325376))), (!or((_2107 ^ or(((_1909 & 8388608) != 0), _2088)), or((_2116 ^ (_2057 == 393216)), or((_2105 ^ _2088), (_2138 ^ or(((_1909 & 8192000) == 6881280), (_2057 == 6946816))))))))))));
      _2199 = (_2053 * ((float)((bool)(and(or(_678, and((_2058 != 872415232), ((_1909 & 2113929216) != 1107296256))), (!or((_2107 ^ or(((int)_1909 < (int)0), _2092)), or((_2116 ^ (_2058 == 100663296)), or((_2105 ^ _2092), (_2138 ^ or(((_1909 & 2097152000) == 1761607680), (_2058 == 1778384896))))))))))));
      _2200 = ((int)(uint)((int)(or(or((_2058 == 671088640), ((uint)((int)(_2090) + (int)(-12)) < (uint)9)), or(or((_2057 == 2621440), ((uint)((int)(_2086) + (int)(-12)) < (uint)9)), or(or((_2055 == 40), ((uint)((int)(_2055) + (int)(-12)) < (uint)9)), or((_2056 == 10240), ((uint)((int)(_2082) + (int)(-12)) < (uint)9))))))));
    } else {
      _2196 = _2050;
      _2197 = _2051;
      _2198 = _2052;
      _2199 = _2053;
      _2200 = 0;
    }
    _2202 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1883, _1884));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2221 = min(1.0f, ((((float)((uint)((uint)(_2202.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2222 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2223 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2225 = rsqrt(dot(float3(_2221, _2222, _2223), float3(_2221, _2222, _2223)));  // [sem: invLength]
    _2230 = saturate(dot(float3(_734, _735, _736), float3((_2225 * _2221), (_2225 * _2222), (_2225 * _2223))));  // [sem: expr_sat]
    _2245 = min(1.0f, ((((float)((uint)((uint)(_2202.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2246 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2247 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2249 = rsqrt(dot(float3(_2245, _2246, _2247), float3(_2245, _2246, _2247)));  // [sem: invLength]
    _2254 = saturate(dot(float3(_734, _735, _736), float3((_2249 * _2245), (_2249 * _2246), (_2249 * _2247))));  // [sem: expr_sat]
    _2269 = min(1.0f, ((((float)((uint)((uint)(_2202.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2270 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2271 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2273 = rsqrt(dot(float3(_2269, _2270, _2271), float3(_2269, _2270, _2271)));  // [sem: invLength]
    _2278 = saturate(dot(float3(_734, _735, _736), float3((_2273 * _2269), (_2273 * _2270), (_2273 * _2271))));  // [sem: expr_sat]
    _2293 = min(1.0f, ((((float)((uint)((uint)(_2202.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2294 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2295 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2202.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2297 = rsqrt(dot(float3(_2293, _2294, _2295), float3(_2293, _2294, _2295)));  // [sem: invLength]
    _2302 = saturate(dot(float3(_734, _735, _736), float3((_2297 * _2293), (_2297 * _2294), (_2297 * _2295))));  // [sem: expr_sat]
    _2305 = select(or(_1768, or(_1767, _1990)), 0.01f, 1.0f);
    _2322 = _1871 - _1877;
    _2323 = _1872 - _1878;
    _2324 = 1.0f - _2322;
    _2325 = 1.0f - _2323;
    _2330 = (_2324 * _2323) * _2196;
    _2332 = (_2323 * _2322) * _2197;
    _2334 = (_2325 * _2322) * _2198;
    _2336 = (_2325 * _2324) * _2199;
    _2338 = saturate(select(_1730, 1.0f, (pow(_2278, _2305))) * _2330);  // [sem: expr_sat]
    _2339 = saturate(select(_1730, 1.0f, (pow(_2302, _2305))) * _2332);  // [sem: expr_sat]
    _2340 = saturate(select(_1730, 1.0f, (pow(_2254, _2305))) * _2334);  // [sem: expr_sat]
    _2341 = saturate(select(_1730, 1.0f, (pow(_2230, _2305))) * _2336);  // [sem: expr_sat]
    _2344 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2345 = WaveReadLaneFirst(_2344);
    [branch]
    if (!(_2345 == 0)) {
      _2353 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _2355 = (uint)((uint)(_2353)) >> 2;
      if (!(_2353 == 0)) {
        _2363 = max((saturate(dot(float3(_1665, _1666, _1667), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1865);
        _2364 = _2355;
      } else {
        _2363 = _1865;
        _2364 = _2355;
      }
    } else {
      _2363 = _1865;
      _2364 = 0;
    }
    _2366 = _temporalReprojectionParams.w;
    _2368 = _environmentLightingHistory[1].w;
    _2371 = _renderParams.y;
    _2374 = saturate(max(_2363, ((_2368 + _2366) + _2371)));  // [sem: expr_sat]
    _2375 = (uint)((uint)(_1876)) + (uint)(1);
    _2377 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1875, _2375, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2382 = (uint)((uint)(_1875)) + (uint)(1);
    _2383 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2382, _2375, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2388 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2382, _1876, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2393 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1875, _1876, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2398 = dot(float4(_2338, _2339, _2340, _2341), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2407 = saturate(dot(float4(_2338, _2339, _2340, _2341), float4(float(_2377.w), float(_2383.w), float(_2388.w), float(_2393.w))) * (1.0f / max(1.0f, _2398)));
    _2412 = sqrt((_1851 * _1851) + (_1850 * _1850)) * 50.0f;
    if (_1998) {
      _2421 = saturate(1.0f - _2412);  // [sem: expr_sat]
    } else {
      _2421 = (1.0f - (saturate(_2412) * 0.5f));  // [sem: expr_sat]
    }
    _2423 = _bufferSizeAndInvSize.w;
    _2425 = max(1.0f, (_2423 * 2160.0f));
    _2428 = min(31.0f, ((_2421 * 15.0f) * _2425));
    _2429 = (_1652 == 29);
    if (_2429) {
      _2433 = min(2.0f, _2428);
    } else {
      _2433 = _2428;
    }
    _2434 = (_1652 == 24);
    _2435 = select(_2434, 1.0f, _2407);
    _2438 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2443 = saturate(_2438.w);  // [sem: expr_sat]
    _2446 = 1.0f / max(1e-06f, _2398);
    _2448 = _2446 * _2338;
    _2449 = _2446 * _2339;
    _2450 = _2446 * _2340;
    _2451 = _2446 * _2341;
    if (!((_2446 * _2398) == 0.0f)) {
      _2461 = _renderParams.z;
      _2466 = saturate(saturate(max(_2374, (1.0f / ((saturate((_2435 * _2435) * 4.0f) * _2433) + 1.0f))) + _2461));  // [sem: expr_sat]
    } else {
      _2466 = 1.0f;  // [sem: expr_sat]
    }
    _2507 = _exposure4.x;
    _2508 = 1.0f / _2507;
    _2509 = _exposure4.y;
    _2525 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2451 * float(_2393.x)) + ((_2450 * float(_2388.x)) + ((_2448 * float(_2377.x)) + (_2449 * float(_2383.x))))))) * _2509)))));
    _2526 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2451 * float(_2393.y)) + ((_2450 * float(_2388.y)) + ((_2448 * float(_2377.y)) + (_2449 * float(_2383.y))))))) * _2509)))));
    _2527 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2451 * float(_2393.z)) + ((_2450 * float(_2388.z)) + ((_2448 * float(_2377.z)) + (_2449 * float(_2383.z))))))) * _2509)))));
    bool __defer_2465_2557 = false;
    bool __defer_2465_2552 = false;
    if (_2371 == 0.0f) {
      if (_1767) {
        _2558 = _2525;
        _2559 = _2526;
        _2560 = _2527;
        _2561 = _2466;
        __defer_2465_2557 = true;
      } else {
        if (!_1768) {
          _2532 = dot(float3(_2525, _2526, _2527), float3(0.212671f, 0.71516f, 0.072169f));
          _2548 = ((min(_2532, _2438.y) / max(1e-06f, _2532)) * _2443) + saturate(1.0f - _2443);
          _2553 = saturate(((_2443 * 0.5f) * saturate(((_2438.x - _2532) * 2.0f) / max(1e-06f, _2438.x))) + _2466);  // [sem: expr_sat]
          _2554 = (_2548 * _2525);
          _2555 = (_2548 * _2526);
          _2556 = (_2548 * _2527);
        } else {
          _2553 = _2466;  // [sem: expr_sat]
          _2554 = _2525;
          _2555 = _2526;
          _2556 = _2527;
        }
        __defer_2465_2552 = true;
      }
    } else {
      _2553 = _2466;  // [sem: expr_sat]
      _2554 = _2525;
      _2555 = _2526;
      _2556 = _2527;
      __defer_2465_2552 = true;
    }
    if (__defer_2465_2552) {
      if (!_2434) {
        _2558 = _2554;
        _2559 = _2555;
        _2560 = _2556;
        _2561 = _2553;
        __defer_2465_2557 = true;
      } else {
        _2565 = _2554;
        _2566 = _2555;
        _2567 = _2556;
        _2568 = _2553;
        _2569 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2465_2557) {
      _2565 = _2558;
      _2566 = _2559;
      _2567 = _2560;
      _2568 = _2561;
      _2569 = saturate(_2407 + 0.0625f);  // [sem: expr_sat]
    }
    _2576 = (_2568 * (_1665 - _2565)) + _2565;
    _2577 = (_2568 * (_1666 - _2566)) + _2566;
    _2578 = (_2568 * (_1667 - _2567)) + _2567;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2576)), (half)(half(_2577)), (half)(half(_2578)), (half)(half(_2569)));
    _2586 = float(_1763);
    _2587 = float(_1764);
    _2588 = float(_1765);
    if ((_1652 & -5) == 51) {
      _2595 = saturate(((_2587 + _2586) + _2588) * 1.2f);  // [sem: expr_sat]
    } else {
      _2595 = 1.0f;  // [sem: expr_sat]
    }
    _2596 = float(_1761);
    _2602 = (0.7f / min(max(max(max(_2586, _2587), _2588), 0.01f), 0.7f)) * _2595;
    _2612 = (((_2602 * _2586) + -0.04f) * _2596) + 0.04f;
    _2613 = (((_2602 * _2587) + -0.04f) * _2596) + 0.04f;
    _2614 = (((_2602 * _2588) + -0.04f) * _2596) + 0.04f;
    _2615 = select(_1730, 1.0f, ((((float(_1676.y) * _934) + (float(_1669.y) * _933)) + (float(_1685.y) * _935)) + (float(_1694.y) * _936)));
    if (!_1730) {
      _2620 = saturate(1.0f - _1701);  // [sem: expr_sat]
    } else {
      _2620 = 1.0f;  // [sem: expr_sat]
    }
    _2626 = or((_1652 == 98), or((_1652 == 108), (_1766 == 96)));
    if (!_2626) {
      bool __branch_chain_2627;
      if ((uint)((int)(_1652) + (int)(-105)) < (uint)2) {
        _2634 = _188;
        __branch_chain_2627 = true;
      } else {
        if (!((uint)((int)(_1652) + (int)(-11)) < (uint)9)) {
          _2634 = false;
          __branch_chain_2627 = true;
        } else {
          _2677 = 0.0h;
          _2678 = _1652;
          _2679 = 0.0f;
          _2680 = 0.0f;
          _2681 = 0.0f;
          __branch_chain_2627 = false;
        }
      }
      if (__branch_chain_2627) {
        _2636 = or((_1652 == 107), _2634);
        _2639 = select(_2636, 0.0f, _1761);
        if (or(_2636, (!_1724))) {
          bool __defer_2640_2659 = false;
          if (!(_1652 == 33)) {
            if (_1652 == 53) {
              if (!((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2640_2659 = true;
              } else {
                _2677 = _2639;
                _2678 = 51;
                _2679 = 0.0f;
                _2680 = 0.0f;
                _2681 = 0.0f;
              }
            } else {
              if (_1652 == 54) {
                _2677 = _2639;
                _2678 = select(((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2679 = 0.0f;
                _2680 = 0.0f;
                _2681 = 0.0f;
              } else {
                _2677 = _2639;
                _2678 = _1652;
                _2679 = 0.0f;
                _2680 = 0.0f;
                _2681 = 0.0f;
              }
            }
          } else {
            __defer_2640_2659 = true;
          }
          if (__defer_2640_2659) {
            _2662 = (uint)((_1104 * 255.0f) + 0.5f);
            _2664 = ((uint)((uint)(_2662)) >> 5) & 7;
            if (!(_2664 == 0)) {
              _2671 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2664) + (int)(1)))];
              _2672 = _2671.x;
              _2673 = _2671.y;
              _2677 = _2639;
              _2678 = _1652;
              _2679 = min((1.0f - _2673), _2672);
              _2680 = (((float)((uint)((uint)(_2662 & 31)))) * 0.032258064f);
              _2681 = _2672;
            } else {
              _2677 = _2639;
              _2678 = _1652;
              _2679 = 0.0f;
              _2680 = 0.0f;
              _2681 = 0.0f;
            }
          }
        } else {
          _2677 = 0.0h;
          _2678 = 65;
          _2679 = 0.0f;
          _2680 = 0.0f;
          _2681 = 0.0f;
        }
      }
    } else {
      _2677 = 0.0h;
      _2678 = _1652;
      _2679 = 0.0f;
      _2680 = 0.0f;
      _2681 = 0.0f;
    }
    _2682 = float(_1762);
    _2683 = max(0.1f, _2682);
    _2687 = (_1077 * _1077) + (_1075 * _1075);
    _2690 = sqrt(_2687 + (_1076 * _1076)) * 2.0f;
    [branch]
    if (_1762 < 0.099975586h) {
      _2699 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2699 = min(1000.0f, _2690);
    }
    _2702 = _nearFarProj.x;
    _2703 = _2702 / (_2699 + _124);
    _2705 = _projToPrevProj[0].x;
    _2706 = _projToPrevProj[1].x;
    _2707 = _projToPrevProj[3].x;
    _2709 = _projToPrevProj[0].y;
    _2710 = _projToPrevProj[1].y;
    _2711 = _projToPrevProj[3].y;
    _2713 = _projToPrevProj[0].z;
    _2714 = _projToPrevProj[1].z;
    _2715 = _projToPrevProj[3].z;
    _2717 = _projToPrevProj[0].w;
    _2718 = _projToPrevProj[1].w;
    _2719 = _projToPrevProj[3].w;
    _2721 = mad(_2709, _1038, (_2705 * _1036));
    _2725 = mad(_2710, _1038, (_2706 * _1036));
    _2729 = mad(_2711, _1038, (_2707 * _1036));
    _2731 = mad(_2715, _2703, _2729) + _2719;
    _2739 = mad(_2715, _115.x, _2729) + _2719;
    _2740 = (mad(_2713, _115.x, _2721) + _2717) / _2739;
    _2741 = (mad(_2714, _115.x, _2725) + _2718) / _2739;
    _2742 = _2740 - _1036;
    _2743 = _2741 - _1038;
    _2744 = ((mad(_2713, _2703, _2721) + _2717) / _2731) - _2740;
    _2745 = ((mad(_2714, _2703, _2725) + _2718) / _2731) - _2741;
    _2752 = _renderParams.y;
    _2754 = _2678 & -2;
    _2757 = (_2678 == 29);
    _2759 = select(or(_2757, or((_2754 == 24), (_2752 > 0.0f))), 1.0f, _2615);
    _2760 = _2759 * ((((_997.x * _934) + (_990.x * _933)) + (_1007.x * _935)) + (_1017.x * _936));
    _2761 = _2759 * ((((_997.y * _934) + (_990.y * _933)) + (_1007.y * _935)) + (_1017.y * _936));
    _2762 = _2759 * ((((_997.z * _934) + (_990.z * _933)) + (_1007.z * _935)) + (_1017.z * _936));
    _2763 = float(_2677);
    _2765 = _cavityParams.y;
    _2768 = min(max((_2765 + -1.0f), 0.0f), 2.0f);
    _2794 = saturate(saturate(1.0f - (((_2763 * _124) / max(0.001f, _1778)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2768 * 0.075f)) + max(0.02f, _2682)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2763) * 0.75f)));
    if (_2678 == 64) {
      _2803 = ((saturate(_124 * 0.25f) * (_2794 + -0.39990234f)) + 0.39990234f);
    } else {
      _2803 = _2794;
    }
    _2805 = (_2768 * 16.0f) + 16.0f;
    _2811 = select((_2768 > 1.0f), 0.0f, saturate((1.0f / _2805) * (_124 - _2805)));
    if (_2678 == 105) {
      _2822 = 1.0f;
      _2826 = select((_2678 == 65), 0.0f, _2822);
    } else {
      if (!((uint)(_2678 & 24) > (uint)23)) {
        _2822 = select((_2678 == 107), 1.0f, ((_2811 + _2803) - (_2811 * _2803)));
        _2826 = select((_2678 == 65), 0.0f, _2822);
      } else {
        _2826 = 0.0f;
      }
    }
    _2828 = _lightingParams.y;
    _2832 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    _2836 = saturate(1.0f - (select((_2828 == 0.0f), 0.0f, _2826) * _2832)) * saturate(sqrt((_2745 * _2745) + (_2744 * _2744)));
    bool __defer_2825_2847 = false;
    if ((uint)_2678 > (uint)50) {
      if ((uint)_2678 < (uint)68) {
        if (or((_2678 == 52), (_2754 == 66))) {
          __defer_2825_2847 = true;
        } else {
          _2850 = _2683;
        }
      } else {
        _2850 = _2683;
      }
    } else {
      if (_2754 == 66) {
        __defer_2825_2847 = true;
      } else {
        _2850 = _2683;
      }
    }
    if (__defer_2825_2847) {
      _2850 = max(0.9f, _2683);
    }
    _2851 = _2850 * _2850;
    _2852 = _2851 * _2851;
    _2865 = (((_2852 * _2278) - _2278) * _2278) + 1.0f;
    _2866 = (((_2852 * _2302) - _2302) * _2302) + 1.0f;
    _2867 = (((_2852 * _2254) - _2254) * _2254) + 1.0f;
    _2868 = (((_2852 * _2230) - _2230) * _2230) + 1.0f;
    _2885 = select(_2757, 1.0f, saturate((_2852 / (_2865 * _2865)) * _2278));
    _2886 = select(_2757, 1.0f, saturate((_2852 / (_2866 * _2866)) * _2302));
    _2887 = select(_2757, 1.0f, saturate((_2852 / (_2867 * _2867)) * _2254));
    _2888 = select(_2757, 1.0f, saturate((_2852 / (_2868 * _2868)) * _2230));
    _2908 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2382, _2375, 0))).x) * saturate(_2332)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1875, _2375, 0))).x) * saturate(_2330))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2382, _1876, 0))).x) * saturate(_2334))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1875, _1876, 0))).x) * saturate(_2336));
    _2924 = exp2(log2(saturate(max(((1.0f - _2683) * 0.75f), (1.0f - _1778)))) * 0.1f);
    _2926 = (_2683 * _2683) + 1.001f;
    _2942 = select(_2757, 1.0f, saturate((_2425 * _2425) * exp2(((((_2836 * 40.0f) * ((_2924 + _2926) / (_2926 - _2924))) + 1.0f) * 0.5f) * log2(saturate(_2683 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2678)) + (uint)(-12))) < (uint)9), or((_2200 != 0), (_2678 == 40)))) {
      _2956 = ((saturate(_124 * 0.005f) * (_2942 + -1.0f)) + 1.0f);
      _2957 = false;
      _2958 = max(0.25f, _2908);
    } else {
      _2956 = _2942;
      _2957 = true;
      _2958 = _2908;
    }
    _2959 = _1850 - _2742;
    _2960 = _1851 - _2743;
    _2962 = ((uint)((int)((uint)((uint)(_2678)) + (uint)(-51))) < (uint)17);
    if (or(_2962, and(_1800, _2957))) {
      _2975 = (31.0f - (saturate(sqrt((_2960 * _2960) + (_2959 * _2959)) * 200.0f) * 24.0f));
    } else {
      _2975 = 63.0f;
    }
    _2980 = (_2683 * 3.0f) * saturate(1.0f - (_2836 * 20.0f));
    if (_2962) {
      _2984 = max(3.0f, _2980);
    } else {
      _2984 = _2980;
    }
    _2994 = _renderParams.z;
    if (_2994 > 0.0f) {
      _3001 = saturate((_2836 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _3001 = 0.0f;  // [sem: expr_sat]
    }
    _3002 = max(max(saturate(_2374), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2984, ((_2958 * _2956) * _2975)) + 1.0f)))))), _3001);
    _3003 = _2678 & 24;
    _3004 = (_3003 == 24);
    [branch]
    if (_3004) {
      _3011 = _bufferSizeAndInvSize.x;
      _3012 = _bufferSizeAndInvSize.y;
      _3015 = (_3011 * ((_2742 * 0.5f) + _112)) + -0.5f;
      _3016 = (_3012 * (_113 - (_2743 * 0.5f))) + -0.5f;
      _3019 = (int)(floor(_3015));
      _3020 = (int)(floor(_3016));
      _3021 = (float)((int)(_3019));
      _3022 = (float)((int)(_3020));
      _3023 = _3015 - _3021;
      _3024 = _3016 - _3022;
      _3025 = 1.0f - _3023;
      _3026 = 1.0f - _3024;
      _3027 = _3026 * _3025;
      _3028 = _3026 * _3023;
      _3029 = _3025 * _3024;
      _3030 = _3024 * _3023;
      [branch]
      if (_2757) {
        _3033 = _bufferSizeAndInvSize.w;
        _3036 = _bufferSizeAndInvSize.z;
        _3052 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3021 + 0.5f) * _3036), ((_3022 + 0.5f) * _3033)));
        _3059 = mad(_3052.w, 16777216, mad(_3052.z, 65536, mad(_3052.y, 256, _3052.x)));
        _3088 = saturate(((float)((bool)(and(((uint)(_3059 & 24) > (uint)23), ((_3059 & 127) != 24))))) * saturate((_2885 * _2196) * _3029));
        _3089 = saturate(((float)((bool)(and(((uint)(_3059 & 6144) > (uint)5888), ((_3059 & 32512) != 6144))))) * saturate((_2886 * _2197) * _3030));
        _3090 = saturate(((float)((bool)(and(((uint)(_3059 & 1572864) > (uint)1507328), ((_3059 & 8323072) != 1572864))))) * saturate((_2887 * _2198) * _3028));
        _3091 = saturate(((float)((bool)(and(((uint)(_3059 & 402653184) > (uint)385875968), ((_3059 & 2130706432) != 402653184))))) * saturate((_2888 * _2199) * _3027));
        _3115 = max(saturate(min(max(((_1760 / ((_644 * 0.005f) + 1.0f)) + (_2836 * 500.0f)), 0.03125f), 0.5f) + _3002), saturate(1.0f - dot(float4(_3088, _3089, _3090, _3091), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3116 = _3019;
        _3117 = _3020;
        _3118 = _3088;  // [sem: expr_sat]
        _3119 = _3089;  // [sem: expr_sat]
        _3120 = _3090;  // [sem: expr_sat]
        _3121 = _3091;  // [sem: expr_sat]
      } else {
        _3115 = (saturate((sqrt((_2743 * _2743) + (_2742 * _2742)) * 50.0f) + 0.125f) * 0.875f);
        _3116 = _3019;
        _3117 = _3020;
        _3118 = _3029;  // [sem: expr_sat]
        _3119 = _3030;  // [sem: expr_sat]
        _3120 = _3028;  // [sem: expr_sat]
        _3121 = _3027;  // [sem: expr_sat]
      }
    } else {
      _3115 = _3002;
      _3116 = _1875;
      _3117 = _1876;
      _3118 = saturate(_2885 * _2330);  // [sem: expr_sat]
      _3119 = saturate(_2886 * _2332);  // [sem: expr_sat]
      _3120 = saturate(_2887 * _2334);  // [sem: expr_sat]
      _3121 = saturate(_2888 * _2336);  // [sem: expr_sat]
    }
    _3122 = (uint)((uint)(_3117)) + (uint)(1);
    _3124 = __3__36__0__0__g_specularResultPrev.Load(int3(_3116, _3122, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3137 = ((float)((bool)(!(_3004 ^ ((half)(_3124.w) < 0.0h))))) * _3118;
    _3143 = (uint)((uint)(_3116)) + (uint)(1);
    _3144 = __3__36__0__0__g_specularResultPrev.Load(int3(_3143, _3122, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3157 = ((float)((bool)(!(_3004 ^ ((half)(_3144.w) < 0.0h))))) * _3119;
    _3167 = __3__36__0__0__g_specularResultPrev.Load(int3(_3143, _3117, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3180 = ((float)((bool)(!(_3004 ^ ((half)(_3167.w) < 0.0h))))) * _3120;
    _3190 = __3__36__0__0__g_specularResultPrev.Load(int3(_3116, _3117, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3203 = ((float)((bool)(!(_3004 ^ ((half)(_3190.w) < 0.0h))))) * _3121;
    _3221 = -0.0f - min(0.0f, (-0.0f - ((((_3137 * float(_3124.x)) + (_3157 * float(_3144.x))) + (_3180 * float(_3167.x))) + (_3203 * float(_3190.x)))));
    _3222 = -0.0f - min(0.0f, (-0.0f - ((((_3137 * float(_3124.y)) + (_3157 * float(_3144.y))) + (_3180 * float(_3167.y))) + (_3203 * float(_3190.y)))));
    _3223 = -0.0f - min(0.0f, (-0.0f - ((((_3137 * float(_3124.z)) + (_3157 * float(_3144.z))) + (_3180 * float(_3167.z))) + (_3203 * float(_3190.z)))));
    _3232 = max(_3115, select(_2962, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2615) - _2620) * 2.0f))) * 0.25f)));
    if (_2752 == 0.0f) {
      if (and((_2678 != 52), and((_3003 != 24), (_2754 != 66)))) {
        _3241 = dot(float3(_3221, _3222, _3223), float3(0.212671f, 0.71516f, 0.072169f));
        _3242 = dot(float3(_2760, _2761, _2762), float3(0.212671f, 0.71516f, 0.072169f));
        _3244 = 1.0f / max(1e-06f, _3242);
        _3251 = ((min(_3241, _2438.z) / max(1e-09f, _3241)) * _2443) + saturate(1.0f - _2443);
        _3283 = max(max(max(_3232, ((_2443 * 0.5f) * saturate((((_2682 * 1000.0f) * _2836) * ((float(1.0h / ((half)(8.0h - ((half)(_1762 * 7.0h))))) * _2438.z) - _3241)) / max(1e-06f, _2438.z)))), (saturate(((_3241 - _3242) * _2836) * _3244) * 0.875f)), (saturate((_3241 - (_3242 * 4.0f)) * _3244) * 0.25f));
        _3284 = (_3251 * _3221);
        _3285 = (_3251 * _3222);
        _3286 = (_3251 * _3223);
      } else {
        _3283 = _3232;
        _3284 = _3221;
        _3285 = _3222;
        _3286 = _3223;
      }
    } else {
      _3283 = _3232;
      _3284 = _3221;
      _3285 = _3222;
      _3286 = _3223;
    }
    _3289 = _temporalReprojectionParams.w;
    _3291 = _environmentLightingHistory[1].w;
    _3298 = dot(float4(_3137, _3157, _3180, _3203), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3302 = (1.0f / max(((_2832 * 0.000999f) + 1e-06f), _3298)) * (1.0f - saturate(max(min(0.875f, _3283), (_3291 + _3289))));
    _3303 = _3302 * _2509;
    _3310 = saturate(1.0f - (_3302 * _3298));  // [sem: expr_sat]
    _3318 = (_3310 * max(0.001f, _2620)) - (_3302 * min(0.0f, (-0.0f - ((((_3137 * abs(float(_3124.w))) + (_3157 * abs(float(_3144.w)))) + (_3180 * abs(float(_3167.w)))) + (_3203 * abs(float(_3190.w)))))));
    _3328 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3303 * _3284) + (_3310 * _2760)))));
    _3329 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3303 * _3285) + (_3310 * _2761)))));
    _3330 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3303 * _3286) + (_3310 * _2762)))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3328)), (half)(half(_3329)), (half)(half(_3330)), (half)(half(select(_3004, (-0.0f - _3318), _3318))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2958 * 0.984375f) + 0.015625f);
    _3342 = select(_3004, 0.0f, _3318);
    _3347 = float(half(lerp(_3342, 1.0f, _2682)));
    _3348 = (_2754 == 64);
    _3350 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3348)) & _3350) == 0) {
      _3367 = saturate(exp2((_3347 * _3347) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3357 = _cavityParams.z;
      _3367 = select((_3357 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _3369 = _cavityParams.x;
    _3370 = (_3369 == 0.0f);
    _3371 = select(_3370, 1.0f, _3367);
    _3372 = float(_207);
    _3373 = float(_208);
    _3374 = float(_209);
    if (_3348) {
      _3380 = (_3371 * _2612);
      _3381 = (_3371 * _2613);
      _3382 = (_3371 * _2614);
    } else {
      _3380 = _2612;
      _3381 = _2613;
      _3382 = _2614;
    }
    _3384 = _2586 * 0.875f;
    _3385 = _2587 * 0.875f;
    _3386 = _2588 * 0.875f;
    bool __defer_3379_3500 = false;
    if (!(_2678 == 37)) {
      _3388 = (_2678 == 54);
      _3389 = select(_3388, _3384, _3380);
      _3390 = select(_3388, _3385, _3381);
      _3391 = select(_3388, _3386, _3382);
      if (or((_2678 == 52), (_2754 == 66))) {
        _3406 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1649, _1650, _1651), float3(_1080, _1081, _1082)))))), (1.0f - max(0.75f, (_3347 * 2.0f)))), 0.0f);
        _3412 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1778), (1.0f - _3347)), 0.0f);
        _3419 = ((_3412.x - _3406.x) * _1647) + _3406.x;
        _3420 = ((_3412.y - _3406.y) * _1647) + _3406.y;
        _3422 = (_3419 * 0.01f) + _3420;
        _3589 = _3419;
        _3590 = _3420;
        _3591 = _3422;
        _3592 = _3422;
        _3593 = _3422;
      } else {
        if ((uint)((int)((uint)((uint)(_2678)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3373) > 0.99f)) {
            _3430 = -0.0f - _3374;
            _3432 = rsqrt(dot(float3(_3430, 0.0f, _3372), float3(_3430, 0.0f, _3372)));  // [sem: invLength]
            _3436 = (_3432 * _3430);
            _3437 = (_3432 * _3372);
          } else {
            _3436 = 1.0f;
            _3437 = 0.0f;
          }
          _3439 = -0.0f - (_3373 * _3437);
          _3442 = (_3437 * _3372) - (_3436 * _3374);
          _3443 = _3436 * _3373;
          _3445 = rsqrt(dot(float3(_3439, _3442, _3443), float3(_3439, _3442, _3443)));  // [sem: invLength]
          _3450 = _viewPos.x;
          _3451 = _viewPos.y;
          _3452 = _viewPos.z;
          _3453 = _3450 + _1075;
          _3454 = _3451 + _1076;
          _3455 = _3452 + _1077;
          _3460 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3436, 0.0f, _3437), float3(_3453, _3454, _3455)), dot(float3((_3445 * _3439), (_3442 * _3445), (_3445 * _3443)), float3(_3453, _3454, _3455))), 0.0f);
          _3464 = _3460.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3465 = _3460.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3466 = _3460.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3468 = rsqrt(dot(float3(_3464, _3465, _3466), float3(_3464, _3465, _3466)));  // [sem: invLength]
          _3472 = (_3464 * _3468) + _734;
          _3473 = (_3465 * _3468) + _735;
          _3474 = (_3466 * _3468) + _736;
          _3476 = rsqrt(dot(float3(_3472, _3473, _3474), float3(_3472, _3473, _3474)));  // [sem: invLength]
          _3489 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1778), (1.0f - _3347)), 0.0f);
          _3496 = _3489.y + (exp2(log2(saturate(dot(float3(_1770, _1771, _1772), float3((_3472 * _3476), (_3473 * _3476), (_3474 * _3476))))) * 32.0f) * 2.5f);
          _3589 = _3489.x;
          _3590 = _3489.y;
          _3591 = (_3496 + (_3489.x * _3389));
          _3592 = (_3496 + (_3489.x * _3390));
          _3593 = (_3496 + (_3489.x * _3391));
        } else {
          _3501 = _3389;
          _3502 = _3390;
          _3503 = _3391;
          __defer_3379_3500 = true;
        }
      }
    } else {
      _3501 = _3384;
      _3502 = _3385;
      _3503 = _3386;
      __defer_3379_3500 = true;
    }
    if (__defer_3379_3500) {
      bool __defer_3500_3571 = false;
      if (_3348) {
        if (_2678 == 65) {
          _3572 = _3501;
          _3573 = _3502;
          _3574 = _3503;
          __defer_3500_3571 = true;
        } else {
          _3509 = min(0.99f, _1778);
          _3514 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3509, saturate(1.0f - (_3347 * 1.33f))), 0.0f);
          _3519 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3509, saturate(1.0f - (_3347 * 0.47998047f))), 0.0f);
          _3523 = (_3519.x + _3514.x) * 0.5f;
          _3525 = (_3519.y + _3514.y) * 0.5f;
          _3589 = _3523;
          _3590 = _3525;
          _3591 = ((_3523 * _3501) + _3525);
          _3592 = ((_3523 * _3502) + _3525);
          _3593 = ((_3523 * _3503) + _3525);
        }
      } else {
        if (or((_2678 == 33), (_2678 == 53))) {
          _3542 = max(dot(float3(_2586, _2587, _2588), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3546 = sqrt(_2586) - _3542;
          _3547 = sqrt(_2587) - _3542;
          _3548 = sqrt(_2588) - _3542;
          _3555 = saturate(1.0f - (pow(_1778, 4.0f)));  // [sem: expr_sat]
          _3572 = ((((_3546 * _2679) + _3542) + (_3555 * (_3546 * (_2681 - _2679)))) * _2680);
          _3573 = ((((_3547 * _2679) + _3542) + ((_3547 * (_2681 - _2679)) * _3555)) * _2680);
          _3574 = ((((_3548 * _2679) + _3542) + ((_3548 * (_2681 - _2679)) * _3555)) * _2680);
        } else {
          _3572 = _3501;
          _3573 = _3502;
          _3574 = _3503;
        }
        __defer_3500_3571 = true;
      }
      if (__defer_3500_3571) {
        _3579 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1778), (1.0f - _3347)), 0.0f);
        _3589 = _3579.x;
        _3590 = _3579.y;
        _3591 = ((_3579.x * _3572) + _3579.y);
        _3592 = ((_3579.x * _3573) + _3579.y);
        _3593 = ((_3579.x * _3574) + _3579.y);
      }
    }
    _3596 = select(or(_3348, _3004), 1.0f, _3371) * _2508;
    _3603 = _2576 * _2508;
    _3604 = _2577 * _2508;
    _3605 = _2578 * _2508;
    bool __defer_3588_3863 = false;
    if (or(_1998, _1730)) {
      _3864 = _1761;
      _3865 = _1762;
      _3866 = _1763;
      _3867 = _1764;
      _3868 = _1765;
      _3869 = _3342;
      __defer_3588_3863 = true;
    } else {
      if (!or((_1652 == 6), or((_1766 == 106), or(((uint)((int)(_1652) + (int)(-27)) < (uint)2), or((_1652 == 105), (_1652 == 26)))))) {
        if (!(_1652 == 7)) {
          _3626 = exp2(log2(_3342) * (saturate(_124 * 0.03125f) + 1.0f));
          _3628 = _viewPos.x;
          _3629 = _viewPos.y;
          _3630 = _viewPos.z;
          _3636 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_3620;
          if (or((_1652 == 15), or((_1766 == 12), ((_1652 & -4) == 16)))) {
            _3655 = false;
            _3656 = true;
            __branch_chain_3620 = true;
          } else {
            if (!((uint)_1652 > (uint)10)) {
              _3655 = true;
              _3656 = false;
              __branch_chain_3620 = true;
            } else {
              if ((uint)_1652 < (uint)20) {
                _3655 = false;
                _3656 = false;
                __branch_chain_3620 = true;
              } else {
                if (!(_1652 == 97)) {
                  _3655 = (_1652 != 107);
                  _3656 = false;
                  __branch_chain_3620 = true;
                } else {
                  _3853 = _2596;
                  _3854 = _2682;
                  _3855 = _2586;
                  _3856 = _2587;
                  _3857 = _2588;
                  __branch_chain_3620 = false;
                }
              }
            }
          }
          if (__branch_chain_3620) {
            if (_3636.w < 1.0f) {
              _3660 = _weatherCheckFlag;
              if ((_3660 & 5) == 5) {
                if (_3636.y < 1.0f) {
                  _3666 = (_1652 == 36);
                  if (!_3666) {
                    _3669 = _climateTextureSize.x;
                    _3670 = _climateTextureSize.y;
                    _3676 = _climateTextureOnePixelMeter.x;
                    _3677 = _climateTextureOnePixelMeter.y;
                    _3688 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3669) >> 1))) + ((_3628 + _1075) / _3676)) / ((float)((int)(_3669)))), (1.0f - ((((float)((int)((int)(_3670) >> 1))) + ((_3630 + _1077) / _3677)) / ((float)((int)(_3670)))))), 0.0f);
                    _3694 = _3688.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3695 = _3688.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3696 = _3688.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3697 = _3688.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3694 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3695 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3696 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3697 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3699 = _paramGlobalSand.x;
                  _3701 = _paramGlobalSand.y;
                  _3704 = 1.0f - saturate(((_3629 + _1076) - _3699) / _3701);
                  if (!(_3704 <= 0.0f)) {
                    _3707 = saturate(_3626);  // [sem: _3626_sat]
                    _3720 = ((_3695 * 0.33951f) + (_3694 * 0.61312f)) + (_3696 * 0.04737f);
                    _3721 = ((_3695 * 0.91636f) + (_3694 * 0.0702f)) + (_3696 * 0.01345f);
                    _3722 = ((_3695 * 0.10958f) + (_3694 * 0.02062f)) + (_3696 * 0.8698f);
                    _3727 = select(_3656, 1.0f, ((float)((bool)(saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3729 = _enableSandAO;
                    bool __defer_3706_3762 = false;
                    if (_3729 == 1) {
                      _3732 = 1.0f - _3636.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3666) {
                        _3763 = ((((_3732 * 10.0f) * _3697) * _3704) * _3707);
                        __defer_3706_3762 = true;
                      } else {
                        _3743 = saturate(_3697 + -0.5f);  // [sem: expr_sat]
                        _3766 = _3720;
                        _3767 = _3721;
                        _3768 = _3722;
                        _3769 = ((((_3743 * 2.0f) * max((_3727 * _3636.x), min((_3707 * ((_3636.x * 7.0f) + 3.0f)), (_3743 * 40.0f)))) + (((_3732 * 10.0f) * _3707) * saturate((0.5f - _3697) * 2.0f))) * _3704);
                      }
                    } else {
                      _3761 = ((_3704 * _3697) * _3636.x) * _3727;
                      if (_3666) {
                        _3763 = _3761;
                        __defer_3706_3762 = true;
                      } else {
                        _3766 = _3720;
                        _3767 = _3721;
                        _3768 = _3722;
                        _3769 = _3761;  // [sem: _3763_sat]
                      }
                    }
                    if (__defer_3706_3762) {
                      _3766 = _3720;
                      _3767 = _3721;
                      _3768 = _3722;
                      _3769 = saturate(_3763);  // [sem: _3763_sat]
                    }
                  } else {
                    _3766 = 0.0f;
                    _3767 = 0.0f;
                    _3768 = 0.0f;
                    _3769 = 0.0f;  // [sem: _3763_sat]
                  }
                  _3773 = ((1.0f - _3636.w) * (1.0f - _3636.y)) * _3769;
                  _3774 = (_3773 > 0.0001f);
                  if (_3774) {
                    if (_3656) {
                      _3777 = saturate(_3773);  // [sem: _3773_sat]
                      _3804 = (((sqrt(_3766 * _2586) - _2586) * _3777) + _2586);
                      _3805 = (((sqrt(_3767 * _2587) - _2587) * _3777) + _2587);
                      _3806 = (((sqrt(_3768 * _2588) - _2588) * _3777) + _2588);
                    } else {
                      _3804 = ((_3773 * (_3766 - _2586)) + _2586);
                      _3805 = ((_3773 * (_3767 - _2587)) + _2587);
                      _3806 = ((_3773 * (_3768 - _2588)) + _2588);
                    }
                  } else {
                    _3804 = _2586;
                    _3805 = _2587;
                    _3806 = _2588;
                  }
                  if (and(_3666, _3774)) {
                    if (_3656) {
                      _3821 = (((sqrt(_2682 * 0.25f) - _2682) * saturate(_3773)) + _2682);
                      _3822 = _3804;
                      _3823 = _3805;
                      _3824 = _3806;
                    } else {
                      _3821 = ((_3773 * (0.25f - _2682)) + _2682);
                      _3822 = _3804;
                      _3823 = _3805;
                      _3824 = _3806;
                    }
                  } else {
                    _3821 = _2682;
                    _3822 = _3804;
                    _3823 = _3805;
                    _3824 = _3806;
                  }
                } else {
                  _3821 = _2682;
                  _3822 = _2586;
                  _3823 = _2587;
                  _3824 = _2588;
                }
                _3825 = saturate(_3822);  // [sem: _3822_sat]
                _3826 = saturate(_3823);  // [sem: _3823_sat]
                _3827 = saturate(_3824);  // [sem: _3824_sat]
                _3832 = (_3821 * (1.0f - _3626)) + _3626;
                _3835 = ((_3821 - _3832) * _3636.y) + _3832;
                _3842 = (((_3626 * _3626) * _3636.z) * ((float)((bool)(_3655)))) * saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f)));
                _3843 = _3842 * -0.5f;
                _3853 = (_2596 - (_3626 * _2596));
                _3854 = (_3835 - (_3842 * _3835));
                _3855 = ((_3843 * _3825) + _3825);
                _3856 = ((_3843 * _3826) + _3826);
                _3857 = ((_3843 * _3827) + _3827);
              } else {
                _3853 = _2596;
                _3854 = _2682;
                _3855 = _2586;
                _3856 = _2587;
                _3857 = _2588;
              }
            } else {
              _3853 = _2596;
              _3854 = _2682;
              _3855 = _2586;
              _3856 = _2587;
              _3857 = _2588;
            }
          }
          _3864 = (half)(half(_3853));
          _3865 = (half)(half(_3854));
          _3866 = (half)(half(_3855));
          _3867 = (half)(half(_3856));
          _3868 = (half)(half(_3857));
          _3869 = _3626;
        } else {
          _3864 = _1761;
          _3865 = _1762;
          _3866 = _1763;
          _3867 = _1764;
          _3868 = _1765;
          _3869 = _3342;
        }
        __defer_3588_3863 = true;
      } else {
        _3875 = _3342;
        _3876 = _1763;
        _3877 = _1764;
        _3878 = _1765;
        _3879 = _1762;
        _3880 = _1761;
        _3881 = _3603;
        _3882 = _3604;
        _3883 = _3605;
        _3884 = 0.0f;
        _3885 = 0.0f;
        _3886 = 0.0f;
      }
    }
    if (__defer_3588_3863) {
      if (_1769) {
        _3875 = _3869;
        _3876 = _3866;
        _3877 = _3867;
        _3878 = _3868;
        _3879 = _3865;
        _3880 = _3864;
        _3881 = 0.0f;
        _3882 = 0.0f;
        _3883 = 0.0f;
        _3884 = (_3603 * _1656);
        _3885 = (_3604 * _1657);
        _3886 = (_3605 * _1658);
      } else {
        _3875 = _3869;
        _3876 = _3866;
        _3877 = _3867;
        _3878 = _3868;
        _3879 = _3865;
        _3880 = _3864;
        _3881 = _3603;
        _3882 = _3604;
        _3883 = _3605;
        _3884 = 0.0f;
        _3885 = 0.0f;
        _3886 = 0.0f;
      }
    }
    _3888 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3893 = float(_3888.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3894 = float(_3888.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3895 = float(_3888.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1730) {
      _3899 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3915 = min(1.0f, ((((float)((uint)((uint)(_3899.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3916 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3899.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3917 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3899.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3919 = rsqrt(dot(float3(_3915, _3916, _3917), float3(_3915, _3916, _3917)));  // [sem: invLength]
      _3927 = (half)(half(_3919 * _3915));
      _3928 = (half)(half(_3919 * _3916));
      _3929 = (half)(half(_3919 * _3917));
    } else {
      _3927 = _524;
      _3928 = _525;
      _3929 = _526;
    }
    _3931 = _sunDirection.y;
    _3932 = (_3931 > 0.0f);
    bool __branch_chain_3926;
    if (_3932) {
      __branch_chain_3926 = true;
    } else {
      _3935 = _moonDirection.y;
      if (_3931 > _3935) {
        __branch_chain_3926 = true;
      } else {
        __branch_chain_3926 = false;
      }
    }
    if (__branch_chain_3926) {
      _3938 = _sunDirection.x;
      _3939 = _sunDirection.z;
      _3944 = _3938;
      _3945 = _3931;
      _3946 = _3939;
    } else {
      _3941 = _moonDirection.x;
      _3942 = _moonDirection.z;
      _3944 = _3941;
      _3945 = _3935;
      _3946 = _3942;
    }
    bool __defer_3943_3951 = false;
    if (_3932) {
      __defer_3943_3951 = true;
    } else {
      _3949 = _moonDirection.y;
      if (_3931 > _3949) {
        __defer_3943_3951 = true;
      } else {
        _3987 = _precomputedAmbient7.w;
        _3989 = _underwaterLightExtinction;
        if (!(_3989 == 0.0f)) {
          _3993 = _atmosphereSeaBaseline;
          _3995 = _viewPos.y;
          _3996 = _underwaterExtinctionStartDepth;
          _3999 = _underwaterExtinctionEndDepth;
          _4004 = saturate(((_3993 - _3996) - _3995) / (_3999 - _3996));  // [sem: expr_sat]
        } else {
          _4004 = 0.0f;  // [sem: expr_sat]
        }
        _4006 = _underwatertExtinctionScale.x;
        _4011 = _exposure0.x;
        _4013 = _inverseExposureBoostMax;
        _4019 = _moonDirection.x;
        _4020 = _moonDirection.z;
        _4021 = _sunDirection.x;
        _4022 = _sunDirection.z;
        _4028 = ((exp2(((-0.0f - ((_3989 * _4004) * _4006)) / min(_4013, max(1.0f, _4011))) * 1.442695f) * _3987) * (0.5f - (dot(float3(_4021, _3931, _4022), float3(_4019, _3949, _4020)) * 0.5f)));
      }
    }
    if (__defer_3943_3951) {
      _3953 = _precomputedAmbient7.y;
      _3955 = _underwaterLightExtinction;
      if (!(_3955 == 0.0f)) {
        _3959 = _atmosphereSeaBaseline;
        _3961 = _viewPos.y;
        _3962 = _underwaterExtinctionStartDepth;
        _3965 = _underwaterExtinctionEndDepth;
        _3970 = saturate(((_3959 - _3962) - _3961) / (_3965 - _3962));  // [sem: expr_sat]
      } else {
        _3970 = 0.0f;  // [sem: expr_sat]
      }
      _3972 = _underwatertExtinctionScale.x;
      _3977 = _exposure0.x;
      _3979 = _inverseExposureBoostMax;
      _4028 = (exp2(((-0.0f - ((_3955 * _3970) * _3972)) / min(_3979, max(1.0f, _3977))) * 1.442695f) * _3953);
    }
    _4030 = _earthRadius;
    _4032 = _viewPos.x;
    _4033 = _viewPos.y;
    _4034 = _viewPos.z;
    _4035 = _4032 + _1075;
    _4036 = _4033 + _1076;
    _4037 = _4036 + _4030;
    _4038 = _4034 + _1077;
    _4044 = sqrt(((_4035 * _4035) + (_4037 * _4037)) + (_4038 * _4038));
    _4049 = dot(float3((_4035 / _4044), (_4037 / _4044), (_4038 / _4044)), float3(_3944, _3945, _3946));
    _4051 = _atmosphereThickness;
    _4055 = min(max(((_4044 - _4030) / _4051), 16.0f), (_4051 + -16.0f));
    _4063 = max(_4055, 0.0f);
    _4070 = (-0.0f - sqrt((_4063 + (_4030 * 2.0f)) * _4063)) / (_4063 + _4030);
    if (_4049 > _4070) {
      _4093 = ((exp2(log2(saturate((_4049 - _4070) / (1.0f - _4070))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4093 = ((exp2(log2(saturate((_4070 - _4049) / (_4070 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4098 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4055 + -16.0f) / (_4051 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4093), 0.0f);
    _4102 = _rayleighScatteringColor;
    _4115 = _mieAerosolDensity;
    _4116 = _mieAerosolAbsorption;
    _4120 = ((_4098.y * 2e-05f) * _4115) * (_4116 + 1.0f);
    _4122 = _ozoneRatio;
    _4138 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4102)) >> 16) & 255)))) * 1.9607843e-07f) + (_4122 * 2.0556001e-06f)) * _4098.x) + _4120) * -1.442695f);
    _4139 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4102)) >> 8) & 255)))) * 1.9607843e-07f) + (_4122 * 4.9788005e-06f)) * _4098.x) + _4120) * -1.442695f);
    _4140 = exp2(((((_4122 * 2.1360002e-07f) + (((float)((uint)((uint)(_4102 & 255)))) * 1.9607843e-07f)) * _4098.x) + _4120) * -1.442695f);
    _4156 = sqrt(_2687);
    _4158 = _cloudAltitude;
    _4164 = (_4158 - (max(((_4156 * _4156) + -400000.0f), 0.0f) * 1e-06f)) - _4033;
    _4172 = _cloudThickness;
    _4176 = (_4172 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3945 > 0.0f))) - (int)((int)(uint)((int)(_3945 < 0.0f)))))) * 0.5f))) + _4164;
    if (_1076 < _4164) {
      _4179 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3944, _3945, _3946));
      _4185 = select((abs(_4179) < 1e-08f), 1e+08f, ((_4176 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1075, _1076, _1077))) / _4179));
      _4191 = ((_4185 * _3944) + _1075);
      _4192 = _4176;
      _4193 = ((_4185 * _3946) + _1077);
    } else {
      _4191 = _1075;
      _4192 = _1076;
      _4193 = _1077;
    }
    _4204 = _cloudScatteringCoefficient;
    _4205 = _distanceScale;
    _4213 = saturate(abs(_3945) * 4.0f);  // [sem: expr_sat]
    _4215 = (_4213 * _4213) * exp2(((_4205 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4191 * 5e-05f) + 0.5f), ((_4192 - _4164) / _4172), ((_4193 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4204 / _4205));
    _4222 = ((1.0f - _4215) * saturate(((_1076 - _4172) - _4164) * 0.1f)) + _4215;
    _4223 = _4222 * (((_4139 * 0.33951f) + (_4138 * 0.61312f)) + (_4140 * 0.04737f));
    _4224 = _4222 * (((_4139 * 0.91636f) + (_4138 * 0.0702f)) + (_4140 * 0.01345f));
    _4225 = _4222 * (((_4139 * 0.10958f) + (_4138 * 0.02062f)) + (_4140 * 0.8698f));
    _4242 = _lightingParams.x;
    _4244 = _renderParams2.w;
    _4245 = float(_3876);
    _4246 = float(_3877);
    _4247 = float(_3878);
    if (!_2626) {
      _4253 = and(_188, ((uint)((int)(_1652) + (int)(-105)) < (uint)2));
    } else {
      _4253 = true;
    }
    _4255 = float(max(0.010002136h, _3879));
    _4256 = float(_3880);
    _4259 = (_1652 == 107);
    _4262 = or(_1724, or(((uint)((int)(_1652) + (int)(-11)) < (uint)9), or(_4259, _4253)));
    if (or((_1766 == 26), or((_1652 == 105), (_1652 == 28)))) {
      _4273 = true;
      _4275 = _4273;
      _4276 = _4259;
    } else {
      _4270 = (_1652 == 106);
      if (!(_1652 == 19)) {
        _4273 = _4270;
        _4275 = _4273;
        _4276 = _4259;
      } else {
        _4275 = _4270;
        _4276 = true;
      }
    }
    _4283 = float(_3927);
    _4284 = float(_3928);
    _4285 = float(_3929);
    _4287 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1652 == 97) {
      _4299 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4287.x)) >> 2)))) * 0.015873017f);
      _4300 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4287.x) & 2)))) >> 1) + (int)(97));
      _4301 = 0.0f;
      _4302 = 0.0f;
      _4303 = 0.0f;
      _4304 = 0.0f;
    } else {
      _4299 = select(_4262, _4256, 0.0f);
      _4300 = _1652;
      _4301 = _1150;
      _4302 = _1151;
      _4303 = _1152;
      _4304 = _1153;
    }
    _4307 = (_4300 == 40);
    _4311 = float(saturate(_208));
    _4312 = _4311 * _4311;
    _4313 = _4312 * _4312;
    _4314 = _4313 * _4313;
    _4316 = _bufferSizeAndInvSize.z;
    _4317 = _bufferSizeAndInvSize.w;
    _4325 = ((_4314 * _4314) * select(or(or(_2429, or(_4275, _4276)), _4307), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4316 * _107), (_4317 * _108)), 0.0f))).y);
    _4330 = _4283 - (_4325 * _4283);
    _4331 = (_4325 * (1.0f - _4284)) + _4284;
    _4332 = _4285 - (_4325 * _4285);
    _4334 = rsqrt(dot(float3(_4330, _4331, _4332), float3(_4330, _4331, _4332)));  // [sem: invLength]
    _4335 = _4330 * _4334;
    _4336 = _4331 * _4334;
    _4337 = _4332 * _4334;
    _4338 = (_4300 == 37);
    if (!_4338) {
      _4342 = select(or(_4262, (_4300 == 54)), 0.0f, _4256);
      if ((_4300 & -5) == 51) {
        _4351 = _4342;
        _4352 = saturate(((_4246 + _4245) + _4247) * 1.2f);  // [sem: expr_sat]
      } else {
        _4351 = _4342;
        _4352 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4351 = 0.0f;
      _4352 = 1.0f;  // [sem: expr_sat]
    }
    _4358 = (0.7f / min(max(max(max(_4245, _4246), _4247), 0.01f), 0.7f)) * _4352;
    _4368 = (((_4358 * _4245) + -0.04f) * _4351) + 0.04f;
    _4369 = (((_4358 * _4246) + -0.04f) * _4351) + 0.04f;
    _4370 = (((_4358 * _4247) + -0.04f) * _4351) + 0.04f;
    _4371 = float(_3879);
    _4372 = _4300 & -2;
    _4373 = (_4372 == 64);
    _4376 = ((((int)(uint)(_4373)) & _3350) == 0);
    if (_4376) {
      _4389 = saturate(exp2((_4371 * _4371) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4379 = _cavityParams.z;
      _4389 = select((_4379 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _4390 = select(_3370, 1.0f, _4389);
    if (_4373) {
      _4396 = (_4390 * _4368);
      _4397 = (_4390 * _4369);
      _4398 = (_4390 * _4370);
    } else {
      _4396 = _4368;
      _4397 = _4369;
      _4398 = _4370;
    }
    _4399 = _4255 * _4255;
    _4400 = _4399 * _4399;
    _4402 = ((uint)((int)(_4300) + (int)(-97)) < (uint)2);
    _4404 = select(_4402, 0.5f, (_4255 * 0.60009766f));
    _4405 = _4404 * _4404;
    _4406 = _4405 * _4405;
    _4407 = (_4300 == 108);
    bool __defer_4395_4423 = false;
    if (!or((_4300 == 98), or(_4407, (_4372 == 96)))) {
      if ((uint)((int)(_4300) + (int)(-105)) < (uint)2) {
        _4424 = _188;
        __defer_4395_4423 = true;
      } else {
        if ((uint)_4300 > (uint)11) {
          if (!or(((uint)_4300 < (uint)21), (_4300 == 107))) {
            _4424 = false;
            __defer_4395_4423 = true;
          } else {
            _4427 = false;
            _4428 = true;
          }
        } else {
          if (!(_4300 == 6)) {
            _4424 = false;
            __defer_4395_4423 = true;
          } else {
            _4427 = false;
            _4428 = true;
          }
        }
      }
    } else {
      _4424 = true;
      __defer_4395_4423 = true;
    }
    if (__defer_4395_4423) {
      _4427 = _4424;
      _4428 = (_4300 == 7);
    }
    _4433 = exp2(log2(float(_3888.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4426;
    if (_3932) {
      __branch_chain_4426 = true;
    } else {
      _4436 = _moonDirection.y;
      if (_3931 > _4436) {
        __branch_chain_4426 = true;
      } else {
        __branch_chain_4426 = false;
      }
    }
    if (__branch_chain_4426) {
      _4439 = _sunDirection.x;
      _4440 = _sunDirection.z;
      _4445 = _4439;
      _4446 = _3931;
      _4447 = _4440;
    } else {
      _4442 = _moonDirection.x;
      _4443 = _moonDirection.z;
      _4445 = _4442;
      _4446 = _4436;
      _4447 = _4443;
    }
    _4448 = _4242 * _4028;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4223/_4224/_4225 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4449 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4223 * _4448) : ((((_4223 * 0.61312f) + (_4224 * 0.33951f)) + (_4225 * 0.04737f)) * _4448);
    _4450 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4224 * _4448) : ((((_4223 * 0.0702f) + (_4224 * 0.91636f)) + (_4225 * 0.01345f)) * _4448);
    _4451 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4225 * _4448) : ((((_4223 * 0.02062f) + (_4224 * 0.10958f)) + (_4225 * 0.8698f)) * _4448);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4452 = _4445 - _1080;
    _4453 = _4446 - _1081;
    _4454 = _4447 - _1082;
    _4456 = rsqrt(dot(float3(_4452, _4453, _4454), float3(_4452, _4453, _4454)));  // [sem: invLength]
    _4457 = _4456 * _4452;
    _4458 = _4456 * _4453;
    _4459 = _4456 * _4454;
    _4460 = dot(float3(float(select(_1724, _207, _3927)), float(select(_1724, _208, _3928)), float(select(_1724, _209, _3929))), float3(_4445, _4446, _4447));
    _4461 = dot(float3(_4335, _4336, _4337), float3(_4445, _4446, _4447));
    _4463 = saturate(dot(float3(_4335, _4336, _4337), float3(_1770, _1771, _1772)));  // [sem: expr_sat]
    _4465 = saturate(dot(float3(_4335, _4336, _4337), float3(_4457, _4458, _4459)));  // [sem: expr_sat]
    _4466 = dot(float3(_1770, _1771, _1772), float3(_4457, _4458, _4459));
    _4468 = saturate(dot(float3(_4445, _4446, _4447), float3(_4457, _4458, _4459)));  // [sem: expr_sat]
    _4469 = (_4372 == 66);
    _4470 = (_4300 == 52);
    _4471 = or(_4470, _4469);
    bool __defer_4444_4795 = false;
    if (_4471) {
      _4473 = max(0.05f, _4255);
      _4475 = _bevelParams.y;
      if (_4470) {
        _4479 = _globalLightParams.z;
        _4483 = _globalLightParams.w;
        _4488 = (((asfloat(_4479) * _4255) + _4475) + (asfloat(_4483) * float(_279)));
      } else {
        _4488 = _4475;
      }
      _4502 = _2690 + 1.0f;
      _4506 = (_1647 * 7.0f) + 1.0f;
      _4511 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1651 * _3373) - (_1650 * _3374)), ((_1649 * _3374) - (_1651 * _3372)), ((_1650 * _3372) - (_1649 * _3373)))) * 2.0f) / _4502) * _4506), (((dot(float3(_1075, _1076, _1077), float3(_1649, _1650, _1651)) * 0.5f) / _4502) * _4506)), 0.0f);
      _4518 = saturate((_4255 * 2.0f) + (_1647 * 0.5f));  // [sem: expr_sat]
      _4519 = _4511.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4520 = _4511.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4521 = _4511.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4532 = dot(float3(_1649, _1650, _1651), float3(_4445, _4446, _4447));
      _4533 = dot(float3(_1649, _1650, _1651), float3(_1770, _1771, _1772));
      _4539 = cos(abs(asin(_4533) - asin(_4532)) * 0.5f);
      _4543 = _4445 - (_4532 * _1649);
      _4544 = _4446 - (_4532 * _1650);
      _4545 = _4447 - (_4532 * _1651);
      _4549 = _1770 - (_4533 * _1649);
      _4550 = _1771 - (_4533 * _1650);
      _4551 = _1772 - (_4533 * _1651);
      _4558 = rsqrt((dot(float3(_4549, _4550, _4551), float3(_4549, _4550, _4551)) * dot(float3(_4543, _4544, _4545), float3(_4543, _4544, _4545))) + 0.0001f) * dot(float3(_4543, _4544, _4545), float3(_4549, _4550, _4551));
      _4562 = sqrt(saturate((_4558 * 0.5f) + 0.5f));
      _4567 = _debugNormal.x;
      _4569 = _debugNormal.y;
      _4571 = _4473 * _4473;
      _4573 = _globalLightParams.y;
      _4578 = _variableRateShadingParams.z;
      _4580 = saturate(_4578 * _4571);  // [sem: expr_sat]
      _4581 = _variableRateShadingParams.w;
      _4583 = saturate(_4581 * _4571);  // [sem: expr_sat]
      _4584 = _4473 * 0.4f;
      _4585 = log2(_4245);
      _4586 = log2(_4246);
      _4587 = log2(_4247);
      _4591 = _4533 + _4532;
      _4592 = _4591 - (_4567 * _4488);
      _4593 = _4562 * 1.4142135f;
      _4594 = saturate(asfloat(_4573) * _4571) * _4593;
      _4596 = (_4592 * _4592) * -0.5f;
      _4602 = exp2((_4596 / (_4594 * _4594)) * 1.442695f) / (_4594 * 2.5066283f);
      _4608 = 1.0f - sqrt(saturate((dot(float3(_1770, _1771, _1772), float3(_4445, _4446, _4447)) * 0.5f) + 0.5f));
      _4609 = _4608 * _4608;
      _4615 = (_4562 * 0.25f) * (((_4609 * _4609) * (_4608 * 0.9534794f)) + 0.046520565f);
      if (_4300 == 66) {
        _4618 = (_4584 * _4584) * _4593;
        _4630 = (((exp2((_4596 / (_4618 * _4618)) * 1.442695f) / (_4618 * 2.5066283f)) + _4602) * _4615);
      } else {
        _4630 = (_4615 * _4602);
      }
      _4634 = _4591 - _4488;
      _4643 = 1.0f / ((1.19f / _4539) + (_4539 * 0.36f));
      _4648 = ((_4643 * (0.6f - (_4558 * 0.8f))) + 1.0f) * _4562;
      _4654 = 1.0f - (sqrt(saturate(1.0f - (_4648 * _4648))) * _4539);
      _4655 = _4654 * _4654;
      _4659 = 0.9534794f - ((_4655 * _4655) * (_4654 * 0.9534794f));
      _4660 = _4643 * _4648;
      _4665 = (sqrt(1.0f - (_4660 * _4660)) * 0.5f) / _4539;
      _4677 = ((_4659 * _4659) * (exp2((((_4634 * _4634) * -0.5f) / (_4580 * _4580)) * 1.442695f) / (_4580 * 2.5066283f))) * exp2(-5.741926f - (_4558 * 5.265837f));
      _4681 = _4591 - (_4569 * _4488);
      _4691 = 1.0f - (_4539 * 0.5f);
      _4692 = _4691 * _4691;
      _4696 = (_4692 * _4692) * (0.9534794f - (_4539 * 0.4767397f));
      _4698 = 0.9534794f - _4696;
      _4699 = 0.8f / _4539;
      _4715 = (((_4698 * _4698) * (_4696 + 0.046520565f)) * (exp2((((_4681 * _4681) * -0.5f) / (_4583 * _4583)) * 1.442695f) / (_4583 * 2.5066283f))) * exp2((_4558 * 24.525816f) + -24.208424f);
      _4722 = saturate(_4461);  // [sem: _4461_sat]
      _4732 = -0.0f - _4722;
      _4743 = saturate((_4461 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4748 = max(0.001f, dot(float3(_4245, _4246, _4247), float3(0.3f, 0.59f, 0.11f)));
      _4767 = ((((1.0f - abs(_4461)) - _4743) * 0.33f) + _4743) * 0.07957747f;
      _4769 = (exp2(log2(_4245 / _4748) * (1.0f - _3893)) * _4767) * sqrt(_4245);
      _4771 = (exp2(log2(_4246 / _4748) * (1.0f - _3894)) * _4767) * sqrt(_4246);
      _4773 = (exp2(log2(_4247 / _4748) * (1.0f - _3895)) * _4767) * sqrt(_4247);
      _4780 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4715 * exp2(log2(exp2(_4585)) * _4699)) + (_4677 * exp2(_4665 * _4585))) * _4732)))));
      _4781 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4715 * exp2(log2(exp2(_4586)) * _4699)) + (_4677 * exp2(_4665 * _4586))) * _4732)))));
      _4782 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4715 * exp2(log2(exp2(_4587)) * _4699)) + (_4677 * exp2(_4665 * _4587))) * _4732)))));
      _4792 = -0.0f - min(0.0f, ((_3893 * 0.31830987f) * min(0.0f, (-0.0f - ((_4630 * (lerp(_4519, 1.0f, _4518))) * _4722)))));
      _4793 = -0.0f - min(0.0f, ((_3894 * 0.31830987f) * min(0.0f, (-0.0f - ((_4630 * (lerp(_4520, 1.0f, _4518))) * _4722)))));
      _4794 = -0.0f - min(0.0f, ((_3895 * 0.31830987f) * min(0.0f, (-0.0f - ((_4630 * (lerp(_4521, 1.0f, _4518))) * _4722)))));
      if (!_4469) {
        _4796 = _4780;
        _4797 = _4781;
        _4798 = _4782;
        _4799 = _4792;
        _4800 = _4793;
        _4801 = _4794;
        _4802 = _4769;
        _4803 = _4771;
        _4804 = _4773;
        __defer_4444_4795 = true;
      } else {
        _5260 = _4466;
        _5261 = _4465;
        _5262 = _4780;
        _5263 = _4781;
        _5264 = _4782;
        _5265 = _4792;
        _5266 = _4793;
        _5267 = _4794;
        _5268 = _4769;
        _5269 = _4771;
        _5270 = _4773;
      }
    } else {
      _4796 = 0.0f;
      _4797 = 0.0f;
      _4798 = 0.0f;
      _4799 = 0.0f;
      _4800 = 0.0f;
      _4801 = 0.0f;
      _4802 = 0.0f;
      _4803 = 0.0f;
      _4804 = 0.0f;
      __defer_4444_4795 = true;
    }
    if (__defer_4444_4795) {
      if (!_4470) {
        _4806 = (_4300 == 33);
        _4807 = (_4300 == 53);
        _4808 = or(_4806, _4807);
        bool __defer_4805_4975 = false;
        if (_4808) {
          _4815 = _effectiveMetallicForVelvet;
          _4823 = (saturate(_4460) * 0.31830987f) * (((saturate(1.0f - _4815) + -1.0f) * _4304) + 1.0f);
          _4829 = max(dot(float3(_4245, _4246, _4247), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4830 = sqrt(_4245);
          _4831 = sqrt(_4246);
          _4832 = sqrt(_4247);
          _4833 = _4830 - _4829;
          _4834 = _4831 - _4829;
          _4835 = _4832 - _4829;
          _4842 = saturate(1.0f - (pow(_4463, 4.0f)));  // [sem: expr_sat]
          _4855 = (((_4834 * _4301) + _4829) + ((_4834 * (_4304 - _4301)) * _4842)) * _4302;
          _4858 = saturate(1.0f - saturate(_4466));  // [sem: expr_sat]
          _4859 = _4858 * _4858;
          _4861 = (_4859 * _4859) * _4858;
          _4864 = _4861 * saturate(_4855 * 50.0f);
          _4865 = 1.0f - _4861;
          _4866 = _4865 * _4302;
          _4870 = (_4866 * (((_4833 * _4301) + _4829) + (_4842 * (_4833 * (_4304 - _4301))))) + _4864;
          _4871 = (_4865 * _4855) + _4864;
          _4872 = (_4866 * (((_4835 * _4301) + _4829) + ((_4835 * (_4304 - _4301)) * _4842))) + _4864;
          _4873 = min(_4465, 0.9999f);
          _4874 = _4873 * _4873;
          _4875 = 1.0f - _4874;
          _4887 = (((exp2(((-0.0f - _4874) / (_4875 * _4400)) * 1.442695f) * 4.0f) / (_4875 * _4875)) + 1.0f) / ((_4400 * 12.566371f) + 3.1415927f);
          _4891 = ((_4463 + _4461) - (_4463 * _4461)) * 4.0f;
          _4895 = (_4870 * _4887) / _4891;
          _4896 = (_4871 * _4887) / _4891;
          _4897 = (_4872 * _4887) / _4891;
          _4898 = 1.0f - _4399;
          _4910 = (((_4465 * _4400) - _4465) * _4465) + 1.0f;
          _4914 = (_4400 / ((_4910 * _4910) * 3.1415927f)) * (0.5f / ((((_4463 * _4898) + _4399) * _4460) + (_4463 * ((_4460 * _4898) + _4399))));
          _4930 = saturate(_4461);  // [sem: _4461_sat]
          _4935 = (_4303 * 1.5f) + 2.5f;
          _4936 = _4935 * _4935;
          _4946 = (max(0.0f, (0.3f - _4460)) * 0.25f) * ((exp2(_4936 * -0.48089835f) * 3.0f) + exp2(_4936 * -1.442695f));
          _4971 = (((1.0f - _4304) * 0.4774648f) * saturate(_4303)) * saturate((pow(_4465, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4460))) * 3.0f));
          _4976 = (_4971 * _4830);
          _4977 = (_4971 * _4831);
          _4978 = (_4971 * _4832);
          _4979 = ((((max((_4914 * _4870), 0.0f) - _4895) * _4301) + _4895) * _4930);
          _4980 = ((((max((_4914 * _4871), 0.0f) - _4896) * _4301) + _4896) * _4930);
          _4981 = ((((max((_4914 * _4872), 0.0f) - _4897) * _4301) + _4897) * _4930);
          _4982 = (((_4830 * _3893) * _4946) + _4823);
          _4983 = (((_4831 * _3894) * _4946) + _4823);
          _4984 = (((_4832 * _3895) * _4946) + _4823);
          __defer_4805_4975 = true;
        } else {
          if (or((_4460 > 0.0f), (_4461 > 0.0f))) {
            _4976 = 0.0f;
            _4977 = 0.0f;
            _4978 = 0.0f;
            _4979 = 0.0f;
            _4980 = 0.0f;
            _4981 = 0.0f;
            _4982 = 0.0f;
            _4983 = 0.0f;
            _4984 = 0.0f;
            __defer_4805_4975 = true;
          } else {
            _5260 = _4466;
            _5261 = _4465;
            _5262 = _4796;
            _5263 = _4797;
            _5264 = _4798;
            _5265 = _4799;
            _5266 = _4800;
            _5267 = _4801;
            _5268 = _4802;
            _5269 = _4803;
            _5270 = _4804;
          }
        }
        if (__defer_4805_4975) {
          if (!_4806) {
            bool __defer_4985_5147 = false;
            if (_4807) {
              _5148 = _4799;
              _5149 = _4800;
              _5150 = _4801;
              _5151 = _4802;
              _5152 = _4803;
              _5153 = _4804;
              __defer_4985_5147 = true;
            } else {
              _4987 = saturate(_4460);  // [sem: _4460_sat]
              _4988 = 1.0f - _4400;
              _4989 = 1.0f - _4468;
              _4990 = _4989 * _4989;
              _4993 = ((_4990 * _4990) * _4989) + _4468;
              _4994 = 1.0f - _4987;
              _4995 = _4994 * _4994;
              _5000 = 1.0f - _4463;
              _5001 = _5000 * _5000;
              _5028 = (_4987 * 0.31830987f) * ((((_4468 * ((((_4988 * 34.5f) + -59.0f) * _4988) + 24.5f)) * exp2(-0.0f - (max(((_4988 * 73.2f) + -21.2f), 8.9f) * sqrt(_4465)))) + _4993) + ((((1.0f - ((_4995 * _4995) * (_4994 * 0.75f))) * (1.0f - ((_5001 * _5001) * (_5000 * 0.75f)))) - _4993) * saturate((_4988 * 2.2f) + -0.5f)));
              _5031 = saturate(1.0f - saturate(_4466));  // [sem: expr_sat]
              _5032 = _5031 * _5031;
              _5034 = (_5032 * _5032) * _5031;
              _5037 = _5034 * saturate(_4397 * 50.0f);
              _5038 = 1.0f - _5034;
              _5042 = (_5038 * _4396) + _5037;
              _5043 = (_5038 * _4397) + _5037;
              _5044 = (_5038 * _4398) + _5037;
              if (!(_4300 == 29)) {
                _5046 = saturate(_4461);  // [sem: _4461_sat]
                _5047 = 1.0f - _4399;
                _5059 = (((_4465 * _4400) - _4465) * _4465) + 1.0f;
                _5063 = (_4400 / ((_5059 * _5059) * 3.1415927f)) * (0.5f / ((((_4463 * _5047) + _4399) * _4461) + (_4463 * ((_4461 * _5047) + _4399))));
                _5074 = (max((_5063 * _5042), 0.0f) * _5046);
                _5075 = (max((_5063 * _5043), 0.0f) * _5046);
                _5076 = (max((_5063 * _5044), 0.0f) * _5046);
              } else {
                _5074 = 0.0f;
                _5075 = 0.0f;
                _5076 = 0.0f;
              }
              bool __defer_5073_5119 = false;
              bool __defer_5073_5114 = false;
              if (_4373) {
                if (_4300 == 65) {
                  _5120 = _5074;
                  _5121 = _5075;
                  _5122 = _5076;
                  __defer_5073_5119 = true;
                } else {
                  _5084 = 1.0f - _4405;
                  _5096 = (((_4465 * _4406) - _4465) * _4465) + 1.0f;
                  _5100 = (_4406 / ((_5096 * _5096) * 3.1415927f)) * (0.5f / ((((_4463 * _5084) + _4405) * _4461) + (_4463 * ((_4461 * _5084) + _4405))));
                  _5107 = saturate(_4461) * 0.39990234f;
                  _5115 = ((max((_5100 * _5042), 0.0f) * _5107) + (_5074 * 0.60009766f));
                  _5116 = ((max((_5100 * _5043), 0.0f) * _5107) + (_5075 * 0.60009766f));
                  _5117 = ((max((_5100 * _5044), 0.0f) * _5107) + (_5076 * 0.60009766f));
                  __defer_5073_5114 = true;
                }
              } else {
                _5115 = _5074;
                _5116 = _5075;
                _5117 = _5076;
                __defer_5073_5114 = true;
              }
              if (__defer_5073_5114) {
                if (_4300 == 65) {
                  _5120 = _5115;
                  _5121 = _5116;
                  _5122 = _5117;
                  __defer_5073_5119 = true;
                } else {
                  _5148 = _5115;
                  _5149 = _5116;
                  _5150 = _5117;
                  _5151 = _5028;
                  _5152 = _5028;
                  _5153 = _5028;
                  __defer_4985_5147 = true;
                }
              }
              if (__defer_5073_5119) {
                _5124 = _exposure2.x;
                _5125 = max(1e-06f, _5124);
                _5134 = ((_4987 * 50.265484f) * (pow(_4463, 16.0f))) / (((_5125 * _5125) * 1e+06f) + 1.0f);
                _5221 = ((((_5134 * _4245) - _5028) * _4299) + _5028);
                _5222 = ((((_5134 * _4246) - _5028) * _4299) + _5028);
                _5223 = ((((_5134 * _4247) - _5028) * _4299) + _5028);
                _5224 = _4466;
                _5225 = _4465;
                _5226 = _5120;
                _5227 = _5121;
                _5228 = _5122;
              }
            }
            if (__defer_4985_5147) {
              if (or(_4338, (_4300 == 54))) {
                _5158 = dot(float3(_1770, _1771, _1772), float3(_4335, _4336, _4337)) * 2.0f;
                _5162 = _1770 - (_5158 * _4335);
                _5163 = _1771 - (_5158 * _4336);
                _5164 = _1772 - (_5158 * _4337);
                _5165 = _4445 - _5162;
                _5166 = _4446 - _5163;
                _5167 = _4447 - _5164;
                _5169 = rsqrt(dot(float3(_5165, _5166, _5167), float3(_5165, _5166, _5167)));  // [sem: invLength]
                _5170 = _5165 * _5169;
                _5171 = _5166 * _5169;
                _5172 = _5167 * _5169;
                _5173 = -0.0f - _5162;
                _5174 = -0.0f - _5163;
                _5175 = -0.0f - _5164;
                _5177 = saturate(dot(float3(_4335, _4336, _4337), float3(_5173, _5174, _5175)));  // [sem: expr_sat]
                _5179 = saturate(dot(float3(_4335, _4336, _4337), float3(_5170, _5171, _5172)));  // [sem: expr_sat]
                _5181 = saturate(_4461);  // [sem: _4461_sat]
                _5192 = 1.0f - ((_5179 * _5179) * 0.9f);
                _5195 = (0.03183099f / (_5192 * _5192)) * (0.5f / ((((_5177 * 0.9f) + 0.1f) * _4461) + (_5177 * ((_4461 * 0.9f) + 0.1f))));
                _5221 = _5151;
                _5222 = _5152;
                _5223 = _5153;
                _5224 = dot(float3(_5173, _5174, _5175), float3(_5170, _5171, _5172));
                _5225 = _5179;
                _5226 = (((float(half(max((_5195 * _4245), 0.0f) * _5181)) - _5148) * 0.875f) + _5148);
                _5227 = (((float(half(max((_5195 * _4246), 0.0f) * _5181)) - _5149) * 0.875f) + _5149);
                _5228 = (((float(half(max((_5195 * _4247), 0.0f) * _5181)) - _5150) * 0.875f) + _5150);
              } else {
                _5221 = _5151;
                _5222 = _5152;
                _5223 = _5153;
                _5224 = _4466;
                _5225 = _4465;
                _5226 = _5148;
                _5227 = _5149;
                _5228 = _5150;
              }
            }
          } else {
            _5221 = _4802;
            _5222 = _4803;
            _5223 = _4804;
            _5224 = _4466;
            _5225 = _4465;
            _5226 = _4799;
            _5227 = _4800;
            _5228 = _4801;
          }
          _5250 = select(_4808, _4979, _5226) * _3893;
          _5251 = select(_4808, _4980, _5227) * _3894;
          _5252 = select(_4808, _4981, _5228) * _3895;
          _5260 = _5224;
          _5261 = _5225;
          _5262 = select(_4808, 0.0f, _4796);
          _5263 = select(_4808, 0.0f, _4797);
          _5264 = select(_4808, 0.0f, _4798);
          _5265 = select(_4808, (_5250 + _4976), _5250);
          _5266 = select(_4808, (_5251 + _4977), _5251);
          _5267 = select(_4808, (_5252 + _4978), _5252);
          _5268 = (select(_4808, _4982, (-0.0f - min(-0.0f, (-0.0f - _5221)))) * _3893);
          _5269 = (select(_4808, _4983, (-0.0f - min(-0.0f, (-0.0f - _5222)))) * _3894);
          _5270 = (select(_4808, _4984, (-0.0f - min(-0.0f, (-0.0f - _5223)))) * _3895);
        }
      } else {
        _5260 = _4466;
        _5261 = _4465;
        _5262 = _4796;
        _5263 = _4797;
        _5264 = _4798;
        _5265 = _4799;
        _5266 = _4800;
        _5267 = _4801;
        _5268 = _4802;
        _5269 = _4803;
        _5270 = _4804;
      }
    }
    if (_4428) {
      _5274 = max(0.0f, (0.3f - _4460)) * 0.23190688f;
      _5282 = ((_5274 * _3893) + _5268);
      _5283 = ((_5274 * _3894) + _5269);
      _5284 = ((_5274 * _3895) + _5270);
    } else {
      _5282 = _5268;
      _5283 = _5269;
      _5284 = _5270;
    }
    if (_4307) {
      _5288 = max(0.0f, (0.3f - _4460)) * 0.23190688f;
      _5296 = ((_5288 * _3893) + _5282);
      _5297 = ((_5288 * _3894) + _5283);
      _5298 = ((_5288 * _3895) + _5284);
    } else {
      _5296 = _5282;
      _5297 = _5283;
      _5298 = _5284;
    }
    _5300 = 1.0f - (_5260 * 0.85f);
    bool __defer_5295_5656 = false;
    bool __defer_5295_5637 = false;
    if (_4373) {
      _5304 = max(4.0f, _4433);
      _5305 = _5304 * _5304;
      _5307 = exp2(_5305 * -225.4211f);
      _5312 = exp2(_5305 * -29.807749f);
      _5320 = exp2(_5305 * -7.7149463f);
      _5326 = exp2(_5305 * -2.5444357f);
      _5328 = _5326 * 0.007f;
      _5333 = exp2(_5305 * -0.72497237f);
      _5348 = saturate(dot(float3(_4445, _4446, _4447), float3((-0.0f - _3372), (-0.0f - _3373), (-0.0f - _3374))) + 0.3f) * 0.31830987f;
      _5638 = _3893;
      _5639 = _3894;
      _5640 = _3895;
      _5641 = _5262;
      _5642 = _5263;
      _5643 = _5264;
      _5644 = ((_5348 * ((((((_5312 * 0.1f) + (_5307 * 0.233f)) + (_5320 * 0.118f)) + (_5326 * 0.113f)) + (_5333 * 0.358f)) + (exp2(_5305 * -0.19469568f) * 0.078f))) + _5296);
      _5645 = ((_5348 * (((((_5312 * 0.336f) + (_5307 * 0.455f)) + (_5320 * 0.198f)) + _5328) + (_5333 * 0.004f))) + _5297);
      _5646 = ((_5348 * (((_5312 * 0.344f) + (_5307 * 0.649f)) + _5328)) + _5298);
      __defer_5295_5637 = true;
    } else {
      if (_4471) {
        _5358 = dot(float3(_4245, _4246, _4247), float3(0.212671f, 0.71516f, 0.072169f)) * _4244;
        _5361 = _5358 + (_1701 - (_5358 * _1701));
        _5363 = saturate(_124 + -7.0f);  // [sem: expr_sat]
        _5379 = (((pow(_3893, 1.2f)) - _3893) * _5363) + _3893;
        _5380 = (((pow(_3894, 1.2f)) - _3894) * _5363) + _3894;
        _5381 = (((pow(_3895, 1.2f)) - _3895) * _5363) + _3895;
        _5387 = saturate(abs(dot(float3(_4445, _4446, _4447), float3(_1649, _1650, _1651))));  // [sem: expr_sat]
        _5396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5387, _4255, saturate(sqrt(sqrt(_4245)))), 0.0f);
        _5399 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5387, _4255, saturate(sqrt(sqrt(_4246)))), 0.0f);
        _5402 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5387, _4255, saturate(sqrt(sqrt(_4247)))), 0.0f);
        _5411 = min(0.99f, _5396.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5412 = min(0.99f, _5399.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5413 = min(0.99f, _5402.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5414 = min(0.99f, _5396.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5415 = min(0.99f, _5399.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5416 = min(0.99f, _5402.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5417 = _5411 * _5411;
        _5418 = _5412 * _5412;
        _5419 = _5413 * _5413;
        _5420 = _5414 * _5414;
        _5421 = _5415 * _5415;
        _5422 = _5416 * _5416;
        _5423 = _5420 * _5414;
        _5424 = _5421 * _5415;
        _5425 = _5422 * _5416;
        _5426 = 1.0f - _5417;
        _5427 = 1.0f - _5418;
        _5428 = 1.0f - _5419;
        _5438 = _5426 * _5426;
        _5439 = _5427 * _5427;
        _5440 = _5428 * _5428;
        _5441 = _5438 * _5426;
        _5442 = _5439 * _5427;
        _5443 = _5440 * _5428;
        _5451 = min(max(_4255, 0.18f), 0.6f);
        _5452 = _5451 * _5451;
        _5453 = _5452 * 0.25f;
        _5454 = _5452 * 4.0f;
        _5456 = (_5412 + _5411) + _5413;
        _5457 = _5411 / _5456;
        _5458 = _5412 / _5456;
        _5459 = _5413 / _5456;
        _5460 = dot(float3(_5452, _5453, _5454), float3(_5457, _5458, _5459));
        _5461 = _5460 * _5460;
        _5465 = (asin(min(max(dot(float3(_1649, _1650, _1651), float3(_1770, _1771, _1772)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1649, _1650, _1651), float3(_4445, _4446, _4447)), -1.0f), 1.0f))) * 0.5f;
        _5466 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5457, _5458, _5459));
        _5476 = _5466 * _5466;
        _5499 = (_5415 + _5414) + _5416;
        _5503 = dot(float3(_5452, _5453, _5454), float3((_5414 / _5499), (_5415 / _5499), (_5416 / _5499)));
        _5507 = sqrt((_5503 * _5503) + (_5461 * 2.0f));
        _5525 = (_5503 * 3.0f) + (_5460 * 2.0f);
        _5532 = (((_5423 + _5414) * ((_5417 * 0.7f) + 1.0f)) * _5507) / ((_5525 * _5423) + _5414);
        _5533 = (((_5424 + _5415) * ((_5418 * 0.7f) + 1.0f)) * _5507) / ((_5525 * _5424) + _5415);
        _5534 = (((_5425 + _5416) * ((_5419 * 0.7f) + 1.0f)) * _5507) / ((_5525 * _5425) + _5416);
        _5538 = _5465 - (((_5476 * (((_5417 * 4.0f) * _5420) + (_5438 * 2.0f))) * (1.0f - ((_5420 * 2.0f) / _5438))) / _5441);
        _5545 = _5465 - (((_5476 * (((_5418 * 4.0f) * _5421) + (_5439 * 2.0f))) * (1.0f - ((_5421 * 2.0f) / _5439))) / _5442);
        _5552 = _5465 - (((_5476 * (((_5419 * 4.0f) * _5422) + (_5440 * 2.0f))) * (1.0f - ((_5422 * 2.0f) / _5440))) / _5443);
        _5560 = (1.0f - _1647) * 2.1f;
        _5581 = (_1647 * 0.31830987f) * saturate(_4460);
        _5638 = _5379;
        _5639 = _5380;
        _5640 = _5381;
        _5641 = (((_5361 * _4449) * _5379) * ((((((_5423 * _5417) / _5441) + ((_5414 * _5417) / _5426)) * _5560) * exp2((((_5538 * _5538) * -0.5f) / ((_5532 * _5532) + _5461)) * 1.442695f)) + _5262));
        _5642 = (((_5361 * _4450) * _5380) * ((((((_5424 * _5418) / _5442) + ((_5415 * _5418) / _5427)) * _5560) * exp2((((_5545 * _5545) * -0.5f) / ((_5533 * _5533) + _5461)) * 1.442695f)) + _5263));
        _5643 = (((_5361 * _4451) * _5381) * ((((((_5425 * _5419) / _5443) + ((_5416 * _5419) / _5428)) * _5560) * exp2((((_5552 * _5552) * -0.5f) / ((_5534 * _5534) + _5461)) * 1.442695f)) + _5264));
        _5644 = (_5581 * _5379);
        _5645 = (_5581 * _5380);
        _5646 = (_5581 * _5381);
        __defer_5295_5637 = true;
      } else {
        if (_4427) {
          if (_4300 == 97) {
            _5657 = ((_5265 * _4449) * _3893);
            _5658 = ((_5266 * _4450) * _3894);
            _5659 = ((_5267 * _4451) * _3895);
            _5660 = (_5296 * _4449);
            _5661 = (_5297 * _4450);
            _5662 = (_5298 * _4451);
            _5663 = _5262;
            _5664 = _5263;
            _5665 = _5264;
            _5666 = _3893;
            _5667 = _3894;
            _5668 = _3895;
            __defer_5295_5656 = true;
          } else {
            if ((uint)((int)(_4300) + (int)(-105)) < (uint)2) {
              _5798 = (_5296 * _4449);
              _5799 = (_5297 * _4450);
              _5800 = (_5298 * _4451);
              _5801 = _5262;
              _5802 = _5263;
              _5803 = _5264;
              _5804 = ((_5265 * _4449) * _3893);
              _5805 = ((_5266 * _4450) * _3894);
              _5806 = ((_5267 * _4451) * _3895);
            } else {
              if (!(_4433 >= 999.9f)) {
                _5612 = ((max(0.002f, _4433) * 0.4f) / ((_4299 * 100.0f) + 0.1f));
              } else {
                _5612 = 1000.0f;
              }
              _5613 = _5612 * _5612;
              _5623 = (((_4299 * 0.25f) * (0.022082746f / (_5300 * _5300))) * max(0.0f, (0.3f - _4460))) * ((exp2(_5613 * -0.48089835f) * 3.0f) + exp2(_5613 * -1.442695f));
              _5638 = _3893;
              _5639 = _3894;
              _5640 = _3895;
              _5641 = _5262;
              _5642 = _5263;
              _5643 = _5264;
              _5644 = (_5623 + _5296);
              _5645 = (_5623 + _5297);
              _5646 = (_5623 + _5298);
              __defer_5295_5637 = true;
            }
          }
        } else {
          _5638 = _3893;
          _5639 = _3894;
          _5640 = _3895;
          _5641 = _5262;
          _5642 = _5263;
          _5643 = _5264;
          _5644 = _5296;
          _5645 = _5297;
          _5646 = _5298;
          __defer_5295_5637 = true;
        }
      }
    }
    if (__defer_5295_5637) {
      _5647 = _5644 * _4449;
      _5648 = _5645 * _4450;
      _5649 = _5646 * _4451;
      _5651 = (_5265 * _4449) * _5638;
      _5653 = (_5266 * _4450) * _5639;
      _5655 = (_5267 * _4451) * _5640;
      if (_4402) {
        _5657 = _5651;
        _5658 = _5653;
        _5659 = _5655;
        _5660 = _5647;
        _5661 = _5648;
        _5662 = _5649;
        _5663 = _5641;
        _5664 = _5642;
        _5665 = _5643;
        _5666 = _5638;
        _5667 = _5639;
        _5668 = _5640;
        __defer_5295_5656 = true;
      } else {
        _5798 = _5647;
        _5799 = _5648;
        _5800 = _5649;
        _5801 = _5641;
        _5802 = _5642;
        _5803 = _5643;
        _5804 = _5651;
        _5805 = _5653;
        _5806 = _5655;
      }
    }
    if (__defer_5295_5656) {
      if (and((_124 < 1000.0f), (_3880 == 0.0h))) {
        if (!(abs(_3373) > 0.99f)) {
          _5676 = -0.0f - _3374;
          _5678 = rsqrt(dot(float3(_5676, 0.0f, _3372), float3(_5676, 0.0f, _3372)));  // [sem: invLength]
          _5682 = (_5678 * _5676);
          _5683 = (_5678 * _3372);
        } else {
          _5682 = 1.0f;
          _5683 = 0.0f;
        }
        _5685 = -0.0f - (_3373 * _5683);
        _5688 = (_5683 * _3372) - (_5682 * _3374);
        _5689 = _5682 * _3373;
        _5691 = rsqrt(dot(float3(_5685, _5688, _5689), float3(_5685, _5688, _5689)));  // [sem: invLength]
        _5699 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5682, 0.0f, _5683), float3(_4035, _4036, _4038)), dot(float3((_5691 * _5685), (_5688 * _5691), (_5691 * _5689)), float3(_4035, _4036, _4038))), 0.0f);
        _5703 = _5699.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5704 = _5699.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5705 = _5699.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5707 = rsqrt(dot(float3(_5703, _5704, _5705), float3(_5703, _5704, _5705)));  // [sem: invLength]
        _5711 = (_5703 * _5707) + _4335;
        _5712 = (_5704 * _5707) + _4336;
        _5713 = (_5705 * _5707) + _4337;
        _5715 = rsqrt(dot(float3(_5711, _5712, _5713), float3(_5711, _5712, _5713)));  // [sem: invLength]
        _5716 = _5711 * _5715;
        _5717 = _5712 * _5715;
        _5718 = _5713 * _5715;
        _5730 = abs(((_105 * 2.0f) * _4316) + -1.0f);
        _5731 = abs(1.0f - ((_106 * 2.0f) * _4317));
        _5734 = saturate(_5730 * _5730);  // [sem: expr_sat]
        _5735 = saturate(_5731 * _5731);  // [sem: expr_sat]
        _5749 = dot(float3((-0.0f - _5716), (-0.0f - _5717), (-0.0f - _5718)), float3(_4445, _4446, _4447));
        _5751 = saturate(dot(float3(_5716, _5717, _5718), float3(_1770, _1771, _1772)));  // [sem: expr_sat]
        _5753 = saturate(1.0f - _5260);  // [sem: expr_sat]
        _5754 = _5753 * _5753;
        _5756 = (_5754 * _5754) * _5753;
        _5772 = 1.0f - ((_5261 * _5261) * 0.9999f);
        _5779 = (max((((3.1830987e-05f / (_5772 * _5772)) * (0.5f / ((((_5751 * 0.9999f) + 0.0001f) * _5749) + (_5751 * ((_5749 * 0.9999f) + 0.0001f))))) * (lerp(_5756, 1.0f, 0.08f))), 0.0f) * saturate(_5749)) + (exp2(log2(saturate(dot(float3(_1770, _1771, _1772), float3(_5716, _5717, _5718)))) * 1024.0f) * 50.0f);
        _5784 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5735 * _5735) * (3.0f - (_5735 * 2.0f)))) * (1.0f - ((_5734 * _5734) * (3.0f - (_5734 * 2.0f)))));
        _5798 = _5660;
        _5799 = _5661;
        _5800 = _5662;
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = ((((_5784 * _4449) * _5666) * _5779) + _5657);
        _5805 = ((((_5784 * _4450) * _5667) * _5779) + _5658);
        _5806 = ((((_5784 * _4451) * _5668) * _5779) + _5659);
      } else {
        _5798 = _5660;
        _5799 = _5661;
        _5800 = _5662;
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5657;
        _5805 = _5658;
        _5806 = _5659;
      }
    }
    _5813 = _5798 + _3881;
    _5814 = _5799 + _3882;
    _5815 = _5800 + _3883;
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
          float3(_1770, _1771, _1772),
          float3(_4445, _4446, _4447),
          float3(float(select(_1724, _207, _3927)), float(select(_1724, _208, _3928)), float(select(_1724, _209, _3929))),
          _4460,
          float3(_3893, _3894, _3895),
          float3(_4449, _4450, _4451));
      _5813 += _rndx_ft.x;
      _5814 += _rndx_ft.y;
      _5815 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5817 = _frameNumber.x;
    _5818 = (uint)((uint)(_5817)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5818)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5818)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5813)), (half)(half(_5814)), (half)(half(_5815)), 1.0f);
    }
    _5833 = ((uint)(_4300 & 24) > (uint)23);
    if (_4376) {
      _5850 = saturate(exp2((_4371 * _4371) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5840 = _cavityParams.z;
      _5850 = select((_5840 > 0.0f), select(_189, 0.0f, _1759), 1.0f);  // [sem: expr_sat]
    }
    _5852 = _cavityParams.x;
    _5857 = _underwaterLightExtinction;
    if (!(_5857 == 0.0f)) {
      _5861 = _atmosphereSeaBaseline;
      _5863 = _viewPos.y;
      _5864 = _underwaterExtinctionStartDepth;
      _5867 = _underwaterExtinctionEndDepth;
      _5872 = saturate(((_5861 - _5864) - _5863) / (_5867 - _5864));  // [sem: expr_sat]
    } else {
      _5872 = 0.0f;  // [sem: expr_sat]
    }
    _5874 = _underwatertExtinctionScale.x;
    _5879 = _exposure0.x;
    _5881 = _inverseExposureBoostMax;
    _5885 = exp2(((-0.0f - ((_5857 * _5872) * _5874)) / min(_5881, max(1.0f, _5879))) * 1.442695f);
    _5898 = select(_4373, 1.0f, (select((_5852 == 0.0f), 1.0f, _5850) * select(and(_188, _5833), (1.0f - _1759), 1.0f)));
    _5902 = min(60000.0f, ((((_3591 * _3328) * _3596) - min(0.0f, (-0.0f - (_5804 * _5885)))) * _5898));
    _5903 = min(60000.0f, ((((_3592 * _3329) * _3596) - min(0.0f, (-0.0f - (_5805 * _5885)))) * _5898));
    _5904 = min(60000.0f, ((((_3593 * _3330) * _3596) - min(0.0f, (-0.0f - (_5806 * _5885)))) * _5898));
    _5906 = _renderParams.x;
    _5907 = 1.0f - _5906;
    _5914 = half((_5906 * _4245) + _5907);
    _5915 = half((_5906 * _4246) + _5907);
    _5916 = half((_5906 * _4247) + _5907);
    _5917 = _4300 & -5;
    if (!or(((uint)((int)(_4300) + (int)(-53)) < (uint)2), (_5917 == 33))) {
      if (_5917 == 51) {
        _5933 = _3880;
        _5934 = saturate(((float(_5914) + float(_5915)) + float(_5916)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5933 = _3880;
        _5934 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5933 = 0.0h;
      _5934 = 1.0f;  // [sem: expr_sat]
    }
    _5935 = float(_5933);
    _5936 = float(_5914);
    _5937 = float(_5915);
    _5938 = float(_5916);
    _5944 = (0.7f / min(max(max(max(_5936, _5937), _5938), 0.01f), 0.7f)) * _5934;
    _5951 = ((_5944 * _5936) + -0.04f) * _5935;
    _5952 = ((_5944 * _5937) + -0.04f) * _5935;
    _5953 = ((_5944 * _5938) + -0.04f) * _5935;
    _5954 = _5951 + 0.04f;
    _5955 = _5952 + 0.04f;
    _5956 = _5953 + 0.04f;
    if (or(_4402, or(_4470, or(_4469, or((_4300 == 33), (_4300 == 53)))))) {
      _5968 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1778), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5972 = _5968.x;
      _5973 = _5968.y;
    } else {
      _5972 = _3589;
      _5973 = _3590;
    }
    _5977 = (_5972 * _5954) + _5973;
    _5978 = (_5972 * _5955) + _5973;
    _5979 = (_5972 * _5956) + _5973;
    _5981 = (1.0f - _5972) - _5973;
    _5988 = ((0.96f - _5951) * 0.04761905f) + _5954;
    _5989 = ((0.96f - _5952) * 0.04761905f) + _5955;
    _5990 = ((0.96f - _5953) * 0.04761905f) + _5956;
    _6007 = saturate(1.0f - _3875);  // [sem: expr_sat]
    _6008 = (((_5977 * _5988) / (1.0f - (_5981 * _5988))) * _5981) * _6007;
    _6009 = (((_5978 * _5989) / (1.0f - (_5981 * _5989))) * _5981) * _6007;
    _6010 = (((_5979 * _5990) / (1.0f - (_5981 * _5990))) * _5981) * _6007;
    _6021 = float(1.0h - _5933);
    _6031 = half(((_6021 * _5936) * saturate((1.0f - _5977) - _6008)) + _6008);
    _6032 = half(((_6021 * _5937) * saturate((1.0f - _5978) - _6009)) + _6009);
    _6033 = half(((_6021 * _5938) * saturate((1.0f - _5979) - _6010)) + _6010);
    _6034 = (_4300 == 65);
    if (_6034) {
      _6042 = _exposure2.x;
      _6043 = max(1e-06f, _6042);
      _6051 = (exp2(log2(saturate(dot(float3(_4283, _4284, _4285), float3(_1770, _1771, _1772)))) * 16.0f) * 50.265484f) / (((_6043 * _6043) * 1e+06f) + 1.0f);
      _6068 = (((((float(_6031) * _5813) * _6051) - _5813) * _1727) + _5813);
      _6069 = (((((float(_6032) * _5814) * _6051) - _5814) * _1727) + _5814);
      _6070 = (((((float(_6033) * _5815) * _6051) - _5815) * _1727) + _5815);
    } else {
      _6068 = _5813;
      _6069 = _5814;
      _6070 = _5815;
    }
    _6072 = _renderParams2.x;
    if (and(_4373, (_6072 == 0.0f))) {
      _6086 = true;
      _6087 = (half)(exp2((half)((half)(log2(_6031)) * 0.5h)));
      _6088 = (half)(exp2((half)((half)(log2(_6032)) * 0.5h)));
      _6089 = (half)(exp2((half)((half)(log2(_6033)) * 0.5h)));
    } else {
      _6086 = false;
      _6087 = _6031;
      _6088 = _6032;
      _6089 = _6033;
    }
    _6090 = float(_6087);
    _6091 = float(_6088);
    _6092 = float(_6089);
    _6096 = (min(65535.0f, _5801) + _3884) + (_6090 * _6068);
    _6097 = (min(65535.0f, _5802) + _3885) + (_6091 * _6069);
    _6098 = (min(65535.0f, _5803) + _3886) + (_6092 * _6070);
    _6127 = exp2((saturate(_1105) * 20.0f) + -8.0f) + -0.00390625f;
    _6128 = _6127 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6129 = _6127 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6130 = _6127 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6143 = ((_6128 * 0.61312f) + (_6129 * 0.33951f)) + (_6130 * 0.04737f);
    _6144 = ((_6128 * 0.0702f) + (_6129 * 0.91636f)) + (_6130 * 0.01345f);
    _6145 = ((_6128 * 0.02062f) + (_6129 * 0.10958f)) + (_6130 * 0.8698f);
    if (_1034) {
      _6151 = (_6143 + _6096);
      _6152 = (_6144 + _6097);
      _6153 = (_6145 + _6098);
    } else {
      _6151 = _6096;
      _6152 = _6097;
      _6153 = _6098;
    }
    _6163 = (_6151 * select(_6086, _6090, 1.0f)) + (_5935 * _5902);
    _6164 = (_6152 * select(_6086, _6091, 1.0f)) + (_5935 * _5903);
    _6165 = (_6153 * select(_6086, _6092, 1.0f)) + (_5935 * _5904);
    if (!_145) {
      _6167 = QuadReadLaneAt(_6163, 0);
      _6168 = QuadReadLaneAt(_6164, 0);
      _6169 = QuadReadLaneAt(_6165, 0);
      _6170 = QuadReadLaneAt(_6163, 1);
      _6171 = QuadReadLaneAt(_6164, 1);
      _6172 = QuadReadLaneAt(_6165, 1);
      _6176 = QuadReadLaneAt(_6163, 2);
      _6177 = QuadReadLaneAt(_6164, 2);
      _6178 = QuadReadLaneAt(_6165, 2);
      _6182 = QuadReadLaneAt(_6163, 3);
      _6183 = QuadReadLaneAt(_6164, 3);
      _6184 = QuadReadLaneAt(_6165, 3);
      _6192 = ((((_6170 + _6167) + _6176) + _6182) * 0.25f);
      _6193 = ((((_6171 + _6168) + _6177) + _6183) * 0.25f);
      _6194 = ((((_6172 + _6169) + _6178) + _6184) * 0.25f);
    } else {
      _6192 = _6163;
      _6193 = _6164;
      _6194 = _6165;
    }
    _6197 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6197) {
      _6199 = dot(float3(_6192, _6193, _6194), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6192), min(60000.0f, _6193), min(60000.0f, _6194), min(60000.0f, select((_2364 != 0), (-0.0f - _6199), _6199)));
    }
    if (!_145) {
      _6212 = QuadReadLaneAt(_5902, 0);
      _6213 = QuadReadLaneAt(_5903, 0);
      _6214 = QuadReadLaneAt(_5904, 0);
      _6215 = QuadReadLaneAt(_5902, 1);
      _6216 = QuadReadLaneAt(_5903, 1);
      _6217 = QuadReadLaneAt(_5904, 1);
      _6221 = QuadReadLaneAt(_5902, 2);
      _6222 = QuadReadLaneAt(_5903, 2);
      _6223 = QuadReadLaneAt(_5904, 2);
      _6227 = QuadReadLaneAt(_5902, 3);
      _6228 = QuadReadLaneAt(_5903, 3);
      _6229 = QuadReadLaneAt(_5904, 3);
      _6237 = ((((_6215 + _6212) + _6221) + _6227) * 0.25f);
      _6238 = ((((_6216 + _6213) + _6222) + _6228) * 0.25f);
      _6239 = ((((_6217 + _6214) + _6223) + _6229) * 0.25f);
    } else {
      _6237 = _5902;
      _6238 = _5903;
      _6239 = _5904;
    }
    _6254 = _isPhotosensitiveMode_isAllolwBlood;
    _6259 = _exposure0.y;
    _6262 = (min(_6259, 20.0f) * 0.01f) * select(((_6254 & 2) != 0), 0.02f, 1.0f);
    _6269 = max(min(60000.0f, (_6262 * (pow(_6237, 1.25f)))), 1e-05f);
    _6270 = max(min(60000.0f, (_6262 * (pow(_6238, 1.25f)))), 1e-05f);
    _6271 = max(min(60000.0f, (_6262 * (pow(_6239, 1.25f)))), 1e-05f);
    _6277 = (max(max(_6269, _6270), _6271) + min(min(_6269, _6270), _6271)) * 0.5f;
    _6281 = min(_6277, 100.0f);
    _6282 = _6281 * (_6269 / _6277);
    _6283 = _6281 * (_6270 / _6277);
    _6284 = _6281 * (_6271 / _6277);
    _6285 = (float)((int)(_102));
    _6286 = (float)((int)(_104));
    _6290 = _bufferSizeAndInvSize.z;
    _6291 = _bufferSizeAndInvSize.w;
    _6293 = _glareSourceSpecularSize.x;
    _6294 = _glareSourceSpecularSize.y;
    _6295 = (float)((uint)((uint)(_6293)));
    _6296 = (float)((uint)((uint)(_6294)));
    _6297 = _6295 * _6290;
    _6299 = _6296 * _6291;
    _6303 = (int)(floor(_6297 * (_6285 + 1.0f)));
    _6304 = (int)(floor(_6299 * (_6286 + 1.0f)));
    if (_6197) {
      [branch]
      if (and((_6304 != ((int)(floor(_6299 * (_6286 + -1.0f))))), (_6303 != ((int)(floor(_6297 * (_6285 + -1.0f))))))) {
        _6324 = ((((float)((int)(_6303))) + 0.5f) / _6295) + _1854;
        _6325 = ((((float)((int)(_6304))) + 0.5f) / _6296) - _1855;
        _6327 = _glareSourceSpecularHistoryWeight;
        _6337 = select(or(or((_6324 < 0.0f), (_6324 > 1.0f)), or((_6325 < 0.0f), (_6325 > 1.0f))), 1.0f, saturate(max(_6327, max(_2568, saturate(1.0f - (saturate(_2398) * 2.0f))))));
        [branch]
        if (_6337 < 1.0f) {
          _6342 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6324, _6325), 0.0f);
          _6349 = min(0.0f, (-0.0f - _6342.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6350 = min(0.0f, (-0.0f - _6342.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6351 = min(0.0f, (-0.0f - _6342.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6362 = (((_6349 + _6282) * _6337) - _6349);
          _6363 = (((_6350 + _6283) * _6337) - _6350);
          _6364 = (((_6351 + _6284) * _6337) - _6351);
        } else {
          _6362 = _6282;
          _6363 = _6283;
          _6364 = _6284;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6303, _6304)] = float3(_6362, _6363, _6364);
      }
    }
    if (_5833) {
      _6376 = and((_5933 == 0.0h), and(and((_6087 < 0.010002136h), (_6088 < 0.010002136h)), (_6089 < 0.010002136h)));
    } else {
      _6376 = false;
    }
    _6377 = (_4300 == 96);
    if (or(or(_5833, or(_4407, or(_6377, _4373))), and((_124 <= 10.0f), _4402))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5902)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5903)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5904)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3342)))))));
      _6403 = _enableSpecularBlur;
      bool __defer_6384_6409 = false;
      if (or(_4373, (_6403 != 0))) {
        if (!_6034) {
          __defer_6384_6409 = true;
        } else {
          _6418 = _6151;
          _6419 = _6152;
          _6420 = _6153;
        }
      } else {
        if (or(_6377, _4407)) {
          __defer_6384_6409 = true;
        } else {
          _6418 = _6151;
          _6419 = _6152;
          _6420 = _6153;
        }
      }
      if (__defer_6384_6409) {
        _6418 = (_6151 + _5902);
        _6419 = (_6152 + _5903);
        _6420 = (_6153 + _5904);
      }
    } else {
      _6418 = (_6151 + _5902);
      _6419 = (_6152 + _5903);
      _6420 = (_6153 + _5904);
    }
    if (and(_1034, ((uint)((int)(_4300) + (int)(-51)) > (uint)16))) {
      _6425 = dot(float3(_6143, _6144, _6145), float3(0.212671f, 0.71516f, 0.072169f));
      _6429 = max((max(_6425, 1.0f) / max(_6425, 0.1f)), 0.0f);
      _6440 = ((_6418 - _6143) + (_6429 * _6143));
      _6441 = ((_6419 - _6144) + (_6429 * _6144));
      _6442 = ((_6420 - _6145) + (_6429 * _6145));
    } else {
      _6440 = _6418;
      _6441 = _6419;
      _6442 = _6420;
    }
    _6443 = min(60000.0f, _6440);
    _6444 = min(60000.0f, _6441);
    _6445 = min(60000.0f, _6442);
    if (!_129) {
      [branch]
      if (_6376) {
        _6450 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6451 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6452 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6457 = (_6450 + _6443);
        _6458 = (_6451 + _6444);
        _6459 = (_6452 + _6445);
      } else {
        _6457 = _6443;
        _6458 = _6444;
        _6459 = _6445;
      }
      _6461 = _renderParams.y;
      if (!(_6461 == 0.0f)) {
        _6465 = _exposure3.w;
        _6468 = dot(float3(_6457, _6458, _6459), float3(0.212671f, 0.71516f, 0.072169f));
        _6469 = min((max(0.01f, _6465) * 4096.0f), _6468);
        _6473 = max(1e-09f, _6468);
        _6478 = ((_6469 * _6457) / _6473);
        _6479 = ((_6469 * _6458) / _6473);
        _6480 = ((_6469 * _6459) / _6473);
      } else {
        _6478 = _6457;
        _6479 = _6458;
        _6480 = _6459;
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
        float _rndx_ao = lerp(1.0f, saturate(_1701), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6478 *= _rndx_ao;
        _6479 *= _rndx_ao;
        _6480 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6478, _6479, _6480, 1.0f);
    }
  }
}
