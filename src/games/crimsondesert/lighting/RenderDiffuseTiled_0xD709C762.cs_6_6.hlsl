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
  half _1219;
  float _1220;
  float _1221;
  float _1222;
  float _1224;
  half _1225;
  float _1226;
  float _1227;
  float _1228;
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
  half _1700;
  half _1701;
  half _1702;
  half _1703;
  half _1704;
  float _1705;
  float _1706;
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
  bool _4190;
  bool _4210;
  bool _4212;
  bool _4213;
  float _4236;
  int _4237;
  float _4238;
  float _4239;
  float _4240;
  float _4241;
  float _4288;
  float _4289;
  float _4326;
  float _4333;
  float _4334;
  float _4335;
  bool _4359;
  bool _4362;
  bool _4363;
  float _4380;
  float _4381;
  float _4382;
  float _4422;
  float _4564;
  float _4730;
  float _4731;
  float _4732;
  float _4733;
  float _4734;
  float _4735;
  float _4736;
  float _4737;
  float _4738;
  float _4910;
  float _4911;
  float _4912;
  float _4913;
  float _4914;
  float _4915;
  float _4916;
  float _4917;
  float _4918;
  float _5008;
  float _5009;
  float _5010;
  float _5049;
  float _5050;
  float _5051;
  float _5054;
  float _5055;
  float _5056;
  float _5082;
  float _5083;
  float _5084;
  float _5085;
  float _5086;
  float _5087;
  float _5155;
  float _5156;
  float _5157;
  float _5158;
  float _5159;
  float _5160;
  float _5161;
  float _5162;
  float _5194;
  float _5195;
  float _5196;
  float _5197;
  float _5198;
  float _5199;
  float _5200;
  float _5201;
  float _5202;
  float _5203;
  float _5204;
  float _5216;
  float _5217;
  float _5218;
  float _5230;
  float _5231;
  float _5232;
  float _5535;
  float _5551;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5557;
  float _5558;
  float _5559;
  float _5570;
  float _5571;
  float _5572;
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
  float _5594;
  float _5595;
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
  float _5607;
  float _5608;
  float _5622;
  float _5623;
  float _5738;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  float _5743;
  float _5744;
  float _5745;
  float _5746;
  float _5790;
  float _5827;
  float _5828;
  float _5829;
  float _5994;
  float _5995;
  float _5996;
  float _5997;
  float _5998;
  float _5999;
  float _6016;
  half _6077;
  float _6078;
  float _6116;
  float _6117;
  float _6212;
  float _6213;
  float _6214;
  bool _6230;
  half _6231;
  half _6232;
  half _6233;
  float _6295;
  float _6296;
  float _6297;
  float _6336;
  float _6337;
  float _6338;
  float _6381;
  float _6382;
  float _6383;
  float _6540;
  float _6541;
  float _6542;
  bool _6554;
  float _6594;
  float _6595;
  float _6596;
  float _6616;
  float _6617;
  float _6618;
  float _6633;
  float _6634;
  float _6635;
  float _6654;
  float _6655;
  float _6656;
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
  float _1669;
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
  float _3532;
  float _3534;
  float _3536;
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
  float _4175;
  float _4176;
  float _4177;
  float _4179;
  float _4181;
  float _4182;
  float _4183;
  float _4184;
  float _4192;
  float _4193;
  bool _4196;
  bool _4199;
  bool _4207;
  float _4220;
  float _4221;
  float _4222;
  uint16_t _4224;
  bool _4244;
  float _4248;
  float _4249;
  float _4250;
  float _4251;
  float _4253;
  float _4254;
  float _4262;
  float _4267;
  float _4268;
  float _4269;
  float _4271;
  float _4272;
  float _4273;
  float _4274;
  bool _4275;
  float _4279;
  float _4295;
  float _4305;
  float _4306;
  float _4307;
  float _4308;
  int _4309;
  bool _4310;
  bool _4313;
  float _4316;
  float _4327;
  float _4336;
  float _4337;
  bool _4339;
  float _4341;
  float _4342;
  float _4343;
  bool _4345;
  float _4368;
  float _4371;
  float _4374;
  float _4375;
  float _4377;
  float _4378;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4387;
  float _4388;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  float _4394;
  float _4395;
  float _4397;
  float _4399;
  float _4400;
  float _4402;
  bool _4403;
  bool _4404;
  bool _4405;
  float _4407;
  float _4409;
  int _4413;
  int _4417;
  float _4436;
  float _4440;
  float4 _4445;
  float _4452;
  float _4453;
  float _4454;
  float _4455;
  float _4466;
  float _4467;
  float _4473;
  float _4477;
  float _4478;
  float _4479;
  float _4483;
  float _4484;
  float _4485;
  float _4492;
  float _4496;
  float _4501;
  float _4503;
  float _4505;
  int _4507;
  float _4512;
  float _4514;
  float _4515;
  float _4517;
  float _4518;
  float _4519;
  float _4520;
  float _4521;
  float _4525;
  float _4526;
  float _4527;
  float _4528;
  float _4530;
  float _4536;
  float _4542;
  float _4543;
  float _4549;
  float _4552;
  float _4568;
  float _4577;
  float _4582;
  float _4588;
  float _4589;
  float _4593;
  float _4594;
  float _4599;
  float _4611;
  float _4615;
  float _4625;
  float _4626;
  float _4630;
  float _4632;
  float _4633;
  float _4649;
  float _4656;
  float _4666;
  float _4677;
  float _4682;
  float _4701;
  float _4703;
  float _4705;
  float _4707;
  float _4714;
  float _4715;
  float _4716;
  float _4726;
  float _4727;
  float _4728;
  bool _4740;
  bool _4741;
  bool _4742;
  float _4749;
  float _4757;
  float _4763;
  float _4764;
  float _4765;
  float _4766;
  float _4767;
  float _4768;
  float _4769;
  float _4776;
  float _4789;
  float _4792;
  float _4793;
  float _4795;
  float _4798;
  float _4799;
  float _4800;
  float _4804;
  float _4805;
  float _4806;
  float _4807;
  float _4808;
  float _4809;
  float _4821;
  float _4825;
  float _4829;
  float _4830;
  float _4831;
  float _4832;
  float _4844;
  float _4848;
  float _4864;
  float _4869;
  float _4870;
  float _4880;
  float _4905;
  float _4921;
  float _4922;
  float _4923;
  float _4924;
  float _4927;
  float _4928;
  float _4929;
  float _4934;
  float _4935;
  float _4962;
  float _4965;
  float _4966;
  float _4968;
  float _4971;
  float _4972;
  float _4976;
  float _4977;
  float _4978;
  float _4980;
  float _4981;
  float _4993;
  float _4997;
  float _5018;
  float _5030;
  float _5034;
  float _5041;
  float _5058;
  float _5059;
  float _5068;
  float _5092;
  float _5096;
  float _5097;
  float _5098;
  float _5099;
  float _5100;
  float _5101;
  float _5103;
  float _5104;
  float _5105;
  float _5106;
  float _5107;
  float _5108;
  float _5109;
  float _5111;
  float _5113;
  float _5115;
  float _5126;
  float _5129;
  float _5184;
  float _5185;
  float _5186;
  float _5208;
  float _5222;
  float _5234;
  float _5238;
  float _5239;
  float _5241;
  float _5246;
  float _5254;
  float _5260;
  float _5262;
  float _5267;
  float _5282;
  float _5292;
  float _5295;
  float _5302;
  float _5303;
  float _5304;
  float _5310;
  float2 _5319;
  float2 _5322;
  float2 _5325;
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
  float _5350;
  float _5351;
  float _5361;
  float _5362;
  float _5363;
  float _5364;
  float _5365;
  float _5366;
  float _5374;
  float _5375;
  float _5376;
  float _5377;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5383;
  float _5384;
  float _5388;
  float _5389;
  float _5399;
  float _5422;
  float _5426;
  float _5430;
  float _5448;
  float _5455;
  float _5456;
  float _5457;
  float _5461;
  float _5468;
  float _5475;
  float _5483;
  float _5504;
  float _5536;
  float _5546;
  float _5573;
  float _5574;
  float _5575;
  float _5577;
  float _5579;
  float _5581;
  float _5616;
  float _5618;
  float _5625;
  float _5628;
  float _5629;
  float _5631;
  float4 _5639;
  float _5643;
  float _5644;
  float _5645;
  float _5647;
  float _5651;
  float _5652;
  float _5653;
  float _5655;
  float _5656;
  float _5657;
  float _5658;
  float _5670;
  float _5671;
  float _5674;
  float _5675;
  float _5689;
  float _5691;
  float _5693;
  float _5694;
  float _5696;
  float _5712;
  float _5719;
  float _5724;
  float _5753;
  float _5754;
  float _5755;
  int _5757;
  uint _5758;
  bool _5773;
  float _5780;
  float _5792;
  float _5812;
  float _5814;
  float _5818;
  float _5821;
  float _5822;
  float _5824;
  float _5825;
  float _5835;
  float _5838;
  float _5839;
  float _5843;
  float _5850;
  float _5851;
  float _5852;
  float _5853;
  float _5854;
  float _5871;
  float _5872;
  float _5873;
  float _5874;
  float _5875;
  float _5876;
  float _5877;
  float _5878;
  float _5879;
  float _5880;
  float _5881;
  float _5882;
  float _5883;
  float _5908;
  float _5909;
  float _5910;
  float _5911;
  float _5924;
  float _5925;
  float _5926;
  float _5927;
  float _5928;
  float _5929;
  float _5930;
  float _5932;
  float _5937;
  float _5939;
  float _5942;
  float _5945;
  float _5956;
  float _5957;
  float _5963;
  float _5974;
  float _6001;
  float _6005;
  float _6007;
  float _6008;
  float _6011;
  float _6018;
  float _6023;
  float _6025;
  float _6029;
  float _6042;
  float _6046;
  float _6047;
  float _6048;
  float _6050;
  float _6051;
  half _6058;
  half _6059;
  half _6060;
  int _6061;
  float _6079;
  float _6080;
  float _6081;
  float _6082;
  float _6088;
  float _6095;
  float _6096;
  float _6097;
  float _6098;
  float _6099;
  float _6100;
  float2 _6112;
  float _6121;
  float _6122;
  float _6123;
  float _6125;
  float _6132;
  float _6133;
  float _6134;
  float _6151;
  float _6152;
  float _6153;
  float _6154;
  float _6165;
  half _6175;
  half _6176;
  half _6177;
  bool _6178;
  float _6186;
  float _6187;
  float _6195;
  float _6216;
  float _6234;
  float _6235;
  float _6236;
  float _6240;
  float _6241;
  float _6242;
  float _6271;
  float _6272;
  float _6273;
  float _6274;
  float _6287;
  float _6288;
  float _6289;
  float _6307;
  float _6308;
  float _6309;
  float _6311;
  float _6312;
  float _6313;
  float _6314;
  float _6315;
  float _6316;
  float _6320;
  float _6321;
  float _6322;
  float _6326;
  float _6327;
  float _6328;
  bool _6341;
  float _6343;
  float _6356;
  float _6357;
  float _6358;
  float _6359;
  float _6360;
  float _6361;
  float _6365;
  float _6366;
  float _6367;
  float _6371;
  float _6372;
  float _6373;
  int _6398;
  float _6403;
  float _6406;
  float _6407;
  float _6414;
  float _6415;
  float _6416;
  float _6422;
  float _6426;
  float _6430;
  float _6431;
  float _6435;
  float _6436;
  int _6438;
  int _6439;
  float _6440;
  float _6441;
  float _6442;
  float _6444;
  int _6448;
  int _6449;
  float _6469;
  float _6470;
  float _6472;
  float _6482;
  float3 _6484;
  float _6494;
  float _6495;
  float _6496;
  float _6502;
  float _6506;
  float _6513;
  float _6514;
  float _6515;
  float3 _6520;
  float _6527;
  float _6528;
  float _6529;
  bool _6555;
  int _6580;
  float _6601;
  float _6605;
  float _6619;
  float _6620;
  float _6621;
  float _6626;
  float _6627;
  float _6628;
  float _6637;
  float _6641;
  float _6644;
  float _6645;
  float _6649;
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
          _1219 = 0.0h;
          _1220 = ((_1102 * 2.0f) + -1.0f);
          _1221 = ((_1103 * 2.0f) + -1.0f);
          _1222 = ((_1104 * 2.0f) + -1.0f);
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
        _1219 = _1182;
        _1220 = _734;
        _1221 = _735;
        _1222 = _736;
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
      _1225 = 0.0h;
      _1226 = (_1213 * _1210);
      _1227 = (_1213 * _1211);
      _1228 = (_1213 * _1199);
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
        _1596 = _1219;
        _1597 = _1220;
        _1598 = _1221;
        _1599 = _1222;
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
      _1263 = dot(float3(_1226, _1227, _1228), float3(_1245, _1246, _1247));
      _1267 = _1245 - (_1263 * _1226);
      _1268 = _1246 - (_1263 * _1227);
      _1269 = _1247 - (_1263 * _1228);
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
      _1382 = saturate(abs(dot(float3(_1245, _1246, _1247), float3(_1226, _1227, _1228))));  // [sem: expr_sat]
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
      _1596 = _1225;
      _1597 = _1226;
      _1598 = _1227;
      _1599 = _1228;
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
    _1669 = select(_1666, float(_1596), 0.0f);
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
      _1700 = _1691;
      _1701 = (half)(select(or((_1600 == 24), _1673), 0.010002136f, _280));
      _1702 = (half)(select(_1695, 1.0f, _310));
      _1703 = (half)(select(_1695, 1.0f, _311));
      _1704 = (half)(select(_1695, 1.0f, _312));
      _1705 = _1689;
      _1706 = _1678;
    } else {
      _1700 = (half)(select(_1666, 0.0f, _1596));
      _1701 = _280;
      _1702 = _310;
      _1703 = _311;
      _1704 = _312;
      _1705 = 0.0f;
      _1706 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1702), float(_1703), float(_1704));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1702 = half(_rndx_fscColor.x);
      _1703 = half(_rndx_fscColor.y);
      _1704 = half(_rndx_fscColor.z);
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
    _2527 = float(_1702);
    _2528 = float(_1703);
    _2529 = float(_1704);
    if ((_1600 & -5) == 51) {
      _2536 = saturate(((_2528 + _2527) + _2529) * 1.2f);  // [sem: expr_sat]
    } else {
      _2536 = 1.0f;  // [sem: expr_sat]
    }
    _2537 = float(_1700);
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
        _2578 = select(_2575, 0.0f, _1700);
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
    _2621 = float(_1701);
    _2622 = max(0.1f, _2621);
    _2626 = (_1077 * _1077) + (_1075 * _1075);
    _2629 = sqrt(_2626 + (_1076 * _1076)) * 2.0f;
    [branch]
    if (_1701 < 0.099975586h) {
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
        _3054 = max(saturate(min(max(((_1706 / ((_644 * 0.005f) + 1.0f)) + (_2775 * 500.0f)), 0.03125f), 0.5f) + _2941), saturate(1.0f - dot(float4(_3027, _3028, _3029, _3030), float4(1.0f, 1.0f, 1.0f, 1.0f))));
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
      _3225 = max(max(max(_3176, ((_2384 * 0.5f) * saturate((((_2621 * 1000.0f) * _2775) * ((float(1.0h / ((half)(8.0h - ((half)(_1701 * 7.0h))))) * _2379.z) - _3183)) / max(1e-06f, _2379.z)))), (saturate(((_3183 - _3184) * _2775) * _3186) * 0.875f)), (saturate((_3183 - (_3184 * 4.0f)) * _3186) * 0.25f));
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
    _3532 = (_3525 * _3262) * _3530;
    _3534 = (_3526 * _3263) * _3530;
    _3536 = (_3527 * _3264) * _3530;
    _3537 = _2517 * _2449;
    _3538 = _2518 * _2449;
    _3539 = _2519 * _2449;
    bool __defer_3522_3797 = false;
    if (or(_1939, _1671)) {
      _3798 = _1700;
      _3799 = _1701;
      _3800 = _1702;
      _3801 = _1703;
      _3802 = _1704;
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
          _3798 = _1700;
          _3799 = _1701;
          _3800 = _1702;
          _3801 = _1703;
          _3802 = _1704;
          _3803 = _3276;
        }
        __defer_3522_3797 = true;
      } else {
        _3809 = _3276;
        _3810 = _1702;
        _3811 = _1703;
        _3812 = _1704;
        _3813 = _1701;
        _3814 = _1700;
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
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4157/_4158/_4159 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4175 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4157 * _3962) : ((((_4157 * 0.61312f) + (_4158 * 0.33951f)) + (_4159 * 0.04737f)) * _3962);
    _4176 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4158 * _3962) : ((((_4157 * 0.0702f) + (_4158 * 0.91636f)) + (_4159 * 0.01345f)) * _3962);
    _4177 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4159 * _3962) : ((((_4157 * 0.02062f) + (_4158 * 0.10958f)) + (_4159 * 0.8698f)) * _3962);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4179 = _lightingParams.x;
    _4181 = _renderParams2.w;
    _4182 = float(_3810);
    _4183 = float(_3811);
    _4184 = float(_3812);
    if (!_2565) {
      _4190 = and(_188, ((uint)((int)(_1600) + (int)(-105)) < (uint)2));
    } else {
      _4190 = true;
    }
    _4192 = float(max(0.010002136h, _3813));
    _4193 = float(_3814);
    _4196 = (_1600 == 107);
    _4199 = or(_1665, or(((uint)((int)(_1600) + (int)(-11)) < (uint)9), or(_4196, _4190)));
    if (or((_1707 == 26), or((_1600 == 105), (_1600 == 28)))) {
      _4210 = true;
      _4212 = _4210;
      _4213 = _4196;
    } else {
      _4207 = (_1600 == 106);
      if (!(_1600 == 19)) {
        _4210 = _4207;
        _4212 = _4210;
        _4213 = _4196;
      } else {
        _4212 = _4207;
        _4213 = true;
      }
    }
    _4220 = float(_3861);
    _4221 = float(_3862);
    _4222 = float(_3863);
    _4224 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1600 == 97) {
      _4236 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4224.x)) >> 2)))) * 0.015873017f);
      _4237 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4224.x) & 2)))) >> 1) + (int)(97));
      _4238 = 0.0f;
      _4239 = 0.0f;
      _4240 = 0.0f;
      _4241 = 0.0f;
    } else {
      _4236 = select(_4199, _4193, 0.0f);
      _4237 = _1600;
      _4238 = _1150;
      _4239 = _1151;
      _4240 = _1152;
      _4241 = _1153;
    }
    _4244 = (_4237 == 40);
    _4248 = float(saturate(_208));
    _4249 = _4248 * _4248;
    _4250 = _4249 * _4249;
    _4251 = _4250 * _4250;
    _4253 = _bufferSizeAndInvSize.z;
    _4254 = _bufferSizeAndInvSize.w;
    _4262 = ((_4251 * _4251) * select(or(or(_2370, or(_4212, _4213)), _4244), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4253 * _107), (_4254 * _108)), 0.0f))).y);
    _4267 = _4220 - (_4262 * _4220);
    _4268 = (_4262 * (1.0f - _4221)) + _4221;
    _4269 = _4222 - (_4262 * _4222);
    _4271 = rsqrt(dot(float3(_4267, _4268, _4269), float3(_4267, _4268, _4269)));  // [sem: invLength]
    _4272 = _4267 * _4271;
    _4273 = _4268 * _4271;
    _4274 = _4269 * _4271;
    _4275 = (_4237 == 37);
    if (!_4275) {
      _4279 = select(or(_4199, (_4237 == 54)), 0.0f, _4193);
      if ((_4237 & -5) == 51) {
        _4288 = _4279;
        _4289 = saturate(((_4183 + _4182) + _4184) * 1.2f);  // [sem: expr_sat]
      } else {
        _4288 = _4279;
        _4289 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4288 = 0.0f;
      _4289 = 1.0f;  // [sem: expr_sat]
    }
    _4295 = (0.7f / min(max(max(max(_4182, _4183), _4184), 0.01f), 0.7f)) * _4289;
    _4305 = (((_4295 * _4182) + -0.04f) * _4288) + 0.04f;
    _4306 = (((_4295 * _4183) + -0.04f) * _4288) + 0.04f;
    _4307 = (((_4295 * _4184) + -0.04f) * _4288) + 0.04f;
    _4308 = float(_3813);
    _4309 = _4237 & -2;
    _4310 = (_4309 == 64);
    _4313 = ((((int)(uint)(_4310)) & _3284) == 0);
    if (_4313) {
      _4326 = saturate(exp2((_4308 * _4308) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4316 = _cavityParams.z;
      _4326 = select((_4316 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _4327 = select(_3304, 1.0f, _4326);
    if (_4310) {
      _4333 = (_4327 * _4305);
      _4334 = (_4327 * _4306);
      _4335 = (_4327 * _4307);
    } else {
      _4333 = _4305;
      _4334 = _4306;
      _4335 = _4307;
    }
    _4336 = _4192 * _4192;
    _4337 = _4336 * _4336;
    _4339 = ((uint)((int)(_4237) + (int)(-97)) < (uint)2);
    _4341 = select(_4339, 0.5f, (_4192 * 0.60009766f));
    _4342 = _4341 * _4341;
    _4343 = _4342 * _4342;
    _4345 = (_4237 == 98);
    bool __defer_4332_4358 = false;
    if (!or(_4345, (_4309 == 96))) {
      if ((uint)((int)(_4237) + (int)(-105)) < (uint)2) {
        _4359 = _188;
        __defer_4332_4358 = true;
      } else {
        if ((uint)_4237 > (uint)11) {
          if (!or(((uint)_4237 < (uint)21), (_4237 == 107))) {
            _4359 = false;
            __defer_4332_4358 = true;
          } else {
            _4362 = false;
            _4363 = true;
          }
        } else {
          if (!(_4237 == 6)) {
            _4359 = false;
            __defer_4332_4358 = true;
          } else {
            _4362 = false;
            _4363 = true;
          }
        }
      }
    } else {
      _4359 = true;
      __defer_4332_4358 = true;
    }
    if (__defer_4332_4358) {
      _4362 = _4359;
      _4363 = (_4237 == 7);
    }
    _4368 = exp2(log2(float(_3822.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4361;
    if (_3866) {
      __branch_chain_4361 = true;
    } else {
      _4371 = _moonDirection.y;
      if (_3865 > _4371) {
        __branch_chain_4361 = true;
      } else {
        __branch_chain_4361 = false;
      }
    }
    if (__branch_chain_4361) {
      _4374 = _sunDirection.x;
      _4375 = _sunDirection.z;
      _4380 = _4374;
      _4381 = _3865;
      _4382 = _4375;
    } else {
      _4377 = _moonDirection.x;
      _4378 = _moonDirection.z;
      _4380 = _4377;
      _4381 = _4371;
      _4382 = _4378;
    }
    _4383 = _4175 * _4179;
    _4384 = _4176 * _4179;
    _4385 = _4177 * _4179;
    _4386 = _4380 - _1080;
    _4387 = _4381 - _1081;
    _4388 = _4382 - _1082;
    _4390 = rsqrt(dot(float3(_4386, _4387, _4388), float3(_4386, _4387, _4388)));  // [sem: invLength]
    _4391 = _4390 * _4386;
    _4392 = _4390 * _4387;
    _4393 = _4390 * _4388;
    _4394 = dot(float3(float(select(_1665, _207, _3861)), float(select(_1665, _208, _3862)), float(select(_1665, _209, _3863))), float3(_4380, _4381, _4382));
    _4395 = dot(float3(_4272, _4273, _4274), float3(_4380, _4381, _4382));
    _4397 = saturate(dot(float3(_4272, _4273, _4274), float3(_1711, _1712, _1713)));  // [sem: expr_sat]
    _4399 = saturate(dot(float3(_4272, _4273, _4274), float3(_4391, _4392, _4393)));  // [sem: expr_sat]
    _4400 = dot(float3(_1711, _1712, _1713), float3(_4391, _4392, _4393));
    _4402 = saturate(dot(float3(_4380, _4381, _4382), float3(_4391, _4392, _4393)));  // [sem: expr_sat]
    _4403 = (_4309 == 66);
    _4404 = (_4237 == 52);
    _4405 = or(_4404, _4403);
    bool __defer_4379_4729 = false;
    if (_4405) {
      _4407 = max(0.05f, _4192);
      _4409 = _bevelParams.y;
      if (_4404) {
        _4413 = _globalLightParams.z;
        _4417 = _globalLightParams.w;
        _4422 = (((asfloat(_4413) * _4192) + _4409) + (asfloat(_4417) * float(_279)));
      } else {
        _4422 = _4409;
      }
      _4436 = _2629 + 1.0f;
      _4440 = (_1595 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4445 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1599 * _3307) - (_1598 * _3308)), ((_1597 * _3308) - (_1599 * _3306)), ((_1598 * _3306) - (_1597 * _3307)))) * 2.0f) / _4436) * _4440), (((dot(float3(_1075, _1076, _1077), float3(_1597, _1598, _1599)) * 0.5f) / _4436) * _4440)), 0.0f);
      _4452 = saturate((_4192 * 2.0f) + (_1595 * 0.5f));  // [sem: expr_sat]
      _4453 = _4445.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4454 = _4445.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4455 = _4445.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4466 = dot(float3(_1597, _1598, _1599), float3(_4380, _4381, _4382));
      _4467 = dot(float3(_1597, _1598, _1599), float3(_1711, _1712, _1713));
      _4473 = cos(abs(asin(_4467) - asin(_4466)) * 0.5f);
      _4477 = _4380 - (_4466 * _1597);
      _4478 = _4381 - (_4466 * _1598);
      _4479 = _4382 - (_4466 * _1599);
      _4483 = _1711 - (_4467 * _1597);
      _4484 = _1712 - (_4467 * _1598);
      _4485 = _1713 - (_4467 * _1599);
      // [sem: invLength]
      _4492 = rsqrt((dot(float3(_4483, _4484, _4485), float3(_4483, _4484, _4485)) * dot(float3(_4477, _4478, _4479), float3(_4477, _4478, _4479))) + 0.0001f) * dot(float3(_4477, _4478, _4479), float3(_4483, _4484, _4485));
      _4496 = sqrt(saturate((_4492 * 0.5f) + 0.5f));
      _4501 = _debugNormal.x;
      _4503 = _debugNormal.y;
      _4505 = _4407 * _4407;
      _4507 = _globalLightParams.y;
      _4512 = _variableRateShadingParams.z;
      _4514 = saturate(_4512 * _4505);  // [sem: expr_sat]
      _4515 = _variableRateShadingParams.w;
      _4517 = saturate(_4515 * _4505);  // [sem: expr_sat]
      _4518 = _4407 * 0.4f;
      _4519 = log2(_4182);
      _4520 = log2(_4183);
      _4521 = log2(_4184);
      _4525 = _4467 + _4466;
      _4526 = _4525 - (_4501 * _4422);
      _4527 = _4496 * 1.4142135f;
      _4528 = saturate(asfloat(_4507) * _4505) * _4527;
      _4530 = (_4526 * _4526) * -0.5f;
      _4536 = exp2((_4530 / (_4528 * _4528)) * 1.442695f) / (_4528 * 2.5066283f);
      _4542 = 1.0f - sqrt(saturate((dot(float3(_1711, _1712, _1713), float3(_4380, _4381, _4382)) * 0.5f) + 0.5f));
      _4543 = _4542 * _4542;
      _4549 = (_4496 * 0.25f) * (((_4543 * _4543) * (_4542 * 0.9534794f)) + 0.046520565f);
      if (_4237 == 66) {
        _4552 = (_4518 * _4518) * _4527;
        _4564 = (((exp2((_4530 / (_4552 * _4552)) * 1.442695f) / (_4552 * 2.5066283f)) + _4536) * _4549);
      } else {
        _4564 = (_4549 * _4536);
      }
      _4568 = _4525 - _4422;
      _4577 = 1.0f / ((1.19f / _4473) + (_4473 * 0.36f));
      _4582 = ((_4577 * (0.6f - (_4492 * 0.8f))) + 1.0f) * _4496;
      _4588 = 1.0f - (sqrt(saturate(1.0f - (_4582 * _4582))) * _4473);
      _4589 = _4588 * _4588;
      _4593 = 0.9534794f - ((_4589 * _4589) * (_4588 * 0.9534794f));
      _4594 = _4577 * _4582;
      _4599 = (sqrt(1.0f - (_4594 * _4594)) * 0.5f) / _4473;
      _4611 = ((_4593 * _4593) * (exp2((((_4568 * _4568) * -0.5f) / (_4514 * _4514)) * 1.442695f) / (_4514 * 2.5066283f))) * exp2(-5.741926f - (_4492 * 5.265837f));
      _4615 = _4525 - (_4503 * _4422);
      _4625 = 1.0f - (_4473 * 0.5f);
      _4626 = _4625 * _4625;
      _4630 = (_4626 * _4626) * (0.9534794f - (_4473 * 0.4767397f));
      _4632 = 0.9534794f - _4630;
      _4633 = 0.8f / _4473;
      _4649 = (((_4632 * _4632) * (_4630 + 0.046520565f)) * (exp2((((_4615 * _4615) * -0.5f) / (_4517 * _4517)) * 1.442695f) / (_4517 * 2.5066283f))) * exp2((_4492 * 24.525816f) + -24.208424f);
      _4656 = saturate(_4395);  // [sem: _4395_sat]
      _4666 = -0.0f - _4656;
      _4677 = saturate((_4395 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4682 = max(0.001f, dot(float3(_4182, _4183, _4184), float3(0.3f, 0.59f, 0.11f)));
      _4701 = ((((1.0f - abs(_4395)) - _4677) * 0.33f) + _4677) * 0.07957747f;
      _4703 = (exp2(log2(_4182 / _4682) * (1.0f - _3827)) * _4701) * sqrt(_4182);
      _4705 = (exp2(log2(_4183 / _4682) * (1.0f - _3828)) * _4701) * sqrt(_4183);
      _4707 = (exp2(log2(_4184 / _4682) * (1.0f - _3829)) * _4701) * sqrt(_4184);
      _4714 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4649 * exp2(log2(exp2(_4519)) * _4633)) + (_4611 * exp2(_4599 * _4519))) * _4666)))));
      _4715 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4649 * exp2(log2(exp2(_4520)) * _4633)) + (_4611 * exp2(_4599 * _4520))) * _4666)))));
      _4716 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4649 * exp2(log2(exp2(_4521)) * _4633)) + (_4611 * exp2(_4599 * _4521))) * _4666)))));
      _4726 = -0.0f - min(0.0f, ((_3827 * 0.31830987f) * min(0.0f, (-0.0f - ((_4564 * (lerp(_4453, 1.0f, _4452))) * _4656)))));
      _4727 = -0.0f - min(0.0f, ((_3828 * 0.31830987f) * min(0.0f, (-0.0f - ((_4564 * (lerp(_4454, 1.0f, _4452))) * _4656)))));
      _4728 = -0.0f - min(0.0f, ((_3829 * 0.31830987f) * min(0.0f, (-0.0f - ((_4564 * (lerp(_4455, 1.0f, _4452))) * _4656)))));
      if (!_4403) {
        _4730 = _4714;
        _4731 = _4715;
        _4732 = _4716;
        _4733 = _4726;
        _4734 = _4727;
        _4735 = _4728;
        _4736 = _4703;
        _4737 = _4705;
        _4738 = _4707;
        __defer_4379_4729 = true;
      } else {
        _5194 = _4400;
        _5195 = _4399;
        _5196 = _4714;
        _5197 = _4715;
        _5198 = _4716;
        _5199 = _4726;
        _5200 = _4727;
        _5201 = _4728;
        _5202 = _4703;
        _5203 = _4705;
        _5204 = _4707;
      }
    } else {
      _4730 = 0.0f;
      _4731 = 0.0f;
      _4732 = 0.0f;
      _4733 = 0.0f;
      _4734 = 0.0f;
      _4735 = 0.0f;
      _4736 = 0.0f;
      _4737 = 0.0f;
      _4738 = 0.0f;
      __defer_4379_4729 = true;
    }
    if (__defer_4379_4729) {
      if (!_4404) {
        _4740 = (_4237 == 33);
        _4741 = (_4237 == 53);
        _4742 = or(_4740, _4741);
        bool __defer_4739_4909 = false;
        if (_4742) {
          _4749 = _effectiveMetallicForVelvet;
          _4757 = (saturate(_4394) * 0.31830987f) * (((saturate(1.0f - _4749) + -1.0f) * _4241) + 1.0f);
          _4763 = max(dot(float3(_4182, _4183, _4184), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4764 = sqrt(_4182);
          _4765 = sqrt(_4183);
          _4766 = sqrt(_4184);
          _4767 = _4764 - _4763;
          _4768 = _4765 - _4763;
          _4769 = _4766 - _4763;
          _4776 = saturate(1.0f - (pow(_4397, 4.0f)));  // [sem: expr_sat]
          _4789 = (((_4768 * _4238) + _4763) + ((_4768 * (_4241 - _4238)) * _4776)) * _4239;
          _4792 = saturate(1.0f - saturate(_4400));  // [sem: expr_sat]
          _4793 = _4792 * _4792;
          _4795 = (_4793 * _4793) * _4792;
          _4798 = _4795 * saturate(_4789 * 50.0f);
          _4799 = 1.0f - _4795;
          _4800 = _4799 * _4239;
          _4804 = (_4800 * (((_4767 * _4238) + _4763) + (_4776 * (_4767 * (_4241 - _4238))))) + _4798;
          _4805 = (_4799 * _4789) + _4798;
          _4806 = (_4800 * (((_4769 * _4238) + _4763) + ((_4769 * (_4241 - _4238)) * _4776))) + _4798;
          _4807 = min(_4399, 0.9999f);
          _4808 = _4807 * _4807;
          _4809 = 1.0f - _4808;
          _4821 = (((exp2(((-0.0f - _4808) / (_4809 * _4337)) * 1.442695f) * 4.0f) / (_4809 * _4809)) + 1.0f) / ((_4337 * 12.566371f) + 3.1415927f);
          _4825 = ((_4397 + _4395) - (_4397 * _4395)) * 4.0f;
          _4829 = (_4804 * _4821) / _4825;
          _4830 = (_4805 * _4821) / _4825;
          _4831 = (_4806 * _4821) / _4825;
          _4832 = 1.0f - _4336;
          _4844 = (((_4399 * _4337) - _4399) * _4399) + 1.0f;
          _4848 = (_4337 / ((_4844 * _4844) * 3.1415927f)) * (0.5f / ((((_4397 * _4832) + _4336) * _4394) + (_4397 * ((_4394 * _4832) + _4336))));
          _4864 = saturate(_4395);  // [sem: _4395_sat]
          _4869 = (_4240 * 1.5f) + 2.5f;
          _4870 = _4869 * _4869;
          _4880 = (max(0.0f, (0.3f - _4394)) * 0.25f) * ((exp2(_4870 * -0.48089835f) * 3.0f) + exp2(_4870 * -1.442695f));
          _4905 = (((1.0f - _4241) * 0.4774648f) * saturate(_4240)) * saturate((pow(_4399, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4394))) * 3.0f));
          _4910 = (_4905 * _4764);
          _4911 = (_4905 * _4765);
          _4912 = (_4905 * _4766);
          _4913 = ((((max((_4848 * _4804), 0.0f) - _4829) * _4238) + _4829) * _4864);
          _4914 = ((((max((_4848 * _4805), 0.0f) - _4830) * _4238) + _4830) * _4864);
          _4915 = ((((max((_4848 * _4806), 0.0f) - _4831) * _4238) + _4831) * _4864);
          _4916 = (((_4764 * _3827) * _4880) + _4757);
          _4917 = (((_4765 * _3828) * _4880) + _4757);
          _4918 = (((_4766 * _3829) * _4880) + _4757);
          __defer_4739_4909 = true;
        } else {
          if (or((_4394 > 0.0f), (_4395 > 0.0f))) {
            _4910 = 0.0f;
            _4911 = 0.0f;
            _4912 = 0.0f;
            _4913 = 0.0f;
            _4914 = 0.0f;
            _4915 = 0.0f;
            _4916 = 0.0f;
            _4917 = 0.0f;
            _4918 = 0.0f;
            __defer_4739_4909 = true;
          } else {
            _5194 = _4400;
            _5195 = _4399;
            _5196 = _4730;
            _5197 = _4731;
            _5198 = _4732;
            _5199 = _4733;
            _5200 = _4734;
            _5201 = _4735;
            _5202 = _4736;
            _5203 = _4737;
            _5204 = _4738;
          }
        }
        if (__defer_4739_4909) {
          if (!_4740) {
            bool __defer_4919_5081 = false;
            if (_4741) {
              _5082 = _4733;
              _5083 = _4734;
              _5084 = _4735;
              _5085 = _4736;
              _5086 = _4737;
              _5087 = _4738;
              __defer_4919_5081 = true;
            } else {
              _4921 = saturate(_4394);  // [sem: _4394_sat]
              _4922 = 1.0f - _4337;
              _4923 = 1.0f - _4402;
              _4924 = _4923 * _4923;
              _4927 = ((_4924 * _4924) * _4923) + _4402;
              _4928 = 1.0f - _4921;
              _4929 = _4928 * _4928;
              _4934 = 1.0f - _4397;
              _4935 = _4934 * _4934;
              _4962 = (_4921 * 0.31830987f) * ((((_4402 * ((((_4922 * 34.5f) + -59.0f) * _4922) + 24.5f)) * exp2(-0.0f - (max(((_4922 * 73.2f) + -21.2f), 8.9f) * sqrt(_4399)))) + _4927) + ((((1.0f - ((_4929 * _4929) * (_4928 * 0.75f))) * (1.0f - ((_4935 * _4935) * (_4934 * 0.75f)))) - _4927) * saturate((_4922 * 2.2f) + -0.5f)));
              _4965 = saturate(1.0f - saturate(_4400));  // [sem: expr_sat]
              _4966 = _4965 * _4965;
              _4968 = (_4966 * _4966) * _4965;
              _4971 = _4968 * saturate(_4334 * 50.0f);
              _4972 = 1.0f - _4968;
              _4976 = (_4972 * _4333) + _4971;
              _4977 = (_4972 * _4334) + _4971;
              _4978 = (_4972 * _4335) + _4971;
              if (!(_4237 == 29)) {
                _4980 = saturate(_4395);  // [sem: _4395_sat]
                _4981 = 1.0f - _4336;
                _4993 = (((_4399 * _4337) - _4399) * _4399) + 1.0f;
                _4997 = (_4337 / ((_4993 * _4993) * 3.1415927f)) * (0.5f / ((((_4397 * _4981) + _4336) * _4395) + (_4397 * ((_4395 * _4981) + _4336))));
                _5008 = (max((_4997 * _4976), 0.0f) * _4980);
                _5009 = (max((_4997 * _4977), 0.0f) * _4980);
                _5010 = (max((_4997 * _4978), 0.0f) * _4980);
              } else {
                _5008 = 0.0f;
                _5009 = 0.0f;
                _5010 = 0.0f;
              }
              bool __defer_5007_5053 = false;
              bool __defer_5007_5048 = false;
              if (_4310) {
                if (_4237 == 65) {
                  _5054 = _5008;
                  _5055 = _5009;
                  _5056 = _5010;
                  __defer_5007_5053 = true;
                } else {
                  _5018 = 1.0f - _4342;
                  _5030 = (((_4399 * _4343) - _4399) * _4399) + 1.0f;
                  _5034 = (_4343 / ((_5030 * _5030) * 3.1415927f)) * (0.5f / ((((_4397 * _5018) + _4342) * _4395) + (_4397 * ((_4395 * _5018) + _4342))));
                  _5041 = saturate(_4395) * 0.39990234f;
                  _5049 = ((max((_5034 * _4976), 0.0f) * _5041) + (_5008 * 0.60009766f));
                  _5050 = ((max((_5034 * _4977), 0.0f) * _5041) + (_5009 * 0.60009766f));
                  _5051 = ((max((_5034 * _4978), 0.0f) * _5041) + (_5010 * 0.60009766f));
                  __defer_5007_5048 = true;
                }
              } else {
                _5049 = _5008;
                _5050 = _5009;
                _5051 = _5010;
                __defer_5007_5048 = true;
              }
              if (__defer_5007_5048) {
                if (_4237 == 65) {
                  _5054 = _5049;
                  _5055 = _5050;
                  _5056 = _5051;
                  __defer_5007_5053 = true;
                } else {
                  _5082 = _5049;
                  _5083 = _5050;
                  _5084 = _5051;
                  _5085 = _4962;
                  _5086 = _4962;
                  _5087 = _4962;
                  __defer_4919_5081 = true;
                }
              }
              if (__defer_5007_5053) {
                _5058 = _exposure2.x;
                _5059 = max(1e-06f, _5058);
                _5068 = ((_4921 * 50.265484f) * (pow(_4397, 16.0f))) / (((_5059 * _5059) * 1e+06f) + 1.0f);
                _5155 = ((((_5068 * _4182) - _4962) * _4236) + _4962);
                _5156 = ((((_5068 * _4183) - _4962) * _4236) + _4962);
                _5157 = ((((_5068 * _4184) - _4962) * _4236) + _4962);
                _5158 = _4400;
                _5159 = _4399;
                _5160 = _5054;
                _5161 = _5055;
                _5162 = _5056;
              }
            }
            if (__defer_4919_5081) {
              if (or(_4275, (_4237 == 54))) {
                _5092 = dot(float3(_1711, _1712, _1713), float3(_4272, _4273, _4274)) * 2.0f;
                _5096 = _1711 - (_5092 * _4272);
                _5097 = _1712 - (_5092 * _4273);
                _5098 = _1713 - (_5092 * _4274);
                _5099 = _4380 - _5096;
                _5100 = _4381 - _5097;
                _5101 = _4382 - _5098;
                _5103 = rsqrt(dot(float3(_5099, _5100, _5101), float3(_5099, _5100, _5101)));  // [sem: invLength]
                _5104 = _5099 * _5103;
                _5105 = _5100 * _5103;
                _5106 = _5101 * _5103;
                _5107 = -0.0f - _5096;
                _5108 = -0.0f - _5097;
                _5109 = -0.0f - _5098;
                _5111 = saturate(dot(float3(_4272, _4273, _4274), float3(_5107, _5108, _5109)));  // [sem: expr_sat]
                _5113 = saturate(dot(float3(_4272, _4273, _4274), float3(_5104, _5105, _5106)));  // [sem: expr_sat]
                _5115 = saturate(_4395);  // [sem: _4395_sat]
                _5126 = 1.0f - ((_5113 * _5113) * 0.9f);
                _5129 = (0.03183099f / (_5126 * _5126)) * (0.5f / ((((_5111 * 0.9f) + 0.1f) * _4395) + (_5111 * ((_4395 * 0.9f) + 0.1f))));
                _5155 = _5085;
                _5156 = _5086;
                _5157 = _5087;
                _5158 = dot(float3(_5107, _5108, _5109), float3(_5104, _5105, _5106));
                _5159 = _5113;
                _5160 = (((float(half(max((_5129 * _4182), 0.0f) * _5115)) - _5082) * 0.875f) + _5082);
                _5161 = (((float(half(max((_5129 * _4183), 0.0f) * _5115)) - _5083) * 0.875f) + _5083);
                _5162 = (((float(half(max((_5129 * _4184), 0.0f) * _5115)) - _5084) * 0.875f) + _5084);
              } else {
                _5155 = _5085;
                _5156 = _5086;
                _5157 = _5087;
                _5158 = _4400;
                _5159 = _4399;
                _5160 = _5082;
                _5161 = _5083;
                _5162 = _5084;
              }
            }
          } else {
            _5155 = _4736;
            _5156 = _4737;
            _5157 = _4738;
            _5158 = _4400;
            _5159 = _4399;
            _5160 = _4733;
            _5161 = _4734;
            _5162 = _4735;
          }
          _5184 = select(_4742, _4913, _5160) * _3827;
          _5185 = select(_4742, _4914, _5161) * _3828;
          _5186 = select(_4742, _4915, _5162) * _3829;
          _5194 = _5158;
          _5195 = _5159;
          _5196 = select(_4742, 0.0f, _4730);
          _5197 = select(_4742, 0.0f, _4731);
          _5198 = select(_4742, 0.0f, _4732);
          _5199 = select(_4742, (_5184 + _4910), _5184);
          _5200 = select(_4742, (_5185 + _4911), _5185);
          _5201 = select(_4742, (_5186 + _4912), _5186);
          _5202 = (select(_4742, _4916, (-0.0f - min(-0.0f, (-0.0f - _5155)))) * _3827);
          _5203 = (select(_4742, _4917, (-0.0f - min(-0.0f, (-0.0f - _5156)))) * _3828);
          _5204 = (select(_4742, _4918, (-0.0f - min(-0.0f, (-0.0f - _5157)))) * _3829);
        }
      } else {
        _5194 = _4400;
        _5195 = _4399;
        _5196 = _4730;
        _5197 = _4731;
        _5198 = _4732;
        _5199 = _4733;
        _5200 = _4734;
        _5201 = _4735;
        _5202 = _4736;
        _5203 = _4737;
        _5204 = _4738;
      }
    }
    if (_4363) {
      _5208 = max(0.0f, (0.3f - _4394)) * 0.23190688f;
      _5216 = ((_5208 * _3827) + _5202);
      _5217 = ((_5208 * _3828) + _5203);
      _5218 = ((_5208 * _3829) + _5204);
    } else {
      _5216 = _5202;
      _5217 = _5203;
      _5218 = _5204;
    }
    if (_4244) {
      _5222 = max(0.0f, (0.3f - _4394)) * 0.23190688f;
      _5230 = ((_5222 * _3827) + _5216);
      _5231 = ((_5222 * _3828) + _5217);
      _5232 = ((_5222 * _3829) + _5218);
    } else {
      _5230 = _5216;
      _5231 = _5217;
      _5232 = _5218;
    }
    _5234 = 1.0f - (_5194 * 0.85f);
    bool __defer_5229_5596 = false;
    bool __defer_5229_5583 = false;
    bool __defer_5229_5569 = false;
    if (_4310) {
      _5238 = max(4.0f, _4368);
      _5239 = _5238 * _5238;
      _5241 = exp2(_5239 * -225.4211f);
      _5246 = exp2(_5239 * -29.807749f);
      _5254 = exp2(_5239 * -7.7149463f);
      _5260 = exp2(_5239 * -2.5444357f);
      _5262 = _5260 * 0.007f;
      _5267 = exp2(_5239 * -0.72497237f);
      _5282 = saturate(dot(float3(_4380, _4381, _4382), float3((-0.0f - _3306), (-0.0f - _3307), (-0.0f - _3308))) + 0.3f) * 0.31830987f;
      _5570 = ((_5282 * ((((((_5246 * 0.1f) + (_5241 * 0.233f)) + (_5254 * 0.118f)) + (_5260 * 0.113f)) + (_5267 * 0.358f)) + (exp2(_5239 * -0.19469568f) * 0.078f))) + _5230);
      _5571 = ((_5282 * (((((_5246 * 0.336f) + (_5241 * 0.455f)) + (_5254 * 0.198f)) + _5262) + (_5267 * 0.004f))) + _5231);
      _5572 = ((_5282 * (((_5246 * 0.344f) + (_5241 * 0.649f)) + _5262)) + _5232);
      __defer_5229_5569 = true;
    } else {
      bool __defer_5289_5550 = false;
      if (_4405) {
        _5292 = dot(float3(_4182, _4183, _4184), float3(0.212671f, 0.71516f, 0.072169f)) * _4181;
        _5295 = _5292 + (_1646 - (_5292 * _1646));
        _5302 = (pow(_3827, 1.2f));
        _5303 = (pow(_3828, 1.2f));
        _5304 = (pow(_3829, 1.2f));
        _5310 = saturate(abs(dot(float3(_4380, _4381, _4382), float3(_1597, _1598, _1599))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5319 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5310, _4192, saturate(sqrt(sqrt(_4182)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5322 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5310, _4192, saturate(sqrt(sqrt(_4183)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5325 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5310, _4192, saturate(sqrt(sqrt(_4184)))), 0.0f);
        _5334 = min(0.99f, _5319.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5335 = min(0.99f, _5322.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5336 = min(0.99f, _5325.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5337 = min(0.99f, _5319.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5338 = min(0.99f, _5322.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5339 = min(0.99f, _5325.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5340 = _5334 * _5334;
        _5341 = _5335 * _5335;
        _5342 = _5336 * _5336;
        _5343 = _5337 * _5337;
        _5344 = _5338 * _5338;
        _5345 = _5339 * _5339;
        _5346 = _5343 * _5337;
        _5347 = _5344 * _5338;
        _5348 = _5345 * _5339;
        _5349 = 1.0f - _5340;
        _5350 = 1.0f - _5341;
        _5351 = 1.0f - _5342;
        _5361 = _5349 * _5349;
        _5362 = _5350 * _5350;
        _5363 = _5351 * _5351;
        _5364 = _5361 * _5349;
        _5365 = _5362 * _5350;
        _5366 = _5363 * _5351;
        _5374 = min(max(_4192, 0.18f), 0.6f);
        _5375 = _5374 * _5374;
        _5376 = _5375 * 0.25f;
        _5377 = _5375 * 4.0f;
        _5379 = (_5335 + _5334) + _5336;
        _5380 = _5334 / _5379;
        _5381 = _5335 / _5379;
        _5382 = _5336 / _5379;
        _5383 = dot(float3(_5375, _5376, _5377), float3(_5380, _5381, _5382));
        _5384 = _5383 * _5383;
        _5388 = (asin(min(max(dot(float3(_1597, _1598, _1599), float3(_1711, _1712, _1713)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1597, _1598, _1599), float3(_4380, _4381, _4382)), -1.0f), 1.0f))) * 0.5f;
        _5389 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5380, _5381, _5382));
        _5399 = _5389 * _5389;
        _5422 = (_5338 + _5337) + _5339;
        _5426 = dot(float3(_5375, _5376, _5377), float3((_5337 / _5422), (_5338 / _5422), (_5339 / _5422)));
        _5430 = sqrt((_5426 * _5426) + (_5384 * 2.0f));
        _5448 = (_5426 * 3.0f) + (_5383 * 2.0f);
        _5455 = (((_5346 + _5337) * ((_5340 * 0.7f) + 1.0f)) * _5430) / ((_5448 * _5346) + _5337);
        _5456 = (((_5347 + _5338) * ((_5341 * 0.7f) + 1.0f)) * _5430) / ((_5448 * _5347) + _5338);
        _5457 = (((_5348 + _5339) * ((_5342 * 0.7f) + 1.0f)) * _5430) / ((_5448 * _5348) + _5339);
        _5461 = _5388 - (((_5399 * (((_5340 * 4.0f) * _5343) + (_5361 * 2.0f))) * (1.0f - ((_5343 * 2.0f) / _5361))) / _5364);
        _5468 = _5388 - (((_5399 * (((_5341 * 4.0f) * _5344) + (_5362 * 2.0f))) * (1.0f - ((_5344 * 2.0f) / _5362))) / _5365);
        _5475 = _5388 - (((_5399 * (((_5342 * 4.0f) * _5345) + (_5363 * 2.0f))) * (1.0f - ((_5345 * 2.0f) / _5363))) / _5366);
        _5483 = (1.0f - _1595) * 2.1f;
        _5504 = (_1595 * 0.31830987f) * saturate(_4394);
        _5551 = _5302;
        _5552 = _5303;
        _5553 = _5304;
        _5554 = (((_5295 * _4383) * _5302) * ((((((_5346 * _5340) / _5364) + ((_5337 * _5340) / _5349)) * _5483) * exp2((((_5461 * _5461) * -0.5f) / ((_5455 * _5455) + _5384)) * 1.442695f)) + _5196));
        _5555 = (((_5295 * _4384) * _5303) * ((((((_5347 * _5341) / _5365) + ((_5338 * _5341) / _5350)) * _5483) * exp2((((_5468 * _5468) * -0.5f) / ((_5456 * _5456) + _5384)) * 1.442695f)) + _5197));
        _5556 = (((_5295 * _4385) * _5304) * ((((((_5348 * _5342) / _5366) + ((_5339 * _5342) / _5351)) * _5483) * exp2((((_5475 * _5475) * -0.5f) / ((_5457 * _5457) + _5384)) * 1.442695f)) + _5198));
        _5557 = (_5504 * _5302);
        _5558 = (_5504 * _5303);
        _5559 = (_5504 * _5304);
        __defer_5289_5550 = true;
      } else {
        if (_4362) {
          if (_4237 == 97) {
            _5597 = ((_5199 * _4383) * _3827);
            _5598 = ((_5200 * _4384) * _3828);
            _5599 = ((_5201 * _4385) * _3829);
            _5600 = (_5230 * _4383);
            _5601 = (_5231 * _4384);
            _5602 = (_5232 * _4385);
            _5603 = _5196;
            _5604 = _5197;
            _5605 = _5198;
            _5606 = _3827;
            _5607 = _3828;
            _5608 = _3829;
            __defer_5229_5596 = true;
          } else {
            if ((uint)((int)(_4237) + (int)(-105)) < (uint)2) {
              _5551 = _3827;
              _5552 = _3828;
              _5553 = _3829;
              _5554 = _5196;
              _5555 = _5197;
              _5556 = _5198;
              _5557 = _5230;
              _5558 = _5231;
              _5559 = _5232;
              __defer_5289_5550 = true;
            } else {
              if (!(_4368 >= 999.9f)) {
                _5535 = ((max(0.002f, _4368) * 0.4f) / ((_4236 * 100.0f) + 0.1f));
              } else {
                _5535 = 1000.0f;
              }
              _5536 = _5535 * _5535;
              _5546 = (((_4236 * 0.25f) * (0.022082746f / (_5234 * _5234))) * max(0.0f, (0.3f - _4394))) * ((exp2(_5536 * -0.48089835f) * 3.0f) + exp2(_5536 * -1.442695f));
              _5570 = (_5546 + _5230);
              _5571 = (_5546 + _5231);
              _5572 = (_5546 + _5232);
              __defer_5229_5569 = true;
            }
          }
        } else {
          _5570 = _5230;
          _5571 = _5231;
          _5572 = _5232;
          __defer_5229_5569 = true;
        }
      }
      if (__defer_5289_5550) {
        _5584 = ((_5199 * _4383) * _5551);
        _5585 = ((_5200 * _4384) * _5552);
        _5586 = ((_5201 * _4385) * _5553);
        _5587 = (_5557 * _4383);
        _5588 = (_5558 * _4384);
        _5589 = (_5559 * _4385);
        _5590 = _5554;
        _5591 = _5555;
        _5592 = _5556;
        _5593 = _5551;
        _5594 = _5552;
        _5595 = _5553;
        __defer_5229_5583 = true;
      }
    }
    if (__defer_5229_5569) {
      _5573 = _5570 * _4383;
      _5574 = _5571 * _4384;
      _5575 = _5572 * _4385;
      _5577 = (_5199 * _4383) * _3827;
      _5579 = (_5200 * _4384) * _3828;
      _5581 = (_5201 * _4385) * _3829;
      bool __branch_chain_5569;
      if (_4237 == 97) {
        _5597 = _5577;
        _5598 = _5579;
        _5599 = _5581;
        _5600 = _5573;
        _5601 = _5574;
        _5602 = _5575;
        _5603 = _5196;
        _5604 = _5197;
        _5605 = _5198;
        _5606 = _3827;
        _5607 = _3828;
        _5608 = _3829;
        __branch_chain_5569 = true;
      } else {
        _5584 = _5577;
        _5585 = _5579;
        _5586 = _5581;
        _5587 = _5573;
        _5588 = _5574;
        _5589 = _5575;
        _5590 = _5196;
        _5591 = _5197;
        _5592 = _5198;
        _5593 = _3827;
        _5594 = _3828;
        _5595 = _3829;
        if (_4345) {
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
          _5607 = _5594;
          _5608 = _5595;
          __branch_chain_5569 = true;
        } else {
          _5738 = _5587;
          _5739 = _5588;
          _5740 = _5589;
          _5741 = _5590;
          _5742 = _5591;
          _5743 = _5592;
          _5744 = _5584;
          _5745 = _5585;
          _5746 = _5586;
          __branch_chain_5569 = false;
        }
      }
      if (__branch_chain_5569) {
        __defer_5229_5596 = true;
      }
    }
    if (__defer_5229_5583) {
      if (_4345) {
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
        _5607 = _5594;
        _5608 = _5595;
        __defer_5229_5596 = true;
      } else {
        _5738 = _5587;
        _5739 = _5588;
        _5740 = _5589;
        _5741 = _5590;
        _5742 = _5591;
        _5743 = _5592;
        _5744 = _5584;
        _5745 = _5585;
        _5746 = _5586;
      }
    }
    if (__defer_5229_5596) {
      if (and((_124 < 1000.0f), (_3814 == 0.0h))) {
        if (!(abs(_3307) > 0.99f)) {
          _5616 = -0.0f - _3308;
          _5618 = rsqrt(dot(float3(_5616, 0.0f, _3306), float3(_5616, 0.0f, _3306)));  // [sem: invLength]
          _5622 = (_5618 * _5616);
          _5623 = (_5618 * _3306);
        } else {
          _5622 = 1.0f;
          _5623 = 0.0f;
        }
        _5625 = -0.0f - (_3307 * _5623);
        _5628 = (_5623 * _3306) - (_5622 * _3308);
        _5629 = _5622 * _3307;
        _5631 = rsqrt(dot(float3(_5625, _5628, _5629), float3(_5625, _5628, _5629)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5639 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5622, 0.0f, _5623), float3(_3969, _3970, _3972)), dot(float3((_5631 * _5625), (_5628 * _5631), (_5631 * _5629)), float3(_3969, _3970, _3972))), 0.0f);
        _5643 = _5639.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5644 = _5639.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5645 = _5639.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5647 = rsqrt(dot(float3(_5643, _5644, _5645), float3(_5643, _5644, _5645)));  // [sem: invLength]
        _5651 = (_5643 * _5647) + _4272;
        _5652 = (_5644 * _5647) + _4273;
        _5653 = (_5645 * _5647) + _4274;
        _5655 = rsqrt(dot(float3(_5651, _5652, _5653), float3(_5651, _5652, _5653)));  // [sem: invLength]
        _5656 = _5651 * _5655;
        _5657 = _5652 * _5655;
        _5658 = _5653 * _5655;
        _5670 = abs(((_105 * 2.0f) * _4253) + -1.0f);
        _5671 = abs(1.0f - ((_106 * 2.0f) * _4254));
        _5674 = saturate(_5670 * _5670);  // [sem: expr_sat]
        _5675 = saturate(_5671 * _5671);  // [sem: expr_sat]
        _5689 = dot(float3((-0.0f - _5656), (-0.0f - _5657), (-0.0f - _5658)), float3(_4380, _4381, _4382));
        _5691 = saturate(dot(float3(_5656, _5657, _5658), float3(_1711, _1712, _1713)));  // [sem: expr_sat]
        _5693 = saturate(1.0f - _5194);  // [sem: expr_sat]
        _5694 = _5693 * _5693;
        _5696 = (_5694 * _5694) * _5693;
        _5712 = 1.0f - ((_5195 * _5195) * 0.9999f);
        _5719 = (max((((3.1830987e-05f / (_5712 * _5712)) * (0.5f / ((((_5691 * 0.9999f) + 0.0001f) * _5689) + (_5691 * ((_5689 * 0.9999f) + 0.0001f))))) * (lerp(_5696, 1.0f, 0.08f))), 0.0f) * saturate(_5689)) + (exp2(log2(saturate(dot(float3(_1711, _1712, _1713), float3(_5656, _5657, _5658)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5724 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5675 * _5675) * (3.0f - (_5675 * 2.0f)))) * (1.0f - ((_5674 * _5674) * (3.0f - (_5674 * 2.0f)))));
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = _5603;
        _5742 = _5604;
        _5743 = _5605;
        _5744 = ((((_5724 * _4383) * _5606) * _5719) + _5597);
        _5745 = ((((_5724 * _4384) * _5607) * _5719) + _5598);
        _5746 = ((((_5724 * _4385) * _5608) * _5719) + _5599);
      } else {
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = _5603;
        _5742 = _5604;
        _5743 = _5605;
        _5744 = _5597;
        _5745 = _5598;
        _5746 = _5599;
      }
    }
    _5753 = _5738 + _3815;
    _5754 = _5739 + _3816;
    _5755 = _5740 + _3817;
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
          float3(_4380, _4381, _4382),
          float3(float(select(_1665, _207, _3861)), float(select(_1665, _208, _3862)), float(select(_1665, _209, _3863))),
          _4394,
          float3(_3827, _3828, _3829),
          float3(_4383, _4384, _4385));
      _5753 += _rndx_ft.x;
      _5754 += _rndx_ft.y;
      _5755 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5757 = _frameNumber.x;
    _5758 = (uint)((uint)(_5757)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5758)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5758)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5753)), (half)(half(_5754)), (half)(half(_5755)), 1.0f);
    }
    _5773 = ((uint)(_4237 & 24) > (uint)23);
    if (_4313) {
      _5790 = saturate(exp2((_4308 * _4308) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5780 = _cavityParams.z;
      _5790 = select((_5780 > 0.0f), select(_189, 0.0f, _1705), 1.0f);  // [sem: expr_sat]
    }
    _5792 = _cavityParams.x;
    _5812 = _lightingParams.x;
    _5814 = _sunDirection.y;
    bool __branch_chain_5789;
    if (_5814 > 0.0f) {
      __branch_chain_5789 = true;
    } else {
      _5818 = _moonDirection.y;
      if (_5814 > _5818) {
        __branch_chain_5789 = true;
      } else {
        __branch_chain_5789 = false;
      }
    }
    if (__branch_chain_5789) {
      _5821 = _sunDirection.x;
      _5822 = _sunDirection.z;
      _5827 = _5821;
      _5828 = _5814;
      _5829 = _5822;
    } else {
      _5824 = _moonDirection.x;
      _5825 = _moonDirection.z;
      _5827 = _5824;
      _5828 = _5818;
      _5829 = _5825;
    }
    if (and((_1103 > 0.0f), (_4237 == 55))) {
      _5835 = saturate(dot(float3(_4220, _4221, _4222), float3(_1711, _1712, _1713)));  // [sem: expr_sat]
      _5838 = 1.0f - saturate(dot(float3(_3306, _3307, _3308), float3(_1711, _1712, _1713)));
      _5839 = _5838 * _5838;
      _5843 = (1.0f - ((_5839 * _5839) * _5838)) * 0.96f;
      _5850 = sqrt(((_5835 * _5835) * 0.354308f) + 0.645692f) * ((_1104 * 0.9071999f) + 0.898f);
      _5851 = _5850 * 2.2256844f;
      _5852 = _5850 * 1.9968051f;
      _5853 = _5850 * 1.805706f;
      _5854 = _5850 * 1.6498927f;
      _5871 = 8.570963f / _5850;
      _5872 = _5871 * 0.4493f;
      _5873 = _5871 * 0.5008f;
      _5874 = _5871 * 0.5538f;
      _5875 = _5871 * 0.6061f;
      _5876 = _5872 * abs(_5851 - floor(_5851 + 0.5f));
      _5877 = _5873 * abs(_5852 - floor(_5852 + 0.5f));
      _5878 = _5874 * abs(_5853 - floor(_5853 + 0.5f));
      _5879 = _5875 * abs(_5854 - floor(_5854 + 0.5f));
      _5880 = _5872 - _5876;
      _5881 = _5873 - _5877;
      _5882 = _5874 - _5878;
      _5883 = _5875 - _5879;
      _5908 = exp2((_5880 * _5880) * -1.442695f) + exp2((_5876 * _5876) * -1.442695f);
      _5909 = exp2((_5881 * _5881) * -1.442695f) + exp2((_5877 * _5877) * -1.442695f);
      _5910 = exp2((_5882 * _5882) * -1.442695f) + exp2((_5878 * _5878) * -1.442695f);
      _5911 = exp2((_5883 * _5883) * -1.442695f) + exp2((_5879 * _5879) * -1.442695f);
      _5924 = _5843 * _1103;
      _5925 = saturate((dot(float4(_5908, _5909, _5910, _5911), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5924;
      _5926 = saturate((dot(float4(_5908, _5909, _5910, _5911), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5924;
      _5927 = saturate((dot(float4(_5908, _5909, _5910, _5911), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5924;
      _5928 = _5827 - _1080;
      _5929 = _5828 - _1081;
      _5930 = _5829 - _1082;
      _5932 = rsqrt(dot(float3(_5928, _5929, _5930), float3(_5928, _5929, _5930)));  // [sem: invLength]
      _5937 = saturate(dot(float3(_4220, _4221, _4222), float3((_5932 * _5928), (_5932 * _5929), (_5932 * _5930))));  // [sem: expr_sat]
      _5939 = saturate(dot(float3(_4220, _4221, _4222), float3(_5827, _5828, _5829)));  // [sem: expr_sat]
      _5942 = 1.0f - ((_5937 * _5937) * 0.9919f);
      _5945 = (_5835 * 2.0f) * _5939;
      _5956 = 1.0f - saturate(dot(float3(_3306, _3307, _3308), float3(_5827, _5828, _5829)));
      _5957 = _5956 * _5956;
      _5963 = ((_5812 * 0.96f) * (((0.0012891551f / max(((((_5939 + _5835) - _5945) * 0.09f) + _5945), 1e-05f)) * _5939) / (_5942 * _5942))) * (1.0f - ((_5957 * _5957) * _5956));
      _5974 = saturate(0.9875406f - ((1.0f - _5835) * 0.00161676f)) * _5843;
      _5994 = ((1.0f - _5925) * _5753);
      _5995 = ((1.0f - _5926) * _5754);
      _5996 = ((1.0f - _5927) * _5755);
      _5997 = (((((_4175 * _3827) * _5963) + (_5974 * (max(_3532, 0.0f) / max(((_3523 * _2553) + _3524), 0.001f)))) * _5925) + _3532);
      _5998 = (((((_4176 * _3828) * _5963) + (_5974 * (max(_3534, 0.0f) / max(((_3523 * _2554) + _3524), 0.001f)))) * _5926) + _3534);
      _5999 = (((((_4177 * _3829) * _5963) + (_5974 * (max(_3536, 0.0f) / max(((_3523 * _2555) + _3524), 0.001f)))) * _5927) + _3536);
    } else {
      _5994 = _5753;
      _5995 = _5754;
      _5996 = _5755;
      _5997 = _3532;
      _5998 = _3534;
      _5999 = _3536;
    }
    _6001 = _underwaterLightExtinction;
    if (!(_6001 == 0.0f)) {
      _6005 = _atmosphereSeaBaseline;
      _6007 = _viewPos.y;
      _6008 = _underwaterExtinctionStartDepth;
      _6011 = _underwaterExtinctionEndDepth;
      _6016 = saturate(((_6005 - _6008) - _6007) / (_6011 - _6008));  // [sem: expr_sat]
    } else {
      _6016 = 0.0f;  // [sem: expr_sat]
    }
    _6018 = _underwatertExtinctionScale.x;
    _6023 = _exposure0.x;
    _6025 = _inverseExposureBoostMax;
    _6029 = exp2(((-0.0f - ((_6001 * _6016) * _6018)) / min(_6025, max(1.0f, _6023))) * 1.442695f);
    _6042 = select(_4310, 1.0f, (select((_5792 == 0.0f), 1.0f, _5790) * select(and(_188, _5773), (1.0f - _1705), 1.0f)));
    _6046 = min(60000.0f, ((_5997 - min(0.0f, (-0.0f - (_5744 * _6029)))) * _6042));
    _6047 = min(60000.0f, ((_5998 - min(0.0f, (-0.0f - (_5745 * _6029)))) * _6042));
    _6048 = min(60000.0f, ((_5999 - min(0.0f, (-0.0f - (_5746 * _6029)))) * _6042));
    _6050 = _renderParams.x;
    _6051 = 1.0f - _6050;
    _6058 = half((_6050 * _4182) + _6051);
    _6059 = half((_6050 * _4183) + _6051);
    _6060 = half((_6050 * _4184) + _6051);
    _6061 = _4237 & -5;
    if (!or(((uint)((int)(_4237) + (int)(-53)) < (uint)2), (_6061 == 33))) {
      if (_6061 == 51) {
        _6077 = _3814;
        _6078 = saturate(((float(_6058) + float(_6059)) + float(_6060)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6077 = _3814;
        _6078 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6077 = 0.0h;
      _6078 = 1.0f;  // [sem: expr_sat]
    }
    _6079 = float(_6077);
    _6080 = float(_6058);
    _6081 = float(_6059);
    _6082 = float(_6060);
    _6088 = (0.7f / min(max(max(max(_6080, _6081), _6082), 0.01f), 0.7f)) * _6078;
    _6095 = ((_6088 * _6080) + -0.04f) * _6079;
    _6096 = ((_6088 * _6081) + -0.04f) * _6079;
    _6097 = ((_6088 * _6082) + -0.04f) * _6079;
    _6098 = _6095 + 0.04f;
    _6099 = _6096 + 0.04f;
    _6100 = _6097 + 0.04f;
    if (or(_4339, or(_4404, or(_4403, or((_4237 == 33), (_4237 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _6112 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1719), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _6116 = _6112.x;
      _6117 = _6112.y;
    } else {
      _6116 = _3523;
      _6117 = _3524;
    }
    _6121 = (_6116 * _6098) + _6117;
    _6122 = (_6116 * _6099) + _6117;
    _6123 = (_6116 * _6100) + _6117;
    _6125 = (1.0f - _6116) - _6117;
    _6132 = ((0.96f - _6095) * 0.04761905f) + _6098;
    _6133 = ((0.96f - _6096) * 0.04761905f) + _6099;
    _6134 = ((0.96f - _6097) * 0.04761905f) + _6100;
    _6151 = saturate(1.0f - _3809);  // [sem: expr_sat]
    _6152 = (((_6121 * _6132) / (1.0f - (_6125 * _6132))) * _6125) * _6151;
    _6153 = (((_6122 * _6133) / (1.0f - (_6125 * _6133))) * _6125) * _6151;
    _6154 = (((_6123 * _6134) / (1.0f - (_6125 * _6134))) * _6125) * _6151;
    _6165 = float(1.0h - _6077);
    _6175 = half(((_6165 * _6080) * saturate((1.0f - _6121) - _6152)) + _6152);
    _6176 = half(((_6165 * _6081) * saturate((1.0f - _6122) - _6153)) + _6153);
    _6177 = half(((_6165 * _6082) * saturate((1.0f - _6123) - _6154)) + _6154);
    _6178 = (_4237 == 65);
    if (_6178) {
      _6186 = _exposure2.x;
      _6187 = max(1e-06f, _6186);
      _6195 = (exp2(log2(saturate(dot(float3(_4220, _4221, _4222), float3(_1711, _1712, _1713)))) * 16.0f) * 50.265484f) / (((_6187 * _6187) * 1e+06f) + 1.0f);
      _6212 = (((((float(_6175) * _5994) * _6195) - _5994) * _1669) + _5994);
      _6213 = (((((float(_6176) * _5995) * _6195) - _5995) * _1669) + _5995);
      _6214 = (((((float(_6177) * _5996) * _6195) - _5996) * _1669) + _5996);
    } else {
      _6212 = _5994;
      _6213 = _5995;
      _6214 = _5996;
    }
    _6216 = _renderParams2.x;
    if (and(_4310, (_6216 == 0.0f))) {
      _6230 = true;
      _6231 = (half)(exp2((half)((half)(log2(_6175)) * 0.5h)));
      _6232 = (half)(exp2((half)((half)(log2(_6176)) * 0.5h)));
      _6233 = (half)(exp2((half)((half)(log2(_6177)) * 0.5h)));
    } else {
      _6230 = false;
      _6231 = _6175;
      _6232 = _6176;
      _6233 = _6177;
    }
    _6234 = float(_6231);
    _6235 = float(_6232);
    _6236 = float(_6233);
    _6240 = (min(65535.0f, _5741) + _3818) + (_6234 * _6212);
    _6241 = (min(65535.0f, _5742) + _3819) + (_6235 * _6213);
    _6242 = (min(65535.0f, _5743) + _3820) + (_6236 * _6214);
    _6271 = exp2((saturate(_1105) * 20.0f) + -8.0f) + -0.00390625f;
    _6272 = _6271 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6273 = _6271 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6274 = _6271 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6287 = ((_6272 * 0.61312f) + (_6273 * 0.33951f)) + (_6274 * 0.04737f);
    _6288 = ((_6272 * 0.0702f) + (_6273 * 0.91636f)) + (_6274 * 0.01345f);
    _6289 = ((_6272 * 0.02062f) + (_6273 * 0.10958f)) + (_6274 * 0.8698f);
    if (_1034) {
      _6295 = (_6287 + _6240);
      _6296 = (_6288 + _6241);
      _6297 = (_6289 + _6242);
    } else {
      _6295 = _6240;
      _6296 = _6241;
      _6297 = _6242;
    }
    _6307 = (_6295 * select(_6230, _6234, 1.0f)) + (_6079 * _6046);
    _6308 = (_6296 * select(_6230, _6235, 1.0f)) + (_6079 * _6047);
    _6309 = (_6297 * select(_6230, _6236, 1.0f)) + (_6079 * _6048);
    if (!_145) {
      _6311 = QuadReadLaneAt(_6307, 0);
      _6312 = QuadReadLaneAt(_6308, 0);
      _6313 = QuadReadLaneAt(_6309, 0);
      _6314 = QuadReadLaneAt(_6307, 1);
      _6315 = QuadReadLaneAt(_6308, 1);
      _6316 = QuadReadLaneAt(_6309, 1);
      _6320 = QuadReadLaneAt(_6307, 2);
      _6321 = QuadReadLaneAt(_6308, 2);
      _6322 = QuadReadLaneAt(_6309, 2);
      _6326 = QuadReadLaneAt(_6307, 3);
      _6327 = QuadReadLaneAt(_6308, 3);
      _6328 = QuadReadLaneAt(_6309, 3);
      _6336 = ((((_6314 + _6311) + _6320) + _6326) * 0.25f);
      _6337 = ((((_6315 + _6312) + _6321) + _6327) * 0.25f);
      _6338 = ((((_6316 + _6313) + _6322) + _6328) * 0.25f);
    } else {
      _6336 = _6307;
      _6337 = _6308;
      _6338 = _6309;
    }
    _6341 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6341) {
      _6343 = dot(float3(_6336, _6337, _6338), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6336), min(60000.0f, _6337), min(60000.0f, _6338), min(60000.0f, select((_2305 != 0), (-0.0f - _6343), _6343)));
    }
    if (!_145) {
      _6356 = QuadReadLaneAt(_6046, 0);
      _6357 = QuadReadLaneAt(_6047, 0);
      _6358 = QuadReadLaneAt(_6048, 0);
      _6359 = QuadReadLaneAt(_6046, 1);
      _6360 = QuadReadLaneAt(_6047, 1);
      _6361 = QuadReadLaneAt(_6048, 1);
      _6365 = QuadReadLaneAt(_6046, 2);
      _6366 = QuadReadLaneAt(_6047, 2);
      _6367 = QuadReadLaneAt(_6048, 2);
      _6371 = QuadReadLaneAt(_6046, 3);
      _6372 = QuadReadLaneAt(_6047, 3);
      _6373 = QuadReadLaneAt(_6048, 3);
      _6381 = ((((_6359 + _6356) + _6365) + _6371) * 0.25f);
      _6382 = ((((_6360 + _6357) + _6366) + _6372) * 0.25f);
      _6383 = ((((_6361 + _6358) + _6367) + _6373) * 0.25f);
    } else {
      _6381 = _6046;
      _6382 = _6047;
      _6383 = _6048;
    }
    _6398 = _isPhotosensitiveMode_isAllolwBlood;
    _6403 = _exposure0.y;
    _6406 = (min(_6403, 20.0f) * 0.04f) * select(((_6398 & 2) != 0), 0.02f, 1.0f);
    _6407 = _6406 * 0.25f;
    _6414 = max(min(60000.0f, (_6407 * (pow(_6381, 1.25f)))), 1e-05f);
    _6415 = max(min(60000.0f, (_6407 * (pow(_6382, 1.25f)))), 1e-05f);
    _6416 = max(min(60000.0f, (_6407 * (pow(_6383, 1.25f)))), 1e-05f);
    _6422 = (max(max(_6414, _6415), _6416) + min(min(_6414, _6415), _6416)) * 0.5f;
    _6426 = min(_6422, 100.0f);
    _6430 = (float)((int)(_102));
    _6431 = (float)((int)(_104));
    _6435 = _bufferSizeAndInvSize.z;
    _6436 = _bufferSizeAndInvSize.w;
    _6438 = _glareSourceSpecularSize.x;
    _6439 = _glareSourceSpecularSize.y;
    _6440 = (float)((uint)((uint)(_6438)));
    _6441 = (float)((uint)((uint)(_6439)));
    _6442 = _6440 * _6435;
    _6444 = _6441 * _6436;
    _6448 = (int)(floor(_6442 * (_6430 + 1.0f)));
    _6449 = (int)(floor(_6444 * (_6431 + 1.0f)));
    if (_6341) {
      [branch]
      if (and((_6449 != ((int)(floor(_6444 * (_6431 + -1.0f))))), (_6448 != ((int)(floor(_6442 * (_6430 + -1.0f))))))) {
        _6469 = ((((float)((int)(_6448))) + 0.5f) / _6440) + _1795;
        _6470 = ((((float)((int)(_6449))) + 0.5f) / _6441) - _1796;
        _6472 = _glareSourceSpecularHistoryWeight;
        _6482 = select(or(or((_6469 < 0.0f), (_6469 > 1.0f)), or((_6470 < 0.0f), (_6470 > 1.0f))), 1.0f, saturate(max(_6472, max(_2509, saturate(1.0f - (saturate(_2339) * 2.0f))))));
        _6484 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6448, _6449, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6494 = max(min(60000.0f, (_6484.x * _6406)), 1e-05f);
        _6495 = max(min(60000.0f, (_6484.y * _6406)), 1e-05f);
        _6496 = max(min(60000.0f, (_6484.z * _6406)), 1e-05f);
        _6502 = (max(max(_6494, _6495), _6496) + min(min(_6494, _6495), _6496)) * 0.5f;
        _6506 = min(_6502, 100.0f);
        _6513 = min(60000.0f, ((_6506 * (_6494 / _6502)) + (_6426 * (_6414 / _6422))));
        _6514 = min(60000.0f, ((_6506 * (_6495 / _6502)) + (_6426 * (_6415 / _6422))));
        _6515 = min(60000.0f, ((_6506 * (_6496 / _6502)) + (_6426 * (_6416 / _6422))));
        [branch]
        if (_6482 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6520 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6469, _6470), 0.0f);
          _6527 = min(0.0f, (-0.0f - _6520.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6528 = min(0.0f, (-0.0f - _6520.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6529 = min(0.0f, (-0.0f - _6520.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6540 = (((_6527 + _6513) * _6482) - _6527);
          _6541 = (((_6528 + _6514) * _6482) - _6528);
          _6542 = (((_6529 + _6515) * _6482) - _6529);
        } else {
          _6540 = _6513;
          _6541 = _6514;
          _6542 = _6515;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6448, _6449)] = float3(_6540, _6541, _6542);
      }
    }
    if (_5773) {
      _6554 = and((_6077 == 0.0h), and(and((_6231 < 0.010002136h), (_6232 < 0.010002136h)), (_6233 < 0.010002136h)));
    } else {
      _6554 = false;
    }
    _6555 = (_4237 == 96);
    if (or(or(_5773, or(_6555, _4310)), and((_124 <= 10.0f), _4339))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6046)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6047)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6048)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3276)))))));
      _6580 = _enableSpecularBlur;
      bool __defer_6561_6585 = false;
      if (or(_4310, (_6580 != 0))) {
        if (!_6178) {
          __defer_6561_6585 = true;
        } else {
          _6594 = _6295;
          _6595 = _6296;
          _6596 = _6297;
        }
      } else {
        if (_6555) {
          __defer_6561_6585 = true;
        } else {
          _6594 = _6295;
          _6595 = _6296;
          _6596 = _6297;
        }
      }
      if (__defer_6561_6585) {
        _6594 = (_6295 + _6046);
        _6595 = (_6296 + _6047);
        _6596 = (_6297 + _6048);
      }
    } else {
      _6594 = (_6295 + _6046);
      _6595 = (_6296 + _6047);
      _6596 = (_6297 + _6048);
    }
    if (and(_1034, ((uint)((int)(_4237) + (int)(-51)) > (uint)16))) {
      _6601 = dot(float3(_6287, _6288, _6289), float3(0.212671f, 0.71516f, 0.072169f));
      _6605 = max((max(_6601, 1.0f) / max(_6601, 0.1f)), 0.0f);
      _6616 = ((_6594 - _6287) + (_6605 * _6287));
      _6617 = ((_6595 - _6288) + (_6605 * _6288));
      _6618 = ((_6596 - _6289) + (_6605 * _6289));
    } else {
      _6616 = _6594;
      _6617 = _6595;
      _6618 = _6596;
    }
    _6619 = min(60000.0f, _6616);
    _6620 = min(60000.0f, _6617);
    _6621 = min(60000.0f, _6618);
    if (!_129) {
      [branch]
      if (_6554) {
        _6626 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6627 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6628 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6633 = (_6626 + _6619);
        _6634 = (_6627 + _6620);
        _6635 = (_6628 + _6621);
      } else {
        _6633 = _6619;
        _6634 = _6620;
        _6635 = _6621;
      }
      _6637 = _renderParams.y;
      if (!(_6637 == 0.0f)) {
        _6641 = _exposure3.w;
        _6644 = dot(float3(_6633, _6634, _6635), float3(0.212671f, 0.71516f, 0.072169f));
        _6645 = min((max(0.01f, _6641) * 4096.0f), _6644);
        _6649 = max(1e-09f, _6644);
        _6654 = ((_6645 * _6633) / _6649);
        _6655 = ((_6645 * _6634) / _6649);
        _6656 = ((_6645 * _6635) / _6649);
      } else {
        _6654 = _6633;
        _6655 = _6634;
        _6656 = _6635;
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
        _6654 *= _rndx_ao;
        _6655 *= _rndx_ao;
        _6656 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6654, _6655, _6656, 1.0f);
    }
  }
}
