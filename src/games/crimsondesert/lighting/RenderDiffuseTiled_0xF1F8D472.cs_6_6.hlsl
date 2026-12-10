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
  int _72;
  int _73;
  int4 _81;
  int _82;
  int _83;
  int _84;
  int _85;
  int _91;
  int _95;
  uint _101;
  uint _103;
  float _104;
  float _105;
  float _106;
  float _107;
  float _109;
  float _110;
  float _111;
  float _112;
  float _114;
  uint2 _117;
  int _119;
  float _121;
  float _122;
  float _123;
  bool _128;
  float _129;
  float _130;
  bool _131;
  float _132;
  bool _133;
  float _134;
  bool _135;
  float _136;
  bool _137;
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
  bool _1658;
  bool _1659;
  bool _1662;
  bool _1663;
  bool _1664;
  float _1682;
  float _1693;
  float _1694;
  half _1704;
  half _1705;
  half _1706;
  half _1707;
  half _1708;
  float _1709;
  float _1710;
  float _1722;
  bool _1745;
  float _1754;
  float _1795;
  float _1796;
  float _1884;
  float _1962;
  float _2141;
  float _2142;
  float _2143;
  float _2144;
  int _2145;
  float _2308;
  int _2309;
  float _2366;
  float _2378;
  float _2411;
  float _2498;
  float _2499;
  float _2500;
  float _2501;
  float _2503;
  float _2504;
  float _2505;
  float _2506;
  float _2510;
  float _2511;
  float _2512;
  float _2513;
  float _2514;
  float _2540;
  float _2565;
  bool _2579;
  half _2622;
  int _2623;
  float _2624;
  float _2625;
  float _2626;
  float _2644;
  float _2748;
  float _2767;
  float _2771;
  float _2795;
  float _2901;
  bool _2902;
  float _2903;
  float _2920;
  float _2929;
  float _2946;
  float _3060;
  int _3061;
  int _3062;
  float _3063;
  float _3064;
  float _3065;
  float _3066;
  float _3228;
  float _3229;
  float _3230;
  float _3231;
  float _3312;
  float _3325;
  float _3326;
  float _3327;
  float _3381;
  float _3382;
  float _3446;
  float _3447;
  float _3448;
  float _3517;
  float _3518;
  float _3519;
  float _3534;
  float _3535;
  float _3536;
  float _3537;
  float _3538;
  bool _3600;
  bool _3601;
  float _3639;
  float _3640;
  float _3641;
  float _3642;
  float _3708;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3749;
  float _3750;
  float _3751;
  float _3766;
  float _3767;
  float _3768;
  float _3769;
  float _3798;
  float _3799;
  float _3800;
  float _3801;
  float _3802;
  half _3809;
  half _3810;
  half _3811;
  half _3812;
  half _3813;
  float _3814;
  float _3820;
  half _3821;
  half _3822;
  half _3823;
  half _3824;
  half _3825;
  float _3826;
  float _3827;
  float _3828;
  float _3829;
  float _3830;
  float _3831;
  half _3872;
  half _3873;
  half _3874;
  float _3889;
  float _3890;
  float _3891;
  float _3915;
  float _3949;
  float _3973;
  float _4038;
  float _4136;
  float _4137;
  float _4138;
  bool _4201;
  bool _4221;
  bool _4223;
  bool _4224;
  float _4247;
  int _4248;
  float _4249;
  float _4250;
  float _4251;
  float _4252;
  float _4299;
  float _4300;
  float _4337;
  float _4344;
  float _4345;
  float _4346;
  bool _4372;
  bool _4375;
  bool _4376;
  float _4393;
  float _4394;
  float _4395;
  float _4435;
  float _4577;
  float _4743;
  float _4744;
  float _4745;
  float _4746;
  float _4747;
  float _4748;
  float _4749;
  float _4750;
  float _4751;
  float _4923;
  float _4924;
  float _4925;
  float _4926;
  float _4927;
  float _4928;
  float _4929;
  float _4930;
  float _4931;
  float _5021;
  float _5022;
  float _5023;
  float _5062;
  float _5063;
  float _5064;
  float _5067;
  float _5068;
  float _5069;
  float _5095;
  float _5096;
  float _5097;
  float _5098;
  float _5099;
  float _5100;
  float _5168;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5173;
  float _5174;
  float _5175;
  float _5207;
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
  float _5229;
  float _5230;
  float _5231;
  float _5243;
  float _5244;
  float _5245;
  float _5548;
  float _5564;
  float _5565;
  float _5566;
  float _5567;
  float _5568;
  float _5569;
  float _5570;
  float _5571;
  float _5572;
  float _5583;
  float _5584;
  float _5585;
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
  float _5610;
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
  float _5635;
  float _5636;
  float _5751;
  float _5752;
  float _5753;
  float _5754;
  float _5755;
  float _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5803;
  float _5840;
  float _5841;
  float _5842;
  float _6007;
  float _6008;
  float _6009;
  float _6010;
  float _6011;
  float _6012;
  float _6029;
  float _6322;
  float _6323;
  float _6324;
  half _6363;
  float _6364;
  float _6402;
  float _6403;
  float _6498;
  float _6499;
  float _6500;
  bool _6516;
  half _6517;
  half _6518;
  half _6519;
  float _6581;
  float _6582;
  float _6583;
  float _6622;
  float _6623;
  float _6624;
  float _6667;
  float _6668;
  float _6669;
  float _6792;
  float _6793;
  float _6794;
  bool _6806;
  float _6848;
  float _6849;
  float _6850;
  float _6870;
  float _6871;
  float _6872;
  float _6887;
  float _6888;
  float _6889;
  float _6908;
  float _6909;
  float _6910;
  bool _144;
  uint4 _146;
  float4 _152;
  half _161;
  half _165;
  half _170;
  half _174;
  half _179;
  half _183;
  uint _186;
  bool _187;
  bool _188;
  float _198;
  float _199;
  float _200;
  float _202;
  half _206;
  half _207;
  half _208;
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
  bool _1650;
  bool _1655;
  float _1667;
  bool _1669;
  bool _1670;
  float _1673;
  bool _1675;
  bool _1677;
  uint _1684;
  half _1695;
  bool _1699;
  int _1711;
  bool _1712;
  bool _1713;
  bool _1714;
  float _1715;
  float _1716;
  float _1717;
  float _1718;
  float _1723;
  int _1724;
  bool _1725;
  float _1756;
  float _1757;
  float _1758;
  float _1760;
  float _1761;
  float _1762;
  float _1764;
  float _1765;
  float _1766;
  float _1768;
  float _1769;
  float _1770;
  float _1782;
  float2 _1789;
  float _1798;
  float _1799;
  float _1800;
  float _1801;
  float _1802;
  float _1810;
  float _1812;
  float _1813;
  float _1816;
  float _1817;
  int _1820;
  int _1821;
  float _1822;
  float _1823;
  float _1826;
  float _1827;
  float _1828;
  float _1829;
  int4 _1831;
  int _1854;
  float _1875;
  float _1876;
  float _1877;
  float _1879;
  float _1880;
  float _1881;
  float _1890;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1895;
  float _1899;
  float _1916;
  float _1917;
  float _1920;
  bool _1935;
  float _1937;
  float _1939;
  bool _1943;
  float _1946;
  float _1947;
  float _1948;
  float _1968;
  float _1973;
  float _1974;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1979;
  float _1980;
  float _1982;
  float _1995;
  float _1996;
  float _1997;
  float _1998;
  int _2000;
  int _2001;
  int _2002;
  int _2003;
  bool _2025;
  int _2027;
  bool _2029;
  int _2031;
  bool _2033;
  int _2035;
  bool _2037;
  bool _2050;
  bool _2052;
  bool _2061;
  bool _2083;
  int4 _2147;
  float _2166;
  float _2167;
  float _2168;
  float _2170;
  float _2175;
  float _2190;
  float _2191;
  float _2192;
  float _2194;
  float _2199;
  float _2214;
  float _2215;
  float _2216;
  float _2218;
  float _2223;
  float _2238;
  float _2239;
  float _2240;
  float _2242;
  float _2247;
  float _2250;
  float _2267;
  float _2268;
  float _2269;
  float _2270;
  float _2275;
  float _2277;
  float _2279;
  float _2281;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  int _2289;
  int _2290;
  int _2298;
  int _2300;
  float _2311;
  float _2313;
  float _2316;
  float _2319;
  uint _2320;
  half4 _2322;
  uint _2327;
  half4 _2328;
  half4 _2333;
  half4 _2338;
  float _2343;
  float _2352;
  float _2357;
  float _2368;
  float _2370;
  float _2373;
  bool _2374;
  bool _2379;
  float _2380;
  float4 _2383;
  float _2388;
  float _2391;
  float _2393;
  float _2394;
  float _2395;
  float _2396;
  float _2406;
  float _2452;
  float _2453;
  float _2454;
  float _2470;
  float _2471;
  float _2472;
  float _2477;
  float _2493;
  float _2521;
  float _2522;
  float _2523;
  float _2531;
  float _2532;
  float _2533;
  float _2541;
  float _2547;
  float _2557;
  float _2558;
  float _2559;
  float _2560;
  bool _2571;
  bool _2581;
  half _2584;
  uint _2607;
  int _2609;
  float4 _2616;
  float _2617;
  float _2618;
  float _2627;
  float _2628;
  float _2632;
  float _2635;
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
  float _2663;
  float _2664;
  float _2666;
  float _2670;
  float _2674;
  float _2676;
  float _2684;
  float _2685;
  float _2686;
  float _2687;
  float _2688;
  float _2689;
  float _2690;
  float _2697;
  int _2699;
  bool _2702;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  float _2708;
  float _2710;
  float _2713;
  float _2739;
  float _2750;
  float _2756;
  float _2773;
  float _2777;
  float _2781;
  float _2796;
  float _2797;
  float _2810;
  float _2811;
  float _2812;
  float _2813;
  float _2830;
  float _2831;
  float _2832;
  float _2833;
  float _2853;
  float _2862;
  float _2869;
  float _2871;
  float _2887;
  float _2904;
  float _2905;
  bool _2907;
  float _2925;
  float _2939;
  float _2947;
  int _2948;
  bool _2949;
  float _2956;
  float _2957;
  float _2960;
  float _2961;
  int _2964;
  int _2965;
  float _2966;
  float _2967;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2972;
  float _2973;
  float _2974;
  float _2975;
  float _2978;
  float _2981;
  int4 _2997;
  int _3004;
  float _3033;
  float _3034;
  float _3035;
  float _3036;
  uint _3067;
  half4 _3069;
  float _3082;
  uint _3088;
  half4 _3089;
  float _3102;
  half4 _3112;
  float _3125;
  half4 _3135;
  float _3148;
  float _3166;
  float _3167;
  float _3168;
  float _3177;
  float _3186;
  float _3187;
  float _3189;
  float _3196;
  float _3234;
  float _3236;
  float _3243;
  float _3247;
  float _3248;
  float _3255;
  float _3263;
  float _3273;
  float _3274;
  float _3275;
  float _3287;
  float _3292;
  bool _3293;
  int _3295;
  float _3302;
  float _3314;
  bool _3315;
  float _3316;
  float _3317;
  float _3318;
  float _3319;
  float _3329;
  float _3330;
  float _3331;
  bool _3333;
  float _3334;
  float _3335;
  float _3336;
  float2 _3351;
  float2 _3357;
  float _3364;
  float _3365;
  float _3367;
  float _3375;
  float _3377;
  float _3384;
  float _3387;
  float _3388;
  float _3390;
  float _3395;
  float _3396;
  float _3397;
  float _3398;
  float _3399;
  float _3400;
  float4 _3405;
  float _3409;
  float _3410;
  float _3411;
  float _3413;
  float _3417;
  float _3418;
  float _3419;
  float _3421;
  float2 _3434;
  float _3441;
  float _3454;
  float2 _3459;
  float2 _3464;
  float _3468;
  float _3470;
  float _3487;
  float _3491;
  float _3492;
  float _3493;
  float _3500;
  float2 _3524;
  float _3541;
  float _3543;
  float _3545;
  float _3547;
  float _3548;
  float _3549;
  float _3550;
  float _3571;
  float _3573;
  float _3574;
  float _3575;
  float4 _3581;
  int _3605;
  bool _3611;
  int _3614;
  int _3615;
  float _3621;
  float _3622;
  float4 _3633;
  float _3644;
  float _3646;
  float _3649;
  float _3652;
  float _3665;
  float _3666;
  float _3667;
  float _3672;
  int _3674;
  float _3677;
  float _3688;
  float _3706;
  float _3718;
  bool _3719;
  float _3722;
  float _3770;
  float _3771;
  float _3772;
  float _3777;
  float _3780;
  float _3787;
  float _3788;
  half4 _3833;
  float _3838;
  float _3839;
  float _3840;
  uint _3844;
  float _3860;
  float _3861;
  float _3862;
  float _3864;
  float _3876;
  bool _3877;
  float _3880;
  float _3883;
  float _3884;
  float _3886;
  float _3887;
  float _3894;
  float _3898;
  float _3900;
  float _3904;
  float _3906;
  float _3907;
  float _3910;
  float _3917;
  float _3922;
  float _3924;
  float _3932;
  float _3934;
  float _3938;
  float _3940;
  float _3941;
  float _3944;
  float _3951;
  float _3956;
  float _3958;
  float _3964;
  float _3965;
  float _3966;
  float _3967;
  float _3975;
  float _3977;
  float _3978;
  float _3979;
  float _3980;
  float _3981;
  float _3982;
  float _3983;
  float _3989;
  float _3994;
  float _3996;
  float _4000;
  float _4008;
  float _4015;
  float2 _4043;
  int _4047;
  float _4060;
  float _4061;
  float _4065;
  float _4067;
  float _4083;
  float _4084;
  float _4085;
  float _4101;
  float _4103;
  float _4109;
  float _4117;
  float _4121;
  float _4124;
  float _4130;
  float _4149;
  float _4150;
  float _4158;
  float _4160;
  float _4167;
  float _4168;
  float _4169;
  float _4170;
  float _4186;
  float _4187;
  float _4188;
  float _4190;
  float _4192;
  float _4193;
  float _4194;
  float _4195;
  float _4203;
  float _4204;
  bool _4207;
  bool _4210;
  bool _4218;
  float _4231;
  float _4232;
  float _4233;
  uint16_t _4235;
  bool _4255;
  float _4259;
  float _4260;
  float _4261;
  float _4262;
  float _4264;
  float _4265;
  float _4273;
  float _4278;
  float _4279;
  float _4280;
  float _4282;
  float _4283;
  float _4284;
  float _4285;
  bool _4286;
  float _4290;
  float _4306;
  float _4316;
  float _4317;
  float _4318;
  float _4319;
  int _4320;
  bool _4321;
  bool _4324;
  float _4327;
  float _4338;
  float _4347;
  float _4348;
  bool _4350;
  float _4352;
  float _4353;
  float _4354;
  bool _4355;
  bool _4358;
  float _4381;
  float _4384;
  float _4387;
  float _4388;
  float _4390;
  float _4391;
  float _4396;
  float _4397;
  float _4398;
  float _4399;
  float _4400;
  float _4401;
  float _4403;
  float _4404;
  float _4405;
  float _4406;
  float _4407;
  float _4408;
  float _4410;
  float _4412;
  float _4413;
  float _4415;
  bool _4416;
  bool _4417;
  bool _4418;
  float _4420;
  float _4422;
  int _4426;
  int _4430;
  float _4449;
  float _4453;
  float4 _4458;
  float _4465;
  float _4466;
  float _4467;
  float _4468;
  float _4479;
  float _4480;
  float _4486;
  float _4490;
  float _4491;
  float _4492;
  float _4496;
  float _4497;
  float _4498;
  float _4505;
  float _4509;
  float _4514;
  float _4516;
  float _4518;
  int _4520;
  float _4525;
  float _4527;
  float _4528;
  float _4530;
  float _4531;
  float _4532;
  float _4533;
  float _4534;
  float _4538;
  float _4539;
  float _4540;
  float _4541;
  float _4543;
  float _4549;
  float _4555;
  float _4556;
  float _4562;
  float _4565;
  float _4581;
  float _4590;
  float _4595;
  float _4601;
  float _4602;
  float _4606;
  float _4607;
  float _4612;
  float _4624;
  float _4628;
  float _4638;
  float _4639;
  float _4643;
  float _4645;
  float _4646;
  float _4662;
  float _4669;
  float _4679;
  float _4690;
  float _4695;
  float _4714;
  float _4716;
  float _4718;
  float _4720;
  float _4727;
  float _4728;
  float _4729;
  float _4739;
  float _4740;
  float _4741;
  bool _4753;
  bool _4754;
  bool _4755;
  float _4762;
  float _4770;
  float _4776;
  float _4777;
  float _4778;
  float _4779;
  float _4780;
  float _4781;
  float _4782;
  float _4789;
  float _4802;
  float _4805;
  float _4806;
  float _4808;
  float _4811;
  float _4812;
  float _4813;
  float _4817;
  float _4818;
  float _4819;
  float _4820;
  float _4821;
  float _4822;
  float _4834;
  float _4838;
  float _4842;
  float _4843;
  float _4844;
  float _4845;
  float _4857;
  float _4861;
  float _4877;
  float _4882;
  float _4883;
  float _4893;
  float _4918;
  float _4934;
  float _4935;
  float _4936;
  float _4937;
  float _4940;
  float _4941;
  float _4942;
  float _4947;
  float _4948;
  float _4975;
  float _4978;
  float _4979;
  float _4981;
  float _4984;
  float _4985;
  float _4989;
  float _4990;
  float _4991;
  float _4993;
  float _4994;
  float _5006;
  float _5010;
  float _5031;
  float _5043;
  float _5047;
  float _5054;
  float _5071;
  float _5072;
  float _5081;
  float _5105;
  float _5109;
  float _5110;
  float _5111;
  float _5112;
  float _5113;
  float _5114;
  float _5116;
  float _5117;
  float _5118;
  float _5119;
  float _5120;
  float _5121;
  float _5122;
  float _5124;
  float _5126;
  float _5128;
  float _5139;
  float _5142;
  float _5197;
  float _5198;
  float _5199;
  float _5221;
  float _5235;
  float _5247;
  float _5251;
  float _5252;
  float _5254;
  float _5259;
  float _5267;
  float _5273;
  float _5275;
  float _5280;
  float _5295;
  float _5305;
  float _5308;
  float _5315;
  float _5316;
  float _5317;
  float _5323;
  float2 _5332;
  float2 _5335;
  float2 _5338;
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
  float _5362;
  float _5363;
  float _5364;
  float _5374;
  float _5375;
  float _5376;
  float _5377;
  float _5378;
  float _5379;
  float _5387;
  float _5388;
  float _5389;
  float _5390;
  float _5392;
  float _5393;
  float _5394;
  float _5395;
  float _5396;
  float _5397;
  float _5401;
  float _5402;
  float _5412;
  float _5435;
  float _5439;
  float _5443;
  float _5461;
  float _5468;
  float _5469;
  float _5470;
  float _5474;
  float _5481;
  float _5488;
  float _5496;
  float _5517;
  float _5549;
  float _5559;
  float _5586;
  float _5587;
  float _5588;
  float _5590;
  float _5592;
  float _5594;
  float _5629;
  float _5631;
  float _5638;
  float _5641;
  float _5642;
  float _5644;
  float4 _5652;
  float _5656;
  float _5657;
  float _5658;
  float _5660;
  float _5664;
  float _5665;
  float _5666;
  float _5668;
  float _5669;
  float _5670;
  float _5671;
  float _5683;
  float _5684;
  float _5687;
  float _5688;
  float _5702;
  float _5704;
  float _5706;
  float _5707;
  float _5709;
  float _5725;
  float _5732;
  float _5737;
  float _5766;
  float _5767;
  float _5768;
  int _5770;
  uint _5771;
  bool _5786;
  float _5793;
  float _5805;
  float _5825;
  float _5827;
  float _5831;
  float _5834;
  float _5835;
  float _5837;
  float _5838;
  float _5848;
  float _5851;
  float _5852;
  float _5856;
  float _5863;
  float _5864;
  float _5865;
  float _5866;
  float _5867;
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
  float _5894;
  float _5895;
  float _5896;
  float _5921;
  float _5922;
  float _5923;
  float _5924;
  float _5937;
  float _5938;
  float _5939;
  float _5940;
  float _5941;
  float _5942;
  float _5943;
  float _5945;
  float _5950;
  float _5952;
  float _5955;
  float _5958;
  float _5969;
  float _5970;
  float _5976;
  float _5987;
  float _6014;
  float _6018;
  float _6020;
  float _6021;
  float _6024;
  float _6031;
  float _6036;
  float _6038;
  float _6042;
  bool _6059;
  float _6060;
  float _6062;
  float _6063;
  float _6064;
  float _6073;
  float _6074;
  float _6084;
  float _6087;
  float _6093;
  float _6103;
  float _6109;
  float _6110;
  float _6111;
  float _6118;
  float _6120;
  float _6124;
  float _6125;
  float _6126;
  float _6130;
  float _6131;
  float _6132;
  float _6133;
  float _6135;
  float _6136;
  float _6141;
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
  float _6183;
  float _6184;
  float _6185;
  float _6186;
  float _6205;
  float _6206;
  float _6207;
  float _6208;
  float _6229;
  float _6230;
  float _6235;
  float _6244;
  float _6246;
  float _6251;
  float _6258;
  float _6259;
  float _6260;
  float _6273;
  float _6274;
  float _6275;
  float _6279;
  float _6283;
  float _6299;
  float _6300;
  float _6301;
  float _6302;
  float _6304;
  float _6309;
  float _6311;
  float _6314;
  float _6325;
  float _6332;
  float _6333;
  float _6334;
  float _6336;
  float _6337;
  half _6344;
  half _6345;
  half _6346;
  int _6347;
  float _6365;
  float _6366;
  float _6367;
  float _6368;
  float _6374;
  float _6381;
  float _6382;
  float _6383;
  float _6384;
  float _6385;
  float _6386;
  float2 _6398;
  float _6407;
  float _6408;
  float _6409;
  float _6411;
  float _6418;
  float _6419;
  float _6420;
  float _6437;
  float _6438;
  float _6439;
  float _6440;
  float _6451;
  half _6461;
  half _6462;
  half _6463;
  bool _6464;
  float _6472;
  float _6473;
  float _6481;
  float _6502;
  float _6520;
  float _6521;
  float _6522;
  float _6526;
  float _6527;
  float _6528;
  float _6557;
  float _6558;
  float _6559;
  float _6560;
  float _6573;
  float _6574;
  float _6575;
  float _6593;
  float _6594;
  float _6595;
  float _6597;
  float _6598;
  float _6599;
  float _6600;
  float _6601;
  float _6602;
  float _6606;
  float _6607;
  float _6608;
  float _6612;
  float _6613;
  float _6614;
  bool _6627;
  float _6629;
  float _6642;
  float _6643;
  float _6644;
  float _6645;
  float _6646;
  float _6647;
  float _6651;
  float _6652;
  float _6653;
  float _6657;
  float _6658;
  float _6659;
  int _6684;
  float _6689;
  float _6692;
  float _6699;
  float _6700;
  float _6701;
  float _6707;
  float _6711;
  float _6712;
  float _6713;
  float _6714;
  float _6715;
  float _6716;
  float _6720;
  float _6721;
  int _6723;
  int _6724;
  float _6725;
  float _6726;
  float _6727;
  float _6729;
  int _6733;
  int _6734;
  float _6754;
  float _6755;
  float _6757;
  float _6767;
  float3 _6772;
  float _6779;
  float _6780;
  float _6781;
  bool _6807;
  int _6833;
  float _6855;
  float _6859;
  float _6873;
  float _6874;
  float _6875;
  float _6880;
  float _6881;
  float _6882;
  float _6891;
  float _6895;
  float _6898;
  float _6899;
  float _6903;
  int _58[4];
  _72 = (int)(SV_GroupID.x) & 15;
  _73 = (uint)((uint)(_72)) >> 2;
  _81 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _82 = _81.x;
  _83 = _81.y;
  _84 = _81.z;
  _85 = _81.w;
  _58[0] = _82;
  _58[1] = _83;
  _58[2] = _84;
  _58[3] = _85;
  _91 = _58[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _95 = select((((int)(SV_GroupID.x) & 16) == 0), _91, ((uint)((uint)(_91)) >> 16));
  _101 = (uint)((uint)((uint)((int)((int)(_72) - (int)((int)(_73) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_95)) << 5)) & 8160));
  _103 = (uint)((uint)((uint)((int)(_73) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_95)) >> 3) & 8160));
  _104 = (float)((uint)((uint)(_101)));
  _105 = (float)((uint)((uint)(_103)));
  _106 = _104 + 0.5f;
  _107 = _105 + 0.5f;
  _109 = _bufferSizeAndInvSize.z;
  _110 = _bufferSizeAndInvSize.w;
  _111 = _106 * _109;
  _112 = _107 * _110;
  _114 = __3__36__0__0__g_depth.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_depth_load]
  _117 = __3__36__0__0__g_stencil.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _119 = _117.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _121 = _nearFarProj.x;
  _122 = max(1e-07f, _114.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _123 = _121 / _122;
  _128 = or(or((_114.x < 1e-07f), (_114.x == 1.0f)), (_119 == 10));
  _129 = (float)((bool)(_128));
  _130 = QuadReadLaneAt(_129, 0);
  _131 = !(_130 == 0.0f);
  _132 = QuadReadLaneAt(_129, 1);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_129, 2);
  _135 = !(_134 == 0.0f);
  _136 = QuadReadLaneAt(_129, 3);
  _137 = !(_136 == 0.0f);
  if (!and(and(and(_131, _133), _135), _137)) {
    _144 = or(or(or(_131, _133), _135), _137);
    _146 = __3__36__0__0__g_baseColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _152 = __3__36__0__0__g_normal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_normal_load]
    _161 = half(((float)((uint)((uint)(((uint)((uint)(_146.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _165 = half(((float)((uint)((uint)(_146.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _170 = half(((float)((uint)((uint)(((uint)((uint)(_146.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _174 = half(((float)((uint)((uint)(_146.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _179 = half(((float)((uint)((uint)(((uint)((uint)(_146.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _183 = half(((float)((uint)((uint)(_146.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _186 = (uint)((_152.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _187 = (_186 == 1);
    _188 = (_186 == 3);
    _198 = (saturate(_152.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _199 = (saturate(_152.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _200 = (saturate(_152.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _202 = rsqrt(dot(float3(_198, _199, _200), float3(_198, _199, _200)));  // [sem: invLength]
    _206 = half(_202 * _198);
    _207 = half(_202 * _199);
    _208 = half(_200 * _202);
    _210 = _117.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_210 == 24)) {
      _224 = ((half)(_179 * 2.0h)) + -1.0h;
      _225 = ((half)(_183 * 2.0h)) + -1.0h;
      _230 = float(_224 + _225) * 0.5f;
      _231 = float(_224 - _225) * 0.5f;
      _235 = (1.0f - abs(_230)) - abs(_231);
      _237 = rsqrt(dot(float3(_230, _231, _235), float3(_230, _231, _235)));  // [sem: invLength]
      _244 = float(_206);
      _245 = float(_207);
      _246 = float(_208);
      _248 = select((_208 >= 0.0h), 1.0f, -1.0f);
      _251 = -0.0f - (1.0f / (_248 + _246));
      _252 = _245 * _251;
      _253 = _252 * _244;
      _254 = _248 * _244;
      _261 = float(half(_237 * _230));
      _262 = float(half(_237 * _231));
      _263 = float(half(_237 * _235));
      _279 = (half)(half(((float)((uint)((uint)(_146.z & 255)))) * 0.003921569f));
      _280 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_146.z)) >> 8) & 255)))) * 0.003921569f));
      _281 = (half)(half(mad(_263, _244, mad(_262, _253, (_261 * (((_254 * _244) * _251) + 1.0f))))));
      _282 = (half)(half(mad(_263, _245, mad(_262, ((_252 * _245) + _248), ((_261 * _248) * _253)))));
      _283 = (half)(half(mad(_263, _246, mad(_262, (-0.0f - _245), (-0.0f - (_254 * _261))))));
    } else {
      _279 = _183;
      _280 = _179;
      _281 = _206;
      _282 = _207;
      _283 = _208;
    }
    _285 = rsqrt((half)(dot(half3(_281, _282, _283), half3(_281, _282, _283))));  // [sem: invLength]
    _286 = _285 * _281;
    _287 = _285 * _282;
    _288 = _285 * _283;
    _292 = saturate((half)(_161 * _161));  // [sem: expr_sat]
    _293 = saturate((half)(_165 * _165));  // [sem: expr_sat]
    _294 = saturate((half)(_170 * _170));  // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_293 * 0.3395996h)) + ((half)(_292 * 0.61328125h)))) + ((half)(_294 * 0.04736328h))));
    _311 = saturate((half)(((half)(((half)(_293 * 0.9165039h)) + ((half)(_292 * 0.07019043h)))) + ((half)(_294 * 0.013450623h))));
    _312 = saturate((half)(((half)(((half)(_293 * 0.109558105h)) + ((half)(_292 * 0.020614624h)))) + ((half)(_294 * 0.8696289h))));
    bool __defer_278_511 = false;
    if ((uint)((int)(_119) + (int)(-65)) < (uint)2) {
      _512 = _174;
      _513 = _206;
      _514 = _207;
      _515 = _208;
      __defer_278_511 = true;
    } else {
      _317 = (_119 == 29);
      _319 = select(or((_119 == 24), _317), 0.0f, _174);
      if (_317) {
        _322 = _frameNumber.x;
        _325 = _bufferSizeAndInvSize.x;
        _337 = (uint)((uint)((_325 * ((float)((int)(_103)))) + ((float)((int)(_101))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_322)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_322)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_322)) >> 5) + (int)(-939442524))));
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
        _499 = (int)(min(max(((((saturate(1.0f - (_123 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_470)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_325 * 0.5f) + -2.0f)));
        _500 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_481 * 0.5f) + -2.0f)));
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
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
      _529 = _111;
      _530 = _112;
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
    _577 = (max(0.0f, (_123 + -1.0f)) * 0.05f) * _576;
    _582 = max(0.0f, (abs(_123 - _560) - _577));
    _583 = max(0.0f, (abs(_123 - _561) - _577));
    _584 = max(0.0f, (abs(_123 - _562) - _577));
    _585 = max(0.0f, (abs(_123 - _563) - _577));
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _585 * _585;
    _590 = _538 & 127;
    _591 = _542 & 127;
    _592 = _546 & 127;
    _593 = _550 & 127;
    bool __defer_522_638 = false;
    if ((uint)_119 > (uint)11) {
      if (!or((_119 == 40), or(((uint)_119 < (uint)21), (_119 == 107)))) {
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
      _642 = (_119 == 29);
    }
    _644 = _123 * _123;
    _649 = (_644 * 0.2f) + 1.0f;
    _651 = select(_642, -7.213475f, -72.13475f) * (1.0f / ((select(_642, 0.05f, 0.01f) * _644) + 1.0f));
    _678 = or((_210 == 66), (_119 == 52));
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
    _807 = (_119 == 29);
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
      _872 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
      _873 = abs(((((float)((int)(_103))) * 0.5f) + -0.25f) - ((float)((int)(_528))));
    } else {
      _861 = _frameNumber.x;
      _872 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(_861 & 1))))) * 0.5f);
      _873 = (((float)((uint)((uint)((uint)((uint)(_103)) - (uint)((uint)((uint)(_528)) << 1)) - (uint)((uint)(((uint)((uint)(_861)) >> 1) & 1))))) * 0.5f);
    }
    _874 = saturate(_872);  // [sem: _872_sat]
    _875 = saturate(_873);  // [sem: _873_sat]
    _876 = 1.0f - _874;
    _877 = 1.0f - _875;
    _878 = _877 * _876;
    _879 = _877 * _874;
    _880 = _876 * _875;
    _881 = _875 * _874;
    _890 = and((_119 != 29), and((_841 == 0.0f), and((_838 == 0.0f), and((_832 == 0.0f), (_835 == 0.0f)))));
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
    _1034 = or(((uint)((int)(_119) + (int)(-27)) < (uint)2), or((_119 == 26), or(((uint)((int)(_119) + (int)(-105)) < (uint)2), _188)));
    _1036 = (_111 * 2.0f) + -1.0f;
    _1038 = 1.0f - (_112 * 2.0f);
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
    _1074 = mad(_1053, _122, mad(_1048, _1038, (_1043 * _1036))) + _1058;
    _1075 = (mad(_1050, _122, mad(_1045, _1038, (_1040 * _1036))) + _1055) / _1074;
    _1076 = (mad(_1051, _122, mad(_1046, _1038, (_1041 * _1036))) + _1056) / _1074;
    _1077 = (mad(_1052, _122, mad(_1047, _1038, (_1042 * _1036))) + _1057) / _1074;
    _1079 = rsqrt(dot(float3(_1075, _1076, _1077), float3(_1075, _1076, _1077)));  // [sem: invLength]
    _1080 = _1079 * _1075;
    _1081 = _1079 * _1076;
    _1082 = _1079 * _1077;
    _1083 = (_119 == 33);
    _1085 = (_119 == 53);
    _1089 = (_119 == 54);
    if (or(or(_1089, or((_210 == 64), or(_1085, or(_1083, _678)))), or((_119 == 55), _1034))) {
      _1096 = __3__36__0__0__g_character.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_character_load]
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
          _1148 = _119;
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
      _1148 = _119;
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
        if (!(_1166 > (frac(frac(dot(float2(((_1163 * 32.665f) + _104), ((_1163 * 11.815f) + _105)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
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
    bool __defer_1594_1657 = false;
    if (!(_1600 == 96)) {
      _1650 = (_1600 == 108);
      if ((uint)_1600 > (uint)11) {
        _1655 = ((uint)_1600 < (uint)19);
        if (!((uint)_1600 < (uint)20)) {
          _1658 = _1655;
          _1659 = _1650;
          __defer_1594_1657 = true;
        } else {
          _1662 = _1655;
          _1663 = _1650;
          _1664 = true;
        }
      } else {
        if (!((uint)_1600 > (uint)10)) {
          _1658 = false;
          _1659 = _1650;
          __defer_1594_1657 = true;
        } else {
          _1662 = false;
          _1663 = _1650;
          _1664 = true;
        }
      }
    } else {
      _1658 = false;
      _1659 = true;
      __defer_1594_1657 = true;
    }
    if (__defer_1594_1657) {
      _1662 = _1658;
      _1663 = _1659;
      _1664 = (_1600 == 107);
    }
    _1667 = max(0.02f, float(_280));
    _1669 = (_1600 == 65);
    _1670 = or(_1669, or(_1662, or(_1663, _1664)));
    _1673 = select(_1670, float(_1596), 0.0f);
    _1675 = ((uint)(_1600 & 24) > (uint)23);
    if (_1675) {
      _1677 = (_1600 == 29);
      if (_1677) {
        _1682 = float(saturate(_280));
      } else {
        _1682 = 0.0f;
      }
      _1684 = (uint)((half)(_279 * 255.0h));
      if (_187) {
        _1693 = select(((_1684 & 128) != 0), 1.0f, 0.0f);
        _1694 = (((float)((uint)((uint)(_1684 & 127)))) * 0.007874016f);
      } else {
        _1693 = 0.0f;
        _1694 = 0.0f;
      }
      _1695 = half(_1694);
      _1699 = (_1695 > 0.99902344h);
      _1704 = _1695;
      _1705 = (half)(select(or((_1600 == 24), _1677), 0.010002136f, _280));
      _1706 = (half)(select(_1699, 1.0f, _310));
      _1707 = (half)(select(_1699, 1.0f, _311));
      _1708 = (half)(select(_1699, 1.0f, _312));
      _1709 = _1693;
      _1710 = _1682;
    } else {
      _1704 = (half)(select(_1670, 0.0f, _1596));
      _1705 = _280;
      _1706 = _310;
      _1707 = _311;
      _1708 = _312;
      _1709 = 0.0f;
      _1710 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_119 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1706), float(_1707), float(_1708));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1706 = half(_rndx_fscColor.x);
      _1707 = half(_rndx_fscColor.y);
      _1708 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1711 = _1600 & -2;
    _1712 = (_1711 == 66);
    _1713 = (_1600 == 52);
    _1714 = or(_1713, _1712);
    _1715 = -0.0f - _1080;
    _1716 = -0.0f - _1081;
    _1717 = -0.0f - _1082;
    _1718 = dot(float3(_1715, _1716, _1717), float3(_734, _735, _736));
    if (_1714) {
      _1722 = abs(_1718);
    } else {
      _1722 = _1718;
    }
    _1723 = saturate(_1722);  // [sem: _1722_sat]
    _1724 = _117.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1725 = (_1724 == 0);
    if (_1725) {
      bool __defer_1726_1742 = false;
      if ((uint)_119 > (uint)50) {
        if (!or(((_117.x & 125) == 105), ((uint)_119 < (uint)68))) {
          __defer_1726_1742 = true;
        } else {
          _1745 = true;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_210 == 14) {
              __defer_1726_1742 = true;
            } else {
              _1745 = true;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              __defer_1726_1742 = true;
            } else {
              _1745 = true;
            }
          }
        } else {
          __defer_1726_1742 = true;
        }
      }
      if (__defer_1726_1742) {
        _1745 = (_119 == 98);
      }
    } else {
      _1745 = true;
    }
    [branch]
    if (_1675) {
      _1754 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_101, _103, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1754 = _114.x;
    }
    _1756 = _projToPrevProj[0].x;
    _1757 = _projToPrevProj[1].x;
    _1758 = _projToPrevProj[3].x;
    _1760 = _projToPrevProj[0].y;
    _1761 = _projToPrevProj[1].y;
    _1762 = _projToPrevProj[3].y;
    _1764 = _projToPrevProj[0].z;
    _1765 = _projToPrevProj[1].z;
    _1766 = _projToPrevProj[3].z;
    _1768 = _projToPrevProj[0].w;
    _1769 = _projToPrevProj[1].w;
    _1770 = _projToPrevProj[3].w;
    _1782 = mad(_1766, _1754, mad(_1762, _1038, (_1758 * _1036))) + _1770;
    if (_1745) {
      _1789 = __3__36__0__0__g_velocity.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1795 = (_1789.x * 2.0f);
      _1796 = (_1789.y * 2.0f);
    } else {
      _1795 = (((mad(_1764, _1754, mad(_1760, _1038, (_1756 * _1036))) + _1768) / _1782) - _1036);
      _1796 = (((mad(_1765, _1754, mad(_1761, _1038, (_1757 * _1036))) + _1769) / _1782) - _1038);
    }
    _1798 = _555 / max(1e-07f, _1754);
    _1799 = _1795 * 0.5f;
    _1800 = _1796 * 0.5f;
    _1801 = _1799 + _111;
    _1802 = _112 - _1800;
    _1810 = select(or(or((_1801 < 0.0f), (_1801 > 1.0f)), or((_1802 < 0.0f), (_1802 > 1.0f))), 1.0f, 0.0f);
    _1812 = _bufferSizeAndInvSize.x;
    _1813 = _bufferSizeAndInvSize.y;
    _1816 = (_1812 * _1801) + -0.5f;
    _1817 = (_1813 * _1802) + -0.5f;
    _1820 = (int)(floor(_1816));
    _1821 = (int)(floor(_1817));
    _1822 = (float)((int)(_1820));
    _1823 = (float)((int)(_1821));
    _1826 = _bufferSizeAndInvSize.z;
    _1827 = _bufferSizeAndInvSize.w;
    _1828 = (_1822 + 0.5f) * _1826;
    _1829 = (_1823 + 0.5f) * _1827;
    _1831 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1828, _1829));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1854 = mad(((uint)((uint)(_1831.w)) >> 24), 16777216, mad(((uint)((uint)(_1831.z)) >> 24), 65536, mad(((uint)((uint)(_1831.y)) >> 24), 256, ((uint)((uint)(_1831.x)) >> 24))));
    if (_1725) {
      bool __defer_1855_1873 = false;
      if ((uint)_119 > (uint)50) {
        if (!or((_119 == 98), or(((_117.x & 125) == 105), ((uint)_119 < (uint)68)))) {
          __defer_1855_1873 = true;
        } else {
          _1884 = 0.0f;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_210 == 14) {
              __defer_1855_1873 = true;
            } else {
              _1884 = 0.0f;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              __defer_1855_1873 = true;
            } else {
              _1884 = 0.0f;
            }
          }
        } else {
          __defer_1855_1873 = true;
        }
      }
      if (__defer_1855_1873) {
        _1875 = _diffViewPosAccurate.x;
        _1876 = _diffViewPosAccurate.y;
        _1877 = _diffViewPosAccurate.z;
        _1879 = _viewDir.x;
        _1880 = _viewDir.y;
        _1881 = _viewDir.z;
        _1884 = dot(float3(_1879, _1880, _1881), float3(_1875, _1876, _1877));
      }
    } else {
      _1884 = 0.0f;
    }
    _1890 = _screenPercentage.x;
    _1891 = _screenPercentage.y;
    _1892 = _1890 * 2.0f;
    _1893 = _1892 * abs(_111 + -0.5f);
    _1894 = _1891 * 2.0f;
    _1895 = _1894 * abs(_112 + -0.5f);
    _1899 = sqrt(dot(float2(_1893, _1895), float2(_1893, _1895)) + 1.0f) * _1798;
    _1916 = _1892 * abs(_1801 + -0.5f);
    _1917 = _1894 * abs(_1802 + -0.5f);
    _1920 = sqrt(dot(float2(_1916, _1917), float2(_1916, _1917)) + 1.0f);
    _1935 = or(_641, ((uint)((int)(_1600) + (int)(-97)) < (uint)2));
    _1937 = _1798 * _1798;
    _1939 = (_1937 * select(_1935, 0.5f, 0.2f)) + 1.0f;
    _1943 = ((uint)((int)(_1600) + (int)(-51)) < (uint)17);
    if (_1943) {
      _1946 = _diffViewPosAccurate.x;
      _1947 = _diffViewPosAccurate.y;
      _1948 = _diffViewPosAccurate.z;
      _1962 = (1000.0f - (saturate((float)((bool)((sqrt(((_1946 * _1946) + (_1947 * _1947)) + (_1948 * _1948)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1962 = 50.0f;
    }
    _1968 = select(_1943, 0.0f, ((_576 * 0.1f) * max(0.0f, (_1798 + -1.0f))));
    _1973 = max(0.0f, (abs(_1899 - (_1920 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1831.x & 16777215)))) * 5.960465e-08f))) - _1884))) - _1968));
    _1974 = max(0.0f, (abs(_1899 - (_1920 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1831.y & 16777215)))) * 5.960465e-08f))) - _1884))) - _1968));
    _1975 = max(0.0f, (abs(_1899 - (_1920 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1831.z & 16777215)))) * 5.960465e-08f))) - _1884))) - _1968));
    _1976 = max(0.0f, (abs(_1899 - (_1920 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1831.w & 16777215)))) * 5.960465e-08f))) - _1884))) - _1968));
    _1977 = _1973 * _1973;
    _1978 = _1974 * _1974;
    _1979 = _1975 * _1975;
    _1980 = _1976 * _1976;
    _1982 = (-1.442695f / ((_1937 * 0.1f) + 1.0f)) * select(_1935, 0.2f, _1962);
    _1995 = select((_1977 > _1939), 0.0f, exp2(_1982 * _1977));
    _1996 = select((_1978 > _1939), 0.0f, exp2(_1978 * _1982));
    _1997 = select((_1979 > _1939), 0.0f, exp2(_1979 * _1982));
    _1998 = select((_1980 > _1939), 0.0f, exp2(_1980 * _1982));
    if (!_1675) {
      _2000 = _1854 & 127;
      _2001 = _1854 & 32512;
      _2002 = _1854 & 8323072;
      _2003 = _1854 & 2130706432;
      _2025 = ((uint)((int)(_2000) + (int)(-51)) < (uint)17);
      _2027 = ((uint)((uint)(_1854)) >> 8) & 127;
      _2029 = ((uint)((int)(_2027) + (int)(-51)) < (uint)17);
      _2031 = ((uint)((uint)(_1854)) >> 16) & 127;
      _2033 = ((uint)((int)(_2031) + (int)(-51)) < (uint)17);
      _2035 = ((uint)((uint)(_1854)) >> 24) & 127;
      _2037 = ((uint)((int)(_2035) + (int)(-51)) < (uint)17);
      _2050 = ((uint)((int)(_119) + (int)(-51)) < (uint)17);
      _2052 = or((_1724 != 0), _2050);
      _2061 = (_1600 == 6);
      _2083 = ((uint)((int)(_1600) + (int)(-105)) < (uint)3);
      _2141 = (_1995 * ((float)((bool)(and(or(_678, and((_2000 != 52), ((_1854 & 126) != 66))), (!or((_2052 ^ or(((_1854 & 128) != 0), _2025)), or((_2061 ^ (_2000 == 6)), or((_2050 ^ _2025), (_2083 ^ or((_2000 == 107), ((uint)((int)(_2000) + (int)(-105)) < (uint)2))))))))))));
      _2142 = (_1996 * ((float)((bool)(and(or(_678, and((_2001 != 13312), ((_1854 & 32256) != 16896))), (!or((_2052 ^ or(((_1854 & 32768) != 0), _2029)), or((_2061 ^ (_2001 == 1536)), or((_2050 ^ _2029), (_2083 ^ or(((_1854 & 32000) == 26880), (_2001 == 27136))))))))))));
      _2143 = (_1997 * ((float)((bool)(and(or(_678, and((_2002 != 3407872), ((_1854 & 8257536) != 4325376))), (!or((_2052 ^ or(((_1854 & 8388608) != 0), _2033)), or((_2061 ^ (_2002 == 393216)), or((_2050 ^ _2033), (_2083 ^ or(((_1854 & 8192000) == 6881280), (_2002 == 6946816))))))))))));
      _2144 = (_1998 * ((float)((bool)(and(or(_678, and((_2003 != 872415232), ((_1854 & 2113929216) != 1107296256))), (!or((_2052 ^ or(((int)_1854 < (int)0), _2037)), or((_2061 ^ (_2003 == 100663296)), or((_2050 ^ _2037), (_2083 ^ or(((_1854 & 2097152000) == 1761607680), (_2003 == 1778384896))))))))))));
      _2145 = ((int)(uint)((int)(or(or((_2003 == 671088640), ((uint)((int)(_2035) + (int)(-12)) < (uint)9)), or(or((_2002 == 2621440), ((uint)((int)(_2031) + (int)(-12)) < (uint)9)), or(or((_2000 == 40), ((uint)((int)(_2000) + (int)(-12)) < (uint)9)), or((_2001 == 10240), ((uint)((int)(_2027) + (int)(-12)) < (uint)9))))))));
    } else {
      _2141 = _1995;
      _2142 = _1996;
      _2143 = _1997;
      _2144 = _1998;
      _2145 = 0;
    }
    _2147 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1828, _1829));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2166 = min(1.0f, ((((float)((uint)((uint)(_2147.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2167 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2168 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2170 = rsqrt(dot(float3(_2166, _2167, _2168), float3(_2166, _2167, _2168)));  // [sem: invLength]
    _2175 = saturate(dot(float3(_734, _735, _736), float3((_2170 * _2166), (_2170 * _2167), (_2170 * _2168))));  // [sem: expr_sat]
    _2190 = min(1.0f, ((((float)((uint)((uint)(_2147.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2191 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2192 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2194 = rsqrt(dot(float3(_2190, _2191, _2192), float3(_2190, _2191, _2192)));  // [sem: invLength]
    _2199 = saturate(dot(float3(_734, _735, _736), float3((_2194 * _2190), (_2194 * _2191), (_2194 * _2192))));  // [sem: expr_sat]
    _2214 = min(1.0f, ((((float)((uint)((uint)(_2147.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2215 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2216 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2218 = rsqrt(dot(float3(_2214, _2215, _2216), float3(_2214, _2215, _2216)));  // [sem: invLength]
    _2223 = saturate(dot(float3(_734, _735, _736), float3((_2218 * _2214), (_2218 * _2215), (_2218 * _2216))));  // [sem: expr_sat]
    _2238 = min(1.0f, ((((float)((uint)((uint)(_2147.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2239 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2240 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2147.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2242 = rsqrt(dot(float3(_2238, _2239, _2240), float3(_2238, _2239, _2240)));  // [sem: invLength]
    _2247 = saturate(dot(float3(_734, _735, _736), float3((_2242 * _2238), (_2242 * _2239), (_2242 * _2240))));  // [sem: expr_sat]
    _2250 = select(or(_1713, or(_1712, _1935)), 0.01f, 1.0f);
    _2267 = _1816 - _1822;
    _2268 = _1817 - _1823;
    _2269 = 1.0f - _2267;
    _2270 = 1.0f - _2268;
    _2275 = (_2269 * _2268) * _2141;
    _2277 = (_2268 * _2267) * _2142;
    _2279 = (_2270 * _2267) * _2143;
    _2281 = (_2270 * _2269) * _2144;
    _2283 = saturate(select(_1675, 1.0f, (pow(_2223, _2250))) * _2275);  // [sem: expr_sat]
    _2284 = saturate(select(_1675, 1.0f, (pow(_2247, _2250))) * _2277);  // [sem: expr_sat]
    _2285 = saturate(select(_1675, 1.0f, (pow(_2199, _2250))) * _2279);  // [sem: expr_sat]
    _2286 = saturate(select(_1675, 1.0f, (pow(_2175, _2250))) * _2281);  // [sem: expr_sat]
    _2289 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2290 = WaveReadLaneFirst(_2289);
    [branch]
    if (!(_2290 == 0)) {
      _2298 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_101) >> 5), ((int)(_103) >> 5), 0)))).x) & 4;
      _2300 = (uint)((uint)(_2298)) >> 2;
      if (!(_2298 == 0)) {
        _2308 = max((saturate(dot(float3(_1610, _1611, _1612), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1810);
        _2309 = _2300;
      } else {
        _2308 = _1810;
        _2309 = _2300;
      }
    } else {
      _2308 = _1810;
      _2309 = 0;
    }
    _2311 = _temporalReprojectionParams.w;
    _2313 = _environmentLightingHistory[1].w;
    _2316 = _renderParams.y;
    _2319 = saturate(max(_2308, ((_2313 + _2311) + _2316)));  // [sem: expr_sat]
    _2320 = (uint)((uint)(_1821)) + (uint)(1);
    _2322 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1820, _2320, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2327 = (uint)((uint)(_1820)) + (uint)(1);
    _2328 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2327, _2320, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2333 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2327, _1821, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2338 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1820, _1821, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2343 = dot(float4(_2283, _2284, _2285, _2286), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2352 = saturate(dot(float4(_2283, _2284, _2285, _2286), float4(float(_2322.w), float(_2328.w), float(_2333.w), float(_2338.w))) * (1.0f / max(1.0f, _2343)));
    _2357 = sqrt((_1796 * _1796) + (_1795 * _1795)) * 50.0f;
    if (_1943) {
      _2366 = saturate(1.0f - _2357);  // [sem: expr_sat]
    } else {
      _2366 = (1.0f - (saturate(_2357) * 0.5f));  // [sem: expr_sat]
    }
    _2368 = _bufferSizeAndInvSize.w;
    _2370 = max(1.0f, (_2368 * 2160.0f));
    _2373 = min(31.0f, ((_2366 * 15.0f) * _2370));
    _2374 = (_1600 == 29);
    if (_2374) {
      _2378 = min(2.0f, _2373);
    } else {
      _2378 = _2373;
    }
    _2379 = (_1600 == 24);
    _2380 = select(_2379, 1.0f, _2352);
    _2383 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_111, _112), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2388 = saturate(_2383.w);  // [sem: expr_sat]
    _2391 = 1.0f / max(1e-06f, _2343);
    _2393 = _2391 * _2283;
    _2394 = _2391 * _2284;
    _2395 = _2391 * _2285;
    _2396 = _2391 * _2286;
    if (!((_2391 * _2343) == 0.0f)) {
      _2406 = _renderParams.z;
      _2411 = saturate(saturate(max(_2319, (1.0f / ((saturate((_2380 * _2380) * 4.0f) * _2378) + 1.0f))) + _2406));  // [sem: expr_sat]
    } else {
      _2411 = 1.0f;  // [sem: expr_sat]
    }
    _2452 = _exposure4.x;
    _2453 = 1.0f / _2452;
    _2454 = _exposure4.y;
    _2470 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2396 * float(_2338.x)) + ((_2395 * float(_2333.x)) + ((_2393 * float(_2322.x)) + (_2394 * float(_2328.x))))))) * _2454)))));
    _2471 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2396 * float(_2338.y)) + ((_2395 * float(_2333.y)) + ((_2393 * float(_2322.y)) + (_2394 * float(_2328.y))))))) * _2454)))));
    _2472 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2396 * float(_2338.z)) + ((_2395 * float(_2333.z)) + ((_2393 * float(_2322.z)) + (_2394 * float(_2328.z))))))) * _2454)))));
    bool __defer_2410_2502 = false;
    bool __defer_2410_2497 = false;
    if (_2316 == 0.0f) {
      if (_1712) {
        _2503 = _2470;
        _2504 = _2471;
        _2505 = _2472;
        _2506 = _2411;
        __defer_2410_2502 = true;
      } else {
        if (!_1713) {
          _2477 = dot(float3(_2470, _2471, _2472), float3(0.212671f, 0.71516f, 0.072169f));
          _2493 = ((min(_2477, _2383.y) / max(1e-06f, _2477)) * _2388) + saturate(1.0f - _2388);
          _2498 = saturate(((_2388 * 0.5f) * saturate(((_2383.x - _2477) * 2.0f) / max(1e-06f, _2383.x))) + _2411);  // [sem: expr_sat]
          _2499 = (_2493 * _2470);
          _2500 = (_2493 * _2471);
          _2501 = (_2493 * _2472);
        } else {
          _2498 = _2411;  // [sem: expr_sat]
          _2499 = _2470;
          _2500 = _2471;
          _2501 = _2472;
        }
        __defer_2410_2497 = true;
      }
    } else {
      _2498 = _2411;  // [sem: expr_sat]
      _2499 = _2470;
      _2500 = _2471;
      _2501 = _2472;
      __defer_2410_2497 = true;
    }
    if (__defer_2410_2497) {
      if (!_2379) {
        _2503 = _2499;
        _2504 = _2500;
        _2505 = _2501;
        _2506 = _2498;
        __defer_2410_2502 = true;
      } else {
        _2510 = _2499;
        _2511 = _2500;
        _2512 = _2501;
        _2513 = _2498;
        _2514 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2410_2502) {
      _2510 = _2503;
      _2511 = _2504;
      _2512 = _2505;
      _2513 = _2506;
      _2514 = saturate(_2352 + 0.0625f);  // [sem: expr_sat]
    }
    _2521 = (_2513 * (_1610 - _2510)) + _2510;
    _2522 = (_2513 * (_1611 - _2511)) + _2511;
    _2523 = (_2513 * (_1612 - _2512)) + _2512;
    __3__38__0__1__g_diffuseResultUAV[int2(_101, _103)] = float4((half)(half(_2521)), (half)(half(_2522)), (half)(half(_2523)), (half)(half(_2514)));
    _2531 = float(_1706);
    _2532 = float(_1707);
    _2533 = float(_1708);
    if ((_1600 & -5) == 51) {
      _2540 = saturate(((_2532 + _2531) + _2533) * 1.2f);  // [sem: expr_sat]
    } else {
      _2540 = 1.0f;  // [sem: expr_sat]
    }
    _2541 = float(_1704);
    _2547 = (0.7f / min(max(max(max(_2531, _2532), _2533), 0.01f), 0.7f)) * _2540;
    _2557 = (((_2547 * _2531) + -0.04f) * _2541) + 0.04f;
    _2558 = (((_2547 * _2532) + -0.04f) * _2541) + 0.04f;
    _2559 = (((_2547 * _2533) + -0.04f) * _2541) + 0.04f;
    _2560 = select(_1675, 1.0f, ((((float(_1621.y) * _934) + (float(_1614.y) * _933)) + (float(_1630.y) * _935)) + (float(_1639.y) * _936)));
    if (!_1675) {
      _2565 = saturate(1.0f - _1646);  // [sem: expr_sat]
    } else {
      _2565 = 1.0f;  // [sem: expr_sat]
    }
    _2571 = or((_1600 == 98), or((_1600 == 108), (_1711 == 96)));
    if (!_2571) {
      bool __branch_chain_2572;
      if ((uint)((int)(_1600) + (int)(-105)) < (uint)2) {
        _2579 = _187;
        __branch_chain_2572 = true;
      } else {
        if (!((uint)((int)(_1600) + (int)(-11)) < (uint)9)) {
          _2579 = false;
          __branch_chain_2572 = true;
        } else {
          _2622 = 0.0h;
          _2623 = _1600;
          _2624 = 0.0f;
          _2625 = 0.0f;
          _2626 = 0.0f;
          __branch_chain_2572 = false;
        }
      }
      if (__branch_chain_2572) {
        _2581 = or((_1600 == 107), _2579);
        _2584 = select(_2581, 0.0f, _1704);
        if (or(_2581, (!_1669))) {
          bool __defer_2585_2604 = false;
          if (!(_1600 == 33)) {
            if (_1600 == 53) {
              if (!((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2585_2604 = true;
              } else {
                _2622 = _2584;
                _2623 = 51;
                _2624 = 0.0f;
                _2625 = 0.0f;
                _2626 = 0.0f;
              }
            } else {
              if (_1600 == 54) {
                _2622 = _2584;
                _2623 = select(((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2624 = 0.0f;
                _2625 = 0.0f;
                _2626 = 0.0f;
              } else {
                _2622 = _2584;
                _2623 = _1600;
                _2624 = 0.0f;
                _2625 = 0.0f;
                _2626 = 0.0f;
              }
            }
          } else {
            __defer_2585_2604 = true;
          }
          if (__defer_2585_2604) {
            _2607 = (uint)((_1104 * 255.0f) + 0.5f);
            _2609 = ((uint)((uint)(_2607)) >> 5) & 7;
            if (!(_2609 == 0)) {
              _2616 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2609) + (int)(1)))];
              _2617 = _2616.x;
              _2618 = _2616.y;
              _2622 = _2584;
              _2623 = _1600;
              _2624 = min((1.0f - _2618), _2617);
              _2625 = (((float)((uint)((uint)(_2607 & 31)))) * 0.032258064f);
              _2626 = _2617;
            } else {
              _2622 = _2584;
              _2623 = _1600;
              _2624 = 0.0f;
              _2625 = 0.0f;
              _2626 = 0.0f;
            }
          }
        } else {
          _2622 = 0.0h;
          _2623 = 65;
          _2624 = 0.0f;
          _2625 = 0.0f;
          _2626 = 0.0f;
        }
      }
    } else {
      _2622 = 0.0h;
      _2623 = _1600;
      _2624 = 0.0f;
      _2625 = 0.0f;
      _2626 = 0.0f;
    }
    _2627 = float(_1705);
    _2628 = max(0.1f, _2627);
    _2632 = (_1077 * _1077) + (_1075 * _1075);
    _2635 = sqrt(_2632 + (_1076 * _1076)) * 2.0f;
    [branch]
    if (_1705 < 0.099975586h) {
      _2644 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x);
    } else {
      _2644 = min(1000.0f, _2635);
    }
    _2647 = _nearFarProj.x;
    _2648 = _2647 / (_2644 + _123);
    _2650 = _projToPrevProj[0].x;
    _2651 = _projToPrevProj[1].x;
    _2652 = _projToPrevProj[3].x;
    _2654 = _projToPrevProj[0].y;
    _2655 = _projToPrevProj[1].y;
    _2656 = _projToPrevProj[3].y;
    _2658 = _projToPrevProj[0].z;
    _2659 = _projToPrevProj[1].z;
    _2660 = _projToPrevProj[3].z;
    _2662 = _projToPrevProj[0].w;
    _2663 = _projToPrevProj[1].w;
    _2664 = _projToPrevProj[3].w;
    _2666 = mad(_2654, _1038, (_2650 * _1036));
    _2670 = mad(_2655, _1038, (_2651 * _1036));
    _2674 = mad(_2656, _1038, (_2652 * _1036));
    _2676 = mad(_2660, _2648, _2674) + _2664;
    _2684 = mad(_2660, _114.x, _2674) + _2664;
    _2685 = (mad(_2658, _114.x, _2666) + _2662) / _2684;
    _2686 = (mad(_2659, _114.x, _2670) + _2663) / _2684;
    _2687 = _2685 - _1036;
    _2688 = _2686 - _1038;
    _2689 = ((mad(_2658, _2648, _2666) + _2662) / _2676) - _2685;
    _2690 = ((mad(_2659, _2648, _2670) + _2663) / _2676) - _2686;
    _2697 = _renderParams.y;
    _2699 = _2623 & -2;
    _2702 = (_2623 == 29);
    _2704 = select(or(_2702, or((_2699 == 24), (_2697 > 0.0f))), 1.0f, _2560);
    _2705 = _2704 * ((((_997.x * _934) + (_990.x * _933)) + (_1007.x * _935)) + (_1017.x * _936));
    _2706 = _2704 * ((((_997.y * _934) + (_990.y * _933)) + (_1007.y * _935)) + (_1017.y * _936));
    _2707 = _2704 * ((((_997.z * _934) + (_990.z * _933)) + (_1007.z * _935)) + (_1017.z * _936));
    _2708 = float(_2622);
    _2710 = _cavityParams.y;
    _2713 = min(max((_2710 + -1.0f), 0.0f), 2.0f);
    _2739 = saturate(saturate(1.0f - (((_2708 * _123) / max(0.001f, _1723)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2713 * 0.075f)) + max(0.02f, _2627)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2708) * 0.75f)));
    if (_2623 == 64) {
      _2748 = ((saturate(_123 * 0.25f) * (_2739 + -0.39990234f)) + 0.39990234f);
    } else {
      _2748 = _2739;
    }
    _2750 = (_2713 * 16.0f) + 16.0f;
    _2756 = select((_2713 > 1.0f), 0.0f, saturate((1.0f / _2750) * (_123 - _2750)));
    if (_2623 == 105) {
      _2767 = 1.0f;
      _2771 = select((_2623 == 65), 0.0f, _2767);
    } else {
      if (!((uint)(_2623 & 24) > (uint)23)) {
        _2767 = select((_2623 == 107), 1.0f, ((_2756 + _2748) - (_2756 * _2748)));
        _2771 = select((_2623 == 65), 0.0f, _2767);
      } else {
        _2771 = 0.0f;
      }
    }
    _2773 = _lightingParams.y;
    _2777 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    _2781 = saturate(1.0f - (select((_2773 == 0.0f), 0.0f, _2771) * _2777)) * saturate(sqrt((_2690 * _2690) + (_2689 * _2689)));
    bool __defer_2770_2792 = false;
    if ((uint)_2623 > (uint)50) {
      if ((uint)_2623 < (uint)68) {
        if (or((_2623 == 52), (_2699 == 66))) {
          __defer_2770_2792 = true;
        } else {
          _2795 = _2628;
        }
      } else {
        _2795 = _2628;
      }
    } else {
      if (_2699 == 66) {
        __defer_2770_2792 = true;
      } else {
        _2795 = _2628;
      }
    }
    if (__defer_2770_2792) {
      _2795 = max(0.9f, _2628);
    }
    _2796 = _2795 * _2795;
    _2797 = _2796 * _2796;
    _2810 = (((_2797 * _2223) - _2223) * _2223) + 1.0f;
    _2811 = (((_2797 * _2247) - _2247) * _2247) + 1.0f;
    _2812 = (((_2797 * _2199) - _2199) * _2199) + 1.0f;
    _2813 = (((_2797 * _2175) - _2175) * _2175) + 1.0f;
    _2830 = select(_2702, 1.0f, saturate((_2797 / (_2810 * _2810)) * _2223));
    _2831 = select(_2702, 1.0f, saturate((_2797 / (_2811 * _2811)) * _2247));
    _2832 = select(_2702, 1.0f, saturate((_2797 / (_2812 * _2812)) * _2199));
    _2833 = select(_2702, 1.0f, saturate((_2797 / (_2813 * _2813)) * _2175));
    _2853 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2327, _2320, 0))).x) * saturate(_2277)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1820, _2320, 0))).x) * saturate(_2275))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2327, _1821, 0))).x) * saturate(_2279))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1820, _1821, 0))).x) * saturate(_2281));
    _2862 = 1.0f - _1723;
    _2869 = exp2(log2(saturate(max(((1.0f - _2628) * 0.75f), _2862))) * 0.1f);
    _2871 = (_2628 * _2628) + 1.001f;
    _2887 = select(_2702, 1.0f, saturate((_2370 * _2370) * exp2(((((_2781 * 40.0f) * ((_2869 + _2871) / (_2871 - _2869))) + 1.0f) * 0.5f) * log2(saturate(_2628 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2623)) + (uint)(-12))) < (uint)9), or((_2145 != 0), (_2623 == 40)))) {
      _2901 = ((saturate(_123 * 0.005f) * (_2887 + -1.0f)) + 1.0f);
      _2902 = false;
      _2903 = max(0.25f, _2853);
    } else {
      _2901 = _2887;
      _2902 = true;
      _2903 = _2853;
    }
    _2904 = _1795 - _2687;
    _2905 = _1796 - _2688;
    _2907 = ((uint)((int)((uint)((uint)(_2623)) + (uint)(-51))) < (uint)17);
    if (or(_2907, and(_1745, _2902))) {
      _2920 = (31.0f - (saturate(sqrt((_2905 * _2905) + (_2904 * _2904)) * 200.0f) * 24.0f));
    } else {
      _2920 = 63.0f;
    }
    _2925 = (_2628 * 3.0f) * saturate(1.0f - (_2781 * 20.0f));
    if (_2907) {
      _2929 = max(3.0f, _2925);
    } else {
      _2929 = _2925;
    }
    _2939 = _renderParams.z;
    if (_2939 > 0.0f) {
      _2946 = saturate((_2781 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2946 = 0.0f;  // [sem: expr_sat]
    }
    _2947 = max(max(saturate(_2319), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2929, ((_2903 * _2901) * _2920)) + 1.0f)))))), _2946);
    _2948 = _2623 & 24;
    _2949 = (_2948 == 24);
    [branch]
    if (_2949) {
      _2956 = _bufferSizeAndInvSize.x;
      _2957 = _bufferSizeAndInvSize.y;
      _2960 = (_2956 * ((_2687 * 0.5f) + _111)) + -0.5f;
      _2961 = (_2957 * (_112 - (_2688 * 0.5f))) + -0.5f;
      _2964 = (int)(floor(_2960));
      _2965 = (int)(floor(_2961));
      _2966 = (float)((int)(_2964));
      _2967 = (float)((int)(_2965));
      _2968 = _2960 - _2966;
      _2969 = _2961 - _2967;
      _2970 = 1.0f - _2968;
      _2971 = 1.0f - _2969;
      _2972 = _2971 * _2970;
      _2973 = _2971 * _2968;
      _2974 = _2970 * _2969;
      _2975 = _2969 * _2968;
      [branch]
      if (_2702) {
        _2978 = _bufferSizeAndInvSize.w;
        _2981 = _bufferSizeAndInvSize.z;
        _2997 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2966 + 0.5f) * _2981), ((_2967 + 0.5f) * _2978)));
        _3004 = mad(_2997.w, 16777216, mad(_2997.z, 65536, mad(_2997.y, 256, _2997.x)));
        _3033 = saturate(((float)((bool)(and(((uint)(_3004 & 24) > (uint)23), ((_3004 & 127) != 24))))) * saturate((_2830 * _2141) * _2974));
        _3034 = saturate(((float)((bool)(and(((uint)(_3004 & 6144) > (uint)5888), ((_3004 & 32512) != 6144))))) * saturate((_2831 * _2142) * _2975));
        _3035 = saturate(((float)((bool)(and(((uint)(_3004 & 1572864) > (uint)1507328), ((_3004 & 8323072) != 1572864))))) * saturate((_2832 * _2143) * _2973));
        _3036 = saturate(((float)((bool)(and(((uint)(_3004 & 402653184) > (uint)385875968), ((_3004 & 2130706432) != 402653184))))) * saturate((_2833 * _2144) * _2972));
        _3060 = max(saturate(min(max(((_1710 / ((_644 * 0.005f) + 1.0f)) + (_2781 * 500.0f)), 0.03125f), 0.5f) + _2947), saturate(1.0f - dot(float4(_3033, _3034, _3035, _3036), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3061 = _2964;
        _3062 = _2965;
        _3063 = _3033;  // [sem: expr_sat]
        _3064 = _3034;  // [sem: expr_sat]
        _3065 = _3035;  // [sem: expr_sat]
        _3066 = _3036;  // [sem: expr_sat]
      } else {
        _3060 = (saturate((sqrt((_2688 * _2688) + (_2687 * _2687)) * 50.0f) + 0.125f) * 0.875f);
        _3061 = _2964;
        _3062 = _2965;
        _3063 = _2974;  // [sem: expr_sat]
        _3064 = _2975;  // [sem: expr_sat]
        _3065 = _2973;  // [sem: expr_sat]
        _3066 = _2972;  // [sem: expr_sat]
      }
    } else {
      _3060 = _2947;
      _3061 = _1820;
      _3062 = _1821;
      _3063 = saturate(_2830 * _2275);  // [sem: expr_sat]
      _3064 = saturate(_2831 * _2277);  // [sem: expr_sat]
      _3065 = saturate(_2832 * _2279);  // [sem: expr_sat]
      _3066 = saturate(_2833 * _2281);  // [sem: expr_sat]
    }
    _3067 = (uint)((uint)(_3062)) + (uint)(1);
    _3069 = __3__36__0__0__g_specularResultPrev.Load(int3(_3061, _3067, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3082 = ((float)((bool)(!(_2949 ^ ((half)(_3069.w) < 0.0h))))) * _3063;
    _3088 = (uint)((uint)(_3061)) + (uint)(1);
    _3089 = __3__36__0__0__g_specularResultPrev.Load(int3(_3088, _3067, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3102 = ((float)((bool)(!(_2949 ^ ((half)(_3089.w) < 0.0h))))) * _3064;
    _3112 = __3__36__0__0__g_specularResultPrev.Load(int3(_3088, _3062, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3125 = ((float)((bool)(!(_2949 ^ ((half)(_3112.w) < 0.0h))))) * _3065;
    _3135 = __3__36__0__0__g_specularResultPrev.Load(int3(_3061, _3062, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3148 = ((float)((bool)(!(_2949 ^ ((half)(_3135.w) < 0.0h))))) * _3066;
    _3166 = -0.0f - min(0.0f, (-0.0f - ((((_3082 * float(_3069.x)) + (_3102 * float(_3089.x))) + (_3125 * float(_3112.x))) + (_3148 * float(_3135.x)))));
    _3167 = -0.0f - min(0.0f, (-0.0f - ((((_3082 * float(_3069.y)) + (_3102 * float(_3089.y))) + (_3125 * float(_3112.y))) + (_3148 * float(_3135.y)))));
    _3168 = -0.0f - min(0.0f, (-0.0f - ((((_3082 * float(_3069.z)) + (_3102 * float(_3089.z))) + (_3125 * float(_3112.z))) + (_3148 * float(_3135.z)))));
    _3177 = max(_3060, select(_2907, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2560) - _2565) * 2.0f))) * 0.25f)));
    if (_2697 == 0.0f) {
      if (and((_2623 != 52), and((_2948 != 24), (_2699 != 66)))) {
        _3186 = dot(float3(_3166, _3167, _3168), float3(0.212671f, 0.71516f, 0.072169f));
        _3187 = dot(float3(_2705, _2706, _2707), float3(0.212671f, 0.71516f, 0.072169f));
        _3189 = 1.0f / max(1e-06f, _3187);
        _3196 = ((min(_3186, _2383.z) / max(1e-09f, _3186)) * _2388) + saturate(1.0f - _2388);
        _3228 = max(max(max(_3177, ((_2388 * 0.5f) * saturate((((_2627 * 1000.0f) * _2781) * ((float(1.0h / ((half)(8.0h - ((half)(_1705 * 7.0h))))) * _2383.z) - _3186)) / max(1e-06f, _2383.z)))), (saturate(((_3186 - _3187) * _2781) * _3189) * 0.875f)), (saturate((_3186 - (_3187 * 4.0f)) * _3189) * 0.25f));
        _3229 = (_3196 * _3166);
        _3230 = (_3196 * _3167);
        _3231 = (_3196 * _3168);
      } else {
        _3228 = _3177;
        _3229 = _3166;
        _3230 = _3167;
        _3231 = _3168;
      }
    } else {
      _3228 = _3177;
      _3229 = _3166;
      _3230 = _3167;
      _3231 = _3168;
    }
    _3234 = _temporalReprojectionParams.w;
    _3236 = _environmentLightingHistory[1].w;
    _3243 = dot(float4(_3082, _3102, _3125, _3148), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3247 = (1.0f / max(((_2777 * 0.000999f) + 1e-06f), _3243)) * (1.0f - saturate(max(min(0.875f, _3228), (_3236 + _3234))));
    _3248 = _3247 * _2454;
    _3255 = saturate(1.0f - (_3247 * _3243));  // [sem: expr_sat]
    _3263 = (_3255 * max(0.001f, _2565)) - (_3247 * min(0.0f, (-0.0f - ((((_3082 * abs(float(_3069.w))) + (_3102 * abs(float(_3089.w)))) + (_3125 * abs(float(_3112.w)))) + (_3148 * abs(float(_3135.w)))))));
    _3273 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3248 * _3229) + (_3255 * _2705)))));
    _3274 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3248 * _3230) + (_3255 * _2706)))));
    _3275 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3248 * _3231) + (_3255 * _2707)))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_3273)), (half)(half(_3274)), (half)(half(_3275)), (half)(half(select(_2949, (-0.0f - _3263), _3263))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_2903 * 0.984375f) + 0.015625f);
    _3287 = select(_2949, 0.0f, _3263);
    _3292 = float(half(lerp(_3287, 1.0f, _2627)));
    _3293 = (_2699 == 64);
    _3295 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_3293)) & _3295) == 0) {
      _3312 = saturate(exp2((_3292 * _3292) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3302 = _cavityParams.z;
      _3312 = select((_3302 > 0.0f), select(_188, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _3314 = _cavityParams.x;
    _3315 = (_3314 == 0.0f);
    _3316 = select(_3315, 1.0f, _3312);
    _3317 = float(_206);
    _3318 = float(_207);
    _3319 = float(_208);
    if (_3293) {
      _3325 = (_3316 * _2557);
      _3326 = (_3316 * _2558);
      _3327 = (_3316 * _2559);
    } else {
      _3325 = _2557;
      _3326 = _2558;
      _3327 = _2559;
    }
    _3329 = _2531 * 0.875f;
    _3330 = _2532 * 0.875f;
    _3331 = _2533 * 0.875f;
    bool __defer_3324_3445 = false;
    if (!(_2623 == 37)) {
      _3333 = (_2623 == 54);
      _3334 = select(_3333, _3329, _3325);
      _3335 = select(_3333, _3330, _3326);
      _3336 = select(_3333, _3331, _3327);
      if (or((_2623 == 52), (_2699 == 66))) {
        _3351 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1597, _1598, _1599), float3(_1080, _1081, _1082)))))), (1.0f - max(0.75f, (_3292 * 2.0f)))), 0.0f);
        _3357 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1723), (1.0f - _3292)), 0.0f);
        _3364 = ((_3357.x - _3351.x) * _1595) + _3351.x;
        _3365 = ((_3357.y - _3351.y) * _1595) + _3351.y;
        _3367 = (_3364 * 0.01f) + _3365;
        _3534 = _3364;
        _3535 = _3365;
        _3536 = _3367;
        _3537 = _3367;
        _3538 = _3367;
      } else {
        if ((uint)((int)((uint)((uint)(_2623)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3318) > 0.99f)) {
            _3375 = -0.0f - _3319;
            _3377 = rsqrt(dot(float3(_3375, 0.0f, _3317), float3(_3375, 0.0f, _3317)));  // [sem: invLength]
            _3381 = (_3377 * _3375);
            _3382 = (_3377 * _3317);
          } else {
            _3381 = 1.0f;
            _3382 = 0.0f;
          }
          _3384 = -0.0f - (_3318 * _3382);
          _3387 = (_3382 * _3317) - (_3381 * _3319);
          _3388 = _3381 * _3318;
          _3390 = rsqrt(dot(float3(_3384, _3387, _3388), float3(_3384, _3387, _3388)));  // [sem: invLength]
          _3395 = _viewPos.x;
          _3396 = _viewPos.y;
          _3397 = _viewPos.z;
          _3398 = _3395 + _1075;
          _3399 = _3396 + _1076;
          _3400 = _3397 + _1077;
          _3405 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3381, 0.0f, _3382), float3(_3398, _3399, _3400)), dot(float3((_3390 * _3384), (_3387 * _3390), (_3390 * _3388)), float3(_3398, _3399, _3400))), 0.0f);
          _3409 = _3405.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3410 = _3405.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3411 = _3405.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3413 = rsqrt(dot(float3(_3409, _3410, _3411), float3(_3409, _3410, _3411)));  // [sem: invLength]
          _3417 = (_3409 * _3413) + _734;
          _3418 = (_3410 * _3413) + _735;
          _3419 = (_3411 * _3413) + _736;
          _3421 = rsqrt(dot(float3(_3417, _3418, _3419), float3(_3417, _3418, _3419)));  // [sem: invLength]
          _3434 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1723), (1.0f - _3292)), 0.0f);
          _3441 = _3434.y + (exp2(log2(saturate(dot(float3(_1715, _1716, _1717), float3((_3417 * _3421), (_3418 * _3421), (_3419 * _3421))))) * 32.0f) * 2.5f);
          _3534 = _3434.x;
          _3535 = _3434.y;
          _3536 = (_3441 + (_3434.x * _3334));
          _3537 = (_3441 + (_3434.x * _3335));
          _3538 = (_3441 + (_3434.x * _3336));
        } else {
          _3446 = _3334;
          _3447 = _3335;
          _3448 = _3336;
          __defer_3324_3445 = true;
        }
      }
    } else {
      _3446 = _3329;
      _3447 = _3330;
      _3448 = _3331;
      __defer_3324_3445 = true;
    }
    if (__defer_3324_3445) {
      bool __defer_3445_3516 = false;
      if (_3293) {
        if (_2623 == 65) {
          _3517 = _3446;
          _3518 = _3447;
          _3519 = _3448;
          __defer_3445_3516 = true;
        } else {
          _3454 = min(0.99f, _1723);
          _3459 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3454, saturate(1.0f - (_3292 * 1.33f))), 0.0f);
          _3464 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3454, saturate(1.0f - (_3292 * 0.47998047f))), 0.0f);
          _3468 = (_3464.x + _3459.x) * 0.5f;
          _3470 = (_3464.y + _3459.y) * 0.5f;
          _3534 = _3468;
          _3535 = _3470;
          _3536 = ((_3468 * _3446) + _3470);
          _3537 = ((_3468 * _3447) + _3470);
          _3538 = ((_3468 * _3448) + _3470);
        }
      } else {
        if (or((_2623 == 33), (_2623 == 53))) {
          _3487 = max(dot(float3(_2531, _2532, _2533), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3491 = sqrt(_2531) - _3487;
          _3492 = sqrt(_2532) - _3487;
          _3493 = sqrt(_2533) - _3487;
          _3500 = saturate(1.0f - (pow(_1723, 4.0f)));  // [sem: expr_sat]
          _3517 = ((((_3491 * _2624) + _3487) + (_3500 * (_3491 * (_2626 - _2624)))) * _2625);
          _3518 = ((((_3492 * _2624) + _3487) + ((_3492 * (_2626 - _2624)) * _3500)) * _2625);
          _3519 = ((((_3493 * _2624) + _3487) + ((_3493 * (_2626 - _2624)) * _3500)) * _2625);
        } else {
          _3517 = _3446;
          _3518 = _3447;
          _3519 = _3448;
        }
        __defer_3445_3516 = true;
      }
      if (__defer_3445_3516) {
        _3524 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1723), (1.0f - _3292)), 0.0f);
        _3534 = _3524.x;
        _3535 = _3524.y;
        _3536 = ((_3524.x * _3517) + _3524.y);
        _3537 = ((_3524.x * _3518) + _3524.y);
        _3538 = ((_3524.x * _3519) + _3524.y);
      }
    }
    _3541 = select(or(_3293, _2949), 1.0f, _3316) * _2453;
    _3543 = (_3536 * _3273) * _3541;
    _3545 = (_3537 * _3274) * _3541;
    _3547 = (_3538 * _3275) * _3541;
    _3548 = _2521 * _2453;
    _3549 = _2522 * _2453;
    _3550 = _2523 * _2453;
    bool __defer_3533_3808 = false;
    if (or(_1943, _1675)) {
      _3809 = _1704;
      _3810 = _1705;
      _3811 = _1706;
      _3812 = _1707;
      _3813 = _1708;
      _3814 = _3287;
      __defer_3533_3808 = true;
    } else {
      if (!or((_1600 == 6), or((_1711 == 106), or(((uint)((int)(_1600) + (int)(-27)) < (uint)2), or((_1600 == 105), (_1600 == 26)))))) {
        if (!(_1600 == 7)) {
          _3571 = exp2(log2(_3287) * (saturate(_123 * 0.03125f) + 1.0f));
          _3573 = _viewPos.x;
          _3574 = _viewPos.y;
          _3575 = _viewPos.z;
          _3581 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_3565;
          if (or((_1600 == 15), or((_1711 == 12), ((_1600 & -4) == 16)))) {
            _3600 = false;
            _3601 = true;
            __branch_chain_3565 = true;
          } else {
            if (!((uint)_1600 > (uint)10)) {
              _3600 = true;
              _3601 = false;
              __branch_chain_3565 = true;
            } else {
              if ((uint)_1600 < (uint)20) {
                _3600 = false;
                _3601 = false;
                __branch_chain_3565 = true;
              } else {
                if (!(_1600 == 97)) {
                  _3600 = (_1600 != 107);
                  _3601 = false;
                  __branch_chain_3565 = true;
                } else {
                  _3798 = _2541;
                  _3799 = _2627;
                  _3800 = _2531;
                  _3801 = _2532;
                  _3802 = _2533;
                  __branch_chain_3565 = false;
                }
              }
            }
          }
          if (__branch_chain_3565) {
            if (_3581.w < 1.0f) {
              _3605 = _weatherCheckFlag;
              if ((_3605 & 5) == 5) {
                if (_3581.y < 1.0f) {
                  _3611 = (_1600 == 36);
                  if (!_3611) {
                    _3614 = _climateTextureSize.x;
                    _3615 = _climateTextureSize.y;
                    _3621 = _climateTextureOnePixelMeter.x;
                    _3622 = _climateTextureOnePixelMeter.y;
                    _3633 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3614) >> 1))) + ((_3573 + _1075) / _3621)) / ((float)((int)(_3614)))), (1.0f - ((((float)((int)((int)(_3615) >> 1))) + ((_3575 + _1077) / _3622)) / ((float)((int)(_3615)))))), 0.0f);
                    _3639 = _3633.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3640 = _3633.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3641 = _3633.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3642 = _3633.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3639 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3640 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3641 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3642 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3644 = _paramGlobalSand.x;
                  _3646 = _paramGlobalSand.y;
                  _3649 = 1.0f - saturate(((_3574 + _1076) - _3644) / _3646);
                  if (!(_3649 <= 0.0f)) {
                    _3652 = saturate(_3571);  // [sem: _3571_sat]
                    _3665 = ((_3640 * 0.33951f) + (_3639 * 0.61312f)) + (_3641 * 0.04737f);
                    _3666 = ((_3640 * 0.91636f) + (_3639 * 0.0702f)) + (_3641 * 0.01345f);
                    _3667 = ((_3640 * 0.10958f) + (_3639 * 0.02062f)) + (_3641 * 0.8698f);
                    _3672 = select(_3601, 1.0f, ((float)((bool)(saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3674 = _enableSandAO;
                    bool __defer_3651_3707 = false;
                    if (_3674 == 1) {
                      _3677 = 1.0f - _3581.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3611) {
                        _3708 = ((((_3677 * 10.0f) * _3642) * _3649) * _3652);
                        __defer_3651_3707 = true;
                      } else {
                        _3688 = saturate(_3642 + -0.5f);  // [sem: expr_sat]
                        _3711 = _3665;
                        _3712 = _3666;
                        _3713 = _3667;
                        _3714 = ((((_3688 * 2.0f) * max((_3672 * _3581.x), min((_3652 * ((_3581.x * 7.0f) + 3.0f)), (_3688 * 40.0f)))) + (((_3677 * 10.0f) * _3652) * saturate((0.5f - _3642) * 2.0f))) * _3649);
                      }
                    } else {
                      _3706 = ((_3649 * _3642) * _3581.x) * _3672;
                      if (_3611) {
                        _3708 = _3706;
                        __defer_3651_3707 = true;
                      } else {
                        _3711 = _3665;
                        _3712 = _3666;
                        _3713 = _3667;
                        _3714 = _3706;  // [sem: _3708_sat]
                      }
                    }
                    if (__defer_3651_3707) {
                      _3711 = _3665;
                      _3712 = _3666;
                      _3713 = _3667;
                      _3714 = saturate(_3708);  // [sem: _3708_sat]
                    }
                  } else {
                    _3711 = 0.0f;
                    _3712 = 0.0f;
                    _3713 = 0.0f;
                    _3714 = 0.0f;  // [sem: _3708_sat]
                  }
                  _3718 = ((1.0f - _3581.w) * (1.0f - _3581.y)) * _3714;
                  _3719 = (_3718 > 0.0001f);
                  if (_3719) {
                    if (_3601) {
                      _3722 = saturate(_3718);  // [sem: _3718_sat]
                      _3749 = (((sqrt(_3711 * _2531) - _2531) * _3722) + _2531);
                      _3750 = (((sqrt(_3712 * _2532) - _2532) * _3722) + _2532);
                      _3751 = (((sqrt(_3713 * _2533) - _2533) * _3722) + _2533);
                    } else {
                      _3749 = ((_3718 * (_3711 - _2531)) + _2531);
                      _3750 = ((_3718 * (_3712 - _2532)) + _2532);
                      _3751 = ((_3718 * (_3713 - _2533)) + _2533);
                    }
                  } else {
                    _3749 = _2531;
                    _3750 = _2532;
                    _3751 = _2533;
                  }
                  if (and(_3611, _3719)) {
                    if (_3601) {
                      _3766 = (((sqrt(_2627 * 0.25f) - _2627) * saturate(_3718)) + _2627);
                      _3767 = _3749;
                      _3768 = _3750;
                      _3769 = _3751;
                    } else {
                      _3766 = ((_3718 * (0.25f - _2627)) + _2627);
                      _3767 = _3749;
                      _3768 = _3750;
                      _3769 = _3751;
                    }
                  } else {
                    _3766 = _2627;
                    _3767 = _3749;
                    _3768 = _3750;
                    _3769 = _3751;
                  }
                } else {
                  _3766 = _2627;
                  _3767 = _2531;
                  _3768 = _2532;
                  _3769 = _2533;
                }
                _3770 = saturate(_3767);  // [sem: _3767_sat]
                _3771 = saturate(_3768);  // [sem: _3768_sat]
                _3772 = saturate(_3769);  // [sem: _3769_sat]
                _3777 = (_3766 * (1.0f - _3571)) + _3571;
                _3780 = ((_3766 - _3777) * _3581.y) + _3777;
                _3787 = (((_3571 * _3571) * _3581.z) * ((float)((bool)(_3600)))) * saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f)));
                _3788 = _3787 * -0.5f;
                _3798 = (_2541 - (_3571 * _2541));
                _3799 = (_3780 - (_3787 * _3780));
                _3800 = ((_3788 * _3770) + _3770);
                _3801 = ((_3788 * _3771) + _3771);
                _3802 = ((_3788 * _3772) + _3772);
              } else {
                _3798 = _2541;
                _3799 = _2627;
                _3800 = _2531;
                _3801 = _2532;
                _3802 = _2533;
              }
            } else {
              _3798 = _2541;
              _3799 = _2627;
              _3800 = _2531;
              _3801 = _2532;
              _3802 = _2533;
            }
          }
          _3809 = (half)(half(_3798));
          _3810 = (half)(half(_3799));
          _3811 = (half)(half(_3800));
          _3812 = (half)(half(_3801));
          _3813 = (half)(half(_3802));
          _3814 = _3571;
        } else {
          _3809 = _1704;
          _3810 = _1705;
          _3811 = _1706;
          _3812 = _1707;
          _3813 = _1708;
          _3814 = _3287;
        }
        __defer_3533_3808 = true;
      } else {
        _3820 = _3287;
        _3821 = _1706;
        _3822 = _1707;
        _3823 = _1708;
        _3824 = _1705;
        _3825 = _1704;
        _3826 = _3548;
        _3827 = _3549;
        _3828 = _3550;
        _3829 = 0.0f;
        _3830 = 0.0f;
        _3831 = 0.0f;
      }
    }
    if (__defer_3533_3808) {
      if (_1714) {
        _3820 = _3814;
        _3821 = _3811;
        _3822 = _3812;
        _3823 = _3813;
        _3824 = _3810;
        _3825 = _3809;
        _3826 = 0.0f;
        _3827 = 0.0f;
        _3828 = 0.0f;
        _3829 = (_3548 * _1601);
        _3830 = (_3549 * _1602);
        _3831 = (_3550 * _1603);
      } else {
        _3820 = _3814;
        _3821 = _3811;
        _3822 = _3812;
        _3823 = _3813;
        _3824 = _3810;
        _3825 = _3809;
        _3826 = _3548;
        _3827 = _3549;
        _3828 = _3550;
        _3829 = 0.0f;
        _3830 = 0.0f;
        _3831 = 0.0f;
      }
    }
    _3833 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3838 = float(_3833.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3839 = float(_3833.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3840 = float(_3833.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1675) {
      _3844 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3860 = min(1.0f, ((((float)((uint)((uint)(_3844.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3861 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3844.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3862 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3844.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3864 = rsqrt(dot(float3(_3860, _3861, _3862), float3(_3860, _3861, _3862)));  // [sem: invLength]
      _3872 = (half)(half(_3864 * _3860));
      _3873 = (half)(half(_3864 * _3861));
      _3874 = (half)(half(_3864 * _3862));
    } else {
      _3872 = _524;
      _3873 = _525;
      _3874 = _526;
    }
    _3876 = _sunDirection.y;
    _3877 = (_3876 > 0.0f);
    bool __branch_chain_3871;
    if (_3877) {
      __branch_chain_3871 = true;
    } else {
      _3880 = _moonDirection.y;
      if (_3876 > _3880) {
        __branch_chain_3871 = true;
      } else {
        __branch_chain_3871 = false;
      }
    }
    if (__branch_chain_3871) {
      _3883 = _sunDirection.x;
      _3884 = _sunDirection.z;
      _3889 = _3883;
      _3890 = _3876;
      _3891 = _3884;
    } else {
      _3886 = _moonDirection.x;
      _3887 = _moonDirection.z;
      _3889 = _3886;
      _3890 = _3880;
      _3891 = _3887;
    }
    bool __defer_3888_3896 = false;
    if (_3877) {
      __defer_3888_3896 = true;
    } else {
      _3894 = _moonDirection.y;
      if (_3876 > _3894) {
        __defer_3888_3896 = true;
      } else {
        _3932 = _precomputedAmbient7.w;
        _3934 = _underwaterLightExtinction;
        if (!(_3934 == 0.0f)) {
          _3938 = _atmosphereSeaBaseline;
          _3940 = _viewPos.y;
          _3941 = _underwaterExtinctionStartDepth;
          _3944 = _underwaterExtinctionEndDepth;
          _3949 = saturate(((_3938 - _3941) - _3940) / (_3944 - _3941));  // [sem: expr_sat]
        } else {
          _3949 = 0.0f;  // [sem: expr_sat]
        }
        _3951 = _underwatertExtinctionScale.x;
        _3956 = _exposure0.x;
        _3958 = _inverseExposureBoostMax;
        _3964 = _moonDirection.x;
        _3965 = _moonDirection.z;
        _3966 = _sunDirection.x;
        _3967 = _sunDirection.z;
        _3973 = ((exp2(((-0.0f - ((_3934 * _3949) * _3951)) / min(_3958, max(1.0f, _3956))) * 1.442695f) * _3932) * (0.5f - (dot(float3(_3966, _3876, _3967), float3(_3964, _3894, _3965)) * 0.5f)));
      }
    }
    if (__defer_3888_3896) {
      _3898 = _precomputedAmbient7.y;
      _3900 = _underwaterLightExtinction;
      if (!(_3900 == 0.0f)) {
        _3904 = _atmosphereSeaBaseline;
        _3906 = _viewPos.y;
        _3907 = _underwaterExtinctionStartDepth;
        _3910 = _underwaterExtinctionEndDepth;
        _3915 = saturate(((_3904 - _3907) - _3906) / (_3910 - _3907));  // [sem: expr_sat]
      } else {
        _3915 = 0.0f;  // [sem: expr_sat]
      }
      _3917 = _underwatertExtinctionScale.x;
      _3922 = _exposure0.x;
      _3924 = _inverseExposureBoostMax;
      _3973 = (exp2(((-0.0f - ((_3900 * _3915) * _3917)) / min(_3924, max(1.0f, _3922))) * 1.442695f) * _3898);
    }
    _3975 = _earthRadius;
    _3977 = _viewPos.x;
    _3978 = _viewPos.y;
    _3979 = _viewPos.z;
    _3980 = _3977 + _1075;
    _3981 = _3978 + _1076;
    _3982 = _3981 + _3975;
    _3983 = _3979 + _1077;
    _3989 = sqrt(((_3980 * _3980) + (_3982 * _3982)) + (_3983 * _3983));
    _3994 = dot(float3((_3980 / _3989), (_3982 / _3989), (_3983 / _3989)), float3(_3889, _3890, _3891));
    _3996 = _atmosphereThickness;
    _4000 = min(max(((_3989 - _3975) / _3996), 16.0f), (_3996 + -16.0f));
    _4008 = max(_4000, 0.0f);
    _4015 = (-0.0f - sqrt((_4008 + (_3975 * 2.0f)) * _4008)) / (_4008 + _3975);
    if (_3994 > _4015) {
      _4038 = ((exp2(log2(saturate((_3994 - _4015) / (1.0f - _4015))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4038 = ((exp2(log2(saturate((_4015 - _3994) / (_4015 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4043 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4000 + -16.0f) / (_3996 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4038), 0.0f);
    _4047 = _rayleighScatteringColor;
    _4060 = _mieAerosolDensity;
    _4061 = _mieAerosolAbsorption;
    _4065 = ((_4043.y * 2e-05f) * _4060) * (_4061 + 1.0f);
    _4067 = _ozoneRatio;
    _4083 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4047)) >> 16) & 255)))) * 1.9607843e-07f) + (_4067 * 2.0556001e-06f)) * _4043.x) + _4065) * -1.442695f);
    _4084 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4047)) >> 8) & 255)))) * 1.9607843e-07f) + (_4067 * 4.9788005e-06f)) * _4043.x) + _4065) * -1.442695f);
    _4085 = exp2(((((_4067 * 2.1360002e-07f) + (((float)((uint)((uint)(_4047 & 255)))) * 1.9607843e-07f)) * _4043.x) + _4065) * -1.442695f);
    _4101 = sqrt(_2632);
    _4103 = _cloudAltitude;
    _4109 = (_4103 - (max(((_4101 * _4101) + -400000.0f), 0.0f) * 1e-06f)) - _3978;
    _4117 = _cloudThickness;
    _4121 = (_4117 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3890 > 0.0f))) - (int)((int)(uint)((int)(_3890 < 0.0f)))))) * 0.5f))) + _4109;
    if (_1076 < _4109) {
      _4124 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3889, _3890, _3891));
      _4130 = select((abs(_4124) < 1e-08f), 1e+08f, ((_4121 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1075, _1076, _1077))) / _4124));
      _4136 = ((_4130 * _3889) + _1075);
      _4137 = _4121;
      _4138 = ((_4130 * _3891) + _1077);
    } else {
      _4136 = _1075;
      _4137 = _1076;
      _4138 = _1077;
    }
    _4149 = _cloudScatteringCoefficient;
    _4150 = _distanceScale;
    _4158 = saturate(abs(_3890) * 4.0f);  // [sem: expr_sat]
    _4160 = (_4158 * _4158) * exp2(((_4150 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4136 * 5e-05f) + 0.5f), ((_4137 - _4109) / _4117), ((_4138 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4149 / _4150));
    _4167 = ((1.0f - _4160) * saturate(((_1076 - _4117) - _4109) * 0.1f)) + _4160;
    _4168 = _4167 * (((_4084 * 0.33951f) + (_4083 * 0.61312f)) + (_4085 * 0.04737f));
    _4169 = _4167 * (((_4084 * 0.91636f) + (_4083 * 0.0702f)) + (_4085 * 0.01345f));
    _4170 = _4167 * (((_4084 * 0.10958f) + (_4083 * 0.02062f)) + (_4085 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4168/_4169/_4170 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4186 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4168 * _3973) : ((((_4168 * 0.61312f) + (_4169 * 0.33951f)) + (_4170 * 0.04737f)) * _3973);
    _4187 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4169 * _3973) : ((((_4168 * 0.0702f) + (_4169 * 0.91636f)) + (_4170 * 0.01345f)) * _3973);
    _4188 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4170 * _3973) : ((((_4168 * 0.02062f) + (_4169 * 0.10958f)) + (_4170 * 0.8698f)) * _3973);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4190 = _lightingParams.x;
    _4192 = _renderParams2.w;
    _4193 = float(_3821);
    _4194 = float(_3822);
    _4195 = float(_3823);
    if (!_2571) {
      _4201 = and(_187, ((uint)((int)(_1600) + (int)(-105)) < (uint)2));
    } else {
      _4201 = true;
    }
    _4203 = float(max(0.010002136h, _3824));
    _4204 = float(_3825);
    _4207 = (_1600 == 107);
    _4210 = or(_1669, or(((uint)((int)(_1600) + (int)(-11)) < (uint)9), or(_4207, _4201)));
    if (or((_1711 == 26), or((_1600 == 105), (_1600 == 28)))) {
      _4221 = true;
      _4223 = _4221;
      _4224 = _4207;
    } else {
      _4218 = (_1600 == 106);
      if (!(_1600 == 19)) {
        _4221 = _4218;
        _4223 = _4221;
        _4224 = _4207;
      } else {
        _4223 = _4218;
        _4224 = true;
      }
    }
    _4231 = float(_3872);
    _4232 = float(_3873);
    _4233 = float(_3874);
    _4235 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1600 == 97) {
      _4247 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4235.x)) >> 2)))) * 0.015873017f);
      _4248 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4235.x) & 2)))) >> 1) + (int)(97));
      _4249 = 0.0f;
      _4250 = 0.0f;
      _4251 = 0.0f;
      _4252 = 0.0f;
    } else {
      _4247 = select(_4210, _4204, 0.0f);
      _4248 = _1600;
      _4249 = _1150;
      _4250 = _1151;
      _4251 = _1152;
      _4252 = _1153;
    }
    _4255 = (_4248 == 40);
    _4259 = float(saturate(_207));
    _4260 = _4259 * _4259;
    _4261 = _4260 * _4260;
    _4262 = _4261 * _4261;
    _4264 = _bufferSizeAndInvSize.z;
    _4265 = _bufferSizeAndInvSize.w;
    _4273 = ((_4262 * _4262) * select(or(or(_2374, or(_4223, _4224)), _4255), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4264 * _106), (_4265 * _107)), 0.0f))).y);
    _4278 = _4231 - (_4273 * _4231);
    _4279 = (_4273 * (1.0f - _4232)) + _4232;
    _4280 = _4233 - (_4273 * _4233);
    _4282 = rsqrt(dot(float3(_4278, _4279, _4280), float3(_4278, _4279, _4280)));  // [sem: invLength]
    _4283 = _4278 * _4282;
    _4284 = _4279 * _4282;
    _4285 = _4280 * _4282;
    _4286 = (_4248 == 37);
    if (!_4286) {
      _4290 = select(or(_4210, (_4248 == 54)), 0.0f, _4204);
      if ((_4248 & -5) == 51) {
        _4299 = _4290;
        _4300 = saturate(((_4194 + _4193) + _4195) * 1.2f);  // [sem: expr_sat]
      } else {
        _4299 = _4290;
        _4300 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4299 = 0.0f;
      _4300 = 1.0f;  // [sem: expr_sat]
    }
    _4306 = (0.7f / min(max(max(max(_4193, _4194), _4195), 0.01f), 0.7f)) * _4300;
    _4316 = (((_4306 * _4193) + -0.04f) * _4299) + 0.04f;
    _4317 = (((_4306 * _4194) + -0.04f) * _4299) + 0.04f;
    _4318 = (((_4306 * _4195) + -0.04f) * _4299) + 0.04f;
    _4319 = float(_3824);
    _4320 = _4248 & -2;
    _4321 = (_4320 == 64);
    _4324 = ((((int)(uint)(_4321)) & _3295) == 0);
    if (_4324) {
      _4337 = saturate(exp2((_4319 * _4319) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4327 = _cavityParams.z;
      _4337 = select((_4327 > 0.0f), select(_188, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _4338 = select(_3315, 1.0f, _4337);
    if (_4321) {
      _4344 = (_4338 * _4316);
      _4345 = (_4338 * _4317);
      _4346 = (_4338 * _4318);
    } else {
      _4344 = _4316;
      _4345 = _4317;
      _4346 = _4318;
    }
    _4347 = _4203 * _4203;
    _4348 = _4347 * _4347;
    _4350 = ((uint)((int)(_4248) + (int)(-97)) < (uint)2);
    _4352 = select(_4350, 0.5f, (_4203 * 0.60009766f));
    _4353 = _4352 * _4352;
    _4354 = _4353 * _4353;
    _4355 = (_4248 == 108);
    _4358 = (_4248 == 98);
    bool __defer_4343_4371 = false;
    if (!or(_4358, or(_4355, (_4320 == 96)))) {
      if ((uint)((int)(_4248) + (int)(-105)) < (uint)2) {
        _4372 = _187;
        __defer_4343_4371 = true;
      } else {
        if ((uint)_4248 > (uint)11) {
          if (!or(((uint)_4248 < (uint)21), (_4248 == 107))) {
            _4372 = false;
            __defer_4343_4371 = true;
          } else {
            _4375 = false;
            _4376 = true;
          }
        } else {
          if (!(_4248 == 6)) {
            _4372 = false;
            __defer_4343_4371 = true;
          } else {
            _4375 = false;
            _4376 = true;
          }
        }
      }
    } else {
      _4372 = true;
      __defer_4343_4371 = true;
    }
    if (__defer_4343_4371) {
      _4375 = _4372;
      _4376 = (_4248 == 7);
    }
    _4381 = exp2(log2(float(_3833.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4374;
    if (_3877) {
      __branch_chain_4374 = true;
    } else {
      _4384 = _moonDirection.y;
      if (_3876 > _4384) {
        __branch_chain_4374 = true;
      } else {
        __branch_chain_4374 = false;
      }
    }
    if (__branch_chain_4374) {
      _4387 = _sunDirection.x;
      _4388 = _sunDirection.z;
      _4393 = _4387;
      _4394 = _3876;
      _4395 = _4388;
    } else {
      _4390 = _moonDirection.x;
      _4391 = _moonDirection.z;
      _4393 = _4390;
      _4394 = _4384;
      _4395 = _4391;
    }
    _4396 = _4186 * _4190;
    _4397 = _4187 * _4190;
    _4398 = _4188 * _4190;
    _4399 = _4393 - _1080;
    _4400 = _4394 - _1081;
    _4401 = _4395 - _1082;
    _4403 = rsqrt(dot(float3(_4399, _4400, _4401), float3(_4399, _4400, _4401)));  // [sem: invLength]
    _4404 = _4403 * _4399;
    _4405 = _4403 * _4400;
    _4406 = _4403 * _4401;
    _4407 = dot(float3(float(select(_1669, _206, _3872)), float(select(_1669, _207, _3873)), float(select(_1669, _208, _3874))), float3(_4393, _4394, _4395));
    _4408 = dot(float3(_4283, _4284, _4285), float3(_4393, _4394, _4395));
    _4410 = saturate(dot(float3(_4283, _4284, _4285), float3(_1715, _1716, _1717)));  // [sem: expr_sat]
    _4412 = saturate(dot(float3(_4283, _4284, _4285), float3(_4404, _4405, _4406)));  // [sem: expr_sat]
    _4413 = dot(float3(_1715, _1716, _1717), float3(_4404, _4405, _4406));
    _4415 = saturate(dot(float3(_4393, _4394, _4395), float3(_4404, _4405, _4406)));  // [sem: expr_sat]
    _4416 = (_4320 == 66);
    _4417 = (_4248 == 52);
    _4418 = or(_4417, _4416);
    bool __defer_4392_4742 = false;
    if (_4418) {
      _4420 = max(0.05f, _4203);
      _4422 = _bevelParams.y;
      if (_4417) {
        _4426 = _globalLightParams.z;
        _4430 = _globalLightParams.w;
        _4435 = (((asfloat(_4426) * _4203) + _4422) + (asfloat(_4430) * float(_279)));
      } else {
        _4435 = _4422;
      }
      _4449 = _2635 + 1.0f;
      _4453 = (_1595 * 7.0f) + 1.0f;
      _4458 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1599 * _3318) - (_1598 * _3319)), ((_1597 * _3319) - (_1599 * _3317)), ((_1598 * _3317) - (_1597 * _3318)))) * 2.0f) / _4449) * _4453), (((dot(float3(_1075, _1076, _1077), float3(_1597, _1598, _1599)) * 0.5f) / _4449) * _4453)), 0.0f);
      _4465 = saturate((_4203 * 2.0f) + (_1595 * 0.5f));  // [sem: expr_sat]
      _4466 = _4458.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4467 = _4458.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4468 = _4458.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4479 = dot(float3(_1597, _1598, _1599), float3(_4393, _4394, _4395));
      _4480 = dot(float3(_1597, _1598, _1599), float3(_1715, _1716, _1717));
      _4486 = cos(abs(asin(_4480) - asin(_4479)) * 0.5f);
      _4490 = _4393 - (_4479 * _1597);
      _4491 = _4394 - (_4479 * _1598);
      _4492 = _4395 - (_4479 * _1599);
      _4496 = _1715 - (_4480 * _1597);
      _4497 = _1716 - (_4480 * _1598);
      _4498 = _1717 - (_4480 * _1599);
      _4505 = rsqrt((dot(float3(_4496, _4497, _4498), float3(_4496, _4497, _4498)) * dot(float3(_4490, _4491, _4492), float3(_4490, _4491, _4492))) + 0.0001f) * dot(float3(_4490, _4491, _4492), float3(_4496, _4497, _4498));
      _4509 = sqrt(saturate((_4505 * 0.5f) + 0.5f));
      _4514 = _debugNormal.x;
      _4516 = _debugNormal.y;
      _4518 = _4420 * _4420;
      _4520 = _globalLightParams.y;
      _4525 = _variableRateShadingParams.z;
      _4527 = saturate(_4525 * _4518);  // [sem: expr_sat]
      _4528 = _variableRateShadingParams.w;
      _4530 = saturate(_4528 * _4518);  // [sem: expr_sat]
      _4531 = _4420 * 0.4f;
      _4532 = log2(_4193);
      _4533 = log2(_4194);
      _4534 = log2(_4195);
      _4538 = _4480 + _4479;
      _4539 = _4538 - (_4514 * _4435);
      _4540 = _4509 * 1.4142135f;
      _4541 = saturate(asfloat(_4520) * _4518) * _4540;
      _4543 = (_4539 * _4539) * -0.5f;
      _4549 = exp2((_4543 / (_4541 * _4541)) * 1.442695f) / (_4541 * 2.5066283f);
      _4555 = 1.0f - sqrt(saturate((dot(float3(_1715, _1716, _1717), float3(_4393, _4394, _4395)) * 0.5f) + 0.5f));
      _4556 = _4555 * _4555;
      _4562 = (_4509 * 0.25f) * (((_4556 * _4556) * (_4555 * 0.9534794f)) + 0.046520565f);
      if (_4248 == 66) {
        _4565 = (_4531 * _4531) * _4540;
        _4577 = (((exp2((_4543 / (_4565 * _4565)) * 1.442695f) / (_4565 * 2.5066283f)) + _4549) * _4562);
      } else {
        _4577 = (_4562 * _4549);
      }
      _4581 = _4538 - _4435;
      _4590 = 1.0f / ((1.19f / _4486) + (_4486 * 0.36f));
      _4595 = ((_4590 * (0.6f - (_4505 * 0.8f))) + 1.0f) * _4509;
      _4601 = 1.0f - (sqrt(saturate(1.0f - (_4595 * _4595))) * _4486);
      _4602 = _4601 * _4601;
      _4606 = 0.9534794f - ((_4602 * _4602) * (_4601 * 0.9534794f));
      _4607 = _4590 * _4595;
      _4612 = (sqrt(1.0f - (_4607 * _4607)) * 0.5f) / _4486;
      _4624 = ((_4606 * _4606) * (exp2((((_4581 * _4581) * -0.5f) / (_4527 * _4527)) * 1.442695f) / (_4527 * 2.5066283f))) * exp2(-5.741926f - (_4505 * 5.265837f));
      _4628 = _4538 - (_4516 * _4435);
      _4638 = 1.0f - (_4486 * 0.5f);
      _4639 = _4638 * _4638;
      _4643 = (_4639 * _4639) * (0.9534794f - (_4486 * 0.4767397f));
      _4645 = 0.9534794f - _4643;
      _4646 = 0.8f / _4486;
      _4662 = (((_4645 * _4645) * (_4643 + 0.046520565f)) * (exp2((((_4628 * _4628) * -0.5f) / (_4530 * _4530)) * 1.442695f) / (_4530 * 2.5066283f))) * exp2((_4505 * 24.525816f) + -24.208424f);
      _4669 = saturate(_4408);  // [sem: _4408_sat]
      _4679 = -0.0f - _4669;
      _4690 = saturate((_4408 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4695 = max(0.001f, dot(float3(_4193, _4194, _4195), float3(0.3f, 0.59f, 0.11f)));
      _4714 = ((((1.0f - abs(_4408)) - _4690) * 0.33f) + _4690) * 0.07957747f;
      _4716 = (exp2(log2(_4193 / _4695) * (1.0f - _3838)) * _4714) * sqrt(_4193);
      _4718 = (exp2(log2(_4194 / _4695) * (1.0f - _3839)) * _4714) * sqrt(_4194);
      _4720 = (exp2(log2(_4195 / _4695) * (1.0f - _3840)) * _4714) * sqrt(_4195);
      _4727 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4662 * exp2(log2(exp2(_4532)) * _4646)) + (_4624 * exp2(_4612 * _4532))) * _4679)))));
      _4728 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4662 * exp2(log2(exp2(_4533)) * _4646)) + (_4624 * exp2(_4612 * _4533))) * _4679)))));
      _4729 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4662 * exp2(log2(exp2(_4534)) * _4646)) + (_4624 * exp2(_4612 * _4534))) * _4679)))));
      _4739 = -0.0f - min(0.0f, ((_3838 * 0.31830987f) * min(0.0f, (-0.0f - ((_4577 * (lerp(_4466, 1.0f, _4465))) * _4669)))));
      _4740 = -0.0f - min(0.0f, ((_3839 * 0.31830987f) * min(0.0f, (-0.0f - ((_4577 * (lerp(_4467, 1.0f, _4465))) * _4669)))));
      _4741 = -0.0f - min(0.0f, ((_3840 * 0.31830987f) * min(0.0f, (-0.0f - ((_4577 * (lerp(_4468, 1.0f, _4465))) * _4669)))));
      if (!_4416) {
        _4743 = _4727;
        _4744 = _4728;
        _4745 = _4729;
        _4746 = _4739;
        _4747 = _4740;
        _4748 = _4741;
        _4749 = _4716;
        _4750 = _4718;
        _4751 = _4720;
        __defer_4392_4742 = true;
      } else {
        _5207 = _4413;
        _5208 = _4412;
        _5209 = _4727;
        _5210 = _4728;
        _5211 = _4729;
        _5212 = _4739;
        _5213 = _4740;
        _5214 = _4741;
        _5215 = _4716;
        _5216 = _4718;
        _5217 = _4720;
      }
    } else {
      _4743 = 0.0f;
      _4744 = 0.0f;
      _4745 = 0.0f;
      _4746 = 0.0f;
      _4747 = 0.0f;
      _4748 = 0.0f;
      _4749 = 0.0f;
      _4750 = 0.0f;
      _4751 = 0.0f;
      __defer_4392_4742 = true;
    }
    if (__defer_4392_4742) {
      if (!_4417) {
        _4753 = (_4248 == 33);
        _4754 = (_4248 == 53);
        _4755 = or(_4753, _4754);
        bool __defer_4752_4922 = false;
        if (_4755) {
          _4762 = _effectiveMetallicForVelvet;
          _4770 = (saturate(_4407) * 0.31830987f) * (((saturate(1.0f - _4762) + -1.0f) * _4252) + 1.0f);
          _4776 = max(dot(float3(_4193, _4194, _4195), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4777 = sqrt(_4193);
          _4778 = sqrt(_4194);
          _4779 = sqrt(_4195);
          _4780 = _4777 - _4776;
          _4781 = _4778 - _4776;
          _4782 = _4779 - _4776;
          _4789 = saturate(1.0f - (pow(_4410, 4.0f)));  // [sem: expr_sat]
          _4802 = (((_4781 * _4249) + _4776) + ((_4781 * (_4252 - _4249)) * _4789)) * _4250;
          _4805 = saturate(1.0f - saturate(_4413));  // [sem: expr_sat]
          _4806 = _4805 * _4805;
          _4808 = (_4806 * _4806) * _4805;
          _4811 = _4808 * saturate(_4802 * 50.0f);
          _4812 = 1.0f - _4808;
          _4813 = _4812 * _4250;
          _4817 = (_4813 * (((_4780 * _4249) + _4776) + (_4789 * (_4780 * (_4252 - _4249))))) + _4811;
          _4818 = (_4812 * _4802) + _4811;
          _4819 = (_4813 * (((_4782 * _4249) + _4776) + ((_4782 * (_4252 - _4249)) * _4789))) + _4811;
          _4820 = min(_4412, 0.9999f);
          _4821 = _4820 * _4820;
          _4822 = 1.0f - _4821;
          _4834 = (((exp2(((-0.0f - _4821) / (_4822 * _4348)) * 1.442695f) * 4.0f) / (_4822 * _4822)) + 1.0f) / ((_4348 * 12.566371f) + 3.1415927f);
          _4838 = ((_4410 + _4408) - (_4410 * _4408)) * 4.0f;
          _4842 = (_4817 * _4834) / _4838;
          _4843 = (_4818 * _4834) / _4838;
          _4844 = (_4819 * _4834) / _4838;
          _4845 = 1.0f - _4347;
          _4857 = (((_4412 * _4348) - _4412) * _4412) + 1.0f;
          _4861 = (_4348 / ((_4857 * _4857) * 3.1415927f)) * (0.5f / ((((_4410 * _4845) + _4347) * _4407) + (_4410 * ((_4407 * _4845) + _4347))));
          _4877 = saturate(_4408);  // [sem: _4408_sat]
          _4882 = (_4251 * 1.5f) + 2.5f;
          _4883 = _4882 * _4882;
          _4893 = (max(0.0f, (0.3f - _4407)) * 0.25f) * ((exp2(_4883 * -0.48089835f) * 3.0f) + exp2(_4883 * -1.442695f));
          _4918 = (((1.0f - _4252) * 0.4774648f) * saturate(_4251)) * saturate((pow(_4412, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4407))) * 3.0f));
          _4923 = (_4918 * _4777);
          _4924 = (_4918 * _4778);
          _4925 = (_4918 * _4779);
          _4926 = ((((max((_4861 * _4817), 0.0f) - _4842) * _4249) + _4842) * _4877);
          _4927 = ((((max((_4861 * _4818), 0.0f) - _4843) * _4249) + _4843) * _4877);
          _4928 = ((((max((_4861 * _4819), 0.0f) - _4844) * _4249) + _4844) * _4877);
          _4929 = (((_4777 * _3838) * _4893) + _4770);
          _4930 = (((_4778 * _3839) * _4893) + _4770);
          _4931 = (((_4779 * _3840) * _4893) + _4770);
          __defer_4752_4922 = true;
        } else {
          if (or((_4407 > 0.0f), (_4408 > 0.0f))) {
            _4923 = 0.0f;
            _4924 = 0.0f;
            _4925 = 0.0f;
            _4926 = 0.0f;
            _4927 = 0.0f;
            _4928 = 0.0f;
            _4929 = 0.0f;
            _4930 = 0.0f;
            _4931 = 0.0f;
            __defer_4752_4922 = true;
          } else {
            _5207 = _4413;
            _5208 = _4412;
            _5209 = _4743;
            _5210 = _4744;
            _5211 = _4745;
            _5212 = _4746;
            _5213 = _4747;
            _5214 = _4748;
            _5215 = _4749;
            _5216 = _4750;
            _5217 = _4751;
          }
        }
        if (__defer_4752_4922) {
          if (!_4753) {
            bool __defer_4932_5094 = false;
            if (_4754) {
              _5095 = _4746;
              _5096 = _4747;
              _5097 = _4748;
              _5098 = _4749;
              _5099 = _4750;
              _5100 = _4751;
              __defer_4932_5094 = true;
            } else {
              _4934 = saturate(_4407);  // [sem: _4407_sat]
              _4935 = 1.0f - _4348;
              _4936 = 1.0f - _4415;
              _4937 = _4936 * _4936;
              _4940 = ((_4937 * _4937) * _4936) + _4415;
              _4941 = 1.0f - _4934;
              _4942 = _4941 * _4941;
              _4947 = 1.0f - _4410;
              _4948 = _4947 * _4947;
              _4975 = (_4934 * 0.31830987f) * ((((_4415 * ((((_4935 * 34.5f) + -59.0f) * _4935) + 24.5f)) * exp2(-0.0f - (max(((_4935 * 73.2f) + -21.2f), 8.9f) * sqrt(_4412)))) + _4940) + ((((1.0f - ((_4942 * _4942) * (_4941 * 0.75f))) * (1.0f - ((_4948 * _4948) * (_4947 * 0.75f)))) - _4940) * saturate((_4935 * 2.2f) + -0.5f)));
              _4978 = saturate(1.0f - saturate(_4413));  // [sem: expr_sat]
              _4979 = _4978 * _4978;
              _4981 = (_4979 * _4979) * _4978;
              _4984 = _4981 * saturate(_4345 * 50.0f);
              _4985 = 1.0f - _4981;
              _4989 = (_4985 * _4344) + _4984;
              _4990 = (_4985 * _4345) + _4984;
              _4991 = (_4985 * _4346) + _4984;
              if (!(_4248 == 29)) {
                _4993 = saturate(_4408);  // [sem: _4408_sat]
                _4994 = 1.0f - _4347;
                _5006 = (((_4412 * _4348) - _4412) * _4412) + 1.0f;
                _5010 = (_4348 / ((_5006 * _5006) * 3.1415927f)) * (0.5f / ((((_4410 * _4994) + _4347) * _4408) + (_4410 * ((_4408 * _4994) + _4347))));
                _5021 = (max((_5010 * _4989), 0.0f) * _4993);
                _5022 = (max((_5010 * _4990), 0.0f) * _4993);
                _5023 = (max((_5010 * _4991), 0.0f) * _4993);
              } else {
                _5021 = 0.0f;
                _5022 = 0.0f;
                _5023 = 0.0f;
              }
              bool __defer_5020_5066 = false;
              bool __defer_5020_5061 = false;
              if (_4321) {
                if (_4248 == 65) {
                  _5067 = _5021;
                  _5068 = _5022;
                  _5069 = _5023;
                  __defer_5020_5066 = true;
                } else {
                  _5031 = 1.0f - _4353;
                  _5043 = (((_4412 * _4354) - _4412) * _4412) + 1.0f;
                  _5047 = (_4354 / ((_5043 * _5043) * 3.1415927f)) * (0.5f / ((((_4410 * _5031) + _4353) * _4408) + (_4410 * ((_4408 * _5031) + _4353))));
                  _5054 = saturate(_4408) * 0.39990234f;
                  _5062 = ((max((_5047 * _4989), 0.0f) * _5054) + (_5021 * 0.60009766f));
                  _5063 = ((max((_5047 * _4990), 0.0f) * _5054) + (_5022 * 0.60009766f));
                  _5064 = ((max((_5047 * _4991), 0.0f) * _5054) + (_5023 * 0.60009766f));
                  __defer_5020_5061 = true;
                }
              } else {
                _5062 = _5021;
                _5063 = _5022;
                _5064 = _5023;
                __defer_5020_5061 = true;
              }
              if (__defer_5020_5061) {
                if (_4248 == 65) {
                  _5067 = _5062;
                  _5068 = _5063;
                  _5069 = _5064;
                  __defer_5020_5066 = true;
                } else {
                  _5095 = _5062;
                  _5096 = _5063;
                  _5097 = _5064;
                  _5098 = _4975;
                  _5099 = _4975;
                  _5100 = _4975;
                  __defer_4932_5094 = true;
                }
              }
              if (__defer_5020_5066) {
                _5071 = _exposure2.x;
                _5072 = max(1e-06f, _5071);
                _5081 = ((_4934 * 50.265484f) * (pow(_4410, 16.0f))) / (((_5072 * _5072) * 1e+06f) + 1.0f);
                _5168 = ((((_5081 * _4193) - _4975) * _4247) + _4975);
                _5169 = ((((_5081 * _4194) - _4975) * _4247) + _4975);
                _5170 = ((((_5081 * _4195) - _4975) * _4247) + _4975);
                _5171 = _4413;
                _5172 = _4412;
                _5173 = _5067;
                _5174 = _5068;
                _5175 = _5069;
              }
            }
            if (__defer_4932_5094) {
              if (or(_4286, (_4248 == 54))) {
                _5105 = dot(float3(_1715, _1716, _1717), float3(_4283, _4284, _4285)) * 2.0f;
                _5109 = _1715 - (_5105 * _4283);
                _5110 = _1716 - (_5105 * _4284);
                _5111 = _1717 - (_5105 * _4285);
                _5112 = _4393 - _5109;
                _5113 = _4394 - _5110;
                _5114 = _4395 - _5111;
                _5116 = rsqrt(dot(float3(_5112, _5113, _5114), float3(_5112, _5113, _5114)));  // [sem: invLength]
                _5117 = _5112 * _5116;
                _5118 = _5113 * _5116;
                _5119 = _5114 * _5116;
                _5120 = -0.0f - _5109;
                _5121 = -0.0f - _5110;
                _5122 = -0.0f - _5111;
                _5124 = saturate(dot(float3(_4283, _4284, _4285), float3(_5120, _5121, _5122)));  // [sem: expr_sat]
                _5126 = saturate(dot(float3(_4283, _4284, _4285), float3(_5117, _5118, _5119)));  // [sem: expr_sat]
                _5128 = saturate(_4408);  // [sem: _4408_sat]
                _5139 = 1.0f - ((_5126 * _5126) * 0.9f);
                _5142 = (0.03183099f / (_5139 * _5139)) * (0.5f / ((((_5124 * 0.9f) + 0.1f) * _4408) + (_5124 * ((_4408 * 0.9f) + 0.1f))));
                _5168 = _5098;
                _5169 = _5099;
                _5170 = _5100;
                _5171 = dot(float3(_5120, _5121, _5122), float3(_5117, _5118, _5119));
                _5172 = _5126;
                _5173 = (((float(half(max((_5142 * _4193), 0.0f) * _5128)) - _5095) * 0.875f) + _5095);
                _5174 = (((float(half(max((_5142 * _4194), 0.0f) * _5128)) - _5096) * 0.875f) + _5096);
                _5175 = (((float(half(max((_5142 * _4195), 0.0f) * _5128)) - _5097) * 0.875f) + _5097);
              } else {
                _5168 = _5098;
                _5169 = _5099;
                _5170 = _5100;
                _5171 = _4413;
                _5172 = _4412;
                _5173 = _5095;
                _5174 = _5096;
                _5175 = _5097;
              }
            }
          } else {
            _5168 = _4749;
            _5169 = _4750;
            _5170 = _4751;
            _5171 = _4413;
            _5172 = _4412;
            _5173 = _4746;
            _5174 = _4747;
            _5175 = _4748;
          }
          _5197 = select(_4755, _4926, _5173) * _3838;
          _5198 = select(_4755, _4927, _5174) * _3839;
          _5199 = select(_4755, _4928, _5175) * _3840;
          _5207 = _5171;
          _5208 = _5172;
          _5209 = select(_4755, 0.0f, _4743);
          _5210 = select(_4755, 0.0f, _4744);
          _5211 = select(_4755, 0.0f, _4745);
          _5212 = select(_4755, (_5197 + _4923), _5197);
          _5213 = select(_4755, (_5198 + _4924), _5198);
          _5214 = select(_4755, (_5199 + _4925), _5199);
          _5215 = (select(_4755, _4929, (-0.0f - min(-0.0f, (-0.0f - _5168)))) * _3838);
          _5216 = (select(_4755, _4930, (-0.0f - min(-0.0f, (-0.0f - _5169)))) * _3839);
          _5217 = (select(_4755, _4931, (-0.0f - min(-0.0f, (-0.0f - _5170)))) * _3840);
        }
      } else {
        _5207 = _4413;
        _5208 = _4412;
        _5209 = _4743;
        _5210 = _4744;
        _5211 = _4745;
        _5212 = _4746;
        _5213 = _4747;
        _5214 = _4748;
        _5215 = _4749;
        _5216 = _4750;
        _5217 = _4751;
      }
    }
    if (_4376) {
      _5221 = max(0.0f, (0.3f - _4407)) * 0.23190688f;
      _5229 = ((_5221 * _3838) + _5215);
      _5230 = ((_5221 * _3839) + _5216);
      _5231 = ((_5221 * _3840) + _5217);
    } else {
      _5229 = _5215;
      _5230 = _5216;
      _5231 = _5217;
    }
    if (_4255) {
      _5235 = max(0.0f, (0.3f - _4407)) * 0.23190688f;
      _5243 = ((_5235 * _3838) + _5229);
      _5244 = ((_5235 * _3839) + _5230);
      _5245 = ((_5235 * _3840) + _5231);
    } else {
      _5243 = _5229;
      _5244 = _5230;
      _5245 = _5231;
    }
    _5247 = 1.0f - (_5207 * 0.85f);
    bool __defer_5242_5609 = false;
    bool __defer_5242_5596 = false;
    bool __defer_5242_5582 = false;
    if (_4321) {
      _5251 = max(4.0f, _4381);
      _5252 = _5251 * _5251;
      _5254 = exp2(_5252 * -225.4211f);
      _5259 = exp2(_5252 * -29.807749f);
      _5267 = exp2(_5252 * -7.7149463f);
      _5273 = exp2(_5252 * -2.5444357f);
      _5275 = _5273 * 0.007f;
      _5280 = exp2(_5252 * -0.72497237f);
      _5295 = saturate(dot(float3(_4393, _4394, _4395), float3((-0.0f - _3317), (-0.0f - _3318), (-0.0f - _3319))) + 0.3f) * 0.31830987f;
      _5583 = ((_5295 * ((((((_5259 * 0.1f) + (_5254 * 0.233f)) + (_5267 * 0.118f)) + (_5273 * 0.113f)) + (_5280 * 0.358f)) + (exp2(_5252 * -0.19469568f) * 0.078f))) + _5243);
      _5584 = ((_5295 * (((((_5259 * 0.336f) + (_5254 * 0.455f)) + (_5267 * 0.198f)) + _5275) + (_5280 * 0.004f))) + _5244);
      _5585 = ((_5295 * (((_5259 * 0.344f) + (_5254 * 0.649f)) + _5275)) + _5245);
      __defer_5242_5582 = true;
    } else {
      bool __defer_5302_5563 = false;
      if (_4418) {
        _5305 = dot(float3(_4193, _4194, _4195), float3(0.212671f, 0.71516f, 0.072169f)) * _4192;
        _5308 = _5305 + (_1646 - (_5305 * _1646));
        _5315 = (pow(_3838, 1.2f));
        _5316 = (pow(_3839, 1.2f));
        _5317 = (pow(_3840, 1.2f));
        _5323 = saturate(abs(dot(float3(_4393, _4394, _4395), float3(_1597, _1598, _1599))));  // [sem: expr_sat]
        _5332 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5323, _4203, saturate(sqrt(sqrt(_4193)))), 0.0f);
        _5335 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5323, _4203, saturate(sqrt(sqrt(_4194)))), 0.0f);
        _5338 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5323, _4203, saturate(sqrt(sqrt(_4195)))), 0.0f);
        _5347 = min(0.99f, _5332.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5348 = min(0.99f, _5335.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5349 = min(0.99f, _5338.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5350 = min(0.99f, _5332.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5351 = min(0.99f, _5335.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5352 = min(0.99f, _5338.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5353 = _5347 * _5347;
        _5354 = _5348 * _5348;
        _5355 = _5349 * _5349;
        _5356 = _5350 * _5350;
        _5357 = _5351 * _5351;
        _5358 = _5352 * _5352;
        _5359 = _5356 * _5350;
        _5360 = _5357 * _5351;
        _5361 = _5358 * _5352;
        _5362 = 1.0f - _5353;
        _5363 = 1.0f - _5354;
        _5364 = 1.0f - _5355;
        _5374 = _5362 * _5362;
        _5375 = _5363 * _5363;
        _5376 = _5364 * _5364;
        _5377 = _5374 * _5362;
        _5378 = _5375 * _5363;
        _5379 = _5376 * _5364;
        _5387 = min(max(_4203, 0.18f), 0.6f);
        _5388 = _5387 * _5387;
        _5389 = _5388 * 0.25f;
        _5390 = _5388 * 4.0f;
        _5392 = (_5348 + _5347) + _5349;
        _5393 = _5347 / _5392;
        _5394 = _5348 / _5392;
        _5395 = _5349 / _5392;
        _5396 = dot(float3(_5388, _5389, _5390), float3(_5393, _5394, _5395));
        _5397 = _5396 * _5396;
        _5401 = (asin(min(max(dot(float3(_1597, _1598, _1599), float3(_1715, _1716, _1717)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1597, _1598, _1599), float3(_4393, _4394, _4395)), -1.0f), 1.0f))) * 0.5f;
        _5402 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5393, _5394, _5395));
        _5412 = _5402 * _5402;
        _5435 = (_5351 + _5350) + _5352;
        _5439 = dot(float3(_5388, _5389, _5390), float3((_5350 / _5435), (_5351 / _5435), (_5352 / _5435)));
        _5443 = sqrt((_5439 * _5439) + (_5397 * 2.0f));
        _5461 = (_5439 * 3.0f) + (_5396 * 2.0f);
        _5468 = (((_5359 + _5350) * ((_5353 * 0.7f) + 1.0f)) * _5443) / ((_5461 * _5359) + _5350);
        _5469 = (((_5360 + _5351) * ((_5354 * 0.7f) + 1.0f)) * _5443) / ((_5461 * _5360) + _5351);
        _5470 = (((_5361 + _5352) * ((_5355 * 0.7f) + 1.0f)) * _5443) / ((_5461 * _5361) + _5352);
        _5474 = _5401 - (((_5412 * (((_5353 * 4.0f) * _5356) + (_5374 * 2.0f))) * (1.0f - ((_5356 * 2.0f) / _5374))) / _5377);
        _5481 = _5401 - (((_5412 * (((_5354 * 4.0f) * _5357) + (_5375 * 2.0f))) * (1.0f - ((_5357 * 2.0f) / _5375))) / _5378);
        _5488 = _5401 - (((_5412 * (((_5355 * 4.0f) * _5358) + (_5376 * 2.0f))) * (1.0f - ((_5358 * 2.0f) / _5376))) / _5379);
        _5496 = (1.0f - _1595) * 2.1f;
        _5517 = (_1595 * 0.31830987f) * saturate(_4407);
        _5564 = _5315;
        _5565 = _5316;
        _5566 = _5317;
        _5567 = (((_5308 * _4396) * _5315) * ((((((_5359 * _5353) / _5377) + ((_5350 * _5353) / _5362)) * _5496) * exp2((((_5474 * _5474) * -0.5f) / ((_5468 * _5468) + _5397)) * 1.442695f)) + _5209));
        _5568 = (((_5308 * _4397) * _5316) * ((((((_5360 * _5354) / _5378) + ((_5351 * _5354) / _5363)) * _5496) * exp2((((_5481 * _5481) * -0.5f) / ((_5469 * _5469) + _5397)) * 1.442695f)) + _5210));
        _5569 = (((_5308 * _4398) * _5317) * ((((((_5361 * _5355) / _5379) + ((_5352 * _5355) / _5364)) * _5496) * exp2((((_5488 * _5488) * -0.5f) / ((_5470 * _5470) + _5397)) * 1.442695f)) + _5211));
        _5570 = (_5517 * _5315);
        _5571 = (_5517 * _5316);
        _5572 = (_5517 * _5317);
        __defer_5302_5563 = true;
      } else {
        if (_4375) {
          if (_4248 == 97) {
            _5610 = ((_5212 * _4396) * _3838);
            _5611 = ((_5213 * _4397) * _3839);
            _5612 = ((_5214 * _4398) * _3840);
            _5613 = (_5243 * _4396);
            _5614 = (_5244 * _4397);
            _5615 = (_5245 * _4398);
            _5616 = _5209;
            _5617 = _5210;
            _5618 = _5211;
            _5619 = _3838;
            _5620 = _3839;
            _5621 = _3840;
            __defer_5242_5609 = true;
          } else {
            if ((uint)((int)(_4248) + (int)(-105)) < (uint)2) {
              _5564 = _3838;
              _5565 = _3839;
              _5566 = _3840;
              _5567 = _5209;
              _5568 = _5210;
              _5569 = _5211;
              _5570 = _5243;
              _5571 = _5244;
              _5572 = _5245;
              __defer_5302_5563 = true;
            } else {
              if (!(_4381 >= 999.9f)) {
                _5548 = ((max(0.002f, _4381) * 0.4f) / ((_4247 * 100.0f) + 0.1f));
              } else {
                _5548 = 1000.0f;
              }
              _5549 = _5548 * _5548;
              _5559 = (((_4247 * 0.25f) * (0.022082746f / (_5247 * _5247))) * max(0.0f, (0.3f - _4407))) * ((exp2(_5549 * -0.48089835f) * 3.0f) + exp2(_5549 * -1.442695f));
              _5583 = (_5559 + _5243);
              _5584 = (_5559 + _5244);
              _5585 = (_5559 + _5245);
              __defer_5242_5582 = true;
            }
          }
        } else {
          _5583 = _5243;
          _5584 = _5244;
          _5585 = _5245;
          __defer_5242_5582 = true;
        }
      }
      if (__defer_5302_5563) {
        _5597 = ((_5212 * _4396) * _5564);
        _5598 = ((_5213 * _4397) * _5565);
        _5599 = ((_5214 * _4398) * _5566);
        _5600 = (_5570 * _4396);
        _5601 = (_5571 * _4397);
        _5602 = (_5572 * _4398);
        _5603 = _5567;
        _5604 = _5568;
        _5605 = _5569;
        _5606 = _5564;
        _5607 = _5565;
        _5608 = _5566;
        __defer_5242_5596 = true;
      }
    }
    if (__defer_5242_5582) {
      _5586 = _5583 * _4396;
      _5587 = _5584 * _4397;
      _5588 = _5585 * _4398;
      _5590 = (_5212 * _4396) * _3838;
      _5592 = (_5213 * _4397) * _3839;
      _5594 = (_5214 * _4398) * _3840;
      bool __branch_chain_5582;
      if (_4248 == 97) {
        _5610 = _5590;
        _5611 = _5592;
        _5612 = _5594;
        _5613 = _5586;
        _5614 = _5587;
        _5615 = _5588;
        _5616 = _5209;
        _5617 = _5210;
        _5618 = _5211;
        _5619 = _3838;
        _5620 = _3839;
        _5621 = _3840;
        __branch_chain_5582 = true;
      } else {
        _5597 = _5590;
        _5598 = _5592;
        _5599 = _5594;
        _5600 = _5586;
        _5601 = _5587;
        _5602 = _5588;
        _5603 = _5209;
        _5604 = _5210;
        _5605 = _5211;
        _5606 = _3838;
        _5607 = _3839;
        _5608 = _3840;
        if (_4358) {
          _5610 = _5597;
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
          __branch_chain_5582 = true;
        } else {
          _5751 = _5600;
          _5752 = _5601;
          _5753 = _5602;
          _5754 = _5603;
          _5755 = _5604;
          _5756 = _5605;
          _5757 = _5597;
          _5758 = _5598;
          _5759 = _5599;
          __branch_chain_5582 = false;
        }
      }
      if (__branch_chain_5582) {
        __defer_5242_5609 = true;
      }
    }
    if (__defer_5242_5596) {
      if (_4358) {
        _5610 = _5597;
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
        __defer_5242_5609 = true;
      } else {
        _5751 = _5600;
        _5752 = _5601;
        _5753 = _5602;
        _5754 = _5603;
        _5755 = _5604;
        _5756 = _5605;
        _5757 = _5597;
        _5758 = _5598;
        _5759 = _5599;
      }
    }
    if (__defer_5242_5609) {
      if (and((_123 < 1000.0f), (_3825 == 0.0h))) {
        if (!(abs(_3318) > 0.99f)) {
          _5629 = -0.0f - _3319;
          _5631 = rsqrt(dot(float3(_5629, 0.0f, _3317), float3(_5629, 0.0f, _3317)));  // [sem: invLength]
          _5635 = (_5631 * _5629);
          _5636 = (_5631 * _3317);
        } else {
          _5635 = 1.0f;
          _5636 = 0.0f;
        }
        _5638 = -0.0f - (_3318 * _5636);
        _5641 = (_5636 * _3317) - (_5635 * _3319);
        _5642 = _5635 * _3318;
        _5644 = rsqrt(dot(float3(_5638, _5641, _5642), float3(_5638, _5641, _5642)));  // [sem: invLength]
        _5652 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5635, 0.0f, _5636), float3(_3980, _3981, _3983)), dot(float3((_5644 * _5638), (_5641 * _5644), (_5644 * _5642)), float3(_3980, _3981, _3983))), 0.0f);
        _5656 = _5652.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5657 = _5652.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5658 = _5652.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5660 = rsqrt(dot(float3(_5656, _5657, _5658), float3(_5656, _5657, _5658)));  // [sem: invLength]
        _5664 = (_5656 * _5660) + _4283;
        _5665 = (_5657 * _5660) + _4284;
        _5666 = (_5658 * _5660) + _4285;
        _5668 = rsqrt(dot(float3(_5664, _5665, _5666), float3(_5664, _5665, _5666)));  // [sem: invLength]
        _5669 = _5664 * _5668;
        _5670 = _5665 * _5668;
        _5671 = _5666 * _5668;
        _5683 = abs(((_104 * 2.0f) * _4264) + -1.0f);
        _5684 = abs(1.0f - ((_105 * 2.0f) * _4265));
        _5687 = saturate(_5683 * _5683);  // [sem: expr_sat]
        _5688 = saturate(_5684 * _5684);  // [sem: expr_sat]
        _5702 = dot(float3((-0.0f - _5669), (-0.0f - _5670), (-0.0f - _5671)), float3(_4393, _4394, _4395));
        _5704 = saturate(dot(float3(_5669, _5670, _5671), float3(_1715, _1716, _1717)));  // [sem: expr_sat]
        _5706 = saturate(1.0f - _5207);  // [sem: expr_sat]
        _5707 = _5706 * _5706;
        _5709 = (_5707 * _5707) * _5706;
        _5725 = 1.0f - ((_5208 * _5208) * 0.9999f);
        _5732 = (max((((3.1830987e-05f / (_5725 * _5725)) * (0.5f / ((((_5704 * 0.9999f) + 0.0001f) * _5702) + (_5704 * ((_5702 * 0.9999f) + 0.0001f))))) * (lerp(_5709, 1.0f, 0.08f))), 0.0f) * saturate(_5702)) + (exp2(log2(saturate(dot(float3(_1715, _1716, _1717), float3(_5669, _5670, _5671)))) * 1024.0f) * 50.0f);
        _5737 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5688 * _5688) * (3.0f - (_5688 * 2.0f)))) * (1.0f - ((_5687 * _5687) * (3.0f - (_5687 * 2.0f)))));
        _5751 = _5613;
        _5752 = _5614;
        _5753 = _5615;
        _5754 = _5616;
        _5755 = _5617;
        _5756 = _5618;
        _5757 = ((((_5737 * _4396) * _5619) * _5732) + _5610);
        _5758 = ((((_5737 * _4397) * _5620) * _5732) + _5611);
        _5759 = ((((_5737 * _4398) * _5621) * _5732) + _5612);
      } else {
        _5751 = _5613;
        _5752 = _5614;
        _5753 = _5615;
        _5754 = _5616;
        _5755 = _5617;
        _5756 = _5618;
        _5757 = _5610;
        _5758 = _5611;
        _5759 = _5612;
      }
    }
    _5766 = _5751 + _3826;
    _5767 = _5752 + _3827;
    _5768 = _5753 + _3828;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_119 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1715, _1716, _1717),
          float3(_4393, _4394, _4395),
          float3(float(select(_1669, _206, _3872)), float(select(_1669, _207, _3873)), float(select(_1669, _208, _3874))),
          _4407,
          float3(_3838, _3839, _3840),
          float3(_4396, _4397, _4398));
      _5766 += _rndx_ft.x;
      _5767 += _rndx_ft.y;
      _5768 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5770 = _frameNumber.x;
    _5771 = (uint)((uint)(_5770)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5771)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5771)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5766)), (half)(half(_5767)), (half)(half(_5768)), 1.0f);
    }
    _5786 = ((uint)(_4248 & 24) > (uint)23);
    if (_4324) {
      _5803 = saturate(exp2((_4319 * _4319) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5793 = _cavityParams.z;
      _5803 = select((_5793 > 0.0f), select(_188, 0.0f, _1709), 1.0f);  // [sem: expr_sat]
    }
    _5805 = _cavityParams.x;
    _5825 = _lightingParams.x;
    _5827 = _sunDirection.y;
    bool __branch_chain_5802;
    if (_5827 > 0.0f) {
      __branch_chain_5802 = true;
    } else {
      _5831 = _moonDirection.y;
      if (_5827 > _5831) {
        __branch_chain_5802 = true;
      } else {
        __branch_chain_5802 = false;
      }
    }
    if (__branch_chain_5802) {
      _5834 = _sunDirection.x;
      _5835 = _sunDirection.z;
      _5840 = _5834;
      _5841 = _5827;
      _5842 = _5835;
    } else {
      _5837 = _moonDirection.x;
      _5838 = _moonDirection.z;
      _5840 = _5837;
      _5841 = _5831;
      _5842 = _5838;
    }
    if (and((_1103 > 0.0f), (_4248 == 55))) {
      _5848 = saturate(dot(float3(_4231, _4232, _4233), float3(_1715, _1716, _1717)));  // [sem: expr_sat]
      _5851 = 1.0f - saturate(dot(float3(_3317, _3318, _3319), float3(_1715, _1716, _1717)));
      _5852 = _5851 * _5851;
      _5856 = (1.0f - ((_5852 * _5852) * _5851)) * 0.96f;
      _5863 = sqrt(((_5848 * _5848) * 0.354308f) + 0.645692f) * ((_1104 * 0.9071999f) + 0.898f);
      _5864 = _5863 * 2.2256844f;
      _5865 = _5863 * 1.9968051f;
      _5866 = _5863 * 1.805706f;
      _5867 = _5863 * 1.6498927f;
      _5884 = 8.570963f / _5863;
      _5885 = _5884 * 0.4493f;
      _5886 = _5884 * 0.5008f;
      _5887 = _5884 * 0.5538f;
      _5888 = _5884 * 0.6061f;
      _5889 = _5885 * abs(_5864 - floor(_5864 + 0.5f));
      _5890 = _5886 * abs(_5865 - floor(_5865 + 0.5f));
      _5891 = _5887 * abs(_5866 - floor(_5866 + 0.5f));
      _5892 = _5888 * abs(_5867 - floor(_5867 + 0.5f));
      _5893 = _5885 - _5889;
      _5894 = _5886 - _5890;
      _5895 = _5887 - _5891;
      _5896 = _5888 - _5892;
      _5921 = exp2((_5893 * _5893) * -1.442695f) + exp2((_5889 * _5889) * -1.442695f);
      _5922 = exp2((_5894 * _5894) * -1.442695f) + exp2((_5890 * _5890) * -1.442695f);
      _5923 = exp2((_5895 * _5895) * -1.442695f) + exp2((_5891 * _5891) * -1.442695f);
      _5924 = exp2((_5896 * _5896) * -1.442695f) + exp2((_5892 * _5892) * -1.442695f);
      _5937 = _5856 * _1103;
      _5938 = saturate((dot(float4(_5921, _5922, _5923, _5924), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5937;
      _5939 = saturate((dot(float4(_5921, _5922, _5923, _5924), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5937;
      _5940 = saturate((dot(float4(_5921, _5922, _5923, _5924), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5937;
      _5941 = _5840 - _1080;
      _5942 = _5841 - _1081;
      _5943 = _5842 - _1082;
      _5945 = rsqrt(dot(float3(_5941, _5942, _5943), float3(_5941, _5942, _5943)));  // [sem: invLength]
      _5950 = saturate(dot(float3(_4231, _4232, _4233), float3((_5945 * _5941), (_5945 * _5942), (_5945 * _5943))));  // [sem: expr_sat]
      _5952 = saturate(dot(float3(_4231, _4232, _4233), float3(_5840, _5841, _5842)));  // [sem: expr_sat]
      _5955 = 1.0f - ((_5950 * _5950) * 0.9919f);
      _5958 = (_5848 * 2.0f) * _5952;
      _5969 = 1.0f - saturate(dot(float3(_3317, _3318, _3319), float3(_5840, _5841, _5842)));
      _5970 = _5969 * _5969;
      _5976 = ((_5825 * 0.96f) * (((0.0012891551f / max(((((_5952 + _5848) - _5958) * 0.09f) + _5958), 1e-05f)) * _5952) / (_5955 * _5955))) * (1.0f - ((_5970 * _5970) * _5969));
      _5987 = saturate(0.9875406f - ((1.0f - _5848) * 0.00161676f)) * _5856;
      _6007 = ((1.0f - _5938) * _5766);
      _6008 = ((1.0f - _5939) * _5767);
      _6009 = ((1.0f - _5940) * _5768);
      _6010 = (((((_4186 * _3838) * _5976) + (_5987 * (max(_3543, 0.0f) / max(((_3534 * _2557) + _3535), 0.001f)))) * _5938) + _3543);
      _6011 = (((((_4187 * _3839) * _5976) + (_5987 * (max(_3545, 0.0f) / max(((_3534 * _2558) + _3535), 0.001f)))) * _5939) + _3545);
      _6012 = (((((_4188 * _3840) * _5976) + (_5987 * (max(_3547, 0.0f) / max(((_3534 * _2559) + _3535), 0.001f)))) * _5940) + _3547);
    } else {
      _6007 = _5766;
      _6008 = _5767;
      _6009 = _5768;
      _6010 = _3543;
      _6011 = _3545;
      _6012 = _3547;
    }
    _6014 = _underwaterLightExtinction;
    if (!(_6014 == 0.0f)) {
      _6018 = _atmosphereSeaBaseline;
      _6020 = _viewPos.y;
      _6021 = _underwaterExtinctionStartDepth;
      _6024 = _underwaterExtinctionEndDepth;
      _6029 = saturate(((_6018 - _6021) - _6020) / (_6024 - _6021));  // [sem: expr_sat]
    } else {
      _6029 = 0.0f;  // [sem: expr_sat]
    }
    _6031 = _underwatertExtinctionScale.x;
    _6036 = _exposure0.x;
    _6038 = _inverseExposureBoostMax;
    _6042 = exp2(((-0.0f - ((_6014 * _6029) * _6031)) / min(_6038, max(1.0f, _6036))) * 1.442695f);
    if (and((_186 == 2), (_4248 != 55))) {
      _6059 = (_4248 == 64);
      _6060 = select(_6059, 0.15f, 0.07f);
      _6062 = _4231 - _3317;
      _6063 = _4232 - _3318;
      _6064 = _4233 - _3319;
      _6073 = _1667 + -0.5f;
      _6074 = _6073 * 0.4f;
      _6084 = ((_6074 + 0.2f) + (saturate(float(_279) * 10.0f) * 0.8f)) * select(_6059, 0.51f, 0.34f);
      _6087 = (((((_6074 + 0.1f) + (saturate(sqrt(((_6063 * _6063) + (_6062 * _6062)) + (_6064 * _6064)) * 3.3333333f) * 0.9f)) * 0.2f) - _6084) * _4204) + _6084;
      _6093 = saturate(_6073 * 2.5000002f);  // [sem: expr_sat]
      _6103 = (saturate(_6087 * 33.333336f) * (lerp(_6060, 0.7f, _4204))) * (1.0f - (((_6093 * _6093) * (1.0f - _4204)) * (3.0f - (_6093 * 2.0f))));
      if (!(_6103 <= 0.0f)) {
        _6109 = _4204 * (_4193 + -0.04f);
        _6110 = _4204 * (_4194 + -0.04f);
        _6111 = _4204 * (_4195 + -0.04f);
        _6118 = _2862 * _2862;
        _6120 = (_6118 * _6118) * _2862;
        _6124 = (_6109 + 0.04f) + ((0.96f - _6109) * _6120);
        _6125 = (_6110 + 0.04f) + ((0.96f - _6110) * _6120);
        _6126 = (_6111 + 0.04f) + ((0.96f - _6111) * _6120);
        _6130 = 1.0f / max(_6124, 0.0001f);
        _6131 = 1.0f / max(_6125, 0.0001f);
        _6132 = 1.0f / max(_6126, 0.0001f);
        _6133 = _6120 * 1.0054687f;
        _6135 = 1.0054687f - _6133;
        _6136 = _6135 * _6135;
        _6141 = 0.17f - (_4204 * 0.17f);
        _6142 = _6141 + (_4204 * _4193);
        _6143 = _6141 + (_4204 * _4194);
        _6144 = _6141 + (_4204 * _4195);
        _6145 = sqrt(_6142);
        _6146 = sqrt(_6143);
        _6147 = sqrt(_6144);
        _6148 = dot(float3(1.0f, _2862, _4204), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _6149 = dot(float3(1.0f, _2862, _4204), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _6150 = dot(float3(1.0f, _2862, _4204), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _6151 = dot(float3(1.0f, _2862, _4204), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _6183 = (dot(float3(1.0f, _2862, _4204), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _6136) - (_6149 * 0.5f);
        _6184 = (dot(float3(1.0f, _2862, _4204), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _6136) - (_6150 * 0.5f);
        _6185 = (dot(float3(1.0f, _2862, _4204), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _6136) - (_6151 * 0.5f);
        _6186 = (_6133 + -0.0054686805f) + ((dot(float3(1.0f, _2862, _4204), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _6136) - (_6148 * 0.5f));
        _6205 = dot(float3(1.0f, _2862, _4204), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _6206 = dot(float3(1.0f, _2862, _4204), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _6207 = dot(float3(1.0f, _2862, _4204), float3(-4.546882f, 0.117584586f, 7.106242f));
        _6208 = dot(float3(1.0f, _2862, _4204), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _6229 = 1.0f / ((_4204 * 0.026411017f) + 0.001f);
        _6230 = _6229 * -0.5f;
        _6235 = (_6229 * 0.01772913f) + 0.5f;
        _6244 = dot(float3(_4204, _2862, (_4204 * _2862)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _6246 = -0.13003345f - (_4204 * 0.6489883f);
        _6251 = sqrt(((_1723 * _1723) * 0.46277f) + 0.53723f) * _6087;
        _6258 = cos(dot(float3(_6251, _6142, saturate((_6230 * _6142) + _6235)), float3(30.282892f, _6246, 2.3884685f)) + _6244);
        _6259 = cos(dot(float3(_6251, _6143, saturate((_6230 * _6143) + _6235)), float3(34.52816f, _6246, 2.3884685f)) + _6244);
        _6260 = cos(dot(float3(_6251, _6144, saturate((_6230 * _6144) + _6235)), float3(41.511383f, _6246, 2.3884685f)) + _6244);
        _6273 = max((((((((_6185 * _6145) + _6184) * _6145) + _6183) * _6145) + _6186) + ((((((((_6208 * _6145) + _6207) * _6145) + _6206) * _6145) + _6205) + (_6258 * ((((((_6151 * _6145) + _6150) * _6145) + _6149) * _6145) + _6148))) * _6258)), 0.0f);
        _6274 = max((((((((_6185 * _6146) + _6184) * _6146) + _6183) * _6146) + _6186) + ((((((((_6208 * _6146) + _6207) * _6146) + _6206) * _6146) + _6205) + (_6259 * ((((((_6151 * _6146) + _6150) * _6146) + _6149) * _6146) + _6148))) * _6259)), 0.0f);
        _6275 = max((((((((_6185 * _6147) + _6184) * _6147) + _6183) * _6147) + _6186) + ((((((((_6208 * _6147) + _6207) * _6147) + _6206) * _6147) + _6205) + (_6260 * ((((((_6151 * _6147) + _6150) * _6147) + _6149) * _6147) + _6148))) * _6260)), 0.0f);
        _6279 = dot(float3(_6124, _6125, _6126), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_6273, _6274, _6275), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _6283 = ((min(_6279, 1.0f) - _6279) * _4204) + _6279;
        _6299 = max((((((_6273 * _6130) * _6283) + -1.0f) * _6103) + 1.0f), 0.0f);
        _6300 = max((((((_6274 * _6131) * _6283) + -1.0f) * _6103) + 1.0f), 0.0f);
        _6301 = max((((((_6275 * _6132) * _6283) + -1.0f) * _6103) + 1.0f), 0.0f);
        _6302 = _6299 * _6124;
        _6304 = _6301 * _6126;
        _6309 = max((min(_6299, _6301) - _6300), 0.0f) + _6300;
        _6311 = dot(float3(_6302, (_6309 * _6125), _6304), float3(0.2126f, 0.7152f, 0.0722f));
        _6314 = select((_6311 > 0.0001f), (dot(float3(_6302, (_6300 * _6125), _6304), float3(0.2126f, 0.7152f, 0.0722f)) / _6311), 1.0f);
        _6322 = min((_6314 * _6299), _6130);
        _6323 = min((_6314 * _6309), _6131);
        _6324 = min((_6314 * _6301), _6132);
      } else {
        _6322 = 1.0f;
        _6323 = 1.0f;
        _6324 = 1.0f;
      }
    } else {
      _6322 = 1.0f;
      _6323 = 1.0f;
      _6324 = 1.0f;
    }
    _6325 = select(_4321, 1.0f, (select((_5805 == 0.0f), 1.0f, _5803) * select(and(_187, _5786), (1.0f - _1709), 1.0f)));
    _6332 = min(60000.0f, (((_6010 - min(0.0f, (-0.0f - (_5757 * _6042)))) * _6325) * _6322));
    _6333 = min(60000.0f, (((_6011 - min(0.0f, (-0.0f - (_5758 * _6042)))) * _6325) * _6323));
    _6334 = min(60000.0f, (((_6012 - min(0.0f, (-0.0f - (_5759 * _6042)))) * _6325) * _6324));
    _6336 = _renderParams.x;
    _6337 = 1.0f - _6336;
    _6344 = half((_6336 * _4193) + _6337);
    _6345 = half((_6336 * _4194) + _6337);
    _6346 = half((_6336 * _4195) + _6337);
    _6347 = _4248 & -5;
    if (!or(((uint)((int)(_4248) + (int)(-53)) < (uint)2), (_6347 == 33))) {
      if (_6347 == 51) {
        _6363 = _3825;
        _6364 = saturate(((float(_6344) + float(_6345)) + float(_6346)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6363 = _3825;
        _6364 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6363 = 0.0h;
      _6364 = 1.0f;  // [sem: expr_sat]
    }
    _6365 = float(_6363);
    _6366 = float(_6344);
    _6367 = float(_6345);
    _6368 = float(_6346);
    _6374 = (0.7f / min(max(max(max(_6366, _6367), _6368), 0.01f), 0.7f)) * _6364;
    _6381 = ((_6374 * _6366) + -0.04f) * _6365;
    _6382 = ((_6374 * _6367) + -0.04f) * _6365;
    _6383 = ((_6374 * _6368) + -0.04f) * _6365;
    _6384 = _6381 + 0.04f;
    _6385 = _6382 + 0.04f;
    _6386 = _6383 + 0.04f;
    if (or(_4350, or(_4417, or(_4416, or((_4248 == 33), (_4248 == 53)))))) {
      _6398 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1723), (1.0f - _1667)), 0.0f);
      _6402 = _6398.x;
      _6403 = _6398.y;
    } else {
      _6402 = _3534;
      _6403 = _3535;
    }
    _6407 = (_6402 * _6384) + _6403;
    _6408 = (_6402 * _6385) + _6403;
    _6409 = (_6402 * _6386) + _6403;
    _6411 = (1.0f - _6402) - _6403;
    _6418 = ((0.96f - _6381) * 0.04761905f) + _6384;
    _6419 = ((0.96f - _6382) * 0.04761905f) + _6385;
    _6420 = ((0.96f - _6383) * 0.04761905f) + _6386;
    _6437 = saturate(1.0f - _3820);  // [sem: expr_sat]
    _6438 = (((_6407 * _6418) / (1.0f - (_6411 * _6418))) * _6411) * _6437;
    _6439 = (((_6408 * _6419) / (1.0f - (_6411 * _6419))) * _6411) * _6437;
    _6440 = (((_6409 * _6420) / (1.0f - (_6411 * _6420))) * _6411) * _6437;
    _6451 = float(1.0h - _6363);
    _6461 = half(((_6451 * _6366) * saturate((1.0f - _6407) - _6438)) + _6438);
    _6462 = half(((_6451 * _6367) * saturate((1.0f - _6408) - _6439)) + _6439);
    _6463 = half(((_6451 * _6368) * saturate((1.0f - _6409) - _6440)) + _6440);
    _6464 = (_4248 == 65);
    if (_6464) {
      _6472 = _exposure2.x;
      _6473 = max(1e-06f, _6472);
      _6481 = (exp2(log2(saturate(dot(float3(_4231, _4232, _4233), float3(_1715, _1716, _1717)))) * 16.0f) * 50.265484f) / (((_6473 * _6473) * 1e+06f) + 1.0f);
      _6498 = (((((float(_6461) * _6007) * _6481) - _6007) * _1673) + _6007);
      _6499 = (((((float(_6462) * _6008) * _6481) - _6008) * _1673) + _6008);
      _6500 = (((((float(_6463) * _6009) * _6481) - _6009) * _1673) + _6009);
    } else {
      _6498 = _6007;
      _6499 = _6008;
      _6500 = _6009;
    }
    _6502 = _renderParams2.x;
    if (and(_4321, (_6502 == 0.0f))) {
      _6516 = true;
      _6517 = (half)(exp2((half)((half)(log2(_6461)) * 0.5h)));
      _6518 = (half)(exp2((half)((half)(log2(_6462)) * 0.5h)));
      _6519 = (half)(exp2((half)((half)(log2(_6463)) * 0.5h)));
    } else {
      _6516 = false;
      _6517 = _6461;
      _6518 = _6462;
      _6519 = _6463;
    }
    _6520 = float(_6517);
    _6521 = float(_6518);
    _6522 = float(_6519);
    _6526 = (min(65535.0f, _5754) + _3829) + (_6520 * _6498);
    _6527 = (min(65535.0f, _5755) + _3830) + (_6521 * _6499);
    _6528 = (min(65535.0f, _5756) + _3831) + (_6522 * _6500);
    _6557 = exp2((saturate(_1105) * 20.0f) + -8.0f) + -0.00390625f;
    _6558 = _6557 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6559 = _6557 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6560 = _6557 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6573 = ((_6558 * 0.61312f) + (_6559 * 0.33951f)) + (_6560 * 0.04737f);
    _6574 = ((_6558 * 0.0702f) + (_6559 * 0.91636f)) + (_6560 * 0.01345f);
    _6575 = ((_6558 * 0.02062f) + (_6559 * 0.10958f)) + (_6560 * 0.8698f);
    if (_1034) {
      _6581 = (_6573 + _6526);
      _6582 = (_6574 + _6527);
      _6583 = (_6575 + _6528);
    } else {
      _6581 = _6526;
      _6582 = _6527;
      _6583 = _6528;
    }
    _6593 = (_6581 * select(_6516, _6520, 1.0f)) + (_6365 * _6332);
    _6594 = (_6582 * select(_6516, _6521, 1.0f)) + (_6365 * _6333);
    _6595 = (_6583 * select(_6516, _6522, 1.0f)) + (_6365 * _6334);
    if (!_144) {
      _6597 = QuadReadLaneAt(_6593, 0);
      _6598 = QuadReadLaneAt(_6594, 0);
      _6599 = QuadReadLaneAt(_6595, 0);
      _6600 = QuadReadLaneAt(_6593, 1);
      _6601 = QuadReadLaneAt(_6594, 1);
      _6602 = QuadReadLaneAt(_6595, 1);
      _6606 = QuadReadLaneAt(_6593, 2);
      _6607 = QuadReadLaneAt(_6594, 2);
      _6608 = QuadReadLaneAt(_6595, 2);
      _6612 = QuadReadLaneAt(_6593, 3);
      _6613 = QuadReadLaneAt(_6594, 3);
      _6614 = QuadReadLaneAt(_6595, 3);
      _6622 = ((((_6600 + _6597) + _6606) + _6612) * 0.25f);
      _6623 = ((((_6601 + _6598) + _6607) + _6613) * 0.25f);
      _6624 = ((((_6602 + _6599) + _6608) + _6614) * 0.25f);
    } else {
      _6622 = _6593;
      _6623 = _6594;
      _6624 = _6595;
    }
    _6627 = ((((int)(_101) | (int)(_103)) & 1) == 0);
    [branch]
    if (_6627) {
      _6629 = dot(float3(_6622, _6623, _6624), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _6622), min(60000.0f, _6623), min(60000.0f, _6624), min(60000.0f, select((_2309 != 0), (-0.0f - _6629), _6629)));
    }
    if (!_144) {
      _6642 = QuadReadLaneAt(_6332, 0);
      _6643 = QuadReadLaneAt(_6333, 0);
      _6644 = QuadReadLaneAt(_6334, 0);
      _6645 = QuadReadLaneAt(_6332, 1);
      _6646 = QuadReadLaneAt(_6333, 1);
      _6647 = QuadReadLaneAt(_6334, 1);
      _6651 = QuadReadLaneAt(_6332, 2);
      _6652 = QuadReadLaneAt(_6333, 2);
      _6653 = QuadReadLaneAt(_6334, 2);
      _6657 = QuadReadLaneAt(_6332, 3);
      _6658 = QuadReadLaneAt(_6333, 3);
      _6659 = QuadReadLaneAt(_6334, 3);
      _6667 = ((((_6645 + _6642) + _6651) + _6657) * 0.25f);
      _6668 = ((((_6646 + _6643) + _6652) + _6658) * 0.25f);
      _6669 = ((((_6647 + _6644) + _6653) + _6659) * 0.25f);
    } else {
      _6667 = _6332;
      _6668 = _6333;
      _6669 = _6334;
    }
    _6684 = _isPhotosensitiveMode_isAllolwBlood;
    _6689 = _exposure0.y;
    _6692 = (min(_6689, 20.0f) * 0.01f) * select(((_6684 & 2) != 0), 0.02f, 1.0f);
    _6699 = max(min(60000.0f, (_6692 * (pow(_6667, 1.25f)))), 1e-05f);
    _6700 = max(min(60000.0f, (_6692 * (pow(_6668, 1.25f)))), 1e-05f);
    _6701 = max(min(60000.0f, (_6692 * (pow(_6669, 1.25f)))), 1e-05f);
    _6707 = (max(max(_6699, _6700), _6701) + min(min(_6699, _6700), _6701)) * 0.5f;
    _6711 = min(_6707, 100.0f);
    _6712 = _6711 * (_6699 / _6707);
    _6713 = _6711 * (_6700 / _6707);
    _6714 = _6711 * (_6701 / _6707);
    _6715 = (float)((int)(_101));
    _6716 = (float)((int)(_103));
    _6720 = _bufferSizeAndInvSize.z;
    _6721 = _bufferSizeAndInvSize.w;
    _6723 = _glareSourceSpecularSize.x;
    _6724 = _glareSourceSpecularSize.y;
    _6725 = (float)((uint)((uint)(_6723)));
    _6726 = (float)((uint)((uint)(_6724)));
    _6727 = _6725 * _6720;
    _6729 = _6726 * _6721;
    _6733 = (int)(floor(_6727 * (_6715 + 1.0f)));
    _6734 = (int)(floor(_6729 * (_6716 + 1.0f)));
    if (_6627) {
      [branch]
      if (and((_6734 != ((int)(floor(_6729 * (_6716 + -1.0f))))), (_6733 != ((int)(floor(_6727 * (_6715 + -1.0f))))))) {
        _6754 = ((((float)((int)(_6733))) + 0.5f) / _6725) + _1799;
        _6755 = ((((float)((int)(_6734))) + 0.5f) / _6726) - _1800;
        _6757 = _glareSourceSpecularHistoryWeight;
        _6767 = select(or(or((_6754 < 0.0f), (_6754 > 1.0f)), or((_6755 < 0.0f), (_6755 > 1.0f))), 1.0f, saturate(max(_6757, max(_2513, saturate(1.0f - (saturate(_2343) * 2.0f))))));
        [branch]
        if (_6767 < 1.0f) {
          _6772 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6754, _6755), 0.0f);
          _6779 = min(0.0f, (-0.0f - _6772.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6780 = min(0.0f, (-0.0f - _6772.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6781 = min(0.0f, (-0.0f - _6772.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6792 = (((_6779 + _6712) * _6767) - _6779);
          _6793 = (((_6780 + _6713) * _6767) - _6780);
          _6794 = (((_6781 + _6714) * _6767) - _6781);
        } else {
          _6792 = _6712;
          _6793 = _6713;
          _6794 = _6714;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6733, _6734)] = float3(_6792, _6793, _6794);
      }
    }
    if (_5786) {
      _6806 = and((_6363 == 0.0h), and(and((_6517 < 0.010002136h), (_6518 < 0.010002136h)), (_6519 < 0.010002136h)));
    } else {
      _6806 = false;
    }
    _6807 = (_4248 == 96);
    if (or(or(_5786, or(_4355, or(_6807, _4321))), and((_123 <= 10.0f), _4350))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6332)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6333)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6334)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3287)))))));
      _6833 = _enableSpecularBlur;
      bool __defer_6814_6839 = false;
      if (or(_4321, (_6833 != 0))) {
        if (!_6464) {
          __defer_6814_6839 = true;
        } else {
          _6848 = _6581;
          _6849 = _6582;
          _6850 = _6583;
        }
      } else {
        if (or(_6807, _4355)) {
          __defer_6814_6839 = true;
        } else {
          _6848 = _6581;
          _6849 = _6582;
          _6850 = _6583;
        }
      }
      if (__defer_6814_6839) {
        _6848 = (_6581 + _6332);
        _6849 = (_6582 + _6333);
        _6850 = (_6583 + _6334);
      }
    } else {
      _6848 = (_6581 + _6332);
      _6849 = (_6582 + _6333);
      _6850 = (_6583 + _6334);
    }
    if (and(_1034, ((uint)((int)(_4248) + (int)(-51)) > (uint)16))) {
      _6855 = dot(float3(_6573, _6574, _6575), float3(0.212671f, 0.71516f, 0.072169f));
      _6859 = max((max(_6855, 1.0f) / max(_6855, 0.1f)), 0.0f);
      _6870 = ((_6848 - _6573) + (_6859 * _6573));
      _6871 = ((_6849 - _6574) + (_6859 * _6574));
      _6872 = ((_6850 - _6575) + (_6859 * _6575));
    } else {
      _6870 = _6848;
      _6871 = _6849;
      _6872 = _6850;
    }
    _6873 = min(60000.0f, _6870);
    _6874 = min(60000.0f, _6871);
    _6875 = min(60000.0f, _6872);
    if (!_128) {
      [branch]
      if (_6806) {
        _6880 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _6881 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _6882 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _6887 = (_6880 + _6873);
        _6888 = (_6881 + _6874);
        _6889 = (_6882 + _6875);
      } else {
        _6887 = _6873;
        _6888 = _6874;
        _6889 = _6875;
      }
      _6891 = _renderParams.y;
      if (!(_6891 == 0.0f)) {
        _6895 = _exposure3.w;
        _6898 = dot(float3(_6887, _6888, _6889), float3(0.212671f, 0.71516f, 0.072169f));
        _6899 = min((max(0.01f, _6895) * 4096.0f), _6898);
        _6903 = max(1e-09f, _6898);
        _6908 = ((_6899 * _6887) / _6903);
        _6909 = ((_6899 * _6888) / _6903);
        _6910 = ((_6899 * _6889) / _6903);
      } else {
        _6908 = _6887;
        _6909 = _6888;
        _6910 = _6889;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_119 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1646), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6908 *= _rndx_ao;
        _6909 *= _rndx_ao;
        _6910 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_6908, _6909, _6910, 1.0f);
    }
  }
}
