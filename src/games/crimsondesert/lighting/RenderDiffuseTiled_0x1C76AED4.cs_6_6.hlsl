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
  float _1595;
  half _1596;
  float _1597;
  float _1598;
  float _1599;
  int _1600;
  float _1601;
  float _1602;
  float _1603;
  bool _1656;
  bool _1659;
  bool _1660;
  float _1678;
  float _1689;
  float _1690;
  float _1700;
  float _1701;
  half _1702;
  half _1703;
  half _1704;
  half _1705;
  half _1706;
  float _1718;
  bool _1741;
  float _1750;
  float _1791;
  float _1792;
  float _1880;
  float _1958;
  float _2137;
  float _2138;
  float _2139;
  float _2140;
  int _2141;
  float _2304;
  int _2305;
  float _2362;
  float _2374;
  float _2407;
  float _2494;
  float _2495;
  float _2496;
  float _2497;
  float _2499;
  float _2500;
  float _2501;
  float _2502;
  float _2506;
  float _2507;
  float _2508;
  float _2509;
  float _2510;
  float _2536;
  float _2561;
  bool _2573;
  half _2616;
  int _2617;
  float _2618;
  float _2619;
  float _2620;
  float _2638;
  float _2742;
  float _2761;
  float _2765;
  float _2789;
  float _2895;
  bool _2896;
  float _2897;
  float _2914;
  float _2923;
  float _2940;
  float _3054;
  int _3055;
  int _3056;
  float _3057;
  float _3058;
  float _3059;
  float _3060;
  float _3225;
  float _3226;
  float _3227;
  float _3228;
  float _3301;
  float _3314;
  float _3315;
  float _3316;
  float _3370;
  float _3371;
  float _3435;
  float _3436;
  float _3437;
  float _3506;
  float _3507;
  float _3508;
  float _3523;
  float _3524;
  float _3525;
  float _3526;
  float _3527;
  bool _3589;
  bool _3590;
  float _3628;
  float _3629;
  float _3630;
  float _3631;
  float _3697;
  float _3700;
  float _3701;
  float _3702;
  float _3703;
  float _3738;
  float _3739;
  float _3740;
  float _3755;
  float _3756;
  float _3757;
  float _3758;
  float _3787;
  float _3788;
  float _3789;
  float _3790;
  float _3791;
  half _3798;
  half _3799;
  half _3800;
  half _3801;
  half _3802;
  float _3803;
  float _3809;
  half _3810;
  half _3811;
  half _3812;
  half _3813;
  half _3814;
  float _3815;
  float _3816;
  float _3817;
  float _3818;
  float _3819;
  float _3820;
  half _3861;
  half _3862;
  half _3863;
  float _3878;
  float _3879;
  float _3880;
  float _3904;
  float _3938;
  float _3962;
  float _4027;
  float _4125;
  float _4126;
  float _4127;
  bool _4187;
  bool _4207;
  bool _4209;
  bool _4210;
  float _4233;
  int _4234;
  float _4235;
  float _4236;
  float _4237;
  float _4238;
  float _4285;
  float _4286;
  float _4323;
  float _4330;
  float _4331;
  float _4332;
  bool _4356;
  bool _4359;
  bool _4360;
  float _4377;
  float _4378;
  float _4379;
  float _4420;
  float _4562;
  float _4728;
  float _4729;
  float _4730;
  float _4731;
  float _4732;
  float _4733;
  float _4734;
  float _4735;
  float _4736;
  float _4908;
  float _4909;
  float _4910;
  float _4911;
  float _4912;
  float _4913;
  float _4914;
  float _4915;
  float _4916;
  float _5006;
  float _5007;
  float _5008;
  float _5047;
  float _5048;
  float _5049;
  float _5052;
  float _5053;
  float _5054;
  float _5080;
  float _5081;
  float _5082;
  float _5083;
  float _5084;
  float _5085;
  float _5153;
  float _5154;
  float _5155;
  float _5156;
  float _5157;
  float _5158;
  float _5159;
  float _5160;
  float _5192;
  float _5193;
  float _5194;
  float _5195;
  float _5196;
  float _5197;
  float _5198;
  float _5199;
  float _5200;
  float _5201;
  float _5202;
  float _5214;
  float _5215;
  float _5216;
  float _5228;
  float _5229;
  float _5230;
  float _5533;
  float _5549;
  float _5550;
  float _5551;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5557;
  float _5568;
  float _5569;
  float _5570;
  float _5582;
  float _5583;
  float _5584;
  float _5585;
  float _5586;
  float _5587;
  float _5588;
  float _5589;
  float _5590;
  float _5591;
  float _5592;
  float _5593;
  float _5595;
  float _5596;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5601;
  float _5602;
  float _5603;
  float _5604;
  float _5605;
  float _5606;
  float _5620;
  float _5621;
  float _5736;
  float _5737;
  float _5738;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  float _5743;
  float _5744;
  float _5788;
  float _5810;
  half _5871;
  float _5872;
  float _5910;
  float _5911;
  float _6006;
  float _6007;
  float _6008;
  bool _6024;
  half _6025;
  half _6026;
  half _6027;
  float _6089;
  float _6090;
  float _6091;
  float _6130;
  float _6131;
  float _6132;
  float _6175;
  float _6176;
  float _6177;
  float _6334;
  float _6335;
  float _6336;
  bool _6348;
  float _6388;
  float _6389;
  float _6390;
  float _6410;
  float _6411;
  float _6412;
  float _6427;
  float _6428;
  float _6429;
  float _6448;
  float _6449;
  float _6450;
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
  float _1610;
  float _1611;
  float _1612;
  half2 _1614;
  half2 _1621;
  half2 _1630;
  half2 _1639;
  float _1646;
  bool _1653;
  bool _1665;
  bool _1666;
  float _1668;
  bool _1671;
  bool _1673;
  uint _1680;
  half _1691;
  bool _1695;
  int _1707;
  bool _1708;
  bool _1709;
  bool _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1714;
  float _1719;
  int _1720;
  bool _1721;
  float _1752;
  float _1753;
  float _1754;
  float _1756;
  float _1757;
  float _1758;
  float _1760;
  float _1761;
  float _1762;
  float _1764;
  float _1765;
  float _1766;
  float _1778;
  float2 _1785;
  float _1794;
  float _1795;
  float _1796;
  float _1797;
  float _1798;
  float _1806;
  float _1808;
  float _1809;
  float _1812;
  float _1813;
  int _1816;
  int _1817;
  float _1818;
  float _1819;
  float _1822;
  float _1823;
  float _1824;
  float _1825;
  int4 _1827;
  int _1850;
  float _1871;
  float _1872;
  float _1873;
  float _1875;
  float _1876;
  float _1877;
  float _1886;
  float _1887;
  float _1888;
  float _1889;
  float _1890;
  float _1891;
  float _1895;
  float _1912;
  float _1913;
  float _1916;
  bool _1931;
  float _1933;
  float _1935;
  bool _1939;
  float _1942;
  float _1943;
  float _1944;
  float _1964;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _1976;
  float _1978;
  float _1991;
  float _1992;
  float _1993;
  float _1994;
  int _1996;
  int _1997;
  int _1998;
  int _1999;
  bool _2021;
  int _2023;
  bool _2025;
  int _2027;
  bool _2029;
  int _2031;
  bool _2033;
  bool _2046;
  bool _2048;
  bool _2057;
  bool _2079;
  int4 _2143;
  float _2162;
  float _2163;
  float _2164;
  float _2166;
  float _2171;
  float _2186;
  float _2187;
  float _2188;
  float _2190;
  float _2195;
  float _2210;
  float _2211;
  float _2212;
  float _2214;
  float _2219;
  float _2234;
  float _2235;
  float _2236;
  float _2238;
  float _2243;
  float _2246;
  float _2263;
  float _2264;
  float _2265;
  float _2266;
  float _2271;
  float _2273;
  float _2275;
  float _2277;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  int _2285;
  int _2286;
  int _2294;
  int _2296;
  float _2307;
  float _2309;
  float _2312;
  float _2315;
  uint _2316;
  half4 _2318;
  uint _2323;
  half4 _2324;
  half4 _2329;
  half4 _2334;
  float _2339;
  float _2348;
  float _2353;
  float _2364;
  float _2366;
  float _2369;
  bool _2370;
  bool _2375;
  float _2376;
  float4 _2379;
  float _2384;
  float _2387;
  float _2389;
  float _2390;
  float _2391;
  float _2392;
  float _2402;
  float _2448;
  float _2449;
  float _2450;
  float _2466;
  float _2467;
  float _2468;
  float _2473;
  float _2489;
  float _2517;
  float _2518;
  float _2519;
  float _2527;
  float _2528;
  float _2529;
  float _2537;
  float _2543;
  float _2553;
  float _2554;
  float _2555;
  float _2556;
  bool _2565;
  bool _2575;
  half _2578;
  uint _2601;
  int _2603;
  float4 _2610;
  float _2611;
  float _2612;
  float _2621;
  float _2622;
  float _2626;
  float _2629;
  float _2641;
  float _2642;
  float _2644;
  float _2645;
  float _2646;
  float _2648;
  float _2649;
  float _2650;
  float _2652;
  float _2653;
  float _2654;
  float _2656;
  float _2657;
  float _2658;
  float _2660;
  float _2664;
  float _2668;
  float _2670;
  float _2678;
  float _2679;
  float _2680;
  float _2681;
  float _2682;
  float _2683;
  float _2684;
  float _2691;
  int _2693;
  bool _2696;
  float _2698;
  float _2699;
  float _2700;
  float _2701;
  float _2702;
  float _2704;
  float _2707;
  float _2733;
  float _2744;
  float _2750;
  float _2767;
  float _2771;
  float _2775;
  float _2790;
  float _2791;
  float _2804;
  float _2805;
  float _2806;
  float _2807;
  float _2824;
  float _2825;
  float _2826;
  float _2827;
  float _2847;
  float _2863;
  float _2865;
  float _2881;
  float _2898;
  float _2899;
  bool _2901;
  float _2919;
  float _2933;
  float _2941;
  bool _2943;
  float _2950;
  float _2951;
  float _2954;
  float _2955;
  int _2958;
  int _2959;
  float _2960;
  float _2961;
  float _2962;
  float _2963;
  float _2964;
  float _2965;
  float _2966;
  float _2967;
  float _2968;
  float _2969;
  float _2972;
  float _2975;
  int4 _2991;
  int _2998;
  float _3027;
  float _3028;
  float _3029;
  float _3030;
  uint _3061;
  half4 _3063;
  float _3069;
  uint _3070;
  half4 _3071;
  float _3077;
  half4 _3078;
  float _3084;
  half4 _3085;
  float _3091;
  float _3160;
  float _3162;
  float _3164;
  float _3166;
  float _3167;
  float _3176;
  float _3183;
  float _3184;
  float _3186;
  float _3193;
  float _3231;
  float _3233;
  float _3236;
  float _3237;
  float _3238;
  float _3239;
  float _3252;
  float _3262;
  float _3263;
  float _3264;
  float _3276;
  float _3281;
  bool _3282;
  int _3284;
  float _3291;
  float _3303;
  bool _3304;
  float _3305;
  float _3306;
  float _3307;
  float _3308;
  float _3318;
  float _3319;
  float _3320;
  bool _3322;
  float _3323;
  float _3324;
  float _3325;
  float2 _3340;
  float2 _3346;
  float _3353;
  float _3354;
  float _3356;
  float _3364;
  float _3366;
  float _3373;
  float _3376;
  float _3377;
  float _3379;
  float _3384;
  float _3385;
  float _3386;
  float _3387;
  float _3388;
  float _3389;
  float4 _3394;
  float _3398;
  float _3399;
  float _3400;
  float _3402;
  float _3406;
  float _3407;
  float _3408;
  float _3410;
  float2 _3423;
  float _3430;
  float _3443;
  float2 _3448;
  float2 _3453;
  float _3457;
  float _3459;
  float _3476;
  float _3480;
  float _3481;
  float _3482;
  float _3489;
  float2 _3513;
  float _3530;
  float _3537;
  float _3538;
  float _3539;
  float _3560;
  float _3562;
  float _3563;
  float _3564;
  float4 _3570;
  int _3594;
  bool _3600;
  int _3603;
  int _3604;
  float _3610;
  float _3611;
  float4 _3622;
  float _3633;
  float _3635;
  float _3638;
  float _3641;
  float _3654;
  float _3655;
  float _3656;
  float _3661;
  int _3663;
  float _3666;
  float _3677;
  float _3695;
  float _3707;
  bool _3708;
  float _3711;
  float _3759;
  float _3760;
  float _3761;
  float _3766;
  float _3769;
  float _3776;
  float _3777;
  half4 _3822;
  float _3827;
  float _3828;
  float _3829;
  uint _3833;
  float _3849;
  float _3850;
  float _3851;
  float _3853;
  float _3865;
  bool _3866;
  float _3869;
  float _3872;
  float _3873;
  float _3875;
  float _3876;
  float _3883;
  float _3887;
  float _3889;
  float _3893;
  float _3895;
  float _3896;
  float _3899;
  float _3906;
  float _3911;
  float _3913;
  float _3921;
  float _3923;
  float _3927;
  float _3929;
  float _3930;
  float _3933;
  float _3940;
  float _3945;
  float _3947;
  float _3953;
  float _3954;
  float _3955;
  float _3956;
  float _3964;
  float _3966;
  float _3967;
  float _3968;
  float _3969;
  float _3970;
  float _3971;
  float _3972;
  float _3978;
  float _3983;
  float _3985;
  float _3989;
  float _3997;
  float _4004;
  float2 _4032;
  int _4036;
  float _4049;
  float _4050;
  float _4054;
  float _4056;
  float _4072;
  float _4073;
  float _4074;
  float _4090;
  float _4092;
  float _4098;
  float _4106;
  float _4110;
  float _4113;
  float _4119;
  float _4138;
  float _4139;
  float _4147;
  float _4149;
  float _4156;
  float _4157;
  float _4158;
  float _4159;
  float _4176;
  float _4178;
  float _4179;
  float _4180;
  float _4181;
  float _4189;
  float _4190;
  bool _4193;
  bool _4196;
  bool _4204;
  float _4217;
  float _4218;
  float _4219;
  uint16_t _4221;
  bool _4241;
  float _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4250;
  float _4251;
  float _4259;
  float _4264;
  float _4265;
  float _4266;
  float _4268;
  float _4269;
  float _4270;
  float _4271;
  bool _4272;
  float _4276;
  float _4292;
  float _4302;
  float _4303;
  float _4304;
  float _4305;
  int _4306;
  bool _4307;
  bool _4310;
  float _4313;
  float _4324;
  float _4333;
  float _4334;
  bool _4336;
  float _4338;
  float _4339;
  float _4340;
  bool _4342;
  float _4365;
  float _4368;
  float _4371;
  float _4372;
  float _4374;
  float _4375;
  float _4380;
  float _4381;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4388;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  float _4395;
  float _4397;
  float _4398;
  float _4400;
  bool _4401;
  bool _4402;
  bool _4403;
  float _4405;
  float _4407;
  int _4411;
  int _4415;
  float _4434;
  float _4438;
  float4 _4443;
  float _4450;
  float _4451;
  float _4452;
  float _4453;
  float _4464;
  float _4465;
  float _4471;
  float _4475;
  float _4476;
  float _4477;
  float _4481;
  float _4482;
  float _4483;
  float _4490;
  float _4494;
  float _4499;
  float _4501;
  float _4503;
  int _4505;
  float _4510;
  float _4512;
  float _4513;
  float _4515;
  float _4516;
  float _4517;
  float _4518;
  float _4519;
  float _4523;
  float _4524;
  float _4525;
  float _4526;
  float _4528;
  float _4534;
  float _4540;
  float _4541;
  float _4547;
  float _4550;
  float _4566;
  float _4575;
  float _4580;
  float _4586;
  float _4587;
  float _4591;
  float _4592;
  float _4597;
  float _4609;
  float _4613;
  float _4623;
  float _4624;
  float _4628;
  float _4630;
  float _4631;
  float _4647;
  float _4654;
  float _4664;
  float _4675;
  float _4680;
  float _4699;
  float _4701;
  float _4703;
  float _4705;
  float _4712;
  float _4713;
  float _4714;
  float _4724;
  float _4725;
  float _4726;
  bool _4738;
  bool _4739;
  bool _4740;
  float _4747;
  float _4755;
  float _4761;
  float _4762;
  float _4763;
  float _4764;
  float _4765;
  float _4766;
  float _4767;
  float _4774;
  float _4787;
  float _4790;
  float _4791;
  float _4793;
  float _4796;
  float _4797;
  float _4798;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4806;
  float _4807;
  float _4819;
  float _4823;
  float _4827;
  float _4828;
  float _4829;
  float _4830;
  float _4842;
  float _4846;
  float _4862;
  float _4867;
  float _4868;
  float _4878;
  float _4903;
  float _4919;
  float _4920;
  float _4921;
  float _4922;
  float _4925;
  float _4926;
  float _4927;
  float _4932;
  float _4933;
  float _4960;
  float _4963;
  float _4964;
  float _4966;
  float _4969;
  float _4970;
  float _4974;
  float _4975;
  float _4976;
  float _4978;
  float _4979;
  float _4991;
  float _4995;
  float _5016;
  float _5028;
  float _5032;
  float _5039;
  float _5056;
  float _5057;
  float _5066;
  float _5090;
  float _5094;
  float _5095;
  float _5096;
  float _5097;
  float _5098;
  float _5099;
  float _5101;
  float _5102;
  float _5103;
  float _5104;
  float _5105;
  float _5106;
  float _5107;
  float _5109;
  float _5111;
  float _5113;
  float _5124;
  float _5127;
  float _5182;
  float _5183;
  float _5184;
  float _5206;
  float _5220;
  float _5232;
  float _5236;
  float _5237;
  float _5239;
  float _5244;
  float _5252;
  float _5258;
  float _5260;
  float _5265;
  float _5280;
  float _5290;
  float _5293;
  float _5300;
  float _5301;
  float _5302;
  float _5308;
  float2 _5317;
  float2 _5320;
  float2 _5323;
  float _5332;
  float _5333;
  float _5334;
  float _5335;
  float _5336;
  float _5337;
  float _5338;
  float _5339;
  float _5340;
  float _5341;
  float _5342;
  float _5343;
  float _5344;
  float _5345;
  float _5346;
  float _5347;
  float _5348;
  float _5349;
  float _5359;
  float _5360;
  float _5361;
  float _5362;
  float _5363;
  float _5364;
  float _5372;
  float _5373;
  float _5374;
  float _5375;
  float _5377;
  float _5378;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5386;
  float _5387;
  float _5397;
  float _5420;
  float _5424;
  float _5428;
  float _5446;
  float _5453;
  float _5454;
  float _5455;
  float _5459;
  float _5466;
  float _5473;
  float _5481;
  float _5502;
  float _5534;
  float _5544;
  float _5571;
  float _5572;
  float _5573;
  float _5575;
  float _5577;
  float _5579;
  float _5614;
  float _5616;
  float _5623;
  float _5626;
  float _5627;
  float _5629;
  float4 _5637;
  float _5641;
  float _5642;
  float _5643;
  float _5645;
  float _5649;
  float _5650;
  float _5651;
  float _5653;
  float _5654;
  float _5655;
  float _5656;
  float _5668;
  float _5669;
  float _5672;
  float _5673;
  float _5687;
  float _5689;
  float _5691;
  float _5692;
  float _5694;
  float _5710;
  float _5717;
  float _5722;
  float _5751;
  float _5752;
  float _5753;
  int _5755;
  uint _5756;
  bool _5771;
  float _5778;
  float _5790;
  float _5795;
  float _5799;
  float _5801;
  float _5802;
  float _5805;
  float _5812;
  float _5817;
  float _5819;
  float _5823;
  float _5836;
  float _5840;
  float _5841;
  float _5842;
  float _5844;
  float _5845;
  half _5852;
  half _5853;
  half _5854;
  int _5855;
  float _5873;
  float _5874;
  float _5875;
  float _5876;
  float _5882;
  float _5889;
  float _5890;
  float _5891;
  float _5892;
  float _5893;
  float _5894;
  float2 _5906;
  float _5915;
  float _5916;
  float _5917;
  float _5919;
  float _5926;
  float _5927;
  float _5928;
  float _5945;
  float _5946;
  float _5947;
  float _5948;
  float _5959;
  half _5969;
  half _5970;
  half _5971;
  bool _5972;
  float _5980;
  float _5981;
  float _5989;
  float _6010;
  float _6028;
  float _6029;
  float _6030;
  float _6034;
  float _6035;
  float _6036;
  float _6065;
  float _6066;
  float _6067;
  float _6068;
  float _6081;
  float _6082;
  float _6083;
  float _6101;
  float _6102;
  float _6103;
  float _6105;
  float _6106;
  float _6107;
  float _6108;
  float _6109;
  float _6110;
  float _6114;
  float _6115;
  float _6116;
  float _6120;
  float _6121;
  float _6122;
  bool _6135;
  float _6137;
  float _6150;
  float _6151;
  float _6152;
  float _6153;
  float _6154;
  float _6155;
  float _6159;
  float _6160;
  float _6161;
  float _6165;
  float _6166;
  float _6167;
  int _6192;
  float _6197;
  float _6200;
  float _6201;
  float _6208;
  float _6209;
  float _6210;
  float _6216;
  float _6220;
  float _6224;
  float _6225;
  float _6229;
  float _6230;
  int _6232;
  int _6233;
  float _6234;
  float _6235;
  float _6236;
  float _6238;
  int _6242;
  int _6243;
  float _6263;
  float _6264;
  float _6266;
  float _6276;
  float3 _6278;
  float _6288;
  float _6289;
  float _6290;
  float _6296;
  float _6300;
  float _6307;
  float _6308;
  float _6309;
  float3 _6314;
  float _6321;
  float _6322;
  float _6323;
  bool _6349;
  int _6374;
  float _6395;
  float _6399;
  float _6413;
  float _6414;
  float _6415;
  float _6420;
  float _6421;
  float _6422;
  float _6431;
  float _6435;
  float _6438;
  float _6439;
  float _6443;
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
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_293 * 0.3395996h)) + ((half)(_292 * 0.61328125h)))) + ((half)(_294 * 0.04736328h))));
    // [sem: expr_sat]
    _311 = saturate((half)(((half)(((half)(_293 * 0.9165039h)) + ((half)(_292 * 0.07019043h)))) + ((half)(_294 * 0.013450623h))));
    // [sem: expr_sat]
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
          _1595 = _1166;
          _1596 = 0.0h;
          _1597 = _734;
          _1598 = _735;
          _1599 = _736;
          _1600 = 51;
          _1601 = 0.0f;
          _1602 = 0.0f;
          _1603 = 0.0f;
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
        _1595 = _1218;
        _1596 = _1222;
        _1597 = _1219;
        _1598 = _1220;
        _1599 = _1221;
        _1600 = _1148;
        _1601 = 0.0f;
        _1602 = 0.0f;
        _1603 = 0.0f;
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
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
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
      _1595 = _1224;
      _1596 = _1228;
      _1597 = _1225;
      _1598 = _1226;
      _1599 = _1227;
      _1600 = _1148;
      _1601 = max(0.01f, ((_1581 * (_1242 - _1574)) + _1574));
      _1602 = max(0.01f, ((_1581 * (_1243 - _1575)) + _1575));
      _1603 = max(0.01f, ((_1581 * (_1244 - _1576)) + _1576));
    }
    _1610 = -0.0f - min(0.0f, (-0.0f - ((((float(_938.x) * _933) + (float(_949.x) * _934)) + (float(_963.x) * _935)) + (float(_976.x) * _936))));
    _1611 = -0.0f - min(0.0f, (-0.0f - ((((float(_938.y) * _933) + (float(_949.y) * _934)) + (float(_963.y) * _935)) + (float(_976.y) * _936))));
    _1612 = -0.0f - min(0.0f, (-0.0f - ((((float(_938.z) * _933) + (float(_949.z) * _934)) + (float(_963.z) * _935)) + (float(_976.z) * _936))));
    _1614 = __3__36__0__0__g_sceneAO.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1621 = __3__36__0__0__g_sceneAO.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1630 = __3__36__0__0__g_sceneAO.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1639 = __3__36__0__0__g_sceneAO.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1646 = (((float(_1621.x) * _934) + (float(_1614.x) * _933)) + (float(_1630.x) * _935)) + (float(_1639.x) * _936);
    bool __defer_1594_1655 = false;
    if ((uint)_1600 > (uint)11) {
      _1653 = ((uint)_1600 < (uint)19);
      if (!((uint)_1600 < (uint)20)) {
        _1656 = _1653;
        __defer_1594_1655 = true;
      } else {
        _1659 = _1653;
        _1660 = true;
      }
    } else {
      if (!((uint)_1600 > (uint)10)) {
        _1656 = false;
        __defer_1594_1655 = true;
      } else {
        _1659 = false;
        _1660 = true;
      }
    }
    if (__defer_1594_1655) {
      _1659 = _1656;
      _1660 = (_1600 == 107);
    }
    _1665 = (_1600 == 65);
    _1666 = or(_1665, or(_1659, or((_1600 == 96), _1660)));
    _1668 = select(_1666, float(_1596), 0.0f);
    _1671 = ((uint)(_1600 & 24) > (uint)23);
    if (_1671) {
      _1673 = (_1600 == 29);
      if (_1673) {
        _1678 = float(saturate(_280));
      } else {
        _1678 = 0.0f;
      }
      _1680 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1689 = select(((_1680 & 128) != 0), 1.0f, 0.0f);
        _1690 = (((float)((uint)((uint)(_1680 & 127)))) * 0.007874016f);
      } else {
        _1689 = 0.0f;
        _1690 = 0.0f;
      }
      _1691 = half(_1690);
      _1695 = (_1691 > 0.99902344h);
      _1700 = _1689;
      _1701 = _1678;
      _1702 = _1691;
      _1703 = (half)(select(or((_1600 == 24), _1673), 0.010002136f, _280));
      _1704 = (half)(select(_1695, 1.0f, _310));
      _1705 = (half)(select(_1695, 1.0f, _311));
      _1706 = (half)(select(_1695, 1.0f, _312));
    } else {
      _1700 = 0.0f;
      _1701 = 0.0f;
      _1702 = (half)(select(_1666, 0.0f, _1596));
      _1703 = _280;
      _1704 = _310;
      _1705 = _311;
      _1706 = _312;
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
      float3 _rndx_fcBaseColor = float3(float(_1704), float(_1705), float(_1706));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1704 = half(_rndx_fscColor.x);
      _1705 = half(_rndx_fscColor.y);
      _1706 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1707 = _1600 & -2;
    _1708 = (_1707 == 66);
    _1709 = (_1600 == 52);
    _1710 = or(_1709, _1708);
    _1711 = -0.0f - _1080;
    _1712 = -0.0f - _1081;
    _1713 = -0.0f - _1082;
    _1714 = dot(float3(_1711, _1712, _1713), float3(_734, _735, _736));
    if (_1710) {
      _1718 = abs(_1714);
    } else {
      _1718 = _1714;
    }
    _1719 = saturate(_1718);  // [sem: _1718_sat]
    _1720 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1721 = (_1720 == 0);
    if (_1721) {
      bool __defer_1722_1738 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1722_1738 = true;
        } else {
          _1741 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1722_1738 = true;
            } else {
              _1741 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1722_1738 = true;
            } else {
              _1741 = true;
            }
          }
        } else {
          __defer_1722_1738 = true;
        }
      }
      if (__defer_1722_1738) {
        _1741 = (_120 == 98);
      }
    } else {
      _1741 = true;
    }
    [branch]
    if (_1671) {
      _1750 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1750 = _115.x;
    }
    _1752 = _projToPrevProj[0].x;
    _1753 = _projToPrevProj[1].x;
    _1754 = _projToPrevProj[3].x;
    _1756 = _projToPrevProj[0].y;
    _1757 = _projToPrevProj[1].y;
    _1758 = _projToPrevProj[3].y;
    _1760 = _projToPrevProj[0].z;
    _1761 = _projToPrevProj[1].z;
    _1762 = _projToPrevProj[3].z;
    _1764 = _projToPrevProj[0].w;
    _1765 = _projToPrevProj[1].w;
    _1766 = _projToPrevProj[3].w;
    _1778 = mad(_1762, _1750, mad(_1758, _1038, (_1754 * _1036))) + _1766;
    if (_1741) {
      _1785 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1791 = (_1785.x * 2.0f);
      _1792 = (_1785.y * 2.0f);
    } else {
      _1791 = (((mad(_1760, _1750, mad(_1756, _1038, (_1752 * _1036))) + _1764) / _1778) - _1036);
      _1792 = (((mad(_1761, _1750, mad(_1757, _1038, (_1753 * _1036))) + _1765) / _1778) - _1038);
    }
    _1794 = _555 / max(1e-07f, _1750);
    _1795 = _1791 * 0.5f;
    _1796 = _1792 * 0.5f;
    _1797 = _1795 + _112;
    _1798 = _113 - _1796;
    _1806 = select(or(or((_1797 < 0.0f), (_1797 > 1.0f)), or((_1798 < 0.0f), (_1798 > 1.0f))), 1.0f, 0.0f);
    _1808 = _bufferSizeAndInvSize.x;
    _1809 = _bufferSizeAndInvSize.y;
    _1812 = (_1808 * _1797) + -0.5f;
    _1813 = (_1809 * _1798) + -0.5f;
    _1816 = (int)(floor(_1812));
    _1817 = (int)(floor(_1813));
    _1818 = (float)((int)(_1816));
    _1819 = (float)((int)(_1817));
    _1822 = _bufferSizeAndInvSize.z;
    _1823 = _bufferSizeAndInvSize.w;
    _1824 = (_1818 + 0.5f) * _1822;
    _1825 = (_1819 + 0.5f) * _1823;
    _1827 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1824, _1825));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1850 = mad(((uint)((uint)(_1827.w)) >> 24), 16777216, mad(((uint)((uint)(_1827.z)) >> 24), 65536, mad(((uint)((uint)(_1827.y)) >> 24), 256, ((uint)((uint)(_1827.x)) >> 24))));
    if (_1721) {
      bool __defer_1851_1869 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1851_1869 = true;
        } else {
          _1880 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1851_1869 = true;
            } else {
              _1880 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1851_1869 = true;
            } else {
              _1880 = 0.0f;
            }
          }
        } else {
          __defer_1851_1869 = true;
        }
      }
      if (__defer_1851_1869) {
        _1871 = _diffViewPosAccurate.x;
        _1872 = _diffViewPosAccurate.y;
        _1873 = _diffViewPosAccurate.z;
        _1875 = _viewDir.x;
        _1876 = _viewDir.y;
        _1877 = _viewDir.z;
        _1880 = dot(float3(_1875, _1876, _1877), float3(_1871, _1872, _1873));
      }
    } else {
      _1880 = 0.0f;
    }
    _1886 = _screenPercentage.x;
    _1887 = _screenPercentage.y;
    _1888 = _1886 * 2.0f;
    _1889 = _1888 * abs(_112 + -0.5f);
    _1890 = _1887 * 2.0f;
    _1891 = _1890 * abs(_113 + -0.5f);
    _1895 = sqrt(dot(float2(_1889, _1891), float2(_1889, _1891)) + 1.0f) * _1794;
    _1912 = _1888 * abs(_1797 + -0.5f);
    _1913 = _1890 * abs(_1798 + -0.5f);
    _1916 = sqrt(dot(float2(_1912, _1913), float2(_1912, _1913)) + 1.0f);
    _1931 = or(_641, ((uint)((int)(_1600) + (int)(-97)) < (uint)2));
    _1933 = _1794 * _1794;
    _1935 = (_1933 * select(_1931, 0.5f, 0.2f)) + 1.0f;
    _1939 = ((uint)((int)(_1600) + (int)(-51)) < (uint)17);
    if (_1939) {
      _1942 = _diffViewPosAccurate.x;
      _1943 = _diffViewPosAccurate.y;
      _1944 = _diffViewPosAccurate.z;
      _1958 = (1000.0f - (saturate((float)((bool)((sqrt(((_1942 * _1942) + (_1943 * _1943)) + (_1944 * _1944)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1958 = 50.0f;
    }
    _1964 = select(_1939, 0.0f, ((_576 * 0.1f) * max(0.0f, (_1794 + -1.0f))));
    _1969 = max(0.0f, (abs(_1895 - (_1916 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1827.x & 16777215)))) * 5.960465e-08f))) - _1880))) - _1964));
    _1970 = max(0.0f, (abs(_1895 - (_1916 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1827.y & 16777215)))) * 5.960465e-08f))) - _1880))) - _1964));
    _1971 = max(0.0f, (abs(_1895 - (_1916 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1827.z & 16777215)))) * 5.960465e-08f))) - _1880))) - _1964));
    _1972 = max(0.0f, (abs(_1895 - (_1916 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1827.w & 16777215)))) * 5.960465e-08f))) - _1880))) - _1964));
    _1973 = _1969 * _1969;
    _1974 = _1970 * _1970;
    _1975 = _1971 * _1971;
    _1976 = _1972 * _1972;
    _1978 = (-1.442695f / ((_1933 * 0.1f) + 1.0f)) * select(_1931, 0.2f, _1958);
    _1991 = select((_1973 > _1935), 0.0f, exp2(_1978 * _1973));
    _1992 = select((_1974 > _1935), 0.0f, exp2(_1974 * _1978));
    _1993 = select((_1975 > _1935), 0.0f, exp2(_1975 * _1978));
    _1994 = select((_1976 > _1935), 0.0f, exp2(_1976 * _1978));
    if (!_1671) {
      _1996 = _1850 & 127;
      _1997 = _1850 & 32512;
      _1998 = _1850 & 8323072;
      _1999 = _1850 & 2130706432;
      _2021 = ((uint)((int)(_1996) + (int)(-51)) < (uint)17);
      _2023 = ((uint)((uint)(_1850)) >> 8) & 127;
      _2025 = ((uint)((int)(_2023) + (int)(-51)) < (uint)17);
      _2027 = ((uint)((uint)(_1850)) >> 16) & 127;
      _2029 = ((uint)((int)(_2027) + (int)(-51)) < (uint)17);
      _2031 = ((uint)((uint)(_1850)) >> 24) & 127;
      _2033 = ((uint)((int)(_2031) + (int)(-51)) < (uint)17);
      _2046 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _2048 = or((_1720 != 0), _2046);
      _2057 = (_1600 == 6);
      _2079 = ((uint)((int)(_1600) + (int)(-105)) < (uint)3);
      _2137 = (_1991 * ((float)((bool)(and(or(_678, and((_1996 != 52), ((_1850 & 126) != 66))), (!or((_2048 ^ or(((_1850 & 128) != 0), _2021)), or((_2057 ^ (_1996 == 6)), or((_2046 ^ _2021), (_2079 ^ or((_1996 == 107), ((uint)((int)(_1996) + (int)(-105)) < (uint)2))))))))))));
      _2138 = (_1992 * ((float)((bool)(and(or(_678, and((_1997 != 13312), ((_1850 & 32256) != 16896))), (!or((_2048 ^ or(((_1850 & 32768) != 0), _2025)), or((_2057 ^ (_1997 == 1536)), or((_2046 ^ _2025), (_2079 ^ or(((_1850 & 32000) == 26880), (_1997 == 27136))))))))))));
      _2139 = (_1993 * ((float)((bool)(and(or(_678, and((_1998 != 3407872), ((_1850 & 8257536) != 4325376))), (!or((_2048 ^ or(((_1850 & 8388608) != 0), _2029)), or((_2057 ^ (_1998 == 393216)), or((_2046 ^ _2029), (_2079 ^ or(((_1850 & 8192000) == 6881280), (_1998 == 6946816))))))))))));
      _2140 = (_1994 * ((float)((bool)(and(or(_678, and((_1999 != 872415232), ((_1850 & 2113929216) != 1107296256))), (!or((_2048 ^ or(((int)_1850 < (int)0), _2033)), or((_2057 ^ (_1999 == 100663296)), or((_2046 ^ _2033), (_2079 ^ or(((_1850 & 2097152000) == 1761607680), (_1999 == 1778384896))))))))))));
      _2141 = ((int)(uint)((int)(or(or((_1999 == 671088640), ((uint)((int)(_2031) + (int)(-12)) < (uint)9)), or(or((_1998 == 2621440), ((uint)((int)(_2027) + (int)(-12)) < (uint)9)), or(or((_1996 == 40), ((uint)((int)(_1996) + (int)(-12)) < (uint)9)), or((_1997 == 10240), ((uint)((int)(_2023) + (int)(-12)) < (uint)9))))))));
    } else {
      _2137 = _1991;
      _2138 = _1992;
      _2139 = _1993;
      _2140 = _1994;
      _2141 = 0;
    }
    _2143 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1824, _1825));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2162 = min(1.0f, ((((float)((uint)((uint)(_2143.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2164 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2166 = rsqrt(dot(float3(_2162, _2163, _2164), float3(_2162, _2163, _2164)));  // [sem: invLength]
    _2171 = saturate(dot(float3(_734, _735, _736), float3((_2166 * _2162), (_2166 * _2163), (_2166 * _2164))));  // [sem: expr_sat]
    _2186 = min(1.0f, ((((float)((uint)((uint)(_2143.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2187 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2188 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2190 = rsqrt(dot(float3(_2186, _2187, _2188), float3(_2186, _2187, _2188)));  // [sem: invLength]
    _2195 = saturate(dot(float3(_734, _735, _736), float3((_2190 * _2186), (_2190 * _2187), (_2190 * _2188))));  // [sem: expr_sat]
    _2210 = min(1.0f, ((((float)((uint)((uint)(_2143.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2211 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2212 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2214 = rsqrt(dot(float3(_2210, _2211, _2212), float3(_2210, _2211, _2212)));  // [sem: invLength]
    _2219 = saturate(dot(float3(_734, _735, _736), float3((_2214 * _2210), (_2214 * _2211), (_2214 * _2212))));  // [sem: expr_sat]
    _2234 = min(1.0f, ((((float)((uint)((uint)(_2143.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2235 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2236 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2143.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2238 = rsqrt(dot(float3(_2234, _2235, _2236), float3(_2234, _2235, _2236)));  // [sem: invLength]
    _2243 = saturate(dot(float3(_734, _735, _736), float3((_2238 * _2234), (_2238 * _2235), (_2238 * _2236))));  // [sem: expr_sat]
    _2246 = select(or(_1709, or(_1708, _1931)), 0.01f, 1.0f);
    _2263 = _1812 - _1818;
    _2264 = _1813 - _1819;
    _2265 = 1.0f - _2263;
    _2266 = 1.0f - _2264;
    _2271 = (_2265 * _2264) * _2137;
    _2273 = (_2264 * _2263) * _2138;
    _2275 = (_2266 * _2263) * _2139;
    _2277 = (_2266 * _2265) * _2140;
    _2279 = saturate(select(_1671, 1.0f, (pow(_2219, _2246))) * _2271);  // [sem: expr_sat]
    _2280 = saturate(select(_1671, 1.0f, (pow(_2243, _2246))) * _2273);  // [sem: expr_sat]
    _2281 = saturate(select(_1671, 1.0f, (pow(_2195, _2246))) * _2275);  // [sem: expr_sat]
    _2282 = saturate(select(_1671, 1.0f, (pow(_2171, _2246))) * _2277);  // [sem: expr_sat]
    _2285 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2286 = WaveReadLaneFirst(_2285);
    [branch]
    if (!(_2286 == 0)) {
      _2294 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _2296 = (uint)((uint)(_2294)) >> 2;
      if (!(_2294 == 0)) {
        _2304 = max((saturate(dot(float3(_1610, _1611, _1612), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1806);
        _2305 = _2296;
      } else {
        _2304 = _1806;
        _2305 = _2296;
      }
    } else {
      _2304 = _1806;
      _2305 = 0;
    }
    _2307 = _temporalReprojectionParams.w;
    _2309 = _environmentLightingHistory[1].w;
    _2312 = _renderParams.y;
    _2315 = saturate(max(_2304, ((_2309 + _2307) + _2312)));  // [sem: expr_sat]
    _2316 = (uint)((uint)(_1817)) + (uint)(1);
    _2318 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1816, _2316, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2323 = (uint)((uint)(_1816)) + (uint)(1);
    _2324 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2323, _2316, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2329 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2323, _1817, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2334 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1816, _1817, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2339 = dot(float4(_2279, _2280, _2281, _2282), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2348 = saturate(dot(float4(_2279, _2280, _2281, _2282), float4(float(_2318.w), float(_2324.w), float(_2329.w), float(_2334.w))) * (1.0f / max(1.0f, _2339)));
    _2353 = sqrt((_1792 * _1792) + (_1791 * _1791)) * 50.0f;
    if (_1939) {
      _2362 = saturate(1.0f - _2353);  // [sem: expr_sat]
    } else {
      _2362 = (1.0f - (saturate(_2353) * 0.5f));  // [sem: expr_sat]
    }
    _2364 = _bufferSizeAndInvSize.w;
    _2366 = max(1.0f, (_2364 * 2160.0f));
    _2369 = min(31.0f, ((_2362 * 15.0f) * _2366));
    _2370 = (_1600 == 29);
    if (_2370) {
      _2374 = min(2.0f, _2369);
    } else {
      _2374 = _2369;
    }
    _2375 = (_1600 == 24);
    _2376 = select(_2375, 1.0f, _2348);
    _2379 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2384 = saturate(_2379.w);  // [sem: expr_sat]
    _2387 = 1.0f / max(1e-06f, _2339);
    _2389 = _2387 * _2279;
    _2390 = _2387 * _2280;
    _2391 = _2387 * _2281;
    _2392 = _2387 * _2282;
    if (!((_2387 * _2339) == 0.0f)) {
      _2402 = _renderParams.z;
      _2407 = saturate(saturate(max(_2315, (1.0f / ((saturate((_2376 * _2376) * 4.0f) * _2374) + 1.0f))) + _2402));  // [sem: expr_sat]
    } else {
      _2407 = 1.0f;  // [sem: expr_sat]
    }
    _2448 = _exposure4.x;
    _2449 = 1.0f / _2448;
    _2450 = _exposure4.y;
    _2466 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2392 * float(_2334.x)) + ((_2391 * float(_2329.x)) + ((_2389 * float(_2318.x)) + (_2390 * float(_2324.x))))))) * _2450)))));
    _2467 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2392 * float(_2334.y)) + ((_2391 * float(_2329.y)) + ((_2389 * float(_2318.y)) + (_2390 * float(_2324.y))))))) * _2450)))));
    _2468 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2392 * float(_2334.z)) + ((_2391 * float(_2329.z)) + ((_2389 * float(_2318.z)) + (_2390 * float(_2324.z))))))) * _2450)))));
    bool __defer_2406_2498 = false;
    bool __defer_2406_2493 = false;
    if (_2312 == 0.0f) {
      if (_1708) {
        _2499 = _2466;
        _2500 = _2467;
        _2501 = _2468;
        _2502 = _2407;
        __defer_2406_2498 = true;
      } else {
        if (!_1709) {
          _2473 = dot(float3(_2466, _2467, _2468), float3(0.212671f, 0.71516f, 0.072169f));
          _2489 = ((min(_2473, _2379.y) / max(1e-06f, _2473)) * _2384) + saturate(1.0f - _2384);
          _2494 = saturate(((_2384 * 0.5f) * saturate(((_2379.x - _2473) * 2.0f) / max(1e-06f, _2379.x))) + _2407);  // [sem: expr_sat]
          _2495 = (_2489 * _2466);
          _2496 = (_2489 * _2467);
          _2497 = (_2489 * _2468);
        } else {
          _2494 = _2407;  // [sem: expr_sat]
          _2495 = _2466;
          _2496 = _2467;
          _2497 = _2468;
        }
        __defer_2406_2493 = true;
      }
    } else {
      _2494 = _2407;  // [sem: expr_sat]
      _2495 = _2466;
      _2496 = _2467;
      _2497 = _2468;
      __defer_2406_2493 = true;
    }
    if (__defer_2406_2493) {
      if (!_2375) {
        _2499 = _2495;
        _2500 = _2496;
        _2501 = _2497;
        _2502 = _2494;
        __defer_2406_2498 = true;
      } else {
        _2506 = _2495;
        _2507 = _2496;
        _2508 = _2497;
        _2509 = _2494;
        _2510 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2406_2498) {
      _2506 = _2499;
      _2507 = _2500;
      _2508 = _2501;
      _2509 = _2502;
      _2510 = saturate(_2348 + 0.0625f);  // [sem: expr_sat]
    }
    _2517 = (_2509 * (_1610 - _2506)) + _2506;
    _2518 = (_2509 * (_1611 - _2507)) + _2507;
    _2519 = (_2509 * (_1612 - _2508)) + _2508;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2517)), (half)(half(_2518)), (half)(half(_2519)), (half)(half(_2510)));
    _2527 = float(_1704);
    _2528 = float(_1705);
    _2529 = float(_1706);
    if ((_1600 & -5) == 51) {
      _2536 = saturate(((_2528 + _2527) + _2529) * 1.2f);  // [sem: expr_sat]
    } else {
      _2536 = 1.0f;  // [sem: expr_sat]
    }
    _2537 = float(_1702);
    _2543 = (0.7f / min(max(max(max(_2527, _2528), _2529), 0.01f), 0.7f)) * _2536;
    _2553 = (((_2543 * _2527) + -0.04f) * _2537) + 0.04f;
    _2554 = (((_2543 * _2528) + -0.04f) * _2537) + 0.04f;
    _2555 = (((_2543 * _2529) + -0.04f) * _2537) + 0.04f;
    _2556 = select(_1671, 1.0f, ((((float(_1621.y) * _934) + (float(_1614.y) * _933)) + (float(_1630.y) * _935)) + (float(_1639.y) * _936)));
    if (!_1671) {
      _2561 = saturate(1.0f - _1646);  // [sem: expr_sat]
    } else {
      _2561 = 1.0f;  // [sem: expr_sat]
    }
    _2565 = or((_1600 == 98), (_1707 == 96));
    if (!_2565) {
      bool __branch_chain_2566;
      if ((uint)((int)(_1600) + (int)(-105)) < (uint)2) {
        _2573 = _188;
        __branch_chain_2566 = true;
      } else {
        if (!((uint)((int)(_1600) + (int)(-11)) < (uint)9)) {
          _2573 = false;
          __branch_chain_2566 = true;
        } else {
          _2616 = 0.0h;
          _2617 = _1600;
          _2618 = 0.0f;
          _2619 = 0.0f;
          _2620 = 0.0f;
          __branch_chain_2566 = false;
        }
      }
      if (__branch_chain_2566) {
        _2575 = or((_1600 == 107), _2573);
        _2578 = select(_2575, 0.0f, _1702);
        if (or(_2575, (!_1665))) {
          bool __defer_2579_2598 = false;
          if (!(_1600 == 33)) {
            if (_1600 == 53) {
              if (!((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2579_2598 = true;
              } else {
                _2616 = _2578;
                _2617 = 51;
                _2618 = 0.0f;
                _2619 = 0.0f;
                _2620 = 0.0f;
              }
            } else {
              if (_1600 == 54) {
                _2616 = _2578;
                _2617 = select(((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2618 = 0.0f;
                _2619 = 0.0f;
                _2620 = 0.0f;
              } else {
                _2616 = _2578;
                _2617 = _1600;
                _2618 = 0.0f;
                _2619 = 0.0f;
                _2620 = 0.0f;
              }
            }
          } else {
            __defer_2579_2598 = true;
          }
          if (__defer_2579_2598) {
            _2601 = (uint)((_1104 * 255.0f) + 0.5f);
            _2603 = ((uint)((uint)(_2601)) >> 5) & 7;
            if (!(_2603 == 0)) {
              _2610 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2603) + (int)(1)))];
              _2611 = _2610.x;
              _2612 = _2610.y;
              _2616 = _2578;
              _2617 = _1600;
              _2618 = min((1.0f - _2612), _2611);
              _2619 = (((float)((uint)((uint)(_2601 & 31)))) * 0.032258064f);
              _2620 = _2611;
            } else {
              _2616 = _2578;
              _2617 = _1600;
              _2618 = 0.0f;
              _2619 = 0.0f;
              _2620 = 0.0f;
            }
          }
        } else {
          _2616 = 0.0h;
          _2617 = 65;
          _2618 = 0.0f;
          _2619 = 0.0f;
          _2620 = 0.0f;
        }
      }
    } else {
      _2616 = 0.0h;
      _2617 = _1600;
      _2618 = 0.0f;
      _2619 = 0.0f;
      _2620 = 0.0f;
    }
    _2621 = float(_1703);
    _2622 = max(0.1f, _2621);
    _2626 = (_1077 * _1077) + (_1075 * _1075);
    _2629 = sqrt(_2626 + (_1076 * _1076)) * 2.0f;
    [branch]
    if (_1703 < 0.099975586h) {
      _2638 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2638 = min(1000.0f, _2629);
    }
    _2641 = _nearFarProj.x;
    _2642 = _2641 / (_2638 + _124);
    _2644 = _projToPrevProj[0].x;
    _2645 = _projToPrevProj[1].x;
    _2646 = _projToPrevProj[3].x;
    _2648 = _projToPrevProj[0].y;
    _2649 = _projToPrevProj[1].y;
    _2650 = _projToPrevProj[3].y;
    _2652 = _projToPrevProj[0].z;
    _2653 = _projToPrevProj[1].z;
    _2654 = _projToPrevProj[3].z;
    _2656 = _projToPrevProj[0].w;
    _2657 = _projToPrevProj[1].w;
    _2658 = _projToPrevProj[3].w;
    _2660 = mad(_2648, _1038, (_2644 * _1036));
    _2664 = mad(_2649, _1038, (_2645 * _1036));
    _2668 = mad(_2650, _1038, (_2646 * _1036));
    _2670 = mad(_2654, _2642, _2668) + _2658;
    _2678 = mad(_2654, _115.x, _2668) + _2658;
    _2679 = (mad(_2652, _115.x, _2660) + _2656) / _2678;
    _2680 = (mad(_2653, _115.x, _2664) + _2657) / _2678;
    _2681 = _2679 - _1036;
    _2682 = _2680 - _1038;
    _2683 = ((mad(_2652, _2642, _2660) + _2656) / _2670) - _2679;
    _2684 = ((mad(_2653, _2642, _2664) + _2657) / _2670) - _2680;
    _2691 = _renderParams.y;
    _2693 = _2617 & -2;
    _2696 = (_2617 == 29);
    _2698 = select(or(_2696, or((_2693 == 24), (_2691 > 0.0f))), 1.0f, _2556);
    _2699 = _2698 * ((((_997.x * _934) + (_990.x * _933)) + (_1007.x * _935)) + (_1017.x * _936));
    _2700 = _2698 * ((((_997.y * _934) + (_990.y * _933)) + (_1007.y * _935)) + (_1017.y * _936));
    _2701 = _2698 * ((((_997.z * _934) + (_990.z * _933)) + (_1007.z * _935)) + (_1017.z * _936));
    _2702 = float(_2616);
    _2704 = _cavityParams.y;
    _2707 = min(max((_2704 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2733 = saturate(saturate(1.0f - (((_2702 * _124) / max(0.001f, _1719)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2707 * 0.075f)) + max(0.02f, _2621)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2702) * 0.75f)));
    if (_2617 == 64) {
      _2742 = ((saturate(_124 * 0.25f) * (_2733 + -0.39990234f)) + 0.39990234f);
    } else {
      _2742 = _2733;
    }
    _2744 = (_2707 * 16.0f) + 16.0f;
    _2750 = select((_2707 > 1.0f), 0.0f, saturate((1.0f / _2744) * (_124 - _2744)));
    if (_2617 == 105) {
      _2761 = 1.0f;
      _2765 = select((_2617 == 65), 0.0f, _2761);
    } else {
      if (!((uint)(_2617 & 24) > (uint)23)) {
        _2761 = select((_2617 == 107), 1.0f, ((_2750 + _2742) - (_2750 * _2742)));
        _2765 = select((_2617 == 65), 0.0f, _2761);
      } else {
        _2765 = 0.0f;
      }
    }
    _2767 = _lightingParams.y;
    _2771 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2775 = saturate(1.0f - (select((_2767 == 0.0f), 0.0f, _2765) * _2771)) * saturate(sqrt((_2684 * _2684) + (_2683 * _2683)));
    bool __defer_2764_2786 = false;
    if ((uint)_2617 > (uint)50) {
      if ((uint)_2617 < (uint)68) {
        if (or((_2617 == 52), (_2693 == 66))) {
          __defer_2764_2786 = true;
        } else {
          _2789 = _2622;
        }
      } else {
        _2789 = _2622;
      }
    } else {
      if (_2693 == 66) {
        __defer_2764_2786 = true;
      } else {
        _2789 = _2622;
      }
    }
    if (__defer_2764_2786) {
      _2789 = max(0.9f, _2622);
    }
    _2790 = _2789 * _2789;
    _2791 = _2790 * _2790;
    _2804 = (((_2791 * _2219) - _2219) * _2219) + 1.0f;
    _2805 = (((_2791 * _2243) - _2243) * _2243) + 1.0f;
    _2806 = (((_2791 * _2195) - _2195) * _2195) + 1.0f;
    _2807 = (((_2791 * _2171) - _2171) * _2171) + 1.0f;
    _2824 = select(_2696, 1.0f, saturate((_2791 / (_2804 * _2804)) * _2219));
    _2825 = select(_2696, 1.0f, saturate((_2791 / (_2805 * _2805)) * _2243));
    _2826 = select(_2696, 1.0f, saturate((_2791 / (_2806 * _2806)) * _2195));
    _2827 = select(_2696, 1.0f, saturate((_2791 / (_2807 * _2807)) * _2171));
    _2847 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2323, _2316, 0))).x) * saturate(_2273)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1816, _2316, 0))).x) * saturate(_2271))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2323, _1817, 0))).x) * saturate(_2275))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1816, _1817, 0))).x) * saturate(_2277));
    _2863 = exp2(log2(saturate(max(((1.0f - _2622) * 0.75f), (1.0f - _1719)))) * 0.1f);
    _2865 = (_2622 * _2622) + 1.001f;
    _2881 = select(_2696, 1.0f, saturate((_2366 * _2366) * exp2(((((_2775 * 40.0f) * ((_2863 + _2865) / (_2865 - _2863))) + 1.0f) * 0.5f) * log2(saturate(_2622 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2617)) + (uint)(-12))) < (uint)9), or((_2141 != 0), (_2617 == 40)))) {
      _2895 = ((saturate(_124 * 0.005f) * (_2881 + -1.0f)) + 1.0f);
      _2896 = false;
      _2897 = max(0.25f, _2847);
    } else {
      _2895 = _2881;
      _2896 = true;
      _2897 = _2847;
    }
    _2898 = _1791 - _2681;
    _2899 = _1792 - _2682;
    _2901 = ((uint)((int)((uint)((uint)(_2617)) + (uint)(-51))) < (uint)17);
    if (or(_2901, and(_1741, _2896))) {
      _2914 = (31.0f - (saturate(sqrt((_2899 * _2899) + (_2898 * _2898)) * 200.0f) * 24.0f));
    } else {
      _2914 = 63.0f;
    }
    _2919 = (_2622 * 3.0f) * saturate(1.0f - (_2775 * 20.0f));
    if (_2901) {
      _2923 = max(3.0f, _2919);
    } else {
      _2923 = _2919;
    }
    _2933 = _renderParams.z;
    if (_2933 > 0.0f) {
      _2940 = saturate((_2775 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2940 = 0.0f;  // [sem: expr_sat]
    }
    _2941 = max(max(saturate(_2315), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2923, ((_2897 * _2895) * _2914)) + 1.0f)))))), _2940);
    _2943 = ((uint)(_2617 & 24) > (uint)23);
    [branch]
    if (_2943) {
      _2950 = _bufferSizeAndInvSize.x;
      _2951 = _bufferSizeAndInvSize.y;
      _2954 = (_2950 * ((_2681 * 0.5f) + _112)) + -0.5f;
      _2955 = (_2951 * (_113 - (_2682 * 0.5f))) + -0.5f;
      _2958 = (int)(floor(_2954));
      _2959 = (int)(floor(_2955));
      _2960 = (float)((int)(_2958));
      _2961 = (float)((int)(_2959));
      _2962 = _2954 - _2960;
      _2963 = _2955 - _2961;
      _2964 = 1.0f - _2962;
      _2965 = 1.0f - _2963;
      _2966 = _2965 * _2964;
      _2967 = _2965 * _2962;
      _2968 = _2964 * _2963;
      _2969 = _2963 * _2962;
      [branch]
      if (_2696) {
        _2972 = _bufferSizeAndInvSize.w;
        _2975 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2991 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2960 + 0.5f) * _2975), ((_2961 + 0.5f) * _2972)));
        _2998 = mad(_2991.w, 16777216, mad(_2991.z, 65536, mad(_2991.y, 256, _2991.x)));
        // [sem: expr_sat]
        _3027 = saturate(((float)((bool)(and(((uint)(_2998 & 24) > (uint)23), ((_2998 & 127) != 24))))) * saturate((_2824 * _2137) * _2968));
        // [sem: expr_sat]
        _3028 = saturate(((float)((bool)(and(((uint)(_2998 & 6144) > (uint)5888), ((_2998 & 32512) != 6144))))) * saturate((_2825 * _2138) * _2969));
        // [sem: expr_sat]
        _3029 = saturate(((float)((bool)(and(((uint)(_2998 & 1572864) > (uint)1507328), ((_2998 & 8323072) != 1572864))))) * saturate((_2826 * _2139) * _2967));
        // [sem: expr_sat]
        _3030 = saturate(((float)((bool)(and(((uint)(_2998 & 402653184) > (uint)385875968), ((_2998 & 2130706432) != 402653184))))) * saturate((_2827 * _2140) * _2966));
        _3054 = max(saturate(min(max(((_1701 / ((_644 * 0.005f) + 1.0f)) + (_2775 * 500.0f)), 0.03125f), 0.5f) + _2941), saturate(1.0f - dot(float4(_3027, _3028, _3029, _3030), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3055 = _2958;
        _3056 = _2959;
        _3057 = _3027;  // [sem: expr_sat]
        _3058 = _3028;  // [sem: expr_sat]
        _3059 = _3029;  // [sem: expr_sat]
        _3060 = _3030;  // [sem: expr_sat]
      } else {
        _3054 = (saturate((sqrt((_2682 * _2682) + (_2681 * _2681)) * 50.0f) + 0.125f) * 0.875f);
        _3055 = _2958;
        _3056 = _2959;
        _3057 = _2968;  // [sem: expr_sat]
        _3058 = _2969;  // [sem: expr_sat]
        _3059 = _2967;  // [sem: expr_sat]
        _3060 = _2966;  // [sem: expr_sat]
      }
    } else {
      _3054 = _2941;
      _3055 = _1816;
      _3056 = _1817;
      _3057 = saturate(_2824 * _2271);  // [sem: expr_sat]
      _3058 = saturate(_2825 * _2273);  // [sem: expr_sat]
      _3059 = saturate(_2826 * _2275);  // [sem: expr_sat]
      _3060 = saturate(_2827 * _2277);  // [sem: expr_sat]
    }
    _3061 = (uint)((uint)(_3056)) + (uint)(1);
    _3063 = __3__36__0__0__g_specularResultPrev.Load(int3(_3055, _3061, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3069 = ((float)((bool)(!(_2943 ^ ((half)(_3063.w) < 0.0h))))) * _3057;
    _3070 = (uint)((uint)(_3055)) + (uint)(1);
    _3071 = __3__36__0__0__g_specularResultPrev.Load(int3(_3070, _3061, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3077 = ((float)((bool)(!(_2943 ^ ((half)(_3071.w) < 0.0h))))) * _3058;
    _3078 = __3__36__0__0__g_specularResultPrev.Load(int3(_3070, _3056, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3084 = ((float)((bool)(!(_2943 ^ ((half)(_3078.w) < 0.0h))))) * _3059;
    _3085 = __3__36__0__0__g_specularResultPrev.Load(int3(_3055, _3056, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3091 = ((float)((bool)(!(_2943 ^ ((half)(_3085.w) < 0.0h))))) * _3060;
    _3160 = 1.0f / max(((_2771 * 0.000999f) + 1e-06f), dot(float4(_3069, _3077, _3084, _3091), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3162 = -0.0f - (min(0.0f, (-0.0f - ((((_3069 * float(_3063.x)) + (_3077 * float(_3071.x))) + (_3084 * float(_3078.x))) + (_3091 * float(_3085.x))))) * _3160);
    _3164 = -0.0f - (min(0.0f, (-0.0f - ((((_3069 * float(_3063.y)) + (_3077 * float(_3071.y))) + (_3084 * float(_3078.y))) + (_3091 * float(_3085.y))))) * _3160);
    _3166 = -0.0f - (min(0.0f, (-0.0f - ((((_3069 * float(_3063.z)) + (_3077 * float(_3071.z))) + (_3084 * float(_3078.z))) + (_3091 * float(_3085.z))))) * _3160);
    _3167 = _3160 * min(0.0f, (-0.0f - ((((_3069 * float(_3063.w)) + (_3077 * float(_3071.w))) + (_3084 * float(_3078.w))) + (_3091 * float(_3085.w)))));
    _3176 = max(_3054, select(_2901, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2556) - _2561) * 2.0f))) * 0.25f)));
    if (and((_2617 != 52), and((_2693 != 66), (_2691 == 0.0f)))) {
      _3183 = dot(float3(_3162, _3164, _3166), float3(0.212671f, 0.71516f, 0.072169f));
      _3184 = dot(float3(_2699, _2700, _2701), float3(0.212671f, 0.71516f, 0.072169f));
      _3186 = 1.0f / max(1e-06f, _3184);
      _3193 = ((min(_3183, _2379.z) / max(1e-09f, _3183)) * _2384) + saturate(1.0f - _2384);
      _3225 = max(max(max(_3176, ((_2384 * 0.5f) * saturate((((_2621 * 1000.0f) * _2775) * ((float(1.0h / ((half)(8.0h - ((half)(_1703 * 7.0h))))) * _2379.z) - _3183)) / max(1e-06f, _2379.z)))), (saturate(((_3183 - _3184) * _2775) * _3186) * 0.875f)), (saturate((_3183 - (_3184 * 4.0f)) * _3186) * 0.25f));
      _3226 = (_3193 * _3162);
      _3227 = (_3193 * _3164);
      _3228 = (_3193 * _3166);
    } else {
      _3225 = _3176;
      _3226 = _3162;
      _3227 = _3164;
      _3228 = _3166;
    }
    _3231 = _temporalReprojectionParams.w;
    _3233 = _environmentLightingHistory[1].w;
    _3236 = saturate(max(min(0.875f, _3225), (_3233 + _3231)));  // [sem: expr_sat]
    _3237 = _3226 * _2450;
    _3238 = _3227 * _2450;
    _3239 = _3228 * _2450;
    _3252 = ((max(0.001f, _2561) + _3167) * _3236) - _3167;
    _3262 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3236 * (_2699 - _3237)) + _3237))));
    _3263 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3236 * (_2700 - _3238)) + _3238))));
    _3264 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3236 * (_2701 - _3239)) + _3239))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3262)), (half)(half(_3263)), (half)(half(_3264)), (half)(half(select(_2943, (-0.0f - _3252), _3252))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2897 * 0.984375f) + 0.015625f);
    _3276 = select(_2943, 0.0f, _3252);
    _3281 = float(half(lerp(_3276, 1.0f, _2621)));
    _3282 = (_2693 == 64);
    _3284 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3282)) & _3284) == 0) {
      _3301 = saturate(exp2((_3281 * _3281) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3291 = _cavityParams.z;
      _3301 = select((_3291 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _3303 = _cavityParams.x;
    _3304 = (_3303 == 0.0f);
    _3305 = select(_3304, 1.0f, _3301);
    _3306 = float(_207);
    _3307 = float(_208);
    _3308 = float(_209);
    if (_3282) {
      _3314 = (_3305 * _2553);
      _3315 = (_3305 * _2554);
      _3316 = (_3305 * _2555);
    } else {
      _3314 = _2553;
      _3315 = _2554;
      _3316 = _2555;
    }
    _3318 = _2527 * 0.875f;
    _3319 = _2528 * 0.875f;
    _3320 = _2529 * 0.875f;
    bool __defer_3313_3434 = false;
    if (!(_2617 == 37)) {
      _3322 = (_2617 == 54);
      _3323 = select(_3322, _3318, _3314);
      _3324 = select(_3322, _3319, _3315);
      _3325 = select(_3322, _3320, _3316);
      if (or((_2617 == 52), (_2693 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3340 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1597, _1598, _1599), float3(_1080, _1081, _1082)))))), (1.0f - max(0.75f, (_3281 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3346 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1719), (1.0f - _3281)), 0.0f);
        _3353 = ((_3346.x - _3340.x) * _1595) + _3340.x;
        _3354 = ((_3346.y - _3340.y) * _1595) + _3340.y;
        _3356 = (_3353 * 0.01f) + _3354;
        _3523 = _3353;
        _3524 = _3354;
        _3525 = _3356;
        _3526 = _3356;
        _3527 = _3356;
      } else {
        if ((uint)((int)((uint)((uint)(_2617)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3307) > 0.99f)) {
            _3364 = -0.0f - _3308;
            _3366 = rsqrt(dot(float3(_3364, 0.0f, _3306), float3(_3364, 0.0f, _3306)));  // [sem: invLength]
            _3370 = (_3366 * _3364);
            _3371 = (_3366 * _3306);
          } else {
            _3370 = 1.0f;
            _3371 = 0.0f;
          }
          _3373 = -0.0f - (_3307 * _3371);
          _3376 = (_3371 * _3306) - (_3370 * _3308);
          _3377 = _3370 * _3307;
          _3379 = rsqrt(dot(float3(_3373, _3376, _3377), float3(_3373, _3376, _3377)));  // [sem: invLength]
          _3384 = _viewPos.x;
          _3385 = _viewPos.y;
          _3386 = _viewPos.z;
          _3387 = _3384 + _1075;
          _3388 = _3385 + _1076;
          _3389 = _3386 + _1077;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3394 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3370, 0.0f, _3371), float3(_3387, _3388, _3389)), dot(float3((_3379 * _3373), (_3376 * _3379), (_3379 * _3377)), float3(_3387, _3388, _3389))), 0.0f);
          _3398 = _3394.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3399 = _3394.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3400 = _3394.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3402 = rsqrt(dot(float3(_3398, _3399, _3400), float3(_3398, _3399, _3400)));  // [sem: invLength]
          _3406 = (_3398 * _3402) + _734;
          _3407 = (_3399 * _3402) + _735;
          _3408 = (_3400 * _3402) + _736;
          _3410 = rsqrt(dot(float3(_3406, _3407, _3408), float3(_3406, _3407, _3408)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3423 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1719), (1.0f - _3281)), 0.0f);
          _3430 = _3423.y + (exp2(log2(saturate(dot(float3(_1711, _1712, _1713), float3((_3406 * _3410), (_3407 * _3410), (_3408 * _3410))))) * 32.0f) * 2.5f);
          _3523 = _3423.x;
          _3524 = _3423.y;
          _3525 = (_3430 + (_3423.x * _3323));
          _3526 = (_3430 + (_3423.x * _3324));
          _3527 = (_3430 + (_3423.x * _3325));
        } else {
          _3435 = _3323;
          _3436 = _3324;
          _3437 = _3325;
          __defer_3313_3434 = true;
        }
      }
    } else {
      _3435 = _3318;
      _3436 = _3319;
      _3437 = _3320;
      __defer_3313_3434 = true;
    }
    if (__defer_3313_3434) {
      bool __defer_3434_3505 = false;
      if (_3282) {
        if (_2617 == 65) {
          _3506 = _3435;
          _3507 = _3436;
          _3508 = _3437;
          __defer_3434_3505 = true;
        } else {
          _3443 = min(0.99f, _1719);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3448 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3443, saturate(1.0f - (_3281 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3453 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3443, saturate(1.0f - (_3281 * 0.47998047f))), 0.0f);
          _3457 = (_3453.x + _3448.x) * 0.5f;
          _3459 = (_3453.y + _3448.y) * 0.5f;
          _3523 = _3457;
          _3524 = _3459;
          _3525 = ((_3457 * _3435) + _3459);
          _3526 = ((_3457 * _3436) + _3459);
          _3527 = ((_3457 * _3437) + _3459);
        }
      } else {
        if (or((_2617 == 33), (_2617 == 53))) {
          _3476 = max(dot(float3(_2527, _2528, _2529), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3480 = sqrt(_2527) - _3476;
          _3481 = sqrt(_2528) - _3476;
          _3482 = sqrt(_2529) - _3476;
          _3489 = saturate(1.0f - (pow(_1719, 4.0f)));  // [sem: expr_sat]
          _3506 = ((((_3480 * _2618) + _3476) + (_3489 * (_3480 * (_2620 - _2618)))) * _2619);
          _3507 = ((((_3481 * _2618) + _3476) + ((_3481 * (_2620 - _2618)) * _3489)) * _2619);
          _3508 = ((((_3482 * _2618) + _3476) + ((_3482 * (_2620 - _2618)) * _3489)) * _2619);
        } else {
          _3506 = _3435;
          _3507 = _3436;
          _3508 = _3437;
        }
        __defer_3434_3505 = true;
      }
      if (__defer_3434_3505) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3513 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1719), (1.0f - _3281)), 0.0f);
        _3523 = _3513.x;
        _3524 = _3513.y;
        _3525 = ((_3513.x * _3506) + _3513.y);
        _3526 = ((_3513.x * _3507) + _3513.y);
        _3527 = ((_3513.x * _3508) + _3513.y);
      }
    }
    _3530 = select(or(_3282, _2943), 1.0f, _3305) * _2449;
    _3537 = _2517 * _2449;
    _3538 = _2518 * _2449;
    _3539 = _2519 * _2449;
    bool __defer_3522_3797 = false;
    if (or(_1939, _1671)) {
      _3798 = _1702;
      _3799 = _1703;
      _3800 = _1704;
      _3801 = _1705;
      _3802 = _1706;
      _3803 = _3276;
      __defer_3522_3797 = true;
    } else {
      if (!or((_1600 == 6), or((_1707 == 106), or(((uint)((int)(_1600) + (int)(-27)) < (uint)2), or((_1600 == 105), (_1600 == 26)))))) {
        if (!(_1600 == 7)) {
          _3560 = exp2(log2(_3276) * (saturate(_124 * 0.03125f) + 1.0f));
          _3562 = _viewPos.x;
          _3563 = _viewPos.y;
          _3564 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3570 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_3554;
          if (or((_1600 == 15), or((_1707 == 12), ((_1600 & -4) == 16)))) {
            _3589 = false;
            _3590 = true;
            __branch_chain_3554 = true;
          } else {
            if (!((uint)_1600 > (uint)10)) {
              _3589 = true;
              _3590 = false;
              __branch_chain_3554 = true;
            } else {
              if ((uint)_1600 < (uint)20) {
                _3589 = false;
                _3590 = false;
                __branch_chain_3554 = true;
              } else {
                if (!(_1600 == 97)) {
                  _3589 = (_1600 != 107);
                  _3590 = false;
                  __branch_chain_3554 = true;
                } else {
                  _3787 = _2537;
                  _3788 = _2621;
                  _3789 = _2527;
                  _3790 = _2528;
                  _3791 = _2529;
                  __branch_chain_3554 = false;
                }
              }
            }
          }
          if (__branch_chain_3554) {
            if (_3570.w < 1.0f) {
              _3594 = _weatherCheckFlag;
              if ((_3594 & 5) == 5) {
                if (_3570.y < 1.0f) {
                  _3600 = (_1600 == 36);
                  if (!_3600) {
                    _3603 = _climateTextureSize.x;
                    _3604 = _climateTextureSize.y;
                    _3610 = _climateTextureOnePixelMeter.x;
                    _3611 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3622 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3603) >> 1))) + ((_3562 + _1075) / _3610)) / ((float)((int)(_3603)))), (1.0f - ((((float)((int)((int)(_3604) >> 1))) + ((_3564 + _1077) / _3611)) / ((float)((int)(_3604)))))), 0.0f);
                    _3628 = _3622.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3629 = _3622.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3630 = _3622.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3631 = _3622.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3628 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3629 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3630 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3631 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3633 = _paramGlobalSand.x;
                  _3635 = _paramGlobalSand.y;
                  _3638 = 1.0f - saturate(((_3563 + _1076) - _3633) / _3635);
                  if (!(_3638 <= 0.0f)) {
                    _3641 = saturate(_3560);  // [sem: _3560_sat]
                    _3654 = ((_3629 * 0.33951f) + (_3628 * 0.61312f)) + (_3630 * 0.04737f);
                    _3655 = ((_3629 * 0.91636f) + (_3628 * 0.0702f)) + (_3630 * 0.01345f);
                    _3656 = ((_3629 * 0.10958f) + (_3628 * 0.02062f)) + (_3630 * 0.8698f);
                    _3661 = select(_3590, 1.0f, ((float)((bool)(saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3663 = _enableSandAO;
                    bool __defer_3640_3696 = false;
                    if (_3663 == 1) {
                      _3666 = 1.0f - _3570.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3600) {
                        _3697 = ((((_3666 * 10.0f) * _3631) * _3638) * _3641);
                        __defer_3640_3696 = true;
                      } else {
                        _3677 = saturate(_3631 + -0.5f);  // [sem: expr_sat]
                        _3700 = _3654;
                        _3701 = _3655;
                        _3702 = _3656;
                        // [sem: _3697_sat]
                        _3703 = ((((_3677 * 2.0f) * max((_3661 * _3570.x), min((_3641 * ((_3570.x * 7.0f) + 3.0f)), (_3677 * 40.0f)))) + (((_3666 * 10.0f) * _3641) * saturate((0.5f - _3631) * 2.0f))) * _3638);
                      }
                    } else {
                      _3695 = ((_3638 * _3631) * _3570.x) * _3661;
                      if (_3600) {
                        _3697 = _3695;
                        __defer_3640_3696 = true;
                      } else {
                        _3700 = _3654;
                        _3701 = _3655;
                        _3702 = _3656;
                        _3703 = _3695;  // [sem: _3697_sat]
                      }
                    }
                    if (__defer_3640_3696) {
                      _3700 = _3654;
                      _3701 = _3655;
                      _3702 = _3656;
                      _3703 = saturate(_3697);  // [sem: _3697_sat]
                    }
                  } else {
                    _3700 = 0.0f;
                    _3701 = 0.0f;
                    _3702 = 0.0f;
                    _3703 = 0.0f;  // [sem: _3697_sat]
                  }
                  _3707 = ((1.0f - _3570.w) * (1.0f - _3570.y)) * _3703;
                  _3708 = (_3707 > 0.0001f);
                  if (_3708) {
                    if (_3590) {
                      _3711 = saturate(_3707);  // [sem: _3707_sat]
                      _3738 = (((sqrt(_3700 * _2527) - _2527) * _3711) + _2527);
                      _3739 = (((sqrt(_3701 * _2528) - _2528) * _3711) + _2528);
                      _3740 = (((sqrt(_3702 * _2529) - _2529) * _3711) + _2529);
                    } else {
                      _3738 = ((_3707 * (_3700 - _2527)) + _2527);
                      _3739 = ((_3707 * (_3701 - _2528)) + _2528);
                      _3740 = ((_3707 * (_3702 - _2529)) + _2529);
                    }
                  } else {
                    _3738 = _2527;
                    _3739 = _2528;
                    _3740 = _2529;
                  }
                  if (and(_3600, _3708)) {
                    if (_3590) {
                      _3755 = (((sqrt(_2621 * 0.25f) - _2621) * saturate(_3707)) + _2621);
                      _3756 = _3738;
                      _3757 = _3739;
                      _3758 = _3740;
                    } else {
                      _3755 = ((_3707 * (0.25f - _2621)) + _2621);
                      _3756 = _3738;
                      _3757 = _3739;
                      _3758 = _3740;
                    }
                  } else {
                    _3755 = _2621;
                    _3756 = _3738;
                    _3757 = _3739;
                    _3758 = _3740;
                  }
                } else {
                  _3755 = _2621;
                  _3756 = _2527;
                  _3757 = _2528;
                  _3758 = _2529;
                }
                _3759 = saturate(_3756);  // [sem: _3756_sat]
                _3760 = saturate(_3757);  // [sem: _3757_sat]
                _3761 = saturate(_3758);  // [sem: _3758_sat]
                _3766 = (_3755 * (1.0f - _3560)) + _3560;
                _3769 = ((_3755 - _3766) * _3570.y) + _3766;
                _3776 = (((_3560 * _3560) * _3570.z) * ((float)((bool)(_3589)))) * saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f)));
                _3777 = _3776 * -0.5f;
                _3787 = (_2537 - (_3560 * _2537));
                _3788 = (_3769 - (_3776 * _3769));
                _3789 = ((_3777 * _3759) + _3759);
                _3790 = ((_3777 * _3760) + _3760);
                _3791 = ((_3777 * _3761) + _3761);
              } else {
                _3787 = _2537;
                _3788 = _2621;
                _3789 = _2527;
                _3790 = _2528;
                _3791 = _2529;
              }
            } else {
              _3787 = _2537;
              _3788 = _2621;
              _3789 = _2527;
              _3790 = _2528;
              _3791 = _2529;
            }
          }
          _3798 = (half)(half(_3787));
          _3799 = (half)(half(_3788));
          _3800 = (half)(half(_3789));
          _3801 = (half)(half(_3790));
          _3802 = (half)(half(_3791));
          _3803 = _3560;
        } else {
          _3798 = _1702;
          _3799 = _1703;
          _3800 = _1704;
          _3801 = _1705;
          _3802 = _1706;
          _3803 = _3276;
        }
        __defer_3522_3797 = true;
      } else {
        _3809 = _3276;
        _3810 = _1704;
        _3811 = _1705;
        _3812 = _1706;
        _3813 = _1703;
        _3814 = _1702;
        _3815 = _3537;
        _3816 = _3538;
        _3817 = _3539;
        _3818 = 0.0f;
        _3819 = 0.0f;
        _3820 = 0.0f;
      }
    }
    if (__defer_3522_3797) {
      if (_1710) {
        _3809 = _3803;
        _3810 = _3800;
        _3811 = _3801;
        _3812 = _3802;
        _3813 = _3799;
        _3814 = _3798;
        _3815 = 0.0f;
        _3816 = 0.0f;
        _3817 = 0.0f;
        _3818 = (_3537 * _1601);
        _3819 = (_3538 * _1602);
        _3820 = (_3539 * _1603);
      } else {
        _3809 = _3803;
        _3810 = _3800;
        _3811 = _3801;
        _3812 = _3802;
        _3813 = _3799;
        _3814 = _3798;
        _3815 = _3537;
        _3816 = _3538;
        _3817 = _3539;
        _3818 = 0.0f;
        _3819 = 0.0f;
        _3820 = 0.0f;
      }
    }
    _3822 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3827 = float(_3822.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3828 = float(_3822.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3829 = float(_3822.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1671) {
      _3833 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3849 = min(1.0f, ((((float)((uint)((uint)(_3833.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3850 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3833.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3851 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3833.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3853 = rsqrt(dot(float3(_3849, _3850, _3851), float3(_3849, _3850, _3851)));  // [sem: invLength]
      _3861 = (half)(half(_3853 * _3849));
      _3862 = (half)(half(_3853 * _3850));
      _3863 = (half)(half(_3853 * _3851));
    } else {
      _3861 = _524;
      _3862 = _525;
      _3863 = _526;
    }
    _3865 = _sunDirection.y;
    _3866 = (_3865 > 0.0f);
    bool __branch_chain_3860;
    if (_3866) {
      __branch_chain_3860 = true;
    } else {
      _3869 = _moonDirection.y;
      if (_3865 > _3869) {
        __branch_chain_3860 = true;
      } else {
        __branch_chain_3860 = false;
      }
    }
    if (__branch_chain_3860) {
      _3872 = _sunDirection.x;
      _3873 = _sunDirection.z;
      _3878 = _3872;
      _3879 = _3865;
      _3880 = _3873;
    } else {
      _3875 = _moonDirection.x;
      _3876 = _moonDirection.z;
      _3878 = _3875;
      _3879 = _3869;
      _3880 = _3876;
    }
    bool __defer_3877_3885 = false;
    if (_3866) {
      __defer_3877_3885 = true;
    } else {
      _3883 = _moonDirection.y;
      if (_3865 > _3883) {
        __defer_3877_3885 = true;
      } else {
        _3921 = _precomputedAmbient7.w;
        _3923 = _underwaterLightExtinction;
        if (!(_3923 == 0.0f)) {
          _3927 = _atmosphereSeaBaseline;
          _3929 = _viewPos.y;
          _3930 = _underwaterExtinctionStartDepth;
          _3933 = _underwaterExtinctionEndDepth;
          _3938 = saturate(((_3927 - _3930) - _3929) / (_3933 - _3930));  // [sem: expr_sat]
        } else {
          _3938 = 0.0f;  // [sem: expr_sat]
        }
        _3940 = _underwatertExtinctionScale.x;
        _3945 = _exposure0.x;
        _3947 = _inverseExposureBoostMax;
        _3953 = _moonDirection.x;
        _3954 = _moonDirection.z;
        _3955 = _sunDirection.x;
        _3956 = _sunDirection.z;
        _3962 = ((exp2(((-0.0f - ((_3923 * _3938) * _3940)) / min(_3947, max(1.0f, _3945))) * 1.442695f) * _3921) * (0.5f - (dot(float3(_3955, _3865, _3956), float3(_3953, _3883, _3954)) * 0.5f)));
      }
    }
    if (__defer_3877_3885) {
      _3887 = _precomputedAmbient7.y;
      _3889 = _underwaterLightExtinction;
      if (!(_3889 == 0.0f)) {
        _3893 = _atmosphereSeaBaseline;
        _3895 = _viewPos.y;
        _3896 = _underwaterExtinctionStartDepth;
        _3899 = _underwaterExtinctionEndDepth;
        _3904 = saturate(((_3893 - _3896) - _3895) / (_3899 - _3896));  // [sem: expr_sat]
      } else {
        _3904 = 0.0f;  // [sem: expr_sat]
      }
      _3906 = _underwatertExtinctionScale.x;
      _3911 = _exposure0.x;
      _3913 = _inverseExposureBoostMax;
      _3962 = (exp2(((-0.0f - ((_3889 * _3904) * _3906)) / min(_3913, max(1.0f, _3911))) * 1.442695f) * _3887);
    }
    _3964 = _earthRadius;
    _3966 = _viewPos.x;
    _3967 = _viewPos.y;
    _3968 = _viewPos.z;
    _3969 = _3966 + _1075;
    _3970 = _3967 + _1076;
    _3971 = _3970 + _3964;
    _3972 = _3968 + _1077;
    _3978 = sqrt(((_3969 * _3969) + (_3971 * _3971)) + (_3972 * _3972));
    _3983 = dot(float3((_3969 / _3978), (_3971 / _3978), (_3972 / _3978)), float3(_3878, _3879, _3880));
    _3985 = _atmosphereThickness;
    _3989 = min(max(((_3978 - _3964) / _3985), 16.0f), (_3985 + -16.0f));
    _3997 = max(_3989, 0.0f);
    _4004 = (-0.0f - sqrt((_3997 + (_3964 * 2.0f)) * _3997)) / (_3997 + _3964);
    if (_3983 > _4004) {
      _4027 = ((exp2(log2(saturate((_3983 - _4004) / (1.0f - _4004))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4027 = ((exp2(log2(saturate((_4004 - _3983) / (_4004 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4032 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3989 + -16.0f) / (_3985 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4027), 0.0f);
    _4036 = _rayleighScatteringColor;
    _4049 = _mieAerosolDensity;
    _4050 = _mieAerosolAbsorption;
    _4054 = ((_4032.y * 2e-05f) * _4049) * (_4050 + 1.0f);
    _4056 = _ozoneRatio;
    _4072 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4036)) >> 16) & 255)))) * 1.9607843e-07f) + (_4056 * 2.0556001e-06f)) * _4032.x) + _4054) * -1.442695f);
    _4073 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4036)) >> 8) & 255)))) * 1.9607843e-07f) + (_4056 * 4.9788005e-06f)) * _4032.x) + _4054) * -1.442695f);
    _4074 = exp2(((((_4056 * 2.1360002e-07f) + (((float)((uint)((uint)(_4036 & 255)))) * 1.9607843e-07f)) * _4032.x) + _4054) * -1.442695f);
    _4090 = sqrt(_2626);
    _4092 = _cloudAltitude;
    _4098 = (_4092 - (max(((_4090 * _4090) + -400000.0f), 0.0f) * 1e-06f)) - _3967;
    _4106 = _cloudThickness;
    _4110 = (_4106 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3879 > 0.0f))) - (int)((int)(uint)((int)(_3879 < 0.0f)))))) * 0.5f))) + _4098;
    if (_1076 < _4098) {
      _4113 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3878, _3879, _3880));
      _4119 = select((abs(_4113) < 1e-08f), 1e+08f, ((_4110 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1075, _1076, _1077))) / _4113));
      _4125 = ((_4119 * _3878) + _1075);
      _4126 = _4110;
      _4127 = ((_4119 * _3880) + _1077);
    } else {
      _4125 = _1075;
      _4126 = _1076;
      _4127 = _1077;
    }
    _4138 = _cloudScatteringCoefficient;
    _4139 = _distanceScale;
    _4147 = saturate(abs(_3879) * 4.0f);  // [sem: expr_sat]
    _4149 = (_4147 * _4147) * exp2(((_4139 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4125 * 5e-05f) + 0.5f), ((_4126 - _4098) / _4106), ((_4127 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4138 / _4139));
    _4156 = ((1.0f - _4149) * saturate(((_1076 - _4106) - _4098) * 0.1f)) + _4149;
    _4157 = _4156 * (((_4073 * 0.33951f) + (_4072 * 0.61312f)) + (_4074 * 0.04737f));
    _4158 = _4156 * (((_4073 * 0.91636f) + (_4072 * 0.0702f)) + (_4074 * 0.01345f));
    _4159 = _4156 * (((_4073 * 0.10958f) + (_4072 * 0.02062f)) + (_4074 * 0.8698f));
    _4176 = _lightingParams.x;
    _4178 = _renderParams2.w;
    _4179 = float(_3810);
    _4180 = float(_3811);
    _4181 = float(_3812);
    if (!_2565) {
      _4187 = and(_188, ((uint)((int)(_1600) + (int)(-105)) < (uint)2));
    } else {
      _4187 = true;
    }
    _4189 = float(max(0.010002136h, _3813));
    _4190 = float(_3814);
    _4193 = (_1600 == 107);
    _4196 = or(_1665, or(((uint)((int)(_1600) + (int)(-11)) < (uint)9), or(_4193, _4187)));
    if (or((_1707 == 26), or((_1600 == 105), (_1600 == 28)))) {
      _4207 = true;
      _4209 = _4207;
      _4210 = _4193;
    } else {
      _4204 = (_1600 == 106);
      if (!(_1600 == 19)) {
        _4207 = _4204;
        _4209 = _4207;
        _4210 = _4193;
      } else {
        _4209 = _4204;
        _4210 = true;
      }
    }
    _4217 = float(_3861);
    _4218 = float(_3862);
    _4219 = float(_3863);
    _4221 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1600 == 97) {
      _4233 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4221.x)) >> 2)))) * 0.015873017f);
      _4234 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4221.x) & 2)))) >> 1) + (int)(97));
      _4235 = 0.0f;
      _4236 = 0.0f;
      _4237 = 0.0f;
      _4238 = 0.0f;
    } else {
      _4233 = select(_4196, _4190, 0.0f);
      _4234 = _1600;
      _4235 = _1150;
      _4236 = _1151;
      _4237 = _1152;
      _4238 = _1153;
    }
    _4241 = (_4234 == 40);
    _4245 = float(saturate(_208));
    _4246 = _4245 * _4245;
    _4247 = _4246 * _4246;
    _4248 = _4247 * _4247;
    _4250 = _bufferSizeAndInvSize.z;
    _4251 = _bufferSizeAndInvSize.w;
    _4259 = ((_4248 * _4248) * select(or(or(_2370, or(_4209, _4210)), _4241), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4250 * _107), (_4251 * _108)), 0.0f))).y);
    _4264 = _4217 - (_4259 * _4217);
    _4265 = (_4259 * (1.0f - _4218)) + _4218;
    _4266 = _4219 - (_4259 * _4219);
    _4268 = rsqrt(dot(float3(_4264, _4265, _4266), float3(_4264, _4265, _4266)));  // [sem: invLength]
    _4269 = _4264 * _4268;
    _4270 = _4265 * _4268;
    _4271 = _4266 * _4268;
    _4272 = (_4234 == 37);
    if (!_4272) {
      _4276 = select(or(_4196, (_4234 == 54)), 0.0f, _4190);
      if ((_4234 & -5) == 51) {
        _4285 = _4276;
        _4286 = saturate(((_4180 + _4179) + _4181) * 1.2f);  // [sem: expr_sat]
      } else {
        _4285 = _4276;
        _4286 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4285 = 0.0f;
      _4286 = 1.0f;  // [sem: expr_sat]
    }
    _4292 = (0.7f / min(max(max(max(_4179, _4180), _4181), 0.01f), 0.7f)) * _4286;
    _4302 = (((_4292 * _4179) + -0.04f) * _4285) + 0.04f;
    _4303 = (((_4292 * _4180) + -0.04f) * _4285) + 0.04f;
    _4304 = (((_4292 * _4181) + -0.04f) * _4285) + 0.04f;
    _4305 = float(_3813);
    _4306 = _4234 & -2;
    _4307 = (_4306 == 64);
    _4310 = ((((int)(uint)(_4307)) & _3284) == 0);
    if (_4310) {
      _4323 = saturate(exp2((_4305 * _4305) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4313 = _cavityParams.z;
      _4323 = select((_4313 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _4324 = select(_3304, 1.0f, _4323);
    if (_4307) {
      _4330 = (_4324 * _4302);
      _4331 = (_4324 * _4303);
      _4332 = (_4324 * _4304);
    } else {
      _4330 = _4302;
      _4331 = _4303;
      _4332 = _4304;
    }
    _4333 = _4189 * _4189;
    _4334 = _4333 * _4333;
    _4336 = ((uint)((int)(_4234) + (int)(-97)) < (uint)2);
    _4338 = select(_4336, 0.5f, (_4189 * 0.60009766f));
    _4339 = _4338 * _4338;
    _4340 = _4339 * _4339;
    _4342 = (_4234 == 98);
    bool __defer_4329_4355 = false;
    if (!or(_4342, (_4306 == 96))) {
      if ((uint)((int)(_4234) + (int)(-105)) < (uint)2) {
        _4356 = _188;
        __defer_4329_4355 = true;
      } else {
        if ((uint)_4234 > (uint)11) {
          if (!or(((uint)_4234 < (uint)21), (_4234 == 107))) {
            _4356 = false;
            __defer_4329_4355 = true;
          } else {
            _4359 = false;
            _4360 = true;
          }
        } else {
          if (!(_4234 == 6)) {
            _4356 = false;
            __defer_4329_4355 = true;
          } else {
            _4359 = false;
            _4360 = true;
          }
        }
      }
    } else {
      _4356 = true;
      __defer_4329_4355 = true;
    }
    if (__defer_4329_4355) {
      _4359 = _4356;
      _4360 = (_4234 == 7);
    }
    _4365 = exp2(log2(float(_3822.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4358;
    if (_3866) {
      __branch_chain_4358 = true;
    } else {
      _4368 = _moonDirection.y;
      if (_3865 > _4368) {
        __branch_chain_4358 = true;
      } else {
        __branch_chain_4358 = false;
      }
    }
    if (__branch_chain_4358) {
      _4371 = _sunDirection.x;
      _4372 = _sunDirection.z;
      _4377 = _4371;
      _4378 = _3865;
      _4379 = _4372;
    } else {
      _4374 = _moonDirection.x;
      _4375 = _moonDirection.z;
      _4377 = _4374;
      _4378 = _4368;
      _4379 = _4375;
    }
    _4380 = _4176 * _3962;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4157/_4158/_4159 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4381 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4157 * _4380) : ((((_4157 * 0.61312f) + (_4158 * 0.33951f)) + (_4159 * 0.04737f)) * _4380);
    _4382 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4158 * _4380) : ((((_4157 * 0.0702f) + (_4158 * 0.91636f)) + (_4159 * 0.01345f)) * _4380);
    _4383 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4159 * _4380) : ((((_4157 * 0.02062f) + (_4158 * 0.10958f)) + (_4159 * 0.8698f)) * _4380);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4384 = _4377 - _1080;
    _4385 = _4378 - _1081;
    _4386 = _4379 - _1082;
    _4388 = rsqrt(dot(float3(_4384, _4385, _4386), float3(_4384, _4385, _4386)));  // [sem: invLength]
    _4389 = _4388 * _4384;
    _4390 = _4388 * _4385;
    _4391 = _4388 * _4386;
    _4392 = dot(float3(float(select(_1665, _207, _3861)), float(select(_1665, _208, _3862)), float(select(_1665, _209, _3863))), float3(_4377, _4378, _4379));
    _4393 = dot(float3(_4269, _4270, _4271), float3(_4377, _4378, _4379));
    _4395 = saturate(dot(float3(_4269, _4270, _4271), float3(_1711, _1712, _1713)));  // [sem: expr_sat]
    _4397 = saturate(dot(float3(_4269, _4270, _4271), float3(_4389, _4390, _4391)));  // [sem: expr_sat]
    _4398 = dot(float3(_1711, _1712, _1713), float3(_4389, _4390, _4391));
    _4400 = saturate(dot(float3(_4377, _4378, _4379), float3(_4389, _4390, _4391)));  // [sem: expr_sat]
    _4401 = (_4306 == 66);
    _4402 = (_4234 == 52);
    _4403 = or(_4402, _4401);
    bool __defer_4376_4727 = false;
    if (_4403) {
      _4405 = max(0.05f, _4189);
      _4407 = _bevelParams.y;
      if (_4402) {
        _4411 = _globalLightParams.z;
        _4415 = _globalLightParams.w;
        _4420 = (((asfloat(_4411) * _4189) + _4407) + (asfloat(_4415) * float(_279)));
      } else {
        _4420 = _4407;
      }
      _4434 = _2629 + 1.0f;
      _4438 = (_1595 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4443 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1599 * _3307) - (_1598 * _3308)), ((_1597 * _3308) - (_1599 * _3306)), ((_1598 * _3306) - (_1597 * _3307)))) * 2.0f) / _4434) * _4438), (((dot(float3(_1075, _1076, _1077), float3(_1597, _1598, _1599)) * 0.5f) / _4434) * _4438)), 0.0f);
      _4450 = saturate((_4189 * 2.0f) + (_1595 * 0.5f));  // [sem: expr_sat]
      _4451 = _4443.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4452 = _4443.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4453 = _4443.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4464 = dot(float3(_1597, _1598, _1599), float3(_4377, _4378, _4379));
      _4465 = dot(float3(_1597, _1598, _1599), float3(_1711, _1712, _1713));
      _4471 = cos(abs(asin(_4465) - asin(_4464)) * 0.5f);
      _4475 = _4377 - (_4464 * _1597);
      _4476 = _4378 - (_4464 * _1598);
      _4477 = _4379 - (_4464 * _1599);
      _4481 = _1711 - (_4465 * _1597);
      _4482 = _1712 - (_4465 * _1598);
      _4483 = _1713 - (_4465 * _1599);
      // [sem: invLength]
      _4490 = rsqrt((dot(float3(_4481, _4482, _4483), float3(_4481, _4482, _4483)) * dot(float3(_4475, _4476, _4477), float3(_4475, _4476, _4477))) + 0.0001f) * dot(float3(_4475, _4476, _4477), float3(_4481, _4482, _4483));
      _4494 = sqrt(saturate((_4490 * 0.5f) + 0.5f));
      _4499 = _debugNormal.x;
      _4501 = _debugNormal.y;
      _4503 = _4405 * _4405;
      _4505 = _globalLightParams.y;
      _4510 = _variableRateShadingParams.z;
      _4512 = saturate(_4510 * _4503);  // [sem: expr_sat]
      _4513 = _variableRateShadingParams.w;
      _4515 = saturate(_4513 * _4503);  // [sem: expr_sat]
      _4516 = _4405 * 0.4f;
      _4517 = log2(_4179);
      _4518 = log2(_4180);
      _4519 = log2(_4181);
      _4523 = _4465 + _4464;
      _4524 = _4523 - (_4499 * _4420);
      _4525 = _4494 * 1.4142135f;
      _4526 = saturate(asfloat(_4505) * _4503) * _4525;
      _4528 = (_4524 * _4524) * -0.5f;
      _4534 = exp2((_4528 / (_4526 * _4526)) * 1.442695f) / (_4526 * 2.5066283f);
      _4540 = 1.0f - sqrt(saturate((dot(float3(_1711, _1712, _1713), float3(_4377, _4378, _4379)) * 0.5f) + 0.5f));
      _4541 = _4540 * _4540;
      _4547 = (_4494 * 0.25f) * (((_4541 * _4541) * (_4540 * 0.9534794f)) + 0.046520565f);
      if (_4234 == 66) {
        _4550 = (_4516 * _4516) * _4525;
        _4562 = (((exp2((_4528 / (_4550 * _4550)) * 1.442695f) / (_4550 * 2.5066283f)) + _4534) * _4547);
      } else {
        _4562 = (_4547 * _4534);
      }
      _4566 = _4523 - _4420;
      _4575 = 1.0f / ((1.19f / _4471) + (_4471 * 0.36f));
      _4580 = ((_4575 * (0.6f - (_4490 * 0.8f))) + 1.0f) * _4494;
      _4586 = 1.0f - (sqrt(saturate(1.0f - (_4580 * _4580))) * _4471);
      _4587 = _4586 * _4586;
      _4591 = 0.9534794f - ((_4587 * _4587) * (_4586 * 0.9534794f));
      _4592 = _4575 * _4580;
      _4597 = (sqrt(1.0f - (_4592 * _4592)) * 0.5f) / _4471;
      _4609 = ((_4591 * _4591) * (exp2((((_4566 * _4566) * -0.5f) / (_4512 * _4512)) * 1.442695f) / (_4512 * 2.5066283f))) * exp2(-5.741926f - (_4490 * 5.265837f));
      _4613 = _4523 - (_4501 * _4420);
      _4623 = 1.0f - (_4471 * 0.5f);
      _4624 = _4623 * _4623;
      _4628 = (_4624 * _4624) * (0.9534794f - (_4471 * 0.4767397f));
      _4630 = 0.9534794f - _4628;
      _4631 = 0.8f / _4471;
      _4647 = (((_4630 * _4630) * (_4628 + 0.046520565f)) * (exp2((((_4613 * _4613) * -0.5f) / (_4515 * _4515)) * 1.442695f) / (_4515 * 2.5066283f))) * exp2((_4490 * 24.525816f) + -24.208424f);
      _4654 = saturate(_4393);  // [sem: _4393_sat]
      _4664 = -0.0f - _4654;
      _4675 = saturate((_4393 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4680 = max(0.001f, dot(float3(_4179, _4180, _4181), float3(0.3f, 0.59f, 0.11f)));
      _4699 = ((((1.0f - abs(_4393)) - _4675) * 0.33f) + _4675) * 0.07957747f;
      _4701 = (exp2(log2(_4179 / _4680) * (1.0f - _3827)) * _4699) * sqrt(_4179);
      _4703 = (exp2(log2(_4180 / _4680) * (1.0f - _3828)) * _4699) * sqrt(_4180);
      _4705 = (exp2(log2(_4181 / _4680) * (1.0f - _3829)) * _4699) * sqrt(_4181);
      _4712 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4647 * exp2(log2(exp2(_4517)) * _4631)) + (_4609 * exp2(_4597 * _4517))) * _4664)))));
      _4713 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4647 * exp2(log2(exp2(_4518)) * _4631)) + (_4609 * exp2(_4597 * _4518))) * _4664)))));
      _4714 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4647 * exp2(log2(exp2(_4519)) * _4631)) + (_4609 * exp2(_4597 * _4519))) * _4664)))));
      _4724 = -0.0f - min(0.0f, ((_3827 * 0.31830987f) * min(0.0f, (-0.0f - ((_4562 * (lerp(_4451, 1.0f, _4450))) * _4654)))));
      _4725 = -0.0f - min(0.0f, ((_3828 * 0.31830987f) * min(0.0f, (-0.0f - ((_4562 * (lerp(_4452, 1.0f, _4450))) * _4654)))));
      _4726 = -0.0f - min(0.0f, ((_3829 * 0.31830987f) * min(0.0f, (-0.0f - ((_4562 * (lerp(_4453, 1.0f, _4450))) * _4654)))));
      if (!_4401) {
        _4728 = _4712;
        _4729 = _4713;
        _4730 = _4714;
        _4731 = _4724;
        _4732 = _4725;
        _4733 = _4726;
        _4734 = _4701;
        _4735 = _4703;
        _4736 = _4705;
        __defer_4376_4727 = true;
      } else {
        _5192 = _4398;
        _5193 = _4397;
        _5194 = _4712;
        _5195 = _4713;
        _5196 = _4714;
        _5197 = _4724;
        _5198 = _4725;
        _5199 = _4726;
        _5200 = _4701;
        _5201 = _4703;
        _5202 = _4705;
      }
    } else {
      _4728 = 0.0f;
      _4729 = 0.0f;
      _4730 = 0.0f;
      _4731 = 0.0f;
      _4732 = 0.0f;
      _4733 = 0.0f;
      _4734 = 0.0f;
      _4735 = 0.0f;
      _4736 = 0.0f;
      __defer_4376_4727 = true;
    }
    if (__defer_4376_4727) {
      if (!_4402) {
        _4738 = (_4234 == 33);
        _4739 = (_4234 == 53);
        _4740 = or(_4738, _4739);
        bool __defer_4737_4907 = false;
        if (_4740) {
          _4747 = _effectiveMetallicForVelvet;
          _4755 = (saturate(_4392) * 0.31830987f) * (((saturate(1.0f - _4747) + -1.0f) * _4238) + 1.0f);
          _4761 = max(dot(float3(_4179, _4180, _4181), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4762 = sqrt(_4179);
          _4763 = sqrt(_4180);
          _4764 = sqrt(_4181);
          _4765 = _4762 - _4761;
          _4766 = _4763 - _4761;
          _4767 = _4764 - _4761;
          _4774 = saturate(1.0f - (pow(_4395, 4.0f)));  // [sem: expr_sat]
          _4787 = (((_4766 * _4235) + _4761) + ((_4766 * (_4238 - _4235)) * _4774)) * _4236;
          _4790 = saturate(1.0f - saturate(_4398));  // [sem: expr_sat]
          _4791 = _4790 * _4790;
          _4793 = (_4791 * _4791) * _4790;
          _4796 = _4793 * saturate(_4787 * 50.0f);
          _4797 = 1.0f - _4793;
          _4798 = _4797 * _4236;
          _4802 = (_4798 * (((_4765 * _4235) + _4761) + (_4774 * (_4765 * (_4238 - _4235))))) + _4796;
          _4803 = (_4797 * _4787) + _4796;
          _4804 = (_4798 * (((_4767 * _4235) + _4761) + ((_4767 * (_4238 - _4235)) * _4774))) + _4796;
          _4805 = min(_4397, 0.9999f);
          _4806 = _4805 * _4805;
          _4807 = 1.0f - _4806;
          _4819 = (((exp2(((-0.0f - _4806) / (_4807 * _4334)) * 1.442695f) * 4.0f) / (_4807 * _4807)) + 1.0f) / ((_4334 * 12.566371f) + 3.1415927f);
          _4823 = ((_4395 + _4393) - (_4395 * _4393)) * 4.0f;
          _4827 = (_4802 * _4819) / _4823;
          _4828 = (_4803 * _4819) / _4823;
          _4829 = (_4804 * _4819) / _4823;
          _4830 = 1.0f - _4333;
          _4842 = (((_4397 * _4334) - _4397) * _4397) + 1.0f;
          _4846 = (_4334 / ((_4842 * _4842) * 3.1415927f)) * (0.5f / ((((_4395 * _4830) + _4333) * _4392) + (_4395 * ((_4392 * _4830) + _4333))));
          _4862 = saturate(_4393);  // [sem: _4393_sat]
          _4867 = (_4237 * 1.5f) + 2.5f;
          _4868 = _4867 * _4867;
          _4878 = (max(0.0f, (0.3f - _4392)) * 0.25f) * ((exp2(_4868 * -0.48089835f) * 3.0f) + exp2(_4868 * -1.442695f));
          _4903 = (((1.0f - _4238) * 0.4774648f) * saturate(_4237)) * saturate((pow(_4397, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4392))) * 3.0f));
          _4908 = (_4903 * _4762);
          _4909 = (_4903 * _4763);
          _4910 = (_4903 * _4764);
          _4911 = ((((max((_4846 * _4802), 0.0f) - _4827) * _4235) + _4827) * _4862);
          _4912 = ((((max((_4846 * _4803), 0.0f) - _4828) * _4235) + _4828) * _4862);
          _4913 = ((((max((_4846 * _4804), 0.0f) - _4829) * _4235) + _4829) * _4862);
          _4914 = (((_4762 * _3827) * _4878) + _4755);
          _4915 = (((_4763 * _3828) * _4878) + _4755);
          _4916 = (((_4764 * _3829) * _4878) + _4755);
          __defer_4737_4907 = true;
        } else {
          if (or((_4392 > 0.0f), (_4393 > 0.0f))) {
            _4908 = 0.0f;
            _4909 = 0.0f;
            _4910 = 0.0f;
            _4911 = 0.0f;
            _4912 = 0.0f;
            _4913 = 0.0f;
            _4914 = 0.0f;
            _4915 = 0.0f;
            _4916 = 0.0f;
            __defer_4737_4907 = true;
          } else {
            _5192 = _4398;
            _5193 = _4397;
            _5194 = _4728;
            _5195 = _4729;
            _5196 = _4730;
            _5197 = _4731;
            _5198 = _4732;
            _5199 = _4733;
            _5200 = _4734;
            _5201 = _4735;
            _5202 = _4736;
          }
        }
        if (__defer_4737_4907) {
          if (!_4738) {
            bool __defer_4917_5079 = false;
            if (_4739) {
              _5080 = _4731;
              _5081 = _4732;
              _5082 = _4733;
              _5083 = _4734;
              _5084 = _4735;
              _5085 = _4736;
              __defer_4917_5079 = true;
            } else {
              _4919 = saturate(_4392);  // [sem: _4392_sat]
              _4920 = 1.0f - _4334;
              _4921 = 1.0f - _4400;
              _4922 = _4921 * _4921;
              _4925 = ((_4922 * _4922) * _4921) + _4400;
              _4926 = 1.0f - _4919;
              _4927 = _4926 * _4926;
              _4932 = 1.0f - _4395;
              _4933 = _4932 * _4932;
              _4960 = (_4919 * 0.31830987f) * ((((_4400 * ((((_4920 * 34.5f) + -59.0f) * _4920) + 24.5f)) * exp2(-0.0f - (max(((_4920 * 73.2f) + -21.2f), 8.9f) * sqrt(_4397)))) + _4925) + ((((1.0f - ((_4927 * _4927) * (_4926 * 0.75f))) * (1.0f - ((_4933 * _4933) * (_4932 * 0.75f)))) - _4925) * saturate((_4920 * 2.2f) + -0.5f)));
              _4963 = saturate(1.0f - saturate(_4398));  // [sem: expr_sat]
              _4964 = _4963 * _4963;
              _4966 = (_4964 * _4964) * _4963;
              _4969 = _4966 * saturate(_4331 * 50.0f);
              _4970 = 1.0f - _4966;
              _4974 = (_4970 * _4330) + _4969;
              _4975 = (_4970 * _4331) + _4969;
              _4976 = (_4970 * _4332) + _4969;
              if (!(_4234 == 29)) {
                _4978 = saturate(_4393);  // [sem: _4393_sat]
                _4979 = 1.0f - _4333;
                _4991 = (((_4397 * _4334) - _4397) * _4397) + 1.0f;
                _4995 = (_4334 / ((_4991 * _4991) * 3.1415927f)) * (0.5f / ((((_4395 * _4979) + _4333) * _4393) + (_4395 * ((_4393 * _4979) + _4333))));
                _5006 = (max((_4995 * _4974), 0.0f) * _4978);
                _5007 = (max((_4995 * _4975), 0.0f) * _4978);
                _5008 = (max((_4995 * _4976), 0.0f) * _4978);
              } else {
                _5006 = 0.0f;
                _5007 = 0.0f;
                _5008 = 0.0f;
              }
              bool __defer_5005_5051 = false;
              bool __defer_5005_5046 = false;
              if (_4307) {
                if (_4234 == 65) {
                  _5052 = _5006;
                  _5053 = _5007;
                  _5054 = _5008;
                  __defer_5005_5051 = true;
                } else {
                  _5016 = 1.0f - _4339;
                  _5028 = (((_4397 * _4340) - _4397) * _4397) + 1.0f;
                  _5032 = (_4340 / ((_5028 * _5028) * 3.1415927f)) * (0.5f / ((((_4395 * _5016) + _4339) * _4393) + (_4395 * ((_4393 * _5016) + _4339))));
                  _5039 = saturate(_4393) * 0.39990234f;
                  _5047 = ((max((_5032 * _4974), 0.0f) * _5039) + (_5006 * 0.60009766f));
                  _5048 = ((max((_5032 * _4975), 0.0f) * _5039) + (_5007 * 0.60009766f));
                  _5049 = ((max((_5032 * _4976), 0.0f) * _5039) + (_5008 * 0.60009766f));
                  __defer_5005_5046 = true;
                }
              } else {
                _5047 = _5006;
                _5048 = _5007;
                _5049 = _5008;
                __defer_5005_5046 = true;
              }
              if (__defer_5005_5046) {
                if (_4234 == 65) {
                  _5052 = _5047;
                  _5053 = _5048;
                  _5054 = _5049;
                  __defer_5005_5051 = true;
                } else {
                  _5080 = _5047;
                  _5081 = _5048;
                  _5082 = _5049;
                  _5083 = _4960;
                  _5084 = _4960;
                  _5085 = _4960;
                  __defer_4917_5079 = true;
                }
              }
              if (__defer_5005_5051) {
                _5056 = _exposure2.x;
                _5057 = max(1e-06f, _5056);
                _5066 = ((_4919 * 50.265484f) * (pow(_4395, 16.0f))) / (((_5057 * _5057) * 1e+06f) + 1.0f);
                _5153 = ((((_5066 * _4179) - _4960) * _4233) + _4960);
                _5154 = ((((_5066 * _4180) - _4960) * _4233) + _4960);
                _5155 = ((((_5066 * _4181) - _4960) * _4233) + _4960);
                _5156 = _4398;
                _5157 = _4397;
                _5158 = _5052;
                _5159 = _5053;
                _5160 = _5054;
              }
            }
            if (__defer_4917_5079) {
              if (or(_4272, (_4234 == 54))) {
                _5090 = dot(float3(_1711, _1712, _1713), float3(_4269, _4270, _4271)) * 2.0f;
                _5094 = _1711 - (_5090 * _4269);
                _5095 = _1712 - (_5090 * _4270);
                _5096 = _1713 - (_5090 * _4271);
                _5097 = _4377 - _5094;
                _5098 = _4378 - _5095;
                _5099 = _4379 - _5096;
                _5101 = rsqrt(dot(float3(_5097, _5098, _5099), float3(_5097, _5098, _5099)));  // [sem: invLength]
                _5102 = _5097 * _5101;
                _5103 = _5098 * _5101;
                _5104 = _5099 * _5101;
                _5105 = -0.0f - _5094;
                _5106 = -0.0f - _5095;
                _5107 = -0.0f - _5096;
                _5109 = saturate(dot(float3(_4269, _4270, _4271), float3(_5105, _5106, _5107)));  // [sem: expr_sat]
                _5111 = saturate(dot(float3(_4269, _4270, _4271), float3(_5102, _5103, _5104)));  // [sem: expr_sat]
                _5113 = saturate(_4393);  // [sem: _4393_sat]
                _5124 = 1.0f - ((_5111 * _5111) * 0.9f);
                _5127 = (0.03183099f / (_5124 * _5124)) * (0.5f / ((((_5109 * 0.9f) + 0.1f) * _4393) + (_5109 * ((_4393 * 0.9f) + 0.1f))));
                _5153 = _5083;
                _5154 = _5084;
                _5155 = _5085;
                _5156 = dot(float3(_5105, _5106, _5107), float3(_5102, _5103, _5104));
                _5157 = _5111;
                _5158 = (((float(half(max((_5127 * _4179), 0.0f) * _5113)) - _5080) * 0.875f) + _5080);
                _5159 = (((float(half(max((_5127 * _4180), 0.0f) * _5113)) - _5081) * 0.875f) + _5081);
                _5160 = (((float(half(max((_5127 * _4181), 0.0f) * _5113)) - _5082) * 0.875f) + _5082);
              } else {
                _5153 = _5083;
                _5154 = _5084;
                _5155 = _5085;
                _5156 = _4398;
                _5157 = _4397;
                _5158 = _5080;
                _5159 = _5081;
                _5160 = _5082;
              }
            }
          } else {
            _5153 = _4734;
            _5154 = _4735;
            _5155 = _4736;
            _5156 = _4398;
            _5157 = _4397;
            _5158 = _4731;
            _5159 = _4732;
            _5160 = _4733;
          }
          _5182 = select(_4740, _4911, _5158) * _3827;
          _5183 = select(_4740, _4912, _5159) * _3828;
          _5184 = select(_4740, _4913, _5160) * _3829;
          _5192 = _5156;
          _5193 = _5157;
          _5194 = select(_4740, 0.0f, _4728);
          _5195 = select(_4740, 0.0f, _4729);
          _5196 = select(_4740, 0.0f, _4730);
          _5197 = select(_4740, (_5182 + _4908), _5182);
          _5198 = select(_4740, (_5183 + _4909), _5183);
          _5199 = select(_4740, (_5184 + _4910), _5184);
          _5200 = (select(_4740, _4914, (-0.0f - min(-0.0f, (-0.0f - _5153)))) * _3827);
          _5201 = (select(_4740, _4915, (-0.0f - min(-0.0f, (-0.0f - _5154)))) * _3828);
          _5202 = (select(_4740, _4916, (-0.0f - min(-0.0f, (-0.0f - _5155)))) * _3829);
        }
      } else {
        _5192 = _4398;
        _5193 = _4397;
        _5194 = _4728;
        _5195 = _4729;
        _5196 = _4730;
        _5197 = _4731;
        _5198 = _4732;
        _5199 = _4733;
        _5200 = _4734;
        _5201 = _4735;
        _5202 = _4736;
      }
    }
    if (_4360) {
      _5206 = max(0.0f, (0.3f - _4392)) * 0.23190688f;
      _5214 = ((_5206 * _3827) + _5200);
      _5215 = ((_5206 * _3828) + _5201);
      _5216 = ((_5206 * _3829) + _5202);
    } else {
      _5214 = _5200;
      _5215 = _5201;
      _5216 = _5202;
    }
    if (_4241) {
      _5220 = max(0.0f, (0.3f - _4392)) * 0.23190688f;
      _5228 = ((_5220 * _3827) + _5214);
      _5229 = ((_5220 * _3828) + _5215);
      _5230 = ((_5220 * _3829) + _5216);
    } else {
      _5228 = _5214;
      _5229 = _5215;
      _5230 = _5216;
    }
    _5232 = 1.0f - (_5192 * 0.85f);
    bool __defer_5227_5594 = false;
    bool __defer_5227_5581 = false;
    bool __defer_5227_5567 = false;
    if (_4307) {
      _5236 = max(4.0f, _4365);
      _5237 = _5236 * _5236;
      _5239 = exp2(_5237 * -225.4211f);
      _5244 = exp2(_5237 * -29.807749f);
      _5252 = exp2(_5237 * -7.7149463f);
      _5258 = exp2(_5237 * -2.5444357f);
      _5260 = _5258 * 0.007f;
      _5265 = exp2(_5237 * -0.72497237f);
      _5280 = saturate(dot(float3(_4377, _4378, _4379), float3((-0.0f - _3306), (-0.0f - _3307), (-0.0f - _3308))) + 0.3f) * 0.31830987f;
      _5568 = ((_5280 * ((((((_5244 * 0.1f) + (_5239 * 0.233f)) + (_5252 * 0.118f)) + (_5258 * 0.113f)) + (_5265 * 0.358f)) + (exp2(_5237 * -0.19469568f) * 0.078f))) + _5228);
      _5569 = ((_5280 * (((((_5244 * 0.336f) + (_5239 * 0.455f)) + (_5252 * 0.198f)) + _5260) + (_5265 * 0.004f))) + _5229);
      _5570 = ((_5280 * (((_5244 * 0.344f) + (_5239 * 0.649f)) + _5260)) + _5230);
      __defer_5227_5567 = true;
    } else {
      bool __defer_5287_5548 = false;
      if (_4403) {
        _5290 = dot(float3(_4179, _4180, _4181), float3(0.212671f, 0.71516f, 0.072169f)) * _4178;
        _5293 = _5290 + (_1646 - (_5290 * _1646));
        _5300 = (pow(_3827, 1.2f));
        _5301 = (pow(_3828, 1.2f));
        _5302 = (pow(_3829, 1.2f));
        _5308 = saturate(abs(dot(float3(_4377, _4378, _4379), float3(_1597, _1598, _1599))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5317 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5308, _4189, saturate(sqrt(sqrt(_4179)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5320 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5308, _4189, saturate(sqrt(sqrt(_4180)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5323 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5308, _4189, saturate(sqrt(sqrt(_4181)))), 0.0f);
        _5332 = min(0.99f, _5317.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5333 = min(0.99f, _5320.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5334 = min(0.99f, _5323.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5335 = min(0.99f, _5317.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5336 = min(0.99f, _5320.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5337 = min(0.99f, _5323.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5338 = _5332 * _5332;
        _5339 = _5333 * _5333;
        _5340 = _5334 * _5334;
        _5341 = _5335 * _5335;
        _5342 = _5336 * _5336;
        _5343 = _5337 * _5337;
        _5344 = _5341 * _5335;
        _5345 = _5342 * _5336;
        _5346 = _5343 * _5337;
        _5347 = 1.0f - _5338;
        _5348 = 1.0f - _5339;
        _5349 = 1.0f - _5340;
        _5359 = _5347 * _5347;
        _5360 = _5348 * _5348;
        _5361 = _5349 * _5349;
        _5362 = _5359 * _5347;
        _5363 = _5360 * _5348;
        _5364 = _5361 * _5349;
        _5372 = min(max(_4189, 0.18f), 0.6f);
        _5373 = _5372 * _5372;
        _5374 = _5373 * 0.25f;
        _5375 = _5373 * 4.0f;
        _5377 = (_5333 + _5332) + _5334;
        _5378 = _5332 / _5377;
        _5379 = _5333 / _5377;
        _5380 = _5334 / _5377;
        _5381 = dot(float3(_5373, _5374, _5375), float3(_5378, _5379, _5380));
        _5382 = _5381 * _5381;
        _5386 = (asin(min(max(dot(float3(_1597, _1598, _1599), float3(_1711, _1712, _1713)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1597, _1598, _1599), float3(_4377, _4378, _4379)), -1.0f), 1.0f))) * 0.5f;
        _5387 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5378, _5379, _5380));
        _5397 = _5387 * _5387;
        _5420 = (_5336 + _5335) + _5337;
        _5424 = dot(float3(_5373, _5374, _5375), float3((_5335 / _5420), (_5336 / _5420), (_5337 / _5420)));
        _5428 = sqrt((_5424 * _5424) + (_5382 * 2.0f));
        _5446 = (_5424 * 3.0f) + (_5381 * 2.0f);
        _5453 = (((_5344 + _5335) * ((_5338 * 0.7f) + 1.0f)) * _5428) / ((_5446 * _5344) + _5335);
        _5454 = (((_5345 + _5336) * ((_5339 * 0.7f) + 1.0f)) * _5428) / ((_5446 * _5345) + _5336);
        _5455 = (((_5346 + _5337) * ((_5340 * 0.7f) + 1.0f)) * _5428) / ((_5446 * _5346) + _5337);
        _5459 = _5386 - (((_5397 * (((_5338 * 4.0f) * _5341) + (_5359 * 2.0f))) * (1.0f - ((_5341 * 2.0f) / _5359))) / _5362);
        _5466 = _5386 - (((_5397 * (((_5339 * 4.0f) * _5342) + (_5360 * 2.0f))) * (1.0f - ((_5342 * 2.0f) / _5360))) / _5363);
        _5473 = _5386 - (((_5397 * (((_5340 * 4.0f) * _5343) + (_5361 * 2.0f))) * (1.0f - ((_5343 * 2.0f) / _5361))) / _5364);
        _5481 = (1.0f - _1595) * 2.1f;
        _5502 = (_1595 * 0.31830987f) * saturate(_4392);
        _5549 = _5300;
        _5550 = _5301;
        _5551 = _5302;
        _5552 = (((_5293 * _4381) * _5300) * ((((((_5344 * _5338) / _5362) + ((_5335 * _5338) / _5347)) * _5481) * exp2((((_5459 * _5459) * -0.5f) / ((_5453 * _5453) + _5382)) * 1.442695f)) + _5194));
        _5553 = (((_5293 * _4382) * _5301) * ((((((_5345 * _5339) / _5363) + ((_5336 * _5339) / _5348)) * _5481) * exp2((((_5466 * _5466) * -0.5f) / ((_5454 * _5454) + _5382)) * 1.442695f)) + _5195));
        _5554 = (((_5293 * _4383) * _5302) * ((((((_5346 * _5340) / _5364) + ((_5337 * _5340) / _5349)) * _5481) * exp2((((_5473 * _5473) * -0.5f) / ((_5455 * _5455) + _5382)) * 1.442695f)) + _5196));
        _5555 = (_5502 * _5300);
        _5556 = (_5502 * _5301);
        _5557 = (_5502 * _5302);
        __defer_5287_5548 = true;
      } else {
        if (_4359) {
          if (_4234 == 97) {
            _5595 = ((_5197 * _4381) * _3827);
            _5596 = ((_5198 * _4382) * _3828);
            _5597 = ((_5199 * _4383) * _3829);
            _5598 = (_5228 * _4381);
            _5599 = (_5229 * _4382);
            _5600 = (_5230 * _4383);
            _5601 = _5194;
            _5602 = _5195;
            _5603 = _5196;
            _5604 = _3827;
            _5605 = _3828;
            _5606 = _3829;
            __defer_5227_5594 = true;
          } else {
            if ((uint)((int)(_4234) + (int)(-105)) < (uint)2) {
              _5549 = _3827;
              _5550 = _3828;
              _5551 = _3829;
              _5552 = _5194;
              _5553 = _5195;
              _5554 = _5196;
              _5555 = _5228;
              _5556 = _5229;
              _5557 = _5230;
              __defer_5287_5548 = true;
            } else {
              if (!(_4365 >= 999.9f)) {
                _5533 = ((max(0.002f, _4365) * 0.4f) / ((_4233 * 100.0f) + 0.1f));
              } else {
                _5533 = 1000.0f;
              }
              _5534 = _5533 * _5533;
              _5544 = (((_4233 * 0.25f) * (0.022082746f / (_5232 * _5232))) * max(0.0f, (0.3f - _4392))) * ((exp2(_5534 * -0.48089835f) * 3.0f) + exp2(_5534 * -1.442695f));
              _5568 = (_5544 + _5228);
              _5569 = (_5544 + _5229);
              _5570 = (_5544 + _5230);
              __defer_5227_5567 = true;
            }
          }
        } else {
          _5568 = _5228;
          _5569 = _5229;
          _5570 = _5230;
          __defer_5227_5567 = true;
        }
      }
      if (__defer_5287_5548) {
        _5582 = ((_5197 * _4381) * _5549);
        _5583 = ((_5198 * _4382) * _5550);
        _5584 = ((_5199 * _4383) * _5551);
        _5585 = (_5555 * _4381);
        _5586 = (_5556 * _4382);
        _5587 = (_5557 * _4383);
        _5588 = _5552;
        _5589 = _5553;
        _5590 = _5554;
        _5591 = _5549;
        _5592 = _5550;
        _5593 = _5551;
        __defer_5227_5581 = true;
      }
    }
    if (__defer_5227_5567) {
      _5571 = _5568 * _4381;
      _5572 = _5569 * _4382;
      _5573 = _5570 * _4383;
      _5575 = (_5197 * _4381) * _3827;
      _5577 = (_5198 * _4382) * _3828;
      _5579 = (_5199 * _4383) * _3829;
      bool __branch_chain_5567;
      if (_4234 == 97) {
        _5595 = _5575;
        _5596 = _5577;
        _5597 = _5579;
        _5598 = _5571;
        _5599 = _5572;
        _5600 = _5573;
        _5601 = _5194;
        _5602 = _5195;
        _5603 = _5196;
        _5604 = _3827;
        _5605 = _3828;
        _5606 = _3829;
        __branch_chain_5567 = true;
      } else {
        _5582 = _5575;
        _5583 = _5577;
        _5584 = _5579;
        _5585 = _5571;
        _5586 = _5572;
        _5587 = _5573;
        _5588 = _5194;
        _5589 = _5195;
        _5590 = _5196;
        _5591 = _3827;
        _5592 = _3828;
        _5593 = _3829;
        if (_4342) {
          _5595 = _5582;
          _5596 = _5583;
          _5597 = _5584;
          _5598 = _5585;
          _5599 = _5586;
          _5600 = _5587;
          _5601 = _5588;
          _5602 = _5589;
          _5603 = _5590;
          _5604 = _5591;
          _5605 = _5592;
          _5606 = _5593;
          __branch_chain_5567 = true;
        } else {
          _5736 = _5585;
          _5737 = _5586;
          _5738 = _5587;
          _5739 = _5588;
          _5740 = _5589;
          _5741 = _5590;
          _5742 = _5582;
          _5743 = _5583;
          _5744 = _5584;
          __branch_chain_5567 = false;
        }
      }
      if (__branch_chain_5567) {
        __defer_5227_5594 = true;
      }
    }
    if (__defer_5227_5581) {
      if (_4342) {
        _5595 = _5582;
        _5596 = _5583;
        _5597 = _5584;
        _5598 = _5585;
        _5599 = _5586;
        _5600 = _5587;
        _5601 = _5588;
        _5602 = _5589;
        _5603 = _5590;
        _5604 = _5591;
        _5605 = _5592;
        _5606 = _5593;
        __defer_5227_5594 = true;
      } else {
        _5736 = _5585;
        _5737 = _5586;
        _5738 = _5587;
        _5739 = _5588;
        _5740 = _5589;
        _5741 = _5590;
        _5742 = _5582;
        _5743 = _5583;
        _5744 = _5584;
      }
    }
    if (__defer_5227_5594) {
      if (and((_124 < 1000.0f), (_3814 == 0.0h))) {
        if (!(abs(_3307) > 0.99f)) {
          _5614 = -0.0f - _3308;
          _5616 = rsqrt(dot(float3(_5614, 0.0f, _3306), float3(_5614, 0.0f, _3306)));  // [sem: invLength]
          _5620 = (_5616 * _5614);
          _5621 = (_5616 * _3306);
        } else {
          _5620 = 1.0f;
          _5621 = 0.0f;
        }
        _5623 = -0.0f - (_3307 * _5621);
        _5626 = (_5621 * _3306) - (_5620 * _3308);
        _5627 = _5620 * _3307;
        _5629 = rsqrt(dot(float3(_5623, _5626, _5627), float3(_5623, _5626, _5627)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5637 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5620, 0.0f, _5621), float3(_3969, _3970, _3972)), dot(float3((_5629 * _5623), (_5626 * _5629), (_5629 * _5627)), float3(_3969, _3970, _3972))), 0.0f);
        _5641 = _5637.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5642 = _5637.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5643 = _5637.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5645 = rsqrt(dot(float3(_5641, _5642, _5643), float3(_5641, _5642, _5643)));  // [sem: invLength]
        _5649 = (_5641 * _5645) + _4269;
        _5650 = (_5642 * _5645) + _4270;
        _5651 = (_5643 * _5645) + _4271;
        _5653 = rsqrt(dot(float3(_5649, _5650, _5651), float3(_5649, _5650, _5651)));  // [sem: invLength]
        _5654 = _5649 * _5653;
        _5655 = _5650 * _5653;
        _5656 = _5651 * _5653;
        _5668 = abs(((_105 * 2.0f) * _4250) + -1.0f);
        _5669 = abs(1.0f - ((_106 * 2.0f) * _4251));
        _5672 = saturate(_5668 * _5668);  // [sem: expr_sat]
        _5673 = saturate(_5669 * _5669);  // [sem: expr_sat]
        _5687 = dot(float3((-0.0f - _5654), (-0.0f - _5655), (-0.0f - _5656)), float3(_4377, _4378, _4379));
        _5689 = saturate(dot(float3(_5654, _5655, _5656), float3(_1711, _1712, _1713)));  // [sem: expr_sat]
        _5691 = saturate(1.0f - _5192);  // [sem: expr_sat]
        _5692 = _5691 * _5691;
        _5694 = (_5692 * _5692) * _5691;
        _5710 = 1.0f - ((_5193 * _5193) * 0.9999f);
        _5717 = (max((((3.1830987e-05f / (_5710 * _5710)) * (0.5f / ((((_5689 * 0.9999f) + 0.0001f) * _5687) + (_5689 * ((_5687 * 0.9999f) + 0.0001f))))) * (lerp(_5694, 1.0f, 0.08f))), 0.0f) * saturate(_5687)) + (exp2(log2(saturate(dot(float3(_1711, _1712, _1713), float3(_5654, _5655, _5656)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5722 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5673 * _5673) * (3.0f - (_5673 * 2.0f)))) * (1.0f - ((_5672 * _5672) * (3.0f - (_5672 * 2.0f)))));
        _5736 = _5598;
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = _5603;
        _5742 = ((((_5722 * _4381) * _5604) * _5717) + _5595);
        _5743 = ((((_5722 * _4382) * _5605) * _5717) + _5596);
        _5744 = ((((_5722 * _4383) * _5606) * _5717) + _5597);
      } else {
        _5736 = _5598;
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = _5603;
        _5742 = _5595;
        _5743 = _5596;
        _5744 = _5597;
      }
    }
    _5751 = _5736 + _3815;
    _5752 = _5737 + _3816;
    _5753 = _5738 + _3817;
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
          float3(_1711, _1712, _1713),
          float3(_4377, _4378, _4379),
          float3(float(select(_1665, _207, _3861)), float(select(_1665, _208, _3862)), float(select(_1665, _209, _3863))),
          _4392,
          float3(_3827, _3828, _3829),
          float3(_4381, _4382, _4383));
      _5751 += _rndx_ft.x;
      _5752 += _rndx_ft.y;
      _5753 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5755 = _frameNumber.x;
    _5756 = (uint)((uint)(_5755)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5756)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5756)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5751)), (half)(half(_5752)), (half)(half(_5753)), 1.0f);
    }
    _5771 = ((uint)(_4234 & 24) > (uint)23);
    if (_4310) {
      _5788 = saturate(exp2((_4305 * _4305) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5778 = _cavityParams.z;
      _5788 = select((_5778 > 0.0f), select(_189, 0.0f, _1700), 1.0f);  // [sem: expr_sat]
    }
    _5790 = _cavityParams.x;
    _5795 = _underwaterLightExtinction;
    if (!(_5795 == 0.0f)) {
      _5799 = _atmosphereSeaBaseline;
      _5801 = _viewPos.y;
      _5802 = _underwaterExtinctionStartDepth;
      _5805 = _underwaterExtinctionEndDepth;
      _5810 = saturate(((_5799 - _5802) - _5801) / (_5805 - _5802));  // [sem: expr_sat]
    } else {
      _5810 = 0.0f;  // [sem: expr_sat]
    }
    _5812 = _underwatertExtinctionScale.x;
    _5817 = _exposure0.x;
    _5819 = _inverseExposureBoostMax;
    _5823 = exp2(((-0.0f - ((_5795 * _5810) * _5812)) / min(_5819, max(1.0f, _5817))) * 1.442695f);
    _5836 = select(_4307, 1.0f, (select((_5790 == 0.0f), 1.0f, _5788) * select(and(_188, _5771), (1.0f - _1700), 1.0f)));
    _5840 = min(60000.0f, ((((_3525 * _3262) * _3530) - min(0.0f, (-0.0f - (_5742 * _5823)))) * _5836));
    _5841 = min(60000.0f, ((((_3526 * _3263) * _3530) - min(0.0f, (-0.0f - (_5743 * _5823)))) * _5836));
    _5842 = min(60000.0f, ((((_3527 * _3264) * _3530) - min(0.0f, (-0.0f - (_5744 * _5823)))) * _5836));
    _5844 = _renderParams.x;
    _5845 = 1.0f - _5844;
    _5852 = half((_5844 * _4179) + _5845);
    _5853 = half((_5844 * _4180) + _5845);
    _5854 = half((_5844 * _4181) + _5845);
    _5855 = _4234 & -5;
    if (!or(((uint)((int)(_4234) + (int)(-53)) < (uint)2), (_5855 == 33))) {
      if (_5855 == 51) {
        _5871 = _3814;
        _5872 = saturate(((float(_5852) + float(_5853)) + float(_5854)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5871 = _3814;
        _5872 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5871 = 0.0h;
      _5872 = 1.0f;  // [sem: expr_sat]
    }
    _5873 = float(_5871);
    _5874 = float(_5852);
    _5875 = float(_5853);
    _5876 = float(_5854);
    _5882 = (0.7f / min(max(max(max(_5874, _5875), _5876), 0.01f), 0.7f)) * _5872;
    _5889 = ((_5882 * _5874) + -0.04f) * _5873;
    _5890 = ((_5882 * _5875) + -0.04f) * _5873;
    _5891 = ((_5882 * _5876) + -0.04f) * _5873;
    _5892 = _5889 + 0.04f;
    _5893 = _5890 + 0.04f;
    _5894 = _5891 + 0.04f;
    if (or(_4336, or(_4402, or(_4401, or((_4234 == 33), (_4234 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5906 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1719), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5910 = _5906.x;
      _5911 = _5906.y;
    } else {
      _5910 = _3523;
      _5911 = _3524;
    }
    _5915 = (_5910 * _5892) + _5911;
    _5916 = (_5910 * _5893) + _5911;
    _5917 = (_5910 * _5894) + _5911;
    _5919 = (1.0f - _5910) - _5911;
    _5926 = ((0.96f - _5889) * 0.04761905f) + _5892;
    _5927 = ((0.96f - _5890) * 0.04761905f) + _5893;
    _5928 = ((0.96f - _5891) * 0.04761905f) + _5894;
    _5945 = saturate(1.0f - _3809);  // [sem: expr_sat]
    _5946 = (((_5915 * _5926) / (1.0f - (_5919 * _5926))) * _5919) * _5945;
    _5947 = (((_5916 * _5927) / (1.0f - (_5919 * _5927))) * _5919) * _5945;
    _5948 = (((_5917 * _5928) / (1.0f - (_5919 * _5928))) * _5919) * _5945;
    _5959 = float(1.0h - _5871);
    _5969 = half(((_5959 * _5874) * saturate((1.0f - _5915) - _5946)) + _5946);
    _5970 = half(((_5959 * _5875) * saturate((1.0f - _5916) - _5947)) + _5947);
    _5971 = half(((_5959 * _5876) * saturate((1.0f - _5917) - _5948)) + _5948);
    _5972 = (_4234 == 65);
    if (_5972) {
      _5980 = _exposure2.x;
      _5981 = max(1e-06f, _5980);
      _5989 = (exp2(log2(saturate(dot(float3(_4217, _4218, _4219), float3(_1711, _1712, _1713)))) * 16.0f) * 50.265484f) / (((_5981 * _5981) * 1e+06f) + 1.0f);
      _6006 = (((((float(_5969) * _5751) * _5989) - _5751) * _1668) + _5751);
      _6007 = (((((float(_5970) * _5752) * _5989) - _5752) * _1668) + _5752);
      _6008 = (((((float(_5971) * _5753) * _5989) - _5753) * _1668) + _5753);
    } else {
      _6006 = _5751;
      _6007 = _5752;
      _6008 = _5753;
    }
    _6010 = _renderParams2.x;
    if (and(_4307, (_6010 == 0.0f))) {
      _6024 = true;
      _6025 = (half)(exp2((half)((half)(log2(_5969)) * 0.5h)));
      _6026 = (half)(exp2((half)((half)(log2(_5970)) * 0.5h)));
      _6027 = (half)(exp2((half)((half)(log2(_5971)) * 0.5h)));
    } else {
      _6024 = false;
      _6025 = _5969;
      _6026 = _5970;
      _6027 = _5971;
    }
    _6028 = float(_6025);
    _6029 = float(_6026);
    _6030 = float(_6027);
    _6034 = (min(65535.0f, _5739) + _3818) + (_6028 * _6006);
    _6035 = (min(65535.0f, _5740) + _3819) + (_6029 * _6007);
    _6036 = (min(65535.0f, _5741) + _3820) + (_6030 * _6008);
    _6065 = exp2((saturate(_1105) * 20.0f) + -8.0f) + -0.00390625f;
    _6066 = _6065 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6067 = _6065 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6068 = _6065 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6081 = ((_6066 * 0.61312f) + (_6067 * 0.33951f)) + (_6068 * 0.04737f);
    _6082 = ((_6066 * 0.0702f) + (_6067 * 0.91636f)) + (_6068 * 0.01345f);
    _6083 = ((_6066 * 0.02062f) + (_6067 * 0.10958f)) + (_6068 * 0.8698f);
    if (_1034) {
      _6089 = (_6081 + _6034);
      _6090 = (_6082 + _6035);
      _6091 = (_6083 + _6036);
    } else {
      _6089 = _6034;
      _6090 = _6035;
      _6091 = _6036;
    }
    _6101 = (_6089 * select(_6024, _6028, 1.0f)) + (_5873 * _5840);
    _6102 = (_6090 * select(_6024, _6029, 1.0f)) + (_5873 * _5841);
    _6103 = (_6091 * select(_6024, _6030, 1.0f)) + (_5873 * _5842);
    if (!_145) {
      _6105 = QuadReadLaneAt(_6101, 0);
      _6106 = QuadReadLaneAt(_6102, 0);
      _6107 = QuadReadLaneAt(_6103, 0);
      _6108 = QuadReadLaneAt(_6101, 1);
      _6109 = QuadReadLaneAt(_6102, 1);
      _6110 = QuadReadLaneAt(_6103, 1);
      _6114 = QuadReadLaneAt(_6101, 2);
      _6115 = QuadReadLaneAt(_6102, 2);
      _6116 = QuadReadLaneAt(_6103, 2);
      _6120 = QuadReadLaneAt(_6101, 3);
      _6121 = QuadReadLaneAt(_6102, 3);
      _6122 = QuadReadLaneAt(_6103, 3);
      _6130 = ((((_6108 + _6105) + _6114) + _6120) * 0.25f);
      _6131 = ((((_6109 + _6106) + _6115) + _6121) * 0.25f);
      _6132 = ((((_6110 + _6107) + _6116) + _6122) * 0.25f);
    } else {
      _6130 = _6101;
      _6131 = _6102;
      _6132 = _6103;
    }
    _6135 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6135) {
      _6137 = dot(float3(_6130, _6131, _6132), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6130), min(60000.0f, _6131), min(60000.0f, _6132), min(60000.0f, select((_2305 != 0), (-0.0f - _6137), _6137)));
    }
    if (!_145) {
      _6150 = QuadReadLaneAt(_5840, 0);
      _6151 = QuadReadLaneAt(_5841, 0);
      _6152 = QuadReadLaneAt(_5842, 0);
      _6153 = QuadReadLaneAt(_5840, 1);
      _6154 = QuadReadLaneAt(_5841, 1);
      _6155 = QuadReadLaneAt(_5842, 1);
      _6159 = QuadReadLaneAt(_5840, 2);
      _6160 = QuadReadLaneAt(_5841, 2);
      _6161 = QuadReadLaneAt(_5842, 2);
      _6165 = QuadReadLaneAt(_5840, 3);
      _6166 = QuadReadLaneAt(_5841, 3);
      _6167 = QuadReadLaneAt(_5842, 3);
      _6175 = ((((_6153 + _6150) + _6159) + _6165) * 0.25f);
      _6176 = ((((_6154 + _6151) + _6160) + _6166) * 0.25f);
      _6177 = ((((_6155 + _6152) + _6161) + _6167) * 0.25f);
    } else {
      _6175 = _5840;
      _6176 = _5841;
      _6177 = _5842;
    }
    _6192 = _isPhotosensitiveMode_isAllolwBlood;
    _6197 = _exposure0.y;
    _6200 = (min(_6197, 20.0f) * 0.04f) * select(((_6192 & 2) != 0), 0.02f, 1.0f);
    _6201 = _6200 * 0.25f;
    _6208 = max(min(60000.0f, (_6201 * (pow(_6175, 1.25f)))), 1e-05f);
    _6209 = max(min(60000.0f, (_6201 * (pow(_6176, 1.25f)))), 1e-05f);
    _6210 = max(min(60000.0f, (_6201 * (pow(_6177, 1.25f)))), 1e-05f);
    _6216 = (max(max(_6208, _6209), _6210) + min(min(_6208, _6209), _6210)) * 0.5f;
    _6220 = min(_6216, 100.0f);
    _6224 = (float)((int)(_102));
    _6225 = (float)((int)(_104));
    _6229 = _bufferSizeAndInvSize.z;
    _6230 = _bufferSizeAndInvSize.w;
    _6232 = _glareSourceSpecularSize.x;
    _6233 = _glareSourceSpecularSize.y;
    _6234 = (float)((uint)((uint)(_6232)));
    _6235 = (float)((uint)((uint)(_6233)));
    _6236 = _6234 * _6229;
    _6238 = _6235 * _6230;
    _6242 = (int)(floor(_6236 * (_6224 + 1.0f)));
    _6243 = (int)(floor(_6238 * (_6225 + 1.0f)));
    if (_6135) {
      [branch]
      if (and((_6243 != ((int)(floor(_6238 * (_6225 + -1.0f))))), (_6242 != ((int)(floor(_6236 * (_6224 + -1.0f))))))) {
        _6263 = ((((float)((int)(_6242))) + 0.5f) / _6234) + _1795;
        _6264 = ((((float)((int)(_6243))) + 0.5f) / _6235) - _1796;
        _6266 = _glareSourceSpecularHistoryWeight;
        _6276 = select(or(or((_6263 < 0.0f), (_6263 > 1.0f)), or((_6264 < 0.0f), (_6264 > 1.0f))), 1.0f, saturate(max(_6266, max(_2509, saturate(1.0f - (saturate(_2339) * 2.0f))))));
        _6278 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6242, _6243, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6288 = max(min(60000.0f, (_6278.x * _6200)), 1e-05f);
        _6289 = max(min(60000.0f, (_6278.y * _6200)), 1e-05f);
        _6290 = max(min(60000.0f, (_6278.z * _6200)), 1e-05f);
        _6296 = (max(max(_6288, _6289), _6290) + min(min(_6288, _6289), _6290)) * 0.5f;
        _6300 = min(_6296, 100.0f);
        _6307 = min(60000.0f, ((_6300 * (_6288 / _6296)) + (_6220 * (_6208 / _6216))));
        _6308 = min(60000.0f, ((_6300 * (_6289 / _6296)) + (_6220 * (_6209 / _6216))));
        _6309 = min(60000.0f, ((_6300 * (_6290 / _6296)) + (_6220 * (_6210 / _6216))));
        [branch]
        if (_6276 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6314 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6263, _6264), 0.0f);
          _6321 = min(0.0f, (-0.0f - _6314.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6322 = min(0.0f, (-0.0f - _6314.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6323 = min(0.0f, (-0.0f - _6314.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6334 = (((_6321 + _6307) * _6276) - _6321);
          _6335 = (((_6322 + _6308) * _6276) - _6322);
          _6336 = (((_6323 + _6309) * _6276) - _6323);
        } else {
          _6334 = _6307;
          _6335 = _6308;
          _6336 = _6309;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6242, _6243)] = float3(_6334, _6335, _6336);
      }
    }
    if (_5771) {
      _6348 = and((_5871 == 0.0h), and(and((_6025 < 0.010002136h), (_6026 < 0.010002136h)), (_6027 < 0.010002136h)));
    } else {
      _6348 = false;
    }
    _6349 = (_4234 == 96);
    if (or(or(_5771, or(_6349, _4307)), and((_124 <= 10.0f), _4336))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5840)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5841)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5842)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3276)))))));
      _6374 = _enableSpecularBlur;
      bool __defer_6355_6379 = false;
      if (or(_4307, (_6374 != 0))) {
        if (!_5972) {
          __defer_6355_6379 = true;
        } else {
          _6388 = _6089;
          _6389 = _6090;
          _6390 = _6091;
        }
      } else {
        if (_6349) {
          __defer_6355_6379 = true;
        } else {
          _6388 = _6089;
          _6389 = _6090;
          _6390 = _6091;
        }
      }
      if (__defer_6355_6379) {
        _6388 = (_6089 + _5840);
        _6389 = (_6090 + _5841);
        _6390 = (_6091 + _5842);
      }
    } else {
      _6388 = (_6089 + _5840);
      _6389 = (_6090 + _5841);
      _6390 = (_6091 + _5842);
    }
    if (and(_1034, ((uint)((int)(_4234) + (int)(-51)) > (uint)16))) {
      _6395 = dot(float3(_6081, _6082, _6083), float3(0.212671f, 0.71516f, 0.072169f));
      _6399 = max((max(_6395, 1.0f) / max(_6395, 0.1f)), 0.0f);
      _6410 = ((_6388 - _6081) + (_6399 * _6081));
      _6411 = ((_6389 - _6082) + (_6399 * _6082));
      _6412 = ((_6390 - _6083) + (_6399 * _6083));
    } else {
      _6410 = _6388;
      _6411 = _6389;
      _6412 = _6390;
    }
    _6413 = min(60000.0f, _6410);
    _6414 = min(60000.0f, _6411);
    _6415 = min(60000.0f, _6412);
    if (!_129) {
      [branch]
      if (_6348) {
        _6420 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6421 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6422 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6427 = (_6420 + _6413);
        _6428 = (_6421 + _6414);
        _6429 = (_6422 + _6415);
      } else {
        _6427 = _6413;
        _6428 = _6414;
        _6429 = _6415;
      }
      _6431 = _renderParams.y;
      if (!(_6431 == 0.0f)) {
        _6435 = _exposure3.w;
        _6438 = dot(float3(_6427, _6428, _6429), float3(0.212671f, 0.71516f, 0.072169f));
        _6439 = min((max(0.01f, _6435) * 4096.0f), _6438);
        _6443 = max(1e-09f, _6438);
        _6448 = ((_6439 * _6427) / _6443);
        _6449 = ((_6439 * _6428) / _6443);
        _6450 = ((_6439 * _6429) / _6443);
      } else {
        _6448 = _6427;
        _6449 = _6428;
        _6450 = _6429;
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
        float _rndx_ao = lerp(1.0f, saturate(_1646), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6448 *= _rndx_ao;
        _6449 *= _rndx_ao;
        _6450 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6448, _6449, _6450, 1.0f);
    }
  }
}
