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
  float _1596;
  half _1597;
  float _1598;
  float _1599;
  float _1600;
  int _1601;
  float _1602;
  float _1603;
  float _1604;
  bool _1659;
  bool _1660;
  bool _1663;
  bool _1664;
  bool _1665;
  float _1683;
  float _1694;
  float _1695;
  half _1705;
  half _1706;
  half _1707;
  half _1708;
  half _1709;
  float _1710;
  float _1711;
  float _1723;
  bool _1746;
  float _1755;
  float _1796;
  float _1797;
  float _1885;
  float _1963;
  float _2142;
  float _2143;
  float _2144;
  float _2145;
  int _2146;
  float _2309;
  int _2310;
  float _2367;
  float _2379;
  float _2412;
  float _2499;
  float _2500;
  float _2501;
  float _2502;
  float _2504;
  float _2505;
  float _2506;
  float _2507;
  float _2511;
  float _2512;
  float _2513;
  float _2514;
  float _2515;
  float _2541;
  float _2566;
  bool _2580;
  half _2623;
  int _2624;
  float _2625;
  float _2626;
  float _2627;
  float _2645;
  float _2749;
  float _2768;
  float _2772;
  float _2796;
  float _2902;
  bool _2903;
  float _2904;
  float _2921;
  float _2930;
  float _2947;
  float _3061;
  int _3062;
  int _3063;
  float _3064;
  float _3065;
  float _3066;
  float _3067;
  float _3229;
  float _3230;
  float _3231;
  float _3232;
  float _3313;
  float _3326;
  float _3327;
  float _3328;
  float _3382;
  float _3383;
  float _3447;
  float _3448;
  float _3449;
  float _3518;
  float _3519;
  float _3520;
  float _3535;
  float _3536;
  float _3537;
  float _3538;
  float _3539;
  bool _3601;
  bool _3602;
  float _3640;
  float _3641;
  float _3642;
  float _3643;
  float _3709;
  float _3712;
  float _3713;
  float _3714;
  float _3715;
  float _3750;
  float _3751;
  float _3752;
  float _3767;
  float _3768;
  float _3769;
  float _3770;
  float _3799;
  float _3800;
  float _3801;
  float _3802;
  float _3803;
  half _3810;
  half _3811;
  half _3812;
  half _3813;
  half _3814;
  float _3815;
  float _3821;
  half _3822;
  half _3823;
  half _3824;
  half _3825;
  half _3826;
  float _3827;
  float _3828;
  float _3829;
  float _3830;
  float _3831;
  float _3832;
  half _3873;
  half _3874;
  half _3875;
  float _3890;
  float _3891;
  float _3892;
  float _3916;
  float _3950;
  float _3974;
  float _4039;
  float _4137;
  float _4138;
  float _4139;
  bool _4202;
  bool _4222;
  bool _4224;
  bool _4225;
  float _4248;
  int _4249;
  float _4250;
  float _4251;
  float _4252;
  float _4253;
  float _4300;
  float _4301;
  float _4338;
  float _4345;
  float _4346;
  float _4347;
  bool _4373;
  bool _4376;
  bool _4377;
  float _4394;
  float _4395;
  float _4396;
  float _4436;
  float _4578;
  float _4744;
  float _4745;
  float _4746;
  float _4747;
  float _4748;
  float _4749;
  float _4750;
  float _4751;
  float _4752;
  float _4924;
  float _4925;
  float _4926;
  float _4927;
  float _4928;
  float _4929;
  float _4930;
  float _4931;
  float _4932;
  float _5022;
  float _5023;
  float _5024;
  float _5063;
  float _5064;
  float _5065;
  float _5068;
  float _5069;
  float _5070;
  float _5096;
  float _5097;
  float _5098;
  float _5099;
  float _5100;
  float _5101;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5173;
  float _5174;
  float _5175;
  float _5176;
  float _5208;
  float _5209;
  float _5210;
  float _5211;
  float _5212;
  float _5213;
  float _5214;
  float _5215;
  float _5216;
  float _5217;
  float _5218;
  float _5230;
  float _5231;
  float _5232;
  float _5244;
  float _5245;
  float _5246;
  float _5549;
  float _5565;
  float _5566;
  float _5567;
  float _5568;
  float _5569;
  float _5570;
  float _5571;
  float _5572;
  float _5573;
  float _5584;
  float _5585;
  float _5586;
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
  float _5609;
  float _5611;
  float _5612;
  float _5613;
  float _5614;
  float _5615;
  float _5616;
  float _5617;
  float _5618;
  float _5619;
  float _5620;
  float _5621;
  float _5622;
  float _5636;
  float _5637;
  float _5752;
  float _5753;
  float _5754;
  float _5755;
  float _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5760;
  float _5804;
  float _5841;
  float _5842;
  float _5843;
  float _6008;
  float _6009;
  float _6010;
  float _6011;
  float _6012;
  float _6013;
  float _6030;
  float _6323;
  float _6324;
  float _6325;
  half _6364;
  float _6365;
  float _6403;
  float _6404;
  float _6499;
  float _6500;
  float _6501;
  bool _6517;
  half _6518;
  half _6519;
  half _6520;
  float _6582;
  float _6583;
  float _6584;
  float _6623;
  float _6624;
  float _6625;
  float _6668;
  float _6669;
  float _6670;
  float _6827;
  float _6828;
  float _6829;
  bool _6841;
  float _6883;
  float _6884;
  float _6885;
  float _6905;
  float _6906;
  float _6907;
  float _6922;
  float _6923;
  float _6924;
  float _6943;
  float _6944;
  float _6945;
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
  float _1611;
  float _1612;
  float _1613;
  half2 _1615;
  half2 _1622;
  half2 _1631;
  half2 _1640;
  float _1647;
  bool _1651;
  bool _1656;
  float _1668;
  bool _1670;
  bool _1671;
  float _1674;
  bool _1676;
  bool _1678;
  uint _1685;
  half _1696;
  bool _1700;
  int _1712;
  bool _1713;
  bool _1714;
  bool _1715;
  float _1716;
  float _1717;
  float _1718;
  float _1719;
  float _1724;
  int _1725;
  bool _1726;
  float _1757;
  float _1758;
  float _1759;
  float _1761;
  float _1762;
  float _1763;
  float _1765;
  float _1766;
  float _1767;
  float _1769;
  float _1770;
  float _1771;
  float _1783;
  float2 _1790;
  float _1799;
  float _1800;
  float _1801;
  float _1802;
  float _1803;
  float _1811;
  float _1813;
  float _1814;
  float _1817;
  float _1818;
  int _1821;
  int _1822;
  float _1823;
  float _1824;
  float _1827;
  float _1828;
  float _1829;
  float _1830;
  int4 _1832;
  int _1855;
  float _1876;
  float _1877;
  float _1878;
  float _1880;
  float _1881;
  float _1882;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1895;
  float _1896;
  float _1900;
  float _1917;
  float _1918;
  float _1921;
  bool _1936;
  float _1938;
  float _1940;
  bool _1944;
  float _1947;
  float _1948;
  float _1949;
  float _1969;
  float _1974;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1979;
  float _1980;
  float _1981;
  float _1983;
  float _1996;
  float _1997;
  float _1998;
  float _1999;
  int _2001;
  int _2002;
  int _2003;
  int _2004;
  bool _2026;
  int _2028;
  bool _2030;
  int _2032;
  bool _2034;
  int _2036;
  bool _2038;
  bool _2051;
  bool _2053;
  bool _2062;
  bool _2084;
  int4 _2148;
  float _2167;
  float _2168;
  float _2169;
  float _2171;
  float _2176;
  float _2191;
  float _2192;
  float _2193;
  float _2195;
  float _2200;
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
  float _2251;
  float _2268;
  float _2269;
  float _2270;
  float _2271;
  float _2276;
  float _2278;
  float _2280;
  float _2282;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  int _2290;
  int _2291;
  int _2299;
  int _2301;
  float _2312;
  float _2314;
  float _2317;
  float _2320;
  uint _2321;
  half4 _2323;
  uint _2328;
  half4 _2329;
  half4 _2334;
  half4 _2339;
  float _2344;
  float _2353;
  float _2358;
  float _2369;
  float _2371;
  float _2374;
  bool _2375;
  bool _2380;
  float _2381;
  float4 _2384;
  float _2389;
  float _2392;
  float _2394;
  float _2395;
  float _2396;
  float _2397;
  float _2407;
  float _2453;
  float _2454;
  float _2455;
  float _2471;
  float _2472;
  float _2473;
  float _2478;
  float _2494;
  float _2522;
  float _2523;
  float _2524;
  float _2532;
  float _2533;
  float _2534;
  float _2542;
  float _2548;
  float _2558;
  float _2559;
  float _2560;
  float _2561;
  bool _2572;
  bool _2582;
  half _2585;
  uint _2608;
  int _2610;
  float4 _2617;
  float _2618;
  float _2619;
  float _2628;
  float _2629;
  float _2633;
  float _2636;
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
  float _2664;
  float _2665;
  float _2667;
  float _2671;
  float _2675;
  float _2677;
  float _2685;
  float _2686;
  float _2687;
  float _2688;
  float _2689;
  float _2690;
  float _2691;
  float _2698;
  int _2700;
  bool _2703;
  float _2705;
  float _2706;
  float _2707;
  float _2708;
  float _2709;
  float _2711;
  float _2714;
  float _2740;
  float _2751;
  float _2757;
  float _2774;
  float _2778;
  float _2782;
  float _2797;
  float _2798;
  float _2811;
  float _2812;
  float _2813;
  float _2814;
  float _2831;
  float _2832;
  float _2833;
  float _2834;
  float _2854;
  float _2863;
  float _2870;
  float _2872;
  float _2888;
  float _2905;
  float _2906;
  bool _2908;
  float _2926;
  float _2940;
  float _2948;
  int _2949;
  bool _2950;
  float _2957;
  float _2958;
  float _2961;
  float _2962;
  int _2965;
  int _2966;
  float _2967;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2972;
  float _2973;
  float _2974;
  float _2975;
  float _2976;
  float _2979;
  float _2982;
  int4 _2998;
  int _3005;
  float _3034;
  float _3035;
  float _3036;
  float _3037;
  uint _3068;
  half4 _3070;
  float _3083;
  uint _3089;
  half4 _3090;
  float _3103;
  half4 _3113;
  float _3126;
  half4 _3136;
  float _3149;
  float _3167;
  float _3168;
  float _3169;
  float _3178;
  float _3187;
  float _3188;
  float _3190;
  float _3197;
  float _3235;
  float _3237;
  float _3244;
  float _3248;
  float _3249;
  float _3256;
  float _3264;
  float _3274;
  float _3275;
  float _3276;
  float _3288;
  float _3293;
  bool _3294;
  int _3296;
  float _3303;
  float _3315;
  bool _3316;
  float _3317;
  float _3318;
  float _3319;
  float _3320;
  float _3330;
  float _3331;
  float _3332;
  bool _3334;
  float _3335;
  float _3336;
  float _3337;
  float2 _3352;
  float2 _3358;
  float _3365;
  float _3366;
  float _3368;
  float _3376;
  float _3378;
  float _3385;
  float _3388;
  float _3389;
  float _3391;
  float _3396;
  float _3397;
  float _3398;
  float _3399;
  float _3400;
  float _3401;
  float4 _3406;
  float _3410;
  float _3411;
  float _3412;
  float _3414;
  float _3418;
  float _3419;
  float _3420;
  float _3422;
  float2 _3435;
  float _3442;
  float _3455;
  float2 _3460;
  float2 _3465;
  float _3469;
  float _3471;
  float _3488;
  float _3492;
  float _3493;
  float _3494;
  float _3501;
  float2 _3525;
  float _3542;
  float _3544;
  float _3546;
  float _3548;
  float _3549;
  float _3550;
  float _3551;
  float _3572;
  float _3574;
  float _3575;
  float _3576;
  float4 _3582;
  int _3606;
  bool _3612;
  int _3615;
  int _3616;
  float _3622;
  float _3623;
  float4 _3634;
  float _3645;
  float _3647;
  float _3650;
  float _3653;
  float _3666;
  float _3667;
  float _3668;
  float _3673;
  int _3675;
  float _3678;
  float _3689;
  float _3707;
  float _3719;
  bool _3720;
  float _3723;
  float _3771;
  float _3772;
  float _3773;
  float _3778;
  float _3781;
  float _3788;
  float _3789;
  half4 _3834;
  float _3839;
  float _3840;
  float _3841;
  uint _3845;
  float _3861;
  float _3862;
  float _3863;
  float _3865;
  float _3877;
  bool _3878;
  float _3881;
  float _3884;
  float _3885;
  float _3887;
  float _3888;
  float _3895;
  float _3899;
  float _3901;
  float _3905;
  float _3907;
  float _3908;
  float _3911;
  float _3918;
  float _3923;
  float _3925;
  float _3933;
  float _3935;
  float _3939;
  float _3941;
  float _3942;
  float _3945;
  float _3952;
  float _3957;
  float _3959;
  float _3965;
  float _3966;
  float _3967;
  float _3968;
  float _3976;
  float _3978;
  float _3979;
  float _3980;
  float _3981;
  float _3982;
  float _3983;
  float _3984;
  float _3990;
  float _3995;
  float _3997;
  float _4001;
  float _4009;
  float _4016;
  float2 _4044;
  int _4048;
  float _4061;
  float _4062;
  float _4066;
  float _4068;
  float _4084;
  float _4085;
  float _4086;
  float _4102;
  float _4104;
  float _4110;
  float _4118;
  float _4122;
  float _4125;
  float _4131;
  float _4150;
  float _4151;
  float _4159;
  float _4161;
  float _4168;
  float _4169;
  float _4170;
  float _4171;
  float _4187;
  float _4188;
  float _4189;
  float _4191;
  float _4193;
  float _4194;
  float _4195;
  float _4196;
  float _4204;
  float _4205;
  bool _4208;
  bool _4211;
  bool _4219;
  float _4232;
  float _4233;
  float _4234;
  uint16_t _4236;
  bool _4256;
  float _4260;
  float _4261;
  float _4262;
  float _4263;
  float _4265;
  float _4266;
  float _4274;
  float _4279;
  float _4280;
  float _4281;
  float _4283;
  float _4284;
  float _4285;
  float _4286;
  bool _4287;
  float _4291;
  float _4307;
  float _4317;
  float _4318;
  float _4319;
  float _4320;
  int _4321;
  bool _4322;
  bool _4325;
  float _4328;
  float _4339;
  float _4348;
  float _4349;
  bool _4351;
  float _4353;
  float _4354;
  float _4355;
  bool _4356;
  bool _4359;
  float _4382;
  float _4385;
  float _4388;
  float _4389;
  float _4391;
  float _4392;
  float _4397;
  float _4398;
  float _4399;
  float _4400;
  float _4401;
  float _4402;
  float _4404;
  float _4405;
  float _4406;
  float _4407;
  float _4408;
  float _4409;
  float _4411;
  float _4413;
  float _4414;
  float _4416;
  bool _4417;
  bool _4418;
  bool _4419;
  float _4421;
  float _4423;
  int _4427;
  int _4431;
  float _4450;
  float _4454;
  float4 _4459;
  float _4466;
  float _4467;
  float _4468;
  float _4469;
  float _4480;
  float _4481;
  float _4487;
  float _4491;
  float _4492;
  float _4493;
  float _4497;
  float _4498;
  float _4499;
  float _4506;
  float _4510;
  float _4515;
  float _4517;
  float _4519;
  int _4521;
  float _4526;
  float _4528;
  float _4529;
  float _4531;
  float _4532;
  float _4533;
  float _4534;
  float _4535;
  float _4539;
  float _4540;
  float _4541;
  float _4542;
  float _4544;
  float _4550;
  float _4556;
  float _4557;
  float _4563;
  float _4566;
  float _4582;
  float _4591;
  float _4596;
  float _4602;
  float _4603;
  float _4607;
  float _4608;
  float _4613;
  float _4625;
  float _4629;
  float _4639;
  float _4640;
  float _4644;
  float _4646;
  float _4647;
  float _4663;
  float _4670;
  float _4680;
  float _4691;
  float _4696;
  float _4715;
  float _4717;
  float _4719;
  float _4721;
  float _4728;
  float _4729;
  float _4730;
  float _4740;
  float _4741;
  float _4742;
  bool _4754;
  bool _4755;
  bool _4756;
  float _4763;
  float _4771;
  float _4777;
  float _4778;
  float _4779;
  float _4780;
  float _4781;
  float _4782;
  float _4783;
  float _4790;
  float _4803;
  float _4806;
  float _4807;
  float _4809;
  float _4812;
  float _4813;
  float _4814;
  float _4818;
  float _4819;
  float _4820;
  float _4821;
  float _4822;
  float _4823;
  float _4835;
  float _4839;
  float _4843;
  float _4844;
  float _4845;
  float _4846;
  float _4858;
  float _4862;
  float _4878;
  float _4883;
  float _4884;
  float _4894;
  float _4919;
  float _4935;
  float _4936;
  float _4937;
  float _4938;
  float _4941;
  float _4942;
  float _4943;
  float _4948;
  float _4949;
  float _4976;
  float _4979;
  float _4980;
  float _4982;
  float _4985;
  float _4986;
  float _4990;
  float _4991;
  float _4992;
  float _4994;
  float _4995;
  float _5007;
  float _5011;
  float _5032;
  float _5044;
  float _5048;
  float _5055;
  float _5072;
  float _5073;
  float _5082;
  float _5106;
  float _5110;
  float _5111;
  float _5112;
  float _5113;
  float _5114;
  float _5115;
  float _5117;
  float _5118;
  float _5119;
  float _5120;
  float _5121;
  float _5122;
  float _5123;
  float _5125;
  float _5127;
  float _5129;
  float _5140;
  float _5143;
  float _5198;
  float _5199;
  float _5200;
  float _5222;
  float _5236;
  float _5248;
  float _5252;
  float _5253;
  float _5255;
  float _5260;
  float _5268;
  float _5274;
  float _5276;
  float _5281;
  float _5296;
  float _5306;
  float _5309;
  float _5316;
  float _5317;
  float _5318;
  float _5324;
  float2 _5333;
  float2 _5336;
  float2 _5339;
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
  float _5362;
  float _5363;
  float _5364;
  float _5365;
  float _5375;
  float _5376;
  float _5377;
  float _5378;
  float _5379;
  float _5380;
  float _5388;
  float _5389;
  float _5390;
  float _5391;
  float _5393;
  float _5394;
  float _5395;
  float _5396;
  float _5397;
  float _5398;
  float _5402;
  float _5403;
  float _5413;
  float _5436;
  float _5440;
  float _5444;
  float _5462;
  float _5469;
  float _5470;
  float _5471;
  float _5475;
  float _5482;
  float _5489;
  float _5497;
  float _5518;
  float _5550;
  float _5560;
  float _5587;
  float _5588;
  float _5589;
  float _5591;
  float _5593;
  float _5595;
  float _5630;
  float _5632;
  float _5639;
  float _5642;
  float _5643;
  float _5645;
  float4 _5653;
  float _5657;
  float _5658;
  float _5659;
  float _5661;
  float _5665;
  float _5666;
  float _5667;
  float _5669;
  float _5670;
  float _5671;
  float _5672;
  float _5684;
  float _5685;
  float _5688;
  float _5689;
  float _5703;
  float _5705;
  float _5707;
  float _5708;
  float _5710;
  float _5726;
  float _5733;
  float _5738;
  float _5767;
  float _5768;
  float _5769;
  int _5771;
  uint _5772;
  bool _5787;
  float _5794;
  float _5806;
  float _5826;
  float _5828;
  float _5832;
  float _5835;
  float _5836;
  float _5838;
  float _5839;
  float _5849;
  float _5852;
  float _5853;
  float _5857;
  float _5864;
  float _5865;
  float _5866;
  float _5867;
  float _5868;
  float _5885;
  float _5886;
  float _5887;
  float _5888;
  float _5889;
  float _5890;
  float _5891;
  float _5892;
  float _5893;
  float _5894;
  float _5895;
  float _5896;
  float _5897;
  float _5922;
  float _5923;
  float _5924;
  float _5925;
  float _5938;
  float _5939;
  float _5940;
  float _5941;
  float _5942;
  float _5943;
  float _5944;
  float _5946;
  float _5951;
  float _5953;
  float _5956;
  float _5959;
  float _5970;
  float _5971;
  float _5977;
  float _5988;
  float _6015;
  float _6019;
  float _6021;
  float _6022;
  float _6025;
  float _6032;
  float _6037;
  float _6039;
  float _6043;
  bool _6060;
  float _6061;
  float _6063;
  float _6064;
  float _6065;
  float _6074;
  float _6075;
  float _6085;
  float _6088;
  float _6094;
  float _6104;
  float _6110;
  float _6111;
  float _6112;
  float _6119;
  float _6121;
  float _6125;
  float _6126;
  float _6127;
  float _6131;
  float _6132;
  float _6133;
  float _6134;
  float _6136;
  float _6137;
  float _6142;
  float _6143;
  float _6144;
  float _6145;
  float _6146;
  float _6147;
  float _6148;
  float _6149;
  float _6150;
  float _6151;
  float _6152;
  float _6184;
  float _6185;
  float _6186;
  float _6187;
  float _6206;
  float _6207;
  float _6208;
  float _6209;
  float _6230;
  float _6231;
  float _6236;
  float _6245;
  float _6247;
  float _6252;
  float _6259;
  float _6260;
  float _6261;
  float _6274;
  float _6275;
  float _6276;
  float _6280;
  float _6284;
  float _6300;
  float _6301;
  float _6302;
  float _6303;
  float _6305;
  float _6310;
  float _6312;
  float _6315;
  float _6326;
  float _6333;
  float _6334;
  float _6335;
  float _6337;
  float _6338;
  half _6345;
  half _6346;
  half _6347;
  int _6348;
  float _6366;
  float _6367;
  float _6368;
  float _6369;
  float _6375;
  float _6382;
  float _6383;
  float _6384;
  float _6385;
  float _6386;
  float _6387;
  float2 _6399;
  float _6408;
  float _6409;
  float _6410;
  float _6412;
  float _6419;
  float _6420;
  float _6421;
  float _6438;
  float _6439;
  float _6440;
  float _6441;
  float _6452;
  half _6462;
  half _6463;
  half _6464;
  bool _6465;
  float _6473;
  float _6474;
  float _6482;
  float _6503;
  float _6521;
  float _6522;
  float _6523;
  float _6527;
  float _6528;
  float _6529;
  float _6558;
  float _6559;
  float _6560;
  float _6561;
  float _6574;
  float _6575;
  float _6576;
  float _6594;
  float _6595;
  float _6596;
  float _6598;
  float _6599;
  float _6600;
  float _6601;
  float _6602;
  float _6603;
  float _6607;
  float _6608;
  float _6609;
  float _6613;
  float _6614;
  float _6615;
  bool _6628;
  float _6630;
  float _6643;
  float _6644;
  float _6645;
  float _6646;
  float _6647;
  float _6648;
  float _6652;
  float _6653;
  float _6654;
  float _6658;
  float _6659;
  float _6660;
  int _6685;
  float _6690;
  float _6693;
  float _6694;
  float _6701;
  float _6702;
  float _6703;
  float _6709;
  float _6713;
  float _6717;
  float _6718;
  float _6722;
  float _6723;
  int _6725;
  int _6726;
  float _6727;
  float _6728;
  float _6729;
  float _6731;
  int _6735;
  int _6736;
  float _6756;
  float _6757;
  float _6759;
  float _6769;
  float3 _6771;
  float _6781;
  float _6782;
  float _6783;
  float _6789;
  float _6793;
  float _6800;
  float _6801;
  float _6802;
  float3 _6807;
  float _6814;
  float _6815;
  float _6816;
  bool _6842;
  int _6868;
  float _6890;
  float _6894;
  float _6908;
  float _6909;
  float _6910;
  float _6915;
  float _6916;
  float _6917;
  float _6926;
  float _6930;
  float _6933;
  float _6934;
  float _6938;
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
          _1596 = _1167;
          _1597 = 0.0h;
          _1598 = _735;
          _1599 = _736;
          _1600 = _737;
          _1601 = 51;
          _1602 = 0.0f;
          _1603 = 0.0f;
          _1604 = 0.0f;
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
        _1596 = _1219;
        _1597 = _1220;
        _1598 = _1221;
        _1599 = _1222;
        _1600 = _1223;
        _1601 = _1149;
        _1602 = 0.0f;
        _1603 = 0.0f;
        _1604 = 0.0f;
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
      _1596 = _1225;
      _1597 = _1226;
      _1598 = _1227;
      _1599 = _1228;
      _1600 = _1229;
      _1601 = _1149;
      _1602 = max(0.01f, ((_1582 * (_1243 - _1575)) + _1575));
      _1603 = max(0.01f, ((_1582 * (_1244 - _1576)) + _1576));
      _1604 = max(0.01f, ((_1582 * (_1245 - _1577)) + _1577));
    }
    _1611 = -0.0f - min(0.0f, (-0.0f - ((((float(_939.x) * _934) + (float(_950.x) * _935)) + (float(_964.x) * _936)) + (float(_977.x) * _937))));
    _1612 = -0.0f - min(0.0f, (-0.0f - ((((float(_939.y) * _934) + (float(_950.y) * _935)) + (float(_964.y) * _936)) + (float(_977.y) * _937))));
    _1613 = -0.0f - min(0.0f, (-0.0f - ((((float(_939.z) * _934) + (float(_950.z) * _935)) + (float(_964.z) * _936)) + (float(_977.z) * _937))));
    _1615 = __3__36__0__0__g_sceneAO.Load(int3(_528, _529, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1622 = __3__36__0__0__g_sceneAO.Load(int3(_949, _529, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1631 = __3__36__0__0__g_sceneAO.Load(int3(_528, _963, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1640 = __3__36__0__0__g_sceneAO.Load(int3(_949, _963, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1647 = (((float(_1622.x) * _935) + (float(_1615.x) * _934)) + (float(_1631.x) * _936)) + (float(_1640.x) * _937);
    bool __defer_1595_1658 = false;
    if (!(_1601 == 96)) {
      _1651 = (_1601 == 108);
      if ((uint)_1601 > (uint)11) {
        _1656 = ((uint)_1601 < (uint)19);
        if (!((uint)_1601 < (uint)20)) {
          _1659 = _1656;
          _1660 = _1651;
          __defer_1595_1658 = true;
        } else {
          _1663 = _1656;
          _1664 = _1651;
          _1665 = true;
        }
      } else {
        if (!((uint)_1601 > (uint)10)) {
          _1659 = false;
          _1660 = _1651;
          __defer_1595_1658 = true;
        } else {
          _1663 = false;
          _1664 = _1651;
          _1665 = true;
        }
      }
    } else {
      _1659 = false;
      _1660 = true;
      __defer_1595_1658 = true;
    }
    if (__defer_1595_1658) {
      _1663 = _1659;
      _1664 = _1660;
      _1665 = (_1601 == 107);
    }
    _1668 = max(0.02f, float(_281));
    _1670 = (_1601 == 65);
    _1671 = or(_1670, or(_1663, or(_1664, _1665)));
    _1674 = select(_1671, float(_1597), 0.0f);
    _1676 = ((uint)(_1601 & 24) > (uint)23);
    if (_1676) {
      _1678 = (_1601 == 29);
      if (_1678) {
        _1683 = float(saturate(_281));
      } else {
        _1683 = 0.0f;
      }
      _1685 = (uint)((half)(_280 * 255.0h));
      if (_188) {
        _1694 = select(((_1685 & 128) != 0), 1.0f, 0.0f);
        _1695 = (((float)((uint)((uint)(_1685 & 127)))) * 0.007874016f);
      } else {
        _1694 = 0.0f;
        _1695 = 0.0f;
      }
      _1696 = half(_1695);
      _1700 = (_1696 > 0.99902344h);
      _1705 = _1696;
      _1706 = (half)(select(or((_1601 == 24), _1678), 0.010002136f, _281));
      _1707 = (half)(select(_1700, 1.0f, _311));
      _1708 = (half)(select(_1700, 1.0f, _312));
      _1709 = (half)(select(_1700, 1.0f, _313));
      _1710 = _1694;
      _1711 = _1683;
    } else {
      _1705 = (half)(select(_1671, 0.0f, _1597));
      _1706 = _281;
      _1707 = _311;
      _1708 = _312;
      _1709 = _313;
      _1710 = 0.0f;
      _1711 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1707), float(_1708), float(_1709));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1707 = half(_rndx_fscColor.x);
      _1708 = half(_rndx_fscColor.y);
      _1709 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1712 = _1601 & -2;
    _1713 = (_1712 == 66);
    _1714 = (_1601 == 52);
    _1715 = or(_1714, _1713);
    _1716 = -0.0f - _1081;
    _1717 = -0.0f - _1082;
    _1718 = -0.0f - _1083;
    _1719 = dot(float3(_1716, _1717, _1718), float3(_735, _736, _737));
    if (_1715) {
      _1723 = abs(_1719);
    } else {
      _1723 = _1719;
    }
    _1724 = saturate(_1723);  // [sem: _1723_sat]
    _1725 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1726 = (_1725 == 0);
    if (_1726) {
      bool __defer_1727_1743 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1727_1743 = true;
        } else {
          _1746 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_211 == 14) {
              __defer_1727_1743 = true;
            } else {
              _1746 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1727_1743 = true;
            } else {
              _1746 = true;
            }
          }
        } else {
          __defer_1727_1743 = true;
        }
      }
      if (__defer_1727_1743) {
        _1746 = (_120 == 98);
      }
    } else {
      _1746 = true;
    }
    [branch]
    if (_1676) {
      _1755 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1755 = _115.x;
    }
    _1757 = _projToPrevProj[0].x;
    _1758 = _projToPrevProj[1].x;
    _1759 = _projToPrevProj[3].x;
    _1761 = _projToPrevProj[0].y;
    _1762 = _projToPrevProj[1].y;
    _1763 = _projToPrevProj[3].y;
    _1765 = _projToPrevProj[0].z;
    _1766 = _projToPrevProj[1].z;
    _1767 = _projToPrevProj[3].z;
    _1769 = _projToPrevProj[0].w;
    _1770 = _projToPrevProj[1].w;
    _1771 = _projToPrevProj[3].w;
    _1783 = mad(_1767, _1755, mad(_1763, _1039, (_1759 * _1037))) + _1771;
    if (_1746) {
      _1790 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1796 = (_1790.x * 2.0f);
      _1797 = (_1790.y * 2.0f);
    } else {
      _1796 = (((mad(_1765, _1755, mad(_1761, _1039, (_1757 * _1037))) + _1769) / _1783) - _1037);
      _1797 = (((mad(_1766, _1755, mad(_1762, _1039, (_1758 * _1037))) + _1770) / _1783) - _1039);
    }
    _1799 = _556 / max(1e-07f, _1755);
    _1800 = _1796 * 0.5f;
    _1801 = _1797 * 0.5f;
    _1802 = _1800 + _112;
    _1803 = _113 - _1801;
    _1811 = select(or(or((_1802 < 0.0f), (_1802 > 1.0f)), or((_1803 < 0.0f), (_1803 > 1.0f))), 1.0f, 0.0f);
    _1813 = _bufferSizeAndInvSize.x;
    _1814 = _bufferSizeAndInvSize.y;
    _1817 = (_1813 * _1802) + -0.5f;
    _1818 = (_1814 * _1803) + -0.5f;
    _1821 = (int)(floor(_1817));
    _1822 = (int)(floor(_1818));
    _1823 = (float)((int)(_1821));
    _1824 = (float)((int)(_1822));
    _1827 = _bufferSizeAndInvSize.z;
    _1828 = _bufferSizeAndInvSize.w;
    _1829 = (_1823 + 0.5f) * _1827;
    _1830 = (_1824 + 0.5f) * _1828;
    _1832 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1829, _1830));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1855 = mad(((uint)((uint)(_1832.w)) >> 24), 16777216, mad(((uint)((uint)(_1832.z)) >> 24), 65536, mad(((uint)((uint)(_1832.y)) >> 24), 256, ((uint)((uint)(_1832.x)) >> 24))));
    if (_1726) {
      bool __defer_1856_1874 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1856_1874 = true;
        } else {
          _1885 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_211 == 14) {
              __defer_1856_1874 = true;
            } else {
              _1885 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1856_1874 = true;
            } else {
              _1885 = 0.0f;
            }
          }
        } else {
          __defer_1856_1874 = true;
        }
      }
      if (__defer_1856_1874) {
        _1876 = _diffViewPosAccurate.x;
        _1877 = _diffViewPosAccurate.y;
        _1878 = _diffViewPosAccurate.z;
        _1880 = _viewDir.x;
        _1881 = _viewDir.y;
        _1882 = _viewDir.z;
        _1885 = dot(float3(_1880, _1881, _1882), float3(_1876, _1877, _1878));
      }
    } else {
      _1885 = 0.0f;
    }
    _1891 = _screenPercentage.x;
    _1892 = _screenPercentage.y;
    _1893 = _1891 * 2.0f;
    _1894 = _1893 * abs(_112 + -0.5f);
    _1895 = _1892 * 2.0f;
    _1896 = _1895 * abs(_113 + -0.5f);
    _1900 = sqrt(dot(float2(_1894, _1896), float2(_1894, _1896)) + 1.0f) * _1799;
    _1917 = _1893 * abs(_1802 + -0.5f);
    _1918 = _1895 * abs(_1803 + -0.5f);
    _1921 = sqrt(dot(float2(_1917, _1918), float2(_1917, _1918)) + 1.0f);
    _1936 = or(_642, ((uint)((int)(_1601) + (int)(-97)) < (uint)2));
    _1938 = _1799 * _1799;
    _1940 = (_1938 * select(_1936, 0.5f, 0.2f)) + 1.0f;
    _1944 = ((uint)((int)(_1601) + (int)(-51)) < (uint)17);
    if (_1944) {
      _1947 = _diffViewPosAccurate.x;
      _1948 = _diffViewPosAccurate.y;
      _1949 = _diffViewPosAccurate.z;
      _1963 = (1000.0f - (saturate((float)((bool)((sqrt(((_1947 * _1947) + (_1948 * _1948)) + (_1949 * _1949)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1963 = 50.0f;
    }
    _1969 = select(_1944, 0.0f, ((_577 * 0.1f) * max(0.0f, (_1799 + -1.0f))));
    _1974 = max(0.0f, (abs(_1900 - (_1921 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1832.x & 16777215)))) * 5.960465e-08f))) - _1885))) - _1969));
    _1975 = max(0.0f, (abs(_1900 - (_1921 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1832.y & 16777215)))) * 5.960465e-08f))) - _1885))) - _1969));
    _1976 = max(0.0f, (abs(_1900 - (_1921 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1832.z & 16777215)))) * 5.960465e-08f))) - _1885))) - _1969));
    _1977 = max(0.0f, (abs(_1900 - (_1921 * ((_556 / max(1e-07f, (((float)((uint)((uint)(_1832.w & 16777215)))) * 5.960465e-08f))) - _1885))) - _1969));
    _1978 = _1974 * _1974;
    _1979 = _1975 * _1975;
    _1980 = _1976 * _1976;
    _1981 = _1977 * _1977;
    _1983 = (-1.442695f / ((_1938 * 0.1f) + 1.0f)) * select(_1936, 0.2f, _1963);
    _1996 = select((_1978 > _1940), 0.0f, exp2(_1983 * _1978));
    _1997 = select((_1979 > _1940), 0.0f, exp2(_1979 * _1983));
    _1998 = select((_1980 > _1940), 0.0f, exp2(_1980 * _1983));
    _1999 = select((_1981 > _1940), 0.0f, exp2(_1981 * _1983));
    if (!_1676) {
      _2001 = _1855 & 127;
      _2002 = _1855 & 32512;
      _2003 = _1855 & 8323072;
      _2004 = _1855 & 2130706432;
      _2026 = ((uint)((int)(_2001) + (int)(-51)) < (uint)17);
      _2028 = ((uint)((uint)(_1855)) >> 8) & 127;
      _2030 = ((uint)((int)(_2028) + (int)(-51)) < (uint)17);
      _2032 = ((uint)((uint)(_1855)) >> 16) & 127;
      _2034 = ((uint)((int)(_2032) + (int)(-51)) < (uint)17);
      _2036 = ((uint)((uint)(_1855)) >> 24) & 127;
      _2038 = ((uint)((int)(_2036) + (int)(-51)) < (uint)17);
      _2051 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _2053 = or((_1725 != 0), _2051);
      _2062 = (_1601 == 6);
      _2084 = ((uint)((int)(_1601) + (int)(-105)) < (uint)3);
      _2142 = (_1996 * ((float)((bool)(and(or(_679, and((_2001 != 52), ((_1855 & 126) != 66))), (!or((_2053 ^ or(((_1855 & 128) != 0), _2026)), or((_2062 ^ (_2001 == 6)), or((_2051 ^ _2026), (_2084 ^ or((_2001 == 107), ((uint)((int)(_2001) + (int)(-105)) < (uint)2))))))))))));
      _2143 = (_1997 * ((float)((bool)(and(or(_679, and((_2002 != 13312), ((_1855 & 32256) != 16896))), (!or((_2053 ^ or(((_1855 & 32768) != 0), _2030)), or((_2062 ^ (_2002 == 1536)), or((_2051 ^ _2030), (_2084 ^ or(((_1855 & 32000) == 26880), (_2002 == 27136))))))))))));
      _2144 = (_1998 * ((float)((bool)(and(or(_679, and((_2003 != 3407872), ((_1855 & 8257536) != 4325376))), (!or((_2053 ^ or(((_1855 & 8388608) != 0), _2034)), or((_2062 ^ (_2003 == 393216)), or((_2051 ^ _2034), (_2084 ^ or(((_1855 & 8192000) == 6881280), (_2003 == 6946816))))))))))));
      _2145 = (_1999 * ((float)((bool)(and(or(_679, and((_2004 != 872415232), ((_1855 & 2113929216) != 1107296256))), (!or((_2053 ^ or(((int)_1855 < (int)0), _2038)), or((_2062 ^ (_2004 == 100663296)), or((_2051 ^ _2038), (_2084 ^ or(((_1855 & 2097152000) == 1761607680), (_2004 == 1778384896))))))))))));
      _2146 = ((int)(uint)((int)(or(or((_2004 == 671088640), ((uint)((int)(_2036) + (int)(-12)) < (uint)9)), or(or((_2003 == 2621440), ((uint)((int)(_2032) + (int)(-12)) < (uint)9)), or(or((_2001 == 40), ((uint)((int)(_2001) + (int)(-12)) < (uint)9)), or((_2002 == 10240), ((uint)((int)(_2028) + (int)(-12)) < (uint)9))))))));
    } else {
      _2142 = _1996;
      _2143 = _1997;
      _2144 = _1998;
      _2145 = _1999;
      _2146 = 0;
    }
    _2148 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1829, _1830));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2167 = min(1.0f, ((((float)((uint)((uint)(_2148.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2168 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2169 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2171 = rsqrt(dot(float3(_2167, _2168, _2169), float3(_2167, _2168, _2169)));  // [sem: invLength]
    _2176 = saturate(dot(float3(_735, _736, _737), float3((_2171 * _2167), (_2171 * _2168), (_2171 * _2169))));  // [sem: expr_sat]
    _2191 = min(1.0f, ((((float)((uint)((uint)(_2148.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2192 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2193 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2195 = rsqrt(dot(float3(_2191, _2192, _2193), float3(_2191, _2192, _2193)));  // [sem: invLength]
    _2200 = saturate(dot(float3(_735, _736, _737), float3((_2195 * _2191), (_2195 * _2192), (_2195 * _2193))));  // [sem: expr_sat]
    _2215 = min(1.0f, ((((float)((uint)((uint)(_2148.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2216 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2217 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2219 = rsqrt(dot(float3(_2215, _2216, _2217), float3(_2215, _2216, _2217)));  // [sem: invLength]
    _2224 = saturate(dot(float3(_735, _736, _737), float3((_2219 * _2215), (_2219 * _2216), (_2219 * _2217))));  // [sem: expr_sat]
    _2239 = min(1.0f, ((((float)((uint)((uint)(_2148.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2240 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2241 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2148.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2243 = rsqrt(dot(float3(_2239, _2240, _2241), float3(_2239, _2240, _2241)));  // [sem: invLength]
    _2248 = saturate(dot(float3(_735, _736, _737), float3((_2243 * _2239), (_2243 * _2240), (_2243 * _2241))));  // [sem: expr_sat]
    _2251 = select(or(_1714, or(_1713, _1936)), 0.01f, 1.0f);
    _2268 = _1817 - _1823;
    _2269 = _1818 - _1824;
    _2270 = 1.0f - _2268;
    _2271 = 1.0f - _2269;
    _2276 = (_2270 * _2269) * _2142;
    _2278 = (_2269 * _2268) * _2143;
    _2280 = (_2271 * _2268) * _2144;
    _2282 = (_2271 * _2270) * _2145;
    _2284 = saturate(select(_1676, 1.0f, (pow(_2224, _2251))) * _2276);  // [sem: expr_sat]
    _2285 = saturate(select(_1676, 1.0f, (pow(_2248, _2251))) * _2278);  // [sem: expr_sat]
    _2286 = saturate(select(_1676, 1.0f, (pow(_2200, _2251))) * _2280);  // [sem: expr_sat]
    _2287 = saturate(select(_1676, 1.0f, (pow(_2176, _2251))) * _2282);  // [sem: expr_sat]
    _2290 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2291 = WaveReadLaneFirst(_2290);
    [branch]
    if (!(_2291 == 0)) {
      _2299 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _2301 = (uint)((uint)(_2299)) >> 2;
      if (!(_2299 == 0)) {
        _2309 = max((saturate(dot(float3(_1611, _1612, _1613), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1811);
        _2310 = _2301;
      } else {
        _2309 = _1811;
        _2310 = _2301;
      }
    } else {
      _2309 = _1811;
      _2310 = 0;
    }
    _2312 = _temporalReprojectionParams.w;
    _2314 = _environmentLightingHistory[1].w;
    _2317 = _renderParams.y;
    _2320 = saturate(max(_2309, ((_2314 + _2312) + _2317)));  // [sem: expr_sat]
    _2321 = (uint)((uint)(_1822)) + (uint)(1);
    _2323 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1821, _2321, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2328 = (uint)((uint)(_1821)) + (uint)(1);
    _2329 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2328, _2321, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2334 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2328, _1822, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2339 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1821, _1822, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2344 = dot(float4(_2284, _2285, _2286, _2287), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2353 = saturate(dot(float4(_2284, _2285, _2286, _2287), float4(float(_2323.w), float(_2329.w), float(_2334.w), float(_2339.w))) * (1.0f / max(1.0f, _2344)));
    _2358 = sqrt((_1797 * _1797) + (_1796 * _1796)) * 50.0f;
    if (_1944) {
      _2367 = saturate(1.0f - _2358);  // [sem: expr_sat]
    } else {
      _2367 = (1.0f - (saturate(_2358) * 0.5f));  // [sem: expr_sat]
    }
    _2369 = _bufferSizeAndInvSize.w;
    _2371 = max(1.0f, (_2369 * 2160.0f));
    _2374 = min(31.0f, ((_2367 * 15.0f) * _2371));
    _2375 = (_1601 == 29);
    if (_2375) {
      _2379 = min(2.0f, _2374);
    } else {
      _2379 = _2374;
    }
    _2380 = (_1601 == 24);
    _2381 = select(_2380, 1.0f, _2353);
    _2384 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2389 = saturate(_2384.w);  // [sem: expr_sat]
    _2392 = 1.0f / max(1e-06f, _2344);
    _2394 = _2392 * _2284;
    _2395 = _2392 * _2285;
    _2396 = _2392 * _2286;
    _2397 = _2392 * _2287;
    if (!((_2392 * _2344) == 0.0f)) {
      _2407 = _renderParams.z;
      _2412 = saturate(saturate(max(_2320, (1.0f / ((saturate((_2381 * _2381) * 4.0f) * _2379) + 1.0f))) + _2407));  // [sem: expr_sat]
    } else {
      _2412 = 1.0f;  // [sem: expr_sat]
    }
    _2453 = _exposure4.x;
    _2454 = 1.0f / _2453;
    _2455 = _exposure4.y;
    _2471 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2397 * float(_2339.x)) + ((_2396 * float(_2334.x)) + ((_2394 * float(_2323.x)) + (_2395 * float(_2329.x))))))) * _2455)))));
    _2472 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2397 * float(_2339.y)) + ((_2396 * float(_2334.y)) + ((_2394 * float(_2323.y)) + (_2395 * float(_2329.y))))))) * _2455)))));
    _2473 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2397 * float(_2339.z)) + ((_2396 * float(_2334.z)) + ((_2394 * float(_2323.z)) + (_2395 * float(_2329.z))))))) * _2455)))));
    bool __defer_2411_2503 = false;
    bool __defer_2411_2498 = false;
    if (_2317 == 0.0f) {
      if (_1713) {
        _2504 = _2471;
        _2505 = _2472;
        _2506 = _2473;
        _2507 = _2412;
        __defer_2411_2503 = true;
      } else {
        if (!_1714) {
          _2478 = dot(float3(_2471, _2472, _2473), float3(0.212671f, 0.71516f, 0.072169f));
          _2494 = ((min(_2478, _2384.y) / max(1e-06f, _2478)) * _2389) + saturate(1.0f - _2389);
          _2499 = saturate(((_2389 * 0.5f) * saturate(((_2384.x - _2478) * 2.0f) / max(1e-06f, _2384.x))) + _2412);  // [sem: expr_sat]
          _2500 = (_2494 * _2471);
          _2501 = (_2494 * _2472);
          _2502 = (_2494 * _2473);
        } else {
          _2499 = _2412;  // [sem: expr_sat]
          _2500 = _2471;
          _2501 = _2472;
          _2502 = _2473;
        }
        __defer_2411_2498 = true;
      }
    } else {
      _2499 = _2412;  // [sem: expr_sat]
      _2500 = _2471;
      _2501 = _2472;
      _2502 = _2473;
      __defer_2411_2498 = true;
    }
    if (__defer_2411_2498) {
      if (!_2380) {
        _2504 = _2500;
        _2505 = _2501;
        _2506 = _2502;
        _2507 = _2499;
        __defer_2411_2503 = true;
      } else {
        _2511 = _2500;
        _2512 = _2501;
        _2513 = _2502;
        _2514 = _2499;
        _2515 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2411_2503) {
      _2511 = _2504;
      _2512 = _2505;
      _2513 = _2506;
      _2514 = _2507;
      _2515 = saturate(_2353 + 0.0625f);  // [sem: expr_sat]
    }
    _2522 = (_2514 * (_1611 - _2511)) + _2511;
    _2523 = (_2514 * (_1612 - _2512)) + _2512;
    _2524 = (_2514 * (_1613 - _2513)) + _2513;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2522)), (half)(half(_2523)), (half)(half(_2524)), (half)(half(_2515)));
    _2532 = float(_1707);
    _2533 = float(_1708);
    _2534 = float(_1709);
    if ((_1601 & -5) == 51) {
      _2541 = saturate(((_2533 + _2532) + _2534) * 1.2f);  // [sem: expr_sat]
    } else {
      _2541 = 1.0f;  // [sem: expr_sat]
    }
    _2542 = float(_1705);
    _2548 = (0.7f / min(max(max(max(_2532, _2533), _2534), 0.01f), 0.7f)) * _2541;
    _2558 = (((_2548 * _2532) + -0.04f) * _2542) + 0.04f;
    _2559 = (((_2548 * _2533) + -0.04f) * _2542) + 0.04f;
    _2560 = (((_2548 * _2534) + -0.04f) * _2542) + 0.04f;
    _2561 = select(_1676, 1.0f, ((((float(_1622.y) * _935) + (float(_1615.y) * _934)) + (float(_1631.y) * _936)) + (float(_1640.y) * _937)));
    if (!_1676) {
      _2566 = saturate(1.0f - _1647);  // [sem: expr_sat]
    } else {
      _2566 = 1.0f;  // [sem: expr_sat]
    }
    _2572 = or((_1601 == 98), or((_1601 == 108), (_1712 == 96)));
    if (!_2572) {
      bool __branch_chain_2573;
      if ((uint)((int)(_1601) + (int)(-105)) < (uint)2) {
        _2580 = _188;
        __branch_chain_2573 = true;
      } else {
        if (!((uint)((int)(_1601) + (int)(-11)) < (uint)9)) {
          _2580 = false;
          __branch_chain_2573 = true;
        } else {
          _2623 = 0.0h;
          _2624 = _1601;
          _2625 = 0.0f;
          _2626 = 0.0f;
          _2627 = 0.0f;
          __branch_chain_2573 = false;
        }
      }
      if (__branch_chain_2573) {
        _2582 = or((_1601 == 107), _2580);
        _2585 = select(_2582, 0.0f, _1705);
        if (or(_2582, (!_1670))) {
          bool __defer_2586_2605 = false;
          if (!(_1601 == 33)) {
            if (_1601 == 53) {
              if (!((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2586_2605 = true;
              } else {
                _2623 = _2585;
                _2624 = 51;
                _2625 = 0.0f;
                _2626 = 0.0f;
                _2627 = 0.0f;
              }
            } else {
              if (_1601 == 54) {
                _2623 = _2585;
                _2624 = select(((((int)((uint)((_1105 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2625 = 0.0f;
                _2626 = 0.0f;
                _2627 = 0.0f;
              } else {
                _2623 = _2585;
                _2624 = _1601;
                _2625 = 0.0f;
                _2626 = 0.0f;
                _2627 = 0.0f;
              }
            }
          } else {
            __defer_2586_2605 = true;
          }
          if (__defer_2586_2605) {
            _2608 = (uint)((_1105 * 255.0f) + 0.5f);
            _2610 = ((uint)((uint)(_2608)) >> 5) & 7;
            if (!(_2610 == 0)) {
              _2617 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2610) + (int)(1)))];
              _2618 = _2617.x;
              _2619 = _2617.y;
              _2623 = _2585;
              _2624 = _1601;
              _2625 = min((1.0f - _2619), _2618);
              _2626 = (((float)((uint)((uint)(_2608 & 31)))) * 0.032258064f);
              _2627 = _2618;
            } else {
              _2623 = _2585;
              _2624 = _1601;
              _2625 = 0.0f;
              _2626 = 0.0f;
              _2627 = 0.0f;
            }
          }
        } else {
          _2623 = 0.0h;
          _2624 = 65;
          _2625 = 0.0f;
          _2626 = 0.0f;
          _2627 = 0.0f;
        }
      }
    } else {
      _2623 = 0.0h;
      _2624 = _1601;
      _2625 = 0.0f;
      _2626 = 0.0f;
      _2627 = 0.0f;
    }
    _2628 = float(_1706);
    _2629 = max(0.1f, _2628);
    _2633 = (_1078 * _1078) + (_1076 * _1076);
    _2636 = sqrt(_2633 + (_1077 * _1077)) * 2.0f;
    [branch]
    if (_1706 < 0.099975586h) {
      _2645 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2645 = min(1000.0f, _2636);
    }
    _2648 = _nearFarProj.x;
    _2649 = _2648 / (_2645 + _124);
    _2651 = _projToPrevProj[0].x;
    _2652 = _projToPrevProj[1].x;
    _2653 = _projToPrevProj[3].x;
    _2655 = _projToPrevProj[0].y;
    _2656 = _projToPrevProj[1].y;
    _2657 = _projToPrevProj[3].y;
    _2659 = _projToPrevProj[0].z;
    _2660 = _projToPrevProj[1].z;
    _2661 = _projToPrevProj[3].z;
    _2663 = _projToPrevProj[0].w;
    _2664 = _projToPrevProj[1].w;
    _2665 = _projToPrevProj[3].w;
    _2667 = mad(_2655, _1039, (_2651 * _1037));
    _2671 = mad(_2656, _1039, (_2652 * _1037));
    _2675 = mad(_2657, _1039, (_2653 * _1037));
    _2677 = mad(_2661, _2649, _2675) + _2665;
    _2685 = mad(_2661, _115.x, _2675) + _2665;
    _2686 = (mad(_2659, _115.x, _2667) + _2663) / _2685;
    _2687 = (mad(_2660, _115.x, _2671) + _2664) / _2685;
    _2688 = _2686 - _1037;
    _2689 = _2687 - _1039;
    _2690 = ((mad(_2659, _2649, _2667) + _2663) / _2677) - _2686;
    _2691 = ((mad(_2660, _2649, _2671) + _2664) / _2677) - _2687;
    _2698 = _renderParams.y;
    _2700 = _2624 & -2;
    _2703 = (_2624 == 29);
    _2705 = select(or(_2703, or((_2700 == 24), (_2698 > 0.0f))), 1.0f, _2561);
    _2706 = _2705 * ((((_998.x * _935) + (_991.x * _934)) + (_1008.x * _936)) + (_1018.x * _937));
    _2707 = _2705 * ((((_998.y * _935) + (_991.y * _934)) + (_1008.y * _936)) + (_1018.y * _937));
    _2708 = _2705 * ((((_998.z * _935) + (_991.z * _934)) + (_1008.z * _936)) + (_1018.z * _937));
    _2709 = float(_2623);
    _2711 = _cavityParams.y;
    _2714 = min(max((_2711 + -1.0f), 0.0f), 2.0f);
    _2740 = saturate(saturate(1.0f - (((_2709 * _124) / max(0.001f, _1724)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2714 * 0.075f)) + max(0.02f, _2628)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2709) * 0.75f)));
    if (_2624 == 64) {
      _2749 = ((saturate(_124 * 0.25f) * (_2740 + -0.39990234f)) + 0.39990234f);
    } else {
      _2749 = _2740;
    }
    _2751 = (_2714 * 16.0f) + 16.0f;
    _2757 = select((_2714 > 1.0f), 0.0f, saturate((1.0f / _2751) * (_124 - _2751)));
    if (_2624 == 105) {
      _2768 = 1.0f;
      _2772 = select((_2624 == 65), 0.0f, _2768);
    } else {
      if (!((uint)(_2624 & 24) > (uint)23)) {
        _2768 = select((_2624 == 107), 1.0f, ((_2757 + _2749) - (_2757 * _2749)));
        _2772 = select((_2624 == 65), 0.0f, _2768);
      } else {
        _2772 = 0.0f;
      }
    }
    _2774 = _lightingParams.y;
    _2778 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    _2782 = saturate(1.0f - (select((_2774 == 0.0f), 0.0f, _2772) * _2778)) * saturate(sqrt((_2691 * _2691) + (_2690 * _2690)));
    bool __defer_2771_2793 = false;
    if ((uint)_2624 > (uint)50) {
      if ((uint)_2624 < (uint)68) {
        if (or((_2624 == 52), (_2700 == 66))) {
          __defer_2771_2793 = true;
        } else {
          _2796 = _2629;
        }
      } else {
        _2796 = _2629;
      }
    } else {
      if (_2700 == 66) {
        __defer_2771_2793 = true;
      } else {
        _2796 = _2629;
      }
    }
    if (__defer_2771_2793) {
      _2796 = max(0.9f, _2629);
    }
    _2797 = _2796 * _2796;
    _2798 = _2797 * _2797;
    _2811 = (((_2798 * _2224) - _2224) * _2224) + 1.0f;
    _2812 = (((_2798 * _2248) - _2248) * _2248) + 1.0f;
    _2813 = (((_2798 * _2200) - _2200) * _2200) + 1.0f;
    _2814 = (((_2798 * _2176) - _2176) * _2176) + 1.0f;
    _2831 = select(_2703, 1.0f, saturate((_2798 / (_2811 * _2811)) * _2224));
    _2832 = select(_2703, 1.0f, saturate((_2798 / (_2812 * _2812)) * _2248));
    _2833 = select(_2703, 1.0f, saturate((_2798 / (_2813 * _2813)) * _2200));
    _2834 = select(_2703, 1.0f, saturate((_2798 / (_2814 * _2814)) * _2176));
    _2854 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2328, _2321, 0))).x) * saturate(_2278)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1821, _2321, 0))).x) * saturate(_2276))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2328, _1822, 0))).x) * saturate(_2280))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1821, _1822, 0))).x) * saturate(_2282));
    _2863 = 1.0f - _1724;
    _2870 = exp2(log2(saturate(max(((1.0f - _2629) * 0.75f), _2863))) * 0.1f);
    _2872 = (_2629 * _2629) + 1.001f;
    _2888 = select(_2703, 1.0f, saturate((_2371 * _2371) * exp2(((((_2782 * 40.0f) * ((_2870 + _2872) / (_2872 - _2870))) + 1.0f) * 0.5f) * log2(saturate(_2629 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2624)) + (uint)(-12))) < (uint)9), or((_2146 != 0), (_2624 == 40)))) {
      _2902 = ((saturate(_124 * 0.005f) * (_2888 + -1.0f)) + 1.0f);
      _2903 = false;
      _2904 = max(0.25f, _2854);
    } else {
      _2902 = _2888;
      _2903 = true;
      _2904 = _2854;
    }
    _2905 = _1796 - _2688;
    _2906 = _1797 - _2689;
    _2908 = ((uint)((int)((uint)((uint)(_2624)) + (uint)(-51))) < (uint)17);
    if (or(_2908, and(_1746, _2903))) {
      _2921 = (31.0f - (saturate(sqrt((_2906 * _2906) + (_2905 * _2905)) * 200.0f) * 24.0f));
    } else {
      _2921 = 63.0f;
    }
    _2926 = (_2629 * 3.0f) * saturate(1.0f - (_2782 * 20.0f));
    if (_2908) {
      _2930 = max(3.0f, _2926);
    } else {
      _2930 = _2926;
    }
    _2940 = _renderParams.z;
    if (_2940 > 0.0f) {
      _2947 = saturate((_2782 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2947 = 0.0f;  // [sem: expr_sat]
    }
    _2948 = max(max(saturate(_2320), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2930, ((_2904 * _2902) * _2921)) + 1.0f)))))), _2947);
    _2949 = _2624 & 24;
    _2950 = (_2949 == 24);
    [branch]
    if (_2950) {
      _2957 = _bufferSizeAndInvSize.x;
      _2958 = _bufferSizeAndInvSize.y;
      _2961 = (_2957 * ((_2688 * 0.5f) + _112)) + -0.5f;
      _2962 = (_2958 * (_113 - (_2689 * 0.5f))) + -0.5f;
      _2965 = (int)(floor(_2961));
      _2966 = (int)(floor(_2962));
      _2967 = (float)((int)(_2965));
      _2968 = (float)((int)(_2966));
      _2969 = _2961 - _2967;
      _2970 = _2962 - _2968;
      _2971 = 1.0f - _2969;
      _2972 = 1.0f - _2970;
      _2973 = _2972 * _2971;
      _2974 = _2972 * _2969;
      _2975 = _2971 * _2970;
      _2976 = _2970 * _2969;
      [branch]
      if (_2703) {
        _2979 = _bufferSizeAndInvSize.w;
        _2982 = _bufferSizeAndInvSize.z;
        _2998 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2967 + 0.5f) * _2982), ((_2968 + 0.5f) * _2979)));
        _3005 = mad(_2998.w, 16777216, mad(_2998.z, 65536, mad(_2998.y, 256, _2998.x)));
        _3034 = saturate(((float)((bool)(and(((uint)(_3005 & 24) > (uint)23), ((_3005 & 127) != 24))))) * saturate((_2831 * _2142) * _2975));
        _3035 = saturate(((float)((bool)(and(((uint)(_3005 & 6144) > (uint)5888), ((_3005 & 32512) != 6144))))) * saturate((_2832 * _2143) * _2976));
        _3036 = saturate(((float)((bool)(and(((uint)(_3005 & 1572864) > (uint)1507328), ((_3005 & 8323072) != 1572864))))) * saturate((_2833 * _2144) * _2974));
        _3037 = saturate(((float)((bool)(and(((uint)(_3005 & 402653184) > (uint)385875968), ((_3005 & 2130706432) != 402653184))))) * saturate((_2834 * _2145) * _2973));
        _3061 = max(saturate(min(max(((_1711 / ((_645 * 0.005f) + 1.0f)) + (_2782 * 500.0f)), 0.03125f), 0.5f) + _2948), saturate(1.0f - dot(float4(_3034, _3035, _3036, _3037), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3062 = _2965;
        _3063 = _2966;
        _3064 = _3034;  // [sem: expr_sat]
        _3065 = _3035;  // [sem: expr_sat]
        _3066 = _3036;  // [sem: expr_sat]
        _3067 = _3037;  // [sem: expr_sat]
      } else {
        _3061 = (saturate((sqrt((_2689 * _2689) + (_2688 * _2688)) * 50.0f) + 0.125f) * 0.875f);
        _3062 = _2965;
        _3063 = _2966;
        _3064 = _2975;  // [sem: expr_sat]
        _3065 = _2976;  // [sem: expr_sat]
        _3066 = _2974;  // [sem: expr_sat]
        _3067 = _2973;  // [sem: expr_sat]
      }
    } else {
      _3061 = _2948;
      _3062 = _1821;
      _3063 = _1822;
      _3064 = saturate(_2831 * _2276);  // [sem: expr_sat]
      _3065 = saturate(_2832 * _2278);  // [sem: expr_sat]
      _3066 = saturate(_2833 * _2280);  // [sem: expr_sat]
      _3067 = saturate(_2834 * _2282);  // [sem: expr_sat]
    }
    _3068 = (uint)((uint)(_3063)) + (uint)(1);
    _3070 = __3__36__0__0__g_specularResultPrev.Load(int3(_3062, _3068, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3083 = ((float)((bool)(!(_2950 ^ ((half)(_3070.w) < 0.0h))))) * _3064;
    _3089 = (uint)((uint)(_3062)) + (uint)(1);
    _3090 = __3__36__0__0__g_specularResultPrev.Load(int3(_3089, _3068, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3103 = ((float)((bool)(!(_2950 ^ ((half)(_3090.w) < 0.0h))))) * _3065;
    _3113 = __3__36__0__0__g_specularResultPrev.Load(int3(_3089, _3063, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3126 = ((float)((bool)(!(_2950 ^ ((half)(_3113.w) < 0.0h))))) * _3066;
    _3136 = __3__36__0__0__g_specularResultPrev.Load(int3(_3062, _3063, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3149 = ((float)((bool)(!(_2950 ^ ((half)(_3136.w) < 0.0h))))) * _3067;
    _3167 = -0.0f - min(0.0f, (-0.0f - ((((_3083 * float(_3070.x)) + (_3103 * float(_3090.x))) + (_3126 * float(_3113.x))) + (_3149 * float(_3136.x)))));
    _3168 = -0.0f - min(0.0f, (-0.0f - ((((_3083 * float(_3070.y)) + (_3103 * float(_3090.y))) + (_3126 * float(_3113.y))) + (_3149 * float(_3136.y)))));
    _3169 = -0.0f - min(0.0f, (-0.0f - ((((_3083 * float(_3070.z)) + (_3103 * float(_3090.z))) + (_3126 * float(_3113.z))) + (_3149 * float(_3136.z)))));
    _3178 = max(_3061, select(_2908, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2561) - _2566) * 2.0f))) * 0.25f)));
    if (_2698 == 0.0f) {
      if (and((_2624 != 52), and((_2949 != 24), (_2700 != 66)))) {
        _3187 = dot(float3(_3167, _3168, _3169), float3(0.212671f, 0.71516f, 0.072169f));
        _3188 = dot(float3(_2706, _2707, _2708), float3(0.212671f, 0.71516f, 0.072169f));
        _3190 = 1.0f / max(1e-06f, _3188);
        _3197 = ((min(_3187, _2384.z) / max(1e-09f, _3187)) * _2389) + saturate(1.0f - _2389);
        _3229 = max(max(max(_3178, ((_2389 * 0.5f) * saturate((((_2628 * 1000.0f) * _2782) * ((float(1.0h / ((half)(8.0h - ((half)(_1706 * 7.0h))))) * _2384.z) - _3187)) / max(1e-06f, _2384.z)))), (saturate(((_3187 - _3188) * _2782) * _3190) * 0.875f)), (saturate((_3187 - (_3188 * 4.0f)) * _3190) * 0.25f));
        _3230 = (_3197 * _3167);
        _3231 = (_3197 * _3168);
        _3232 = (_3197 * _3169);
      } else {
        _3229 = _3178;
        _3230 = _3167;
        _3231 = _3168;
        _3232 = _3169;
      }
    } else {
      _3229 = _3178;
      _3230 = _3167;
      _3231 = _3168;
      _3232 = _3169;
    }
    _3235 = _temporalReprojectionParams.w;
    _3237 = _environmentLightingHistory[1].w;
    _3244 = dot(float4(_3083, _3103, _3126, _3149), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3248 = (1.0f / max(((_2778 * 0.000999f) + 1e-06f), _3244)) * (1.0f - saturate(max(min(0.875f, _3229), (_3237 + _3235))));
    _3249 = _3248 * _2455;
    _3256 = saturate(1.0f - (_3248 * _3244));  // [sem: expr_sat]
    _3264 = (_3256 * max(0.001f, _2566)) - (_3248 * min(0.0f, (-0.0f - ((((_3083 * abs(float(_3070.w))) + (_3103 * abs(float(_3090.w)))) + (_3126 * abs(float(_3113.w)))) + (_3149 * abs(float(_3136.w)))))));
    _3274 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3249 * _3230) + (_3256 * _2706)))));
    _3275 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3249 * _3231) + (_3256 * _2707)))));
    _3276 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3249 * _3232) + (_3256 * _2708)))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3274)), (half)(half(_3275)), (half)(half(_3276)), (half)(half(select(_2950, (-0.0f - _3264), _3264))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2904 * 0.984375f) + 0.015625f);
    _3288 = select(_2950, 0.0f, _3264);
    _3293 = float(half(lerp(_3288, 1.0f, _2628)));
    _3294 = (_2700 == 64);
    _3296 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3294)) & _3296) == 0) {
      _3313 = saturate(exp2((_3293 * _3293) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3303 = _cavityParams.z;
      _3313 = select((_3303 > 0.0f), select(_189, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _3315 = _cavityParams.x;
    _3316 = (_3315 == 0.0f);
    _3317 = select(_3316, 1.0f, _3313);
    _3318 = float(_207);
    _3319 = float(_208);
    _3320 = float(_209);
    if (_3294) {
      _3326 = (_3317 * _2558);
      _3327 = (_3317 * _2559);
      _3328 = (_3317 * _2560);
    } else {
      _3326 = _2558;
      _3327 = _2559;
      _3328 = _2560;
    }
    _3330 = _2532 * 0.875f;
    _3331 = _2533 * 0.875f;
    _3332 = _2534 * 0.875f;
    bool __defer_3325_3446 = false;
    if (!(_2624 == 37)) {
      _3334 = (_2624 == 54);
      _3335 = select(_3334, _3330, _3326);
      _3336 = select(_3334, _3331, _3327);
      _3337 = select(_3334, _3332, _3328);
      if (or((_2624 == 52), (_2700 == 66))) {
        _3352 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1598, _1599, _1600), float3(_1081, _1082, _1083)))))), (1.0f - max(0.75f, (_3293 * 2.0f)))), 0.0f);
        _3358 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1724), (1.0f - _3293)), 0.0f);
        _3365 = ((_3358.x - _3352.x) * _1596) + _3352.x;
        _3366 = ((_3358.y - _3352.y) * _1596) + _3352.y;
        _3368 = (_3365 * 0.01f) + _3366;
        _3535 = _3365;
        _3536 = _3366;
        _3537 = _3368;
        _3538 = _3368;
        _3539 = _3368;
      } else {
        if ((uint)((int)((uint)((uint)(_2624)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3319) > 0.99f)) {
            _3376 = -0.0f - _3320;
            _3378 = rsqrt(dot(float3(_3376, 0.0f, _3318), float3(_3376, 0.0f, _3318)));  // [sem: invLength]
            _3382 = (_3378 * _3376);
            _3383 = (_3378 * _3318);
          } else {
            _3382 = 1.0f;
            _3383 = 0.0f;
          }
          _3385 = -0.0f - (_3319 * _3383);
          _3388 = (_3383 * _3318) - (_3382 * _3320);
          _3389 = _3382 * _3319;
          _3391 = rsqrt(dot(float3(_3385, _3388, _3389), float3(_3385, _3388, _3389)));  // [sem: invLength]
          _3396 = _viewPos.x;
          _3397 = _viewPos.y;
          _3398 = _viewPos.z;
          _3399 = _3396 + _1076;
          _3400 = _3397 + _1077;
          _3401 = _3398 + _1078;
          _3406 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3382, 0.0f, _3383), float3(_3399, _3400, _3401)), dot(float3((_3391 * _3385), (_3388 * _3391), (_3391 * _3389)), float3(_3399, _3400, _3401))), 0.0f);
          _3410 = _3406.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3411 = _3406.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3412 = _3406.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3414 = rsqrt(dot(float3(_3410, _3411, _3412), float3(_3410, _3411, _3412)));  // [sem: invLength]
          _3418 = (_3410 * _3414) + _735;
          _3419 = (_3411 * _3414) + _736;
          _3420 = (_3412 * _3414) + _737;
          _3422 = rsqrt(dot(float3(_3418, _3419, _3420), float3(_3418, _3419, _3420)));  // [sem: invLength]
          _3435 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1724), (1.0f - _3293)), 0.0f);
          _3442 = _3435.y + (exp2(log2(saturate(dot(float3(_1716, _1717, _1718), float3((_3418 * _3422), (_3419 * _3422), (_3420 * _3422))))) * 32.0f) * 2.5f);
          _3535 = _3435.x;
          _3536 = _3435.y;
          _3537 = (_3442 + (_3435.x * _3335));
          _3538 = (_3442 + (_3435.x * _3336));
          _3539 = (_3442 + (_3435.x * _3337));
        } else {
          _3447 = _3335;
          _3448 = _3336;
          _3449 = _3337;
          __defer_3325_3446 = true;
        }
      }
    } else {
      _3447 = _3330;
      _3448 = _3331;
      _3449 = _3332;
      __defer_3325_3446 = true;
    }
    if (__defer_3325_3446) {
      bool __defer_3446_3517 = false;
      if (_3294) {
        if (_2624 == 65) {
          _3518 = _3447;
          _3519 = _3448;
          _3520 = _3449;
          __defer_3446_3517 = true;
        } else {
          _3455 = min(0.99f, _1724);
          _3460 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3455, saturate(1.0f - (_3293 * 1.33f))), 0.0f);
          _3465 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3455, saturate(1.0f - (_3293 * 0.47998047f))), 0.0f);
          _3469 = (_3465.x + _3460.x) * 0.5f;
          _3471 = (_3465.y + _3460.y) * 0.5f;
          _3535 = _3469;
          _3536 = _3471;
          _3537 = ((_3469 * _3447) + _3471);
          _3538 = ((_3469 * _3448) + _3471);
          _3539 = ((_3469 * _3449) + _3471);
        }
      } else {
        if (or((_2624 == 33), (_2624 == 53))) {
          _3488 = max(dot(float3(_2532, _2533, _2534), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3492 = sqrt(_2532) - _3488;
          _3493 = sqrt(_2533) - _3488;
          _3494 = sqrt(_2534) - _3488;
          _3501 = saturate(1.0f - (pow(_1724, 4.0f)));  // [sem: expr_sat]
          _3518 = ((((_3492 * _2625) + _3488) + (_3501 * (_3492 * (_2627 - _2625)))) * _2626);
          _3519 = ((((_3493 * _2625) + _3488) + ((_3493 * (_2627 - _2625)) * _3501)) * _2626);
          _3520 = ((((_3494 * _2625) + _3488) + ((_3494 * (_2627 - _2625)) * _3501)) * _2626);
        } else {
          _3518 = _3447;
          _3519 = _3448;
          _3520 = _3449;
        }
        __defer_3446_3517 = true;
      }
      if (__defer_3446_3517) {
        _3525 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1724), (1.0f - _3293)), 0.0f);
        _3535 = _3525.x;
        _3536 = _3525.y;
        _3537 = ((_3525.x * _3518) + _3525.y);
        _3538 = ((_3525.x * _3519) + _3525.y);
        _3539 = ((_3525.x * _3520) + _3525.y);
      }
    }
    _3542 = select(or(_3294, _2950), 1.0f, _3317) * _2454;
    _3544 = (_3537 * _3274) * _3542;
    _3546 = (_3538 * _3275) * _3542;
    _3548 = (_3539 * _3276) * _3542;
    _3549 = _2522 * _2454;
    _3550 = _2523 * _2454;
    _3551 = _2524 * _2454;
    bool __defer_3534_3809 = false;
    if (or(_1944, _1676)) {
      _3810 = _1705;
      _3811 = _1706;
      _3812 = _1707;
      _3813 = _1708;
      _3814 = _1709;
      _3815 = _3288;
      __defer_3534_3809 = true;
    } else {
      if (!or((_1601 == 6), or((_1712 == 106), or(((uint)((int)(_1601) + (int)(-27)) < (uint)2), or((_1601 == 105), (_1601 == 26)))))) {
        if (!(_1601 == 7)) {
          _3572 = exp2(log2(_3288) * (saturate(_124 * 0.03125f) + 1.0f));
          _3574 = _viewPos.x;
          _3575 = _viewPos.y;
          _3576 = _viewPos.z;
          _3582 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_3566;
          if (or((_1601 == 15), or((_1712 == 12), ((_1601 & -4) == 16)))) {
            _3601 = false;
            _3602 = true;
            __branch_chain_3566 = true;
          } else {
            if (!((uint)_1601 > (uint)10)) {
              _3601 = true;
              _3602 = false;
              __branch_chain_3566 = true;
            } else {
              if ((uint)_1601 < (uint)20) {
                _3601 = false;
                _3602 = false;
                __branch_chain_3566 = true;
              } else {
                if (!(_1601 == 97)) {
                  _3601 = (_1601 != 107);
                  _3602 = false;
                  __branch_chain_3566 = true;
                } else {
                  _3799 = _2542;
                  _3800 = _2628;
                  _3801 = _2532;
                  _3802 = _2533;
                  _3803 = _2534;
                  __branch_chain_3566 = false;
                }
              }
            }
          }
          if (__branch_chain_3566) {
            if (_3582.w < 1.0f) {
              _3606 = _weatherCheckFlag;
              if ((_3606 & 5) == 5) {
                if (_3582.y < 1.0f) {
                  _3612 = (_1601 == 36);
                  if (!_3612) {
                    _3615 = _climateTextureSize.x;
                    _3616 = _climateTextureSize.y;
                    _3622 = _climateTextureOnePixelMeter.x;
                    _3623 = _climateTextureOnePixelMeter.y;
                    _3634 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3615) >> 1))) + ((_3574 + _1076) / _3622)) / ((float)((int)(_3615)))), (1.0f - ((((float)((int)((int)(_3616) >> 1))) + ((_3576 + _1078) / _3623)) / ((float)((int)(_3616)))))), 0.0f);
                    _3640 = _3634.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3641 = _3634.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3642 = _3634.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3643 = _3634.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3640 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3641 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3642 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3643 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3645 = _paramGlobalSand.x;
                  _3647 = _paramGlobalSand.y;
                  _3650 = 1.0f - saturate(((_3575 + _1077) - _3645) / _3647);
                  if (!(_3650 <= 0.0f)) {
                    _3653 = saturate(_3572);  // [sem: _3572_sat]
                    _3666 = ((_3641 * 0.33951f) + (_3640 * 0.61312f)) + (_3642 * 0.04737f);
                    _3667 = ((_3641 * 0.91636f) + (_3640 * 0.0702f)) + (_3642 * 0.01345f);
                    _3668 = ((_3641 * 0.10958f) + (_3640 * 0.02062f)) + (_3642 * 0.8698f);
                    _3673 = select(_3602, 1.0f, ((float)((bool)(saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3675 = _enableSandAO;
                    bool __defer_3652_3708 = false;
                    if (_3675 == 1) {
                      _3678 = 1.0f - _3582.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3612) {
                        _3709 = ((((_3678 * 10.0f) * _3643) * _3650) * _3653);
                        __defer_3652_3708 = true;
                      } else {
                        _3689 = saturate(_3643 + -0.5f);  // [sem: expr_sat]
                        _3712 = _3666;
                        _3713 = _3667;
                        _3714 = _3668;
                        _3715 = ((((_3689 * 2.0f) * max((_3673 * _3582.x), min((_3653 * ((_3582.x * 7.0f) + 3.0f)), (_3689 * 40.0f)))) + (((_3678 * 10.0f) * _3653) * saturate((0.5f - _3643) * 2.0f))) * _3650);
                      }
                    } else {
                      _3707 = ((_3650 * _3643) * _3582.x) * _3673;
                      if (_3612) {
                        _3709 = _3707;
                        __defer_3652_3708 = true;
                      } else {
                        _3712 = _3666;
                        _3713 = _3667;
                        _3714 = _3668;
                        _3715 = _3707;  // [sem: _3709_sat]
                      }
                    }
                    if (__defer_3652_3708) {
                      _3712 = _3666;
                      _3713 = _3667;
                      _3714 = _3668;
                      _3715 = saturate(_3709);  // [sem: _3709_sat]
                    }
                  } else {
                    _3712 = 0.0f;
                    _3713 = 0.0f;
                    _3714 = 0.0f;
                    _3715 = 0.0f;  // [sem: _3709_sat]
                  }
                  _3719 = ((1.0f - _3582.w) * (1.0f - _3582.y)) * _3715;
                  _3720 = (_3719 > 0.0001f);
                  if (_3720) {
                    if (_3602) {
                      _3723 = saturate(_3719);  // [sem: _3719_sat]
                      _3750 = (((sqrt(_3712 * _2532) - _2532) * _3723) + _2532);
                      _3751 = (((sqrt(_3713 * _2533) - _2533) * _3723) + _2533);
                      _3752 = (((sqrt(_3714 * _2534) - _2534) * _3723) + _2534);
                    } else {
                      _3750 = ((_3719 * (_3712 - _2532)) + _2532);
                      _3751 = ((_3719 * (_3713 - _2533)) + _2533);
                      _3752 = ((_3719 * (_3714 - _2534)) + _2534);
                    }
                  } else {
                    _3750 = _2532;
                    _3751 = _2533;
                    _3752 = _2534;
                  }
                  if (and(_3612, _3720)) {
                    if (_3602) {
                      _3767 = (((sqrt(_2628 * 0.25f) - _2628) * saturate(_3719)) + _2628);
                      _3768 = _3750;
                      _3769 = _3751;
                      _3770 = _3752;
                    } else {
                      _3767 = ((_3719 * (0.25f - _2628)) + _2628);
                      _3768 = _3750;
                      _3769 = _3751;
                      _3770 = _3752;
                    }
                  } else {
                    _3767 = _2628;
                    _3768 = _3750;
                    _3769 = _3751;
                    _3770 = _3752;
                  }
                } else {
                  _3767 = _2628;
                  _3768 = _2532;
                  _3769 = _2533;
                  _3770 = _2534;
                }
                _3771 = saturate(_3768);  // [sem: _3768_sat]
                _3772 = saturate(_3769);  // [sem: _3769_sat]
                _3773 = saturate(_3770);  // [sem: _3770_sat]
                _3778 = (_3767 * (1.0f - _3572)) + _3572;
                _3781 = ((_3767 - _3778) * _3582.y) + _3778;
                _3788 = (((_3572 * _3572) * _3582.z) * ((float)((bool)(_3601)))) * saturate(dot(float3(_735, _736, _737), float3(0.0f, 1.0f, 0.0f)));
                _3789 = _3788 * -0.5f;
                _3799 = (_2542 - (_3572 * _2542));
                _3800 = (_3781 - (_3788 * _3781));
                _3801 = ((_3789 * _3771) + _3771);
                _3802 = ((_3789 * _3772) + _3772);
                _3803 = ((_3789 * _3773) + _3773);
              } else {
                _3799 = _2542;
                _3800 = _2628;
                _3801 = _2532;
                _3802 = _2533;
                _3803 = _2534;
              }
            } else {
              _3799 = _2542;
              _3800 = _2628;
              _3801 = _2532;
              _3802 = _2533;
              _3803 = _2534;
            }
          }
          _3810 = (half)(half(_3799));
          _3811 = (half)(half(_3800));
          _3812 = (half)(half(_3801));
          _3813 = (half)(half(_3802));
          _3814 = (half)(half(_3803));
          _3815 = _3572;
        } else {
          _3810 = _1705;
          _3811 = _1706;
          _3812 = _1707;
          _3813 = _1708;
          _3814 = _1709;
          _3815 = _3288;
        }
        __defer_3534_3809 = true;
      } else {
        _3821 = _3288;
        _3822 = _1707;
        _3823 = _1708;
        _3824 = _1709;
        _3825 = _1706;
        _3826 = _1705;
        _3827 = _3549;
        _3828 = _3550;
        _3829 = _3551;
        _3830 = 0.0f;
        _3831 = 0.0f;
        _3832 = 0.0f;
      }
    }
    if (__defer_3534_3809) {
      if (_1715) {
        _3821 = _3815;
        _3822 = _3812;
        _3823 = _3813;
        _3824 = _3814;
        _3825 = _3811;
        _3826 = _3810;
        _3827 = 0.0f;
        _3828 = 0.0f;
        _3829 = 0.0f;
        _3830 = (_3549 * _1602);
        _3831 = (_3550 * _1603);
        _3832 = (_3551 * _1604);
      } else {
        _3821 = _3815;
        _3822 = _3812;
        _3823 = _3813;
        _3824 = _3814;
        _3825 = _3811;
        _3826 = _3810;
        _3827 = _3549;
        _3828 = _3550;
        _3829 = _3551;
        _3830 = 0.0f;
        _3831 = 0.0f;
        _3832 = 0.0f;
      }
    }
    _3834 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3839 = float(_3834.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3840 = float(_3834.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3841 = float(_3834.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1676) {
      _3845 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3861 = min(1.0f, ((((float)((uint)((uint)(_3845.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3862 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3845.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3863 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3845.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3865 = rsqrt(dot(float3(_3861, _3862, _3863), float3(_3861, _3862, _3863)));  // [sem: invLength]
      _3873 = (half)(half(_3865 * _3861));
      _3874 = (half)(half(_3865 * _3862));
      _3875 = (half)(half(_3865 * _3863));
    } else {
      _3873 = _525;
      _3874 = _526;
      _3875 = _527;
    }
    _3877 = _sunDirection.y;
    _3878 = (_3877 > 0.0f);
    bool __branch_chain_3872;
    if (_3878) {
      __branch_chain_3872 = true;
    } else {
      _3881 = _moonDirection.y;
      if (_3877 > _3881) {
        __branch_chain_3872 = true;
      } else {
        __branch_chain_3872 = false;
      }
    }
    if (__branch_chain_3872) {
      _3884 = _sunDirection.x;
      _3885 = _sunDirection.z;
      _3890 = _3884;
      _3891 = _3877;
      _3892 = _3885;
    } else {
      _3887 = _moonDirection.x;
      _3888 = _moonDirection.z;
      _3890 = _3887;
      _3891 = _3881;
      _3892 = _3888;
    }
    bool __defer_3889_3897 = false;
    if (_3878) {
      __defer_3889_3897 = true;
    } else {
      _3895 = _moonDirection.y;
      if (_3877 > _3895) {
        __defer_3889_3897 = true;
      } else {
        _3933 = _precomputedAmbient7.w;
        _3935 = _underwaterLightExtinction;
        if (!(_3935 == 0.0f)) {
          _3939 = _atmosphereSeaBaseline;
          _3941 = _viewPos.y;
          _3942 = _underwaterExtinctionStartDepth;
          _3945 = _underwaterExtinctionEndDepth;
          _3950 = saturate(((_3939 - _3942) - _3941) / (_3945 - _3942));  // [sem: expr_sat]
        } else {
          _3950 = 0.0f;  // [sem: expr_sat]
        }
        _3952 = _underwatertExtinctionScale.x;
        _3957 = _exposure0.x;
        _3959 = _inverseExposureBoostMax;
        _3965 = _moonDirection.x;
        _3966 = _moonDirection.z;
        _3967 = _sunDirection.x;
        _3968 = _sunDirection.z;
        _3974 = ((exp2(((-0.0f - ((_3935 * _3950) * _3952)) / min(_3959, max(1.0f, _3957))) * 1.442695f) * _3933) * (0.5f - (dot(float3(_3967, _3877, _3968), float3(_3965, _3895, _3966)) * 0.5f)));
      }
    }
    if (__defer_3889_3897) {
      _3899 = _precomputedAmbient7.y;
      _3901 = _underwaterLightExtinction;
      if (!(_3901 == 0.0f)) {
        _3905 = _atmosphereSeaBaseline;
        _3907 = _viewPos.y;
        _3908 = _underwaterExtinctionStartDepth;
        _3911 = _underwaterExtinctionEndDepth;
        _3916 = saturate(((_3905 - _3908) - _3907) / (_3911 - _3908));  // [sem: expr_sat]
      } else {
        _3916 = 0.0f;  // [sem: expr_sat]
      }
      _3918 = _underwatertExtinctionScale.x;
      _3923 = _exposure0.x;
      _3925 = _inverseExposureBoostMax;
      _3974 = (exp2(((-0.0f - ((_3901 * _3916) * _3918)) / min(_3925, max(1.0f, _3923))) * 1.442695f) * _3899);
    }
    _3976 = _earthRadius;
    _3978 = _viewPos.x;
    _3979 = _viewPos.y;
    _3980 = _viewPos.z;
    _3981 = _3978 + _1076;
    _3982 = _3979 + _1077;
    _3983 = _3982 + _3976;
    _3984 = _3980 + _1078;
    _3990 = sqrt(((_3981 * _3981) + (_3983 * _3983)) + (_3984 * _3984));
    _3995 = dot(float3((_3981 / _3990), (_3983 / _3990), (_3984 / _3990)), float3(_3890, _3891, _3892));
    _3997 = _atmosphereThickness;
    _4001 = min(max(((_3990 - _3976) / _3997), 16.0f), (_3997 + -16.0f));
    _4009 = max(_4001, 0.0f);
    _4016 = (-0.0f - sqrt((_4009 + (_3976 * 2.0f)) * _4009)) / (_4009 + _3976);
    if (_3995 > _4016) {
      _4039 = ((exp2(log2(saturate((_3995 - _4016) / (1.0f - _4016))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4039 = ((exp2(log2(saturate((_4016 - _3995) / (_4016 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4044 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4001 + -16.0f) / (_3997 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4039), 0.0f);
    _4048 = _rayleighScatteringColor;
    _4061 = _mieAerosolDensity;
    _4062 = _mieAerosolAbsorption;
    _4066 = ((_4044.y * 2e-05f) * _4061) * (_4062 + 1.0f);
    _4068 = _ozoneRatio;
    _4084 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4048)) >> 16) & 255)))) * 1.9607843e-07f) + (_4068 * 2.0556001e-06f)) * _4044.x) + _4066) * -1.442695f);
    _4085 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4048)) >> 8) & 255)))) * 1.9607843e-07f) + (_4068 * 4.9788005e-06f)) * _4044.x) + _4066) * -1.442695f);
    _4086 = exp2(((((_4068 * 2.1360002e-07f) + (((float)((uint)((uint)(_4048 & 255)))) * 1.9607843e-07f)) * _4044.x) + _4066) * -1.442695f);
    _4102 = sqrt(_2633);
    _4104 = _cloudAltitude;
    _4110 = (_4104 - (max(((_4102 * _4102) + -400000.0f), 0.0f) * 1e-06f)) - _3979;
    _4118 = _cloudThickness;
    _4122 = (_4118 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3891 > 0.0f))) - (int)((int)(uint)((int)(_3891 < 0.0f)))))) * 0.5f))) + _4110;
    if (_1077 < _4110) {
      _4125 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3890, _3891, _3892));
      _4131 = select((abs(_4125) < 1e-08f), 1e+08f, ((_4122 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1076, _1077, _1078))) / _4125));
      _4137 = ((_4131 * _3890) + _1076);
      _4138 = _4122;
      _4139 = ((_4131 * _3892) + _1078);
    } else {
      _4137 = _1076;
      _4138 = _1077;
      _4139 = _1078;
    }
    _4150 = _cloudScatteringCoefficient;
    _4151 = _distanceScale;
    _4159 = saturate(abs(_3891) * 4.0f);  // [sem: expr_sat]
    _4161 = (_4159 * _4159) * exp2(((_4151 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4137 * 5e-05f) + 0.5f), ((_4138 - _4110) / _4118), ((_4139 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4150 / _4151));
    _4168 = ((1.0f - _4161) * saturate(((_1077 - _4118) - _4110) * 0.1f)) + _4161;
    _4169 = _4168 * (((_4085 * 0.33951f) + (_4084 * 0.61312f)) + (_4086 * 0.04737f));
    _4170 = _4168 * (((_4085 * 0.91636f) + (_4084 * 0.0702f)) + (_4086 * 0.01345f));
    _4171 = _4168 * (((_4085 * 0.10958f) + (_4084 * 0.02062f)) + (_4086 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4169/_4170/_4171 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4187 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4169 * _3974) : ((((_4169 * 0.61312f) + (_4170 * 0.33951f)) + (_4171 * 0.04737f)) * _3974);
    _4188 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4170 * _3974) : ((((_4169 * 0.0702f) + (_4170 * 0.91636f)) + (_4171 * 0.01345f)) * _3974);
    _4189 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4171 * _3974) : ((((_4169 * 0.02062f) + (_4170 * 0.10958f)) + (_4171 * 0.8698f)) * _3974);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4191 = _lightingParams.x;
    _4193 = _renderParams2.w;
    _4194 = float(_3822);
    _4195 = float(_3823);
    _4196 = float(_3824);
    if (!_2572) {
      _4202 = and(_188, ((uint)((int)(_1601) + (int)(-105)) < (uint)2));
    } else {
      _4202 = true;
    }
    _4204 = float(max(0.010002136h, _3825));
    _4205 = float(_3826);
    _4208 = (_1601 == 107);
    _4211 = or(_1670, or(((uint)((int)(_1601) + (int)(-11)) < (uint)9), or(_4208, _4202)));
    if (or((_1712 == 26), or((_1601 == 105), (_1601 == 28)))) {
      _4222 = true;
      _4224 = _4222;
      _4225 = _4208;
    } else {
      _4219 = (_1601 == 106);
      if (!(_1601 == 19)) {
        _4222 = _4219;
        _4224 = _4222;
        _4225 = _4208;
      } else {
        _4224 = _4219;
        _4225 = true;
      }
    }
    _4232 = float(_3873);
    _4233 = float(_3874);
    _4234 = float(_3875);
    _4236 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1601 == 97) {
      _4248 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4236.x)) >> 2)))) * 0.015873017f);
      _4249 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4236.x) & 2)))) >> 1) + (int)(97));
      _4250 = 0.0f;
      _4251 = 0.0f;
      _4252 = 0.0f;
      _4253 = 0.0f;
    } else {
      _4248 = select(_4211, _4205, 0.0f);
      _4249 = _1601;
      _4250 = _1151;
      _4251 = _1152;
      _4252 = _1153;
      _4253 = _1154;
    }
    _4256 = (_4249 == 40);
    _4260 = float(saturate(_208));
    _4261 = _4260 * _4260;
    _4262 = _4261 * _4261;
    _4263 = _4262 * _4262;
    _4265 = _bufferSizeAndInvSize.z;
    _4266 = _bufferSizeAndInvSize.w;
    _4274 = ((_4263 * _4263) * select(or(or(_2375, or(_4224, _4225)), _4256), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4265 * _107), (_4266 * _108)), 0.0f))).y);
    _4279 = _4232 - (_4274 * _4232);
    _4280 = (_4274 * (1.0f - _4233)) + _4233;
    _4281 = _4234 - (_4274 * _4234);
    _4283 = rsqrt(dot(float3(_4279, _4280, _4281), float3(_4279, _4280, _4281)));  // [sem: invLength]
    _4284 = _4279 * _4283;
    _4285 = _4280 * _4283;
    _4286 = _4281 * _4283;
    _4287 = (_4249 == 37);
    if (!_4287) {
      _4291 = select(or(_4211, (_4249 == 54)), 0.0f, _4205);
      if ((_4249 & -5) == 51) {
        _4300 = _4291;
        _4301 = saturate(((_4195 + _4194) + _4196) * 1.2f);  // [sem: expr_sat]
      } else {
        _4300 = _4291;
        _4301 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4300 = 0.0f;
      _4301 = 1.0f;  // [sem: expr_sat]
    }
    _4307 = (0.7f / min(max(max(max(_4194, _4195), _4196), 0.01f), 0.7f)) * _4301;
    _4317 = (((_4307 * _4194) + -0.04f) * _4300) + 0.04f;
    _4318 = (((_4307 * _4195) + -0.04f) * _4300) + 0.04f;
    _4319 = (((_4307 * _4196) + -0.04f) * _4300) + 0.04f;
    _4320 = float(_3825);
    _4321 = _4249 & -2;
    _4322 = (_4321 == 64);
    _4325 = ((((int)(uint)(_4322)) & _3296) == 0);
    if (_4325) {
      _4338 = saturate(exp2((_4320 * _4320) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4328 = _cavityParams.z;
      _4338 = select((_4328 > 0.0f), select(_189, 0.0f, _1104), 1.0f);  // [sem: expr_sat]
    }
    _4339 = select(_3316, 1.0f, _4338);
    if (_4322) {
      _4345 = (_4339 * _4317);
      _4346 = (_4339 * _4318);
      _4347 = (_4339 * _4319);
    } else {
      _4345 = _4317;
      _4346 = _4318;
      _4347 = _4319;
    }
    _4348 = _4204 * _4204;
    _4349 = _4348 * _4348;
    _4351 = ((uint)((int)(_4249) + (int)(-97)) < (uint)2);
    _4353 = select(_4351, 0.5f, (_4204 * 0.60009766f));
    _4354 = _4353 * _4353;
    _4355 = _4354 * _4354;
    _4356 = (_4249 == 108);
    _4359 = (_4249 == 98);
    bool __defer_4344_4372 = false;
    if (!or(_4359, or(_4356, (_4321 == 96)))) {
      if ((uint)((int)(_4249) + (int)(-105)) < (uint)2) {
        _4373 = _188;
        __defer_4344_4372 = true;
      } else {
        if ((uint)_4249 > (uint)11) {
          if (!or(((uint)_4249 < (uint)21), (_4249 == 107))) {
            _4373 = false;
            __defer_4344_4372 = true;
          } else {
            _4376 = false;
            _4377 = true;
          }
        } else {
          if (!(_4249 == 6)) {
            _4373 = false;
            __defer_4344_4372 = true;
          } else {
            _4376 = false;
            _4377 = true;
          }
        }
      }
    } else {
      _4373 = true;
      __defer_4344_4372 = true;
    }
    if (__defer_4344_4372) {
      _4376 = _4373;
      _4377 = (_4249 == 7);
    }
    _4382 = exp2(log2(float(_3834.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4375;
    if (_3878) {
      __branch_chain_4375 = true;
    } else {
      _4385 = _moonDirection.y;
      if (_3877 > _4385) {
        __branch_chain_4375 = true;
      } else {
        __branch_chain_4375 = false;
      }
    }
    if (__branch_chain_4375) {
      _4388 = _sunDirection.x;
      _4389 = _sunDirection.z;
      _4394 = _4388;
      _4395 = _3877;
      _4396 = _4389;
    } else {
      _4391 = _moonDirection.x;
      _4392 = _moonDirection.z;
      _4394 = _4391;
      _4395 = _4385;
      _4396 = _4392;
    }
    _4397 = _4187 * _4191;
    _4398 = _4188 * _4191;
    _4399 = _4189 * _4191;
    _4400 = _4394 - _1081;
    _4401 = _4395 - _1082;
    _4402 = _4396 - _1083;
    _4404 = rsqrt(dot(float3(_4400, _4401, _4402), float3(_4400, _4401, _4402)));  // [sem: invLength]
    _4405 = _4404 * _4400;
    _4406 = _4404 * _4401;
    _4407 = _4404 * _4402;
    _4408 = dot(float3(float(select(_1670, _207, _3873)), float(select(_1670, _208, _3874)), float(select(_1670, _209, _3875))), float3(_4394, _4395, _4396));
    _4409 = dot(float3(_4284, _4285, _4286), float3(_4394, _4395, _4396));
    _4411 = saturate(dot(float3(_4284, _4285, _4286), float3(_1716, _1717, _1718)));  // [sem: expr_sat]
    _4413 = saturate(dot(float3(_4284, _4285, _4286), float3(_4405, _4406, _4407)));  // [sem: expr_sat]
    _4414 = dot(float3(_1716, _1717, _1718), float3(_4405, _4406, _4407));
    _4416 = saturate(dot(float3(_4394, _4395, _4396), float3(_4405, _4406, _4407)));  // [sem: expr_sat]
    _4417 = (_4321 == 66);
    _4418 = (_4249 == 52);
    _4419 = or(_4418, _4417);
    bool __defer_4393_4743 = false;
    if (_4419) {
      _4421 = max(0.05f, _4204);
      _4423 = _bevelParams.y;
      if (_4418) {
        _4427 = _globalLightParams.z;
        _4431 = _globalLightParams.w;
        _4436 = (((asfloat(_4427) * _4204) + _4423) + (asfloat(_4431) * float(_280)));
      } else {
        _4436 = _4423;
      }
      _4450 = _2636 + 1.0f;
      _4454 = (_1596 * 7.0f) + 1.0f;
      _4459 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1076, _1077, _1078), float3(((_1600 * _3319) - (_1599 * _3320)), ((_1598 * _3320) - (_1600 * _3318)), ((_1599 * _3318) - (_1598 * _3319)))) * 2.0f) / _4450) * _4454), (((dot(float3(_1076, _1077, _1078), float3(_1598, _1599, _1600)) * 0.5f) / _4450) * _4454)), 0.0f);
      _4466 = saturate((_4204 * 2.0f) + (_1596 * 0.5f));  // [sem: expr_sat]
      _4467 = _4459.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4468 = _4459.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4469 = _4459.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4480 = dot(float3(_1598, _1599, _1600), float3(_4394, _4395, _4396));
      _4481 = dot(float3(_1598, _1599, _1600), float3(_1716, _1717, _1718));
      _4487 = cos(abs(asin(_4481) - asin(_4480)) * 0.5f);
      _4491 = _4394 - (_4480 * _1598);
      _4492 = _4395 - (_4480 * _1599);
      _4493 = _4396 - (_4480 * _1600);
      _4497 = _1716 - (_4481 * _1598);
      _4498 = _1717 - (_4481 * _1599);
      _4499 = _1718 - (_4481 * _1600);
      _4506 = rsqrt((dot(float3(_4497, _4498, _4499), float3(_4497, _4498, _4499)) * dot(float3(_4491, _4492, _4493), float3(_4491, _4492, _4493))) + 0.0001f) * dot(float3(_4491, _4492, _4493), float3(_4497, _4498, _4499));
      _4510 = sqrt(saturate((_4506 * 0.5f) + 0.5f));
      _4515 = _debugNormal.x;
      _4517 = _debugNormal.y;
      _4519 = _4421 * _4421;
      _4521 = _globalLightParams.y;
      _4526 = _variableRateShadingParams.z;
      _4528 = saturate(_4526 * _4519);  // [sem: expr_sat]
      _4529 = _variableRateShadingParams.w;
      _4531 = saturate(_4529 * _4519);  // [sem: expr_sat]
      _4532 = _4421 * 0.4f;
      _4533 = log2(_4194);
      _4534 = log2(_4195);
      _4535 = log2(_4196);
      _4539 = _4481 + _4480;
      _4540 = _4539 - (_4515 * _4436);
      _4541 = _4510 * 1.4142135f;
      _4542 = saturate(asfloat(_4521) * _4519) * _4541;
      _4544 = (_4540 * _4540) * -0.5f;
      _4550 = exp2((_4544 / (_4542 * _4542)) * 1.442695f) / (_4542 * 2.5066283f);
      _4556 = 1.0f - sqrt(saturate((dot(float3(_1716, _1717, _1718), float3(_4394, _4395, _4396)) * 0.5f) + 0.5f));
      _4557 = _4556 * _4556;
      _4563 = (_4510 * 0.25f) * (((_4557 * _4557) * (_4556 * 0.9534794f)) + 0.046520565f);
      if (_4249 == 66) {
        _4566 = (_4532 * _4532) * _4541;
        _4578 = (((exp2((_4544 / (_4566 * _4566)) * 1.442695f) / (_4566 * 2.5066283f)) + _4550) * _4563);
      } else {
        _4578 = (_4563 * _4550);
      }
      _4582 = _4539 - _4436;
      _4591 = 1.0f / ((1.19f / _4487) + (_4487 * 0.36f));
      _4596 = ((_4591 * (0.6f - (_4506 * 0.8f))) + 1.0f) * _4510;
      _4602 = 1.0f - (sqrt(saturate(1.0f - (_4596 * _4596))) * _4487);
      _4603 = _4602 * _4602;
      _4607 = 0.9534794f - ((_4603 * _4603) * (_4602 * 0.9534794f));
      _4608 = _4591 * _4596;
      _4613 = (sqrt(1.0f - (_4608 * _4608)) * 0.5f) / _4487;
      _4625 = ((_4607 * _4607) * (exp2((((_4582 * _4582) * -0.5f) / (_4528 * _4528)) * 1.442695f) / (_4528 * 2.5066283f))) * exp2(-5.741926f - (_4506 * 5.265837f));
      _4629 = _4539 - (_4517 * _4436);
      _4639 = 1.0f - (_4487 * 0.5f);
      _4640 = _4639 * _4639;
      _4644 = (_4640 * _4640) * (0.9534794f - (_4487 * 0.4767397f));
      _4646 = 0.9534794f - _4644;
      _4647 = 0.8f / _4487;
      _4663 = (((_4646 * _4646) * (_4644 + 0.046520565f)) * (exp2((((_4629 * _4629) * -0.5f) / (_4531 * _4531)) * 1.442695f) / (_4531 * 2.5066283f))) * exp2((_4506 * 24.525816f) + -24.208424f);
      _4670 = saturate(_4409);  // [sem: _4409_sat]
      _4680 = -0.0f - _4670;
      _4691 = saturate((_4409 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4696 = max(0.001f, dot(float3(_4194, _4195, _4196), float3(0.3f, 0.59f, 0.11f)));
      _4715 = ((((1.0f - abs(_4409)) - _4691) * 0.33f) + _4691) * 0.07957747f;
      _4717 = (exp2(log2(_4194 / _4696) * (1.0f - _3839)) * _4715) * sqrt(_4194);
      _4719 = (exp2(log2(_4195 / _4696) * (1.0f - _3840)) * _4715) * sqrt(_4195);
      _4721 = (exp2(log2(_4196 / _4696) * (1.0f - _3841)) * _4715) * sqrt(_4196);
      _4728 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4663 * exp2(log2(exp2(_4533)) * _4647)) + (_4625 * exp2(_4613 * _4533))) * _4680)))));
      _4729 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4663 * exp2(log2(exp2(_4534)) * _4647)) + (_4625 * exp2(_4613 * _4534))) * _4680)))));
      _4730 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4663 * exp2(log2(exp2(_4535)) * _4647)) + (_4625 * exp2(_4613 * _4535))) * _4680)))));
      _4740 = -0.0f - min(0.0f, ((_3839 * 0.31830987f) * min(0.0f, (-0.0f - ((_4578 * (lerp(_4467, 1.0f, _4466))) * _4670)))));
      _4741 = -0.0f - min(0.0f, ((_3840 * 0.31830987f) * min(0.0f, (-0.0f - ((_4578 * (lerp(_4468, 1.0f, _4466))) * _4670)))));
      _4742 = -0.0f - min(0.0f, ((_3841 * 0.31830987f) * min(0.0f, (-0.0f - ((_4578 * (lerp(_4469, 1.0f, _4466))) * _4670)))));
      if (!_4417) {
        _4744 = _4728;
        _4745 = _4729;
        _4746 = _4730;
        _4747 = _4740;
        _4748 = _4741;
        _4749 = _4742;
        _4750 = _4717;
        _4751 = _4719;
        _4752 = _4721;
        __defer_4393_4743 = true;
      } else {
        _5208 = _4414;
        _5209 = _4413;
        _5210 = _4728;
        _5211 = _4729;
        _5212 = _4730;
        _5213 = _4740;
        _5214 = _4741;
        _5215 = _4742;
        _5216 = _4717;
        _5217 = _4719;
        _5218 = _4721;
      }
    } else {
      _4744 = 0.0f;
      _4745 = 0.0f;
      _4746 = 0.0f;
      _4747 = 0.0f;
      _4748 = 0.0f;
      _4749 = 0.0f;
      _4750 = 0.0f;
      _4751 = 0.0f;
      _4752 = 0.0f;
      __defer_4393_4743 = true;
    }
    if (__defer_4393_4743) {
      if (!_4418) {
        _4754 = (_4249 == 33);
        _4755 = (_4249 == 53);
        _4756 = or(_4754, _4755);
        bool __defer_4753_4923 = false;
        if (_4756) {
          _4763 = _effectiveMetallicForVelvet;
          _4771 = (saturate(_4408) * 0.31830987f) * (((saturate(1.0f - _4763) + -1.0f) * _4253) + 1.0f);
          _4777 = max(dot(float3(_4194, _4195, _4196), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4778 = sqrt(_4194);
          _4779 = sqrt(_4195);
          _4780 = sqrt(_4196);
          _4781 = _4778 - _4777;
          _4782 = _4779 - _4777;
          _4783 = _4780 - _4777;
          _4790 = saturate(1.0f - (pow(_4411, 4.0f)));  // [sem: expr_sat]
          _4803 = (((_4782 * _4250) + _4777) + ((_4782 * (_4253 - _4250)) * _4790)) * _4251;
          _4806 = saturate(1.0f - saturate(_4414));  // [sem: expr_sat]
          _4807 = _4806 * _4806;
          _4809 = (_4807 * _4807) * _4806;
          _4812 = _4809 * saturate(_4803 * 50.0f);
          _4813 = 1.0f - _4809;
          _4814 = _4813 * _4251;
          _4818 = (_4814 * (((_4781 * _4250) + _4777) + (_4790 * (_4781 * (_4253 - _4250))))) + _4812;
          _4819 = (_4813 * _4803) + _4812;
          _4820 = (_4814 * (((_4783 * _4250) + _4777) + ((_4783 * (_4253 - _4250)) * _4790))) + _4812;
          _4821 = min(_4413, 0.9999f);
          _4822 = _4821 * _4821;
          _4823 = 1.0f - _4822;
          _4835 = (((exp2(((-0.0f - _4822) / (_4823 * _4349)) * 1.442695f) * 4.0f) / (_4823 * _4823)) + 1.0f) / ((_4349 * 12.566371f) + 3.1415927f);
          _4839 = ((_4411 + _4409) - (_4411 * _4409)) * 4.0f;
          _4843 = (_4818 * _4835) / _4839;
          _4844 = (_4819 * _4835) / _4839;
          _4845 = (_4820 * _4835) / _4839;
          _4846 = 1.0f - _4348;
          _4858 = (((_4413 * _4349) - _4413) * _4413) + 1.0f;
          _4862 = (_4349 / ((_4858 * _4858) * 3.1415927f)) * (0.5f / ((((_4411 * _4846) + _4348) * _4408) + (_4411 * ((_4408 * _4846) + _4348))));
          _4878 = saturate(_4409);  // [sem: _4409_sat]
          _4883 = (_4252 * 1.5f) + 2.5f;
          _4884 = _4883 * _4883;
          _4894 = (max(0.0f, (0.3f - _4408)) * 0.25f) * ((exp2(_4884 * -0.48089835f) * 3.0f) + exp2(_4884 * -1.442695f));
          _4919 = (((1.0f - _4253) * 0.4774648f) * saturate(_4252)) * saturate((pow(_4413, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4408))) * 3.0f));
          _4924 = (_4919 * _4778);
          _4925 = (_4919 * _4779);
          _4926 = (_4919 * _4780);
          _4927 = ((((max((_4862 * _4818), 0.0f) - _4843) * _4250) + _4843) * _4878);
          _4928 = ((((max((_4862 * _4819), 0.0f) - _4844) * _4250) + _4844) * _4878);
          _4929 = ((((max((_4862 * _4820), 0.0f) - _4845) * _4250) + _4845) * _4878);
          _4930 = (((_4778 * _3839) * _4894) + _4771);
          _4931 = (((_4779 * _3840) * _4894) + _4771);
          _4932 = (((_4780 * _3841) * _4894) + _4771);
          __defer_4753_4923 = true;
        } else {
          if (or((_4408 > 0.0f), (_4409 > 0.0f))) {
            _4924 = 0.0f;
            _4925 = 0.0f;
            _4926 = 0.0f;
            _4927 = 0.0f;
            _4928 = 0.0f;
            _4929 = 0.0f;
            _4930 = 0.0f;
            _4931 = 0.0f;
            _4932 = 0.0f;
            __defer_4753_4923 = true;
          } else {
            _5208 = _4414;
            _5209 = _4413;
            _5210 = _4744;
            _5211 = _4745;
            _5212 = _4746;
            _5213 = _4747;
            _5214 = _4748;
            _5215 = _4749;
            _5216 = _4750;
            _5217 = _4751;
            _5218 = _4752;
          }
        }
        if (__defer_4753_4923) {
          if (!_4754) {
            bool __defer_4933_5095 = false;
            if (_4755) {
              _5096 = _4747;
              _5097 = _4748;
              _5098 = _4749;
              _5099 = _4750;
              _5100 = _4751;
              _5101 = _4752;
              __defer_4933_5095 = true;
            } else {
              _4935 = saturate(_4408);  // [sem: _4408_sat]
              _4936 = 1.0f - _4349;
              _4937 = 1.0f - _4416;
              _4938 = _4937 * _4937;
              _4941 = ((_4938 * _4938) * _4937) + _4416;
              _4942 = 1.0f - _4935;
              _4943 = _4942 * _4942;
              _4948 = 1.0f - _4411;
              _4949 = _4948 * _4948;
              _4976 = (_4935 * 0.31830987f) * ((((_4416 * ((((_4936 * 34.5f) + -59.0f) * _4936) + 24.5f)) * exp2(-0.0f - (max(((_4936 * 73.2f) + -21.2f), 8.9f) * sqrt(_4413)))) + _4941) + ((((1.0f - ((_4943 * _4943) * (_4942 * 0.75f))) * (1.0f - ((_4949 * _4949) * (_4948 * 0.75f)))) - _4941) * saturate((_4936 * 2.2f) + -0.5f)));
              _4979 = saturate(1.0f - saturate(_4414));  // [sem: expr_sat]
              _4980 = _4979 * _4979;
              _4982 = (_4980 * _4980) * _4979;
              _4985 = _4982 * saturate(_4346 * 50.0f);
              _4986 = 1.0f - _4982;
              _4990 = (_4986 * _4345) + _4985;
              _4991 = (_4986 * _4346) + _4985;
              _4992 = (_4986 * _4347) + _4985;
              if (!(_4249 == 29)) {
                _4994 = saturate(_4409);  // [sem: _4409_sat]
                _4995 = 1.0f - _4348;
                _5007 = (((_4413 * _4349) - _4413) * _4413) + 1.0f;
                _5011 = (_4349 / ((_5007 * _5007) * 3.1415927f)) * (0.5f / ((((_4411 * _4995) + _4348) * _4409) + (_4411 * ((_4409 * _4995) + _4348))));
                _5022 = (max((_5011 * _4990), 0.0f) * _4994);
                _5023 = (max((_5011 * _4991), 0.0f) * _4994);
                _5024 = (max((_5011 * _4992), 0.0f) * _4994);
              } else {
                _5022 = 0.0f;
                _5023 = 0.0f;
                _5024 = 0.0f;
              }
              bool __defer_5021_5067 = false;
              bool __defer_5021_5062 = false;
              if (_4322) {
                if (_4249 == 65) {
                  _5068 = _5022;
                  _5069 = _5023;
                  _5070 = _5024;
                  __defer_5021_5067 = true;
                } else {
                  _5032 = 1.0f - _4354;
                  _5044 = (((_4413 * _4355) - _4413) * _4413) + 1.0f;
                  _5048 = (_4355 / ((_5044 * _5044) * 3.1415927f)) * (0.5f / ((((_4411 * _5032) + _4354) * _4409) + (_4411 * ((_4409 * _5032) + _4354))));
                  _5055 = saturate(_4409) * 0.39990234f;
                  _5063 = ((max((_5048 * _4990), 0.0f) * _5055) + (_5022 * 0.60009766f));
                  _5064 = ((max((_5048 * _4991), 0.0f) * _5055) + (_5023 * 0.60009766f));
                  _5065 = ((max((_5048 * _4992), 0.0f) * _5055) + (_5024 * 0.60009766f));
                  __defer_5021_5062 = true;
                }
              } else {
                _5063 = _5022;
                _5064 = _5023;
                _5065 = _5024;
                __defer_5021_5062 = true;
              }
              if (__defer_5021_5062) {
                if (_4249 == 65) {
                  _5068 = _5063;
                  _5069 = _5064;
                  _5070 = _5065;
                  __defer_5021_5067 = true;
                } else {
                  _5096 = _5063;
                  _5097 = _5064;
                  _5098 = _5065;
                  _5099 = _4976;
                  _5100 = _4976;
                  _5101 = _4976;
                  __defer_4933_5095 = true;
                }
              }
              if (__defer_5021_5067) {
                _5072 = _exposure2.x;
                _5073 = max(1e-06f, _5072);
                _5082 = ((_4935 * 50.265484f) * (pow(_4411, 16.0f))) / (((_5073 * _5073) * 1e+06f) + 1.0f);
                _5169 = ((((_5082 * _4194) - _4976) * _4248) + _4976);
                _5170 = ((((_5082 * _4195) - _4976) * _4248) + _4976);
                _5171 = ((((_5082 * _4196) - _4976) * _4248) + _4976);
                _5172 = _4414;
                _5173 = _4413;
                _5174 = _5068;
                _5175 = _5069;
                _5176 = _5070;
              }
            }
            if (__defer_4933_5095) {
              if (or(_4287, (_4249 == 54))) {
                _5106 = dot(float3(_1716, _1717, _1718), float3(_4284, _4285, _4286)) * 2.0f;
                _5110 = _1716 - (_5106 * _4284);
                _5111 = _1717 - (_5106 * _4285);
                _5112 = _1718 - (_5106 * _4286);
                _5113 = _4394 - _5110;
                _5114 = _4395 - _5111;
                _5115 = _4396 - _5112;
                _5117 = rsqrt(dot(float3(_5113, _5114, _5115), float3(_5113, _5114, _5115)));  // [sem: invLength]
                _5118 = _5113 * _5117;
                _5119 = _5114 * _5117;
                _5120 = _5115 * _5117;
                _5121 = -0.0f - _5110;
                _5122 = -0.0f - _5111;
                _5123 = -0.0f - _5112;
                _5125 = saturate(dot(float3(_4284, _4285, _4286), float3(_5121, _5122, _5123)));  // [sem: expr_sat]
                _5127 = saturate(dot(float3(_4284, _4285, _4286), float3(_5118, _5119, _5120)));  // [sem: expr_sat]
                _5129 = saturate(_4409);  // [sem: _4409_sat]
                _5140 = 1.0f - ((_5127 * _5127) * 0.9f);
                _5143 = (0.03183099f / (_5140 * _5140)) * (0.5f / ((((_5125 * 0.9f) + 0.1f) * _4409) + (_5125 * ((_4409 * 0.9f) + 0.1f))));
                _5169 = _5099;
                _5170 = _5100;
                _5171 = _5101;
                _5172 = dot(float3(_5121, _5122, _5123), float3(_5118, _5119, _5120));
                _5173 = _5127;
                _5174 = (((float(half(max((_5143 * _4194), 0.0f) * _5129)) - _5096) * 0.875f) + _5096);
                _5175 = (((float(half(max((_5143 * _4195), 0.0f) * _5129)) - _5097) * 0.875f) + _5097);
                _5176 = (((float(half(max((_5143 * _4196), 0.0f) * _5129)) - _5098) * 0.875f) + _5098);
              } else {
                _5169 = _5099;
                _5170 = _5100;
                _5171 = _5101;
                _5172 = _4414;
                _5173 = _4413;
                _5174 = _5096;
                _5175 = _5097;
                _5176 = _5098;
              }
            }
          } else {
            _5169 = _4750;
            _5170 = _4751;
            _5171 = _4752;
            _5172 = _4414;
            _5173 = _4413;
            _5174 = _4747;
            _5175 = _4748;
            _5176 = _4749;
          }
          _5198 = select(_4756, _4927, _5174) * _3839;
          _5199 = select(_4756, _4928, _5175) * _3840;
          _5200 = select(_4756, _4929, _5176) * _3841;
          _5208 = _5172;
          _5209 = _5173;
          _5210 = select(_4756, 0.0f, _4744);
          _5211 = select(_4756, 0.0f, _4745);
          _5212 = select(_4756, 0.0f, _4746);
          _5213 = select(_4756, (_5198 + _4924), _5198);
          _5214 = select(_4756, (_5199 + _4925), _5199);
          _5215 = select(_4756, (_5200 + _4926), _5200);
          _5216 = (select(_4756, _4930, (-0.0f - min(-0.0f, (-0.0f - _5169)))) * _3839);
          _5217 = (select(_4756, _4931, (-0.0f - min(-0.0f, (-0.0f - _5170)))) * _3840);
          _5218 = (select(_4756, _4932, (-0.0f - min(-0.0f, (-0.0f - _5171)))) * _3841);
        }
      } else {
        _5208 = _4414;
        _5209 = _4413;
        _5210 = _4744;
        _5211 = _4745;
        _5212 = _4746;
        _5213 = _4747;
        _5214 = _4748;
        _5215 = _4749;
        _5216 = _4750;
        _5217 = _4751;
        _5218 = _4752;
      }
    }
    if (_4377) {
      _5222 = max(0.0f, (0.3f - _4408)) * 0.23190688f;
      _5230 = ((_5222 * _3839) + _5216);
      _5231 = ((_5222 * _3840) + _5217);
      _5232 = ((_5222 * _3841) + _5218);
    } else {
      _5230 = _5216;
      _5231 = _5217;
      _5232 = _5218;
    }
    if (_4256) {
      _5236 = max(0.0f, (0.3f - _4408)) * 0.23190688f;
      _5244 = ((_5236 * _3839) + _5230);
      _5245 = ((_5236 * _3840) + _5231);
      _5246 = ((_5236 * _3841) + _5232);
    } else {
      _5244 = _5230;
      _5245 = _5231;
      _5246 = _5232;
    }
    _5248 = 1.0f - (_5208 * 0.85f);
    bool __defer_5243_5610 = false;
    bool __defer_5243_5597 = false;
    bool __defer_5243_5583 = false;
    if (_4322) {
      _5252 = max(4.0f, _4382);
      _5253 = _5252 * _5252;
      _5255 = exp2(_5253 * -225.4211f);
      _5260 = exp2(_5253 * -29.807749f);
      _5268 = exp2(_5253 * -7.7149463f);
      _5274 = exp2(_5253 * -2.5444357f);
      _5276 = _5274 * 0.007f;
      _5281 = exp2(_5253 * -0.72497237f);
      _5296 = saturate(dot(float3(_4394, _4395, _4396), float3((-0.0f - _3318), (-0.0f - _3319), (-0.0f - _3320))) + 0.3f) * 0.31830987f;
      _5584 = ((_5296 * ((((((_5260 * 0.1f) + (_5255 * 0.233f)) + (_5268 * 0.118f)) + (_5274 * 0.113f)) + (_5281 * 0.358f)) + (exp2(_5253 * -0.19469568f) * 0.078f))) + _5244);
      _5585 = ((_5296 * (((((_5260 * 0.336f) + (_5255 * 0.455f)) + (_5268 * 0.198f)) + _5276) + (_5281 * 0.004f))) + _5245);
      _5586 = ((_5296 * (((_5260 * 0.344f) + (_5255 * 0.649f)) + _5276)) + _5246);
      __defer_5243_5583 = true;
    } else {
      bool __defer_5303_5564 = false;
      if (_4419) {
        _5306 = dot(float3(_4194, _4195, _4196), float3(0.212671f, 0.71516f, 0.072169f)) * _4193;
        _5309 = _5306 + (_1647 - (_5306 * _1647));
        _5316 = (pow(_3839, 1.2f));
        _5317 = (pow(_3840, 1.2f));
        _5318 = (pow(_3841, 1.2f));
        _5324 = saturate(abs(dot(float3(_4394, _4395, _4396), float3(_1598, _1599, _1600))));  // [sem: expr_sat]
        _5333 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5324, _4204, saturate(sqrt(sqrt(_4194)))), 0.0f);
        _5336 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5324, _4204, saturate(sqrt(sqrt(_4195)))), 0.0f);
        _5339 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5324, _4204, saturate(sqrt(sqrt(_4196)))), 0.0f);
        _5348 = min(0.99f, _5333.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5349 = min(0.99f, _5336.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5350 = min(0.99f, _5339.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5351 = min(0.99f, _5333.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5352 = min(0.99f, _5336.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5353 = min(0.99f, _5339.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5354 = _5348 * _5348;
        _5355 = _5349 * _5349;
        _5356 = _5350 * _5350;
        _5357 = _5351 * _5351;
        _5358 = _5352 * _5352;
        _5359 = _5353 * _5353;
        _5360 = _5357 * _5351;
        _5361 = _5358 * _5352;
        _5362 = _5359 * _5353;
        _5363 = 1.0f - _5354;
        _5364 = 1.0f - _5355;
        _5365 = 1.0f - _5356;
        _5375 = _5363 * _5363;
        _5376 = _5364 * _5364;
        _5377 = _5365 * _5365;
        _5378 = _5375 * _5363;
        _5379 = _5376 * _5364;
        _5380 = _5377 * _5365;
        _5388 = min(max(_4204, 0.18f), 0.6f);
        _5389 = _5388 * _5388;
        _5390 = _5389 * 0.25f;
        _5391 = _5389 * 4.0f;
        _5393 = (_5349 + _5348) + _5350;
        _5394 = _5348 / _5393;
        _5395 = _5349 / _5393;
        _5396 = _5350 / _5393;
        _5397 = dot(float3(_5389, _5390, _5391), float3(_5394, _5395, _5396));
        _5398 = _5397 * _5397;
        _5402 = (asin(min(max(dot(float3(_1598, _1599, _1600), float3(_1716, _1717, _1718)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1598, _1599, _1600), float3(_4394, _4395, _4396)), -1.0f), 1.0f))) * 0.5f;
        _5403 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5394, _5395, _5396));
        _5413 = _5403 * _5403;
        _5436 = (_5352 + _5351) + _5353;
        _5440 = dot(float3(_5389, _5390, _5391), float3((_5351 / _5436), (_5352 / _5436), (_5353 / _5436)));
        _5444 = sqrt((_5440 * _5440) + (_5398 * 2.0f));
        _5462 = (_5440 * 3.0f) + (_5397 * 2.0f);
        _5469 = (((_5360 + _5351) * ((_5354 * 0.7f) + 1.0f)) * _5444) / ((_5462 * _5360) + _5351);
        _5470 = (((_5361 + _5352) * ((_5355 * 0.7f) + 1.0f)) * _5444) / ((_5462 * _5361) + _5352);
        _5471 = (((_5362 + _5353) * ((_5356 * 0.7f) + 1.0f)) * _5444) / ((_5462 * _5362) + _5353);
        _5475 = _5402 - (((_5413 * (((_5354 * 4.0f) * _5357) + (_5375 * 2.0f))) * (1.0f - ((_5357 * 2.0f) / _5375))) / _5378);
        _5482 = _5402 - (((_5413 * (((_5355 * 4.0f) * _5358) + (_5376 * 2.0f))) * (1.0f - ((_5358 * 2.0f) / _5376))) / _5379);
        _5489 = _5402 - (((_5413 * (((_5356 * 4.0f) * _5359) + (_5377 * 2.0f))) * (1.0f - ((_5359 * 2.0f) / _5377))) / _5380);
        _5497 = (1.0f - _1596) * 2.1f;
        _5518 = (_1596 * 0.31830987f) * saturate(_4408);
        _5565 = _5316;
        _5566 = _5317;
        _5567 = _5318;
        _5568 = (((_5309 * _4397) * _5316) * ((((((_5360 * _5354) / _5378) + ((_5351 * _5354) / _5363)) * _5497) * exp2((((_5475 * _5475) * -0.5f) / ((_5469 * _5469) + _5398)) * 1.442695f)) + _5210));
        _5569 = (((_5309 * _4398) * _5317) * ((((((_5361 * _5355) / _5379) + ((_5352 * _5355) / _5364)) * _5497) * exp2((((_5482 * _5482) * -0.5f) / ((_5470 * _5470) + _5398)) * 1.442695f)) + _5211));
        _5570 = (((_5309 * _4399) * _5318) * ((((((_5362 * _5356) / _5380) + ((_5353 * _5356) / _5365)) * _5497) * exp2((((_5489 * _5489) * -0.5f) / ((_5471 * _5471) + _5398)) * 1.442695f)) + _5212));
        _5571 = (_5518 * _5316);
        _5572 = (_5518 * _5317);
        _5573 = (_5518 * _5318);
        __defer_5303_5564 = true;
      } else {
        if (_4376) {
          if (_4249 == 97) {
            _5611 = ((_5213 * _4397) * _3839);
            _5612 = ((_5214 * _4398) * _3840);
            _5613 = ((_5215 * _4399) * _3841);
            _5614 = (_5244 * _4397);
            _5615 = (_5245 * _4398);
            _5616 = (_5246 * _4399);
            _5617 = _5210;
            _5618 = _5211;
            _5619 = _5212;
            _5620 = _3839;
            _5621 = _3840;
            _5622 = _3841;
            __defer_5243_5610 = true;
          } else {
            if ((uint)((int)(_4249) + (int)(-105)) < (uint)2) {
              _5565 = _3839;
              _5566 = _3840;
              _5567 = _3841;
              _5568 = _5210;
              _5569 = _5211;
              _5570 = _5212;
              _5571 = _5244;
              _5572 = _5245;
              _5573 = _5246;
              __defer_5303_5564 = true;
            } else {
              if (!(_4382 >= 999.9f)) {
                _5549 = ((max(0.002f, _4382) * 0.4f) / ((_4248 * 100.0f) + 0.1f));
              } else {
                _5549 = 1000.0f;
              }
              _5550 = _5549 * _5549;
              _5560 = (((_4248 * 0.25f) * (0.022082746f / (_5248 * _5248))) * max(0.0f, (0.3f - _4408))) * ((exp2(_5550 * -0.48089835f) * 3.0f) + exp2(_5550 * -1.442695f));
              _5584 = (_5560 + _5244);
              _5585 = (_5560 + _5245);
              _5586 = (_5560 + _5246);
              __defer_5243_5583 = true;
            }
          }
        } else {
          _5584 = _5244;
          _5585 = _5245;
          _5586 = _5246;
          __defer_5243_5583 = true;
        }
      }
      if (__defer_5303_5564) {
        _5598 = ((_5213 * _4397) * _5565);
        _5599 = ((_5214 * _4398) * _5566);
        _5600 = ((_5215 * _4399) * _5567);
        _5601 = (_5571 * _4397);
        _5602 = (_5572 * _4398);
        _5603 = (_5573 * _4399);
        _5604 = _5568;
        _5605 = _5569;
        _5606 = _5570;
        _5607 = _5565;
        _5608 = _5566;
        _5609 = _5567;
        __defer_5243_5597 = true;
      }
    }
    if (__defer_5243_5583) {
      _5587 = _5584 * _4397;
      _5588 = _5585 * _4398;
      _5589 = _5586 * _4399;
      _5591 = (_5213 * _4397) * _3839;
      _5593 = (_5214 * _4398) * _3840;
      _5595 = (_5215 * _4399) * _3841;
      bool __branch_chain_5583;
      if (_4249 == 97) {
        _5611 = _5591;
        _5612 = _5593;
        _5613 = _5595;
        _5614 = _5587;
        _5615 = _5588;
        _5616 = _5589;
        _5617 = _5210;
        _5618 = _5211;
        _5619 = _5212;
        _5620 = _3839;
        _5621 = _3840;
        _5622 = _3841;
        __branch_chain_5583 = true;
      } else {
        _5598 = _5591;
        _5599 = _5593;
        _5600 = _5595;
        _5601 = _5587;
        _5602 = _5588;
        _5603 = _5589;
        _5604 = _5210;
        _5605 = _5211;
        _5606 = _5212;
        _5607 = _3839;
        _5608 = _3840;
        _5609 = _3841;
        if (_4359) {
          _5611 = _5598;
          _5612 = _5599;
          _5613 = _5600;
          _5614 = _5601;
          _5615 = _5602;
          _5616 = _5603;
          _5617 = _5604;
          _5618 = _5605;
          _5619 = _5606;
          _5620 = _5607;
          _5621 = _5608;
          _5622 = _5609;
          __branch_chain_5583 = true;
        } else {
          _5752 = _5601;
          _5753 = _5602;
          _5754 = _5603;
          _5755 = _5604;
          _5756 = _5605;
          _5757 = _5606;
          _5758 = _5598;
          _5759 = _5599;
          _5760 = _5600;
          __branch_chain_5583 = false;
        }
      }
      if (__branch_chain_5583) {
        __defer_5243_5610 = true;
      }
    }
    if (__defer_5243_5597) {
      if (_4359) {
        _5611 = _5598;
        _5612 = _5599;
        _5613 = _5600;
        _5614 = _5601;
        _5615 = _5602;
        _5616 = _5603;
        _5617 = _5604;
        _5618 = _5605;
        _5619 = _5606;
        _5620 = _5607;
        _5621 = _5608;
        _5622 = _5609;
        __defer_5243_5610 = true;
      } else {
        _5752 = _5601;
        _5753 = _5602;
        _5754 = _5603;
        _5755 = _5604;
        _5756 = _5605;
        _5757 = _5606;
        _5758 = _5598;
        _5759 = _5599;
        _5760 = _5600;
      }
    }
    if (__defer_5243_5610) {
      if (and((_124 < 1000.0f), (_3826 == 0.0h))) {
        if (!(abs(_3319) > 0.99f)) {
          _5630 = -0.0f - _3320;
          _5632 = rsqrt(dot(float3(_5630, 0.0f, _3318), float3(_5630, 0.0f, _3318)));  // [sem: invLength]
          _5636 = (_5632 * _5630);
          _5637 = (_5632 * _3318);
        } else {
          _5636 = 1.0f;
          _5637 = 0.0f;
        }
        _5639 = -0.0f - (_3319 * _5637);
        _5642 = (_5637 * _3318) - (_5636 * _3320);
        _5643 = _5636 * _3319;
        _5645 = rsqrt(dot(float3(_5639, _5642, _5643), float3(_5639, _5642, _5643)));  // [sem: invLength]
        _5653 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5636, 0.0f, _5637), float3(_3981, _3982, _3984)), dot(float3((_5645 * _5639), (_5642 * _5645), (_5645 * _5643)), float3(_3981, _3982, _3984))), 0.0f);
        _5657 = _5653.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5658 = _5653.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5659 = _5653.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5661 = rsqrt(dot(float3(_5657, _5658, _5659), float3(_5657, _5658, _5659)));  // [sem: invLength]
        _5665 = (_5657 * _5661) + _4284;
        _5666 = (_5658 * _5661) + _4285;
        _5667 = (_5659 * _5661) + _4286;
        _5669 = rsqrt(dot(float3(_5665, _5666, _5667), float3(_5665, _5666, _5667)));  // [sem: invLength]
        _5670 = _5665 * _5669;
        _5671 = _5666 * _5669;
        _5672 = _5667 * _5669;
        _5684 = abs(((_105 * 2.0f) * _4265) + -1.0f);
        _5685 = abs(1.0f - ((_106 * 2.0f) * _4266));
        _5688 = saturate(_5684 * _5684);  // [sem: expr_sat]
        _5689 = saturate(_5685 * _5685);  // [sem: expr_sat]
        _5703 = dot(float3((-0.0f - _5670), (-0.0f - _5671), (-0.0f - _5672)), float3(_4394, _4395, _4396));
        _5705 = saturate(dot(float3(_5670, _5671, _5672), float3(_1716, _1717, _1718)));  // [sem: expr_sat]
        _5707 = saturate(1.0f - _5208);  // [sem: expr_sat]
        _5708 = _5707 * _5707;
        _5710 = (_5708 * _5708) * _5707;
        _5726 = 1.0f - ((_5209 * _5209) * 0.9999f);
        _5733 = (max((((3.1830987e-05f / (_5726 * _5726)) * (0.5f / ((((_5705 * 0.9999f) + 0.0001f) * _5703) + (_5705 * ((_5703 * 0.9999f) + 0.0001f))))) * (lerp(_5710, 1.0f, 0.08f))), 0.0f) * saturate(_5703)) + (exp2(log2(saturate(dot(float3(_1716, _1717, _1718), float3(_5670, _5671, _5672)))) * 1024.0f) * 50.0f);
        _5738 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5689 * _5689) * (3.0f - (_5689 * 2.0f)))) * (1.0f - ((_5688 * _5688) * (3.0f - (_5688 * 2.0f)))));
        _5752 = _5614;
        _5753 = _5615;
        _5754 = _5616;
        _5755 = _5617;
        _5756 = _5618;
        _5757 = _5619;
        _5758 = ((((_5738 * _4397) * _5620) * _5733) + _5611);
        _5759 = ((((_5738 * _4398) * _5621) * _5733) + _5612);
        _5760 = ((((_5738 * _4399) * _5622) * _5733) + _5613);
      } else {
        _5752 = _5614;
        _5753 = _5615;
        _5754 = _5616;
        _5755 = _5617;
        _5756 = _5618;
        _5757 = _5619;
        _5758 = _5611;
        _5759 = _5612;
        _5760 = _5613;
      }
    }
    _5767 = _5752 + _3827;
    _5768 = _5753 + _3828;
    _5769 = _5754 + _3829;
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
          float3(_1716, _1717, _1718),
          float3(_4394, _4395, _4396),
          float3(float(select(_1670, _207, _3873)), float(select(_1670, _208, _3874)), float(select(_1670, _209, _3875))),
          _4408,
          float3(_3839, _3840, _3841),
          float3(_4397, _4398, _4399));
      _5767 += _rndx_ft.x;
      _5768 += _rndx_ft.y;
      _5769 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5771 = _frameNumber.x;
    _5772 = (uint)((uint)(_5771)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5772)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5772)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5767)), (half)(half(_5768)), (half)(half(_5769)), 1.0f);
    }
    _5787 = ((uint)(_4249 & 24) > (uint)23);
    if (_4325) {
      _5804 = saturate(exp2((_4320 * _4320) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5794 = _cavityParams.z;
      _5804 = select((_5794 > 0.0f), select(_189, 0.0f, _1710), 1.0f);  // [sem: expr_sat]
    }
    _5806 = _cavityParams.x;
    _5826 = _lightingParams.x;
    _5828 = _sunDirection.y;
    bool __branch_chain_5803;
    if (_5828 > 0.0f) {
      __branch_chain_5803 = true;
    } else {
      _5832 = _moonDirection.y;
      if (_5828 > _5832) {
        __branch_chain_5803 = true;
      } else {
        __branch_chain_5803 = false;
      }
    }
    if (__branch_chain_5803) {
      _5835 = _sunDirection.x;
      _5836 = _sunDirection.z;
      _5841 = _5835;
      _5842 = _5828;
      _5843 = _5836;
    } else {
      _5838 = _moonDirection.x;
      _5839 = _moonDirection.z;
      _5841 = _5838;
      _5842 = _5832;
      _5843 = _5839;
    }
    if (and((_1104 > 0.0f), (_4249 == 55))) {
      _5849 = saturate(dot(float3(_4232, _4233, _4234), float3(_1716, _1717, _1718)));  // [sem: expr_sat]
      _5852 = 1.0f - saturate(dot(float3(_3318, _3319, _3320), float3(_1716, _1717, _1718)));
      _5853 = _5852 * _5852;
      _5857 = (1.0f - ((_5853 * _5853) * _5852)) * 0.96f;
      _5864 = sqrt(((_5849 * _5849) * 0.354308f) + 0.645692f) * ((_1105 * 0.9071999f) + 0.898f);
      _5865 = _5864 * 2.2256844f;
      _5866 = _5864 * 1.9968051f;
      _5867 = _5864 * 1.805706f;
      _5868 = _5864 * 1.6498927f;
      _5885 = 8.570963f / _5864;
      _5886 = _5885 * 0.4493f;
      _5887 = _5885 * 0.5008f;
      _5888 = _5885 * 0.5538f;
      _5889 = _5885 * 0.6061f;
      _5890 = _5886 * abs(_5865 - floor(_5865 + 0.5f));
      _5891 = _5887 * abs(_5866 - floor(_5866 + 0.5f));
      _5892 = _5888 * abs(_5867 - floor(_5867 + 0.5f));
      _5893 = _5889 * abs(_5868 - floor(_5868 + 0.5f));
      _5894 = _5886 - _5890;
      _5895 = _5887 - _5891;
      _5896 = _5888 - _5892;
      _5897 = _5889 - _5893;
      _5922 = exp2((_5894 * _5894) * -1.442695f) + exp2((_5890 * _5890) * -1.442695f);
      _5923 = exp2((_5895 * _5895) * -1.442695f) + exp2((_5891 * _5891) * -1.442695f);
      _5924 = exp2((_5896 * _5896) * -1.442695f) + exp2((_5892 * _5892) * -1.442695f);
      _5925 = exp2((_5897 * _5897) * -1.442695f) + exp2((_5893 * _5893) * -1.442695f);
      _5938 = _5857 * _1104;
      _5939 = saturate((dot(float4(_5922, _5923, _5924, _5925), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5938;
      _5940 = saturate((dot(float4(_5922, _5923, _5924, _5925), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5938;
      _5941 = saturate((dot(float4(_5922, _5923, _5924, _5925), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5938;
      _5942 = _5841 - _1081;
      _5943 = _5842 - _1082;
      _5944 = _5843 - _1083;
      _5946 = rsqrt(dot(float3(_5942, _5943, _5944), float3(_5942, _5943, _5944)));  // [sem: invLength]
      _5951 = saturate(dot(float3(_4232, _4233, _4234), float3((_5946 * _5942), (_5946 * _5943), (_5946 * _5944))));  // [sem: expr_sat]
      _5953 = saturate(dot(float3(_4232, _4233, _4234), float3(_5841, _5842, _5843)));  // [sem: expr_sat]
      _5956 = 1.0f - ((_5951 * _5951) * 0.9919f);
      _5959 = (_5849 * 2.0f) * _5953;
      _5970 = 1.0f - saturate(dot(float3(_3318, _3319, _3320), float3(_5841, _5842, _5843)));
      _5971 = _5970 * _5970;
      _5977 = ((_5826 * 0.96f) * (((0.0012891551f / max(((((_5953 + _5849) - _5959) * 0.09f) + _5959), 1e-05f)) * _5953) / (_5956 * _5956))) * (1.0f - ((_5971 * _5971) * _5970));
      _5988 = saturate(0.9875406f - ((1.0f - _5849) * 0.00161676f)) * _5857;
      _6008 = ((1.0f - _5939) * _5767);
      _6009 = ((1.0f - _5940) * _5768);
      _6010 = ((1.0f - _5941) * _5769);
      _6011 = (((((_4187 * _3839) * _5977) + (_5988 * (max(_3544, 0.0f) / max(((_3535 * _2558) + _3536), 0.001f)))) * _5939) + _3544);
      _6012 = (((((_4188 * _3840) * _5977) + (_5988 * (max(_3546, 0.0f) / max(((_3535 * _2559) + _3536), 0.001f)))) * _5940) + _3546);
      _6013 = (((((_4189 * _3841) * _5977) + (_5988 * (max(_3548, 0.0f) / max(((_3535 * _2560) + _3536), 0.001f)))) * _5941) + _3548);
    } else {
      _6008 = _5767;
      _6009 = _5768;
      _6010 = _5769;
      _6011 = _3544;
      _6012 = _3546;
      _6013 = _3548;
    }
    _6015 = _underwaterLightExtinction;
    if (!(_6015 == 0.0f)) {
      _6019 = _atmosphereSeaBaseline;
      _6021 = _viewPos.y;
      _6022 = _underwaterExtinctionStartDepth;
      _6025 = _underwaterExtinctionEndDepth;
      _6030 = saturate(((_6019 - _6022) - _6021) / (_6025 - _6022));  // [sem: expr_sat]
    } else {
      _6030 = 0.0f;  // [sem: expr_sat]
    }
    _6032 = _underwatertExtinctionScale.x;
    _6037 = _exposure0.x;
    _6039 = _inverseExposureBoostMax;
    _6043 = exp2(((-0.0f - ((_6015 * _6030) * _6032)) / min(_6039, max(1.0f, _6037))) * 1.442695f);
    if (and((_187 == 2), (_4249 != 55))) {
      _6060 = (_4249 == 64);
      _6061 = select(_6060, 0.15f, 0.07f);
      _6063 = _4232 - _3318;
      _6064 = _4233 - _3319;
      _6065 = _4234 - _3320;
      _6074 = _1668 + -0.5f;
      _6075 = _6074 * 0.4f;
      _6085 = ((_6075 + 0.2f) + (saturate(float(_280) * 10.0f) * 0.8f)) * select(_6060, 0.51f, 0.34f);
      _6088 = (((((_6075 + 0.1f) + (saturate(sqrt(((_6064 * _6064) + (_6063 * _6063)) + (_6065 * _6065)) * 3.3333333f) * 0.9f)) * 0.2f) - _6085) * _4205) + _6085;
      _6094 = saturate(_6074 * 2.5000002f);  // [sem: expr_sat]
      _6104 = (saturate(_6088 * 33.333336f) * (lerp(_6061, 0.7f, _4205))) * (1.0f - (((_6094 * _6094) * (1.0f - _4205)) * (3.0f - (_6094 * 2.0f))));
      if (!(_6104 <= 0.0f)) {
        _6110 = _4205 * (_4194 + -0.04f);
        _6111 = _4205 * (_4195 + -0.04f);
        _6112 = _4205 * (_4196 + -0.04f);
        _6119 = _2863 * _2863;
        _6121 = (_6119 * _6119) * _2863;
        _6125 = (_6110 + 0.04f) + ((0.96f - _6110) * _6121);
        _6126 = (_6111 + 0.04f) + ((0.96f - _6111) * _6121);
        _6127 = (_6112 + 0.04f) + ((0.96f - _6112) * _6121);
        _6131 = 1.0f / max(_6125, 0.0001f);
        _6132 = 1.0f / max(_6126, 0.0001f);
        _6133 = 1.0f / max(_6127, 0.0001f);
        _6134 = _6121 * 1.0054687f;
        _6136 = 1.0054687f - _6134;
        _6137 = _6136 * _6136;
        _6142 = 0.17f - (_4205 * 0.17f);
        _6143 = _6142 + (_4205 * _4194);
        _6144 = _6142 + (_4205 * _4195);
        _6145 = _6142 + (_4205 * _4196);
        _6146 = sqrt(_6143);
        _6147 = sqrt(_6144);
        _6148 = sqrt(_6145);
        _6149 = dot(float3(1.0f, _2863, _4205), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _6150 = dot(float3(1.0f, _2863, _4205), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _6151 = dot(float3(1.0f, _2863, _4205), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _6152 = dot(float3(1.0f, _2863, _4205), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _6184 = (dot(float3(1.0f, _2863, _4205), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _6137) - (_6150 * 0.5f);
        _6185 = (dot(float3(1.0f, _2863, _4205), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _6137) - (_6151 * 0.5f);
        _6186 = (dot(float3(1.0f, _2863, _4205), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _6137) - (_6152 * 0.5f);
        _6187 = (_6134 + -0.0054686805f) + ((dot(float3(1.0f, _2863, _4205), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _6137) - (_6149 * 0.5f));
        _6206 = dot(float3(1.0f, _2863, _4205), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _6207 = dot(float3(1.0f, _2863, _4205), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _6208 = dot(float3(1.0f, _2863, _4205), float3(-4.546882f, 0.117584586f, 7.106242f));
        _6209 = dot(float3(1.0f, _2863, _4205), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _6230 = 1.0f / ((_4205 * 0.026411017f) + 0.001f);
        _6231 = _6230 * -0.5f;
        _6236 = (_6230 * 0.01772913f) + 0.5f;
        _6245 = dot(float3(_4205, _2863, (_4205 * _2863)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _6247 = -0.13003345f - (_4205 * 0.6489883f);
        _6252 = sqrt(((_1724 * _1724) * 0.46277f) + 0.53723f) * _6088;
        _6259 = cos(dot(float3(_6252, _6143, saturate((_6231 * _6143) + _6236)), float3(30.282892f, _6247, 2.3884685f)) + _6245);
        _6260 = cos(dot(float3(_6252, _6144, saturate((_6231 * _6144) + _6236)), float3(34.52816f, _6247, 2.3884685f)) + _6245);
        _6261 = cos(dot(float3(_6252, _6145, saturate((_6231 * _6145) + _6236)), float3(41.511383f, _6247, 2.3884685f)) + _6245);
        _6274 = max((((((((_6186 * _6146) + _6185) * _6146) + _6184) * _6146) + _6187) + ((((((((_6209 * _6146) + _6208) * _6146) + _6207) * _6146) + _6206) + (_6259 * ((((((_6152 * _6146) + _6151) * _6146) + _6150) * _6146) + _6149))) * _6259)), 0.0f);
        _6275 = max((((((((_6186 * _6147) + _6185) * _6147) + _6184) * _6147) + _6187) + ((((((((_6209 * _6147) + _6208) * _6147) + _6207) * _6147) + _6206) + (_6260 * ((((((_6152 * _6147) + _6151) * _6147) + _6150) * _6147) + _6149))) * _6260)), 0.0f);
        _6276 = max((((((((_6186 * _6148) + _6185) * _6148) + _6184) * _6148) + _6187) + ((((((((_6209 * _6148) + _6208) * _6148) + _6207) * _6148) + _6206) + (_6261 * ((((((_6152 * _6148) + _6151) * _6148) + _6150) * _6148) + _6149))) * _6261)), 0.0f);
        _6280 = dot(float3(_6125, _6126, _6127), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_6274, _6275, _6276), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _6284 = ((min(_6280, 1.0f) - _6280) * _4205) + _6280;
        _6300 = max((((((_6274 * _6131) * _6284) + -1.0f) * _6104) + 1.0f), 0.0f);
        _6301 = max((((((_6275 * _6132) * _6284) + -1.0f) * _6104) + 1.0f), 0.0f);
        _6302 = max((((((_6276 * _6133) * _6284) + -1.0f) * _6104) + 1.0f), 0.0f);
        _6303 = _6300 * _6125;
        _6305 = _6302 * _6127;
        _6310 = max((min(_6300, _6302) - _6301), 0.0f) + _6301;
        _6312 = dot(float3(_6303, (_6310 * _6126), _6305), float3(0.2126f, 0.7152f, 0.0722f));
        _6315 = select((_6312 > 0.0001f), (dot(float3(_6303, (_6301 * _6126), _6305), float3(0.2126f, 0.7152f, 0.0722f)) / _6312), 1.0f);
        _6323 = min((_6315 * _6300), _6131);
        _6324 = min((_6315 * _6310), _6132);
        _6325 = min((_6315 * _6302), _6133);
      } else {
        _6323 = 1.0f;
        _6324 = 1.0f;
        _6325 = 1.0f;
      }
    } else {
      _6323 = 1.0f;
      _6324 = 1.0f;
      _6325 = 1.0f;
    }
    _6326 = select(_4322, 1.0f, (select((_5806 == 0.0f), 1.0f, _5804) * select(and(_188, _5787), (1.0f - _1710), 1.0f)));
    _6333 = min(60000.0f, (((_6011 - min(0.0f, (-0.0f - (_5758 * _6043)))) * _6326) * _6323));
    _6334 = min(60000.0f, (((_6012 - min(0.0f, (-0.0f - (_5759 * _6043)))) * _6326) * _6324));
    _6335 = min(60000.0f, (((_6013 - min(0.0f, (-0.0f - (_5760 * _6043)))) * _6326) * _6325));
    _6337 = _renderParams.x;
    _6338 = 1.0f - _6337;
    _6345 = half((_6337 * _4194) + _6338);
    _6346 = half((_6337 * _4195) + _6338);
    _6347 = half((_6337 * _4196) + _6338);
    _6348 = _4249 & -5;
    if (!or(((uint)((int)(_4249) + (int)(-53)) < (uint)2), (_6348 == 33))) {
      if (_6348 == 51) {
        _6364 = _3826;
        _6365 = saturate(((float(_6345) + float(_6346)) + float(_6347)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6364 = _3826;
        _6365 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6364 = 0.0h;
      _6365 = 1.0f;  // [sem: expr_sat]
    }
    _6366 = float(_6364);
    _6367 = float(_6345);
    _6368 = float(_6346);
    _6369 = float(_6347);
    _6375 = (0.7f / min(max(max(max(_6367, _6368), _6369), 0.01f), 0.7f)) * _6365;
    _6382 = ((_6375 * _6367) + -0.04f) * _6366;
    _6383 = ((_6375 * _6368) + -0.04f) * _6366;
    _6384 = ((_6375 * _6369) + -0.04f) * _6366;
    _6385 = _6382 + 0.04f;
    _6386 = _6383 + 0.04f;
    _6387 = _6384 + 0.04f;
    if (or(_4351, or(_4418, or(_4417, or((_4249 == 33), (_4249 == 53)))))) {
      _6399 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1724), (1.0f - _1668)), 0.0f);
      _6403 = _6399.x;
      _6404 = _6399.y;
    } else {
      _6403 = _3535;
      _6404 = _3536;
    }
    _6408 = (_6403 * _6385) + _6404;
    _6409 = (_6403 * _6386) + _6404;
    _6410 = (_6403 * _6387) + _6404;
    _6412 = (1.0f - _6403) - _6404;
    _6419 = ((0.96f - _6382) * 0.04761905f) + _6385;
    _6420 = ((0.96f - _6383) * 0.04761905f) + _6386;
    _6421 = ((0.96f - _6384) * 0.04761905f) + _6387;
    _6438 = saturate(1.0f - _3821);  // [sem: expr_sat]
    _6439 = (((_6408 * _6419) / (1.0f - (_6412 * _6419))) * _6412) * _6438;
    _6440 = (((_6409 * _6420) / (1.0f - (_6412 * _6420))) * _6412) * _6438;
    _6441 = (((_6410 * _6421) / (1.0f - (_6412 * _6421))) * _6412) * _6438;
    _6452 = float(1.0h - _6364);
    _6462 = half(((_6452 * _6367) * saturate((1.0f - _6408) - _6439)) + _6439);
    _6463 = half(((_6452 * _6368) * saturate((1.0f - _6409) - _6440)) + _6440);
    _6464 = half(((_6452 * _6369) * saturate((1.0f - _6410) - _6441)) + _6441);
    _6465 = (_4249 == 65);
    if (_6465) {
      _6473 = _exposure2.x;
      _6474 = max(1e-06f, _6473);
      _6482 = (exp2(log2(saturate(dot(float3(_4232, _4233, _4234), float3(_1716, _1717, _1718)))) * 16.0f) * 50.265484f) / (((_6474 * _6474) * 1e+06f) + 1.0f);
      _6499 = (((((float(_6462) * _6008) * _6482) - _6008) * _1674) + _6008);
      _6500 = (((((float(_6463) * _6009) * _6482) - _6009) * _1674) + _6009);
      _6501 = (((((float(_6464) * _6010) * _6482) - _6010) * _1674) + _6010);
    } else {
      _6499 = _6008;
      _6500 = _6009;
      _6501 = _6010;
    }
    _6503 = _renderParams2.x;
    if (and(_4322, (_6503 == 0.0f))) {
      _6517 = true;
      _6518 = (half)(exp2((half)((half)(log2(_6462)) * 0.5h)));
      _6519 = (half)(exp2((half)((half)(log2(_6463)) * 0.5h)));
      _6520 = (half)(exp2((half)((half)(log2(_6464)) * 0.5h)));
    } else {
      _6517 = false;
      _6518 = _6462;
      _6519 = _6463;
      _6520 = _6464;
    }
    _6521 = float(_6518);
    _6522 = float(_6519);
    _6523 = float(_6520);
    _6527 = (min(65535.0f, _5755) + _3830) + (_6521 * _6499);
    _6528 = (min(65535.0f, _5756) + _3831) + (_6522 * _6500);
    _6529 = (min(65535.0f, _5757) + _3832) + (_6523 * _6501);
    _6558 = exp2((saturate(_1106) * 20.0f) + -8.0f) + -0.00390625f;
    _6559 = _6558 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6560 = _6558 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6561 = _6558 * select((_1105 < 0.04045f), (_1105 * 0.07739938f), exp2(log2((_1105 + 0.055f) * 0.94786733f) * 2.4f));
    _6574 = ((_6559 * 0.61312f) + (_6560 * 0.33951f)) + (_6561 * 0.04737f);
    _6575 = ((_6559 * 0.0702f) + (_6560 * 0.91636f)) + (_6561 * 0.01345f);
    _6576 = ((_6559 * 0.02062f) + (_6560 * 0.10958f)) + (_6561 * 0.8698f);
    if (_1035) {
      _6582 = (_6574 + _6527);
      _6583 = (_6575 + _6528);
      _6584 = (_6576 + _6529);
    } else {
      _6582 = _6527;
      _6583 = _6528;
      _6584 = _6529;
    }
    _6594 = (_6582 * select(_6517, _6521, 1.0f)) + (_6366 * _6333);
    _6595 = (_6583 * select(_6517, _6522, 1.0f)) + (_6366 * _6334);
    _6596 = (_6584 * select(_6517, _6523, 1.0f)) + (_6366 * _6335);
    if (!_145) {
      _6598 = QuadReadLaneAt(_6594, 0);
      _6599 = QuadReadLaneAt(_6595, 0);
      _6600 = QuadReadLaneAt(_6596, 0);
      _6601 = QuadReadLaneAt(_6594, 1);
      _6602 = QuadReadLaneAt(_6595, 1);
      _6603 = QuadReadLaneAt(_6596, 1);
      _6607 = QuadReadLaneAt(_6594, 2);
      _6608 = QuadReadLaneAt(_6595, 2);
      _6609 = QuadReadLaneAt(_6596, 2);
      _6613 = QuadReadLaneAt(_6594, 3);
      _6614 = QuadReadLaneAt(_6595, 3);
      _6615 = QuadReadLaneAt(_6596, 3);
      _6623 = ((((_6601 + _6598) + _6607) + _6613) * 0.25f);
      _6624 = ((((_6602 + _6599) + _6608) + _6614) * 0.25f);
      _6625 = ((((_6603 + _6600) + _6609) + _6615) * 0.25f);
    } else {
      _6623 = _6594;
      _6624 = _6595;
      _6625 = _6596;
    }
    _6628 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6628) {
      _6630 = dot(float3(_6623, _6624, _6625), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6623), min(60000.0f, _6624), min(60000.0f, _6625), min(60000.0f, select((_2310 != 0), (-0.0f - _6630), _6630)));
    }
    if (!_145) {
      _6643 = QuadReadLaneAt(_6333, 0);
      _6644 = QuadReadLaneAt(_6334, 0);
      _6645 = QuadReadLaneAt(_6335, 0);
      _6646 = QuadReadLaneAt(_6333, 1);
      _6647 = QuadReadLaneAt(_6334, 1);
      _6648 = QuadReadLaneAt(_6335, 1);
      _6652 = QuadReadLaneAt(_6333, 2);
      _6653 = QuadReadLaneAt(_6334, 2);
      _6654 = QuadReadLaneAt(_6335, 2);
      _6658 = QuadReadLaneAt(_6333, 3);
      _6659 = QuadReadLaneAt(_6334, 3);
      _6660 = QuadReadLaneAt(_6335, 3);
      _6668 = ((((_6646 + _6643) + _6652) + _6658) * 0.25f);
      _6669 = ((((_6647 + _6644) + _6653) + _6659) * 0.25f);
      _6670 = ((((_6648 + _6645) + _6654) + _6660) * 0.25f);
    } else {
      _6668 = _6333;
      _6669 = _6334;
      _6670 = _6335;
    }
    _6685 = _isPhotosensitiveMode_isAllolwBlood;
    _6690 = _exposure0.y;
    _6693 = (min(_6690, 20.0f) * 0.04f) * select(((_6685 & 2) != 0), 0.02f, 1.0f);
    _6694 = _6693 * 0.25f;
    _6701 = max(min(60000.0f, (_6694 * (pow(_6668, 1.25f)))), 1e-05f);
    _6702 = max(min(60000.0f, (_6694 * (pow(_6669, 1.25f)))), 1e-05f);
    _6703 = max(min(60000.0f, (_6694 * (pow(_6670, 1.25f)))), 1e-05f);
    _6709 = (max(max(_6701, _6702), _6703) + min(min(_6701, _6702), _6703)) * 0.5f;
    _6713 = min(_6709, 100.0f);
    _6717 = (float)((int)(_102));
    _6718 = (float)((int)(_104));
    _6722 = _bufferSizeAndInvSize.z;
    _6723 = _bufferSizeAndInvSize.w;
    _6725 = _glareSourceSpecularSize.x;
    _6726 = _glareSourceSpecularSize.y;
    _6727 = (float)((uint)((uint)(_6725)));
    _6728 = (float)((uint)((uint)(_6726)));
    _6729 = _6727 * _6722;
    _6731 = _6728 * _6723;
    _6735 = (int)(floor(_6729 * (_6717 + 1.0f)));
    _6736 = (int)(floor(_6731 * (_6718 + 1.0f)));
    if (_6628) {
      [branch]
      if (and((_6736 != ((int)(floor(_6731 * (_6718 + -1.0f))))), (_6735 != ((int)(floor(_6729 * (_6717 + -1.0f))))))) {
        _6756 = ((((float)((int)(_6735))) + 0.5f) / _6727) + _1800;
        _6757 = ((((float)((int)(_6736))) + 0.5f) / _6728) - _1801;
        _6759 = _glareSourceSpecularHistoryWeight;
        _6769 = select(or(or((_6756 < 0.0f), (_6756 > 1.0f)), or((_6757 < 0.0f), (_6757 > 1.0f))), 1.0f, saturate(max(_6759, max(_2514, saturate(1.0f - (saturate(_2344) * 2.0f))))));
        _6771 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6735, _6736, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6781 = max(min(60000.0f, (_6771.x * _6693)), 1e-05f);
        _6782 = max(min(60000.0f, (_6771.y * _6693)), 1e-05f);
        _6783 = max(min(60000.0f, (_6771.z * _6693)), 1e-05f);
        _6789 = (max(max(_6781, _6782), _6783) + min(min(_6781, _6782), _6783)) * 0.5f;
        _6793 = min(_6789, 100.0f);
        _6800 = min(60000.0f, ((_6793 * (_6781 / _6789)) + (_6713 * (_6701 / _6709))));
        _6801 = min(60000.0f, ((_6793 * (_6782 / _6789)) + (_6713 * (_6702 / _6709))));
        _6802 = min(60000.0f, ((_6793 * (_6783 / _6789)) + (_6713 * (_6703 / _6709))));
        [branch]
        if (_6769 < 1.0f) {
          _6807 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6756, _6757), 0.0f);
          _6814 = min(0.0f, (-0.0f - _6807.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6815 = min(0.0f, (-0.0f - _6807.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6816 = min(0.0f, (-0.0f - _6807.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6827 = (((_6814 + _6800) * _6769) - _6814);
          _6828 = (((_6815 + _6801) * _6769) - _6815);
          _6829 = (((_6816 + _6802) * _6769) - _6816);
        } else {
          _6827 = _6800;
          _6828 = _6801;
          _6829 = _6802;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6735, _6736)] = float3(_6827, _6828, _6829);
      }
    }
    if (_5787) {
      _6841 = and((_6364 == 0.0h), and(and((_6518 < 0.010002136h), (_6519 < 0.010002136h)), (_6520 < 0.010002136h)));
    } else {
      _6841 = false;
    }
    _6842 = (_4249 == 96);
    if (or(or(_5787, or(_4356, or(_6842, _4322))), and((_124 <= 10.0f), _4351))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6333)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6334)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6335)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3288)))))));
      _6868 = _enableSpecularBlur;
      bool __defer_6849_6874 = false;
      if (or(_4322, (_6868 != 0))) {
        if (!_6465) {
          __defer_6849_6874 = true;
        } else {
          _6883 = _6582;
          _6884 = _6583;
          _6885 = _6584;
        }
      } else {
        if (or(_6842, _4356)) {
          __defer_6849_6874 = true;
        } else {
          _6883 = _6582;
          _6884 = _6583;
          _6885 = _6584;
        }
      }
      if (__defer_6849_6874) {
        _6883 = (_6582 + _6333);
        _6884 = (_6583 + _6334);
        _6885 = (_6584 + _6335);
      }
    } else {
      _6883 = (_6582 + _6333);
      _6884 = (_6583 + _6334);
      _6885 = (_6584 + _6335);
    }
    if (and(_1035, ((uint)((int)(_4249) + (int)(-51)) > (uint)16))) {
      _6890 = dot(float3(_6574, _6575, _6576), float3(0.212671f, 0.71516f, 0.072169f));
      _6894 = max((max(_6890, 1.0f) / max(_6890, 0.1f)), 0.0f);
      _6905 = ((_6883 - _6574) + (_6894 * _6574));
      _6906 = ((_6884 - _6575) + (_6894 * _6575));
      _6907 = ((_6885 - _6576) + (_6894 * _6576));
    } else {
      _6905 = _6883;
      _6906 = _6884;
      _6907 = _6885;
    }
    _6908 = min(60000.0f, _6905);
    _6909 = min(60000.0f, _6906);
    _6910 = min(60000.0f, _6907);
    if (!_129) {
      [branch]
      if (_6841) {
        _6915 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6916 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6917 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6922 = (_6915 + _6908);
        _6923 = (_6916 + _6909);
        _6924 = (_6917 + _6910);
      } else {
        _6922 = _6908;
        _6923 = _6909;
        _6924 = _6910;
      }
      _6926 = _renderParams.y;
      if (!(_6926 == 0.0f)) {
        _6930 = _exposure3.w;
        _6933 = dot(float3(_6922, _6923, _6924), float3(0.212671f, 0.71516f, 0.072169f));
        _6934 = min((max(0.01f, _6930) * 4096.0f), _6933);
        _6938 = max(1e-09f, _6933);
        _6943 = ((_6934 * _6922) / _6938);
        _6944 = ((_6934 * _6923) / _6938);
        _6945 = ((_6934 * _6924) / _6938);
      } else {
        _6943 = _6922;
        _6944 = _6923;
        _6945 = _6924;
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
        float _rndx_ao = lerp(1.0f, saturate(_1647), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6943 *= _rndx_ao;
        _6944 *= _rndx_ao;
        _6945 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6943, _6944, _6945, 1.0f);
    }
  }
}
