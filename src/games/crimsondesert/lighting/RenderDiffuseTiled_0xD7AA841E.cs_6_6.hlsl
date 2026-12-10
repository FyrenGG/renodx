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

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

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
  int _70;
  int _71;
  int4 _79;
  int _80;
  int _81;
  int _82;
  int _83;
  int _89;
  int _93;
  uint _99;
  uint _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _107;
  float _108;
  float _109;
  float _110;
  float _112;
  uint2 _115;
  int _117;
  float _119;
  float _120;
  float _121;
  bool _126;
  float _127;
  float _128;
  bool _129;
  float _130;
  bool _131;
  float _132;
  bool _133;
  float _134;
  bool _135;
  half _276;
  half _277;
  half _278;
  half _279;
  half _280;
  int _467;
  half _509;
  half _510;
  half _511;
  half _512;
  half _520;
  half _521;
  half _522;
  half _523;
  int _524;
  int _525;
  float _526;
  float _527;
  bool _638;
  bool _639;
  float _869;
  float _870;
  float _1099;
  float _1100;
  float _1101;
  float _1102;
  float _1136;
  float _1137;
  float _1138;
  float _1139;
  int _1145;
  half _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1150;
  float _1178;
  half _1179;
  float _1188;
  float _1207;
  float _1208;
  float _1215;
  half _1216;
  float _1217;
  float _1218;
  float _1219;
  float _1221;
  half _1222;
  float _1223;
  float _1224;
  float _1225;
  half _1237;
  float _1259;
  float _1578;
  float _1592;
  half _1593;
  float _1594;
  float _1595;
  float _1596;
  int _1597;
  float _1598;
  float _1599;
  float _1600;
  bool _1655;
  bool _1656;
  bool _1659;
  bool _1660;
  bool _1661;
  float _1679;
  float _1690;
  float _1691;
  half _1701;
  half _1702;
  half _1703;
  half _1704;
  half _1705;
  float _1706;
  float _1707;
  float _1719;
  bool _1742;
  float _1751;
  float _1792;
  float _1793;
  float _1881;
  float _1959;
  float _2138;
  float _2139;
  float _2140;
  float _2141;
  int _2142;
  float _2305;
  int _2306;
  float _2363;
  float _2375;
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
  bool _2575;
  half _2618;
  int _2619;
  float _2620;
  float _2621;
  float _2622;
  float _2640;
  float _2744;
  float _2763;
  float _2767;
  float _2791;
  float _2897;
  bool _2898;
  float _2899;
  float _2916;
  float _2925;
  float _2942;
  float _3056;
  int _3057;
  int _3058;
  float _3059;
  float _3060;
  float _3061;
  float _3062;
  float _3224;
  float _3225;
  float _3226;
  float _3227;
  float _3308;
  float _3321;
  float _3322;
  float _3323;
  float _3377;
  float _3378;
  float _3442;
  float _3443;
  float _3444;
  float _3513;
  float _3514;
  float _3515;
  float _3530;
  float _3531;
  float _3532;
  float _3533;
  float _3534;
  bool _3596;
  bool _3597;
  float _3635;
  float _3636;
  float _3637;
  float _3638;
  float _3704;
  float _3707;
  float _3708;
  float _3709;
  float _3710;
  float _3745;
  float _3746;
  float _3747;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  float _3794;
  float _3795;
  float _3796;
  float _3797;
  float _3798;
  half _3805;
  half _3806;
  half _3807;
  half _3808;
  half _3809;
  float _3810;
  float _3816;
  half _3817;
  half _3818;
  half _3819;
  half _3820;
  half _3821;
  float _3822;
  float _3823;
  float _3824;
  float _3825;
  float _3826;
  float _3827;
  half _3868;
  half _3869;
  half _3870;
  float _3885;
  float _3886;
  float _3887;
  float _3911;
  float _3945;
  float _3969;
  float _4034;
  float _4132;
  float _4133;
  float _4134;
  bool _4194;
  bool _4214;
  bool _4216;
  bool _4217;
  float _4240;
  int _4241;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  float _4292;
  float _4293;
  float _4330;
  float _4337;
  float _4338;
  float _4339;
  bool _4365;
  bool _4368;
  bool _4369;
  float _4386;
  float _4387;
  float _4388;
  float _4429;
  float _4571;
  float _4737;
  float _4738;
  float _4739;
  float _4740;
  float _4741;
  float _4742;
  float _4743;
  float _4744;
  float _4745;
  float _4917;
  float _4918;
  float _4919;
  float _4920;
  float _4921;
  float _4922;
  float _4923;
  float _4924;
  float _4925;
  float _5015;
  float _5016;
  float _5017;
  float _5056;
  float _5057;
  float _5058;
  float _5061;
  float _5062;
  float _5063;
  float _5089;
  float _5090;
  float _5091;
  float _5092;
  float _5093;
  float _5094;
  float _5162;
  float _5163;
  float _5164;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5201;
  float _5202;
  float _5203;
  float _5204;
  float _5205;
  float _5206;
  float _5207;
  float _5208;
  float _5209;
  float _5210;
  float _5211;
  float _5223;
  float _5224;
  float _5225;
  float _5237;
  float _5238;
  float _5239;
  float _5542;
  float _5558;
  float _5559;
  float _5560;
  float _5561;
  float _5562;
  float _5563;
  float _5564;
  float _5565;
  float _5566;
  float _5577;
  float _5578;
  float _5579;
  float _5591;
  float _5592;
  float _5593;
  float _5594;
  float _5595;
  float _5596;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5601;
  float _5602;
  float _5604;
  float _5605;
  float _5606;
  float _5607;
  float _5608;
  float _5609;
  float _5610;
  float _5611;
  float _5612;
  float _5613;
  float _5614;
  float _5615;
  float _5629;
  float _5630;
  float _5745;
  float _5746;
  float _5747;
  float _5748;
  float _5749;
  float _5750;
  float _5751;
  float _5752;
  float _5753;
  float _5797;
  float _5819;
  half _5880;
  float _5881;
  float _5919;
  float _5920;
  float _6015;
  float _6016;
  float _6017;
  bool _6033;
  half _6034;
  half _6035;
  half _6036;
  float _6098;
  float _6099;
  float _6100;
  float _6139;
  float _6140;
  float _6141;
  bool _6167;
  float _6209;
  float _6210;
  float _6211;
  float _6231;
  float _6232;
  float _6233;
  float _6248;
  float _6249;
  float _6250;
  float _6269;
  float _6270;
  float _6271;
  uint4 _144;
  float4 _150;
  half _159;
  half _163;
  half _168;
  half _172;
  half _177;
  half _181;
  uint _184;
  bool _185;
  bool _186;
  float _196;
  float _197;
  float _198;
  float _200;
  half _204;
  half _205;
  half _206;
  int _207;
  half _221;
  half _222;
  float _227;
  float _228;
  float _232;
  float _234;
  float _241;
  float _242;
  float _243;
  float _245;
  float _248;
  float _249;
  float _250;
  float _251;
  float _258;
  float _259;
  float _260;
  half _282;
  half _283;
  half _284;
  half _285;
  half _289;
  half _290;
  half _291;
  half _307;
  half _308;
  half _309;
  bool _314;
  half _316;
  int _319;
  float _322;
  uint _334;
  uint _342;
  uint _350;
  uint _358;
  uint _366;
  uint _374;
  uint _382;
  uint _390;
  uint _398;
  uint _406;
  uint _414;
  uint _422;
  uint _430;
  uint _438;
  uint _446;
  uint _454;
  float _478;
  int _496;
  int _497;
  float _502;
  float _503;
  int4 _530;
  int _535;
  int _539;
  int _543;
  int _547;
  float _552;
  float _557;
  float _558;
  float _559;
  float _560;
  float _573;
  float _574;
  float _579;
  float _580;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  int _587;
  int _588;
  int _589;
  int _590;
  float _641;
  float _646;
  float _648;
  bool _675;
  int4 _704;
  float _723;
  float _724;
  float _725;
  float _727;
  float _731;
  float _732;
  float _733;
  float _749;
  float _750;
  float _751;
  float _753;
  float _772;
  float _773;
  float _774;
  float _776;
  float _795;
  float _796;
  float _797;
  float _799;
  bool _804;
  float _805;
  float _818;
  float _819;
  float _820;
  float _821;
  float _826;
  float _829;
  float _832;
  float _835;
  float _838;
  int _858;
  float _871;
  float _872;
  float _873;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  bool _887;
  float _904;
  float _905;
  float _906;
  float _907;
  float _908;
  float _909;
  float _914;
  float _915;
  float _916;
  float _917;
  float _921;
  float _930;
  float _931;
  float _932;
  float _933;
  half4 _935;
  uint _945;
  half4 _946;
  uint _959;
  half4 _960;
  half4 _973;
  float4 _987;
  float4 _994;
  float4 _1004;
  float4 _1014;
  bool _1031;
  float _1033;
  float _1035;
  float _1037;
  float _1038;
  float _1039;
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
  float _1071;
  float _1072;
  float _1073;
  float _1074;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  bool _1080;
  bool _1082;
  bool _1086;
  float4 _1093;
  uint _1121;
  int _1123;
  float4 _1130;
  float _1131;
  float _1132;
  float _1141;
  bool _1152;
  bool _1153;
  bool _1154;
  int _1157;
  float _1160;
  float _1163;
  float _1191;
  float _1192;
  float _1194;
  float _1195;
  float _1196;
  float _1210;
  float _1227;
  float _1231;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1246;
  int _1250;
  int _1254;
  float _1260;
  float _1264;
  float _1265;
  float _1266;
  float _1267;
  float _1271;
  float _1277;
  float _1279;
  float _1281;
  float _1283;
  float _1284;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1293;
  float _1294;
  float _1305;
  float _1310;
  float _1311;
  float _1315;
  float _1316;
  float _1320;
  float _1332;
  float _1336;
  float _1358;
  float _1368;
  float _1369;
  float _1370;
  float _1379;
  float2 _1388;
  float2 _1391;
  float2 _1394;
  float _1399;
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
  float _1426;
  float _1427;
  float _1428;
  float _1429;
  float _1430;
  float _1431;
  float _1439;
  float _1440;
  float _1441;
  float _1442;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1461;
  float _1484;
  float _1488;
  float _1492;
  float _1510;
  float _1517;
  float _1518;
  float _1519;
  float _1528;
  float _1535;
  float _1542;
  float _1570;
  float _1571;
  float _1572;
  float _1573;
  float _1607;
  float _1608;
  float _1609;
  half2 _1611;
  half2 _1618;
  half2 _1627;
  half2 _1636;
  float _1643;
  bool _1647;
  bool _1652;
  bool _1666;
  bool _1667;
  float _1670;
  bool _1672;
  bool _1674;
  uint _1681;
  half _1692;
  bool _1696;
  int _1708;
  bool _1709;
  bool _1710;
  bool _1711;
  float _1712;
  float _1713;
  float _1714;
  float _1715;
  float _1720;
  int _1721;
  bool _1722;
  float _1753;
  float _1754;
  float _1755;
  float _1757;
  float _1758;
  float _1759;
  float _1761;
  float _1762;
  float _1763;
  float _1765;
  float _1766;
  float _1767;
  float _1779;
  float2 _1786;
  float _1795;
  float _1798;
  float _1799;
  float _1807;
  float _1809;
  float _1810;
  float _1813;
  float _1814;
  int _1817;
  int _1818;
  float _1819;
  float _1820;
  float _1823;
  float _1824;
  float _1825;
  float _1826;
  int4 _1828;
  int _1851;
  float _1872;
  float _1873;
  float _1874;
  float _1876;
  float _1877;
  float _1878;
  float _1887;
  float _1888;
  float _1889;
  float _1890;
  float _1891;
  float _1892;
  float _1896;
  float _1913;
  float _1914;
  float _1917;
  bool _1932;
  float _1934;
  float _1936;
  bool _1940;
  float _1943;
  float _1944;
  float _1945;
  float _1965;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _1976;
  float _1977;
  float _1979;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  int _1997;
  int _1998;
  int _1999;
  int _2000;
  bool _2022;
  int _2024;
  bool _2026;
  int _2028;
  bool _2030;
  int _2032;
  bool _2034;
  bool _2047;
  bool _2049;
  bool _2058;
  bool _2080;
  int4 _2144;
  float _2163;
  float _2164;
  float _2165;
  float _2167;
  float _2172;
  float _2187;
  float _2188;
  float _2189;
  float _2191;
  float _2196;
  float _2211;
  float _2212;
  float _2213;
  float _2215;
  float _2220;
  float _2235;
  float _2236;
  float _2237;
  float _2239;
  float _2244;
  float _2247;
  float _2264;
  float _2265;
  float _2266;
  float _2267;
  float _2272;
  float _2274;
  float _2276;
  float _2278;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  int _2286;
  int _2287;
  int _2295;
  int _2297;
  float _2308;
  float _2310;
  float _2313;
  float _2316;
  uint _2317;
  half4 _2319;
  uint _2324;
  half4 _2325;
  half4 _2330;
  half4 _2335;
  float _2340;
  float _2349;
  float _2354;
  float _2365;
  float _2367;
  float _2370;
  bool _2371;
  bool _2376;
  float _2377;
  float4 _2380;
  float _2385;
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
  bool _2567;
  bool _2577;
  half _2580;
  uint _2603;
  int _2605;
  float4 _2612;
  float _2613;
  float _2614;
  float _2623;
  float _2624;
  float _2628;
  float _2631;
  float _2643;
  float _2644;
  float _2646;
  float _2647;
  float _2648;
  float _2650;
  float _2651;
  float _2652;
  float _2654;
  float _2655;
  float _2656;
  float _2658;
  float _2659;
  float _2660;
  float _2662;
  float _2666;
  float _2670;
  float _2672;
  float _2680;
  float _2681;
  float _2682;
  float _2683;
  float _2684;
  float _2685;
  float _2686;
  float _2693;
  int _2695;
  bool _2698;
  float _2700;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2706;
  float _2709;
  float _2735;
  float _2746;
  float _2752;
  float _2769;
  float _2773;
  float _2777;
  float _2792;
  float _2793;
  float _2806;
  float _2807;
  float _2808;
  float _2809;
  float _2826;
  float _2827;
  float _2828;
  float _2829;
  float _2849;
  float _2865;
  float _2867;
  float _2883;
  float _2900;
  float _2901;
  bool _2903;
  float _2921;
  float _2935;
  float _2943;
  int _2944;
  bool _2945;
  float _2952;
  float _2953;
  float _2956;
  float _2957;
  int _2960;
  int _2961;
  float _2962;
  float _2963;
  float _2964;
  float _2965;
  float _2966;
  float _2967;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2974;
  float _2977;
  int4 _2993;
  int _3000;
  float _3029;
  float _3030;
  float _3031;
  float _3032;
  uint _3063;
  half4 _3065;
  float _3078;
  uint _3084;
  half4 _3085;
  float _3098;
  half4 _3108;
  float _3121;
  half4 _3131;
  float _3144;
  float _3162;
  float _3163;
  float _3164;
  float _3173;
  float _3182;
  float _3183;
  float _3185;
  float _3192;
  float _3230;
  float _3232;
  float _3239;
  float _3243;
  float _3244;
  float _3251;
  float _3259;
  float _3269;
  float _3270;
  float _3271;
  float _3283;
  float _3288;
  bool _3289;
  int _3291;
  float _3298;
  float _3310;
  bool _3311;
  float _3312;
  float _3313;
  float _3314;
  float _3315;
  float _3325;
  float _3326;
  float _3327;
  bool _3329;
  float _3330;
  float _3331;
  float _3332;
  float2 _3347;
  float2 _3353;
  float _3360;
  float _3361;
  float _3363;
  float _3371;
  float _3373;
  float _3380;
  float _3383;
  float _3384;
  float _3386;
  float _3391;
  float _3392;
  float _3393;
  float _3394;
  float _3395;
  float _3396;
  float4 _3401;
  float _3405;
  float _3406;
  float _3407;
  float _3409;
  float _3413;
  float _3414;
  float _3415;
  float _3417;
  float2 _3430;
  float _3437;
  float _3450;
  float2 _3455;
  float2 _3460;
  float _3464;
  float _3466;
  float _3483;
  float _3487;
  float _3488;
  float _3489;
  float _3496;
  float2 _3520;
  float _3537;
  float _3544;
  float _3545;
  float _3546;
  float _3567;
  float _3569;
  float _3570;
  float _3571;
  float4 _3577;
  int _3601;
  bool _3607;
  int _3610;
  int _3611;
  float _3617;
  float _3618;
  float4 _3629;
  float _3640;
  float _3642;
  float _3645;
  float _3648;
  float _3661;
  float _3662;
  float _3663;
  float _3668;
  int _3670;
  float _3673;
  float _3684;
  float _3702;
  float _3714;
  bool _3715;
  float _3718;
  float _3766;
  float _3767;
  float _3768;
  float _3773;
  float _3776;
  float _3783;
  float _3784;
  half4 _3829;
  float _3834;
  float _3835;
  float _3836;
  uint _3840;
  float _3856;
  float _3857;
  float _3858;
  float _3860;
  float _3872;
  bool _3873;
  float _3876;
  float _3879;
  float _3880;
  float _3882;
  float _3883;
  float _3890;
  float _3894;
  float _3896;
  float _3900;
  float _3902;
  float _3903;
  float _3906;
  float _3913;
  float _3918;
  float _3920;
  float _3928;
  float _3930;
  float _3934;
  float _3936;
  float _3937;
  float _3940;
  float _3947;
  float _3952;
  float _3954;
  float _3960;
  float _3961;
  float _3962;
  float _3963;
  float _3971;
  float _3973;
  float _3974;
  float _3975;
  float _3976;
  float _3977;
  float _3978;
  float _3979;
  float _3985;
  float _3990;
  float _3992;
  float _3996;
  float _4004;
  float _4011;
  float2 _4039;
  int _4043;
  float _4056;
  float _4057;
  float _4061;
  float _4063;
  float _4079;
  float _4080;
  float _4081;
  float _4097;
  float _4099;
  float _4105;
  float _4113;
  float _4117;
  float _4120;
  float _4126;
  float _4145;
  float _4146;
  float _4154;
  float _4156;
  float _4163;
  float _4164;
  float _4165;
  float _4166;
  float _4183;
  float _4185;
  float _4186;
  float _4187;
  float _4188;
  float _4196;
  float _4197;
  bool _4200;
  bool _4203;
  bool _4211;
  float _4224;
  float _4225;
  float _4226;
  uint16_t _4228;
  bool _4248;
  float _4252;
  float _4253;
  float _4254;
  float _4255;
  float _4257;
  float _4258;
  float _4266;
  float _4271;
  float _4272;
  float _4273;
  float _4275;
  float _4276;
  float _4277;
  float _4278;
  bool _4279;
  float _4283;
  float _4299;
  float _4309;
  float _4310;
  float _4311;
  float _4312;
  int _4313;
  bool _4314;
  bool _4317;
  float _4320;
  float _4331;
  float _4340;
  float _4341;
  bool _4343;
  float _4345;
  float _4346;
  float _4347;
  bool _4348;
  bool _4351;
  float _4374;
  float _4377;
  float _4380;
  float _4381;
  float _4383;
  float _4384;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  float _4394;
  float _4395;
  float _4397;
  float _4398;
  float _4399;
  float _4400;
  float _4401;
  float _4402;
  float _4404;
  float _4406;
  float _4407;
  float _4409;
  bool _4410;
  bool _4411;
  bool _4412;
  float _4414;
  float _4416;
  int _4420;
  int _4424;
  float _4443;
  float _4447;
  float4 _4452;
  float _4459;
  float _4460;
  float _4461;
  float _4462;
  float _4473;
  float _4474;
  float _4480;
  float _4484;
  float _4485;
  float _4486;
  float _4490;
  float _4491;
  float _4492;
  float _4499;
  float _4503;
  float _4508;
  float _4510;
  float _4512;
  int _4514;
  float _4519;
  float _4521;
  float _4522;
  float _4524;
  float _4525;
  float _4526;
  float _4527;
  float _4528;
  float _4532;
  float _4533;
  float _4534;
  float _4535;
  float _4537;
  float _4543;
  float _4549;
  float _4550;
  float _4556;
  float _4559;
  float _4575;
  float _4584;
  float _4589;
  float _4595;
  float _4596;
  float _4600;
  float _4601;
  float _4606;
  float _4618;
  float _4622;
  float _4632;
  float _4633;
  float _4637;
  float _4639;
  float _4640;
  float _4656;
  float _4663;
  float _4673;
  float _4684;
  float _4689;
  float _4708;
  float _4710;
  float _4712;
  float _4714;
  float _4721;
  float _4722;
  float _4723;
  float _4733;
  float _4734;
  float _4735;
  bool _4747;
  bool _4748;
  bool _4749;
  float _4756;
  float _4764;
  float _4770;
  float _4771;
  float _4772;
  float _4773;
  float _4774;
  float _4775;
  float _4776;
  float _4783;
  float _4796;
  float _4799;
  float _4800;
  float _4802;
  float _4805;
  float _4806;
  float _4807;
  float _4811;
  float _4812;
  float _4813;
  float _4814;
  float _4815;
  float _4816;
  float _4828;
  float _4832;
  float _4836;
  float _4837;
  float _4838;
  float _4839;
  float _4851;
  float _4855;
  float _4871;
  float _4876;
  float _4877;
  float _4887;
  float _4912;
  float _4928;
  float _4929;
  float _4930;
  float _4931;
  float _4934;
  float _4935;
  float _4936;
  float _4941;
  float _4942;
  float _4969;
  float _4972;
  float _4973;
  float _4975;
  float _4978;
  float _4979;
  float _4983;
  float _4984;
  float _4985;
  float _4987;
  float _4988;
  float _5000;
  float _5004;
  float _5025;
  float _5037;
  float _5041;
  float _5048;
  float _5065;
  float _5066;
  float _5075;
  float _5099;
  float _5103;
  float _5104;
  float _5105;
  float _5106;
  float _5107;
  float _5108;
  float _5110;
  float _5111;
  float _5112;
  float _5113;
  float _5114;
  float _5115;
  float _5116;
  float _5118;
  float _5120;
  float _5122;
  float _5133;
  float _5136;
  float _5191;
  float _5192;
  float _5193;
  float _5215;
  float _5229;
  float _5241;
  float _5245;
  float _5246;
  float _5248;
  float _5253;
  float _5261;
  float _5267;
  float _5269;
  float _5274;
  float _5289;
  float _5299;
  float _5302;
  float _5309;
  float _5310;
  float _5311;
  float _5317;
  float2 _5326;
  float2 _5329;
  float2 _5332;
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
  float _5352;
  float _5353;
  float _5354;
  float _5355;
  float _5356;
  float _5357;
  float _5358;
  float _5368;
  float _5369;
  float _5370;
  float _5371;
  float _5372;
  float _5373;
  float _5381;
  float _5382;
  float _5383;
  float _5384;
  float _5386;
  float _5387;
  float _5388;
  float _5389;
  float _5390;
  float _5391;
  float _5395;
  float _5396;
  float _5406;
  float _5429;
  float _5433;
  float _5437;
  float _5455;
  float _5462;
  float _5463;
  float _5464;
  float _5468;
  float _5475;
  float _5482;
  float _5490;
  float _5511;
  float _5543;
  float _5553;
  float _5580;
  float _5581;
  float _5582;
  float _5584;
  float _5586;
  float _5588;
  float _5623;
  float _5625;
  float _5632;
  float _5635;
  float _5636;
  float _5638;
  float4 _5646;
  float _5650;
  float _5651;
  float _5652;
  float _5654;
  float _5658;
  float _5659;
  float _5660;
  float _5662;
  float _5663;
  float _5664;
  float _5665;
  float _5677;
  float _5678;
  float _5681;
  float _5682;
  float _5696;
  float _5698;
  float _5700;
  float _5701;
  float _5703;
  float _5719;
  float _5726;
  float _5731;
  float _5760;
  float _5761;
  float _5762;
  int _5764;
  uint _5765;
  bool _5780;
  float _5787;
  float _5799;
  float _5804;
  float _5808;
  float _5810;
  float _5811;
  float _5814;
  float _5821;
  float _5826;
  float _5828;
  float _5832;
  float _5845;
  float _5849;
  float _5850;
  float _5851;
  float _5853;
  float _5854;
  half _5861;
  half _5862;
  half _5863;
  int _5864;
  float _5882;
  float _5883;
  float _5884;
  float _5885;
  float _5891;
  float _5898;
  float _5899;
  float _5900;
  float _5901;
  float _5902;
  float _5903;
  float2 _5915;
  float _5924;
  float _5925;
  float _5926;
  float _5928;
  float _5935;
  float _5936;
  float _5937;
  float _5954;
  float _5955;
  float _5956;
  float _5957;
  float _5968;
  half _5978;
  half _5979;
  half _5980;
  bool _5981;
  float _5989;
  float _5990;
  float _5998;
  float _6019;
  float _6037;
  float _6038;
  float _6039;
  float _6043;
  float _6044;
  float _6045;
  float _6074;
  float _6075;
  float _6076;
  float _6077;
  float _6090;
  float _6091;
  float _6092;
  float _6110;
  float _6111;
  float _6112;
  float _6114;
  float _6115;
  float _6116;
  float _6117;
  float _6118;
  float _6119;
  float _6123;
  float _6124;
  float _6125;
  float _6129;
  float _6130;
  float _6131;
  float _6146;
  bool _6168;
  int _6194;
  float _6216;
  float _6220;
  float _6234;
  float _6235;
  float _6236;
  float _6241;
  float _6242;
  float _6243;
  float _6252;
  float _6256;
  float _6259;
  float _6260;
  float _6264;
  int _56[4];
  _70 = (int)(SV_GroupID.x) & 15;
  _71 = (uint)((uint)(_70)) >> 2;
  _79 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _80 = _79.x;
  _81 = _79.y;
  _82 = _79.z;
  _83 = _79.w;
  _56[0] = _80;
  _56[1] = _81;
  _56[2] = _82;
  _56[3] = _83;
  _89 = _56[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _93 = select((((int)(SV_GroupID.x) & 16) == 0), _89, ((uint)((uint)(_89)) >> 16));
  _99 = (uint)((uint)((uint)((int)((int)(_70) - (int)((int)(_71) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_93)) << 5)) & 8160));
  _101 = (uint)((uint)((uint)((int)(_71) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_93)) >> 3) & 8160));
  _102 = (float)((uint)((uint)(_99)));
  _103 = (float)((uint)((uint)(_101)));
  _104 = _102 + 0.5f;
  _105 = _103 + 0.5f;
  _107 = _bufferSizeAndInvSize.z;
  _108 = _bufferSizeAndInvSize.w;
  _109 = _104 * _107;
  _110 = _105 * _108;
  _112 = __3__36__0__0__g_depth.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_depth_load]
  _115 = __3__36__0__0__g_stencil.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _117 = _115.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _119 = _nearFarProj.x;
  _120 = max(1e-07f, _112.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _121 = _119 / _120;
  _126 = or(or((_112.x < 1e-07f), (_112.x == 1.0f)), (_117 == 10));
  _127 = (float)((bool)(_126));
  _128 = QuadReadLaneAt(_127, 0);
  _129 = !(_128 == 0.0f);
  _130 = QuadReadLaneAt(_127, 1);
  _131 = !(_130 == 0.0f);
  _132 = QuadReadLaneAt(_127, 2);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_127, 3);
  _135 = !(_134 == 0.0f);
  if (!and(and(and(_129, _131), _133), _135)) {
    _144 = __3__36__0__0__g_baseColor.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _150 = __3__36__0__0__g_normal.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_normal_load]
    _159 = half(((float)((uint)((uint)(((uint)((uint)(_144.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _163 = half(((float)((uint)((uint)(_144.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _168 = half(((float)((uint)((uint)(((uint)((uint)(_144.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _172 = half(((float)((uint)((uint)(_144.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _177 = half(((float)((uint)((uint)(((uint)((uint)(_144.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _181 = half(((float)((uint)((uint)(_144.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _184 = (uint)((_150.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _185 = (_184 == 1);
    _186 = (_184 == 3);
    _196 = (saturate(_150.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _197 = (saturate(_150.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _198 = (saturate(_150.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _200 = rsqrt(dot(float3(_196, _197, _198), float3(_196, _197, _198)));  // [sem: invLength]
    _204 = half(_200 * _196);
    _205 = half(_200 * _197);
    _206 = half(_198 * _200);
    _207 = _115.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_207 == 24)) {
      _221 = ((half)(_177 * 2.0h)) + -1.0h;
      _222 = ((half)(_181 * 2.0h)) + -1.0h;
      _227 = float(_221 + _222) * 0.5f;
      _228 = float(_221 - _222) * 0.5f;
      _232 = (1.0f - abs(_227)) - abs(_228);
      _234 = rsqrt(dot(float3(_227, _228, _232), float3(_227, _228, _232)));  // [sem: invLength]
      _241 = float(_204);
      _242 = float(_205);
      _243 = float(_206);
      _245 = select((_206 >= 0.0h), 1.0f, -1.0f);
      _248 = -0.0f - (1.0f / (_245 + _243));
      _249 = _242 * _248;
      _250 = _249 * _241;
      _251 = _245 * _241;
      _258 = float(half(_234 * _227));
      _259 = float(half(_234 * _228));
      _260 = float(half(_234 * _232));
      _276 = (half)(half(((float)((uint)((uint)(_144.z & 255)))) * 0.003921569f));
      _277 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_144.z)) >> 8) & 255)))) * 0.003921569f));
      _278 = (half)(half(mad(_260, _241, mad(_259, _250, (_258 * (((_251 * _241) * _248) + 1.0f))))));
      _279 = (half)(half(mad(_260, _242, mad(_259, ((_249 * _242) + _245), ((_258 * _245) * _250)))));
      _280 = (half)(half(mad(_260, _243, mad(_259, (-0.0f - _242), (-0.0f - (_251 * _258))))));
    } else {
      _276 = _181;
      _277 = _177;
      _278 = _204;
      _279 = _205;
      _280 = _206;
    }
    _282 = rsqrt((half)(dot(half3(_278, _279, _280), half3(_278, _279, _280))));  // [sem: invLength]
    _283 = _282 * _278;
    _284 = _282 * _279;
    _285 = _282 * _280;
    _289 = saturate((half)(_159 * _159));  // [sem: expr_sat]
    _290 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    _291 = saturate((half)(_168 * _168));  // [sem: expr_sat]
    _307 = saturate((half)(((half)(((half)(_290 * 0.3395996h)) + ((half)(_289 * 0.61328125h)))) + ((half)(_291 * 0.04736328h))));
    _308 = saturate((half)(((half)(((half)(_290 * 0.9165039h)) + ((half)(_289 * 0.07019043h)))) + ((half)(_291 * 0.013450623h))));
    _309 = saturate((half)(((half)(((half)(_290 * 0.109558105h)) + ((half)(_289 * 0.020614624h)))) + ((half)(_291 * 0.8696289h))));
    bool __defer_275_508 = false;
    if ((uint)((int)(_117) + (int)(-65)) < (uint)2) {
      _509 = _172;
      _510 = _204;
      _511 = _205;
      _512 = _206;
      __defer_275_508 = true;
    } else {
      _314 = (_117 == 29);
      _316 = select(or((_117 == 24), _314), 0.0f, _172);
      if (_314) {
        _319 = _frameNumber.x;
        _322 = _bufferSizeAndInvSize.x;
        _334 = (uint)((uint)((_322 * ((float)((int)(_101)))) + ((float)((int)(_99))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_319)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_319)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_319)) >> 5) + (int)(-939442524))));
        _342 = (uint)((uint)((((int)((uint)((uint)((uint)(_334)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_334)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_334)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_319));
        _350 = (uint)((uint)((((int)((uint)((uint)((uint)(_342)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_342)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_342)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_334));
        _358 = (uint)((uint)((((int)((uint)((uint)((uint)(_350)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_350)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_350)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_342));
        _366 = (uint)((uint)((((int)((uint)((uint)((uint)(_358)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_358)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_358)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_350));
        _374 = (uint)((uint)((((int)((uint)((uint)((uint)(_366)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_366)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_366)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_358));
        _382 = (uint)((uint)((((int)((uint)((uint)((uint)(_374)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_374)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_374)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_366));
        _390 = (uint)((uint)((((int)((uint)((uint)((uint)(_382)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_382)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_382)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_374));
        _398 = (uint)((uint)((((int)((uint)((uint)((uint)(_390)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_390)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_390)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_382));
        _406 = (uint)((uint)((((int)((uint)((uint)((uint)(_398)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_398)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_398)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_390));
        _414 = (uint)((uint)((((int)((uint)((uint)((uint)(_406)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_406)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_406)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_398));
        _422 = (uint)((uint)((((int)((uint)((uint)((uint)(_414)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_414)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_414)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_406));
        _430 = (uint)((uint)((((int)((uint)((uint)((uint)(_422)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_422)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_422)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_414));
        _438 = (uint)((uint)((((int)((uint)((uint)((uint)(_430)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_430)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_430)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_422));
        _446 = (uint)((uint)((((int)((uint)((uint)((uint)(_438)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_438)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_438)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_430));
        _454 = (uint)((uint)((((int)((uint)((uint)((uint)(_446)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_446)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_446)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_438));
        if ((_446 & 16777215) == 0) {
          _467 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_454)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_454)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_454)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_446))));
        } else {
          _467 = _446;
        }
        _478 = _bufferSizeAndInvSize.y;
        _496 = (int)(min(max(((((saturate(1.0f - (_121 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_467)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_322 * 0.5f) + -2.0f)));
        _497 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_478 * 0.5f) + -2.0f)));
        _502 = _bufferSizeAndInvSize.z;
        _503 = _bufferSizeAndInvSize.w;
        _520 = _316;
        _521 = _283;
        _522 = _284;
        _523 = _285;
        _524 = _496;
        _525 = _497;
        _526 = ((_502 * 2.0f) * (((float)((int)(_496))) + 0.5f));
        _527 = ((_503 * 2.0f) * (((float)((int)(_497))) + 0.5f));
      } else {
        _509 = _316;
        _510 = _283;
        _511 = _284;
        _512 = _285;
        __defer_275_508 = true;
      }
    }
    if (__defer_275_508) {
      _520 = _509;
      _521 = _510;
      _522 = _511;
      _523 = _512;
      _524 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1))) >> 1);
      _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _526 = _109;
      _527 = _110;
    }
    _530 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_526, _527));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _535 = (uint)((uint)(_530.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _539 = (uint)((uint)(_530.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _543 = (uint)((uint)(_530.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _547 = (uint)((uint)(_530.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _552 = _nearFarProj.x;
    _557 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.w & 16777215)))) * 5.960465e-08f));
    _558 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.z & 16777215)))) * 5.960465e-08f));
    _559 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.x & 16777215)))) * 5.960465e-08f));
    _560 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.y & 16777215)))) * 5.960465e-08f));
    _573 = _temporalReprojectionParams.y;
    _574 = (max(0.0f, (_121 + -1.0f)) * 0.05f) * _573;
    _579 = max(0.0f, (abs(_121 - _557) - _574));
    _580 = max(0.0f, (abs(_121 - _558) - _574));
    _581 = max(0.0f, (abs(_121 - _559) - _574));
    _582 = max(0.0f, (abs(_121 - _560) - _574));
    _583 = _579 * _579;
    _584 = _580 * _580;
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _535 & 127;
    _588 = _539 & 127;
    _589 = _543 & 127;
    _590 = _547 & 127;
    bool __defer_519_635 = false;
    if ((uint)_117 > (uint)11) {
      if (!or((_117 == 40), or(((uint)_117 < (uint)21), (_117 == 107)))) {
        __defer_519_635 = true;
      } else {
        _638 = true;
        _639 = true;
      }
    } else {
      if (!(_207 == 6)) {
        __defer_519_635 = true;
      } else {
        _638 = true;
        _639 = true;
      }
    }
    if (__defer_519_635) {
      _638 = false;
      _639 = (_117 == 29);
    }
    _641 = _121 * _121;
    _646 = (_641 * 0.2f) + 1.0f;
    _648 = select(_639, -7.213475f, -72.13475f) * (1.0f / ((select(_639, 0.05f, 0.01f) * _641) + 1.0f));
    _675 = or((_207 == 66), (_117 == 52));
    _704 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_526, _527));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _723 = min(1.0f, ((((float)((uint)((uint)(_704.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _724 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _725 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _727 = rsqrt(dot(float3(_723, _724, _725), float3(_723, _724, _725)));  // [sem: invLength]
    _731 = float(_521);
    _732 = float(_522);
    _733 = float(_523);
    _749 = min(1.0f, ((((float)((uint)((uint)(_704.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _750 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _751 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _753 = rsqrt(dot(float3(_749, _750, _751), float3(_749, _750, _751)));  // [sem: invLength]
    _772 = min(1.0f, ((((float)((uint)((uint)(_704.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _773 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _774 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _776 = rsqrt(dot(float3(_772, _773, _774), float3(_772, _773, _774)));  // [sem: invLength]
    _795 = min(1.0f, ((((float)((uint)((uint)(_704.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _796 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _797 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _799 = rsqrt(dot(float3(_795, _796, _797), float3(_795, _796, _797)));  // [sem: invLength]
    _804 = (_117 == 29);
    _805 = select(_804, 8192.0f, 256.0f);
    _818 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_727 * _723), (_727 * _724), (_727 * _725))))) * _805);
    _819 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_753 * _749), (_753 * _750), (_753 * _751))))) * _805);
    _820 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_776 * _772), (_776 * _773), (_776 * _774))))) * _805);
    _821 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_799 * _795), (_799 * _796), (_799 * _797))))) * _805);
    _826 = 1.0f / max(1e-06f, (((_819 + _818) + _820) + _821));
    _829 = ((select(or((_557 > 1e+06f), (_583 > _646)), 0.0f, exp2(_648 * _583)) * ((float)((bool)(!(_675 ^ or(((_535 & 126) == 66), (_587 == 52))))))) * _818) * _826;
    _832 = ((select(or((_558 > 1e+06f), (_584 > _646)), 0.0f, exp2(_648 * _584)) * ((float)((bool)(!(_675 ^ or(((_539 & 126) == 66), (_588 == 52))))))) * _819) * _826;
    _835 = ((select(or((_559 > 1e+06f), (_585 > _646)), 0.0f, exp2(_648 * _585)) * ((float)((bool)(!(_675 ^ or(((_543 & 126) == 66), (_589 == 52))))))) * _820) * _826;
    _838 = ((select(or((_560 > 1e+06f), (_586 > _646)), 0.0f, exp2(_648 * _586)) * ((float)((bool)(!(_675 ^ or(((_547 & 126) == 66), (_590 == 52))))))) * _821) * _826;
    if (_804) {
      _869 = abs(((((float)((int)(_99))) * 0.5f) + -0.25f) - ((float)((int)(_524))));
      _870 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_525))));
    } else {
      _858 = _frameNumber.x;
      _869 = (((float)((uint)((uint)((uint)((uint)(_99)) - (uint)((uint)((uint)(_524)) << 1)) - (uint)((uint)(_858 & 1))))) * 0.5f);
      _870 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_525)) << 1)) - (uint)((uint)(((uint)((uint)(_858)) >> 1) & 1))))) * 0.5f);
    }
    _871 = saturate(_869);  // [sem: _869_sat]
    _872 = saturate(_870);  // [sem: _870_sat]
    _873 = 1.0f - _871;
    _874 = 1.0f - _872;
    _875 = _874 * _873;
    _876 = _874 * _871;
    _877 = _873 * _872;
    _878 = _872 * _871;
    _887 = and((_117 != 29), and((_838 == 0.0f), and((_835 == 0.0f), and((_829 == 0.0f), (_832 == 0.0f)))));
    _904 = saturate(_875 * select(_887, ((float)((bool)(_557 < 1e+06f))), _829));  // [sem: expr_sat]
    _905 = saturate(_876 * select(_887, ((float)((bool)(_558 < 1e+06f))), _832));  // [sem: expr_sat]
    _906 = saturate(_877 * select(_887, ((float)((bool)(_559 < 1e+06f))), _835));  // [sem: expr_sat]
    _907 = saturate(_878 * select(_887, ((float)((bool)(_560 < 1e+06f))), _838));  // [sem: expr_sat]
    _908 = dot(float4(_904, _905, _906, _907), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _909 = max(0.0f, _908);
    _914 = saturate(_904 / _909);  // [sem: expr_sat]
    _915 = saturate(_905 / _909);  // [sem: expr_sat]
    _916 = saturate(_906 / _909);  // [sem: expr_sat]
    _917 = saturate(_907 / _909);  // [sem: expr_sat]
    _921 = (float)((bool)(and(or(or(or((_590 == 40), or((_590 == 6), or((_590 == 107), ((uint)((int)(_590) + (int)(-12)) < (uint)9)))), or(or((_589 == 40), or((_589 == 6), or((_589 == 107), ((uint)((int)(_589) + (int)(-12)) < (uint)9)))), or(or((_587 == 40), or((_587 == 6), or((_587 == 107), ((uint)((int)(_587) + (int)(-12)) < (uint)9)))), or((_588 == 40), or((_588 == 6), or((_588 == 107), ((uint)((int)(_588) + (int)(-12)) < (uint)9))))))), _638), (_908 < 0.0001f))));
    _930 = ((_875 - _914) * _921) + _914;
    _931 = ((_876 - _915) * _921) + _915;
    _932 = ((_877 - _916) * _921) + _916;
    _933 = ((_878 - _917) * _921) + _917;
    _935 = __3__36__0__0__g_diffuseResult.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _945 = (uint)((uint)(_524)) + (uint)(1);
    _946 = __3__36__0__0__g_diffuseResult.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _959 = (uint)((uint)(_525)) + (uint)(1);
    _960 = __3__36__0__0__g_diffuseResult.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _973 = __3__36__0__0__g_diffuseResult.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _987 = __3__36__0__0__g_specularResult.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _994 = __3__36__0__0__g_specularResult.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1004 = __3__36__0__0__g_specularResult.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1014 = __3__36__0__0__g_specularResult.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1031 = or(((uint)((int)(_117) + (int)(-27)) < (uint)2), or((_117 == 26), or(((uint)((int)(_117) + (int)(-105)) < (uint)2), _186)));
    _1033 = (_109 * 2.0f) + -1.0f;
    _1035 = 1.0f - (_110 * 2.0f);
    _1037 = _invViewProjRelative[0].x;
    _1038 = _invViewProjRelative[1].x;
    _1039 = _invViewProjRelative[2].x;
    _1040 = _invViewProjRelative[3].x;
    _1042 = _invViewProjRelative[0].y;
    _1043 = _invViewProjRelative[1].y;
    _1044 = _invViewProjRelative[2].y;
    _1045 = _invViewProjRelative[3].y;
    _1047 = _invViewProjRelative[0].z;
    _1048 = _invViewProjRelative[1].z;
    _1049 = _invViewProjRelative[2].z;
    _1050 = _invViewProjRelative[3].z;
    _1052 = _invViewProjRelative[0].w;
    _1053 = _invViewProjRelative[1].w;
    _1054 = _invViewProjRelative[2].w;
    _1055 = _invViewProjRelative[3].w;
    _1071 = mad(_1050, _120, mad(_1045, _1035, (_1040 * _1033))) + _1055;
    _1072 = (mad(_1047, _120, mad(_1042, _1035, (_1037 * _1033))) + _1052) / _1071;
    _1073 = (mad(_1048, _120, mad(_1043, _1035, (_1038 * _1033))) + _1053) / _1071;
    _1074 = (mad(_1049, _120, mad(_1044, _1035, (_1039 * _1033))) + _1054) / _1071;
    _1076 = rsqrt(dot(float3(_1072, _1073, _1074), float3(_1072, _1073, _1074)));  // [sem: invLength]
    _1077 = _1076 * _1072;
    _1078 = _1076 * _1073;
    _1079 = _1076 * _1074;
    _1080 = (_117 == 33);
    _1082 = (_117 == 53);
    _1086 = (_117 == 54);
    if (or(or(_1086, or((_207 == 64), or(_1082, or(_1080, _675)))), or((_117 == 55), _1031))) {
      _1093 = __3__36__0__0__g_character.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_character_load]
      _1099 = _1093.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = _1093.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = _1093.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = _1093.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1099 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1098_1118 = false;
    if (!_1080) {
      if (_1082) {
        if ((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 224) == 0) {
          _1145 = 51;
          _1146 = _520;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
        } else {
          __defer_1098_1118 = true;
        }
      } else {
        if (_1086) {
          if ((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 127) == 0) {
            _1145 = 51;
            _1146 = _520;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
          } else {
            _1145 = 54;
            _1146 = _520;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
          }
        } else {
          _1145 = _117;
          _1146 = _520;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
        }
      }
    } else {
      __defer_1098_1118 = true;
    }
    if (__defer_1098_1118) {
      _1121 = (uint)((_1101 * 255.0f) + 0.5f);
      _1123 = ((uint)((uint)(_1121)) >> 5) & 7;
      if (!(_1123 == 0)) {
        _1130 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1123) + (int)(1)))];
        _1131 = _1130.x;
        _1132 = _1130.y;
        _1136 = min((1.0f - _1132), _1131);
        _1137 = (((float)((uint)((uint)(_1121 & 31)))) * 0.032258064f);
        _1138 = _1132;
        _1139 = _1131;
      } else {
        _1136 = 0.0f;
        _1137 = 0.0f;
        _1138 = 0.0f;
        _1139 = 0.0f;
      }
      _1141 = _effectiveMetallicForVelvet;
      _1145 = _117;
      _1146 = (half)(half(_1141 * _1139));
      _1147 = _1136;
      _1148 = _1137;
      _1149 = _1138;
      _1150 = _1139;
    }
    _1152 = ((_1145 & 126) == 66);
    _1153 = (_1145 == 52);
    _1154 = or(_1153, _1152);
    bool __defer_1144_1220 = false;
    bool __defer_1144_1214 = false;
    bool __defer_1144_1187 = false;
    bool __defer_1144_1177 = false;
    if (_1154) {
      _1157 = _frameNumber.x;
      _1160 = (float)((uint)((uint)(((int)((uint)((uint)(_1157)) * (uint)(73))) & 127)));
      _1163 = float(_1146);
      bool __defer_1155_1176 = false;
      if (or(_1153, (_1145 == 67))) {
        if (!(_1163 > (frac(frac(dot(float2(((_1160 * 32.665f) + _102), ((_1160 * 11.815f) + _103)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1153) {
            _1188 = 1.0f;
            __defer_1144_1187 = true;
          } else {
            __defer_1155_1176 = true;
          }
        } else {
          _1592 = _1163;
          _1593 = 0.0h;
          _1594 = _731;
          _1595 = _732;
          _1596 = _733;
          _1597 = 51;
          _1598 = 0.0f;
          _1599 = 0.0f;
          _1600 = 0.0f;
        }
      } else {
        __defer_1155_1176 = true;
      }
      if (__defer_1155_1176) {
        if (_1152) {
          _1215 = _1163;
          _1216 = 0.0h;
          _1217 = ((_1099 * 2.0f) + -1.0f);
          _1218 = ((_1100 * 2.0f) + -1.0f);
          _1219 = ((_1101 * 2.0f) + -1.0f);
          __defer_1144_1214 = true;
        } else {
          _1178 = _1163;
          _1179 = 0.0h;
          __defer_1144_1177 = true;
        }
      }
    } else {
      _1178 = 0.0f;
      _1179 = _1146;
      __defer_1144_1177 = true;
    }
    if (__defer_1144_1177) {
      if (_1153) {
        _1188 = _1178;
        __defer_1144_1187 = true;
      } else {
        _1215 = _1178;
        _1216 = _1179;
        _1217 = _731;
        _1218 = _732;
        _1219 = _733;
        __defer_1144_1214 = true;
      }
    }
    if (__defer_1144_1187) {
      _1191 = (_1099 * 2.0f) + -1.0f;
      _1192 = (_1100 * 2.0f) + -1.0f;
      _1194 = 1.0f - abs(_1191);
      _1195 = abs(_1192);
      _1196 = _1194 - _1195;
      if (!(_1196 >= 0.0f)) {
        _1207 = ((1.0f - _1195) * select((_1191 >= 0.0f), 1.0f, -1.0f));
        _1208 = (_1194 * select((_1192 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1207 = _1191;
        _1208 = _1192;
      }
      _1210 = rsqrt(dot(float3(_1207, _1208, _1196), float3(_1207, _1208, _1196)));  // [sem: invLength]
      _1221 = _1188;
      _1222 = 0.0h;
      _1223 = (_1210 * _1207);
      _1224 = (_1210 * _1208);
      _1225 = (_1210 * _1196);
      __defer_1144_1220 = true;
    }
    if (__defer_1144_1214) {
      if (_1154) {
        _1221 = _1215;
        _1222 = _1216;
        _1223 = _1217;
        _1224 = _1218;
        _1225 = _1219;
        __defer_1144_1220 = true;
      } else {
        _1592 = _1215;
        _1593 = _1216;
        _1594 = _1217;
        _1595 = _1218;
        _1596 = _1219;
        _1597 = _1145;
        _1598 = 0.0f;
        _1599 = 0.0f;
        _1600 = 0.0f;
      }
    }
    if (__defer_1144_1220) {
      _1227 = _renderParams.z;
      if (!(_1227 > 0.0f)) {
        _1231 = _renderParams2.y;
        if (!(_1231 > 0.0f)) {
          _1237 = (half)(saturate((half)(_277 + 0.15002441h)));
        } else {
          _1237 = _277;
        }
      } else {
        _1237 = _277;
      }
      _1238 = float(_1237);
      _1239 = float(_307);
      _1240 = float(_308);
      _1241 = float(_309);
      _1242 = -0.0f - _1077;
      _1243 = -0.0f - _1078;
      _1244 = -0.0f - _1079;
      _1246 = _bevelParams.y;
      if (_1153) {
        _1250 = _globalLightParams.z;
        _1254 = _globalLightParams.w;
        _1259 = (((asfloat(_1250) * _1238) + _1246) + (asfloat(_1254) * float(_276)));
      } else {
        _1259 = _1246;
      }
      _1260 = dot(float3(_1223, _1224, _1225), float3(_1242, _1243, _1244));
      _1264 = _1242 - (_1260 * _1223);
      _1265 = _1243 - (_1260 * _1224);
      _1266 = _1244 - (_1260 * _1225);
      _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
      _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
      _1277 = _debugNormal.y;
      _1279 = _1238 * _1238;
      _1281 = _variableRateShadingParams.z;
      _1283 = saturate(_1281 * _1279);  // [sem: expr_sat]
      _1284 = _variableRateShadingParams.w;
      _1286 = saturate(_1284 * _1279);  // [sem: expr_sat]
      _1287 = log2(_1239);
      _1288 = log2(_1240);
      _1289 = log2(_1241);
      _1293 = _1260 * 2.0f;
      _1294 = _1293 - _1259;
      _1305 = (1.3870968f - (_1271 * 0.516129f)) * sqrt(saturate((_1271 * 0.5f) + 0.5f));
      _1310 = 1.0f - sqrt(saturate(1.0f - (_1305 * _1305)));
      _1311 = _1310 * _1310;
      _1315 = 0.9534794f - ((_1311 * _1311) * (_1310 * 0.9534794f));
      _1316 = _1305 * 0.6451613f;
      _1320 = sqrt(1.0f - (_1316 * _1316)) * 0.5f;
      _1332 = ((_1315 * _1315) * (exp2((((_1294 * _1294) * -0.5f) / (_1283 * _1283)) * 1.442695f) / (_1283 * 2.5066283f))) * exp2(-5.741926f - (_1271 * 5.265837f));
      _1336 = _1293 - (_1277 * _1259);
      _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
      _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
      _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
      _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
      _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
      _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
      _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
      _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
      _1399 = min(0.99f, _1388.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1400 = min(0.99f, _1391.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1401 = min(0.99f, _1394.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1402 = min(0.99f, _1388.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1391.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1394.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = _1399 * _1399;
      _1406 = _1400 * _1400;
      _1407 = _1401 * _1401;
      _1408 = _1402 * _1402;
      _1409 = _1403 * _1403;
      _1410 = _1404 * _1404;
      _1411 = _1408 * _1402;
      _1412 = _1409 * _1403;
      _1413 = _1410 * _1404;
      _1414 = 1.0f - _1405;
      _1415 = 1.0f - _1406;
      _1416 = 1.0f - _1407;
      _1426 = _1414 * _1414;
      _1427 = _1415 * _1415;
      _1428 = _1416 * _1416;
      _1429 = _1426 * _1414;
      _1430 = _1427 * _1415;
      _1431 = _1428 * _1416;
      _1439 = min(max(_1238, 0.18f), 0.6f);
      _1440 = _1439 * _1439;
      _1441 = _1440 * 0.25f;
      _1442 = _1440 * 4.0f;
      _1444 = (_1400 + _1399) + _1401;
      _1445 = _1399 / _1444;
      _1446 = _1400 / _1444;
      _1447 = _1401 / _1444;
      _1448 = dot(float3(_1440, _1441, _1442), float3(_1445, _1446, _1447));
      _1449 = _1448 * _1448;
      _1450 = asin(min(max(_1260, -1.0f), 1.0f));
      _1451 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1445, _1446, _1447));
      _1461 = _1451 * _1451;
      _1484 = (_1403 + _1402) + _1404;
      _1488 = dot(float3(_1440, _1441, _1442), float3((_1402 / _1484), (_1403 / _1484), (_1404 / _1484)));
      _1492 = sqrt((_1488 * _1488) + (_1449 * 2.0f));
      _1510 = (_1488 * 3.0f) + (_1448 * 2.0f);
      _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1492) / ((_1510 * _1411) + _1402);
      _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1492) / ((_1510 * _1412) + _1403);
      _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1492) / ((_1510 * _1413) + _1404);
      _1528 = _1450 - (((_1461 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
      _1535 = _1450 - (((_1461 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
      _1542 = _1450 - (((_1461 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
      _1570 = exp2((((_1450 * _1450) * -0.5f) / _1449) * 1.442695f) * 0.7f;
      _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1528 * _1528) * -0.5f) / ((_1517 * _1517) + _1449)) * 1.442695f)) + ((((_1388.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1570;
      _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1535 * _1535) * -0.5f) / ((_1518 * _1518) + _1449)) * 1.442695f)) + ((((_1391.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1570;
      _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1542 * _1542) * -0.5f) / ((_1519 * _1519) + _1449)) * 1.442695f)) + ((((_1394.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1570;
      if (!(_1145 == 67)) {
        _1578 = max(0.1f, _1221);
      } else {
        _1578 = 1.0f;
      }
      _1592 = _1221;
      _1593 = _1222;
      _1594 = _1223;
      _1595 = _1224;
      _1596 = _1225;
      _1597 = _1145;
      _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
      _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
      _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
    }
    _1607 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.x) * _930) + (float(_946.x) * _931)) + (float(_960.x) * _932)) + (float(_973.x) * _933))));
    _1608 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.y) * _930) + (float(_946.y) * _931)) + (float(_960.y) * _932)) + (float(_973.y) * _933))));
    _1609 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.z) * _930) + (float(_946.z) * _931)) + (float(_960.z) * _932)) + (float(_973.z) * _933))));
    _1611 = __3__36__0__0__g_sceneAO.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1618 = __3__36__0__0__g_sceneAO.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1627 = __3__36__0__0__g_sceneAO.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1636 = __3__36__0__0__g_sceneAO.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1643 = (((float(_1618.x) * _931) + (float(_1611.x) * _930)) + (float(_1627.x) * _932)) + (float(_1636.x) * _933);
    bool __defer_1591_1654 = false;
    if (!(_1597 == 96)) {
      _1647 = (_1597 == 108);
      if ((uint)_1597 > (uint)11) {
        _1652 = ((uint)_1597 < (uint)19);
        if (!((uint)_1597 < (uint)20)) {
          _1655 = _1652;
          _1656 = _1647;
          __defer_1591_1654 = true;
        } else {
          _1659 = _1652;
          _1660 = _1647;
          _1661 = true;
        }
      } else {
        if (!((uint)_1597 > (uint)10)) {
          _1655 = false;
          _1656 = _1647;
          __defer_1591_1654 = true;
        } else {
          _1659 = false;
          _1660 = _1647;
          _1661 = true;
        }
      }
    } else {
      _1655 = false;
      _1656 = true;
      __defer_1591_1654 = true;
    }
    if (__defer_1591_1654) {
      _1659 = _1655;
      _1660 = _1656;
      _1661 = (_1597 == 107);
    }
    _1666 = (_1597 == 65);
    _1667 = or(_1666, or(_1659, or(_1660, _1661)));
    _1670 = select(_1667, float(_1593), 0.0f);
    _1672 = ((uint)(_1597 & 24) > (uint)23);
    if (_1672) {
      _1674 = (_1597 == 29);
      if (_1674) {
        _1679 = float(saturate(_277));
      } else {
        _1679 = 0.0f;
      }
      _1681 = (uint)((half)(_276 * 255.0h));
      if (_185) {
        _1690 = select(((_1681 & 128) != 0), 1.0f, 0.0f);
        _1691 = (((float)((uint)((uint)(_1681 & 127)))) * 0.007874016f);
      } else {
        _1690 = 0.0f;
        _1691 = 0.0f;
      }
      _1692 = half(_1691);
      _1696 = (_1692 > 0.99902344h);
      _1701 = _1692;
      _1702 = (half)(select(or((_1597 == 24), _1674), 0.010002136f, _277));
      _1703 = (half)(select(_1696, 1.0f, _307));
      _1704 = (half)(select(_1696, 1.0f, _308));
      _1705 = (half)(select(_1696, 1.0f, _309));
      _1706 = _1690;
      _1707 = _1679;
    } else {
      _1701 = (half)(select(_1667, 0.0f, _1593));
      _1702 = _277;
      _1703 = _307;
      _1704 = _308;
      _1705 = _309;
      _1706 = 0.0f;
      _1707 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_117 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1703), float(_1704), float(_1705));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1703 = half(_rndx_fscColor.x);
      _1704 = half(_rndx_fscColor.y);
      _1705 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1708 = _1597 & -2;
    _1709 = (_1708 == 66);
    _1710 = (_1597 == 52);
    _1711 = or(_1710, _1709);
    _1712 = -0.0f - _1077;
    _1713 = -0.0f - _1078;
    _1714 = -0.0f - _1079;
    _1715 = dot(float3(_1712, _1713, _1714), float3(_731, _732, _733));
    if (_1711) {
      _1719 = abs(_1715);
    } else {
      _1719 = _1715;
    }
    _1720 = saturate(_1719);  // [sem: _1719_sat]
    _1721 = _115.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1722 = (_1721 == 0);
    if (_1722) {
      bool __defer_1723_1739 = false;
      if ((uint)_117 > (uint)50) {
        if (!or(((_115.x & 125) == 105), ((uint)_117 < (uint)68))) {
          __defer_1723_1739 = true;
        } else {
          _1742 = true;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_207 == 14) {
              __defer_1723_1739 = true;
            } else {
              _1742 = true;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              __defer_1723_1739 = true;
            } else {
              _1742 = true;
            }
          }
        } else {
          __defer_1723_1739 = true;
        }
      }
      if (__defer_1723_1739) {
        _1742 = (_117 == 98);
      }
    } else {
      _1742 = true;
    }
    [branch]
    if (_1672) {
      _1751 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_99, _101, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1751 = _112.x;
    }
    _1753 = _projToPrevProj[0].x;
    _1754 = _projToPrevProj[1].x;
    _1755 = _projToPrevProj[3].x;
    _1757 = _projToPrevProj[0].y;
    _1758 = _projToPrevProj[1].y;
    _1759 = _projToPrevProj[3].y;
    _1761 = _projToPrevProj[0].z;
    _1762 = _projToPrevProj[1].z;
    _1763 = _projToPrevProj[3].z;
    _1765 = _projToPrevProj[0].w;
    _1766 = _projToPrevProj[1].w;
    _1767 = _projToPrevProj[3].w;
    _1779 = mad(_1763, _1751, mad(_1759, _1035, (_1755 * _1033))) + _1767;
    if (_1742) {
      _1786 = __3__36__0__0__g_velocity.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1792 = (_1786.x * 2.0f);
      _1793 = (_1786.y * 2.0f);
    } else {
      _1792 = (((mad(_1761, _1751, mad(_1757, _1035, (_1753 * _1033))) + _1765) / _1779) - _1033);
      _1793 = (((mad(_1762, _1751, mad(_1758, _1035, (_1754 * _1033))) + _1766) / _1779) - _1035);
    }
    _1795 = _552 / max(1e-07f, _1751);
    _1798 = (_1792 * 0.5f) + _109;
    _1799 = _110 - (_1793 * 0.5f);
    _1807 = select(or(or((_1798 < 0.0f), (_1798 > 1.0f)), or((_1799 < 0.0f), (_1799 > 1.0f))), 1.0f, 0.0f);
    _1809 = _bufferSizeAndInvSize.x;
    _1810 = _bufferSizeAndInvSize.y;
    _1813 = (_1809 * _1798) + -0.5f;
    _1814 = (_1810 * _1799) + -0.5f;
    _1817 = (int)(floor(_1813));
    _1818 = (int)(floor(_1814));
    _1819 = (float)((int)(_1817));
    _1820 = (float)((int)(_1818));
    _1823 = _bufferSizeAndInvSize.z;
    _1824 = _bufferSizeAndInvSize.w;
    _1825 = (_1819 + 0.5f) * _1823;
    _1826 = (_1820 + 0.5f) * _1824;
    _1828 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1825, _1826));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1851 = mad(((uint)((uint)(_1828.w)) >> 24), 16777216, mad(((uint)((uint)(_1828.z)) >> 24), 65536, mad(((uint)((uint)(_1828.y)) >> 24), 256, ((uint)((uint)(_1828.x)) >> 24))));
    if (_1722) {
      bool __defer_1852_1870 = false;
      if ((uint)_117 > (uint)50) {
        if (!or((_117 == 98), or(((_115.x & 125) == 105), ((uint)_117 < (uint)68)))) {
          __defer_1852_1870 = true;
        } else {
          _1881 = 0.0f;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_207 == 14) {
              __defer_1852_1870 = true;
            } else {
              _1881 = 0.0f;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              __defer_1852_1870 = true;
            } else {
              _1881 = 0.0f;
            }
          }
        } else {
          __defer_1852_1870 = true;
        }
      }
      if (__defer_1852_1870) {
        _1872 = _diffViewPosAccurate.x;
        _1873 = _diffViewPosAccurate.y;
        _1874 = _diffViewPosAccurate.z;
        _1876 = _viewDir.x;
        _1877 = _viewDir.y;
        _1878 = _viewDir.z;
        _1881 = dot(float3(_1876, _1877, _1878), float3(_1872, _1873, _1874));
      }
    } else {
      _1881 = 0.0f;
    }
    _1887 = _screenPercentage.x;
    _1888 = _screenPercentage.y;
    _1889 = _1887 * 2.0f;
    _1890 = _1889 * abs(_109 + -0.5f);
    _1891 = _1888 * 2.0f;
    _1892 = _1891 * abs(_110 + -0.5f);
    _1896 = sqrt(dot(float2(_1890, _1892), float2(_1890, _1892)) + 1.0f) * _1795;
    _1913 = _1889 * abs(_1798 + -0.5f);
    _1914 = _1891 * abs(_1799 + -0.5f);
    _1917 = sqrt(dot(float2(_1913, _1914), float2(_1913, _1914)) + 1.0f);
    _1932 = or(_638, ((uint)((int)(_1597) + (int)(-97)) < (uint)2));
    _1934 = _1795 * _1795;
    _1936 = (_1934 * select(_1932, 0.5f, 0.2f)) + 1.0f;
    _1940 = ((uint)((int)(_1597) + (int)(-51)) < (uint)17);
    if (_1940) {
      _1943 = _diffViewPosAccurate.x;
      _1944 = _diffViewPosAccurate.y;
      _1945 = _diffViewPosAccurate.z;
      _1959 = (1000.0f - (saturate((float)((bool)((sqrt(((_1943 * _1943) + (_1944 * _1944)) + (_1945 * _1945)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1959 = 50.0f;
    }
    _1965 = select(_1940, 0.0f, ((_573 * 0.1f) * max(0.0f, (_1795 + -1.0f))));
    _1970 = max(0.0f, (abs(_1896 - (_1917 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1828.x & 16777215)))) * 5.960465e-08f))) - _1881))) - _1965));
    _1971 = max(0.0f, (abs(_1896 - (_1917 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1828.y & 16777215)))) * 5.960465e-08f))) - _1881))) - _1965));
    _1972 = max(0.0f, (abs(_1896 - (_1917 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1828.z & 16777215)))) * 5.960465e-08f))) - _1881))) - _1965));
    _1973 = max(0.0f, (abs(_1896 - (_1917 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1828.w & 16777215)))) * 5.960465e-08f))) - _1881))) - _1965));
    _1974 = _1970 * _1970;
    _1975 = _1971 * _1971;
    _1976 = _1972 * _1972;
    _1977 = _1973 * _1973;
    _1979 = (-1.442695f / ((_1934 * 0.1f) + 1.0f)) * select(_1932, 0.2f, _1959);
    _1992 = select((_1974 > _1936), 0.0f, exp2(_1979 * _1974));
    _1993 = select((_1975 > _1936), 0.0f, exp2(_1975 * _1979));
    _1994 = select((_1976 > _1936), 0.0f, exp2(_1976 * _1979));
    _1995 = select((_1977 > _1936), 0.0f, exp2(_1977 * _1979));
    if (!_1672) {
      _1997 = _1851 & 127;
      _1998 = _1851 & 32512;
      _1999 = _1851 & 8323072;
      _2000 = _1851 & 2130706432;
      _2022 = ((uint)((int)(_1997) + (int)(-51)) < (uint)17);
      _2024 = ((uint)((uint)(_1851)) >> 8) & 127;
      _2026 = ((uint)((int)(_2024) + (int)(-51)) < (uint)17);
      _2028 = ((uint)((uint)(_1851)) >> 16) & 127;
      _2030 = ((uint)((int)(_2028) + (int)(-51)) < (uint)17);
      _2032 = ((uint)((uint)(_1851)) >> 24) & 127;
      _2034 = ((uint)((int)(_2032) + (int)(-51)) < (uint)17);
      _2047 = ((uint)((int)(_117) + (int)(-51)) < (uint)17);
      _2049 = or((_1721 != 0), _2047);
      _2058 = (_1597 == 6);
      _2080 = ((uint)((int)(_1597) + (int)(-105)) < (uint)3);
      _2138 = (_1992 * ((float)((bool)(and(or(_675, and((_1997 != 52), ((_1851 & 126) != 66))), (!or((_2049 ^ or(((_1851 & 128) != 0), _2022)), or((_2058 ^ (_1997 == 6)), or((_2047 ^ _2022), (_2080 ^ or((_1997 == 107), ((uint)((int)(_1997) + (int)(-105)) < (uint)2))))))))))));
      _2139 = (_1993 * ((float)((bool)(and(or(_675, and((_1998 != 13312), ((_1851 & 32256) != 16896))), (!or((_2049 ^ or(((_1851 & 32768) != 0), _2026)), or((_2058 ^ (_1998 == 1536)), or((_2047 ^ _2026), (_2080 ^ or(((_1851 & 32000) == 26880), (_1998 == 27136))))))))))));
      _2140 = (_1994 * ((float)((bool)(and(or(_675, and((_1999 != 3407872), ((_1851 & 8257536) != 4325376))), (!or((_2049 ^ or(((_1851 & 8388608) != 0), _2030)), or((_2058 ^ (_1999 == 393216)), or((_2047 ^ _2030), (_2080 ^ or(((_1851 & 8192000) == 6881280), (_1999 == 6946816))))))))))));
      _2141 = (_1995 * ((float)((bool)(and(or(_675, and((_2000 != 872415232), ((_1851 & 2113929216) != 1107296256))), (!or((_2049 ^ or(((int)_1851 < (int)0), _2034)), or((_2058 ^ (_2000 == 100663296)), or((_2047 ^ _2034), (_2080 ^ or(((_1851 & 2097152000) == 1761607680), (_2000 == 1778384896))))))))))));
      _2142 = ((int)(uint)((int)(or(or((_2000 == 671088640), ((uint)((int)(_2032) + (int)(-12)) < (uint)9)), or(or((_1999 == 2621440), ((uint)((int)(_2028) + (int)(-12)) < (uint)9)), or(or((_1997 == 40), ((uint)((int)(_1997) + (int)(-12)) < (uint)9)), or((_1998 == 10240), ((uint)((int)(_2024) + (int)(-12)) < (uint)9))))))));
    } else {
      _2138 = _1992;
      _2139 = _1993;
      _2140 = _1994;
      _2141 = _1995;
      _2142 = 0;
    }
    _2144 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1825, _1826));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2163 = min(1.0f, ((((float)((uint)((uint)(_2144.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2164 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2165 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2167 = rsqrt(dot(float3(_2163, _2164, _2165), float3(_2163, _2164, _2165)));  // [sem: invLength]
    _2172 = saturate(dot(float3(_731, _732, _733), float3((_2167 * _2163), (_2167 * _2164), (_2167 * _2165))));  // [sem: expr_sat]
    _2187 = min(1.0f, ((((float)((uint)((uint)(_2144.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2188 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2189 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2191 = rsqrt(dot(float3(_2187, _2188, _2189), float3(_2187, _2188, _2189)));  // [sem: invLength]
    _2196 = saturate(dot(float3(_731, _732, _733), float3((_2191 * _2187), (_2191 * _2188), (_2191 * _2189))));  // [sem: expr_sat]
    _2211 = min(1.0f, ((((float)((uint)((uint)(_2144.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2212 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2213 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2215 = rsqrt(dot(float3(_2211, _2212, _2213), float3(_2211, _2212, _2213)));  // [sem: invLength]
    _2220 = saturate(dot(float3(_731, _732, _733), float3((_2215 * _2211), (_2215 * _2212), (_2215 * _2213))));  // [sem: expr_sat]
    _2235 = min(1.0f, ((((float)((uint)((uint)(_2144.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2236 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2237 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2144.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2239 = rsqrt(dot(float3(_2235, _2236, _2237), float3(_2235, _2236, _2237)));  // [sem: invLength]
    _2244 = saturate(dot(float3(_731, _732, _733), float3((_2239 * _2235), (_2239 * _2236), (_2239 * _2237))));  // [sem: expr_sat]
    _2247 = select(or(_1710, or(_1709, _1932)), 0.01f, 1.0f);
    _2264 = _1813 - _1819;
    _2265 = _1814 - _1820;
    _2266 = 1.0f - _2264;
    _2267 = 1.0f - _2265;
    _2272 = (_2266 * _2265) * _2138;
    _2274 = (_2265 * _2264) * _2139;
    _2276 = (_2267 * _2264) * _2140;
    _2278 = (_2267 * _2266) * _2141;
    _2280 = saturate(select(_1672, 1.0f, (pow(_2220, _2247))) * _2272);  // [sem: expr_sat]
    _2281 = saturate(select(_1672, 1.0f, (pow(_2244, _2247))) * _2274);  // [sem: expr_sat]
    _2282 = saturate(select(_1672, 1.0f, (pow(_2196, _2247))) * _2276);  // [sem: expr_sat]
    _2283 = saturate(select(_1672, 1.0f, (pow(_2172, _2247))) * _2278);  // [sem: expr_sat]
    _2286 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2287 = WaveReadLaneFirst(_2286);
    [branch]
    if (!(_2287 == 0)) {
      _2295 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_99) >> 5), ((int)(_101) >> 5), 0)))).x) & 4;
      _2297 = (uint)((uint)(_2295)) >> 2;
      if (!(_2295 == 0)) {
        _2305 = max((saturate(dot(float3(_1607, _1608, _1609), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1807);
        _2306 = _2297;
      } else {
        _2305 = _1807;
        _2306 = _2297;
      }
    } else {
      _2305 = _1807;
      _2306 = 0;
    }
    _2308 = _temporalReprojectionParams.w;
    _2310 = _environmentLightingHistory[1].w;
    _2313 = _renderParams.y;
    _2316 = saturate(max(_2305, ((_2310 + _2308) + _2313)));  // [sem: expr_sat]
    _2317 = (uint)((uint)(_1818)) + (uint)(1);
    _2319 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1817, _2317, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2324 = (uint)((uint)(_1817)) + (uint)(1);
    _2325 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2324, _2317, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2330 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2324, _1818, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2335 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1817, _1818, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2340 = dot(float4(_2280, _2281, _2282, _2283), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2349 = saturate(dot(float4(_2280, _2281, _2282, _2283), float4(float(_2319.w), float(_2325.w), float(_2330.w), float(_2335.w))) * (1.0f / max(1.0f, _2340)));
    _2354 = sqrt((_1793 * _1793) + (_1792 * _1792)) * 50.0f;
    if (_1940) {
      _2363 = saturate(1.0f - _2354);  // [sem: expr_sat]
    } else {
      _2363 = (1.0f - (saturate(_2354) * 0.5f));  // [sem: expr_sat]
    }
    _2365 = _bufferSizeAndInvSize.w;
    _2367 = max(1.0f, (_2365 * 2160.0f));
    _2370 = min(31.0f, ((_2363 * 15.0f) * _2367));
    _2371 = (_1597 == 29);
    if (_2371) {
      _2375 = min(2.0f, _2370);
    } else {
      _2375 = _2370;
    }
    _2376 = (_1597 == 24);
    _2377 = select(_2376, 1.0f, _2349);
    _2380 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_109, _110), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2385 = saturate(_2380.w);  // [sem: expr_sat]
    _2387 = 1.0f / max(1e-06f, _2340);
    _2389 = _2387 * _2280;
    _2390 = _2387 * _2281;
    _2391 = _2387 * _2282;
    _2392 = _2387 * _2283;
    if (!((_2387 * _2340) == 0.0f)) {
      _2402 = _renderParams.z;
      _2407 = saturate(saturate(max(_2316, (1.0f / ((saturate((_2377 * _2377) * 4.0f) * _2375) + 1.0f))) + _2402));  // [sem: expr_sat]
    } else {
      _2407 = 1.0f;  // [sem: expr_sat]
    }
    _2448 = _exposure4.x;
    _2449 = 1.0f / _2448;
    _2450 = _exposure4.y;
    _2466 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2392 * float(_2335.x)) + ((_2391 * float(_2330.x)) + ((_2389 * float(_2319.x)) + (_2390 * float(_2325.x))))))) * _2450)))));
    _2467 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2392 * float(_2335.y)) + ((_2391 * float(_2330.y)) + ((_2389 * float(_2319.y)) + (_2390 * float(_2325.y))))))) * _2450)))));
    _2468 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2392 * float(_2335.z)) + ((_2391 * float(_2330.z)) + ((_2389 * float(_2319.z)) + (_2390 * float(_2325.z))))))) * _2450)))));
    bool __defer_2406_2498 = false;
    bool __defer_2406_2493 = false;
    if (_2313 == 0.0f) {
      if (_1709) {
        _2499 = _2466;
        _2500 = _2467;
        _2501 = _2468;
        _2502 = _2407;
        __defer_2406_2498 = true;
      } else {
        if (!_1710) {
          _2473 = dot(float3(_2466, _2467, _2468), float3(0.212671f, 0.71516f, 0.072169f));
          _2489 = ((min(_2473, _2380.y) / max(1e-06f, _2473)) * _2385) + saturate(1.0f - _2385);
          _2494 = saturate(((_2385 * 0.5f) * saturate(((_2380.x - _2473) * 2.0f) / max(1e-06f, _2380.x))) + _2407);  // [sem: expr_sat]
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
      if (!_2376) {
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
      _2510 = saturate(_2349 + 0.0625f);  // [sem: expr_sat]
    }
    _2517 = (_2509 * (_1607 - _2506)) + _2506;
    _2518 = (_2509 * (_1608 - _2507)) + _2507;
    _2519 = (_2509 * (_1609 - _2508)) + _2508;
    __3__38__0__1__g_diffuseResultUAV[int2(_99, _101)] = float4((half)(half(_2517)), (half)(half(_2518)), (half)(half(_2519)), (half)(half(_2510)));
    _2527 = float(_1703);
    _2528 = float(_1704);
    _2529 = float(_1705);
    if ((_1597 & -5) == 51) {
      _2536 = saturate(((_2528 + _2527) + _2529) * 1.2f);  // [sem: expr_sat]
    } else {
      _2536 = 1.0f;  // [sem: expr_sat]
    }
    _2537 = float(_1701);
    _2543 = (0.7f / min(max(max(max(_2527, _2528), _2529), 0.01f), 0.7f)) * _2536;
    _2553 = (((_2543 * _2527) + -0.04f) * _2537) + 0.04f;
    _2554 = (((_2543 * _2528) + -0.04f) * _2537) + 0.04f;
    _2555 = (((_2543 * _2529) + -0.04f) * _2537) + 0.04f;
    _2556 = select(_1672, 1.0f, ((((float(_1618.y) * _931) + (float(_1611.y) * _930)) + (float(_1627.y) * _932)) + (float(_1636.y) * _933)));
    if (!_1672) {
      _2561 = saturate(1.0f - _1643);  // [sem: expr_sat]
    } else {
      _2561 = 1.0f;  // [sem: expr_sat]
    }
    _2567 = or((_1597 == 98), or((_1597 == 108), (_1708 == 96)));
    if (!_2567) {
      bool __branch_chain_2568;
      if ((uint)((int)(_1597) + (int)(-105)) < (uint)2) {
        _2575 = _185;
        __branch_chain_2568 = true;
      } else {
        if (!((uint)((int)(_1597) + (int)(-11)) < (uint)9)) {
          _2575 = false;
          __branch_chain_2568 = true;
        } else {
          _2618 = 0.0h;
          _2619 = _1597;
          _2620 = 0.0f;
          _2621 = 0.0f;
          _2622 = 0.0f;
          __branch_chain_2568 = false;
        }
      }
      if (__branch_chain_2568) {
        _2577 = or((_1597 == 107), _2575);
        _2580 = select(_2577, 0.0f, _1701);
        if (or(_2577, (!_1666))) {
          bool __defer_2581_2600 = false;
          if (!(_1597 == 33)) {
            if (_1597 == 53) {
              if (!((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2581_2600 = true;
              } else {
                _2618 = _2580;
                _2619 = 51;
                _2620 = 0.0f;
                _2621 = 0.0f;
                _2622 = 0.0f;
              }
            } else {
              if (_1597 == 54) {
                _2618 = _2580;
                _2619 = select(((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2620 = 0.0f;
                _2621 = 0.0f;
                _2622 = 0.0f;
              } else {
                _2618 = _2580;
                _2619 = _1597;
                _2620 = 0.0f;
                _2621 = 0.0f;
                _2622 = 0.0f;
              }
            }
          } else {
            __defer_2581_2600 = true;
          }
          if (__defer_2581_2600) {
            _2603 = (uint)((_1101 * 255.0f) + 0.5f);
            _2605 = ((uint)((uint)(_2603)) >> 5) & 7;
            if (!(_2605 == 0)) {
              _2612 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2605) + (int)(1)))];
              _2613 = _2612.x;
              _2614 = _2612.y;
              _2618 = _2580;
              _2619 = _1597;
              _2620 = min((1.0f - _2614), _2613);
              _2621 = (((float)((uint)((uint)(_2603 & 31)))) * 0.032258064f);
              _2622 = _2613;
            } else {
              _2618 = _2580;
              _2619 = _1597;
              _2620 = 0.0f;
              _2621 = 0.0f;
              _2622 = 0.0f;
            }
          }
        } else {
          _2618 = 0.0h;
          _2619 = 65;
          _2620 = 0.0f;
          _2621 = 0.0f;
          _2622 = 0.0f;
        }
      }
    } else {
      _2618 = 0.0h;
      _2619 = _1597;
      _2620 = 0.0f;
      _2621 = 0.0f;
      _2622 = 0.0f;
    }
    _2623 = float(_1702);
    _2624 = max(0.1f, _2623);
    _2628 = (_1074 * _1074) + (_1072 * _1072);
    _2631 = sqrt(_2628 + (_1073 * _1073)) * 2.0f;
    [branch]
    if (_1702 < 0.099975586h) {
      _2640 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f)).x);
    } else {
      _2640 = min(1000.0f, _2631);
    }
    _2643 = _nearFarProj.x;
    _2644 = _2643 / (_2640 + _121);
    _2646 = _projToPrevProj[0].x;
    _2647 = _projToPrevProj[1].x;
    _2648 = _projToPrevProj[3].x;
    _2650 = _projToPrevProj[0].y;
    _2651 = _projToPrevProj[1].y;
    _2652 = _projToPrevProj[3].y;
    _2654 = _projToPrevProj[0].z;
    _2655 = _projToPrevProj[1].z;
    _2656 = _projToPrevProj[3].z;
    _2658 = _projToPrevProj[0].w;
    _2659 = _projToPrevProj[1].w;
    _2660 = _projToPrevProj[3].w;
    _2662 = mad(_2650, _1035, (_2646 * _1033));
    _2666 = mad(_2651, _1035, (_2647 * _1033));
    _2670 = mad(_2652, _1035, (_2648 * _1033));
    _2672 = mad(_2656, _2644, _2670) + _2660;
    _2680 = mad(_2656, _112.x, _2670) + _2660;
    _2681 = (mad(_2654, _112.x, _2662) + _2658) / _2680;
    _2682 = (mad(_2655, _112.x, _2666) + _2659) / _2680;
    _2683 = _2681 - _1033;
    _2684 = _2682 - _1035;
    _2685 = ((mad(_2654, _2644, _2662) + _2658) / _2672) - _2681;
    _2686 = ((mad(_2655, _2644, _2666) + _2659) / _2672) - _2682;
    _2693 = _renderParams.y;
    _2695 = _2619 & -2;
    _2698 = (_2619 == 29);
    _2700 = select(or(_2698, or((_2695 == 24), (_2693 > 0.0f))), 1.0f, _2556);
    _2701 = _2700 * ((((_994.x * _931) + (_987.x * _930)) + (_1004.x * _932)) + (_1014.x * _933));
    _2702 = _2700 * ((((_994.y * _931) + (_987.y * _930)) + (_1004.y * _932)) + (_1014.y * _933));
    _2703 = _2700 * ((((_994.z * _931) + (_987.z * _930)) + (_1004.z * _932)) + (_1014.z * _933));
    _2704 = float(_2618);
    _2706 = _cavityParams.y;
    _2709 = min(max((_2706 + -1.0f), 0.0f), 2.0f);
    _2735 = saturate(saturate(1.0f - (((_2704 * _121) / max(0.001f, _1720)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2709 * 0.075f)) + max(0.02f, _2623)) + (saturate(_121 * 0.025f) * 0.1f)) * min(max((_121 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2704) * 0.75f)));
    if (_2619 == 64) {
      _2744 = ((saturate(_121 * 0.25f) * (_2735 + -0.39990234f)) + 0.39990234f);
    } else {
      _2744 = _2735;
    }
    _2746 = (_2709 * 16.0f) + 16.0f;
    _2752 = select((_2709 > 1.0f), 0.0f, saturate((1.0f / _2746) * (_121 - _2746)));
    if (_2619 == 105) {
      _2763 = 1.0f;
      _2767 = select((_2619 == 65), 0.0f, _2763);
    } else {
      if (!((uint)(_2619 & 24) > (uint)23)) {
        _2763 = select((_2619 == 107), 1.0f, ((_2752 + _2744) - (_2752 * _2744)));
        _2767 = select((_2619 == 65), 0.0f, _2763);
      } else {
        _2767 = 0.0f;
      }
    }
    _2769 = _lightingParams.y;
    _2773 = saturate(_121 * 0.0625f);  // [sem: expr_sat]
    _2777 = saturate(1.0f - (select((_2769 == 0.0f), 0.0f, _2767) * _2773)) * saturate(sqrt((_2686 * _2686) + (_2685 * _2685)));
    bool __defer_2766_2788 = false;
    if ((uint)_2619 > (uint)50) {
      if ((uint)_2619 < (uint)68) {
        if (or((_2619 == 52), (_2695 == 66))) {
          __defer_2766_2788 = true;
        } else {
          _2791 = _2624;
        }
      } else {
        _2791 = _2624;
      }
    } else {
      if (_2695 == 66) {
        __defer_2766_2788 = true;
      } else {
        _2791 = _2624;
      }
    }
    if (__defer_2766_2788) {
      _2791 = max(0.9f, _2624);
    }
    _2792 = _2791 * _2791;
    _2793 = _2792 * _2792;
    _2806 = (((_2793 * _2220) - _2220) * _2220) + 1.0f;
    _2807 = (((_2793 * _2244) - _2244) * _2244) + 1.0f;
    _2808 = (((_2793 * _2196) - _2196) * _2196) + 1.0f;
    _2809 = (((_2793 * _2172) - _2172) * _2172) + 1.0f;
    _2826 = select(_2698, 1.0f, saturate((_2793 / (_2806 * _2806)) * _2220));
    _2827 = select(_2698, 1.0f, saturate((_2793 / (_2807 * _2807)) * _2244));
    _2828 = select(_2698, 1.0f, saturate((_2793 / (_2808 * _2808)) * _2196));
    _2829 = select(_2698, 1.0f, saturate((_2793 / (_2809 * _2809)) * _2172));
    _2849 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2324, _2317, 0))).x) * saturate(_2274)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1817, _2317, 0))).x) * saturate(_2272))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2324, _1818, 0))).x) * saturate(_2276))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1817, _1818, 0))).x) * saturate(_2278));
    _2865 = exp2(log2(saturate(max(((1.0f - _2624) * 0.75f), (1.0f - _1720)))) * 0.1f);
    _2867 = (_2624 * _2624) + 1.001f;
    _2883 = select(_2698, 1.0f, saturate((_2367 * _2367) * exp2(((((_2777 * 40.0f) * ((_2865 + _2867) / (_2867 - _2865))) + 1.0f) * 0.5f) * log2(saturate(_2624 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2619)) + (uint)(-12))) < (uint)9), or((_2142 != 0), (_2619 == 40)))) {
      _2897 = ((saturate(_121 * 0.005f) * (_2883 + -1.0f)) + 1.0f);
      _2898 = false;
      _2899 = max(0.25f, _2849);
    } else {
      _2897 = _2883;
      _2898 = true;
      _2899 = _2849;
    }
    _2900 = _1792 - _2683;
    _2901 = _1793 - _2684;
    _2903 = ((uint)((int)((uint)((uint)(_2619)) + (uint)(-51))) < (uint)17);
    if (or(_2903, and(_1742, _2898))) {
      _2916 = (31.0f - (saturate(sqrt((_2901 * _2901) + (_2900 * _2900)) * 200.0f) * 24.0f));
    } else {
      _2916 = 63.0f;
    }
    _2921 = (_2624 * 3.0f) * saturate(1.0f - (_2777 * 20.0f));
    if (_2903) {
      _2925 = max(3.0f, _2921);
    } else {
      _2925 = _2921;
    }
    _2935 = _renderParams.z;
    if (_2935 > 0.0f) {
      _2942 = saturate((_2777 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2942 = 0.0f;  // [sem: expr_sat]
    }
    _2943 = max(max(saturate(_2316), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2925, ((_2899 * _2897) * _2916)) + 1.0f)))))), _2942);
    _2944 = _2619 & 24;
    _2945 = (_2944 == 24);
    [branch]
    if (_2945) {
      _2952 = _bufferSizeAndInvSize.x;
      _2953 = _bufferSizeAndInvSize.y;
      _2956 = (_2952 * ((_2683 * 0.5f) + _109)) + -0.5f;
      _2957 = (_2953 * (_110 - (_2684 * 0.5f))) + -0.5f;
      _2960 = (int)(floor(_2956));
      _2961 = (int)(floor(_2957));
      _2962 = (float)((int)(_2960));
      _2963 = (float)((int)(_2961));
      _2964 = _2956 - _2962;
      _2965 = _2957 - _2963;
      _2966 = 1.0f - _2964;
      _2967 = 1.0f - _2965;
      _2968 = _2967 * _2966;
      _2969 = _2967 * _2964;
      _2970 = _2966 * _2965;
      _2971 = _2965 * _2964;
      [branch]
      if (_2698) {
        _2974 = _bufferSizeAndInvSize.w;
        _2977 = _bufferSizeAndInvSize.z;
        _2993 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2962 + 0.5f) * _2977), ((_2963 + 0.5f) * _2974)));
        _3000 = mad(_2993.w, 16777216, mad(_2993.z, 65536, mad(_2993.y, 256, _2993.x)));
        _3029 = saturate(((float)((bool)(and(((uint)(_3000 & 24) > (uint)23), ((_3000 & 127) != 24))))) * saturate((_2826 * _2138) * _2970));
        _3030 = saturate(((float)((bool)(and(((uint)(_3000 & 6144) > (uint)5888), ((_3000 & 32512) != 6144))))) * saturate((_2827 * _2139) * _2971));
        _3031 = saturate(((float)((bool)(and(((uint)(_3000 & 1572864) > (uint)1507328), ((_3000 & 8323072) != 1572864))))) * saturate((_2828 * _2140) * _2969));
        _3032 = saturate(((float)((bool)(and(((uint)(_3000 & 402653184) > (uint)385875968), ((_3000 & 2130706432) != 402653184))))) * saturate((_2829 * _2141) * _2968));
        _3056 = max(saturate(min(max(((_1707 / ((_641 * 0.005f) + 1.0f)) + (_2777 * 500.0f)), 0.03125f), 0.5f) + _2943), saturate(1.0f - dot(float4(_3029, _3030, _3031, _3032), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3057 = _2960;
        _3058 = _2961;
        _3059 = _3029;  // [sem: expr_sat]
        _3060 = _3030;  // [sem: expr_sat]
        _3061 = _3031;  // [sem: expr_sat]
        _3062 = _3032;  // [sem: expr_sat]
      } else {
        _3056 = (saturate((sqrt((_2684 * _2684) + (_2683 * _2683)) * 50.0f) + 0.125f) * 0.875f);
        _3057 = _2960;
        _3058 = _2961;
        _3059 = _2970;  // [sem: expr_sat]
        _3060 = _2971;  // [sem: expr_sat]
        _3061 = _2969;  // [sem: expr_sat]
        _3062 = _2968;  // [sem: expr_sat]
      }
    } else {
      _3056 = _2943;
      _3057 = _1817;
      _3058 = _1818;
      _3059 = saturate(_2826 * _2272);  // [sem: expr_sat]
      _3060 = saturate(_2827 * _2274);  // [sem: expr_sat]
      _3061 = saturate(_2828 * _2276);  // [sem: expr_sat]
      _3062 = saturate(_2829 * _2278);  // [sem: expr_sat]
    }
    _3063 = (uint)((uint)(_3058)) + (uint)(1);
    _3065 = __3__36__0__0__g_specularResultPrev.Load(int3(_3057, _3063, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3078 = ((float)((bool)(!(_2945 ^ ((half)(_3065.w) < 0.0h))))) * _3059;
    _3084 = (uint)((uint)(_3057)) + (uint)(1);
    _3085 = __3__36__0__0__g_specularResultPrev.Load(int3(_3084, _3063, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3098 = ((float)((bool)(!(_2945 ^ ((half)(_3085.w) < 0.0h))))) * _3060;
    _3108 = __3__36__0__0__g_specularResultPrev.Load(int3(_3084, _3058, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3121 = ((float)((bool)(!(_2945 ^ ((half)(_3108.w) < 0.0h))))) * _3061;
    _3131 = __3__36__0__0__g_specularResultPrev.Load(int3(_3057, _3058, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3144 = ((float)((bool)(!(_2945 ^ ((half)(_3131.w) < 0.0h))))) * _3062;
    _3162 = -0.0f - min(0.0f, (-0.0f - ((((_3078 * float(_3065.x)) + (_3098 * float(_3085.x))) + (_3121 * float(_3108.x))) + (_3144 * float(_3131.x)))));
    _3163 = -0.0f - min(0.0f, (-0.0f - ((((_3078 * float(_3065.y)) + (_3098 * float(_3085.y))) + (_3121 * float(_3108.y))) + (_3144 * float(_3131.y)))));
    _3164 = -0.0f - min(0.0f, (-0.0f - ((((_3078 * float(_3065.z)) + (_3098 * float(_3085.z))) + (_3121 * float(_3108.z))) + (_3144 * float(_3131.z)))));
    _3173 = max(_3056, select(_2903, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2556) - _2561) * 2.0f))) * 0.25f)));
    if (_2693 == 0.0f) {
      if (and((_2619 != 52), and((_2944 != 24), (_2695 != 66)))) {
        _3182 = dot(float3(_3162, _3163, _3164), float3(0.212671f, 0.71516f, 0.072169f));
        _3183 = dot(float3(_2701, _2702, _2703), float3(0.212671f, 0.71516f, 0.072169f));
        _3185 = 1.0f / max(1e-06f, _3183);
        _3192 = ((min(_3182, _2380.z) / max(1e-09f, _3182)) * _2385) + saturate(1.0f - _2385);
        _3224 = max(max(max(_3173, ((_2385 * 0.5f) * saturate((((_2623 * 1000.0f) * _2777) * ((float(1.0h / ((half)(8.0h - ((half)(_1702 * 7.0h))))) * _2380.z) - _3182)) / max(1e-06f, _2380.z)))), (saturate(((_3182 - _3183) * _2777) * _3185) * 0.875f)), (saturate((_3182 - (_3183 * 4.0f)) * _3185) * 0.25f));
        _3225 = (_3192 * _3162);
        _3226 = (_3192 * _3163);
        _3227 = (_3192 * _3164);
      } else {
        _3224 = _3173;
        _3225 = _3162;
        _3226 = _3163;
        _3227 = _3164;
      }
    } else {
      _3224 = _3173;
      _3225 = _3162;
      _3226 = _3163;
      _3227 = _3164;
    }
    _3230 = _temporalReprojectionParams.w;
    _3232 = _environmentLightingHistory[1].w;
    _3239 = dot(float4(_3078, _3098, _3121, _3144), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3243 = (1.0f / max(((_2773 * 0.000999f) + 1e-06f), _3239)) * (1.0f - saturate(max(min(0.875f, _3224), (_3232 + _3230))));
    _3244 = _3243 * _2450;
    _3251 = saturate(1.0f - (_3243 * _3239));  // [sem: expr_sat]
    _3259 = (_3251 * max(0.001f, _2561)) - (_3243 * min(0.0f, (-0.0f - ((((_3078 * abs(float(_3065.w))) + (_3098 * abs(float(_3085.w)))) + (_3121 * abs(float(_3108.w)))) + (_3144 * abs(float(_3131.w)))))));
    _3269 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3244 * _3225) + (_3251 * _2701)))));
    _3270 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3244 * _3226) + (_3251 * _2702)))));
    _3271 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3244 * _3227) + (_3251 * _2703)))));
    __3__38__0__1__g_specularResultUAV[int2(_99, _101)] = float4((half)(half(_3269)), (half)(half(_3270)), (half)(half(_3271)), (half)(half(select(_2945, (-0.0f - _3259), _3259))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_99, _101)] = saturate((_2899 * 0.984375f) + 0.015625f);
    _3283 = select(_2945, 0.0f, _3259);
    _3288 = float(half(lerp(_3283, 1.0f, _2623)));
    _3289 = (_2695 == 64);
    _3291 = ((int)(uint)(_186)) ^ 1;
    if ((((int)(uint)(_3289)) & _3291) == 0) {
      _3308 = saturate(exp2((_3288 * _3288) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3298 = _cavityParams.z;
      _3308 = select((_3298 > 0.0f), select(_186, 0.0f, _1100), 1.0f);  // [sem: expr_sat]
    }
    _3310 = _cavityParams.x;
    _3311 = (_3310 == 0.0f);
    _3312 = select(_3311, 1.0f, _3308);
    _3313 = float(_204);
    _3314 = float(_205);
    _3315 = float(_206);
    if (_3289) {
      _3321 = (_3312 * _2553);
      _3322 = (_3312 * _2554);
      _3323 = (_3312 * _2555);
    } else {
      _3321 = _2553;
      _3322 = _2554;
      _3323 = _2555;
    }
    _3325 = _2527 * 0.875f;
    _3326 = _2528 * 0.875f;
    _3327 = _2529 * 0.875f;
    bool __defer_3320_3441 = false;
    if (!(_2619 == 37)) {
      _3329 = (_2619 == 54);
      _3330 = select(_3329, _3325, _3321);
      _3331 = select(_3329, _3326, _3322);
      _3332 = select(_3329, _3327, _3323);
      if (or((_2619 == 52), (_2695 == 66))) {
        _3347 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1594, _1595, _1596), float3(_1077, _1078, _1079)))))), (1.0f - max(0.75f, (_3288 * 2.0f)))), 0.0f);
        _3353 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1720), (1.0f - _3288)), 0.0f);
        _3360 = ((_3353.x - _3347.x) * _1592) + _3347.x;
        _3361 = ((_3353.y - _3347.y) * _1592) + _3347.y;
        _3363 = (_3360 * 0.01f) + _3361;
        _3530 = _3360;
        _3531 = _3361;
        _3532 = _3363;
        _3533 = _3363;
        _3534 = _3363;
      } else {
        if ((uint)((int)((uint)((uint)(_2619)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3314) > 0.99f)) {
            _3371 = -0.0f - _3315;
            _3373 = rsqrt(dot(float3(_3371, 0.0f, _3313), float3(_3371, 0.0f, _3313)));  // [sem: invLength]
            _3377 = (_3373 * _3371);
            _3378 = (_3373 * _3313);
          } else {
            _3377 = 1.0f;
            _3378 = 0.0f;
          }
          _3380 = -0.0f - (_3314 * _3378);
          _3383 = (_3378 * _3313) - (_3377 * _3315);
          _3384 = _3377 * _3314;
          _3386 = rsqrt(dot(float3(_3380, _3383, _3384), float3(_3380, _3383, _3384)));  // [sem: invLength]
          _3391 = _viewPos.x;
          _3392 = _viewPos.y;
          _3393 = _viewPos.z;
          _3394 = _3391 + _1072;
          _3395 = _3392 + _1073;
          _3396 = _3393 + _1074;
          _3401 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3377, 0.0f, _3378), float3(_3394, _3395, _3396)), dot(float3((_3386 * _3380), (_3383 * _3386), (_3386 * _3384)), float3(_3394, _3395, _3396))), 0.0f);
          _3405 = _3401.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3406 = _3401.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3407 = _3401.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3409 = rsqrt(dot(float3(_3405, _3406, _3407), float3(_3405, _3406, _3407)));  // [sem: invLength]
          _3413 = (_3405 * _3409) + _731;
          _3414 = (_3406 * _3409) + _732;
          _3415 = (_3407 * _3409) + _733;
          _3417 = rsqrt(dot(float3(_3413, _3414, _3415), float3(_3413, _3414, _3415)));  // [sem: invLength]
          _3430 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1720), (1.0f - _3288)), 0.0f);
          _3437 = _3430.y + (exp2(log2(saturate(dot(float3(_1712, _1713, _1714), float3((_3413 * _3417), (_3414 * _3417), (_3415 * _3417))))) * 32.0f) * 2.5f);
          _3530 = _3430.x;
          _3531 = _3430.y;
          _3532 = (_3437 + (_3430.x * _3330));
          _3533 = (_3437 + (_3430.x * _3331));
          _3534 = (_3437 + (_3430.x * _3332));
        } else {
          _3442 = _3330;
          _3443 = _3331;
          _3444 = _3332;
          __defer_3320_3441 = true;
        }
      }
    } else {
      _3442 = _3325;
      _3443 = _3326;
      _3444 = _3327;
      __defer_3320_3441 = true;
    }
    if (__defer_3320_3441) {
      bool __defer_3441_3512 = false;
      if (_3289) {
        if (_2619 == 65) {
          _3513 = _3442;
          _3514 = _3443;
          _3515 = _3444;
          __defer_3441_3512 = true;
        } else {
          _3450 = min(0.99f, _1720);
          _3455 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3450, saturate(1.0f - (_3288 * 1.33f))), 0.0f);
          _3460 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3450, saturate(1.0f - (_3288 * 0.47998047f))), 0.0f);
          _3464 = (_3460.x + _3455.x) * 0.5f;
          _3466 = (_3460.y + _3455.y) * 0.5f;
          _3530 = _3464;
          _3531 = _3466;
          _3532 = ((_3464 * _3442) + _3466);
          _3533 = ((_3464 * _3443) + _3466);
          _3534 = ((_3464 * _3444) + _3466);
        }
      } else {
        if (or((_2619 == 33), (_2619 == 53))) {
          _3483 = max(dot(float3(_2527, _2528, _2529), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3487 = sqrt(_2527) - _3483;
          _3488 = sqrt(_2528) - _3483;
          _3489 = sqrt(_2529) - _3483;
          _3496 = saturate(1.0f - (pow(_1720, 4.0f)));  // [sem: expr_sat]
          _3513 = ((((_3487 * _2620) + _3483) + (_3496 * (_3487 * (_2622 - _2620)))) * _2621);
          _3514 = ((((_3488 * _2620) + _3483) + ((_3488 * (_2622 - _2620)) * _3496)) * _2621);
          _3515 = ((((_3489 * _2620) + _3483) + ((_3489 * (_2622 - _2620)) * _3496)) * _2621);
        } else {
          _3513 = _3442;
          _3514 = _3443;
          _3515 = _3444;
        }
        __defer_3441_3512 = true;
      }
      if (__defer_3441_3512) {
        _3520 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1720), (1.0f - _3288)), 0.0f);
        _3530 = _3520.x;
        _3531 = _3520.y;
        _3532 = ((_3520.x * _3513) + _3520.y);
        _3533 = ((_3520.x * _3514) + _3520.y);
        _3534 = ((_3520.x * _3515) + _3520.y);
      }
    }
    _3537 = select(or(_3289, _2945), 1.0f, _3312) * _2449;
    _3544 = _2517 * _2449;
    _3545 = _2518 * _2449;
    _3546 = _2519 * _2449;
    bool __defer_3529_3804 = false;
    if (or(_1940, _1672)) {
      _3805 = _1701;
      _3806 = _1702;
      _3807 = _1703;
      _3808 = _1704;
      _3809 = _1705;
      _3810 = _3283;
      __defer_3529_3804 = true;
    } else {
      if (!or((_1597 == 6), or((_1708 == 106), or(((uint)((int)(_1597) + (int)(-27)) < (uint)2), or((_1597 == 105), (_1597 == 26)))))) {
        if (!(_1597 == 7)) {
          _3567 = exp2(log2(_3283) * (saturate(_121 * 0.03125f) + 1.0f));
          _3569 = _viewPos.x;
          _3570 = _viewPos.y;
          _3571 = _viewPos.z;
          _3577 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f);
          bool __branch_chain_3561;
          if (or((_1597 == 15), or((_1708 == 12), ((_1597 & -4) == 16)))) {
            _3596 = false;
            _3597 = true;
            __branch_chain_3561 = true;
          } else {
            if (!((uint)_1597 > (uint)10)) {
              _3596 = true;
              _3597 = false;
              __branch_chain_3561 = true;
            } else {
              if ((uint)_1597 < (uint)20) {
                _3596 = false;
                _3597 = false;
                __branch_chain_3561 = true;
              } else {
                if (!(_1597 == 97)) {
                  _3596 = (_1597 != 107);
                  _3597 = false;
                  __branch_chain_3561 = true;
                } else {
                  _3794 = _2537;
                  _3795 = _2623;
                  _3796 = _2527;
                  _3797 = _2528;
                  _3798 = _2529;
                  __branch_chain_3561 = false;
                }
              }
            }
          }
          if (__branch_chain_3561) {
            if (_3577.w < 1.0f) {
              _3601 = _weatherCheckFlag;
              if ((_3601 & 5) == 5) {
                if (_3577.y < 1.0f) {
                  _3607 = (_1597 == 36);
                  if (!_3607) {
                    _3610 = _climateTextureSize.x;
                    _3611 = _climateTextureSize.y;
                    _3617 = _climateTextureOnePixelMeter.x;
                    _3618 = _climateTextureOnePixelMeter.y;
                    _3629 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3610) >> 1))) + ((_3569 + _1072) / _3617)) / ((float)((int)(_3610)))), (1.0f - ((((float)((int)((int)(_3611) >> 1))) + ((_3571 + _1074) / _3618)) / ((float)((int)(_3611)))))), 0.0f);
                    _3635 = _3629.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3636 = _3629.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3637 = _3629.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3638 = _3629.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3635 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3636 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3637 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3638 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3640 = _paramGlobalSand.x;
                  _3642 = _paramGlobalSand.y;
                  _3645 = 1.0f - saturate(((_3570 + _1073) - _3640) / _3642);
                  if (!(_3645 <= 0.0f)) {
                    _3648 = saturate(_3567);  // [sem: _3567_sat]
                    _3661 = ((_3636 * 0.33951f) + (_3635 * 0.61312f)) + (_3637 * 0.04737f);
                    _3662 = ((_3636 * 0.91636f) + (_3635 * 0.0702f)) + (_3637 * 0.01345f);
                    _3663 = ((_3636 * 0.10958f) + (_3635 * 0.02062f)) + (_3637 * 0.8698f);
                    _3668 = select(_3597, 1.0f, ((float)((bool)(saturate(dot(float3(_731, _732, _733), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3670 = _enableSandAO;
                    bool __defer_3647_3703 = false;
                    if (_3670 == 1) {
                      _3673 = 1.0f - _3577.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3607) {
                        _3704 = ((((_3673 * 10.0f) * _3638) * _3645) * _3648);
                        __defer_3647_3703 = true;
                      } else {
                        _3684 = saturate(_3638 + -0.5f);  // [sem: expr_sat]
                        _3707 = _3661;
                        _3708 = _3662;
                        _3709 = _3663;
                        _3710 = ((((_3684 * 2.0f) * max((_3668 * _3577.x), min((_3648 * ((_3577.x * 7.0f) + 3.0f)), (_3684 * 40.0f)))) + (((_3673 * 10.0f) * _3648) * saturate((0.5f - _3638) * 2.0f))) * _3645);
                      }
                    } else {
                      _3702 = ((_3645 * _3638) * _3577.x) * _3668;
                      if (_3607) {
                        _3704 = _3702;
                        __defer_3647_3703 = true;
                      } else {
                        _3707 = _3661;
                        _3708 = _3662;
                        _3709 = _3663;
                        _3710 = _3702;  // [sem: _3704_sat]
                      }
                    }
                    if (__defer_3647_3703) {
                      _3707 = _3661;
                      _3708 = _3662;
                      _3709 = _3663;
                      _3710 = saturate(_3704);  // [sem: _3704_sat]
                    }
                  } else {
                    _3707 = 0.0f;
                    _3708 = 0.0f;
                    _3709 = 0.0f;
                    _3710 = 0.0f;  // [sem: _3704_sat]
                  }
                  _3714 = ((1.0f - _3577.w) * (1.0f - _3577.y)) * _3710;
                  _3715 = (_3714 > 0.0001f);
                  if (_3715) {
                    if (_3597) {
                      _3718 = saturate(_3714);  // [sem: _3714_sat]
                      _3745 = (((sqrt(_3707 * _2527) - _2527) * _3718) + _2527);
                      _3746 = (((sqrt(_3708 * _2528) - _2528) * _3718) + _2528);
                      _3747 = (((sqrt(_3709 * _2529) - _2529) * _3718) + _2529);
                    } else {
                      _3745 = ((_3714 * (_3707 - _2527)) + _2527);
                      _3746 = ((_3714 * (_3708 - _2528)) + _2528);
                      _3747 = ((_3714 * (_3709 - _2529)) + _2529);
                    }
                  } else {
                    _3745 = _2527;
                    _3746 = _2528;
                    _3747 = _2529;
                  }
                  if (and(_3607, _3715)) {
                    if (_3597) {
                      _3762 = (((sqrt(_2623 * 0.25f) - _2623) * saturate(_3714)) + _2623);
                      _3763 = _3745;
                      _3764 = _3746;
                      _3765 = _3747;
                    } else {
                      _3762 = ((_3714 * (0.25f - _2623)) + _2623);
                      _3763 = _3745;
                      _3764 = _3746;
                      _3765 = _3747;
                    }
                  } else {
                    _3762 = _2623;
                    _3763 = _3745;
                    _3764 = _3746;
                    _3765 = _3747;
                  }
                } else {
                  _3762 = _2623;
                  _3763 = _2527;
                  _3764 = _2528;
                  _3765 = _2529;
                }
                _3766 = saturate(_3763);  // [sem: _3763_sat]
                _3767 = saturate(_3764);  // [sem: _3764_sat]
                _3768 = saturate(_3765);  // [sem: _3765_sat]
                _3773 = (_3762 * (1.0f - _3567)) + _3567;
                _3776 = ((_3762 - _3773) * _3577.y) + _3773;
                _3783 = (((_3567 * _3567) * _3577.z) * ((float)((bool)(_3596)))) * saturate(dot(float3(_731, _732, _733), float3(0.0f, 1.0f, 0.0f)));
                _3784 = _3783 * -0.5f;
                _3794 = (_2537 - (_3567 * _2537));
                _3795 = (_3776 - (_3783 * _3776));
                _3796 = ((_3784 * _3766) + _3766);
                _3797 = ((_3784 * _3767) + _3767);
                _3798 = ((_3784 * _3768) + _3768);
              } else {
                _3794 = _2537;
                _3795 = _2623;
                _3796 = _2527;
                _3797 = _2528;
                _3798 = _2529;
              }
            } else {
              _3794 = _2537;
              _3795 = _2623;
              _3796 = _2527;
              _3797 = _2528;
              _3798 = _2529;
            }
          }
          _3805 = (half)(half(_3794));
          _3806 = (half)(half(_3795));
          _3807 = (half)(half(_3796));
          _3808 = (half)(half(_3797));
          _3809 = (half)(half(_3798));
          _3810 = _3567;
        } else {
          _3805 = _1701;
          _3806 = _1702;
          _3807 = _1703;
          _3808 = _1704;
          _3809 = _1705;
          _3810 = _3283;
        }
        __defer_3529_3804 = true;
      } else {
        _3816 = _3283;
        _3817 = _1703;
        _3818 = _1704;
        _3819 = _1705;
        _3820 = _1702;
        _3821 = _1701;
        _3822 = _3544;
        _3823 = _3545;
        _3824 = _3546;
        _3825 = 0.0f;
        _3826 = 0.0f;
        _3827 = 0.0f;
      }
    }
    if (__defer_3529_3804) {
      if (_1711) {
        _3816 = _3810;
        _3817 = _3807;
        _3818 = _3808;
        _3819 = _3809;
        _3820 = _3806;
        _3821 = _3805;
        _3822 = 0.0f;
        _3823 = 0.0f;
        _3824 = 0.0f;
        _3825 = (_3544 * _1598);
        _3826 = (_3545 * _1599);
        _3827 = (_3546 * _1600);
      } else {
        _3816 = _3810;
        _3817 = _3807;
        _3818 = _3808;
        _3819 = _3809;
        _3820 = _3806;
        _3821 = _3805;
        _3822 = _3544;
        _3823 = _3545;
        _3824 = _3546;
        _3825 = 0.0f;
        _3826 = 0.0f;
        _3827 = 0.0f;
      }
    }
    _3829 = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3834 = float(_3829.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3835 = float(_3829.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3836 = float(_3829.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1672) {
      _3840 = __3__36__0__0__g_sceneNormal.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3856 = min(1.0f, ((((float)((uint)((uint)(_3840.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3857 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3840.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3858 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3840.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3860 = rsqrt(dot(float3(_3856, _3857, _3858), float3(_3856, _3857, _3858)));  // [sem: invLength]
      _3868 = (half)(half(_3860 * _3856));
      _3869 = (half)(half(_3860 * _3857));
      _3870 = (half)(half(_3860 * _3858));
    } else {
      _3868 = _521;
      _3869 = _522;
      _3870 = _523;
    }
    _3872 = _sunDirection.y;
    _3873 = (_3872 > 0.0f);
    bool __branch_chain_3867;
    if (_3873) {
      __branch_chain_3867 = true;
    } else {
      _3876 = _moonDirection.y;
      if (_3872 > _3876) {
        __branch_chain_3867 = true;
      } else {
        __branch_chain_3867 = false;
      }
    }
    if (__branch_chain_3867) {
      _3879 = _sunDirection.x;
      _3880 = _sunDirection.z;
      _3885 = _3879;
      _3886 = _3872;
      _3887 = _3880;
    } else {
      _3882 = _moonDirection.x;
      _3883 = _moonDirection.z;
      _3885 = _3882;
      _3886 = _3876;
      _3887 = _3883;
    }
    bool __defer_3884_3892 = false;
    if (_3873) {
      __defer_3884_3892 = true;
    } else {
      _3890 = _moonDirection.y;
      if (_3872 > _3890) {
        __defer_3884_3892 = true;
      } else {
        _3928 = _precomputedAmbient7.w;
        _3930 = _underwaterLightExtinction;
        if (!(_3930 == 0.0f)) {
          _3934 = _atmosphereSeaBaseline;
          _3936 = _viewPos.y;
          _3937 = _underwaterExtinctionStartDepth;
          _3940 = _underwaterExtinctionEndDepth;
          _3945 = saturate(((_3934 - _3937) - _3936) / (_3940 - _3937));  // [sem: expr_sat]
        } else {
          _3945 = 0.0f;  // [sem: expr_sat]
        }
        _3947 = _underwatertExtinctionScale.x;
        _3952 = _exposure0.x;
        _3954 = _inverseExposureBoostMax;
        _3960 = _moonDirection.x;
        _3961 = _moonDirection.z;
        _3962 = _sunDirection.x;
        _3963 = _sunDirection.z;
        _3969 = ((exp2(((-0.0f - ((_3930 * _3945) * _3947)) / min(_3954, max(1.0f, _3952))) * 1.442695f) * _3928) * (0.5f - (dot(float3(_3962, _3872, _3963), float3(_3960, _3890, _3961)) * 0.5f)));
      }
    }
    if (__defer_3884_3892) {
      _3894 = _precomputedAmbient7.y;
      _3896 = _underwaterLightExtinction;
      if (!(_3896 == 0.0f)) {
        _3900 = _atmosphereSeaBaseline;
        _3902 = _viewPos.y;
        _3903 = _underwaterExtinctionStartDepth;
        _3906 = _underwaterExtinctionEndDepth;
        _3911 = saturate(((_3900 - _3903) - _3902) / (_3906 - _3903));  // [sem: expr_sat]
      } else {
        _3911 = 0.0f;  // [sem: expr_sat]
      }
      _3913 = _underwatertExtinctionScale.x;
      _3918 = _exposure0.x;
      _3920 = _inverseExposureBoostMax;
      _3969 = (exp2(((-0.0f - ((_3896 * _3911) * _3913)) / min(_3920, max(1.0f, _3918))) * 1.442695f) * _3894);
    }
    _3971 = _earthRadius;
    _3973 = _viewPos.x;
    _3974 = _viewPos.y;
    _3975 = _viewPos.z;
    _3976 = _3973 + _1072;
    _3977 = _3974 + _1073;
    _3978 = _3977 + _3971;
    _3979 = _3975 + _1074;
    _3985 = sqrt(((_3976 * _3976) + (_3978 * _3978)) + (_3979 * _3979));
    _3990 = dot(float3((_3976 / _3985), (_3978 / _3985), (_3979 / _3985)), float3(_3885, _3886, _3887));
    _3992 = _atmosphereThickness;
    _3996 = min(max(((_3985 - _3971) / _3992), 16.0f), (_3992 + -16.0f));
    _4004 = max(_3996, 0.0f);
    _4011 = (-0.0f - sqrt((_4004 + (_3971 * 2.0f)) * _4004)) / (_4004 + _3971);
    if (_3990 > _4011) {
      _4034 = ((exp2(log2(saturate((_3990 - _4011) / (1.0f - _4011))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4034 = ((exp2(log2(saturate((_4011 - _3990) / (_4011 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4039 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3996 + -16.0f) / (_3992 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4034), 0.0f);
    _4043 = _rayleighScatteringColor;
    _4056 = _mieAerosolDensity;
    _4057 = _mieAerosolAbsorption;
    _4061 = ((_4039.y * 2e-05f) * _4056) * (_4057 + 1.0f);
    _4063 = _ozoneRatio;
    _4079 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4043)) >> 16) & 255)))) * 1.9607843e-07f) + (_4063 * 2.0556001e-06f)) * _4039.x) + _4061) * -1.442695f);
    _4080 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4043)) >> 8) & 255)))) * 1.9607843e-07f) + (_4063 * 4.9788005e-06f)) * _4039.x) + _4061) * -1.442695f);
    _4081 = exp2(((((_4063 * 2.1360002e-07f) + (((float)((uint)((uint)(_4043 & 255)))) * 1.9607843e-07f)) * _4039.x) + _4061) * -1.442695f);
    _4097 = sqrt(_2628);
    _4099 = _cloudAltitude;
    _4105 = (_4099 - (max(((_4097 * _4097) + -400000.0f), 0.0f) * 1e-06f)) - _3974;
    _4113 = _cloudThickness;
    _4117 = (_4113 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3886 > 0.0f))) - (int)((int)(uint)((int)(_3886 < 0.0f)))))) * 0.5f))) + _4105;
    if (_1073 < _4105) {
      _4120 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3885, _3886, _3887));
      _4126 = select((abs(_4120) < 1e-08f), 1e+08f, ((_4117 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1072, _1073, _1074))) / _4120));
      _4132 = ((_4126 * _3885) + _1072);
      _4133 = _4117;
      _4134 = ((_4126 * _3887) + _1074);
    } else {
      _4132 = _1072;
      _4133 = _1073;
      _4134 = _1074;
    }
    _4145 = _cloudScatteringCoefficient;
    _4146 = _distanceScale;
    _4154 = saturate(abs(_3886) * 4.0f);  // [sem: expr_sat]
    _4156 = (_4154 * _4154) * exp2(((_4146 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4132 * 5e-05f) + 0.5f), ((_4133 - _4105) / _4113), ((_4134 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4145 / _4146));
    _4163 = ((1.0f - _4156) * saturate(((_1073 - _4113) - _4105) * 0.1f)) + _4156;
    _4164 = _4163 * (((_4080 * 0.33951f) + (_4079 * 0.61312f)) + (_4081 * 0.04737f));
    _4165 = _4163 * (((_4080 * 0.91636f) + (_4079 * 0.0702f)) + (_4081 * 0.01345f));
    _4166 = _4163 * (((_4080 * 0.10958f) + (_4079 * 0.02062f)) + (_4081 * 0.8698f));
    _4183 = _lightingParams.x;
    _4185 = _renderParams2.w;
    _4186 = float(_3817);
    _4187 = float(_3818);
    _4188 = float(_3819);
    if (!_2567) {
      _4194 = and(_185, ((uint)((int)(_1597) + (int)(-105)) < (uint)2));
    } else {
      _4194 = true;
    }
    _4196 = float(max(0.010002136h, _3820));
    _4197 = float(_3821);
    _4200 = (_1597 == 107);
    _4203 = or(_1666, or(((uint)((int)(_1597) + (int)(-11)) < (uint)9), or(_4200, _4194)));
    if (or((_1708 == 26), or((_1597 == 105), (_1597 == 28)))) {
      _4214 = true;
      _4216 = _4214;
      _4217 = _4200;
    } else {
      _4211 = (_1597 == 106);
      if (!(_1597 == 19)) {
        _4214 = _4211;
        _4216 = _4214;
        _4217 = _4200;
      } else {
        _4216 = _4211;
        _4217 = true;
      }
    }
    _4224 = float(_3868);
    _4225 = float(_3869);
    _4226 = float(_3870);
    _4228 = __3__36__0__0__g_sceneDecalMask.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1597 == 97) {
      _4240 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4228.x)) >> 2)))) * 0.015873017f);
      _4241 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4228.x) & 2)))) >> 1) + (int)(97));
      _4242 = 0.0f;
      _4243 = 0.0f;
      _4244 = 0.0f;
      _4245 = 0.0f;
    } else {
      _4240 = select(_4203, _4197, 0.0f);
      _4241 = _1597;
      _4242 = _1147;
      _4243 = _1148;
      _4244 = _1149;
      _4245 = _1150;
    }
    _4248 = (_4241 == 40);
    _4252 = float(saturate(_205));
    _4253 = _4252 * _4252;
    _4254 = _4253 * _4253;
    _4255 = _4254 * _4254;
    _4257 = _bufferSizeAndInvSize.z;
    _4258 = _bufferSizeAndInvSize.w;
    _4266 = ((_4255 * _4255) * select(or(or(_2371, or(_4216, _4217)), _4248), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4257 * _104), (_4258 * _105)), 0.0f))).y);
    _4271 = _4224 - (_4266 * _4224);
    _4272 = (_4266 * (1.0f - _4225)) + _4225;
    _4273 = _4226 - (_4266 * _4226);
    _4275 = rsqrt(dot(float3(_4271, _4272, _4273), float3(_4271, _4272, _4273)));  // [sem: invLength]
    _4276 = _4271 * _4275;
    _4277 = _4272 * _4275;
    _4278 = _4273 * _4275;
    _4279 = (_4241 == 37);
    if (!_4279) {
      _4283 = select(or(_4203, (_4241 == 54)), 0.0f, _4197);
      if ((_4241 & -5) == 51) {
        _4292 = _4283;
        _4293 = saturate(((_4187 + _4186) + _4188) * 1.2f);  // [sem: expr_sat]
      } else {
        _4292 = _4283;
        _4293 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4292 = 0.0f;
      _4293 = 1.0f;  // [sem: expr_sat]
    }
    _4299 = (0.7f / min(max(max(max(_4186, _4187), _4188), 0.01f), 0.7f)) * _4293;
    _4309 = (((_4299 * _4186) + -0.04f) * _4292) + 0.04f;
    _4310 = (((_4299 * _4187) + -0.04f) * _4292) + 0.04f;
    _4311 = (((_4299 * _4188) + -0.04f) * _4292) + 0.04f;
    _4312 = float(_3820);
    _4313 = _4241 & -2;
    _4314 = (_4313 == 64);
    _4317 = ((((int)(uint)(_4314)) & _3291) == 0);
    if (_4317) {
      _4330 = saturate(exp2((_4312 * _4312) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4320 = _cavityParams.z;
      _4330 = select((_4320 > 0.0f), select(_186, 0.0f, _1100), 1.0f);  // [sem: expr_sat]
    }
    _4331 = select(_3311, 1.0f, _4330);
    if (_4314) {
      _4337 = (_4331 * _4309);
      _4338 = (_4331 * _4310);
      _4339 = (_4331 * _4311);
    } else {
      _4337 = _4309;
      _4338 = _4310;
      _4339 = _4311;
    }
    _4340 = _4196 * _4196;
    _4341 = _4340 * _4340;
    _4343 = ((uint)((int)(_4241) + (int)(-97)) < (uint)2);
    _4345 = select(_4343, 0.5f, (_4196 * 0.60009766f));
    _4346 = _4345 * _4345;
    _4347 = _4346 * _4346;
    _4348 = (_4241 == 108);
    _4351 = (_4241 == 98);
    bool __defer_4336_4364 = false;
    if (!or(_4351, or(_4348, (_4313 == 96)))) {
      if ((uint)((int)(_4241) + (int)(-105)) < (uint)2) {
        _4365 = _185;
        __defer_4336_4364 = true;
      } else {
        if ((uint)_4241 > (uint)11) {
          if (!or(((uint)_4241 < (uint)21), (_4241 == 107))) {
            _4365 = false;
            __defer_4336_4364 = true;
          } else {
            _4368 = false;
            _4369 = true;
          }
        } else {
          if (!(_4241 == 6)) {
            _4365 = false;
            __defer_4336_4364 = true;
          } else {
            _4368 = false;
            _4369 = true;
          }
        }
      }
    } else {
      _4365 = true;
      __defer_4336_4364 = true;
    }
    if (__defer_4336_4364) {
      _4368 = _4365;
      _4369 = (_4241 == 7);
    }
    _4374 = exp2(log2(float(_3829.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4367;
    if (_3873) {
      __branch_chain_4367 = true;
    } else {
      _4377 = _moonDirection.y;
      if (_3872 > _4377) {
        __branch_chain_4367 = true;
      } else {
        __branch_chain_4367 = false;
      }
    }
    if (__branch_chain_4367) {
      _4380 = _sunDirection.x;
      _4381 = _sunDirection.z;
      _4386 = _4380;
      _4387 = _3872;
      _4388 = _4381;
    } else {
      _4383 = _moonDirection.x;
      _4384 = _moonDirection.z;
      _4386 = _4383;
      _4387 = _4377;
      _4388 = _4384;
    }
    _4389 = _4183 * _3969;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4164/_4165/_4166 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4390 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4164 * _4389) : ((((_4164 * 0.61312f) + (_4165 * 0.33951f)) + (_4166 * 0.04737f)) * _4389);
    _4391 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4165 * _4389) : ((((_4164 * 0.0702f) + (_4165 * 0.91636f)) + (_4166 * 0.01345f)) * _4389);
    _4392 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4166 * _4389) : ((((_4164 * 0.02062f) + (_4165 * 0.10958f)) + (_4166 * 0.8698f)) * _4389);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4393 = _4386 - _1077;
    _4394 = _4387 - _1078;
    _4395 = _4388 - _1079;
    _4397 = rsqrt(dot(float3(_4393, _4394, _4395), float3(_4393, _4394, _4395)));  // [sem: invLength]
    _4398 = _4397 * _4393;
    _4399 = _4397 * _4394;
    _4400 = _4397 * _4395;
    _4401 = dot(float3(float(select(_1666, _204, _3868)), float(select(_1666, _205, _3869)), float(select(_1666, _206, _3870))), float3(_4386, _4387, _4388));
    _4402 = dot(float3(_4276, _4277, _4278), float3(_4386, _4387, _4388));
    _4404 = saturate(dot(float3(_4276, _4277, _4278), float3(_1712, _1713, _1714)));  // [sem: expr_sat]
    _4406 = saturate(dot(float3(_4276, _4277, _4278), float3(_4398, _4399, _4400)));  // [sem: expr_sat]
    _4407 = dot(float3(_1712, _1713, _1714), float3(_4398, _4399, _4400));
    _4409 = saturate(dot(float3(_4386, _4387, _4388), float3(_4398, _4399, _4400)));  // [sem: expr_sat]
    _4410 = (_4313 == 66);
    _4411 = (_4241 == 52);
    _4412 = or(_4411, _4410);
    bool __defer_4385_4736 = false;
    if (_4412) {
      _4414 = max(0.05f, _4196);
      _4416 = _bevelParams.y;
      if (_4411) {
        _4420 = _globalLightParams.z;
        _4424 = _globalLightParams.w;
        _4429 = (((asfloat(_4420) * _4196) + _4416) + (asfloat(_4424) * float(_276)));
      } else {
        _4429 = _4416;
      }
      _4443 = _2631 + 1.0f;
      _4447 = (_1592 * 7.0f) + 1.0f;
      _4452 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1072, _1073, _1074), float3(((_1596 * _3314) - (_1595 * _3315)), ((_1594 * _3315) - (_1596 * _3313)), ((_1595 * _3313) - (_1594 * _3314)))) * 2.0f) / _4443) * _4447), (((dot(float3(_1072, _1073, _1074), float3(_1594, _1595, _1596)) * 0.5f) / _4443) * _4447)), 0.0f);
      _4459 = saturate((_4196 * 2.0f) + (_1592 * 0.5f));  // [sem: expr_sat]
      _4460 = _4452.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4461 = _4452.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4462 = _4452.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4473 = dot(float3(_1594, _1595, _1596), float3(_4386, _4387, _4388));
      _4474 = dot(float3(_1594, _1595, _1596), float3(_1712, _1713, _1714));
      _4480 = cos(abs(asin(_4474) - asin(_4473)) * 0.5f);
      _4484 = _4386 - (_4473 * _1594);
      _4485 = _4387 - (_4473 * _1595);
      _4486 = _4388 - (_4473 * _1596);
      _4490 = _1712 - (_4474 * _1594);
      _4491 = _1713 - (_4474 * _1595);
      _4492 = _1714 - (_4474 * _1596);
      _4499 = rsqrt((dot(float3(_4490, _4491, _4492), float3(_4490, _4491, _4492)) * dot(float3(_4484, _4485, _4486), float3(_4484, _4485, _4486))) + 0.0001f) * dot(float3(_4484, _4485, _4486), float3(_4490, _4491, _4492));
      _4503 = sqrt(saturate((_4499 * 0.5f) + 0.5f));
      _4508 = _debugNormal.x;
      _4510 = _debugNormal.y;
      _4512 = _4414 * _4414;
      _4514 = _globalLightParams.y;
      _4519 = _variableRateShadingParams.z;
      _4521 = saturate(_4519 * _4512);  // [sem: expr_sat]
      _4522 = _variableRateShadingParams.w;
      _4524 = saturate(_4522 * _4512);  // [sem: expr_sat]
      _4525 = _4414 * 0.4f;
      _4526 = log2(_4186);
      _4527 = log2(_4187);
      _4528 = log2(_4188);
      _4532 = _4474 + _4473;
      _4533 = _4532 - (_4508 * _4429);
      _4534 = _4503 * 1.4142135f;
      _4535 = saturate(asfloat(_4514) * _4512) * _4534;
      _4537 = (_4533 * _4533) * -0.5f;
      _4543 = exp2((_4537 / (_4535 * _4535)) * 1.442695f) / (_4535 * 2.5066283f);
      _4549 = 1.0f - sqrt(saturate((dot(float3(_1712, _1713, _1714), float3(_4386, _4387, _4388)) * 0.5f) + 0.5f));
      _4550 = _4549 * _4549;
      _4556 = (_4503 * 0.25f) * (((_4550 * _4550) * (_4549 * 0.9534794f)) + 0.046520565f);
      if (_4241 == 66) {
        _4559 = (_4525 * _4525) * _4534;
        _4571 = (((exp2((_4537 / (_4559 * _4559)) * 1.442695f) / (_4559 * 2.5066283f)) + _4543) * _4556);
      } else {
        _4571 = (_4556 * _4543);
      }
      _4575 = _4532 - _4429;
      _4584 = 1.0f / ((1.19f / _4480) + (_4480 * 0.36f));
      _4589 = ((_4584 * (0.6f - (_4499 * 0.8f))) + 1.0f) * _4503;
      _4595 = 1.0f - (sqrt(saturate(1.0f - (_4589 * _4589))) * _4480);
      _4596 = _4595 * _4595;
      _4600 = 0.9534794f - ((_4596 * _4596) * (_4595 * 0.9534794f));
      _4601 = _4584 * _4589;
      _4606 = (sqrt(1.0f - (_4601 * _4601)) * 0.5f) / _4480;
      _4618 = ((_4600 * _4600) * (exp2((((_4575 * _4575) * -0.5f) / (_4521 * _4521)) * 1.442695f) / (_4521 * 2.5066283f))) * exp2(-5.741926f - (_4499 * 5.265837f));
      _4622 = _4532 - (_4510 * _4429);
      _4632 = 1.0f - (_4480 * 0.5f);
      _4633 = _4632 * _4632;
      _4637 = (_4633 * _4633) * (0.9534794f - (_4480 * 0.4767397f));
      _4639 = 0.9534794f - _4637;
      _4640 = 0.8f / _4480;
      _4656 = (((_4639 * _4639) * (_4637 + 0.046520565f)) * (exp2((((_4622 * _4622) * -0.5f) / (_4524 * _4524)) * 1.442695f) / (_4524 * 2.5066283f))) * exp2((_4499 * 24.525816f) + -24.208424f);
      _4663 = saturate(_4402);  // [sem: _4402_sat]
      _4673 = -0.0f - _4663;
      _4684 = saturate((_4402 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4689 = max(0.001f, dot(float3(_4186, _4187, _4188), float3(0.3f, 0.59f, 0.11f)));
      _4708 = ((((1.0f - abs(_4402)) - _4684) * 0.33f) + _4684) * 0.07957747f;
      _4710 = (exp2(log2(_4186 / _4689) * (1.0f - _3834)) * _4708) * sqrt(_4186);
      _4712 = (exp2(log2(_4187 / _4689) * (1.0f - _3835)) * _4708) * sqrt(_4187);
      _4714 = (exp2(log2(_4188 / _4689) * (1.0f - _3836)) * _4708) * sqrt(_4188);
      _4721 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4656 * exp2(log2(exp2(_4526)) * _4640)) + (_4618 * exp2(_4606 * _4526))) * _4673)))));
      _4722 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4656 * exp2(log2(exp2(_4527)) * _4640)) + (_4618 * exp2(_4606 * _4527))) * _4673)))));
      _4723 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4656 * exp2(log2(exp2(_4528)) * _4640)) + (_4618 * exp2(_4606 * _4528))) * _4673)))));
      _4733 = -0.0f - min(0.0f, ((_3834 * 0.31830987f) * min(0.0f, (-0.0f - ((_4571 * (lerp(_4460, 1.0f, _4459))) * _4663)))));
      _4734 = -0.0f - min(0.0f, ((_3835 * 0.31830987f) * min(0.0f, (-0.0f - ((_4571 * (lerp(_4461, 1.0f, _4459))) * _4663)))));
      _4735 = -0.0f - min(0.0f, ((_3836 * 0.31830987f) * min(0.0f, (-0.0f - ((_4571 * (lerp(_4462, 1.0f, _4459))) * _4663)))));
      if (!_4410) {
        _4737 = _4721;
        _4738 = _4722;
        _4739 = _4723;
        _4740 = _4733;
        _4741 = _4734;
        _4742 = _4735;
        _4743 = _4710;
        _4744 = _4712;
        _4745 = _4714;
        __defer_4385_4736 = true;
      } else {
        _5201 = _4407;
        _5202 = _4406;
        _5203 = _4721;
        _5204 = _4722;
        _5205 = _4723;
        _5206 = _4733;
        _5207 = _4734;
        _5208 = _4735;
        _5209 = _4710;
        _5210 = _4712;
        _5211 = _4714;
      }
    } else {
      _4737 = 0.0f;
      _4738 = 0.0f;
      _4739 = 0.0f;
      _4740 = 0.0f;
      _4741 = 0.0f;
      _4742 = 0.0f;
      _4743 = 0.0f;
      _4744 = 0.0f;
      _4745 = 0.0f;
      __defer_4385_4736 = true;
    }
    if (__defer_4385_4736) {
      if (!_4411) {
        _4747 = (_4241 == 33);
        _4748 = (_4241 == 53);
        _4749 = or(_4747, _4748);
        bool __defer_4746_4916 = false;
        if (_4749) {
          _4756 = _effectiveMetallicForVelvet;
          _4764 = (saturate(_4401) * 0.31830987f) * (((saturate(1.0f - _4756) + -1.0f) * _4245) + 1.0f);
          _4770 = max(dot(float3(_4186, _4187, _4188), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4771 = sqrt(_4186);
          _4772 = sqrt(_4187);
          _4773 = sqrt(_4188);
          _4774 = _4771 - _4770;
          _4775 = _4772 - _4770;
          _4776 = _4773 - _4770;
          _4783 = saturate(1.0f - (pow(_4404, 4.0f)));  // [sem: expr_sat]
          _4796 = (((_4775 * _4242) + _4770) + ((_4775 * (_4245 - _4242)) * _4783)) * _4243;
          _4799 = saturate(1.0f - saturate(_4407));  // [sem: expr_sat]
          _4800 = _4799 * _4799;
          _4802 = (_4800 * _4800) * _4799;
          _4805 = _4802 * saturate(_4796 * 50.0f);
          _4806 = 1.0f - _4802;
          _4807 = _4806 * _4243;
          _4811 = (_4807 * (((_4774 * _4242) + _4770) + (_4783 * (_4774 * (_4245 - _4242))))) + _4805;
          _4812 = (_4806 * _4796) + _4805;
          _4813 = (_4807 * (((_4776 * _4242) + _4770) + ((_4776 * (_4245 - _4242)) * _4783))) + _4805;
          _4814 = min(_4406, 0.9999f);
          _4815 = _4814 * _4814;
          _4816 = 1.0f - _4815;
          _4828 = (((exp2(((-0.0f - _4815) / (_4816 * _4341)) * 1.442695f) * 4.0f) / (_4816 * _4816)) + 1.0f) / ((_4341 * 12.566371f) + 3.1415927f);
          _4832 = ((_4404 + _4402) - (_4404 * _4402)) * 4.0f;
          _4836 = (_4811 * _4828) / _4832;
          _4837 = (_4812 * _4828) / _4832;
          _4838 = (_4813 * _4828) / _4832;
          _4839 = 1.0f - _4340;
          _4851 = (((_4406 * _4341) - _4406) * _4406) + 1.0f;
          _4855 = (_4341 / ((_4851 * _4851) * 3.1415927f)) * (0.5f / ((((_4404 * _4839) + _4340) * _4401) + (_4404 * ((_4401 * _4839) + _4340))));
          _4871 = saturate(_4402);  // [sem: _4402_sat]
          _4876 = (_4244 * 1.5f) + 2.5f;
          _4877 = _4876 * _4876;
          _4887 = (max(0.0f, (0.3f - _4401)) * 0.25f) * ((exp2(_4877 * -0.48089835f) * 3.0f) + exp2(_4877 * -1.442695f));
          _4912 = (((1.0f - _4245) * 0.4774648f) * saturate(_4244)) * saturate((pow(_4406, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4401))) * 3.0f));
          _4917 = (_4912 * _4771);
          _4918 = (_4912 * _4772);
          _4919 = (_4912 * _4773);
          _4920 = ((((max((_4855 * _4811), 0.0f) - _4836) * _4242) + _4836) * _4871);
          _4921 = ((((max((_4855 * _4812), 0.0f) - _4837) * _4242) + _4837) * _4871);
          _4922 = ((((max((_4855 * _4813), 0.0f) - _4838) * _4242) + _4838) * _4871);
          _4923 = (((_4771 * _3834) * _4887) + _4764);
          _4924 = (((_4772 * _3835) * _4887) + _4764);
          _4925 = (((_4773 * _3836) * _4887) + _4764);
          __defer_4746_4916 = true;
        } else {
          if (or((_4401 > 0.0f), (_4402 > 0.0f))) {
            _4917 = 0.0f;
            _4918 = 0.0f;
            _4919 = 0.0f;
            _4920 = 0.0f;
            _4921 = 0.0f;
            _4922 = 0.0f;
            _4923 = 0.0f;
            _4924 = 0.0f;
            _4925 = 0.0f;
            __defer_4746_4916 = true;
          } else {
            _5201 = _4407;
            _5202 = _4406;
            _5203 = _4737;
            _5204 = _4738;
            _5205 = _4739;
            _5206 = _4740;
            _5207 = _4741;
            _5208 = _4742;
            _5209 = _4743;
            _5210 = _4744;
            _5211 = _4745;
          }
        }
        if (__defer_4746_4916) {
          if (!_4747) {
            bool __defer_4926_5088 = false;
            if (_4748) {
              _5089 = _4740;
              _5090 = _4741;
              _5091 = _4742;
              _5092 = _4743;
              _5093 = _4744;
              _5094 = _4745;
              __defer_4926_5088 = true;
            } else {
              _4928 = saturate(_4401);  // [sem: _4401_sat]
              _4929 = 1.0f - _4341;
              _4930 = 1.0f - _4409;
              _4931 = _4930 * _4930;
              _4934 = ((_4931 * _4931) * _4930) + _4409;
              _4935 = 1.0f - _4928;
              _4936 = _4935 * _4935;
              _4941 = 1.0f - _4404;
              _4942 = _4941 * _4941;
              _4969 = (_4928 * 0.31830987f) * ((((_4409 * ((((_4929 * 34.5f) + -59.0f) * _4929) + 24.5f)) * exp2(-0.0f - (max(((_4929 * 73.2f) + -21.2f), 8.9f) * sqrt(_4406)))) + _4934) + ((((1.0f - ((_4936 * _4936) * (_4935 * 0.75f))) * (1.0f - ((_4942 * _4942) * (_4941 * 0.75f)))) - _4934) * saturate((_4929 * 2.2f) + -0.5f)));
              _4972 = saturate(1.0f - saturate(_4407));  // [sem: expr_sat]
              _4973 = _4972 * _4972;
              _4975 = (_4973 * _4973) * _4972;
              _4978 = _4975 * saturate(_4338 * 50.0f);
              _4979 = 1.0f - _4975;
              _4983 = (_4979 * _4337) + _4978;
              _4984 = (_4979 * _4338) + _4978;
              _4985 = (_4979 * _4339) + _4978;
              if (!(_4241 == 29)) {
                _4987 = saturate(_4402);  // [sem: _4402_sat]
                _4988 = 1.0f - _4340;
                _5000 = (((_4406 * _4341) - _4406) * _4406) + 1.0f;
                _5004 = (_4341 / ((_5000 * _5000) * 3.1415927f)) * (0.5f / ((((_4404 * _4988) + _4340) * _4402) + (_4404 * ((_4402 * _4988) + _4340))));
                _5015 = (max((_5004 * _4983), 0.0f) * _4987);
                _5016 = (max((_5004 * _4984), 0.0f) * _4987);
                _5017 = (max((_5004 * _4985), 0.0f) * _4987);
              } else {
                _5015 = 0.0f;
                _5016 = 0.0f;
                _5017 = 0.0f;
              }
              bool __defer_5014_5060 = false;
              bool __defer_5014_5055 = false;
              if (_4314) {
                if (_4241 == 65) {
                  _5061 = _5015;
                  _5062 = _5016;
                  _5063 = _5017;
                  __defer_5014_5060 = true;
                } else {
                  _5025 = 1.0f - _4346;
                  _5037 = (((_4406 * _4347) - _4406) * _4406) + 1.0f;
                  _5041 = (_4347 / ((_5037 * _5037) * 3.1415927f)) * (0.5f / ((((_4404 * _5025) + _4346) * _4402) + (_4404 * ((_4402 * _5025) + _4346))));
                  _5048 = saturate(_4402) * 0.39990234f;
                  _5056 = ((max((_5041 * _4983), 0.0f) * _5048) + (_5015 * 0.60009766f));
                  _5057 = ((max((_5041 * _4984), 0.0f) * _5048) + (_5016 * 0.60009766f));
                  _5058 = ((max((_5041 * _4985), 0.0f) * _5048) + (_5017 * 0.60009766f));
                  __defer_5014_5055 = true;
                }
              } else {
                _5056 = _5015;
                _5057 = _5016;
                _5058 = _5017;
                __defer_5014_5055 = true;
              }
              if (__defer_5014_5055) {
                if (_4241 == 65) {
                  _5061 = _5056;
                  _5062 = _5057;
                  _5063 = _5058;
                  __defer_5014_5060 = true;
                } else {
                  _5089 = _5056;
                  _5090 = _5057;
                  _5091 = _5058;
                  _5092 = _4969;
                  _5093 = _4969;
                  _5094 = _4969;
                  __defer_4926_5088 = true;
                }
              }
              if (__defer_5014_5060) {
                _5065 = _exposure2.x;
                _5066 = max(1e-06f, _5065);
                _5075 = ((_4928 * 50.265484f) * (pow(_4404, 16.0f))) / (((_5066 * _5066) * 1e+06f) + 1.0f);
                _5162 = ((((_5075 * _4186) - _4969) * _4240) + _4969);
                _5163 = ((((_5075 * _4187) - _4969) * _4240) + _4969);
                _5164 = ((((_5075 * _4188) - _4969) * _4240) + _4969);
                _5165 = _4407;
                _5166 = _4406;
                _5167 = _5061;
                _5168 = _5062;
                _5169 = _5063;
              }
            }
            if (__defer_4926_5088) {
              if (or(_4279, (_4241 == 54))) {
                _5099 = dot(float3(_1712, _1713, _1714), float3(_4276, _4277, _4278)) * 2.0f;
                _5103 = _1712 - (_5099 * _4276);
                _5104 = _1713 - (_5099 * _4277);
                _5105 = _1714 - (_5099 * _4278);
                _5106 = _4386 - _5103;
                _5107 = _4387 - _5104;
                _5108 = _4388 - _5105;
                _5110 = rsqrt(dot(float3(_5106, _5107, _5108), float3(_5106, _5107, _5108)));  // [sem: invLength]
                _5111 = _5106 * _5110;
                _5112 = _5107 * _5110;
                _5113 = _5108 * _5110;
                _5114 = -0.0f - _5103;
                _5115 = -0.0f - _5104;
                _5116 = -0.0f - _5105;
                _5118 = saturate(dot(float3(_4276, _4277, _4278), float3(_5114, _5115, _5116)));  // [sem: expr_sat]
                _5120 = saturate(dot(float3(_4276, _4277, _4278), float3(_5111, _5112, _5113)));  // [sem: expr_sat]
                _5122 = saturate(_4402);  // [sem: _4402_sat]
                _5133 = 1.0f - ((_5120 * _5120) * 0.9f);
                _5136 = (0.03183099f / (_5133 * _5133)) * (0.5f / ((((_5118 * 0.9f) + 0.1f) * _4402) + (_5118 * ((_4402 * 0.9f) + 0.1f))));
                _5162 = _5092;
                _5163 = _5093;
                _5164 = _5094;
                _5165 = dot(float3(_5114, _5115, _5116), float3(_5111, _5112, _5113));
                _5166 = _5120;
                _5167 = (((float(half(max((_5136 * _4186), 0.0f) * _5122)) - _5089) * 0.875f) + _5089);
                _5168 = (((float(half(max((_5136 * _4187), 0.0f) * _5122)) - _5090) * 0.875f) + _5090);
                _5169 = (((float(half(max((_5136 * _4188), 0.0f) * _5122)) - _5091) * 0.875f) + _5091);
              } else {
                _5162 = _5092;
                _5163 = _5093;
                _5164 = _5094;
                _5165 = _4407;
                _5166 = _4406;
                _5167 = _5089;
                _5168 = _5090;
                _5169 = _5091;
              }
            }
          } else {
            _5162 = _4743;
            _5163 = _4744;
            _5164 = _4745;
            _5165 = _4407;
            _5166 = _4406;
            _5167 = _4740;
            _5168 = _4741;
            _5169 = _4742;
          }
          _5191 = select(_4749, _4920, _5167) * _3834;
          _5192 = select(_4749, _4921, _5168) * _3835;
          _5193 = select(_4749, _4922, _5169) * _3836;
          _5201 = _5165;
          _5202 = _5166;
          _5203 = select(_4749, 0.0f, _4737);
          _5204 = select(_4749, 0.0f, _4738);
          _5205 = select(_4749, 0.0f, _4739);
          _5206 = select(_4749, (_5191 + _4917), _5191);
          _5207 = select(_4749, (_5192 + _4918), _5192);
          _5208 = select(_4749, (_5193 + _4919), _5193);
          _5209 = (select(_4749, _4923, (-0.0f - min(-0.0f, (-0.0f - _5162)))) * _3834);
          _5210 = (select(_4749, _4924, (-0.0f - min(-0.0f, (-0.0f - _5163)))) * _3835);
          _5211 = (select(_4749, _4925, (-0.0f - min(-0.0f, (-0.0f - _5164)))) * _3836);
        }
      } else {
        _5201 = _4407;
        _5202 = _4406;
        _5203 = _4737;
        _5204 = _4738;
        _5205 = _4739;
        _5206 = _4740;
        _5207 = _4741;
        _5208 = _4742;
        _5209 = _4743;
        _5210 = _4744;
        _5211 = _4745;
      }
    }
    if (_4369) {
      _5215 = max(0.0f, (0.3f - _4401)) * 0.23190688f;
      _5223 = ((_5215 * _3834) + _5209);
      _5224 = ((_5215 * _3835) + _5210);
      _5225 = ((_5215 * _3836) + _5211);
    } else {
      _5223 = _5209;
      _5224 = _5210;
      _5225 = _5211;
    }
    if (_4248) {
      _5229 = max(0.0f, (0.3f - _4401)) * 0.23190688f;
      _5237 = ((_5229 * _3834) + _5223);
      _5238 = ((_5229 * _3835) + _5224);
      _5239 = ((_5229 * _3836) + _5225);
    } else {
      _5237 = _5223;
      _5238 = _5224;
      _5239 = _5225;
    }
    _5241 = 1.0f - (_5201 * 0.85f);
    bool __defer_5236_5603 = false;
    bool __defer_5236_5590 = false;
    bool __defer_5236_5576 = false;
    if (_4314) {
      _5245 = max(4.0f, _4374);
      _5246 = _5245 * _5245;
      _5248 = exp2(_5246 * -225.4211f);
      _5253 = exp2(_5246 * -29.807749f);
      _5261 = exp2(_5246 * -7.7149463f);
      _5267 = exp2(_5246 * -2.5444357f);
      _5269 = _5267 * 0.007f;
      _5274 = exp2(_5246 * -0.72497237f);
      _5289 = saturate(dot(float3(_4386, _4387, _4388), float3((-0.0f - _3313), (-0.0f - _3314), (-0.0f - _3315))) + 0.3f) * 0.31830987f;
      _5577 = ((_5289 * ((((((_5253 * 0.1f) + (_5248 * 0.233f)) + (_5261 * 0.118f)) + (_5267 * 0.113f)) + (_5274 * 0.358f)) + (exp2(_5246 * -0.19469568f) * 0.078f))) + _5237);
      _5578 = ((_5289 * (((((_5253 * 0.336f) + (_5248 * 0.455f)) + (_5261 * 0.198f)) + _5269) + (_5274 * 0.004f))) + _5238);
      _5579 = ((_5289 * (((_5253 * 0.344f) + (_5248 * 0.649f)) + _5269)) + _5239);
      __defer_5236_5576 = true;
    } else {
      bool __defer_5296_5557 = false;
      if (_4412) {
        _5299 = dot(float3(_4186, _4187, _4188), float3(0.212671f, 0.71516f, 0.072169f)) * _4185;
        _5302 = _5299 + (_1643 - (_5299 * _1643));
        _5309 = (pow(_3834, 1.2f));
        _5310 = (pow(_3835, 1.2f));
        _5311 = (pow(_3836, 1.2f));
        _5317 = saturate(abs(dot(float3(_4386, _4387, _4388), float3(_1594, _1595, _1596))));  // [sem: expr_sat]
        _5326 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5317, _4196, saturate(sqrt(sqrt(_4186)))), 0.0f);
        _5329 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5317, _4196, saturate(sqrt(sqrt(_4187)))), 0.0f);
        _5332 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5317, _4196, saturate(sqrt(sqrt(_4188)))), 0.0f);
        _5341 = min(0.99f, _5326.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5342 = min(0.99f, _5329.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5343 = min(0.99f, _5332.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5344 = min(0.99f, _5326.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5345 = min(0.99f, _5329.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5346 = min(0.99f, _5332.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5347 = _5341 * _5341;
        _5348 = _5342 * _5342;
        _5349 = _5343 * _5343;
        _5350 = _5344 * _5344;
        _5351 = _5345 * _5345;
        _5352 = _5346 * _5346;
        _5353 = _5350 * _5344;
        _5354 = _5351 * _5345;
        _5355 = _5352 * _5346;
        _5356 = 1.0f - _5347;
        _5357 = 1.0f - _5348;
        _5358 = 1.0f - _5349;
        _5368 = _5356 * _5356;
        _5369 = _5357 * _5357;
        _5370 = _5358 * _5358;
        _5371 = _5368 * _5356;
        _5372 = _5369 * _5357;
        _5373 = _5370 * _5358;
        _5381 = min(max(_4196, 0.18f), 0.6f);
        _5382 = _5381 * _5381;
        _5383 = _5382 * 0.25f;
        _5384 = _5382 * 4.0f;
        _5386 = (_5342 + _5341) + _5343;
        _5387 = _5341 / _5386;
        _5388 = _5342 / _5386;
        _5389 = _5343 / _5386;
        _5390 = dot(float3(_5382, _5383, _5384), float3(_5387, _5388, _5389));
        _5391 = _5390 * _5390;
        _5395 = (asin(min(max(dot(float3(_1594, _1595, _1596), float3(_1712, _1713, _1714)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1594, _1595, _1596), float3(_4386, _4387, _4388)), -1.0f), 1.0f))) * 0.5f;
        _5396 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5387, _5388, _5389));
        _5406 = _5396 * _5396;
        _5429 = (_5345 + _5344) + _5346;
        _5433 = dot(float3(_5382, _5383, _5384), float3((_5344 / _5429), (_5345 / _5429), (_5346 / _5429)));
        _5437 = sqrt((_5433 * _5433) + (_5391 * 2.0f));
        _5455 = (_5433 * 3.0f) + (_5390 * 2.0f);
        _5462 = (((_5353 + _5344) * ((_5347 * 0.7f) + 1.0f)) * _5437) / ((_5455 * _5353) + _5344);
        _5463 = (((_5354 + _5345) * ((_5348 * 0.7f) + 1.0f)) * _5437) / ((_5455 * _5354) + _5345);
        _5464 = (((_5355 + _5346) * ((_5349 * 0.7f) + 1.0f)) * _5437) / ((_5455 * _5355) + _5346);
        _5468 = _5395 - (((_5406 * (((_5347 * 4.0f) * _5350) + (_5368 * 2.0f))) * (1.0f - ((_5350 * 2.0f) / _5368))) / _5371);
        _5475 = _5395 - (((_5406 * (((_5348 * 4.0f) * _5351) + (_5369 * 2.0f))) * (1.0f - ((_5351 * 2.0f) / _5369))) / _5372);
        _5482 = _5395 - (((_5406 * (((_5349 * 4.0f) * _5352) + (_5370 * 2.0f))) * (1.0f - ((_5352 * 2.0f) / _5370))) / _5373);
        _5490 = (1.0f - _1592) * 2.1f;
        _5511 = (_1592 * 0.31830987f) * saturate(_4401);
        _5558 = _5309;
        _5559 = _5310;
        _5560 = _5311;
        _5561 = (((_5302 * _4390) * _5309) * ((((((_5353 * _5347) / _5371) + ((_5344 * _5347) / _5356)) * _5490) * exp2((((_5468 * _5468) * -0.5f) / ((_5462 * _5462) + _5391)) * 1.442695f)) + _5203));
        _5562 = (((_5302 * _4391) * _5310) * ((((((_5354 * _5348) / _5372) + ((_5345 * _5348) / _5357)) * _5490) * exp2((((_5475 * _5475) * -0.5f) / ((_5463 * _5463) + _5391)) * 1.442695f)) + _5204));
        _5563 = (((_5302 * _4392) * _5311) * ((((((_5355 * _5349) / _5373) + ((_5346 * _5349) / _5358)) * _5490) * exp2((((_5482 * _5482) * -0.5f) / ((_5464 * _5464) + _5391)) * 1.442695f)) + _5205));
        _5564 = (_5511 * _5309);
        _5565 = (_5511 * _5310);
        _5566 = (_5511 * _5311);
        __defer_5296_5557 = true;
      } else {
        if (_4368) {
          if (_4241 == 97) {
            _5604 = ((_5206 * _4390) * _3834);
            _5605 = ((_5207 * _4391) * _3835);
            _5606 = ((_5208 * _4392) * _3836);
            _5607 = (_5237 * _4390);
            _5608 = (_5238 * _4391);
            _5609 = (_5239 * _4392);
            _5610 = _5203;
            _5611 = _5204;
            _5612 = _5205;
            _5613 = _3834;
            _5614 = _3835;
            _5615 = _3836;
            __defer_5236_5603 = true;
          } else {
            if ((uint)((int)(_4241) + (int)(-105)) < (uint)2) {
              _5558 = _3834;
              _5559 = _3835;
              _5560 = _3836;
              _5561 = _5203;
              _5562 = _5204;
              _5563 = _5205;
              _5564 = _5237;
              _5565 = _5238;
              _5566 = _5239;
              __defer_5296_5557 = true;
            } else {
              if (!(_4374 >= 999.9f)) {
                _5542 = ((max(0.002f, _4374) * 0.4f) / ((_4240 * 100.0f) + 0.1f));
              } else {
                _5542 = 1000.0f;
              }
              _5543 = _5542 * _5542;
              _5553 = (((_4240 * 0.25f) * (0.022082746f / (_5241 * _5241))) * max(0.0f, (0.3f - _4401))) * ((exp2(_5543 * -0.48089835f) * 3.0f) + exp2(_5543 * -1.442695f));
              _5577 = (_5553 + _5237);
              _5578 = (_5553 + _5238);
              _5579 = (_5553 + _5239);
              __defer_5236_5576 = true;
            }
          }
        } else {
          _5577 = _5237;
          _5578 = _5238;
          _5579 = _5239;
          __defer_5236_5576 = true;
        }
      }
      if (__defer_5296_5557) {
        _5591 = ((_5206 * _4390) * _5558);
        _5592 = ((_5207 * _4391) * _5559);
        _5593 = ((_5208 * _4392) * _5560);
        _5594 = (_5564 * _4390);
        _5595 = (_5565 * _4391);
        _5596 = (_5566 * _4392);
        _5597 = _5561;
        _5598 = _5562;
        _5599 = _5563;
        _5600 = _5558;
        _5601 = _5559;
        _5602 = _5560;
        __defer_5236_5590 = true;
      }
    }
    if (__defer_5236_5576) {
      _5580 = _5577 * _4390;
      _5581 = _5578 * _4391;
      _5582 = _5579 * _4392;
      _5584 = (_5206 * _4390) * _3834;
      _5586 = (_5207 * _4391) * _3835;
      _5588 = (_5208 * _4392) * _3836;
      bool __branch_chain_5576;
      if (_4241 == 97) {
        _5604 = _5584;
        _5605 = _5586;
        _5606 = _5588;
        _5607 = _5580;
        _5608 = _5581;
        _5609 = _5582;
        _5610 = _5203;
        _5611 = _5204;
        _5612 = _5205;
        _5613 = _3834;
        _5614 = _3835;
        _5615 = _3836;
        __branch_chain_5576 = true;
      } else {
        _5591 = _5584;
        _5592 = _5586;
        _5593 = _5588;
        _5594 = _5580;
        _5595 = _5581;
        _5596 = _5582;
        _5597 = _5203;
        _5598 = _5204;
        _5599 = _5205;
        _5600 = _3834;
        _5601 = _3835;
        _5602 = _3836;
        if (_4351) {
          _5604 = _5591;
          _5605 = _5592;
          _5606 = _5593;
          _5607 = _5594;
          _5608 = _5595;
          _5609 = _5596;
          _5610 = _5597;
          _5611 = _5598;
          _5612 = _5599;
          _5613 = _5600;
          _5614 = _5601;
          _5615 = _5602;
          __branch_chain_5576 = true;
        } else {
          _5745 = _5594;
          _5746 = _5595;
          _5747 = _5596;
          _5748 = _5597;
          _5749 = _5598;
          _5750 = _5599;
          _5751 = _5591;
          _5752 = _5592;
          _5753 = _5593;
          __branch_chain_5576 = false;
        }
      }
      if (__branch_chain_5576) {
        __defer_5236_5603 = true;
      }
    }
    if (__defer_5236_5590) {
      if (_4351) {
        _5604 = _5591;
        _5605 = _5592;
        _5606 = _5593;
        _5607 = _5594;
        _5608 = _5595;
        _5609 = _5596;
        _5610 = _5597;
        _5611 = _5598;
        _5612 = _5599;
        _5613 = _5600;
        _5614 = _5601;
        _5615 = _5602;
        __defer_5236_5603 = true;
      } else {
        _5745 = _5594;
        _5746 = _5595;
        _5747 = _5596;
        _5748 = _5597;
        _5749 = _5598;
        _5750 = _5599;
        _5751 = _5591;
        _5752 = _5592;
        _5753 = _5593;
      }
    }
    if (__defer_5236_5603) {
      if (and((_121 < 1000.0f), (_3821 == 0.0h))) {
        if (!(abs(_3314) > 0.99f)) {
          _5623 = -0.0f - _3315;
          _5625 = rsqrt(dot(float3(_5623, 0.0f, _3313), float3(_5623, 0.0f, _3313)));  // [sem: invLength]
          _5629 = (_5625 * _5623);
          _5630 = (_5625 * _3313);
        } else {
          _5629 = 1.0f;
          _5630 = 0.0f;
        }
        _5632 = -0.0f - (_3314 * _5630);
        _5635 = (_5630 * _3313) - (_5629 * _3315);
        _5636 = _5629 * _3314;
        _5638 = rsqrt(dot(float3(_5632, _5635, _5636), float3(_5632, _5635, _5636)));  // [sem: invLength]
        _5646 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5629, 0.0f, _5630), float3(_3976, _3977, _3979)), dot(float3((_5638 * _5632), (_5635 * _5638), (_5638 * _5636)), float3(_3976, _3977, _3979))), 0.0f);
        _5650 = _5646.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5651 = _5646.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5652 = _5646.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5654 = rsqrt(dot(float3(_5650, _5651, _5652), float3(_5650, _5651, _5652)));  // [sem: invLength]
        _5658 = (_5650 * _5654) + _4276;
        _5659 = (_5651 * _5654) + _4277;
        _5660 = (_5652 * _5654) + _4278;
        _5662 = rsqrt(dot(float3(_5658, _5659, _5660), float3(_5658, _5659, _5660)));  // [sem: invLength]
        _5663 = _5658 * _5662;
        _5664 = _5659 * _5662;
        _5665 = _5660 * _5662;
        _5677 = abs(((_102 * 2.0f) * _4257) + -1.0f);
        _5678 = abs(1.0f - ((_103 * 2.0f) * _4258));
        _5681 = saturate(_5677 * _5677);  // [sem: expr_sat]
        _5682 = saturate(_5678 * _5678);  // [sem: expr_sat]
        _5696 = dot(float3((-0.0f - _5663), (-0.0f - _5664), (-0.0f - _5665)), float3(_4386, _4387, _4388));
        _5698 = saturate(dot(float3(_5663, _5664, _5665), float3(_1712, _1713, _1714)));  // [sem: expr_sat]
        _5700 = saturate(1.0f - _5201);  // [sem: expr_sat]
        _5701 = _5700 * _5700;
        _5703 = (_5701 * _5701) * _5700;
        _5719 = 1.0f - ((_5202 * _5202) * 0.9999f);
        _5726 = (max((((3.1830987e-05f / (_5719 * _5719)) * (0.5f / ((((_5698 * 0.9999f) + 0.0001f) * _5696) + (_5698 * ((_5696 * 0.9999f) + 0.0001f))))) * (lerp(_5703, 1.0f, 0.08f))), 0.0f) * saturate(_5696)) + (exp2(log2(saturate(dot(float3(_1712, _1713, _1714), float3(_5663, _5664, _5665)))) * 1024.0f) * 50.0f);
        _5731 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5682 * _5682) * (3.0f - (_5682 * 2.0f)))) * (1.0f - ((_5681 * _5681) * (3.0f - (_5681 * 2.0f)))));
        _5745 = _5607;
        _5746 = _5608;
        _5747 = _5609;
        _5748 = _5610;
        _5749 = _5611;
        _5750 = _5612;
        _5751 = ((((_5731 * _4390) * _5613) * _5726) + _5604);
        _5752 = ((((_5731 * _4391) * _5614) * _5726) + _5605);
        _5753 = ((((_5731 * _4392) * _5615) * _5726) + _5606);
      } else {
        _5745 = _5607;
        _5746 = _5608;
        _5747 = _5609;
        _5748 = _5610;
        _5749 = _5611;
        _5750 = _5612;
        _5751 = _5604;
        _5752 = _5605;
        _5753 = _5606;
      }
    }
    _5760 = _5745 + _3822;
    _5761 = _5746 + _3823;
    _5762 = _5747 + _3824;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_117 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1712, _1713, _1714),
          float3(_4386, _4387, _4388),
          float3(float(select(_1666, _204, _3868)), float(select(_1666, _205, _3869)), float(select(_1666, _206, _3870))),
          _4401,
          float3(_3834, _3835, _3836),
          float3(_4390, _4391, _4392));
      _5760 += _rndx_ft.x;
      _5761 += _rndx_ft.y;
      _5762 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5764 = _frameNumber.x;
    _5765 = (uint)((uint)(_5764)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5765)) + (uint)((uint)(_99)))) | (int)((int)((uint)((uint)(_5765)) + (uint)((uint)(_101))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_99) >> 5), ((int)(_101) >> 5))] = float4((half)(half(_5760)), (half)(half(_5761)), (half)(half(_5762)), 1.0f);
    }
    _5780 = ((uint)(_4241 & 24) > (uint)23);
    if (_4317) {
      _5797 = saturate(exp2((_4312 * _4312) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5787 = _cavityParams.z;
      _5797 = select((_5787 > 0.0f), select(_186, 0.0f, _1706), 1.0f);  // [sem: expr_sat]
    }
    _5799 = _cavityParams.x;
    _5804 = _underwaterLightExtinction;
    if (!(_5804 == 0.0f)) {
      _5808 = _atmosphereSeaBaseline;
      _5810 = _viewPos.y;
      _5811 = _underwaterExtinctionStartDepth;
      _5814 = _underwaterExtinctionEndDepth;
      _5819 = saturate(((_5808 - _5811) - _5810) / (_5814 - _5811));  // [sem: expr_sat]
    } else {
      _5819 = 0.0f;  // [sem: expr_sat]
    }
    _5821 = _underwatertExtinctionScale.x;
    _5826 = _exposure0.x;
    _5828 = _inverseExposureBoostMax;
    _5832 = exp2(((-0.0f - ((_5804 * _5819) * _5821)) / min(_5828, max(1.0f, _5826))) * 1.442695f);
    _5845 = select(_4314, 1.0f, (select((_5799 == 0.0f), 1.0f, _5797) * select(and(_185, _5780), (1.0f - _1706), 1.0f)));
    _5849 = min(60000.0f, ((((_3532 * _3269) * _3537) - min(0.0f, (-0.0f - (_5751 * _5832)))) * _5845));
    _5850 = min(60000.0f, ((((_3533 * _3270) * _3537) - min(0.0f, (-0.0f - (_5752 * _5832)))) * _5845));
    _5851 = min(60000.0f, ((((_3534 * _3271) * _3537) - min(0.0f, (-0.0f - (_5753 * _5832)))) * _5845));
    _5853 = _renderParams.x;
    _5854 = 1.0f - _5853;
    _5861 = half((_5853 * _4186) + _5854);
    _5862 = half((_5853 * _4187) + _5854);
    _5863 = half((_5853 * _4188) + _5854);
    _5864 = _4241 & -5;
    if (!or(((uint)((int)(_4241) + (int)(-53)) < (uint)2), (_5864 == 33))) {
      if (_5864 == 51) {
        _5880 = _3821;
        _5881 = saturate(((float(_5861) + float(_5862)) + float(_5863)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5880 = _3821;
        _5881 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5880 = 0.0h;
      _5881 = 1.0f;  // [sem: expr_sat]
    }
    _5882 = float(_5880);
    _5883 = float(_5861);
    _5884 = float(_5862);
    _5885 = float(_5863);
    _5891 = (0.7f / min(max(max(max(_5883, _5884), _5885), 0.01f), 0.7f)) * _5881;
    _5898 = ((_5891 * _5883) + -0.04f) * _5882;
    _5899 = ((_5891 * _5884) + -0.04f) * _5882;
    _5900 = ((_5891 * _5885) + -0.04f) * _5882;
    _5901 = _5898 + 0.04f;
    _5902 = _5899 + 0.04f;
    _5903 = _5900 + 0.04f;
    if (or(_4343, or(_4411, or(_4410, or((_4241 == 33), (_4241 == 53)))))) {
      _5915 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1720), (1.0f - max(0.02f, float(_277)))), 0.0f);
      _5919 = _5915.x;
      _5920 = _5915.y;
    } else {
      _5919 = _3530;
      _5920 = _3531;
    }
    _5924 = (_5919 * _5901) + _5920;
    _5925 = (_5919 * _5902) + _5920;
    _5926 = (_5919 * _5903) + _5920;
    _5928 = (1.0f - _5919) - _5920;
    _5935 = ((0.96f - _5898) * 0.04761905f) + _5901;
    _5936 = ((0.96f - _5899) * 0.04761905f) + _5902;
    _5937 = ((0.96f - _5900) * 0.04761905f) + _5903;
    _5954 = saturate(1.0f - _3816);  // [sem: expr_sat]
    _5955 = (((_5924 * _5935) / (1.0f - (_5928 * _5935))) * _5928) * _5954;
    _5956 = (((_5925 * _5936) / (1.0f - (_5928 * _5936))) * _5928) * _5954;
    _5957 = (((_5926 * _5937) / (1.0f - (_5928 * _5937))) * _5928) * _5954;
    _5968 = float(1.0h - _5880);
    _5978 = half(((_5968 * _5883) * saturate((1.0f - _5924) - _5955)) + _5955);
    _5979 = half(((_5968 * _5884) * saturate((1.0f - _5925) - _5956)) + _5956);
    _5980 = half(((_5968 * _5885) * saturate((1.0f - _5926) - _5957)) + _5957);
    _5981 = (_4241 == 65);
    if (_5981) {
      _5989 = _exposure2.x;
      _5990 = max(1e-06f, _5989);
      _5998 = (exp2(log2(saturate(dot(float3(_4224, _4225, _4226), float3(_1712, _1713, _1714)))) * 16.0f) * 50.265484f) / (((_5990 * _5990) * 1e+06f) + 1.0f);
      _6015 = (((((float(_5978) * _5760) * _5998) - _5760) * _1670) + _5760);
      _6016 = (((((float(_5979) * _5761) * _5998) - _5761) * _1670) + _5761);
      _6017 = (((((float(_5980) * _5762) * _5998) - _5762) * _1670) + _5762);
    } else {
      _6015 = _5760;
      _6016 = _5761;
      _6017 = _5762;
    }
    _6019 = _renderParams2.x;
    if (and(_4314, (_6019 == 0.0f))) {
      _6033 = true;
      _6034 = (half)(exp2((half)((half)(log2(_5978)) * 0.5h)));
      _6035 = (half)(exp2((half)((half)(log2(_5979)) * 0.5h)));
      _6036 = (half)(exp2((half)((half)(log2(_5980)) * 0.5h)));
    } else {
      _6033 = false;
      _6034 = _5978;
      _6035 = _5979;
      _6036 = _5980;
    }
    _6037 = float(_6034);
    _6038 = float(_6035);
    _6039 = float(_6036);
    _6043 = (min(65535.0f, _5748) + _3825) + (_6037 * _6015);
    _6044 = (min(65535.0f, _5749) + _3826) + (_6038 * _6016);
    _6045 = (min(65535.0f, _5750) + _3827) + (_6039 * _6017);
    _6074 = exp2((saturate(_1102) * 20.0f) + -8.0f) + -0.00390625f;
    _6075 = _6074 * select((_1099 < 0.04045f), (_1099 * 0.07739938f), exp2(log2((_1099 + 0.055f) * 0.94786733f) * 2.4f));
    _6076 = _6074 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6077 = _6074 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6090 = ((_6075 * 0.61312f) + (_6076 * 0.33951f)) + (_6077 * 0.04737f);
    _6091 = ((_6075 * 0.0702f) + (_6076 * 0.91636f)) + (_6077 * 0.01345f);
    _6092 = ((_6075 * 0.02062f) + (_6076 * 0.10958f)) + (_6077 * 0.8698f);
    if (_1031) {
      _6098 = (_6090 + _6043);
      _6099 = (_6091 + _6044);
      _6100 = (_6092 + _6045);
    } else {
      _6098 = _6043;
      _6099 = _6044;
      _6100 = _6045;
    }
    _6110 = (_6098 * select(_6033, _6037, 1.0f)) + (_5882 * _5849);
    _6111 = (_6099 * select(_6033, _6038, 1.0f)) + (_5882 * _5850);
    _6112 = (_6100 * select(_6033, _6039, 1.0f)) + (_5882 * _5851);
    if (!or(or(or(_129, _131), _133), _135)) {
      _6114 = QuadReadLaneAt(_6110, 0);
      _6115 = QuadReadLaneAt(_6111, 0);
      _6116 = QuadReadLaneAt(_6112, 0);
      _6117 = QuadReadLaneAt(_6110, 1);
      _6118 = QuadReadLaneAt(_6111, 1);
      _6119 = QuadReadLaneAt(_6112, 1);
      _6123 = QuadReadLaneAt(_6110, 2);
      _6124 = QuadReadLaneAt(_6111, 2);
      _6125 = QuadReadLaneAt(_6112, 2);
      _6129 = QuadReadLaneAt(_6110, 3);
      _6130 = QuadReadLaneAt(_6111, 3);
      _6131 = QuadReadLaneAt(_6112, 3);
      _6139 = ((((_6117 + _6114) + _6123) + _6129) * 0.25f);
      _6140 = ((((_6118 + _6115) + _6124) + _6130) * 0.25f);
      _6141 = ((((_6119 + _6116) + _6125) + _6131) * 0.25f);
    } else {
      _6139 = _6110;
      _6140 = _6111;
      _6141 = _6112;
    }
    [branch]
    if ((((int)(_99) | (int)(_101)) & 1) == 0) {
      _6146 = dot(float3(_6139, _6140, _6141), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_99) >> 1), ((int)(_101) >> 1))] = float4(min(60000.0f, _6139), min(60000.0f, _6140), min(60000.0f, _6141), min(60000.0f, select((_2306 != 0), (-0.0f - _6146), _6146)));
    }
    if (_5780) {
      _6167 = and((_5880 == 0.0h), and(and((_6034 < 0.010002136h), (_6035 < 0.010002136h)), (_6036 < 0.010002136h)));
    } else {
      _6167 = false;
    }
    _6168 = (_4241 == 96);
    if (or(or(_5780, or(_4348, or(_6168, _4314))), and((_121 <= 10.0f), _4343))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_99, _101)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5849)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5850)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5851)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3283)))))));
      _6194 = _enableSpecularBlur;
      bool __defer_6175_6200 = false;
      if (or(_4314, (_6194 != 0))) {
        if (!_5981) {
          __defer_6175_6200 = true;
        } else {
          _6209 = _6098;
          _6210 = _6099;
          _6211 = _6100;
        }
      } else {
        if (or(_6168, _4348)) {
          __defer_6175_6200 = true;
        } else {
          _6209 = _6098;
          _6210 = _6099;
          _6211 = _6100;
        }
      }
      if (__defer_6175_6200) {
        _6209 = (_6098 + _5849);
        _6210 = (_6099 + _5850);
        _6211 = (_6100 + _5851);
      }
    } else {
      _6209 = (_6098 + _5849);
      _6210 = (_6099 + _5850);
      _6211 = (_6100 + _5851);
    }
    if (and(_1031, ((uint)((int)(_4241) + (int)(-51)) > (uint)16))) {
      _6216 = dot(float3(_6090, _6091, _6092), float3(0.212671f, 0.71516f, 0.072169f));
      _6220 = max((max(_6216, 1.0f) / max(_6216, 0.1f)), 0.0f);
      _6231 = ((_6209 - _6090) + (_6220 * _6090));
      _6232 = ((_6210 - _6091) + (_6220 * _6091));
      _6233 = ((_6211 - _6092) + (_6220 * _6092));
    } else {
      _6231 = _6209;
      _6232 = _6210;
      _6233 = _6211;
    }
    _6234 = min(60000.0f, _6231);
    _6235 = min(60000.0f, _6232);
    _6236 = min(60000.0f, _6233);
    if (!_126) {
      [branch]
      if (_6167) {
        _6241 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].x;
        _6242 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].y;
        _6243 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].z;
        _6248 = (_6241 + _6234);
        _6249 = (_6242 + _6235);
        _6250 = (_6243 + _6236);
      } else {
        _6248 = _6234;
        _6249 = _6235;
        _6250 = _6236;
      }
      _6252 = _renderParams.y;
      if (!(_6252 == 0.0f)) {
        _6256 = _exposure3.w;
        _6259 = dot(float3(_6248, _6249, _6250), float3(0.212671f, 0.71516f, 0.072169f));
        _6260 = min((max(0.01f, _6256) * 4096.0f), _6259);
        _6264 = max(1e-09f, _6259);
        _6269 = ((_6260 * _6248) / _6264);
        _6270 = ((_6260 * _6249) / _6264);
        _6271 = ((_6260 * _6250) / _6264);
      } else {
        _6269 = _6248;
        _6270 = _6249;
        _6271 = _6250;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_117 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1643), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6269 *= _rndx_ao;
        _6270 *= _rndx_ao;
        _6271 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_99, _101)] = float4(_6269, _6270, _6271, 1.0f);
    }
  }
}
