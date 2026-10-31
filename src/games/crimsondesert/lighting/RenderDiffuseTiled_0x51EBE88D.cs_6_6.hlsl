// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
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

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t196, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t71, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t72, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t73, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t74, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t75, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t26, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t76, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t63, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t61, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t80, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t64, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t81, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t82, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t19, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t27, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t66, space36);

Texture2D<float3> __3__36__0__0__g_glareSourceSpecularPrev : register(t90, space36);

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t91, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u10, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u8, space38);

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
  uint2 _glareSourceSpecularSize : packoffset(c005.y);
  float _glareSourceSpecularHistoryWeight : packoffset(c005.w);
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
  int _93;
  int _97;
  uint _103;
  uint _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _113;
  float _114;
  float _116;
  uint2 _119;
  int _121;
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
  float _1101;
  float _1102;
  float _1103;
  float _1104;
  float _1138;
  float _1139;
  float _1140;
  float _1141;
  int _1147;
  half _1148;
  float _1149;
  float _1150;
  float _1151;
  float _1152;
  float _1180;
  half _1181;
  float _1190;
  float _1209;
  float _1210;
  float _1217;
  float _1218;
  float _1219;
  float _1220;
  half _1221;
  float _1223;
  float _1224;
  float _1225;
  float _1226;
  half _1227;
  half _1239;
  float _1261;
  float _1580;
  float _1646;
  half _1647;
  float _1648;
  float _1649;
  float _1650;
  int _1651;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  bool _1710;
  bool _1713;
  bool _1714;
  float _1732;
  float _1743;
  float _1744;
  float _1754;
  float _1755;
  half _1756;
  half _1757;
  half _1758;
  half _1759;
  half _1760;
  float _1772;
  bool _1795;
  float _1804;
  float _1845;
  float _1846;
  float _1934;
  float _2012;
  float _2191;
  float _2192;
  float _2193;
  float _2194;
  int _2195;
  float _2358;
  int _2359;
  float _2416;
  float _2428;
  float _2461;
  float _2548;
  float _2549;
  float _2550;
  float _2551;
  float _2553;
  float _2554;
  float _2555;
  float _2556;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2564;
  float _2589;
  float _2614;
  bool _2626;
  half _2669;
  int _2670;
  float _2671;
  float _2672;
  float _2673;
  float _2691;
  float _2795;
  float _2814;
  float _2818;
  float _2842;
  float _2948;
  bool _2949;
  float _2950;
  float _2967;
  float _2976;
  float _2993;
  float _3107;
  int _3108;
  int _3109;
  float _3110;
  float _3111;
  float _3112;
  float _3113;
  float _3258;
  float _3259;
  float _3260;
  float _3261;
  float _3332;
  float _3345;
  float _3346;
  float _3347;
  float _3401;
  float _3402;
  float _3466;
  float _3467;
  float _3468;
  float _3537;
  float _3538;
  float _3539;
  float _3554;
  float _3555;
  float _3556;
  float _3557;
  float _3558;
  bool _3620;
  bool _3621;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  float _3728;
  float _3731;
  float _3732;
  float _3733;
  float _3734;
  float _3769;
  float _3770;
  float _3771;
  float _3786;
  float _3787;
  float _3788;
  float _3789;
  float _3818;
  float _3819;
  float _3820;
  float _3821;
  float _3822;
  half _3829;
  half _3830;
  half _3831;
  half _3832;
  half _3833;
  float _3834;
  float _3840;
  half _3841;
  half _3842;
  half _3843;
  half _3844;
  half _3845;
  float _3846;
  float _3847;
  float _3848;
  float _3849;
  float _3850;
  float _3851;
  half _3892;
  half _3893;
  half _3894;
  float _3909;
  float _3910;
  float _3911;
  float _3935;
  float _3969;
  float _3993;
  float _4058;
  float _4156;
  float _4157;
  float _4158;
  bool _4218;
  bool _4238;
  bool _4240;
  bool _4241;
  float _4264;
  int _4265;
  float _4266;
  float _4267;
  float _4268;
  float _4269;
  float _4315;
  float _4352;
  float _4359;
  float _4360;
  float _4361;
  bool _4385;
  bool _4388;
  bool _4389;
  float _4406;
  float _4407;
  float _4408;
  float _4449;
  float _4591;
  float _4757;
  float _4758;
  float _4759;
  float _4760;
  float _4761;
  float _4762;
  float _4763;
  float _4764;
  float _4765;
  float _4937;
  float _4938;
  float _4939;
  float _4940;
  float _4941;
  float _4942;
  float _4943;
  float _4944;
  float _4945;
  float _5035;
  float _5036;
  float _5037;
  float _5076;
  float _5077;
  float _5078;
  float _5081;
  float _5082;
  float _5083;
  float _5109;
  float _5110;
  float _5111;
  float _5112;
  float _5113;
  float _5114;
  float _5180;
  float _5181;
  float _5182;
  float _5183;
  float _5184;
  float _5185;
  float _5186;
  float _5187;
  float _5219;
  float _5220;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float _5225;
  float _5226;
  float _5227;
  float _5228;
  float _5229;
  float _5241;
  float _5242;
  float _5243;
  float _5255;
  float _5256;
  float _5257;
  float _5571;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5601;
  float _5602;
  float _5603;
  float _5604;
  float _5605;
  float _5616;
  float _5617;
  float _5618;
  float _5619;
  float _5620;
  float _5621;
  float _5622;
  float _5623;
  float _5624;
  float _5625;
  float _5626;
  float _5627;
  float _5641;
  float _5642;
  float _5757;
  float _5758;
  float _5759;
  float _5760;
  float _5761;
  float _5762;
  float _5763;
  float _5764;
  float _5765;
  float _5809;
  float _5831;
  float _5890;
  float _5925;
  float _5926;
  float _6021;
  float _6022;
  float _6023;
  bool _6039;
  half _6040;
  half _6041;
  half _6042;
  float _6104;
  float _6105;
  float _6106;
  float _6145;
  float _6146;
  float _6147;
  float _6190;
  float _6191;
  float _6192;
  float _6349;
  float _6350;
  float _6351;
  bool _6363;
  float _6393;
  float _6394;
  float _6395;
  float _6415;
  float _6416;
  float _6417;
  float _6432;
  float _6433;
  float _6434;
  float _6453;
  float _6454;
  float _6455;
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
  int _500;
  int _501;
  int4 _534;
  int _539;
  int _543;
  int _547;
  int _551;
  float _561;
  float _562;
  float _563;
  float _564;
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
  float4 _1095;
  uint _1123;
  int _1125;
  float4 _1132;
  bool _1154;
  bool _1155;
  bool _1156;
  float _1162;
  float _1165;
  float _1193;
  float _1194;
  float _1196;
  float _1197;
  float _1198;
  float _1212;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1262;
  float _1266;
  float _1267;
  float _1268;
  float _1269;
  float _1273;
  float _1281;
  float _1285;
  float _1288;
  float _1289;
  float _1290;
  float _1291;
  float _1295;
  float _1296;
  float _1307;
  float _1312;
  float _1313;
  float _1317;
  float _1318;
  float _1322;
  float _1334;
  float _1338;
  float _1360;
  float _1370;
  float _1371;
  float _1372;
  float _1381;
  float2 _1390;
  float2 _1393;
  float2 _1396;
  float _1401;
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
  float _1428;
  float _1429;
  float _1430;
  float _1431;
  float _1432;
  float _1433;
  float _1441;
  float _1442;
  float _1443;
  float _1444;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1453;
  float _1463;
  float _1486;
  float _1490;
  float _1494;
  float _1512;
  float _1519;
  float _1520;
  float _1521;
  float _1530;
  float _1537;
  float _1544;
  float _1572;
  float _1573;
  float _1574;
  float _1575;
  float _1590;
  float _1591;
  float _1592;
  float4 _1594;
  float4 _1601;
  float4 _1611;
  float4 _1621;
  float _1664;
  float _1665;
  float _1666;
  half2 _1668;
  half2 _1675;
  half2 _1684;
  half2 _1693;
  float _1700;
  bool _1707;
  bool _1719;
  bool _1720;
  float _1722;
  bool _1725;
  bool _1727;
  uint _1734;
  half _1745;
  bool _1749;
  int _1761;
  bool _1762;
  bool _1763;
  bool _1764;
  float _1765;
  float _1766;
  float _1767;
  float _1768;
  float _1773;
  int _1774;
  bool _1775;
  float _1832;
  float2 _1839;
  float _1848;
  float _1849;
  float _1850;
  float _1851;
  float _1852;
  float _1860;
  float _1866;
  float _1867;
  int _1870;
  int _1871;
  float _1872;
  float _1873;
  float _1878;
  float _1879;
  int4 _1881;
  int _1904;
  float _1942;
  float _1943;
  float _1944;
  float _1945;
  float _1949;
  float _1966;
  float _1967;
  float _1970;
  bool _1985;
  float _1987;
  float _1989;
  bool _1993;
  float _2018;
  float _2023;
  float _2024;
  float _2025;
  float _2026;
  float _2027;
  float _2028;
  float _2029;
  float _2030;
  float _2032;
  float _2045;
  float _2046;
  float _2047;
  float _2048;
  int _2050;
  int _2051;
  int _2052;
  int _2053;
  bool _2075;
  int _2077;
  bool _2079;
  int _2081;
  bool _2083;
  int _2085;
  bool _2087;
  bool _2100;
  bool _2102;
  bool _2111;
  bool _2133;
  int4 _2197;
  float _2216;
  float _2217;
  float _2218;
  float _2220;
  float _2225;
  float _2240;
  float _2241;
  float _2242;
  float _2244;
  float _2249;
  float _2264;
  float _2265;
  float _2266;
  float _2268;
  float _2273;
  float _2288;
  float _2289;
  float _2290;
  float _2292;
  float _2297;
  float _2300;
  float _2317;
  float _2318;
  float _2319;
  float _2320;
  float _2325;
  float _2327;
  float _2329;
  float _2331;
  float _2333;
  float _2334;
  float _2335;
  float _2336;
  int _2339;
  int _2340;
  int _2348;
  int _2350;
  float _2369;
  uint _2370;
  half4 _2372;
  uint _2377;
  half4 _2378;
  half4 _2383;
  half4 _2388;
  float _2393;
  float _2402;
  float _2407;
  float _2420;
  float _2423;
  bool _2424;
  bool _2429;
  float _2430;
  float4 _2433;
  float _2438;
  float _2441;
  float _2443;
  float _2444;
  float _2445;
  float _2446;
  float _2503;
  float _2520;
  float _2521;
  float _2522;
  float _2527;
  float _2543;
  float _2571;
  float _2572;
  float _2573;
  float _2580;
  float _2581;
  float _2582;
  float _2590;
  float _2596;
  float _2606;
  float _2607;
  float _2608;
  float _2609;
  bool _2618;
  bool _2628;
  half _2631;
  uint _2654;
  int _2656;
  float4 _2663;
  float _2674;
  float _2675;
  float _2679;
  float _2682;
  float _2695;
  float _2713;
  float _2717;
  float _2721;
  float _2723;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2736;
  float _2737;
  int _2746;
  bool _2749;
  float _2751;
  float _2752;
  float _2753;
  float _2754;
  float _2755;
  float _2760;
  float _2786;
  float _2797;
  float _2803;
  float _2824;
  float _2828;
  float _2843;
  float _2844;
  float _2857;
  float _2858;
  float _2859;
  float _2860;
  float _2877;
  float _2878;
  float _2879;
  float _2880;
  float _2900;
  float _2916;
  float _2918;
  float _2934;
  float _2951;
  float _2952;
  bool _2954;
  float _2972;
  float _2994;
  bool _2996;
  float _3007;
  float _3008;
  int _3011;
  int _3012;
  float _3013;
  float _3014;
  float _3015;
  float _3016;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3022;
  int4 _3044;
  int _3051;
  float _3080;
  float _3081;
  float _3082;
  float _3083;
  uint _3114;
  half4 _3116;
  uint _3129;
  half4 _3130;
  half4 _3147;
  half4 _3164;
  float _3193;
  float _3195;
  float _3197;
  float _3199;
  float _3200;
  float _3209;
  float _3216;
  float _3217;
  float _3219;
  float _3226;
  float _3269;
  float _3270;
  float _3271;
  float _3272;
  float _3285;
  float _3295;
  float _3296;
  float _3297;
  float _3307;
  float _3312;
  bool _3313;
  int _3315;
  bool _3335;
  float _3336;
  float _3337;
  float _3338;
  float _3339;
  float _3349;
  float _3350;
  float _3351;
  bool _3353;
  float _3354;
  float _3355;
  float _3356;
  float2 _3371;
  float2 _3377;
  float _3384;
  float _3385;
  float _3387;
  float _3395;
  float _3397;
  float _3404;
  float _3407;
  float _3408;
  float _3410;
  float _3418;
  float _3419;
  float _3420;
  float4 _3425;
  float _3429;
  float _3430;
  float _3431;
  float _3433;
  float _3437;
  float _3438;
  float _3439;
  float _3441;
  float2 _3454;
  float _3461;
  float _3474;
  float2 _3479;
  float2 _3484;
  float _3488;
  float _3490;
  float _3507;
  float _3511;
  float _3512;
  float _3513;
  float _3520;
  float2 _3544;
  float _3561;
  float _3568;
  float _3569;
  float _3570;
  float _3591;
  float4 _3601;
  bool _3631;
  float4 _3653;
  float _3669;
  float _3672;
  float _3685;
  float _3686;
  float _3687;
  float _3692;
  float _3697;
  float _3708;
  float _3726;
  float _3738;
  bool _3739;
  float _3742;
  float _3790;
  float _3791;
  float _3792;
  float _3797;
  float _3800;
  float _3807;
  float _3808;
  half4 _3853;
  float _3858;
  float _3859;
  float _3860;
  uint _3864;
  float _3880;
  float _3881;
  float _3882;
  float _3884;
  bool _3897;
  float _4000;
  float _4001;
  float _4002;
  float _4003;
  float _4009;
  float _4014;
  float _4020;
  float _4028;
  float _4035;
  float2 _4063;
  float _4085;
  float _4103;
  float _4104;
  float _4105;
  float _4121;
  float _4129;
  float _4141;
  float _4144;
  float _4150;
  float _4178;
  float _4180;
  float _4187;
  float _4188;
  float _4189;
  float _4190;
  float _4210;
  float _4211;
  float _4212;
  float _4220;
  float _4221;
  bool _4224;
  bool _4227;
  bool _4235;
  float _4248;
  float _4249;
  float _4250;
  uint16_t _4252;
  bool _4272;
  float _4276;
  float _4277;
  float _4278;
  float _4279;
  float _4290;
  float _4295;
  float _4296;
  float _4297;
  float _4299;
  float _4300;
  float _4301;
  float _4302;
  bool _4305;
  float _4307;
  bool _4308;
  float _4321;
  float _4331;
  float _4332;
  float _4333;
  float _4334;
  int _4335;
  bool _4336;
  bool _4339;
  float _4353;
  float _4362;
  float _4363;
  bool _4365;
  float _4367;
  float _4368;
  float _4369;
  float _4394;
  float _4409;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4415;
  float _4417;
  float _4418;
  float _4419;
  float _4420;
  float _4421;
  float _4422;
  float _4424;
  float _4426;
  float _4427;
  float _4429;
  bool _4430;
  bool _4431;
  bool _4432;
  float _4434;
  float _4463;
  float _4467;
  float4 _4472;
  float _4479;
  float _4480;
  float _4481;
  float _4482;
  float _4493;
  float _4494;
  float _4500;
  float _4504;
  float _4505;
  float _4506;
  float _4510;
  float _4511;
  float _4512;
  float _4519;
  float _4523;
  float _4532;
  float _4541;
  float _4544;
  float _4545;
  float _4546;
  float _4547;
  float _4548;
  float _4552;
  float _4553;
  float _4554;
  float _4555;
  float _4557;
  float _4563;
  float _4569;
  float _4570;
  float _4576;
  float _4579;
  float _4595;
  float _4604;
  float _4609;
  float _4615;
  float _4616;
  float _4620;
  float _4621;
  float _4626;
  float _4638;
  float _4642;
  float _4652;
  float _4653;
  float _4657;
  float _4659;
  float _4660;
  float _4676;
  float _4683;
  float _4693;
  float _4704;
  float _4709;
  float _4728;
  float _4730;
  float _4732;
  float _4734;
  float _4741;
  float _4742;
  float _4743;
  float _4753;
  float _4754;
  float _4755;
  bool _4767;
  bool _4768;
  bool _4769;
  float _4784;
  float _4790;
  float _4791;
  float _4792;
  float _4793;
  float _4794;
  float _4795;
  float _4796;
  float _4803;
  float _4816;
  float _4819;
  float _4820;
  float _4822;
  float _4825;
  float _4826;
  float _4827;
  float _4831;
  float _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4836;
  float _4848;
  float _4852;
  float _4856;
  float _4857;
  float _4858;
  float _4859;
  float _4871;
  float _4875;
  float _4891;
  float _4896;
  float _4897;
  float _4907;
  float _4932;
  float _4948;
  float _4949;
  float _4950;
  float _4951;
  float _4954;
  float _4955;
  float _4956;
  float _4961;
  float _4962;
  float _4989;
  float _4992;
  float _4993;
  float _4995;
  float _4998;
  float _4999;
  float _5003;
  float _5004;
  float _5005;
  float _5007;
  float _5008;
  float _5020;
  float _5024;
  float _5045;
  float _5057;
  float _5061;
  float _5068;
  float _5086;
  float _5095;
  float _5117;
  float _5121;
  float _5122;
  float _5123;
  float _5124;
  float _5125;
  float _5126;
  float _5128;
  float _5129;
  float _5130;
  float _5131;
  float _5132;
  float _5133;
  float _5134;
  float _5136;
  float _5138;
  float _5140;
  float _5151;
  float _5154;
  float _5209;
  float _5210;
  float _5211;
  float _5233;
  float _5247;
  float _5259;
  float _5263;
  float _5264;
  float _5266;
  float _5271;
  float _5279;
  float _5285;
  float _5287;
  float _5292;
  float _5307;
  float _5317;
  float _5320;
  float _5322;
  float _5338;
  float _5339;
  float _5340;
  float _5346;
  float2 _5355;
  float2 _5358;
  float2 _5361;
  float _5370;
  float _5371;
  float _5372;
  float _5373;
  float _5374;
  float _5375;
  float _5376;
  float _5377;
  float _5378;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5383;
  float _5384;
  float _5385;
  float _5386;
  float _5387;
  float _5397;
  float _5398;
  float _5399;
  float _5400;
  float _5401;
  float _5402;
  float _5410;
  float _5411;
  float _5412;
  float _5413;
  float _5415;
  float _5416;
  float _5417;
  float _5418;
  float _5419;
  float _5420;
  float _5424;
  float _5425;
  float _5435;
  float _5458;
  float _5462;
  float _5466;
  float _5484;
  float _5491;
  float _5492;
  float _5493;
  float _5497;
  float _5504;
  float _5511;
  float _5519;
  float _5540;
  float _5572;
  float _5582;
  float _5606;
  float _5607;
  float _5608;
  float _5610;
  float _5612;
  float _5614;
  float _5635;
  float _5637;
  float _5644;
  float _5647;
  float _5648;
  float _5650;
  float4 _5658;
  float _5662;
  float _5663;
  float _5664;
  float _5666;
  float _5670;
  float _5671;
  float _5672;
  float _5674;
  float _5675;
  float _5676;
  float _5677;
  float _5689;
  float _5690;
  float _5693;
  float _5694;
  float _5708;
  float _5710;
  float _5712;
  float _5713;
  float _5715;
  float _5731;
  float _5738;
  float _5743;
  float _5772;
  float _5773;
  float _5774;
  uint _5777;
  bool _5792;
  float _5844;
  float _5857;
  float _5861;
  float _5862;
  float _5863;
  float _5866;
  half _5880;
  float _5881;
  float _5882;
  float _5883;
  float _5891;
  float _5897;
  float _5904;
  float _5905;
  float _5906;
  float _5907;
  float _5908;
  float _5909;
  float2 _5921;
  float _5930;
  float _5931;
  float _5932;
  float _5934;
  float _5941;
  float _5942;
  float _5943;
  float _5960;
  float _5961;
  float _5962;
  float _5963;
  float _5974;
  half _5984;
  half _5985;
  half _5986;
  float _5996;
  float _6004;
  float _6043;
  float _6044;
  float _6045;
  float _6049;
  float _6050;
  float _6051;
  float _6080;
  float _6081;
  float _6082;
  float _6083;
  float _6096;
  float _6097;
  float _6098;
  float _6116;
  float _6117;
  float _6118;
  float _6120;
  float _6121;
  float _6122;
  float _6123;
  float _6124;
  float _6125;
  float _6129;
  float _6130;
  float _6131;
  float _6135;
  float _6136;
  float _6137;
  bool _6150;
  float _6152;
  float _6165;
  float _6166;
  float _6167;
  float _6168;
  float _6169;
  float _6170;
  float _6174;
  float _6175;
  float _6176;
  float _6180;
  float _6181;
  float _6182;
  float _6215;
  float _6216;
  float _6223;
  float _6224;
  float _6225;
  float _6231;
  float _6235;
  float _6239;
  float _6240;
  float _6249;
  float _6250;
  float _6251;
  float _6253;
  int _6257;
  int _6258;
  float _6278;
  float _6279;
  float _6291;
  float3 _6293;
  float _6303;
  float _6304;
  float _6305;
  float _6311;
  float _6315;
  float _6322;
  float _6323;
  float _6324;
  float3 _6329;
  float _6336;
  float _6337;
  float _6338;
  float _6400;
  float _6404;
  float _6418;
  float _6419;
  float _6420;
  float _6425;
  float _6426;
  float _6427;
  float _6443;
  float _6444;
  float _6448;
  int _60[4];
  _74 = (int)(SV_GroupID.x) & 15;
  _75 = (uint)((uint)(_74)) >> 2;
  _83 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _60[0] = _83.x;
  _60[1] = _83.y;
  _60[2] = _83.z;
  _60[3] = _83.w;
  _93 = _60[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _97 = select((((int)(SV_GroupID.x) & 16) == 0), _93, ((uint)((uint)(_93)) >> 16));
  _103 = (uint)((uint)((uint)((int)((int)(_74) - (int)((int)(_75) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_97)) << 5)) & 8160));
  _105 = (uint)((uint)((uint)((int)(_75) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_97)) >> 3) & 8160));
  _106 = (float)((uint)((uint)(_103)));
  _107 = (float)((uint)((uint)(_105)));
  _108 = _106 + 0.5f;
  _109 = _107 + 0.5f;
  _113 = _108 * _bufferSizeAndInvSize.z;
  _114 = _109 * _bufferSizeAndInvSize.w;
  _116 = __3__36__0__0__g_depth.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_depth_load]
  _119 = __3__36__0__0__g_stencil.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _121 = _119.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _124 = max(1e-07f, _116.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _125 = _nearFarProj.x / _124;
  _130 = ((_116.x < 1e-07f) || (_116.x == 1.0f)) || (_121 == 10);
  _131 = (float)((bool)(_130));
  _132 = QuadReadLaneAt(_131, 0);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_131, 1);
  _135 = !(_134 == 0.0f);
  _136 = QuadReadLaneAt(_131, 2);
  _137 = !(_136 == 0.0f);
  _138 = QuadReadLaneAt(_131, 3);
  _139 = !(_138 == 0.0f);
  if (!(((_133 && _135) && _137) && _139)) {
    _146 = ((_133 || _135) || _137) || _139;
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
    if ((uint)((int)(_121) + (int)(-65)) < (uint)2) {
      _513 = _176;
      _514 = _208;
      _515 = _209;
      _516 = _210;
      _524 = _513;
      _525 = _514;
      _526 = _515;
      _527 = _516;
      _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
      _529 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_105)))) + (uint)(-1))) >> 1);
      _530 = _113;
      _531 = _114;
    } else {
      _318 = (_121 == 29);
      _320 = select(((_121 == 24) || _318), 0.0f, _176);
      if (_318) {
        _338 = (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((int)(_105)))) + ((float)((int)(_103))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _346 = (uint)((uint)((((int)((uint)((uint)((uint)(_338)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_338)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_338)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
        _500 = (int)(min(max(((((saturate(1.0f - (_125 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_471)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.x * 0.5f) + -2.0f)));
        _501 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_105)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.y * 0.5f) + -2.0f)));
        _524 = _320;
        _525 = _287;
        _526 = _288;
        _527 = _289;
        _528 = _500;
        _529 = _501;
        _530 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((int)(_500))) + 0.5f));
        _531 = ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((int)(_501))) + 0.5f));
      } else {
        _513 = _320;
        _514 = _287;
        _515 = _288;
        _516 = _289;
        _524 = _513;
        _525 = _514;
        _526 = _515;
        _527 = _516;
        _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
        _529 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_105)))) + (uint)(-1))) >> 1);
        _530 = _113;
        _531 = _114;
      }
    }
    _534 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_530, _531));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _539 = (uint)((uint)(_534.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _543 = (uint)((uint)(_534.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _547 = (uint)((uint)(_534.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _551 = (uint)((uint)(_534.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _561 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_534.w & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _562 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_534.z & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _563 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_534.x & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _564 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_534.y & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _578 = (max(0.0f, (_125 + -1.0f)) * 0.05f) * _temporalReprojectionParams.y;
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
    if ((uint)_121 > (uint)11) {
      if (!((_121 == 40) || (((uint)_121 < (uint)21) || (_121 == 107)))) {
        _642 = false;
        _643 = (_121 == 29);
      } else {
        _642 = true;
        _643 = true;
      }
    } else {
      if (!(_211 == 6)) {
        _642 = false;
        _643 = (_121 == 29);
      } else {
        _642 = true;
        _643 = true;
      }
    }
    _645 = _125 * _125;
    _650 = (_645 * 0.2f) + 1.0f;
    _652 = select(_643, -7.213475f, -72.13475f) * (1.0f / ((select(_643, 0.05f, 0.01f) * _645) + 1.0f));
    _679 = (_211 == 66) || (_121 == 53);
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
    _833 = ((select(((_561 > 1e+06f) || (_587 > _650)), 0.0f, exp2(_652 * _587)) * ((float)((bool)(!(_679 ^ (((_539 & 126) == 66) || (_591 == 53))))))) * _822) * _830;
    _836 = ((select(((_562 > 1e+06f) || (_588 > _650)), 0.0f, exp2(_652 * _588)) * ((float)((bool)(!(_679 ^ (((_543 & 126) == 66) || (_592 == 53))))))) * _823) * _830;
    _839 = ((select(((_563 > 1e+06f) || (_589 > _650)), 0.0f, exp2(_652 * _589)) * ((float)((bool)(!(_679 ^ (((_547 & 126) == 66) || (_593 == 53))))))) * _824) * _830;
    _842 = ((select(((_564 > 1e+06f) || (_590 > _650)), 0.0f, exp2(_652 * _590)) * ((float)((bool)(!(_679 ^ (((_551 & 126) == 66) || (_594 == 53))))))) * _825) * _830;
    if (_808) {
      _873 = abs(((((float)((int)(_103))) * 0.5f) + -0.25f) - ((float)((int)(_528))));
      _874 = abs(((((float)((int)(_105))) * 0.5f) + -0.25f) - ((float)((int)(_529))));
    } else {
      _873 = (((float)((uint)((uint)((uint)((uint)(_103)) - (uint)((uint)((uint)(_528)) << 1)) - (uint)((uint)(_frameNumber.x & 1))))) * 0.5f);
      _874 = (((float)((uint)((uint)((uint)((uint)(_105)) - (uint)((uint)((uint)(_529)) << 1)) - (uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) * 0.5f);
    }
    _875 = saturate(_873);  // [sem: _873_sat]
    _876 = saturate(_874);  // [sem: _874_sat]
    _877 = 1.0f - _875;
    _878 = 1.0f - _876;
    _879 = _878 * _877;
    _880 = _878 * _875;
    _881 = _877 * _876;
    _882 = _876 * _875;
    _891 = (_121 != 29) && ((_842 == 0.0f) && ((_839 == 0.0f) && ((_833 == 0.0f) && (_836 == 0.0f))));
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
    _925 = (float)((bool)(((((_594 == 40) || ((_594 == 6) || ((_594 == 107) || ((uint)((int)(_594) + (int)(-12)) < (uint)9)))) || (((_593 == 40) || ((_593 == 6) || ((_593 == 107) || ((uint)((int)(_593) + (int)(-12)) < (uint)9)))) || (((_591 == 40) || ((_591 == 6) || ((_591 == 107) || ((uint)((int)(_591) + (int)(-12)) < (uint)9)))) || ((_592 == 40) || ((_592 == 6) || ((_592 == 107) || ((uint)((int)(_592) + (int)(-12)) < (uint)9))))))) || _642) && (_912 < 0.0001f)));
    _934 = ((_879 - _918) * _925) + _918;
    _935 = ((_880 - _919) * _925) + _919;
    _936 = ((_881 - _920) * _925) + _920;
    _937 = ((_882 - _921) * _925) + _921;
    half4 _939 = __3__36__0__0__g_diffuseResult.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _949 = (uint)((uint)(_528)) + (uint)(1);
    half4 _950 = __3__36__0__0__g_diffuseResult.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _963 = (uint)((uint)(_529)) + (uint)(1);
    half4 _964 = __3__36__0__0__g_diffuseResult.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    half4 _977 = __3__36__0__0__g_diffuseResult.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _987 = (((float(_950.x) * _935) + (float(_939.x) * _934)) + (float(_964.x) * _936)) + (float(_977.x) * _937);
    _988 = (((float(_950.y) * _935) + (float(_939.y) * _934)) + (float(_964.y) * _936)) + (float(_977.y) * _937);
    _989 = (((float(_950.z) * _935) + (float(_939.z) * _934)) + (float(_964.z) * _936)) + (float(_977.z) * _937);
    _991 = __3__36__0__0__g_specularResult.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _998 = __3__36__0__0__g_specularResult.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1008 = __3__36__0__0__g_specularResult.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1018 = __3__36__0__0__g_specularResult.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1035 = ((uint)((int)(_121) + (int)(-27)) < (uint)2) || ((_121 == 26) || (((uint)((int)(_121) + (int)(-105)) < (uint)2) || _190));
    _1037 = (_113 * 2.0f) + -1.0f;
    _1039 = 1.0f - (_114 * 2.0f);
    _1075 = mad((_invViewProjRelative[3].z), _124, mad((_invViewProjRelative[3].y), _1039, ((_invViewProjRelative[3].x) * _1037))) + (_invViewProjRelative[3].w);
    _1076 = (mad((_invViewProjRelative[0].z), _124, mad((_invViewProjRelative[0].y), _1039, ((_invViewProjRelative[0].x) * _1037))) + (_invViewProjRelative[0].w)) / _1075;
    _1077 = (mad((_invViewProjRelative[1].z), _124, mad((_invViewProjRelative[1].y), _1039, ((_invViewProjRelative[1].x) * _1037))) + (_invViewProjRelative[1].w)) / _1075;
    _1078 = (mad((_invViewProjRelative[2].z), _124, mad((_invViewProjRelative[2].y), _1039, ((_invViewProjRelative[2].x) * _1037))) + (_invViewProjRelative[2].w)) / _1075;
    _1080 = rsqrt(dot(float3(_1076, _1077, _1078), float3(_1076, _1077, _1078)));  // [sem: invLength]
    _1081 = _1080 * _1076;
    _1082 = _1080 * _1077;
    _1083 = _1080 * _1078;
    _1084 = (_121 == 33);
    _1086 = (_121 == 54);
    _1090 = (_121 == 55);
    if (((_211 == 64) || (_1086 || (_1084 || _679))) || (_1090 || _1035)) {
      _1095 = __3__36__0__0__g_character.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_character_load]
      _1101 = _1095.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = _1095.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = _1095.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = _1095.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1101 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_1084) {
      if (_1086) {
        if ((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 112) == 0) {
          _1147 = 52;
          _1148 = _524;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
        } else {
          _1123 = (uint)((_1103 * 255.0f) + 0.5f);
          _1125 = ((uint)((uint)(_1123)) >> 4) & 7;
          if (!(_1125 == 0)) {
            _1132 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1125) + (int)(1)))];
            _1138 = min((1.0f - _1132.y), _1132.x);
            _1139 = (((float)((uint)((uint)(_1123 & 15)))) * 0.06666667f);
            _1140 = _1132.y;
            _1141 = _1132.x;
          } else {
            _1138 = 0.0f;
            _1139 = 0.0f;
            _1140 = 0.0f;
            _1141 = 0.0f;
          }
          _1147 = _121;
          _1148 = (half)(half(_effectiveMetallicForVelvet * _1141));
          _1149 = _1138;
          _1150 = _1139;
          _1151 = _1140;
          _1152 = _1141;
        }
      } else {
        if (_1090) {
          if ((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 127) == 0) {
            _1147 = 52;
            _1148 = _524;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
          } else {
            _1147 = 55;
            _1148 = _524;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
          }
        } else {
          _1147 = _121;
          _1148 = _524;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
        }
      }
    } else {
      _1123 = (uint)((_1103 * 255.0f) + 0.5f);
      _1125 = ((uint)((uint)(_1123)) >> 4) & 7;
      if (!(_1125 == 0)) {
        _1132 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1125) + (int)(1)))];
        _1138 = min((1.0f - _1132.y), _1132.x);
        _1139 = (((float)((uint)((uint)(_1123 & 15)))) * 0.06666667f);
        _1140 = _1132.y;
        _1141 = _1132.x;
      } else {
        _1138 = 0.0f;
        _1139 = 0.0f;
        _1140 = 0.0f;
        _1141 = 0.0f;
      }
      _1147 = _121;
      _1148 = (half)(half(_effectiveMetallicForVelvet * _1141));
      _1149 = _1138;
      _1150 = _1139;
      _1151 = _1140;
      _1152 = _1141;
    }
    _1154 = ((_1147 & 126) == 66);
    _1155 = (_1147 == 53);
    _1156 = _1155 || _1154;
    if (_1156) {
      _1162 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
      _1165 = float(_1148);
      if (_1155 || (_1147 == 67)) {
        if (!(_1165 > (frac(frac(dot(float2(((_1162 * 32.665f) + _106), ((_1162 * 11.815f) + _107)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1155) {
            _1190 = 1.0f;
            _1193 = (_1101 * 2.0f) + -1.0f;
            _1194 = (_1102 * 2.0f) + -1.0f;
            _1196 = 1.0f - abs(_1193);
            _1197 = abs(_1194);
            _1198 = _1196 - _1197;
            if (!(_1198 >= 0.0f)) {
              _1209 = ((1.0f - _1197) * select((_1193 >= 0.0f), 1.0f, -1.0f));
              _1210 = (_1196 * select((_1194 >= 0.0f), 1.0f, -1.0f));
            } else {
              _1209 = _1193;
              _1210 = _1194;
            }
            _1212 = rsqrt(dot(float3(_1209, _1210, _1198), float3(_1209, _1210, _1198)));  // [sem: invLength]
            _1223 = _1190;
            _1224 = (_1212 * _1209);
            _1225 = (_1212 * _1210);
            _1226 = (_1212 * _1198);
            _1227 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1239 = (half)(saturate((half)(_281 + 0.15002441h)));
              } else {
                _1239 = _281;
              }
            } else {
              _1239 = _281;
            }
            _1240 = float(_1239);
            _1241 = float(_311);
            _1242 = float(_312);
            _1243 = float(_313);
            _1244 = -0.0f - _1081;
            _1245 = -0.0f - _1082;
            _1246 = -0.0f - _1083;
            _1261 = (((asfloat(_globalLightParams.z) * _1240) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
            _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
            _1266 = _1244 - (_1262 * _1224);
            _1267 = _1245 - (_1262 * _1225);
            _1268 = _1246 - (_1262 * _1226);
            _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
            _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
            _1281 = _1240 * _1240;
            _1285 = saturate(_variableRateShadingParams.z * _1281);  // [sem: expr_sat]
            _1288 = saturate(_variableRateShadingParams.w * _1281);  // [sem: expr_sat]
            _1289 = log2(_1241);
            _1290 = log2(_1242);
            _1291 = log2(_1243);
            _1295 = _1262 * 2.0f;
            _1296 = _1295 - _1261;
            _1307 = (1.3870968f - (_1273 * 0.516129f)) * sqrt(saturate((_1273 * 0.5f) + 0.5f));
            _1312 = 1.0f - sqrt(saturate(1.0f - (_1307 * _1307)));
            _1313 = _1312 * _1312;
            _1317 = 0.9534794f - ((_1313 * _1313) * (_1312 * 0.9534794f));
            _1318 = _1307 * 0.6451613f;
            _1322 = sqrt(1.0f - (_1318 * _1318)) * 0.5f;
            _1334 = ((_1317 * _1317) * (exp2((((_1296 * _1296) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f))) * exp2(-5.741926f - (_1273 * 5.265837f));
            _1338 = _1295 - (_debugNormal.y * _1261);
            _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
            _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
            _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
            _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
            _1401 = min(0.99f, _1390.x);
            _1402 = min(0.99f, _1393.x);
            _1403 = min(0.99f, _1396.x);
            _1404 = min(0.99f, _1390.y);
            _1405 = min(0.99f, _1393.y);
            _1406 = min(0.99f, _1396.y);
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1403 * _1403;
            _1410 = _1404 * _1404;
            _1411 = _1405 * _1405;
            _1412 = _1406 * _1406;
            _1413 = _1410 * _1404;
            _1414 = _1411 * _1405;
            _1415 = _1412 * _1406;
            _1416 = 1.0f - _1407;
            _1417 = 1.0f - _1408;
            _1418 = 1.0f - _1409;
            _1428 = _1416 * _1416;
            _1429 = _1417 * _1417;
            _1430 = _1418 * _1418;
            _1431 = _1428 * _1416;
            _1432 = _1429 * _1417;
            _1433 = _1430 * _1418;
            _1441 = min(max(_1240, 0.18f), 0.6f);
            _1442 = _1441 * _1441;
            _1443 = _1442 * 0.25f;
            _1444 = _1442 * 4.0f;
            _1446 = (_1402 + _1401) + _1403;
            _1447 = _1401 / _1446;
            _1448 = _1402 / _1446;
            _1449 = _1403 / _1446;
            _1450 = dot(float3(_1442, _1443, _1444), float3(_1447, _1448, _1449));
            _1451 = _1450 * _1450;
            _1452 = asin(min(max(_1262, -1.0f), 1.0f));
            _1453 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1447, _1448, _1449));
            _1463 = _1453 * _1453;
            _1486 = (_1405 + _1404) + _1406;
            _1490 = dot(float3(_1442, _1443, _1444), float3((_1404 / _1486), (_1405 / _1486), (_1406 / _1486)));
            _1494 = sqrt((_1490 * _1490) + (_1451 * 2.0f));
            _1512 = (_1490 * 3.0f) + (_1450 * 2.0f);
            _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1413) + _1404);
            _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1414) + _1405);
            _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1415) + _1406);
            _1530 = _1452 - (((_1463 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
            _1537 = _1452 - (((_1463 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
            _1544 = _1452 - (((_1463 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
            _1572 = exp2((((_1452 * _1452) * -0.5f) / _1451) * 1.442695f) * 0.7f;
            _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1530 * _1530) * -0.5f) / ((_1519 * _1519) + _1451)) * 1.442695f)) + ((((_1390.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1572;
            _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1537 * _1537) * -0.5f) / ((_1520 * _1520) + _1451)) * 1.442695f)) + ((((_1393.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1572;
            _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1544 * _1544) * -0.5f) / ((_1521 * _1521) + _1451)) * 1.442695f)) + ((((_1396.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1572;
            if (!(_1147 == 67)) {
              _1580 = max(0.1f, _1223);
            } else {
              _1580 = 1.0f;
            }
            _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
            _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
            _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
            _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1646 = _1223;
            _1647 = _1227;
            _1648 = _1224;
            _1649 = _1225;
            _1650 = _1226;
            _1651 = _1147;
            _1652 = (min(30000.0f, (_exposure4.x * (((((_1601.x * _935) + (_1594.x * _934)) + (_1611.x * _936)) + (_1621.x * _937)) / _1590))) + _987);
            _1653 = (min(30000.0f, (_exposure4.x * (((((_1601.y * _935) + (_1594.y * _934)) + (_1611.y * _936)) + (_1621.y * _937)) / _1591))) + _988);
            _1654 = (min(30000.0f, (_exposure4.x * (((((_1601.z * _935) + (_1594.z * _934)) + (_1611.z * _936)) + (_1621.z * _937)) / _1592))) + _989);
            _1655 = _1590;
            _1656 = _1591;
            _1657 = _1592;
          } else {
            if (_1154) {
              _1217 = _1165;
              _1218 = ((_1101 * 2.0f) + -1.0f);
              _1219 = ((_1102 * 2.0f) + -1.0f);
              _1220 = ((_1103 * 2.0f) + -1.0f);
              _1221 = 0.0h;
              _1223 = _1217;
              _1224 = _1218;
              _1225 = _1219;
              _1226 = _1220;
              _1227 = _1221;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1239 = (half)(saturate((half)(_281 + 0.15002441h)));
                } else {
                  _1239 = _281;
                }
              } else {
                _1239 = _281;
              }
              _1240 = float(_1239);
              _1241 = float(_311);
              _1242 = float(_312);
              _1243 = float(_313);
              _1244 = -0.0f - _1081;
              _1245 = -0.0f - _1082;
              _1246 = -0.0f - _1083;
              _1261 = _bevelParams.y;
              _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
              _1266 = _1244 - (_1262 * _1224);
              _1267 = _1245 - (_1262 * _1225);
              _1268 = _1246 - (_1262 * _1226);
              _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
              _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
              _1281 = _1240 * _1240;
              _1285 = saturate(_variableRateShadingParams.z * _1281);  // [sem: expr_sat]
              _1288 = saturate(_variableRateShadingParams.w * _1281);  // [sem: expr_sat]
              _1289 = log2(_1241);
              _1290 = log2(_1242);
              _1291 = log2(_1243);
              _1295 = _1262 * 2.0f;
              _1296 = _1295 - _1261;
              _1307 = (1.3870968f - (_1273 * 0.516129f)) * sqrt(saturate((_1273 * 0.5f) + 0.5f));
              _1312 = 1.0f - sqrt(saturate(1.0f - (_1307 * _1307)));
              _1313 = _1312 * _1312;
              _1317 = 0.9534794f - ((_1313 * _1313) * (_1312 * 0.9534794f));
              _1318 = _1307 * 0.6451613f;
              _1322 = sqrt(1.0f - (_1318 * _1318)) * 0.5f;
              _1334 = ((_1317 * _1317) * (exp2((((_1296 * _1296) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f))) * exp2(-5.741926f - (_1273 * 5.265837f));
              _1338 = _1295 - (_debugNormal.y * _1261);
              _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
              _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
              _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
              _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
              _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
              _1401 = min(0.99f, _1390.x);
              _1402 = min(0.99f, _1393.x);
              _1403 = min(0.99f, _1396.x);
              _1404 = min(0.99f, _1390.y);
              _1405 = min(0.99f, _1393.y);
              _1406 = min(0.99f, _1396.y);
              _1407 = _1401 * _1401;
              _1408 = _1402 * _1402;
              _1409 = _1403 * _1403;
              _1410 = _1404 * _1404;
              _1411 = _1405 * _1405;
              _1412 = _1406 * _1406;
              _1413 = _1410 * _1404;
              _1414 = _1411 * _1405;
              _1415 = _1412 * _1406;
              _1416 = 1.0f - _1407;
              _1417 = 1.0f - _1408;
              _1418 = 1.0f - _1409;
              _1428 = _1416 * _1416;
              _1429 = _1417 * _1417;
              _1430 = _1418 * _1418;
              _1431 = _1428 * _1416;
              _1432 = _1429 * _1417;
              _1433 = _1430 * _1418;
              _1441 = min(max(_1240, 0.18f), 0.6f);
              _1442 = _1441 * _1441;
              _1443 = _1442 * 0.25f;
              _1444 = _1442 * 4.0f;
              _1446 = (_1402 + _1401) + _1403;
              _1447 = _1401 / _1446;
              _1448 = _1402 / _1446;
              _1449 = _1403 / _1446;
              _1450 = dot(float3(_1442, _1443, _1444), float3(_1447, _1448, _1449));
              _1451 = _1450 * _1450;
              _1452 = asin(min(max(_1262, -1.0f), 1.0f));
              _1453 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1447, _1448, _1449));
              _1463 = _1453 * _1453;
              _1486 = (_1405 + _1404) + _1406;
              _1490 = dot(float3(_1442, _1443, _1444), float3((_1404 / _1486), (_1405 / _1486), (_1406 / _1486)));
              _1494 = sqrt((_1490 * _1490) + (_1451 * 2.0f));
              _1512 = (_1490 * 3.0f) + (_1450 * 2.0f);
              _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1413) + _1404);
              _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1414) + _1405);
              _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1415) + _1406);
              _1530 = _1452 - (((_1463 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
              _1537 = _1452 - (((_1463 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
              _1544 = _1452 - (((_1463 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
              _1572 = exp2((((_1452 * _1452) * -0.5f) / _1451) * 1.442695f) * 0.7f;
              _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1530 * _1530) * -0.5f) / ((_1519 * _1519) + _1451)) * 1.442695f)) + ((((_1390.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1572;
              _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1537 * _1537) * -0.5f) / ((_1520 * _1520) + _1451)) * 1.442695f)) + ((((_1393.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1572;
              _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1544 * _1544) * -0.5f) / ((_1521 * _1521) + _1451)) * 1.442695f)) + ((((_1396.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1572;
              if (!(_1147 == 67)) {
                _1580 = max(0.1f, _1223);
              } else {
                _1580 = 1.0f;
              }
              _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
              _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
              _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
              _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1646 = _1223;
              _1647 = _1227;
              _1648 = _1224;
              _1649 = _1225;
              _1650 = _1226;
              _1651 = _1147;
              _1652 = (min(30000.0f, (_exposure4.x * (((((_1601.x * _935) + (_1594.x * _934)) + (_1611.x * _936)) + (_1621.x * _937)) / _1590))) + _987);
              _1653 = (min(30000.0f, (_exposure4.x * (((((_1601.y * _935) + (_1594.y * _934)) + (_1611.y * _936)) + (_1621.y * _937)) / _1591))) + _988);
              _1654 = (min(30000.0f, (_exposure4.x * (((((_1601.z * _935) + (_1594.z * _934)) + (_1611.z * _936)) + (_1621.z * _937)) / _1592))) + _989);
              _1655 = _1590;
              _1656 = _1591;
              _1657 = _1592;
            } else {
              _1180 = _1165;
              _1181 = 0.0h;
              _1217 = _1180;
              _1218 = _735;
              _1219 = _736;
              _1220 = _737;
              _1221 = _1181;
              _1223 = _1217;
              _1224 = _1218;
              _1225 = _1219;
              _1226 = _1220;
              _1227 = _1221;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1239 = (half)(saturate((half)(_281 + 0.15002441h)));
                } else {
                  _1239 = _281;
                }
              } else {
                _1239 = _281;
              }
              _1240 = float(_1239);
              _1241 = float(_311);
              _1242 = float(_312);
              _1243 = float(_313);
              _1244 = -0.0f - _1081;
              _1245 = -0.0f - _1082;
              _1246 = -0.0f - _1083;
              _1261 = _bevelParams.y;
              _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
              _1266 = _1244 - (_1262 * _1224);
              _1267 = _1245 - (_1262 * _1225);
              _1268 = _1246 - (_1262 * _1226);
              _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
              _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
              _1281 = _1240 * _1240;
              _1285 = saturate(_variableRateShadingParams.z * _1281);  // [sem: expr_sat]
              _1288 = saturate(_variableRateShadingParams.w * _1281);  // [sem: expr_sat]
              _1289 = log2(_1241);
              _1290 = log2(_1242);
              _1291 = log2(_1243);
              _1295 = _1262 * 2.0f;
              _1296 = _1295 - _1261;
              _1307 = (1.3870968f - (_1273 * 0.516129f)) * sqrt(saturate((_1273 * 0.5f) + 0.5f));
              _1312 = 1.0f - sqrt(saturate(1.0f - (_1307 * _1307)));
              _1313 = _1312 * _1312;
              _1317 = 0.9534794f - ((_1313 * _1313) * (_1312 * 0.9534794f));
              _1318 = _1307 * 0.6451613f;
              _1322 = sqrt(1.0f - (_1318 * _1318)) * 0.5f;
              _1334 = ((_1317 * _1317) * (exp2((((_1296 * _1296) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f))) * exp2(-5.741926f - (_1273 * 5.265837f));
              _1338 = _1295 - (_debugNormal.y * _1261);
              _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
              _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
              _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
              _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
              _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
              _1401 = min(0.99f, _1390.x);
              _1402 = min(0.99f, _1393.x);
              _1403 = min(0.99f, _1396.x);
              _1404 = min(0.99f, _1390.y);
              _1405 = min(0.99f, _1393.y);
              _1406 = min(0.99f, _1396.y);
              _1407 = _1401 * _1401;
              _1408 = _1402 * _1402;
              _1409 = _1403 * _1403;
              _1410 = _1404 * _1404;
              _1411 = _1405 * _1405;
              _1412 = _1406 * _1406;
              _1413 = _1410 * _1404;
              _1414 = _1411 * _1405;
              _1415 = _1412 * _1406;
              _1416 = 1.0f - _1407;
              _1417 = 1.0f - _1408;
              _1418 = 1.0f - _1409;
              _1428 = _1416 * _1416;
              _1429 = _1417 * _1417;
              _1430 = _1418 * _1418;
              _1431 = _1428 * _1416;
              _1432 = _1429 * _1417;
              _1433 = _1430 * _1418;
              _1441 = min(max(_1240, 0.18f), 0.6f);
              _1442 = _1441 * _1441;
              _1443 = _1442 * 0.25f;
              _1444 = _1442 * 4.0f;
              _1446 = (_1402 + _1401) + _1403;
              _1447 = _1401 / _1446;
              _1448 = _1402 / _1446;
              _1449 = _1403 / _1446;
              _1450 = dot(float3(_1442, _1443, _1444), float3(_1447, _1448, _1449));
              _1451 = _1450 * _1450;
              _1452 = asin(min(max(_1262, -1.0f), 1.0f));
              _1453 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1447, _1448, _1449));
              _1463 = _1453 * _1453;
              _1486 = (_1405 + _1404) + _1406;
              _1490 = dot(float3(_1442, _1443, _1444), float3((_1404 / _1486), (_1405 / _1486), (_1406 / _1486)));
              _1494 = sqrt((_1490 * _1490) + (_1451 * 2.0f));
              _1512 = (_1490 * 3.0f) + (_1450 * 2.0f);
              _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1413) + _1404);
              _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1414) + _1405);
              _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1415) + _1406);
              _1530 = _1452 - (((_1463 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
              _1537 = _1452 - (((_1463 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
              _1544 = _1452 - (((_1463 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
              _1572 = exp2((((_1452 * _1452) * -0.5f) / _1451) * 1.442695f) * 0.7f;
              _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1530 * _1530) * -0.5f) / ((_1519 * _1519) + _1451)) * 1.442695f)) + ((((_1390.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1572;
              _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1537 * _1537) * -0.5f) / ((_1520 * _1520) + _1451)) * 1.442695f)) + ((((_1393.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1572;
              _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1544 * _1544) * -0.5f) / ((_1521 * _1521) + _1451)) * 1.442695f)) + ((((_1396.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1572;
              if (!(_1147 == 67)) {
                _1580 = max(0.1f, _1223);
              } else {
                _1580 = 1.0f;
              }
              _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
              _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
              _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
              _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1646 = _1223;
              _1647 = _1227;
              _1648 = _1224;
              _1649 = _1225;
              _1650 = _1226;
              _1651 = _1147;
              _1652 = (min(30000.0f, (_exposure4.x * (((((_1601.x * _935) + (_1594.x * _934)) + (_1611.x * _936)) + (_1621.x * _937)) / _1590))) + _987);
              _1653 = (min(30000.0f, (_exposure4.x * (((((_1601.y * _935) + (_1594.y * _934)) + (_1611.y * _936)) + (_1621.y * _937)) / _1591))) + _988);
              _1654 = (min(30000.0f, (_exposure4.x * (((((_1601.z * _935) + (_1594.z * _934)) + (_1611.z * _936)) + (_1621.z * _937)) / _1592))) + _989);
              _1655 = _1590;
              _1656 = _1591;
              _1657 = _1592;
            }
          }
        } else {
          _1646 = _1165;
          _1647 = 0.0h;
          _1648 = _735;
          _1649 = _736;
          _1650 = _737;
          _1651 = 52;
          _1652 = _987;
          _1653 = _988;
          _1654 = _989;
          _1655 = 0.0f;
          _1656 = 0.0f;
          _1657 = 0.0f;
        }
      } else {
        if (_1154) {
          _1217 = _1165;
          _1218 = ((_1101 * 2.0f) + -1.0f);
          _1219 = ((_1102 * 2.0f) + -1.0f);
          _1220 = ((_1103 * 2.0f) + -1.0f);
          _1221 = 0.0h;
          _1223 = _1217;
          _1224 = _1218;
          _1225 = _1219;
          _1226 = _1220;
          _1227 = _1221;
          if (!(_renderParams.z > 0.0f)) {
            if (!(_renderParams2.y > 0.0f)) {
              _1239 = (half)(saturate((half)(_281 + 0.15002441h)));
            } else {
              _1239 = _281;
            }
          } else {
            _1239 = _281;
          }
          _1240 = float(_1239);
          _1241 = float(_311);
          _1242 = float(_312);
          _1243 = float(_313);
          _1244 = -0.0f - _1081;
          _1245 = -0.0f - _1082;
          _1246 = -0.0f - _1083;
          if (_1155) {
            _1261 = (((asfloat(_globalLightParams.z) * _1240) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
          } else {
            _1261 = _bevelParams.y;
          }
          _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
          _1266 = _1244 - (_1262 * _1224);
          _1267 = _1245 - (_1262 * _1225);
          _1268 = _1246 - (_1262 * _1226);
          _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
          _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
          _1281 = _1240 * _1240;
          _1285 = saturate(_variableRateShadingParams.z * _1281);  // [sem: expr_sat]
          _1288 = saturate(_variableRateShadingParams.w * _1281);  // [sem: expr_sat]
          _1289 = log2(_1241);
          _1290 = log2(_1242);
          _1291 = log2(_1243);
          _1295 = _1262 * 2.0f;
          _1296 = _1295 - _1261;
          _1307 = (1.3870968f - (_1273 * 0.516129f)) * sqrt(saturate((_1273 * 0.5f) + 0.5f));
          _1312 = 1.0f - sqrt(saturate(1.0f - (_1307 * _1307)));
          _1313 = _1312 * _1312;
          _1317 = 0.9534794f - ((_1313 * _1313) * (_1312 * 0.9534794f));
          _1318 = _1307 * 0.6451613f;
          _1322 = sqrt(1.0f - (_1318 * _1318)) * 0.5f;
          _1334 = ((_1317 * _1317) * (exp2((((_1296 * _1296) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f))) * exp2(-5.741926f - (_1273 * 5.265837f));
          _1338 = _1295 - (_debugNormal.y * _1261);
          _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
          _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
          _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
          _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
          _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
          _1401 = min(0.99f, _1390.x);
          _1402 = min(0.99f, _1393.x);
          _1403 = min(0.99f, _1396.x);
          _1404 = min(0.99f, _1390.y);
          _1405 = min(0.99f, _1393.y);
          _1406 = min(0.99f, _1396.y);
          _1407 = _1401 * _1401;
          _1408 = _1402 * _1402;
          _1409 = _1403 * _1403;
          _1410 = _1404 * _1404;
          _1411 = _1405 * _1405;
          _1412 = _1406 * _1406;
          _1413 = _1410 * _1404;
          _1414 = _1411 * _1405;
          _1415 = _1412 * _1406;
          _1416 = 1.0f - _1407;
          _1417 = 1.0f - _1408;
          _1418 = 1.0f - _1409;
          _1428 = _1416 * _1416;
          _1429 = _1417 * _1417;
          _1430 = _1418 * _1418;
          _1431 = _1428 * _1416;
          _1432 = _1429 * _1417;
          _1433 = _1430 * _1418;
          _1441 = min(max(_1240, 0.18f), 0.6f);
          _1442 = _1441 * _1441;
          _1443 = _1442 * 0.25f;
          _1444 = _1442 * 4.0f;
          _1446 = (_1402 + _1401) + _1403;
          _1447 = _1401 / _1446;
          _1448 = _1402 / _1446;
          _1449 = _1403 / _1446;
          _1450 = dot(float3(_1442, _1443, _1444), float3(_1447, _1448, _1449));
          _1451 = _1450 * _1450;
          _1452 = asin(min(max(_1262, -1.0f), 1.0f));
          _1453 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1447, _1448, _1449));
          _1463 = _1453 * _1453;
          _1486 = (_1405 + _1404) + _1406;
          _1490 = dot(float3(_1442, _1443, _1444), float3((_1404 / _1486), (_1405 / _1486), (_1406 / _1486)));
          _1494 = sqrt((_1490 * _1490) + (_1451 * 2.0f));
          _1512 = (_1490 * 3.0f) + (_1450 * 2.0f);
          _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1413) + _1404);
          _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1414) + _1405);
          _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1415) + _1406);
          _1530 = _1452 - (((_1463 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
          _1537 = _1452 - (((_1463 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
          _1544 = _1452 - (((_1463 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
          _1572 = exp2((((_1452 * _1452) * -0.5f) / _1451) * 1.442695f) * 0.7f;
          _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1530 * _1530) * -0.5f) / ((_1519 * _1519) + _1451)) * 1.442695f)) + ((((_1390.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1572;
          _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1537 * _1537) * -0.5f) / ((_1520 * _1520) + _1451)) * 1.442695f)) + ((((_1393.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1572;
          _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1544 * _1544) * -0.5f) / ((_1521 * _1521) + _1451)) * 1.442695f)) + ((((_1396.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1572;
          if (!(_1147 == 67)) {
            _1580 = max(0.1f, _1223);
          } else {
            _1580 = 1.0f;
          }
          _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
          _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
          _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
          _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1646 = _1223;
          _1647 = _1227;
          _1648 = _1224;
          _1649 = _1225;
          _1650 = _1226;
          _1651 = _1147;
          _1652 = (min(30000.0f, (_exposure4.x * (((((_1601.x * _935) + (_1594.x * _934)) + (_1611.x * _936)) + (_1621.x * _937)) / _1590))) + _987);
          _1653 = (min(30000.0f, (_exposure4.x * (((((_1601.y * _935) + (_1594.y * _934)) + (_1611.y * _936)) + (_1621.y * _937)) / _1591))) + _988);
          _1654 = (min(30000.0f, (_exposure4.x * (((((_1601.z * _935) + (_1594.z * _934)) + (_1611.z * _936)) + (_1621.z * _937)) / _1592))) + _989);
          _1655 = _1590;
          _1656 = _1591;
          _1657 = _1592;
        } else {
          _1180 = _1165;
          _1181 = 0.0h;
          if (_1155) {
            _1190 = _1180;
            _1193 = (_1101 * 2.0f) + -1.0f;
            _1194 = (_1102 * 2.0f) + -1.0f;
            _1196 = 1.0f - abs(_1193);
            _1197 = abs(_1194);
            _1198 = _1196 - _1197;
            if (!(_1198 >= 0.0f)) {
              _1209 = ((1.0f - _1197) * select((_1193 >= 0.0f), 1.0f, -1.0f));
              _1210 = (_1196 * select((_1194 >= 0.0f), 1.0f, -1.0f));
            } else {
              _1209 = _1193;
              _1210 = _1194;
            }
            _1212 = rsqrt(dot(float3(_1209, _1210, _1198), float3(_1209, _1210, _1198)));  // [sem: invLength]
            _1223 = _1190;
            _1224 = (_1212 * _1209);
            _1225 = (_1212 * _1210);
            _1226 = (_1212 * _1198);
            _1227 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1239 = (half)(saturate((half)(_281 + 0.15002441h)));
              } else {
                _1239 = _281;
              }
            } else {
              _1239 = _281;
            }
            _1240 = float(_1239);
            _1241 = float(_311);
            _1242 = float(_312);
            _1243 = float(_313);
            _1244 = -0.0f - _1081;
            _1245 = -0.0f - _1082;
            _1246 = -0.0f - _1083;
            _1261 = (((asfloat(_globalLightParams.z) * _1240) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
            _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
            _1266 = _1244 - (_1262 * _1224);
            _1267 = _1245 - (_1262 * _1225);
            _1268 = _1246 - (_1262 * _1226);
            _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
            _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
            _1281 = _1240 * _1240;
            _1285 = saturate(_variableRateShadingParams.z * _1281);  // [sem: expr_sat]
            _1288 = saturate(_variableRateShadingParams.w * _1281);  // [sem: expr_sat]
            _1289 = log2(_1241);
            _1290 = log2(_1242);
            _1291 = log2(_1243);
            _1295 = _1262 * 2.0f;
            _1296 = _1295 - _1261;
            _1307 = (1.3870968f - (_1273 * 0.516129f)) * sqrt(saturate((_1273 * 0.5f) + 0.5f));
            _1312 = 1.0f - sqrt(saturate(1.0f - (_1307 * _1307)));
            _1313 = _1312 * _1312;
            _1317 = 0.9534794f - ((_1313 * _1313) * (_1312 * 0.9534794f));
            _1318 = _1307 * 0.6451613f;
            _1322 = sqrt(1.0f - (_1318 * _1318)) * 0.5f;
            _1334 = ((_1317 * _1317) * (exp2((((_1296 * _1296) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f))) * exp2(-5.741926f - (_1273 * 5.265837f));
            _1338 = _1295 - (_debugNormal.y * _1261);
            _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
            _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
            _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
            _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
            _1401 = min(0.99f, _1390.x);
            _1402 = min(0.99f, _1393.x);
            _1403 = min(0.99f, _1396.x);
            _1404 = min(0.99f, _1390.y);
            _1405 = min(0.99f, _1393.y);
            _1406 = min(0.99f, _1396.y);
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1403 * _1403;
            _1410 = _1404 * _1404;
            _1411 = _1405 * _1405;
            _1412 = _1406 * _1406;
            _1413 = _1410 * _1404;
            _1414 = _1411 * _1405;
            _1415 = _1412 * _1406;
            _1416 = 1.0f - _1407;
            _1417 = 1.0f - _1408;
            _1418 = 1.0f - _1409;
            _1428 = _1416 * _1416;
            _1429 = _1417 * _1417;
            _1430 = _1418 * _1418;
            _1431 = _1428 * _1416;
            _1432 = _1429 * _1417;
            _1433 = _1430 * _1418;
            _1441 = min(max(_1240, 0.18f), 0.6f);
            _1442 = _1441 * _1441;
            _1443 = _1442 * 0.25f;
            _1444 = _1442 * 4.0f;
            _1446 = (_1402 + _1401) + _1403;
            _1447 = _1401 / _1446;
            _1448 = _1402 / _1446;
            _1449 = _1403 / _1446;
            _1450 = dot(float3(_1442, _1443, _1444), float3(_1447, _1448, _1449));
            _1451 = _1450 * _1450;
            _1452 = asin(min(max(_1262, -1.0f), 1.0f));
            _1453 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1447, _1448, _1449));
            _1463 = _1453 * _1453;
            _1486 = (_1405 + _1404) + _1406;
            _1490 = dot(float3(_1442, _1443, _1444), float3((_1404 / _1486), (_1405 / _1486), (_1406 / _1486)));
            _1494 = sqrt((_1490 * _1490) + (_1451 * 2.0f));
            _1512 = (_1490 * 3.0f) + (_1450 * 2.0f);
            _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1413) + _1404);
            _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1414) + _1405);
            _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1415) + _1406);
            _1530 = _1452 - (((_1463 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
            _1537 = _1452 - (((_1463 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
            _1544 = _1452 - (((_1463 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
            _1572 = exp2((((_1452 * _1452) * -0.5f) / _1451) * 1.442695f) * 0.7f;
            _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1530 * _1530) * -0.5f) / ((_1519 * _1519) + _1451)) * 1.442695f)) + ((((_1390.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1572;
            _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1537 * _1537) * -0.5f) / ((_1520 * _1520) + _1451)) * 1.442695f)) + ((((_1393.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1572;
            _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1544 * _1544) * -0.5f) / ((_1521 * _1521) + _1451)) * 1.442695f)) + ((((_1396.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1572;
            if (!(_1147 == 67)) {
              _1580 = max(0.1f, _1223);
            } else {
              _1580 = 1.0f;
            }
            _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
            _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
            _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
            _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1646 = _1223;
            _1647 = _1227;
            _1648 = _1224;
            _1649 = _1225;
            _1650 = _1226;
            _1651 = _1147;
            _1652 = (min(30000.0f, (_exposure4.x * (((((_1601.x * _935) + (_1594.x * _934)) + (_1611.x * _936)) + (_1621.x * _937)) / _1590))) + _987);
            _1653 = (min(30000.0f, (_exposure4.x * (((((_1601.y * _935) + (_1594.y * _934)) + (_1611.y * _936)) + (_1621.y * _937)) / _1591))) + _988);
            _1654 = (min(30000.0f, (_exposure4.x * (((((_1601.z * _935) + (_1594.z * _934)) + (_1611.z * _936)) + (_1621.z * _937)) / _1592))) + _989);
            _1655 = _1590;
            _1656 = _1591;
            _1657 = _1592;
          } else {
            _1217 = _1180;
            _1218 = _735;
            _1219 = _736;
            _1220 = _737;
            _1221 = _1181;
            _1223 = _1217;
            _1224 = _1218;
            _1225 = _1219;
            _1226 = _1220;
            _1227 = _1221;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1239 = (half)(saturate((half)(_281 + 0.15002441h)));
              } else {
                _1239 = _281;
              }
            } else {
              _1239 = _281;
            }
            _1240 = float(_1239);
            _1241 = float(_311);
            _1242 = float(_312);
            _1243 = float(_313);
            _1244 = -0.0f - _1081;
            _1245 = -0.0f - _1082;
            _1246 = -0.0f - _1083;
            _1261 = _bevelParams.y;
            _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
            _1266 = _1244 - (_1262 * _1224);
            _1267 = _1245 - (_1262 * _1225);
            _1268 = _1246 - (_1262 * _1226);
            _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
            _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
            _1281 = _1240 * _1240;
            _1285 = saturate(_variableRateShadingParams.z * _1281);  // [sem: expr_sat]
            _1288 = saturate(_variableRateShadingParams.w * _1281);  // [sem: expr_sat]
            _1289 = log2(_1241);
            _1290 = log2(_1242);
            _1291 = log2(_1243);
            _1295 = _1262 * 2.0f;
            _1296 = _1295 - _1261;
            _1307 = (1.3870968f - (_1273 * 0.516129f)) * sqrt(saturate((_1273 * 0.5f) + 0.5f));
            _1312 = 1.0f - sqrt(saturate(1.0f - (_1307 * _1307)));
            _1313 = _1312 * _1312;
            _1317 = 0.9534794f - ((_1313 * _1313) * (_1312 * 0.9534794f));
            _1318 = _1307 * 0.6451613f;
            _1322 = sqrt(1.0f - (_1318 * _1318)) * 0.5f;
            _1334 = ((_1317 * _1317) * (exp2((((_1296 * _1296) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f))) * exp2(-5.741926f - (_1273 * 5.265837f));
            _1338 = _1295 - (_debugNormal.y * _1261);
            _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
            _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
            _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
            _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
            _1401 = min(0.99f, _1390.x);
            _1402 = min(0.99f, _1393.x);
            _1403 = min(0.99f, _1396.x);
            _1404 = min(0.99f, _1390.y);
            _1405 = min(0.99f, _1393.y);
            _1406 = min(0.99f, _1396.y);
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1403 * _1403;
            _1410 = _1404 * _1404;
            _1411 = _1405 * _1405;
            _1412 = _1406 * _1406;
            _1413 = _1410 * _1404;
            _1414 = _1411 * _1405;
            _1415 = _1412 * _1406;
            _1416 = 1.0f - _1407;
            _1417 = 1.0f - _1408;
            _1418 = 1.0f - _1409;
            _1428 = _1416 * _1416;
            _1429 = _1417 * _1417;
            _1430 = _1418 * _1418;
            _1431 = _1428 * _1416;
            _1432 = _1429 * _1417;
            _1433 = _1430 * _1418;
            _1441 = min(max(_1240, 0.18f), 0.6f);
            _1442 = _1441 * _1441;
            _1443 = _1442 * 0.25f;
            _1444 = _1442 * 4.0f;
            _1446 = (_1402 + _1401) + _1403;
            _1447 = _1401 / _1446;
            _1448 = _1402 / _1446;
            _1449 = _1403 / _1446;
            _1450 = dot(float3(_1442, _1443, _1444), float3(_1447, _1448, _1449));
            _1451 = _1450 * _1450;
            _1452 = asin(min(max(_1262, -1.0f), 1.0f));
            _1453 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1447, _1448, _1449));
            _1463 = _1453 * _1453;
            _1486 = (_1405 + _1404) + _1406;
            _1490 = dot(float3(_1442, _1443, _1444), float3((_1404 / _1486), (_1405 / _1486), (_1406 / _1486)));
            _1494 = sqrt((_1490 * _1490) + (_1451 * 2.0f));
            _1512 = (_1490 * 3.0f) + (_1450 * 2.0f);
            _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1413) + _1404);
            _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1414) + _1405);
            _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1415) + _1406);
            _1530 = _1452 - (((_1463 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
            _1537 = _1452 - (((_1463 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
            _1544 = _1452 - (((_1463 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
            _1572 = exp2((((_1452 * _1452) * -0.5f) / _1451) * 1.442695f) * 0.7f;
            _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1530 * _1530) * -0.5f) / ((_1519 * _1519) + _1451)) * 1.442695f)) + ((((_1390.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1572;
            _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1537 * _1537) * -0.5f) / ((_1520 * _1520) + _1451)) * 1.442695f)) + ((((_1393.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1572;
            _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1544 * _1544) * -0.5f) / ((_1521 * _1521) + _1451)) * 1.442695f)) + ((((_1396.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1572;
            if (!(_1147 == 67)) {
              _1580 = max(0.1f, _1223);
            } else {
              _1580 = 1.0f;
            }
            _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
            _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
            _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
            _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1646 = _1223;
            _1647 = _1227;
            _1648 = _1224;
            _1649 = _1225;
            _1650 = _1226;
            _1651 = _1147;
            _1652 = (min(30000.0f, (_exposure4.x * (((((_1601.x * _935) + (_1594.x * _934)) + (_1611.x * _936)) + (_1621.x * _937)) / _1590))) + _987);
            _1653 = (min(30000.0f, (_exposure4.x * (((((_1601.y * _935) + (_1594.y * _934)) + (_1611.y * _936)) + (_1621.y * _937)) / _1591))) + _988);
            _1654 = (min(30000.0f, (_exposure4.x * (((((_1601.z * _935) + (_1594.z * _934)) + (_1611.z * _936)) + (_1621.z * _937)) / _1592))) + _989);
            _1655 = _1590;
            _1656 = _1591;
            _1657 = _1592;
          }
        }
      }
    } else {
      _1180 = 0.0f;
      _1181 = _1148;
      if (_1155) {
        _1190 = _1180;
        _1193 = (_1101 * 2.0f) + -1.0f;
        _1194 = (_1102 * 2.0f) + -1.0f;
        _1196 = 1.0f - abs(_1193);
        _1197 = abs(_1194);
        _1198 = _1196 - _1197;
        if (!(_1198 >= 0.0f)) {
          _1209 = ((1.0f - _1197) * select((_1193 >= 0.0f), 1.0f, -1.0f));
          _1210 = (_1196 * select((_1194 >= 0.0f), 1.0f, -1.0f));
        } else {
          _1209 = _1193;
          _1210 = _1194;
        }
        _1212 = rsqrt(dot(float3(_1209, _1210, _1198), float3(_1209, _1210, _1198)));  // [sem: invLength]
        _1223 = _1190;
        _1224 = (_1212 * _1209);
        _1225 = (_1212 * _1210);
        _1226 = (_1212 * _1198);
        _1227 = 0.0h;
        if (!(_renderParams.z > 0.0f)) {
          if (!(_renderParams2.y > 0.0f)) {
            _1239 = (half)(saturate((half)(_281 + 0.15002441h)));
          } else {
            _1239 = _281;
          }
        } else {
          _1239 = _281;
        }
        _1240 = float(_1239);
        _1241 = float(_311);
        _1242 = float(_312);
        _1243 = float(_313);
        _1244 = -0.0f - _1081;
        _1245 = -0.0f - _1082;
        _1246 = -0.0f - _1083;
        _1261 = (((asfloat(_globalLightParams.z) * _1240) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
        _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
        _1266 = _1244 - (_1262 * _1224);
        _1267 = _1245 - (_1262 * _1225);
        _1268 = _1246 - (_1262 * _1226);
        _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
        _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
        _1281 = _1240 * _1240;
        _1285 = saturate(_variableRateShadingParams.z * _1281);  // [sem: expr_sat]
        _1288 = saturate(_variableRateShadingParams.w * _1281);  // [sem: expr_sat]
        _1289 = log2(_1241);
        _1290 = log2(_1242);
        _1291 = log2(_1243);
        _1295 = _1262 * 2.0f;
        _1296 = _1295 - _1261;
        _1307 = (1.3870968f - (_1273 * 0.516129f)) * sqrt(saturate((_1273 * 0.5f) + 0.5f));
        _1312 = 1.0f - sqrt(saturate(1.0f - (_1307 * _1307)));
        _1313 = _1312 * _1312;
        _1317 = 0.9534794f - ((_1313 * _1313) * (_1312 * 0.9534794f));
        _1318 = _1307 * 0.6451613f;
        _1322 = sqrt(1.0f - (_1318 * _1318)) * 0.5f;
        _1334 = ((_1317 * _1317) * (exp2((((_1296 * _1296) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f))) * exp2(-5.741926f - (_1273 * 5.265837f));
        _1338 = _1295 - (_debugNormal.y * _1261);
        _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
        _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
        _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
        _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
        _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
        _1401 = min(0.99f, _1390.x);
        _1402 = min(0.99f, _1393.x);
        _1403 = min(0.99f, _1396.x);
        _1404 = min(0.99f, _1390.y);
        _1405 = min(0.99f, _1393.y);
        _1406 = min(0.99f, _1396.y);
        _1407 = _1401 * _1401;
        _1408 = _1402 * _1402;
        _1409 = _1403 * _1403;
        _1410 = _1404 * _1404;
        _1411 = _1405 * _1405;
        _1412 = _1406 * _1406;
        _1413 = _1410 * _1404;
        _1414 = _1411 * _1405;
        _1415 = _1412 * _1406;
        _1416 = 1.0f - _1407;
        _1417 = 1.0f - _1408;
        _1418 = 1.0f - _1409;
        _1428 = _1416 * _1416;
        _1429 = _1417 * _1417;
        _1430 = _1418 * _1418;
        _1431 = _1428 * _1416;
        _1432 = _1429 * _1417;
        _1433 = _1430 * _1418;
        _1441 = min(max(_1240, 0.18f), 0.6f);
        _1442 = _1441 * _1441;
        _1443 = _1442 * 0.25f;
        _1444 = _1442 * 4.0f;
        _1446 = (_1402 + _1401) + _1403;
        _1447 = _1401 / _1446;
        _1448 = _1402 / _1446;
        _1449 = _1403 / _1446;
        _1450 = dot(float3(_1442, _1443, _1444), float3(_1447, _1448, _1449));
        _1451 = _1450 * _1450;
        _1452 = asin(min(max(_1262, -1.0f), 1.0f));
        _1453 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1447, _1448, _1449));
        _1463 = _1453 * _1453;
        _1486 = (_1405 + _1404) + _1406;
        _1490 = dot(float3(_1442, _1443, _1444), float3((_1404 / _1486), (_1405 / _1486), (_1406 / _1486)));
        _1494 = sqrt((_1490 * _1490) + (_1451 * 2.0f));
        _1512 = (_1490 * 3.0f) + (_1450 * 2.0f);
        _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1413) + _1404);
        _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1414) + _1405);
        _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1494) / ((_1512 * _1415) + _1406);
        _1530 = _1452 - (((_1463 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
        _1537 = _1452 - (((_1463 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
        _1544 = _1452 - (((_1463 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
        _1572 = exp2((((_1452 * _1452) * -0.5f) / _1451) * 1.442695f) * 0.7f;
        _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1530 * _1530) * -0.5f) / ((_1519 * _1519) + _1451)) * 1.442695f)) + ((((_1390.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1572;
        _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1537 * _1537) * -0.5f) / ((_1520 * _1520) + _1451)) * 1.442695f)) + ((((_1393.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1572;
        _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1544 * _1544) * -0.5f) / ((_1521 * _1521) + _1451)) * 1.442695f)) + ((((_1396.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1572;
        if (!(_1147 == 67)) {
          _1580 = max(0.1f, _1223);
        } else {
          _1580 = 1.0f;
        }
        _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
        _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
        _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
        _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1646 = _1223;
        _1647 = _1227;
        _1648 = _1224;
        _1649 = _1225;
        _1650 = _1226;
        _1651 = _1147;
        _1652 = (min(30000.0f, (_exposure4.x * (((((_1601.x * _935) + (_1594.x * _934)) + (_1611.x * _936)) + (_1621.x * _937)) / _1590))) + _987);
        _1653 = (min(30000.0f, (_exposure4.x * (((((_1601.y * _935) + (_1594.y * _934)) + (_1611.y * _936)) + (_1621.y * _937)) / _1591))) + _988);
        _1654 = (min(30000.0f, (_exposure4.x * (((((_1601.z * _935) + (_1594.z * _934)) + (_1611.z * _936)) + (_1621.z * _937)) / _1592))) + _989);
        _1655 = _1590;
        _1656 = _1591;
        _1657 = _1592;
      } else {
        _1217 = _1180;
        _1218 = _735;
        _1219 = _736;
        _1220 = _737;
        _1221 = _1181;
        _1646 = _1217;
        _1647 = _1221;
        _1648 = _1218;
        _1649 = _1219;
        _1650 = _1220;
        _1651 = _1147;
        _1652 = _987;
        _1653 = _988;
        _1654 = _989;
        _1655 = 0.0f;
        _1656 = 0.0f;
        _1657 = 0.0f;
      }
    }
    _1664 = -0.0f - min(0.0f, (-0.0f - _1652));
    _1665 = -0.0f - min(0.0f, (-0.0f - _1653));
    _1666 = -0.0f - min(0.0f, (-0.0f - _1654));
    half2 _1668 = __3__36__0__0__g_sceneAO.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1675 = __3__36__0__0__g_sceneAO.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1684 = __3__36__0__0__g_sceneAO.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1693 = __3__36__0__0__g_sceneAO.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1700 = (((float(_1675.x) * _935) + (float(_1668.x) * _934)) + (float(_1684.x) * _936)) + (float(_1693.x) * _937);
    if ((uint)_1651 > (uint)11) {
      _1707 = ((uint)_1651 < (uint)19);
      if (!((uint)_1651 < (uint)20)) {
        _1710 = _1707;
        _1713 = _1710;
        _1714 = (_1651 == 107);
      } else {
        _1713 = _1707;
        _1714 = true;
      }
    } else {
      if (!((uint)_1651 > (uint)10)) {
        _1710 = false;
        _1713 = _1710;
        _1714 = (_1651 == 107);
      } else {
        _1713 = false;
        _1714 = true;
      }
    }
    _1719 = (_1651 == 65);
    _1720 = _1719 || (_1713 || ((_1651 == 96) || _1714));
    _1722 = select(_1720, float(_1647), 0.0f);
    _1725 = ((uint)(_1651 & 24) > (uint)23);
    if (_1725) {
      _1727 = (_1651 == 29);
      if (_1727) {
        _1732 = float(saturate(_281));
      } else {
        _1732 = 0.0f;
      }
      _1734 = (uint)((half)(_280 * 255.0h));
      if (_189) {
        _1743 = select(((_1734 & 128) != 0), 1.0f, 0.0f);
        _1744 = (((float)((uint)((uint)(_1734 & 127)))) * 0.007874016f);
      } else {
        _1743 = 0.0f;
        _1744 = 0.0f;
      }
      _1745 = half(_1744);
      _1749 = (_1745 > 0.99902344h);
      _1754 = _1743;
      _1755 = _1732;
      _1756 = _1745;
      _1757 = (half)(select(((_1651 == 24) || _1727), 0.010002136f, _281));
      _1758 = (half)(select(_1749, 1.0f, _311));
      _1759 = (half)(select(_1749, 1.0f, _312));
      _1760 = (half)(select(_1749, 1.0f, _313));
    } else {
      _1754 = 0.0f;
      _1755 = 0.0f;
      _1756 = (half)(select(_1720, 0.0f, _1647));
      _1757 = _281;
      _1758 = _311;
      _1759 = _312;
      _1760 = _313;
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
    _1761 = _1651 & -2;
    _1762 = (_1761 == 66);
    _1763 = (_1651 == 53);
    _1764 = _1763 || _1762;
    _1765 = -0.0f - _1081;
    _1766 = -0.0f - _1082;
    _1767 = -0.0f - _1083;
    _1768 = dot(float3(_1765, _1766, _1767), float3(_735, _736, _737));
    if (_1764) {
      _1772 = abs(_1768);
    } else {
      _1772 = _1768;
    }
    _1773 = saturate(_1772);  // [sem: _1772_sat]
    _1774 = _119.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1775 = (_1774 == 0);
    if (_1775) {
      if ((uint)_121 > (uint)51) {
        if (!(((_119.x & 125) == 105) || ((uint)_121 < (uint)68))) {
          _1795 = (_121 == 98);
        } else {
          _1795 = true;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              _1795 = (_121 == 98);
            } else {
              _1795 = true;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              _1795 = (_121 == 98);
            } else {
              _1795 = true;
            }
          }
        } else {
          _1795 = (_121 == 98);
        }
      }
    } else {
      _1795 = true;
    }
    [branch]
    if (_1725) {
      _1804 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_103, _105, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1804 = _116.x;
    }
    _1832 = mad((_projToPrevProj[3].z), _1804, mad((_projToPrevProj[3].y), _1039, ((_projToPrevProj[3].x) * _1037))) + (_projToPrevProj[3].w);
    if (_1795) {
      _1839 = __3__36__0__0__g_velocity.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1845 = (_1839.x * 2.0f);
      _1846 = (_1839.y * 2.0f);
    } else {
      _1845 = (((mad((_projToPrevProj[0].z), _1804, mad((_projToPrevProj[0].y), _1039, ((_projToPrevProj[0].x) * _1037))) + (_projToPrevProj[0].w)) / _1832) - _1037);
      _1846 = (((mad((_projToPrevProj[1].z), _1804, mad((_projToPrevProj[1].y), _1039, ((_projToPrevProj[1].x) * _1037))) + (_projToPrevProj[1].w)) / _1832) - _1039);
    }
    _1848 = _nearFarProj.x / max(1e-07f, _1804);
    _1849 = _1845 * 0.5f;
    _1850 = _1846 * 0.5f;
    _1851 = _1849 + _113;
    _1852 = _114 - _1850;
    _1860 = select((((_1851 < 0.0f) || (_1851 > 1.0f)) || ((_1852 < 0.0f) || (_1852 > 1.0f))), 1.0f, 0.0f);
    _1866 = (_bufferSizeAndInvSize.x * _1851) + -0.5f;
    _1867 = (_bufferSizeAndInvSize.y * _1852) + -0.5f;
    _1870 = (int)(floor(_1866));
    _1871 = (int)(floor(_1867));
    _1872 = (float)((int)(_1870));
    _1873 = (float)((int)(_1871));
    _1878 = (_1872 + 0.5f) * _bufferSizeAndInvSize.z;
    _1879 = (_1873 + 0.5f) * _bufferSizeAndInvSize.w;
    _1881 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1878, _1879));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1904 = mad(((uint)((uint)(_1881.w)) >> 24), 16777216, mad(((uint)((uint)(_1881.z)) >> 24), 65536, mad(((uint)((uint)(_1881.y)) >> 24), 256, ((uint)((uint)(_1881.x)) >> 24))));
    if (_1775) {
      if ((uint)_121 > (uint)51) {
        if (!((_121 == 98) || (((_119.x & 125) == 105) || ((uint)_121 < (uint)68)))) {
          _1934 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1934 = 0.0f;
        }
      } else {
        if ((uint)_121 > (uint)10) {
          if ((uint)_121 < (uint)20) {
            if (_211 == 14) {
              _1934 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1934 = 0.0f;
            }
          } else {
            if (!((_119.x & 125) == 105)) {
              _1934 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1934 = 0.0f;
            }
          }
        } else {
          _1934 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1934 = 0.0f;
    }
    _1942 = _screenPercentage.x * 2.0f;
    _1943 = _1942 * abs(_113 + -0.5f);
    _1944 = _screenPercentage.y * 2.0f;
    _1945 = _1944 * abs(_114 + -0.5f);
    _1949 = sqrt(dot(float2(_1943, _1945), float2(_1943, _1945)) + 1.0f) * _1848;
    _1966 = _1942 * abs(_1851 + -0.5f);
    _1967 = _1944 * abs(_1852 + -0.5f);
    _1970 = sqrt(dot(float2(_1966, _1967), float2(_1966, _1967)) + 1.0f);
    _1985 = _642 || ((uint)((int)(_1651) + (int)(-97)) < (uint)2);
    _1987 = _1848 * _1848;
    _1989 = (_1987 * select(_1985, 0.5f, 0.2f)) + 1.0f;
    _1993 = ((uint)((int)(_1651) + (int)(-52)) < (uint)16);
    if (_1993) {
      _2012 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2012 = 50.0f;
    }
    _2018 = select(_1993, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1848 + -1.0f))));
    _2023 = max(0.0f, (abs(_1949 - (_1970 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1881.x & 16777215)))) * 5.960465e-08f))) - _1934))) - _2018));
    _2024 = max(0.0f, (abs(_1949 - (_1970 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1881.y & 16777215)))) * 5.960465e-08f))) - _1934))) - _2018));
    _2025 = max(0.0f, (abs(_1949 - (_1970 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1881.z & 16777215)))) * 5.960465e-08f))) - _1934))) - _2018));
    _2026 = max(0.0f, (abs(_1949 - (_1970 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1881.w & 16777215)))) * 5.960465e-08f))) - _1934))) - _2018));
    _2027 = _2023 * _2023;
    _2028 = _2024 * _2024;
    _2029 = _2025 * _2025;
    _2030 = _2026 * _2026;
    _2032 = (-1.442695f / ((_1987 * 0.1f) + 1.0f)) * select(_1985, 0.2f, _2012);
    _2045 = select((_2027 > _1989), 0.0f, exp2(_2032 * _2027));
    _2046 = select((_2028 > _1989), 0.0f, exp2(_2028 * _2032));
    _2047 = select((_2029 > _1989), 0.0f, exp2(_2029 * _2032));
    _2048 = select((_2030 > _1989), 0.0f, exp2(_2030 * _2032));
    if (!_1725) {
      _2050 = _1904 & 127;
      _2051 = _1904 & 32512;
      _2052 = _1904 & 8323072;
      _2053 = _1904 & 2130706432;
      _2075 = ((uint)((int)(_2050) + (int)(-52)) < (uint)16);
      _2077 = ((uint)((uint)(_1904)) >> 8) & 127;
      _2079 = ((uint)((int)(_2077) + (int)(-52)) < (uint)16);
      _2081 = ((uint)((uint)(_1904)) >> 16) & 127;
      _2083 = ((uint)((int)(_2081) + (int)(-52)) < (uint)16);
      _2085 = ((uint)((uint)(_1904)) >> 24) & 127;
      _2087 = ((uint)((int)(_2085) + (int)(-52)) < (uint)16);
      _2100 = ((uint)((int)(_121) + (int)(-52)) < (uint)16);
      _2102 = (_1774 != 0) || _2100;
      _2111 = (_1651 == 6);
      _2133 = ((uint)((int)(_1651) + (int)(-105)) < (uint)3);
      _2191 = (_2045 * ((float)((bool)((_679 || ((_2050 != 53) && ((_1904 & 126) != 66))) && (!((_2102 ^ (((_1904 & 128) != 0) || _2075)) || ((_2111 ^ (_2050 == 6)) || ((_2100 ^ _2075) || (_2133 ^ ((_2050 == 107) || ((uint)((int)(_2050) + (int)(-105)) < (uint)2)))))))))));
      _2192 = (_2046 * ((float)((bool)((_679 || ((_2051 != 13568) && ((_1904 & 32256) != 16896))) && (!((_2102 ^ (((_1904 & 32768) != 0) || _2079)) || ((_2111 ^ (_2051 == 1536)) || ((_2100 ^ _2079) || (_2133 ^ (((_1904 & 32000) == 26880) || (_2051 == 27136)))))))))));
      _2193 = (_2047 * ((float)((bool)((_679 || ((_2052 != 3473408) && ((_1904 & 8257536) != 4325376))) && (!((_2102 ^ (((_1904 & 8388608) != 0) || _2083)) || ((_2111 ^ (_2052 == 393216)) || ((_2100 ^ _2083) || (_2133 ^ (((_1904 & 8192000) == 6881280) || (_2052 == 6946816)))))))))));
      _2194 = (_2048 * ((float)((bool)((_679 || ((_2053 != 889192448) && ((_1904 & 2113929216) != 1107296256))) && (!((_2102 ^ (((int)_1904 < (int)0) || _2087)) || ((_2111 ^ (_2053 == 100663296)) || ((_2100 ^ _2087) || (_2133 ^ (((_1904 & 2097152000) == 1761607680) || (_2053 == 1778384896)))))))))));
      _2195 = ((int)(uint)((int)(((_2053 == 671088640) || ((uint)((int)(_2085) + (int)(-12)) < (uint)9)) || (((_2052 == 2621440) || ((uint)((int)(_2081) + (int)(-12)) < (uint)9)) || (((_2050 == 40) || ((uint)((int)(_2050) + (int)(-12)) < (uint)9)) || ((_2051 == 10240) || ((uint)((int)(_2077) + (int)(-12)) < (uint)9)))))));
    } else {
      _2191 = _2045;
      _2192 = _2046;
      _2193 = _2047;
      _2194 = _2048;
      _2195 = 0;
    }
    _2197 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1878, _1879));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2216 = min(1.0f, ((((float)((uint)((uint)(_2197.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2217 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2218 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2220 = rsqrt(dot(float3(_2216, _2217, _2218), float3(_2216, _2217, _2218)));  // [sem: invLength]
    _2225 = saturate(dot(float3(_735, _736, _737), float3((_2220 * _2216), (_2220 * _2217), (_2220 * _2218))));  // [sem: expr_sat]
    _2240 = min(1.0f, ((((float)((uint)((uint)(_2197.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2241 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2242 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2244 = rsqrt(dot(float3(_2240, _2241, _2242), float3(_2240, _2241, _2242)));  // [sem: invLength]
    _2249 = saturate(dot(float3(_735, _736, _737), float3((_2244 * _2240), (_2244 * _2241), (_2244 * _2242))));  // [sem: expr_sat]
    _2264 = min(1.0f, ((((float)((uint)((uint)(_2197.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2265 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2266 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2268 = rsqrt(dot(float3(_2264, _2265, _2266), float3(_2264, _2265, _2266)));  // [sem: invLength]
    _2273 = saturate(dot(float3(_735, _736, _737), float3((_2268 * _2264), (_2268 * _2265), (_2268 * _2266))));  // [sem: expr_sat]
    _2288 = min(1.0f, ((((float)((uint)((uint)(_2197.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2289 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2290 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2197.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2292 = rsqrt(dot(float3(_2288, _2289, _2290), float3(_2288, _2289, _2290)));  // [sem: invLength]
    _2297 = saturate(dot(float3(_735, _736, _737), float3((_2292 * _2288), (_2292 * _2289), (_2292 * _2290))));  // [sem: expr_sat]
    _2300 = select((_1763 || (_1762 || _1985)), 0.01f, 1.0f);
    _2317 = _1866 - _1872;
    _2318 = _1867 - _1873;
    _2319 = 1.0f - _2317;
    _2320 = 1.0f - _2318;
    _2325 = (_2319 * _2318) * _2191;
    _2327 = (_2318 * _2317) * _2192;
    _2329 = (_2320 * _2317) * _2193;
    _2331 = (_2320 * _2319) * _2194;
    _2333 = saturate(select(_1725, 1.0f, (pow(_2273, _2300))) * _2325);  // [sem: expr_sat]
    _2334 = saturate(select(_1725, 1.0f, (pow(_2297, _2300))) * _2327);  // [sem: expr_sat]
    _2335 = saturate(select(_1725, 1.0f, (pow(_2249, _2300))) * _2329);  // [sem: expr_sat]
    _2336 = saturate(select(_1725, 1.0f, (pow(_2225, _2300))) * _2331);  // [sem: expr_sat]
    _2339 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2340 = WaveReadLaneFirst(_2339);
    [branch]
    if (!(_2340 == 0)) {
      _2348 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_103) >> 5), ((int)(_105) >> 5), 0)))).x) & 4;
      _2350 = (uint)((uint)(_2348)) >> 2;
      if (!(_2348 == 0)) {
        _2358 = max((saturate(dot(float3(_1664, _1665, _1666), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1860);
        _2359 = _2350;
      } else {
        _2358 = _1860;
        _2359 = _2350;
      }
    } else {
      _2358 = _1860;
      _2359 = 0;
    }
    // [sem: expr_sat]
    _2369 = saturate(max(_2358, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _2370 = (uint)((uint)(_1871)) + (uint)(1);
    half4 _2372 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1870, _2370, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2377 = (uint)((uint)(_1870)) + (uint)(1);
    half4 _2378 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2377, _2370, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2383 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2377, _1871, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2388 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1870, _1871, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2393 = dot(float4(_2333, _2334, _2335, _2336), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2402 = saturate(dot(float4(_2333, _2334, _2335, _2336), float4(float(_2372.w), float(_2378.w), float(_2383.w), float(_2388.w))) * (1.0f / max(1.0f, _2393)));
    _2407 = sqrt((_1846 * _1846) + (_1845 * _1845)) * 50.0f;
    if (_1993) {
      _2416 = saturate(1.0f - _2407);  // [sem: expr_sat]
    } else {
      _2416 = (1.0f - (saturate(_2407) * 0.5f));  // [sem: expr_sat]
    }
    _2420 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _2423 = min(31.0f, ((_2416 * 15.0f) * _2420));
    _2424 = (_1651 == 29);
    if (_2424) {
      _2428 = min(2.0f, _2423);
    } else {
      _2428 = _2423;
    }
    _2429 = (_1651 == 24);
    _2430 = select(_2429, 1.0f, _2402);
    _2433 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_113, _114), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2438 = saturate(_2433.w);  // [sem: expr_sat]
    _2441 = 1.0f / max(1e-06f, _2393);
    _2443 = _2441 * _2333;
    _2444 = _2441 * _2334;
    _2445 = _2441 * _2335;
    _2446 = _2441 * _2336;
    if (!((_2441 * _2393) == 0.0f)) {
      // [sem: expr_sat]
      _2461 = saturate(saturate(max(_2369, (1.0f / ((saturate((_2430 * _2430) * 4.0f) * _2428) + 1.0f))) + _renderParams.z));
    } else {
      _2461 = 1.0f;  // [sem: expr_sat]
    }
    _2503 = 1.0f / _exposure4.x;
    _2520 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2446 * float(_2388.x)) + ((_2445 * float(_2383.x)) + ((_2443 * float(_2372.x)) + (_2444 * float(_2378.x))))))) * _exposure4.y)))));
    _2521 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2446 * float(_2388.y)) + ((_2445 * float(_2383.y)) + ((_2443 * float(_2372.y)) + (_2444 * float(_2378.y))))))) * _exposure4.y)))));
    _2522 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2446 * float(_2388.z)) + ((_2445 * float(_2383.z)) + ((_2443 * float(_2372.z)) + (_2444 * float(_2378.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1762) {
        _2553 = _2520;
        _2554 = _2521;
        _2555 = _2522;
        _2556 = _2461;
        _2560 = _2553;
        _2561 = _2554;
        _2562 = _2555;
        _2563 = _2556;
        _2564 = saturate(_2402 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1763) {
          _2527 = dot(float3(_2520, _2521, _2522), float3(0.212671f, 0.71516f, 0.072169f));
          _2543 = ((min(_2527, _2433.y) / max(1e-06f, _2527)) * _2438) + saturate(1.0f - _2438);
          _2548 = saturate(((_2438 * 0.5f) * saturate(((_2433.x - _2527) * 2.0f) / max(1e-06f, _2433.x))) + _2461);  // [sem: expr_sat]
          _2549 = (_2543 * _2520);
          _2550 = (_2543 * _2521);
          _2551 = (_2543 * _2522);
        } else {
          _2548 = _2461;  // [sem: expr_sat]
          _2549 = _2520;
          _2550 = _2521;
          _2551 = _2522;
        }
        if (!_2429) {
          _2553 = _2549;
          _2554 = _2550;
          _2555 = _2551;
          _2556 = _2548;
          _2560 = _2553;
          _2561 = _2554;
          _2562 = _2555;
          _2563 = _2556;
          _2564 = saturate(_2402 + 0.0625f);  // [sem: expr_sat]
        } else {
          _2560 = _2549;
          _2561 = _2550;
          _2562 = _2551;
          _2563 = _2548;
          _2564 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _2548 = _2461;  // [sem: expr_sat]
      _2549 = _2520;
      _2550 = _2521;
      _2551 = _2522;
      if (!_2429) {
        _2553 = _2549;
        _2554 = _2550;
        _2555 = _2551;
        _2556 = _2548;
        _2560 = _2553;
        _2561 = _2554;
        _2562 = _2555;
        _2563 = _2556;
        _2564 = saturate(_2402 + 0.0625f);  // [sem: expr_sat]
      } else {
        _2560 = _2549;
        _2561 = _2550;
        _2562 = _2551;
        _2563 = _2548;
        _2564 = 0.0f;  // [sem: expr_sat]
      }
    }
    _2571 = (_2563 * (_1664 - _2560)) + _2560;
    _2572 = (_2563 * (_1665 - _2561)) + _2561;
    _2573 = (_2563 * (_1666 - _2562)) + _2562;
    __3__38__0__1__g_diffuseResultUAV[int2(_103, _105)] = float4((half)(half(_2571)), (half)(half(_2572)), (half)(half(_2573)), (half)(half(_2564)));
    _2580 = float(_1758);
    _2581 = float(_1759);
    _2582 = float(_1760);
    if (_1651 == 52) {
      _2589 = saturate(((_2581 + _2580) + _2582) * 1.2f);  // [sem: expr_sat]
    } else {
      _2589 = 1.0f;  // [sem: expr_sat]
    }
    _2590 = float(_1756);
    _2596 = (0.7f / min(max(max(max(_2580, _2581), _2582), 0.01f), 0.7f)) * _2589;
    _2606 = (((_2596 * _2580) + -0.04f) * _2590) + 0.04f;
    _2607 = (((_2596 * _2581) + -0.04f) * _2590) + 0.04f;
    _2608 = (((_2596 * _2582) + -0.04f) * _2590) + 0.04f;
    _2609 = select(_1725, 1.0f, ((((float(_1675.y) * _935) + (float(_1668.y) * _934)) + (float(_1684.y) * _936)) + (float(_1693.y) * _937)));
    if (!_1725) {
      _2614 = saturate(1.0f - _1700);  // [sem: expr_sat]
    } else {
      _2614 = 1.0f;  // [sem: expr_sat]
    }
    _2618 = (_1651 == 98) || (_1761 == 96);
    if (!_2618) {
      bool __branch_chain_2619;
      if ((uint)((int)(_1651) + (int)(-105)) < (uint)2) {
        _2626 = _189;
        __branch_chain_2619 = true;
      } else {
        if (!((uint)((int)(_1651) + (int)(-11)) < (uint)9)) {
          _2626 = false;
          __branch_chain_2619 = true;
        } else {
          _2669 = 0.0h;
          _2670 = _1651;
          _2671 = 0.0f;
          _2672 = 0.0f;
          _2673 = 0.0f;
          __branch_chain_2619 = false;
        }
      }
      if (__branch_chain_2619) {
        _2628 = (_1651 == 107) || _2626;
        _2631 = select(_2628, 0.0f, _1756);
        if (_2628 || (!_1719)) {
          if (!(_1651 == 33)) {
            if (_1651 == 54) {
              if (!((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 112) == 0)) {
                _2654 = (uint)((_1103 * 255.0f) + 0.5f);
                _2656 = ((uint)((uint)(_2654)) >> 4) & 7;
                if (!(_2656 == 0)) {
                  _2663 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2656) + (int)(1)))];
                  _2669 = _2631;
                  _2670 = _1651;
                  _2671 = min((1.0f - _2663.y), _2663.x);
                  _2672 = (((float)((uint)((uint)(_2654 & 15)))) * 0.06666667f);
                  _2673 = _2663.x;
                } else {
                  _2669 = _2631;
                  _2670 = _1651;
                  _2671 = 0.0f;
                  _2672 = 0.0f;
                  _2673 = 0.0f;
                }
              } else {
                _2669 = _2631;
                _2670 = 52;
                _2671 = 0.0f;
                _2672 = 0.0f;
                _2673 = 0.0f;
              }
            } else {
              if (_1651 == 55) {
                _2669 = _2631;
                _2670 = select(((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2671 = 0.0f;
                _2672 = 0.0f;
                _2673 = 0.0f;
              } else {
                _2669 = _2631;
                _2670 = _1651;
                _2671 = 0.0f;
                _2672 = 0.0f;
                _2673 = 0.0f;
              }
            }
          } else {
            _2654 = (uint)((_1103 * 255.0f) + 0.5f);
            _2656 = ((uint)((uint)(_2654)) >> 4) & 7;
            if (!(_2656 == 0)) {
              _2663 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2656) + (int)(1)))];
              _2669 = _2631;
              _2670 = _1651;
              _2671 = min((1.0f - _2663.y), _2663.x);
              _2672 = (((float)((uint)((uint)(_2654 & 15)))) * 0.06666667f);
              _2673 = _2663.x;
            } else {
              _2669 = _2631;
              _2670 = _1651;
              _2671 = 0.0f;
              _2672 = 0.0f;
              _2673 = 0.0f;
            }
          }
        } else {
          _2669 = 0.0h;
          _2670 = 65;
          _2671 = 0.0f;
          _2672 = 0.0f;
          _2673 = 0.0f;
        }
      }
    } else {
      _2669 = 0.0h;
      _2670 = _1651;
      _2671 = 0.0f;
      _2672 = 0.0f;
      _2673 = 0.0f;
    }
    _2674 = float(_1757);
    _2675 = max(0.1f, _2674);
    _2679 = (_1078 * _1078) + (_1076 * _1076);
    _2682 = sqrt(_2679 + (_1077 * _1077)) * 2.0f;
    [branch]
    if (_1757 < 0.099975586h) {
      _2691 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f)).x);
    } else {
      _2691 = min(1000.0f, _2682);
    }
    _2695 = _nearFarProj.x / (_2691 + _125);
    _2713 = mad((_projToPrevProj[0].y), _1039, ((_projToPrevProj[0].x) * _1037));
    _2717 = mad((_projToPrevProj[1].y), _1039, ((_projToPrevProj[1].x) * _1037));
    _2721 = mad((_projToPrevProj[3].y), _1039, ((_projToPrevProj[3].x) * _1037));
    _2723 = mad((_projToPrevProj[3].z), _2695, _2721) + (_projToPrevProj[3].w);
    _2731 = mad((_projToPrevProj[3].z), _116.x, _2721) + (_projToPrevProj[3].w);
    _2732 = (mad((_projToPrevProj[0].z), _116.x, _2713) + (_projToPrevProj[0].w)) / _2731;
    _2733 = (mad((_projToPrevProj[1].z), _116.x, _2717) + (_projToPrevProj[1].w)) / _2731;
    _2734 = _2732 - _1037;
    _2735 = _2733 - _1039;
    _2736 = ((mad((_projToPrevProj[0].z), _2695, _2713) + (_projToPrevProj[0].w)) / _2723) - _2732;
    _2737 = ((mad((_projToPrevProj[1].z), _2695, _2717) + (_projToPrevProj[1].w)) / _2723) - _2733;
    _2746 = _2670 & -2;
    _2749 = (_2670 == 29);
    _2751 = select((_2749 || ((_2746 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2609);
    _2752 = _2751 * ((((_998.x * _935) + (_991.x * _934)) + (_1008.x * _936)) + (_1018.x * _937));
    _2753 = _2751 * ((((_998.y * _935) + (_991.y * _934)) + (_1008.y * _936)) + (_1018.y * _937));
    _2754 = _2751 * ((((_998.z * _935) + (_991.z * _934)) + (_1008.z * _936)) + (_1018.z * _937));
    _2755 = float(_2669);
    _2760 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2786 = saturate(saturate(1.0f - (((_2755 * _125) / max(0.001f, _1773)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2760 * 0.075f)) + max(0.02f, _2674)) + (saturate(_125 * 0.025f) * 0.1f)) * min(max((_125 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2755) * 0.75f)));
    if (_2670 == 64) {
      _2795 = ((saturate(_125 * 0.25f) * (_2786 + -0.39990234f)) + 0.39990234f);
    } else {
      _2795 = _2786;
    }
    _2797 = (_2760 * 16.0f) + 16.0f;
    _2803 = select((_2760 > 1.0f), 0.0f, saturate((1.0f / _2797) * (_125 - _2797)));
    if (_2670 == 105) {
      _2814 = 1.0f;
      _2818 = select((_2670 == 65), 0.0f, _2814);
    } else {
      if (!((uint)(_2670 & 24) > (uint)23)) {
        _2814 = select((_2670 == 107), 1.0f, ((_2803 + _2795) - (_2803 * _2795)));
        _2818 = select((_2670 == 65), 0.0f, _2814);
      } else {
        _2818 = 0.0f;
      }
    }
    _2824 = saturate(_125 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2828 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2818) * _2824)) * saturate(sqrt((_2737 * _2737) + (_2736 * _2736)));
    if ((uint)_2670 > (uint)51) {
      if ((uint)_2670 < (uint)68) {
        if ((_2670 == 53) || (_2746 == 66)) {
          _2842 = max(0.9f, _2675);
        } else {
          _2842 = _2675;
        }
      } else {
        _2842 = _2675;
      }
    } else {
      if (_2746 == 66) {
        _2842 = max(0.9f, _2675);
      } else {
        _2842 = _2675;
      }
    }
    _2843 = _2842 * _2842;
    _2844 = _2843 * _2843;
    _2857 = (((_2844 * _2273) - _2273) * _2273) + 1.0f;
    _2858 = (((_2844 * _2297) - _2297) * _2297) + 1.0f;
    _2859 = (((_2844 * _2249) - _2249) * _2249) + 1.0f;
    _2860 = (((_2844 * _2225) - _2225) * _2225) + 1.0f;
    _2877 = select(_2749, 1.0f, saturate((_2844 / (_2857 * _2857)) * _2273));
    _2878 = select(_2749, 1.0f, saturate((_2844 / (_2858 * _2858)) * _2297));
    _2879 = select(_2749, 1.0f, saturate((_2844 / (_2859 * _2859)) * _2249));
    _2880 = select(_2749, 1.0f, saturate((_2844 / (_2860 * _2860)) * _2225));
    _2900 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2377, _2370, 0))).x) * saturate(_2327)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1870, _2370, 0))).x) * saturate(_2325))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2377, _1871, 0))).x) * saturate(_2329))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1870, _1871, 0))).x) * saturate(_2331));
    _2916 = exp2(log2(saturate(max(((1.0f - _2675) * 0.75f), (1.0f - _1773)))) * 0.1f);
    _2918 = (_2675 * _2675) + 1.001f;
    _2934 = select(_2749, 1.0f, saturate((_2420 * _2420) * exp2(((((_2828 * 40.0f) * ((_2916 + _2918) / (_2918 - _2916))) + 1.0f) * 0.5f) * log2(saturate(_2675 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_2670)) + (uint)(-12))) < (uint)9) || ((_2195 != 0) || (_2670 == 40))) {
      _2948 = ((saturate(_125 * 0.005f) * (_2934 + -1.0f)) + 1.0f);
      _2949 = false;
      _2950 = max(0.25f, _2900);
    } else {
      _2948 = _2934;
      _2949 = true;
      _2950 = _2900;
    }
    _2951 = _1845 - _2734;
    _2952 = _1846 - _2735;
    _2954 = ((uint)((int)((uint)((uint)(_2670)) + (uint)(-52))) < (uint)16);
    if (_2954 || (_1795 && _2949)) {
      _2967 = (31.0f - (saturate(sqrt((_2952 * _2952) + (_2951 * _2951)) * 200.0f) * 24.0f));
    } else {
      _2967 = 63.0f;
    }
    _2972 = (_2675 * 3.0f) * saturate(1.0f - (_2828 * 20.0f));
    if (_2954) {
      _2976 = max(3.0f, _2972);
    } else {
      _2976 = _2972;
    }
    if (_renderParams.z > 0.0f) {
      _2993 = saturate((_2828 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2993 = 0.0f;  // [sem: expr_sat]
    }
    _2994 = max(max(saturate(_2369), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2976, ((_2950 * _2948) * _2967)) + 1.0f)))))), _2993);
    _2996 = ((uint)(_2670 & 24) > (uint)23);
    [branch]
    if (_2996) {
      _3007 = (_bufferSizeAndInvSize.x * ((_2734 * 0.5f) + _113)) + -0.5f;
      _3008 = (_bufferSizeAndInvSize.y * (_114 - (_2735 * 0.5f))) + -0.5f;
      _3011 = (int)(floor(_3007));
      _3012 = (int)(floor(_3008));
      _3013 = (float)((int)(_3011));
      _3014 = (float)((int)(_3012));
      _3015 = _3007 - _3013;
      _3016 = _3008 - _3014;
      _3017 = 1.0f - _3015;
      _3018 = 1.0f - _3016;
      _3019 = _3018 * _3017;
      _3020 = _3018 * _3015;
      _3021 = _3017 * _3016;
      _3022 = _3016 * _3015;
      [branch]
      if (_2749) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3044 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3013 + 0.5f) * _bufferSizeAndInvSize.z), ((_3014 + 0.5f) * _bufferSizeAndInvSize.w)));
        _3051 = mad(_3044.w, 16777216, mad(_3044.z, 65536, mad(_3044.y, 256, _3044.x)));
        // [sem: expr_sat]
        _3080 = saturate(((float)((bool)(((uint)(_3051 & 24) > (uint)23) && ((_3051 & 127) != 24)))) * saturate((_2877 * _2191) * _3021));
        // [sem: expr_sat]
        _3081 = saturate(((float)((bool)(((uint)(_3051 & 6144) > (uint)5888) && ((_3051 & 32512) != 6144)))) * saturate((_2878 * _2192) * _3022));
        // [sem: expr_sat]
        _3082 = saturate(((float)((bool)(((uint)(_3051 & 1572864) > (uint)1507328) && ((_3051 & 8323072) != 1572864)))) * saturate((_2879 * _2193) * _3020));
        // [sem: expr_sat]
        _3083 = saturate(((float)((bool)(((uint)(_3051 & 402653184) > (uint)385875968) && ((_3051 & 2130706432) != 402653184)))) * saturate((_2880 * _2194) * _3019));
        _3107 = max(saturate(min(max(((_1755 / ((_645 * 0.005f) + 1.0f)) + (_2828 * 500.0f)), 0.03125f), 0.5f) + _2994), saturate(1.0f - dot(float4(_3080, _3081, _3082, _3083), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3108 = _3011;
        _3109 = _3012;
        _3110 = _3080;  // [sem: expr_sat]
        _3111 = _3081;  // [sem: expr_sat]
        _3112 = _3082;  // [sem: expr_sat]
        _3113 = _3083;  // [sem: expr_sat]
      } else {
        _3107 = (saturate((sqrt((_2735 * _2735) + (_2734 * _2734)) * 50.0f) + 0.125f) * 0.875f);
        _3108 = _3011;
        _3109 = _3012;
        _3110 = _3021;  // [sem: expr_sat]
        _3111 = _3022;  // [sem: expr_sat]
        _3112 = _3020;  // [sem: expr_sat]
        _3113 = _3019;  // [sem: expr_sat]
      }
    } else {
      _3107 = _2994;
      _3108 = _1870;
      _3109 = _1871;
      _3110 = saturate(_2877 * _2325);  // [sem: expr_sat]
      _3111 = saturate(_2878 * _2327);  // [sem: expr_sat]
      _3112 = saturate(_2879 * _2329);  // [sem: expr_sat]
      _3113 = saturate(_2880 * _2331);  // [sem: expr_sat]
    }
    _3114 = (uint)((uint)(_3109)) + (uint)(1);
    half4 _3116 = __3__36__0__0__g_specularResultPrev.Load(int3(_3108, _3114, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3129 = (uint)((uint)(_3108)) + (uint)(1);
    half4 _3130 = __3__36__0__0__g_specularResultPrev.Load(int3(_3129, _3114, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3147 = __3__36__0__0__g_specularResultPrev.Load(int3(_3129, _3109, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3164 = __3__36__0__0__g_specularResultPrev.Load(int3(_3108, _3109, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3193 = 1.0f / max(((_2824 * 0.000999f) + 1e-06f), dot(float4(_3110, _3111, _3112, _3113), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3195 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3116.x) * _3110) + (float(_3130.x) * _3111)) + (float(_3147.x) * _3112)) + (float(_3164.x) * _3113)))) * _3193);
    _3197 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3116.y) * _3110) + (float(_3130.y) * _3111)) + (float(_3147.y) * _3112)) + (float(_3164.y) * _3113)))) * _3193);
    _3199 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3116.z) * _3110) + (float(_3130.z) * _3111)) + (float(_3147.z) * _3112)) + (float(_3164.z) * _3113)))) * _3193);
    _3200 = _3193 * min(0.0f, (-0.0f - ((((float(_3116.w) * _3110) + (float(_3130.w) * _3111)) + (float(_3147.w) * _3112)) + (float(_3164.w) * _3113))));
    _3209 = max(_3107, select(_2954, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2609) - _2614) * 2.0f))) * 0.25f)));
    if ((_2670 != 53) && ((_2746 != 66) && (_renderParams.y == 0.0f))) {
      _3216 = dot(float3(_3195, _3197, _3199), float3(0.212671f, 0.71516f, 0.072169f));
      _3217 = dot(float3(_2752, _2753, _2754), float3(0.212671f, 0.71516f, 0.072169f));
      _3219 = 1.0f / max(1e-06f, _3217);
      _3226 = ((min(_3216, _2433.z) / max(1e-09f, _3216)) * _2438) + saturate(1.0f - _2438);
      _3258 = max(max(max(_3209, ((_2438 * 0.5f) * saturate((((_2674 * 1000.0f) * _2828) * ((float(1.0h / ((half)(8.0h - ((half)(_1757 * 7.0h))))) * _2433.z) - _3216)) / max(1e-06f, _2433.z)))), (saturate(((_3216 - _3217) * _2828) * _3219) * 0.875f)), (saturate((_3216 - (_3217 * 4.0f)) * _3219) * 0.25f));
      _3259 = (_3226 * _3195);
      _3260 = (_3226 * _3197);
      _3261 = (_3226 * _3199);
    } else {
      _3258 = _3209;
      _3259 = _3195;
      _3260 = _3197;
      _3261 = _3199;
    }
    _3269 = saturate(max(min(0.875f, _3258), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _3270 = _3259 * _exposure4.y;
    _3271 = _3260 * _exposure4.y;
    _3272 = _3261 * _exposure4.y;
    _3285 = ((max(0.001f, _2614) + _3200) * _3269) - _3200;
    _3295 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3269 * (_2752 - _3270)) + _3270))));
    _3296 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3269 * (_2753 - _3271)) + _3271))));
    _3297 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3269 * (_2754 - _3272)) + _3272))));
    __3__38__0__1__g_specularResultUAV[int2(_103, _105)] = float4((half)(half(_3295)), (half)(half(_3296)), (half)(half(_3297)), (half)(half(_3285)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_103, _105)] = saturate((_2950 * 0.984375f) + 0.015625f);
    _3307 = select(_2996, 0.0f, _3285);
    _3312 = float(half(lerp(_3307, 1.0f, _2674)));
    _3313 = (_2746 == 64);
    _3315 = ((int)(uint)(_190)) ^ 1;
    if ((((int)(uint)(_3313)) & _3315) == 0) {
      _3332 = saturate(exp2((_3312 * _3312) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3332 = select((_cavityParams.z > 0.0f), select(_190, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _3335 = (_cavityParams.x == 0.0f);
    _3336 = select(_3335, 1.0f, _3332);
    _3337 = float(_208);
    _3338 = float(_209);
    _3339 = float(_210);
    if (_3313) {
      _3345 = (_3336 * _2606);
      _3346 = (_3336 * _2607);
      _3347 = (_3336 * _2608);
    } else {
      _3345 = _2606;
      _3346 = _2607;
      _3347 = _2608;
    }
    _3349 = _2580 * 0.875f;
    _3350 = _2581 * 0.875f;
    _3351 = _2582 * 0.875f;
    if (!(_2670 == 37)) {
      _3353 = (_2670 == 55);
      _3354 = select(_3353, _3349, _3345);
      _3355 = select(_3353, _3350, _3346);
      _3356 = select(_3353, _3351, _3347);
      if ((_2670 == 53) || (_2746 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3371 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1648, _1649, _1650), float3(_1081, _1082, _1083)))))), (1.0f - max(0.75f, (_3312 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3377 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1773), (1.0f - _3312)), 0.0f);
        _3384 = ((_3377.x - _3371.x) * _1646) + _3371.x;
        _3385 = ((_3377.y - _3371.y) * _1646) + _3371.y;
        _3387 = (_3384 * 0.01f) + _3385;
        _3554 = _3384;
        _3555 = _3385;
        _3556 = _3387;
        _3557 = _3387;
        _3558 = _3387;
      } else {
        if ((uint)((int)((uint)((uint)(_2670)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3338) > 0.99f)) {
            _3395 = -0.0f - _3339;
            _3397 = rsqrt(dot(float3(_3395, 0.0f, _3337), float3(_3395, 0.0f, _3337)));  // [sem: invLength]
            _3401 = (_3397 * _3395);
            _3402 = (_3397 * _3337);
          } else {
            _3401 = 1.0f;
            _3402 = 0.0f;
          }
          _3404 = -0.0f - (_3338 * _3402);
          _3407 = (_3402 * _3337) - (_3401 * _3339);
          _3408 = _3401 * _3338;
          _3410 = rsqrt(dot(float3(_3404, _3407, _3408), float3(_3404, _3407, _3408)));  // [sem: invLength]
          _3418 = _viewPos.x + _1076;
          _3419 = _viewPos.y + _1077;
          _3420 = _viewPos.z + _1078;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3425 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3401, 0.0f, _3402), float3(_3418, _3419, _3420)), dot(float3((_3410 * _3404), (_3407 * _3410), (_3410 * _3408)), float3(_3418, _3419, _3420))), 0.0f);
          _3429 = _3425.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3430 = _3425.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3431 = _3425.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3433 = rsqrt(dot(float3(_3429, _3430, _3431), float3(_3429, _3430, _3431)));  // [sem: invLength]
          _3437 = (_3429 * _3433) + _735;
          _3438 = (_3430 * _3433) + _736;
          _3439 = (_3431 * _3433) + _737;
          _3441 = rsqrt(dot(float3(_3437, _3438, _3439), float3(_3437, _3438, _3439)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3454 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1773), (1.0f - _3312)), 0.0f);
          _3461 = _3454.y + (exp2(log2(saturate(dot(float3(_1765, _1766, _1767), float3((_3437 * _3441), (_3438 * _3441), (_3439 * _3441))))) * 32.0f) * 2.5f);
          _3554 = _3454.x;
          _3555 = _3454.y;
          _3556 = (_3461 + (_3454.x * _3354));
          _3557 = (_3461 + (_3454.x * _3355));
          _3558 = (_3461 + (_3454.x * _3356));
        } else {
          _3466 = _3354;
          _3467 = _3355;
          _3468 = _3356;
          if (_3313) {
            if (_2670 == 65) {
              _3537 = _3466;
              _3538 = _3467;
              _3539 = _3468;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3544 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1773), (1.0f - _3312)), 0.0f);
              _3554 = _3544.x;
              _3555 = _3544.y;
              _3556 = ((_3544.x * _3537) + _3544.y);
              _3557 = ((_3544.x * _3538) + _3544.y);
              _3558 = ((_3544.x * _3539) + _3544.y);
            } else {
              _3474 = min(0.99f, _1773);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3479 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3474, saturate(1.0f - (_3312 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3484 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3474, saturate(1.0f - (_3312 * 0.47998047f))), 0.0f);
              _3488 = (_3484.x + _3479.x) * 0.5f;
              _3490 = (_3484.y + _3479.y) * 0.5f;
              _3554 = _3488;
              _3555 = _3490;
              _3556 = ((_3488 * _3466) + _3490);
              _3557 = ((_3488 * _3467) + _3490);
              _3558 = ((_3488 * _3468) + _3490);
            }
          } else {
            if ((_2670 == 33) || (_2670 == 54)) {
              _3507 = max(dot(float3(_2580, _2581, _2582), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3511 = sqrt(_2580) - _3507;
              _3512 = sqrt(_2581) - _3507;
              _3513 = sqrt(_2582) - _3507;
              _3520 = saturate(1.0f - (pow(_1773, 4.0f)));  // [sem: expr_sat]
              _3537 = ((((_3511 * _2671) + _3507) + (_3520 * (_3511 * (_2673 - _2671)))) * _2672);
              _3538 = ((((_3512 * _2671) + _3507) + ((_3512 * (_2673 - _2671)) * _3520)) * _2672);
              _3539 = ((((_3513 * _2671) + _3507) + ((_3513 * (_2673 - _2671)) * _3520)) * _2672);
            } else {
              _3537 = _3466;
              _3538 = _3467;
              _3539 = _3468;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3544 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1773), (1.0f - _3312)), 0.0f);
            _3554 = _3544.x;
            _3555 = _3544.y;
            _3556 = ((_3544.x * _3537) + _3544.y);
            _3557 = ((_3544.x * _3538) + _3544.y);
            _3558 = ((_3544.x * _3539) + _3544.y);
          }
        }
      }
    } else {
      _3466 = _3349;
      _3467 = _3350;
      _3468 = _3351;
      if (_3313) {
        if (_2670 == 65) {
          _3537 = _3466;
          _3538 = _3467;
          _3539 = _3468;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3544 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1773), (1.0f - _3312)), 0.0f);
          _3554 = _3544.x;
          _3555 = _3544.y;
          _3556 = ((_3544.x * _3537) + _3544.y);
          _3557 = ((_3544.x * _3538) + _3544.y);
          _3558 = ((_3544.x * _3539) + _3544.y);
        } else {
          _3474 = min(0.99f, _1773);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3479 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3474, saturate(1.0f - (_3312 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3484 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3474, saturate(1.0f - (_3312 * 0.47998047f))), 0.0f);
          _3488 = (_3484.x + _3479.x) * 0.5f;
          _3490 = (_3484.y + _3479.y) * 0.5f;
          _3554 = _3488;
          _3555 = _3490;
          _3556 = ((_3488 * _3466) + _3490);
          _3557 = ((_3488 * _3467) + _3490);
          _3558 = ((_3488 * _3468) + _3490);
        }
      } else {
        if ((_2670 == 33) || (_2670 == 54)) {
          _3507 = max(dot(float3(_2580, _2581, _2582), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3511 = sqrt(_2580) - _3507;
          _3512 = sqrt(_2581) - _3507;
          _3513 = sqrt(_2582) - _3507;
          _3520 = saturate(1.0f - (pow(_1773, 4.0f)));  // [sem: expr_sat]
          _3537 = ((((_3511 * _2671) + _3507) + (_3520 * (_3511 * (_2673 - _2671)))) * _2672);
          _3538 = ((((_3512 * _2671) + _3507) + ((_3512 * (_2673 - _2671)) * _3520)) * _2672);
          _3539 = ((((_3513 * _2671) + _3507) + ((_3513 * (_2673 - _2671)) * _3520)) * _2672);
        } else {
          _3537 = _3466;
          _3538 = _3467;
          _3539 = _3468;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3544 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1773), (1.0f - _3312)), 0.0f);
        _3554 = _3544.x;
        _3555 = _3544.y;
        _3556 = ((_3544.x * _3537) + _3544.y);
        _3557 = ((_3544.x * _3538) + _3544.y);
        _3558 = ((_3544.x * _3539) + _3544.y);
      }
    }
    _3561 = select((_3313 || _2996), 1.0f, _3336) * _2503;
    _3568 = _2571 * _2503;
    _3569 = _2572 * _2503;
    _3570 = _2573 * _2503;
    if (_1993 || _1725) {
      _3829 = _1756;
      _3830 = _1757;
      _3831 = _1758;
      _3832 = _1759;
      _3833 = _1760;
      _3834 = _3307;
      if (_1764) {
        _3840 = _3834;
        _3841 = _3831;
        _3842 = _3832;
        _3843 = _3833;
        _3844 = _3830;
        _3845 = _3829;
        _3846 = 0.0f;
        _3847 = 0.0f;
        _3848 = 0.0f;
        _3849 = (_3568 * _1655);
        _3850 = (_3569 * _1656);
        _3851 = (_3570 * _1657);
      } else {
        _3840 = _3834;
        _3841 = _3831;
        _3842 = _3832;
        _3843 = _3833;
        _3844 = _3830;
        _3845 = _3829;
        _3846 = _3568;
        _3847 = _3569;
        _3848 = _3570;
        _3849 = 0.0f;
        _3850 = 0.0f;
        _3851 = 0.0f;
      }
    } else {
      if (!((_1651 == 6) || ((_1761 == 106) || (((uint)((int)(_1651) + (int)(-27)) < (uint)2) || ((_1651 == 105) || (_1651 == 26)))))) {
        if (!(_1651 == 7)) {
          _3591 = exp2(log2(_3307) * (saturate(_125 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3601 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_113, _114), 0.0f);
          bool __branch_chain_3585;
          if ((_1651 == 15) || ((_1761 == 12) || ((_1651 & -4) == 16))) {
            _3620 = false;
            _3621 = true;
            __branch_chain_3585 = true;
          } else {
            if (!((uint)_1651 > (uint)10)) {
              _3620 = true;
              _3621 = false;
              __branch_chain_3585 = true;
            } else {
              if ((uint)_1651 < (uint)20) {
                _3620 = false;
                _3621 = false;
                __branch_chain_3585 = true;
              } else {
                if (!(_1651 == 97)) {
                  _3620 = (_1651 != 107);
                  _3621 = false;
                  __branch_chain_3585 = true;
                } else {
                  _3818 = _2590;
                  _3819 = _2674;
                  _3820 = _2580;
                  _3821 = _2581;
                  _3822 = _2582;
                  __branch_chain_3585 = false;
                }
              }
            }
          }
          if (__branch_chain_3585) {
            if (_3601.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3601.y < 1.0f) {
                  _3631 = (_1651 == 36);
                  if (!_3631) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3653 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1076) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1078) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3659 = _3653.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3660 = _3653.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3661 = _3653.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3662 = _3653.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3659 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3660 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3661 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3662 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3669 = 1.0f - saturate(((_viewPos.y + _1077) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3669 <= 0.0f)) {
                    _3672 = saturate(_3591);  // [sem: _3591_sat]
                    _3685 = ((_3660 * 0.33951f) + (_3659 * 0.61312f)) + (_3661 * 0.04737f);
                    _3686 = ((_3660 * 0.91636f) + (_3659 * 0.0702f)) + (_3661 * 0.01345f);
                    _3687 = ((_3660 * 0.10958f) + (_3659 * 0.02062f)) + (_3661 * 0.8698f);
                    _3692 = select(_3621, 1.0f, ((float)((bool)(saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3697 = 1.0f - _3601.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3631) {
                        _3728 = ((((_3697 * 10.0f) * _3662) * _3669) * _3672);
                        _3731 = _3685;
                        _3732 = _3686;
                        _3733 = _3687;
                        _3734 = saturate(_3728);  // [sem: _3728_sat]
                      } else {
                        _3708 = saturate(_3662 + -0.5f);  // [sem: expr_sat]
                        _3731 = _3685;
                        _3732 = _3686;
                        _3733 = _3687;
                        // [sem: _3728_sat]
                        _3734 = ((((_3708 * 2.0f) * max((_3692 * _3601.x), min((_3672 * ((_3601.x * 7.0f) + 3.0f)), (_3708 * 40.0f)))) + (((_3697 * 10.0f) * _3672) * saturate((0.5f - _3662) * 2.0f))) * _3669);
                      }
                    } else {
                      _3726 = ((_3669 * _3662) * _3601.x) * _3692;
                      if (_3631) {
                        _3728 = _3726;
                        _3731 = _3685;
                        _3732 = _3686;
                        _3733 = _3687;
                        _3734 = saturate(_3728);  // [sem: _3728_sat]
                      } else {
                        _3731 = _3685;
                        _3732 = _3686;
                        _3733 = _3687;
                        _3734 = _3726;  // [sem: _3728_sat]
                      }
                    }
                  } else {
                    _3731 = 0.0f;
                    _3732 = 0.0f;
                    _3733 = 0.0f;
                    _3734 = 0.0f;  // [sem: _3728_sat]
                  }
                  _3738 = ((1.0f - _3601.w) * (1.0f - _3601.y)) * _3734;
                  _3739 = (_3738 > 0.0001f);
                  if (_3739) {
                    if (_3621) {
                      _3742 = saturate(_3738);  // [sem: _3738_sat]
                      _3769 = (((sqrt(_3731 * _2580) - _2580) * _3742) + _2580);
                      _3770 = (((sqrt(_3732 * _2581) - _2581) * _3742) + _2581);
                      _3771 = (((sqrt(_3733 * _2582) - _2582) * _3742) + _2582);
                    } else {
                      _3769 = ((_3738 * (_3731 - _2580)) + _2580);
                      _3770 = ((_3738 * (_3732 - _2581)) + _2581);
                      _3771 = ((_3738 * (_3733 - _2582)) + _2582);
                    }
                  } else {
                    _3769 = _2580;
                    _3770 = _2581;
                    _3771 = _2582;
                  }
                  if (_3631 && _3739) {
                    if (_3621) {
                      _3786 = (((sqrt(_2674 * 0.25f) - _2674) * saturate(_3738)) + _2674);
                      _3787 = _3769;
                      _3788 = _3770;
                      _3789 = _3771;
                    } else {
                      _3786 = ((_3738 * (0.25f - _2674)) + _2674);
                      _3787 = _3769;
                      _3788 = _3770;
                      _3789 = _3771;
                    }
                  } else {
                    _3786 = _2674;
                    _3787 = _3769;
                    _3788 = _3770;
                    _3789 = _3771;
                  }
                } else {
                  _3786 = _2674;
                  _3787 = _2580;
                  _3788 = _2581;
                  _3789 = _2582;
                }
                _3790 = saturate(_3787);  // [sem: _3787_sat]
                _3791 = saturate(_3788);  // [sem: _3788_sat]
                _3792 = saturate(_3789);  // [sem: _3789_sat]
                _3797 = (_3786 * (1.0f - _3591)) + _3591;
                _3800 = ((_3786 - _3797) * _3601.y) + _3797;
                _3807 = (((_3591 * _3591) * _3601.z) * ((float)((bool)(_3620)))) * saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f)));
                _3808 = _3807 * -0.5f;
                _3818 = (_2590 - (_3591 * _2590));
                _3819 = (_3800 - (_3807 * _3800));
                _3820 = ((_3808 * _3790) + _3790);
                _3821 = ((_3808 * _3791) + _3791);
                _3822 = ((_3808 * _3792) + _3792);
              } else {
                _3818 = _2590;
                _3819 = _2674;
                _3820 = _2580;
                _3821 = _2581;
                _3822 = _2582;
              }
            } else {
              _3818 = _2590;
              _3819 = _2674;
              _3820 = _2580;
              _3821 = _2581;
              _3822 = _2582;
            }
          }
          _3829 = (half)(half(_3818));
          _3830 = (half)(half(_3819));
          _3831 = (half)(half(_3820));
          _3832 = (half)(half(_3821));
          _3833 = (half)(half(_3822));
          _3834 = _3591;
        } else {
          _3829 = _1756;
          _3830 = _1757;
          _3831 = _1758;
          _3832 = _1759;
          _3833 = _1760;
          _3834 = _3307;
        }
        if (_1764) {
          _3840 = _3834;
          _3841 = _3831;
          _3842 = _3832;
          _3843 = _3833;
          _3844 = _3830;
          _3845 = _3829;
          _3846 = 0.0f;
          _3847 = 0.0f;
          _3848 = 0.0f;
          _3849 = (_3568 * _1655);
          _3850 = (_3569 * _1656);
          _3851 = (_3570 * _1657);
        } else {
          _3840 = _3834;
          _3841 = _3831;
          _3842 = _3832;
          _3843 = _3833;
          _3844 = _3830;
          _3845 = _3829;
          _3846 = _3568;
          _3847 = _3569;
          _3848 = _3570;
          _3849 = 0.0f;
          _3850 = 0.0f;
          _3851 = 0.0f;
        }
      } else {
        _3840 = _3307;
        _3841 = _1758;
        _3842 = _1759;
        _3843 = _1760;
        _3844 = _1757;
        _3845 = _1756;
        _3846 = _3568;
        _3847 = _3569;
        _3848 = _3570;
        _3849 = 0.0f;
        _3850 = 0.0f;
        _3851 = 0.0f;
      }
    }
    half4 _3853 = __3__36__0__0__g_sceneShadowColor.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3858 = float(_3853.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3859 = float(_3853.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3860 = float(_3853.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1725) {
      _3864 = __3__36__0__0__g_sceneNormal.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3880 = min(1.0f, ((((float)((uint)((uint)(_3864.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3881 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3864.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3882 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3864.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3884 = rsqrt(dot(float3(_3880, _3881, _3882), float3(_3880, _3881, _3882)));  // [sem: invLength]
      _3892 = (half)(half(_3884 * _3880));
      _3893 = (half)(half(_3884 * _3881));
      _3894 = (half)(half(_3884 * _3882));
    } else {
      _3892 = _525;
      _3893 = _526;
      _3894 = _527;
    }
    _3897 = (_sunDirection.y > 0.0f);
    if ((_3897) || ((!(_3897)) && (_sunDirection.y > _moonDirection.y))) {
      _3909 = _sunDirection.x;
      _3910 = _sunDirection.y;
      _3911 = _sunDirection.z;
    } else {
      _3909 = _moonDirection.x;
      _3910 = _moonDirection.y;
      _3911 = _moonDirection.z;
    }
    if ((_3897) || ((!(_3897)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3935 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3935 = 0.0f;  // [sem: expr_sat]
      }
      _3993 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3935) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3969 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3969 = 0.0f;  // [sem: expr_sat]
      }
      _3993 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3969) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _4000 = _viewPos.x + _1076;
    _4001 = _viewPos.y + _1077;
    _4002 = _4001 + _earthRadius;
    _4003 = _viewPos.z + _1078;
    _4009 = sqrt(((_4000 * _4000) + (_4002 * _4002)) + (_4003 * _4003));
    _4014 = dot(float3((_4000 / _4009), (_4002 / _4009), (_4003 / _4009)), float3(_3909, _3910, _3911));
    _4020 = min(max(((_4009 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _4028 = max(_4020, 0.0f);
    _4035 = (-0.0f - sqrt((_4028 + (_earthRadius * 2.0f)) * _4028)) / (_4028 + _earthRadius);
    if (_4014 > _4035) {
      _4058 = ((exp2(log2(saturate((_4014 - _4035) / (1.0f - _4035))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4058 = ((exp2(log2(saturate((_4035 - _4014) / (_4035 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4063 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4020 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4058), 0.0f);
    _4085 = ((_4063.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4103 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4063.x) + _4085) * -1.442695f);
    _4104 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4063.x) + _4085) * -1.442695f);
    _4105 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4063.x) + _4085) * -1.442695f);
    _4121 = sqrt(_2679);
    _4129 = (_cloudAltitude - (max(((_4121 * _4121) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4141 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3910 > 0.0f))) - (int)((int)(uint)((int)(_3910 < 0.0f)))))) * 0.5f))) + _4129;
    if (_1077 < _4129) {
      _4144 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3909, _3910, _3911));
      _4150 = select((abs(_4144) < 1e-08f), 1e+08f, ((_4141 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1076, _1077, _1078))) / _4144));
      _4156 = ((_4150 * _3909) + _1076);
      _4157 = _4141;
      _4158 = ((_4150 * _3911) + _1078);
    } else {
      _4156 = _1076;
      _4157 = _1077;
      _4158 = _1078;
    }
    _4178 = saturate(abs(_3910) * 4.0f);  // [sem: expr_sat]
    _4180 = (_4178 * _4178) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4156 * 5e-05f) + 0.5f), ((_4157 - _4129) / _cloudThickness), ((_4158 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4187 = ((1.0f - _4180) * saturate(((_1077 - _cloudThickness) - _4129) * 0.1f)) + _4180;
    _4188 = _4187 * (((_4104 * 0.33951f) + (_4103 * 0.61312f)) + (_4105 * 0.04737f));
    _4189 = _4187 * (((_4104 * 0.91636f) + (_4103 * 0.0702f)) + (_4105 * 0.01345f));
    _4190 = _4187 * (((_4104 * 0.10958f) + (_4103 * 0.02062f)) + (_4105 * 0.8698f));
    _4210 = float(_3841);
    _4211 = float(_3842);
    _4212 = float(_3843);
    if (!_2618) {
      _4218 = (_189 && ((uint)((int)(_1651) + (int)(-105)) < (uint)2));
    } else {
      _4218 = true;
    }
    _4220 = float(max(0.010002136h, _3844));
    _4221 = float(_3845);
    _4224 = (_1651 == 107);
    _4227 = _1719 || (((uint)((int)(_1651) + (int)(-11)) < (uint)9) || (_4224 || _4218));
    if ((_1761 == 26) || ((_1651 == 105) || (_1651 == 28))) {
      _4238 = true;
      _4240 = _4238;
      _4241 = _4224;
    } else {
      _4235 = (_1651 == 106);
      if (!(_1651 == 19)) {
        _4238 = _4235;
        _4240 = _4238;
        _4241 = _4224;
      } else {
        _4240 = _4235;
        _4241 = true;
      }
    }
    _4248 = float(_3892);
    _4249 = float(_3893);
    _4250 = float(_3894);
    _4252 = __3__36__0__0__g_sceneDecalMask.Load(int3(_103, _105, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1651 == 97) {
      _4264 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4252.x)) >> 2)))) * 0.015873017f);
      _4265 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4252.x) & 2)))) >> 1) + (int)(97));
      _4266 = 0.0f;
      _4267 = 0.0f;
      _4268 = 0.0f;
      _4269 = 0.0f;
    } else {
      _4264 = select(_4227, _4221, 0.0f);
      _4265 = _1651;
      _4266 = _1149;
      _4267 = _1150;
      _4268 = _1151;
      _4269 = _1152;
    }
    _4272 = (_4265 == 40);
    _4276 = float(saturate(_209));
    _4277 = _4276 * _4276;
    _4278 = _4277 * _4277;
    _4279 = _4278 * _4278;
    _4290 = ((_4279 * _4279) * select(((_2424 || (_4240 || _4241)) || _4272), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _108), (_bufferSizeAndInvSize.w * _109)), 0.0f))).y);
    _4295 = _4248 - (_4290 * _4248);
    _4296 = (_4290 * (1.0f - _4249)) + _4249;
    _4297 = _4250 - (_4290 * _4250);
    _4299 = rsqrt(dot(float3(_4295, _4296, _4297), float3(_4295, _4296, _4297)));  // [sem: invLength]
    _4300 = _4295 * _4299;
    _4301 = _4296 * _4299;
    _4302 = _4297 * _4299;
    _4305 = (_4265 == 37) || (_4265 == 55);
    _4307 = select((_4227 || _4305), 0.0f, _4221);
    _4308 = (_4265 == 52);
    if (_4308) {
      _4315 = saturate(((_4211 + _4210) + _4212) * 1.2f);  // [sem: expr_sat]
    } else {
      _4315 = 1.0f;  // [sem: expr_sat]
    }
    _4321 = (0.7f / min(max(max(max(_4210, _4211), _4212), 0.01f), 0.7f)) * _4315;
    _4331 = (((_4321 * _4210) + -0.04f) * _4307) + 0.04f;
    _4332 = (((_4321 * _4211) + -0.04f) * _4307) + 0.04f;
    _4333 = (((_4321 * _4212) + -0.04f) * _4307) + 0.04f;
    _4334 = float(_3844);
    _4335 = _4265 & -2;
    _4336 = (_4335 == 64);
    _4339 = ((((int)(uint)(_4336)) & _3315) == 0);
    if (_4339) {
      _4352 = saturate(exp2((_4334 * _4334) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4352 = select((_cavityParams.z > 0.0f), select(_190, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _4353 = select(_3335, 1.0f, _4352);
    if (_4336) {
      _4359 = (_4353 * _4331);
      _4360 = (_4353 * _4332);
      _4361 = (_4353 * _4333);
    } else {
      _4359 = _4331;
      _4360 = _4332;
      _4361 = _4333;
    }
    _4362 = _4220 * _4220;
    _4363 = _4362 * _4362;
    _4365 = ((uint)((int)(_4265) + (int)(-97)) < (uint)2);
    _4367 = select(_4365, 0.5f, (_4220 * 0.60009766f));
    _4368 = _4367 * _4367;
    _4369 = _4368 * _4368;
    if (!((_4265 == 98) || (_4335 == 96))) {
      if ((uint)((int)(_4265) + (int)(-105)) < (uint)2) {
        _4385 = _189;
        _4388 = _4385;
        _4389 = (_4265 == 7);
      } else {
        if ((uint)_4265 > (uint)11) {
          if (!(((uint)_4265 < (uint)21) || (_4265 == 107))) {
            _4385 = false;
            _4388 = _4385;
            _4389 = (_4265 == 7);
          } else {
            _4388 = false;
            _4389 = true;
          }
        } else {
          if (!(_4265 == 6)) {
            _4385 = false;
            _4388 = _4385;
            _4389 = (_4265 == 7);
          } else {
            _4388 = false;
            _4389 = true;
          }
        }
      }
    } else {
      _4385 = true;
      _4388 = _4385;
      _4389 = (_4265 == 7);
    }
    _4394 = exp2(log2(float(_3853.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3897) || ((!(_3897)) && (_sunDirection.y > _moonDirection.y))) {
      _4406 = _sunDirection.x;
      _4407 = _sunDirection.y;
      _4408 = _sunDirection.z;
    } else {
      _4406 = _moonDirection.x;
      _4407 = _moonDirection.y;
      _4408 = _moonDirection.z;
    }
    _4409 = _lightingParams.x * _3993;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4188/_4189/_4190 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4410 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4188 * _4409) : ((((_4188 * 0.61312f) + (_4189 * 0.33951f)) + (_4190 * 0.04737f)) * _4409);
    _4411 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4189 * _4409) : ((((_4188 * 0.0702f) + (_4189 * 0.91636f)) + (_4190 * 0.01345f)) * _4409);
    _4412 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4190 * _4409) : ((((_4188 * 0.02062f) + (_4189 * 0.10958f)) + (_4190 * 0.8698f)) * _4409);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4413 = _4406 - _1081;
    _4414 = _4407 - _1082;
    _4415 = _4408 - _1083;
    _4417 = rsqrt(dot(float3(_4413, _4414, _4415), float3(_4413, _4414, _4415)));  // [sem: invLength]
    _4418 = _4417 * _4413;
    _4419 = _4417 * _4414;
    _4420 = _4417 * _4415;
    _4421 = dot(float3(float(select(_1719, _208, _3892)), float(select(_1719, _209, _3893)), float(select(_1719, _210, _3894))), float3(_4406, _4407, _4408));
    _4422 = dot(float3(_4300, _4301, _4302), float3(_4406, _4407, _4408));
    _4424 = saturate(dot(float3(_4300, _4301, _4302), float3(_1765, _1766, _1767)));  // [sem: expr_sat]
    _4426 = saturate(dot(float3(_4300, _4301, _4302), float3(_4418, _4419, _4420)));  // [sem: expr_sat]
    _4427 = dot(float3(_1765, _1766, _1767), float3(_4418, _4419, _4420));
    _4429 = saturate(dot(float3(_4406, _4407, _4408), float3(_4418, _4419, _4420)));  // [sem: expr_sat]
    _4430 = (_4335 == 66);
    _4431 = (_4265 == 53);
    _4432 = _4431 || _4430;
    if (_4432) {
      _4434 = max(0.05f, _4220);
      if (_4431) {
        _4449 = (((asfloat(_globalLightParams.z) * _4220) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_280)));
      } else {
        _4449 = _bevelParams.y;
      }
      _4463 = _2682 + 1.0f;
      _4467 = (_1646 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4472 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1076, _1077, _1078), float3(((_1650 * _3338) - (_1649 * _3339)), ((_1648 * _3339) - (_1650 * _3337)), ((_1649 * _3337) - (_1648 * _3338)))) * 2.0f) / _4463) * _4467), (((dot(float3(_1076, _1077, _1078), float3(_1648, _1649, _1650)) * 0.5f) / _4463) * _4467)), 0.0f);
      _4479 = saturate((_4220 * 2.0f) + (_1646 * 0.5f));  // [sem: expr_sat]
      _4480 = _4472.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4481 = _4472.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4482 = _4472.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4493 = dot(float3(_1648, _1649, _1650), float3(_4406, _4407, _4408));
      _4494 = dot(float3(_1648, _1649, _1650), float3(_1765, _1766, _1767));
      _4500 = cos(abs(asin(_4494) - asin(_4493)) * 0.5f);
      _4504 = _4406 - (_4493 * _1648);
      _4505 = _4407 - (_4493 * _1649);
      _4506 = _4408 - (_4493 * _1650);
      _4510 = _1765 - (_4494 * _1648);
      _4511 = _1766 - (_4494 * _1649);
      _4512 = _1767 - (_4494 * _1650);
      // [sem: invLength]
      _4519 = rsqrt((dot(float3(_4510, _4511, _4512), float3(_4510, _4511, _4512)) * dot(float3(_4504, _4505, _4506), float3(_4504, _4505, _4506))) + 0.0001f) * dot(float3(_4504, _4505, _4506), float3(_4510, _4511, _4512));
      _4523 = sqrt(saturate((_4519 * 0.5f) + 0.5f));
      _4532 = _4434 * _4434;
      _4541 = saturate(_variableRateShadingParams.z * _4532);  // [sem: expr_sat]
      _4544 = saturate(_variableRateShadingParams.w * _4532);  // [sem: expr_sat]
      _4545 = _4434 * 0.4f;
      _4546 = log2(_4210);
      _4547 = log2(_4211);
      _4548 = log2(_4212);
      _4552 = _4494 + _4493;
      _4553 = _4552 - (_debugNormal.x * _4449);
      _4554 = _4523 * 1.4142135f;
      _4555 = saturate(asfloat(_globalLightParams.y) * _4532) * _4554;
      _4557 = (_4553 * _4553) * -0.5f;
      _4563 = exp2((_4557 / (_4555 * _4555)) * 1.442695f) / (_4555 * 2.5066283f);
      _4569 = 1.0f - sqrt(saturate((dot(float3(_1765, _1766, _1767), float3(_4406, _4407, _4408)) * 0.5f) + 0.5f));
      _4570 = _4569 * _4569;
      _4576 = (_4523 * 0.25f) * (((_4570 * _4570) * (_4569 * 0.9534794f)) + 0.046520565f);
      if (_4265 == 66) {
        _4579 = (_4545 * _4545) * _4554;
        _4591 = (((exp2((_4557 / (_4579 * _4579)) * 1.442695f) / (_4579 * 2.5066283f)) + _4563) * _4576);
      } else {
        _4591 = (_4576 * _4563);
      }
      _4595 = _4552 - _4449;
      _4604 = 1.0f / ((1.19f / _4500) + (_4500 * 0.36f));
      _4609 = ((_4604 * (0.6f - (_4519 * 0.8f))) + 1.0f) * _4523;
      _4615 = 1.0f - (sqrt(saturate(1.0f - (_4609 * _4609))) * _4500);
      _4616 = _4615 * _4615;
      _4620 = 0.9534794f - ((_4616 * _4616) * (_4615 * 0.9534794f));
      _4621 = _4604 * _4609;
      _4626 = (sqrt(1.0f - (_4621 * _4621)) * 0.5f) / _4500;
      _4638 = ((_4620 * _4620) * (exp2((((_4595 * _4595) * -0.5f) / (_4541 * _4541)) * 1.442695f) / (_4541 * 2.5066283f))) * exp2(-5.741926f - (_4519 * 5.265837f));
      _4642 = _4552 - (_debugNormal.y * _4449);
      _4652 = 1.0f - (_4500 * 0.5f);
      _4653 = _4652 * _4652;
      _4657 = (_4653 * _4653) * (0.9534794f - (_4500 * 0.4767397f));
      _4659 = 0.9534794f - _4657;
      _4660 = 0.8f / _4500;
      _4676 = (((_4659 * _4659) * (_4657 + 0.046520565f)) * (exp2((((_4642 * _4642) * -0.5f) / (_4544 * _4544)) * 1.442695f) / (_4544 * 2.5066283f))) * exp2((_4519 * 24.525816f) + -24.208424f);
      _4683 = saturate(_4422);  // [sem: _4422_sat]
      _4693 = -0.0f - _4683;
      _4704 = saturate((_4422 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4709 = max(0.001f, dot(float3(_4210, _4211, _4212), float3(0.3f, 0.59f, 0.11f)));
      _4728 = ((((1.0f - abs(_4422)) - _4704) * 0.33f) + _4704) * 0.07957747f;
      _4730 = (exp2(log2(_4210 / _4709) * (1.0f - _3858)) * _4728) * sqrt(_4210);
      _4732 = (exp2(log2(_4211 / _4709) * (1.0f - _3859)) * _4728) * sqrt(_4211);
      _4734 = (exp2(log2(_4212 / _4709) * (1.0f - _3860)) * _4728) * sqrt(_4212);
      _4741 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4676 * exp2(log2(exp2(_4546)) * _4660)) + (_4638 * exp2(_4626 * _4546))) * _4693)))));
      _4742 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4676 * exp2(log2(exp2(_4547)) * _4660)) + (_4638 * exp2(_4626 * _4547))) * _4693)))));
      _4743 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4676 * exp2(log2(exp2(_4548)) * _4660)) + (_4638 * exp2(_4626 * _4548))) * _4693)))));
      _4753 = -0.0f - min(0.0f, ((_3858 * 0.31830987f) * min(0.0f, (-0.0f - ((_4591 * (lerp(_4480, 1.0f, _4479))) * _4683)))));
      _4754 = -0.0f - min(0.0f, ((_3859 * 0.31830987f) * min(0.0f, (-0.0f - ((_4591 * (lerp(_4481, 1.0f, _4479))) * _4683)))));
      _4755 = -0.0f - min(0.0f, ((_3860 * 0.31830987f) * min(0.0f, (-0.0f - ((_4591 * (lerp(_4482, 1.0f, _4479))) * _4683)))));
      if (!_4430) {
        _4757 = _4741;
        _4758 = _4742;
        _4759 = _4743;
        _4760 = _4753;
        _4761 = _4754;
        _4762 = _4755;
        _4763 = _4730;
        _4764 = _4732;
        _4765 = _4734;
        if (!_4431) {
          _4767 = (_4265 == 33);
          _4768 = (_4265 == 54);
          _4769 = _4767 || _4768;
          if (_4769) {
            _4784 = (saturate(_4421) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4269) + 1.0f);
            _4790 = max(dot(float3(_4210, _4211, _4212), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4791 = sqrt(_4210);
            _4792 = sqrt(_4211);
            _4793 = sqrt(_4212);
            _4794 = _4791 - _4790;
            _4795 = _4792 - _4790;
            _4796 = _4793 - _4790;
            _4803 = saturate(1.0f - (pow(_4424, 4.0f)));  // [sem: expr_sat]
            _4816 = (((_4795 * _4266) + _4790) + ((_4795 * (_4269 - _4266)) * _4803)) * _4267;
            _4819 = saturate(1.0f - saturate(_4427));  // [sem: expr_sat]
            _4820 = _4819 * _4819;
            _4822 = (_4820 * _4820) * _4819;
            _4825 = _4822 * saturate(_4816 * 50.0f);
            _4826 = 1.0f - _4822;
            _4827 = _4826 * _4267;
            _4831 = (_4827 * (((_4794 * _4266) + _4790) + (_4803 * (_4794 * (_4269 - _4266))))) + _4825;
            _4832 = (_4826 * _4816) + _4825;
            _4833 = (_4827 * (((_4796 * _4266) + _4790) + ((_4796 * (_4269 - _4266)) * _4803))) + _4825;
            _4834 = min(_4426, 0.9999f);
            _4835 = _4834 * _4834;
            _4836 = 1.0f - _4835;
            _4848 = (((exp2(((-0.0f - _4835) / (_4836 * _4363)) * 1.442695f) * 4.0f) / (_4836 * _4836)) + 1.0f) / ((_4363 * 12.566371f) + 3.1415927f);
            _4852 = ((_4424 + _4422) - (_4424 * _4422)) * 4.0f;
            _4856 = (_4831 * _4848) / _4852;
            _4857 = (_4832 * _4848) / _4852;
            _4858 = (_4833 * _4848) / _4852;
            _4859 = 1.0f - _4362;
            _4871 = (((_4426 * _4363) - _4426) * _4426) + 1.0f;
            _4875 = (_4363 / ((_4871 * _4871) * 3.1415927f)) * (0.5f / ((((_4424 * _4859) + _4362) * _4421) + (_4424 * ((_4421 * _4859) + _4362))));
            _4891 = saturate(_4422);  // [sem: _4422_sat]
            _4896 = (_4268 * 1.5f) + 2.5f;
            _4897 = _4896 * _4896;
            _4907 = (max(0.0f, (0.3f - _4421)) * 0.25f) * ((exp2(_4897 * -0.48089835f) * 3.0f) + exp2(_4897 * -1.442695f));
            _4932 = (((1.0f - _4269) * 0.4774648f) * saturate(_4268)) * saturate((pow(_4426, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4421))) * 3.0f));
            _4937 = (_4932 * _4791);
            _4938 = (_4932 * _4792);
            _4939 = (_4932 * _4793);
            _4940 = ((((max((_4875 * _4831), 0.0f) - _4856) * _4266) + _4856) * _4891);
            _4941 = ((((max((_4875 * _4832), 0.0f) - _4857) * _4266) + _4857) * _4891);
            _4942 = ((((max((_4875 * _4833), 0.0f) - _4858) * _4266) + _4858) * _4891);
            _4943 = (((_4791 * _3858) * _4907) + _4784);
            _4944 = (((_4792 * _3859) * _4907) + _4784);
            _4945 = (((_4793 * _3860) * _4907) + _4784);
            if (!_4767) {
              if (_4768) {
                _5109 = _4760;
                _5110 = _4761;
                _5111 = _4762;
                _5112 = _4763;
                _5113 = _4764;
                _5114 = _4765;
                if (_4305) {
                  _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                  _5121 = _1765 - (_5117 * _4300);
                  _5122 = _1766 - (_5117 * _4301);
                  _5123 = _1767 - (_5117 * _4302);
                  _5124 = _4406 - _5121;
                  _5125 = _4407 - _5122;
                  _5126 = _4408 - _5123;
                  _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                  _5129 = _5124 * _5128;
                  _5130 = _5125 * _5128;
                  _5131 = _5126 * _5128;
                  _5132 = -0.0f - _5121;
                  _5133 = -0.0f - _5122;
                  _5134 = -0.0f - _5123;
                  _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                  _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                  _5140 = saturate(_4422);  // [sem: _4422_sat]
                  _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                  _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = _5114;
                  _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                  _5184 = _5138;
                  _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                  _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                  _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                } else {
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = _5114;
                  _5183 = _4427;
                  _5184 = _4426;
                  _5185 = _5109;
                  _5186 = _5110;
                  _5187 = _5111;
                }
              } else {
                _4948 = saturate(_4421);  // [sem: _4421_sat]
                _4949 = 1.0f - _4363;
                _4950 = 1.0f - _4429;
                _4951 = _4950 * _4950;
                _4954 = ((_4951 * _4951) * _4950) + _4429;
                _4955 = 1.0f - _4948;
                _4956 = _4955 * _4955;
                _4961 = 1.0f - _4424;
                _4962 = _4961 * _4961;
                _4989 = (_4948 * 0.31830987f) * ((((_4429 * ((((_4949 * 34.5f) + -59.0f) * _4949) + 24.5f)) * exp2(-0.0f - (max(((_4949 * 73.2f) + -21.2f), 8.9f) * sqrt(_4426)))) + _4954) + ((((1.0f - ((_4956 * _4956) * (_4955 * 0.75f))) * (1.0f - ((_4962 * _4962) * (_4961 * 0.75f)))) - _4954) * saturate((_4949 * 2.2f) + -0.5f)));
                _4992 = saturate(1.0f - saturate(_4427));  // [sem: expr_sat]
                _4993 = _4992 * _4992;
                _4995 = (_4993 * _4993) * _4992;
                _4998 = _4995 * saturate(_4360 * 50.0f);
                _4999 = 1.0f - _4995;
                _5003 = (_4999 * _4359) + _4998;
                _5004 = (_4999 * _4360) + _4998;
                _5005 = (_4999 * _4361) + _4998;
                if (!(_4265 == 29)) {
                  _5007 = saturate(_4422);  // [sem: _4422_sat]
                  _5008 = 1.0f - _4362;
                  _5020 = (((_4426 * _4363) - _4426) * _4426) + 1.0f;
                  _5024 = (_4363 / ((_5020 * _5020) * 3.1415927f)) * (0.5f / ((((_4424 * _5008) + _4362) * _4422) + (_4424 * ((_4422 * _5008) + _4362))));
                  _5035 = (max((_5024 * _5003), 0.0f) * _5007);
                  _5036 = (max((_5024 * _5004), 0.0f) * _5007);
                  _5037 = (max((_5024 * _5005), 0.0f) * _5007);
                } else {
                  _5035 = 0.0f;
                  _5036 = 0.0f;
                  _5037 = 0.0f;
                }
                if (_4336) {
                  if (_4265 == 65) {
                    _5081 = _5035;
                    _5082 = _5036;
                    _5083 = _5037;
                    _5086 = max(1e-06f, _exposure2.x);
                    _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                    _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                    _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                    _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                    _5183 = _4427;
                    _5184 = _4426;
                    _5185 = _5081;
                    _5186 = _5082;
                    _5187 = _5083;
                  } else {
                    _5045 = 1.0f - _4368;
                    _5057 = (((_4426 * _4369) - _4426) * _4426) + 1.0f;
                    _5061 = (_4369 / ((_5057 * _5057) * 3.1415927f)) * (0.5f / ((((_4424 * _5045) + _4368) * _4422) + (_4424 * ((_4422 * _5045) + _4368))));
                    _5068 = saturate(_4422) * 0.39990234f;
                    _5076 = ((max((_5061 * _5003), 0.0f) * _5068) + (_5035 * 0.60009766f));
                    _5077 = ((max((_5061 * _5004), 0.0f) * _5068) + (_5036 * 0.60009766f));
                    _5078 = ((max((_5061 * _5005), 0.0f) * _5068) + (_5037 * 0.60009766f));
                    if (_4265 == 65) {
                      _5081 = _5076;
                      _5082 = _5077;
                      _5083 = _5078;
                      _5086 = max(1e-06f, _exposure2.x);
                      _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                      _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                      _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                      _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                      _5183 = _4427;
                      _5184 = _4426;
                      _5185 = _5081;
                      _5186 = _5082;
                      _5187 = _5083;
                    } else {
                      _5109 = _5076;
                      _5110 = _5077;
                      _5111 = _5078;
                      _5112 = _4989;
                      _5113 = _4989;
                      _5114 = _4989;
                      if (_4305) {
                        _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                        _5121 = _1765 - (_5117 * _4300);
                        _5122 = _1766 - (_5117 * _4301);
                        _5123 = _1767 - (_5117 * _4302);
                        _5124 = _4406 - _5121;
                        _5125 = _4407 - _5122;
                        _5126 = _4408 - _5123;
                        _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                        _5129 = _5124 * _5128;
                        _5130 = _5125 * _5128;
                        _5131 = _5126 * _5128;
                        _5132 = -0.0f - _5121;
                        _5133 = -0.0f - _5122;
                        _5134 = -0.0f - _5123;
                        _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                        _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                        _5140 = saturate(_4422);  // [sem: _4422_sat]
                        _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                        _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _5114;
                        _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                        _5184 = _5138;
                        _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                        _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                        _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                      } else {
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _5114;
                        _5183 = _4427;
                        _5184 = _4426;
                        _5185 = _5109;
                        _5186 = _5110;
                        _5187 = _5111;
                      }
                    }
                  }
                } else {
                  _5076 = _5035;
                  _5077 = _5036;
                  _5078 = _5037;
                  if (_4265 == 65) {
                    _5081 = _5076;
                    _5082 = _5077;
                    _5083 = _5078;
                    _5086 = max(1e-06f, _exposure2.x);
                    _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                    _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                    _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                    _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                    _5183 = _4427;
                    _5184 = _4426;
                    _5185 = _5081;
                    _5186 = _5082;
                    _5187 = _5083;
                  } else {
                    _5109 = _5076;
                    _5110 = _5077;
                    _5111 = _5078;
                    _5112 = _4989;
                    _5113 = _4989;
                    _5114 = _4989;
                    if (_4305) {
                      _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                      _5121 = _1765 - (_5117 * _4300);
                      _5122 = _1766 - (_5117 * _4301);
                      _5123 = _1767 - (_5117 * _4302);
                      _5124 = _4406 - _5121;
                      _5125 = _4407 - _5122;
                      _5126 = _4408 - _5123;
                      _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                      _5129 = _5124 * _5128;
                      _5130 = _5125 * _5128;
                      _5131 = _5126 * _5128;
                      _5132 = -0.0f - _5121;
                      _5133 = -0.0f - _5122;
                      _5134 = -0.0f - _5123;
                      _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                      _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                      _5140 = saturate(_4422);  // [sem: _4422_sat]
                      _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                      _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _5114;
                      _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                      _5184 = _5138;
                      _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                      _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                      _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                    } else {
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _5114;
                      _5183 = _4427;
                      _5184 = _4426;
                      _5185 = _5109;
                      _5186 = _5110;
                      _5187 = _5111;
                    }
                  }
                }
              }
            } else {
              _5180 = _4763;
              _5181 = _4764;
              _5182 = _4765;
              _5183 = _4427;
              _5184 = _4426;
              _5185 = _4760;
              _5186 = _4761;
              _5187 = _4762;
            }
            _5209 = select(_4769, _4940, _5185) * _3858;
            _5210 = select(_4769, _4941, _5186) * _3859;
            _5211 = select(_4769, _4942, _5187) * _3860;
            _5219 = _5183;
            _5220 = _5184;
            _5221 = select(_4769, 0.0f, _4757);
            _5222 = select(_4769, 0.0f, _4758);
            _5223 = select(_4769, 0.0f, _4759);
            _5224 = select(_4769, (_5209 + _4937), _5209);
            _5225 = select(_4769, (_5210 + _4938), _5210);
            _5226 = select(_4769, (_5211 + _4939), _5211);
            _5227 = (select(_4769, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
            _5228 = (select(_4769, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
            _5229 = (select(_4769, _4945, (-0.0f - min(-0.0f, (-0.0f - _5182)))) * _3860);
          } else {
            if ((_4421 > 0.0f) || (_4422 > 0.0f)) {
              _4937 = 0.0f;
              _4938 = 0.0f;
              _4939 = 0.0f;
              _4940 = 0.0f;
              _4941 = 0.0f;
              _4942 = 0.0f;
              _4943 = 0.0f;
              _4944 = 0.0f;
              _4945 = 0.0f;
              if (!_4767) {
                if (_4768) {
                  _5109 = _4760;
                  _5110 = _4761;
                  _5111 = _4762;
                  _5112 = _4763;
                  _5113 = _4764;
                  _5114 = _4765;
                  if (_4305) {
                    _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                    _5121 = _1765 - (_5117 * _4300);
                    _5122 = _1766 - (_5117 * _4301);
                    _5123 = _1767 - (_5117 * _4302);
                    _5124 = _4406 - _5121;
                    _5125 = _4407 - _5122;
                    _5126 = _4408 - _5123;
                    _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                    _5129 = _5124 * _5128;
                    _5130 = _5125 * _5128;
                    _5131 = _5126 * _5128;
                    _5132 = -0.0f - _5121;
                    _5133 = -0.0f - _5122;
                    _5134 = -0.0f - _5123;
                    _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                    _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                    _5140 = saturate(_4422);  // [sem: _4422_sat]
                    _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                    _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = _5114;
                    _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                    _5184 = _5138;
                    _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                    _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                    _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                  } else {
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = _5114;
                    _5183 = _4427;
                    _5184 = _4426;
                    _5185 = _5109;
                    _5186 = _5110;
                    _5187 = _5111;
                  }
                } else {
                  _4948 = saturate(_4421);  // [sem: _4421_sat]
                  _4949 = 1.0f - _4363;
                  _4950 = 1.0f - _4429;
                  _4951 = _4950 * _4950;
                  _4954 = ((_4951 * _4951) * _4950) + _4429;
                  _4955 = 1.0f - _4948;
                  _4956 = _4955 * _4955;
                  _4961 = 1.0f - _4424;
                  _4962 = _4961 * _4961;
                  _4989 = (_4948 * 0.31830987f) * ((((_4429 * ((((_4949 * 34.5f) + -59.0f) * _4949) + 24.5f)) * exp2(-0.0f - (max(((_4949 * 73.2f) + -21.2f), 8.9f) * sqrt(_4426)))) + _4954) + ((((1.0f - ((_4956 * _4956) * (_4955 * 0.75f))) * (1.0f - ((_4962 * _4962) * (_4961 * 0.75f)))) - _4954) * saturate((_4949 * 2.2f) + -0.5f)));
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
                  if (FOLIAGE_TRANSMISSION > 0.0f && (((uint)(_121 - 12) < 7u))) {
                    // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                    //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                    //              transmission term keeps the base normal that _4421 was derived from.
                    float3 _rndx_ftBaseN = float3(float(select(_1719, _208, _3892)), float(select(_1719, _209, _3893)), float(select(_1719, _210, _3894)));
                    FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                        float3(_1765, _1766, _1767),
                        float3(_4406, _4407, _4408),
                        _rndx_ftBaseN,
                        _4421,
                        float3(_4210, _4211, _4212),
                        float3(_4188, _4189, _4190),
                        float3(_4410, _4411, _4412),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4989 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4989 = max(0.0f, (_4421 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: FoliageTransmission]
                  _4992 = saturate(1.0f - saturate(_4427));  // [sem: expr_sat]
                  _4993 = _4992 * _4992;
                  _4995 = (_4993 * _4993) * _4992;
                  _4998 = _4995 * saturate(_4360 * 50.0f);
                  _4999 = 1.0f - _4995;
                  _5003 = (_4999 * _4359) + _4998;
                  _5004 = (_4999 * _4360) + _4998;
                  _5005 = (_4999 * _4361) + _4998;
                  if (!(_4265 == 29)) {
                    _5007 = saturate(_4422);  // [sem: _4422_sat]
                    _5008 = 1.0f - _4362;
                    _5020 = (((_4426 * _4363) - _4426) * _4426) + 1.0f;
                    _5024 = (_4363 / ((_5020 * _5020) * 3.1415927f)) * (0.5f / ((((_4424 * _5008) + _4362) * _4422) + (_4424 * ((_4422 * _5008) + _4362))));
                    _5035 = (max((_5024 * _5003), 0.0f) * _5007);
                    _5036 = (max((_5024 * _5004), 0.0f) * _5007);
                    _5037 = (max((_5024 * _5005), 0.0f) * _5007);
                  } else {
                    _5035 = 0.0f;
                    _5036 = 0.0f;
                    _5037 = 0.0f;
                  }
                  if (_4336) {
                    if (_4265 == 65) {
                      _5081 = _5035;
                      _5082 = _5036;
                      _5083 = _5037;
                      _5086 = max(1e-06f, _exposure2.x);
                      _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                      _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                      _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                      _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                      _5183 = _4427;
                      _5184 = _4426;
                      _5185 = _5081;
                      _5186 = _5082;
                      _5187 = _5083;
                    } else {
                      _5045 = 1.0f - _4368;
                      _5057 = (((_4426 * _4369) - _4426) * _4426) + 1.0f;
                      _5061 = (_4369 / ((_5057 * _5057) * 3.1415927f)) * (0.5f / ((((_4424 * _5045) + _4368) * _4422) + (_4424 * ((_4422 * _5045) + _4368))));
                      _5068 = saturate(_4422) * 0.39990234f;
                      _5076 = ((max((_5061 * _5003), 0.0f) * _5068) + (_5035 * 0.60009766f));
                      _5077 = ((max((_5061 * _5004), 0.0f) * _5068) + (_5036 * 0.60009766f));
                      _5078 = ((max((_5061 * _5005), 0.0f) * _5068) + (_5037 * 0.60009766f));
                      if (_4265 == 65) {
                        _5081 = _5076;
                        _5082 = _5077;
                        _5083 = _5078;
                        _5086 = max(1e-06f, _exposure2.x);
                        _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                        _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                        _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                        _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                        _5183 = _4427;
                        _5184 = _4426;
                        _5185 = _5081;
                        _5186 = _5082;
                        _5187 = _5083;
                      } else {
                        _5109 = _5076;
                        _5110 = _5077;
                        _5111 = _5078;
                        _5112 = _4989;
                        _5113 = _4989;
                        _5114 = _4989;
                        if (_4305) {
                          _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                          _5121 = _1765 - (_5117 * _4300);
                          _5122 = _1766 - (_5117 * _4301);
                          _5123 = _1767 - (_5117 * _4302);
                          _5124 = _4406 - _5121;
                          _5125 = _4407 - _5122;
                          _5126 = _4408 - _5123;
                          _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                          _5129 = _5124 * _5128;
                          _5130 = _5125 * _5128;
                          _5131 = _5126 * _5128;
                          _5132 = -0.0f - _5121;
                          _5133 = -0.0f - _5122;
                          _5134 = -0.0f - _5123;
                          _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                          _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                          _5140 = saturate(_4422);  // [sem: _4422_sat]
                          _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                          _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                          _5180 = _5112;
                          _5181 = _5113;
                          _5182 = _5114;
                          _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                          _5184 = _5138;
                          _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                          _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                          _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                        } else {
                          _5180 = _5112;
                          _5181 = _5113;
                          _5182 = _5114;
                          _5183 = _4427;
                          _5184 = _4426;
                          _5185 = _5109;
                          _5186 = _5110;
                          _5187 = _5111;
                        }
                      }
                    }
                  } else {
                    _5076 = _5035;
                    _5077 = _5036;
                    _5078 = _5037;
                    if (_4265 == 65) {
                      _5081 = _5076;
                      _5082 = _5077;
                      _5083 = _5078;
                      _5086 = max(1e-06f, _exposure2.x);
                      _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                      _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                      _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                      _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                      _5183 = _4427;
                      _5184 = _4426;
                      _5185 = _5081;
                      _5186 = _5082;
                      _5187 = _5083;
                    } else {
                      _5109 = _5076;
                      _5110 = _5077;
                      _5111 = _5078;
                      _5112 = _4989;
                      _5113 = _4989;
                      _5114 = _4989;
                      if (_4305) {
                        _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                        _5121 = _1765 - (_5117 * _4300);
                        _5122 = _1766 - (_5117 * _4301);
                        _5123 = _1767 - (_5117 * _4302);
                        _5124 = _4406 - _5121;
                        _5125 = _4407 - _5122;
                        _5126 = _4408 - _5123;
                        _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                        _5129 = _5124 * _5128;
                        _5130 = _5125 * _5128;
                        _5131 = _5126 * _5128;
                        _5132 = -0.0f - _5121;
                        _5133 = -0.0f - _5122;
                        _5134 = -0.0f - _5123;
                        _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                        _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                        _5140 = saturate(_4422);  // [sem: _4422_sat]
                        _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                        _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _5114;
                        _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                        _5184 = _5138;
                        _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                        _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                        _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                      } else {
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _5114;
                        _5183 = _4427;
                        _5184 = _4426;
                        _5185 = _5109;
                        _5186 = _5110;
                        _5187 = _5111;
                      }
                    }
                  }
                }
              } else {
                _5180 = _4763;
                _5181 = _4764;
                _5182 = _4765;
                _5183 = _4427;
                _5184 = _4426;
                _5185 = _4760;
                _5186 = _4761;
                _5187 = _4762;
              }
              _5209 = select(_4769, _4940, _5185) * _3858;
              _5210 = select(_4769, _4941, _5186) * _3859;
              _5211 = select(_4769, _4942, _5187) * _3860;
              _5219 = _5183;
              _5220 = _5184;
              _5221 = select(_4769, 0.0f, _4757);
              _5222 = select(_4769, 0.0f, _4758);
              _5223 = select(_4769, 0.0f, _4759);
              _5224 = select(_4769, (_5209 + _4937), _5209);
              _5225 = select(_4769, (_5210 + _4938), _5210);
              _5226 = select(_4769, (_5211 + _4939), _5211);
              _5227 = (select(_4769, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
              _5228 = (select(_4769, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
              _5229 = (select(_4769, _4945, (-0.0f - min(-0.0f, (-0.0f - _5182)))) * _3860);
            } else {
              _5219 = _4427;
              _5220 = _4426;
              _5221 = _4757;
              _5222 = _4758;
              _5223 = _4759;
              _5224 = _4760;
              _5225 = _4761;
              _5226 = _4762;
              _5227 = _4763;
              _5228 = _4764;
              _5229 = _4765;
            }
          }
        } else {
          _5219 = _4427;
          _5220 = _4426;
          _5221 = _4757;
          _5222 = _4758;
          _5223 = _4759;
          _5224 = _4760;
          _5225 = _4761;
          _5226 = _4762;
          _5227 = _4763;
          _5228 = _4764;
          _5229 = _4765;
        }
      } else {
        _5219 = _4427;
        _5220 = _4426;
        _5221 = _4741;
        _5222 = _4742;
        _5223 = _4743;
        _5224 = _4753;
        _5225 = _4754;
        _5226 = _4755;
        _5227 = _4730;
        _5228 = _4732;
        _5229 = _4734;
      }
    } else {
      _4757 = 0.0f;
      _4758 = 0.0f;
      _4759 = 0.0f;
      _4760 = 0.0f;
      _4761 = 0.0f;
      _4762 = 0.0f;
      _4763 = 0.0f;
      _4764 = 0.0f;
      _4765 = 0.0f;
      if (!_4431) {
        _4767 = (_4265 == 33);
        _4768 = (_4265 == 54);
        _4769 = _4767 || _4768;
        if (_4769) {
          _4784 = (saturate(_4421) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4269) + 1.0f);
          _4790 = max(dot(float3(_4210, _4211, _4212), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4791 = sqrt(_4210);
          _4792 = sqrt(_4211);
          _4793 = sqrt(_4212);
          _4794 = _4791 - _4790;
          _4795 = _4792 - _4790;
          _4796 = _4793 - _4790;
          _4803 = saturate(1.0f - (pow(_4424, 4.0f)));  // [sem: expr_sat]
          _4816 = (((_4795 * _4266) + _4790) + ((_4795 * (_4269 - _4266)) * _4803)) * _4267;
          _4819 = saturate(1.0f - saturate(_4427));  // [sem: expr_sat]
          _4820 = _4819 * _4819;
          _4822 = (_4820 * _4820) * _4819;
          _4825 = _4822 * saturate(_4816 * 50.0f);
          _4826 = 1.0f - _4822;
          _4827 = _4826 * _4267;
          _4831 = (_4827 * (((_4794 * _4266) + _4790) + (_4803 * (_4794 * (_4269 - _4266))))) + _4825;
          _4832 = (_4826 * _4816) + _4825;
          _4833 = (_4827 * (((_4796 * _4266) + _4790) + ((_4796 * (_4269 - _4266)) * _4803))) + _4825;
          _4834 = min(_4426, 0.9999f);
          _4835 = _4834 * _4834;
          _4836 = 1.0f - _4835;
          _4848 = (((exp2(((-0.0f - _4835) / (_4836 * _4363)) * 1.442695f) * 4.0f) / (_4836 * _4836)) + 1.0f) / ((_4363 * 12.566371f) + 3.1415927f);
          _4852 = ((_4424 + _4422) - (_4424 * _4422)) * 4.0f;
          _4856 = (_4831 * _4848) / _4852;
          _4857 = (_4832 * _4848) / _4852;
          _4858 = (_4833 * _4848) / _4852;
          _4859 = 1.0f - _4362;
          _4871 = (((_4426 * _4363) - _4426) * _4426) + 1.0f;
          _4875 = (_4363 / ((_4871 * _4871) * 3.1415927f)) * (0.5f / ((((_4424 * _4859) + _4362) * _4421) + (_4424 * ((_4421 * _4859) + _4362))));
          _4891 = saturate(_4422);  // [sem: _4422_sat]
          _4896 = (_4268 * 1.5f) + 2.5f;
          _4897 = _4896 * _4896;
          _4907 = (max(0.0f, (0.3f - _4421)) * 0.25f) * ((exp2(_4897 * -0.48089835f) * 3.0f) + exp2(_4897 * -1.442695f));
          _4932 = (((1.0f - _4269) * 0.4774648f) * saturate(_4268)) * saturate((pow(_4426, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4421))) * 3.0f));
          _4937 = (_4932 * _4791);
          _4938 = (_4932 * _4792);
          _4939 = (_4932 * _4793);
          _4940 = ((((max((_4875 * _4831), 0.0f) - _4856) * _4266) + _4856) * _4891);
          _4941 = ((((max((_4875 * _4832), 0.0f) - _4857) * _4266) + _4857) * _4891);
          _4942 = ((((max((_4875 * _4833), 0.0f) - _4858) * _4266) + _4858) * _4891);
          _4943 = (((_4791 * _3858) * _4907) + _4784);
          _4944 = (((_4792 * _3859) * _4907) + _4784);
          _4945 = (((_4793 * _3860) * _4907) + _4784);
          if (!_4767) {
            if (_4768) {
              _5109 = _4760;
              _5110 = _4761;
              _5111 = _4762;
              _5112 = _4763;
              _5113 = _4764;
              _5114 = _4765;
              if (_4305) {
                _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                _5121 = _1765 - (_5117 * _4300);
                _5122 = _1766 - (_5117 * _4301);
                _5123 = _1767 - (_5117 * _4302);
                _5124 = _4406 - _5121;
                _5125 = _4407 - _5122;
                _5126 = _4408 - _5123;
                _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                _5129 = _5124 * _5128;
                _5130 = _5125 * _5128;
                _5131 = _5126 * _5128;
                _5132 = -0.0f - _5121;
                _5133 = -0.0f - _5122;
                _5134 = -0.0f - _5123;
                _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                _5140 = saturate(_4422);  // [sem: _4422_sat]
                _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                _5180 = _5112;
                _5181 = _5113;
                _5182 = _5114;
                _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                _5184 = _5138;
                _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
              } else {
                _5180 = _5112;
                _5181 = _5113;
                _5182 = _5114;
                _5183 = _4427;
                _5184 = _4426;
                _5185 = _5109;
                _5186 = _5110;
                _5187 = _5111;
              }
            } else {
              _4948 = saturate(_4421);  // [sem: _4421_sat]
              _4949 = 1.0f - _4363;
              _4950 = 1.0f - _4429;
              _4951 = _4950 * _4950;
              _4954 = ((_4951 * _4951) * _4950) + _4429;
              _4955 = 1.0f - _4948;
              _4956 = _4955 * _4955;
              _4961 = 1.0f - _4424;
              _4962 = _4961 * _4961;
              _4989 = (_4948 * 0.31830987f) * ((((_4429 * ((((_4949 * 34.5f) + -59.0f) * _4949) + 24.5f)) * exp2(-0.0f - (max(((_4949 * 73.2f) + -21.2f), 8.9f) * sqrt(_4426)))) + _4954) + ((((1.0f - ((_4956 * _4956) * (_4955 * 0.75f))) * (1.0f - ((_4962 * _4962) * (_4961 * 0.75f)))) - _4954) * saturate((_4949 * 2.2f) + -0.5f)));
              _4992 = saturate(1.0f - saturate(_4427));  // [sem: expr_sat]
              _4993 = _4992 * _4992;
              _4995 = (_4993 * _4993) * _4992;
              _4998 = _4995 * saturate(_4360 * 50.0f);
              _4999 = 1.0f - _4995;
              _5003 = (_4999 * _4359) + _4998;
              _5004 = (_4999 * _4360) + _4998;
              _5005 = (_4999 * _4361) + _4998;
              if (!(_4265 == 29)) {
                _5007 = saturate(_4422);  // [sem: _4422_sat]
                _5008 = 1.0f - _4362;
                _5020 = (((_4426 * _4363) - _4426) * _4426) + 1.0f;
                _5024 = (_4363 / ((_5020 * _5020) * 3.1415927f)) * (0.5f / ((((_4424 * _5008) + _4362) * _4422) + (_4424 * ((_4422 * _5008) + _4362))));
                _5035 = (max((_5024 * _5003), 0.0f) * _5007);
                _5036 = (max((_5024 * _5004), 0.0f) * _5007);
                _5037 = (max((_5024 * _5005), 0.0f) * _5007);
              } else {
                _5035 = 0.0f;
                _5036 = 0.0f;
                _5037 = 0.0f;
              }
              if (_4336) {
                if (_4265 == 65) {
                  _5081 = _5035;
                  _5082 = _5036;
                  _5083 = _5037;
                  _5086 = max(1e-06f, _exposure2.x);
                  _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                  _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                  _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                  _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                  _5183 = _4427;
                  _5184 = _4426;
                  _5185 = _5081;
                  _5186 = _5082;
                  _5187 = _5083;
                } else {
                  _5045 = 1.0f - _4368;
                  _5057 = (((_4426 * _4369) - _4426) * _4426) + 1.0f;
                  _5061 = (_4369 / ((_5057 * _5057) * 3.1415927f)) * (0.5f / ((((_4424 * _5045) + _4368) * _4422) + (_4424 * ((_4422 * _5045) + _4368))));
                  _5068 = saturate(_4422) * 0.39990234f;
                  _5076 = ((max((_5061 * _5003), 0.0f) * _5068) + (_5035 * 0.60009766f));
                  _5077 = ((max((_5061 * _5004), 0.0f) * _5068) + (_5036 * 0.60009766f));
                  _5078 = ((max((_5061 * _5005), 0.0f) * _5068) + (_5037 * 0.60009766f));
                  if (_4265 == 65) {
                    _5081 = _5076;
                    _5082 = _5077;
                    _5083 = _5078;
                    _5086 = max(1e-06f, _exposure2.x);
                    _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                    _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                    _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                    _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                    _5183 = _4427;
                    _5184 = _4426;
                    _5185 = _5081;
                    _5186 = _5082;
                    _5187 = _5083;
                  } else {
                    _5109 = _5076;
                    _5110 = _5077;
                    _5111 = _5078;
                    _5112 = _4989;
                    _5113 = _4989;
                    _5114 = _4989;
                    if (_4305) {
                      _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                      _5121 = _1765 - (_5117 * _4300);
                      _5122 = _1766 - (_5117 * _4301);
                      _5123 = _1767 - (_5117 * _4302);
                      _5124 = _4406 - _5121;
                      _5125 = _4407 - _5122;
                      _5126 = _4408 - _5123;
                      _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                      _5129 = _5124 * _5128;
                      _5130 = _5125 * _5128;
                      _5131 = _5126 * _5128;
                      _5132 = -0.0f - _5121;
                      _5133 = -0.0f - _5122;
                      _5134 = -0.0f - _5123;
                      _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                      _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                      _5140 = saturate(_4422);  // [sem: _4422_sat]
                      _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                      _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _5114;
                      _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                      _5184 = _5138;
                      _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                      _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                      _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                    } else {
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _5114;
                      _5183 = _4427;
                      _5184 = _4426;
                      _5185 = _5109;
                      _5186 = _5110;
                      _5187 = _5111;
                    }
                  }
                }
              } else {
                _5076 = _5035;
                _5077 = _5036;
                _5078 = _5037;
                if (_4265 == 65) {
                  _5081 = _5076;
                  _5082 = _5077;
                  _5083 = _5078;
                  _5086 = max(1e-06f, _exposure2.x);
                  _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                  _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                  _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                  _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                  _5183 = _4427;
                  _5184 = _4426;
                  _5185 = _5081;
                  _5186 = _5082;
                  _5187 = _5083;
                } else {
                  _5109 = _5076;
                  _5110 = _5077;
                  _5111 = _5078;
                  _5112 = _4989;
                  _5113 = _4989;
                  _5114 = _4989;
                  if (_4305) {
                    _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                    _5121 = _1765 - (_5117 * _4300);
                    _5122 = _1766 - (_5117 * _4301);
                    _5123 = _1767 - (_5117 * _4302);
                    _5124 = _4406 - _5121;
                    _5125 = _4407 - _5122;
                    _5126 = _4408 - _5123;
                    _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                    _5129 = _5124 * _5128;
                    _5130 = _5125 * _5128;
                    _5131 = _5126 * _5128;
                    _5132 = -0.0f - _5121;
                    _5133 = -0.0f - _5122;
                    _5134 = -0.0f - _5123;
                    _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                    _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                    _5140 = saturate(_4422);  // [sem: _4422_sat]
                    _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                    _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = _5114;
                    _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                    _5184 = _5138;
                    _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                    _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                    _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                  } else {
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = _5114;
                    _5183 = _4427;
                    _5184 = _4426;
                    _5185 = _5109;
                    _5186 = _5110;
                    _5187 = _5111;
                  }
                }
              }
            }
          } else {
            _5180 = _4763;
            _5181 = _4764;
            _5182 = _4765;
            _5183 = _4427;
            _5184 = _4426;
            _5185 = _4760;
            _5186 = _4761;
            _5187 = _4762;
          }
          _5209 = select(_4769, _4940, _5185) * _3858;
          _5210 = select(_4769, _4941, _5186) * _3859;
          _5211 = select(_4769, _4942, _5187) * _3860;
          _5219 = _5183;
          _5220 = _5184;
          _5221 = select(_4769, 0.0f, _4757);
          _5222 = select(_4769, 0.0f, _4758);
          _5223 = select(_4769, 0.0f, _4759);
          _5224 = select(_4769, (_5209 + _4937), _5209);
          _5225 = select(_4769, (_5210 + _4938), _5210);
          _5226 = select(_4769, (_5211 + _4939), _5211);
          _5227 = (select(_4769, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
          _5228 = (select(_4769, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
          _5229 = (select(_4769, _4945, (-0.0f - min(-0.0f, (-0.0f - _5182)))) * _3860);
        } else {
          if ((_4421 > 0.0f) || (_4422 > 0.0f)) {
            _4937 = 0.0f;
            _4938 = 0.0f;
            _4939 = 0.0f;
            _4940 = 0.0f;
            _4941 = 0.0f;
            _4942 = 0.0f;
            _4943 = 0.0f;
            _4944 = 0.0f;
            _4945 = 0.0f;
            if (!_4767) {
              if (_4768) {
                _5109 = _4760;
                _5110 = _4761;
                _5111 = _4762;
                _5112 = _4763;
                _5113 = _4764;
                _5114 = _4765;
                if (_4305) {
                  _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                  _5121 = _1765 - (_5117 * _4300);
                  _5122 = _1766 - (_5117 * _4301);
                  _5123 = _1767 - (_5117 * _4302);
                  _5124 = _4406 - _5121;
                  _5125 = _4407 - _5122;
                  _5126 = _4408 - _5123;
                  _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                  _5129 = _5124 * _5128;
                  _5130 = _5125 * _5128;
                  _5131 = _5126 * _5128;
                  _5132 = -0.0f - _5121;
                  _5133 = -0.0f - _5122;
                  _5134 = -0.0f - _5123;
                  _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                  _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                  _5140 = saturate(_4422);  // [sem: _4422_sat]
                  _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                  _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = _5114;
                  _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                  _5184 = _5138;
                  _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                  _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                  _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                } else {
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = _5114;
                  _5183 = _4427;
                  _5184 = _4426;
                  _5185 = _5109;
                  _5186 = _5110;
                  _5187 = _5111;
                }
              } else {
                _4948 = saturate(_4421);  // [sem: _4421_sat]
                _4949 = 1.0f - _4363;
                _4950 = 1.0f - _4429;
                _4951 = _4950 * _4950;
                _4954 = ((_4951 * _4951) * _4950) + _4429;
                _4955 = 1.0f - _4948;
                _4956 = _4955 * _4955;
                _4961 = 1.0f - _4424;
                _4962 = _4961 * _4961;
                _4989 = (_4948 * 0.31830987f) * ((((_4429 * ((((_4949 * 34.5f) + -59.0f) * _4949) + 24.5f)) * exp2(-0.0f - (max(((_4949 * 73.2f) + -21.2f), 8.9f) * sqrt(_4426)))) + _4954) + ((((1.0f - ((_4956 * _4956) * (_4955 * 0.75f))) * (1.0f - ((_4962 * _4962) * (_4961 * 0.75f)))) - _4954) * saturate((_4949 * 2.2f) + -0.5f)));
                _4992 = saturate(1.0f - saturate(_4427));  // [sem: expr_sat]
                _4993 = _4992 * _4992;
                _4995 = (_4993 * _4993) * _4992;
                _4998 = _4995 * saturate(_4360 * 50.0f);
                _4999 = 1.0f - _4995;
                _5003 = (_4999 * _4359) + _4998;
                _5004 = (_4999 * _4360) + _4998;
                _5005 = (_4999 * _4361) + _4998;
                if (!(_4265 == 29)) {
                  _5007 = saturate(_4422);  // [sem: _4422_sat]
                  _5008 = 1.0f - _4362;
                  _5020 = (((_4426 * _4363) - _4426) * _4426) + 1.0f;
                  _5024 = (_4363 / ((_5020 * _5020) * 3.1415927f)) * (0.5f / ((((_4424 * _5008) + _4362) * _4422) + (_4424 * ((_4422 * _5008) + _4362))));
                  _5035 = (max((_5024 * _5003), 0.0f) * _5007);
                  _5036 = (max((_5024 * _5004), 0.0f) * _5007);
                  _5037 = (max((_5024 * _5005), 0.0f) * _5007);
                } else {
                  _5035 = 0.0f;
                  _5036 = 0.0f;
                  _5037 = 0.0f;
                }
                if (_4336) {
                  if (_4265 == 65) {
                    _5081 = _5035;
                    _5082 = _5036;
                    _5083 = _5037;
                    _5086 = max(1e-06f, _exposure2.x);
                    _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                    _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                    _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                    _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                    _5183 = _4427;
                    _5184 = _4426;
                    _5185 = _5081;
                    _5186 = _5082;
                    _5187 = _5083;
                  } else {
                    _5045 = 1.0f - _4368;
                    _5057 = (((_4426 * _4369) - _4426) * _4426) + 1.0f;
                    _5061 = (_4369 / ((_5057 * _5057) * 3.1415927f)) * (0.5f / ((((_4424 * _5045) + _4368) * _4422) + (_4424 * ((_4422 * _5045) + _4368))));
                    _5068 = saturate(_4422) * 0.39990234f;
                    _5076 = ((max((_5061 * _5003), 0.0f) * _5068) + (_5035 * 0.60009766f));
                    _5077 = ((max((_5061 * _5004), 0.0f) * _5068) + (_5036 * 0.60009766f));
                    _5078 = ((max((_5061 * _5005), 0.0f) * _5068) + (_5037 * 0.60009766f));
                    if (_4265 == 65) {
                      _5081 = _5076;
                      _5082 = _5077;
                      _5083 = _5078;
                      _5086 = max(1e-06f, _exposure2.x);
                      _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                      _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                      _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                      _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                      _5183 = _4427;
                      _5184 = _4426;
                      _5185 = _5081;
                      _5186 = _5082;
                      _5187 = _5083;
                    } else {
                      _5109 = _5076;
                      _5110 = _5077;
                      _5111 = _5078;
                      _5112 = _4989;
                      _5113 = _4989;
                      _5114 = _4989;
                      if (_4305) {
                        _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                        _5121 = _1765 - (_5117 * _4300);
                        _5122 = _1766 - (_5117 * _4301);
                        _5123 = _1767 - (_5117 * _4302);
                        _5124 = _4406 - _5121;
                        _5125 = _4407 - _5122;
                        _5126 = _4408 - _5123;
                        _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                        _5129 = _5124 * _5128;
                        _5130 = _5125 * _5128;
                        _5131 = _5126 * _5128;
                        _5132 = -0.0f - _5121;
                        _5133 = -0.0f - _5122;
                        _5134 = -0.0f - _5123;
                        _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                        _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                        _5140 = saturate(_4422);  // [sem: _4422_sat]
                        _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                        _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _5114;
                        _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                        _5184 = _5138;
                        _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                        _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                        _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                      } else {
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _5114;
                        _5183 = _4427;
                        _5184 = _4426;
                        _5185 = _5109;
                        _5186 = _5110;
                        _5187 = _5111;
                      }
                    }
                  }
                } else {
                  _5076 = _5035;
                  _5077 = _5036;
                  _5078 = _5037;
                  if (_4265 == 65) {
                    _5081 = _5076;
                    _5082 = _5077;
                    _5083 = _5078;
                    _5086 = max(1e-06f, _exposure2.x);
                    _5095 = ((_4948 * 50.265484f) * (pow(_4424, 16.0f))) / (((_5086 * _5086) * 1e+06f) + 1.0f);
                    _5180 = ((((_5095 * _4210) - _4989) * _4264) + _4989);
                    _5181 = ((((_5095 * _4211) - _4989) * _4264) + _4989);
                    _5182 = ((((_5095 * _4212) - _4989) * _4264) + _4989);
                    _5183 = _4427;
                    _5184 = _4426;
                    _5185 = _5081;
                    _5186 = _5082;
                    _5187 = _5083;
                  } else {
                    _5109 = _5076;
                    _5110 = _5077;
                    _5111 = _5078;
                    _5112 = _4989;
                    _5113 = _4989;
                    _5114 = _4989;
                    if (_4305) {
                      _5117 = dot(float3(_1765, _1766, _1767), float3(_4300, _4301, _4302)) * 2.0f;
                      _5121 = _1765 - (_5117 * _4300);
                      _5122 = _1766 - (_5117 * _4301);
                      _5123 = _1767 - (_5117 * _4302);
                      _5124 = _4406 - _5121;
                      _5125 = _4407 - _5122;
                      _5126 = _4408 - _5123;
                      _5128 = rsqrt(dot(float3(_5124, _5125, _5126), float3(_5124, _5125, _5126)));  // [sem: invLength]
                      _5129 = _5124 * _5128;
                      _5130 = _5125 * _5128;
                      _5131 = _5126 * _5128;
                      _5132 = -0.0f - _5121;
                      _5133 = -0.0f - _5122;
                      _5134 = -0.0f - _5123;
                      _5136 = saturate(dot(float3(_4300, _4301, _4302), float3(_5132, _5133, _5134)));  // [sem: expr_sat]
                      _5138 = saturate(dot(float3(_4300, _4301, _4302), float3(_5129, _5130, _5131)));  // [sem: expr_sat]
                      _5140 = saturate(_4422);  // [sem: _4422_sat]
                      _5151 = 1.0f - ((_5138 * _5138) * 0.9f);
                      _5154 = (0.03183099f / (_5151 * _5151)) * (0.5f / ((((_5136 * 0.9f) + 0.1f) * _4422) + (_5136 * ((_4422 * 0.9f) + 0.1f))));
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _5114;
                      _5183 = dot(float3(_5132, _5133, _5134), float3(_5129, _5130, _5131));
                      _5184 = _5138;
                      _5185 = (((float(half(max((_5154 * _4210), 0.0f) * _5140)) - _5109) * 0.875f) + _5109);
                      _5186 = (((float(half(max((_5154 * _4211), 0.0f) * _5140)) - _5110) * 0.875f) + _5110);
                      _5187 = (((float(half(max((_5154 * _4212), 0.0f) * _5140)) - _5111) * 0.875f) + _5111);
                    } else {
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _5114;
                      _5183 = _4427;
                      _5184 = _4426;
                      _5185 = _5109;
                      _5186 = _5110;
                      _5187 = _5111;
                    }
                  }
                }
              }
            } else {
              _5180 = _4763;
              _5181 = _4764;
              _5182 = _4765;
              _5183 = _4427;
              _5184 = _4426;
              _5185 = _4760;
              _5186 = _4761;
              _5187 = _4762;
            }
            _5209 = select(_4769, _4940, _5185) * _3858;
            _5210 = select(_4769, _4941, _5186) * _3859;
            _5211 = select(_4769, _4942, _5187) * _3860;
            _5219 = _5183;
            _5220 = _5184;
            _5221 = select(_4769, 0.0f, _4757);
            _5222 = select(_4769, 0.0f, _4758);
            _5223 = select(_4769, 0.0f, _4759);
            _5224 = select(_4769, (_5209 + _4937), _5209);
            _5225 = select(_4769, (_5210 + _4938), _5210);
            _5226 = select(_4769, (_5211 + _4939), _5211);
            _5227 = (select(_4769, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
            _5228 = (select(_4769, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
            _5229 = (select(_4769, _4945, (-0.0f - min(-0.0f, (-0.0f - _5182)))) * _3860);
          } else {
            _5219 = _4427;
            _5220 = _4426;
            _5221 = _4757;
            _5222 = _4758;
            _5223 = _4759;
            _5224 = _4760;
            _5225 = _4761;
            _5226 = _4762;
            _5227 = _4763;
            _5228 = _4764;
            _5229 = _4765;
          }
        }
      } else {
        _5219 = _4427;
        _5220 = _4426;
        _5221 = _4757;
        _5222 = _4758;
        _5223 = _4759;
        _5224 = _4760;
        _5225 = _4761;
        _5226 = _4762;
        _5227 = _4763;
        _5228 = _4764;
        _5229 = _4765;
      }
    }
    if (_4389) {
      _5233 = max(0.0f, (0.3f - _4421)) * 0.23190688f;
      _5241 = ((_5233 * _3858) + _5227);
      _5242 = ((_5233 * _3859) + _5228);
      _5243 = ((_5233 * _3860) + _5229);
    } else {
      _5241 = _5227;
      _5242 = _5228;
      _5243 = _5229;
    }
    if (_4272) {
      _5247 = max(0.0f, (0.3f - _4421)) * 0.23190688f;
      _5255 = ((_5247 * _3858) + _5241);
      _5256 = ((_5247 * _3859) + _5242);
      _5257 = ((_5247 * _3860) + _5243);
    } else {
      _5255 = _5241;
      _5256 = _5242;
      _5257 = _5243;
    }
    _5259 = 1.0f - (_5219 * 0.85f);
    if (_4336) {
      _5263 = max(4.0f, _4394);
      _5264 = _5263 * _5263;
      _5266 = exp2(_5264 * -225.4211f);
      _5271 = exp2(_5264 * -29.807749f);
      _5279 = exp2(_5264 * -7.7149463f);
      _5285 = exp2(_5264 * -2.5444357f);
      _5287 = _5285 * 0.007f;
      _5292 = exp2(_5264 * -0.72497237f);
      _5307 = saturate(dot(float3(_4406, _4407, _4408), float3((-0.0f - _3337), (-0.0f - _3338), (-0.0f - _3339))) + 0.3f) * 0.31830987f;
      _5597 = _3858;
      _5598 = _3859;
      _5599 = _3860;
      _5600 = _5221;
      _5601 = _5222;
      _5602 = _5223;
      _5603 = ((_5307 * ((((((_5271 * 0.1f) + (_5266 * 0.233f)) + (_5279 * 0.118f)) + (_5285 * 0.113f)) + (_5292 * 0.358f)) + (exp2(_5264 * -0.19469568f) * 0.078f))) + _5255);
      _5604 = ((_5307 * (((((_5271 * 0.336f) + (_5266 * 0.455f)) + (_5279 * 0.198f)) + _5287) + (_5292 * 0.004f))) + _5256);
      _5605 = ((_5307 * (((_5271 * 0.344f) + (_5266 * 0.649f)) + _5287)) + _5257);
      _5606 = _5603 * _4410;
      _5607 = _5604 * _4411;
      _5608 = _5605 * _4412;
      _5610 = (_5224 * _4410) * _5597;
      _5612 = (_5225 * _4411) * _5598;
      _5614 = (_5226 * _4412) * _5599;
      if (_4365) {
        _5616 = _5610;
        _5617 = _5612;
        _5618 = _5614;
        _5619 = _5606;
        _5620 = _5607;
        _5621 = _5608;
        _5622 = _5600;
        _5623 = _5601;
        _5624 = _5602;
        _5625 = _5597;
        _5626 = _5598;
        _5627 = _5599;
        if ((_125 < 1000.0f) && (_3845 == 0.0h)) {
          if (!(abs(_3338) > 0.99f)) {
            _5635 = -0.0f - _3339;
            _5637 = rsqrt(dot(float3(_5635, 0.0f, _3337), float3(_5635, 0.0f, _3337)));  // [sem: invLength]
            _5641 = (_5637 * _5635);
            _5642 = (_5637 * _3337);
          } else {
            _5641 = 1.0f;
            _5642 = 0.0f;
          }
          _5644 = -0.0f - (_3338 * _5642);
          _5647 = (_5642 * _3337) - (_5641 * _3339);
          _5648 = _5641 * _3338;
          _5650 = rsqrt(dot(float3(_5644, _5647, _5648), float3(_5644, _5647, _5648)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5658 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5641, 0.0f, _5642), float3(_4000, _4001, _4003)), dot(float3((_5650 * _5644), (_5647 * _5650), (_5650 * _5648)), float3(_4000, _4001, _4003))), 0.0f);
          _5662 = _5658.x + -0.5f;
          _5663 = _5658.y + -0.5f;
          _5664 = _5658.z + -0.5f;
          _5666 = rsqrt(dot(float3(_5662, _5663, _5664), float3(_5662, _5663, _5664)));  // [sem: invLength]
          _5670 = (_5662 * _5666) + _4300;
          _5671 = (_5663 * _5666) + _4301;
          _5672 = (_5664 * _5666) + _4302;
          _5674 = rsqrt(dot(float3(_5670, _5671, _5672), float3(_5670, _5671, _5672)));  // [sem: invLength]
          _5675 = _5670 * _5674;
          _5676 = _5671 * _5674;
          _5677 = _5672 * _5674;
          _5689 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5690 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
          _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
          _5694 = saturate(_5690 * _5690);  // [sem: expr_sat]
          _5708 = dot(float3((-0.0f - _5675), (-0.0f - _5676), (-0.0f - _5677)), float3(_4406, _4407, _4408));
          _5710 = saturate(dot(float3(_5675, _5676, _5677), float3(_1765, _1766, _1767)));  // [sem: expr_sat]
          _5712 = saturate(1.0f - _5219);  // [sem: expr_sat]
          _5713 = _5712 * _5712;
          _5715 = (_5713 * _5713) * _5712;
          _5731 = 1.0f - ((_5220 * _5220) * 0.9999f);
          _5738 = (max((((3.1830987e-05f / (_5731 * _5731)) * (0.5f / ((((_5710 * 0.9999f) + 0.0001f) * _5708) + (_5710 * ((_5708 * 0.9999f) + 0.0001f))))) * (lerp(_5715, 1.0f, 0.08f))), 0.0f) * saturate(_5708)) + (exp2(log2(saturate(dot(float3(_1765, _1766, _1767), float3(_5675, _5676, _5677)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5743 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5694 * _5694) * (3.0f - (_5694 * 2.0f)))) * (1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))));
          _5757 = _5619;
          _5758 = _5620;
          _5759 = _5621;
          _5760 = _5622;
          _5761 = _5623;
          _5762 = _5624;
          _5763 = ((((_5743 * _4410) * _5625) * _5738) + _5616);
          _5764 = ((((_5743 * _4411) * _5626) * _5738) + _5617);
          _5765 = ((((_5743 * _4412) * _5627) * _5738) + _5618);
        } else {
          _5757 = _5619;
          _5758 = _5620;
          _5759 = _5621;
          _5760 = _5622;
          _5761 = _5623;
          _5762 = _5624;
          _5763 = _5616;
          _5764 = _5617;
          _5765 = _5618;
        }
      } else {
        _5757 = _5606;
        _5758 = _5607;
        _5759 = _5608;
        _5760 = _5600;
        _5761 = _5601;
        _5762 = _5602;
        _5763 = _5610;
        _5764 = _5612;
        _5765 = _5614;
      }
    } else {
      if (_4432) {
        _5317 = dot(float3(_4210, _4211, _4212), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5320 = _5317 + (_1700 - (_5317 * _1700));
        _5322 = saturate(_125 + -7.0f);  // [sem: expr_sat]
        _5338 = (((pow(_3858, 1.2f)) - _3858) * _5322) + _3858;
        _5339 = (((pow(_3859, 1.2f)) - _3859) * _5322) + _3859;
        _5340 = (((pow(_3860, 1.2f)) - _3860) * _5322) + _3860;
        _5346 = saturate(abs(dot(float3(_4406, _4407, _4408), float3(_1648, _1649, _1650))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5355 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5346, _4220, saturate(sqrt(sqrt(_4210)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5358 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5346, _4220, saturate(sqrt(sqrt(_4211)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5361 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5346, _4220, saturate(sqrt(sqrt(_4212)))), 0.0f);
        _5370 = min(0.99f, _5355.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5371 = min(0.99f, _5358.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5372 = min(0.99f, _5361.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5373 = min(0.99f, _5355.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5374 = min(0.99f, _5358.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5375 = min(0.99f, _5361.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5376 = _5370 * _5370;
        _5377 = _5371 * _5371;
        _5378 = _5372 * _5372;
        _5379 = _5373 * _5373;
        _5380 = _5374 * _5374;
        _5381 = _5375 * _5375;
        _5382 = _5379 * _5373;
        _5383 = _5380 * _5374;
        _5384 = _5381 * _5375;
        _5385 = 1.0f - _5376;
        _5386 = 1.0f - _5377;
        _5387 = 1.0f - _5378;
        _5397 = _5385 * _5385;
        _5398 = _5386 * _5386;
        _5399 = _5387 * _5387;
        _5400 = _5397 * _5385;
        _5401 = _5398 * _5386;
        _5402 = _5399 * _5387;
        _5410 = min(max(_4220, 0.18f), 0.6f);
        _5411 = _5410 * _5410;
        _5412 = _5411 * 0.25f;
        _5413 = _5411 * 4.0f;
        _5415 = (_5371 + _5370) + _5372;
        _5416 = _5370 / _5415;
        _5417 = _5371 / _5415;
        _5418 = _5372 / _5415;
        _5419 = dot(float3(_5411, _5412, _5413), float3(_5416, _5417, _5418));
        _5420 = _5419 * _5419;
        _5424 = (asin(min(max(dot(float3(_1648, _1649, _1650), float3(_1765, _1766, _1767)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1648, _1649, _1650), float3(_4406, _4407, _4408)), -1.0f), 1.0f))) * 0.5f;
        _5425 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5416, _5417, _5418));
        _5435 = _5425 * _5425;
        _5458 = (_5374 + _5373) + _5375;
        _5462 = dot(float3(_5411, _5412, _5413), float3((_5373 / _5458), (_5374 / _5458), (_5375 / _5458)));
        _5466 = sqrt((_5462 * _5462) + (_5420 * 2.0f));
        _5484 = (_5462 * 3.0f) + (_5419 * 2.0f);
        _5491 = (((_5382 + _5373) * ((_5376 * 0.7f) + 1.0f)) * _5466) / ((_5484 * _5382) + _5373);
        _5492 = (((_5383 + _5374) * ((_5377 * 0.7f) + 1.0f)) * _5466) / ((_5484 * _5383) + _5374);
        _5493 = (((_5384 + _5375) * ((_5378 * 0.7f) + 1.0f)) * _5466) / ((_5484 * _5384) + _5375);
        _5497 = _5424 - (((_5435 * (((_5376 * 4.0f) * _5379) + (_5397 * 2.0f))) * (1.0f - ((_5379 * 2.0f) / _5397))) / _5400);
        _5504 = _5424 - (((_5435 * (((_5377 * 4.0f) * _5380) + (_5398 * 2.0f))) * (1.0f - ((_5380 * 2.0f) / _5398))) / _5401);
        _5511 = _5424 - (((_5435 * (((_5378 * 4.0f) * _5381) + (_5399 * 2.0f))) * (1.0f - ((_5381 * 2.0f) / _5399))) / _5402);
        _5519 = (1.0f - _1646) * 2.1f;
        _5540 = (_1646 * 0.31830987f) * saturate(_4421);
        _5597 = _5338;
        _5598 = _5339;
        _5599 = _5340;
        _5600 = (((_5320 * _4410) * _5338) * ((((((_5382 * _5376) / _5400) + ((_5373 * _5376) / _5385)) * _5519) * exp2((((_5497 * _5497) * -0.5f) / ((_5491 * _5491) + _5420)) * 1.442695f)) + _5221));
        _5601 = (((_5320 * _4411) * _5339) * ((((((_5383 * _5377) / _5401) + ((_5374 * _5377) / _5386)) * _5519) * exp2((((_5504 * _5504) * -0.5f) / ((_5492 * _5492) + _5420)) * 1.442695f)) + _5222));
        _5602 = (((_5320 * _4412) * _5340) * ((((((_5384 * _5378) / _5402) + ((_5375 * _5378) / _5387)) * _5519) * exp2((((_5511 * _5511) * -0.5f) / ((_5493 * _5493) + _5420)) * 1.442695f)) + _5223));
        _5603 = (_5540 * _5338);
        _5604 = (_5540 * _5339);
        _5605 = (_5540 * _5340);
        _5606 = _5603 * _4410;
        _5607 = _5604 * _4411;
        _5608 = _5605 * _4412;
        _5610 = (_5224 * _4410) * _5597;
        _5612 = (_5225 * _4411) * _5598;
        _5614 = (_5226 * _4412) * _5599;
        if (_4365) {
          _5616 = _5610;
          _5617 = _5612;
          _5618 = _5614;
          _5619 = _5606;
          _5620 = _5607;
          _5621 = _5608;
          _5622 = _5600;
          _5623 = _5601;
          _5624 = _5602;
          _5625 = _5597;
          _5626 = _5598;
          _5627 = _5599;
          if ((_125 < 1000.0f) && (_3845 == 0.0h)) {
            if (!(abs(_3338) > 0.99f)) {
              _5635 = -0.0f - _3339;
              _5637 = rsqrt(dot(float3(_5635, 0.0f, _3337), float3(_5635, 0.0f, _3337)));  // [sem: invLength]
              _5641 = (_5637 * _5635);
              _5642 = (_5637 * _3337);
            } else {
              _5641 = 1.0f;
              _5642 = 0.0f;
            }
            _5644 = -0.0f - (_3338 * _5642);
            _5647 = (_5642 * _3337) - (_5641 * _3339);
            _5648 = _5641 * _3338;
            _5650 = rsqrt(dot(float3(_5644, _5647, _5648), float3(_5644, _5647, _5648)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5658 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5641, 0.0f, _5642), float3(_4000, _4001, _4003)), dot(float3((_5650 * _5644), (_5647 * _5650), (_5650 * _5648)), float3(_4000, _4001, _4003))), 0.0f);
            _5662 = _5658.x + -0.5f;
            _5663 = _5658.y + -0.5f;
            _5664 = _5658.z + -0.5f;
            _5666 = rsqrt(dot(float3(_5662, _5663, _5664), float3(_5662, _5663, _5664)));  // [sem: invLength]
            _5670 = (_5662 * _5666) + _4300;
            _5671 = (_5663 * _5666) + _4301;
            _5672 = (_5664 * _5666) + _4302;
            _5674 = rsqrt(dot(float3(_5670, _5671, _5672), float3(_5670, _5671, _5672)));  // [sem: invLength]
            _5675 = _5670 * _5674;
            _5676 = _5671 * _5674;
            _5677 = _5672 * _5674;
            _5689 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5690 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
            _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
            _5694 = saturate(_5690 * _5690);  // [sem: expr_sat]
            _5708 = dot(float3((-0.0f - _5675), (-0.0f - _5676), (-0.0f - _5677)), float3(_4406, _4407, _4408));
            _5710 = saturate(dot(float3(_5675, _5676, _5677), float3(_1765, _1766, _1767)));  // [sem: expr_sat]
            _5712 = saturate(1.0f - _5219);  // [sem: expr_sat]
            _5713 = _5712 * _5712;
            _5715 = (_5713 * _5713) * _5712;
            _5731 = 1.0f - ((_5220 * _5220) * 0.9999f);
            _5738 = (max((((3.1830987e-05f / (_5731 * _5731)) * (0.5f / ((((_5710 * 0.9999f) + 0.0001f) * _5708) + (_5710 * ((_5708 * 0.9999f) + 0.0001f))))) * (lerp(_5715, 1.0f, 0.08f))), 0.0f) * saturate(_5708)) + (exp2(log2(saturate(dot(float3(_1765, _1766, _1767), float3(_5675, _5676, _5677)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5743 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5694 * _5694) * (3.0f - (_5694 * 2.0f)))) * (1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))));
            _5757 = _5619;
            _5758 = _5620;
            _5759 = _5621;
            _5760 = _5622;
            _5761 = _5623;
            _5762 = _5624;
            _5763 = ((((_5743 * _4410) * _5625) * _5738) + _5616);
            _5764 = ((((_5743 * _4411) * _5626) * _5738) + _5617);
            _5765 = ((((_5743 * _4412) * _5627) * _5738) + _5618);
          } else {
            _5757 = _5619;
            _5758 = _5620;
            _5759 = _5621;
            _5760 = _5622;
            _5761 = _5623;
            _5762 = _5624;
            _5763 = _5616;
            _5764 = _5617;
            _5765 = _5618;
          }
        } else {
          _5757 = _5606;
          _5758 = _5607;
          _5759 = _5608;
          _5760 = _5600;
          _5761 = _5601;
          _5762 = _5602;
          _5763 = _5610;
          _5764 = _5612;
          _5765 = _5614;
        }
      } else {
        if (_4388) {
          if (_4265 == 97) {
            _5616 = ((_5224 * _4410) * _3858);
            _5617 = ((_5225 * _4411) * _3859);
            _5618 = ((_5226 * _4412) * _3860);
            _5619 = (_5255 * _4410);
            _5620 = (_5256 * _4411);
            _5621 = (_5257 * _4412);
            _5622 = _5221;
            _5623 = _5222;
            _5624 = _5223;
            _5625 = _3858;
            _5626 = _3859;
            _5627 = _3860;
            if ((_125 < 1000.0f) && (_3845 == 0.0h)) {
              if (!(abs(_3338) > 0.99f)) {
                _5635 = -0.0f - _3339;
                _5637 = rsqrt(dot(float3(_5635, 0.0f, _3337), float3(_5635, 0.0f, _3337)));  // [sem: invLength]
                _5641 = (_5637 * _5635);
                _5642 = (_5637 * _3337);
              } else {
                _5641 = 1.0f;
                _5642 = 0.0f;
              }
              _5644 = -0.0f - (_3338 * _5642);
              _5647 = (_5642 * _3337) - (_5641 * _3339);
              _5648 = _5641 * _3338;
              _5650 = rsqrt(dot(float3(_5644, _5647, _5648), float3(_5644, _5647, _5648)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5658 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5641, 0.0f, _5642), float3(_4000, _4001, _4003)), dot(float3((_5650 * _5644), (_5647 * _5650), (_5650 * _5648)), float3(_4000, _4001, _4003))), 0.0f);
              _5662 = _5658.x + -0.5f;
              _5663 = _5658.y + -0.5f;
              _5664 = _5658.z + -0.5f;
              _5666 = rsqrt(dot(float3(_5662, _5663, _5664), float3(_5662, _5663, _5664)));  // [sem: invLength]
              _5670 = (_5662 * _5666) + _4300;
              _5671 = (_5663 * _5666) + _4301;
              _5672 = (_5664 * _5666) + _4302;
              _5674 = rsqrt(dot(float3(_5670, _5671, _5672), float3(_5670, _5671, _5672)));  // [sem: invLength]
              _5675 = _5670 * _5674;
              _5676 = _5671 * _5674;
              _5677 = _5672 * _5674;
              _5689 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5690 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
              _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
              _5694 = saturate(_5690 * _5690);  // [sem: expr_sat]
              _5708 = dot(float3((-0.0f - _5675), (-0.0f - _5676), (-0.0f - _5677)), float3(_4406, _4407, _4408));
              _5710 = saturate(dot(float3(_5675, _5676, _5677), float3(_1765, _1766, _1767)));  // [sem: expr_sat]
              _5712 = saturate(1.0f - _5219);  // [sem: expr_sat]
              _5713 = _5712 * _5712;
              _5715 = (_5713 * _5713) * _5712;
              _5731 = 1.0f - ((_5220 * _5220) * 0.9999f);
              _5738 = (max((((3.1830987e-05f / (_5731 * _5731)) * (0.5f / ((((_5710 * 0.9999f) + 0.0001f) * _5708) + (_5710 * ((_5708 * 0.9999f) + 0.0001f))))) * (lerp(_5715, 1.0f, 0.08f))), 0.0f) * saturate(_5708)) + (exp2(log2(saturate(dot(float3(_1765, _1766, _1767), float3(_5675, _5676, _5677)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5743 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5694 * _5694) * (3.0f - (_5694 * 2.0f)))) * (1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))));
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = _5624;
              _5763 = ((((_5743 * _4410) * _5625) * _5738) + _5616);
              _5764 = ((((_5743 * _4411) * _5626) * _5738) + _5617);
              _5765 = ((((_5743 * _4412) * _5627) * _5738) + _5618);
            } else {
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = _5624;
              _5763 = _5616;
              _5764 = _5617;
              _5765 = _5618;
            }
          } else {
            if ((uint)((int)(_4265) + (int)(-105)) < (uint)2) {
              _5757 = (_5255 * _4410);
              _5758 = (_5256 * _4411);
              _5759 = (_5257 * _4412);
              _5760 = _5221;
              _5761 = _5222;
              _5762 = _5223;
              _5763 = ((_5224 * _4410) * _3858);
              _5764 = ((_5225 * _4411) * _3859);
              _5765 = ((_5226 * _4412) * _3860);
            } else {
              if (!(_4394 >= 999.9f)) {
                _5571 = ((max(0.002f, _4394) * 0.4f) / ((_4264 * 100.0f) + 0.1f));
              } else {
                _5571 = 1000.0f;
              }
              _5572 = _5571 * _5571;
              _5582 = (((_4264 * 0.25f) * (0.022082746f / (_5259 * _5259))) * max(0.0f, (0.3f - _4421))) * ((exp2(_5572 * -0.48089835f) * 3.0f) + exp2(_5572 * -1.442695f));
              _5597 = _3858;
              _5598 = _3859;
              _5599 = _3860;
              _5600 = _5221;
              _5601 = _5222;
              _5602 = _5223;
              _5603 = (_5582 + _5255);
              _5604 = (_5582 + _5256);
              _5605 = (_5582 + _5257);
              _5606 = _5603 * _4410;
              _5607 = _5604 * _4411;
              _5608 = _5605 * _4412;
              _5610 = (_5224 * _4410) * _5597;
              _5612 = (_5225 * _4411) * _5598;
              _5614 = (_5226 * _4412) * _5599;
              if (_4365) {
                _5616 = _5610;
                _5617 = _5612;
                _5618 = _5614;
                _5619 = _5606;
                _5620 = _5607;
                _5621 = _5608;
                _5622 = _5600;
                _5623 = _5601;
                _5624 = _5602;
                _5625 = _5597;
                _5626 = _5598;
                _5627 = _5599;
                if ((_125 < 1000.0f) && (_3845 == 0.0h)) {
                  if (!(abs(_3338) > 0.99f)) {
                    _5635 = -0.0f - _3339;
                    _5637 = rsqrt(dot(float3(_5635, 0.0f, _3337), float3(_5635, 0.0f, _3337)));  // [sem: invLength]
                    _5641 = (_5637 * _5635);
                    _5642 = (_5637 * _3337);
                  } else {
                    _5641 = 1.0f;
                    _5642 = 0.0f;
                  }
                  _5644 = -0.0f - (_3338 * _5642);
                  _5647 = (_5642 * _3337) - (_5641 * _3339);
                  _5648 = _5641 * _3338;
                  _5650 = rsqrt(dot(float3(_5644, _5647, _5648), float3(_5644, _5647, _5648)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5658 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5641, 0.0f, _5642), float3(_4000, _4001, _4003)), dot(float3((_5650 * _5644), (_5647 * _5650), (_5650 * _5648)), float3(_4000, _4001, _4003))), 0.0f);
                  _5662 = _5658.x + -0.5f;
                  _5663 = _5658.y + -0.5f;
                  _5664 = _5658.z + -0.5f;
                  _5666 = rsqrt(dot(float3(_5662, _5663, _5664), float3(_5662, _5663, _5664)));  // [sem: invLength]
                  _5670 = (_5662 * _5666) + _4300;
                  _5671 = (_5663 * _5666) + _4301;
                  _5672 = (_5664 * _5666) + _4302;
                  _5674 = rsqrt(dot(float3(_5670, _5671, _5672), float3(_5670, _5671, _5672)));  // [sem: invLength]
                  _5675 = _5670 * _5674;
                  _5676 = _5671 * _5674;
                  _5677 = _5672 * _5674;
                  _5689 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5690 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
                  _5694 = saturate(_5690 * _5690);  // [sem: expr_sat]
                  _5708 = dot(float3((-0.0f - _5675), (-0.0f - _5676), (-0.0f - _5677)), float3(_4406, _4407, _4408));
                  _5710 = saturate(dot(float3(_5675, _5676, _5677), float3(_1765, _1766, _1767)));  // [sem: expr_sat]
                  _5712 = saturate(1.0f - _5219);  // [sem: expr_sat]
                  _5713 = _5712 * _5712;
                  _5715 = (_5713 * _5713) * _5712;
                  _5731 = 1.0f - ((_5220 * _5220) * 0.9999f);
                  _5738 = (max((((3.1830987e-05f / (_5731 * _5731)) * (0.5f / ((((_5710 * 0.9999f) + 0.0001f) * _5708) + (_5710 * ((_5708 * 0.9999f) + 0.0001f))))) * (lerp(_5715, 1.0f, 0.08f))), 0.0f) * saturate(_5708)) + (exp2(log2(saturate(dot(float3(_1765, _1766, _1767), float3(_5675, _5676, _5677)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5743 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5694 * _5694) * (3.0f - (_5694 * 2.0f)))) * (1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))));
                  _5757 = _5619;
                  _5758 = _5620;
                  _5759 = _5621;
                  _5760 = _5622;
                  _5761 = _5623;
                  _5762 = _5624;
                  _5763 = ((((_5743 * _4410) * _5625) * _5738) + _5616);
                  _5764 = ((((_5743 * _4411) * _5626) * _5738) + _5617);
                  _5765 = ((((_5743 * _4412) * _5627) * _5738) + _5618);
                } else {
                  _5757 = _5619;
                  _5758 = _5620;
                  _5759 = _5621;
                  _5760 = _5622;
                  _5761 = _5623;
                  _5762 = _5624;
                  _5763 = _5616;
                  _5764 = _5617;
                  _5765 = _5618;
                }
              } else {
                _5757 = _5606;
                _5758 = _5607;
                _5759 = _5608;
                _5760 = _5600;
                _5761 = _5601;
                _5762 = _5602;
                _5763 = _5610;
                _5764 = _5612;
                _5765 = _5614;
              }
            }
          }
        } else {
          _5597 = _3858;
          _5598 = _3859;
          _5599 = _3860;
          _5600 = _5221;
          _5601 = _5222;
          _5602 = _5223;
          _5603 = _5255;
          _5604 = _5256;
          _5605 = _5257;
          _5606 = _5603 * _4410;
          _5607 = _5604 * _4411;
          _5608 = _5605 * _4412;
          _5610 = (_5224 * _4410) * _5597;
          _5612 = (_5225 * _4411) * _5598;
          _5614 = (_5226 * _4412) * _5599;
          if (_4365) {
            _5616 = _5610;
            _5617 = _5612;
            _5618 = _5614;
            _5619 = _5606;
            _5620 = _5607;
            _5621 = _5608;
            _5622 = _5600;
            _5623 = _5601;
            _5624 = _5602;
            _5625 = _5597;
            _5626 = _5598;
            _5627 = _5599;
            if ((_125 < 1000.0f) && (_3845 == 0.0h)) {
              if (!(abs(_3338) > 0.99f)) {
                _5635 = -0.0f - _3339;
                _5637 = rsqrt(dot(float3(_5635, 0.0f, _3337), float3(_5635, 0.0f, _3337)));  // [sem: invLength]
                _5641 = (_5637 * _5635);
                _5642 = (_5637 * _3337);
              } else {
                _5641 = 1.0f;
                _5642 = 0.0f;
              }
              _5644 = -0.0f - (_3338 * _5642);
              _5647 = (_5642 * _3337) - (_5641 * _3339);
              _5648 = _5641 * _3338;
              _5650 = rsqrt(dot(float3(_5644, _5647, _5648), float3(_5644, _5647, _5648)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5658 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5641, 0.0f, _5642), float3(_4000, _4001, _4003)), dot(float3((_5650 * _5644), (_5647 * _5650), (_5650 * _5648)), float3(_4000, _4001, _4003))), 0.0f);
              _5662 = _5658.x + -0.5f;
              _5663 = _5658.y + -0.5f;
              _5664 = _5658.z + -0.5f;
              _5666 = rsqrt(dot(float3(_5662, _5663, _5664), float3(_5662, _5663, _5664)));  // [sem: invLength]
              _5670 = (_5662 * _5666) + _4300;
              _5671 = (_5663 * _5666) + _4301;
              _5672 = (_5664 * _5666) + _4302;
              _5674 = rsqrt(dot(float3(_5670, _5671, _5672), float3(_5670, _5671, _5672)));  // [sem: invLength]
              _5675 = _5670 * _5674;
              _5676 = _5671 * _5674;
              _5677 = _5672 * _5674;
              _5689 = abs(((_106 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5690 = abs(1.0f - ((_107 * 2.0f) * _bufferSizeAndInvSize.w));
              _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
              _5694 = saturate(_5690 * _5690);  // [sem: expr_sat]
              _5708 = dot(float3((-0.0f - _5675), (-0.0f - _5676), (-0.0f - _5677)), float3(_4406, _4407, _4408));
              _5710 = saturate(dot(float3(_5675, _5676, _5677), float3(_1765, _1766, _1767)));  // [sem: expr_sat]
              _5712 = saturate(1.0f - _5219);  // [sem: expr_sat]
              _5713 = _5712 * _5712;
              _5715 = (_5713 * _5713) * _5712;
              _5731 = 1.0f - ((_5220 * _5220) * 0.9999f);
              _5738 = (max((((3.1830987e-05f / (_5731 * _5731)) * (0.5f / ((((_5710 * 0.9999f) + 0.0001f) * _5708) + (_5710 * ((_5708 * 0.9999f) + 0.0001f))))) * (lerp(_5715, 1.0f, 0.08f))), 0.0f) * saturate(_5708)) + (exp2(log2(saturate(dot(float3(_1765, _1766, _1767), float3(_5675, _5676, _5677)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5743 = saturate(1.0f - (_125 * 0.001f)) * ((1.0f - ((_5694 * _5694) * (3.0f - (_5694 * 2.0f)))) * (1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))));
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = _5624;
              _5763 = ((((_5743 * _4410) * _5625) * _5738) + _5616);
              _5764 = ((((_5743 * _4411) * _5626) * _5738) + _5617);
              _5765 = ((((_5743 * _4412) * _5627) * _5738) + _5618);
            } else {
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = _5624;
              _5763 = _5616;
              _5764 = _5617;
              _5765 = _5618;
            }
          } else {
            _5757 = _5606;
            _5758 = _5607;
            _5759 = _5608;
            _5760 = _5600;
            _5761 = _5601;
            _5762 = _5602;
            _5763 = _5610;
            _5764 = _5612;
            _5765 = _5614;
          }
        }
      }
    }
    _5772 = _5757 + _3846;
    _5773 = _5758 + _3847;
    _5774 = _5759 + _3848;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5772 += _rndx_foliageTransR;
    _5773 += _rndx_foliageTransG;
    _5774 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5777 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5777)) + (uint)((uint)(_103)))) | (int)((int)((uint)((uint)(_5777)) + (uint)((uint)(_105))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_103) >> 5), ((int)(_105) >> 5))] = float4((half)(half(_5772)), (half)(half(_5773)), (half)(half(_5774)), 1.0f);
    }
    _5792 = ((uint)(_4265 & 24) > (uint)23);
    if (_4339) {
      _5809 = saturate(exp2((_4334 * _4334) * (_125 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5809 = select((_cavityParams.z > 0.0f), select(_190, 0.0f, _1754), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _5831 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _5831 = 0.0f;  // [sem: expr_sat]
    }
    _5844 = exp2(((-0.0f - ((_underwaterLightExtinction * _5831) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5857 = select(_4336, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5809) * select((_189 && _5792), (1.0f - _1754), 1.0f)));
    _5861 = min(60000.0f, ((((_3556 * _3295) * _3561) - min(0.0f, (-0.0f - (_5763 * _5844)))) * _5857));
    _5862 = min(60000.0f, ((((_3557 * _3296) * _3561) - min(0.0f, (-0.0f - (_5764 * _5844)))) * _5857));
    _5863 = min(60000.0f, ((((_3558 * _3297) * _3561) - min(0.0f, (-0.0f - (_5765 * _5844)))) * _5857));
    _5866 = 1.0f - _renderParams.x;
    _5880 = select(((_4335 == 54) || ((_4265 & -5) == 33)), 0.0f, _3845);
    _5881 = float(half((_renderParams.x * _4210) + _5866));
    _5882 = float(half((_renderParams.x * _4211) + _5866));
    _5883 = float(half((_renderParams.x * _4212) + _5866));
    if (_4308) {
      _5890 = saturate(((_5881 + _5882) + _5883) * 1.2f);  // [sem: expr_sat]
    } else {
      _5890 = 1.0f;  // [sem: expr_sat]
    }
    _5891 = float(_5880);
    _5897 = (0.7f / min(max(max(max(_5881, _5882), _5883), 0.01f), 0.7f)) * _5890;
    _5904 = ((_5897 * _5881) + -0.04f) * _5891;
    _5905 = ((_5897 * _5882) + -0.04f) * _5891;
    _5906 = ((_5897 * _5883) + -0.04f) * _5891;
    _5907 = _5904 + 0.04f;
    _5908 = _5905 + 0.04f;
    _5909 = _5906 + 0.04f;
    if (_4365 || (_4431 || (_4430 || ((_4265 == 33) || (_4265 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5921 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1773), (1.0f - max(0.02f, float(_281)))), 0.0f);
      _5925 = _5921.x;
      _5926 = _5921.y;
    } else {
      _5925 = _3554;
      _5926 = _3555;
    }
    _5930 = (_5925 * _5907) + _5926;
    _5931 = (_5925 * _5908) + _5926;
    _5932 = (_5925 * _5909) + _5926;
    _5934 = (1.0f - _5925) - _5926;
    _5941 = ((0.96f - _5904) * 0.04761905f) + _5907;
    _5942 = ((0.96f - _5905) * 0.04761905f) + _5908;
    _5943 = ((0.96f - _5906) * 0.04761905f) + _5909;
    _5960 = saturate(1.0f - _3840);  // [sem: expr_sat]
    _5961 = (((_5930 * _5941) / (1.0f - (_5934 * _5941))) * _5934) * _5960;
    _5962 = (((_5931 * _5942) / (1.0f - (_5934 * _5942))) * _5934) * _5960;
    _5963 = (((_5932 * _5943) / (1.0f - (_5934 * _5943))) * _5934) * _5960;
    _5974 = float(1.0h - _5880);
    _5984 = half(((_5881 * _5974) * saturate((1.0f - _5930) - _5961)) + _5961);
    _5985 = half(((_5882 * _5974) * saturate((1.0f - _5931) - _5962)) + _5962);
    _5986 = half(((_5883 * _5974) * saturate((1.0f - _5932) - _5963)) + _5963);
    if (_4265 == 65) {
      _5996 = max(1e-06f, _exposure2.x);
      _6004 = (exp2(log2(saturate(dot(float3(_4248, _4249, _4250), float3(_1765, _1766, _1767)))) * 16.0f) * 50.265484f) / (((_5996 * _5996) * 1e+06f) + 1.0f);
      _6021 = (((((float(_5984) * _5772) * _6004) - _5772) * _1722) + _5772);
      _6022 = (((((float(_5985) * _5773) * _6004) - _5773) * _1722) + _5773);
      _6023 = (((((float(_5986) * _5774) * _6004) - _5774) * _1722) + _5774);
    } else {
      _6021 = _5772;
      _6022 = _5773;
      _6023 = _5774;
    }
    if (_4336 && (_renderParams2.x == 0.0f)) {
      _6039 = true;
      _6040 = (half)(exp2((half)((half)(log2(_5984)) * 0.5h)));
      _6041 = (half)(exp2((half)((half)(log2(_5985)) * 0.5h)));
      _6042 = (half)(exp2((half)((half)(log2(_5986)) * 0.5h)));
    } else {
      _6039 = false;
      _6040 = _5984;
      _6041 = _5985;
      _6042 = _5986;
    }
    _6043 = float(_6040);
    _6044 = float(_6041);
    _6045 = float(_6042);
    _6049 = (min(65535.0f, _5760) + _3849) + (_6043 * _6021);
    _6050 = (min(65535.0f, _5761) + _3850) + (_6044 * _6022);
    _6051 = (min(65535.0f, _5762) + _3851) + (_6045 * _6023);
    _6080 = exp2((saturate(_1104) * 20.0f) + -8.0f) + -0.00390625f;
    _6081 = _6080 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6082 = _6080 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6083 = _6080 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6096 = ((_6081 * 0.61312f) + (_6082 * 0.33951f)) + (_6083 * 0.04737f);
    _6097 = ((_6081 * 0.0702f) + (_6082 * 0.91636f)) + (_6083 * 0.01345f);
    _6098 = ((_6081 * 0.02062f) + (_6082 * 0.10958f)) + (_6083 * 0.8698f);
    if (_1035) {
      _6104 = (_6096 + _6049);
      _6105 = (_6097 + _6050);
      _6106 = (_6098 + _6051);
    } else {
      _6104 = _6049;
      _6105 = _6050;
      _6106 = _6051;
    }
    _6116 = (_6104 * select(_6039, _6043, 1.0f)) + (_5861 * _5891);
    _6117 = (_6105 * select(_6039, _6044, 1.0f)) + (_5862 * _5891);
    _6118 = (_6106 * select(_6039, _6045, 1.0f)) + (_5863 * _5891);
    if (!_146) {
      _6120 = QuadReadLaneAt(_6116, 0);
      _6121 = QuadReadLaneAt(_6117, 0);
      _6122 = QuadReadLaneAt(_6118, 0);
      _6123 = QuadReadLaneAt(_6116, 1);
      _6124 = QuadReadLaneAt(_6117, 1);
      _6125 = QuadReadLaneAt(_6118, 1);
      _6129 = QuadReadLaneAt(_6116, 2);
      _6130 = QuadReadLaneAt(_6117, 2);
      _6131 = QuadReadLaneAt(_6118, 2);
      _6135 = QuadReadLaneAt(_6116, 3);
      _6136 = QuadReadLaneAt(_6117, 3);
      _6137 = QuadReadLaneAt(_6118, 3);
      _6145 = ((((_6123 + _6120) + _6129) + _6135) * 0.25f);
      _6146 = ((((_6124 + _6121) + _6130) + _6136) * 0.25f);
      _6147 = ((((_6125 + _6122) + _6131) + _6137) * 0.25f);
    } else {
      _6145 = _6116;
      _6146 = _6117;
      _6147 = _6118;
    }
    _6150 = ((((int)(_103) | (int)(_105)) & 1) == 0);
    [branch]
    if (_6150) {
      _6152 = dot(float3(_6145, _6146, _6147), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_103) >> 1), ((int)(_105) >> 1))] = float4(min(60000.0f, _6145), min(60000.0f, _6146), min(60000.0f, _6147), min(60000.0f, select((_2359 != 0), (-0.0f - _6152), _6152)));
    }
    if (!_146) {
      _6165 = QuadReadLaneAt(_5861, 0);
      _6166 = QuadReadLaneAt(_5862, 0);
      _6167 = QuadReadLaneAt(_5863, 0);
      _6168 = QuadReadLaneAt(_5861, 1);
      _6169 = QuadReadLaneAt(_5862, 1);
      _6170 = QuadReadLaneAt(_5863, 1);
      _6174 = QuadReadLaneAt(_5861, 2);
      _6175 = QuadReadLaneAt(_5862, 2);
      _6176 = QuadReadLaneAt(_5863, 2);
      _6180 = QuadReadLaneAt(_5861, 3);
      _6181 = QuadReadLaneAt(_5862, 3);
      _6182 = QuadReadLaneAt(_5863, 3);
      _6190 = ((((_6168 + _6165) + _6174) + _6180) * 0.25f);
      _6191 = ((((_6169 + _6166) + _6175) + _6181) * 0.25f);
      _6192 = ((((_6170 + _6167) + _6176) + _6182) * 0.25f);
    } else {
      _6190 = _5861;
      _6191 = _5862;
      _6192 = _5863;
    }
    _6215 = (min(_exposure0.y, 20.0f) * 0.04f) * select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
    _6216 = _6215 * 0.25f;
    _6223 = max(min(60000.0f, (_6216 * (pow(_6190, 1.25f)))), 1e-05f);
    _6224 = max(min(60000.0f, (_6216 * (pow(_6191, 1.25f)))), 1e-05f);
    _6225 = max(min(60000.0f, (_6216 * (pow(_6192, 1.25f)))), 1e-05f);
    _6231 = (max(max(_6223, _6224), _6225) + min(min(_6223, _6224), _6225)) * 0.5f;
    _6235 = min(_6231, 100.0f);
    _6239 = (float)((int)(_103));
    _6240 = (float)((int)(_105));
    _6249 = (float)((uint)((uint)(_glareSourceSpecularSize.x)));
    _6250 = (float)((uint)((uint)(_glareSourceSpecularSize.y)));
    _6251 = _6249 * _bufferSizeAndInvSize.z;
    _6253 = _6250 * _bufferSizeAndInvSize.w;
    _6257 = (int)(floor(_6251 * (_6239 + 1.0f)));
    _6258 = (int)(floor(_6253 * (_6240 + 1.0f)));
    if (_6150) {
      [branch]
      if ((_6258 != ((int)(floor(_6253 * (_6240 + -1.0f))))) && (_6257 != ((int)(floor(_6251 * (_6239 + -1.0f)))))) {
        _6278 = ((((float)((int)(_6257))) + 0.5f) / _6249) + _1849;
        _6279 = ((((float)((int)(_6258))) + 0.5f) / _6250) - _1850;
        _6291 = select((((_6278 < 0.0f) || (_6278 > 1.0f)) || ((_6279 < 0.0f) || (_6279 > 1.0f))), 1.0f, saturate(max(_glareSourceSpecularHistoryWeight, max(_2563, saturate(1.0f - (saturate(_2393) * 2.0f))))));
        _6293 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6257, _6258, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6303 = max(min(60000.0f, (_6293.x * _6215)), 1e-05f);
        _6304 = max(min(60000.0f, (_6293.y * _6215)), 1e-05f);
        _6305 = max(min(60000.0f, (_6293.z * _6215)), 1e-05f);
        _6311 = (max(max(_6303, _6304), _6305) + min(min(_6303, _6304), _6305)) * 0.5f;
        _6315 = min(_6311, 100.0f);
        _6322 = min(60000.0f, ((_6315 * (_6303 / _6311)) + (_6235 * (_6223 / _6231))));
        _6323 = min(60000.0f, ((_6315 * (_6304 / _6311)) + (_6235 * (_6224 / _6231))));
        _6324 = min(60000.0f, ((_6315 * (_6305 / _6311)) + (_6235 * (_6225 / _6231))));
        [branch]
        if (_6291 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6329 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6278, _6279), 0.0f);
          _6336 = min(0.0f, (-0.0f - _6329.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6337 = min(0.0f, (-0.0f - _6329.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6338 = min(0.0f, (-0.0f - _6329.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6349 = (((_6336 + _6322) * _6291) - _6336);
          _6350 = (((_6337 + _6323) * _6291) - _6337);
          _6351 = (((_6338 + _6324) * _6291) - _6338);
        } else {
          _6349 = _6322;
          _6350 = _6323;
          _6351 = _6324;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6257, _6258)] = float3(_6349, _6350, _6351);
      }
    }
    if (_5792) {
      _6363 = ((_5880 == 0.0h) && (((_6040 < 0.010002136h) && (_6041 < 0.010002136h)) && (_6042 < 0.010002136h)));
    } else {
      _6363 = false;
    }
    if ((_5792 || ((_4265 == 96) || _4336)) || ((_125 <= 10.0f) && _4365)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_103, _105)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5861)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5862)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5863)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3307)))))));
      _6393 = _6104;
      _6394 = _6105;
      _6395 = _6106;
    } else {
      _6393 = (_6104 + _5861);
      _6394 = (_6105 + _5862);
      _6395 = (_6106 + _5863);
    }
    if (_1035 && ((uint)((int)(_4265) + (int)(-52)) > (uint)15)) {
      _6400 = dot(float3(_6096, _6097, _6098), float3(0.212671f, 0.71516f, 0.072169f));
      _6404 = max((max(_6400, 1.0f) / max(_6400, 0.1f)), 0.0f);
      _6415 = ((_6393 - _6096) + (_6404 * _6096));
      _6416 = ((_6394 - _6097) + (_6404 * _6097));
      _6417 = ((_6395 - _6098) + (_6404 * _6098));
    } else {
      _6415 = _6393;
      _6416 = _6394;
      _6417 = _6395;
    }
    _6418 = min(60000.0f, _6415);
    _6419 = min(60000.0f, _6416);
    _6420 = min(60000.0f, _6417);
    if (!_130) {
      [branch]
      if (_6363) {
        _6425 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].x;
        _6426 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].y;
        _6427 = __3__38__0__1__g_sceneColorUAV[int2(_103, _105)].z;
        _6432 = (_6425 + _6418);
        _6433 = (_6426 + _6419);
        _6434 = (_6427 + _6420);
      } else {
        _6432 = _6418;
        _6433 = _6419;
        _6434 = _6420;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6443 = dot(float3(_6432, _6433, _6434), float3(0.212671f, 0.71516f, 0.072169f));
        _6444 = min((max(0.01f, _exposure3.w) * 4096.0f), _6443);
        _6448 = max(1e-09f, _6443);
        _6453 = ((_6444 * _6432) / _6448);
        _6454 = ((_6444 * _6433) / _6448);
        _6455 = ((_6444 * _6434) / _6448);
      } else {
        _6453 = _6432;
        _6454 = _6433;
        _6455 = _6434;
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
        float _rndx_ao = lerp(1.0f, saturate(_1700), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6453 *= _rndx_ao;
        _6454 *= _rndx_ao;
        _6455 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_103, _105)] = float4(_6453, _6454, _6455, 1.0f);
    }
  }
}
