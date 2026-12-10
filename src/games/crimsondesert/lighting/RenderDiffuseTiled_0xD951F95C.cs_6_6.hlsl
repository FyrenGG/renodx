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
  half _277;
  half _278;
  half _279;
  half _280;
  half _281;
  int _468;
  half _510;
  half _511;
  half _512;
  half _513;
  half _521;
  half _522;
  half _523;
  half _524;
  int _525;
  int _526;
  float _527;
  float _528;
  bool _639;
  bool _640;
  float _870;
  float _871;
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
  half _1217;
  float _1218;
  float _1219;
  float _1220;
  float _1222;
  half _1223;
  float _1224;
  float _1225;
  float _1226;
  half _1238;
  float _1260;
  float _1579;
  float _1593;
  half _1594;
  float _1595;
  float _1596;
  float _1597;
  int _1598;
  float _1599;
  float _1600;
  float _1601;
  bool _1656;
  bool _1657;
  bool _1660;
  bool _1661;
  bool _1662;
  float _1680;
  float _1691;
  float _1692;
  half _1702;
  half _1703;
  half _1704;
  half _1705;
  half _1706;
  float _1707;
  float _1708;
  float _1720;
  bool _1743;
  float _1752;
  float _1793;
  float _1794;
  float _1882;
  float _1960;
  float _2139;
  float _2140;
  float _2141;
  float _2142;
  int _2143;
  float _2306;
  int _2307;
  float _2364;
  float _2376;
  float _2408;
  float _2495;
  float _2496;
  float _2497;
  float _2498;
  float _2500;
  float _2501;
  float _2502;
  float _2503;
  float _2507;
  float _2508;
  float _2509;
  float _2510;
  float _2511;
  float _2537;
  float _2562;
  bool _2576;
  half _2619;
  int _2620;
  float _2621;
  float _2622;
  float _2623;
  float _2641;
  float _2745;
  float _2764;
  float _2768;
  float _2792;
  float _2898;
  bool _2899;
  float _2900;
  float _2917;
  float _2926;
  float _2943;
  float _3057;
  int _3058;
  int _3059;
  float _3060;
  float _3061;
  float _3062;
  float _3063;
  float _3225;
  float _3226;
  float _3227;
  float _3228;
  float _3309;
  float _3322;
  float _3323;
  float _3324;
  float _3378;
  float _3379;
  float _3443;
  float _3444;
  float _3445;
  float _3514;
  float _3515;
  float _3516;
  float _3531;
  float _3532;
  float _3533;
  float _3534;
  float _3535;
  bool _3597;
  bool _3598;
  float _3636;
  float _3637;
  float _3638;
  float _3639;
  float _3705;
  float _3708;
  float _3709;
  float _3710;
  float _3711;
  float _3746;
  float _3747;
  float _3748;
  float _3763;
  float _3764;
  float _3765;
  float _3766;
  float _3795;
  float _3796;
  float _3797;
  float _3798;
  float _3799;
  half _3806;
  half _3807;
  half _3808;
  half _3809;
  half _3810;
  float _3811;
  float _3817;
  half _3818;
  half _3819;
  half _3820;
  half _3821;
  half _3822;
  float _3823;
  float _3824;
  float _3825;
  float _3826;
  float _3827;
  float _3828;
  half _3869;
  half _3870;
  half _3871;
  float _3886;
  float _3887;
  float _3888;
  float _3912;
  float _3946;
  float _3970;
  float _4035;
  float _4133;
  float _4134;
  float _4135;
  bool _4198;
  bool _4218;
  bool _4220;
  bool _4221;
  float _4244;
  int _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4249;
  float _4296;
  float _4297;
  float _4334;
  float _4341;
  float _4342;
  float _4343;
  bool _4369;
  bool _4372;
  bool _4373;
  float _4390;
  float _4391;
  float _4392;
  float _4432;
  float _4574;
  float _4740;
  float _4741;
  float _4742;
  float _4743;
  float _4744;
  float _4745;
  float _4746;
  float _4747;
  float _4748;
  float _4920;
  float _4921;
  float _4922;
  float _4923;
  float _4924;
  float _4925;
  float _4926;
  float _4927;
  float _4928;
  float _5018;
  float _5019;
  float _5020;
  float _5059;
  float _5060;
  float _5061;
  float _5064;
  float _5065;
  float _5066;
  float _5092;
  float _5093;
  float _5094;
  float _5095;
  float _5096;
  float _5097;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5204;
  float _5205;
  float _5206;
  float _5207;
  float _5208;
  float _5209;
  float _5210;
  float _5211;
  float _5212;
  float _5213;
  float _5214;
  float _5226;
  float _5227;
  float _5228;
  float _5240;
  float _5241;
  float _5242;
  float _5545;
  float _5561;
  float _5562;
  float _5563;
  float _5564;
  float _5565;
  float _5566;
  float _5567;
  float _5568;
  float _5569;
  float _5580;
  float _5581;
  float _5582;
  float _5594;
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
  float _5607;
  float _5608;
  float _5609;
  float _5610;
  float _5611;
  float _5612;
  float _5613;
  float _5614;
  float _5615;
  float _5616;
  float _5617;
  float _5618;
  float _5632;
  float _5633;
  float _5748;
  float _5749;
  float _5750;
  float _5751;
  float _5752;
  float _5753;
  float _5754;
  float _5755;
  float _5756;
  float _5800;
  float _5837;
  float _5838;
  float _5839;
  float _6004;
  float _6005;
  float _6006;
  float _6007;
  float _6008;
  float _6009;
  float _6026;
  float _6319;
  float _6320;
  float _6321;
  half _6360;
  float _6361;
  float _6399;
  float _6400;
  float _6495;
  float _6496;
  float _6497;
  bool _6513;
  half _6514;
  half _6515;
  half _6516;
  float _6578;
  float _6579;
  float _6580;
  float _6619;
  float _6620;
  float _6621;
  bool _6647;
  float _6689;
  float _6690;
  float _6691;
  float _6711;
  float _6712;
  float _6713;
  float _6728;
  float _6729;
  float _6730;
  float _6749;
  float _6750;
  float _6751;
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
  int _208;
  half _222;
  half _223;
  float _228;
  float _229;
  float _233;
  float _235;
  float _242;
  float _243;
  float _244;
  float _246;
  float _249;
  float _250;
  float _251;
  float _252;
  float _259;
  float _260;
  float _261;
  half _283;
  half _284;
  half _285;
  half _286;
  half _290;
  half _291;
  half _292;
  half _308;
  half _309;
  half _310;
  bool _315;
  half _317;
  int _320;
  float _323;
  uint _335;
  uint _343;
  uint _351;
  uint _359;
  uint _367;
  uint _375;
  uint _383;
  uint _391;
  uint _399;
  uint _407;
  uint _415;
  uint _423;
  uint _431;
  uint _439;
  uint _447;
  uint _455;
  float _479;
  int _497;
  int _498;
  float _503;
  float _504;
  int4 _531;
  int _536;
  int _540;
  int _544;
  int _548;
  float _553;
  float _558;
  float _559;
  float _560;
  float _561;
  float _574;
  float _575;
  float _580;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  int _588;
  int _589;
  int _590;
  int _591;
  float _642;
  float _647;
  float _649;
  bool _676;
  int4 _705;
  float _724;
  float _725;
  float _726;
  float _728;
  float _732;
  float _733;
  float _734;
  float _750;
  float _751;
  float _752;
  float _754;
  float _773;
  float _774;
  float _775;
  float _777;
  float _796;
  float _797;
  float _798;
  float _800;
  bool _805;
  float _806;
  float _819;
  float _820;
  float _821;
  float _822;
  float _827;
  float _830;
  float _833;
  float _836;
  float _839;
  int _859;
  float _872;
  float _873;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  float _879;
  bool _888;
  float _905;
  float _906;
  float _907;
  float _908;
  float _909;
  float _910;
  float _915;
  float _916;
  float _917;
  float _918;
  float _922;
  float _931;
  float _932;
  float _933;
  float _934;
  half4 _936;
  uint _946;
  half4 _947;
  uint _960;
  half4 _961;
  half4 _974;
  float4 _988;
  float4 _995;
  float4 _1005;
  float4 _1015;
  bool _1032;
  float _1034;
  float _1036;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  float _1043;
  float _1044;
  float _1045;
  float _1046;
  float _1048;
  float _1049;
  float _1050;
  float _1051;
  float _1053;
  float _1054;
  float _1055;
  float _1056;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  bool _1081;
  bool _1083;
  bool _1087;
  float4 _1094;
  uint _1122;
  int _1124;
  float4 _1131;
  float _1132;
  float _1133;
  float _1142;
  bool _1153;
  bool _1154;
  bool _1155;
  int _1158;
  float _1161;
  float _1164;
  float _1192;
  float _1193;
  float _1195;
  float _1196;
  float _1197;
  float _1211;
  float _1228;
  float _1232;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1247;
  int _1251;
  int _1255;
  float _1261;
  float _1265;
  float _1266;
  float _1267;
  float _1268;
  float _1272;
  float _1278;
  float _1280;
  float _1282;
  float _1284;
  float _1285;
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
  float _1608;
  float _1609;
  float _1610;
  half2 _1612;
  half2 _1619;
  half2 _1628;
  half2 _1637;
  float _1644;
  bool _1648;
  bool _1653;
  float _1665;
  bool _1667;
  bool _1668;
  float _1671;
  bool _1673;
  bool _1675;
  uint _1682;
  half _1693;
  bool _1697;
  int _1709;
  bool _1710;
  bool _1711;
  bool _1712;
  float _1713;
  float _1714;
  float _1715;
  float _1716;
  float _1721;
  int _1722;
  bool _1723;
  float _1754;
  float _1755;
  float _1756;
  float _1758;
  float _1759;
  float _1760;
  float _1762;
  float _1763;
  float _1764;
  float _1766;
  float _1767;
  float _1768;
  float _1780;
  float2 _1787;
  float _1796;
  float _1799;
  float _1800;
  float _1808;
  float _1810;
  float _1811;
  float _1814;
  float _1815;
  int _1818;
  int _1819;
  float _1820;
  float _1821;
  float _1824;
  float _1825;
  float _1826;
  float _1827;
  int4 _1829;
  int _1852;
  float _1873;
  float _1874;
  float _1875;
  float _1877;
  float _1878;
  float _1879;
  float _1888;
  float _1889;
  float _1890;
  float _1891;
  float _1892;
  float _1893;
  float _1897;
  float _1914;
  float _1915;
  float _1918;
  bool _1933;
  float _1935;
  float _1937;
  bool _1941;
  float _1944;
  float _1945;
  float _1946;
  float _1966;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1980;
  float _1993;
  float _1994;
  float _1995;
  float _1996;
  int _1998;
  int _1999;
  int _2000;
  int _2001;
  bool _2023;
  int _2025;
  bool _2027;
  int _2029;
  bool _2031;
  int _2033;
  bool _2035;
  bool _2048;
  bool _2050;
  bool _2059;
  bool _2081;
  int4 _2145;
  float _2164;
  float _2165;
  float _2166;
  float _2168;
  float _2173;
  float _2188;
  float _2189;
  float _2190;
  float _2192;
  float _2197;
  float _2212;
  float _2213;
  float _2214;
  float _2216;
  float _2221;
  float _2236;
  float _2237;
  float _2238;
  float _2240;
  float _2245;
  float _2248;
  float _2265;
  float _2266;
  float _2267;
  float _2268;
  float _2273;
  float _2275;
  float _2277;
  float _2279;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  int _2287;
  int _2288;
  int _2296;
  int _2298;
  float _2309;
  float _2311;
  float _2314;
  float _2317;
  uint _2318;
  half4 _2320;
  uint _2325;
  half4 _2326;
  half4 _2331;
  half4 _2336;
  float _2341;
  float _2350;
  float _2355;
  float _2366;
  float _2368;
  float _2371;
  bool _2372;
  bool _2377;
  float _2378;
  float4 _2381;
  float _2386;
  float _2388;
  float _2390;
  float _2391;
  float _2392;
  float _2393;
  float _2403;
  float _2449;
  float _2450;
  float _2451;
  float _2467;
  float _2468;
  float _2469;
  float _2474;
  float _2490;
  float _2518;
  float _2519;
  float _2520;
  float _2528;
  float _2529;
  float _2530;
  float _2538;
  float _2544;
  float _2554;
  float _2555;
  float _2556;
  float _2557;
  bool _2568;
  bool _2578;
  half _2581;
  uint _2604;
  int _2606;
  float4 _2613;
  float _2614;
  float _2615;
  float _2624;
  float _2625;
  float _2629;
  float _2632;
  float _2644;
  float _2645;
  float _2647;
  float _2648;
  float _2649;
  float _2651;
  float _2652;
  float _2653;
  float _2655;
  float _2656;
  float _2657;
  float _2659;
  float _2660;
  float _2661;
  float _2663;
  float _2667;
  float _2671;
  float _2673;
  float _2681;
  float _2682;
  float _2683;
  float _2684;
  float _2685;
  float _2686;
  float _2687;
  float _2694;
  int _2696;
  bool _2699;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2705;
  float _2707;
  float _2710;
  float _2736;
  float _2747;
  float _2753;
  float _2770;
  float _2774;
  float _2778;
  float _2793;
  float _2794;
  float _2807;
  float _2808;
  float _2809;
  float _2810;
  float _2827;
  float _2828;
  float _2829;
  float _2830;
  float _2850;
  float _2859;
  float _2866;
  float _2868;
  float _2884;
  float _2901;
  float _2902;
  bool _2904;
  float _2922;
  float _2936;
  float _2944;
  int _2945;
  bool _2946;
  float _2953;
  float _2954;
  float _2957;
  float _2958;
  int _2961;
  int _2962;
  float _2963;
  float _2964;
  float _2965;
  float _2966;
  float _2967;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2972;
  float _2975;
  float _2978;
  int4 _2994;
  int _3001;
  float _3030;
  float _3031;
  float _3032;
  float _3033;
  uint _3064;
  half4 _3066;
  float _3079;
  uint _3085;
  half4 _3086;
  float _3099;
  half4 _3109;
  float _3122;
  half4 _3132;
  float _3145;
  float _3163;
  float _3164;
  float _3165;
  float _3174;
  float _3183;
  float _3184;
  float _3186;
  float _3193;
  float _3231;
  float _3233;
  float _3240;
  float _3244;
  float _3245;
  float _3252;
  float _3260;
  float _3270;
  float _3271;
  float _3272;
  float _3284;
  float _3289;
  bool _3290;
  int _3292;
  float _3299;
  float _3311;
  bool _3312;
  float _3313;
  float _3314;
  float _3315;
  float _3316;
  float _3326;
  float _3327;
  float _3328;
  bool _3330;
  float _3331;
  float _3332;
  float _3333;
  float2 _3348;
  float2 _3354;
  float _3361;
  float _3362;
  float _3364;
  float _3372;
  float _3374;
  float _3381;
  float _3384;
  float _3385;
  float _3387;
  float _3392;
  float _3393;
  float _3394;
  float _3395;
  float _3396;
  float _3397;
  float4 _3402;
  float _3406;
  float _3407;
  float _3408;
  float _3410;
  float _3414;
  float _3415;
  float _3416;
  float _3418;
  float2 _3431;
  float _3438;
  float _3451;
  float2 _3456;
  float2 _3461;
  float _3465;
  float _3467;
  float _3484;
  float _3488;
  float _3489;
  float _3490;
  float _3497;
  float2 _3521;
  float _3538;
  float _3540;
  float _3542;
  float _3544;
  float _3545;
  float _3546;
  float _3547;
  float _3568;
  float _3570;
  float _3571;
  float _3572;
  float4 _3578;
  int _3602;
  bool _3608;
  int _3611;
  int _3612;
  float _3618;
  float _3619;
  float4 _3630;
  float _3641;
  float _3643;
  float _3646;
  float _3649;
  float _3662;
  float _3663;
  float _3664;
  float _3669;
  int _3671;
  float _3674;
  float _3685;
  float _3703;
  float _3715;
  bool _3716;
  float _3719;
  float _3767;
  float _3768;
  float _3769;
  float _3774;
  float _3777;
  float _3784;
  float _3785;
  half4 _3830;
  float _3835;
  float _3836;
  float _3837;
  uint _3841;
  float _3857;
  float _3858;
  float _3859;
  float _3861;
  float _3873;
  bool _3874;
  float _3877;
  float _3880;
  float _3881;
  float _3883;
  float _3884;
  float _3891;
  float _3895;
  float _3897;
  float _3901;
  float _3903;
  float _3904;
  float _3907;
  float _3914;
  float _3919;
  float _3921;
  float _3929;
  float _3931;
  float _3935;
  float _3937;
  float _3938;
  float _3941;
  float _3948;
  float _3953;
  float _3955;
  float _3961;
  float _3962;
  float _3963;
  float _3964;
  float _3972;
  float _3974;
  float _3975;
  float _3976;
  float _3977;
  float _3978;
  float _3979;
  float _3980;
  float _3986;
  float _3991;
  float _3993;
  float _3997;
  float _4005;
  float _4012;
  float2 _4040;
  int _4044;
  float _4057;
  float _4058;
  float _4062;
  float _4064;
  float _4080;
  float _4081;
  float _4082;
  float _4098;
  float _4100;
  float _4106;
  float _4114;
  float _4118;
  float _4121;
  float _4127;
  float _4146;
  float _4147;
  float _4155;
  float _4157;
  float _4164;
  float _4165;
  float _4166;
  float _4167;
  float _4183;
  float _4184;
  float _4185;
  float _4187;
  float _4189;
  float _4190;
  float _4191;
  float _4192;
  float _4200;
  float _4201;
  bool _4204;
  bool _4207;
  bool _4215;
  float _4228;
  float _4229;
  float _4230;
  uint16_t _4232;
  bool _4252;
  float _4256;
  float _4257;
  float _4258;
  float _4259;
  float _4261;
  float _4262;
  float _4270;
  float _4275;
  float _4276;
  float _4277;
  float _4279;
  float _4280;
  float _4281;
  float _4282;
  bool _4283;
  float _4287;
  float _4303;
  float _4313;
  float _4314;
  float _4315;
  float _4316;
  int _4317;
  bool _4318;
  bool _4321;
  float _4324;
  float _4335;
  float _4344;
  float _4345;
  bool _4347;
  float _4349;
  float _4350;
  float _4351;
  bool _4352;
  bool _4355;
  float _4378;
  float _4381;
  float _4384;
  float _4385;
  float _4387;
  float _4388;
  float _4393;
  float _4394;
  float _4395;
  float _4396;
  float _4397;
  float _4398;
  float _4400;
  float _4401;
  float _4402;
  float _4403;
  float _4404;
  float _4405;
  float _4407;
  float _4409;
  float _4410;
  float _4412;
  bool _4413;
  bool _4414;
  bool _4415;
  float _4417;
  float _4419;
  int _4423;
  int _4427;
  float _4446;
  float _4450;
  float4 _4455;
  float _4462;
  float _4463;
  float _4464;
  float _4465;
  float _4476;
  float _4477;
  float _4483;
  float _4487;
  float _4488;
  float _4489;
  float _4493;
  float _4494;
  float _4495;
  float _4502;
  float _4506;
  float _4511;
  float _4513;
  float _4515;
  int _4517;
  float _4522;
  float _4524;
  float _4525;
  float _4527;
  float _4528;
  float _4529;
  float _4530;
  float _4531;
  float _4535;
  float _4536;
  float _4537;
  float _4538;
  float _4540;
  float _4546;
  float _4552;
  float _4553;
  float _4559;
  float _4562;
  float _4578;
  float _4587;
  float _4592;
  float _4598;
  float _4599;
  float _4603;
  float _4604;
  float _4609;
  float _4621;
  float _4625;
  float _4635;
  float _4636;
  float _4640;
  float _4642;
  float _4643;
  float _4659;
  float _4666;
  float _4676;
  float _4687;
  float _4692;
  float _4711;
  float _4713;
  float _4715;
  float _4717;
  float _4724;
  float _4725;
  float _4726;
  float _4736;
  float _4737;
  float _4738;
  bool _4750;
  bool _4751;
  bool _4752;
  float _4759;
  float _4767;
  float _4773;
  float _4774;
  float _4775;
  float _4776;
  float _4777;
  float _4778;
  float _4779;
  float _4786;
  float _4799;
  float _4802;
  float _4803;
  float _4805;
  float _4808;
  float _4809;
  float _4810;
  float _4814;
  float _4815;
  float _4816;
  float _4817;
  float _4818;
  float _4819;
  float _4831;
  float _4835;
  float _4839;
  float _4840;
  float _4841;
  float _4842;
  float _4854;
  float _4858;
  float _4874;
  float _4879;
  float _4880;
  float _4890;
  float _4915;
  float _4931;
  float _4932;
  float _4933;
  float _4934;
  float _4937;
  float _4938;
  float _4939;
  float _4944;
  float _4945;
  float _4972;
  float _4975;
  float _4976;
  float _4978;
  float _4981;
  float _4982;
  float _4986;
  float _4987;
  float _4988;
  float _4990;
  float _4991;
  float _5003;
  float _5007;
  float _5028;
  float _5040;
  float _5044;
  float _5051;
  float _5068;
  float _5069;
  float _5078;
  float _5102;
  float _5106;
  float _5107;
  float _5108;
  float _5109;
  float _5110;
  float _5111;
  float _5113;
  float _5114;
  float _5115;
  float _5116;
  float _5117;
  float _5118;
  float _5119;
  float _5121;
  float _5123;
  float _5125;
  float _5136;
  float _5139;
  float _5194;
  float _5195;
  float _5196;
  float _5218;
  float _5232;
  float _5244;
  float _5248;
  float _5249;
  float _5251;
  float _5256;
  float _5264;
  float _5270;
  float _5272;
  float _5277;
  float _5292;
  float _5302;
  float _5305;
  float _5312;
  float _5313;
  float _5314;
  float _5320;
  float2 _5329;
  float2 _5332;
  float2 _5335;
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
  float _5359;
  float _5360;
  float _5361;
  float _5371;
  float _5372;
  float _5373;
  float _5374;
  float _5375;
  float _5376;
  float _5384;
  float _5385;
  float _5386;
  float _5387;
  float _5389;
  float _5390;
  float _5391;
  float _5392;
  float _5393;
  float _5394;
  float _5398;
  float _5399;
  float _5409;
  float _5432;
  float _5436;
  float _5440;
  float _5458;
  float _5465;
  float _5466;
  float _5467;
  float _5471;
  float _5478;
  float _5485;
  float _5493;
  float _5514;
  float _5546;
  float _5556;
  float _5583;
  float _5584;
  float _5585;
  float _5587;
  float _5589;
  float _5591;
  float _5626;
  float _5628;
  float _5635;
  float _5638;
  float _5639;
  float _5641;
  float4 _5649;
  float _5653;
  float _5654;
  float _5655;
  float _5657;
  float _5661;
  float _5662;
  float _5663;
  float _5665;
  float _5666;
  float _5667;
  float _5668;
  float _5680;
  float _5681;
  float _5684;
  float _5685;
  float _5699;
  float _5701;
  float _5703;
  float _5704;
  float _5706;
  float _5722;
  float _5729;
  float _5734;
  float _5763;
  float _5764;
  float _5765;
  int _5767;
  uint _5768;
  bool _5783;
  float _5790;
  float _5802;
  float _5822;
  float _5824;
  float _5828;
  float _5831;
  float _5832;
  float _5834;
  float _5835;
  float _5845;
  float _5848;
  float _5849;
  float _5853;
  float _5860;
  float _5861;
  float _5862;
  float _5863;
  float _5864;
  float _5881;
  float _5882;
  float _5883;
  float _5884;
  float _5885;
  float _5886;
  float _5887;
  float _5888;
  float _5889;
  float _5890;
  float _5891;
  float _5892;
  float _5893;
  float _5918;
  float _5919;
  float _5920;
  float _5921;
  float _5934;
  float _5935;
  float _5936;
  float _5937;
  float _5938;
  float _5939;
  float _5940;
  float _5942;
  float _5947;
  float _5949;
  float _5952;
  float _5955;
  float _5966;
  float _5967;
  float _5973;
  float _5984;
  float _6011;
  float _6015;
  float _6017;
  float _6018;
  float _6021;
  float _6028;
  float _6033;
  float _6035;
  float _6039;
  bool _6056;
  float _6057;
  float _6059;
  float _6060;
  float _6061;
  float _6070;
  float _6071;
  float _6081;
  float _6084;
  float _6090;
  float _6100;
  float _6106;
  float _6107;
  float _6108;
  float _6115;
  float _6117;
  float _6121;
  float _6122;
  float _6123;
  float _6127;
  float _6128;
  float _6129;
  float _6130;
  float _6132;
  float _6133;
  float _6138;
  float _6139;
  float _6140;
  float _6141;
  float _6142;
  float _6143;
  float _6144;
  float _6145;
  float _6146;
  float _6147;
  float _6148;
  float _6180;
  float _6181;
  float _6182;
  float _6183;
  float _6202;
  float _6203;
  float _6204;
  float _6205;
  float _6226;
  float _6227;
  float _6232;
  float _6241;
  float _6243;
  float _6248;
  float _6255;
  float _6256;
  float _6257;
  float _6270;
  float _6271;
  float _6272;
  float _6276;
  float _6280;
  float _6296;
  float _6297;
  float _6298;
  float _6299;
  float _6301;
  float _6306;
  float _6308;
  float _6311;
  float _6322;
  float _6329;
  float _6330;
  float _6331;
  float _6333;
  float _6334;
  half _6341;
  half _6342;
  half _6343;
  int _6344;
  float _6362;
  float _6363;
  float _6364;
  float _6365;
  float _6371;
  float _6378;
  float _6379;
  float _6380;
  float _6381;
  float _6382;
  float _6383;
  float2 _6395;
  float _6404;
  float _6405;
  float _6406;
  float _6408;
  float _6415;
  float _6416;
  float _6417;
  float _6434;
  float _6435;
  float _6436;
  float _6437;
  float _6448;
  half _6458;
  half _6459;
  half _6460;
  bool _6461;
  float _6469;
  float _6470;
  float _6478;
  float _6499;
  float _6517;
  float _6518;
  float _6519;
  float _6523;
  float _6524;
  float _6525;
  float _6554;
  float _6555;
  float _6556;
  float _6557;
  float _6570;
  float _6571;
  float _6572;
  float _6590;
  float _6591;
  float _6592;
  float _6594;
  float _6595;
  float _6596;
  float _6597;
  float _6598;
  float _6599;
  float _6603;
  float _6604;
  float _6605;
  float _6609;
  float _6610;
  float _6611;
  float _6626;
  bool _6648;
  int _6674;
  float _6696;
  float _6700;
  float _6714;
  float _6715;
  float _6716;
  float _6721;
  float _6722;
  float _6723;
  float _6732;
  float _6736;
  float _6739;
  float _6740;
  float _6744;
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
    _208 = _115.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_208 == 24)) {
      _222 = ((half)(_177 * 2.0h)) + -1.0h;
      _223 = ((half)(_181 * 2.0h)) + -1.0h;
      _228 = float(_222 + _223) * 0.5f;
      _229 = float(_222 - _223) * 0.5f;
      _233 = (1.0f - abs(_228)) - abs(_229);
      _235 = rsqrt(dot(float3(_228, _229, _233), float3(_228, _229, _233)));  // [sem: invLength]
      _242 = float(_204);
      _243 = float(_205);
      _244 = float(_206);
      _246 = select((_206 >= 0.0h), 1.0f, -1.0f);
      _249 = -0.0f - (1.0f / (_246 + _244));
      _250 = _243 * _249;
      _251 = _250 * _242;
      _252 = _246 * _242;
      _259 = float(half(_235 * _228));
      _260 = float(half(_235 * _229));
      _261 = float(half(_235 * _233));
      _277 = (half)(half(((float)((uint)((uint)(_144.z & 255)))) * 0.003921569f));
      _278 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_144.z)) >> 8) & 255)))) * 0.003921569f));
      _279 = (half)(half(mad(_261, _242, mad(_260, _251, (_259 * (((_252 * _242) * _249) + 1.0f))))));
      _280 = (half)(half(mad(_261, _243, mad(_260, ((_250 * _243) + _246), ((_259 * _246) * _251)))));
      _281 = (half)(half(mad(_261, _244, mad(_260, (-0.0f - _243), (-0.0f - (_252 * _259))))));
    } else {
      _277 = _181;
      _278 = _177;
      _279 = _204;
      _280 = _205;
      _281 = _206;
    }
    _283 = rsqrt((half)(dot(half3(_279, _280, _281), half3(_279, _280, _281))));  // [sem: invLength]
    _284 = _283 * _279;
    _285 = _283 * _280;
    _286 = _283 * _281;
    _290 = saturate((half)(_159 * _159));  // [sem: expr_sat]
    _291 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    _292 = saturate((half)(_168 * _168));  // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_291 * 0.3395996h)) + ((half)(_290 * 0.61328125h)))) + ((half)(_292 * 0.04736328h))));
    _309 = saturate((half)(((half)(((half)(_291 * 0.9165039h)) + ((half)(_290 * 0.07019043h)))) + ((half)(_292 * 0.013450623h))));
    _310 = saturate((half)(((half)(((half)(_291 * 0.109558105h)) + ((half)(_290 * 0.020614624h)))) + ((half)(_292 * 0.8696289h))));
    bool __defer_276_509 = false;
    if ((uint)((int)(_117) + (int)(-65)) < (uint)2) {
      _510 = _172;
      _511 = _204;
      _512 = _205;
      _513 = _206;
      __defer_276_509 = true;
    } else {
      _315 = (_117 == 29);
      _317 = select(or((_117 == 24), _315), 0.0f, _172);
      if (_315) {
        _320 = _frameNumber.x;
        _323 = _bufferSizeAndInvSize.x;
        _335 = (uint)((uint)((_323 * ((float)((int)(_101)))) + ((float)((int)(_99))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_320)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_320)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_320)) >> 5) + (int)(-939442524))));
        _343 = (uint)((uint)((((int)((uint)((uint)((uint)(_335)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_335)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_335)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_320));
        _351 = (uint)((uint)((((int)((uint)((uint)((uint)(_343)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_343)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_343)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_335));
        _359 = (uint)((uint)((((int)((uint)((uint)((uint)(_351)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_351)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_351)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_343));
        _367 = (uint)((uint)((((int)((uint)((uint)((uint)(_359)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_359)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_359)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_351));
        _375 = (uint)((uint)((((int)((uint)((uint)((uint)(_367)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_367)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_367)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_359));
        _383 = (uint)((uint)((((int)((uint)((uint)((uint)(_375)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_375)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_375)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_367));
        _391 = (uint)((uint)((((int)((uint)((uint)((uint)(_383)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_383)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_383)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_375));
        _399 = (uint)((uint)((((int)((uint)((uint)((uint)(_391)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_391)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_391)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_383));
        _407 = (uint)((uint)((((int)((uint)((uint)((uint)(_399)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_399)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_399)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_391));
        _415 = (uint)((uint)((((int)((uint)((uint)((uint)(_407)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_407)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_407)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_399));
        _423 = (uint)((uint)((((int)((uint)((uint)((uint)(_415)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_415)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_415)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_407));
        _431 = (uint)((uint)((((int)((uint)((uint)((uint)(_423)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_423)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_423)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_415));
        _439 = (uint)((uint)((((int)((uint)((uint)((uint)(_431)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_431)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_431)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_423));
        _447 = (uint)((uint)((((int)((uint)((uint)((uint)(_439)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_439)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_439)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_431));
        _455 = (uint)((uint)((((int)((uint)((uint)((uint)(_447)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_447)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_447)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_439));
        if ((_447 & 16777215) == 0) {
          _468 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_455)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_455)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_455)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_447))));
        } else {
          _468 = _447;
        }
        _479 = _bufferSizeAndInvSize.y;
        _497 = (int)(min(max(((((saturate(1.0f - (_121 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_468)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_323 * 0.5f) + -2.0f)));
        _498 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_479 * 0.5f) + -2.0f)));
        _503 = _bufferSizeAndInvSize.z;
        _504 = _bufferSizeAndInvSize.w;
        _521 = _317;
        _522 = _284;
        _523 = _285;
        _524 = _286;
        _525 = _497;
        _526 = _498;
        _527 = ((_503 * 2.0f) * (((float)((int)(_497))) + 0.5f));
        _528 = ((_504 * 2.0f) * (((float)((int)(_498))) + 0.5f));
      } else {
        _510 = _317;
        _511 = _284;
        _512 = _285;
        _513 = _286;
        __defer_276_509 = true;
      }
    }
    if (__defer_276_509) {
      _521 = _510;
      _522 = _511;
      _523 = _512;
      _524 = _513;
      _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1))) >> 1);
      _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _527 = _109;
      _528 = _110;
    }
    _531 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_527, _528));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _536 = (uint)((uint)(_531.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _540 = (uint)((uint)(_531.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _544 = (uint)((uint)(_531.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _548 = (uint)((uint)(_531.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _553 = _nearFarProj.x;
    _558 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.w & 16777215)))) * 5.960465e-08f));
    _559 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.z & 16777215)))) * 5.960465e-08f));
    _560 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.x & 16777215)))) * 5.960465e-08f));
    _561 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.y & 16777215)))) * 5.960465e-08f));
    _574 = _temporalReprojectionParams.y;
    _575 = (max(0.0f, (_121 + -1.0f)) * 0.05f) * _574;
    _580 = max(0.0f, (abs(_121 - _558) - _575));
    _581 = max(0.0f, (abs(_121 - _559) - _575));
    _582 = max(0.0f, (abs(_121 - _560) - _575));
    _583 = max(0.0f, (abs(_121 - _561) - _575));
    _584 = _580 * _580;
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _536 & 127;
    _589 = _540 & 127;
    _590 = _544 & 127;
    _591 = _548 & 127;
    bool __defer_520_636 = false;
    if ((uint)_117 > (uint)11) {
      if (!or((_117 == 40), or(((uint)_117 < (uint)21), (_117 == 107)))) {
        __defer_520_636 = true;
      } else {
        _639 = true;
        _640 = true;
      }
    } else {
      if (!(_208 == 6)) {
        __defer_520_636 = true;
      } else {
        _639 = true;
        _640 = true;
      }
    }
    if (__defer_520_636) {
      _639 = false;
      _640 = (_117 == 29);
    }
    _642 = _121 * _121;
    _647 = (_642 * 0.2f) + 1.0f;
    _649 = select(_640, -7.213475f, -72.13475f) * (1.0f / ((select(_640, 0.05f, 0.01f) * _642) + 1.0f));
    _676 = or((_208 == 66), (_117 == 52));
    _705 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_527, _528));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _724 = min(1.0f, ((((float)((uint)((uint)(_705.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _725 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _726 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _728 = rsqrt(dot(float3(_724, _725, _726), float3(_724, _725, _726)));  // [sem: invLength]
    _732 = float(_522);
    _733 = float(_523);
    _734 = float(_524);
    _750 = min(1.0f, ((((float)((uint)((uint)(_705.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _751 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _752 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _754 = rsqrt(dot(float3(_750, _751, _752), float3(_750, _751, _752)));  // [sem: invLength]
    _773 = min(1.0f, ((((float)((uint)((uint)(_705.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _774 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _775 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _777 = rsqrt(dot(float3(_773, _774, _775), float3(_773, _774, _775)));  // [sem: invLength]
    _796 = min(1.0f, ((((float)((uint)((uint)(_705.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _797 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _798 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _800 = rsqrt(dot(float3(_796, _797, _798), float3(_796, _797, _798)));  // [sem: invLength]
    _805 = (_117 == 29);
    _806 = select(_805, 8192.0f, 256.0f);
    _819 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_728 * _724), (_728 * _725), (_728 * _726))))) * _806);
    _820 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_754 * _750), (_754 * _751), (_754 * _752))))) * _806);
    _821 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_777 * _773), (_777 * _774), (_777 * _775))))) * _806);
    _822 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_800 * _796), (_800 * _797), (_800 * _798))))) * _806);
    _827 = 1.0f / max(1e-06f, (((_820 + _819) + _821) + _822));
    _830 = ((select(or((_558 > 1e+06f), (_584 > _647)), 0.0f, exp2(_649 * _584)) * ((float)((bool)(!(_676 ^ or(((_536 & 126) == 66), (_588 == 52))))))) * _819) * _827;
    _833 = ((select(or((_559 > 1e+06f), (_585 > _647)), 0.0f, exp2(_649 * _585)) * ((float)((bool)(!(_676 ^ or(((_540 & 126) == 66), (_589 == 52))))))) * _820) * _827;
    _836 = ((select(or((_560 > 1e+06f), (_586 > _647)), 0.0f, exp2(_649 * _586)) * ((float)((bool)(!(_676 ^ or(((_544 & 126) == 66), (_590 == 52))))))) * _821) * _827;
    _839 = ((select(or((_561 > 1e+06f), (_587 > _647)), 0.0f, exp2(_649 * _587)) * ((float)((bool)(!(_676 ^ or(((_548 & 126) == 66), (_591 == 52))))))) * _822) * _827;
    if (_805) {
      _870 = abs(((((float)((int)(_99))) * 0.5f) + -0.25f) - ((float)((int)(_525))));
      _871 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_526))));
    } else {
      _859 = _frameNumber.x;
      _870 = (((float)((uint)((uint)((uint)((uint)(_99)) - (uint)((uint)((uint)(_525)) << 1)) - (uint)((uint)(_859 & 1))))) * 0.5f);
      _871 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_526)) << 1)) - (uint)((uint)(((uint)((uint)(_859)) >> 1) & 1))))) * 0.5f);
    }
    _872 = saturate(_870);  // [sem: _870_sat]
    _873 = saturate(_871);  // [sem: _871_sat]
    _874 = 1.0f - _872;
    _875 = 1.0f - _873;
    _876 = _875 * _874;
    _877 = _875 * _872;
    _878 = _874 * _873;
    _879 = _873 * _872;
    _888 = and((_117 != 29), and((_839 == 0.0f), and((_836 == 0.0f), and((_830 == 0.0f), (_833 == 0.0f)))));
    _905 = saturate(_876 * select(_888, ((float)((bool)(_558 < 1e+06f))), _830));  // [sem: expr_sat]
    _906 = saturate(_877 * select(_888, ((float)((bool)(_559 < 1e+06f))), _833));  // [sem: expr_sat]
    _907 = saturate(_878 * select(_888, ((float)((bool)(_560 < 1e+06f))), _836));  // [sem: expr_sat]
    _908 = saturate(_879 * select(_888, ((float)((bool)(_561 < 1e+06f))), _839));  // [sem: expr_sat]
    _909 = dot(float4(_905, _906, _907, _908), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _910 = max(0.0f, _909);
    _915 = saturate(_905 / _910);  // [sem: expr_sat]
    _916 = saturate(_906 / _910);  // [sem: expr_sat]
    _917 = saturate(_907 / _910);  // [sem: expr_sat]
    _918 = saturate(_908 / _910);  // [sem: expr_sat]
    _922 = (float)((bool)(and(or(or(or((_591 == 40), or((_591 == 6), or((_591 == 107), ((uint)((int)(_591) + (int)(-12)) < (uint)9)))), or(or((_590 == 40), or((_590 == 6), or((_590 == 107), ((uint)((int)(_590) + (int)(-12)) < (uint)9)))), or(or((_588 == 40), or((_588 == 6), or((_588 == 107), ((uint)((int)(_588) + (int)(-12)) < (uint)9)))), or((_589 == 40), or((_589 == 6), or((_589 == 107), ((uint)((int)(_589) + (int)(-12)) < (uint)9))))))), _639), (_909 < 0.0001f))));
    _931 = ((_876 - _915) * _922) + _915;
    _932 = ((_877 - _916) * _922) + _916;
    _933 = ((_878 - _917) * _922) + _917;
    _934 = ((_879 - _918) * _922) + _918;
    _936 = __3__36__0__0__g_diffuseResult.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _946 = (uint)((uint)(_525)) + (uint)(1);
    _947 = __3__36__0__0__g_diffuseResult.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _960 = (uint)((uint)(_526)) + (uint)(1);
    _961 = __3__36__0__0__g_diffuseResult.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _974 = __3__36__0__0__g_diffuseResult.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _988 = __3__36__0__0__g_specularResult.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _995 = __3__36__0__0__g_specularResult.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1005 = __3__36__0__0__g_specularResult.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1015 = __3__36__0__0__g_specularResult.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1032 = or(((uint)((int)(_117) + (int)(-27)) < (uint)2), or((_117 == 26), or(((uint)((int)(_117) + (int)(-105)) < (uint)2), _186)));
    _1034 = (_109 * 2.0f) + -1.0f;
    _1036 = 1.0f - (_110 * 2.0f);
    _1038 = _invViewProjRelative[0].x;
    _1039 = _invViewProjRelative[1].x;
    _1040 = _invViewProjRelative[2].x;
    _1041 = _invViewProjRelative[3].x;
    _1043 = _invViewProjRelative[0].y;
    _1044 = _invViewProjRelative[1].y;
    _1045 = _invViewProjRelative[2].y;
    _1046 = _invViewProjRelative[3].y;
    _1048 = _invViewProjRelative[0].z;
    _1049 = _invViewProjRelative[1].z;
    _1050 = _invViewProjRelative[2].z;
    _1051 = _invViewProjRelative[3].z;
    _1053 = _invViewProjRelative[0].w;
    _1054 = _invViewProjRelative[1].w;
    _1055 = _invViewProjRelative[2].w;
    _1056 = _invViewProjRelative[3].w;
    _1072 = mad(_1051, _120, mad(_1046, _1036, (_1041 * _1034))) + _1056;
    _1073 = (mad(_1048, _120, mad(_1043, _1036, (_1038 * _1034))) + _1053) / _1072;
    _1074 = (mad(_1049, _120, mad(_1044, _1036, (_1039 * _1034))) + _1054) / _1072;
    _1075 = (mad(_1050, _120, mad(_1045, _1036, (_1040 * _1034))) + _1055) / _1072;
    _1077 = rsqrt(dot(float3(_1073, _1074, _1075), float3(_1073, _1074, _1075)));  // [sem: invLength]
    _1078 = _1077 * _1073;
    _1079 = _1077 * _1074;
    _1080 = _1077 * _1075;
    _1081 = (_117 == 33);
    _1083 = (_117 == 53);
    _1087 = (_117 == 54);
    if (or(or(_1087, or((_208 == 64), or(_1083, or(_1081, _676)))), or((_117 == 55), _1032))) {
      _1094 = __3__36__0__0__g_character.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_character_load]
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
    bool __defer_1099_1119 = false;
    if (!_1081) {
      if (_1083) {
        if ((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 224) == 0) {
          _1146 = 51;
          _1147 = _521;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
        } else {
          __defer_1099_1119 = true;
        }
      } else {
        if (_1087) {
          if ((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0) {
            _1146 = 51;
            _1147 = _521;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
          } else {
            _1146 = 54;
            _1147 = _521;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
          }
        } else {
          _1146 = _117;
          _1147 = _521;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
        }
      }
    } else {
      __defer_1099_1119 = true;
    }
    if (__defer_1099_1119) {
      _1122 = (uint)((_1102 * 255.0f) + 0.5f);
      _1124 = ((uint)((uint)(_1122)) >> 5) & 7;
      if (!(_1124 == 0)) {
        _1131 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1124) + (int)(1)))];
        _1132 = _1131.x;
        _1133 = _1131.y;
        _1137 = min((1.0f - _1133), _1132);
        _1138 = (((float)((uint)((uint)(_1122 & 31)))) * 0.032258064f);
        _1139 = _1133;
        _1140 = _1132;
      } else {
        _1137 = 0.0f;
        _1138 = 0.0f;
        _1139 = 0.0f;
        _1140 = 0.0f;
      }
      _1142 = _effectiveMetallicForVelvet;
      _1146 = _117;
      _1147 = (half)(half(_1142 * _1140));
      _1148 = _1137;
      _1149 = _1138;
      _1150 = _1139;
      _1151 = _1140;
    }
    _1153 = ((_1146 & 126) == 66);
    _1154 = (_1146 == 52);
    _1155 = or(_1154, _1153);
    bool __defer_1145_1221 = false;
    bool __defer_1145_1215 = false;
    bool __defer_1145_1188 = false;
    bool __defer_1145_1178 = false;
    if (_1155) {
      _1158 = _frameNumber.x;
      _1161 = (float)((uint)((uint)(((int)((uint)((uint)(_1158)) * (uint)(73))) & 127)));
      _1164 = float(_1147);
      bool __defer_1156_1177 = false;
      if (or(_1154, (_1146 == 67))) {
        if (!(_1164 > (frac(frac(dot(float2(((_1161 * 32.665f) + _102), ((_1161 * 11.815f) + _103)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1154) {
            _1189 = 1.0f;
            __defer_1145_1188 = true;
          } else {
            __defer_1156_1177 = true;
          }
        } else {
          _1593 = _1164;
          _1594 = 0.0h;
          _1595 = _732;
          _1596 = _733;
          _1597 = _734;
          _1598 = 51;
          _1599 = 0.0f;
          _1600 = 0.0f;
          _1601 = 0.0f;
        }
      } else {
        __defer_1156_1177 = true;
      }
      if (__defer_1156_1177) {
        if (_1153) {
          _1216 = _1164;
          _1217 = 0.0h;
          _1218 = ((_1100 * 2.0f) + -1.0f);
          _1219 = ((_1101 * 2.0f) + -1.0f);
          _1220 = ((_1102 * 2.0f) + -1.0f);
          __defer_1145_1215 = true;
        } else {
          _1179 = _1164;
          _1180 = 0.0h;
          __defer_1145_1178 = true;
        }
      }
    } else {
      _1179 = 0.0f;
      _1180 = _1147;
      __defer_1145_1178 = true;
    }
    if (__defer_1145_1178) {
      if (_1154) {
        _1189 = _1179;
        __defer_1145_1188 = true;
      } else {
        _1216 = _1179;
        _1217 = _1180;
        _1218 = _732;
        _1219 = _733;
        _1220 = _734;
        __defer_1145_1215 = true;
      }
    }
    if (__defer_1145_1188) {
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
      _1223 = 0.0h;
      _1224 = (_1211 * _1208);
      _1225 = (_1211 * _1209);
      _1226 = (_1211 * _1197);
      __defer_1145_1221 = true;
    }
    if (__defer_1145_1215) {
      if (_1155) {
        _1222 = _1216;
        _1223 = _1217;
        _1224 = _1218;
        _1225 = _1219;
        _1226 = _1220;
        __defer_1145_1221 = true;
      } else {
        _1593 = _1216;
        _1594 = _1217;
        _1595 = _1218;
        _1596 = _1219;
        _1597 = _1220;
        _1598 = _1146;
        _1599 = 0.0f;
        _1600 = 0.0f;
        _1601 = 0.0f;
      }
    }
    if (__defer_1145_1221) {
      _1228 = _renderParams.z;
      if (!(_1228 > 0.0f)) {
        _1232 = _renderParams2.y;
        if (!(_1232 > 0.0f)) {
          _1238 = (half)(saturate((half)(_278 + 0.15002441h)));
        } else {
          _1238 = _278;
        }
      } else {
        _1238 = _278;
      }
      _1239 = float(_1238);
      _1240 = float(_308);
      _1241 = float(_309);
      _1242 = float(_310);
      _1243 = -0.0f - _1078;
      _1244 = -0.0f - _1079;
      _1245 = -0.0f - _1080;
      _1247 = _bevelParams.y;
      if (_1154) {
        _1251 = _globalLightParams.z;
        _1255 = _globalLightParams.w;
        _1260 = (((asfloat(_1251) * _1239) + _1247) + (asfloat(_1255) * float(_277)));
      } else {
        _1260 = _1247;
      }
      _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
      _1265 = _1243 - (_1261 * _1224);
      _1266 = _1244 - (_1261 * _1225);
      _1267 = _1245 - (_1261 * _1226);
      _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
      _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
      _1278 = _debugNormal.y;
      _1280 = _1239 * _1239;
      _1282 = _variableRateShadingParams.z;
      _1284 = saturate(_1282 * _1280);  // [sem: expr_sat]
      _1285 = _variableRateShadingParams.w;
      _1287 = saturate(_1285 * _1280);  // [sem: expr_sat]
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
      _1337 = _1294 - (_1278 * _1260);
      _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
      _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
      _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
      _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
      _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
      _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
      _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
      _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
      _1400 = min(0.99f, _1389.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1401 = min(0.99f, _1392.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1402 = min(0.99f, _1395.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1389.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1392.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = min(0.99f, _1395.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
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
      _1593 = _1222;
      _1594 = _1223;
      _1595 = _1224;
      _1596 = _1225;
      _1597 = _1226;
      _1598 = _1146;
      _1599 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
      _1600 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
      _1601 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
    }
    _1608 = -0.0f - min(0.0f, (-0.0f - ((((float(_936.x) * _931) + (float(_947.x) * _932)) + (float(_961.x) * _933)) + (float(_974.x) * _934))));
    _1609 = -0.0f - min(0.0f, (-0.0f - ((((float(_936.y) * _931) + (float(_947.y) * _932)) + (float(_961.y) * _933)) + (float(_974.y) * _934))));
    _1610 = -0.0f - min(0.0f, (-0.0f - ((((float(_936.z) * _931) + (float(_947.z) * _932)) + (float(_961.z) * _933)) + (float(_974.z) * _934))));
    _1612 = __3__36__0__0__g_sceneAO.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1619 = __3__36__0__0__g_sceneAO.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1628 = __3__36__0__0__g_sceneAO.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1637 = __3__36__0__0__g_sceneAO.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1644 = (((float(_1619.x) * _932) + (float(_1612.x) * _931)) + (float(_1628.x) * _933)) + (float(_1637.x) * _934);
    bool __defer_1592_1655 = false;
    if (!(_1598 == 96)) {
      _1648 = (_1598 == 108);
      if ((uint)_1598 > (uint)11) {
        _1653 = ((uint)_1598 < (uint)19);
        if (!((uint)_1598 < (uint)20)) {
          _1656 = _1653;
          _1657 = _1648;
          __defer_1592_1655 = true;
        } else {
          _1660 = _1653;
          _1661 = _1648;
          _1662 = true;
        }
      } else {
        if (!((uint)_1598 > (uint)10)) {
          _1656 = false;
          _1657 = _1648;
          __defer_1592_1655 = true;
        } else {
          _1660 = false;
          _1661 = _1648;
          _1662 = true;
        }
      }
    } else {
      _1656 = false;
      _1657 = true;
      __defer_1592_1655 = true;
    }
    if (__defer_1592_1655) {
      _1660 = _1656;
      _1661 = _1657;
      _1662 = (_1598 == 107);
    }
    _1665 = max(0.02f, float(_278));
    _1667 = (_1598 == 65);
    _1668 = or(_1667, or(_1660, or(_1661, _1662)));
    _1671 = select(_1668, float(_1594), 0.0f);
    _1673 = ((uint)(_1598 & 24) > (uint)23);
    if (_1673) {
      _1675 = (_1598 == 29);
      if (_1675) {
        _1680 = float(saturate(_278));
      } else {
        _1680 = 0.0f;
      }
      _1682 = (uint)((half)(_277 * 255.0h));
      if (_185) {
        _1691 = select(((_1682 & 128) != 0), 1.0f, 0.0f);
        _1692 = (((float)((uint)((uint)(_1682 & 127)))) * 0.007874016f);
      } else {
        _1691 = 0.0f;
        _1692 = 0.0f;
      }
      _1693 = half(_1692);
      _1697 = (_1693 > 0.99902344h);
      _1702 = _1693;
      _1703 = (half)(select(or((_1598 == 24), _1675), 0.010002136f, _278));
      _1704 = (half)(select(_1697, 1.0f, _308));
      _1705 = (half)(select(_1697, 1.0f, _309));
      _1706 = (half)(select(_1697, 1.0f, _310));
      _1707 = _1691;
      _1708 = _1680;
    } else {
      _1702 = (half)(select(_1668, 0.0f, _1594));
      _1703 = _278;
      _1704 = _308;
      _1705 = _309;
      _1706 = _310;
      _1707 = 0.0f;
      _1708 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1704), float(_1705), float(_1706));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1704 = half(_rndx_fscColor.x);
      _1705 = half(_rndx_fscColor.y);
      _1706 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1709 = _1598 & -2;
    _1710 = (_1709 == 66);
    _1711 = (_1598 == 52);
    _1712 = or(_1711, _1710);
    _1713 = -0.0f - _1078;
    _1714 = -0.0f - _1079;
    _1715 = -0.0f - _1080;
    _1716 = dot(float3(_1713, _1714, _1715), float3(_732, _733, _734));
    if (_1712) {
      _1720 = abs(_1716);
    } else {
      _1720 = _1716;
    }
    _1721 = saturate(_1720);  // [sem: _1720_sat]
    _1722 = _115.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1723 = (_1722 == 0);
    if (_1723) {
      bool __defer_1724_1740 = false;
      if ((uint)_117 > (uint)50) {
        if (!or(((_115.x & 125) == 105), ((uint)_117 < (uint)68))) {
          __defer_1724_1740 = true;
        } else {
          _1743 = true;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_208 == 14) {
              __defer_1724_1740 = true;
            } else {
              _1743 = true;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              __defer_1724_1740 = true;
            } else {
              _1743 = true;
            }
          }
        } else {
          __defer_1724_1740 = true;
        }
      }
      if (__defer_1724_1740) {
        _1743 = (_117 == 98);
      }
    } else {
      _1743 = true;
    }
    [branch]
    if (_1673) {
      _1752 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_99, _101, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1752 = _112.x;
    }
    _1754 = _projToPrevProj[0].x;
    _1755 = _projToPrevProj[1].x;
    _1756 = _projToPrevProj[3].x;
    _1758 = _projToPrevProj[0].y;
    _1759 = _projToPrevProj[1].y;
    _1760 = _projToPrevProj[3].y;
    _1762 = _projToPrevProj[0].z;
    _1763 = _projToPrevProj[1].z;
    _1764 = _projToPrevProj[3].z;
    _1766 = _projToPrevProj[0].w;
    _1767 = _projToPrevProj[1].w;
    _1768 = _projToPrevProj[3].w;
    _1780 = mad(_1764, _1752, mad(_1760, _1036, (_1756 * _1034))) + _1768;
    if (_1743) {
      _1787 = __3__36__0__0__g_velocity.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1793 = (_1787.x * 2.0f);
      _1794 = (_1787.y * 2.0f);
    } else {
      _1793 = (((mad(_1762, _1752, mad(_1758, _1036, (_1754 * _1034))) + _1766) / _1780) - _1034);
      _1794 = (((mad(_1763, _1752, mad(_1759, _1036, (_1755 * _1034))) + _1767) / _1780) - _1036);
    }
    _1796 = _553 / max(1e-07f, _1752);
    _1799 = (_1793 * 0.5f) + _109;
    _1800 = _110 - (_1794 * 0.5f);
    _1808 = select(or(or((_1799 < 0.0f), (_1799 > 1.0f)), or((_1800 < 0.0f), (_1800 > 1.0f))), 1.0f, 0.0f);
    _1810 = _bufferSizeAndInvSize.x;
    _1811 = _bufferSizeAndInvSize.y;
    _1814 = (_1810 * _1799) + -0.5f;
    _1815 = (_1811 * _1800) + -0.5f;
    _1818 = (int)(floor(_1814));
    _1819 = (int)(floor(_1815));
    _1820 = (float)((int)(_1818));
    _1821 = (float)((int)(_1819));
    _1824 = _bufferSizeAndInvSize.z;
    _1825 = _bufferSizeAndInvSize.w;
    _1826 = (_1820 + 0.5f) * _1824;
    _1827 = (_1821 + 0.5f) * _1825;
    _1829 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1826, _1827));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1852 = mad(((uint)((uint)(_1829.w)) >> 24), 16777216, mad(((uint)((uint)(_1829.z)) >> 24), 65536, mad(((uint)((uint)(_1829.y)) >> 24), 256, ((uint)((uint)(_1829.x)) >> 24))));
    if (_1723) {
      bool __defer_1853_1871 = false;
      if ((uint)_117 > (uint)50) {
        if (!or((_117 == 98), or(((_115.x & 125) == 105), ((uint)_117 < (uint)68)))) {
          __defer_1853_1871 = true;
        } else {
          _1882 = 0.0f;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_208 == 14) {
              __defer_1853_1871 = true;
            } else {
              _1882 = 0.0f;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              __defer_1853_1871 = true;
            } else {
              _1882 = 0.0f;
            }
          }
        } else {
          __defer_1853_1871 = true;
        }
      }
      if (__defer_1853_1871) {
        _1873 = _diffViewPosAccurate.x;
        _1874 = _diffViewPosAccurate.y;
        _1875 = _diffViewPosAccurate.z;
        _1877 = _viewDir.x;
        _1878 = _viewDir.y;
        _1879 = _viewDir.z;
        _1882 = dot(float3(_1877, _1878, _1879), float3(_1873, _1874, _1875));
      }
    } else {
      _1882 = 0.0f;
    }
    _1888 = _screenPercentage.x;
    _1889 = _screenPercentage.y;
    _1890 = _1888 * 2.0f;
    _1891 = _1890 * abs(_109 + -0.5f);
    _1892 = _1889 * 2.0f;
    _1893 = _1892 * abs(_110 + -0.5f);
    _1897 = sqrt(dot(float2(_1891, _1893), float2(_1891, _1893)) + 1.0f) * _1796;
    _1914 = _1890 * abs(_1799 + -0.5f);
    _1915 = _1892 * abs(_1800 + -0.5f);
    _1918 = sqrt(dot(float2(_1914, _1915), float2(_1914, _1915)) + 1.0f);
    _1933 = or(_639, ((uint)((int)(_1598) + (int)(-97)) < (uint)2));
    _1935 = _1796 * _1796;
    _1937 = (_1935 * select(_1933, 0.5f, 0.2f)) + 1.0f;
    _1941 = ((uint)((int)(_1598) + (int)(-51)) < (uint)17);
    if (_1941) {
      _1944 = _diffViewPosAccurate.x;
      _1945 = _diffViewPosAccurate.y;
      _1946 = _diffViewPosAccurate.z;
      _1960 = (1000.0f - (saturate((float)((bool)((sqrt(((_1944 * _1944) + (_1945 * _1945)) + (_1946 * _1946)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1960 = 50.0f;
    }
    _1966 = select(_1941, 0.0f, ((_574 * 0.1f) * max(0.0f, (_1796 + -1.0f))));
    _1971 = max(0.0f, (abs(_1897 - (_1918 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1829.x & 16777215)))) * 5.960465e-08f))) - _1882))) - _1966));
    _1972 = max(0.0f, (abs(_1897 - (_1918 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1829.y & 16777215)))) * 5.960465e-08f))) - _1882))) - _1966));
    _1973 = max(0.0f, (abs(_1897 - (_1918 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1829.z & 16777215)))) * 5.960465e-08f))) - _1882))) - _1966));
    _1974 = max(0.0f, (abs(_1897 - (_1918 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1829.w & 16777215)))) * 5.960465e-08f))) - _1882))) - _1966));
    _1975 = _1971 * _1971;
    _1976 = _1972 * _1972;
    _1977 = _1973 * _1973;
    _1978 = _1974 * _1974;
    _1980 = (-1.442695f / ((_1935 * 0.1f) + 1.0f)) * select(_1933, 0.2f, _1960);
    _1993 = select((_1975 > _1937), 0.0f, exp2(_1980 * _1975));
    _1994 = select((_1976 > _1937), 0.0f, exp2(_1976 * _1980));
    _1995 = select((_1977 > _1937), 0.0f, exp2(_1977 * _1980));
    _1996 = select((_1978 > _1937), 0.0f, exp2(_1978 * _1980));
    if (!_1673) {
      _1998 = _1852 & 127;
      _1999 = _1852 & 32512;
      _2000 = _1852 & 8323072;
      _2001 = _1852 & 2130706432;
      _2023 = ((uint)((int)(_1998) + (int)(-51)) < (uint)17);
      _2025 = ((uint)((uint)(_1852)) >> 8) & 127;
      _2027 = ((uint)((int)(_2025) + (int)(-51)) < (uint)17);
      _2029 = ((uint)((uint)(_1852)) >> 16) & 127;
      _2031 = ((uint)((int)(_2029) + (int)(-51)) < (uint)17);
      _2033 = ((uint)((uint)(_1852)) >> 24) & 127;
      _2035 = ((uint)((int)(_2033) + (int)(-51)) < (uint)17);
      _2048 = ((uint)((int)(_117) + (int)(-51)) < (uint)17);
      _2050 = or((_1722 != 0), _2048);
      _2059 = (_1598 == 6);
      _2081 = ((uint)((int)(_1598) + (int)(-105)) < (uint)3);
      _2139 = (_1993 * ((float)((bool)(and(or(_676, and((_1998 != 52), ((_1852 & 126) != 66))), (!or((_2050 ^ or(((_1852 & 128) != 0), _2023)), or((_2059 ^ (_1998 == 6)), or((_2048 ^ _2023), (_2081 ^ or((_1998 == 107), ((uint)((int)(_1998) + (int)(-105)) < (uint)2))))))))))));
      _2140 = (_1994 * ((float)((bool)(and(or(_676, and((_1999 != 13312), ((_1852 & 32256) != 16896))), (!or((_2050 ^ or(((_1852 & 32768) != 0), _2027)), or((_2059 ^ (_1999 == 1536)), or((_2048 ^ _2027), (_2081 ^ or(((_1852 & 32000) == 26880), (_1999 == 27136))))))))))));
      _2141 = (_1995 * ((float)((bool)(and(or(_676, and((_2000 != 3407872), ((_1852 & 8257536) != 4325376))), (!or((_2050 ^ or(((_1852 & 8388608) != 0), _2031)), or((_2059 ^ (_2000 == 393216)), or((_2048 ^ _2031), (_2081 ^ or(((_1852 & 8192000) == 6881280), (_2000 == 6946816))))))))))));
      _2142 = (_1996 * ((float)((bool)(and(or(_676, and((_2001 != 872415232), ((_1852 & 2113929216) != 1107296256))), (!or((_2050 ^ or(((int)_1852 < (int)0), _2035)), or((_2059 ^ (_2001 == 100663296)), or((_2048 ^ _2035), (_2081 ^ or(((_1852 & 2097152000) == 1761607680), (_2001 == 1778384896))))))))))));
      _2143 = ((int)(uint)((int)(or(or((_2001 == 671088640), ((uint)((int)(_2033) + (int)(-12)) < (uint)9)), or(or((_2000 == 2621440), ((uint)((int)(_2029) + (int)(-12)) < (uint)9)), or(or((_1998 == 40), ((uint)((int)(_1998) + (int)(-12)) < (uint)9)), or((_1999 == 10240), ((uint)((int)(_2025) + (int)(-12)) < (uint)9))))))));
    } else {
      _2139 = _1993;
      _2140 = _1994;
      _2141 = _1995;
      _2142 = _1996;
      _2143 = 0;
    }
    _2145 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1826, _1827));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2164 = min(1.0f, ((((float)((uint)((uint)(_2145.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2165 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2166 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2168 = rsqrt(dot(float3(_2164, _2165, _2166), float3(_2164, _2165, _2166)));  // [sem: invLength]
    _2173 = saturate(dot(float3(_732, _733, _734), float3((_2168 * _2164), (_2168 * _2165), (_2168 * _2166))));  // [sem: expr_sat]
    _2188 = min(1.0f, ((((float)((uint)((uint)(_2145.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2189 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2190 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2192 = rsqrt(dot(float3(_2188, _2189, _2190), float3(_2188, _2189, _2190)));  // [sem: invLength]
    _2197 = saturate(dot(float3(_732, _733, _734), float3((_2192 * _2188), (_2192 * _2189), (_2192 * _2190))));  // [sem: expr_sat]
    _2212 = min(1.0f, ((((float)((uint)((uint)(_2145.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2213 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2214 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2216 = rsqrt(dot(float3(_2212, _2213, _2214), float3(_2212, _2213, _2214)));  // [sem: invLength]
    _2221 = saturate(dot(float3(_732, _733, _734), float3((_2216 * _2212), (_2216 * _2213), (_2216 * _2214))));  // [sem: expr_sat]
    _2236 = min(1.0f, ((((float)((uint)((uint)(_2145.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2237 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2238 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2145.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2240 = rsqrt(dot(float3(_2236, _2237, _2238), float3(_2236, _2237, _2238)));  // [sem: invLength]
    _2245 = saturate(dot(float3(_732, _733, _734), float3((_2240 * _2236), (_2240 * _2237), (_2240 * _2238))));  // [sem: expr_sat]
    _2248 = select(or(_1711, or(_1710, _1933)), 0.01f, 1.0f);
    _2265 = _1814 - _1820;
    _2266 = _1815 - _1821;
    _2267 = 1.0f - _2265;
    _2268 = 1.0f - _2266;
    _2273 = (_2267 * _2266) * _2139;
    _2275 = (_2266 * _2265) * _2140;
    _2277 = (_2268 * _2265) * _2141;
    _2279 = (_2268 * _2267) * _2142;
    _2281 = saturate(select(_1673, 1.0f, (pow(_2221, _2248))) * _2273);  // [sem: expr_sat]
    _2282 = saturate(select(_1673, 1.0f, (pow(_2245, _2248))) * _2275);  // [sem: expr_sat]
    _2283 = saturate(select(_1673, 1.0f, (pow(_2197, _2248))) * _2277);  // [sem: expr_sat]
    _2284 = saturate(select(_1673, 1.0f, (pow(_2173, _2248))) * _2279);  // [sem: expr_sat]
    _2287 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2288 = WaveReadLaneFirst(_2287);
    [branch]
    if (!(_2288 == 0)) {
      _2296 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_99) >> 5), ((int)(_101) >> 5), 0)))).x) & 4;
      _2298 = (uint)((uint)(_2296)) >> 2;
      if (!(_2296 == 0)) {
        _2306 = max((saturate(dot(float3(_1608, _1609, _1610), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1808);
        _2307 = _2298;
      } else {
        _2306 = _1808;
        _2307 = _2298;
      }
    } else {
      _2306 = _1808;
      _2307 = 0;
    }
    _2309 = _temporalReprojectionParams.w;
    _2311 = _environmentLightingHistory[1].w;
    _2314 = _renderParams.y;
    _2317 = saturate(max(_2306, ((_2311 + _2309) + _2314)));  // [sem: expr_sat]
    _2318 = (uint)((uint)(_1819)) + (uint)(1);
    _2320 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1818, _2318, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2325 = (uint)((uint)(_1818)) + (uint)(1);
    _2326 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2325, _2318, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2331 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2325, _1819, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2336 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1818, _1819, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2341 = dot(float4(_2281, _2282, _2283, _2284), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2350 = saturate(dot(float4(_2281, _2282, _2283, _2284), float4(float(_2320.w), float(_2326.w), float(_2331.w), float(_2336.w))) * (1.0f / max(1.0f, _2341)));
    _2355 = sqrt((_1794 * _1794) + (_1793 * _1793)) * 50.0f;
    if (_1941) {
      _2364 = saturate(1.0f - _2355);  // [sem: expr_sat]
    } else {
      _2364 = (1.0f - (saturate(_2355) * 0.5f));  // [sem: expr_sat]
    }
    _2366 = _bufferSizeAndInvSize.w;
    _2368 = max(1.0f, (_2366 * 2160.0f));
    _2371 = min(31.0f, ((_2364 * 15.0f) * _2368));
    _2372 = (_1598 == 29);
    if (_2372) {
      _2376 = min(2.0f, _2371);
    } else {
      _2376 = _2371;
    }
    _2377 = (_1598 == 24);
    _2378 = select(_2377, 1.0f, _2350);
    _2381 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_109, _110), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2386 = saturate(_2381.w);  // [sem: expr_sat]
    _2388 = 1.0f / max(1e-06f, _2341);
    _2390 = _2388 * _2281;
    _2391 = _2388 * _2282;
    _2392 = _2388 * _2283;
    _2393 = _2388 * _2284;
    if (!((_2388 * _2341) == 0.0f)) {
      _2403 = _renderParams.z;
      _2408 = saturate(saturate(max(_2317, (1.0f / ((saturate((_2378 * _2378) * 4.0f) * _2376) + 1.0f))) + _2403));  // [sem: expr_sat]
    } else {
      _2408 = 1.0f;  // [sem: expr_sat]
    }
    _2449 = _exposure4.x;
    _2450 = 1.0f / _2449;
    _2451 = _exposure4.y;
    _2467 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2393 * float(_2336.x)) + ((_2392 * float(_2331.x)) + ((_2390 * float(_2320.x)) + (_2391 * float(_2326.x))))))) * _2451)))));
    _2468 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2393 * float(_2336.y)) + ((_2392 * float(_2331.y)) + ((_2390 * float(_2320.y)) + (_2391 * float(_2326.y))))))) * _2451)))));
    _2469 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2393 * float(_2336.z)) + ((_2392 * float(_2331.z)) + ((_2390 * float(_2320.z)) + (_2391 * float(_2326.z))))))) * _2451)))));
    bool __defer_2407_2499 = false;
    bool __defer_2407_2494 = false;
    if (_2314 == 0.0f) {
      if (_1710) {
        _2500 = _2467;
        _2501 = _2468;
        _2502 = _2469;
        _2503 = _2408;
        __defer_2407_2499 = true;
      } else {
        if (!_1711) {
          _2474 = dot(float3(_2467, _2468, _2469), float3(0.212671f, 0.71516f, 0.072169f));
          _2490 = ((min(_2474, _2381.y) / max(1e-06f, _2474)) * _2386) + saturate(1.0f - _2386);
          _2495 = saturate(((_2386 * 0.5f) * saturate(((_2381.x - _2474) * 2.0f) / max(1e-06f, _2381.x))) + _2408);  // [sem: expr_sat]
          _2496 = (_2490 * _2467);
          _2497 = (_2490 * _2468);
          _2498 = (_2490 * _2469);
        } else {
          _2495 = _2408;  // [sem: expr_sat]
          _2496 = _2467;
          _2497 = _2468;
          _2498 = _2469;
        }
        __defer_2407_2494 = true;
      }
    } else {
      _2495 = _2408;  // [sem: expr_sat]
      _2496 = _2467;
      _2497 = _2468;
      _2498 = _2469;
      __defer_2407_2494 = true;
    }
    if (__defer_2407_2494) {
      if (!_2377) {
        _2500 = _2496;
        _2501 = _2497;
        _2502 = _2498;
        _2503 = _2495;
        __defer_2407_2499 = true;
      } else {
        _2507 = _2496;
        _2508 = _2497;
        _2509 = _2498;
        _2510 = _2495;
        _2511 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2407_2499) {
      _2507 = _2500;
      _2508 = _2501;
      _2509 = _2502;
      _2510 = _2503;
      _2511 = saturate(_2350 + 0.0625f);  // [sem: expr_sat]
    }
    _2518 = (_2510 * (_1608 - _2507)) + _2507;
    _2519 = (_2510 * (_1609 - _2508)) + _2508;
    _2520 = (_2510 * (_1610 - _2509)) + _2509;
    __3__38__0__1__g_diffuseResultUAV[int2(_99, _101)] = float4((half)(half(_2518)), (half)(half(_2519)), (half)(half(_2520)), (half)(half(_2511)));
    _2528 = float(_1704);
    _2529 = float(_1705);
    _2530 = float(_1706);
    if ((_1598 & -5) == 51) {
      _2537 = saturate(((_2529 + _2528) + _2530) * 1.2f);  // [sem: expr_sat]
    } else {
      _2537 = 1.0f;  // [sem: expr_sat]
    }
    _2538 = float(_1702);
    _2544 = (0.7f / min(max(max(max(_2528, _2529), _2530), 0.01f), 0.7f)) * _2537;
    _2554 = (((_2544 * _2528) + -0.04f) * _2538) + 0.04f;
    _2555 = (((_2544 * _2529) + -0.04f) * _2538) + 0.04f;
    _2556 = (((_2544 * _2530) + -0.04f) * _2538) + 0.04f;
    _2557 = select(_1673, 1.0f, ((((float(_1619.y) * _932) + (float(_1612.y) * _931)) + (float(_1628.y) * _933)) + (float(_1637.y) * _934)));
    if (!_1673) {
      _2562 = saturate(1.0f - _1644);  // [sem: expr_sat]
    } else {
      _2562 = 1.0f;  // [sem: expr_sat]
    }
    _2568 = or((_1598 == 98), or((_1598 == 108), (_1709 == 96)));
    if (!_2568) {
      bool __branch_chain_2569;
      if ((uint)((int)(_1598) + (int)(-105)) < (uint)2) {
        _2576 = _185;
        __branch_chain_2569 = true;
      } else {
        if (!((uint)((int)(_1598) + (int)(-11)) < (uint)9)) {
          _2576 = false;
          __branch_chain_2569 = true;
        } else {
          _2619 = 0.0h;
          _2620 = _1598;
          _2621 = 0.0f;
          _2622 = 0.0f;
          _2623 = 0.0f;
          __branch_chain_2569 = false;
        }
      }
      if (__branch_chain_2569) {
        _2578 = or((_1598 == 107), _2576);
        _2581 = select(_2578, 0.0f, _1702);
        if (or(_2578, (!_1667))) {
          bool __defer_2582_2601 = false;
          if (!(_1598 == 33)) {
            if (_1598 == 53) {
              if (!((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2582_2601 = true;
              } else {
                _2619 = _2581;
                _2620 = 51;
                _2621 = 0.0f;
                _2622 = 0.0f;
                _2623 = 0.0f;
              }
            } else {
              if (_1598 == 54) {
                _2619 = _2581;
                _2620 = select(((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2621 = 0.0f;
                _2622 = 0.0f;
                _2623 = 0.0f;
              } else {
                _2619 = _2581;
                _2620 = _1598;
                _2621 = 0.0f;
                _2622 = 0.0f;
                _2623 = 0.0f;
              }
            }
          } else {
            __defer_2582_2601 = true;
          }
          if (__defer_2582_2601) {
            _2604 = (uint)((_1102 * 255.0f) + 0.5f);
            _2606 = ((uint)((uint)(_2604)) >> 5) & 7;
            if (!(_2606 == 0)) {
              _2613 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2606) + (int)(1)))];
              _2614 = _2613.x;
              _2615 = _2613.y;
              _2619 = _2581;
              _2620 = _1598;
              _2621 = min((1.0f - _2615), _2614);
              _2622 = (((float)((uint)((uint)(_2604 & 31)))) * 0.032258064f);
              _2623 = _2614;
            } else {
              _2619 = _2581;
              _2620 = _1598;
              _2621 = 0.0f;
              _2622 = 0.0f;
              _2623 = 0.0f;
            }
          }
        } else {
          _2619 = 0.0h;
          _2620 = 65;
          _2621 = 0.0f;
          _2622 = 0.0f;
          _2623 = 0.0f;
        }
      }
    } else {
      _2619 = 0.0h;
      _2620 = _1598;
      _2621 = 0.0f;
      _2622 = 0.0f;
      _2623 = 0.0f;
    }
    _2624 = float(_1703);
    _2625 = max(0.1f, _2624);
    _2629 = (_1075 * _1075) + (_1073 * _1073);
    _2632 = sqrt(_2629 + (_1074 * _1074)) * 2.0f;
    [branch]
    if (_1703 < 0.099975586h) {
      _2641 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f)).x);
    } else {
      _2641 = min(1000.0f, _2632);
    }
    _2644 = _nearFarProj.x;
    _2645 = _2644 / (_2641 + _121);
    _2647 = _projToPrevProj[0].x;
    _2648 = _projToPrevProj[1].x;
    _2649 = _projToPrevProj[3].x;
    _2651 = _projToPrevProj[0].y;
    _2652 = _projToPrevProj[1].y;
    _2653 = _projToPrevProj[3].y;
    _2655 = _projToPrevProj[0].z;
    _2656 = _projToPrevProj[1].z;
    _2657 = _projToPrevProj[3].z;
    _2659 = _projToPrevProj[0].w;
    _2660 = _projToPrevProj[1].w;
    _2661 = _projToPrevProj[3].w;
    _2663 = mad(_2651, _1036, (_2647 * _1034));
    _2667 = mad(_2652, _1036, (_2648 * _1034));
    _2671 = mad(_2653, _1036, (_2649 * _1034));
    _2673 = mad(_2657, _2645, _2671) + _2661;
    _2681 = mad(_2657, _112.x, _2671) + _2661;
    _2682 = (mad(_2655, _112.x, _2663) + _2659) / _2681;
    _2683 = (mad(_2656, _112.x, _2667) + _2660) / _2681;
    _2684 = _2682 - _1034;
    _2685 = _2683 - _1036;
    _2686 = ((mad(_2655, _2645, _2663) + _2659) / _2673) - _2682;
    _2687 = ((mad(_2656, _2645, _2667) + _2660) / _2673) - _2683;
    _2694 = _renderParams.y;
    _2696 = _2620 & -2;
    _2699 = (_2620 == 29);
    _2701 = select(or(_2699, or((_2696 == 24), (_2694 > 0.0f))), 1.0f, _2557);
    _2702 = _2701 * ((((_995.x * _932) + (_988.x * _931)) + (_1005.x * _933)) + (_1015.x * _934));
    _2703 = _2701 * ((((_995.y * _932) + (_988.y * _931)) + (_1005.y * _933)) + (_1015.y * _934));
    _2704 = _2701 * ((((_995.z * _932) + (_988.z * _931)) + (_1005.z * _933)) + (_1015.z * _934));
    _2705 = float(_2619);
    _2707 = _cavityParams.y;
    _2710 = min(max((_2707 + -1.0f), 0.0f), 2.0f);
    _2736 = saturate(saturate(1.0f - (((_2705 * _121) / max(0.001f, _1721)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2710 * 0.075f)) + max(0.02f, _2624)) + (saturate(_121 * 0.025f) * 0.1f)) * min(max((_121 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2705) * 0.75f)));
    if (_2620 == 64) {
      _2745 = ((saturate(_121 * 0.25f) * (_2736 + -0.39990234f)) + 0.39990234f);
    } else {
      _2745 = _2736;
    }
    _2747 = (_2710 * 16.0f) + 16.0f;
    _2753 = select((_2710 > 1.0f), 0.0f, saturate((1.0f / _2747) * (_121 - _2747)));
    if (_2620 == 105) {
      _2764 = 1.0f;
      _2768 = select((_2620 == 65), 0.0f, _2764);
    } else {
      if (!((uint)(_2620 & 24) > (uint)23)) {
        _2764 = select((_2620 == 107), 1.0f, ((_2753 + _2745) - (_2753 * _2745)));
        _2768 = select((_2620 == 65), 0.0f, _2764);
      } else {
        _2768 = 0.0f;
      }
    }
    _2770 = _lightingParams.y;
    _2774 = saturate(_121 * 0.0625f);  // [sem: expr_sat]
    _2778 = saturate(1.0f - (select((_2770 == 0.0f), 0.0f, _2768) * _2774)) * saturate(sqrt((_2687 * _2687) + (_2686 * _2686)));
    bool __defer_2767_2789 = false;
    if ((uint)_2620 > (uint)50) {
      if ((uint)_2620 < (uint)68) {
        if (or((_2620 == 52), (_2696 == 66))) {
          __defer_2767_2789 = true;
        } else {
          _2792 = _2625;
        }
      } else {
        _2792 = _2625;
      }
    } else {
      if (_2696 == 66) {
        __defer_2767_2789 = true;
      } else {
        _2792 = _2625;
      }
    }
    if (__defer_2767_2789) {
      _2792 = max(0.9f, _2625);
    }
    _2793 = _2792 * _2792;
    _2794 = _2793 * _2793;
    _2807 = (((_2794 * _2221) - _2221) * _2221) + 1.0f;
    _2808 = (((_2794 * _2245) - _2245) * _2245) + 1.0f;
    _2809 = (((_2794 * _2197) - _2197) * _2197) + 1.0f;
    _2810 = (((_2794 * _2173) - _2173) * _2173) + 1.0f;
    _2827 = select(_2699, 1.0f, saturate((_2794 / (_2807 * _2807)) * _2221));
    _2828 = select(_2699, 1.0f, saturate((_2794 / (_2808 * _2808)) * _2245));
    _2829 = select(_2699, 1.0f, saturate((_2794 / (_2809 * _2809)) * _2197));
    _2830 = select(_2699, 1.0f, saturate((_2794 / (_2810 * _2810)) * _2173));
    _2850 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2325, _2318, 0))).x) * saturate(_2275)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1818, _2318, 0))).x) * saturate(_2273))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2325, _1819, 0))).x) * saturate(_2277))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1818, _1819, 0))).x) * saturate(_2279));
    _2859 = 1.0f - _1721;
    _2866 = exp2(log2(saturate(max(((1.0f - _2625) * 0.75f), _2859))) * 0.1f);
    _2868 = (_2625 * _2625) + 1.001f;
    _2884 = select(_2699, 1.0f, saturate((_2368 * _2368) * exp2(((((_2778 * 40.0f) * ((_2866 + _2868) / (_2868 - _2866))) + 1.0f) * 0.5f) * log2(saturate(_2625 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2620)) + (uint)(-12))) < (uint)9), or((_2143 != 0), (_2620 == 40)))) {
      _2898 = ((saturate(_121 * 0.005f) * (_2884 + -1.0f)) + 1.0f);
      _2899 = false;
      _2900 = max(0.25f, _2850);
    } else {
      _2898 = _2884;
      _2899 = true;
      _2900 = _2850;
    }
    _2901 = _1793 - _2684;
    _2902 = _1794 - _2685;
    _2904 = ((uint)((int)((uint)((uint)(_2620)) + (uint)(-51))) < (uint)17);
    if (or(_2904, and(_1743, _2899))) {
      _2917 = (31.0f - (saturate(sqrt((_2902 * _2902) + (_2901 * _2901)) * 200.0f) * 24.0f));
    } else {
      _2917 = 63.0f;
    }
    _2922 = (_2625 * 3.0f) * saturate(1.0f - (_2778 * 20.0f));
    if (_2904) {
      _2926 = max(3.0f, _2922);
    } else {
      _2926 = _2922;
    }
    _2936 = _renderParams.z;
    if (_2936 > 0.0f) {
      _2943 = saturate((_2778 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2943 = 0.0f;  // [sem: expr_sat]
    }
    _2944 = max(max(saturate(_2317), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2926, ((_2900 * _2898) * _2917)) + 1.0f)))))), _2943);
    _2945 = _2620 & 24;
    _2946 = (_2945 == 24);
    [branch]
    if (_2946) {
      _2953 = _bufferSizeAndInvSize.x;
      _2954 = _bufferSizeAndInvSize.y;
      _2957 = (_2953 * ((_2684 * 0.5f) + _109)) + -0.5f;
      _2958 = (_2954 * (_110 - (_2685 * 0.5f))) + -0.5f;
      _2961 = (int)(floor(_2957));
      _2962 = (int)(floor(_2958));
      _2963 = (float)((int)(_2961));
      _2964 = (float)((int)(_2962));
      _2965 = _2957 - _2963;
      _2966 = _2958 - _2964;
      _2967 = 1.0f - _2965;
      _2968 = 1.0f - _2966;
      _2969 = _2968 * _2967;
      _2970 = _2968 * _2965;
      _2971 = _2967 * _2966;
      _2972 = _2966 * _2965;
      [branch]
      if (_2699) {
        _2975 = _bufferSizeAndInvSize.w;
        _2978 = _bufferSizeAndInvSize.z;
        _2994 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2963 + 0.5f) * _2978), ((_2964 + 0.5f) * _2975)));
        _3001 = mad(_2994.w, 16777216, mad(_2994.z, 65536, mad(_2994.y, 256, _2994.x)));
        _3030 = saturate(((float)((bool)(and(((uint)(_3001 & 24) > (uint)23), ((_3001 & 127) != 24))))) * saturate((_2827 * _2139) * _2971));
        _3031 = saturate(((float)((bool)(and(((uint)(_3001 & 6144) > (uint)5888), ((_3001 & 32512) != 6144))))) * saturate((_2828 * _2140) * _2972));
        _3032 = saturate(((float)((bool)(and(((uint)(_3001 & 1572864) > (uint)1507328), ((_3001 & 8323072) != 1572864))))) * saturate((_2829 * _2141) * _2970));
        _3033 = saturate(((float)((bool)(and(((uint)(_3001 & 402653184) > (uint)385875968), ((_3001 & 2130706432) != 402653184))))) * saturate((_2830 * _2142) * _2969));
        _3057 = max(saturate(min(max(((_1708 / ((_642 * 0.005f) + 1.0f)) + (_2778 * 500.0f)), 0.03125f), 0.5f) + _2944), saturate(1.0f - dot(float4(_3030, _3031, _3032, _3033), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3058 = _2961;
        _3059 = _2962;
        _3060 = _3030;  // [sem: expr_sat]
        _3061 = _3031;  // [sem: expr_sat]
        _3062 = _3032;  // [sem: expr_sat]
        _3063 = _3033;  // [sem: expr_sat]
      } else {
        _3057 = (saturate((sqrt((_2685 * _2685) + (_2684 * _2684)) * 50.0f) + 0.125f) * 0.875f);
        _3058 = _2961;
        _3059 = _2962;
        _3060 = _2971;  // [sem: expr_sat]
        _3061 = _2972;  // [sem: expr_sat]
        _3062 = _2970;  // [sem: expr_sat]
        _3063 = _2969;  // [sem: expr_sat]
      }
    } else {
      _3057 = _2944;
      _3058 = _1818;
      _3059 = _1819;
      _3060 = saturate(_2827 * _2273);  // [sem: expr_sat]
      _3061 = saturate(_2828 * _2275);  // [sem: expr_sat]
      _3062 = saturate(_2829 * _2277);  // [sem: expr_sat]
      _3063 = saturate(_2830 * _2279);  // [sem: expr_sat]
    }
    _3064 = (uint)((uint)(_3059)) + (uint)(1);
    _3066 = __3__36__0__0__g_specularResultPrev.Load(int3(_3058, _3064, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3079 = ((float)((bool)(!(_2946 ^ ((half)(_3066.w) < 0.0h))))) * _3060;
    _3085 = (uint)((uint)(_3058)) + (uint)(1);
    _3086 = __3__36__0__0__g_specularResultPrev.Load(int3(_3085, _3064, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3099 = ((float)((bool)(!(_2946 ^ ((half)(_3086.w) < 0.0h))))) * _3061;
    _3109 = __3__36__0__0__g_specularResultPrev.Load(int3(_3085, _3059, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3122 = ((float)((bool)(!(_2946 ^ ((half)(_3109.w) < 0.0h))))) * _3062;
    _3132 = __3__36__0__0__g_specularResultPrev.Load(int3(_3058, _3059, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3145 = ((float)((bool)(!(_2946 ^ ((half)(_3132.w) < 0.0h))))) * _3063;
    _3163 = -0.0f - min(0.0f, (-0.0f - ((((_3079 * float(_3066.x)) + (_3099 * float(_3086.x))) + (_3122 * float(_3109.x))) + (_3145 * float(_3132.x)))));
    _3164 = -0.0f - min(0.0f, (-0.0f - ((((_3079 * float(_3066.y)) + (_3099 * float(_3086.y))) + (_3122 * float(_3109.y))) + (_3145 * float(_3132.y)))));
    _3165 = -0.0f - min(0.0f, (-0.0f - ((((_3079 * float(_3066.z)) + (_3099 * float(_3086.z))) + (_3122 * float(_3109.z))) + (_3145 * float(_3132.z)))));
    _3174 = max(_3057, select(_2904, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2557) - _2562) * 2.0f))) * 0.25f)));
    if (_2694 == 0.0f) {
      if (and((_2620 != 52), and((_2945 != 24), (_2696 != 66)))) {
        _3183 = dot(float3(_3163, _3164, _3165), float3(0.212671f, 0.71516f, 0.072169f));
        _3184 = dot(float3(_2702, _2703, _2704), float3(0.212671f, 0.71516f, 0.072169f));
        _3186 = 1.0f / max(1e-06f, _3184);
        _3193 = ((min(_3183, _2381.z) / max(1e-09f, _3183)) * _2386) + saturate(1.0f - _2386);
        _3225 = max(max(max(_3174, ((_2386 * 0.5f) * saturate((((_2624 * 1000.0f) * _2778) * ((float(1.0h / ((half)(8.0h - ((half)(_1703 * 7.0h))))) * _2381.z) - _3183)) / max(1e-06f, _2381.z)))), (saturate(((_3183 - _3184) * _2778) * _3186) * 0.875f)), (saturate((_3183 - (_3184 * 4.0f)) * _3186) * 0.25f));
        _3226 = (_3193 * _3163);
        _3227 = (_3193 * _3164);
        _3228 = (_3193 * _3165);
      } else {
        _3225 = _3174;
        _3226 = _3163;
        _3227 = _3164;
        _3228 = _3165;
      }
    } else {
      _3225 = _3174;
      _3226 = _3163;
      _3227 = _3164;
      _3228 = _3165;
    }
    _3231 = _temporalReprojectionParams.w;
    _3233 = _environmentLightingHistory[1].w;
    _3240 = dot(float4(_3079, _3099, _3122, _3145), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3244 = (1.0f / max(((_2774 * 0.000999f) + 1e-06f), _3240)) * (1.0f - saturate(max(min(0.875f, _3225), (_3233 + _3231))));
    _3245 = _3244 * _2451;
    _3252 = saturate(1.0f - (_3244 * _3240));  // [sem: expr_sat]
    _3260 = (_3252 * max(0.001f, _2562)) - (_3244 * min(0.0f, (-0.0f - ((((_3079 * abs(float(_3066.w))) + (_3099 * abs(float(_3086.w)))) + (_3122 * abs(float(_3109.w)))) + (_3145 * abs(float(_3132.w)))))));
    _3270 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3245 * _3226) + (_3252 * _2702)))));
    _3271 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3245 * _3227) + (_3252 * _2703)))));
    _3272 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3245 * _3228) + (_3252 * _2704)))));
    __3__38__0__1__g_specularResultUAV[int2(_99, _101)] = float4((half)(half(_3270)), (half)(half(_3271)), (half)(half(_3272)), (half)(half(select(_2946, (-0.0f - _3260), _3260))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_99, _101)] = saturate((_2900 * 0.984375f) + 0.015625f);
    _3284 = select(_2946, 0.0f, _3260);
    _3289 = float(half(lerp(_3284, 1.0f, _2624)));
    _3290 = (_2696 == 64);
    _3292 = ((int)(uint)(_186)) ^ 1;
    if ((((int)(uint)(_3290)) & _3292) == 0) {
      _3309 = saturate(exp2((_3289 * _3289) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3299 = _cavityParams.z;
      _3309 = select((_3299 > 0.0f), select(_186, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _3311 = _cavityParams.x;
    _3312 = (_3311 == 0.0f);
    _3313 = select(_3312, 1.0f, _3309);
    _3314 = float(_204);
    _3315 = float(_205);
    _3316 = float(_206);
    if (_3290) {
      _3322 = (_3313 * _2554);
      _3323 = (_3313 * _2555);
      _3324 = (_3313 * _2556);
    } else {
      _3322 = _2554;
      _3323 = _2555;
      _3324 = _2556;
    }
    _3326 = _2528 * 0.875f;
    _3327 = _2529 * 0.875f;
    _3328 = _2530 * 0.875f;
    bool __defer_3321_3442 = false;
    if (!(_2620 == 37)) {
      _3330 = (_2620 == 54);
      _3331 = select(_3330, _3326, _3322);
      _3332 = select(_3330, _3327, _3323);
      _3333 = select(_3330, _3328, _3324);
      if (or((_2620 == 52), (_2696 == 66))) {
        _3348 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1595, _1596, _1597), float3(_1078, _1079, _1080)))))), (1.0f - max(0.75f, (_3289 * 2.0f)))), 0.0f);
        _3354 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1721), (1.0f - _3289)), 0.0f);
        _3361 = ((_3354.x - _3348.x) * _1593) + _3348.x;
        _3362 = ((_3354.y - _3348.y) * _1593) + _3348.y;
        _3364 = (_3361 * 0.01f) + _3362;
        _3531 = _3361;
        _3532 = _3362;
        _3533 = _3364;
        _3534 = _3364;
        _3535 = _3364;
      } else {
        if ((uint)((int)((uint)((uint)(_2620)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3315) > 0.99f)) {
            _3372 = -0.0f - _3316;
            _3374 = rsqrt(dot(float3(_3372, 0.0f, _3314), float3(_3372, 0.0f, _3314)));  // [sem: invLength]
            _3378 = (_3374 * _3372);
            _3379 = (_3374 * _3314);
          } else {
            _3378 = 1.0f;
            _3379 = 0.0f;
          }
          _3381 = -0.0f - (_3315 * _3379);
          _3384 = (_3379 * _3314) - (_3378 * _3316);
          _3385 = _3378 * _3315;
          _3387 = rsqrt(dot(float3(_3381, _3384, _3385), float3(_3381, _3384, _3385)));  // [sem: invLength]
          _3392 = _viewPos.x;
          _3393 = _viewPos.y;
          _3394 = _viewPos.z;
          _3395 = _3392 + _1073;
          _3396 = _3393 + _1074;
          _3397 = _3394 + _1075;
          _3402 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3378, 0.0f, _3379), float3(_3395, _3396, _3397)), dot(float3((_3387 * _3381), (_3384 * _3387), (_3387 * _3385)), float3(_3395, _3396, _3397))), 0.0f);
          _3406 = _3402.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3407 = _3402.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3408 = _3402.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3410 = rsqrt(dot(float3(_3406, _3407, _3408), float3(_3406, _3407, _3408)));  // [sem: invLength]
          _3414 = (_3406 * _3410) + _732;
          _3415 = (_3407 * _3410) + _733;
          _3416 = (_3408 * _3410) + _734;
          _3418 = rsqrt(dot(float3(_3414, _3415, _3416), float3(_3414, _3415, _3416)));  // [sem: invLength]
          _3431 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1721), (1.0f - _3289)), 0.0f);
          _3438 = _3431.y + (exp2(log2(saturate(dot(float3(_1713, _1714, _1715), float3((_3414 * _3418), (_3415 * _3418), (_3416 * _3418))))) * 32.0f) * 2.5f);
          _3531 = _3431.x;
          _3532 = _3431.y;
          _3533 = (_3438 + (_3431.x * _3331));
          _3534 = (_3438 + (_3431.x * _3332));
          _3535 = (_3438 + (_3431.x * _3333));
        } else {
          _3443 = _3331;
          _3444 = _3332;
          _3445 = _3333;
          __defer_3321_3442 = true;
        }
      }
    } else {
      _3443 = _3326;
      _3444 = _3327;
      _3445 = _3328;
      __defer_3321_3442 = true;
    }
    if (__defer_3321_3442) {
      bool __defer_3442_3513 = false;
      if (_3290) {
        if (_2620 == 65) {
          _3514 = _3443;
          _3515 = _3444;
          _3516 = _3445;
          __defer_3442_3513 = true;
        } else {
          _3451 = min(0.99f, _1721);
          _3456 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3451, saturate(1.0f - (_3289 * 1.33f))), 0.0f);
          _3461 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3451, saturate(1.0f - (_3289 * 0.47998047f))), 0.0f);
          _3465 = (_3461.x + _3456.x) * 0.5f;
          _3467 = (_3461.y + _3456.y) * 0.5f;
          _3531 = _3465;
          _3532 = _3467;
          _3533 = ((_3465 * _3443) + _3467);
          _3534 = ((_3465 * _3444) + _3467);
          _3535 = ((_3465 * _3445) + _3467);
        }
      } else {
        if (or((_2620 == 33), (_2620 == 53))) {
          _3484 = max(dot(float3(_2528, _2529, _2530), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3488 = sqrt(_2528) - _3484;
          _3489 = sqrt(_2529) - _3484;
          _3490 = sqrt(_2530) - _3484;
          _3497 = saturate(1.0f - (pow(_1721, 4.0f)));  // [sem: expr_sat]
          _3514 = ((((_3488 * _2621) + _3484) + (_3497 * (_3488 * (_2623 - _2621)))) * _2622);
          _3515 = ((((_3489 * _2621) + _3484) + ((_3489 * (_2623 - _2621)) * _3497)) * _2622);
          _3516 = ((((_3490 * _2621) + _3484) + ((_3490 * (_2623 - _2621)) * _3497)) * _2622);
        } else {
          _3514 = _3443;
          _3515 = _3444;
          _3516 = _3445;
        }
        __defer_3442_3513 = true;
      }
      if (__defer_3442_3513) {
        _3521 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1721), (1.0f - _3289)), 0.0f);
        _3531 = _3521.x;
        _3532 = _3521.y;
        _3533 = ((_3521.x * _3514) + _3521.y);
        _3534 = ((_3521.x * _3515) + _3521.y);
        _3535 = ((_3521.x * _3516) + _3521.y);
      }
    }
    _3538 = select(or(_3290, _2946), 1.0f, _3313) * _2450;
    _3540 = (_3533 * _3270) * _3538;
    _3542 = (_3534 * _3271) * _3538;
    _3544 = (_3535 * _3272) * _3538;
    _3545 = _2518 * _2450;
    _3546 = _2519 * _2450;
    _3547 = _2520 * _2450;
    bool __defer_3530_3805 = false;
    if (or(_1941, _1673)) {
      _3806 = _1702;
      _3807 = _1703;
      _3808 = _1704;
      _3809 = _1705;
      _3810 = _1706;
      _3811 = _3284;
      __defer_3530_3805 = true;
    } else {
      if (!or((_1598 == 6), or((_1709 == 106), or(((uint)((int)(_1598) + (int)(-27)) < (uint)2), or((_1598 == 105), (_1598 == 26)))))) {
        if (!(_1598 == 7)) {
          _3568 = exp2(log2(_3284) * (saturate(_121 * 0.03125f) + 1.0f));
          _3570 = _viewPos.x;
          _3571 = _viewPos.y;
          _3572 = _viewPos.z;
          _3578 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f);
          bool __branch_chain_3562;
          if (or((_1598 == 15), or((_1709 == 12), ((_1598 & -4) == 16)))) {
            _3597 = false;
            _3598 = true;
            __branch_chain_3562 = true;
          } else {
            if (!((uint)_1598 > (uint)10)) {
              _3597 = true;
              _3598 = false;
              __branch_chain_3562 = true;
            } else {
              if ((uint)_1598 < (uint)20) {
                _3597 = false;
                _3598 = false;
                __branch_chain_3562 = true;
              } else {
                if (!(_1598 == 97)) {
                  _3597 = (_1598 != 107);
                  _3598 = false;
                  __branch_chain_3562 = true;
                } else {
                  _3795 = _2538;
                  _3796 = _2624;
                  _3797 = _2528;
                  _3798 = _2529;
                  _3799 = _2530;
                  __branch_chain_3562 = false;
                }
              }
            }
          }
          if (__branch_chain_3562) {
            if (_3578.w < 1.0f) {
              _3602 = _weatherCheckFlag;
              if ((_3602 & 5) == 5) {
                if (_3578.y < 1.0f) {
                  _3608 = (_1598 == 36);
                  if (!_3608) {
                    _3611 = _climateTextureSize.x;
                    _3612 = _climateTextureSize.y;
                    _3618 = _climateTextureOnePixelMeter.x;
                    _3619 = _climateTextureOnePixelMeter.y;
                    _3630 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3611) >> 1))) + ((_3570 + _1073) / _3618)) / ((float)((int)(_3611)))), (1.0f - ((((float)((int)((int)(_3612) >> 1))) + ((_3572 + _1075) / _3619)) / ((float)((int)(_3612)))))), 0.0f);
                    _3636 = _3630.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3637 = _3630.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3638 = _3630.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3639 = _3630.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3636 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3637 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3638 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3639 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3641 = _paramGlobalSand.x;
                  _3643 = _paramGlobalSand.y;
                  _3646 = 1.0f - saturate(((_3571 + _1074) - _3641) / _3643);
                  if (!(_3646 <= 0.0f)) {
                    _3649 = saturate(_3568);  // [sem: _3568_sat]
                    _3662 = ((_3637 * 0.33951f) + (_3636 * 0.61312f)) + (_3638 * 0.04737f);
                    _3663 = ((_3637 * 0.91636f) + (_3636 * 0.0702f)) + (_3638 * 0.01345f);
                    _3664 = ((_3637 * 0.10958f) + (_3636 * 0.02062f)) + (_3638 * 0.8698f);
                    _3669 = select(_3598, 1.0f, ((float)((bool)(saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3671 = _enableSandAO;
                    bool __defer_3648_3704 = false;
                    if (_3671 == 1) {
                      _3674 = 1.0f - _3578.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3608) {
                        _3705 = ((((_3674 * 10.0f) * _3639) * _3646) * _3649);
                        __defer_3648_3704 = true;
                      } else {
                        _3685 = saturate(_3639 + -0.5f);  // [sem: expr_sat]
                        _3708 = _3662;
                        _3709 = _3663;
                        _3710 = _3664;
                        _3711 = ((((_3685 * 2.0f) * max((_3669 * _3578.x), min((_3649 * ((_3578.x * 7.0f) + 3.0f)), (_3685 * 40.0f)))) + (((_3674 * 10.0f) * _3649) * saturate((0.5f - _3639) * 2.0f))) * _3646);
                      }
                    } else {
                      _3703 = ((_3646 * _3639) * _3578.x) * _3669;
                      if (_3608) {
                        _3705 = _3703;
                        __defer_3648_3704 = true;
                      } else {
                        _3708 = _3662;
                        _3709 = _3663;
                        _3710 = _3664;
                        _3711 = _3703;  // [sem: _3705_sat]
                      }
                    }
                    if (__defer_3648_3704) {
                      _3708 = _3662;
                      _3709 = _3663;
                      _3710 = _3664;
                      _3711 = saturate(_3705);  // [sem: _3705_sat]
                    }
                  } else {
                    _3708 = 0.0f;
                    _3709 = 0.0f;
                    _3710 = 0.0f;
                    _3711 = 0.0f;  // [sem: _3705_sat]
                  }
                  _3715 = ((1.0f - _3578.w) * (1.0f - _3578.y)) * _3711;
                  _3716 = (_3715 > 0.0001f);
                  if (_3716) {
                    if (_3598) {
                      _3719 = saturate(_3715);  // [sem: _3715_sat]
                      _3746 = (((sqrt(_3708 * _2528) - _2528) * _3719) + _2528);
                      _3747 = (((sqrt(_3709 * _2529) - _2529) * _3719) + _2529);
                      _3748 = (((sqrt(_3710 * _2530) - _2530) * _3719) + _2530);
                    } else {
                      _3746 = ((_3715 * (_3708 - _2528)) + _2528);
                      _3747 = ((_3715 * (_3709 - _2529)) + _2529);
                      _3748 = ((_3715 * (_3710 - _2530)) + _2530);
                    }
                  } else {
                    _3746 = _2528;
                    _3747 = _2529;
                    _3748 = _2530;
                  }
                  if (and(_3608, _3716)) {
                    if (_3598) {
                      _3763 = (((sqrt(_2624 * 0.25f) - _2624) * saturate(_3715)) + _2624);
                      _3764 = _3746;
                      _3765 = _3747;
                      _3766 = _3748;
                    } else {
                      _3763 = ((_3715 * (0.25f - _2624)) + _2624);
                      _3764 = _3746;
                      _3765 = _3747;
                      _3766 = _3748;
                    }
                  } else {
                    _3763 = _2624;
                    _3764 = _3746;
                    _3765 = _3747;
                    _3766 = _3748;
                  }
                } else {
                  _3763 = _2624;
                  _3764 = _2528;
                  _3765 = _2529;
                  _3766 = _2530;
                }
                _3767 = saturate(_3764);  // [sem: _3764_sat]
                _3768 = saturate(_3765);  // [sem: _3765_sat]
                _3769 = saturate(_3766);  // [sem: _3766_sat]
                _3774 = (_3763 * (1.0f - _3568)) + _3568;
                _3777 = ((_3763 - _3774) * _3578.y) + _3774;
                _3784 = (((_3568 * _3568) * _3578.z) * ((float)((bool)(_3597)))) * saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f)));
                _3785 = _3784 * -0.5f;
                _3795 = (_2538 - (_3568 * _2538));
                _3796 = (_3777 - (_3784 * _3777));
                _3797 = ((_3785 * _3767) + _3767);
                _3798 = ((_3785 * _3768) + _3768);
                _3799 = ((_3785 * _3769) + _3769);
              } else {
                _3795 = _2538;
                _3796 = _2624;
                _3797 = _2528;
                _3798 = _2529;
                _3799 = _2530;
              }
            } else {
              _3795 = _2538;
              _3796 = _2624;
              _3797 = _2528;
              _3798 = _2529;
              _3799 = _2530;
            }
          }
          _3806 = (half)(half(_3795));
          _3807 = (half)(half(_3796));
          _3808 = (half)(half(_3797));
          _3809 = (half)(half(_3798));
          _3810 = (half)(half(_3799));
          _3811 = _3568;
        } else {
          _3806 = _1702;
          _3807 = _1703;
          _3808 = _1704;
          _3809 = _1705;
          _3810 = _1706;
          _3811 = _3284;
        }
        __defer_3530_3805 = true;
      } else {
        _3817 = _3284;
        _3818 = _1704;
        _3819 = _1705;
        _3820 = _1706;
        _3821 = _1703;
        _3822 = _1702;
        _3823 = _3545;
        _3824 = _3546;
        _3825 = _3547;
        _3826 = 0.0f;
        _3827 = 0.0f;
        _3828 = 0.0f;
      }
    }
    if (__defer_3530_3805) {
      if (_1712) {
        _3817 = _3811;
        _3818 = _3808;
        _3819 = _3809;
        _3820 = _3810;
        _3821 = _3807;
        _3822 = _3806;
        _3823 = 0.0f;
        _3824 = 0.0f;
        _3825 = 0.0f;
        _3826 = (_3545 * _1599);
        _3827 = (_3546 * _1600);
        _3828 = (_3547 * _1601);
      } else {
        _3817 = _3811;
        _3818 = _3808;
        _3819 = _3809;
        _3820 = _3810;
        _3821 = _3807;
        _3822 = _3806;
        _3823 = _3545;
        _3824 = _3546;
        _3825 = _3547;
        _3826 = 0.0f;
        _3827 = 0.0f;
        _3828 = 0.0f;
      }
    }
    _3830 = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3835 = float(_3830.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3836 = float(_3830.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3837 = float(_3830.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1673) {
      _3841 = __3__36__0__0__g_sceneNormal.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3857 = min(1.0f, ((((float)((uint)((uint)(_3841.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3858 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3841.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3859 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3841.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3861 = rsqrt(dot(float3(_3857, _3858, _3859), float3(_3857, _3858, _3859)));  // [sem: invLength]
      _3869 = (half)(half(_3861 * _3857));
      _3870 = (half)(half(_3861 * _3858));
      _3871 = (half)(half(_3861 * _3859));
    } else {
      _3869 = _522;
      _3870 = _523;
      _3871 = _524;
    }
    _3873 = _sunDirection.y;
    _3874 = (_3873 > 0.0f);
    bool __branch_chain_3868;
    if (_3874) {
      __branch_chain_3868 = true;
    } else {
      _3877 = _moonDirection.y;
      if (_3873 > _3877) {
        __branch_chain_3868 = true;
      } else {
        __branch_chain_3868 = false;
      }
    }
    if (__branch_chain_3868) {
      _3880 = _sunDirection.x;
      _3881 = _sunDirection.z;
      _3886 = _3880;
      _3887 = _3873;
      _3888 = _3881;
    } else {
      _3883 = _moonDirection.x;
      _3884 = _moonDirection.z;
      _3886 = _3883;
      _3887 = _3877;
      _3888 = _3884;
    }
    bool __defer_3885_3893 = false;
    if (_3874) {
      __defer_3885_3893 = true;
    } else {
      _3891 = _moonDirection.y;
      if (_3873 > _3891) {
        __defer_3885_3893 = true;
      } else {
        _3929 = _precomputedAmbient7.w;
        _3931 = _underwaterLightExtinction;
        if (!(_3931 == 0.0f)) {
          _3935 = _atmosphereSeaBaseline;
          _3937 = _viewPos.y;
          _3938 = _underwaterExtinctionStartDepth;
          _3941 = _underwaterExtinctionEndDepth;
          _3946 = saturate(((_3935 - _3938) - _3937) / (_3941 - _3938));  // [sem: expr_sat]
        } else {
          _3946 = 0.0f;  // [sem: expr_sat]
        }
        _3948 = _underwatertExtinctionScale.x;
        _3953 = _exposure0.x;
        _3955 = _inverseExposureBoostMax;
        _3961 = _moonDirection.x;
        _3962 = _moonDirection.z;
        _3963 = _sunDirection.x;
        _3964 = _sunDirection.z;
        _3970 = ((exp2(((-0.0f - ((_3931 * _3946) * _3948)) / min(_3955, max(1.0f, _3953))) * 1.442695f) * _3929) * (0.5f - (dot(float3(_3963, _3873, _3964), float3(_3961, _3891, _3962)) * 0.5f)));
      }
    }
    if (__defer_3885_3893) {
      _3895 = _precomputedAmbient7.y;
      _3897 = _underwaterLightExtinction;
      if (!(_3897 == 0.0f)) {
        _3901 = _atmosphereSeaBaseline;
        _3903 = _viewPos.y;
        _3904 = _underwaterExtinctionStartDepth;
        _3907 = _underwaterExtinctionEndDepth;
        _3912 = saturate(((_3901 - _3904) - _3903) / (_3907 - _3904));  // [sem: expr_sat]
      } else {
        _3912 = 0.0f;  // [sem: expr_sat]
      }
      _3914 = _underwatertExtinctionScale.x;
      _3919 = _exposure0.x;
      _3921 = _inverseExposureBoostMax;
      _3970 = (exp2(((-0.0f - ((_3897 * _3912) * _3914)) / min(_3921, max(1.0f, _3919))) * 1.442695f) * _3895);
    }
    _3972 = _earthRadius;
    _3974 = _viewPos.x;
    _3975 = _viewPos.y;
    _3976 = _viewPos.z;
    _3977 = _3974 + _1073;
    _3978 = _3975 + _1074;
    _3979 = _3978 + _3972;
    _3980 = _3976 + _1075;
    _3986 = sqrt(((_3977 * _3977) + (_3979 * _3979)) + (_3980 * _3980));
    _3991 = dot(float3((_3977 / _3986), (_3979 / _3986), (_3980 / _3986)), float3(_3886, _3887, _3888));
    _3993 = _atmosphereThickness;
    _3997 = min(max(((_3986 - _3972) / _3993), 16.0f), (_3993 + -16.0f));
    _4005 = max(_3997, 0.0f);
    _4012 = (-0.0f - sqrt((_4005 + (_3972 * 2.0f)) * _4005)) / (_4005 + _3972);
    if (_3991 > _4012) {
      _4035 = ((exp2(log2(saturate((_3991 - _4012) / (1.0f - _4012))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4035 = ((exp2(log2(saturate((_4012 - _3991) / (_4012 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4040 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3997 + -16.0f) / (_3993 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4035), 0.0f);
    _4044 = _rayleighScatteringColor;
    _4057 = _mieAerosolDensity;
    _4058 = _mieAerosolAbsorption;
    _4062 = ((_4040.y * 2e-05f) * _4057) * (_4058 + 1.0f);
    _4064 = _ozoneRatio;
    _4080 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4044)) >> 16) & 255)))) * 1.9607843e-07f) + (_4064 * 2.0556001e-06f)) * _4040.x) + _4062) * -1.442695f);
    _4081 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4044)) >> 8) & 255)))) * 1.9607843e-07f) + (_4064 * 4.9788005e-06f)) * _4040.x) + _4062) * -1.442695f);
    _4082 = exp2(((((_4064 * 2.1360002e-07f) + (((float)((uint)((uint)(_4044 & 255)))) * 1.9607843e-07f)) * _4040.x) + _4062) * -1.442695f);
    _4098 = sqrt(_2629);
    _4100 = _cloudAltitude;
    _4106 = (_4100 - (max(((_4098 * _4098) + -400000.0f), 0.0f) * 1e-06f)) - _3975;
    _4114 = _cloudThickness;
    _4118 = (_4114 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3887 > 0.0f))) - (int)((int)(uint)((int)(_3887 < 0.0f)))))) * 0.5f))) + _4106;
    if (_1074 < _4106) {
      _4121 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3886, _3887, _3888));
      _4127 = select((abs(_4121) < 1e-08f), 1e+08f, ((_4118 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1073, _1074, _1075))) / _4121));
      _4133 = ((_4127 * _3886) + _1073);
      _4134 = _4118;
      _4135 = ((_4127 * _3888) + _1075);
    } else {
      _4133 = _1073;
      _4134 = _1074;
      _4135 = _1075;
    }
    _4146 = _cloudScatteringCoefficient;
    _4147 = _distanceScale;
    _4155 = saturate(abs(_3887) * 4.0f);  // [sem: expr_sat]
    _4157 = (_4155 * _4155) * exp2(((_4147 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4133 * 5e-05f) + 0.5f), ((_4134 - _4106) / _4114), ((_4135 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4146 / _4147));
    _4164 = ((1.0f - _4157) * saturate(((_1074 - _4114) - _4106) * 0.1f)) + _4157;
    _4165 = _4164 * (((_4081 * 0.33951f) + (_4080 * 0.61312f)) + (_4082 * 0.04737f));
    _4166 = _4164 * (((_4081 * 0.91636f) + (_4080 * 0.0702f)) + (_4082 * 0.01345f));
    _4167 = _4164 * (((_4081 * 0.10958f) + (_4080 * 0.02062f)) + (_4082 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4165/_4166/_4167 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4183 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4165 * _3970) : ((((_4165 * 0.61312f) + (_4166 * 0.33951f)) + (_4167 * 0.04737f)) * _3970);
    _4184 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4166 * _3970) : ((((_4165 * 0.0702f) + (_4166 * 0.91636f)) + (_4167 * 0.01345f)) * _3970);
    _4185 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4167 * _3970) : ((((_4165 * 0.02062f) + (_4166 * 0.10958f)) + (_4167 * 0.8698f)) * _3970);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4187 = _lightingParams.x;
    _4189 = _renderParams2.w;
    _4190 = float(_3818);
    _4191 = float(_3819);
    _4192 = float(_3820);
    if (!_2568) {
      _4198 = and(_185, ((uint)((int)(_1598) + (int)(-105)) < (uint)2));
    } else {
      _4198 = true;
    }
    _4200 = float(max(0.010002136h, _3821));
    _4201 = float(_3822);
    _4204 = (_1598 == 107);
    _4207 = or(_1667, or(((uint)((int)(_1598) + (int)(-11)) < (uint)9), or(_4204, _4198)));
    if (or((_1709 == 26), or((_1598 == 105), (_1598 == 28)))) {
      _4218 = true;
      _4220 = _4218;
      _4221 = _4204;
    } else {
      _4215 = (_1598 == 106);
      if (!(_1598 == 19)) {
        _4218 = _4215;
        _4220 = _4218;
        _4221 = _4204;
      } else {
        _4220 = _4215;
        _4221 = true;
      }
    }
    _4228 = float(_3869);
    _4229 = float(_3870);
    _4230 = float(_3871);
    _4232 = __3__36__0__0__g_sceneDecalMask.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1598 == 97) {
      _4244 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4232.x)) >> 2)))) * 0.015873017f);
      _4245 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4232.x) & 2)))) >> 1) + (int)(97));
      _4246 = 0.0f;
      _4247 = 0.0f;
      _4248 = 0.0f;
      _4249 = 0.0f;
    } else {
      _4244 = select(_4207, _4201, 0.0f);
      _4245 = _1598;
      _4246 = _1148;
      _4247 = _1149;
      _4248 = _1150;
      _4249 = _1151;
    }
    _4252 = (_4245 == 40);
    _4256 = float(saturate(_205));
    _4257 = _4256 * _4256;
    _4258 = _4257 * _4257;
    _4259 = _4258 * _4258;
    _4261 = _bufferSizeAndInvSize.z;
    _4262 = _bufferSizeAndInvSize.w;
    _4270 = ((_4259 * _4259) * select(or(or(_2372, or(_4220, _4221)), _4252), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4261 * _104), (_4262 * _105)), 0.0f))).y);
    _4275 = _4228 - (_4270 * _4228);
    _4276 = (_4270 * (1.0f - _4229)) + _4229;
    _4277 = _4230 - (_4270 * _4230);
    _4279 = rsqrt(dot(float3(_4275, _4276, _4277), float3(_4275, _4276, _4277)));  // [sem: invLength]
    _4280 = _4275 * _4279;
    _4281 = _4276 * _4279;
    _4282 = _4277 * _4279;
    _4283 = (_4245 == 37);
    if (!_4283) {
      _4287 = select(or(_4207, (_4245 == 54)), 0.0f, _4201);
      if ((_4245 & -5) == 51) {
        _4296 = _4287;
        _4297 = saturate(((_4191 + _4190) + _4192) * 1.2f);  // [sem: expr_sat]
      } else {
        _4296 = _4287;
        _4297 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4296 = 0.0f;
      _4297 = 1.0f;  // [sem: expr_sat]
    }
    _4303 = (0.7f / min(max(max(max(_4190, _4191), _4192), 0.01f), 0.7f)) * _4297;
    _4313 = (((_4303 * _4190) + -0.04f) * _4296) + 0.04f;
    _4314 = (((_4303 * _4191) + -0.04f) * _4296) + 0.04f;
    _4315 = (((_4303 * _4192) + -0.04f) * _4296) + 0.04f;
    _4316 = float(_3821);
    _4317 = _4245 & -2;
    _4318 = (_4317 == 64);
    _4321 = ((((int)(uint)(_4318)) & _3292) == 0);
    if (_4321) {
      _4334 = saturate(exp2((_4316 * _4316) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4324 = _cavityParams.z;
      _4334 = select((_4324 > 0.0f), select(_186, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _4335 = select(_3312, 1.0f, _4334);
    if (_4318) {
      _4341 = (_4335 * _4313);
      _4342 = (_4335 * _4314);
      _4343 = (_4335 * _4315);
    } else {
      _4341 = _4313;
      _4342 = _4314;
      _4343 = _4315;
    }
    _4344 = _4200 * _4200;
    _4345 = _4344 * _4344;
    _4347 = ((uint)((int)(_4245) + (int)(-97)) < (uint)2);
    _4349 = select(_4347, 0.5f, (_4200 * 0.60009766f));
    _4350 = _4349 * _4349;
    _4351 = _4350 * _4350;
    _4352 = (_4245 == 108);
    _4355 = (_4245 == 98);
    bool __defer_4340_4368 = false;
    if (!or(_4355, or(_4352, (_4317 == 96)))) {
      if ((uint)((int)(_4245) + (int)(-105)) < (uint)2) {
        _4369 = _185;
        __defer_4340_4368 = true;
      } else {
        if ((uint)_4245 > (uint)11) {
          if (!or(((uint)_4245 < (uint)21), (_4245 == 107))) {
            _4369 = false;
            __defer_4340_4368 = true;
          } else {
            _4372 = false;
            _4373 = true;
          }
        } else {
          if (!(_4245 == 6)) {
            _4369 = false;
            __defer_4340_4368 = true;
          } else {
            _4372 = false;
            _4373 = true;
          }
        }
      }
    } else {
      _4369 = true;
      __defer_4340_4368 = true;
    }
    if (__defer_4340_4368) {
      _4372 = _4369;
      _4373 = (_4245 == 7);
    }
    _4378 = exp2(log2(float(_3830.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4371;
    if (_3874) {
      __branch_chain_4371 = true;
    } else {
      _4381 = _moonDirection.y;
      if (_3873 > _4381) {
        __branch_chain_4371 = true;
      } else {
        __branch_chain_4371 = false;
      }
    }
    if (__branch_chain_4371) {
      _4384 = _sunDirection.x;
      _4385 = _sunDirection.z;
      _4390 = _4384;
      _4391 = _3873;
      _4392 = _4385;
    } else {
      _4387 = _moonDirection.x;
      _4388 = _moonDirection.z;
      _4390 = _4387;
      _4391 = _4381;
      _4392 = _4388;
    }
    _4393 = _4183 * _4187;
    _4394 = _4184 * _4187;
    _4395 = _4185 * _4187;
    _4396 = _4390 - _1078;
    _4397 = _4391 - _1079;
    _4398 = _4392 - _1080;
    _4400 = rsqrt(dot(float3(_4396, _4397, _4398), float3(_4396, _4397, _4398)));  // [sem: invLength]
    _4401 = _4400 * _4396;
    _4402 = _4400 * _4397;
    _4403 = _4400 * _4398;
    _4404 = dot(float3(float(select(_1667, _204, _3869)), float(select(_1667, _205, _3870)), float(select(_1667, _206, _3871))), float3(_4390, _4391, _4392));
    _4405 = dot(float3(_4280, _4281, _4282), float3(_4390, _4391, _4392));
    _4407 = saturate(dot(float3(_4280, _4281, _4282), float3(_1713, _1714, _1715)));  // [sem: expr_sat]
    _4409 = saturate(dot(float3(_4280, _4281, _4282), float3(_4401, _4402, _4403)));  // [sem: expr_sat]
    _4410 = dot(float3(_1713, _1714, _1715), float3(_4401, _4402, _4403));
    _4412 = saturate(dot(float3(_4390, _4391, _4392), float3(_4401, _4402, _4403)));  // [sem: expr_sat]
    _4413 = (_4317 == 66);
    _4414 = (_4245 == 52);
    _4415 = or(_4414, _4413);
    bool __defer_4389_4739 = false;
    if (_4415) {
      _4417 = max(0.05f, _4200);
      _4419 = _bevelParams.y;
      if (_4414) {
        _4423 = _globalLightParams.z;
        _4427 = _globalLightParams.w;
        _4432 = (((asfloat(_4423) * _4200) + _4419) + (asfloat(_4427) * float(_277)));
      } else {
        _4432 = _4419;
      }
      _4446 = _2632 + 1.0f;
      _4450 = (_1593 * 7.0f) + 1.0f;
      _4455 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1073, _1074, _1075), float3(((_1597 * _3315) - (_1596 * _3316)), ((_1595 * _3316) - (_1597 * _3314)), ((_1596 * _3314) - (_1595 * _3315)))) * 2.0f) / _4446) * _4450), (((dot(float3(_1073, _1074, _1075), float3(_1595, _1596, _1597)) * 0.5f) / _4446) * _4450)), 0.0f);
      _4462 = saturate((_4200 * 2.0f) + (_1593 * 0.5f));  // [sem: expr_sat]
      _4463 = _4455.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4464 = _4455.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4465 = _4455.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4476 = dot(float3(_1595, _1596, _1597), float3(_4390, _4391, _4392));
      _4477 = dot(float3(_1595, _1596, _1597), float3(_1713, _1714, _1715));
      _4483 = cos(abs(asin(_4477) - asin(_4476)) * 0.5f);
      _4487 = _4390 - (_4476 * _1595);
      _4488 = _4391 - (_4476 * _1596);
      _4489 = _4392 - (_4476 * _1597);
      _4493 = _1713 - (_4477 * _1595);
      _4494 = _1714 - (_4477 * _1596);
      _4495 = _1715 - (_4477 * _1597);
      _4502 = rsqrt((dot(float3(_4493, _4494, _4495), float3(_4493, _4494, _4495)) * dot(float3(_4487, _4488, _4489), float3(_4487, _4488, _4489))) + 0.0001f) * dot(float3(_4487, _4488, _4489), float3(_4493, _4494, _4495));
      _4506 = sqrt(saturate((_4502 * 0.5f) + 0.5f));
      _4511 = _debugNormal.x;
      _4513 = _debugNormal.y;
      _4515 = _4417 * _4417;
      _4517 = _globalLightParams.y;
      _4522 = _variableRateShadingParams.z;
      _4524 = saturate(_4522 * _4515);  // [sem: expr_sat]
      _4525 = _variableRateShadingParams.w;
      _4527 = saturate(_4525 * _4515);  // [sem: expr_sat]
      _4528 = _4417 * 0.4f;
      _4529 = log2(_4190);
      _4530 = log2(_4191);
      _4531 = log2(_4192);
      _4535 = _4477 + _4476;
      _4536 = _4535 - (_4511 * _4432);
      _4537 = _4506 * 1.4142135f;
      _4538 = saturate(asfloat(_4517) * _4515) * _4537;
      _4540 = (_4536 * _4536) * -0.5f;
      _4546 = exp2((_4540 / (_4538 * _4538)) * 1.442695f) / (_4538 * 2.5066283f);
      _4552 = 1.0f - sqrt(saturate((dot(float3(_1713, _1714, _1715), float3(_4390, _4391, _4392)) * 0.5f) + 0.5f));
      _4553 = _4552 * _4552;
      _4559 = (_4506 * 0.25f) * (((_4553 * _4553) * (_4552 * 0.9534794f)) + 0.046520565f);
      if (_4245 == 66) {
        _4562 = (_4528 * _4528) * _4537;
        _4574 = (((exp2((_4540 / (_4562 * _4562)) * 1.442695f) / (_4562 * 2.5066283f)) + _4546) * _4559);
      } else {
        _4574 = (_4559 * _4546);
      }
      _4578 = _4535 - _4432;
      _4587 = 1.0f / ((1.19f / _4483) + (_4483 * 0.36f));
      _4592 = ((_4587 * (0.6f - (_4502 * 0.8f))) + 1.0f) * _4506;
      _4598 = 1.0f - (sqrt(saturate(1.0f - (_4592 * _4592))) * _4483);
      _4599 = _4598 * _4598;
      _4603 = 0.9534794f - ((_4599 * _4599) * (_4598 * 0.9534794f));
      _4604 = _4587 * _4592;
      _4609 = (sqrt(1.0f - (_4604 * _4604)) * 0.5f) / _4483;
      _4621 = ((_4603 * _4603) * (exp2((((_4578 * _4578) * -0.5f) / (_4524 * _4524)) * 1.442695f) / (_4524 * 2.5066283f))) * exp2(-5.741926f - (_4502 * 5.265837f));
      _4625 = _4535 - (_4513 * _4432);
      _4635 = 1.0f - (_4483 * 0.5f);
      _4636 = _4635 * _4635;
      _4640 = (_4636 * _4636) * (0.9534794f - (_4483 * 0.4767397f));
      _4642 = 0.9534794f - _4640;
      _4643 = 0.8f / _4483;
      _4659 = (((_4642 * _4642) * (_4640 + 0.046520565f)) * (exp2((((_4625 * _4625) * -0.5f) / (_4527 * _4527)) * 1.442695f) / (_4527 * 2.5066283f))) * exp2((_4502 * 24.525816f) + -24.208424f);
      _4666 = saturate(_4405);  // [sem: _4405_sat]
      _4676 = -0.0f - _4666;
      _4687 = saturate((_4405 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4692 = max(0.001f, dot(float3(_4190, _4191, _4192), float3(0.3f, 0.59f, 0.11f)));
      _4711 = ((((1.0f - abs(_4405)) - _4687) * 0.33f) + _4687) * 0.07957747f;
      _4713 = (exp2(log2(_4190 / _4692) * (1.0f - _3835)) * _4711) * sqrt(_4190);
      _4715 = (exp2(log2(_4191 / _4692) * (1.0f - _3836)) * _4711) * sqrt(_4191);
      _4717 = (exp2(log2(_4192 / _4692) * (1.0f - _3837)) * _4711) * sqrt(_4192);
      _4724 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4659 * exp2(log2(exp2(_4529)) * _4643)) + (_4621 * exp2(_4609 * _4529))) * _4676)))));
      _4725 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4659 * exp2(log2(exp2(_4530)) * _4643)) + (_4621 * exp2(_4609 * _4530))) * _4676)))));
      _4726 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4659 * exp2(log2(exp2(_4531)) * _4643)) + (_4621 * exp2(_4609 * _4531))) * _4676)))));
      _4736 = -0.0f - min(0.0f, ((_3835 * 0.31830987f) * min(0.0f, (-0.0f - ((_4574 * (lerp(_4463, 1.0f, _4462))) * _4666)))));
      _4737 = -0.0f - min(0.0f, ((_3836 * 0.31830987f) * min(0.0f, (-0.0f - ((_4574 * (lerp(_4464, 1.0f, _4462))) * _4666)))));
      _4738 = -0.0f - min(0.0f, ((_3837 * 0.31830987f) * min(0.0f, (-0.0f - ((_4574 * (lerp(_4465, 1.0f, _4462))) * _4666)))));
      if (!_4413) {
        _4740 = _4724;
        _4741 = _4725;
        _4742 = _4726;
        _4743 = _4736;
        _4744 = _4737;
        _4745 = _4738;
        _4746 = _4713;
        _4747 = _4715;
        _4748 = _4717;
        __defer_4389_4739 = true;
      } else {
        _5204 = _4410;
        _5205 = _4409;
        _5206 = _4724;
        _5207 = _4725;
        _5208 = _4726;
        _5209 = _4736;
        _5210 = _4737;
        _5211 = _4738;
        _5212 = _4713;
        _5213 = _4715;
        _5214 = _4717;
      }
    } else {
      _4740 = 0.0f;
      _4741 = 0.0f;
      _4742 = 0.0f;
      _4743 = 0.0f;
      _4744 = 0.0f;
      _4745 = 0.0f;
      _4746 = 0.0f;
      _4747 = 0.0f;
      _4748 = 0.0f;
      __defer_4389_4739 = true;
    }
    if (__defer_4389_4739) {
      if (!_4414) {
        _4750 = (_4245 == 33);
        _4751 = (_4245 == 53);
        _4752 = or(_4750, _4751);
        bool __defer_4749_4919 = false;
        if (_4752) {
          _4759 = _effectiveMetallicForVelvet;
          _4767 = (saturate(_4404) * 0.31830987f) * (((saturate(1.0f - _4759) + -1.0f) * _4249) + 1.0f);
          _4773 = max(dot(float3(_4190, _4191, _4192), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4774 = sqrt(_4190);
          _4775 = sqrt(_4191);
          _4776 = sqrt(_4192);
          _4777 = _4774 - _4773;
          _4778 = _4775 - _4773;
          _4779 = _4776 - _4773;
          _4786 = saturate(1.0f - (pow(_4407, 4.0f)));  // [sem: expr_sat]
          _4799 = (((_4778 * _4246) + _4773) + ((_4778 * (_4249 - _4246)) * _4786)) * _4247;
          _4802 = saturate(1.0f - saturate(_4410));  // [sem: expr_sat]
          _4803 = _4802 * _4802;
          _4805 = (_4803 * _4803) * _4802;
          _4808 = _4805 * saturate(_4799 * 50.0f);
          _4809 = 1.0f - _4805;
          _4810 = _4809 * _4247;
          _4814 = (_4810 * (((_4777 * _4246) + _4773) + (_4786 * (_4777 * (_4249 - _4246))))) + _4808;
          _4815 = (_4809 * _4799) + _4808;
          _4816 = (_4810 * (((_4779 * _4246) + _4773) + ((_4779 * (_4249 - _4246)) * _4786))) + _4808;
          _4817 = min(_4409, 0.9999f);
          _4818 = _4817 * _4817;
          _4819 = 1.0f - _4818;
          _4831 = (((exp2(((-0.0f - _4818) / (_4819 * _4345)) * 1.442695f) * 4.0f) / (_4819 * _4819)) + 1.0f) / ((_4345 * 12.566371f) + 3.1415927f);
          _4835 = ((_4407 + _4405) - (_4407 * _4405)) * 4.0f;
          _4839 = (_4814 * _4831) / _4835;
          _4840 = (_4815 * _4831) / _4835;
          _4841 = (_4816 * _4831) / _4835;
          _4842 = 1.0f - _4344;
          _4854 = (((_4409 * _4345) - _4409) * _4409) + 1.0f;
          _4858 = (_4345 / ((_4854 * _4854) * 3.1415927f)) * (0.5f / ((((_4407 * _4842) + _4344) * _4404) + (_4407 * ((_4404 * _4842) + _4344))));
          _4874 = saturate(_4405);  // [sem: _4405_sat]
          _4879 = (_4248 * 1.5f) + 2.5f;
          _4880 = _4879 * _4879;
          _4890 = (max(0.0f, (0.3f - _4404)) * 0.25f) * ((exp2(_4880 * -0.48089835f) * 3.0f) + exp2(_4880 * -1.442695f));
          _4915 = (((1.0f - _4249) * 0.4774648f) * saturate(_4248)) * saturate((pow(_4409, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4404))) * 3.0f));
          _4920 = (_4915 * _4774);
          _4921 = (_4915 * _4775);
          _4922 = (_4915 * _4776);
          _4923 = ((((max((_4858 * _4814), 0.0f) - _4839) * _4246) + _4839) * _4874);
          _4924 = ((((max((_4858 * _4815), 0.0f) - _4840) * _4246) + _4840) * _4874);
          _4925 = ((((max((_4858 * _4816), 0.0f) - _4841) * _4246) + _4841) * _4874);
          _4926 = (((_4774 * _3835) * _4890) + _4767);
          _4927 = (((_4775 * _3836) * _4890) + _4767);
          _4928 = (((_4776 * _3837) * _4890) + _4767);
          __defer_4749_4919 = true;
        } else {
          if (or((_4404 > 0.0f), (_4405 > 0.0f))) {
            _4920 = 0.0f;
            _4921 = 0.0f;
            _4922 = 0.0f;
            _4923 = 0.0f;
            _4924 = 0.0f;
            _4925 = 0.0f;
            _4926 = 0.0f;
            _4927 = 0.0f;
            _4928 = 0.0f;
            __defer_4749_4919 = true;
          } else {
            _5204 = _4410;
            _5205 = _4409;
            _5206 = _4740;
            _5207 = _4741;
            _5208 = _4742;
            _5209 = _4743;
            _5210 = _4744;
            _5211 = _4745;
            _5212 = _4746;
            _5213 = _4747;
            _5214 = _4748;
          }
        }
        if (__defer_4749_4919) {
          if (!_4750) {
            bool __defer_4929_5091 = false;
            if (_4751) {
              _5092 = _4743;
              _5093 = _4744;
              _5094 = _4745;
              _5095 = _4746;
              _5096 = _4747;
              _5097 = _4748;
              __defer_4929_5091 = true;
            } else {
              _4931 = saturate(_4404);  // [sem: _4404_sat]
              _4932 = 1.0f - _4345;
              _4933 = 1.0f - _4412;
              _4934 = _4933 * _4933;
              _4937 = ((_4934 * _4934) * _4933) + _4412;
              _4938 = 1.0f - _4931;
              _4939 = _4938 * _4938;
              _4944 = 1.0f - _4407;
              _4945 = _4944 * _4944;
              _4972 = (_4931 * 0.31830987f) * ((((_4412 * ((((_4932 * 34.5f) + -59.0f) * _4932) + 24.5f)) * exp2(-0.0f - (max(((_4932 * 73.2f) + -21.2f), 8.9f) * sqrt(_4409)))) + _4937) + ((((1.0f - ((_4939 * _4939) * (_4938 * 0.75f))) * (1.0f - ((_4945 * _4945) * (_4944 * 0.75f)))) - _4937) * saturate((_4932 * 2.2f) + -0.5f)));
              _4975 = saturate(1.0f - saturate(_4410));  // [sem: expr_sat]
              _4976 = _4975 * _4975;
              _4978 = (_4976 * _4976) * _4975;
              _4981 = _4978 * saturate(_4342 * 50.0f);
              _4982 = 1.0f - _4978;
              _4986 = (_4982 * _4341) + _4981;
              _4987 = (_4982 * _4342) + _4981;
              _4988 = (_4982 * _4343) + _4981;
              if (!(_4245 == 29)) {
                _4990 = saturate(_4405);  // [sem: _4405_sat]
                _4991 = 1.0f - _4344;
                _5003 = (((_4409 * _4345) - _4409) * _4409) + 1.0f;
                _5007 = (_4345 / ((_5003 * _5003) * 3.1415927f)) * (0.5f / ((((_4407 * _4991) + _4344) * _4405) + (_4407 * ((_4405 * _4991) + _4344))));
                _5018 = (max((_5007 * _4986), 0.0f) * _4990);
                _5019 = (max((_5007 * _4987), 0.0f) * _4990);
                _5020 = (max((_5007 * _4988), 0.0f) * _4990);
              } else {
                _5018 = 0.0f;
                _5019 = 0.0f;
                _5020 = 0.0f;
              }
              bool __defer_5017_5063 = false;
              bool __defer_5017_5058 = false;
              if (_4318) {
                if (_4245 == 65) {
                  _5064 = _5018;
                  _5065 = _5019;
                  _5066 = _5020;
                  __defer_5017_5063 = true;
                } else {
                  _5028 = 1.0f - _4350;
                  _5040 = (((_4409 * _4351) - _4409) * _4409) + 1.0f;
                  _5044 = (_4351 / ((_5040 * _5040) * 3.1415927f)) * (0.5f / ((((_4407 * _5028) + _4350) * _4405) + (_4407 * ((_4405 * _5028) + _4350))));
                  _5051 = saturate(_4405) * 0.39990234f;
                  _5059 = ((max((_5044 * _4986), 0.0f) * _5051) + (_5018 * 0.60009766f));
                  _5060 = ((max((_5044 * _4987), 0.0f) * _5051) + (_5019 * 0.60009766f));
                  _5061 = ((max((_5044 * _4988), 0.0f) * _5051) + (_5020 * 0.60009766f));
                  __defer_5017_5058 = true;
                }
              } else {
                _5059 = _5018;
                _5060 = _5019;
                _5061 = _5020;
                __defer_5017_5058 = true;
              }
              if (__defer_5017_5058) {
                if (_4245 == 65) {
                  _5064 = _5059;
                  _5065 = _5060;
                  _5066 = _5061;
                  __defer_5017_5063 = true;
                } else {
                  _5092 = _5059;
                  _5093 = _5060;
                  _5094 = _5061;
                  _5095 = _4972;
                  _5096 = _4972;
                  _5097 = _4972;
                  __defer_4929_5091 = true;
                }
              }
              if (__defer_5017_5063) {
                _5068 = _exposure2.x;
                _5069 = max(1e-06f, _5068);
                _5078 = ((_4931 * 50.265484f) * (pow(_4407, 16.0f))) / (((_5069 * _5069) * 1e+06f) + 1.0f);
                _5165 = ((((_5078 * _4190) - _4972) * _4244) + _4972);
                _5166 = ((((_5078 * _4191) - _4972) * _4244) + _4972);
                _5167 = ((((_5078 * _4192) - _4972) * _4244) + _4972);
                _5168 = _4410;
                _5169 = _4409;
                _5170 = _5064;
                _5171 = _5065;
                _5172 = _5066;
              }
            }
            if (__defer_4929_5091) {
              if (or(_4283, (_4245 == 54))) {
                _5102 = dot(float3(_1713, _1714, _1715), float3(_4280, _4281, _4282)) * 2.0f;
                _5106 = _1713 - (_5102 * _4280);
                _5107 = _1714 - (_5102 * _4281);
                _5108 = _1715 - (_5102 * _4282);
                _5109 = _4390 - _5106;
                _5110 = _4391 - _5107;
                _5111 = _4392 - _5108;
                _5113 = rsqrt(dot(float3(_5109, _5110, _5111), float3(_5109, _5110, _5111)));  // [sem: invLength]
                _5114 = _5109 * _5113;
                _5115 = _5110 * _5113;
                _5116 = _5111 * _5113;
                _5117 = -0.0f - _5106;
                _5118 = -0.0f - _5107;
                _5119 = -0.0f - _5108;
                _5121 = saturate(dot(float3(_4280, _4281, _4282), float3(_5117, _5118, _5119)));  // [sem: expr_sat]
                _5123 = saturate(dot(float3(_4280, _4281, _4282), float3(_5114, _5115, _5116)));  // [sem: expr_sat]
                _5125 = saturate(_4405);  // [sem: _4405_sat]
                _5136 = 1.0f - ((_5123 * _5123) * 0.9f);
                _5139 = (0.03183099f / (_5136 * _5136)) * (0.5f / ((((_5121 * 0.9f) + 0.1f) * _4405) + (_5121 * ((_4405 * 0.9f) + 0.1f))));
                _5165 = _5095;
                _5166 = _5096;
                _5167 = _5097;
                _5168 = dot(float3(_5117, _5118, _5119), float3(_5114, _5115, _5116));
                _5169 = _5123;
                _5170 = (((float(half(max((_5139 * _4190), 0.0f) * _5125)) - _5092) * 0.875f) + _5092);
                _5171 = (((float(half(max((_5139 * _4191), 0.0f) * _5125)) - _5093) * 0.875f) + _5093);
                _5172 = (((float(half(max((_5139 * _4192), 0.0f) * _5125)) - _5094) * 0.875f) + _5094);
              } else {
                _5165 = _5095;
                _5166 = _5096;
                _5167 = _5097;
                _5168 = _4410;
                _5169 = _4409;
                _5170 = _5092;
                _5171 = _5093;
                _5172 = _5094;
              }
            }
          } else {
            _5165 = _4746;
            _5166 = _4747;
            _5167 = _4748;
            _5168 = _4410;
            _5169 = _4409;
            _5170 = _4743;
            _5171 = _4744;
            _5172 = _4745;
          }
          _5194 = select(_4752, _4923, _5170) * _3835;
          _5195 = select(_4752, _4924, _5171) * _3836;
          _5196 = select(_4752, _4925, _5172) * _3837;
          _5204 = _5168;
          _5205 = _5169;
          _5206 = select(_4752, 0.0f, _4740);
          _5207 = select(_4752, 0.0f, _4741);
          _5208 = select(_4752, 0.0f, _4742);
          _5209 = select(_4752, (_5194 + _4920), _5194);
          _5210 = select(_4752, (_5195 + _4921), _5195);
          _5211 = select(_4752, (_5196 + _4922), _5196);
          _5212 = (select(_4752, _4926, (-0.0f - min(-0.0f, (-0.0f - _5165)))) * _3835);
          _5213 = (select(_4752, _4927, (-0.0f - min(-0.0f, (-0.0f - _5166)))) * _3836);
          _5214 = (select(_4752, _4928, (-0.0f - min(-0.0f, (-0.0f - _5167)))) * _3837);
        }
      } else {
        _5204 = _4410;
        _5205 = _4409;
        _5206 = _4740;
        _5207 = _4741;
        _5208 = _4742;
        _5209 = _4743;
        _5210 = _4744;
        _5211 = _4745;
        _5212 = _4746;
        _5213 = _4747;
        _5214 = _4748;
      }
    }
    if (_4373) {
      _5218 = max(0.0f, (0.3f - _4404)) * 0.23190688f;
      _5226 = ((_5218 * _3835) + _5212);
      _5227 = ((_5218 * _3836) + _5213);
      _5228 = ((_5218 * _3837) + _5214);
    } else {
      _5226 = _5212;
      _5227 = _5213;
      _5228 = _5214;
    }
    if (_4252) {
      _5232 = max(0.0f, (0.3f - _4404)) * 0.23190688f;
      _5240 = ((_5232 * _3835) + _5226);
      _5241 = ((_5232 * _3836) + _5227);
      _5242 = ((_5232 * _3837) + _5228);
    } else {
      _5240 = _5226;
      _5241 = _5227;
      _5242 = _5228;
    }
    _5244 = 1.0f - (_5204 * 0.85f);
    bool __defer_5239_5606 = false;
    bool __defer_5239_5593 = false;
    bool __defer_5239_5579 = false;
    if (_4318) {
      _5248 = max(4.0f, _4378);
      _5249 = _5248 * _5248;
      _5251 = exp2(_5249 * -225.4211f);
      _5256 = exp2(_5249 * -29.807749f);
      _5264 = exp2(_5249 * -7.7149463f);
      _5270 = exp2(_5249 * -2.5444357f);
      _5272 = _5270 * 0.007f;
      _5277 = exp2(_5249 * -0.72497237f);
      _5292 = saturate(dot(float3(_4390, _4391, _4392), float3((-0.0f - _3314), (-0.0f - _3315), (-0.0f - _3316))) + 0.3f) * 0.31830987f;
      _5580 = ((_5292 * ((((((_5256 * 0.1f) + (_5251 * 0.233f)) + (_5264 * 0.118f)) + (_5270 * 0.113f)) + (_5277 * 0.358f)) + (exp2(_5249 * -0.19469568f) * 0.078f))) + _5240);
      _5581 = ((_5292 * (((((_5256 * 0.336f) + (_5251 * 0.455f)) + (_5264 * 0.198f)) + _5272) + (_5277 * 0.004f))) + _5241);
      _5582 = ((_5292 * (((_5256 * 0.344f) + (_5251 * 0.649f)) + _5272)) + _5242);
      __defer_5239_5579 = true;
    } else {
      bool __defer_5299_5560 = false;
      if (_4415) {
        _5302 = dot(float3(_4190, _4191, _4192), float3(0.212671f, 0.71516f, 0.072169f)) * _4189;
        _5305 = _5302 + (_1644 - (_5302 * _1644));
        _5312 = (pow(_3835, 1.2f));
        _5313 = (pow(_3836, 1.2f));
        _5314 = (pow(_3837, 1.2f));
        _5320 = saturate(abs(dot(float3(_4390, _4391, _4392), float3(_1595, _1596, _1597))));  // [sem: expr_sat]
        _5329 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5320, _4200, saturate(sqrt(sqrt(_4190)))), 0.0f);
        _5332 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5320, _4200, saturate(sqrt(sqrt(_4191)))), 0.0f);
        _5335 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5320, _4200, saturate(sqrt(sqrt(_4192)))), 0.0f);
        _5344 = min(0.99f, _5329.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5345 = min(0.99f, _5332.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5346 = min(0.99f, _5335.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5347 = min(0.99f, _5329.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5348 = min(0.99f, _5332.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5349 = min(0.99f, _5335.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5350 = _5344 * _5344;
        _5351 = _5345 * _5345;
        _5352 = _5346 * _5346;
        _5353 = _5347 * _5347;
        _5354 = _5348 * _5348;
        _5355 = _5349 * _5349;
        _5356 = _5353 * _5347;
        _5357 = _5354 * _5348;
        _5358 = _5355 * _5349;
        _5359 = 1.0f - _5350;
        _5360 = 1.0f - _5351;
        _5361 = 1.0f - _5352;
        _5371 = _5359 * _5359;
        _5372 = _5360 * _5360;
        _5373 = _5361 * _5361;
        _5374 = _5371 * _5359;
        _5375 = _5372 * _5360;
        _5376 = _5373 * _5361;
        _5384 = min(max(_4200, 0.18f), 0.6f);
        _5385 = _5384 * _5384;
        _5386 = _5385 * 0.25f;
        _5387 = _5385 * 4.0f;
        _5389 = (_5345 + _5344) + _5346;
        _5390 = _5344 / _5389;
        _5391 = _5345 / _5389;
        _5392 = _5346 / _5389;
        _5393 = dot(float3(_5385, _5386, _5387), float3(_5390, _5391, _5392));
        _5394 = _5393 * _5393;
        _5398 = (asin(min(max(dot(float3(_1595, _1596, _1597), float3(_1713, _1714, _1715)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1595, _1596, _1597), float3(_4390, _4391, _4392)), -1.0f), 1.0f))) * 0.5f;
        _5399 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5390, _5391, _5392));
        _5409 = _5399 * _5399;
        _5432 = (_5348 + _5347) + _5349;
        _5436 = dot(float3(_5385, _5386, _5387), float3((_5347 / _5432), (_5348 / _5432), (_5349 / _5432)));
        _5440 = sqrt((_5436 * _5436) + (_5394 * 2.0f));
        _5458 = (_5436 * 3.0f) + (_5393 * 2.0f);
        _5465 = (((_5356 + _5347) * ((_5350 * 0.7f) + 1.0f)) * _5440) / ((_5458 * _5356) + _5347);
        _5466 = (((_5357 + _5348) * ((_5351 * 0.7f) + 1.0f)) * _5440) / ((_5458 * _5357) + _5348);
        _5467 = (((_5358 + _5349) * ((_5352 * 0.7f) + 1.0f)) * _5440) / ((_5458 * _5358) + _5349);
        _5471 = _5398 - (((_5409 * (((_5350 * 4.0f) * _5353) + (_5371 * 2.0f))) * (1.0f - ((_5353 * 2.0f) / _5371))) / _5374);
        _5478 = _5398 - (((_5409 * (((_5351 * 4.0f) * _5354) + (_5372 * 2.0f))) * (1.0f - ((_5354 * 2.0f) / _5372))) / _5375);
        _5485 = _5398 - (((_5409 * (((_5352 * 4.0f) * _5355) + (_5373 * 2.0f))) * (1.0f - ((_5355 * 2.0f) / _5373))) / _5376);
        _5493 = (1.0f - _1593) * 2.1f;
        _5514 = (_1593 * 0.31830987f) * saturate(_4404);
        _5561 = _5312;
        _5562 = _5313;
        _5563 = _5314;
        _5564 = (((_5305 * _4393) * _5312) * ((((((_5356 * _5350) / _5374) + ((_5347 * _5350) / _5359)) * _5493) * exp2((((_5471 * _5471) * -0.5f) / ((_5465 * _5465) + _5394)) * 1.442695f)) + _5206));
        _5565 = (((_5305 * _4394) * _5313) * ((((((_5357 * _5351) / _5375) + ((_5348 * _5351) / _5360)) * _5493) * exp2((((_5478 * _5478) * -0.5f) / ((_5466 * _5466) + _5394)) * 1.442695f)) + _5207));
        _5566 = (((_5305 * _4395) * _5314) * ((((((_5358 * _5352) / _5376) + ((_5349 * _5352) / _5361)) * _5493) * exp2((((_5485 * _5485) * -0.5f) / ((_5467 * _5467) + _5394)) * 1.442695f)) + _5208));
        _5567 = (_5514 * _5312);
        _5568 = (_5514 * _5313);
        _5569 = (_5514 * _5314);
        __defer_5299_5560 = true;
      } else {
        if (_4372) {
          if (_4245 == 97) {
            _5607 = ((_5209 * _4393) * _3835);
            _5608 = ((_5210 * _4394) * _3836);
            _5609 = ((_5211 * _4395) * _3837);
            _5610 = (_5240 * _4393);
            _5611 = (_5241 * _4394);
            _5612 = (_5242 * _4395);
            _5613 = _5206;
            _5614 = _5207;
            _5615 = _5208;
            _5616 = _3835;
            _5617 = _3836;
            _5618 = _3837;
            __defer_5239_5606 = true;
          } else {
            if ((uint)((int)(_4245) + (int)(-105)) < (uint)2) {
              _5561 = _3835;
              _5562 = _3836;
              _5563 = _3837;
              _5564 = _5206;
              _5565 = _5207;
              _5566 = _5208;
              _5567 = _5240;
              _5568 = _5241;
              _5569 = _5242;
              __defer_5299_5560 = true;
            } else {
              if (!(_4378 >= 999.9f)) {
                _5545 = ((max(0.002f, _4378) * 0.4f) / ((_4244 * 100.0f) + 0.1f));
              } else {
                _5545 = 1000.0f;
              }
              _5546 = _5545 * _5545;
              _5556 = (((_4244 * 0.25f) * (0.022082746f / (_5244 * _5244))) * max(0.0f, (0.3f - _4404))) * ((exp2(_5546 * -0.48089835f) * 3.0f) + exp2(_5546 * -1.442695f));
              _5580 = (_5556 + _5240);
              _5581 = (_5556 + _5241);
              _5582 = (_5556 + _5242);
              __defer_5239_5579 = true;
            }
          }
        } else {
          _5580 = _5240;
          _5581 = _5241;
          _5582 = _5242;
          __defer_5239_5579 = true;
        }
      }
      if (__defer_5299_5560) {
        _5594 = ((_5209 * _4393) * _5561);
        _5595 = ((_5210 * _4394) * _5562);
        _5596 = ((_5211 * _4395) * _5563);
        _5597 = (_5567 * _4393);
        _5598 = (_5568 * _4394);
        _5599 = (_5569 * _4395);
        _5600 = _5564;
        _5601 = _5565;
        _5602 = _5566;
        _5603 = _5561;
        _5604 = _5562;
        _5605 = _5563;
        __defer_5239_5593 = true;
      }
    }
    if (__defer_5239_5579) {
      _5583 = _5580 * _4393;
      _5584 = _5581 * _4394;
      _5585 = _5582 * _4395;
      _5587 = (_5209 * _4393) * _3835;
      _5589 = (_5210 * _4394) * _3836;
      _5591 = (_5211 * _4395) * _3837;
      bool __branch_chain_5579;
      if (_4245 == 97) {
        _5607 = _5587;
        _5608 = _5589;
        _5609 = _5591;
        _5610 = _5583;
        _5611 = _5584;
        _5612 = _5585;
        _5613 = _5206;
        _5614 = _5207;
        _5615 = _5208;
        _5616 = _3835;
        _5617 = _3836;
        _5618 = _3837;
        __branch_chain_5579 = true;
      } else {
        _5594 = _5587;
        _5595 = _5589;
        _5596 = _5591;
        _5597 = _5583;
        _5598 = _5584;
        _5599 = _5585;
        _5600 = _5206;
        _5601 = _5207;
        _5602 = _5208;
        _5603 = _3835;
        _5604 = _3836;
        _5605 = _3837;
        if (_4355) {
          _5607 = _5594;
          _5608 = _5595;
          _5609 = _5596;
          _5610 = _5597;
          _5611 = _5598;
          _5612 = _5599;
          _5613 = _5600;
          _5614 = _5601;
          _5615 = _5602;
          _5616 = _5603;
          _5617 = _5604;
          _5618 = _5605;
          __branch_chain_5579 = true;
        } else {
          _5748 = _5597;
          _5749 = _5598;
          _5750 = _5599;
          _5751 = _5600;
          _5752 = _5601;
          _5753 = _5602;
          _5754 = _5594;
          _5755 = _5595;
          _5756 = _5596;
          __branch_chain_5579 = false;
        }
      }
      if (__branch_chain_5579) {
        __defer_5239_5606 = true;
      }
    }
    if (__defer_5239_5593) {
      if (_4355) {
        _5607 = _5594;
        _5608 = _5595;
        _5609 = _5596;
        _5610 = _5597;
        _5611 = _5598;
        _5612 = _5599;
        _5613 = _5600;
        _5614 = _5601;
        _5615 = _5602;
        _5616 = _5603;
        _5617 = _5604;
        _5618 = _5605;
        __defer_5239_5606 = true;
      } else {
        _5748 = _5597;
        _5749 = _5598;
        _5750 = _5599;
        _5751 = _5600;
        _5752 = _5601;
        _5753 = _5602;
        _5754 = _5594;
        _5755 = _5595;
        _5756 = _5596;
      }
    }
    if (__defer_5239_5606) {
      if (and((_121 < 1000.0f), (_3822 == 0.0h))) {
        if (!(abs(_3315) > 0.99f)) {
          _5626 = -0.0f - _3316;
          _5628 = rsqrt(dot(float3(_5626, 0.0f, _3314), float3(_5626, 0.0f, _3314)));  // [sem: invLength]
          _5632 = (_5628 * _5626);
          _5633 = (_5628 * _3314);
        } else {
          _5632 = 1.0f;
          _5633 = 0.0f;
        }
        _5635 = -0.0f - (_3315 * _5633);
        _5638 = (_5633 * _3314) - (_5632 * _3316);
        _5639 = _5632 * _3315;
        _5641 = rsqrt(dot(float3(_5635, _5638, _5639), float3(_5635, _5638, _5639)));  // [sem: invLength]
        _5649 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5632, 0.0f, _5633), float3(_3977, _3978, _3980)), dot(float3((_5641 * _5635), (_5638 * _5641), (_5641 * _5639)), float3(_3977, _3978, _3980))), 0.0f);
        _5653 = _5649.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5654 = _5649.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5655 = _5649.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5657 = rsqrt(dot(float3(_5653, _5654, _5655), float3(_5653, _5654, _5655)));  // [sem: invLength]
        _5661 = (_5653 * _5657) + _4280;
        _5662 = (_5654 * _5657) + _4281;
        _5663 = (_5655 * _5657) + _4282;
        _5665 = rsqrt(dot(float3(_5661, _5662, _5663), float3(_5661, _5662, _5663)));  // [sem: invLength]
        _5666 = _5661 * _5665;
        _5667 = _5662 * _5665;
        _5668 = _5663 * _5665;
        _5680 = abs(((_102 * 2.0f) * _4261) + -1.0f);
        _5681 = abs(1.0f - ((_103 * 2.0f) * _4262));
        _5684 = saturate(_5680 * _5680);  // [sem: expr_sat]
        _5685 = saturate(_5681 * _5681);  // [sem: expr_sat]
        _5699 = dot(float3((-0.0f - _5666), (-0.0f - _5667), (-0.0f - _5668)), float3(_4390, _4391, _4392));
        _5701 = saturate(dot(float3(_5666, _5667, _5668), float3(_1713, _1714, _1715)));  // [sem: expr_sat]
        _5703 = saturate(1.0f - _5204);  // [sem: expr_sat]
        _5704 = _5703 * _5703;
        _5706 = (_5704 * _5704) * _5703;
        _5722 = 1.0f - ((_5205 * _5205) * 0.9999f);
        _5729 = (max((((3.1830987e-05f / (_5722 * _5722)) * (0.5f / ((((_5701 * 0.9999f) + 0.0001f) * _5699) + (_5701 * ((_5699 * 0.9999f) + 0.0001f))))) * (lerp(_5706, 1.0f, 0.08f))), 0.0f) * saturate(_5699)) + (exp2(log2(saturate(dot(float3(_1713, _1714, _1715), float3(_5666, _5667, _5668)))) * 1024.0f) * 50.0f);
        _5734 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5685 * _5685) * (3.0f - (_5685 * 2.0f)))) * (1.0f - ((_5684 * _5684) * (3.0f - (_5684 * 2.0f)))));
        _5748 = _5610;
        _5749 = _5611;
        _5750 = _5612;
        _5751 = _5613;
        _5752 = _5614;
        _5753 = _5615;
        _5754 = ((((_5734 * _4393) * _5616) * _5729) + _5607);
        _5755 = ((((_5734 * _4394) * _5617) * _5729) + _5608);
        _5756 = ((((_5734 * _4395) * _5618) * _5729) + _5609);
      } else {
        _5748 = _5610;
        _5749 = _5611;
        _5750 = _5612;
        _5751 = _5613;
        _5752 = _5614;
        _5753 = _5615;
        _5754 = _5607;
        _5755 = _5608;
        _5756 = _5609;
      }
    }
    _5763 = _5748 + _3823;
    _5764 = _5749 + _3824;
    _5765 = _5750 + _3825;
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
          float3(_1713, _1714, _1715),
          float3(_4390, _4391, _4392),
          float3(float(select(_1667, _204, _3869)), float(select(_1667, _205, _3870)), float(select(_1667, _206, _3871))),
          _4404,
          float3(_3835, _3836, _3837),
          float3(_4393, _4394, _4395));
      _5763 += _rndx_ft.x;
      _5764 += _rndx_ft.y;
      _5765 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5767 = _frameNumber.x;
    _5768 = (uint)((uint)(_5767)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5768)) + (uint)((uint)(_99)))) | (int)((int)((uint)((uint)(_5768)) + (uint)((uint)(_101))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_99) >> 5), ((int)(_101) >> 5))] = float4((half)(half(_5763)), (half)(half(_5764)), (half)(half(_5765)), 1.0f);
    }
    _5783 = ((uint)(_4245 & 24) > (uint)23);
    if (_4321) {
      _5800 = saturate(exp2((_4316 * _4316) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5790 = _cavityParams.z;
      _5800 = select((_5790 > 0.0f), select(_186, 0.0f, _1707), 1.0f);  // [sem: expr_sat]
    }
    _5802 = _cavityParams.x;
    _5822 = _lightingParams.x;
    _5824 = _sunDirection.y;
    bool __branch_chain_5799;
    if (_5824 > 0.0f) {
      __branch_chain_5799 = true;
    } else {
      _5828 = _moonDirection.y;
      if (_5824 > _5828) {
        __branch_chain_5799 = true;
      } else {
        __branch_chain_5799 = false;
      }
    }
    if (__branch_chain_5799) {
      _5831 = _sunDirection.x;
      _5832 = _sunDirection.z;
      _5837 = _5831;
      _5838 = _5824;
      _5839 = _5832;
    } else {
      _5834 = _moonDirection.x;
      _5835 = _moonDirection.z;
      _5837 = _5834;
      _5838 = _5828;
      _5839 = _5835;
    }
    if (and((_1101 > 0.0f), (_4245 == 55))) {
      _5845 = saturate(dot(float3(_4228, _4229, _4230), float3(_1713, _1714, _1715)));  // [sem: expr_sat]
      _5848 = 1.0f - saturate(dot(float3(_3314, _3315, _3316), float3(_1713, _1714, _1715)));
      _5849 = _5848 * _5848;
      _5853 = (1.0f - ((_5849 * _5849) * _5848)) * 0.96f;
      _5860 = sqrt(((_5845 * _5845) * 0.354308f) + 0.645692f) * ((_1102 * 0.9071999f) + 0.898f);
      _5861 = _5860 * 2.2256844f;
      _5862 = _5860 * 1.9968051f;
      _5863 = _5860 * 1.805706f;
      _5864 = _5860 * 1.6498927f;
      _5881 = 8.570963f / _5860;
      _5882 = _5881 * 0.4493f;
      _5883 = _5881 * 0.5008f;
      _5884 = _5881 * 0.5538f;
      _5885 = _5881 * 0.6061f;
      _5886 = _5882 * abs(_5861 - floor(_5861 + 0.5f));
      _5887 = _5883 * abs(_5862 - floor(_5862 + 0.5f));
      _5888 = _5884 * abs(_5863 - floor(_5863 + 0.5f));
      _5889 = _5885 * abs(_5864 - floor(_5864 + 0.5f));
      _5890 = _5882 - _5886;
      _5891 = _5883 - _5887;
      _5892 = _5884 - _5888;
      _5893 = _5885 - _5889;
      _5918 = exp2((_5890 * _5890) * -1.442695f) + exp2((_5886 * _5886) * -1.442695f);
      _5919 = exp2((_5891 * _5891) * -1.442695f) + exp2((_5887 * _5887) * -1.442695f);
      _5920 = exp2((_5892 * _5892) * -1.442695f) + exp2((_5888 * _5888) * -1.442695f);
      _5921 = exp2((_5893 * _5893) * -1.442695f) + exp2((_5889 * _5889) * -1.442695f);
      _5934 = _5853 * _1101;
      _5935 = saturate((dot(float4(_5918, _5919, _5920, _5921), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5934;
      _5936 = saturate((dot(float4(_5918, _5919, _5920, _5921), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5934;
      _5937 = saturate((dot(float4(_5918, _5919, _5920, _5921), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5934;
      _5938 = _5837 - _1078;
      _5939 = _5838 - _1079;
      _5940 = _5839 - _1080;
      _5942 = rsqrt(dot(float3(_5938, _5939, _5940), float3(_5938, _5939, _5940)));  // [sem: invLength]
      _5947 = saturate(dot(float3(_4228, _4229, _4230), float3((_5942 * _5938), (_5942 * _5939), (_5942 * _5940))));  // [sem: expr_sat]
      _5949 = saturate(dot(float3(_4228, _4229, _4230), float3(_5837, _5838, _5839)));  // [sem: expr_sat]
      _5952 = 1.0f - ((_5947 * _5947) * 0.9919f);
      _5955 = (_5845 * 2.0f) * _5949;
      _5966 = 1.0f - saturate(dot(float3(_3314, _3315, _3316), float3(_5837, _5838, _5839)));
      _5967 = _5966 * _5966;
      _5973 = ((_5822 * 0.96f) * (((0.0012891551f / max(((((_5949 + _5845) - _5955) * 0.09f) + _5955), 1e-05f)) * _5949) / (_5952 * _5952))) * (1.0f - ((_5967 * _5967) * _5966));
      _5984 = saturate(0.9875406f - ((1.0f - _5845) * 0.00161676f)) * _5853;
      _6004 = ((1.0f - _5935) * _5763);
      _6005 = ((1.0f - _5936) * _5764);
      _6006 = ((1.0f - _5937) * _5765);
      _6007 = (((((_4183 * _3835) * _5973) + (_5984 * (max(_3540, 0.0f) / max(((_3531 * _2554) + _3532), 0.001f)))) * _5935) + _3540);
      _6008 = (((((_4184 * _3836) * _5973) + (_5984 * (max(_3542, 0.0f) / max(((_3531 * _2555) + _3532), 0.001f)))) * _5936) + _3542);
      _6009 = (((((_4185 * _3837) * _5973) + (_5984 * (max(_3544, 0.0f) / max(((_3531 * _2556) + _3532), 0.001f)))) * _5937) + _3544);
    } else {
      _6004 = _5763;
      _6005 = _5764;
      _6006 = _5765;
      _6007 = _3540;
      _6008 = _3542;
      _6009 = _3544;
    }
    _6011 = _underwaterLightExtinction;
    if (!(_6011 == 0.0f)) {
      _6015 = _atmosphereSeaBaseline;
      _6017 = _viewPos.y;
      _6018 = _underwaterExtinctionStartDepth;
      _6021 = _underwaterExtinctionEndDepth;
      _6026 = saturate(((_6015 - _6018) - _6017) / (_6021 - _6018));  // [sem: expr_sat]
    } else {
      _6026 = 0.0f;  // [sem: expr_sat]
    }
    _6028 = _underwatertExtinctionScale.x;
    _6033 = _exposure0.x;
    _6035 = _inverseExposureBoostMax;
    _6039 = exp2(((-0.0f - ((_6011 * _6026) * _6028)) / min(_6035, max(1.0f, _6033))) * 1.442695f);
    if (and((_184 == 2), (_4245 != 55))) {
      _6056 = (_4245 == 64);
      _6057 = select(_6056, 0.15f, 0.07f);
      _6059 = _4228 - _3314;
      _6060 = _4229 - _3315;
      _6061 = _4230 - _3316;
      _6070 = _1665 + -0.5f;
      _6071 = _6070 * 0.4f;
      _6081 = ((_6071 + 0.2f) + (saturate(float(_277) * 10.0f) * 0.8f)) * select(_6056, 0.51f, 0.34f);
      _6084 = (((((_6071 + 0.1f) + (saturate(sqrt(((_6060 * _6060) + (_6059 * _6059)) + (_6061 * _6061)) * 3.3333333f) * 0.9f)) * 0.2f) - _6081) * _4201) + _6081;
      _6090 = saturate(_6070 * 2.5000002f);  // [sem: expr_sat]
      _6100 = (saturate(_6084 * 33.333336f) * (lerp(_6057, 0.7f, _4201))) * (1.0f - (((_6090 * _6090) * (1.0f - _4201)) * (3.0f - (_6090 * 2.0f))));
      if (!(_6100 <= 0.0f)) {
        _6106 = _4201 * (_4190 + -0.04f);
        _6107 = _4201 * (_4191 + -0.04f);
        _6108 = _4201 * (_4192 + -0.04f);
        _6115 = _2859 * _2859;
        _6117 = (_6115 * _6115) * _2859;
        _6121 = (_6106 + 0.04f) + ((0.96f - _6106) * _6117);
        _6122 = (_6107 + 0.04f) + ((0.96f - _6107) * _6117);
        _6123 = (_6108 + 0.04f) + ((0.96f - _6108) * _6117);
        _6127 = 1.0f / max(_6121, 0.0001f);
        _6128 = 1.0f / max(_6122, 0.0001f);
        _6129 = 1.0f / max(_6123, 0.0001f);
        _6130 = _6117 * 1.0054687f;
        _6132 = 1.0054687f - _6130;
        _6133 = _6132 * _6132;
        _6138 = 0.17f - (_4201 * 0.17f);
        _6139 = _6138 + (_4201 * _4190);
        _6140 = _6138 + (_4201 * _4191);
        _6141 = _6138 + (_4201 * _4192);
        _6142 = sqrt(_6139);
        _6143 = sqrt(_6140);
        _6144 = sqrt(_6141);
        _6145 = dot(float3(1.0f, _2859, _4201), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _6146 = dot(float3(1.0f, _2859, _4201), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _6147 = dot(float3(1.0f, _2859, _4201), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _6148 = dot(float3(1.0f, _2859, _4201), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _6180 = (dot(float3(1.0f, _2859, _4201), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _6133) - (_6146 * 0.5f);
        _6181 = (dot(float3(1.0f, _2859, _4201), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _6133) - (_6147 * 0.5f);
        _6182 = (dot(float3(1.0f, _2859, _4201), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _6133) - (_6148 * 0.5f);
        _6183 = (_6130 + -0.0054686805f) + ((dot(float3(1.0f, _2859, _4201), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _6133) - (_6145 * 0.5f));
        _6202 = dot(float3(1.0f, _2859, _4201), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _6203 = dot(float3(1.0f, _2859, _4201), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _6204 = dot(float3(1.0f, _2859, _4201), float3(-4.546882f, 0.117584586f, 7.106242f));
        _6205 = dot(float3(1.0f, _2859, _4201), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _6226 = 1.0f / ((_4201 * 0.026411017f) + 0.001f);
        _6227 = _6226 * -0.5f;
        _6232 = (_6226 * 0.01772913f) + 0.5f;
        _6241 = dot(float3(_4201, _2859, (_4201 * _2859)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _6243 = -0.13003345f - (_4201 * 0.6489883f);
        _6248 = sqrt(((_1721 * _1721) * 0.46277f) + 0.53723f) * _6084;
        _6255 = cos(dot(float3(_6248, _6139, saturate((_6227 * _6139) + _6232)), float3(30.282892f, _6243, 2.3884685f)) + _6241);
        _6256 = cos(dot(float3(_6248, _6140, saturate((_6227 * _6140) + _6232)), float3(34.52816f, _6243, 2.3884685f)) + _6241);
        _6257 = cos(dot(float3(_6248, _6141, saturate((_6227 * _6141) + _6232)), float3(41.511383f, _6243, 2.3884685f)) + _6241);
        _6270 = max((((((((_6182 * _6142) + _6181) * _6142) + _6180) * _6142) + _6183) + ((((((((_6205 * _6142) + _6204) * _6142) + _6203) * _6142) + _6202) + (_6255 * ((((((_6148 * _6142) + _6147) * _6142) + _6146) * _6142) + _6145))) * _6255)), 0.0f);
        _6271 = max((((((((_6182 * _6143) + _6181) * _6143) + _6180) * _6143) + _6183) + ((((((((_6205 * _6143) + _6204) * _6143) + _6203) * _6143) + _6202) + (_6256 * ((((((_6148 * _6143) + _6147) * _6143) + _6146) * _6143) + _6145))) * _6256)), 0.0f);
        _6272 = max((((((((_6182 * _6144) + _6181) * _6144) + _6180) * _6144) + _6183) + ((((((((_6205 * _6144) + _6204) * _6144) + _6203) * _6144) + _6202) + (_6257 * ((((((_6148 * _6144) + _6147) * _6144) + _6146) * _6144) + _6145))) * _6257)), 0.0f);
        _6276 = dot(float3(_6121, _6122, _6123), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_6270, _6271, _6272), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _6280 = ((min(_6276, 1.0f) - _6276) * _4201) + _6276;
        _6296 = max((((((_6270 * _6127) * _6280) + -1.0f) * _6100) + 1.0f), 0.0f);
        _6297 = max((((((_6271 * _6128) * _6280) + -1.0f) * _6100) + 1.0f), 0.0f);
        _6298 = max((((((_6272 * _6129) * _6280) + -1.0f) * _6100) + 1.0f), 0.0f);
        _6299 = _6296 * _6121;
        _6301 = _6298 * _6123;
        _6306 = max((min(_6296, _6298) - _6297), 0.0f) + _6297;
        _6308 = dot(float3(_6299, (_6306 * _6122), _6301), float3(0.2126f, 0.7152f, 0.0722f));
        _6311 = select((_6308 > 0.0001f), (dot(float3(_6299, (_6297 * _6122), _6301), float3(0.2126f, 0.7152f, 0.0722f)) / _6308), 1.0f);
        _6319 = min((_6311 * _6296), _6127);
        _6320 = min((_6311 * _6306), _6128);
        _6321 = min((_6311 * _6298), _6129);
      } else {
        _6319 = 1.0f;
        _6320 = 1.0f;
        _6321 = 1.0f;
      }
    } else {
      _6319 = 1.0f;
      _6320 = 1.0f;
      _6321 = 1.0f;
    }
    _6322 = select(_4318, 1.0f, (select((_5802 == 0.0f), 1.0f, _5800) * select(and(_185, _5783), (1.0f - _1707), 1.0f)));
    _6329 = min(60000.0f, (((_6007 - min(0.0f, (-0.0f - (_5754 * _6039)))) * _6322) * _6319));
    _6330 = min(60000.0f, (((_6008 - min(0.0f, (-0.0f - (_5755 * _6039)))) * _6322) * _6320));
    _6331 = min(60000.0f, (((_6009 - min(0.0f, (-0.0f - (_5756 * _6039)))) * _6322) * _6321));
    _6333 = _renderParams.x;
    _6334 = 1.0f - _6333;
    _6341 = half((_6333 * _4190) + _6334);
    _6342 = half((_6333 * _4191) + _6334);
    _6343 = half((_6333 * _4192) + _6334);
    _6344 = _4245 & -5;
    if (!or(((uint)((int)(_4245) + (int)(-53)) < (uint)2), (_6344 == 33))) {
      if (_6344 == 51) {
        _6360 = _3822;
        _6361 = saturate(((float(_6341) + float(_6342)) + float(_6343)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6360 = _3822;
        _6361 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6360 = 0.0h;
      _6361 = 1.0f;  // [sem: expr_sat]
    }
    _6362 = float(_6360);
    _6363 = float(_6341);
    _6364 = float(_6342);
    _6365 = float(_6343);
    _6371 = (0.7f / min(max(max(max(_6363, _6364), _6365), 0.01f), 0.7f)) * _6361;
    _6378 = ((_6371 * _6363) + -0.04f) * _6362;
    _6379 = ((_6371 * _6364) + -0.04f) * _6362;
    _6380 = ((_6371 * _6365) + -0.04f) * _6362;
    _6381 = _6378 + 0.04f;
    _6382 = _6379 + 0.04f;
    _6383 = _6380 + 0.04f;
    if (or(_4347, or(_4414, or(_4413, or((_4245 == 33), (_4245 == 53)))))) {
      _6395 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1721), (1.0f - _1665)), 0.0f);
      _6399 = _6395.x;
      _6400 = _6395.y;
    } else {
      _6399 = _3531;
      _6400 = _3532;
    }
    _6404 = (_6399 * _6381) + _6400;
    _6405 = (_6399 * _6382) + _6400;
    _6406 = (_6399 * _6383) + _6400;
    _6408 = (1.0f - _6399) - _6400;
    _6415 = ((0.96f - _6378) * 0.04761905f) + _6381;
    _6416 = ((0.96f - _6379) * 0.04761905f) + _6382;
    _6417 = ((0.96f - _6380) * 0.04761905f) + _6383;
    _6434 = saturate(1.0f - _3817);  // [sem: expr_sat]
    _6435 = (((_6404 * _6415) / (1.0f - (_6408 * _6415))) * _6408) * _6434;
    _6436 = (((_6405 * _6416) / (1.0f - (_6408 * _6416))) * _6408) * _6434;
    _6437 = (((_6406 * _6417) / (1.0f - (_6408 * _6417))) * _6408) * _6434;
    _6448 = float(1.0h - _6360);
    _6458 = half(((_6448 * _6363) * saturate((1.0f - _6404) - _6435)) + _6435);
    _6459 = half(((_6448 * _6364) * saturate((1.0f - _6405) - _6436)) + _6436);
    _6460 = half(((_6448 * _6365) * saturate((1.0f - _6406) - _6437)) + _6437);
    _6461 = (_4245 == 65);
    if (_6461) {
      _6469 = _exposure2.x;
      _6470 = max(1e-06f, _6469);
      _6478 = (exp2(log2(saturate(dot(float3(_4228, _4229, _4230), float3(_1713, _1714, _1715)))) * 16.0f) * 50.265484f) / (((_6470 * _6470) * 1e+06f) + 1.0f);
      _6495 = (((((float(_6458) * _6004) * _6478) - _6004) * _1671) + _6004);
      _6496 = (((((float(_6459) * _6005) * _6478) - _6005) * _1671) + _6005);
      _6497 = (((((float(_6460) * _6006) * _6478) - _6006) * _1671) + _6006);
    } else {
      _6495 = _6004;
      _6496 = _6005;
      _6497 = _6006;
    }
    _6499 = _renderParams2.x;
    if (and(_4318, (_6499 == 0.0f))) {
      _6513 = true;
      _6514 = (half)(exp2((half)((half)(log2(_6458)) * 0.5h)));
      _6515 = (half)(exp2((half)((half)(log2(_6459)) * 0.5h)));
      _6516 = (half)(exp2((half)((half)(log2(_6460)) * 0.5h)));
    } else {
      _6513 = false;
      _6514 = _6458;
      _6515 = _6459;
      _6516 = _6460;
    }
    _6517 = float(_6514);
    _6518 = float(_6515);
    _6519 = float(_6516);
    _6523 = (min(65535.0f, _5751) + _3826) + (_6517 * _6495);
    _6524 = (min(65535.0f, _5752) + _3827) + (_6518 * _6496);
    _6525 = (min(65535.0f, _5753) + _3828) + (_6519 * _6497);
    _6554 = exp2((saturate(_1103) * 20.0f) + -8.0f) + -0.00390625f;
    _6555 = _6554 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6556 = _6554 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6557 = _6554 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6570 = ((_6555 * 0.61312f) + (_6556 * 0.33951f)) + (_6557 * 0.04737f);
    _6571 = ((_6555 * 0.0702f) + (_6556 * 0.91636f)) + (_6557 * 0.01345f);
    _6572 = ((_6555 * 0.02062f) + (_6556 * 0.10958f)) + (_6557 * 0.8698f);
    if (_1032) {
      _6578 = (_6570 + _6523);
      _6579 = (_6571 + _6524);
      _6580 = (_6572 + _6525);
    } else {
      _6578 = _6523;
      _6579 = _6524;
      _6580 = _6525;
    }
    _6590 = (_6578 * select(_6513, _6517, 1.0f)) + (_6362 * _6329);
    _6591 = (_6579 * select(_6513, _6518, 1.0f)) + (_6362 * _6330);
    _6592 = (_6580 * select(_6513, _6519, 1.0f)) + (_6362 * _6331);
    if (!or(or(or(_129, _131), _133), _135)) {
      _6594 = QuadReadLaneAt(_6590, 0);
      _6595 = QuadReadLaneAt(_6591, 0);
      _6596 = QuadReadLaneAt(_6592, 0);
      _6597 = QuadReadLaneAt(_6590, 1);
      _6598 = QuadReadLaneAt(_6591, 1);
      _6599 = QuadReadLaneAt(_6592, 1);
      _6603 = QuadReadLaneAt(_6590, 2);
      _6604 = QuadReadLaneAt(_6591, 2);
      _6605 = QuadReadLaneAt(_6592, 2);
      _6609 = QuadReadLaneAt(_6590, 3);
      _6610 = QuadReadLaneAt(_6591, 3);
      _6611 = QuadReadLaneAt(_6592, 3);
      _6619 = ((((_6597 + _6594) + _6603) + _6609) * 0.25f);
      _6620 = ((((_6598 + _6595) + _6604) + _6610) * 0.25f);
      _6621 = ((((_6599 + _6596) + _6605) + _6611) * 0.25f);
    } else {
      _6619 = _6590;
      _6620 = _6591;
      _6621 = _6592;
    }
    [branch]
    if ((((int)(_99) | (int)(_101)) & 1) == 0) {
      _6626 = dot(float3(_6619, _6620, _6621), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_99) >> 1), ((int)(_101) >> 1))] = float4(min(60000.0f, _6619), min(60000.0f, _6620), min(60000.0f, _6621), min(60000.0f, select((_2307 != 0), (-0.0f - _6626), _6626)));
    }
    if (_5783) {
      _6647 = and((_6360 == 0.0h), and(and((_6514 < 0.010002136h), (_6515 < 0.010002136h)), (_6516 < 0.010002136h)));
    } else {
      _6647 = false;
    }
    _6648 = (_4245 == 96);
    if (or(or(_5783, or(_4352, or(_6648, _4318))), and((_121 <= 10.0f), _4347))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_99, _101)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6329)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6330)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6331)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3284)))))));
      _6674 = _enableSpecularBlur;
      bool __defer_6655_6680 = false;
      if (or(_4318, (_6674 != 0))) {
        if (!_6461) {
          __defer_6655_6680 = true;
        } else {
          _6689 = _6578;
          _6690 = _6579;
          _6691 = _6580;
        }
      } else {
        if (or(_6648, _4352)) {
          __defer_6655_6680 = true;
        } else {
          _6689 = _6578;
          _6690 = _6579;
          _6691 = _6580;
        }
      }
      if (__defer_6655_6680) {
        _6689 = (_6578 + _6329);
        _6690 = (_6579 + _6330);
        _6691 = (_6580 + _6331);
      }
    } else {
      _6689 = (_6578 + _6329);
      _6690 = (_6579 + _6330);
      _6691 = (_6580 + _6331);
    }
    if (and(_1032, ((uint)((int)(_4245) + (int)(-51)) > (uint)16))) {
      _6696 = dot(float3(_6570, _6571, _6572), float3(0.212671f, 0.71516f, 0.072169f));
      _6700 = max((max(_6696, 1.0f) / max(_6696, 0.1f)), 0.0f);
      _6711 = ((_6689 - _6570) + (_6700 * _6570));
      _6712 = ((_6690 - _6571) + (_6700 * _6571));
      _6713 = ((_6691 - _6572) + (_6700 * _6572));
    } else {
      _6711 = _6689;
      _6712 = _6690;
      _6713 = _6691;
    }
    _6714 = min(60000.0f, _6711);
    _6715 = min(60000.0f, _6712);
    _6716 = min(60000.0f, _6713);
    if (!_126) {
      [branch]
      if (_6647) {
        _6721 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].x;
        _6722 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].y;
        _6723 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].z;
        _6728 = (_6721 + _6714);
        _6729 = (_6722 + _6715);
        _6730 = (_6723 + _6716);
      } else {
        _6728 = _6714;
        _6729 = _6715;
        _6730 = _6716;
      }
      _6732 = _renderParams.y;
      if (!(_6732 == 0.0f)) {
        _6736 = _exposure3.w;
        _6739 = dot(float3(_6728, _6729, _6730), float3(0.212671f, 0.71516f, 0.072169f));
        _6740 = min((max(0.01f, _6736) * 4096.0f), _6739);
        _6744 = max(1e-09f, _6739);
        _6749 = ((_6740 * _6728) / _6744);
        _6750 = ((_6740 * _6729) / _6744);
        _6751 = ((_6740 * _6730) / _6744);
      } else {
        _6749 = _6728;
        _6750 = _6729;
        _6751 = _6730;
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
        float _rndx_ao = lerp(1.0f, saturate(_1644), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6749 *= _rndx_ao;
        _6750 *= _rndx_ao;
        _6751 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_99, _101)] = float4(_6749, _6750, _6751, 1.0f);
    }
  }
}
