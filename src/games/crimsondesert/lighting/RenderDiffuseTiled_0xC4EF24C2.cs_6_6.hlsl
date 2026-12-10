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
  float _4433;
  float _4575;
  float _4741;
  float _4742;
  float _4743;
  float _4744;
  float _4745;
  float _4746;
  float _4747;
  float _4748;
  float _4749;
  float _4921;
  float _4922;
  float _4923;
  float _4924;
  float _4925;
  float _4926;
  float _4927;
  float _4928;
  float _4929;
  float _5019;
  float _5020;
  float _5021;
  float _5060;
  float _5061;
  float _5062;
  float _5065;
  float _5066;
  float _5067;
  float _5093;
  float _5094;
  float _5095;
  float _5096;
  float _5097;
  float _5098;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5173;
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
  float _5215;
  float _5227;
  float _5228;
  float _5229;
  float _5241;
  float _5242;
  float _5243;
  float _5546;
  float _5562;
  float _5563;
  float _5564;
  float _5565;
  float _5566;
  float _5567;
  float _5568;
  float _5569;
  float _5570;
  float _5581;
  float _5582;
  float _5583;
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
  float _5619;
  float _5633;
  float _5634;
  float _5749;
  float _5750;
  float _5751;
  float _5752;
  float _5753;
  float _5754;
  float _5755;
  float _5756;
  float _5757;
  float _5801;
  float _5823;
  half _5884;
  float _5885;
  float _5923;
  float _5924;
  float _6019;
  float _6020;
  float _6021;
  bool _6037;
  half _6038;
  half _6039;
  half _6040;
  float _6102;
  float _6103;
  float _6104;
  float _6143;
  float _6144;
  float _6145;
  float _6188;
  float _6189;
  float _6190;
  float _6347;
  float _6348;
  float _6349;
  bool _6361;
  float _6403;
  float _6404;
  float _6405;
  float _6425;
  float _6426;
  float _6427;
  float _6442;
  float _6443;
  float _6444;
  float _6463;
  float _6464;
  float _6465;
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
  bool _1650;
  bool _1655;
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
  float _4399;
  float _4401;
  float _4402;
  float _4403;
  float _4404;
  float _4405;
  float _4406;
  float _4408;
  float _4410;
  float _4411;
  float _4413;
  bool _4414;
  bool _4415;
  bool _4416;
  float _4418;
  float _4420;
  int _4424;
  int _4428;
  float _4447;
  float _4451;
  float4 _4456;
  float _4463;
  float _4464;
  float _4465;
  float _4466;
  float _4477;
  float _4478;
  float _4484;
  float _4488;
  float _4489;
  float _4490;
  float _4494;
  float _4495;
  float _4496;
  float _4503;
  float _4507;
  float _4512;
  float _4514;
  float _4516;
  int _4518;
  float _4523;
  float _4525;
  float _4526;
  float _4528;
  float _4529;
  float _4530;
  float _4531;
  float _4532;
  float _4536;
  float _4537;
  float _4538;
  float _4539;
  float _4541;
  float _4547;
  float _4553;
  float _4554;
  float _4560;
  float _4563;
  float _4579;
  float _4588;
  float _4593;
  float _4599;
  float _4600;
  float _4604;
  float _4605;
  float _4610;
  float _4622;
  float _4626;
  float _4636;
  float _4637;
  float _4641;
  float _4643;
  float _4644;
  float _4660;
  float _4667;
  float _4677;
  float _4688;
  float _4693;
  float _4712;
  float _4714;
  float _4716;
  float _4718;
  float _4725;
  float _4726;
  float _4727;
  float _4737;
  float _4738;
  float _4739;
  bool _4751;
  bool _4752;
  bool _4753;
  float _4760;
  float _4768;
  float _4774;
  float _4775;
  float _4776;
  float _4777;
  float _4778;
  float _4779;
  float _4780;
  float _4787;
  float _4800;
  float _4803;
  float _4804;
  float _4806;
  float _4809;
  float _4810;
  float _4811;
  float _4815;
  float _4816;
  float _4817;
  float _4818;
  float _4819;
  float _4820;
  float _4832;
  float _4836;
  float _4840;
  float _4841;
  float _4842;
  float _4843;
  float _4855;
  float _4859;
  float _4875;
  float _4880;
  float _4881;
  float _4891;
  float _4916;
  float _4932;
  float _4933;
  float _4934;
  float _4935;
  float _4938;
  float _4939;
  float _4940;
  float _4945;
  float _4946;
  float _4973;
  float _4976;
  float _4977;
  float _4979;
  float _4982;
  float _4983;
  float _4987;
  float _4988;
  float _4989;
  float _4991;
  float _4992;
  float _5004;
  float _5008;
  float _5029;
  float _5041;
  float _5045;
  float _5052;
  float _5069;
  float _5070;
  float _5079;
  float _5103;
  float _5107;
  float _5108;
  float _5109;
  float _5110;
  float _5111;
  float _5112;
  float _5114;
  float _5115;
  float _5116;
  float _5117;
  float _5118;
  float _5119;
  float _5120;
  float _5122;
  float _5124;
  float _5126;
  float _5137;
  float _5140;
  float _5195;
  float _5196;
  float _5197;
  float _5219;
  float _5233;
  float _5245;
  float _5249;
  float _5250;
  float _5252;
  float _5257;
  float _5265;
  float _5271;
  float _5273;
  float _5278;
  float _5293;
  float _5303;
  float _5306;
  float _5313;
  float _5314;
  float _5315;
  float _5321;
  float2 _5330;
  float2 _5333;
  float2 _5336;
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
  float _5362;
  float _5372;
  float _5373;
  float _5374;
  float _5375;
  float _5376;
  float _5377;
  float _5385;
  float _5386;
  float _5387;
  float _5388;
  float _5390;
  float _5391;
  float _5392;
  float _5393;
  float _5394;
  float _5395;
  float _5399;
  float _5400;
  float _5410;
  float _5433;
  float _5437;
  float _5441;
  float _5459;
  float _5466;
  float _5467;
  float _5468;
  float _5472;
  float _5479;
  float _5486;
  float _5494;
  float _5515;
  float _5547;
  float _5557;
  float _5584;
  float _5585;
  float _5586;
  float _5588;
  float _5590;
  float _5592;
  float _5627;
  float _5629;
  float _5636;
  float _5639;
  float _5640;
  float _5642;
  float4 _5650;
  float _5654;
  float _5655;
  float _5656;
  float _5658;
  float _5662;
  float _5663;
  float _5664;
  float _5666;
  float _5667;
  float _5668;
  float _5669;
  float _5681;
  float _5682;
  float _5685;
  float _5686;
  float _5700;
  float _5702;
  float _5704;
  float _5705;
  float _5707;
  float _5723;
  float _5730;
  float _5735;
  float _5764;
  float _5765;
  float _5766;
  int _5768;
  uint _5769;
  bool _5784;
  float _5791;
  float _5803;
  float _5808;
  float _5812;
  float _5814;
  float _5815;
  float _5818;
  float _5825;
  float _5830;
  float _5832;
  float _5836;
  float _5849;
  float _5853;
  float _5854;
  float _5855;
  float _5857;
  float _5858;
  half _5865;
  half _5866;
  half _5867;
  int _5868;
  float _5886;
  float _5887;
  float _5888;
  float _5889;
  float _5895;
  float _5902;
  float _5903;
  float _5904;
  float _5905;
  float _5906;
  float _5907;
  float2 _5919;
  float _5928;
  float _5929;
  float _5930;
  float _5932;
  float _5939;
  float _5940;
  float _5941;
  float _5958;
  float _5959;
  float _5960;
  float _5961;
  float _5972;
  half _5982;
  half _5983;
  half _5984;
  bool _5985;
  float _5993;
  float _5994;
  float _6002;
  float _6023;
  float _6041;
  float _6042;
  float _6043;
  float _6047;
  float _6048;
  float _6049;
  float _6078;
  float _6079;
  float _6080;
  float _6081;
  float _6094;
  float _6095;
  float _6096;
  float _6114;
  float _6115;
  float _6116;
  float _6118;
  float _6119;
  float _6120;
  float _6121;
  float _6122;
  float _6123;
  float _6127;
  float _6128;
  float _6129;
  float _6133;
  float _6134;
  float _6135;
  bool _6148;
  float _6150;
  float _6163;
  float _6164;
  float _6165;
  float _6166;
  float _6167;
  float _6168;
  float _6172;
  float _6173;
  float _6174;
  float _6178;
  float _6179;
  float _6180;
  int _6205;
  float _6210;
  float _6213;
  float _6214;
  float _6221;
  float _6222;
  float _6223;
  float _6229;
  float _6233;
  float _6237;
  float _6238;
  float _6242;
  float _6243;
  int _6245;
  int _6246;
  float _6247;
  float _6248;
  float _6249;
  float _6251;
  int _6255;
  int _6256;
  float _6276;
  float _6277;
  float _6279;
  float _6289;
  float3 _6291;
  float _6301;
  float _6302;
  float _6303;
  float _6309;
  float _6313;
  float _6320;
  float _6321;
  float _6322;
  float3 _6327;
  float _6334;
  float _6335;
  float _6336;
  bool _6362;
  int _6388;
  float _6410;
  float _6414;
  float _6428;
  float _6429;
  float _6430;
  float _6435;
  float _6436;
  float _6437;
  float _6446;
  float _6450;
  float _6453;
  float _6454;
  float _6458;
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
      if (_188) {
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_120 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1706), float(_1707), float(_1708));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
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
    _1724 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1725 = (_1724 == 0);
    if (_1725) {
      bool __defer_1726_1742 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1726_1742 = true;
        } else {
          _1745 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1726_1742 = true;
            } else {
              _1745 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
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
        _1745 = (_120 == 98);
      }
    } else {
      _1745 = true;
    }
    [branch]
    if (_1675) {
      _1754 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1754 = _115.x;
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
      _1789 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1795 = (_1789.x * 2.0f);
      _1796 = (_1789.y * 2.0f);
    } else {
      _1795 = (((mad(_1764, _1754, mad(_1760, _1038, (_1756 * _1036))) + _1768) / _1782) - _1036);
      _1796 = (((mad(_1765, _1754, mad(_1761, _1038, (_1757 * _1036))) + _1769) / _1782) - _1038);
    }
    _1798 = _555 / max(1e-07f, _1754);
    _1799 = _1795 * 0.5f;
    _1800 = _1796 * 0.5f;
    _1801 = _1799 + _112;
    _1802 = _113 - _1800;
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
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1855_1873 = true;
        } else {
          _1884 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1855_1873 = true;
            } else {
              _1884 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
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
    _1893 = _1892 * abs(_112 + -0.5f);
    _1894 = _1891 * 2.0f;
    _1895 = _1894 * abs(_113 + -0.5f);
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
      _2050 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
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
      _2298 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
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
    _2383 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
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
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2521)), (half)(half(_2522)), (half)(half(_2523)), (half)(half(_2514)));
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
        _2579 = _188;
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
      _2644 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2644 = min(1000.0f, _2635);
    }
    _2647 = _nearFarProj.x;
    _2648 = _2647 / (_2644 + _124);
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
    _2684 = mad(_2660, _115.x, _2674) + _2664;
    _2685 = (mad(_2658, _115.x, _2666) + _2662) / _2684;
    _2686 = (mad(_2659, _115.x, _2670) + _2663) / _2684;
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
    _2739 = saturate(saturate(1.0f - (((_2708 * _124) / max(0.001f, _1723)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2713 * 0.075f)) + max(0.02f, _2627)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2708) * 0.75f)));
    if (_2623 == 64) {
      _2748 = ((saturate(_124 * 0.25f) * (_2739 + -0.39990234f)) + 0.39990234f);
    } else {
      _2748 = _2739;
    }
    _2750 = (_2713 * 16.0f) + 16.0f;
    _2756 = select((_2713 > 1.0f), 0.0f, saturate((1.0f / _2750) * (_124 - _2750)));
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
    _2777 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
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
    _2869 = exp2(log2(saturate(max(((1.0f - _2628) * 0.75f), (1.0f - _1723)))) * 0.1f);
    _2871 = (_2628 * _2628) + 1.001f;
    _2887 = select(_2702, 1.0f, saturate((_2370 * _2370) * exp2(((((_2781 * 40.0f) * ((_2869 + _2871) / (_2871 - _2869))) + 1.0f) * 0.5f) * log2(saturate(_2628 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2623)) + (uint)(-12))) < (uint)9), or((_2145 != 0), (_2623 == 40)))) {
      _2901 = ((saturate(_124 * 0.005f) * (_2887 + -1.0f)) + 1.0f);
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
      _2960 = (_2956 * ((_2687 * 0.5f) + _112)) + -0.5f;
      _2961 = (_2957 * (_113 - (_2688 * 0.5f))) + -0.5f;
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
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3273)), (half)(half(_3274)), (half)(half(_3275)), (half)(half(select(_2949, (-0.0f - _3263), _3263))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2903 * 0.984375f) + 0.015625f);
    _3287 = select(_2949, 0.0f, _3263);
    _3292 = float(half(lerp(_3287, 1.0f, _2627)));
    _3293 = (_2699 == 64);
    _3295 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3293)) & _3295) == 0) {
      _3312 = saturate(exp2((_3292 * _3292) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3302 = _cavityParams.z;
      _3312 = select((_3302 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _3314 = _cavityParams.x;
    _3315 = (_3314 == 0.0f);
    _3316 = select(_3315, 1.0f, _3312);
    _3317 = float(_207);
    _3318 = float(_208);
    _3319 = float(_209);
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
          _3571 = exp2(log2(_3287) * (saturate(_124 * 0.03125f) + 1.0f));
          _3573 = _viewPos.x;
          _3574 = _viewPos.y;
          _3575 = _viewPos.z;
          _3581 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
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
    _3833 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3838 = float(_3833.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3839 = float(_3833.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3840 = float(_3833.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1675) {
      _3844 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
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
    _4187 = _lightingParams.x;
    _4189 = _renderParams2.w;
    _4190 = float(_3821);
    _4191 = float(_3822);
    _4192 = float(_3823);
    if (!_2571) {
      _4198 = and(_188, ((uint)((int)(_1600) + (int)(-105)) < (uint)2));
    } else {
      _4198 = true;
    }
    _4200 = float(max(0.010002136h, _3824));
    _4201 = float(_3825);
    _4204 = (_1600 == 107);
    _4207 = or(_1669, or(((uint)((int)(_1600) + (int)(-11)) < (uint)9), or(_4204, _4198)));
    if (or((_1711 == 26), or((_1600 == 105), (_1600 == 28)))) {
      _4218 = true;
      _4220 = _4218;
      _4221 = _4204;
    } else {
      _4215 = (_1600 == 106);
      if (!(_1600 == 19)) {
        _4218 = _4215;
        _4220 = _4218;
        _4221 = _4204;
      } else {
        _4220 = _4215;
        _4221 = true;
      }
    }
    _4228 = float(_3872);
    _4229 = float(_3873);
    _4230 = float(_3874);
    _4232 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1600 == 97) {
      _4244 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4232.x)) >> 2)))) * 0.015873017f);
      _4245 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4232.x) & 2)))) >> 1) + (int)(97));
      _4246 = 0.0f;
      _4247 = 0.0f;
      _4248 = 0.0f;
      _4249 = 0.0f;
    } else {
      _4244 = select(_4207, _4201, 0.0f);
      _4245 = _1600;
      _4246 = _1150;
      _4247 = _1151;
      _4248 = _1152;
      _4249 = _1153;
    }
    _4252 = (_4245 == 40);
    _4256 = float(saturate(_208));
    _4257 = _4256 * _4256;
    _4258 = _4257 * _4257;
    _4259 = _4258 * _4258;
    _4261 = _bufferSizeAndInvSize.z;
    _4262 = _bufferSizeAndInvSize.w;
    _4270 = ((_4259 * _4259) * select(or(or(_2374, or(_4220, _4221)), _4252), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4261 * _107), (_4262 * _108)), 0.0f))).y);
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
    _4316 = float(_3824);
    _4317 = _4245 & -2;
    _4318 = (_4317 == 64);
    _4321 = ((((int)(uint)(_4318)) & _3295) == 0);
    if (_4321) {
      _4334 = saturate(exp2((_4316 * _4316) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4324 = _cavityParams.z;
      _4334 = select((_4324 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _4335 = select(_3315, 1.0f, _4334);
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
        _4369 = _188;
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
    _4378 = exp2(log2(float(_3833.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4371;
    if (_3877) {
      __branch_chain_4371 = true;
    } else {
      _4381 = _moonDirection.y;
      if (_3876 > _4381) {
        __branch_chain_4371 = true;
      } else {
        __branch_chain_4371 = false;
      }
    }
    if (__branch_chain_4371) {
      _4384 = _sunDirection.x;
      _4385 = _sunDirection.z;
      _4390 = _4384;
      _4391 = _3876;
      _4392 = _4385;
    } else {
      _4387 = _moonDirection.x;
      _4388 = _moonDirection.z;
      _4390 = _4387;
      _4391 = _4381;
      _4392 = _4388;
    }
    _4393 = _4187 * _3973;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4168/_4169/_4170 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4394 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4168 * _4393) : ((((_4168 * 0.61312f) + (_4169 * 0.33951f)) + (_4170 * 0.04737f)) * _4393);
    _4395 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4169 * _4393) : ((((_4168 * 0.0702f) + (_4169 * 0.91636f)) + (_4170 * 0.01345f)) * _4393);
    _4396 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4170 * _4393) : ((((_4168 * 0.02062f) + (_4169 * 0.10958f)) + (_4170 * 0.8698f)) * _4393);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4397 = _4390 - _1080;
    _4398 = _4391 - _1081;
    _4399 = _4392 - _1082;
    _4401 = rsqrt(dot(float3(_4397, _4398, _4399), float3(_4397, _4398, _4399)));  // [sem: invLength]
    _4402 = _4401 * _4397;
    _4403 = _4401 * _4398;
    _4404 = _4401 * _4399;
    _4405 = dot(float3(float(select(_1669, _207, _3872)), float(select(_1669, _208, _3873)), float(select(_1669, _209, _3874))), float3(_4390, _4391, _4392));
    _4406 = dot(float3(_4280, _4281, _4282), float3(_4390, _4391, _4392));
    _4408 = saturate(dot(float3(_4280, _4281, _4282), float3(_1715, _1716, _1717)));  // [sem: expr_sat]
    _4410 = saturate(dot(float3(_4280, _4281, _4282), float3(_4402, _4403, _4404)));  // [sem: expr_sat]
    _4411 = dot(float3(_1715, _1716, _1717), float3(_4402, _4403, _4404));
    _4413 = saturate(dot(float3(_4390, _4391, _4392), float3(_4402, _4403, _4404)));  // [sem: expr_sat]
    _4414 = (_4317 == 66);
    _4415 = (_4245 == 52);
    _4416 = or(_4415, _4414);
    bool __defer_4389_4740 = false;
    if (_4416) {
      _4418 = max(0.05f, _4200);
      _4420 = _bevelParams.y;
      if (_4415) {
        _4424 = _globalLightParams.z;
        _4428 = _globalLightParams.w;
        _4433 = (((asfloat(_4424) * _4200) + _4420) + (asfloat(_4428) * float(_279)));
      } else {
        _4433 = _4420;
      }
      _4447 = _2635 + 1.0f;
      _4451 = (_1595 * 7.0f) + 1.0f;
      _4456 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1599 * _3318) - (_1598 * _3319)), ((_1597 * _3319) - (_1599 * _3317)), ((_1598 * _3317) - (_1597 * _3318)))) * 2.0f) / _4447) * _4451), (((dot(float3(_1075, _1076, _1077), float3(_1597, _1598, _1599)) * 0.5f) / _4447) * _4451)), 0.0f);
      _4463 = saturate((_4200 * 2.0f) + (_1595 * 0.5f));  // [sem: expr_sat]
      _4464 = _4456.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4465 = _4456.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4466 = _4456.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4477 = dot(float3(_1597, _1598, _1599), float3(_4390, _4391, _4392));
      _4478 = dot(float3(_1597, _1598, _1599), float3(_1715, _1716, _1717));
      _4484 = cos(abs(asin(_4478) - asin(_4477)) * 0.5f);
      _4488 = _4390 - (_4477 * _1597);
      _4489 = _4391 - (_4477 * _1598);
      _4490 = _4392 - (_4477 * _1599);
      _4494 = _1715 - (_4478 * _1597);
      _4495 = _1716 - (_4478 * _1598);
      _4496 = _1717 - (_4478 * _1599);
      _4503 = rsqrt((dot(float3(_4494, _4495, _4496), float3(_4494, _4495, _4496)) * dot(float3(_4488, _4489, _4490), float3(_4488, _4489, _4490))) + 0.0001f) * dot(float3(_4488, _4489, _4490), float3(_4494, _4495, _4496));
      _4507 = sqrt(saturate((_4503 * 0.5f) + 0.5f));
      _4512 = _debugNormal.x;
      _4514 = _debugNormal.y;
      _4516 = _4418 * _4418;
      _4518 = _globalLightParams.y;
      _4523 = _variableRateShadingParams.z;
      _4525 = saturate(_4523 * _4516);  // [sem: expr_sat]
      _4526 = _variableRateShadingParams.w;
      _4528 = saturate(_4526 * _4516);  // [sem: expr_sat]
      _4529 = _4418 * 0.4f;
      _4530 = log2(_4190);
      _4531 = log2(_4191);
      _4532 = log2(_4192);
      _4536 = _4478 + _4477;
      _4537 = _4536 - (_4512 * _4433);
      _4538 = _4507 * 1.4142135f;
      _4539 = saturate(asfloat(_4518) * _4516) * _4538;
      _4541 = (_4537 * _4537) * -0.5f;
      _4547 = exp2((_4541 / (_4539 * _4539)) * 1.442695f) / (_4539 * 2.5066283f);
      _4553 = 1.0f - sqrt(saturate((dot(float3(_1715, _1716, _1717), float3(_4390, _4391, _4392)) * 0.5f) + 0.5f));
      _4554 = _4553 * _4553;
      _4560 = (_4507 * 0.25f) * (((_4554 * _4554) * (_4553 * 0.9534794f)) + 0.046520565f);
      if (_4245 == 66) {
        _4563 = (_4529 * _4529) * _4538;
        _4575 = (((exp2((_4541 / (_4563 * _4563)) * 1.442695f) / (_4563 * 2.5066283f)) + _4547) * _4560);
      } else {
        _4575 = (_4560 * _4547);
      }
      _4579 = _4536 - _4433;
      _4588 = 1.0f / ((1.19f / _4484) + (_4484 * 0.36f));
      _4593 = ((_4588 * (0.6f - (_4503 * 0.8f))) + 1.0f) * _4507;
      _4599 = 1.0f - (sqrt(saturate(1.0f - (_4593 * _4593))) * _4484);
      _4600 = _4599 * _4599;
      _4604 = 0.9534794f - ((_4600 * _4600) * (_4599 * 0.9534794f));
      _4605 = _4588 * _4593;
      _4610 = (sqrt(1.0f - (_4605 * _4605)) * 0.5f) / _4484;
      _4622 = ((_4604 * _4604) * (exp2((((_4579 * _4579) * -0.5f) / (_4525 * _4525)) * 1.442695f) / (_4525 * 2.5066283f))) * exp2(-5.741926f - (_4503 * 5.265837f));
      _4626 = _4536 - (_4514 * _4433);
      _4636 = 1.0f - (_4484 * 0.5f);
      _4637 = _4636 * _4636;
      _4641 = (_4637 * _4637) * (0.9534794f - (_4484 * 0.4767397f));
      _4643 = 0.9534794f - _4641;
      _4644 = 0.8f / _4484;
      _4660 = (((_4643 * _4643) * (_4641 + 0.046520565f)) * (exp2((((_4626 * _4626) * -0.5f) / (_4528 * _4528)) * 1.442695f) / (_4528 * 2.5066283f))) * exp2((_4503 * 24.525816f) + -24.208424f);
      _4667 = saturate(_4406);  // [sem: _4406_sat]
      _4677 = -0.0f - _4667;
      _4688 = saturate((_4406 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4693 = max(0.001f, dot(float3(_4190, _4191, _4192), float3(0.3f, 0.59f, 0.11f)));
      _4712 = ((((1.0f - abs(_4406)) - _4688) * 0.33f) + _4688) * 0.07957747f;
      _4714 = (exp2(log2(_4190 / _4693) * (1.0f - _3838)) * _4712) * sqrt(_4190);
      _4716 = (exp2(log2(_4191 / _4693) * (1.0f - _3839)) * _4712) * sqrt(_4191);
      _4718 = (exp2(log2(_4192 / _4693) * (1.0f - _3840)) * _4712) * sqrt(_4192);
      _4725 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4660 * exp2(log2(exp2(_4530)) * _4644)) + (_4622 * exp2(_4610 * _4530))) * _4677)))));
      _4726 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4660 * exp2(log2(exp2(_4531)) * _4644)) + (_4622 * exp2(_4610 * _4531))) * _4677)))));
      _4727 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4660 * exp2(log2(exp2(_4532)) * _4644)) + (_4622 * exp2(_4610 * _4532))) * _4677)))));
      _4737 = -0.0f - min(0.0f, ((_3838 * 0.31830987f) * min(0.0f, (-0.0f - ((_4575 * (lerp(_4464, 1.0f, _4463))) * _4667)))));
      _4738 = -0.0f - min(0.0f, ((_3839 * 0.31830987f) * min(0.0f, (-0.0f - ((_4575 * (lerp(_4465, 1.0f, _4463))) * _4667)))));
      _4739 = -0.0f - min(0.0f, ((_3840 * 0.31830987f) * min(0.0f, (-0.0f - ((_4575 * (lerp(_4466, 1.0f, _4463))) * _4667)))));
      if (!_4414) {
        _4741 = _4725;
        _4742 = _4726;
        _4743 = _4727;
        _4744 = _4737;
        _4745 = _4738;
        _4746 = _4739;
        _4747 = _4714;
        _4748 = _4716;
        _4749 = _4718;
        __defer_4389_4740 = true;
      } else {
        _5205 = _4411;
        _5206 = _4410;
        _5207 = _4725;
        _5208 = _4726;
        _5209 = _4727;
        _5210 = _4737;
        _5211 = _4738;
        _5212 = _4739;
        _5213 = _4714;
        _5214 = _4716;
        _5215 = _4718;
      }
    } else {
      _4741 = 0.0f;
      _4742 = 0.0f;
      _4743 = 0.0f;
      _4744 = 0.0f;
      _4745 = 0.0f;
      _4746 = 0.0f;
      _4747 = 0.0f;
      _4748 = 0.0f;
      _4749 = 0.0f;
      __defer_4389_4740 = true;
    }
    if (__defer_4389_4740) {
      if (!_4415) {
        _4751 = (_4245 == 33);
        _4752 = (_4245 == 53);
        _4753 = or(_4751, _4752);
        bool __defer_4750_4920 = false;
        if (_4753) {
          _4760 = _effectiveMetallicForVelvet;
          _4768 = (saturate(_4405) * 0.31830987f) * (((saturate(1.0f - _4760) + -1.0f) * _4249) + 1.0f);
          _4774 = max(dot(float3(_4190, _4191, _4192), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4775 = sqrt(_4190);
          _4776 = sqrt(_4191);
          _4777 = sqrt(_4192);
          _4778 = _4775 - _4774;
          _4779 = _4776 - _4774;
          _4780 = _4777 - _4774;
          _4787 = saturate(1.0f - (pow(_4408, 4.0f)));  // [sem: expr_sat]
          _4800 = (((_4779 * _4246) + _4774) + ((_4779 * (_4249 - _4246)) * _4787)) * _4247;
          _4803 = saturate(1.0f - saturate(_4411));  // [sem: expr_sat]
          _4804 = _4803 * _4803;
          _4806 = (_4804 * _4804) * _4803;
          _4809 = _4806 * saturate(_4800 * 50.0f);
          _4810 = 1.0f - _4806;
          _4811 = _4810 * _4247;
          _4815 = (_4811 * (((_4778 * _4246) + _4774) + (_4787 * (_4778 * (_4249 - _4246))))) + _4809;
          _4816 = (_4810 * _4800) + _4809;
          _4817 = (_4811 * (((_4780 * _4246) + _4774) + ((_4780 * (_4249 - _4246)) * _4787))) + _4809;
          _4818 = min(_4410, 0.9999f);
          _4819 = _4818 * _4818;
          _4820 = 1.0f - _4819;
          _4832 = (((exp2(((-0.0f - _4819) / (_4820 * _4345)) * 1.442695f) * 4.0f) / (_4820 * _4820)) + 1.0f) / ((_4345 * 12.566371f) + 3.1415927f);
          _4836 = ((_4408 + _4406) - (_4408 * _4406)) * 4.0f;
          _4840 = (_4815 * _4832) / _4836;
          _4841 = (_4816 * _4832) / _4836;
          _4842 = (_4817 * _4832) / _4836;
          _4843 = 1.0f - _4344;
          _4855 = (((_4410 * _4345) - _4410) * _4410) + 1.0f;
          _4859 = (_4345 / ((_4855 * _4855) * 3.1415927f)) * (0.5f / ((((_4408 * _4843) + _4344) * _4405) + (_4408 * ((_4405 * _4843) + _4344))));
          _4875 = saturate(_4406);  // [sem: _4406_sat]
          _4880 = (_4248 * 1.5f) + 2.5f;
          _4881 = _4880 * _4880;
          _4891 = (max(0.0f, (0.3f - _4405)) * 0.25f) * ((exp2(_4881 * -0.48089835f) * 3.0f) + exp2(_4881 * -1.442695f));
          _4916 = (((1.0f - _4249) * 0.4774648f) * saturate(_4248)) * saturate((pow(_4410, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4405))) * 3.0f));
          _4921 = (_4916 * _4775);
          _4922 = (_4916 * _4776);
          _4923 = (_4916 * _4777);
          _4924 = ((((max((_4859 * _4815), 0.0f) - _4840) * _4246) + _4840) * _4875);
          _4925 = ((((max((_4859 * _4816), 0.0f) - _4841) * _4246) + _4841) * _4875);
          _4926 = ((((max((_4859 * _4817), 0.0f) - _4842) * _4246) + _4842) * _4875);
          _4927 = (((_4775 * _3838) * _4891) + _4768);
          _4928 = (((_4776 * _3839) * _4891) + _4768);
          _4929 = (((_4777 * _3840) * _4891) + _4768);
          __defer_4750_4920 = true;
        } else {
          if (or((_4405 > 0.0f), (_4406 > 0.0f))) {
            _4921 = 0.0f;
            _4922 = 0.0f;
            _4923 = 0.0f;
            _4924 = 0.0f;
            _4925 = 0.0f;
            _4926 = 0.0f;
            _4927 = 0.0f;
            _4928 = 0.0f;
            _4929 = 0.0f;
            __defer_4750_4920 = true;
          } else {
            _5205 = _4411;
            _5206 = _4410;
            _5207 = _4741;
            _5208 = _4742;
            _5209 = _4743;
            _5210 = _4744;
            _5211 = _4745;
            _5212 = _4746;
            _5213 = _4747;
            _5214 = _4748;
            _5215 = _4749;
          }
        }
        if (__defer_4750_4920) {
          if (!_4751) {
            bool __defer_4930_5092 = false;
            if (_4752) {
              _5093 = _4744;
              _5094 = _4745;
              _5095 = _4746;
              _5096 = _4747;
              _5097 = _4748;
              _5098 = _4749;
              __defer_4930_5092 = true;
            } else {
              _4932 = saturate(_4405);  // [sem: _4405_sat]
              _4933 = 1.0f - _4345;
              _4934 = 1.0f - _4413;
              _4935 = _4934 * _4934;
              _4938 = ((_4935 * _4935) * _4934) + _4413;
              _4939 = 1.0f - _4932;
              _4940 = _4939 * _4939;
              _4945 = 1.0f - _4408;
              _4946 = _4945 * _4945;
              _4973 = (_4932 * 0.31830987f) * ((((_4413 * ((((_4933 * 34.5f) + -59.0f) * _4933) + 24.5f)) * exp2(-0.0f - (max(((_4933 * 73.2f) + -21.2f), 8.9f) * sqrt(_4410)))) + _4938) + ((((1.0f - ((_4940 * _4940) * (_4939 * 0.75f))) * (1.0f - ((_4946 * _4946) * (_4945 * 0.75f)))) - _4938) * saturate((_4933 * 2.2f) + -0.5f)));
              _4976 = saturate(1.0f - saturate(_4411));  // [sem: expr_sat]
              _4977 = _4976 * _4976;
              _4979 = (_4977 * _4977) * _4976;
              _4982 = _4979 * saturate(_4342 * 50.0f);
              _4983 = 1.0f - _4979;
              _4987 = (_4983 * _4341) + _4982;
              _4988 = (_4983 * _4342) + _4982;
              _4989 = (_4983 * _4343) + _4982;
              if (!(_4245 == 29)) {
                _4991 = saturate(_4406);  // [sem: _4406_sat]
                _4992 = 1.0f - _4344;
                _5004 = (((_4410 * _4345) - _4410) * _4410) + 1.0f;
                _5008 = (_4345 / ((_5004 * _5004) * 3.1415927f)) * (0.5f / ((((_4408 * _4992) + _4344) * _4406) + (_4408 * ((_4406 * _4992) + _4344))));
                _5019 = (max((_5008 * _4987), 0.0f) * _4991);
                _5020 = (max((_5008 * _4988), 0.0f) * _4991);
                _5021 = (max((_5008 * _4989), 0.0f) * _4991);
              } else {
                _5019 = 0.0f;
                _5020 = 0.0f;
                _5021 = 0.0f;
              }
              bool __defer_5018_5064 = false;
              bool __defer_5018_5059 = false;
              if (_4318) {
                if (_4245 == 65) {
                  _5065 = _5019;
                  _5066 = _5020;
                  _5067 = _5021;
                  __defer_5018_5064 = true;
                } else {
                  _5029 = 1.0f - _4350;
                  _5041 = (((_4410 * _4351) - _4410) * _4410) + 1.0f;
                  _5045 = (_4351 / ((_5041 * _5041) * 3.1415927f)) * (0.5f / ((((_4408 * _5029) + _4350) * _4406) + (_4408 * ((_4406 * _5029) + _4350))));
                  _5052 = saturate(_4406) * 0.39990234f;
                  _5060 = ((max((_5045 * _4987), 0.0f) * _5052) + (_5019 * 0.60009766f));
                  _5061 = ((max((_5045 * _4988), 0.0f) * _5052) + (_5020 * 0.60009766f));
                  _5062 = ((max((_5045 * _4989), 0.0f) * _5052) + (_5021 * 0.60009766f));
                  __defer_5018_5059 = true;
                }
              } else {
                _5060 = _5019;
                _5061 = _5020;
                _5062 = _5021;
                __defer_5018_5059 = true;
              }
              if (__defer_5018_5059) {
                if (_4245 == 65) {
                  _5065 = _5060;
                  _5066 = _5061;
                  _5067 = _5062;
                  __defer_5018_5064 = true;
                } else {
                  _5093 = _5060;
                  _5094 = _5061;
                  _5095 = _5062;
                  _5096 = _4973;
                  _5097 = _4973;
                  _5098 = _4973;
                  __defer_4930_5092 = true;
                }
              }
              if (__defer_5018_5064) {
                _5069 = _exposure2.x;
                _5070 = max(1e-06f, _5069);
                _5079 = ((_4932 * 50.265484f) * (pow(_4408, 16.0f))) / (((_5070 * _5070) * 1e+06f) + 1.0f);
                _5166 = ((((_5079 * _4190) - _4973) * _4244) + _4973);
                _5167 = ((((_5079 * _4191) - _4973) * _4244) + _4973);
                _5168 = ((((_5079 * _4192) - _4973) * _4244) + _4973);
                _5169 = _4411;
                _5170 = _4410;
                _5171 = _5065;
                _5172 = _5066;
                _5173 = _5067;
              }
            }
            if (__defer_4930_5092) {
              if (or(_4283, (_4245 == 54))) {
                _5103 = dot(float3(_1715, _1716, _1717), float3(_4280, _4281, _4282)) * 2.0f;
                _5107 = _1715 - (_5103 * _4280);
                _5108 = _1716 - (_5103 * _4281);
                _5109 = _1717 - (_5103 * _4282);
                _5110 = _4390 - _5107;
                _5111 = _4391 - _5108;
                _5112 = _4392 - _5109;
                _5114 = rsqrt(dot(float3(_5110, _5111, _5112), float3(_5110, _5111, _5112)));  // [sem: invLength]
                _5115 = _5110 * _5114;
                _5116 = _5111 * _5114;
                _5117 = _5112 * _5114;
                _5118 = -0.0f - _5107;
                _5119 = -0.0f - _5108;
                _5120 = -0.0f - _5109;
                _5122 = saturate(dot(float3(_4280, _4281, _4282), float3(_5118, _5119, _5120)));  // [sem: expr_sat]
                _5124 = saturate(dot(float3(_4280, _4281, _4282), float3(_5115, _5116, _5117)));  // [sem: expr_sat]
                _5126 = saturate(_4406);  // [sem: _4406_sat]
                _5137 = 1.0f - ((_5124 * _5124) * 0.9f);
                _5140 = (0.03183099f / (_5137 * _5137)) * (0.5f / ((((_5122 * 0.9f) + 0.1f) * _4406) + (_5122 * ((_4406 * 0.9f) + 0.1f))));
                _5166 = _5096;
                _5167 = _5097;
                _5168 = _5098;
                _5169 = dot(float3(_5118, _5119, _5120), float3(_5115, _5116, _5117));
                _5170 = _5124;
                _5171 = (((float(half(max((_5140 * _4190), 0.0f) * _5126)) - _5093) * 0.875f) + _5093);
                _5172 = (((float(half(max((_5140 * _4191), 0.0f) * _5126)) - _5094) * 0.875f) + _5094);
                _5173 = (((float(half(max((_5140 * _4192), 0.0f) * _5126)) - _5095) * 0.875f) + _5095);
              } else {
                _5166 = _5096;
                _5167 = _5097;
                _5168 = _5098;
                _5169 = _4411;
                _5170 = _4410;
                _5171 = _5093;
                _5172 = _5094;
                _5173 = _5095;
              }
            }
          } else {
            _5166 = _4747;
            _5167 = _4748;
            _5168 = _4749;
            _5169 = _4411;
            _5170 = _4410;
            _5171 = _4744;
            _5172 = _4745;
            _5173 = _4746;
          }
          _5195 = select(_4753, _4924, _5171) * _3838;
          _5196 = select(_4753, _4925, _5172) * _3839;
          _5197 = select(_4753, _4926, _5173) * _3840;
          _5205 = _5169;
          _5206 = _5170;
          _5207 = select(_4753, 0.0f, _4741);
          _5208 = select(_4753, 0.0f, _4742);
          _5209 = select(_4753, 0.0f, _4743);
          _5210 = select(_4753, (_5195 + _4921), _5195);
          _5211 = select(_4753, (_5196 + _4922), _5196);
          _5212 = select(_4753, (_5197 + _4923), _5197);
          _5213 = (select(_4753, _4927, (-0.0f - min(-0.0f, (-0.0f - _5166)))) * _3838);
          _5214 = (select(_4753, _4928, (-0.0f - min(-0.0f, (-0.0f - _5167)))) * _3839);
          _5215 = (select(_4753, _4929, (-0.0f - min(-0.0f, (-0.0f - _5168)))) * _3840);
        }
      } else {
        _5205 = _4411;
        _5206 = _4410;
        _5207 = _4741;
        _5208 = _4742;
        _5209 = _4743;
        _5210 = _4744;
        _5211 = _4745;
        _5212 = _4746;
        _5213 = _4747;
        _5214 = _4748;
        _5215 = _4749;
      }
    }
    if (_4373) {
      _5219 = max(0.0f, (0.3f - _4405)) * 0.23190688f;
      _5227 = ((_5219 * _3838) + _5213);
      _5228 = ((_5219 * _3839) + _5214);
      _5229 = ((_5219 * _3840) + _5215);
    } else {
      _5227 = _5213;
      _5228 = _5214;
      _5229 = _5215;
    }
    if (_4252) {
      _5233 = max(0.0f, (0.3f - _4405)) * 0.23190688f;
      _5241 = ((_5233 * _3838) + _5227);
      _5242 = ((_5233 * _3839) + _5228);
      _5243 = ((_5233 * _3840) + _5229);
    } else {
      _5241 = _5227;
      _5242 = _5228;
      _5243 = _5229;
    }
    _5245 = 1.0f - (_5205 * 0.85f);
    bool __defer_5240_5607 = false;
    bool __defer_5240_5594 = false;
    bool __defer_5240_5580 = false;
    if (_4318) {
      _5249 = max(4.0f, _4378);
      _5250 = _5249 * _5249;
      _5252 = exp2(_5250 * -225.4211f);
      _5257 = exp2(_5250 * -29.807749f);
      _5265 = exp2(_5250 * -7.7149463f);
      _5271 = exp2(_5250 * -2.5444357f);
      _5273 = _5271 * 0.007f;
      _5278 = exp2(_5250 * -0.72497237f);
      _5293 = saturate(dot(float3(_4390, _4391, _4392), float3((-0.0f - _3317), (-0.0f - _3318), (-0.0f - _3319))) + 0.3f) * 0.31830987f;
      _5581 = ((_5293 * ((((((_5257 * 0.1f) + (_5252 * 0.233f)) + (_5265 * 0.118f)) + (_5271 * 0.113f)) + (_5278 * 0.358f)) + (exp2(_5250 * -0.19469568f) * 0.078f))) + _5241);
      _5582 = ((_5293 * (((((_5257 * 0.336f) + (_5252 * 0.455f)) + (_5265 * 0.198f)) + _5273) + (_5278 * 0.004f))) + _5242);
      _5583 = ((_5293 * (((_5257 * 0.344f) + (_5252 * 0.649f)) + _5273)) + _5243);
      __defer_5240_5580 = true;
    } else {
      bool __defer_5300_5561 = false;
      if (_4416) {
        _5303 = dot(float3(_4190, _4191, _4192), float3(0.212671f, 0.71516f, 0.072169f)) * _4189;
        _5306 = _5303 + (_1646 - (_5303 * _1646));
        _5313 = (pow(_3838, 1.2f));
        _5314 = (pow(_3839, 1.2f));
        _5315 = (pow(_3840, 1.2f));
        _5321 = saturate(abs(dot(float3(_4390, _4391, _4392), float3(_1597, _1598, _1599))));  // [sem: expr_sat]
        _5330 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5321, _4200, saturate(sqrt(sqrt(_4190)))), 0.0f);
        _5333 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5321, _4200, saturate(sqrt(sqrt(_4191)))), 0.0f);
        _5336 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5321, _4200, saturate(sqrt(sqrt(_4192)))), 0.0f);
        _5345 = min(0.99f, _5330.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5346 = min(0.99f, _5333.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5347 = min(0.99f, _5336.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5348 = min(0.99f, _5330.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5349 = min(0.99f, _5333.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5350 = min(0.99f, _5336.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5351 = _5345 * _5345;
        _5352 = _5346 * _5346;
        _5353 = _5347 * _5347;
        _5354 = _5348 * _5348;
        _5355 = _5349 * _5349;
        _5356 = _5350 * _5350;
        _5357 = _5354 * _5348;
        _5358 = _5355 * _5349;
        _5359 = _5356 * _5350;
        _5360 = 1.0f - _5351;
        _5361 = 1.0f - _5352;
        _5362 = 1.0f - _5353;
        _5372 = _5360 * _5360;
        _5373 = _5361 * _5361;
        _5374 = _5362 * _5362;
        _5375 = _5372 * _5360;
        _5376 = _5373 * _5361;
        _5377 = _5374 * _5362;
        _5385 = min(max(_4200, 0.18f), 0.6f);
        _5386 = _5385 * _5385;
        _5387 = _5386 * 0.25f;
        _5388 = _5386 * 4.0f;
        _5390 = (_5346 + _5345) + _5347;
        _5391 = _5345 / _5390;
        _5392 = _5346 / _5390;
        _5393 = _5347 / _5390;
        _5394 = dot(float3(_5386, _5387, _5388), float3(_5391, _5392, _5393));
        _5395 = _5394 * _5394;
        _5399 = (asin(min(max(dot(float3(_1597, _1598, _1599), float3(_1715, _1716, _1717)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1597, _1598, _1599), float3(_4390, _4391, _4392)), -1.0f), 1.0f))) * 0.5f;
        _5400 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5391, _5392, _5393));
        _5410 = _5400 * _5400;
        _5433 = (_5349 + _5348) + _5350;
        _5437 = dot(float3(_5386, _5387, _5388), float3((_5348 / _5433), (_5349 / _5433), (_5350 / _5433)));
        _5441 = sqrt((_5437 * _5437) + (_5395 * 2.0f));
        _5459 = (_5437 * 3.0f) + (_5394 * 2.0f);
        _5466 = (((_5357 + _5348) * ((_5351 * 0.7f) + 1.0f)) * _5441) / ((_5459 * _5357) + _5348);
        _5467 = (((_5358 + _5349) * ((_5352 * 0.7f) + 1.0f)) * _5441) / ((_5459 * _5358) + _5349);
        _5468 = (((_5359 + _5350) * ((_5353 * 0.7f) + 1.0f)) * _5441) / ((_5459 * _5359) + _5350);
        _5472 = _5399 - (((_5410 * (((_5351 * 4.0f) * _5354) + (_5372 * 2.0f))) * (1.0f - ((_5354 * 2.0f) / _5372))) / _5375);
        _5479 = _5399 - (((_5410 * (((_5352 * 4.0f) * _5355) + (_5373 * 2.0f))) * (1.0f - ((_5355 * 2.0f) / _5373))) / _5376);
        _5486 = _5399 - (((_5410 * (((_5353 * 4.0f) * _5356) + (_5374 * 2.0f))) * (1.0f - ((_5356 * 2.0f) / _5374))) / _5377);
        _5494 = (1.0f - _1595) * 2.1f;
        _5515 = (_1595 * 0.31830987f) * saturate(_4405);
        _5562 = _5313;
        _5563 = _5314;
        _5564 = _5315;
        _5565 = (((_5306 * _4394) * _5313) * ((((((_5357 * _5351) / _5375) + ((_5348 * _5351) / _5360)) * _5494) * exp2((((_5472 * _5472) * -0.5f) / ((_5466 * _5466) + _5395)) * 1.442695f)) + _5207));
        _5566 = (((_5306 * _4395) * _5314) * ((((((_5358 * _5352) / _5376) + ((_5349 * _5352) / _5361)) * _5494) * exp2((((_5479 * _5479) * -0.5f) / ((_5467 * _5467) + _5395)) * 1.442695f)) + _5208));
        _5567 = (((_5306 * _4396) * _5315) * ((((((_5359 * _5353) / _5377) + ((_5350 * _5353) / _5362)) * _5494) * exp2((((_5486 * _5486) * -0.5f) / ((_5468 * _5468) + _5395)) * 1.442695f)) + _5209));
        _5568 = (_5515 * _5313);
        _5569 = (_5515 * _5314);
        _5570 = (_5515 * _5315);
        __defer_5300_5561 = true;
      } else {
        if (_4372) {
          if (_4245 == 97) {
            _5608 = ((_5210 * _4394) * _3838);
            _5609 = ((_5211 * _4395) * _3839);
            _5610 = ((_5212 * _4396) * _3840);
            _5611 = (_5241 * _4394);
            _5612 = (_5242 * _4395);
            _5613 = (_5243 * _4396);
            _5614 = _5207;
            _5615 = _5208;
            _5616 = _5209;
            _5617 = _3838;
            _5618 = _3839;
            _5619 = _3840;
            __defer_5240_5607 = true;
          } else {
            if ((uint)((int)(_4245) + (int)(-105)) < (uint)2) {
              _5562 = _3838;
              _5563 = _3839;
              _5564 = _3840;
              _5565 = _5207;
              _5566 = _5208;
              _5567 = _5209;
              _5568 = _5241;
              _5569 = _5242;
              _5570 = _5243;
              __defer_5300_5561 = true;
            } else {
              if (!(_4378 >= 999.9f)) {
                _5546 = ((max(0.002f, _4378) * 0.4f) / ((_4244 * 100.0f) + 0.1f));
              } else {
                _5546 = 1000.0f;
              }
              _5547 = _5546 * _5546;
              _5557 = (((_4244 * 0.25f) * (0.022082746f / (_5245 * _5245))) * max(0.0f, (0.3f - _4405))) * ((exp2(_5547 * -0.48089835f) * 3.0f) + exp2(_5547 * -1.442695f));
              _5581 = (_5557 + _5241);
              _5582 = (_5557 + _5242);
              _5583 = (_5557 + _5243);
              __defer_5240_5580 = true;
            }
          }
        } else {
          _5581 = _5241;
          _5582 = _5242;
          _5583 = _5243;
          __defer_5240_5580 = true;
        }
      }
      if (__defer_5300_5561) {
        _5595 = ((_5210 * _4394) * _5562);
        _5596 = ((_5211 * _4395) * _5563);
        _5597 = ((_5212 * _4396) * _5564);
        _5598 = (_5568 * _4394);
        _5599 = (_5569 * _4395);
        _5600 = (_5570 * _4396);
        _5601 = _5565;
        _5602 = _5566;
        _5603 = _5567;
        _5604 = _5562;
        _5605 = _5563;
        _5606 = _5564;
        __defer_5240_5594 = true;
      }
    }
    if (__defer_5240_5580) {
      _5584 = _5581 * _4394;
      _5585 = _5582 * _4395;
      _5586 = _5583 * _4396;
      _5588 = (_5210 * _4394) * _3838;
      _5590 = (_5211 * _4395) * _3839;
      _5592 = (_5212 * _4396) * _3840;
      bool __branch_chain_5580;
      if (_4245 == 97) {
        _5608 = _5588;
        _5609 = _5590;
        _5610 = _5592;
        _5611 = _5584;
        _5612 = _5585;
        _5613 = _5586;
        _5614 = _5207;
        _5615 = _5208;
        _5616 = _5209;
        _5617 = _3838;
        _5618 = _3839;
        _5619 = _3840;
        __branch_chain_5580 = true;
      } else {
        _5595 = _5588;
        _5596 = _5590;
        _5597 = _5592;
        _5598 = _5584;
        _5599 = _5585;
        _5600 = _5586;
        _5601 = _5207;
        _5602 = _5208;
        _5603 = _5209;
        _5604 = _3838;
        _5605 = _3839;
        _5606 = _3840;
        if (_4355) {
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
          _5619 = _5606;
          __branch_chain_5580 = true;
        } else {
          _5749 = _5598;
          _5750 = _5599;
          _5751 = _5600;
          _5752 = _5601;
          _5753 = _5602;
          _5754 = _5603;
          _5755 = _5595;
          _5756 = _5596;
          _5757 = _5597;
          __branch_chain_5580 = false;
        }
      }
      if (__branch_chain_5580) {
        __defer_5240_5607 = true;
      }
    }
    if (__defer_5240_5594) {
      if (_4355) {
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
        _5619 = _5606;
        __defer_5240_5607 = true;
      } else {
        _5749 = _5598;
        _5750 = _5599;
        _5751 = _5600;
        _5752 = _5601;
        _5753 = _5602;
        _5754 = _5603;
        _5755 = _5595;
        _5756 = _5596;
        _5757 = _5597;
      }
    }
    if (__defer_5240_5607) {
      if (and((_124 < 1000.0f), (_3825 == 0.0h))) {
        if (!(abs(_3318) > 0.99f)) {
          _5627 = -0.0f - _3319;
          _5629 = rsqrt(dot(float3(_5627, 0.0f, _3317), float3(_5627, 0.0f, _3317)));  // [sem: invLength]
          _5633 = (_5629 * _5627);
          _5634 = (_5629 * _3317);
        } else {
          _5633 = 1.0f;
          _5634 = 0.0f;
        }
        _5636 = -0.0f - (_3318 * _5634);
        _5639 = (_5634 * _3317) - (_5633 * _3319);
        _5640 = _5633 * _3318;
        _5642 = rsqrt(dot(float3(_5636, _5639, _5640), float3(_5636, _5639, _5640)));  // [sem: invLength]
        _5650 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5633, 0.0f, _5634), float3(_3980, _3981, _3983)), dot(float3((_5642 * _5636), (_5639 * _5642), (_5642 * _5640)), float3(_3980, _3981, _3983))), 0.0f);
        _5654 = _5650.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5655 = _5650.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5656 = _5650.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5658 = rsqrt(dot(float3(_5654, _5655, _5656), float3(_5654, _5655, _5656)));  // [sem: invLength]
        _5662 = (_5654 * _5658) + _4280;
        _5663 = (_5655 * _5658) + _4281;
        _5664 = (_5656 * _5658) + _4282;
        _5666 = rsqrt(dot(float3(_5662, _5663, _5664), float3(_5662, _5663, _5664)));  // [sem: invLength]
        _5667 = _5662 * _5666;
        _5668 = _5663 * _5666;
        _5669 = _5664 * _5666;
        _5681 = abs(((_105 * 2.0f) * _4261) + -1.0f);
        _5682 = abs(1.0f - ((_106 * 2.0f) * _4262));
        _5685 = saturate(_5681 * _5681);  // [sem: expr_sat]
        _5686 = saturate(_5682 * _5682);  // [sem: expr_sat]
        _5700 = dot(float3((-0.0f - _5667), (-0.0f - _5668), (-0.0f - _5669)), float3(_4390, _4391, _4392));
        _5702 = saturate(dot(float3(_5667, _5668, _5669), float3(_1715, _1716, _1717)));  // [sem: expr_sat]
        _5704 = saturate(1.0f - _5205);  // [sem: expr_sat]
        _5705 = _5704 * _5704;
        _5707 = (_5705 * _5705) * _5704;
        _5723 = 1.0f - ((_5206 * _5206) * 0.9999f);
        _5730 = (max((((3.1830987e-05f / (_5723 * _5723)) * (0.5f / ((((_5702 * 0.9999f) + 0.0001f) * _5700) + (_5702 * ((_5700 * 0.9999f) + 0.0001f))))) * (lerp(_5707, 1.0f, 0.08f))), 0.0f) * saturate(_5700)) + (exp2(log2(saturate(dot(float3(_1715, _1716, _1717), float3(_5667, _5668, _5669)))) * 1024.0f) * 50.0f);
        _5735 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5686 * _5686) * (3.0f - (_5686 * 2.0f)))) * (1.0f - ((_5685 * _5685) * (3.0f - (_5685 * 2.0f)))));
        _5749 = _5611;
        _5750 = _5612;
        _5751 = _5613;
        _5752 = _5614;
        _5753 = _5615;
        _5754 = _5616;
        _5755 = ((((_5735 * _4394) * _5617) * _5730) + _5608);
        _5756 = ((((_5735 * _4395) * _5618) * _5730) + _5609);
        _5757 = ((((_5735 * _4396) * _5619) * _5730) + _5610);
      } else {
        _5749 = _5611;
        _5750 = _5612;
        _5751 = _5613;
        _5752 = _5614;
        _5753 = _5615;
        _5754 = _5616;
        _5755 = _5608;
        _5756 = _5609;
        _5757 = _5610;
      }
    }
    _5764 = _5749 + _3826;
    _5765 = _5750 + _3827;
    _5766 = _5751 + _3828;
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
          float3(_1715, _1716, _1717),
          float3(_4390, _4391, _4392),
          float3(float(select(_1669, _207, _3872)), float(select(_1669, _208, _3873)), float(select(_1669, _209, _3874))),
          _4405,
          float3(_3838, _3839, _3840),
          float3(_4394, _4395, _4396));
      _5764 += _rndx_ft.x;
      _5765 += _rndx_ft.y;
      _5766 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5768 = _frameNumber.x;
    _5769 = (uint)((uint)(_5768)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5769)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5769)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5764)), (half)(half(_5765)), (half)(half(_5766)), 1.0f);
    }
    _5784 = ((uint)(_4245 & 24) > (uint)23);
    if (_4321) {
      _5801 = saturate(exp2((_4316 * _4316) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5791 = _cavityParams.z;
      _5801 = select((_5791 > 0.0f), select(_189, 0.0f, _1709), 1.0f);  // [sem: expr_sat]
    }
    _5803 = _cavityParams.x;
    _5808 = _underwaterLightExtinction;
    if (!(_5808 == 0.0f)) {
      _5812 = _atmosphereSeaBaseline;
      _5814 = _viewPos.y;
      _5815 = _underwaterExtinctionStartDepth;
      _5818 = _underwaterExtinctionEndDepth;
      _5823 = saturate(((_5812 - _5815) - _5814) / (_5818 - _5815));  // [sem: expr_sat]
    } else {
      _5823 = 0.0f;  // [sem: expr_sat]
    }
    _5825 = _underwatertExtinctionScale.x;
    _5830 = _exposure0.x;
    _5832 = _inverseExposureBoostMax;
    _5836 = exp2(((-0.0f - ((_5808 * _5823) * _5825)) / min(_5832, max(1.0f, _5830))) * 1.442695f);
    _5849 = select(_4318, 1.0f, (select((_5803 == 0.0f), 1.0f, _5801) * select(and(_188, _5784), (1.0f - _1709), 1.0f)));
    _5853 = min(60000.0f, ((((_3536 * _3273) * _3541) - min(0.0f, (-0.0f - (_5755 * _5836)))) * _5849));
    _5854 = min(60000.0f, ((((_3537 * _3274) * _3541) - min(0.0f, (-0.0f - (_5756 * _5836)))) * _5849));
    _5855 = min(60000.0f, ((((_3538 * _3275) * _3541) - min(0.0f, (-0.0f - (_5757 * _5836)))) * _5849));
    _5857 = _renderParams.x;
    _5858 = 1.0f - _5857;
    _5865 = half((_5857 * _4190) + _5858);
    _5866 = half((_5857 * _4191) + _5858);
    _5867 = half((_5857 * _4192) + _5858);
    _5868 = _4245 & -5;
    if (!or(((uint)((int)(_4245) + (int)(-53)) < (uint)2), (_5868 == 33))) {
      if (_5868 == 51) {
        _5884 = _3825;
        _5885 = saturate(((float(_5865) + float(_5866)) + float(_5867)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5884 = _3825;
        _5885 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5884 = 0.0h;
      _5885 = 1.0f;  // [sem: expr_sat]
    }
    _5886 = float(_5884);
    _5887 = float(_5865);
    _5888 = float(_5866);
    _5889 = float(_5867);
    _5895 = (0.7f / min(max(max(max(_5887, _5888), _5889), 0.01f), 0.7f)) * _5885;
    _5902 = ((_5895 * _5887) + -0.04f) * _5886;
    _5903 = ((_5895 * _5888) + -0.04f) * _5886;
    _5904 = ((_5895 * _5889) + -0.04f) * _5886;
    _5905 = _5902 + 0.04f;
    _5906 = _5903 + 0.04f;
    _5907 = _5904 + 0.04f;
    if (or(_4347, or(_4415, or(_4414, or((_4245 == 33), (_4245 == 53)))))) {
      _5919 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1723), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5923 = _5919.x;
      _5924 = _5919.y;
    } else {
      _5923 = _3534;
      _5924 = _3535;
    }
    _5928 = (_5923 * _5905) + _5924;
    _5929 = (_5923 * _5906) + _5924;
    _5930 = (_5923 * _5907) + _5924;
    _5932 = (1.0f - _5923) - _5924;
    _5939 = ((0.96f - _5902) * 0.04761905f) + _5905;
    _5940 = ((0.96f - _5903) * 0.04761905f) + _5906;
    _5941 = ((0.96f - _5904) * 0.04761905f) + _5907;
    _5958 = saturate(1.0f - _3820);  // [sem: expr_sat]
    _5959 = (((_5928 * _5939) / (1.0f - (_5932 * _5939))) * _5932) * _5958;
    _5960 = (((_5929 * _5940) / (1.0f - (_5932 * _5940))) * _5932) * _5958;
    _5961 = (((_5930 * _5941) / (1.0f - (_5932 * _5941))) * _5932) * _5958;
    _5972 = float(1.0h - _5884);
    _5982 = half(((_5972 * _5887) * saturate((1.0f - _5928) - _5959)) + _5959);
    _5983 = half(((_5972 * _5888) * saturate((1.0f - _5929) - _5960)) + _5960);
    _5984 = half(((_5972 * _5889) * saturate((1.0f - _5930) - _5961)) + _5961);
    _5985 = (_4245 == 65);
    if (_5985) {
      _5993 = _exposure2.x;
      _5994 = max(1e-06f, _5993);
      _6002 = (exp2(log2(saturate(dot(float3(_4228, _4229, _4230), float3(_1715, _1716, _1717)))) * 16.0f) * 50.265484f) / (((_5994 * _5994) * 1e+06f) + 1.0f);
      _6019 = (((((float(_5982) * _5764) * _6002) - _5764) * _1673) + _5764);
      _6020 = (((((float(_5983) * _5765) * _6002) - _5765) * _1673) + _5765);
      _6021 = (((((float(_5984) * _5766) * _6002) - _5766) * _1673) + _5766);
    } else {
      _6019 = _5764;
      _6020 = _5765;
      _6021 = _5766;
    }
    _6023 = _renderParams2.x;
    if (and(_4318, (_6023 == 0.0f))) {
      _6037 = true;
      _6038 = (half)(exp2((half)((half)(log2(_5982)) * 0.5h)));
      _6039 = (half)(exp2((half)((half)(log2(_5983)) * 0.5h)));
      _6040 = (half)(exp2((half)((half)(log2(_5984)) * 0.5h)));
    } else {
      _6037 = false;
      _6038 = _5982;
      _6039 = _5983;
      _6040 = _5984;
    }
    _6041 = float(_6038);
    _6042 = float(_6039);
    _6043 = float(_6040);
    _6047 = (min(65535.0f, _5752) + _3829) + (_6041 * _6019);
    _6048 = (min(65535.0f, _5753) + _3830) + (_6042 * _6020);
    _6049 = (min(65535.0f, _5754) + _3831) + (_6043 * _6021);
    _6078 = exp2((saturate(_1105) * 20.0f) + -8.0f) + -0.00390625f;
    _6079 = _6078 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6080 = _6078 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6081 = _6078 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6094 = ((_6079 * 0.61312f) + (_6080 * 0.33951f)) + (_6081 * 0.04737f);
    _6095 = ((_6079 * 0.0702f) + (_6080 * 0.91636f)) + (_6081 * 0.01345f);
    _6096 = ((_6079 * 0.02062f) + (_6080 * 0.10958f)) + (_6081 * 0.8698f);
    if (_1034) {
      _6102 = (_6094 + _6047);
      _6103 = (_6095 + _6048);
      _6104 = (_6096 + _6049);
    } else {
      _6102 = _6047;
      _6103 = _6048;
      _6104 = _6049;
    }
    _6114 = (_6102 * select(_6037, _6041, 1.0f)) + (_5886 * _5853);
    _6115 = (_6103 * select(_6037, _6042, 1.0f)) + (_5886 * _5854);
    _6116 = (_6104 * select(_6037, _6043, 1.0f)) + (_5886 * _5855);
    if (!_145) {
      _6118 = QuadReadLaneAt(_6114, 0);
      _6119 = QuadReadLaneAt(_6115, 0);
      _6120 = QuadReadLaneAt(_6116, 0);
      _6121 = QuadReadLaneAt(_6114, 1);
      _6122 = QuadReadLaneAt(_6115, 1);
      _6123 = QuadReadLaneAt(_6116, 1);
      _6127 = QuadReadLaneAt(_6114, 2);
      _6128 = QuadReadLaneAt(_6115, 2);
      _6129 = QuadReadLaneAt(_6116, 2);
      _6133 = QuadReadLaneAt(_6114, 3);
      _6134 = QuadReadLaneAt(_6115, 3);
      _6135 = QuadReadLaneAt(_6116, 3);
      _6143 = ((((_6121 + _6118) + _6127) + _6133) * 0.25f);
      _6144 = ((((_6122 + _6119) + _6128) + _6134) * 0.25f);
      _6145 = ((((_6123 + _6120) + _6129) + _6135) * 0.25f);
    } else {
      _6143 = _6114;
      _6144 = _6115;
      _6145 = _6116;
    }
    _6148 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6148) {
      _6150 = dot(float3(_6143, _6144, _6145), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6143), min(60000.0f, _6144), min(60000.0f, _6145), min(60000.0f, select((_2309 != 0), (-0.0f - _6150), _6150)));
    }
    if (!_145) {
      _6163 = QuadReadLaneAt(_5853, 0);
      _6164 = QuadReadLaneAt(_5854, 0);
      _6165 = QuadReadLaneAt(_5855, 0);
      _6166 = QuadReadLaneAt(_5853, 1);
      _6167 = QuadReadLaneAt(_5854, 1);
      _6168 = QuadReadLaneAt(_5855, 1);
      _6172 = QuadReadLaneAt(_5853, 2);
      _6173 = QuadReadLaneAt(_5854, 2);
      _6174 = QuadReadLaneAt(_5855, 2);
      _6178 = QuadReadLaneAt(_5853, 3);
      _6179 = QuadReadLaneAt(_5854, 3);
      _6180 = QuadReadLaneAt(_5855, 3);
      _6188 = ((((_6166 + _6163) + _6172) + _6178) * 0.25f);
      _6189 = ((((_6167 + _6164) + _6173) + _6179) * 0.25f);
      _6190 = ((((_6168 + _6165) + _6174) + _6180) * 0.25f);
    } else {
      _6188 = _5853;
      _6189 = _5854;
      _6190 = _5855;
    }
    _6205 = _isPhotosensitiveMode_isAllolwBlood;
    _6210 = _exposure0.y;
    _6213 = (min(_6210, 20.0f) * 0.04f) * select(((_6205 & 2) != 0), 0.02f, 1.0f);
    _6214 = _6213 * 0.25f;
    _6221 = max(min(60000.0f, (_6214 * (pow(_6188, 1.25f)))), 1e-05f);
    _6222 = max(min(60000.0f, (_6214 * (pow(_6189, 1.25f)))), 1e-05f);
    _6223 = max(min(60000.0f, (_6214 * (pow(_6190, 1.25f)))), 1e-05f);
    _6229 = (max(max(_6221, _6222), _6223) + min(min(_6221, _6222), _6223)) * 0.5f;
    _6233 = min(_6229, 100.0f);
    _6237 = (float)((int)(_102));
    _6238 = (float)((int)(_104));
    _6242 = _bufferSizeAndInvSize.z;
    _6243 = _bufferSizeAndInvSize.w;
    _6245 = _glareSourceSpecularSize.x;
    _6246 = _glareSourceSpecularSize.y;
    _6247 = (float)((uint)((uint)(_6245)));
    _6248 = (float)((uint)((uint)(_6246)));
    _6249 = _6247 * _6242;
    _6251 = _6248 * _6243;
    _6255 = (int)(floor(_6249 * (_6237 + 1.0f)));
    _6256 = (int)(floor(_6251 * (_6238 + 1.0f)));
    if (_6148) {
      [branch]
      if (and((_6256 != ((int)(floor(_6251 * (_6238 + -1.0f))))), (_6255 != ((int)(floor(_6249 * (_6237 + -1.0f))))))) {
        _6276 = ((((float)((int)(_6255))) + 0.5f) / _6247) + _1799;
        _6277 = ((((float)((int)(_6256))) + 0.5f) / _6248) - _1800;
        _6279 = _glareSourceSpecularHistoryWeight;
        _6289 = select(or(or((_6276 < 0.0f), (_6276 > 1.0f)), or((_6277 < 0.0f), (_6277 > 1.0f))), 1.0f, saturate(max(_6279, max(_2513, saturate(1.0f - (saturate(_2343) * 2.0f))))));
        _6291 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6255, _6256, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6301 = max(min(60000.0f, (_6291.x * _6213)), 1e-05f);
        _6302 = max(min(60000.0f, (_6291.y * _6213)), 1e-05f);
        _6303 = max(min(60000.0f, (_6291.z * _6213)), 1e-05f);
        _6309 = (max(max(_6301, _6302), _6303) + min(min(_6301, _6302), _6303)) * 0.5f;
        _6313 = min(_6309, 100.0f);
        _6320 = min(60000.0f, ((_6313 * (_6301 / _6309)) + (_6233 * (_6221 / _6229))));
        _6321 = min(60000.0f, ((_6313 * (_6302 / _6309)) + (_6233 * (_6222 / _6229))));
        _6322 = min(60000.0f, ((_6313 * (_6303 / _6309)) + (_6233 * (_6223 / _6229))));
        [branch]
        if (_6289 < 1.0f) {
          _6327 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6276, _6277), 0.0f);
          _6334 = min(0.0f, (-0.0f - _6327.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6335 = min(0.0f, (-0.0f - _6327.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6336 = min(0.0f, (-0.0f - _6327.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6347 = (((_6334 + _6320) * _6289) - _6334);
          _6348 = (((_6335 + _6321) * _6289) - _6335);
          _6349 = (((_6336 + _6322) * _6289) - _6336);
        } else {
          _6347 = _6320;
          _6348 = _6321;
          _6349 = _6322;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6255, _6256)] = float3(_6347, _6348, _6349);
      }
    }
    if (_5784) {
      _6361 = and((_5884 == 0.0h), and(and((_6038 < 0.010002136h), (_6039 < 0.010002136h)), (_6040 < 0.010002136h)));
    } else {
      _6361 = false;
    }
    _6362 = (_4245 == 96);
    if (or(or(_5784, or(_4352, or(_6362, _4318))), and((_124 <= 10.0f), _4347))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5853)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5854)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5855)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3287)))))));
      _6388 = _enableSpecularBlur;
      bool __defer_6369_6394 = false;
      if (or(_4318, (_6388 != 0))) {
        if (!_5985) {
          __defer_6369_6394 = true;
        } else {
          _6403 = _6102;
          _6404 = _6103;
          _6405 = _6104;
        }
      } else {
        if (or(_6362, _4352)) {
          __defer_6369_6394 = true;
        } else {
          _6403 = _6102;
          _6404 = _6103;
          _6405 = _6104;
        }
      }
      if (__defer_6369_6394) {
        _6403 = (_6102 + _5853);
        _6404 = (_6103 + _5854);
        _6405 = (_6104 + _5855);
      }
    } else {
      _6403 = (_6102 + _5853);
      _6404 = (_6103 + _5854);
      _6405 = (_6104 + _5855);
    }
    if (and(_1034, ((uint)((int)(_4245) + (int)(-51)) > (uint)16))) {
      _6410 = dot(float3(_6094, _6095, _6096), float3(0.212671f, 0.71516f, 0.072169f));
      _6414 = max((max(_6410, 1.0f) / max(_6410, 0.1f)), 0.0f);
      _6425 = ((_6403 - _6094) + (_6414 * _6094));
      _6426 = ((_6404 - _6095) + (_6414 * _6095));
      _6427 = ((_6405 - _6096) + (_6414 * _6096));
    } else {
      _6425 = _6403;
      _6426 = _6404;
      _6427 = _6405;
    }
    _6428 = min(60000.0f, _6425);
    _6429 = min(60000.0f, _6426);
    _6430 = min(60000.0f, _6427);
    if (!_129) {
      [branch]
      if (_6361) {
        _6435 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6436 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6437 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6442 = (_6435 + _6428);
        _6443 = (_6436 + _6429);
        _6444 = (_6437 + _6430);
      } else {
        _6442 = _6428;
        _6443 = _6429;
        _6444 = _6430;
      }
      _6446 = _renderParams.y;
      if (!(_6446 == 0.0f)) {
        _6450 = _exposure3.w;
        _6453 = dot(float3(_6442, _6443, _6444), float3(0.212671f, 0.71516f, 0.072169f));
        _6454 = min((max(0.01f, _6450) * 4096.0f), _6453);
        _6458 = max(1e-09f, _6453);
        _6463 = ((_6454 * _6442) / _6458);
        _6464 = ((_6454 * _6443) / _6458);
        _6465 = ((_6454 * _6444) / _6458);
      } else {
        _6463 = _6442;
        _6464 = _6443;
        _6465 = _6444;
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
        _6463 *= _rndx_ao;
        _6464 *= _rndx_ao;
        _6465 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6463, _6464, _6465, 1.0f);
    }
  }
}
