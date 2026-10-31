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
  int _73;
  int _74;
  int4 _82;
  int _92;
  int _96;
  uint _102;
  uint _104;
  float _105;
  float _106;
  float _107;
  float _108;
  float _112;
  float _113;
  float _115;
  uint2 _118;
  int _120;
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
  float _1100;
  float _1101;
  float _1102;
  float _1103;
  float _1137;
  float _1138;
  float _1139;
  float _1140;
  int _1146;
  half _1147;
  float _1148;
  float _1149;
  float _1150;
  float _1151;
  float _1179;
  half _1180;
  float _1189;
  float _1208;
  float _1209;
  float _1216;
  float _1217;
  float _1218;
  float _1219;
  half _1220;
  float _1222;
  float _1223;
  float _1224;
  float _1225;
  half _1226;
  half _1238;
  float _1260;
  float _1579;
  float _1645;
  half _1646;
  float _1647;
  float _1648;
  float _1649;
  int _1650;
  float _1651;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  bool _1709;
  bool _1712;
  bool _1713;
  float _1731;
  float _1742;
  float _1743;
  half _1753;
  half _1754;
  half _1755;
  half _1756;
  half _1757;
  float _1758;
  float _1759;
  float _1771;
  bool _1794;
  float _1803;
  float _1844;
  float _1845;
  float _1933;
  float _2011;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  int _2194;
  float _2357;
  int _2358;
  float _2415;
  float _2427;
  float _2460;
  float _2547;
  float _2548;
  float _2549;
  float _2550;
  float _2552;
  float _2553;
  float _2554;
  float _2555;
  float _2559;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2588;
  float _2613;
  bool _2625;
  half _2668;
  int _2669;
  float _2670;
  float _2671;
  float _2672;
  float _2690;
  float _2794;
  float _2813;
  float _2817;
  float _2841;
  float _2947;
  bool _2948;
  float _2949;
  float _2966;
  float _2975;
  float _2992;
  float _3106;
  int _3107;
  int _3108;
  float _3109;
  float _3110;
  float _3111;
  float _3112;
  float _3257;
  float _3258;
  float _3259;
  float _3260;
  float _3331;
  float _3344;
  float _3345;
  float _3346;
  float _3400;
  float _3401;
  float _3465;
  float _3466;
  float _3467;
  float _3536;
  float _3537;
  float _3538;
  float _3553;
  float _3554;
  float _3555;
  float _3556;
  float _3557;
  bool _3619;
  bool _3620;
  float _3658;
  float _3659;
  float _3660;
  float _3661;
  float _3727;
  float _3730;
  float _3731;
  float _3732;
  float _3733;
  float _3768;
  float _3769;
  float _3770;
  float _3785;
  float _3786;
  float _3787;
  float _3788;
  float _3817;
  float _3818;
  float _3819;
  float _3820;
  float _3821;
  half _3828;
  half _3829;
  half _3830;
  half _3831;
  half _3832;
  float _3833;
  float _3839;
  half _3840;
  half _3841;
  half _3842;
  half _3843;
  half _3844;
  float _3845;
  float _3846;
  float _3847;
  float _3848;
  float _3849;
  float _3850;
  half _3891;
  half _3892;
  half _3893;
  float _3908;
  float _3909;
  float _3910;
  float _3934;
  float _3968;
  float _3992;
  float _4057;
  float _4155;
  float _4156;
  float _4157;
  bool _4217;
  bool _4237;
  bool _4239;
  bool _4240;
  float _4263;
  int _4264;
  float _4265;
  float _4266;
  float _4267;
  float _4268;
  float _4314;
  float _4351;
  float _4358;
  float _4359;
  float _4360;
  bool _4384;
  bool _4387;
  bool _4388;
  float _4405;
  float _4406;
  float _4407;
  float _4448;
  float _4590;
  float _4756;
  float _4757;
  float _4758;
  float _4759;
  float _4760;
  float _4761;
  float _4762;
  float _4763;
  float _4764;
  float _4936;
  float _4937;
  float _4938;
  float _4939;
  float _4940;
  float _4941;
  float _4942;
  float _4943;
  float _4944;
  float _5034;
  float _5035;
  float _5036;
  float _5075;
  float _5076;
  float _5077;
  float _5080;
  float _5081;
  float _5082;
  float _5108;
  float _5109;
  float _5110;
  float _5111;
  float _5112;
  float _5113;
  float _5179;
  float _5180;
  float _5181;
  float _5182;
  float _5183;
  float _5184;
  float _5185;
  float _5186;
  float _5218;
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
  float _5240;
  float _5241;
  float _5242;
  float _5254;
  float _5255;
  float _5256;
  float _5570;
  float _5596;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5601;
  float _5602;
  float _5603;
  float _5604;
  float _5615;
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
  float _5640;
  float _5641;
  float _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5760;
  float _5761;
  float _5762;
  float _5763;
  float _5764;
  float _5808;
  float _5830;
  float _5889;
  float _5924;
  float _5925;
  float _6020;
  float _6021;
  float _6022;
  bool _6038;
  half _6039;
  half _6040;
  half _6041;
  float _6103;
  float _6104;
  float _6105;
  float _6144;
  float _6145;
  float _6146;
  float _6189;
  float _6190;
  float _6191;
  float _6314;
  float _6315;
  float _6316;
  bool _6328;
  float _6358;
  float _6359;
  float _6360;
  float _6380;
  float _6381;
  float _6382;
  float _6397;
  float _6398;
  float _6399;
  float _6418;
  float _6419;
  float _6420;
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
  int _499;
  int _500;
  int4 _533;
  int _538;
  int _542;
  int _546;
  int _550;
  float _560;
  float _561;
  float _562;
  float _563;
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
  float4 _1094;
  uint _1122;
  int _1124;
  float4 _1131;
  bool _1153;
  bool _1154;
  bool _1155;
  float _1161;
  float _1164;
  float _1192;
  float _1193;
  float _1195;
  float _1196;
  float _1197;
  float _1211;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1261;
  float _1265;
  float _1266;
  float _1267;
  float _1268;
  float _1272;
  float _1280;
  float _1284;
  float _1287;
  float _1288;
  float _1289;
  float _1290;
  float _1294;
  float _1295;
  float _1306;
  float _1311;
  float _1312;
  float _1316;
  float _1317;
  float _1321;
  float _1333;
  float _1337;
  float _1359;
  float _1369;
  float _1370;
  float _1371;
  float _1380;
  float2 _1389;
  float2 _1392;
  float2 _1395;
  float _1400;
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
  float _1427;
  float _1428;
  float _1429;
  float _1430;
  float _1431;
  float _1432;
  float _1440;
  float _1441;
  float _1442;
  float _1443;
  float _1445;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1462;
  float _1485;
  float _1489;
  float _1493;
  float _1511;
  float _1518;
  float _1519;
  float _1520;
  float _1529;
  float _1536;
  float _1543;
  float _1571;
  float _1572;
  float _1573;
  float _1574;
  float _1589;
  float _1590;
  float _1591;
  float4 _1593;
  float4 _1600;
  float4 _1610;
  float4 _1620;
  float _1663;
  float _1664;
  float _1665;
  half2 _1667;
  half2 _1674;
  half2 _1683;
  half2 _1692;
  float _1699;
  bool _1706;
  bool _1718;
  bool _1719;
  float _1722;
  bool _1724;
  bool _1726;
  uint _1733;
  half _1744;
  bool _1748;
  int _1760;
  bool _1761;
  bool _1762;
  bool _1763;
  float _1764;
  float _1765;
  float _1766;
  float _1767;
  float _1772;
  int _1773;
  bool _1774;
  float _1831;
  float2 _1838;
  float _1847;
  float _1848;
  float _1849;
  float _1850;
  float _1851;
  float _1859;
  float _1865;
  float _1866;
  int _1869;
  int _1870;
  float _1871;
  float _1872;
  float _1877;
  float _1878;
  int4 _1880;
  int _1903;
  float _1941;
  float _1942;
  float _1943;
  float _1944;
  float _1948;
  float _1965;
  float _1966;
  float _1969;
  bool _1984;
  float _1986;
  float _1988;
  bool _1992;
  float _2017;
  float _2022;
  float _2023;
  float _2024;
  float _2025;
  float _2026;
  float _2027;
  float _2028;
  float _2029;
  float _2031;
  float _2044;
  float _2045;
  float _2046;
  float _2047;
  int _2049;
  int _2050;
  int _2051;
  int _2052;
  bool _2074;
  int _2076;
  bool _2078;
  int _2080;
  bool _2082;
  int _2084;
  bool _2086;
  bool _2099;
  bool _2101;
  bool _2110;
  bool _2132;
  int4 _2196;
  float _2215;
  float _2216;
  float _2217;
  float _2219;
  float _2224;
  float _2239;
  float _2240;
  float _2241;
  float _2243;
  float _2248;
  float _2263;
  float _2264;
  float _2265;
  float _2267;
  float _2272;
  float _2287;
  float _2288;
  float _2289;
  float _2291;
  float _2296;
  float _2299;
  float _2316;
  float _2317;
  float _2318;
  float _2319;
  float _2324;
  float _2326;
  float _2328;
  float _2330;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  int _2338;
  int _2339;
  int _2347;
  int _2349;
  float _2368;
  uint _2369;
  half4 _2371;
  uint _2376;
  half4 _2377;
  half4 _2382;
  half4 _2387;
  float _2392;
  float _2401;
  float _2406;
  float _2419;
  float _2422;
  bool _2423;
  bool _2428;
  float _2429;
  float4 _2432;
  float _2437;
  float _2440;
  float _2442;
  float _2443;
  float _2444;
  float _2445;
  float _2502;
  float _2519;
  float _2520;
  float _2521;
  float _2526;
  float _2542;
  float _2570;
  float _2571;
  float _2572;
  float _2579;
  float _2580;
  float _2581;
  float _2589;
  float _2595;
  float _2605;
  float _2606;
  float _2607;
  float _2608;
  bool _2617;
  bool _2627;
  half _2630;
  uint _2653;
  int _2655;
  float4 _2662;
  float _2673;
  float _2674;
  float _2678;
  float _2681;
  float _2694;
  float _2712;
  float _2716;
  float _2720;
  float _2722;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2736;
  int _2745;
  bool _2748;
  float _2750;
  float _2751;
  float _2752;
  float _2753;
  float _2754;
  float _2759;
  float _2785;
  float _2796;
  float _2802;
  float _2823;
  float _2827;
  float _2842;
  float _2843;
  float _2856;
  float _2857;
  float _2858;
  float _2859;
  float _2876;
  float _2877;
  float _2878;
  float _2879;
  float _2899;
  float _2915;
  float _2917;
  float _2933;
  float _2950;
  float _2951;
  bool _2953;
  float _2971;
  float _2993;
  bool _2995;
  float _3006;
  float _3007;
  int _3010;
  int _3011;
  float _3012;
  float _3013;
  float _3014;
  float _3015;
  float _3016;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  int4 _3043;
  int _3050;
  float _3079;
  float _3080;
  float _3081;
  float _3082;
  uint _3113;
  half4 _3115;
  uint _3128;
  half4 _3129;
  half4 _3146;
  half4 _3163;
  float _3192;
  float _3194;
  float _3196;
  float _3198;
  float _3199;
  float _3208;
  float _3215;
  float _3216;
  float _3218;
  float _3225;
  float _3268;
  float _3269;
  float _3270;
  float _3271;
  float _3284;
  float _3294;
  float _3295;
  float _3296;
  float _3306;
  float _3311;
  bool _3312;
  int _3314;
  bool _3334;
  float _3335;
  float _3336;
  float _3337;
  float _3338;
  float _3348;
  float _3349;
  float _3350;
  bool _3352;
  float _3353;
  float _3354;
  float _3355;
  float2 _3370;
  float2 _3376;
  float _3383;
  float _3384;
  float _3386;
  float _3394;
  float _3396;
  float _3403;
  float _3406;
  float _3407;
  float _3409;
  float _3417;
  float _3418;
  float _3419;
  float4 _3424;
  float _3428;
  float _3429;
  float _3430;
  float _3432;
  float _3436;
  float _3437;
  float _3438;
  float _3440;
  float2 _3453;
  float _3460;
  float _3473;
  float2 _3478;
  float2 _3483;
  float _3487;
  float _3489;
  float _3506;
  float _3510;
  float _3511;
  float _3512;
  float _3519;
  float2 _3543;
  float _3560;
  float _3567;
  float _3568;
  float _3569;
  float _3590;
  float4 _3600;
  bool _3630;
  float4 _3652;
  float _3668;
  float _3671;
  float _3684;
  float _3685;
  float _3686;
  float _3691;
  float _3696;
  float _3707;
  float _3725;
  float _3737;
  bool _3738;
  float _3741;
  float _3789;
  float _3790;
  float _3791;
  float _3796;
  float _3799;
  float _3806;
  float _3807;
  half4 _3852;
  float _3857;
  float _3858;
  float _3859;
  uint _3863;
  float _3879;
  float _3880;
  float _3881;
  float _3883;
  bool _3896;
  float _3999;
  float _4000;
  float _4001;
  float _4002;
  float _4008;
  float _4013;
  float _4019;
  float _4027;
  float _4034;
  float2 _4062;
  float _4084;
  float _4102;
  float _4103;
  float _4104;
  float _4120;
  float _4128;
  float _4140;
  float _4143;
  float _4149;
  float _4177;
  float _4179;
  float _4186;
  float _4187;
  float _4188;
  float _4189;
  float _4209;
  float _4210;
  float _4211;
  float _4219;
  float _4220;
  bool _4223;
  bool _4226;
  bool _4234;
  float _4247;
  float _4248;
  float _4249;
  uint16_t _4251;
  bool _4271;
  float _4275;
  float _4276;
  float _4277;
  float _4278;
  float _4289;
  float _4294;
  float _4295;
  float _4296;
  float _4298;
  float _4299;
  float _4300;
  float _4301;
  bool _4304;
  float _4306;
  bool _4307;
  float _4320;
  float _4330;
  float _4331;
  float _4332;
  float _4333;
  int _4334;
  bool _4335;
  bool _4338;
  float _4352;
  float _4361;
  float _4362;
  bool _4364;
  float _4366;
  float _4367;
  float _4368;
  float _4393;
  float _4408;
  float _4409;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4416;
  float _4417;
  float _4418;
  float _4419;
  float _4420;
  float _4421;
  float _4423;
  float _4425;
  float _4426;
  float _4428;
  bool _4429;
  bool _4430;
  bool _4431;
  float _4433;
  float _4462;
  float _4466;
  float4 _4471;
  float _4478;
  float _4479;
  float _4480;
  float _4481;
  float _4492;
  float _4493;
  float _4499;
  float _4503;
  float _4504;
  float _4505;
  float _4509;
  float _4510;
  float _4511;
  float _4518;
  float _4522;
  float _4531;
  float _4540;
  float _4543;
  float _4544;
  float _4545;
  float _4546;
  float _4547;
  float _4551;
  float _4552;
  float _4553;
  float _4554;
  float _4556;
  float _4562;
  float _4568;
  float _4569;
  float _4575;
  float _4578;
  float _4594;
  float _4603;
  float _4608;
  float _4614;
  float _4615;
  float _4619;
  float _4620;
  float _4625;
  float _4637;
  float _4641;
  float _4651;
  float _4652;
  float _4656;
  float _4658;
  float _4659;
  float _4675;
  float _4682;
  float _4692;
  float _4703;
  float _4708;
  float _4727;
  float _4729;
  float _4731;
  float _4733;
  float _4740;
  float _4741;
  float _4742;
  float _4752;
  float _4753;
  float _4754;
  bool _4766;
  bool _4767;
  bool _4768;
  float _4783;
  float _4789;
  float _4790;
  float _4791;
  float _4792;
  float _4793;
  float _4794;
  float _4795;
  float _4802;
  float _4815;
  float _4818;
  float _4819;
  float _4821;
  float _4824;
  float _4825;
  float _4826;
  float _4830;
  float _4831;
  float _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4847;
  float _4851;
  float _4855;
  float _4856;
  float _4857;
  float _4858;
  float _4870;
  float _4874;
  float _4890;
  float _4895;
  float _4896;
  float _4906;
  float _4931;
  float _4947;
  float _4948;
  float _4949;
  float _4950;
  float _4953;
  float _4954;
  float _4955;
  float _4960;
  float _4961;
  float _4988;
  float _4991;
  float _4992;
  float _4994;
  float _4997;
  float _4998;
  float _5002;
  float _5003;
  float _5004;
  float _5006;
  float _5007;
  float _5019;
  float _5023;
  float _5044;
  float _5056;
  float _5060;
  float _5067;
  float _5085;
  float _5094;
  float _5116;
  float _5120;
  float _5121;
  float _5122;
  float _5123;
  float _5124;
  float _5125;
  float _5127;
  float _5128;
  float _5129;
  float _5130;
  float _5131;
  float _5132;
  float _5133;
  float _5135;
  float _5137;
  float _5139;
  float _5150;
  float _5153;
  float _5208;
  float _5209;
  float _5210;
  float _5232;
  float _5246;
  float _5258;
  float _5262;
  float _5263;
  float _5265;
  float _5270;
  float _5278;
  float _5284;
  float _5286;
  float _5291;
  float _5306;
  float _5316;
  float _5319;
  float _5321;
  float _5337;
  float _5338;
  float _5339;
  float _5345;
  float2 _5354;
  float2 _5357;
  float2 _5360;
  float _5369;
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
  float _5396;
  float _5397;
  float _5398;
  float _5399;
  float _5400;
  float _5401;
  float _5409;
  float _5410;
  float _5411;
  float _5412;
  float _5414;
  float _5415;
  float _5416;
  float _5417;
  float _5418;
  float _5419;
  float _5423;
  float _5424;
  float _5434;
  float _5457;
  float _5461;
  float _5465;
  float _5483;
  float _5490;
  float _5491;
  float _5492;
  float _5496;
  float _5503;
  float _5510;
  float _5518;
  float _5539;
  float _5571;
  float _5581;
  float _5605;
  float _5606;
  float _5607;
  float _5609;
  float _5611;
  float _5613;
  float _5634;
  float _5636;
  float _5643;
  float _5646;
  float _5647;
  float _5649;
  float4 _5657;
  float _5661;
  float _5662;
  float _5663;
  float _5665;
  float _5669;
  float _5670;
  float _5671;
  float _5673;
  float _5674;
  float _5675;
  float _5676;
  float _5688;
  float _5689;
  float _5692;
  float _5693;
  float _5707;
  float _5709;
  float _5711;
  float _5712;
  float _5714;
  float _5730;
  float _5737;
  float _5742;
  float _5771;
  float _5772;
  float _5773;
  uint _5776;
  bool _5791;
  float _5843;
  float _5856;
  float _5860;
  float _5861;
  float _5862;
  float _5865;
  half _5879;
  float _5880;
  float _5881;
  float _5882;
  float _5890;
  float _5896;
  float _5903;
  float _5904;
  float _5905;
  float _5906;
  float _5907;
  float _5908;
  float2 _5920;
  float _5929;
  float _5930;
  float _5931;
  float _5933;
  float _5940;
  float _5941;
  float _5942;
  float _5959;
  float _5960;
  float _5961;
  float _5962;
  float _5973;
  half _5983;
  half _5984;
  half _5985;
  float _5995;
  float _6003;
  float _6042;
  float _6043;
  float _6044;
  float _6048;
  float _6049;
  float _6050;
  float _6079;
  float _6080;
  float _6081;
  float _6082;
  float _6095;
  float _6096;
  float _6097;
  float _6115;
  float _6116;
  float _6117;
  float _6119;
  float _6120;
  float _6121;
  float _6122;
  float _6123;
  float _6124;
  float _6128;
  float _6129;
  float _6130;
  float _6134;
  float _6135;
  float _6136;
  bool _6149;
  float _6151;
  float _6164;
  float _6165;
  float _6166;
  float _6167;
  float _6168;
  float _6169;
  float _6173;
  float _6174;
  float _6175;
  float _6179;
  float _6180;
  float _6181;
  float _6214;
  float _6221;
  float _6222;
  float _6223;
  float _6229;
  float _6233;
  float _6234;
  float _6235;
  float _6236;
  float _6237;
  float _6238;
  float _6247;
  float _6248;
  float _6249;
  float _6251;
  int _6255;
  int _6256;
  float _6276;
  float _6277;
  float _6289;
  float3 _6294;
  float _6301;
  float _6302;
  float _6303;
  float _6365;
  float _6369;
  float _6383;
  float _6384;
  float _6385;
  float _6390;
  float _6391;
  float _6392;
  float _6408;
  float _6409;
  float _6413;
  int _59[4];
  _73 = (int)(SV_GroupID.x) & 15;
  _74 = (uint)((uint)(_73)) >> 2;
  _82 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _59[0] = _82.x;
  _59[1] = _82.y;
  _59[2] = _82.z;
  _59[3] = _82.w;
  _92 = _59[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _96 = select((((int)(SV_GroupID.x) & 16) == 0), _92, ((uint)((uint)(_92)) >> 16));
  _102 = (uint)((uint)((uint)((int)((int)(_73) - (int)((int)(_74) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_96)) << 5)) & 8160));
  _104 = (uint)((uint)((uint)((int)(_74) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_96)) >> 3) & 8160));
  _105 = (float)((uint)((uint)(_102)));
  _106 = (float)((uint)((uint)(_104)));
  _107 = _105 + 0.5f;
  _108 = _106 + 0.5f;
  _112 = _107 * _bufferSizeAndInvSize.z;
  _113 = _108 * _bufferSizeAndInvSize.w;
  _115 = __3__36__0__0__g_depth.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_depth_load]
  _118 = __3__36__0__0__g_stencil.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _120 = _118.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _123 = max(1e-07f, _115.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _124 = _nearFarProj.x / _123;
  _129 = ((_115.x < 1e-07f) || (_115.x == 1.0f)) || (_120 == 10);
  _130 = (float)((bool)(_129));
  _131 = QuadReadLaneAt(_130, 0);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_130, 1);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_130, 2);
  _136 = !(_135 == 0.0f);
  _137 = QuadReadLaneAt(_130, 3);
  _138 = !(_137 == 0.0f);
  if (!(((_132 && _134) && _136) && _138)) {
    _145 = ((_132 || _134) || _136) || _138;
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
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_293 * 0.3395996h)) + ((half)(_292 * 0.61328125h)))) + ((half)(_294 * 0.04736328h))));
    // [sem: expr_sat]
    _311 = saturate((half)(((half)(((half)(_293 * 0.9165039h)) + ((half)(_292 * 0.07019043h)))) + ((half)(_294 * 0.013450623h))));
    // [sem: expr_sat]
    _312 = saturate((half)(((half)(((half)(_293 * 0.109558105h)) + ((half)(_292 * 0.020614624h)))) + ((half)(_294 * 0.8696289h))));
    if ((uint)((int)(_120) + (int)(-65)) < (uint)2) {
      _512 = _175;
      _513 = _207;
      _514 = _208;
      _515 = _209;
      _523 = _512;
      _524 = _513;
      _525 = _514;
      _526 = _515;
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
      _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))) >> 1);
      _529 = _112;
      _530 = _113;
    } else {
      _317 = (_120 == 29);
      _319 = select(((_120 == 24) || _317), 0.0f, _175);
      if (_317) {
        _337 = (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((int)(_104)))) + ((float)((int)(_102))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _345 = (uint)((uint)((((int)((uint)((uint)((uint)(_337)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_337)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_337)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
        _499 = (int)(min(max(((((saturate(1.0f - (_124 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_470)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.x * 0.5f) + -2.0f)));
        _500 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.y * 0.5f) + -2.0f)));
        _523 = _319;
        _524 = _286;
        _525 = _287;
        _526 = _288;
        _527 = _499;
        _528 = _500;
        _529 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((int)(_499))) + 0.5f));
        _530 = ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((int)(_500))) + 0.5f));
      } else {
        _512 = _319;
        _513 = _286;
        _514 = _287;
        _515 = _288;
        _523 = _512;
        _524 = _513;
        _525 = _514;
        _526 = _515;
        _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
        _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))) >> 1);
        _529 = _112;
        _530 = _113;
      }
    }
    _533 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_529, _530));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _538 = (uint)((uint)(_533.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _542 = (uint)((uint)(_533.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _546 = (uint)((uint)(_533.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _550 = (uint)((uint)(_533.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _560 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_533.w & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _561 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_533.z & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _562 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_533.x & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _563 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_533.y & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _577 = (max(0.0f, (_124 + -1.0f)) * 0.05f) * _temporalReprojectionParams.y;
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
    if ((uint)_120 > (uint)11) {
      if (!((_120 == 40) || (((uint)_120 < (uint)21) || (_120 == 107)))) {
        _641 = false;
        _642 = (_120 == 29);
      } else {
        _641 = true;
        _642 = true;
      }
    } else {
      if (!(_210 == 6)) {
        _641 = false;
        _642 = (_120 == 29);
      } else {
        _641 = true;
        _642 = true;
      }
    }
    _644 = _124 * _124;
    _649 = (_644 * 0.2f) + 1.0f;
    _651 = select(_642, -7.213475f, -72.13475f) * (1.0f / ((select(_642, 0.05f, 0.01f) * _644) + 1.0f));
    _678 = (_210 == 66) || (_120 == 53);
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
    _832 = ((select(((_560 > 1e+06f) || (_586 > _649)), 0.0f, exp2(_651 * _586)) * ((float)((bool)(!(_678 ^ (((_538 & 126) == 66) || (_590 == 53))))))) * _821) * _829;
    _835 = ((select(((_561 > 1e+06f) || (_587 > _649)), 0.0f, exp2(_651 * _587)) * ((float)((bool)(!(_678 ^ (((_542 & 126) == 66) || (_591 == 53))))))) * _822) * _829;
    _838 = ((select(((_562 > 1e+06f) || (_588 > _649)), 0.0f, exp2(_651 * _588)) * ((float)((bool)(!(_678 ^ (((_546 & 126) == 66) || (_592 == 53))))))) * _823) * _829;
    _841 = ((select(((_563 > 1e+06f) || (_589 > _649)), 0.0f, exp2(_651 * _589)) * ((float)((bool)(!(_678 ^ (((_550 & 126) == 66) || (_593 == 53))))))) * _824) * _829;
    if (_807) {
      _872 = abs(((((float)((int)(_102))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
      _873 = abs(((((float)((int)(_104))) * 0.5f) + -0.25f) - ((float)((int)(_528))));
    } else {
      _872 = (((float)((uint)((uint)((uint)((uint)(_102)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(_frameNumber.x & 1))))) * 0.5f);
      _873 = (((float)((uint)((uint)((uint)((uint)(_104)) - (uint)((uint)((uint)(_528)) << 1)) - (uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) * 0.5f);
    }
    _874 = saturate(_872);  // [sem: _872_sat]
    _875 = saturate(_873);  // [sem: _873_sat]
    _876 = 1.0f - _874;
    _877 = 1.0f - _875;
    _878 = _877 * _876;
    _879 = _877 * _874;
    _880 = _876 * _875;
    _881 = _875 * _874;
    _890 = (_120 != 29) && ((_841 == 0.0f) && ((_838 == 0.0f) && ((_832 == 0.0f) && (_835 == 0.0f))));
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
    _924 = (float)((bool)(((((_593 == 40) || ((_593 == 6) || ((_593 == 107) || ((uint)((int)(_593) + (int)(-12)) < (uint)9)))) || (((_592 == 40) || ((_592 == 6) || ((_592 == 107) || ((uint)((int)(_592) + (int)(-12)) < (uint)9)))) || (((_590 == 40) || ((_590 == 6) || ((_590 == 107) || ((uint)((int)(_590) + (int)(-12)) < (uint)9)))) || ((_591 == 40) || ((_591 == 6) || ((_591 == 107) || ((uint)((int)(_591) + (int)(-12)) < (uint)9))))))) || _641) && (_911 < 0.0001f)));
    _933 = ((_878 - _917) * _924) + _917;
    _934 = ((_879 - _918) * _924) + _918;
    _935 = ((_880 - _919) * _924) + _919;
    _936 = ((_881 - _920) * _924) + _920;
    half4 _938 = __3__36__0__0__g_diffuseResult.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _948 = (uint)((uint)(_527)) + (uint)(1);
    half4 _949 = __3__36__0__0__g_diffuseResult.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _962 = (uint)((uint)(_528)) + (uint)(1);
    half4 _963 = __3__36__0__0__g_diffuseResult.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    half4 _976 = __3__36__0__0__g_diffuseResult.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _986 = (((float(_949.x) * _934) + (float(_938.x) * _933)) + (float(_963.x) * _935)) + (float(_976.x) * _936);
    _987 = (((float(_949.y) * _934) + (float(_938.y) * _933)) + (float(_963.y) * _935)) + (float(_976.y) * _936);
    _988 = (((float(_949.z) * _934) + (float(_938.z) * _933)) + (float(_963.z) * _935)) + (float(_976.z) * _936);
    _990 = __3__36__0__0__g_specularResult.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _997 = __3__36__0__0__g_specularResult.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1007 = __3__36__0__0__g_specularResult.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1017 = __3__36__0__0__g_specularResult.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1034 = ((uint)((int)(_120) + (int)(-27)) < (uint)2) || ((_120 == 26) || (((uint)((int)(_120) + (int)(-105)) < (uint)2) || _189));
    _1036 = (_112 * 2.0f) + -1.0f;
    _1038 = 1.0f - (_113 * 2.0f);
    _1074 = mad((_invViewProjRelative[3].z), _123, mad((_invViewProjRelative[3].y), _1038, ((_invViewProjRelative[3].x) * _1036))) + (_invViewProjRelative[3].w);
    _1075 = (mad((_invViewProjRelative[0].z), _123, mad((_invViewProjRelative[0].y), _1038, ((_invViewProjRelative[0].x) * _1036))) + (_invViewProjRelative[0].w)) / _1074;
    _1076 = (mad((_invViewProjRelative[1].z), _123, mad((_invViewProjRelative[1].y), _1038, ((_invViewProjRelative[1].x) * _1036))) + (_invViewProjRelative[1].w)) / _1074;
    _1077 = (mad((_invViewProjRelative[2].z), _123, mad((_invViewProjRelative[2].y), _1038, ((_invViewProjRelative[2].x) * _1036))) + (_invViewProjRelative[2].w)) / _1074;
    _1079 = rsqrt(dot(float3(_1075, _1076, _1077), float3(_1075, _1076, _1077)));  // [sem: invLength]
    _1080 = _1079 * _1075;
    _1081 = _1079 * _1076;
    _1082 = _1079 * _1077;
    _1083 = (_120 == 33);
    _1085 = (_120 == 54);
    _1089 = (_120 == 55);
    if (((_210 == 64) || (_1085 || (_1083 || _678))) || (_1089 || _1034)) {
      _1094 = __3__36__0__0__g_character.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_character_load]
      _1100 = _1094.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = _1094.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = _1094.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = _1094.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_1083) {
      if (_1085) {
        if ((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 112) == 0) {
          _1146 = 52;
          _1147 = _523;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
        } else {
          _1122 = (uint)((_1102 * 255.0f) + 0.5f);
          _1124 = ((uint)((uint)(_1122)) >> 4) & 7;
          if (!(_1124 == 0)) {
            _1131 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1124) + (int)(1)))];
            _1137 = min((1.0f - _1131.y), _1131.x);
            _1138 = (((float)((uint)((uint)(_1122 & 15)))) * 0.06666667f);
            _1139 = _1131.y;
            _1140 = _1131.x;
          } else {
            _1137 = 0.0f;
            _1138 = 0.0f;
            _1139 = 0.0f;
            _1140 = 0.0f;
          }
          _1146 = _120;
          _1147 = (half)(half(_effectiveMetallicForVelvet * _1140));
          _1148 = _1137;
          _1149 = _1138;
          _1150 = _1139;
          _1151 = _1140;
        }
      } else {
        if (_1089) {
          if ((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0) {
            _1146 = 52;
            _1147 = _523;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
          } else {
            _1146 = 55;
            _1147 = _523;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
          }
        } else {
          _1146 = _120;
          _1147 = _523;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
        }
      }
    } else {
      _1122 = (uint)((_1102 * 255.0f) + 0.5f);
      _1124 = ((uint)((uint)(_1122)) >> 4) & 7;
      if (!(_1124 == 0)) {
        _1131 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1124) + (int)(1)))];
        _1137 = min((1.0f - _1131.y), _1131.x);
        _1138 = (((float)((uint)((uint)(_1122 & 15)))) * 0.06666667f);
        _1139 = _1131.y;
        _1140 = _1131.x;
      } else {
        _1137 = 0.0f;
        _1138 = 0.0f;
        _1139 = 0.0f;
        _1140 = 0.0f;
      }
      _1146 = _120;
      _1147 = (half)(half(_effectiveMetallicForVelvet * _1140));
      _1148 = _1137;
      _1149 = _1138;
      _1150 = _1139;
      _1151 = _1140;
    }
    _1153 = ((_1146 & 126) == 66);
    _1154 = (_1146 == 53);
    _1155 = _1154 || _1153;
    if (_1155) {
      _1161 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
      _1164 = float(_1147);
      if (_1154 || (_1146 == 67)) {
        if (!(_1164 > (frac(frac(dot(float2(((_1161 * 32.665f) + _105), ((_1161 * 11.815f) + _106)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1154) {
            _1189 = 1.0f;
            _1192 = (_1100 * 2.0f) + -1.0f;
            _1193 = (_1101 * 2.0f) + -1.0f;
            _1195 = 1.0f - abs(_1192);
            _1196 = abs(_1193);
            _1197 = _1195 - _1196;
            if (!(_1197 >= 0.0f)) {
              _1208 = ((1.0f - _1196) * select((_1192 >= 0.0f), 1.0f, -1.0f));
              _1209 = (_1195 * select((_1193 >= 0.0f), 1.0f, -1.0f));
            } else {
              _1208 = _1192;
              _1209 = _1193;
            }
            _1211 = rsqrt(dot(float3(_1208, _1209, _1197), float3(_1208, _1209, _1197)));  // [sem: invLength]
            _1222 = _1189;
            _1223 = (_1211 * _1208);
            _1224 = (_1211 * _1209);
            _1225 = (_1211 * _1197);
            _1226 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1238 = (half)(saturate((half)(_280 + 0.15002441h)));
              } else {
                _1238 = _280;
              }
            } else {
              _1238 = _280;
            }
            _1239 = float(_1238);
            _1240 = float(_310);
            _1241 = float(_311);
            _1242 = float(_312);
            _1243 = -0.0f - _1080;
            _1244 = -0.0f - _1081;
            _1245 = -0.0f - _1082;
            _1260 = (((asfloat(_globalLightParams.z) * _1239) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
            _1261 = dot(float3(_1223, _1224, _1225), float3(_1243, _1244, _1245));
            _1265 = _1243 - (_1261 * _1223);
            _1266 = _1244 - (_1261 * _1224);
            _1267 = _1245 - (_1261 * _1225);
            _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
            _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
            _1280 = _1239 * _1239;
            _1284 = saturate(_variableRateShadingParams.z * _1280);  // [sem: expr_sat]
            _1287 = saturate(_variableRateShadingParams.w * _1280);  // [sem: expr_sat]
            _1288 = log2(_1240);
            _1289 = log2(_1241);
            _1290 = log2(_1242);
            _1294 = _1261 * 2.0f;
            _1295 = _1294 - _1260;
            _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
            _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
            _1312 = _1311 * _1311;
            _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
            _1317 = _1306 * 0.6451613f;
            _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
            _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
            _1337 = _1294 - (_debugNormal.y * _1260);
            _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
            _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
            _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
            _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
            _1400 = min(0.99f, _1389.x);
            _1401 = min(0.99f, _1392.x);
            _1402 = min(0.99f, _1395.x);
            _1403 = min(0.99f, _1389.y);
            _1404 = min(0.99f, _1392.y);
            _1405 = min(0.99f, _1395.y);
            _1406 = _1400 * _1400;
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1403 * _1403;
            _1410 = _1404 * _1404;
            _1411 = _1405 * _1405;
            _1412 = _1409 * _1403;
            _1413 = _1410 * _1404;
            _1414 = _1411 * _1405;
            _1415 = 1.0f - _1406;
            _1416 = 1.0f - _1407;
            _1417 = 1.0f - _1408;
            _1427 = _1415 * _1415;
            _1428 = _1416 * _1416;
            _1429 = _1417 * _1417;
            _1430 = _1427 * _1415;
            _1431 = _1428 * _1416;
            _1432 = _1429 * _1417;
            _1440 = min(max(_1239, 0.18f), 0.6f);
            _1441 = _1440 * _1440;
            _1442 = _1441 * 0.25f;
            _1443 = _1441 * 4.0f;
            _1445 = (_1401 + _1400) + _1402;
            _1446 = _1400 / _1445;
            _1447 = _1401 / _1445;
            _1448 = _1402 / _1445;
            _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
            _1450 = _1449 * _1449;
            _1451 = asin(min(max(_1261, -1.0f), 1.0f));
            _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
            _1462 = _1452 * _1452;
            _1485 = (_1404 + _1403) + _1405;
            _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
            _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
            _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
            _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
            _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
            _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
            _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
            _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
            _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
            _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
            _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
            _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
            _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
            if (!(_1146 == 67)) {
              _1579 = max(0.1f, _1222);
            } else {
              _1579 = 1.0f;
            }
            _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
            _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
            _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
            _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1645 = _1222;
            _1646 = _1226;
            _1647 = _1223;
            _1648 = _1224;
            _1649 = _1225;
            _1650 = _1146;
            _1651 = (min(30000.0f, (_exposure4.x * (((((_1600.x * _934) + (_1593.x * _933)) + (_1610.x * _935)) + (_1620.x * _936)) / _1589))) + _986);
            _1652 = (min(30000.0f, (_exposure4.x * (((((_1600.y * _934) + (_1593.y * _933)) + (_1610.y * _935)) + (_1620.y * _936)) / _1590))) + _987);
            _1653 = (min(30000.0f, (_exposure4.x * (((((_1600.z * _934) + (_1593.z * _933)) + (_1610.z * _935)) + (_1620.z * _936)) / _1591))) + _988);
            _1654 = _1589;
            _1655 = _1590;
            _1656 = _1591;
          } else {
            if (_1153) {
              _1216 = _1164;
              _1217 = ((_1100 * 2.0f) + -1.0f);
              _1218 = ((_1101 * 2.0f) + -1.0f);
              _1219 = ((_1102 * 2.0f) + -1.0f);
              _1220 = 0.0h;
              _1222 = _1216;
              _1223 = _1217;
              _1224 = _1218;
              _1225 = _1219;
              _1226 = _1220;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1238 = (half)(saturate((half)(_280 + 0.15002441h)));
                } else {
                  _1238 = _280;
                }
              } else {
                _1238 = _280;
              }
              _1239 = float(_1238);
              _1240 = float(_310);
              _1241 = float(_311);
              _1242 = float(_312);
              _1243 = -0.0f - _1080;
              _1244 = -0.0f - _1081;
              _1245 = -0.0f - _1082;
              _1260 = _bevelParams.y;
              _1261 = dot(float3(_1223, _1224, _1225), float3(_1243, _1244, _1245));
              _1265 = _1243 - (_1261 * _1223);
              _1266 = _1244 - (_1261 * _1224);
              _1267 = _1245 - (_1261 * _1225);
              _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
              _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
              _1280 = _1239 * _1239;
              _1284 = saturate(_variableRateShadingParams.z * _1280);  // [sem: expr_sat]
              _1287 = saturate(_variableRateShadingParams.w * _1280);  // [sem: expr_sat]
              _1288 = log2(_1240);
              _1289 = log2(_1241);
              _1290 = log2(_1242);
              _1294 = _1261 * 2.0f;
              _1295 = _1294 - _1260;
              _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
              _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
              _1312 = _1311 * _1311;
              _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
              _1317 = _1306 * 0.6451613f;
              _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
              _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
              _1337 = _1294 - (_debugNormal.y * _1260);
              _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
              _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
              _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
              _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
              _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
              _1400 = min(0.99f, _1389.x);
              _1401 = min(0.99f, _1392.x);
              _1402 = min(0.99f, _1395.x);
              _1403 = min(0.99f, _1389.y);
              _1404 = min(0.99f, _1392.y);
              _1405 = min(0.99f, _1395.y);
              _1406 = _1400 * _1400;
              _1407 = _1401 * _1401;
              _1408 = _1402 * _1402;
              _1409 = _1403 * _1403;
              _1410 = _1404 * _1404;
              _1411 = _1405 * _1405;
              _1412 = _1409 * _1403;
              _1413 = _1410 * _1404;
              _1414 = _1411 * _1405;
              _1415 = 1.0f - _1406;
              _1416 = 1.0f - _1407;
              _1417 = 1.0f - _1408;
              _1427 = _1415 * _1415;
              _1428 = _1416 * _1416;
              _1429 = _1417 * _1417;
              _1430 = _1427 * _1415;
              _1431 = _1428 * _1416;
              _1432 = _1429 * _1417;
              _1440 = min(max(_1239, 0.18f), 0.6f);
              _1441 = _1440 * _1440;
              _1442 = _1441 * 0.25f;
              _1443 = _1441 * 4.0f;
              _1445 = (_1401 + _1400) + _1402;
              _1446 = _1400 / _1445;
              _1447 = _1401 / _1445;
              _1448 = _1402 / _1445;
              _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
              _1450 = _1449 * _1449;
              _1451 = asin(min(max(_1261, -1.0f), 1.0f));
              _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
              _1462 = _1452 * _1452;
              _1485 = (_1404 + _1403) + _1405;
              _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
              _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
              _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
              _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
              _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
              _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
              _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
              _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
              _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
              _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
              _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
              _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
              _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
              if (!(_1146 == 67)) {
                _1579 = max(0.1f, _1222);
              } else {
                _1579 = 1.0f;
              }
              _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
              _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
              _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
              _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1645 = _1222;
              _1646 = _1226;
              _1647 = _1223;
              _1648 = _1224;
              _1649 = _1225;
              _1650 = _1146;
              _1651 = (min(30000.0f, (_exposure4.x * (((((_1600.x * _934) + (_1593.x * _933)) + (_1610.x * _935)) + (_1620.x * _936)) / _1589))) + _986);
              _1652 = (min(30000.0f, (_exposure4.x * (((((_1600.y * _934) + (_1593.y * _933)) + (_1610.y * _935)) + (_1620.y * _936)) / _1590))) + _987);
              _1653 = (min(30000.0f, (_exposure4.x * (((((_1600.z * _934) + (_1593.z * _933)) + (_1610.z * _935)) + (_1620.z * _936)) / _1591))) + _988);
              _1654 = _1589;
              _1655 = _1590;
              _1656 = _1591;
            } else {
              _1179 = _1164;
              _1180 = 0.0h;
              _1216 = _1179;
              _1217 = _734;
              _1218 = _735;
              _1219 = _736;
              _1220 = _1180;
              _1222 = _1216;
              _1223 = _1217;
              _1224 = _1218;
              _1225 = _1219;
              _1226 = _1220;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1238 = (half)(saturate((half)(_280 + 0.15002441h)));
                } else {
                  _1238 = _280;
                }
              } else {
                _1238 = _280;
              }
              _1239 = float(_1238);
              _1240 = float(_310);
              _1241 = float(_311);
              _1242 = float(_312);
              _1243 = -0.0f - _1080;
              _1244 = -0.0f - _1081;
              _1245 = -0.0f - _1082;
              _1260 = _bevelParams.y;
              _1261 = dot(float3(_1223, _1224, _1225), float3(_1243, _1244, _1245));
              _1265 = _1243 - (_1261 * _1223);
              _1266 = _1244 - (_1261 * _1224);
              _1267 = _1245 - (_1261 * _1225);
              _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
              _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
              _1280 = _1239 * _1239;
              _1284 = saturate(_variableRateShadingParams.z * _1280);  // [sem: expr_sat]
              _1287 = saturate(_variableRateShadingParams.w * _1280);  // [sem: expr_sat]
              _1288 = log2(_1240);
              _1289 = log2(_1241);
              _1290 = log2(_1242);
              _1294 = _1261 * 2.0f;
              _1295 = _1294 - _1260;
              _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
              _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
              _1312 = _1311 * _1311;
              _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
              _1317 = _1306 * 0.6451613f;
              _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
              _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
              _1337 = _1294 - (_debugNormal.y * _1260);
              _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
              _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
              _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
              _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
              _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
              _1400 = min(0.99f, _1389.x);
              _1401 = min(0.99f, _1392.x);
              _1402 = min(0.99f, _1395.x);
              _1403 = min(0.99f, _1389.y);
              _1404 = min(0.99f, _1392.y);
              _1405 = min(0.99f, _1395.y);
              _1406 = _1400 * _1400;
              _1407 = _1401 * _1401;
              _1408 = _1402 * _1402;
              _1409 = _1403 * _1403;
              _1410 = _1404 * _1404;
              _1411 = _1405 * _1405;
              _1412 = _1409 * _1403;
              _1413 = _1410 * _1404;
              _1414 = _1411 * _1405;
              _1415 = 1.0f - _1406;
              _1416 = 1.0f - _1407;
              _1417 = 1.0f - _1408;
              _1427 = _1415 * _1415;
              _1428 = _1416 * _1416;
              _1429 = _1417 * _1417;
              _1430 = _1427 * _1415;
              _1431 = _1428 * _1416;
              _1432 = _1429 * _1417;
              _1440 = min(max(_1239, 0.18f), 0.6f);
              _1441 = _1440 * _1440;
              _1442 = _1441 * 0.25f;
              _1443 = _1441 * 4.0f;
              _1445 = (_1401 + _1400) + _1402;
              _1446 = _1400 / _1445;
              _1447 = _1401 / _1445;
              _1448 = _1402 / _1445;
              _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
              _1450 = _1449 * _1449;
              _1451 = asin(min(max(_1261, -1.0f), 1.0f));
              _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
              _1462 = _1452 * _1452;
              _1485 = (_1404 + _1403) + _1405;
              _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
              _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
              _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
              _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
              _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
              _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
              _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
              _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
              _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
              _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
              _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
              _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
              _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
              if (!(_1146 == 67)) {
                _1579 = max(0.1f, _1222);
              } else {
                _1579 = 1.0f;
              }
              _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
              _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
              _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
              _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
              _1645 = _1222;
              _1646 = _1226;
              _1647 = _1223;
              _1648 = _1224;
              _1649 = _1225;
              _1650 = _1146;
              _1651 = (min(30000.0f, (_exposure4.x * (((((_1600.x * _934) + (_1593.x * _933)) + (_1610.x * _935)) + (_1620.x * _936)) / _1589))) + _986);
              _1652 = (min(30000.0f, (_exposure4.x * (((((_1600.y * _934) + (_1593.y * _933)) + (_1610.y * _935)) + (_1620.y * _936)) / _1590))) + _987);
              _1653 = (min(30000.0f, (_exposure4.x * (((((_1600.z * _934) + (_1593.z * _933)) + (_1610.z * _935)) + (_1620.z * _936)) / _1591))) + _988);
              _1654 = _1589;
              _1655 = _1590;
              _1656 = _1591;
            }
          }
        } else {
          _1645 = _1164;
          _1646 = 0.0h;
          _1647 = _734;
          _1648 = _735;
          _1649 = _736;
          _1650 = 52;
          _1651 = _986;
          _1652 = _987;
          _1653 = _988;
          _1654 = 0.0f;
          _1655 = 0.0f;
          _1656 = 0.0f;
        }
      } else {
        if (_1153) {
          _1216 = _1164;
          _1217 = ((_1100 * 2.0f) + -1.0f);
          _1218 = ((_1101 * 2.0f) + -1.0f);
          _1219 = ((_1102 * 2.0f) + -1.0f);
          _1220 = 0.0h;
          _1222 = _1216;
          _1223 = _1217;
          _1224 = _1218;
          _1225 = _1219;
          _1226 = _1220;
          if (!(_renderParams.z > 0.0f)) {
            if (!(_renderParams2.y > 0.0f)) {
              _1238 = (half)(saturate((half)(_280 + 0.15002441h)));
            } else {
              _1238 = _280;
            }
          } else {
            _1238 = _280;
          }
          _1239 = float(_1238);
          _1240 = float(_310);
          _1241 = float(_311);
          _1242 = float(_312);
          _1243 = -0.0f - _1080;
          _1244 = -0.0f - _1081;
          _1245 = -0.0f - _1082;
          if (_1154) {
            _1260 = (((asfloat(_globalLightParams.z) * _1239) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
          } else {
            _1260 = _bevelParams.y;
          }
          _1261 = dot(float3(_1223, _1224, _1225), float3(_1243, _1244, _1245));
          _1265 = _1243 - (_1261 * _1223);
          _1266 = _1244 - (_1261 * _1224);
          _1267 = _1245 - (_1261 * _1225);
          _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
          _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
          _1280 = _1239 * _1239;
          _1284 = saturate(_variableRateShadingParams.z * _1280);  // [sem: expr_sat]
          _1287 = saturate(_variableRateShadingParams.w * _1280);  // [sem: expr_sat]
          _1288 = log2(_1240);
          _1289 = log2(_1241);
          _1290 = log2(_1242);
          _1294 = _1261 * 2.0f;
          _1295 = _1294 - _1260;
          _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
          _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
          _1312 = _1311 * _1311;
          _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
          _1317 = _1306 * 0.6451613f;
          _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
          _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
          _1337 = _1294 - (_debugNormal.y * _1260);
          _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
          _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
          _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
          _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
          _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
          _1400 = min(0.99f, _1389.x);
          _1401 = min(0.99f, _1392.x);
          _1402 = min(0.99f, _1395.x);
          _1403 = min(0.99f, _1389.y);
          _1404 = min(0.99f, _1392.y);
          _1405 = min(0.99f, _1395.y);
          _1406 = _1400 * _1400;
          _1407 = _1401 * _1401;
          _1408 = _1402 * _1402;
          _1409 = _1403 * _1403;
          _1410 = _1404 * _1404;
          _1411 = _1405 * _1405;
          _1412 = _1409 * _1403;
          _1413 = _1410 * _1404;
          _1414 = _1411 * _1405;
          _1415 = 1.0f - _1406;
          _1416 = 1.0f - _1407;
          _1417 = 1.0f - _1408;
          _1427 = _1415 * _1415;
          _1428 = _1416 * _1416;
          _1429 = _1417 * _1417;
          _1430 = _1427 * _1415;
          _1431 = _1428 * _1416;
          _1432 = _1429 * _1417;
          _1440 = min(max(_1239, 0.18f), 0.6f);
          _1441 = _1440 * _1440;
          _1442 = _1441 * 0.25f;
          _1443 = _1441 * 4.0f;
          _1445 = (_1401 + _1400) + _1402;
          _1446 = _1400 / _1445;
          _1447 = _1401 / _1445;
          _1448 = _1402 / _1445;
          _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
          _1450 = _1449 * _1449;
          _1451 = asin(min(max(_1261, -1.0f), 1.0f));
          _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
          _1462 = _1452 * _1452;
          _1485 = (_1404 + _1403) + _1405;
          _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
          _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
          _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
          _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
          _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
          _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
          _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
          _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
          _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
          _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
          _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
          _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
          _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
          if (!(_1146 == 67)) {
            _1579 = max(0.1f, _1222);
          } else {
            _1579 = 1.0f;
          }
          _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
          _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
          _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
          _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
          _1645 = _1222;
          _1646 = _1226;
          _1647 = _1223;
          _1648 = _1224;
          _1649 = _1225;
          _1650 = _1146;
          _1651 = (min(30000.0f, (_exposure4.x * (((((_1600.x * _934) + (_1593.x * _933)) + (_1610.x * _935)) + (_1620.x * _936)) / _1589))) + _986);
          _1652 = (min(30000.0f, (_exposure4.x * (((((_1600.y * _934) + (_1593.y * _933)) + (_1610.y * _935)) + (_1620.y * _936)) / _1590))) + _987);
          _1653 = (min(30000.0f, (_exposure4.x * (((((_1600.z * _934) + (_1593.z * _933)) + (_1610.z * _935)) + (_1620.z * _936)) / _1591))) + _988);
          _1654 = _1589;
          _1655 = _1590;
          _1656 = _1591;
        } else {
          _1179 = _1164;
          _1180 = 0.0h;
          if (_1154) {
            _1189 = _1179;
            _1192 = (_1100 * 2.0f) + -1.0f;
            _1193 = (_1101 * 2.0f) + -1.0f;
            _1195 = 1.0f - abs(_1192);
            _1196 = abs(_1193);
            _1197 = _1195 - _1196;
            if (!(_1197 >= 0.0f)) {
              _1208 = ((1.0f - _1196) * select((_1192 >= 0.0f), 1.0f, -1.0f));
              _1209 = (_1195 * select((_1193 >= 0.0f), 1.0f, -1.0f));
            } else {
              _1208 = _1192;
              _1209 = _1193;
            }
            _1211 = rsqrt(dot(float3(_1208, _1209, _1197), float3(_1208, _1209, _1197)));  // [sem: invLength]
            _1222 = _1189;
            _1223 = (_1211 * _1208);
            _1224 = (_1211 * _1209);
            _1225 = (_1211 * _1197);
            _1226 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1238 = (half)(saturate((half)(_280 + 0.15002441h)));
              } else {
                _1238 = _280;
              }
            } else {
              _1238 = _280;
            }
            _1239 = float(_1238);
            _1240 = float(_310);
            _1241 = float(_311);
            _1242 = float(_312);
            _1243 = -0.0f - _1080;
            _1244 = -0.0f - _1081;
            _1245 = -0.0f - _1082;
            _1260 = (((asfloat(_globalLightParams.z) * _1239) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
            _1261 = dot(float3(_1223, _1224, _1225), float3(_1243, _1244, _1245));
            _1265 = _1243 - (_1261 * _1223);
            _1266 = _1244 - (_1261 * _1224);
            _1267 = _1245 - (_1261 * _1225);
            _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
            _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
            _1280 = _1239 * _1239;
            _1284 = saturate(_variableRateShadingParams.z * _1280);  // [sem: expr_sat]
            _1287 = saturate(_variableRateShadingParams.w * _1280);  // [sem: expr_sat]
            _1288 = log2(_1240);
            _1289 = log2(_1241);
            _1290 = log2(_1242);
            _1294 = _1261 * 2.0f;
            _1295 = _1294 - _1260;
            _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
            _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
            _1312 = _1311 * _1311;
            _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
            _1317 = _1306 * 0.6451613f;
            _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
            _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
            _1337 = _1294 - (_debugNormal.y * _1260);
            _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
            _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
            _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
            _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
            _1400 = min(0.99f, _1389.x);
            _1401 = min(0.99f, _1392.x);
            _1402 = min(0.99f, _1395.x);
            _1403 = min(0.99f, _1389.y);
            _1404 = min(0.99f, _1392.y);
            _1405 = min(0.99f, _1395.y);
            _1406 = _1400 * _1400;
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1403 * _1403;
            _1410 = _1404 * _1404;
            _1411 = _1405 * _1405;
            _1412 = _1409 * _1403;
            _1413 = _1410 * _1404;
            _1414 = _1411 * _1405;
            _1415 = 1.0f - _1406;
            _1416 = 1.0f - _1407;
            _1417 = 1.0f - _1408;
            _1427 = _1415 * _1415;
            _1428 = _1416 * _1416;
            _1429 = _1417 * _1417;
            _1430 = _1427 * _1415;
            _1431 = _1428 * _1416;
            _1432 = _1429 * _1417;
            _1440 = min(max(_1239, 0.18f), 0.6f);
            _1441 = _1440 * _1440;
            _1442 = _1441 * 0.25f;
            _1443 = _1441 * 4.0f;
            _1445 = (_1401 + _1400) + _1402;
            _1446 = _1400 / _1445;
            _1447 = _1401 / _1445;
            _1448 = _1402 / _1445;
            _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
            _1450 = _1449 * _1449;
            _1451 = asin(min(max(_1261, -1.0f), 1.0f));
            _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
            _1462 = _1452 * _1452;
            _1485 = (_1404 + _1403) + _1405;
            _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
            _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
            _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
            _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
            _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
            _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
            _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
            _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
            _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
            _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
            _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
            _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
            _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
            if (!(_1146 == 67)) {
              _1579 = max(0.1f, _1222);
            } else {
              _1579 = 1.0f;
            }
            _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
            _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
            _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
            _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1645 = _1222;
            _1646 = _1226;
            _1647 = _1223;
            _1648 = _1224;
            _1649 = _1225;
            _1650 = _1146;
            _1651 = (min(30000.0f, (_exposure4.x * (((((_1600.x * _934) + (_1593.x * _933)) + (_1610.x * _935)) + (_1620.x * _936)) / _1589))) + _986);
            _1652 = (min(30000.0f, (_exposure4.x * (((((_1600.y * _934) + (_1593.y * _933)) + (_1610.y * _935)) + (_1620.y * _936)) / _1590))) + _987);
            _1653 = (min(30000.0f, (_exposure4.x * (((((_1600.z * _934) + (_1593.z * _933)) + (_1610.z * _935)) + (_1620.z * _936)) / _1591))) + _988);
            _1654 = _1589;
            _1655 = _1590;
            _1656 = _1591;
          } else {
            _1216 = _1179;
            _1217 = _734;
            _1218 = _735;
            _1219 = _736;
            _1220 = _1180;
            _1222 = _1216;
            _1223 = _1217;
            _1224 = _1218;
            _1225 = _1219;
            _1226 = _1220;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1238 = (half)(saturate((half)(_280 + 0.15002441h)));
              } else {
                _1238 = _280;
              }
            } else {
              _1238 = _280;
            }
            _1239 = float(_1238);
            _1240 = float(_310);
            _1241 = float(_311);
            _1242 = float(_312);
            _1243 = -0.0f - _1080;
            _1244 = -0.0f - _1081;
            _1245 = -0.0f - _1082;
            _1260 = _bevelParams.y;
            _1261 = dot(float3(_1223, _1224, _1225), float3(_1243, _1244, _1245));
            _1265 = _1243 - (_1261 * _1223);
            _1266 = _1244 - (_1261 * _1224);
            _1267 = _1245 - (_1261 * _1225);
            _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
            _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
            _1280 = _1239 * _1239;
            _1284 = saturate(_variableRateShadingParams.z * _1280);  // [sem: expr_sat]
            _1287 = saturate(_variableRateShadingParams.w * _1280);  // [sem: expr_sat]
            _1288 = log2(_1240);
            _1289 = log2(_1241);
            _1290 = log2(_1242);
            _1294 = _1261 * 2.0f;
            _1295 = _1294 - _1260;
            _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
            _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
            _1312 = _1311 * _1311;
            _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
            _1317 = _1306 * 0.6451613f;
            _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
            _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
            _1337 = _1294 - (_debugNormal.y * _1260);
            _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
            _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
            _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
            _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
            _1400 = min(0.99f, _1389.x);
            _1401 = min(0.99f, _1392.x);
            _1402 = min(0.99f, _1395.x);
            _1403 = min(0.99f, _1389.y);
            _1404 = min(0.99f, _1392.y);
            _1405 = min(0.99f, _1395.y);
            _1406 = _1400 * _1400;
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1403 * _1403;
            _1410 = _1404 * _1404;
            _1411 = _1405 * _1405;
            _1412 = _1409 * _1403;
            _1413 = _1410 * _1404;
            _1414 = _1411 * _1405;
            _1415 = 1.0f - _1406;
            _1416 = 1.0f - _1407;
            _1417 = 1.0f - _1408;
            _1427 = _1415 * _1415;
            _1428 = _1416 * _1416;
            _1429 = _1417 * _1417;
            _1430 = _1427 * _1415;
            _1431 = _1428 * _1416;
            _1432 = _1429 * _1417;
            _1440 = min(max(_1239, 0.18f), 0.6f);
            _1441 = _1440 * _1440;
            _1442 = _1441 * 0.25f;
            _1443 = _1441 * 4.0f;
            _1445 = (_1401 + _1400) + _1402;
            _1446 = _1400 / _1445;
            _1447 = _1401 / _1445;
            _1448 = _1402 / _1445;
            _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
            _1450 = _1449 * _1449;
            _1451 = asin(min(max(_1261, -1.0f), 1.0f));
            _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
            _1462 = _1452 * _1452;
            _1485 = (_1404 + _1403) + _1405;
            _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
            _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
            _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
            _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
            _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
            _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
            _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
            _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
            _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
            _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
            _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
            _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
            _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
            if (!(_1146 == 67)) {
              _1579 = max(0.1f, _1222);
            } else {
              _1579 = 1.0f;
            }
            _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
            _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
            _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
            _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
            _1645 = _1222;
            _1646 = _1226;
            _1647 = _1223;
            _1648 = _1224;
            _1649 = _1225;
            _1650 = _1146;
            _1651 = (min(30000.0f, (_exposure4.x * (((((_1600.x * _934) + (_1593.x * _933)) + (_1610.x * _935)) + (_1620.x * _936)) / _1589))) + _986);
            _1652 = (min(30000.0f, (_exposure4.x * (((((_1600.y * _934) + (_1593.y * _933)) + (_1610.y * _935)) + (_1620.y * _936)) / _1590))) + _987);
            _1653 = (min(30000.0f, (_exposure4.x * (((((_1600.z * _934) + (_1593.z * _933)) + (_1610.z * _935)) + (_1620.z * _936)) / _1591))) + _988);
            _1654 = _1589;
            _1655 = _1590;
            _1656 = _1591;
          }
        }
      }
    } else {
      _1179 = 0.0f;
      _1180 = _1147;
      if (_1154) {
        _1189 = _1179;
        _1192 = (_1100 * 2.0f) + -1.0f;
        _1193 = (_1101 * 2.0f) + -1.0f;
        _1195 = 1.0f - abs(_1192);
        _1196 = abs(_1193);
        _1197 = _1195 - _1196;
        if (!(_1197 >= 0.0f)) {
          _1208 = ((1.0f - _1196) * select((_1192 >= 0.0f), 1.0f, -1.0f));
          _1209 = (_1195 * select((_1193 >= 0.0f), 1.0f, -1.0f));
        } else {
          _1208 = _1192;
          _1209 = _1193;
        }
        _1211 = rsqrt(dot(float3(_1208, _1209, _1197), float3(_1208, _1209, _1197)));  // [sem: invLength]
        _1222 = _1189;
        _1223 = (_1211 * _1208);
        _1224 = (_1211 * _1209);
        _1225 = (_1211 * _1197);
        _1226 = 0.0h;
        if (!(_renderParams.z > 0.0f)) {
          if (!(_renderParams2.y > 0.0f)) {
            _1238 = (half)(saturate((half)(_280 + 0.15002441h)));
          } else {
            _1238 = _280;
          }
        } else {
          _1238 = _280;
        }
        _1239 = float(_1238);
        _1240 = float(_310);
        _1241 = float(_311);
        _1242 = float(_312);
        _1243 = -0.0f - _1080;
        _1244 = -0.0f - _1081;
        _1245 = -0.0f - _1082;
        _1260 = (((asfloat(_globalLightParams.z) * _1239) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
        _1261 = dot(float3(_1223, _1224, _1225), float3(_1243, _1244, _1245));
        _1265 = _1243 - (_1261 * _1223);
        _1266 = _1244 - (_1261 * _1224);
        _1267 = _1245 - (_1261 * _1225);
        _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
        _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
        _1280 = _1239 * _1239;
        _1284 = saturate(_variableRateShadingParams.z * _1280);  // [sem: expr_sat]
        _1287 = saturate(_variableRateShadingParams.w * _1280);  // [sem: expr_sat]
        _1288 = log2(_1240);
        _1289 = log2(_1241);
        _1290 = log2(_1242);
        _1294 = _1261 * 2.0f;
        _1295 = _1294 - _1260;
        _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
        _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
        _1312 = _1311 * _1311;
        _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
        _1317 = _1306 * 0.6451613f;
        _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
        _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
        _1337 = _1294 - (_debugNormal.y * _1260);
        _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
        _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
        _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
        _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
        _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
        _1400 = min(0.99f, _1389.x);
        _1401 = min(0.99f, _1392.x);
        _1402 = min(0.99f, _1395.x);
        _1403 = min(0.99f, _1389.y);
        _1404 = min(0.99f, _1392.y);
        _1405 = min(0.99f, _1395.y);
        _1406 = _1400 * _1400;
        _1407 = _1401 * _1401;
        _1408 = _1402 * _1402;
        _1409 = _1403 * _1403;
        _1410 = _1404 * _1404;
        _1411 = _1405 * _1405;
        _1412 = _1409 * _1403;
        _1413 = _1410 * _1404;
        _1414 = _1411 * _1405;
        _1415 = 1.0f - _1406;
        _1416 = 1.0f - _1407;
        _1417 = 1.0f - _1408;
        _1427 = _1415 * _1415;
        _1428 = _1416 * _1416;
        _1429 = _1417 * _1417;
        _1430 = _1427 * _1415;
        _1431 = _1428 * _1416;
        _1432 = _1429 * _1417;
        _1440 = min(max(_1239, 0.18f), 0.6f);
        _1441 = _1440 * _1440;
        _1442 = _1441 * 0.25f;
        _1443 = _1441 * 4.0f;
        _1445 = (_1401 + _1400) + _1402;
        _1446 = _1400 / _1445;
        _1447 = _1401 / _1445;
        _1448 = _1402 / _1445;
        _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
        _1450 = _1449 * _1449;
        _1451 = asin(min(max(_1261, -1.0f), 1.0f));
        _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
        _1462 = _1452 * _1452;
        _1485 = (_1404 + _1403) + _1405;
        _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
        _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
        _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
        _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
        _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
        _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
        _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
        _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
        _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
        _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
        _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
        _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
        _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
        if (!(_1146 == 67)) {
          _1579 = max(0.1f, _1222);
        } else {
          _1579 = 1.0f;
        }
        _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
        _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
        _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
        _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
        _1645 = _1222;
        _1646 = _1226;
        _1647 = _1223;
        _1648 = _1224;
        _1649 = _1225;
        _1650 = _1146;
        _1651 = (min(30000.0f, (_exposure4.x * (((((_1600.x * _934) + (_1593.x * _933)) + (_1610.x * _935)) + (_1620.x * _936)) / _1589))) + _986);
        _1652 = (min(30000.0f, (_exposure4.x * (((((_1600.y * _934) + (_1593.y * _933)) + (_1610.y * _935)) + (_1620.y * _936)) / _1590))) + _987);
        _1653 = (min(30000.0f, (_exposure4.x * (((((_1600.z * _934) + (_1593.z * _933)) + (_1610.z * _935)) + (_1620.z * _936)) / _1591))) + _988);
        _1654 = _1589;
        _1655 = _1590;
        _1656 = _1591;
      } else {
        _1216 = _1179;
        _1217 = _734;
        _1218 = _735;
        _1219 = _736;
        _1220 = _1180;
        _1645 = _1216;
        _1646 = _1220;
        _1647 = _1217;
        _1648 = _1218;
        _1649 = _1219;
        _1650 = _1146;
        _1651 = _986;
        _1652 = _987;
        _1653 = _988;
        _1654 = 0.0f;
        _1655 = 0.0f;
        _1656 = 0.0f;
      }
    }
    _1663 = -0.0f - min(0.0f, (-0.0f - _1651));
    _1664 = -0.0f - min(0.0f, (-0.0f - _1652));
    _1665 = -0.0f - min(0.0f, (-0.0f - _1653));
    half2 _1667 = __3__36__0__0__g_sceneAO.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1674 = __3__36__0__0__g_sceneAO.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1683 = __3__36__0__0__g_sceneAO.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1692 = __3__36__0__0__g_sceneAO.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1699 = (((float(_1674.x) * _934) + (float(_1667.x) * _933)) + (float(_1683.x) * _935)) + (float(_1692.x) * _936);
    if ((uint)_1650 > (uint)11) {
      _1706 = ((uint)_1650 < (uint)19);
      if (!((uint)_1650 < (uint)20)) {
        _1709 = _1706;
        _1712 = _1709;
        _1713 = (_1650 == 107);
      } else {
        _1712 = _1706;
        _1713 = true;
      }
    } else {
      if (!((uint)_1650 > (uint)10)) {
        _1709 = false;
        _1712 = _1709;
        _1713 = (_1650 == 107);
      } else {
        _1712 = false;
        _1713 = true;
      }
    }
    _1718 = (_1650 == 65);
    _1719 = _1718 || (_1712 || ((_1650 == 96) || _1713));
    _1722 = select(_1719, float(_1646), 0.0f);
    _1724 = ((uint)(_1650 & 24) > (uint)23);
    if (_1724) {
      _1726 = (_1650 == 29);
      if (_1726) {
        _1731 = float(saturate(_280));
      } else {
        _1731 = 0.0f;
      }
      _1733 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1742 = select(((_1733 & 128) != 0), 1.0f, 0.0f);
        _1743 = (((float)((uint)((uint)(_1733 & 127)))) * 0.007874016f);
      } else {
        _1742 = 0.0f;
        _1743 = 0.0f;
      }
      _1744 = half(_1743);
      _1748 = (_1744 > 0.99902344h);
      _1753 = _1744;
      _1754 = (half)(select(((_1650 == 24) || _1726), 0.010002136f, _280));
      _1755 = (half)(select(_1748, 1.0f, _310));
      _1756 = (half)(select(_1748, 1.0f, _311));
      _1757 = (half)(select(_1748, 1.0f, _312));
      _1758 = _1742;
      _1759 = _1731;
    } else {
      _1753 = (half)(select(_1719, 0.0f, _1646));
      _1754 = _280;
      _1755 = _310;
      _1756 = _311;
      _1757 = _312;
      _1758 = 0.0f;
      _1759 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1755), float(_1756), float(_1757));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1755 = half(_rndx_fscColor.x);
      _1756 = half(_rndx_fscColor.y);
      _1757 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1760 = _1650 & -2;
    _1761 = (_1760 == 66);
    _1762 = (_1650 == 53);
    _1763 = _1762 || _1761;
    _1764 = -0.0f - _1080;
    _1765 = -0.0f - _1081;
    _1766 = -0.0f - _1082;
    _1767 = dot(float3(_1764, _1765, _1766), float3(_734, _735, _736));
    if (_1763) {
      _1771 = abs(_1767);
    } else {
      _1771 = _1767;
    }
    _1772 = saturate(_1771);  // [sem: _1771_sat]
    _1773 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1774 = (_1773 == 0);
    if (_1774) {
      if ((uint)_120 > (uint)51) {
        if (!(((_118.x & 125) == 105) || ((uint)_120 < (uint)68))) {
          _1794 = (_120 == 98);
        } else {
          _1794 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              _1794 = (_120 == 98);
            } else {
              _1794 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              _1794 = (_120 == 98);
            } else {
              _1794 = true;
            }
          }
        } else {
          _1794 = (_120 == 98);
        }
      }
    } else {
      _1794 = true;
    }
    [branch]
    if (_1724) {
      _1803 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1803 = _115.x;
    }
    _1831 = mad((_projToPrevProj[3].z), _1803, mad((_projToPrevProj[3].y), _1038, ((_projToPrevProj[3].x) * _1036))) + (_projToPrevProj[3].w);
    if (_1794) {
      _1838 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1844 = (_1838.x * 2.0f);
      _1845 = (_1838.y * 2.0f);
    } else {
      _1844 = (((mad((_projToPrevProj[0].z), _1803, mad((_projToPrevProj[0].y), _1038, ((_projToPrevProj[0].x) * _1036))) + (_projToPrevProj[0].w)) / _1831) - _1036);
      _1845 = (((mad((_projToPrevProj[1].z), _1803, mad((_projToPrevProj[1].y), _1038, ((_projToPrevProj[1].x) * _1036))) + (_projToPrevProj[1].w)) / _1831) - _1038);
    }
    _1847 = _nearFarProj.x / max(1e-07f, _1803);
    _1848 = _1844 * 0.5f;
    _1849 = _1845 * 0.5f;
    _1850 = _1848 + _112;
    _1851 = _113 - _1849;
    _1859 = select((((_1850 < 0.0f) || (_1850 > 1.0f)) || ((_1851 < 0.0f) || (_1851 > 1.0f))), 1.0f, 0.0f);
    _1865 = (_bufferSizeAndInvSize.x * _1850) + -0.5f;
    _1866 = (_bufferSizeAndInvSize.y * _1851) + -0.5f;
    _1869 = (int)(floor(_1865));
    _1870 = (int)(floor(_1866));
    _1871 = (float)((int)(_1869));
    _1872 = (float)((int)(_1870));
    _1877 = (_1871 + 0.5f) * _bufferSizeAndInvSize.z;
    _1878 = (_1872 + 0.5f) * _bufferSizeAndInvSize.w;
    _1880 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1877, _1878));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1903 = mad(((uint)((uint)(_1880.w)) >> 24), 16777216, mad(((uint)((uint)(_1880.z)) >> 24), 65536, mad(((uint)((uint)(_1880.y)) >> 24), 256, ((uint)((uint)(_1880.x)) >> 24))));
    if (_1774) {
      if ((uint)_120 > (uint)51) {
        if (!((_120 == 98) || (((_118.x & 125) == 105) || ((uint)_120 < (uint)68)))) {
          _1933 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1933 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              _1933 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1933 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              _1933 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1933 = 0.0f;
            }
          }
        } else {
          _1933 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1933 = 0.0f;
    }
    _1941 = _screenPercentage.x * 2.0f;
    _1942 = _1941 * abs(_112 + -0.5f);
    _1943 = _screenPercentage.y * 2.0f;
    _1944 = _1943 * abs(_113 + -0.5f);
    _1948 = sqrt(dot(float2(_1942, _1944), float2(_1942, _1944)) + 1.0f) * _1847;
    _1965 = _1941 * abs(_1850 + -0.5f);
    _1966 = _1943 * abs(_1851 + -0.5f);
    _1969 = sqrt(dot(float2(_1965, _1966), float2(_1965, _1966)) + 1.0f);
    _1984 = _641 || ((uint)((int)(_1650) + (int)(-97)) < (uint)2);
    _1986 = _1847 * _1847;
    _1988 = (_1986 * select(_1984, 0.5f, 0.2f)) + 1.0f;
    _1992 = ((uint)((int)(_1650) + (int)(-52)) < (uint)16);
    if (_1992) {
      _2011 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2011 = 50.0f;
    }
    _2017 = select(_1992, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1847 + -1.0f))));
    _2022 = max(0.0f, (abs(_1948 - (_1969 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1880.x & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2023 = max(0.0f, (abs(_1948 - (_1969 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1880.y & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2024 = max(0.0f, (abs(_1948 - (_1969 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1880.z & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2025 = max(0.0f, (abs(_1948 - (_1969 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1880.w & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2026 = _2022 * _2022;
    _2027 = _2023 * _2023;
    _2028 = _2024 * _2024;
    _2029 = _2025 * _2025;
    _2031 = (-1.442695f / ((_1986 * 0.1f) + 1.0f)) * select(_1984, 0.2f, _2011);
    _2044 = select((_2026 > _1988), 0.0f, exp2(_2031 * _2026));
    _2045 = select((_2027 > _1988), 0.0f, exp2(_2027 * _2031));
    _2046 = select((_2028 > _1988), 0.0f, exp2(_2028 * _2031));
    _2047 = select((_2029 > _1988), 0.0f, exp2(_2029 * _2031));
    if (!_1724) {
      _2049 = _1903 & 127;
      _2050 = _1903 & 32512;
      _2051 = _1903 & 8323072;
      _2052 = _1903 & 2130706432;
      _2074 = ((uint)((int)(_2049) + (int)(-52)) < (uint)16);
      _2076 = ((uint)((uint)(_1903)) >> 8) & 127;
      _2078 = ((uint)((int)(_2076) + (int)(-52)) < (uint)16);
      _2080 = ((uint)((uint)(_1903)) >> 16) & 127;
      _2082 = ((uint)((int)(_2080) + (int)(-52)) < (uint)16);
      _2084 = ((uint)((uint)(_1903)) >> 24) & 127;
      _2086 = ((uint)((int)(_2084) + (int)(-52)) < (uint)16);
      _2099 = ((uint)((int)(_120) + (int)(-52)) < (uint)16);
      _2101 = (_1773 != 0) || _2099;
      _2110 = (_1650 == 6);
      _2132 = ((uint)((int)(_1650) + (int)(-105)) < (uint)3);
      _2190 = (_2044 * ((float)((bool)((_678 || ((_2049 != 53) && ((_1903 & 126) != 66))) && (!((_2101 ^ (((_1903 & 128) != 0) || _2074)) || ((_2110 ^ (_2049 == 6)) || ((_2099 ^ _2074) || (_2132 ^ ((_2049 == 107) || ((uint)((int)(_2049) + (int)(-105)) < (uint)2)))))))))));
      _2191 = (_2045 * ((float)((bool)((_678 || ((_2050 != 13568) && ((_1903 & 32256) != 16896))) && (!((_2101 ^ (((_1903 & 32768) != 0) || _2078)) || ((_2110 ^ (_2050 == 1536)) || ((_2099 ^ _2078) || (_2132 ^ (((_1903 & 32000) == 26880) || (_2050 == 27136)))))))))));
      _2192 = (_2046 * ((float)((bool)((_678 || ((_2051 != 3473408) && ((_1903 & 8257536) != 4325376))) && (!((_2101 ^ (((_1903 & 8388608) != 0) || _2082)) || ((_2110 ^ (_2051 == 393216)) || ((_2099 ^ _2082) || (_2132 ^ (((_1903 & 8192000) == 6881280) || (_2051 == 6946816)))))))))));
      _2193 = (_2047 * ((float)((bool)((_678 || ((_2052 != 889192448) && ((_1903 & 2113929216) != 1107296256))) && (!((_2101 ^ (((int)_1903 < (int)0) || _2086)) || ((_2110 ^ (_2052 == 100663296)) || ((_2099 ^ _2086) || (_2132 ^ (((_1903 & 2097152000) == 1761607680) || (_2052 == 1778384896)))))))))));
      _2194 = ((int)(uint)((int)(((_2052 == 671088640) || ((uint)((int)(_2084) + (int)(-12)) < (uint)9)) || (((_2051 == 2621440) || ((uint)((int)(_2080) + (int)(-12)) < (uint)9)) || (((_2049 == 40) || ((uint)((int)(_2049) + (int)(-12)) < (uint)9)) || ((_2050 == 10240) || ((uint)((int)(_2076) + (int)(-12)) < (uint)9)))))));
    } else {
      _2190 = _2044;
      _2191 = _2045;
      _2192 = _2046;
      _2193 = _2047;
      _2194 = 0;
    }
    _2196 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1877, _1878));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2215 = min(1.0f, ((((float)((uint)((uint)(_2196.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2216 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2217 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2219 = rsqrt(dot(float3(_2215, _2216, _2217), float3(_2215, _2216, _2217)));  // [sem: invLength]
    _2224 = saturate(dot(float3(_734, _735, _736), float3((_2219 * _2215), (_2219 * _2216), (_2219 * _2217))));  // [sem: expr_sat]
    _2239 = min(1.0f, ((((float)((uint)((uint)(_2196.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2240 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2241 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2243 = rsqrt(dot(float3(_2239, _2240, _2241), float3(_2239, _2240, _2241)));  // [sem: invLength]
    _2248 = saturate(dot(float3(_734, _735, _736), float3((_2243 * _2239), (_2243 * _2240), (_2243 * _2241))));  // [sem: expr_sat]
    _2263 = min(1.0f, ((((float)((uint)((uint)(_2196.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2264 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2265 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2267 = rsqrt(dot(float3(_2263, _2264, _2265), float3(_2263, _2264, _2265)));  // [sem: invLength]
    _2272 = saturate(dot(float3(_734, _735, _736), float3((_2267 * _2263), (_2267 * _2264), (_2267 * _2265))));  // [sem: expr_sat]
    _2287 = min(1.0f, ((((float)((uint)((uint)(_2196.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2288 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2289 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2291 = rsqrt(dot(float3(_2287, _2288, _2289), float3(_2287, _2288, _2289)));  // [sem: invLength]
    _2296 = saturate(dot(float3(_734, _735, _736), float3((_2291 * _2287), (_2291 * _2288), (_2291 * _2289))));  // [sem: expr_sat]
    _2299 = select((_1762 || (_1761 || _1984)), 0.01f, 1.0f);
    _2316 = _1865 - _1871;
    _2317 = _1866 - _1872;
    _2318 = 1.0f - _2316;
    _2319 = 1.0f - _2317;
    _2324 = (_2318 * _2317) * _2190;
    _2326 = (_2317 * _2316) * _2191;
    _2328 = (_2319 * _2316) * _2192;
    _2330 = (_2319 * _2318) * _2193;
    _2332 = saturate(select(_1724, 1.0f, (pow(_2272, _2299))) * _2324);  // [sem: expr_sat]
    _2333 = saturate(select(_1724, 1.0f, (pow(_2296, _2299))) * _2326);  // [sem: expr_sat]
    _2334 = saturate(select(_1724, 1.0f, (pow(_2248, _2299))) * _2328);  // [sem: expr_sat]
    _2335 = saturate(select(_1724, 1.0f, (pow(_2224, _2299))) * _2330);  // [sem: expr_sat]
    _2338 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2339 = WaveReadLaneFirst(_2338);
    [branch]
    if (!(_2339 == 0)) {
      _2347 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _2349 = (uint)((uint)(_2347)) >> 2;
      if (!(_2347 == 0)) {
        _2357 = max((saturate(dot(float3(_1663, _1664, _1665), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1859);
        _2358 = _2349;
      } else {
        _2357 = _1859;
        _2358 = _2349;
      }
    } else {
      _2357 = _1859;
      _2358 = 0;
    }
    // [sem: expr_sat]
    _2368 = saturate(max(_2357, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _2369 = (uint)((uint)(_1870)) + (uint)(1);
    half4 _2371 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1869, _2369, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2376 = (uint)((uint)(_1869)) + (uint)(1);
    half4 _2377 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2376, _2369, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2382 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2376, _1870, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2387 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1869, _1870, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2392 = dot(float4(_2332, _2333, _2334, _2335), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2401 = saturate(dot(float4(_2332, _2333, _2334, _2335), float4(float(_2371.w), float(_2377.w), float(_2382.w), float(_2387.w))) * (1.0f / max(1.0f, _2392)));
    _2406 = sqrt((_1845 * _1845) + (_1844 * _1844)) * 50.0f;
    if (_1992) {
      _2415 = saturate(1.0f - _2406);  // [sem: expr_sat]
    } else {
      _2415 = (1.0f - (saturate(_2406) * 0.5f));  // [sem: expr_sat]
    }
    _2419 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _2422 = min(31.0f, ((_2415 * 15.0f) * _2419));
    _2423 = (_1650 == 29);
    if (_2423) {
      _2427 = min(2.0f, _2422);
    } else {
      _2427 = _2422;
    }
    _2428 = (_1650 == 24);
    _2429 = select(_2428, 1.0f, _2401);
    _2432 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2437 = saturate(_2432.w);  // [sem: expr_sat]
    _2440 = 1.0f / max(1e-06f, _2392);
    _2442 = _2440 * _2332;
    _2443 = _2440 * _2333;
    _2444 = _2440 * _2334;
    _2445 = _2440 * _2335;
    if (!((_2440 * _2392) == 0.0f)) {
      // [sem: expr_sat]
      _2460 = saturate(saturate(max(_2368, (1.0f / ((saturate((_2429 * _2429) * 4.0f) * _2427) + 1.0f))) + _renderParams.z));
    } else {
      _2460 = 1.0f;  // [sem: expr_sat]
    }
    _2502 = 1.0f / _exposure4.x;
    _2519 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2445 * float(_2387.x)) + ((_2444 * float(_2382.x)) + ((_2442 * float(_2371.x)) + (_2443 * float(_2377.x))))))) * _exposure4.y)))));
    _2520 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2445 * float(_2387.y)) + ((_2444 * float(_2382.y)) + ((_2442 * float(_2371.y)) + (_2443 * float(_2377.y))))))) * _exposure4.y)))));
    _2521 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2445 * float(_2387.z)) + ((_2444 * float(_2382.z)) + ((_2442 * float(_2371.z)) + (_2443 * float(_2377.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1761) {
        _2552 = _2519;
        _2553 = _2520;
        _2554 = _2521;
        _2555 = _2460;
        _2559 = _2552;
        _2560 = _2553;
        _2561 = _2554;
        _2562 = _2555;
        _2563 = saturate(_2401 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1762) {
          _2526 = dot(float3(_2519, _2520, _2521), float3(0.212671f, 0.71516f, 0.072169f));
          _2542 = ((min(_2526, _2432.y) / max(1e-06f, _2526)) * _2437) + saturate(1.0f - _2437);
          _2547 = saturate(((_2437 * 0.5f) * saturate(((_2432.x - _2526) * 2.0f) / max(1e-06f, _2432.x))) + _2460);  // [sem: expr_sat]
          _2548 = (_2542 * _2519);
          _2549 = (_2542 * _2520);
          _2550 = (_2542 * _2521);
        } else {
          _2547 = _2460;  // [sem: expr_sat]
          _2548 = _2519;
          _2549 = _2520;
          _2550 = _2521;
        }
        if (!_2428) {
          _2552 = _2548;
          _2553 = _2549;
          _2554 = _2550;
          _2555 = _2547;
          _2559 = _2552;
          _2560 = _2553;
          _2561 = _2554;
          _2562 = _2555;
          _2563 = saturate(_2401 + 0.0625f);  // [sem: expr_sat]
        } else {
          _2559 = _2548;
          _2560 = _2549;
          _2561 = _2550;
          _2562 = _2547;
          _2563 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _2547 = _2460;  // [sem: expr_sat]
      _2548 = _2519;
      _2549 = _2520;
      _2550 = _2521;
      if (!_2428) {
        _2552 = _2548;
        _2553 = _2549;
        _2554 = _2550;
        _2555 = _2547;
        _2559 = _2552;
        _2560 = _2553;
        _2561 = _2554;
        _2562 = _2555;
        _2563 = saturate(_2401 + 0.0625f);  // [sem: expr_sat]
      } else {
        _2559 = _2548;
        _2560 = _2549;
        _2561 = _2550;
        _2562 = _2547;
        _2563 = 0.0f;  // [sem: expr_sat]
      }
    }
    _2570 = (_2562 * (_1663 - _2559)) + _2559;
    _2571 = (_2562 * (_1664 - _2560)) + _2560;
    _2572 = (_2562 * (_1665 - _2561)) + _2561;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2570)), (half)(half(_2571)), (half)(half(_2572)), (half)(half(_2563)));
    _2579 = float(_1755);
    _2580 = float(_1756);
    _2581 = float(_1757);
    if (_1650 == 52) {
      _2588 = saturate(((_2580 + _2579) + _2581) * 1.2f);  // [sem: expr_sat]
    } else {
      _2588 = 1.0f;  // [sem: expr_sat]
    }
    _2589 = float(_1753);
    _2595 = (0.7f / min(max(max(max(_2579, _2580), _2581), 0.01f), 0.7f)) * _2588;
    _2605 = (((_2595 * _2579) + -0.04f) * _2589) + 0.04f;
    _2606 = (((_2595 * _2580) + -0.04f) * _2589) + 0.04f;
    _2607 = (((_2595 * _2581) + -0.04f) * _2589) + 0.04f;
    _2608 = select(_1724, 1.0f, ((((float(_1674.y) * _934) + (float(_1667.y) * _933)) + (float(_1683.y) * _935)) + (float(_1692.y) * _936)));
    if (!_1724) {
      _2613 = saturate(1.0f - _1699);  // [sem: expr_sat]
    } else {
      _2613 = 1.0f;  // [sem: expr_sat]
    }
    _2617 = (_1650 == 98) || (_1760 == 96);
    if (!_2617) {
      bool __branch_chain_2618;
      if ((uint)((int)(_1650) + (int)(-105)) < (uint)2) {
        _2625 = _188;
        __branch_chain_2618 = true;
      } else {
        if (!((uint)((int)(_1650) + (int)(-11)) < (uint)9)) {
          _2625 = false;
          __branch_chain_2618 = true;
        } else {
          _2668 = 0.0h;
          _2669 = _1650;
          _2670 = 0.0f;
          _2671 = 0.0f;
          _2672 = 0.0f;
          __branch_chain_2618 = false;
        }
      }
      if (__branch_chain_2618) {
        _2627 = (_1650 == 107) || _2625;
        _2630 = select(_2627, 0.0f, _1753);
        if (_2627 || (!_1718)) {
          if (!(_1650 == 33)) {
            if (_1650 == 54) {
              if (!((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 112) == 0)) {
                _2653 = (uint)((_1102 * 255.0f) + 0.5f);
                _2655 = ((uint)((uint)(_2653)) >> 4) & 7;
                if (!(_2655 == 0)) {
                  _2662 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2655) + (int)(1)))];
                  _2668 = _2630;
                  _2669 = _1650;
                  _2670 = min((1.0f - _2662.y), _2662.x);
                  _2671 = (((float)((uint)((uint)(_2653 & 15)))) * 0.06666667f);
                  _2672 = _2662.x;
                } else {
                  _2668 = _2630;
                  _2669 = _1650;
                  _2670 = 0.0f;
                  _2671 = 0.0f;
                  _2672 = 0.0f;
                }
              } else {
                _2668 = _2630;
                _2669 = 52;
                _2670 = 0.0f;
                _2671 = 0.0f;
                _2672 = 0.0f;
              }
            } else {
              if (_1650 == 55) {
                _2668 = _2630;
                _2669 = select(((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2670 = 0.0f;
                _2671 = 0.0f;
                _2672 = 0.0f;
              } else {
                _2668 = _2630;
                _2669 = _1650;
                _2670 = 0.0f;
                _2671 = 0.0f;
                _2672 = 0.0f;
              }
            }
          } else {
            _2653 = (uint)((_1102 * 255.0f) + 0.5f);
            _2655 = ((uint)((uint)(_2653)) >> 4) & 7;
            if (!(_2655 == 0)) {
              _2662 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2655) + (int)(1)))];
              _2668 = _2630;
              _2669 = _1650;
              _2670 = min((1.0f - _2662.y), _2662.x);
              _2671 = (((float)((uint)((uint)(_2653 & 15)))) * 0.06666667f);
              _2672 = _2662.x;
            } else {
              _2668 = _2630;
              _2669 = _1650;
              _2670 = 0.0f;
              _2671 = 0.0f;
              _2672 = 0.0f;
            }
          }
        } else {
          _2668 = 0.0h;
          _2669 = 65;
          _2670 = 0.0f;
          _2671 = 0.0f;
          _2672 = 0.0f;
        }
      }
    } else {
      _2668 = 0.0h;
      _2669 = _1650;
      _2670 = 0.0f;
      _2671 = 0.0f;
      _2672 = 0.0f;
    }
    _2673 = float(_1754);
    _2674 = max(0.1f, _2673);
    _2678 = (_1077 * _1077) + (_1075 * _1075);
    _2681 = sqrt(_2678 + (_1076 * _1076)) * 2.0f;
    [branch]
    if (_1754 < 0.099975586h) {
      _2690 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2690 = min(1000.0f, _2681);
    }
    _2694 = _nearFarProj.x / (_2690 + _124);
    _2712 = mad((_projToPrevProj[0].y), _1038, ((_projToPrevProj[0].x) * _1036));
    _2716 = mad((_projToPrevProj[1].y), _1038, ((_projToPrevProj[1].x) * _1036));
    _2720 = mad((_projToPrevProj[3].y), _1038, ((_projToPrevProj[3].x) * _1036));
    _2722 = mad((_projToPrevProj[3].z), _2694, _2720) + (_projToPrevProj[3].w);
    _2730 = mad((_projToPrevProj[3].z), _115.x, _2720) + (_projToPrevProj[3].w);
    _2731 = (mad((_projToPrevProj[0].z), _115.x, _2712) + (_projToPrevProj[0].w)) / _2730;
    _2732 = (mad((_projToPrevProj[1].z), _115.x, _2716) + (_projToPrevProj[1].w)) / _2730;
    _2733 = _2731 - _1036;
    _2734 = _2732 - _1038;
    _2735 = ((mad((_projToPrevProj[0].z), _2694, _2712) + (_projToPrevProj[0].w)) / _2722) - _2731;
    _2736 = ((mad((_projToPrevProj[1].z), _2694, _2716) + (_projToPrevProj[1].w)) / _2722) - _2732;
    _2745 = _2669 & -2;
    _2748 = (_2669 == 29);
    _2750 = select((_2748 || ((_2745 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2608);
    _2751 = _2750 * ((((_997.x * _934) + (_990.x * _933)) + (_1007.x * _935)) + (_1017.x * _936));
    _2752 = _2750 * ((((_997.y * _934) + (_990.y * _933)) + (_1007.y * _935)) + (_1017.y * _936));
    _2753 = _2750 * ((((_997.z * _934) + (_990.z * _933)) + (_1007.z * _935)) + (_1017.z * _936));
    _2754 = float(_2668);
    _2759 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2785 = saturate(saturate(1.0f - (((_2754 * _124) / max(0.001f, _1772)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2759 * 0.075f)) + max(0.02f, _2673)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2754) * 0.75f)));
    if (_2669 == 64) {
      _2794 = ((saturate(_124 * 0.25f) * (_2785 + -0.39990234f)) + 0.39990234f);
    } else {
      _2794 = _2785;
    }
    _2796 = (_2759 * 16.0f) + 16.0f;
    _2802 = select((_2759 > 1.0f), 0.0f, saturate((1.0f / _2796) * (_124 - _2796)));
    if (_2669 == 105) {
      _2813 = 1.0f;
      _2817 = select((_2669 == 65), 0.0f, _2813);
    } else {
      if (!((uint)(_2669 & 24) > (uint)23)) {
        _2813 = select((_2669 == 107), 1.0f, ((_2802 + _2794) - (_2802 * _2794)));
        _2817 = select((_2669 == 65), 0.0f, _2813);
      } else {
        _2817 = 0.0f;
      }
    }
    _2823 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2827 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2817) * _2823)) * saturate(sqrt((_2736 * _2736) + (_2735 * _2735)));
    if ((uint)_2669 > (uint)51) {
      if ((uint)_2669 < (uint)68) {
        if ((_2669 == 53) || (_2745 == 66)) {
          _2841 = max(0.9f, _2674);
        } else {
          _2841 = _2674;
        }
      } else {
        _2841 = _2674;
      }
    } else {
      if (_2745 == 66) {
        _2841 = max(0.9f, _2674);
      } else {
        _2841 = _2674;
      }
    }
    _2842 = _2841 * _2841;
    _2843 = _2842 * _2842;
    _2856 = (((_2843 * _2272) - _2272) * _2272) + 1.0f;
    _2857 = (((_2843 * _2296) - _2296) * _2296) + 1.0f;
    _2858 = (((_2843 * _2248) - _2248) * _2248) + 1.0f;
    _2859 = (((_2843 * _2224) - _2224) * _2224) + 1.0f;
    _2876 = select(_2748, 1.0f, saturate((_2843 / (_2856 * _2856)) * _2272));
    _2877 = select(_2748, 1.0f, saturate((_2843 / (_2857 * _2857)) * _2296));
    _2878 = select(_2748, 1.0f, saturate((_2843 / (_2858 * _2858)) * _2248));
    _2879 = select(_2748, 1.0f, saturate((_2843 / (_2859 * _2859)) * _2224));
    _2899 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2376, _2369, 0))).x) * saturate(_2326)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1869, _2369, 0))).x) * saturate(_2324))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2376, _1870, 0))).x) * saturate(_2328))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1869, _1870, 0))).x) * saturate(_2330));
    _2915 = exp2(log2(saturate(max(((1.0f - _2674) * 0.75f), (1.0f - _1772)))) * 0.1f);
    _2917 = (_2674 * _2674) + 1.001f;
    _2933 = select(_2748, 1.0f, saturate((_2419 * _2419) * exp2(((((_2827 * 40.0f) * ((_2915 + _2917) / (_2917 - _2915))) + 1.0f) * 0.5f) * log2(saturate(_2674 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_2669)) + (uint)(-12))) < (uint)9) || ((_2194 != 0) || (_2669 == 40))) {
      _2947 = ((saturate(_124 * 0.005f) * (_2933 + -1.0f)) + 1.0f);
      _2948 = false;
      _2949 = max(0.25f, _2899);
    } else {
      _2947 = _2933;
      _2948 = true;
      _2949 = _2899;
    }
    _2950 = _1844 - _2733;
    _2951 = _1845 - _2734;
    _2953 = ((uint)((int)((uint)((uint)(_2669)) + (uint)(-52))) < (uint)16);
    if (_2953 || (_1794 && _2948)) {
      _2966 = (31.0f - (saturate(sqrt((_2951 * _2951) + (_2950 * _2950)) * 200.0f) * 24.0f));
    } else {
      _2966 = 63.0f;
    }
    _2971 = (_2674 * 3.0f) * saturate(1.0f - (_2827 * 20.0f));
    if (_2953) {
      _2975 = max(3.0f, _2971);
    } else {
      _2975 = _2971;
    }
    if (_renderParams.z > 0.0f) {
      _2992 = saturate((_2827 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2992 = 0.0f;  // [sem: expr_sat]
    }
    _2993 = max(max(saturate(_2368), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2975, ((_2949 * _2947) * _2966)) + 1.0f)))))), _2992);
    _2995 = ((uint)(_2669 & 24) > (uint)23);
    [branch]
    if (_2995) {
      _3006 = (_bufferSizeAndInvSize.x * ((_2733 * 0.5f) + _112)) + -0.5f;
      _3007 = (_bufferSizeAndInvSize.y * (_113 - (_2734 * 0.5f))) + -0.5f;
      _3010 = (int)(floor(_3006));
      _3011 = (int)(floor(_3007));
      _3012 = (float)((int)(_3010));
      _3013 = (float)((int)(_3011));
      _3014 = _3006 - _3012;
      _3015 = _3007 - _3013;
      _3016 = 1.0f - _3014;
      _3017 = 1.0f - _3015;
      _3018 = _3017 * _3016;
      _3019 = _3017 * _3014;
      _3020 = _3016 * _3015;
      _3021 = _3015 * _3014;
      [branch]
      if (_2748) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3043 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3012 + 0.5f) * _bufferSizeAndInvSize.z), ((_3013 + 0.5f) * _bufferSizeAndInvSize.w)));
        _3050 = mad(_3043.w, 16777216, mad(_3043.z, 65536, mad(_3043.y, 256, _3043.x)));
        // [sem: expr_sat]
        _3079 = saturate(((float)((bool)(((uint)(_3050 & 24) > (uint)23) && ((_3050 & 127) != 24)))) * saturate((_2876 * _2190) * _3020));
        // [sem: expr_sat]
        _3080 = saturate(((float)((bool)(((uint)(_3050 & 6144) > (uint)5888) && ((_3050 & 32512) != 6144)))) * saturate((_2877 * _2191) * _3021));
        // [sem: expr_sat]
        _3081 = saturate(((float)((bool)(((uint)(_3050 & 1572864) > (uint)1507328) && ((_3050 & 8323072) != 1572864)))) * saturate((_2878 * _2192) * _3019));
        // [sem: expr_sat]
        _3082 = saturate(((float)((bool)(((uint)(_3050 & 402653184) > (uint)385875968) && ((_3050 & 2130706432) != 402653184)))) * saturate((_2879 * _2193) * _3018));
        _3106 = max(saturate(min(max(((_1759 / ((_644 * 0.005f) + 1.0f)) + (_2827 * 500.0f)), 0.03125f), 0.5f) + _2993), saturate(1.0f - dot(float4(_3079, _3080, _3081, _3082), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3107 = _3010;
        _3108 = _3011;
        _3109 = _3079;  // [sem: expr_sat]
        _3110 = _3080;  // [sem: expr_sat]
        _3111 = _3081;  // [sem: expr_sat]
        _3112 = _3082;  // [sem: expr_sat]
      } else {
        _3106 = (saturate((sqrt((_2734 * _2734) + (_2733 * _2733)) * 50.0f) + 0.125f) * 0.875f);
        _3107 = _3010;
        _3108 = _3011;
        _3109 = _3020;  // [sem: expr_sat]
        _3110 = _3021;  // [sem: expr_sat]
        _3111 = _3019;  // [sem: expr_sat]
        _3112 = _3018;  // [sem: expr_sat]
      }
    } else {
      _3106 = _2993;
      _3107 = _1869;
      _3108 = _1870;
      _3109 = saturate(_2876 * _2324);  // [sem: expr_sat]
      _3110 = saturate(_2877 * _2326);  // [sem: expr_sat]
      _3111 = saturate(_2878 * _2328);  // [sem: expr_sat]
      _3112 = saturate(_2879 * _2330);  // [sem: expr_sat]
    }
    _3113 = (uint)((uint)(_3108)) + (uint)(1);
    half4 _3115 = __3__36__0__0__g_specularResultPrev.Load(int3(_3107, _3113, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3128 = (uint)((uint)(_3107)) + (uint)(1);
    half4 _3129 = __3__36__0__0__g_specularResultPrev.Load(int3(_3128, _3113, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3146 = __3__36__0__0__g_specularResultPrev.Load(int3(_3128, _3108, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3163 = __3__36__0__0__g_specularResultPrev.Load(int3(_3107, _3108, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3192 = 1.0f / max(((_2823 * 0.000999f) + 1e-06f), dot(float4(_3109, _3110, _3111, _3112), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3194 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3115.x) * _3109) + (float(_3129.x) * _3110)) + (float(_3146.x) * _3111)) + (float(_3163.x) * _3112)))) * _3192);
    _3196 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3115.y) * _3109) + (float(_3129.y) * _3110)) + (float(_3146.y) * _3111)) + (float(_3163.y) * _3112)))) * _3192);
    _3198 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3115.z) * _3109) + (float(_3129.z) * _3110)) + (float(_3146.z) * _3111)) + (float(_3163.z) * _3112)))) * _3192);
    _3199 = _3192 * min(0.0f, (-0.0f - ((((float(_3115.w) * _3109) + (float(_3129.w) * _3110)) + (float(_3146.w) * _3111)) + (float(_3163.w) * _3112))));
    _3208 = max(_3106, select(_2953, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2608) - _2613) * 2.0f))) * 0.25f)));
    if ((_2669 != 53) && ((_2745 != 66) && (_renderParams.y == 0.0f))) {
      _3215 = dot(float3(_3194, _3196, _3198), float3(0.212671f, 0.71516f, 0.072169f));
      _3216 = dot(float3(_2751, _2752, _2753), float3(0.212671f, 0.71516f, 0.072169f));
      _3218 = 1.0f / max(1e-06f, _3216);
      _3225 = ((min(_3215, _2432.z) / max(1e-09f, _3215)) * _2437) + saturate(1.0f - _2437);
      _3257 = max(max(max(_3208, ((_2437 * 0.5f) * saturate((((_2673 * 1000.0f) * _2827) * ((float(1.0h / ((half)(8.0h - ((half)(_1754 * 7.0h))))) * _2432.z) - _3215)) / max(1e-06f, _2432.z)))), (saturate(((_3215 - _3216) * _2827) * _3218) * 0.875f)), (saturate((_3215 - (_3216 * 4.0f)) * _3218) * 0.25f));
      _3258 = (_3225 * _3194);
      _3259 = (_3225 * _3196);
      _3260 = (_3225 * _3198);
    } else {
      _3257 = _3208;
      _3258 = _3194;
      _3259 = _3196;
      _3260 = _3198;
    }
    _3268 = saturate(max(min(0.875f, _3257), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _3269 = _3258 * _exposure4.y;
    _3270 = _3259 * _exposure4.y;
    _3271 = _3260 * _exposure4.y;
    _3284 = ((max(0.001f, _2613) + _3199) * _3268) - _3199;
    _3294 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3268 * (_2751 - _3269)) + _3269))));
    _3295 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3268 * (_2752 - _3270)) + _3270))));
    _3296 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3268 * (_2753 - _3271)) + _3271))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3294)), (half)(half(_3295)), (half)(half(_3296)), (half)(half(_3284)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2949 * 0.984375f) + 0.015625f);
    _3306 = select(_2995, 0.0f, _3284);
    _3311 = float(half(lerp(_3306, 1.0f, _2673)));
    _3312 = (_2745 == 64);
    _3314 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3312)) & _3314) == 0) {
      _3331 = saturate(exp2((_3311 * _3311) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3331 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _3334 = (_cavityParams.x == 0.0f);
    _3335 = select(_3334, 1.0f, _3331);
    _3336 = float(_207);
    _3337 = float(_208);
    _3338 = float(_209);
    if (_3312) {
      _3344 = (_3335 * _2605);
      _3345 = (_3335 * _2606);
      _3346 = (_3335 * _2607);
    } else {
      _3344 = _2605;
      _3345 = _2606;
      _3346 = _2607;
    }
    _3348 = _2579 * 0.875f;
    _3349 = _2580 * 0.875f;
    _3350 = _2581 * 0.875f;
    if (!(_2669 == 37)) {
      _3352 = (_2669 == 55);
      _3353 = select(_3352, _3348, _3344);
      _3354 = select(_3352, _3349, _3345);
      _3355 = select(_3352, _3350, _3346);
      if ((_2669 == 53) || (_2745 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3370 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1647, _1648, _1649), float3(_1080, _1081, _1082)))))), (1.0f - max(0.75f, (_3311 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3376 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3311)), 0.0f);
        _3383 = ((_3376.x - _3370.x) * _1645) + _3370.x;
        _3384 = ((_3376.y - _3370.y) * _1645) + _3370.y;
        _3386 = (_3383 * 0.01f) + _3384;
        _3553 = _3383;
        _3554 = _3384;
        _3555 = _3386;
        _3556 = _3386;
        _3557 = _3386;
      } else {
        if ((uint)((int)((uint)((uint)(_2669)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3337) > 0.99f)) {
            _3394 = -0.0f - _3338;
            _3396 = rsqrt(dot(float3(_3394, 0.0f, _3336), float3(_3394, 0.0f, _3336)));  // [sem: invLength]
            _3400 = (_3396 * _3394);
            _3401 = (_3396 * _3336);
          } else {
            _3400 = 1.0f;
            _3401 = 0.0f;
          }
          _3403 = -0.0f - (_3337 * _3401);
          _3406 = (_3401 * _3336) - (_3400 * _3338);
          _3407 = _3400 * _3337;
          _3409 = rsqrt(dot(float3(_3403, _3406, _3407), float3(_3403, _3406, _3407)));  // [sem: invLength]
          _3417 = _viewPos.x + _1075;
          _3418 = _viewPos.y + _1076;
          _3419 = _viewPos.z + _1077;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3424 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3400, 0.0f, _3401), float3(_3417, _3418, _3419)), dot(float3((_3409 * _3403), (_3406 * _3409), (_3409 * _3407)), float3(_3417, _3418, _3419))), 0.0f);
          _3428 = _3424.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3429 = _3424.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3430 = _3424.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3432 = rsqrt(dot(float3(_3428, _3429, _3430), float3(_3428, _3429, _3430)));  // [sem: invLength]
          _3436 = (_3428 * _3432) + _734;
          _3437 = (_3429 * _3432) + _735;
          _3438 = (_3430 * _3432) + _736;
          _3440 = rsqrt(dot(float3(_3436, _3437, _3438), float3(_3436, _3437, _3438)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3453 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3311)), 0.0f);
          _3460 = _3453.y + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3((_3436 * _3440), (_3437 * _3440), (_3438 * _3440))))) * 32.0f) * 2.5f);
          _3553 = _3453.x;
          _3554 = _3453.y;
          _3555 = (_3460 + (_3453.x * _3353));
          _3556 = (_3460 + (_3453.x * _3354));
          _3557 = (_3460 + (_3453.x * _3355));
        } else {
          _3465 = _3353;
          _3466 = _3354;
          _3467 = _3355;
          if (_3312) {
            if (_2669 == 65) {
              _3536 = _3465;
              _3537 = _3466;
              _3538 = _3467;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3543 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3311)), 0.0f);
              _3553 = _3543.x;
              _3554 = _3543.y;
              _3555 = ((_3543.x * _3536) + _3543.y);
              _3556 = ((_3543.x * _3537) + _3543.y);
              _3557 = ((_3543.x * _3538) + _3543.y);
            } else {
              _3473 = min(0.99f, _1772);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3478 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3473, saturate(1.0f - (_3311 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3483 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3473, saturate(1.0f - (_3311 * 0.47998047f))), 0.0f);
              _3487 = (_3483.x + _3478.x) * 0.5f;
              _3489 = (_3483.y + _3478.y) * 0.5f;
              _3553 = _3487;
              _3554 = _3489;
              _3555 = ((_3487 * _3465) + _3489);
              _3556 = ((_3487 * _3466) + _3489);
              _3557 = ((_3487 * _3467) + _3489);
            }
          } else {
            if ((_2669 == 33) || (_2669 == 54)) {
              _3506 = max(dot(float3(_2579, _2580, _2581), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3510 = sqrt(_2579) - _3506;
              _3511 = sqrt(_2580) - _3506;
              _3512 = sqrt(_2581) - _3506;
              _3519 = saturate(1.0f - (pow(_1772, 4.0f)));  // [sem: expr_sat]
              _3536 = ((((_3510 * _2670) + _3506) + (_3519 * (_3510 * (_2672 - _2670)))) * _2671);
              _3537 = ((((_3511 * _2670) + _3506) + ((_3511 * (_2672 - _2670)) * _3519)) * _2671);
              _3538 = ((((_3512 * _2670) + _3506) + ((_3512 * (_2672 - _2670)) * _3519)) * _2671);
            } else {
              _3536 = _3465;
              _3537 = _3466;
              _3538 = _3467;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3543 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3311)), 0.0f);
            _3553 = _3543.x;
            _3554 = _3543.y;
            _3555 = ((_3543.x * _3536) + _3543.y);
            _3556 = ((_3543.x * _3537) + _3543.y);
            _3557 = ((_3543.x * _3538) + _3543.y);
          }
        }
      }
    } else {
      _3465 = _3348;
      _3466 = _3349;
      _3467 = _3350;
      if (_3312) {
        if (_2669 == 65) {
          _3536 = _3465;
          _3537 = _3466;
          _3538 = _3467;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3543 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3311)), 0.0f);
          _3553 = _3543.x;
          _3554 = _3543.y;
          _3555 = ((_3543.x * _3536) + _3543.y);
          _3556 = ((_3543.x * _3537) + _3543.y);
          _3557 = ((_3543.x * _3538) + _3543.y);
        } else {
          _3473 = min(0.99f, _1772);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3478 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3473, saturate(1.0f - (_3311 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3483 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3473, saturate(1.0f - (_3311 * 0.47998047f))), 0.0f);
          _3487 = (_3483.x + _3478.x) * 0.5f;
          _3489 = (_3483.y + _3478.y) * 0.5f;
          _3553 = _3487;
          _3554 = _3489;
          _3555 = ((_3487 * _3465) + _3489);
          _3556 = ((_3487 * _3466) + _3489);
          _3557 = ((_3487 * _3467) + _3489);
        }
      } else {
        if ((_2669 == 33) || (_2669 == 54)) {
          _3506 = max(dot(float3(_2579, _2580, _2581), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3510 = sqrt(_2579) - _3506;
          _3511 = sqrt(_2580) - _3506;
          _3512 = sqrt(_2581) - _3506;
          _3519 = saturate(1.0f - (pow(_1772, 4.0f)));  // [sem: expr_sat]
          _3536 = ((((_3510 * _2670) + _3506) + (_3519 * (_3510 * (_2672 - _2670)))) * _2671);
          _3537 = ((((_3511 * _2670) + _3506) + ((_3511 * (_2672 - _2670)) * _3519)) * _2671);
          _3538 = ((((_3512 * _2670) + _3506) + ((_3512 * (_2672 - _2670)) * _3519)) * _2671);
        } else {
          _3536 = _3465;
          _3537 = _3466;
          _3538 = _3467;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3543 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3311)), 0.0f);
        _3553 = _3543.x;
        _3554 = _3543.y;
        _3555 = ((_3543.x * _3536) + _3543.y);
        _3556 = ((_3543.x * _3537) + _3543.y);
        _3557 = ((_3543.x * _3538) + _3543.y);
      }
    }
    _3560 = select((_3312 || _2995), 1.0f, _3335) * _2502;
    _3567 = _2570 * _2502;
    _3568 = _2571 * _2502;
    _3569 = _2572 * _2502;
    if (_1992 || _1724) {
      _3828 = _1753;
      _3829 = _1754;
      _3830 = _1755;
      _3831 = _1756;
      _3832 = _1757;
      _3833 = _3306;
      if (_1763) {
        _3839 = _3833;
        _3840 = _3830;
        _3841 = _3831;
        _3842 = _3832;
        _3843 = _3829;
        _3844 = _3828;
        _3845 = 0.0f;
        _3846 = 0.0f;
        _3847 = 0.0f;
        _3848 = (_3567 * _1654);
        _3849 = (_3568 * _1655);
        _3850 = (_3569 * _1656);
      } else {
        _3839 = _3833;
        _3840 = _3830;
        _3841 = _3831;
        _3842 = _3832;
        _3843 = _3829;
        _3844 = _3828;
        _3845 = _3567;
        _3846 = _3568;
        _3847 = _3569;
        _3848 = 0.0f;
        _3849 = 0.0f;
        _3850 = 0.0f;
      }
    } else {
      if (!((_1650 == 6) || ((_1760 == 106) || (((uint)((int)(_1650) + (int)(-27)) < (uint)2) || ((_1650 == 105) || (_1650 == 26)))))) {
        if (!(_1650 == 7)) {
          _3590 = exp2(log2(_3306) * (saturate(_124 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3600 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_3584;
          if ((_1650 == 15) || ((_1760 == 12) || ((_1650 & -4) == 16))) {
            _3619 = false;
            _3620 = true;
            __branch_chain_3584 = true;
          } else {
            if (!((uint)_1650 > (uint)10)) {
              _3619 = true;
              _3620 = false;
              __branch_chain_3584 = true;
            } else {
              if ((uint)_1650 < (uint)20) {
                _3619 = false;
                _3620 = false;
                __branch_chain_3584 = true;
              } else {
                if (!(_1650 == 97)) {
                  _3619 = (_1650 != 107);
                  _3620 = false;
                  __branch_chain_3584 = true;
                } else {
                  _3817 = _2589;
                  _3818 = _2673;
                  _3819 = _2579;
                  _3820 = _2580;
                  _3821 = _2581;
                  __branch_chain_3584 = false;
                }
              }
            }
          }
          if (__branch_chain_3584) {
            if (_3600.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3600.y < 1.0f) {
                  _3630 = (_1650 == 36);
                  if (!_3630) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3652 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1075) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1077) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3658 = _3652.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3659 = _3652.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3660 = _3652.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3661 = _3652.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3658 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3659 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3660 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3661 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3668 = 1.0f - saturate(((_viewPos.y + _1076) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3668 <= 0.0f)) {
                    _3671 = saturate(_3590);  // [sem: _3590_sat]
                    _3684 = ((_3659 * 0.33951f) + (_3658 * 0.61312f)) + (_3660 * 0.04737f);
                    _3685 = ((_3659 * 0.91636f) + (_3658 * 0.0702f)) + (_3660 * 0.01345f);
                    _3686 = ((_3659 * 0.10958f) + (_3658 * 0.02062f)) + (_3660 * 0.8698f);
                    _3691 = select(_3620, 1.0f, ((float)((bool)(saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3696 = 1.0f - _3600.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3630) {
                        _3727 = ((((_3696 * 10.0f) * _3661) * _3668) * _3671);
                        _3730 = _3684;
                        _3731 = _3685;
                        _3732 = _3686;
                        _3733 = saturate(_3727);  // [sem: _3727_sat]
                      } else {
                        _3707 = saturate(_3661 + -0.5f);  // [sem: expr_sat]
                        _3730 = _3684;
                        _3731 = _3685;
                        _3732 = _3686;
                        // [sem: _3727_sat]
                        _3733 = ((((_3707 * 2.0f) * max((_3691 * _3600.x), min((_3671 * ((_3600.x * 7.0f) + 3.0f)), (_3707 * 40.0f)))) + (((_3696 * 10.0f) * _3671) * saturate((0.5f - _3661) * 2.0f))) * _3668);
                      }
                    } else {
                      _3725 = ((_3668 * _3661) * _3600.x) * _3691;
                      if (_3630) {
                        _3727 = _3725;
                        _3730 = _3684;
                        _3731 = _3685;
                        _3732 = _3686;
                        _3733 = saturate(_3727);  // [sem: _3727_sat]
                      } else {
                        _3730 = _3684;
                        _3731 = _3685;
                        _3732 = _3686;
                        _3733 = _3725;  // [sem: _3727_sat]
                      }
                    }
                  } else {
                    _3730 = 0.0f;
                    _3731 = 0.0f;
                    _3732 = 0.0f;
                    _3733 = 0.0f;  // [sem: _3727_sat]
                  }
                  _3737 = ((1.0f - _3600.w) * (1.0f - _3600.y)) * _3733;
                  _3738 = (_3737 > 0.0001f);
                  if (_3738) {
                    if (_3620) {
                      _3741 = saturate(_3737);  // [sem: _3737_sat]
                      _3768 = (((sqrt(_3730 * _2579) - _2579) * _3741) + _2579);
                      _3769 = (((sqrt(_3731 * _2580) - _2580) * _3741) + _2580);
                      _3770 = (((sqrt(_3732 * _2581) - _2581) * _3741) + _2581);
                    } else {
                      _3768 = ((_3737 * (_3730 - _2579)) + _2579);
                      _3769 = ((_3737 * (_3731 - _2580)) + _2580);
                      _3770 = ((_3737 * (_3732 - _2581)) + _2581);
                    }
                  } else {
                    _3768 = _2579;
                    _3769 = _2580;
                    _3770 = _2581;
                  }
                  if (_3630 && _3738) {
                    if (_3620) {
                      _3785 = (((sqrt(_2673 * 0.25f) - _2673) * saturate(_3737)) + _2673);
                      _3786 = _3768;
                      _3787 = _3769;
                      _3788 = _3770;
                    } else {
                      _3785 = ((_3737 * (0.25f - _2673)) + _2673);
                      _3786 = _3768;
                      _3787 = _3769;
                      _3788 = _3770;
                    }
                  } else {
                    _3785 = _2673;
                    _3786 = _3768;
                    _3787 = _3769;
                    _3788 = _3770;
                  }
                } else {
                  _3785 = _2673;
                  _3786 = _2579;
                  _3787 = _2580;
                  _3788 = _2581;
                }
                _3789 = saturate(_3786);  // [sem: _3786_sat]
                _3790 = saturate(_3787);  // [sem: _3787_sat]
                _3791 = saturate(_3788);  // [sem: _3788_sat]
                _3796 = (_3785 * (1.0f - _3590)) + _3590;
                _3799 = ((_3785 - _3796) * _3600.y) + _3796;
                _3806 = (((_3590 * _3590) * _3600.z) * ((float)((bool)(_3619)))) * saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f)));
                _3807 = _3806 * -0.5f;
                _3817 = (_2589 - (_3590 * _2589));
                _3818 = (_3799 - (_3806 * _3799));
                _3819 = ((_3807 * _3789) + _3789);
                _3820 = ((_3807 * _3790) + _3790);
                _3821 = ((_3807 * _3791) + _3791);
              } else {
                _3817 = _2589;
                _3818 = _2673;
                _3819 = _2579;
                _3820 = _2580;
                _3821 = _2581;
              }
            } else {
              _3817 = _2589;
              _3818 = _2673;
              _3819 = _2579;
              _3820 = _2580;
              _3821 = _2581;
            }
          }
          _3828 = (half)(half(_3817));
          _3829 = (half)(half(_3818));
          _3830 = (half)(half(_3819));
          _3831 = (half)(half(_3820));
          _3832 = (half)(half(_3821));
          _3833 = _3590;
        } else {
          _3828 = _1753;
          _3829 = _1754;
          _3830 = _1755;
          _3831 = _1756;
          _3832 = _1757;
          _3833 = _3306;
        }
        if (_1763) {
          _3839 = _3833;
          _3840 = _3830;
          _3841 = _3831;
          _3842 = _3832;
          _3843 = _3829;
          _3844 = _3828;
          _3845 = 0.0f;
          _3846 = 0.0f;
          _3847 = 0.0f;
          _3848 = (_3567 * _1654);
          _3849 = (_3568 * _1655);
          _3850 = (_3569 * _1656);
        } else {
          _3839 = _3833;
          _3840 = _3830;
          _3841 = _3831;
          _3842 = _3832;
          _3843 = _3829;
          _3844 = _3828;
          _3845 = _3567;
          _3846 = _3568;
          _3847 = _3569;
          _3848 = 0.0f;
          _3849 = 0.0f;
          _3850 = 0.0f;
        }
      } else {
        _3839 = _3306;
        _3840 = _1755;
        _3841 = _1756;
        _3842 = _1757;
        _3843 = _1754;
        _3844 = _1753;
        _3845 = _3567;
        _3846 = _3568;
        _3847 = _3569;
        _3848 = 0.0f;
        _3849 = 0.0f;
        _3850 = 0.0f;
      }
    }
    half4 _3852 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3857 = float(_3852.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3858 = float(_3852.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3859 = float(_3852.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1724) {
      _3863 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3879 = min(1.0f, ((((float)((uint)((uint)(_3863.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3880 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3863.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3881 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3863.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3883 = rsqrt(dot(float3(_3879, _3880, _3881), float3(_3879, _3880, _3881)));  // [sem: invLength]
      _3891 = (half)(half(_3883 * _3879));
      _3892 = (half)(half(_3883 * _3880));
      _3893 = (half)(half(_3883 * _3881));
    } else {
      _3891 = _524;
      _3892 = _525;
      _3893 = _526;
    }
    _3896 = (_sunDirection.y > 0.0f);
    if ((_3896) || ((!(_3896)) && (_sunDirection.y > _moonDirection.y))) {
      _3908 = _sunDirection.x;
      _3909 = _sunDirection.y;
      _3910 = _sunDirection.z;
    } else {
      _3908 = _moonDirection.x;
      _3909 = _moonDirection.y;
      _3910 = _moonDirection.z;
    }
    if ((_3896) || ((!(_3896)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3934 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3934 = 0.0f;  // [sem: expr_sat]
      }
      _3992 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3934) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3968 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3968 = 0.0f;  // [sem: expr_sat]
      }
      _3992 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3968) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _3999 = _viewPos.x + _1075;
    _4000 = _viewPos.y + _1076;
    _4001 = _4000 + _earthRadius;
    _4002 = _viewPos.z + _1077;
    _4008 = sqrt(((_3999 * _3999) + (_4001 * _4001)) + (_4002 * _4002));
    _4013 = dot(float3((_3999 / _4008), (_4001 / _4008), (_4002 / _4008)), float3(_3908, _3909, _3910));
    _4019 = min(max(((_4008 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _4027 = max(_4019, 0.0f);
    _4034 = (-0.0f - sqrt((_4027 + (_earthRadius * 2.0f)) * _4027)) / (_4027 + _earthRadius);
    if (_4013 > _4034) {
      _4057 = ((exp2(log2(saturate((_4013 - _4034) / (1.0f - _4034))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4057 = ((exp2(log2(saturate((_4034 - _4013) / (_4034 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4062 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4019 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4057), 0.0f);
    _4084 = ((_4062.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4102 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4062.x) + _4084) * -1.442695f);
    _4103 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4062.x) + _4084) * -1.442695f);
    _4104 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4062.x) + _4084) * -1.442695f);
    _4120 = sqrt(_2678);
    _4128 = (_cloudAltitude - (max(((_4120 * _4120) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4140 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3909 > 0.0f))) - (int)((int)(uint)((int)(_3909 < 0.0f)))))) * 0.5f))) + _4128;
    if (_1076 < _4128) {
      _4143 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3908, _3909, _3910));
      _4149 = select((abs(_4143) < 1e-08f), 1e+08f, ((_4140 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1075, _1076, _1077))) / _4143));
      _4155 = ((_4149 * _3908) + _1075);
      _4156 = _4140;
      _4157 = ((_4149 * _3910) + _1077);
    } else {
      _4155 = _1075;
      _4156 = _1076;
      _4157 = _1077;
    }
    _4177 = saturate(abs(_3909) * 4.0f);  // [sem: expr_sat]
    _4179 = (_4177 * _4177) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4155 * 5e-05f) + 0.5f), ((_4156 - _4128) / _cloudThickness), ((_4157 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4186 = ((1.0f - _4179) * saturate(((_1076 - _cloudThickness) - _4128) * 0.1f)) + _4179;
    _4187 = _4186 * (((_4103 * 0.33951f) + (_4102 * 0.61312f)) + (_4104 * 0.04737f));
    _4188 = _4186 * (((_4103 * 0.91636f) + (_4102 * 0.0702f)) + (_4104 * 0.01345f));
    _4189 = _4186 * (((_4103 * 0.10958f) + (_4102 * 0.02062f)) + (_4104 * 0.8698f));
    _4209 = float(_3840);
    _4210 = float(_3841);
    _4211 = float(_3842);
    if (!_2617) {
      _4217 = (_188 && ((uint)((int)(_1650) + (int)(-105)) < (uint)2));
    } else {
      _4217 = true;
    }
    _4219 = float(max(0.010002136h, _3843));
    _4220 = float(_3844);
    _4223 = (_1650 == 107);
    _4226 = _1718 || (((uint)((int)(_1650) + (int)(-11)) < (uint)9) || (_4223 || _4217));
    if ((_1760 == 26) || ((_1650 == 105) || (_1650 == 28))) {
      _4237 = true;
      _4239 = _4237;
      _4240 = _4223;
    } else {
      _4234 = (_1650 == 106);
      if (!(_1650 == 19)) {
        _4237 = _4234;
        _4239 = _4237;
        _4240 = _4223;
      } else {
        _4239 = _4234;
        _4240 = true;
      }
    }
    _4247 = float(_3891);
    _4248 = float(_3892);
    _4249 = float(_3893);
    _4251 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1650 == 97) {
      _4263 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4251.x)) >> 2)))) * 0.015873017f);
      _4264 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4251.x) & 2)))) >> 1) + (int)(97));
      _4265 = 0.0f;
      _4266 = 0.0f;
      _4267 = 0.0f;
      _4268 = 0.0f;
    } else {
      _4263 = select(_4226, _4220, 0.0f);
      _4264 = _1650;
      _4265 = _1148;
      _4266 = _1149;
      _4267 = _1150;
      _4268 = _1151;
    }
    _4271 = (_4264 == 40);
    _4275 = float(saturate(_208));
    _4276 = _4275 * _4275;
    _4277 = _4276 * _4276;
    _4278 = _4277 * _4277;
    _4289 = ((_4278 * _4278) * select(((_2423 || (_4239 || _4240)) || _4271), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _107), (_bufferSizeAndInvSize.w * _108)), 0.0f))).y);
    _4294 = _4247 - (_4289 * _4247);
    _4295 = (_4289 * (1.0f - _4248)) + _4248;
    _4296 = _4249 - (_4289 * _4249);
    _4298 = rsqrt(dot(float3(_4294, _4295, _4296), float3(_4294, _4295, _4296)));  // [sem: invLength]
    _4299 = _4294 * _4298;
    _4300 = _4295 * _4298;
    _4301 = _4296 * _4298;
    _4304 = (_4264 == 37) || (_4264 == 55);
    _4306 = select((_4226 || _4304), 0.0f, _4220);
    _4307 = (_4264 == 52);
    if (_4307) {
      _4314 = saturate(((_4210 + _4209) + _4211) * 1.2f);  // [sem: expr_sat]
    } else {
      _4314 = 1.0f;  // [sem: expr_sat]
    }
    _4320 = (0.7f / min(max(max(max(_4209, _4210), _4211), 0.01f), 0.7f)) * _4314;
    _4330 = (((_4320 * _4209) + -0.04f) * _4306) + 0.04f;
    _4331 = (((_4320 * _4210) + -0.04f) * _4306) + 0.04f;
    _4332 = (((_4320 * _4211) + -0.04f) * _4306) + 0.04f;
    _4333 = float(_3843);
    _4334 = _4264 & -2;
    _4335 = (_4334 == 64);
    _4338 = ((((int)(uint)(_4335)) & _3314) == 0);
    if (_4338) {
      _4351 = saturate(exp2((_4333 * _4333) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4351 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _4352 = select(_3334, 1.0f, _4351);
    if (_4335) {
      _4358 = (_4352 * _4330);
      _4359 = (_4352 * _4331);
      _4360 = (_4352 * _4332);
    } else {
      _4358 = _4330;
      _4359 = _4331;
      _4360 = _4332;
    }
    _4361 = _4219 * _4219;
    _4362 = _4361 * _4361;
    _4364 = ((uint)((int)(_4264) + (int)(-97)) < (uint)2);
    _4366 = select(_4364, 0.5f, (_4219 * 0.60009766f));
    _4367 = _4366 * _4366;
    _4368 = _4367 * _4367;
    if (!((_4264 == 98) || (_4334 == 96))) {
      if ((uint)((int)(_4264) + (int)(-105)) < (uint)2) {
        _4384 = _188;
        _4387 = _4384;
        _4388 = (_4264 == 7);
      } else {
        if ((uint)_4264 > (uint)11) {
          if (!(((uint)_4264 < (uint)21) || (_4264 == 107))) {
            _4384 = false;
            _4387 = _4384;
            _4388 = (_4264 == 7);
          } else {
            _4387 = false;
            _4388 = true;
          }
        } else {
          if (!(_4264 == 6)) {
            _4384 = false;
            _4387 = _4384;
            _4388 = (_4264 == 7);
          } else {
            _4387 = false;
            _4388 = true;
          }
        }
      }
    } else {
      _4384 = true;
      _4387 = _4384;
      _4388 = (_4264 == 7);
    }
    _4393 = exp2(log2(float(_3852.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3896) || ((!(_3896)) && (_sunDirection.y > _moonDirection.y))) {
      _4405 = _sunDirection.x;
      _4406 = _sunDirection.y;
      _4407 = _sunDirection.z;
    } else {
      _4405 = _moonDirection.x;
      _4406 = _moonDirection.y;
      _4407 = _moonDirection.z;
    }
    _4408 = _lightingParams.x * _3992;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4187/_4188/_4189 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4409 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4187 * _4408) : ((((_4187 * 0.61312f) + (_4188 * 0.33951f)) + (_4189 * 0.04737f)) * _4408);
    _4410 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4188 * _4408) : ((((_4187 * 0.0702f) + (_4188 * 0.91636f)) + (_4189 * 0.01345f)) * _4408);
    _4411 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4189 * _4408) : ((((_4187 * 0.02062f) + (_4188 * 0.10958f)) + (_4189 * 0.8698f)) * _4408);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4412 = _4405 - _1080;
    _4413 = _4406 - _1081;
    _4414 = _4407 - _1082;
    _4416 = rsqrt(dot(float3(_4412, _4413, _4414), float3(_4412, _4413, _4414)));  // [sem: invLength]
    _4417 = _4416 * _4412;
    _4418 = _4416 * _4413;
    _4419 = _4416 * _4414;
    _4420 = dot(float3(float(select(_1718, _207, _3891)), float(select(_1718, _208, _3892)), float(select(_1718, _209, _3893))), float3(_4405, _4406, _4407));
    _4421 = dot(float3(_4299, _4300, _4301), float3(_4405, _4406, _4407));
    _4423 = saturate(dot(float3(_4299, _4300, _4301), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
    _4425 = saturate(dot(float3(_4299, _4300, _4301), float3(_4417, _4418, _4419)));  // [sem: expr_sat]
    _4426 = dot(float3(_1764, _1765, _1766), float3(_4417, _4418, _4419));
    _4428 = saturate(dot(float3(_4405, _4406, _4407), float3(_4417, _4418, _4419)));  // [sem: expr_sat]
    _4429 = (_4334 == 66);
    _4430 = (_4264 == 53);
    _4431 = _4430 || _4429;
    if (_4431) {
      _4433 = max(0.05f, _4219);
      if (_4430) {
        _4448 = (((asfloat(_globalLightParams.z) * _4219) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
      } else {
        _4448 = _bevelParams.y;
      }
      _4462 = _2681 + 1.0f;
      _4466 = (_1645 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4471 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1649 * _3337) - (_1648 * _3338)), ((_1647 * _3338) - (_1649 * _3336)), ((_1648 * _3336) - (_1647 * _3337)))) * 2.0f) / _4462) * _4466), (((dot(float3(_1075, _1076, _1077), float3(_1647, _1648, _1649)) * 0.5f) / _4462) * _4466)), 0.0f);
      _4478 = saturate((_4219 * 2.0f) + (_1645 * 0.5f));  // [sem: expr_sat]
      _4479 = _4471.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4480 = _4471.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4481 = _4471.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4492 = dot(float3(_1647, _1648, _1649), float3(_4405, _4406, _4407));
      _4493 = dot(float3(_1647, _1648, _1649), float3(_1764, _1765, _1766));
      _4499 = cos(abs(asin(_4493) - asin(_4492)) * 0.5f);
      _4503 = _4405 - (_4492 * _1647);
      _4504 = _4406 - (_4492 * _1648);
      _4505 = _4407 - (_4492 * _1649);
      _4509 = _1764 - (_4493 * _1647);
      _4510 = _1765 - (_4493 * _1648);
      _4511 = _1766 - (_4493 * _1649);
      // [sem: invLength]
      _4518 = rsqrt((dot(float3(_4509, _4510, _4511), float3(_4509, _4510, _4511)) * dot(float3(_4503, _4504, _4505), float3(_4503, _4504, _4505))) + 0.0001f) * dot(float3(_4503, _4504, _4505), float3(_4509, _4510, _4511));
      _4522 = sqrt(saturate((_4518 * 0.5f) + 0.5f));
      _4531 = _4433 * _4433;
      _4540 = saturate(_variableRateShadingParams.z * _4531);  // [sem: expr_sat]
      _4543 = saturate(_variableRateShadingParams.w * _4531);  // [sem: expr_sat]
      _4544 = _4433 * 0.4f;
      _4545 = log2(_4209);
      _4546 = log2(_4210);
      _4547 = log2(_4211);
      _4551 = _4493 + _4492;
      _4552 = _4551 - (_debugNormal.x * _4448);
      _4553 = _4522 * 1.4142135f;
      _4554 = saturate(asfloat(_globalLightParams.y) * _4531) * _4553;
      _4556 = (_4552 * _4552) * -0.5f;
      _4562 = exp2((_4556 / (_4554 * _4554)) * 1.442695f) / (_4554 * 2.5066283f);
      _4568 = 1.0f - sqrt(saturate((dot(float3(_1764, _1765, _1766), float3(_4405, _4406, _4407)) * 0.5f) + 0.5f));
      _4569 = _4568 * _4568;
      _4575 = (_4522 * 0.25f) * (((_4569 * _4569) * (_4568 * 0.9534794f)) + 0.046520565f);
      if (_4264 == 66) {
        _4578 = (_4544 * _4544) * _4553;
        _4590 = (((exp2((_4556 / (_4578 * _4578)) * 1.442695f) / (_4578 * 2.5066283f)) + _4562) * _4575);
      } else {
        _4590 = (_4575 * _4562);
      }
      _4594 = _4551 - _4448;
      _4603 = 1.0f / ((1.19f / _4499) + (_4499 * 0.36f));
      _4608 = ((_4603 * (0.6f - (_4518 * 0.8f))) + 1.0f) * _4522;
      _4614 = 1.0f - (sqrt(saturate(1.0f - (_4608 * _4608))) * _4499);
      _4615 = _4614 * _4614;
      _4619 = 0.9534794f - ((_4615 * _4615) * (_4614 * 0.9534794f));
      _4620 = _4603 * _4608;
      _4625 = (sqrt(1.0f - (_4620 * _4620)) * 0.5f) / _4499;
      _4637 = ((_4619 * _4619) * (exp2((((_4594 * _4594) * -0.5f) / (_4540 * _4540)) * 1.442695f) / (_4540 * 2.5066283f))) * exp2(-5.741926f - (_4518 * 5.265837f));
      _4641 = _4551 - (_debugNormal.y * _4448);
      _4651 = 1.0f - (_4499 * 0.5f);
      _4652 = _4651 * _4651;
      _4656 = (_4652 * _4652) * (0.9534794f - (_4499 * 0.4767397f));
      _4658 = 0.9534794f - _4656;
      _4659 = 0.8f / _4499;
      _4675 = (((_4658 * _4658) * (_4656 + 0.046520565f)) * (exp2((((_4641 * _4641) * -0.5f) / (_4543 * _4543)) * 1.442695f) / (_4543 * 2.5066283f))) * exp2((_4518 * 24.525816f) + -24.208424f);
      _4682 = saturate(_4421);  // [sem: _4421_sat]
      _4692 = -0.0f - _4682;
      _4703 = saturate((_4421 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4708 = max(0.001f, dot(float3(_4209, _4210, _4211), float3(0.3f, 0.59f, 0.11f)));
      _4727 = ((((1.0f - abs(_4421)) - _4703) * 0.33f) + _4703) * 0.07957747f;
      _4729 = (exp2(log2(_4209 / _4708) * (1.0f - _3857)) * _4727) * sqrt(_4209);
      _4731 = (exp2(log2(_4210 / _4708) * (1.0f - _3858)) * _4727) * sqrt(_4210);
      _4733 = (exp2(log2(_4211 / _4708) * (1.0f - _3859)) * _4727) * sqrt(_4211);
      _4740 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4675 * exp2(log2(exp2(_4545)) * _4659)) + (_4637 * exp2(_4625 * _4545))) * _4692)))));
      _4741 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4675 * exp2(log2(exp2(_4546)) * _4659)) + (_4637 * exp2(_4625 * _4546))) * _4692)))));
      _4742 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4675 * exp2(log2(exp2(_4547)) * _4659)) + (_4637 * exp2(_4625 * _4547))) * _4692)))));
      _4752 = -0.0f - min(0.0f, ((_3857 * 0.31830987f) * min(0.0f, (-0.0f - ((_4590 * (lerp(_4479, 1.0f, _4478))) * _4682)))));
      _4753 = -0.0f - min(0.0f, ((_3858 * 0.31830987f) * min(0.0f, (-0.0f - ((_4590 * (lerp(_4480, 1.0f, _4478))) * _4682)))));
      _4754 = -0.0f - min(0.0f, ((_3859 * 0.31830987f) * min(0.0f, (-0.0f - ((_4590 * (lerp(_4481, 1.0f, _4478))) * _4682)))));
      if (!_4429) {
        _4756 = _4740;
        _4757 = _4741;
        _4758 = _4742;
        _4759 = _4752;
        _4760 = _4753;
        _4761 = _4754;
        _4762 = _4729;
        _4763 = _4731;
        _4764 = _4733;
        if (!_4430) {
          _4766 = (_4264 == 33);
          _4767 = (_4264 == 54);
          _4768 = _4766 || _4767;
          if (_4768) {
            _4783 = (saturate(_4420) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4268) + 1.0f);
            _4789 = max(dot(float3(_4209, _4210, _4211), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4790 = sqrt(_4209);
            _4791 = sqrt(_4210);
            _4792 = sqrt(_4211);
            _4793 = _4790 - _4789;
            _4794 = _4791 - _4789;
            _4795 = _4792 - _4789;
            _4802 = saturate(1.0f - (pow(_4423, 4.0f)));  // [sem: expr_sat]
            _4815 = (((_4794 * _4265) + _4789) + ((_4794 * (_4268 - _4265)) * _4802)) * _4266;
            _4818 = saturate(1.0f - saturate(_4426));  // [sem: expr_sat]
            _4819 = _4818 * _4818;
            _4821 = (_4819 * _4819) * _4818;
            _4824 = _4821 * saturate(_4815 * 50.0f);
            _4825 = 1.0f - _4821;
            _4826 = _4825 * _4266;
            _4830 = (_4826 * (((_4793 * _4265) + _4789) + (_4802 * (_4793 * (_4268 - _4265))))) + _4824;
            _4831 = (_4825 * _4815) + _4824;
            _4832 = (_4826 * (((_4795 * _4265) + _4789) + ((_4795 * (_4268 - _4265)) * _4802))) + _4824;
            _4833 = min(_4425, 0.9999f);
            _4834 = _4833 * _4833;
            _4835 = 1.0f - _4834;
            _4847 = (((exp2(((-0.0f - _4834) / (_4835 * _4362)) * 1.442695f) * 4.0f) / (_4835 * _4835)) + 1.0f) / ((_4362 * 12.566371f) + 3.1415927f);
            _4851 = ((_4423 + _4421) - (_4423 * _4421)) * 4.0f;
            _4855 = (_4830 * _4847) / _4851;
            _4856 = (_4831 * _4847) / _4851;
            _4857 = (_4832 * _4847) / _4851;
            _4858 = 1.0f - _4361;
            _4870 = (((_4425 * _4362) - _4425) * _4425) + 1.0f;
            _4874 = (_4362 / ((_4870 * _4870) * 3.1415927f)) * (0.5f / ((((_4423 * _4858) + _4361) * _4420) + (_4423 * ((_4420 * _4858) + _4361))));
            _4890 = saturate(_4421);  // [sem: _4421_sat]
            _4895 = (_4267 * 1.5f) + 2.5f;
            _4896 = _4895 * _4895;
            _4906 = (max(0.0f, (0.3f - _4420)) * 0.25f) * ((exp2(_4896 * -0.48089835f) * 3.0f) + exp2(_4896 * -1.442695f));
            _4931 = (((1.0f - _4268) * 0.4774648f) * saturate(_4267)) * saturate((pow(_4425, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4420))) * 3.0f));
            _4936 = (_4931 * _4790);
            _4937 = (_4931 * _4791);
            _4938 = (_4931 * _4792);
            _4939 = ((((max((_4874 * _4830), 0.0f) - _4855) * _4265) + _4855) * _4890);
            _4940 = ((((max((_4874 * _4831), 0.0f) - _4856) * _4265) + _4856) * _4890);
            _4941 = ((((max((_4874 * _4832), 0.0f) - _4857) * _4265) + _4857) * _4890);
            _4942 = (((_4790 * _3857) * _4906) + _4783);
            _4943 = (((_4791 * _3858) * _4906) + _4783);
            _4944 = (((_4792 * _3859) * _4906) + _4783);
            if (!_4766) {
              if (_4767) {
                _5108 = _4759;
                _5109 = _4760;
                _5110 = _4761;
                _5111 = _4762;
                _5112 = _4763;
                _5113 = _4764;
                if (_4304) {
                  _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                  _5120 = _1764 - (_5116 * _4299);
                  _5121 = _1765 - (_5116 * _4300);
                  _5122 = _1766 - (_5116 * _4301);
                  _5123 = _4405 - _5120;
                  _5124 = _4406 - _5121;
                  _5125 = _4407 - _5122;
                  _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                  _5128 = _5123 * _5127;
                  _5129 = _5124 * _5127;
                  _5130 = _5125 * _5127;
                  _5131 = -0.0f - _5120;
                  _5132 = -0.0f - _5121;
                  _5133 = -0.0f - _5122;
                  _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                  _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                  _5139 = saturate(_4421);  // [sem: _4421_sat]
                  _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                  _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                  _5179 = _5111;
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                  _5183 = _5137;
                  _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                  _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                  _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                } else {
                  _5179 = _5111;
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = _4426;
                  _5183 = _4425;
                  _5184 = _5108;
                  _5185 = _5109;
                  _5186 = _5110;
                }
              } else {
                _4947 = saturate(_4420);  // [sem: _4420_sat]
                _4948 = 1.0f - _4362;
                _4949 = 1.0f - _4428;
                _4950 = _4949 * _4949;
                _4953 = ((_4950 * _4950) * _4949) + _4428;
                _4954 = 1.0f - _4947;
                _4955 = _4954 * _4954;
                _4960 = 1.0f - _4423;
                _4961 = _4960 * _4960;
                _4988 = (_4947 * 0.31830987f) * ((((_4428 * ((((_4948 * 34.5f) + -59.0f) * _4948) + 24.5f)) * exp2(-0.0f - (max(((_4948 * 73.2f) + -21.2f), 8.9f) * sqrt(_4425)))) + _4953) + ((((1.0f - ((_4955 * _4955) * (_4954 * 0.75f))) * (1.0f - ((_4961 * _4961) * (_4960 * 0.75f)))) - _4953) * saturate((_4948 * 2.2f) + -0.5f)));
                _4991 = saturate(1.0f - saturate(_4426));  // [sem: expr_sat]
                _4992 = _4991 * _4991;
                _4994 = (_4992 * _4992) * _4991;
                _4997 = _4994 * saturate(_4359 * 50.0f);
                _4998 = 1.0f - _4994;
                _5002 = (_4998 * _4358) + _4997;
                _5003 = (_4998 * _4359) + _4997;
                _5004 = (_4998 * _4360) + _4997;
                if (!(_4264 == 29)) {
                  _5006 = saturate(_4421);  // [sem: _4421_sat]
                  _5007 = 1.0f - _4361;
                  _5019 = (((_4425 * _4362) - _4425) * _4425) + 1.0f;
                  _5023 = (_4362 / ((_5019 * _5019) * 3.1415927f)) * (0.5f / ((((_4423 * _5007) + _4361) * _4421) + (_4423 * ((_4421 * _5007) + _4361))));
                  _5034 = (max((_5023 * _5002), 0.0f) * _5006);
                  _5035 = (max((_5023 * _5003), 0.0f) * _5006);
                  _5036 = (max((_5023 * _5004), 0.0f) * _5006);
                } else {
                  _5034 = 0.0f;
                  _5035 = 0.0f;
                  _5036 = 0.0f;
                }
                if (_4335) {
                  if (_4264 == 65) {
                    _5080 = _5034;
                    _5081 = _5035;
                    _5082 = _5036;
                    _5085 = max(1e-06f, _exposure2.x);
                    _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                    _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                    _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                    _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                    _5182 = _4426;
                    _5183 = _4425;
                    _5184 = _5080;
                    _5185 = _5081;
                    _5186 = _5082;
                  } else {
                    _5044 = 1.0f - _4367;
                    _5056 = (((_4425 * _4368) - _4425) * _4425) + 1.0f;
                    _5060 = (_4368 / ((_5056 * _5056) * 3.1415927f)) * (0.5f / ((((_4423 * _5044) + _4367) * _4421) + (_4423 * ((_4421 * _5044) + _4367))));
                    _5067 = saturate(_4421) * 0.39990234f;
                    _5075 = ((max((_5060 * _5002), 0.0f) * _5067) + (_5034 * 0.60009766f));
                    _5076 = ((max((_5060 * _5003), 0.0f) * _5067) + (_5035 * 0.60009766f));
                    _5077 = ((max((_5060 * _5004), 0.0f) * _5067) + (_5036 * 0.60009766f));
                    if (_4264 == 65) {
                      _5080 = _5075;
                      _5081 = _5076;
                      _5082 = _5077;
                      _5085 = max(1e-06f, _exposure2.x);
                      _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                      _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                      _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                      _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                      _5182 = _4426;
                      _5183 = _4425;
                      _5184 = _5080;
                      _5185 = _5081;
                      _5186 = _5082;
                    } else {
                      _5108 = _5075;
                      _5109 = _5076;
                      _5110 = _5077;
                      _5111 = _4988;
                      _5112 = _4988;
                      _5113 = _4988;
                      if (_4304) {
                        _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                        _5120 = _1764 - (_5116 * _4299);
                        _5121 = _1765 - (_5116 * _4300);
                        _5122 = _1766 - (_5116 * _4301);
                        _5123 = _4405 - _5120;
                        _5124 = _4406 - _5121;
                        _5125 = _4407 - _5122;
                        _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                        _5128 = _5123 * _5127;
                        _5129 = _5124 * _5127;
                        _5130 = _5125 * _5127;
                        _5131 = -0.0f - _5120;
                        _5132 = -0.0f - _5121;
                        _5133 = -0.0f - _5122;
                        _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                        _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                        _5139 = saturate(_4421);  // [sem: _4421_sat]
                        _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                        _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                        _5179 = _5111;
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                        _5183 = _5137;
                        _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                        _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                        _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                      } else {
                        _5179 = _5111;
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _4426;
                        _5183 = _4425;
                        _5184 = _5108;
                        _5185 = _5109;
                        _5186 = _5110;
                      }
                    }
                  }
                } else {
                  _5075 = _5034;
                  _5076 = _5035;
                  _5077 = _5036;
                  if (_4264 == 65) {
                    _5080 = _5075;
                    _5081 = _5076;
                    _5082 = _5077;
                    _5085 = max(1e-06f, _exposure2.x);
                    _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                    _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                    _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                    _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                    _5182 = _4426;
                    _5183 = _4425;
                    _5184 = _5080;
                    _5185 = _5081;
                    _5186 = _5082;
                  } else {
                    _5108 = _5075;
                    _5109 = _5076;
                    _5110 = _5077;
                    _5111 = _4988;
                    _5112 = _4988;
                    _5113 = _4988;
                    if (_4304) {
                      _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                      _5120 = _1764 - (_5116 * _4299);
                      _5121 = _1765 - (_5116 * _4300);
                      _5122 = _1766 - (_5116 * _4301);
                      _5123 = _4405 - _5120;
                      _5124 = _4406 - _5121;
                      _5125 = _4407 - _5122;
                      _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                      _5128 = _5123 * _5127;
                      _5129 = _5124 * _5127;
                      _5130 = _5125 * _5127;
                      _5131 = -0.0f - _5120;
                      _5132 = -0.0f - _5121;
                      _5133 = -0.0f - _5122;
                      _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                      _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                      _5139 = saturate(_4421);  // [sem: _4421_sat]
                      _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                      _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                      _5179 = _5111;
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                      _5183 = _5137;
                      _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                      _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                      _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                    } else {
                      _5179 = _5111;
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _4426;
                      _5183 = _4425;
                      _5184 = _5108;
                      _5185 = _5109;
                      _5186 = _5110;
                    }
                  }
                }
              }
            } else {
              _5179 = _4762;
              _5180 = _4763;
              _5181 = _4764;
              _5182 = _4426;
              _5183 = _4425;
              _5184 = _4759;
              _5185 = _4760;
              _5186 = _4761;
            }
            _5208 = select(_4768, _4939, _5184) * _3857;
            _5209 = select(_4768, _4940, _5185) * _3858;
            _5210 = select(_4768, _4941, _5186) * _3859;
            _5218 = _5182;
            _5219 = _5183;
            _5220 = select(_4768, 0.0f, _4756);
            _5221 = select(_4768, 0.0f, _4757);
            _5222 = select(_4768, 0.0f, _4758);
            _5223 = select(_4768, (_5208 + _4936), _5208);
            _5224 = select(_4768, (_5209 + _4937), _5209);
            _5225 = select(_4768, (_5210 + _4938), _5210);
            _5226 = (select(_4768, _4942, (-0.0f - min(-0.0f, (-0.0f - _5179)))) * _3857);
            _5227 = (select(_4768, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
            _5228 = (select(_4768, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
          } else {
            if ((_4420 > 0.0f) || (_4421 > 0.0f)) {
              _4936 = 0.0f;
              _4937 = 0.0f;
              _4938 = 0.0f;
              _4939 = 0.0f;
              _4940 = 0.0f;
              _4941 = 0.0f;
              _4942 = 0.0f;
              _4943 = 0.0f;
              _4944 = 0.0f;
              if (!_4766) {
                if (_4767) {
                  _5108 = _4759;
                  _5109 = _4760;
                  _5110 = _4761;
                  _5111 = _4762;
                  _5112 = _4763;
                  _5113 = _4764;
                  if (_4304) {
                    _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                    _5120 = _1764 - (_5116 * _4299);
                    _5121 = _1765 - (_5116 * _4300);
                    _5122 = _1766 - (_5116 * _4301);
                    _5123 = _4405 - _5120;
                    _5124 = _4406 - _5121;
                    _5125 = _4407 - _5122;
                    _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                    _5128 = _5123 * _5127;
                    _5129 = _5124 * _5127;
                    _5130 = _5125 * _5127;
                    _5131 = -0.0f - _5120;
                    _5132 = -0.0f - _5121;
                    _5133 = -0.0f - _5122;
                    _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                    _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                    _5139 = saturate(_4421);  // [sem: _4421_sat]
                    _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                    _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                    _5179 = _5111;
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                    _5183 = _5137;
                    _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                    _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                    _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                  } else {
                    _5179 = _5111;
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = _4426;
                    _5183 = _4425;
                    _5184 = _5108;
                    _5185 = _5109;
                    _5186 = _5110;
                  }
                } else {
                  _4947 = saturate(_4420);  // [sem: _4420_sat]
                  _4948 = 1.0f - _4362;
                  _4949 = 1.0f - _4428;
                  _4950 = _4949 * _4949;
                  _4953 = ((_4950 * _4950) * _4949) + _4428;
                  _4954 = 1.0f - _4947;
                  _4955 = _4954 * _4954;
                  _4960 = 1.0f - _4423;
                  _4961 = _4960 * _4960;
                  _4988 = (_4947 * 0.31830987f) * ((((_4428 * ((((_4948 * 34.5f) + -59.0f) * _4948) + 24.5f)) * exp2(-0.0f - (max(((_4948 * 73.2f) + -21.2f), 8.9f) * sqrt(_4425)))) + _4953) + ((((1.0f - ((_4955 * _4955) * (_4954 * 0.75f))) * (1.0f - ((_4961 * _4961) * (_4960 * 0.75f)))) - _4953) * saturate((_4948 * 2.2f) + -0.5f)));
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
                  if (FOLIAGE_TRANSMISSION > 0.0f && (((uint)(_120 - 12) < 7u))) {
                    // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                    //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                    //              transmission term keeps the base normal that _4420 was derived from.
                    float3 _rndx_ftBaseN = float3(float(select(_1718, _207, _3891)), float(select(_1718, _208, _3892)), float(select(_1718, _209, _3893)));
                    FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                        float3(_1764, _1765, _1766),
                        float3(_4405, _4406, _4407),
                        _rndx_ftBaseN,
                        _4420,
                        float3(_4209, _4210, _4211),
                        float3(_4187, _4188, _4189),
                        float3(_4409, _4410, _4411),
                        FOLIAGE_TRANSMISSION_THICKNESS);
                    _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                    _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                    _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                    if (_rndx_ftResult.diffuseScale > 0.0f) {
                      _4988 *= _rndx_ftResult.diffuseScale;
                    } else {
                      float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                      _4988 = max(0.0f, (_4420 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                    }
                  }
                  // RenoDX: <<< [Patch: FoliageTransmission]
                  _4991 = saturate(1.0f - saturate(_4426));  // [sem: expr_sat]
                  _4992 = _4991 * _4991;
                  _4994 = (_4992 * _4992) * _4991;
                  _4997 = _4994 * saturate(_4359 * 50.0f);
                  _4998 = 1.0f - _4994;
                  _5002 = (_4998 * _4358) + _4997;
                  _5003 = (_4998 * _4359) + _4997;
                  _5004 = (_4998 * _4360) + _4997;
                  if (!(_4264 == 29)) {
                    _5006 = saturate(_4421);  // [sem: _4421_sat]
                    _5007 = 1.0f - _4361;
                    _5019 = (((_4425 * _4362) - _4425) * _4425) + 1.0f;
                    _5023 = (_4362 / ((_5019 * _5019) * 3.1415927f)) * (0.5f / ((((_4423 * _5007) + _4361) * _4421) + (_4423 * ((_4421 * _5007) + _4361))));
                    _5034 = (max((_5023 * _5002), 0.0f) * _5006);
                    _5035 = (max((_5023 * _5003), 0.0f) * _5006);
                    _5036 = (max((_5023 * _5004), 0.0f) * _5006);
                  } else {
                    _5034 = 0.0f;
                    _5035 = 0.0f;
                    _5036 = 0.0f;
                  }
                  if (_4335) {
                    if (_4264 == 65) {
                      _5080 = _5034;
                      _5081 = _5035;
                      _5082 = _5036;
                      _5085 = max(1e-06f, _exposure2.x);
                      _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                      _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                      _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                      _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                      _5182 = _4426;
                      _5183 = _4425;
                      _5184 = _5080;
                      _5185 = _5081;
                      _5186 = _5082;
                    } else {
                      _5044 = 1.0f - _4367;
                      _5056 = (((_4425 * _4368) - _4425) * _4425) + 1.0f;
                      _5060 = (_4368 / ((_5056 * _5056) * 3.1415927f)) * (0.5f / ((((_4423 * _5044) + _4367) * _4421) + (_4423 * ((_4421 * _5044) + _4367))));
                      _5067 = saturate(_4421) * 0.39990234f;
                      _5075 = ((max((_5060 * _5002), 0.0f) * _5067) + (_5034 * 0.60009766f));
                      _5076 = ((max((_5060 * _5003), 0.0f) * _5067) + (_5035 * 0.60009766f));
                      _5077 = ((max((_5060 * _5004), 0.0f) * _5067) + (_5036 * 0.60009766f));
                      if (_4264 == 65) {
                        _5080 = _5075;
                        _5081 = _5076;
                        _5082 = _5077;
                        _5085 = max(1e-06f, _exposure2.x);
                        _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                        _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                        _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                        _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                        _5182 = _4426;
                        _5183 = _4425;
                        _5184 = _5080;
                        _5185 = _5081;
                        _5186 = _5082;
                      } else {
                        _5108 = _5075;
                        _5109 = _5076;
                        _5110 = _5077;
                        _5111 = _4988;
                        _5112 = _4988;
                        _5113 = _4988;
                        if (_4304) {
                          _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                          _5120 = _1764 - (_5116 * _4299);
                          _5121 = _1765 - (_5116 * _4300);
                          _5122 = _1766 - (_5116 * _4301);
                          _5123 = _4405 - _5120;
                          _5124 = _4406 - _5121;
                          _5125 = _4407 - _5122;
                          _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                          _5128 = _5123 * _5127;
                          _5129 = _5124 * _5127;
                          _5130 = _5125 * _5127;
                          _5131 = -0.0f - _5120;
                          _5132 = -0.0f - _5121;
                          _5133 = -0.0f - _5122;
                          _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                          _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                          _5139 = saturate(_4421);  // [sem: _4421_sat]
                          _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                          _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                          _5179 = _5111;
                          _5180 = _5112;
                          _5181 = _5113;
                          _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                          _5183 = _5137;
                          _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                          _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                          _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                        } else {
                          _5179 = _5111;
                          _5180 = _5112;
                          _5181 = _5113;
                          _5182 = _4426;
                          _5183 = _4425;
                          _5184 = _5108;
                          _5185 = _5109;
                          _5186 = _5110;
                        }
                      }
                    }
                  } else {
                    _5075 = _5034;
                    _5076 = _5035;
                    _5077 = _5036;
                    if (_4264 == 65) {
                      _5080 = _5075;
                      _5081 = _5076;
                      _5082 = _5077;
                      _5085 = max(1e-06f, _exposure2.x);
                      _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                      _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                      _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                      _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                      _5182 = _4426;
                      _5183 = _4425;
                      _5184 = _5080;
                      _5185 = _5081;
                      _5186 = _5082;
                    } else {
                      _5108 = _5075;
                      _5109 = _5076;
                      _5110 = _5077;
                      _5111 = _4988;
                      _5112 = _4988;
                      _5113 = _4988;
                      if (_4304) {
                        _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                        _5120 = _1764 - (_5116 * _4299);
                        _5121 = _1765 - (_5116 * _4300);
                        _5122 = _1766 - (_5116 * _4301);
                        _5123 = _4405 - _5120;
                        _5124 = _4406 - _5121;
                        _5125 = _4407 - _5122;
                        _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                        _5128 = _5123 * _5127;
                        _5129 = _5124 * _5127;
                        _5130 = _5125 * _5127;
                        _5131 = -0.0f - _5120;
                        _5132 = -0.0f - _5121;
                        _5133 = -0.0f - _5122;
                        _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                        _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                        _5139 = saturate(_4421);  // [sem: _4421_sat]
                        _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                        _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                        _5179 = _5111;
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                        _5183 = _5137;
                        _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                        _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                        _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                      } else {
                        _5179 = _5111;
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _4426;
                        _5183 = _4425;
                        _5184 = _5108;
                        _5185 = _5109;
                        _5186 = _5110;
                      }
                    }
                  }
                }
              } else {
                _5179 = _4762;
                _5180 = _4763;
                _5181 = _4764;
                _5182 = _4426;
                _5183 = _4425;
                _5184 = _4759;
                _5185 = _4760;
                _5186 = _4761;
              }
              _5208 = select(_4768, _4939, _5184) * _3857;
              _5209 = select(_4768, _4940, _5185) * _3858;
              _5210 = select(_4768, _4941, _5186) * _3859;
              _5218 = _5182;
              _5219 = _5183;
              _5220 = select(_4768, 0.0f, _4756);
              _5221 = select(_4768, 0.0f, _4757);
              _5222 = select(_4768, 0.0f, _4758);
              _5223 = select(_4768, (_5208 + _4936), _5208);
              _5224 = select(_4768, (_5209 + _4937), _5209);
              _5225 = select(_4768, (_5210 + _4938), _5210);
              _5226 = (select(_4768, _4942, (-0.0f - min(-0.0f, (-0.0f - _5179)))) * _3857);
              _5227 = (select(_4768, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
              _5228 = (select(_4768, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
            } else {
              _5218 = _4426;
              _5219 = _4425;
              _5220 = _4756;
              _5221 = _4757;
              _5222 = _4758;
              _5223 = _4759;
              _5224 = _4760;
              _5225 = _4761;
              _5226 = _4762;
              _5227 = _4763;
              _5228 = _4764;
            }
          }
        } else {
          _5218 = _4426;
          _5219 = _4425;
          _5220 = _4756;
          _5221 = _4757;
          _5222 = _4758;
          _5223 = _4759;
          _5224 = _4760;
          _5225 = _4761;
          _5226 = _4762;
          _5227 = _4763;
          _5228 = _4764;
        }
      } else {
        _5218 = _4426;
        _5219 = _4425;
        _5220 = _4740;
        _5221 = _4741;
        _5222 = _4742;
        _5223 = _4752;
        _5224 = _4753;
        _5225 = _4754;
        _5226 = _4729;
        _5227 = _4731;
        _5228 = _4733;
      }
    } else {
      _4756 = 0.0f;
      _4757 = 0.0f;
      _4758 = 0.0f;
      _4759 = 0.0f;
      _4760 = 0.0f;
      _4761 = 0.0f;
      _4762 = 0.0f;
      _4763 = 0.0f;
      _4764 = 0.0f;
      if (!_4430) {
        _4766 = (_4264 == 33);
        _4767 = (_4264 == 54);
        _4768 = _4766 || _4767;
        if (_4768) {
          _4783 = (saturate(_4420) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4268) + 1.0f);
          _4789 = max(dot(float3(_4209, _4210, _4211), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4790 = sqrt(_4209);
          _4791 = sqrt(_4210);
          _4792 = sqrt(_4211);
          _4793 = _4790 - _4789;
          _4794 = _4791 - _4789;
          _4795 = _4792 - _4789;
          _4802 = saturate(1.0f - (pow(_4423, 4.0f)));  // [sem: expr_sat]
          _4815 = (((_4794 * _4265) + _4789) + ((_4794 * (_4268 - _4265)) * _4802)) * _4266;
          _4818 = saturate(1.0f - saturate(_4426));  // [sem: expr_sat]
          _4819 = _4818 * _4818;
          _4821 = (_4819 * _4819) * _4818;
          _4824 = _4821 * saturate(_4815 * 50.0f);
          _4825 = 1.0f - _4821;
          _4826 = _4825 * _4266;
          _4830 = (_4826 * (((_4793 * _4265) + _4789) + (_4802 * (_4793 * (_4268 - _4265))))) + _4824;
          _4831 = (_4825 * _4815) + _4824;
          _4832 = (_4826 * (((_4795 * _4265) + _4789) + ((_4795 * (_4268 - _4265)) * _4802))) + _4824;
          _4833 = min(_4425, 0.9999f);
          _4834 = _4833 * _4833;
          _4835 = 1.0f - _4834;
          _4847 = (((exp2(((-0.0f - _4834) / (_4835 * _4362)) * 1.442695f) * 4.0f) / (_4835 * _4835)) + 1.0f) / ((_4362 * 12.566371f) + 3.1415927f);
          _4851 = ((_4423 + _4421) - (_4423 * _4421)) * 4.0f;
          _4855 = (_4830 * _4847) / _4851;
          _4856 = (_4831 * _4847) / _4851;
          _4857 = (_4832 * _4847) / _4851;
          _4858 = 1.0f - _4361;
          _4870 = (((_4425 * _4362) - _4425) * _4425) + 1.0f;
          _4874 = (_4362 / ((_4870 * _4870) * 3.1415927f)) * (0.5f / ((((_4423 * _4858) + _4361) * _4420) + (_4423 * ((_4420 * _4858) + _4361))));
          _4890 = saturate(_4421);  // [sem: _4421_sat]
          _4895 = (_4267 * 1.5f) + 2.5f;
          _4896 = _4895 * _4895;
          _4906 = (max(0.0f, (0.3f - _4420)) * 0.25f) * ((exp2(_4896 * -0.48089835f) * 3.0f) + exp2(_4896 * -1.442695f));
          _4931 = (((1.0f - _4268) * 0.4774648f) * saturate(_4267)) * saturate((pow(_4425, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4420))) * 3.0f));
          _4936 = (_4931 * _4790);
          _4937 = (_4931 * _4791);
          _4938 = (_4931 * _4792);
          _4939 = ((((max((_4874 * _4830), 0.0f) - _4855) * _4265) + _4855) * _4890);
          _4940 = ((((max((_4874 * _4831), 0.0f) - _4856) * _4265) + _4856) * _4890);
          _4941 = ((((max((_4874 * _4832), 0.0f) - _4857) * _4265) + _4857) * _4890);
          _4942 = (((_4790 * _3857) * _4906) + _4783);
          _4943 = (((_4791 * _3858) * _4906) + _4783);
          _4944 = (((_4792 * _3859) * _4906) + _4783);
          if (!_4766) {
            if (_4767) {
              _5108 = _4759;
              _5109 = _4760;
              _5110 = _4761;
              _5111 = _4762;
              _5112 = _4763;
              _5113 = _4764;
              if (_4304) {
                _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                _5120 = _1764 - (_5116 * _4299);
                _5121 = _1765 - (_5116 * _4300);
                _5122 = _1766 - (_5116 * _4301);
                _5123 = _4405 - _5120;
                _5124 = _4406 - _5121;
                _5125 = _4407 - _5122;
                _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                _5128 = _5123 * _5127;
                _5129 = _5124 * _5127;
                _5130 = _5125 * _5127;
                _5131 = -0.0f - _5120;
                _5132 = -0.0f - _5121;
                _5133 = -0.0f - _5122;
                _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                _5139 = saturate(_4421);  // [sem: _4421_sat]
                _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                _5179 = _5111;
                _5180 = _5112;
                _5181 = _5113;
                _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                _5183 = _5137;
                _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
              } else {
                _5179 = _5111;
                _5180 = _5112;
                _5181 = _5113;
                _5182 = _4426;
                _5183 = _4425;
                _5184 = _5108;
                _5185 = _5109;
                _5186 = _5110;
              }
            } else {
              _4947 = saturate(_4420);  // [sem: _4420_sat]
              _4948 = 1.0f - _4362;
              _4949 = 1.0f - _4428;
              _4950 = _4949 * _4949;
              _4953 = ((_4950 * _4950) * _4949) + _4428;
              _4954 = 1.0f - _4947;
              _4955 = _4954 * _4954;
              _4960 = 1.0f - _4423;
              _4961 = _4960 * _4960;
              _4988 = (_4947 * 0.31830987f) * ((((_4428 * ((((_4948 * 34.5f) + -59.0f) * _4948) + 24.5f)) * exp2(-0.0f - (max(((_4948 * 73.2f) + -21.2f), 8.9f) * sqrt(_4425)))) + _4953) + ((((1.0f - ((_4955 * _4955) * (_4954 * 0.75f))) * (1.0f - ((_4961 * _4961) * (_4960 * 0.75f)))) - _4953) * saturate((_4948 * 2.2f) + -0.5f)));
              _4991 = saturate(1.0f - saturate(_4426));  // [sem: expr_sat]
              _4992 = _4991 * _4991;
              _4994 = (_4992 * _4992) * _4991;
              _4997 = _4994 * saturate(_4359 * 50.0f);
              _4998 = 1.0f - _4994;
              _5002 = (_4998 * _4358) + _4997;
              _5003 = (_4998 * _4359) + _4997;
              _5004 = (_4998 * _4360) + _4997;
              if (!(_4264 == 29)) {
                _5006 = saturate(_4421);  // [sem: _4421_sat]
                _5007 = 1.0f - _4361;
                _5019 = (((_4425 * _4362) - _4425) * _4425) + 1.0f;
                _5023 = (_4362 / ((_5019 * _5019) * 3.1415927f)) * (0.5f / ((((_4423 * _5007) + _4361) * _4421) + (_4423 * ((_4421 * _5007) + _4361))));
                _5034 = (max((_5023 * _5002), 0.0f) * _5006);
                _5035 = (max((_5023 * _5003), 0.0f) * _5006);
                _5036 = (max((_5023 * _5004), 0.0f) * _5006);
              } else {
                _5034 = 0.0f;
                _5035 = 0.0f;
                _5036 = 0.0f;
              }
              if (_4335) {
                if (_4264 == 65) {
                  _5080 = _5034;
                  _5081 = _5035;
                  _5082 = _5036;
                  _5085 = max(1e-06f, _exposure2.x);
                  _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                  _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                  _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                  _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                  _5182 = _4426;
                  _5183 = _4425;
                  _5184 = _5080;
                  _5185 = _5081;
                  _5186 = _5082;
                } else {
                  _5044 = 1.0f - _4367;
                  _5056 = (((_4425 * _4368) - _4425) * _4425) + 1.0f;
                  _5060 = (_4368 / ((_5056 * _5056) * 3.1415927f)) * (0.5f / ((((_4423 * _5044) + _4367) * _4421) + (_4423 * ((_4421 * _5044) + _4367))));
                  _5067 = saturate(_4421) * 0.39990234f;
                  _5075 = ((max((_5060 * _5002), 0.0f) * _5067) + (_5034 * 0.60009766f));
                  _5076 = ((max((_5060 * _5003), 0.0f) * _5067) + (_5035 * 0.60009766f));
                  _5077 = ((max((_5060 * _5004), 0.0f) * _5067) + (_5036 * 0.60009766f));
                  if (_4264 == 65) {
                    _5080 = _5075;
                    _5081 = _5076;
                    _5082 = _5077;
                    _5085 = max(1e-06f, _exposure2.x);
                    _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                    _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                    _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                    _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                    _5182 = _4426;
                    _5183 = _4425;
                    _5184 = _5080;
                    _5185 = _5081;
                    _5186 = _5082;
                  } else {
                    _5108 = _5075;
                    _5109 = _5076;
                    _5110 = _5077;
                    _5111 = _4988;
                    _5112 = _4988;
                    _5113 = _4988;
                    if (_4304) {
                      _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                      _5120 = _1764 - (_5116 * _4299);
                      _5121 = _1765 - (_5116 * _4300);
                      _5122 = _1766 - (_5116 * _4301);
                      _5123 = _4405 - _5120;
                      _5124 = _4406 - _5121;
                      _5125 = _4407 - _5122;
                      _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                      _5128 = _5123 * _5127;
                      _5129 = _5124 * _5127;
                      _5130 = _5125 * _5127;
                      _5131 = -0.0f - _5120;
                      _5132 = -0.0f - _5121;
                      _5133 = -0.0f - _5122;
                      _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                      _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                      _5139 = saturate(_4421);  // [sem: _4421_sat]
                      _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                      _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                      _5179 = _5111;
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                      _5183 = _5137;
                      _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                      _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                      _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                    } else {
                      _5179 = _5111;
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _4426;
                      _5183 = _4425;
                      _5184 = _5108;
                      _5185 = _5109;
                      _5186 = _5110;
                    }
                  }
                }
              } else {
                _5075 = _5034;
                _5076 = _5035;
                _5077 = _5036;
                if (_4264 == 65) {
                  _5080 = _5075;
                  _5081 = _5076;
                  _5082 = _5077;
                  _5085 = max(1e-06f, _exposure2.x);
                  _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                  _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                  _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                  _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                  _5182 = _4426;
                  _5183 = _4425;
                  _5184 = _5080;
                  _5185 = _5081;
                  _5186 = _5082;
                } else {
                  _5108 = _5075;
                  _5109 = _5076;
                  _5110 = _5077;
                  _5111 = _4988;
                  _5112 = _4988;
                  _5113 = _4988;
                  if (_4304) {
                    _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                    _5120 = _1764 - (_5116 * _4299);
                    _5121 = _1765 - (_5116 * _4300);
                    _5122 = _1766 - (_5116 * _4301);
                    _5123 = _4405 - _5120;
                    _5124 = _4406 - _5121;
                    _5125 = _4407 - _5122;
                    _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                    _5128 = _5123 * _5127;
                    _5129 = _5124 * _5127;
                    _5130 = _5125 * _5127;
                    _5131 = -0.0f - _5120;
                    _5132 = -0.0f - _5121;
                    _5133 = -0.0f - _5122;
                    _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                    _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                    _5139 = saturate(_4421);  // [sem: _4421_sat]
                    _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                    _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                    _5179 = _5111;
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                    _5183 = _5137;
                    _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                    _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                    _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                  } else {
                    _5179 = _5111;
                    _5180 = _5112;
                    _5181 = _5113;
                    _5182 = _4426;
                    _5183 = _4425;
                    _5184 = _5108;
                    _5185 = _5109;
                    _5186 = _5110;
                  }
                }
              }
            }
          } else {
            _5179 = _4762;
            _5180 = _4763;
            _5181 = _4764;
            _5182 = _4426;
            _5183 = _4425;
            _5184 = _4759;
            _5185 = _4760;
            _5186 = _4761;
          }
          _5208 = select(_4768, _4939, _5184) * _3857;
          _5209 = select(_4768, _4940, _5185) * _3858;
          _5210 = select(_4768, _4941, _5186) * _3859;
          _5218 = _5182;
          _5219 = _5183;
          _5220 = select(_4768, 0.0f, _4756);
          _5221 = select(_4768, 0.0f, _4757);
          _5222 = select(_4768, 0.0f, _4758);
          _5223 = select(_4768, (_5208 + _4936), _5208);
          _5224 = select(_4768, (_5209 + _4937), _5209);
          _5225 = select(_4768, (_5210 + _4938), _5210);
          _5226 = (select(_4768, _4942, (-0.0f - min(-0.0f, (-0.0f - _5179)))) * _3857);
          _5227 = (select(_4768, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
          _5228 = (select(_4768, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
        } else {
          if ((_4420 > 0.0f) || (_4421 > 0.0f)) {
            _4936 = 0.0f;
            _4937 = 0.0f;
            _4938 = 0.0f;
            _4939 = 0.0f;
            _4940 = 0.0f;
            _4941 = 0.0f;
            _4942 = 0.0f;
            _4943 = 0.0f;
            _4944 = 0.0f;
            if (!_4766) {
              if (_4767) {
                _5108 = _4759;
                _5109 = _4760;
                _5110 = _4761;
                _5111 = _4762;
                _5112 = _4763;
                _5113 = _4764;
                if (_4304) {
                  _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                  _5120 = _1764 - (_5116 * _4299);
                  _5121 = _1765 - (_5116 * _4300);
                  _5122 = _1766 - (_5116 * _4301);
                  _5123 = _4405 - _5120;
                  _5124 = _4406 - _5121;
                  _5125 = _4407 - _5122;
                  _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                  _5128 = _5123 * _5127;
                  _5129 = _5124 * _5127;
                  _5130 = _5125 * _5127;
                  _5131 = -0.0f - _5120;
                  _5132 = -0.0f - _5121;
                  _5133 = -0.0f - _5122;
                  _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                  _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                  _5139 = saturate(_4421);  // [sem: _4421_sat]
                  _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                  _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                  _5179 = _5111;
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                  _5183 = _5137;
                  _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                  _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                  _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                } else {
                  _5179 = _5111;
                  _5180 = _5112;
                  _5181 = _5113;
                  _5182 = _4426;
                  _5183 = _4425;
                  _5184 = _5108;
                  _5185 = _5109;
                  _5186 = _5110;
                }
              } else {
                _4947 = saturate(_4420);  // [sem: _4420_sat]
                _4948 = 1.0f - _4362;
                _4949 = 1.0f - _4428;
                _4950 = _4949 * _4949;
                _4953 = ((_4950 * _4950) * _4949) + _4428;
                _4954 = 1.0f - _4947;
                _4955 = _4954 * _4954;
                _4960 = 1.0f - _4423;
                _4961 = _4960 * _4960;
                _4988 = (_4947 * 0.31830987f) * ((((_4428 * ((((_4948 * 34.5f) + -59.0f) * _4948) + 24.5f)) * exp2(-0.0f - (max(((_4948 * 73.2f) + -21.2f), 8.9f) * sqrt(_4425)))) + _4953) + ((((1.0f - ((_4955 * _4955) * (_4954 * 0.75f))) * (1.0f - ((_4961 * _4961) * (_4960 * 0.75f)))) - _4953) * saturate((_4948 * 2.2f) + -0.5f)));
                _4991 = saturate(1.0f - saturate(_4426));  // [sem: expr_sat]
                _4992 = _4991 * _4991;
                _4994 = (_4992 * _4992) * _4991;
                _4997 = _4994 * saturate(_4359 * 50.0f);
                _4998 = 1.0f - _4994;
                _5002 = (_4998 * _4358) + _4997;
                _5003 = (_4998 * _4359) + _4997;
                _5004 = (_4998 * _4360) + _4997;
                if (!(_4264 == 29)) {
                  _5006 = saturate(_4421);  // [sem: _4421_sat]
                  _5007 = 1.0f - _4361;
                  _5019 = (((_4425 * _4362) - _4425) * _4425) + 1.0f;
                  _5023 = (_4362 / ((_5019 * _5019) * 3.1415927f)) * (0.5f / ((((_4423 * _5007) + _4361) * _4421) + (_4423 * ((_4421 * _5007) + _4361))));
                  _5034 = (max((_5023 * _5002), 0.0f) * _5006);
                  _5035 = (max((_5023 * _5003), 0.0f) * _5006);
                  _5036 = (max((_5023 * _5004), 0.0f) * _5006);
                } else {
                  _5034 = 0.0f;
                  _5035 = 0.0f;
                  _5036 = 0.0f;
                }
                if (_4335) {
                  if (_4264 == 65) {
                    _5080 = _5034;
                    _5081 = _5035;
                    _5082 = _5036;
                    _5085 = max(1e-06f, _exposure2.x);
                    _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                    _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                    _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                    _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                    _5182 = _4426;
                    _5183 = _4425;
                    _5184 = _5080;
                    _5185 = _5081;
                    _5186 = _5082;
                  } else {
                    _5044 = 1.0f - _4367;
                    _5056 = (((_4425 * _4368) - _4425) * _4425) + 1.0f;
                    _5060 = (_4368 / ((_5056 * _5056) * 3.1415927f)) * (0.5f / ((((_4423 * _5044) + _4367) * _4421) + (_4423 * ((_4421 * _5044) + _4367))));
                    _5067 = saturate(_4421) * 0.39990234f;
                    _5075 = ((max((_5060 * _5002), 0.0f) * _5067) + (_5034 * 0.60009766f));
                    _5076 = ((max((_5060 * _5003), 0.0f) * _5067) + (_5035 * 0.60009766f));
                    _5077 = ((max((_5060 * _5004), 0.0f) * _5067) + (_5036 * 0.60009766f));
                    if (_4264 == 65) {
                      _5080 = _5075;
                      _5081 = _5076;
                      _5082 = _5077;
                      _5085 = max(1e-06f, _exposure2.x);
                      _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                      _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                      _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                      _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                      _5182 = _4426;
                      _5183 = _4425;
                      _5184 = _5080;
                      _5185 = _5081;
                      _5186 = _5082;
                    } else {
                      _5108 = _5075;
                      _5109 = _5076;
                      _5110 = _5077;
                      _5111 = _4988;
                      _5112 = _4988;
                      _5113 = _4988;
                      if (_4304) {
                        _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                        _5120 = _1764 - (_5116 * _4299);
                        _5121 = _1765 - (_5116 * _4300);
                        _5122 = _1766 - (_5116 * _4301);
                        _5123 = _4405 - _5120;
                        _5124 = _4406 - _5121;
                        _5125 = _4407 - _5122;
                        _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                        _5128 = _5123 * _5127;
                        _5129 = _5124 * _5127;
                        _5130 = _5125 * _5127;
                        _5131 = -0.0f - _5120;
                        _5132 = -0.0f - _5121;
                        _5133 = -0.0f - _5122;
                        _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                        _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                        _5139 = saturate(_4421);  // [sem: _4421_sat]
                        _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                        _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                        _5179 = _5111;
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                        _5183 = _5137;
                        _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                        _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                        _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                      } else {
                        _5179 = _5111;
                        _5180 = _5112;
                        _5181 = _5113;
                        _5182 = _4426;
                        _5183 = _4425;
                        _5184 = _5108;
                        _5185 = _5109;
                        _5186 = _5110;
                      }
                    }
                  }
                } else {
                  _5075 = _5034;
                  _5076 = _5035;
                  _5077 = _5036;
                  if (_4264 == 65) {
                    _5080 = _5075;
                    _5081 = _5076;
                    _5082 = _5077;
                    _5085 = max(1e-06f, _exposure2.x);
                    _5094 = ((_4947 * 50.265484f) * (pow(_4423, 16.0f))) / (((_5085 * _5085) * 1e+06f) + 1.0f);
                    _5179 = ((((_5094 * _4209) - _4988) * _4263) + _4988);
                    _5180 = ((((_5094 * _4210) - _4988) * _4263) + _4988);
                    _5181 = ((((_5094 * _4211) - _4988) * _4263) + _4988);
                    _5182 = _4426;
                    _5183 = _4425;
                    _5184 = _5080;
                    _5185 = _5081;
                    _5186 = _5082;
                  } else {
                    _5108 = _5075;
                    _5109 = _5076;
                    _5110 = _5077;
                    _5111 = _4988;
                    _5112 = _4988;
                    _5113 = _4988;
                    if (_4304) {
                      _5116 = dot(float3(_1764, _1765, _1766), float3(_4299, _4300, _4301)) * 2.0f;
                      _5120 = _1764 - (_5116 * _4299);
                      _5121 = _1765 - (_5116 * _4300);
                      _5122 = _1766 - (_5116 * _4301);
                      _5123 = _4405 - _5120;
                      _5124 = _4406 - _5121;
                      _5125 = _4407 - _5122;
                      _5127 = rsqrt(dot(float3(_5123, _5124, _5125), float3(_5123, _5124, _5125)));  // [sem: invLength]
                      _5128 = _5123 * _5127;
                      _5129 = _5124 * _5127;
                      _5130 = _5125 * _5127;
                      _5131 = -0.0f - _5120;
                      _5132 = -0.0f - _5121;
                      _5133 = -0.0f - _5122;
                      _5135 = saturate(dot(float3(_4299, _4300, _4301), float3(_5131, _5132, _5133)));  // [sem: expr_sat]
                      _5137 = saturate(dot(float3(_4299, _4300, _4301), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                      _5139 = saturate(_4421);  // [sem: _4421_sat]
                      _5150 = 1.0f - ((_5137 * _5137) * 0.9f);
                      _5153 = (0.03183099f / (_5150 * _5150)) * (0.5f / ((((_5135 * 0.9f) + 0.1f) * _4421) + (_5135 * ((_4421 * 0.9f) + 0.1f))));
                      _5179 = _5111;
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = dot(float3(_5131, _5132, _5133), float3(_5128, _5129, _5130));
                      _5183 = _5137;
                      _5184 = (((float(half(max((_5153 * _4209), 0.0f) * _5139)) - _5108) * 0.875f) + _5108);
                      _5185 = (((float(half(max((_5153 * _4210), 0.0f) * _5139)) - _5109) * 0.875f) + _5109);
                      _5186 = (((float(half(max((_5153 * _4211), 0.0f) * _5139)) - _5110) * 0.875f) + _5110);
                    } else {
                      _5179 = _5111;
                      _5180 = _5112;
                      _5181 = _5113;
                      _5182 = _4426;
                      _5183 = _4425;
                      _5184 = _5108;
                      _5185 = _5109;
                      _5186 = _5110;
                    }
                  }
                }
              }
            } else {
              _5179 = _4762;
              _5180 = _4763;
              _5181 = _4764;
              _5182 = _4426;
              _5183 = _4425;
              _5184 = _4759;
              _5185 = _4760;
              _5186 = _4761;
            }
            _5208 = select(_4768, _4939, _5184) * _3857;
            _5209 = select(_4768, _4940, _5185) * _3858;
            _5210 = select(_4768, _4941, _5186) * _3859;
            _5218 = _5182;
            _5219 = _5183;
            _5220 = select(_4768, 0.0f, _4756);
            _5221 = select(_4768, 0.0f, _4757);
            _5222 = select(_4768, 0.0f, _4758);
            _5223 = select(_4768, (_5208 + _4936), _5208);
            _5224 = select(_4768, (_5209 + _4937), _5209);
            _5225 = select(_4768, (_5210 + _4938), _5210);
            _5226 = (select(_4768, _4942, (-0.0f - min(-0.0f, (-0.0f - _5179)))) * _3857);
            _5227 = (select(_4768, _4943, (-0.0f - min(-0.0f, (-0.0f - _5180)))) * _3858);
            _5228 = (select(_4768, _4944, (-0.0f - min(-0.0f, (-0.0f - _5181)))) * _3859);
          } else {
            _5218 = _4426;
            _5219 = _4425;
            _5220 = _4756;
            _5221 = _4757;
            _5222 = _4758;
            _5223 = _4759;
            _5224 = _4760;
            _5225 = _4761;
            _5226 = _4762;
            _5227 = _4763;
            _5228 = _4764;
          }
        }
      } else {
        _5218 = _4426;
        _5219 = _4425;
        _5220 = _4756;
        _5221 = _4757;
        _5222 = _4758;
        _5223 = _4759;
        _5224 = _4760;
        _5225 = _4761;
        _5226 = _4762;
        _5227 = _4763;
        _5228 = _4764;
      }
    }
    if (_4388) {
      _5232 = max(0.0f, (0.3f - _4420)) * 0.23190688f;
      _5240 = ((_5232 * _3857) + _5226);
      _5241 = ((_5232 * _3858) + _5227);
      _5242 = ((_5232 * _3859) + _5228);
    } else {
      _5240 = _5226;
      _5241 = _5227;
      _5242 = _5228;
    }
    if (_4271) {
      _5246 = max(0.0f, (0.3f - _4420)) * 0.23190688f;
      _5254 = ((_5246 * _3857) + _5240);
      _5255 = ((_5246 * _3858) + _5241);
      _5256 = ((_5246 * _3859) + _5242);
    } else {
      _5254 = _5240;
      _5255 = _5241;
      _5256 = _5242;
    }
    _5258 = 1.0f - (_5218 * 0.85f);
    if (_4335) {
      _5262 = max(4.0f, _4393);
      _5263 = _5262 * _5262;
      _5265 = exp2(_5263 * -225.4211f);
      _5270 = exp2(_5263 * -29.807749f);
      _5278 = exp2(_5263 * -7.7149463f);
      _5284 = exp2(_5263 * -2.5444357f);
      _5286 = _5284 * 0.007f;
      _5291 = exp2(_5263 * -0.72497237f);
      _5306 = saturate(dot(float3(_4405, _4406, _4407), float3((-0.0f - _3336), (-0.0f - _3337), (-0.0f - _3338))) + 0.3f) * 0.31830987f;
      _5596 = _3857;
      _5597 = _3858;
      _5598 = _3859;
      _5599 = _5220;
      _5600 = _5221;
      _5601 = _5222;
      _5602 = ((_5306 * ((((((_5270 * 0.1f) + (_5265 * 0.233f)) + (_5278 * 0.118f)) + (_5284 * 0.113f)) + (_5291 * 0.358f)) + (exp2(_5263 * -0.19469568f) * 0.078f))) + _5254);
      _5603 = ((_5306 * (((((_5270 * 0.336f) + (_5265 * 0.455f)) + (_5278 * 0.198f)) + _5286) + (_5291 * 0.004f))) + _5255);
      _5604 = ((_5306 * (((_5270 * 0.344f) + (_5265 * 0.649f)) + _5286)) + _5256);
      _5605 = _5602 * _4409;
      _5606 = _5603 * _4410;
      _5607 = _5604 * _4411;
      _5609 = (_5223 * _4409) * _5596;
      _5611 = (_5224 * _4410) * _5597;
      _5613 = (_5225 * _4411) * _5598;
      if (_4364) {
        _5615 = _5609;
        _5616 = _5611;
        _5617 = _5613;
        _5618 = _5605;
        _5619 = _5606;
        _5620 = _5607;
        _5621 = _5599;
        _5622 = _5600;
        _5623 = _5601;
        _5624 = _5596;
        _5625 = _5597;
        _5626 = _5598;
        if ((_124 < 1000.0f) && (_3844 == 0.0h)) {
          if (!(abs(_3337) > 0.99f)) {
            _5634 = -0.0f - _3338;
            _5636 = rsqrt(dot(float3(_5634, 0.0f, _3336), float3(_5634, 0.0f, _3336)));  // [sem: invLength]
            _5640 = (_5636 * _5634);
            _5641 = (_5636 * _3336);
          } else {
            _5640 = 1.0f;
            _5641 = 0.0f;
          }
          _5643 = -0.0f - (_3337 * _5641);
          _5646 = (_5641 * _3336) - (_5640 * _3338);
          _5647 = _5640 * _3337;
          _5649 = rsqrt(dot(float3(_5643, _5646, _5647), float3(_5643, _5646, _5647)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5657 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5640, 0.0f, _5641), float3(_3999, _4000, _4002)), dot(float3((_5649 * _5643), (_5646 * _5649), (_5649 * _5647)), float3(_3999, _4000, _4002))), 0.0f);
          _5661 = _5657.x + -0.5f;
          _5662 = _5657.y + -0.5f;
          _5663 = _5657.z + -0.5f;
          _5665 = rsqrt(dot(float3(_5661, _5662, _5663), float3(_5661, _5662, _5663)));  // [sem: invLength]
          _5669 = (_5661 * _5665) + _4299;
          _5670 = (_5662 * _5665) + _4300;
          _5671 = (_5663 * _5665) + _4301;
          _5673 = rsqrt(dot(float3(_5669, _5670, _5671), float3(_5669, _5670, _5671)));  // [sem: invLength]
          _5674 = _5669 * _5673;
          _5675 = _5670 * _5673;
          _5676 = _5671 * _5673;
          _5688 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5689 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
          _5692 = saturate(_5688 * _5688);  // [sem: expr_sat]
          _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
          _5707 = dot(float3((-0.0f - _5674), (-0.0f - _5675), (-0.0f - _5676)), float3(_4405, _4406, _4407));
          _5709 = saturate(dot(float3(_5674, _5675, _5676), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
          _5711 = saturate(1.0f - _5218);  // [sem: expr_sat]
          _5712 = _5711 * _5711;
          _5714 = (_5712 * _5712) * _5711;
          _5730 = 1.0f - ((_5219 * _5219) * 0.9999f);
          _5737 = (max((((3.1830987e-05f / (_5730 * _5730)) * (0.5f / ((((_5709 * 0.9999f) + 0.0001f) * _5707) + (_5709 * ((_5707 * 0.9999f) + 0.0001f))))) * (lerp(_5714, 1.0f, 0.08f))), 0.0f) * saturate(_5707)) + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3(_5674, _5675, _5676)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5742 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))) * (1.0f - ((_5692 * _5692) * (3.0f - (_5692 * 2.0f)))));
          _5756 = _5618;
          _5757 = _5619;
          _5758 = _5620;
          _5759 = _5621;
          _5760 = _5622;
          _5761 = _5623;
          _5762 = ((((_5742 * _4409) * _5624) * _5737) + _5615);
          _5763 = ((((_5742 * _4410) * _5625) * _5737) + _5616);
          _5764 = ((((_5742 * _4411) * _5626) * _5737) + _5617);
        } else {
          _5756 = _5618;
          _5757 = _5619;
          _5758 = _5620;
          _5759 = _5621;
          _5760 = _5622;
          _5761 = _5623;
          _5762 = _5615;
          _5763 = _5616;
          _5764 = _5617;
        }
      } else {
        _5756 = _5605;
        _5757 = _5606;
        _5758 = _5607;
        _5759 = _5599;
        _5760 = _5600;
        _5761 = _5601;
        _5762 = _5609;
        _5763 = _5611;
        _5764 = _5613;
      }
    } else {
      if (_4431) {
        _5316 = dot(float3(_4209, _4210, _4211), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5319 = _5316 + (_1699 - (_5316 * _1699));
        _5321 = saturate(_124 + -7.0f);  // [sem: expr_sat]
        _5337 = (((pow(_3857, 1.2f)) - _3857) * _5321) + _3857;
        _5338 = (((pow(_3858, 1.2f)) - _3858) * _5321) + _3858;
        _5339 = (((pow(_3859, 1.2f)) - _3859) * _5321) + _3859;
        _5345 = saturate(abs(dot(float3(_4405, _4406, _4407), float3(_1647, _1648, _1649))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5354 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5345, _4219, saturate(sqrt(sqrt(_4209)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5357 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5345, _4219, saturate(sqrt(sqrt(_4210)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5360 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5345, _4219, saturate(sqrt(sqrt(_4211)))), 0.0f);
        _5369 = min(0.99f, _5354.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5370 = min(0.99f, _5357.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5371 = min(0.99f, _5360.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5372 = min(0.99f, _5354.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5373 = min(0.99f, _5357.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5374 = min(0.99f, _5360.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5375 = _5369 * _5369;
        _5376 = _5370 * _5370;
        _5377 = _5371 * _5371;
        _5378 = _5372 * _5372;
        _5379 = _5373 * _5373;
        _5380 = _5374 * _5374;
        _5381 = _5378 * _5372;
        _5382 = _5379 * _5373;
        _5383 = _5380 * _5374;
        _5384 = 1.0f - _5375;
        _5385 = 1.0f - _5376;
        _5386 = 1.0f - _5377;
        _5396 = _5384 * _5384;
        _5397 = _5385 * _5385;
        _5398 = _5386 * _5386;
        _5399 = _5396 * _5384;
        _5400 = _5397 * _5385;
        _5401 = _5398 * _5386;
        _5409 = min(max(_4219, 0.18f), 0.6f);
        _5410 = _5409 * _5409;
        _5411 = _5410 * 0.25f;
        _5412 = _5410 * 4.0f;
        _5414 = (_5370 + _5369) + _5371;
        _5415 = _5369 / _5414;
        _5416 = _5370 / _5414;
        _5417 = _5371 / _5414;
        _5418 = dot(float3(_5410, _5411, _5412), float3(_5415, _5416, _5417));
        _5419 = _5418 * _5418;
        _5423 = (asin(min(max(dot(float3(_1647, _1648, _1649), float3(_1764, _1765, _1766)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1647, _1648, _1649), float3(_4405, _4406, _4407)), -1.0f), 1.0f))) * 0.5f;
        _5424 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5415, _5416, _5417));
        _5434 = _5424 * _5424;
        _5457 = (_5373 + _5372) + _5374;
        _5461 = dot(float3(_5410, _5411, _5412), float3((_5372 / _5457), (_5373 / _5457), (_5374 / _5457)));
        _5465 = sqrt((_5461 * _5461) + (_5419 * 2.0f));
        _5483 = (_5461 * 3.0f) + (_5418 * 2.0f);
        _5490 = (((_5381 + _5372) * ((_5375 * 0.7f) + 1.0f)) * _5465) / ((_5483 * _5381) + _5372);
        _5491 = (((_5382 + _5373) * ((_5376 * 0.7f) + 1.0f)) * _5465) / ((_5483 * _5382) + _5373);
        _5492 = (((_5383 + _5374) * ((_5377 * 0.7f) + 1.0f)) * _5465) / ((_5483 * _5383) + _5374);
        _5496 = _5423 - (((_5434 * (((_5375 * 4.0f) * _5378) + (_5396 * 2.0f))) * (1.0f - ((_5378 * 2.0f) / _5396))) / _5399);
        _5503 = _5423 - (((_5434 * (((_5376 * 4.0f) * _5379) + (_5397 * 2.0f))) * (1.0f - ((_5379 * 2.0f) / _5397))) / _5400);
        _5510 = _5423 - (((_5434 * (((_5377 * 4.0f) * _5380) + (_5398 * 2.0f))) * (1.0f - ((_5380 * 2.0f) / _5398))) / _5401);
        _5518 = (1.0f - _1645) * 2.1f;
        _5539 = (_1645 * 0.31830987f) * saturate(_4420);
        _5596 = _5337;
        _5597 = _5338;
        _5598 = _5339;
        _5599 = (((_5319 * _4409) * _5337) * ((((((_5381 * _5375) / _5399) + ((_5372 * _5375) / _5384)) * _5518) * exp2((((_5496 * _5496) * -0.5f) / ((_5490 * _5490) + _5419)) * 1.442695f)) + _5220));
        _5600 = (((_5319 * _4410) * _5338) * ((((((_5382 * _5376) / _5400) + ((_5373 * _5376) / _5385)) * _5518) * exp2((((_5503 * _5503) * -0.5f) / ((_5491 * _5491) + _5419)) * 1.442695f)) + _5221));
        _5601 = (((_5319 * _4411) * _5339) * ((((((_5383 * _5377) / _5401) + ((_5374 * _5377) / _5386)) * _5518) * exp2((((_5510 * _5510) * -0.5f) / ((_5492 * _5492) + _5419)) * 1.442695f)) + _5222));
        _5602 = (_5539 * _5337);
        _5603 = (_5539 * _5338);
        _5604 = (_5539 * _5339);
        _5605 = _5602 * _4409;
        _5606 = _5603 * _4410;
        _5607 = _5604 * _4411;
        _5609 = (_5223 * _4409) * _5596;
        _5611 = (_5224 * _4410) * _5597;
        _5613 = (_5225 * _4411) * _5598;
        if (_4364) {
          _5615 = _5609;
          _5616 = _5611;
          _5617 = _5613;
          _5618 = _5605;
          _5619 = _5606;
          _5620 = _5607;
          _5621 = _5599;
          _5622 = _5600;
          _5623 = _5601;
          _5624 = _5596;
          _5625 = _5597;
          _5626 = _5598;
          if ((_124 < 1000.0f) && (_3844 == 0.0h)) {
            if (!(abs(_3337) > 0.99f)) {
              _5634 = -0.0f - _3338;
              _5636 = rsqrt(dot(float3(_5634, 0.0f, _3336), float3(_5634, 0.0f, _3336)));  // [sem: invLength]
              _5640 = (_5636 * _5634);
              _5641 = (_5636 * _3336);
            } else {
              _5640 = 1.0f;
              _5641 = 0.0f;
            }
            _5643 = -0.0f - (_3337 * _5641);
            _5646 = (_5641 * _3336) - (_5640 * _3338);
            _5647 = _5640 * _3337;
            _5649 = rsqrt(dot(float3(_5643, _5646, _5647), float3(_5643, _5646, _5647)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5657 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5640, 0.0f, _5641), float3(_3999, _4000, _4002)), dot(float3((_5649 * _5643), (_5646 * _5649), (_5649 * _5647)), float3(_3999, _4000, _4002))), 0.0f);
            _5661 = _5657.x + -0.5f;
            _5662 = _5657.y + -0.5f;
            _5663 = _5657.z + -0.5f;
            _5665 = rsqrt(dot(float3(_5661, _5662, _5663), float3(_5661, _5662, _5663)));  // [sem: invLength]
            _5669 = (_5661 * _5665) + _4299;
            _5670 = (_5662 * _5665) + _4300;
            _5671 = (_5663 * _5665) + _4301;
            _5673 = rsqrt(dot(float3(_5669, _5670, _5671), float3(_5669, _5670, _5671)));  // [sem: invLength]
            _5674 = _5669 * _5673;
            _5675 = _5670 * _5673;
            _5676 = _5671 * _5673;
            _5688 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5689 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
            _5692 = saturate(_5688 * _5688);  // [sem: expr_sat]
            _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
            _5707 = dot(float3((-0.0f - _5674), (-0.0f - _5675), (-0.0f - _5676)), float3(_4405, _4406, _4407));
            _5709 = saturate(dot(float3(_5674, _5675, _5676), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
            _5711 = saturate(1.0f - _5218);  // [sem: expr_sat]
            _5712 = _5711 * _5711;
            _5714 = (_5712 * _5712) * _5711;
            _5730 = 1.0f - ((_5219 * _5219) * 0.9999f);
            _5737 = (max((((3.1830987e-05f / (_5730 * _5730)) * (0.5f / ((((_5709 * 0.9999f) + 0.0001f) * _5707) + (_5709 * ((_5707 * 0.9999f) + 0.0001f))))) * (lerp(_5714, 1.0f, 0.08f))), 0.0f) * saturate(_5707)) + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3(_5674, _5675, _5676)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5742 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))) * (1.0f - ((_5692 * _5692) * (3.0f - (_5692 * 2.0f)))));
            _5756 = _5618;
            _5757 = _5619;
            _5758 = _5620;
            _5759 = _5621;
            _5760 = _5622;
            _5761 = _5623;
            _5762 = ((((_5742 * _4409) * _5624) * _5737) + _5615);
            _5763 = ((((_5742 * _4410) * _5625) * _5737) + _5616);
            _5764 = ((((_5742 * _4411) * _5626) * _5737) + _5617);
          } else {
            _5756 = _5618;
            _5757 = _5619;
            _5758 = _5620;
            _5759 = _5621;
            _5760 = _5622;
            _5761 = _5623;
            _5762 = _5615;
            _5763 = _5616;
            _5764 = _5617;
          }
        } else {
          _5756 = _5605;
          _5757 = _5606;
          _5758 = _5607;
          _5759 = _5599;
          _5760 = _5600;
          _5761 = _5601;
          _5762 = _5609;
          _5763 = _5611;
          _5764 = _5613;
        }
      } else {
        if (_4387) {
          if (_4264 == 97) {
            _5615 = ((_5223 * _4409) * _3857);
            _5616 = ((_5224 * _4410) * _3858);
            _5617 = ((_5225 * _4411) * _3859);
            _5618 = (_5254 * _4409);
            _5619 = (_5255 * _4410);
            _5620 = (_5256 * _4411);
            _5621 = _5220;
            _5622 = _5221;
            _5623 = _5222;
            _5624 = _3857;
            _5625 = _3858;
            _5626 = _3859;
            if ((_124 < 1000.0f) && (_3844 == 0.0h)) {
              if (!(abs(_3337) > 0.99f)) {
                _5634 = -0.0f - _3338;
                _5636 = rsqrt(dot(float3(_5634, 0.0f, _3336), float3(_5634, 0.0f, _3336)));  // [sem: invLength]
                _5640 = (_5636 * _5634);
                _5641 = (_5636 * _3336);
              } else {
                _5640 = 1.0f;
                _5641 = 0.0f;
              }
              _5643 = -0.0f - (_3337 * _5641);
              _5646 = (_5641 * _3336) - (_5640 * _3338);
              _5647 = _5640 * _3337;
              _5649 = rsqrt(dot(float3(_5643, _5646, _5647), float3(_5643, _5646, _5647)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5657 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5640, 0.0f, _5641), float3(_3999, _4000, _4002)), dot(float3((_5649 * _5643), (_5646 * _5649), (_5649 * _5647)), float3(_3999, _4000, _4002))), 0.0f);
              _5661 = _5657.x + -0.5f;
              _5662 = _5657.y + -0.5f;
              _5663 = _5657.z + -0.5f;
              _5665 = rsqrt(dot(float3(_5661, _5662, _5663), float3(_5661, _5662, _5663)));  // [sem: invLength]
              _5669 = (_5661 * _5665) + _4299;
              _5670 = (_5662 * _5665) + _4300;
              _5671 = (_5663 * _5665) + _4301;
              _5673 = rsqrt(dot(float3(_5669, _5670, _5671), float3(_5669, _5670, _5671)));  // [sem: invLength]
              _5674 = _5669 * _5673;
              _5675 = _5670 * _5673;
              _5676 = _5671 * _5673;
              _5688 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5689 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
              _5692 = saturate(_5688 * _5688);  // [sem: expr_sat]
              _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
              _5707 = dot(float3((-0.0f - _5674), (-0.0f - _5675), (-0.0f - _5676)), float3(_4405, _4406, _4407));
              _5709 = saturate(dot(float3(_5674, _5675, _5676), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
              _5711 = saturate(1.0f - _5218);  // [sem: expr_sat]
              _5712 = _5711 * _5711;
              _5714 = (_5712 * _5712) * _5711;
              _5730 = 1.0f - ((_5219 * _5219) * 0.9999f);
              _5737 = (max((((3.1830987e-05f / (_5730 * _5730)) * (0.5f / ((((_5709 * 0.9999f) + 0.0001f) * _5707) + (_5709 * ((_5707 * 0.9999f) + 0.0001f))))) * (lerp(_5714, 1.0f, 0.08f))), 0.0f) * saturate(_5707)) + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3(_5674, _5675, _5676)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5742 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))) * (1.0f - ((_5692 * _5692) * (3.0f - (_5692 * 2.0f)))));
              _5756 = _5618;
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = ((((_5742 * _4409) * _5624) * _5737) + _5615);
              _5763 = ((((_5742 * _4410) * _5625) * _5737) + _5616);
              _5764 = ((((_5742 * _4411) * _5626) * _5737) + _5617);
            } else {
              _5756 = _5618;
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = _5615;
              _5763 = _5616;
              _5764 = _5617;
            }
          } else {
            if ((uint)((int)(_4264) + (int)(-105)) < (uint)2) {
              _5756 = (_5254 * _4409);
              _5757 = (_5255 * _4410);
              _5758 = (_5256 * _4411);
              _5759 = _5220;
              _5760 = _5221;
              _5761 = _5222;
              _5762 = ((_5223 * _4409) * _3857);
              _5763 = ((_5224 * _4410) * _3858);
              _5764 = ((_5225 * _4411) * _3859);
            } else {
              if (!(_4393 >= 999.9f)) {
                _5570 = ((max(0.002f, _4393) * 0.4f) / ((_4263 * 100.0f) + 0.1f));
              } else {
                _5570 = 1000.0f;
              }
              _5571 = _5570 * _5570;
              _5581 = (((_4263 * 0.25f) * (0.022082746f / (_5258 * _5258))) * max(0.0f, (0.3f - _4420))) * ((exp2(_5571 * -0.48089835f) * 3.0f) + exp2(_5571 * -1.442695f));
              _5596 = _3857;
              _5597 = _3858;
              _5598 = _3859;
              _5599 = _5220;
              _5600 = _5221;
              _5601 = _5222;
              _5602 = (_5581 + _5254);
              _5603 = (_5581 + _5255);
              _5604 = (_5581 + _5256);
              _5605 = _5602 * _4409;
              _5606 = _5603 * _4410;
              _5607 = _5604 * _4411;
              _5609 = (_5223 * _4409) * _5596;
              _5611 = (_5224 * _4410) * _5597;
              _5613 = (_5225 * _4411) * _5598;
              if (_4364) {
                _5615 = _5609;
                _5616 = _5611;
                _5617 = _5613;
                _5618 = _5605;
                _5619 = _5606;
                _5620 = _5607;
                _5621 = _5599;
                _5622 = _5600;
                _5623 = _5601;
                _5624 = _5596;
                _5625 = _5597;
                _5626 = _5598;
                if ((_124 < 1000.0f) && (_3844 == 0.0h)) {
                  if (!(abs(_3337) > 0.99f)) {
                    _5634 = -0.0f - _3338;
                    _5636 = rsqrt(dot(float3(_5634, 0.0f, _3336), float3(_5634, 0.0f, _3336)));  // [sem: invLength]
                    _5640 = (_5636 * _5634);
                    _5641 = (_5636 * _3336);
                  } else {
                    _5640 = 1.0f;
                    _5641 = 0.0f;
                  }
                  _5643 = -0.0f - (_3337 * _5641);
                  _5646 = (_5641 * _3336) - (_5640 * _3338);
                  _5647 = _5640 * _3337;
                  _5649 = rsqrt(dot(float3(_5643, _5646, _5647), float3(_5643, _5646, _5647)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5657 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5640, 0.0f, _5641), float3(_3999, _4000, _4002)), dot(float3((_5649 * _5643), (_5646 * _5649), (_5649 * _5647)), float3(_3999, _4000, _4002))), 0.0f);
                  _5661 = _5657.x + -0.5f;
                  _5662 = _5657.y + -0.5f;
                  _5663 = _5657.z + -0.5f;
                  _5665 = rsqrt(dot(float3(_5661, _5662, _5663), float3(_5661, _5662, _5663)));  // [sem: invLength]
                  _5669 = (_5661 * _5665) + _4299;
                  _5670 = (_5662 * _5665) + _4300;
                  _5671 = (_5663 * _5665) + _4301;
                  _5673 = rsqrt(dot(float3(_5669, _5670, _5671), float3(_5669, _5670, _5671)));  // [sem: invLength]
                  _5674 = _5669 * _5673;
                  _5675 = _5670 * _5673;
                  _5676 = _5671 * _5673;
                  _5688 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5689 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5692 = saturate(_5688 * _5688);  // [sem: expr_sat]
                  _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
                  _5707 = dot(float3((-0.0f - _5674), (-0.0f - _5675), (-0.0f - _5676)), float3(_4405, _4406, _4407));
                  _5709 = saturate(dot(float3(_5674, _5675, _5676), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
                  _5711 = saturate(1.0f - _5218);  // [sem: expr_sat]
                  _5712 = _5711 * _5711;
                  _5714 = (_5712 * _5712) * _5711;
                  _5730 = 1.0f - ((_5219 * _5219) * 0.9999f);
                  _5737 = (max((((3.1830987e-05f / (_5730 * _5730)) * (0.5f / ((((_5709 * 0.9999f) + 0.0001f) * _5707) + (_5709 * ((_5707 * 0.9999f) + 0.0001f))))) * (lerp(_5714, 1.0f, 0.08f))), 0.0f) * saturate(_5707)) + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3(_5674, _5675, _5676)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5742 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))) * (1.0f - ((_5692 * _5692) * (3.0f - (_5692 * 2.0f)))));
                  _5756 = _5618;
                  _5757 = _5619;
                  _5758 = _5620;
                  _5759 = _5621;
                  _5760 = _5622;
                  _5761 = _5623;
                  _5762 = ((((_5742 * _4409) * _5624) * _5737) + _5615);
                  _5763 = ((((_5742 * _4410) * _5625) * _5737) + _5616);
                  _5764 = ((((_5742 * _4411) * _5626) * _5737) + _5617);
                } else {
                  _5756 = _5618;
                  _5757 = _5619;
                  _5758 = _5620;
                  _5759 = _5621;
                  _5760 = _5622;
                  _5761 = _5623;
                  _5762 = _5615;
                  _5763 = _5616;
                  _5764 = _5617;
                }
              } else {
                _5756 = _5605;
                _5757 = _5606;
                _5758 = _5607;
                _5759 = _5599;
                _5760 = _5600;
                _5761 = _5601;
                _5762 = _5609;
                _5763 = _5611;
                _5764 = _5613;
              }
            }
          }
        } else {
          _5596 = _3857;
          _5597 = _3858;
          _5598 = _3859;
          _5599 = _5220;
          _5600 = _5221;
          _5601 = _5222;
          _5602 = _5254;
          _5603 = _5255;
          _5604 = _5256;
          _5605 = _5602 * _4409;
          _5606 = _5603 * _4410;
          _5607 = _5604 * _4411;
          _5609 = (_5223 * _4409) * _5596;
          _5611 = (_5224 * _4410) * _5597;
          _5613 = (_5225 * _4411) * _5598;
          if (_4364) {
            _5615 = _5609;
            _5616 = _5611;
            _5617 = _5613;
            _5618 = _5605;
            _5619 = _5606;
            _5620 = _5607;
            _5621 = _5599;
            _5622 = _5600;
            _5623 = _5601;
            _5624 = _5596;
            _5625 = _5597;
            _5626 = _5598;
            if ((_124 < 1000.0f) && (_3844 == 0.0h)) {
              if (!(abs(_3337) > 0.99f)) {
                _5634 = -0.0f - _3338;
                _5636 = rsqrt(dot(float3(_5634, 0.0f, _3336), float3(_5634, 0.0f, _3336)));  // [sem: invLength]
                _5640 = (_5636 * _5634);
                _5641 = (_5636 * _3336);
              } else {
                _5640 = 1.0f;
                _5641 = 0.0f;
              }
              _5643 = -0.0f - (_3337 * _5641);
              _5646 = (_5641 * _3336) - (_5640 * _3338);
              _5647 = _5640 * _3337;
              _5649 = rsqrt(dot(float3(_5643, _5646, _5647), float3(_5643, _5646, _5647)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5657 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5640, 0.0f, _5641), float3(_3999, _4000, _4002)), dot(float3((_5649 * _5643), (_5646 * _5649), (_5649 * _5647)), float3(_3999, _4000, _4002))), 0.0f);
              _5661 = _5657.x + -0.5f;
              _5662 = _5657.y + -0.5f;
              _5663 = _5657.z + -0.5f;
              _5665 = rsqrt(dot(float3(_5661, _5662, _5663), float3(_5661, _5662, _5663)));  // [sem: invLength]
              _5669 = (_5661 * _5665) + _4299;
              _5670 = (_5662 * _5665) + _4300;
              _5671 = (_5663 * _5665) + _4301;
              _5673 = rsqrt(dot(float3(_5669, _5670, _5671), float3(_5669, _5670, _5671)));  // [sem: invLength]
              _5674 = _5669 * _5673;
              _5675 = _5670 * _5673;
              _5676 = _5671 * _5673;
              _5688 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5689 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
              _5692 = saturate(_5688 * _5688);  // [sem: expr_sat]
              _5693 = saturate(_5689 * _5689);  // [sem: expr_sat]
              _5707 = dot(float3((-0.0f - _5674), (-0.0f - _5675), (-0.0f - _5676)), float3(_4405, _4406, _4407));
              _5709 = saturate(dot(float3(_5674, _5675, _5676), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
              _5711 = saturate(1.0f - _5218);  // [sem: expr_sat]
              _5712 = _5711 * _5711;
              _5714 = (_5712 * _5712) * _5711;
              _5730 = 1.0f - ((_5219 * _5219) * 0.9999f);
              _5737 = (max((((3.1830987e-05f / (_5730 * _5730)) * (0.5f / ((((_5709 * 0.9999f) + 0.0001f) * _5707) + (_5709 * ((_5707 * 0.9999f) + 0.0001f))))) * (lerp(_5714, 1.0f, 0.08f))), 0.0f) * saturate(_5707)) + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3(_5674, _5675, _5676)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5742 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5693 * _5693) * (3.0f - (_5693 * 2.0f)))) * (1.0f - ((_5692 * _5692) * (3.0f - (_5692 * 2.0f)))));
              _5756 = _5618;
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = ((((_5742 * _4409) * _5624) * _5737) + _5615);
              _5763 = ((((_5742 * _4410) * _5625) * _5737) + _5616);
              _5764 = ((((_5742 * _4411) * _5626) * _5737) + _5617);
            } else {
              _5756 = _5618;
              _5757 = _5619;
              _5758 = _5620;
              _5759 = _5621;
              _5760 = _5622;
              _5761 = _5623;
              _5762 = _5615;
              _5763 = _5616;
              _5764 = _5617;
            }
          } else {
            _5756 = _5605;
            _5757 = _5606;
            _5758 = _5607;
            _5759 = _5599;
            _5760 = _5600;
            _5761 = _5601;
            _5762 = _5609;
            _5763 = _5611;
            _5764 = _5613;
          }
        }
      }
    }
    _5771 = _5756 + _3845;
    _5772 = _5757 + _3846;
    _5773 = _5758 + _3847;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5771 += _rndx_foliageTransR;
    _5772 += _rndx_foliageTransG;
    _5773 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5776 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5776)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5776)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5771)), (half)(half(_5772)), (half)(half(_5773)), 1.0f);
    }
    _5791 = ((uint)(_4264 & 24) > (uint)23);
    if (_4338) {
      _5808 = saturate(exp2((_4333 * _4333) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5808 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _1758), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _5830 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _5830 = 0.0f;  // [sem: expr_sat]
    }
    _5843 = exp2(((-0.0f - ((_underwaterLightExtinction * _5830) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5856 = select(_4335, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5808) * select((_188 && _5791), (1.0f - _1758), 1.0f)));
    _5860 = min(60000.0f, ((((_3555 * _3294) * _3560) - min(0.0f, (-0.0f - (_5762 * _5843)))) * _5856));
    _5861 = min(60000.0f, ((((_3556 * _3295) * _3560) - min(0.0f, (-0.0f - (_5763 * _5843)))) * _5856));
    _5862 = min(60000.0f, ((((_3557 * _3296) * _3560) - min(0.0f, (-0.0f - (_5764 * _5843)))) * _5856));
    _5865 = 1.0f - _renderParams.x;
    _5879 = select(((_4334 == 54) || ((_4264 & -5) == 33)), 0.0f, _3844);
    _5880 = float(half((_renderParams.x * _4209) + _5865));
    _5881 = float(half((_renderParams.x * _4210) + _5865));
    _5882 = float(half((_renderParams.x * _4211) + _5865));
    if (_4307) {
      _5889 = saturate(((_5880 + _5881) + _5882) * 1.2f);  // [sem: expr_sat]
    } else {
      _5889 = 1.0f;  // [sem: expr_sat]
    }
    _5890 = float(_5879);
    _5896 = (0.7f / min(max(max(max(_5880, _5881), _5882), 0.01f), 0.7f)) * _5889;
    _5903 = ((_5896 * _5880) + -0.04f) * _5890;
    _5904 = ((_5896 * _5881) + -0.04f) * _5890;
    _5905 = ((_5896 * _5882) + -0.04f) * _5890;
    _5906 = _5903 + 0.04f;
    _5907 = _5904 + 0.04f;
    _5908 = _5905 + 0.04f;
    if (_4364 || (_4430 || (_4429 || ((_4264 == 33) || (_4264 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5920 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1772), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5924 = _5920.x;
      _5925 = _5920.y;
    } else {
      _5924 = _3553;
      _5925 = _3554;
    }
    _5929 = (_5924 * _5906) + _5925;
    _5930 = (_5924 * _5907) + _5925;
    _5931 = (_5924 * _5908) + _5925;
    _5933 = (1.0f - _5924) - _5925;
    _5940 = ((0.96f - _5903) * 0.04761905f) + _5906;
    _5941 = ((0.96f - _5904) * 0.04761905f) + _5907;
    _5942 = ((0.96f - _5905) * 0.04761905f) + _5908;
    _5959 = saturate(1.0f - _3839);  // [sem: expr_sat]
    _5960 = (((_5929 * _5940) / (1.0f - (_5933 * _5940))) * _5933) * _5959;
    _5961 = (((_5930 * _5941) / (1.0f - (_5933 * _5941))) * _5933) * _5959;
    _5962 = (((_5931 * _5942) / (1.0f - (_5933 * _5942))) * _5933) * _5959;
    _5973 = float(1.0h - _5879);
    _5983 = half(((_5880 * _5973) * saturate((1.0f - _5929) - _5960)) + _5960);
    _5984 = half(((_5881 * _5973) * saturate((1.0f - _5930) - _5961)) + _5961);
    _5985 = half(((_5882 * _5973) * saturate((1.0f - _5931) - _5962)) + _5962);
    if (_4264 == 65) {
      _5995 = max(1e-06f, _exposure2.x);
      _6003 = (exp2(log2(saturate(dot(float3(_4247, _4248, _4249), float3(_1764, _1765, _1766)))) * 16.0f) * 50.265484f) / (((_5995 * _5995) * 1e+06f) + 1.0f);
      _6020 = (((((float(_5983) * _5771) * _6003) - _5771) * _1722) + _5771);
      _6021 = (((((float(_5984) * _5772) * _6003) - _5772) * _1722) + _5772);
      _6022 = (((((float(_5985) * _5773) * _6003) - _5773) * _1722) + _5773);
    } else {
      _6020 = _5771;
      _6021 = _5772;
      _6022 = _5773;
    }
    if (_4335 && (_renderParams2.x == 0.0f)) {
      _6038 = true;
      _6039 = (half)(exp2((half)((half)(log2(_5983)) * 0.5h)));
      _6040 = (half)(exp2((half)((half)(log2(_5984)) * 0.5h)));
      _6041 = (half)(exp2((half)((half)(log2(_5985)) * 0.5h)));
    } else {
      _6038 = false;
      _6039 = _5983;
      _6040 = _5984;
      _6041 = _5985;
    }
    _6042 = float(_6039);
    _6043 = float(_6040);
    _6044 = float(_6041);
    _6048 = (min(65535.0f, _5759) + _3848) + (_6042 * _6020);
    _6049 = (min(65535.0f, _5760) + _3849) + (_6043 * _6021);
    _6050 = (min(65535.0f, _5761) + _3850) + (_6044 * _6022);
    _6079 = exp2((saturate(_1103) * 20.0f) + -8.0f) + -0.00390625f;
    _6080 = _6079 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6081 = _6079 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6082 = _6079 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6095 = ((_6080 * 0.61312f) + (_6081 * 0.33951f)) + (_6082 * 0.04737f);
    _6096 = ((_6080 * 0.0702f) + (_6081 * 0.91636f)) + (_6082 * 0.01345f);
    _6097 = ((_6080 * 0.02062f) + (_6081 * 0.10958f)) + (_6082 * 0.8698f);
    if (_1034) {
      _6103 = (_6095 + _6048);
      _6104 = (_6096 + _6049);
      _6105 = (_6097 + _6050);
    } else {
      _6103 = _6048;
      _6104 = _6049;
      _6105 = _6050;
    }
    _6115 = (_6103 * select(_6038, _6042, 1.0f)) + (_5860 * _5890);
    _6116 = (_6104 * select(_6038, _6043, 1.0f)) + (_5861 * _5890);
    _6117 = (_6105 * select(_6038, _6044, 1.0f)) + (_5862 * _5890);
    if (!_145) {
      _6119 = QuadReadLaneAt(_6115, 0);
      _6120 = QuadReadLaneAt(_6116, 0);
      _6121 = QuadReadLaneAt(_6117, 0);
      _6122 = QuadReadLaneAt(_6115, 1);
      _6123 = QuadReadLaneAt(_6116, 1);
      _6124 = QuadReadLaneAt(_6117, 1);
      _6128 = QuadReadLaneAt(_6115, 2);
      _6129 = QuadReadLaneAt(_6116, 2);
      _6130 = QuadReadLaneAt(_6117, 2);
      _6134 = QuadReadLaneAt(_6115, 3);
      _6135 = QuadReadLaneAt(_6116, 3);
      _6136 = QuadReadLaneAt(_6117, 3);
      _6144 = ((((_6122 + _6119) + _6128) + _6134) * 0.25f);
      _6145 = ((((_6123 + _6120) + _6129) + _6135) * 0.25f);
      _6146 = ((((_6124 + _6121) + _6130) + _6136) * 0.25f);
    } else {
      _6144 = _6115;
      _6145 = _6116;
      _6146 = _6117;
    }
    _6149 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6149) {
      _6151 = dot(float3(_6144, _6145, _6146), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6144), min(60000.0f, _6145), min(60000.0f, _6146), min(60000.0f, select((_2358 != 0), (-0.0f - _6151), _6151)));
    }
    if (!_145) {
      _6164 = QuadReadLaneAt(_5860, 0);
      _6165 = QuadReadLaneAt(_5861, 0);
      _6166 = QuadReadLaneAt(_5862, 0);
      _6167 = QuadReadLaneAt(_5860, 1);
      _6168 = QuadReadLaneAt(_5861, 1);
      _6169 = QuadReadLaneAt(_5862, 1);
      _6173 = QuadReadLaneAt(_5860, 2);
      _6174 = QuadReadLaneAt(_5861, 2);
      _6175 = QuadReadLaneAt(_5862, 2);
      _6179 = QuadReadLaneAt(_5860, 3);
      _6180 = QuadReadLaneAt(_5861, 3);
      _6181 = QuadReadLaneAt(_5862, 3);
      _6189 = ((((_6167 + _6164) + _6173) + _6179) * 0.25f);
      _6190 = ((((_6168 + _6165) + _6174) + _6180) * 0.25f);
      _6191 = ((((_6169 + _6166) + _6175) + _6181) * 0.25f);
    } else {
      _6189 = _5860;
      _6190 = _5861;
      _6191 = _5862;
    }
    _6214 = (min(_exposure0.y, 20.0f) * 0.01f) * select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
    _6221 = max(min(60000.0f, (_6214 * (pow(_6189, 1.25f)))), 1e-05f);
    _6222 = max(min(60000.0f, (_6214 * (pow(_6190, 1.25f)))), 1e-05f);
    _6223 = max(min(60000.0f, (_6214 * (pow(_6191, 1.25f)))), 1e-05f);
    _6229 = (max(max(_6221, _6222), _6223) + min(min(_6221, _6222), _6223)) * 0.5f;
    _6233 = min(_6229, 100.0f);
    _6234 = _6233 * (_6221 / _6229);
    _6235 = _6233 * (_6222 / _6229);
    _6236 = _6233 * (_6223 / _6229);
    _6237 = (float)((int)(_102));
    _6238 = (float)((int)(_104));
    _6247 = (float)((uint)((uint)(_glareSourceSpecularSize.x)));
    _6248 = (float)((uint)((uint)(_glareSourceSpecularSize.y)));
    _6249 = _6247 * _bufferSizeAndInvSize.z;
    _6251 = _6248 * _bufferSizeAndInvSize.w;
    _6255 = (int)(floor(_6249 * (_6237 + 1.0f)));
    _6256 = (int)(floor(_6251 * (_6238 + 1.0f)));
    if (_6149) {
      [branch]
      if ((_6256 != ((int)(floor(_6251 * (_6238 + -1.0f))))) && (_6255 != ((int)(floor(_6249 * (_6237 + -1.0f)))))) {
        _6276 = ((((float)((int)(_6255))) + 0.5f) / _6247) + _1848;
        _6277 = ((((float)((int)(_6256))) + 0.5f) / _6248) - _1849;
        _6289 = select((((_6276 < 0.0f) || (_6276 > 1.0f)) || ((_6277 < 0.0f) || (_6277 > 1.0f))), 1.0f, saturate(max(_glareSourceSpecularHistoryWeight, max(_2562, saturate(1.0f - (saturate(_2392) * 2.0f))))));
        [branch]
        if (_6289 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6294 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6276, _6277), 0.0f);
          _6301 = min(0.0f, (-0.0f - _6294.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6302 = min(0.0f, (-0.0f - _6294.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6303 = min(0.0f, (-0.0f - _6294.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6314 = (((_6301 + _6234) * _6289) - _6301);
          _6315 = (((_6302 + _6235) * _6289) - _6302);
          _6316 = (((_6303 + _6236) * _6289) - _6303);
        } else {
          _6314 = _6234;
          _6315 = _6235;
          _6316 = _6236;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6255, _6256)] = float3(_6314, _6315, _6316);
      }
    }
    if (_5791) {
      _6328 = ((_5879 == 0.0h) && (((_6039 < 0.010002136h) && (_6040 < 0.010002136h)) && (_6041 < 0.010002136h)));
    } else {
      _6328 = false;
    }
    if ((_5791 || ((_4264 == 96) || _4335)) || ((_124 <= 10.0f) && _4364)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5860)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5861)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5862)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3306)))))));
      _6358 = _6103;
      _6359 = _6104;
      _6360 = _6105;
    } else {
      _6358 = (_6103 + _5860);
      _6359 = (_6104 + _5861);
      _6360 = (_6105 + _5862);
    }
    if (_1034 && ((uint)((int)(_4264) + (int)(-52)) > (uint)15)) {
      _6365 = dot(float3(_6095, _6096, _6097), float3(0.212671f, 0.71516f, 0.072169f));
      _6369 = max((max(_6365, 1.0f) / max(_6365, 0.1f)), 0.0f);
      _6380 = ((_6358 - _6095) + (_6369 * _6095));
      _6381 = ((_6359 - _6096) + (_6369 * _6096));
      _6382 = ((_6360 - _6097) + (_6369 * _6097));
    } else {
      _6380 = _6358;
      _6381 = _6359;
      _6382 = _6360;
    }
    _6383 = min(60000.0f, _6380);
    _6384 = min(60000.0f, _6381);
    _6385 = min(60000.0f, _6382);
    if (!_129) {
      [branch]
      if (_6328) {
        _6390 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6391 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6392 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6397 = (_6390 + _6383);
        _6398 = (_6391 + _6384);
        _6399 = (_6392 + _6385);
      } else {
        _6397 = _6383;
        _6398 = _6384;
        _6399 = _6385;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6408 = dot(float3(_6397, _6398, _6399), float3(0.212671f, 0.71516f, 0.072169f));
        _6409 = min((max(0.01f, _exposure3.w) * 4096.0f), _6408);
        _6413 = max(1e-09f, _6408);
        _6418 = ((_6409 * _6397) / _6413);
        _6419 = ((_6409 * _6398) / _6413);
        _6420 = ((_6409 * _6399) / _6413);
      } else {
        _6418 = _6397;
        _6419 = _6398;
        _6420 = _6399;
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
        float _rndx_ao = lerp(1.0f, saturate(_1699), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6418 *= _rndx_ao;
        _6419 *= _rndx_ao;
        _6420 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6418, _6419, _6420, 1.0f);
    }
  }
}
