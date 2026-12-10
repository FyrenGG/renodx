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
  half _278;
  half _279;
  half _280;
  half _281;
  half _282;
  int _469;
  half _511;
  half _512;
  half _513;
  half _514;
  half _522;
  half _523;
  half _524;
  half _525;
  int _526;
  int _527;
  float _528;
  float _529;
  bool _640;
  bool _641;
  float _871;
  float _872;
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
  float _1594;
  half _1595;
  float _1596;
  float _1597;
  float _1598;
  int _1599;
  float _1600;
  float _1601;
  float _1602;
  bool _1657;
  bool _1658;
  bool _1661;
  bool _1662;
  bool _1663;
  float _1681;
  float _1692;
  float _1693;
  half _1703;
  half _1704;
  half _1705;
  half _1706;
  half _1707;
  float _1708;
  float _1709;
  float _1721;
  bool _1744;
  float _1753;
  float _1794;
  float _1795;
  float _1883;
  float _1961;
  float _2140;
  float _2141;
  float _2142;
  float _2143;
  int _2144;
  float _2307;
  int _2308;
  float _2365;
  float _2377;
  float _2410;
  float _2497;
  float _2498;
  float _2499;
  float _2500;
  float _2502;
  float _2503;
  float _2504;
  float _2505;
  float _2509;
  float _2510;
  float _2511;
  float _2512;
  float _2513;
  float _2539;
  float _2564;
  bool _2578;
  half _2621;
  int _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2643;
  float _2747;
  float _2766;
  float _2770;
  float _2794;
  float _2900;
  bool _2901;
  float _2902;
  float _2919;
  float _2928;
  float _2945;
  float _3059;
  int _3060;
  int _3061;
  float _3062;
  float _3063;
  float _3064;
  float _3065;
  float _3227;
  float _3228;
  float _3229;
  float _3230;
  float _3311;
  float _3324;
  float _3325;
  float _3326;
  float _3380;
  float _3381;
  float _3445;
  float _3446;
  float _3447;
  float _3516;
  float _3517;
  float _3518;
  float _3533;
  float _3534;
  float _3535;
  float _3536;
  float _3537;
  bool _3599;
  bool _3600;
  float _3638;
  float _3639;
  float _3640;
  float _3641;
  float _3707;
  float _3710;
  float _3711;
  float _3712;
  float _3713;
  float _3748;
  float _3749;
  float _3750;
  float _3765;
  float _3766;
  float _3767;
  float _3768;
  float _3797;
  float _3798;
  float _3799;
  float _3800;
  float _3801;
  half _3808;
  half _3809;
  half _3810;
  half _3811;
  half _3812;
  float _3813;
  float _3819;
  half _3820;
  half _3821;
  half _3822;
  half _3823;
  half _3824;
  float _3825;
  float _3826;
  float _3827;
  float _3828;
  float _3829;
  float _3830;
  half _3871;
  half _3872;
  half _3873;
  float _3888;
  float _3889;
  float _3890;
  float _3914;
  float _3948;
  float _3972;
  float _4037;
  float _4135;
  float _4136;
  float _4137;
  bool _4197;
  bool _4217;
  bool _4219;
  bool _4220;
  float _4243;
  int _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4295;
  float _4296;
  float _4333;
  float _4340;
  float _4341;
  float _4342;
  bool _4368;
  bool _4371;
  bool _4372;
  float _4389;
  float _4390;
  float _4391;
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
  float _5822;
  half _5883;
  float _5884;
  float _5922;
  float _5923;
  float _6018;
  float _6019;
  float _6020;
  bool _6036;
  half _6037;
  half _6038;
  half _6039;
  float _6101;
  float _6102;
  float _6103;
  float _6142;
  float _6143;
  float _6144;
  float _6187;
  float _6188;
  float _6189;
  float _6312;
  float _6313;
  float _6314;
  bool _6326;
  float _6368;
  float _6369;
  float _6370;
  float _6390;
  float _6391;
  float _6392;
  float _6407;
  float _6408;
  float _6409;
  float _6428;
  float _6429;
  float _6430;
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
  int _209;
  half _223;
  half _224;
  float _229;
  float _230;
  float _234;
  float _236;
  float _243;
  float _244;
  float _245;
  float _247;
  float _250;
  float _251;
  float _252;
  float _253;
  float _260;
  float _261;
  float _262;
  half _284;
  half _285;
  half _286;
  half _287;
  half _291;
  half _292;
  half _293;
  half _309;
  half _310;
  half _311;
  bool _316;
  half _318;
  int _321;
  float _324;
  uint _336;
  uint _344;
  uint _352;
  uint _360;
  uint _368;
  uint _376;
  uint _384;
  uint _392;
  uint _400;
  uint _408;
  uint _416;
  uint _424;
  uint _432;
  uint _440;
  uint _448;
  uint _456;
  float _480;
  int _498;
  int _499;
  float _504;
  float _505;
  int4 _532;
  int _537;
  int _541;
  int _545;
  int _549;
  float _554;
  float _559;
  float _560;
  float _561;
  float _562;
  float _575;
  float _576;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  int _589;
  int _590;
  int _591;
  int _592;
  float _643;
  float _648;
  float _650;
  bool _677;
  int4 _706;
  float _725;
  float _726;
  float _727;
  float _729;
  float _733;
  float _734;
  float _735;
  float _751;
  float _752;
  float _753;
  float _755;
  float _774;
  float _775;
  float _776;
  float _778;
  float _797;
  float _798;
  float _799;
  float _801;
  bool _806;
  float _807;
  float _820;
  float _821;
  float _822;
  float _823;
  float _828;
  float _831;
  float _834;
  float _837;
  float _840;
  int _860;
  float _873;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  float _879;
  float _880;
  bool _889;
  float _906;
  float _907;
  float _908;
  float _909;
  float _910;
  float _911;
  float _916;
  float _917;
  float _918;
  float _919;
  float _923;
  float _932;
  float _933;
  float _934;
  float _935;
  half4 _937;
  uint _947;
  half4 _948;
  uint _961;
  half4 _962;
  half4 _975;
  float4 _989;
  float4 _996;
  float4 _1006;
  float4 _1016;
  bool _1033;
  float _1035;
  float _1037;
  float _1039;
  float _1040;
  float _1041;
  float _1042;
  float _1044;
  float _1045;
  float _1046;
  float _1047;
  float _1049;
  float _1050;
  float _1051;
  float _1052;
  float _1054;
  float _1055;
  float _1056;
  float _1057;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  float _1078;
  float _1079;
  float _1080;
  float _1081;
  bool _1082;
  bool _1084;
  bool _1088;
  float4 _1095;
  uint _1123;
  int _1125;
  float4 _1132;
  float _1133;
  float _1134;
  float _1143;
  bool _1154;
  bool _1155;
  bool _1156;
  int _1159;
  float _1162;
  float _1165;
  float _1193;
  float _1194;
  float _1196;
  float _1197;
  float _1198;
  float _1212;
  float _1229;
  float _1233;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1248;
  int _1252;
  int _1256;
  float _1262;
  float _1266;
  float _1267;
  float _1268;
  float _1269;
  float _1273;
  float _1279;
  float _1281;
  float _1283;
  float _1285;
  float _1286;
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
  float _1609;
  float _1610;
  float _1611;
  half2 _1613;
  half2 _1620;
  half2 _1629;
  half2 _1638;
  float _1645;
  bool _1649;
  bool _1654;
  bool _1668;
  bool _1669;
  float _1672;
  bool _1674;
  bool _1676;
  uint _1683;
  half _1694;
  bool _1698;
  int _1710;
  bool _1711;
  bool _1712;
  bool _1713;
  float _1714;
  float _1715;
  float _1716;
  float _1717;
  float _1722;
  int _1723;
  bool _1724;
  float _1755;
  float _1756;
  float _1757;
  float _1759;
  float _1760;
  float _1761;
  float _1763;
  float _1764;
  float _1765;
  float _1767;
  float _1768;
  float _1769;
  float _1781;
  float2 _1788;
  float _1797;
  float _1798;
  float _1799;
  float _1800;
  float _1801;
  float _1809;
  float _1811;
  float _1812;
  float _1815;
  float _1816;
  int _1819;
  int _1820;
  float _1821;
  float _1822;
  float _1825;
  float _1826;
  float _1827;
  float _1828;
  int4 _1830;
  int _1853;
  float _1874;
  float _1875;
  float _1876;
  float _1878;
  float _1879;
  float _1880;
  float _1889;
  float _1890;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1898;
  float _1915;
  float _1916;
  float _1919;
  bool _1934;
  float _1936;
  float _1938;
  bool _1942;
  float _1945;
  float _1946;
  float _1947;
  float _1967;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1979;
  float _1981;
  float _1994;
  float _1995;
  float _1996;
  float _1997;
  int _1999;
  int _2000;
  int _2001;
  int _2002;
  bool _2024;
  int _2026;
  bool _2028;
  int _2030;
  bool _2032;
  int _2034;
  bool _2036;
  bool _2049;
  bool _2051;
  bool _2060;
  bool _2082;
  int4 _2146;
  float _2165;
  float _2166;
  float _2167;
  float _2169;
  float _2174;
  float _2189;
  float _2190;
  float _2191;
  float _2193;
  float _2198;
  float _2213;
  float _2214;
  float _2215;
  float _2217;
  float _2222;
  float _2237;
  float _2238;
  float _2239;
  float _2241;
  float _2246;
  float _2249;
  float _2266;
  float _2267;
  float _2268;
  float _2269;
  float _2274;
  float _2276;
  float _2278;
  float _2280;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  int _2288;
  int _2289;
  int _2297;
  int _2299;
  float _2310;
  float _2312;
  float _2315;
  float _2318;
  uint _2319;
  half4 _2321;
  uint _2326;
  half4 _2327;
  half4 _2332;
  half4 _2337;
  float _2342;
  float _2351;
  float _2356;
  float _2367;
  float _2369;
  float _2372;
  bool _2373;
  bool _2378;
  float _2379;
  float4 _2382;
  float _2387;
  float _2390;
  float _2392;
  float _2393;
  float _2394;
  float _2395;
  float _2405;
  float _2451;
  float _2452;
  float _2453;
  float _2469;
  float _2470;
  float _2471;
  float _2476;
  float _2492;
  float _2520;
  float _2521;
  float _2522;
  float _2530;
  float _2531;
  float _2532;
  float _2540;
  float _2546;
  float _2556;
  float _2557;
  float _2558;
  float _2559;
  bool _2570;
  bool _2580;
  half _2583;
  uint _2606;
  int _2608;
  float4 _2615;
  float _2616;
  float _2617;
  float _2626;
  float _2627;
  float _2631;
  float _2634;
  float _2646;
  float _2647;
  float _2649;
  float _2650;
  float _2651;
  float _2653;
  float _2654;
  float _2655;
  float _2657;
  float _2658;
  float _2659;
  float _2661;
  float _2662;
  float _2663;
  float _2665;
  float _2669;
  float _2673;
  float _2675;
  float _2683;
  float _2684;
  float _2685;
  float _2686;
  float _2687;
  float _2688;
  float _2689;
  float _2696;
  int _2698;
  bool _2701;
  float _2703;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  float _2709;
  float _2712;
  float _2738;
  float _2749;
  float _2755;
  float _2772;
  float _2776;
  float _2780;
  float _2795;
  float _2796;
  float _2809;
  float _2810;
  float _2811;
  float _2812;
  float _2829;
  float _2830;
  float _2831;
  float _2832;
  float _2852;
  float _2868;
  float _2870;
  float _2886;
  float _2903;
  float _2904;
  bool _2906;
  float _2924;
  float _2938;
  float _2946;
  int _2947;
  bool _2948;
  float _2955;
  float _2956;
  float _2959;
  float _2960;
  int _2963;
  int _2964;
  float _2965;
  float _2966;
  float _2967;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2972;
  float _2973;
  float _2974;
  float _2977;
  float _2980;
  int4 _2996;
  int _3003;
  float _3032;
  float _3033;
  float _3034;
  float _3035;
  uint _3066;
  half4 _3068;
  float _3081;
  uint _3087;
  half4 _3088;
  float _3101;
  half4 _3111;
  float _3124;
  half4 _3134;
  float _3147;
  float _3165;
  float _3166;
  float _3167;
  float _3176;
  float _3185;
  float _3186;
  float _3188;
  float _3195;
  float _3233;
  float _3235;
  float _3242;
  float _3246;
  float _3247;
  float _3254;
  float _3262;
  float _3272;
  float _3273;
  float _3274;
  float _3286;
  float _3291;
  bool _3292;
  int _3294;
  float _3301;
  float _3313;
  bool _3314;
  float _3315;
  float _3316;
  float _3317;
  float _3318;
  float _3328;
  float _3329;
  float _3330;
  bool _3332;
  float _3333;
  float _3334;
  float _3335;
  float2 _3350;
  float2 _3356;
  float _3363;
  float _3364;
  float _3366;
  float _3374;
  float _3376;
  float _3383;
  float _3386;
  float _3387;
  float _3389;
  float _3394;
  float _3395;
  float _3396;
  float _3397;
  float _3398;
  float _3399;
  float4 _3404;
  float _3408;
  float _3409;
  float _3410;
  float _3412;
  float _3416;
  float _3417;
  float _3418;
  float _3420;
  float2 _3433;
  float _3440;
  float _3453;
  float2 _3458;
  float2 _3463;
  float _3467;
  float _3469;
  float _3486;
  float _3490;
  float _3491;
  float _3492;
  float _3499;
  float2 _3523;
  float _3540;
  float _3547;
  float _3548;
  float _3549;
  float _3570;
  float _3572;
  float _3573;
  float _3574;
  float4 _3580;
  int _3604;
  bool _3610;
  int _3613;
  int _3614;
  float _3620;
  float _3621;
  float4 _3632;
  float _3643;
  float _3645;
  float _3648;
  float _3651;
  float _3664;
  float _3665;
  float _3666;
  float _3671;
  int _3673;
  float _3676;
  float _3687;
  float _3705;
  float _3717;
  bool _3718;
  float _3721;
  float _3769;
  float _3770;
  float _3771;
  float _3776;
  float _3779;
  float _3786;
  float _3787;
  half4 _3832;
  float _3837;
  float _3838;
  float _3839;
  uint _3843;
  float _3859;
  float _3860;
  float _3861;
  float _3863;
  float _3875;
  bool _3876;
  float _3879;
  float _3882;
  float _3883;
  float _3885;
  float _3886;
  float _3893;
  float _3897;
  float _3899;
  float _3903;
  float _3905;
  float _3906;
  float _3909;
  float _3916;
  float _3921;
  float _3923;
  float _3931;
  float _3933;
  float _3937;
  float _3939;
  float _3940;
  float _3943;
  float _3950;
  float _3955;
  float _3957;
  float _3963;
  float _3964;
  float _3965;
  float _3966;
  float _3974;
  float _3976;
  float _3977;
  float _3978;
  float _3979;
  float _3980;
  float _3981;
  float _3982;
  float _3988;
  float _3993;
  float _3995;
  float _3999;
  float _4007;
  float _4014;
  float2 _4042;
  int _4046;
  float _4059;
  float _4060;
  float _4064;
  float _4066;
  float _4082;
  float _4083;
  float _4084;
  float _4100;
  float _4102;
  float _4108;
  float _4116;
  float _4120;
  float _4123;
  float _4129;
  float _4148;
  float _4149;
  float _4157;
  float _4159;
  float _4166;
  float _4167;
  float _4168;
  float _4169;
  float _4186;
  float _4188;
  float _4189;
  float _4190;
  float _4191;
  float _4199;
  float _4200;
  bool _4203;
  bool _4206;
  bool _4214;
  float _4227;
  float _4228;
  float _4229;
  uint16_t _4231;
  bool _4251;
  float _4255;
  float _4256;
  float _4257;
  float _4258;
  float _4260;
  float _4261;
  float _4269;
  float _4274;
  float _4275;
  float _4276;
  float _4278;
  float _4279;
  float _4280;
  float _4281;
  bool _4282;
  float _4286;
  float _4302;
  float _4312;
  float _4313;
  float _4314;
  float _4315;
  int _4316;
  bool _4317;
  bool _4320;
  float _4323;
  float _4334;
  float _4343;
  float _4344;
  bool _4346;
  float _4348;
  float _4349;
  float _4350;
  bool _4351;
  bool _4354;
  float _4377;
  float _4380;
  float _4383;
  float _4384;
  float _4386;
  float _4387;
  float _4392;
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
  float _5807;
  float _5811;
  float _5813;
  float _5814;
  float _5817;
  float _5824;
  float _5829;
  float _5831;
  float _5835;
  float _5848;
  float _5852;
  float _5853;
  float _5854;
  float _5856;
  float _5857;
  half _5864;
  half _5865;
  half _5866;
  int _5867;
  float _5885;
  float _5886;
  float _5887;
  float _5888;
  float _5894;
  float _5901;
  float _5902;
  float _5903;
  float _5904;
  float _5905;
  float _5906;
  float2 _5918;
  float _5927;
  float _5928;
  float _5929;
  float _5931;
  float _5938;
  float _5939;
  float _5940;
  float _5957;
  float _5958;
  float _5959;
  float _5960;
  float _5971;
  half _5981;
  half _5982;
  half _5983;
  bool _5984;
  float _5992;
  float _5993;
  float _6001;
  float _6022;
  float _6040;
  float _6041;
  float _6042;
  float _6046;
  float _6047;
  float _6048;
  float _6077;
  float _6078;
  float _6079;
  float _6080;
  float _6093;
  float _6094;
  float _6095;
  float _6113;
  float _6114;
  float _6115;
  float _6117;
  float _6118;
  float _6119;
  float _6120;
  float _6121;
  float _6122;
  float _6126;
  float _6127;
  float _6128;
  float _6132;
  float _6133;
  float _6134;
  bool _6147;
  float _6149;
  float _6162;
  float _6163;
  float _6164;
  float _6165;
  float _6166;
  float _6167;
  float _6171;
  float _6172;
  float _6173;
  float _6177;
  float _6178;
  float _6179;
  int _6204;
  float _6209;
  float _6212;
  float _6219;
  float _6220;
  float _6221;
  float _6227;
  float _6231;
  float _6232;
  float _6233;
  float _6234;
  float _6235;
  float _6236;
  float _6240;
  float _6241;
  int _6243;
  int _6244;
  float _6245;
  float _6246;
  float _6247;
  float _6249;
  int _6253;
  int _6254;
  float _6274;
  float _6275;
  float _6277;
  float _6287;
  float3 _6292;
  float _6299;
  float _6300;
  float _6301;
  bool _6327;
  int _6353;
  float _6375;
  float _6379;
  float _6393;
  float _6394;
  float _6395;
  float _6400;
  float _6401;
  float _6402;
  float _6411;
  float _6415;
  float _6418;
  float _6419;
  float _6423;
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
    _209 = _117.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_209 == 24)) {
      _223 = ((half)(_179 * 2.0h)) + -1.0h;
      _224 = ((half)(_183 * 2.0h)) + -1.0h;
      _229 = float(_223 + _224) * 0.5f;
      _230 = float(_223 - _224) * 0.5f;
      _234 = (1.0f - abs(_229)) - abs(_230);
      _236 = rsqrt(dot(float3(_229, _230, _234), float3(_229, _230, _234)));  // [sem: invLength]
      _243 = float(_206);
      _244 = float(_207);
      _245 = float(_208);
      _247 = select((_208 >= 0.0h), 1.0f, -1.0f);
      _250 = -0.0f - (1.0f / (_247 + _245));
      _251 = _244 * _250;
      _252 = _251 * _243;
      _253 = _247 * _243;
      _260 = float(half(_236 * _229));
      _261 = float(half(_236 * _230));
      _262 = float(half(_236 * _234));
      _278 = (half)(half(((float)((uint)((uint)(_146.z & 255)))) * 0.003921569f));
      _279 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_146.z)) >> 8) & 255)))) * 0.003921569f));
      _280 = (half)(half(mad(_262, _243, mad(_261, _252, (_260 * (((_253 * _243) * _250) + 1.0f))))));
      _281 = (half)(half(mad(_262, _244, mad(_261, ((_251 * _244) + _247), ((_260 * _247) * _252)))));
      _282 = (half)(half(mad(_262, _245, mad(_261, (-0.0f - _244), (-0.0f - (_253 * _260))))));
    } else {
      _278 = _183;
      _279 = _179;
      _280 = _206;
      _281 = _207;
      _282 = _208;
    }
    _284 = rsqrt((half)(dot(half3(_280, _281, _282), half3(_280, _281, _282))));  // [sem: invLength]
    _285 = _284 * _280;
    _286 = _284 * _281;
    _287 = _284 * _282;
    _291 = saturate((half)(_161 * _161));  // [sem: expr_sat]
    _292 = saturate((half)(_165 * _165));  // [sem: expr_sat]
    _293 = saturate((half)(_170 * _170));  // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_292 * 0.3395996h)) + ((half)(_291 * 0.61328125h)))) + ((half)(_293 * 0.04736328h))));
    _310 = saturate((half)(((half)(((half)(_292 * 0.9165039h)) + ((half)(_291 * 0.07019043h)))) + ((half)(_293 * 0.013450623h))));
    _311 = saturate((half)(((half)(((half)(_292 * 0.109558105h)) + ((half)(_291 * 0.020614624h)))) + ((half)(_293 * 0.8696289h))));
    bool __defer_277_510 = false;
    if ((uint)((int)(_119) + (int)(-65)) < (uint)2) {
      _511 = _174;
      _512 = _206;
      _513 = _207;
      _514 = _208;
      __defer_277_510 = true;
    } else {
      _316 = (_119 == 29);
      _318 = select(or((_119 == 24), _316), 0.0f, _174);
      if (_316) {
        _321 = _frameNumber.x;
        _324 = _bufferSizeAndInvSize.x;
        _336 = (uint)((uint)((_324 * ((float)((int)(_103)))) + ((float)((int)(_101))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_321)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_321)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_321)) >> 5) + (int)(-939442524))));
        _344 = (uint)((uint)((((int)((uint)((uint)((uint)(_336)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_336)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_336)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_321));
        _352 = (uint)((uint)((((int)((uint)((uint)((uint)(_344)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_344)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_344)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_336));
        _360 = (uint)((uint)((((int)((uint)((uint)((uint)(_352)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_352)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_352)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_344));
        _368 = (uint)((uint)((((int)((uint)((uint)((uint)(_360)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_360)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_360)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_352));
        _376 = (uint)((uint)((((int)((uint)((uint)((uint)(_368)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_368)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_368)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_360));
        _384 = (uint)((uint)((((int)((uint)((uint)((uint)(_376)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_376)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_376)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_368));
        _392 = (uint)((uint)((((int)((uint)((uint)((uint)(_384)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_384)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_384)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_376));
        _400 = (uint)((uint)((((int)((uint)((uint)((uint)(_392)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_392)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_392)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_384));
        _408 = (uint)((uint)((((int)((uint)((uint)((uint)(_400)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_400)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_400)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_392));
        _416 = (uint)((uint)((((int)((uint)((uint)((uint)(_408)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_408)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_408)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_400));
        _424 = (uint)((uint)((((int)((uint)((uint)((uint)(_416)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_416)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_416)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_408));
        _432 = (uint)((uint)((((int)((uint)((uint)((uint)(_424)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_424)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_424)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_416));
        _440 = (uint)((uint)((((int)((uint)((uint)((uint)(_432)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_432)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_432)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_424));
        _448 = (uint)((uint)((((int)((uint)((uint)((uint)(_440)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_440)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_440)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_432));
        _456 = (uint)((uint)((((int)((uint)((uint)((uint)(_448)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_448)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_448)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_440));
        if ((_448 & 16777215) == 0) {
          _469 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_456)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_456)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_456)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_448))));
        } else {
          _469 = _448;
        }
        _480 = _bufferSizeAndInvSize.y;
        _498 = (int)(min(max(((((saturate(1.0f - (_123 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_469)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_324 * 0.5f) + -2.0f)));
        _499 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_480 * 0.5f) + -2.0f)));
        _504 = _bufferSizeAndInvSize.z;
        _505 = _bufferSizeAndInvSize.w;
        _522 = _318;
        _523 = _285;
        _524 = _286;
        _525 = _287;
        _526 = _498;
        _527 = _499;
        _528 = ((_504 * 2.0f) * (((float)((int)(_498))) + 0.5f));
        _529 = ((_505 * 2.0f) * (((float)((int)(_499))) + 0.5f));
      } else {
        _511 = _318;
        _512 = _285;
        _513 = _286;
        _514 = _287;
        __defer_277_510 = true;
      }
    }
    if (__defer_277_510) {
      _522 = _511;
      _523 = _512;
      _524 = _513;
      _525 = _514;
      _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
      _528 = _111;
      _529 = _112;
    }
    _532 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_528, _529));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _537 = (uint)((uint)(_532.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _541 = (uint)((uint)(_532.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _545 = (uint)((uint)(_532.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _549 = (uint)((uint)(_532.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _554 = _nearFarProj.x;
    _559 = _554 / max(1e-07f, (((float)((uint)((uint)(_532.w & 16777215)))) * 5.960465e-08f));
    _560 = _554 / max(1e-07f, (((float)((uint)((uint)(_532.z & 16777215)))) * 5.960465e-08f));
    _561 = _554 / max(1e-07f, (((float)((uint)((uint)(_532.x & 16777215)))) * 5.960465e-08f));
    _562 = _554 / max(1e-07f, (((float)((uint)((uint)(_532.y & 16777215)))) * 5.960465e-08f));
    _575 = _temporalReprojectionParams.y;
    _576 = (max(0.0f, (_123 + -1.0f)) * 0.05f) * _575;
    _581 = max(0.0f, (abs(_123 - _559) - _576));
    _582 = max(0.0f, (abs(_123 - _560) - _576));
    _583 = max(0.0f, (abs(_123 - _561) - _576));
    _584 = max(0.0f, (abs(_123 - _562) - _576));
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _537 & 127;
    _590 = _541 & 127;
    _591 = _545 & 127;
    _592 = _549 & 127;
    bool __defer_521_637 = false;
    if ((uint)_119 > (uint)11) {
      if (!or((_119 == 40), or(((uint)_119 < (uint)21), (_119 == 107)))) {
        __defer_521_637 = true;
      } else {
        _640 = true;
        _641 = true;
      }
    } else {
      if (!(_209 == 6)) {
        __defer_521_637 = true;
      } else {
        _640 = true;
        _641 = true;
      }
    }
    if (__defer_521_637) {
      _640 = false;
      _641 = (_119 == 29);
    }
    _643 = _123 * _123;
    _648 = (_643 * 0.2f) + 1.0f;
    _650 = select(_641, -7.213475f, -72.13475f) * (1.0f / ((select(_641, 0.05f, 0.01f) * _643) + 1.0f));
    _677 = or((_209 == 66), (_119 == 52));
    _706 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_528, _529));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _725 = min(1.0f, ((((float)((uint)((uint)(_706.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _726 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _727 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _729 = rsqrt(dot(float3(_725, _726, _727), float3(_725, _726, _727)));  // [sem: invLength]
    _733 = float(_523);
    _734 = float(_524);
    _735 = float(_525);
    _751 = min(1.0f, ((((float)((uint)((uint)(_706.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _752 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _753 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _755 = rsqrt(dot(float3(_751, _752, _753), float3(_751, _752, _753)));  // [sem: invLength]
    _774 = min(1.0f, ((((float)((uint)((uint)(_706.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _775 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _776 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _778 = rsqrt(dot(float3(_774, _775, _776), float3(_774, _775, _776)));  // [sem: invLength]
    _797 = min(1.0f, ((((float)((uint)((uint)(_706.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _798 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _799 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_706.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _801 = rsqrt(dot(float3(_797, _798, _799), float3(_797, _798, _799)));  // [sem: invLength]
    _806 = (_119 == 29);
    _807 = select(_806, 8192.0f, 256.0f);
    _820 = exp2(log2(saturate(dot(float3(_733, _734, _735), float3((_729 * _725), (_729 * _726), (_729 * _727))))) * _807);
    _821 = exp2(log2(saturate(dot(float3(_733, _734, _735), float3((_755 * _751), (_755 * _752), (_755 * _753))))) * _807);
    _822 = exp2(log2(saturate(dot(float3(_733, _734, _735), float3((_778 * _774), (_778 * _775), (_778 * _776))))) * _807);
    _823 = exp2(log2(saturate(dot(float3(_733, _734, _735), float3((_801 * _797), (_801 * _798), (_801 * _799))))) * _807);
    _828 = 1.0f / max(1e-06f, (((_821 + _820) + _822) + _823));
    _831 = ((select(or((_559 > 1e+06f), (_585 > _648)), 0.0f, exp2(_650 * _585)) * ((float)((bool)(!(_677 ^ or(((_537 & 126) == 66), (_589 == 52))))))) * _820) * _828;
    _834 = ((select(or((_560 > 1e+06f), (_586 > _648)), 0.0f, exp2(_650 * _586)) * ((float)((bool)(!(_677 ^ or(((_541 & 126) == 66), (_590 == 52))))))) * _821) * _828;
    _837 = ((select(or((_561 > 1e+06f), (_587 > _648)), 0.0f, exp2(_650 * _587)) * ((float)((bool)(!(_677 ^ or(((_545 & 126) == 66), (_591 == 52))))))) * _822) * _828;
    _840 = ((select(or((_562 > 1e+06f), (_588 > _648)), 0.0f, exp2(_650 * _588)) * ((float)((bool)(!(_677 ^ or(((_549 & 126) == 66), (_592 == 52))))))) * _823) * _828;
    if (_806) {
      _871 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_526))));
      _872 = abs(((((float)((int)(_103))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
    } else {
      _860 = _frameNumber.x;
      _871 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_526)) << 1)) - (uint)((uint)(_860 & 1))))) * 0.5f);
      _872 = (((float)((uint)((uint)((uint)((uint)(_103)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(((uint)((uint)(_860)) >> 1) & 1))))) * 0.5f);
    }
    _873 = saturate(_871);  // [sem: _871_sat]
    _874 = saturate(_872);  // [sem: _872_sat]
    _875 = 1.0f - _873;
    _876 = 1.0f - _874;
    _877 = _876 * _875;
    _878 = _876 * _873;
    _879 = _875 * _874;
    _880 = _874 * _873;
    _889 = and((_119 != 29), and((_840 == 0.0f), and((_837 == 0.0f), and((_831 == 0.0f), (_834 == 0.0f)))));
    _906 = saturate(_877 * select(_889, ((float)((bool)(_559 < 1e+06f))), _831));  // [sem: expr_sat]
    _907 = saturate(_878 * select(_889, ((float)((bool)(_560 < 1e+06f))), _834));  // [sem: expr_sat]
    _908 = saturate(_879 * select(_889, ((float)((bool)(_561 < 1e+06f))), _837));  // [sem: expr_sat]
    _909 = saturate(_880 * select(_889, ((float)((bool)(_562 < 1e+06f))), _840));  // [sem: expr_sat]
    _910 = dot(float4(_906, _907, _908, _909), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _911 = max(0.0f, _910);
    _916 = saturate(_906 / _911);  // [sem: expr_sat]
    _917 = saturate(_907 / _911);  // [sem: expr_sat]
    _918 = saturate(_908 / _911);  // [sem: expr_sat]
    _919 = saturate(_909 / _911);  // [sem: expr_sat]
    _923 = (float)((bool)(and(or(or(or((_592 == 40), or((_592 == 6), or((_592 == 107), ((uint)((int)(_592) + (int)(-12)) < (uint)9)))), or(or((_591 == 40), or((_591 == 6), or((_591 == 107), ((uint)((int)(_591) + (int)(-12)) < (uint)9)))), or(or((_589 == 40), or((_589 == 6), or((_589 == 107), ((uint)((int)(_589) + (int)(-12)) < (uint)9)))), or((_590 == 40), or((_590 == 6), or((_590 == 107), ((uint)((int)(_590) + (int)(-12)) < (uint)9))))))), _640), (_910 < 0.0001f))));
    _932 = ((_877 - _916) * _923) + _916;
    _933 = ((_878 - _917) * _923) + _917;
    _934 = ((_879 - _918) * _923) + _918;
    _935 = ((_880 - _919) * _923) + _919;
    _937 = __3__36__0__0__g_diffuseResult.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _947 = (uint)((uint)(_526)) + (uint)(1);
    _948 = __3__36__0__0__g_diffuseResult.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _961 = (uint)((uint)(_527)) + (uint)(1);
    _962 = __3__36__0__0__g_diffuseResult.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _975 = __3__36__0__0__g_diffuseResult.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _989 = __3__36__0__0__g_specularResult.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _996 = __3__36__0__0__g_specularResult.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1006 = __3__36__0__0__g_specularResult.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1016 = __3__36__0__0__g_specularResult.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1033 = or(((uint)((int)(_119) + (int)(-27)) < (uint)2), or((_119 == 26), or(((uint)((int)(_119) + (int)(-105)) < (uint)2), _188)));
    _1035 = (_111 * 2.0f) + -1.0f;
    _1037 = 1.0f - (_112 * 2.0f);
    _1039 = _invViewProjRelative[0].x;
    _1040 = _invViewProjRelative[1].x;
    _1041 = _invViewProjRelative[2].x;
    _1042 = _invViewProjRelative[3].x;
    _1044 = _invViewProjRelative[0].y;
    _1045 = _invViewProjRelative[1].y;
    _1046 = _invViewProjRelative[2].y;
    _1047 = _invViewProjRelative[3].y;
    _1049 = _invViewProjRelative[0].z;
    _1050 = _invViewProjRelative[1].z;
    _1051 = _invViewProjRelative[2].z;
    _1052 = _invViewProjRelative[3].z;
    _1054 = _invViewProjRelative[0].w;
    _1055 = _invViewProjRelative[1].w;
    _1056 = _invViewProjRelative[2].w;
    _1057 = _invViewProjRelative[3].w;
    _1073 = mad(_1052, _122, mad(_1047, _1037, (_1042 * _1035))) + _1057;
    _1074 = (mad(_1049, _122, mad(_1044, _1037, (_1039 * _1035))) + _1054) / _1073;
    _1075 = (mad(_1050, _122, mad(_1045, _1037, (_1040 * _1035))) + _1055) / _1073;
    _1076 = (mad(_1051, _122, mad(_1046, _1037, (_1041 * _1035))) + _1056) / _1073;
    _1078 = rsqrt(dot(float3(_1074, _1075, _1076), float3(_1074, _1075, _1076)));  // [sem: invLength]
    _1079 = _1078 * _1074;
    _1080 = _1078 * _1075;
    _1081 = _1078 * _1076;
    _1082 = (_119 == 33);
    _1084 = (_119 == 53);
    _1088 = (_119 == 54);
    if (or(or(_1088, or((_209 == 64), or(_1084, or(_1082, _677)))), or((_119 == 55), _1033))) {
      _1095 = __3__36__0__0__g_character.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_character_load]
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
    bool __defer_1100_1120 = false;
    if (!_1082) {
      if (_1084) {
        if ((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 224) == 0) {
          _1147 = 51;
          _1148 = _522;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
        } else {
          __defer_1100_1120 = true;
        }
      } else {
        if (_1088) {
          if ((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 127) == 0) {
            _1147 = 51;
            _1148 = _522;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
          } else {
            _1147 = 54;
            _1148 = _522;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
          }
        } else {
          _1147 = _119;
          _1148 = _522;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
        }
      }
    } else {
      __defer_1100_1120 = true;
    }
    if (__defer_1100_1120) {
      _1123 = (uint)((_1103 * 255.0f) + 0.5f);
      _1125 = ((uint)((uint)(_1123)) >> 5) & 7;
      if (!(_1125 == 0)) {
        _1132 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1125) + (int)(1)))];
        _1133 = _1132.x;
        _1134 = _1132.y;
        _1138 = min((1.0f - _1134), _1133);
        _1139 = (((float)((uint)((uint)(_1123 & 31)))) * 0.032258064f);
        _1140 = _1134;
        _1141 = _1133;
      } else {
        _1138 = 0.0f;
        _1139 = 0.0f;
        _1140 = 0.0f;
        _1141 = 0.0f;
      }
      _1143 = _effectiveMetallicForVelvet;
      _1147 = _119;
      _1148 = (half)(half(_1143 * _1141));
      _1149 = _1138;
      _1150 = _1139;
      _1151 = _1140;
      _1152 = _1141;
    }
    _1154 = ((_1147 & 126) == 66);
    _1155 = (_1147 == 52);
    _1156 = or(_1155, _1154);
    bool __defer_1146_1222 = false;
    bool __defer_1146_1216 = false;
    bool __defer_1146_1189 = false;
    bool __defer_1146_1179 = false;
    if (_1156) {
      _1159 = _frameNumber.x;
      _1162 = (float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(73))) & 127)));
      _1165 = float(_1148);
      bool __defer_1157_1178 = false;
      if (or(_1155, (_1147 == 67))) {
        if (!(_1165 > (frac(frac(dot(float2(((_1162 * 32.665f) + _104), ((_1162 * 11.815f) + _105)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1155) {
            _1190 = 1.0f;
            __defer_1146_1189 = true;
          } else {
            __defer_1157_1178 = true;
          }
        } else {
          _1594 = _1165;
          _1595 = 0.0h;
          _1596 = _733;
          _1597 = _734;
          _1598 = _735;
          _1599 = 51;
          _1600 = 0.0f;
          _1601 = 0.0f;
          _1602 = 0.0f;
        }
      } else {
        __defer_1157_1178 = true;
      }
      if (__defer_1157_1178) {
        if (_1154) {
          _1217 = _1165;
          _1218 = ((_1101 * 2.0f) + -1.0f);
          _1219 = ((_1102 * 2.0f) + -1.0f);
          _1220 = ((_1103 * 2.0f) + -1.0f);
          _1221 = 0.0h;
          __defer_1146_1216 = true;
        } else {
          _1180 = _1165;
          _1181 = 0.0h;
          __defer_1146_1179 = true;
        }
      }
    } else {
      _1180 = 0.0f;
      _1181 = _1148;
      __defer_1146_1179 = true;
    }
    if (__defer_1146_1179) {
      if (_1155) {
        _1190 = _1180;
        __defer_1146_1189 = true;
      } else {
        _1217 = _1180;
        _1218 = _733;
        _1219 = _734;
        _1220 = _735;
        _1221 = _1181;
        __defer_1146_1216 = true;
      }
    }
    if (__defer_1146_1189) {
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
      __defer_1146_1222 = true;
    }
    if (__defer_1146_1216) {
      if (_1156) {
        _1223 = _1217;
        _1224 = _1218;
        _1225 = _1219;
        _1226 = _1220;
        _1227 = _1221;
        __defer_1146_1222 = true;
      } else {
        _1594 = _1217;
        _1595 = _1221;
        _1596 = _1218;
        _1597 = _1219;
        _1598 = _1220;
        _1599 = _1147;
        _1600 = 0.0f;
        _1601 = 0.0f;
        _1602 = 0.0f;
      }
    }
    if (__defer_1146_1222) {
      _1229 = _renderParams.z;
      if (!(_1229 > 0.0f)) {
        _1233 = _renderParams2.y;
        if (!(_1233 > 0.0f)) {
          _1239 = (half)(saturate((half)(_279 + 0.15002441h)));
        } else {
          _1239 = _279;
        }
      } else {
        _1239 = _279;
      }
      _1240 = float(_1239);
      _1241 = float(_309);
      _1242 = float(_310);
      _1243 = float(_311);
      _1244 = -0.0f - _1079;
      _1245 = -0.0f - _1080;
      _1246 = -0.0f - _1081;
      _1248 = _bevelParams.y;
      if (_1155) {
        _1252 = _globalLightParams.z;
        _1256 = _globalLightParams.w;
        _1261 = (((asfloat(_1252) * _1240) + _1248) + (asfloat(_1256) * float(_278)));
      } else {
        _1261 = _1248;
      }
      _1262 = dot(float3(_1224, _1225, _1226), float3(_1244, _1245, _1246));
      _1266 = _1244 - (_1262 * _1224);
      _1267 = _1245 - (_1262 * _1225);
      _1268 = _1246 - (_1262 * _1226);
      _1269 = dot(float3(_1266, _1267, _1268), float3(_1266, _1267, _1268));
      _1273 = rsqrt((_1269 * _1269) + 0.0001f) * _1269;
      _1279 = _debugNormal.y;
      _1281 = _1240 * _1240;
      _1283 = _variableRateShadingParams.z;
      _1285 = saturate(_1283 * _1281);  // [sem: expr_sat]
      _1286 = _variableRateShadingParams.w;
      _1288 = saturate(_1286 * _1281);  // [sem: expr_sat]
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
      _1338 = _1295 - (_1279 * _1261);
      _1360 = ((exp2((((_1338 * _1338) * -0.5f) / (_1288 * _1288)) * 1.442695f) / (_1288 * 2.5066283f)) * 0.06511277f) * exp2((_1273 * 24.525816f) + -24.208424f);
      _1370 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1289)) + (_1360 * exp2(log2(exp2(_1289)) * 0.8f)))));
      _1371 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1290)) + (_1360 * exp2(log2(exp2(_1290)) * 0.8f)))));
      _1372 = min(0.0f, (-0.0f - ((_1334 * exp2(_1322 * _1291)) + (_1360 * exp2(log2(exp2(_1291)) * 0.8f)))));
      _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
      _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
      _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
      _1396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
      _1401 = min(0.99f, _1390.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1402 = min(0.99f, _1393.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1396.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1390.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = min(0.99f, _1393.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1406 = min(0.99f, _1396.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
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
      _1594 = _1223;
      _1595 = _1227;
      _1596 = _1224;
      _1597 = _1225;
      _1598 = _1226;
      _1599 = _1147;
      _1600 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
      _1601 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
      _1602 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
    }
    _1609 = -0.0f - min(0.0f, (-0.0f - ((((float(_937.x) * _932) + (float(_948.x) * _933)) + (float(_962.x) * _934)) + (float(_975.x) * _935))));
    _1610 = -0.0f - min(0.0f, (-0.0f - ((((float(_937.y) * _932) + (float(_948.y) * _933)) + (float(_962.y) * _934)) + (float(_975.y) * _935))));
    _1611 = -0.0f - min(0.0f, (-0.0f - ((((float(_937.z) * _932) + (float(_948.z) * _933)) + (float(_962.z) * _934)) + (float(_975.z) * _935))));
    _1613 = __3__36__0__0__g_sceneAO.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1620 = __3__36__0__0__g_sceneAO.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1629 = __3__36__0__0__g_sceneAO.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1638 = __3__36__0__0__g_sceneAO.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1645 = (((float(_1620.x) * _933) + (float(_1613.x) * _932)) + (float(_1629.x) * _934)) + (float(_1638.x) * _935);
    bool __defer_1593_1656 = false;
    if (!(_1599 == 96)) {
      _1649 = (_1599 == 108);
      if ((uint)_1599 > (uint)11) {
        _1654 = ((uint)_1599 < (uint)19);
        if (!((uint)_1599 < (uint)20)) {
          _1657 = _1654;
          _1658 = _1649;
          __defer_1593_1656 = true;
        } else {
          _1661 = _1654;
          _1662 = _1649;
          _1663 = true;
        }
      } else {
        if (!((uint)_1599 > (uint)10)) {
          _1657 = false;
          _1658 = _1649;
          __defer_1593_1656 = true;
        } else {
          _1661 = false;
          _1662 = _1649;
          _1663 = true;
        }
      }
    } else {
      _1657 = false;
      _1658 = true;
      __defer_1593_1656 = true;
    }
    if (__defer_1593_1656) {
      _1661 = _1657;
      _1662 = _1658;
      _1663 = (_1599 == 107);
    }
    _1668 = (_1599 == 65);
    _1669 = or(_1668, or(_1661, or(_1662, _1663)));
    _1672 = select(_1669, float(_1595), 0.0f);
    _1674 = ((uint)(_1599 & 24) > (uint)23);
    if (_1674) {
      _1676 = (_1599 == 29);
      if (_1676) {
        _1681 = float(saturate(_279));
      } else {
        _1681 = 0.0f;
      }
      _1683 = (uint)((half)(_278 * 255.0h));
      if (_187) {
        _1692 = select(((_1683 & 128) != 0), 1.0f, 0.0f);
        _1693 = (((float)((uint)((uint)(_1683 & 127)))) * 0.007874016f);
      } else {
        _1692 = 0.0f;
        _1693 = 0.0f;
      }
      _1694 = half(_1693);
      _1698 = (_1694 > 0.99902344h);
      _1703 = _1694;
      _1704 = (half)(select(or((_1599 == 24), _1676), 0.010002136f, _279));
      _1705 = (half)(select(_1698, 1.0f, _309));
      _1706 = (half)(select(_1698, 1.0f, _310));
      _1707 = (half)(select(_1698, 1.0f, _311));
      _1708 = _1692;
      _1709 = _1681;
    } else {
      _1703 = (half)(select(_1669, 0.0f, _1595));
      _1704 = _279;
      _1705 = _309;
      _1706 = _310;
      _1707 = _311;
      _1708 = 0.0f;
      _1709 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1705), float(_1706), float(_1707));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1705 = half(_rndx_fscColor.x);
      _1706 = half(_rndx_fscColor.y);
      _1707 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1710 = _1599 & -2;
    _1711 = (_1710 == 66);
    _1712 = (_1599 == 52);
    _1713 = or(_1712, _1711);
    _1714 = -0.0f - _1079;
    _1715 = -0.0f - _1080;
    _1716 = -0.0f - _1081;
    _1717 = dot(float3(_1714, _1715, _1716), float3(_733, _734, _735));
    if (_1713) {
      _1721 = abs(_1717);
    } else {
      _1721 = _1717;
    }
    _1722 = saturate(_1721);  // [sem: _1721_sat]
    _1723 = _117.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1724 = (_1723 == 0);
    if (_1724) {
      bool __defer_1725_1741 = false;
      if ((uint)_119 > (uint)50) {
        if (!or(((_117.x & 125) == 105), ((uint)_119 < (uint)68))) {
          __defer_1725_1741 = true;
        } else {
          _1744 = true;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              __defer_1725_1741 = true;
            } else {
              _1744 = true;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              __defer_1725_1741 = true;
            } else {
              _1744 = true;
            }
          }
        } else {
          __defer_1725_1741 = true;
        }
      }
      if (__defer_1725_1741) {
        _1744 = (_119 == 98);
      }
    } else {
      _1744 = true;
    }
    [branch]
    if (_1674) {
      _1753 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_101, _103, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1753 = _114.x;
    }
    _1755 = _projToPrevProj[0].x;
    _1756 = _projToPrevProj[1].x;
    _1757 = _projToPrevProj[3].x;
    _1759 = _projToPrevProj[0].y;
    _1760 = _projToPrevProj[1].y;
    _1761 = _projToPrevProj[3].y;
    _1763 = _projToPrevProj[0].z;
    _1764 = _projToPrevProj[1].z;
    _1765 = _projToPrevProj[3].z;
    _1767 = _projToPrevProj[0].w;
    _1768 = _projToPrevProj[1].w;
    _1769 = _projToPrevProj[3].w;
    _1781 = mad(_1765, _1753, mad(_1761, _1037, (_1757 * _1035))) + _1769;
    if (_1744) {
      _1788 = __3__36__0__0__g_velocity.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1794 = (_1788.x * 2.0f);
      _1795 = (_1788.y * 2.0f);
    } else {
      _1794 = (((mad(_1763, _1753, mad(_1759, _1037, (_1755 * _1035))) + _1767) / _1781) - _1035);
      _1795 = (((mad(_1764, _1753, mad(_1760, _1037, (_1756 * _1035))) + _1768) / _1781) - _1037);
    }
    _1797 = _554 / max(1e-07f, _1753);
    _1798 = _1794 * 0.5f;
    _1799 = _1795 * 0.5f;
    _1800 = _1798 + _111;
    _1801 = _112 - _1799;
    _1809 = select(or(or((_1800 < 0.0f), (_1800 > 1.0f)), or((_1801 < 0.0f), (_1801 > 1.0f))), 1.0f, 0.0f);
    _1811 = _bufferSizeAndInvSize.x;
    _1812 = _bufferSizeAndInvSize.y;
    _1815 = (_1811 * _1800) + -0.5f;
    _1816 = (_1812 * _1801) + -0.5f;
    _1819 = (int)(floor(_1815));
    _1820 = (int)(floor(_1816));
    _1821 = (float)((int)(_1819));
    _1822 = (float)((int)(_1820));
    _1825 = _bufferSizeAndInvSize.z;
    _1826 = _bufferSizeAndInvSize.w;
    _1827 = (_1821 + 0.5f) * _1825;
    _1828 = (_1822 + 0.5f) * _1826;
    _1830 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1827, _1828));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1853 = mad(((uint)((uint)(_1830.w)) >> 24), 16777216, mad(((uint)((uint)(_1830.z)) >> 24), 65536, mad(((uint)((uint)(_1830.y)) >> 24), 256, ((uint)((uint)(_1830.x)) >> 24))));
    if (_1724) {
      bool __defer_1854_1872 = false;
      if ((uint)_119 > (uint)50) {
        if (!or((_119 == 98), or(((_117.x & 125) == 105), ((uint)_119 < (uint)68)))) {
          __defer_1854_1872 = true;
        } else {
          _1883 = 0.0f;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              __defer_1854_1872 = true;
            } else {
              _1883 = 0.0f;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              __defer_1854_1872 = true;
            } else {
              _1883 = 0.0f;
            }
          }
        } else {
          __defer_1854_1872 = true;
        }
      }
      if (__defer_1854_1872) {
        _1874 = _diffViewPosAccurate.x;
        _1875 = _diffViewPosAccurate.y;
        _1876 = _diffViewPosAccurate.z;
        _1878 = _viewDir.x;
        _1879 = _viewDir.y;
        _1880 = _viewDir.z;
        _1883 = dot(float3(_1878, _1879, _1880), float3(_1874, _1875, _1876));
      }
    } else {
      _1883 = 0.0f;
    }
    _1889 = _screenPercentage.x;
    _1890 = _screenPercentage.y;
    _1891 = _1889 * 2.0f;
    _1892 = _1891 * abs(_111 + -0.5f);
    _1893 = _1890 * 2.0f;
    _1894 = _1893 * abs(_112 + -0.5f);
    _1898 = sqrt(dot(float2(_1892, _1894), float2(_1892, _1894)) + 1.0f) * _1797;
    _1915 = _1891 * abs(_1800 + -0.5f);
    _1916 = _1893 * abs(_1801 + -0.5f);
    _1919 = sqrt(dot(float2(_1915, _1916), float2(_1915, _1916)) + 1.0f);
    _1934 = or(_640, ((uint)((int)(_1599) + (int)(-97)) < (uint)2));
    _1936 = _1797 * _1797;
    _1938 = (_1936 * select(_1934, 0.5f, 0.2f)) + 1.0f;
    _1942 = ((uint)((int)(_1599) + (int)(-51)) < (uint)17);
    if (_1942) {
      _1945 = _diffViewPosAccurate.x;
      _1946 = _diffViewPosAccurate.y;
      _1947 = _diffViewPosAccurate.z;
      _1961 = (1000.0f - (saturate((float)((bool)((sqrt(((_1945 * _1945) + (_1946 * _1946)) + (_1947 * _1947)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1961 = 50.0f;
    }
    _1967 = select(_1942, 0.0f, ((_575 * 0.1f) * max(0.0f, (_1797 + -1.0f))));
    _1972 = max(0.0f, (abs(_1898 - (_1919 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1830.x & 16777215)))) * 5.960465e-08f))) - _1883))) - _1967));
    _1973 = max(0.0f, (abs(_1898 - (_1919 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1830.y & 16777215)))) * 5.960465e-08f))) - _1883))) - _1967));
    _1974 = max(0.0f, (abs(_1898 - (_1919 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1830.z & 16777215)))) * 5.960465e-08f))) - _1883))) - _1967));
    _1975 = max(0.0f, (abs(_1898 - (_1919 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1830.w & 16777215)))) * 5.960465e-08f))) - _1883))) - _1967));
    _1976 = _1972 * _1972;
    _1977 = _1973 * _1973;
    _1978 = _1974 * _1974;
    _1979 = _1975 * _1975;
    _1981 = (-1.442695f / ((_1936 * 0.1f) + 1.0f)) * select(_1934, 0.2f, _1961);
    _1994 = select((_1976 > _1938), 0.0f, exp2(_1981 * _1976));
    _1995 = select((_1977 > _1938), 0.0f, exp2(_1977 * _1981));
    _1996 = select((_1978 > _1938), 0.0f, exp2(_1978 * _1981));
    _1997 = select((_1979 > _1938), 0.0f, exp2(_1979 * _1981));
    if (!_1674) {
      _1999 = _1853 & 127;
      _2000 = _1853 & 32512;
      _2001 = _1853 & 8323072;
      _2002 = _1853 & 2130706432;
      _2024 = ((uint)((int)(_1999) + (int)(-51)) < (uint)17);
      _2026 = ((uint)((uint)(_1853)) >> 8) & 127;
      _2028 = ((uint)((int)(_2026) + (int)(-51)) < (uint)17);
      _2030 = ((uint)((uint)(_1853)) >> 16) & 127;
      _2032 = ((uint)((int)(_2030) + (int)(-51)) < (uint)17);
      _2034 = ((uint)((uint)(_1853)) >> 24) & 127;
      _2036 = ((uint)((int)(_2034) + (int)(-51)) < (uint)17);
      _2049 = ((uint)((int)(_119) + (int)(-51)) < (uint)17);
      _2051 = or((_1723 != 0), _2049);
      _2060 = (_1599 == 6);
      _2082 = ((uint)((int)(_1599) + (int)(-105)) < (uint)3);
      _2140 = (_1994 * ((float)((bool)(and(or(_677, and((_1999 != 52), ((_1853 & 126) != 66))), (!or((_2051 ^ or(((_1853 & 128) != 0), _2024)), or((_2060 ^ (_1999 == 6)), or((_2049 ^ _2024), (_2082 ^ or((_1999 == 107), ((uint)((int)(_1999) + (int)(-105)) < (uint)2))))))))))));
      _2141 = (_1995 * ((float)((bool)(and(or(_677, and((_2000 != 13312), ((_1853 & 32256) != 16896))), (!or((_2051 ^ or(((_1853 & 32768) != 0), _2028)), or((_2060 ^ (_2000 == 1536)), or((_2049 ^ _2028), (_2082 ^ or(((_1853 & 32000) == 26880), (_2000 == 27136))))))))))));
      _2142 = (_1996 * ((float)((bool)(and(or(_677, and((_2001 != 3407872), ((_1853 & 8257536) != 4325376))), (!or((_2051 ^ or(((_1853 & 8388608) != 0), _2032)), or((_2060 ^ (_2001 == 393216)), or((_2049 ^ _2032), (_2082 ^ or(((_1853 & 8192000) == 6881280), (_2001 == 6946816))))))))))));
      _2143 = (_1997 * ((float)((bool)(and(or(_677, and((_2002 != 872415232), ((_1853 & 2113929216) != 1107296256))), (!or((_2051 ^ or(((int)_1853 < (int)0), _2036)), or((_2060 ^ (_2002 == 100663296)), or((_2049 ^ _2036), (_2082 ^ or(((_1853 & 2097152000) == 1761607680), (_2002 == 1778384896))))))))))));
      _2144 = ((int)(uint)((int)(or(or((_2002 == 671088640), ((uint)((int)(_2034) + (int)(-12)) < (uint)9)), or(or((_2001 == 2621440), ((uint)((int)(_2030) + (int)(-12)) < (uint)9)), or(or((_1999 == 40), ((uint)((int)(_1999) + (int)(-12)) < (uint)9)), or((_2000 == 10240), ((uint)((int)(_2026) + (int)(-12)) < (uint)9))))))));
    } else {
      _2140 = _1994;
      _2141 = _1995;
      _2142 = _1996;
      _2143 = _1997;
      _2144 = 0;
    }
    _2146 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1827, _1828));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2165 = min(1.0f, ((((float)((uint)((uint)(_2146.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2166 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2167 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2169 = rsqrt(dot(float3(_2165, _2166, _2167), float3(_2165, _2166, _2167)));  // [sem: invLength]
    _2174 = saturate(dot(float3(_733, _734, _735), float3((_2169 * _2165), (_2169 * _2166), (_2169 * _2167))));  // [sem: expr_sat]
    _2189 = min(1.0f, ((((float)((uint)((uint)(_2146.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2190 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2191 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2193 = rsqrt(dot(float3(_2189, _2190, _2191), float3(_2189, _2190, _2191)));  // [sem: invLength]
    _2198 = saturate(dot(float3(_733, _734, _735), float3((_2193 * _2189), (_2193 * _2190), (_2193 * _2191))));  // [sem: expr_sat]
    _2213 = min(1.0f, ((((float)((uint)((uint)(_2146.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2214 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2215 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2217 = rsqrt(dot(float3(_2213, _2214, _2215), float3(_2213, _2214, _2215)));  // [sem: invLength]
    _2222 = saturate(dot(float3(_733, _734, _735), float3((_2217 * _2213), (_2217 * _2214), (_2217 * _2215))));  // [sem: expr_sat]
    _2237 = min(1.0f, ((((float)((uint)((uint)(_2146.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2238 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2239 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2146.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2241 = rsqrt(dot(float3(_2237, _2238, _2239), float3(_2237, _2238, _2239)));  // [sem: invLength]
    _2246 = saturate(dot(float3(_733, _734, _735), float3((_2241 * _2237), (_2241 * _2238), (_2241 * _2239))));  // [sem: expr_sat]
    _2249 = select(or(_1712, or(_1711, _1934)), 0.01f, 1.0f);
    _2266 = _1815 - _1821;
    _2267 = _1816 - _1822;
    _2268 = 1.0f - _2266;
    _2269 = 1.0f - _2267;
    _2274 = (_2268 * _2267) * _2140;
    _2276 = (_2267 * _2266) * _2141;
    _2278 = (_2269 * _2266) * _2142;
    _2280 = (_2269 * _2268) * _2143;
    _2282 = saturate(select(_1674, 1.0f, (pow(_2222, _2249))) * _2274);  // [sem: expr_sat]
    _2283 = saturate(select(_1674, 1.0f, (pow(_2246, _2249))) * _2276);  // [sem: expr_sat]
    _2284 = saturate(select(_1674, 1.0f, (pow(_2198, _2249))) * _2278);  // [sem: expr_sat]
    _2285 = saturate(select(_1674, 1.0f, (pow(_2174, _2249))) * _2280);  // [sem: expr_sat]
    _2288 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2289 = WaveReadLaneFirst(_2288);
    [branch]
    if (!(_2289 == 0)) {
      _2297 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_101) >> 5), ((int)(_103) >> 5), 0)))).x) & 4;
      _2299 = (uint)((uint)(_2297)) >> 2;
      if (!(_2297 == 0)) {
        _2307 = max((saturate(dot(float3(_1609, _1610, _1611), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1809);
        _2308 = _2299;
      } else {
        _2307 = _1809;
        _2308 = _2299;
      }
    } else {
      _2307 = _1809;
      _2308 = 0;
    }
    _2310 = _temporalReprojectionParams.w;
    _2312 = _environmentLightingHistory[1].w;
    _2315 = _renderParams.y;
    _2318 = saturate(max(_2307, ((_2312 + _2310) + _2315)));  // [sem: expr_sat]
    _2319 = (uint)((uint)(_1820)) + (uint)(1);
    _2321 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1819, _2319, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2326 = (uint)((uint)(_1819)) + (uint)(1);
    _2327 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2326, _2319, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2332 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2326, _1820, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2337 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1819, _1820, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2342 = dot(float4(_2282, _2283, _2284, _2285), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2351 = saturate(dot(float4(_2282, _2283, _2284, _2285), float4(float(_2321.w), float(_2327.w), float(_2332.w), float(_2337.w))) * (1.0f / max(1.0f, _2342)));
    _2356 = sqrt((_1795 * _1795) + (_1794 * _1794)) * 50.0f;
    if (_1942) {
      _2365 = saturate(1.0f - _2356);  // [sem: expr_sat]
    } else {
      _2365 = (1.0f - (saturate(_2356) * 0.5f));  // [sem: expr_sat]
    }
    _2367 = _bufferSizeAndInvSize.w;
    _2369 = max(1.0f, (_2367 * 2160.0f));
    _2372 = min(31.0f, ((_2365 * 15.0f) * _2369));
    _2373 = (_1599 == 29);
    if (_2373) {
      _2377 = min(2.0f, _2372);
    } else {
      _2377 = _2372;
    }
    _2378 = (_1599 == 24);
    _2379 = select(_2378, 1.0f, _2351);
    _2382 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_111, _112), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2387 = saturate(_2382.w);  // [sem: expr_sat]
    _2390 = 1.0f / max(1e-06f, _2342);
    _2392 = _2390 * _2282;
    _2393 = _2390 * _2283;
    _2394 = _2390 * _2284;
    _2395 = _2390 * _2285;
    if (!((_2390 * _2342) == 0.0f)) {
      _2405 = _renderParams.z;
      _2410 = saturate(saturate(max(_2318, (1.0f / ((saturate((_2379 * _2379) * 4.0f) * _2377) + 1.0f))) + _2405));  // [sem: expr_sat]
    } else {
      _2410 = 1.0f;  // [sem: expr_sat]
    }
    _2451 = _exposure4.x;
    _2452 = 1.0f / _2451;
    _2453 = _exposure4.y;
    _2469 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2395 * float(_2337.x)) + ((_2394 * float(_2332.x)) + ((_2392 * float(_2321.x)) + (_2393 * float(_2327.x))))))) * _2453)))));
    _2470 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2395 * float(_2337.y)) + ((_2394 * float(_2332.y)) + ((_2392 * float(_2321.y)) + (_2393 * float(_2327.y))))))) * _2453)))));
    _2471 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2395 * float(_2337.z)) + ((_2394 * float(_2332.z)) + ((_2392 * float(_2321.z)) + (_2393 * float(_2327.z))))))) * _2453)))));
    bool __defer_2409_2501 = false;
    bool __defer_2409_2496 = false;
    if (_2315 == 0.0f) {
      if (_1711) {
        _2502 = _2469;
        _2503 = _2470;
        _2504 = _2471;
        _2505 = _2410;
        __defer_2409_2501 = true;
      } else {
        if (!_1712) {
          _2476 = dot(float3(_2469, _2470, _2471), float3(0.212671f, 0.71516f, 0.072169f));
          _2492 = ((min(_2476, _2382.y) / max(1e-06f, _2476)) * _2387) + saturate(1.0f - _2387);
          _2497 = saturate(((_2387 * 0.5f) * saturate(((_2382.x - _2476) * 2.0f) / max(1e-06f, _2382.x))) + _2410);  // [sem: expr_sat]
          _2498 = (_2492 * _2469);
          _2499 = (_2492 * _2470);
          _2500 = (_2492 * _2471);
        } else {
          _2497 = _2410;  // [sem: expr_sat]
          _2498 = _2469;
          _2499 = _2470;
          _2500 = _2471;
        }
        __defer_2409_2496 = true;
      }
    } else {
      _2497 = _2410;  // [sem: expr_sat]
      _2498 = _2469;
      _2499 = _2470;
      _2500 = _2471;
      __defer_2409_2496 = true;
    }
    if (__defer_2409_2496) {
      if (!_2378) {
        _2502 = _2498;
        _2503 = _2499;
        _2504 = _2500;
        _2505 = _2497;
        __defer_2409_2501 = true;
      } else {
        _2509 = _2498;
        _2510 = _2499;
        _2511 = _2500;
        _2512 = _2497;
        _2513 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2409_2501) {
      _2509 = _2502;
      _2510 = _2503;
      _2511 = _2504;
      _2512 = _2505;
      _2513 = saturate(_2351 + 0.0625f);  // [sem: expr_sat]
    }
    _2520 = (_2512 * (_1609 - _2509)) + _2509;
    _2521 = (_2512 * (_1610 - _2510)) + _2510;
    _2522 = (_2512 * (_1611 - _2511)) + _2511;
    __3__38__0__1__g_diffuseResultUAV[int2(_101, _103)] = float4((half)(half(_2520)), (half)(half(_2521)), (half)(half(_2522)), (half)(half(_2513)));
    _2530 = float(_1705);
    _2531 = float(_1706);
    _2532 = float(_1707);
    if ((_1599 & -5) == 51) {
      _2539 = saturate(((_2531 + _2530) + _2532) * 1.2f);  // [sem: expr_sat]
    } else {
      _2539 = 1.0f;  // [sem: expr_sat]
    }
    _2540 = float(_1703);
    _2546 = (0.7f / min(max(max(max(_2530, _2531), _2532), 0.01f), 0.7f)) * _2539;
    _2556 = (((_2546 * _2530) + -0.04f) * _2540) + 0.04f;
    _2557 = (((_2546 * _2531) + -0.04f) * _2540) + 0.04f;
    _2558 = (((_2546 * _2532) + -0.04f) * _2540) + 0.04f;
    _2559 = select(_1674, 1.0f, ((((float(_1620.y) * _933) + (float(_1613.y) * _932)) + (float(_1629.y) * _934)) + (float(_1638.y) * _935)));
    if (!_1674) {
      _2564 = saturate(1.0f - _1645);  // [sem: expr_sat]
    } else {
      _2564 = 1.0f;  // [sem: expr_sat]
    }
    _2570 = or((_1599 == 98), or((_1599 == 108), (_1710 == 96)));
    if (!_2570) {
      bool __branch_chain_2571;
      if ((uint)((int)(_1599) + (int)(-105)) < (uint)2) {
        _2578 = _187;
        __branch_chain_2571 = true;
      } else {
        if (!((uint)((int)(_1599) + (int)(-11)) < (uint)9)) {
          _2578 = false;
          __branch_chain_2571 = true;
        } else {
          _2621 = 0.0h;
          _2622 = _1599;
          _2623 = 0.0f;
          _2624 = 0.0f;
          _2625 = 0.0f;
          __branch_chain_2571 = false;
        }
      }
      if (__branch_chain_2571) {
        _2580 = or((_1599 == 107), _2578);
        _2583 = select(_2580, 0.0f, _1703);
        if (or(_2580, (!_1668))) {
          bool __defer_2584_2603 = false;
          if (!(_1599 == 33)) {
            if (_1599 == 53) {
              if (!((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2584_2603 = true;
              } else {
                _2621 = _2583;
                _2622 = 51;
                _2623 = 0.0f;
                _2624 = 0.0f;
                _2625 = 0.0f;
              }
            } else {
              if (_1599 == 54) {
                _2621 = _2583;
                _2622 = select(((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2623 = 0.0f;
                _2624 = 0.0f;
                _2625 = 0.0f;
              } else {
                _2621 = _2583;
                _2622 = _1599;
                _2623 = 0.0f;
                _2624 = 0.0f;
                _2625 = 0.0f;
              }
            }
          } else {
            __defer_2584_2603 = true;
          }
          if (__defer_2584_2603) {
            _2606 = (uint)((_1103 * 255.0f) + 0.5f);
            _2608 = ((uint)((uint)(_2606)) >> 5) & 7;
            if (!(_2608 == 0)) {
              _2615 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2608) + (int)(1)))];
              _2616 = _2615.x;
              _2617 = _2615.y;
              _2621 = _2583;
              _2622 = _1599;
              _2623 = min((1.0f - _2617), _2616);
              _2624 = (((float)((uint)((uint)(_2606 & 31)))) * 0.032258064f);
              _2625 = _2616;
            } else {
              _2621 = _2583;
              _2622 = _1599;
              _2623 = 0.0f;
              _2624 = 0.0f;
              _2625 = 0.0f;
            }
          }
        } else {
          _2621 = 0.0h;
          _2622 = 65;
          _2623 = 0.0f;
          _2624 = 0.0f;
          _2625 = 0.0f;
        }
      }
    } else {
      _2621 = 0.0h;
      _2622 = _1599;
      _2623 = 0.0f;
      _2624 = 0.0f;
      _2625 = 0.0f;
    }
    _2626 = float(_1704);
    _2627 = max(0.1f, _2626);
    _2631 = (_1076 * _1076) + (_1074 * _1074);
    _2634 = sqrt(_2631 + (_1075 * _1075)) * 2.0f;
    [branch]
    if (_1704 < 0.099975586h) {
      _2643 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x);
    } else {
      _2643 = min(1000.0f, _2634);
    }
    _2646 = _nearFarProj.x;
    _2647 = _2646 / (_2643 + _123);
    _2649 = _projToPrevProj[0].x;
    _2650 = _projToPrevProj[1].x;
    _2651 = _projToPrevProj[3].x;
    _2653 = _projToPrevProj[0].y;
    _2654 = _projToPrevProj[1].y;
    _2655 = _projToPrevProj[3].y;
    _2657 = _projToPrevProj[0].z;
    _2658 = _projToPrevProj[1].z;
    _2659 = _projToPrevProj[3].z;
    _2661 = _projToPrevProj[0].w;
    _2662 = _projToPrevProj[1].w;
    _2663 = _projToPrevProj[3].w;
    _2665 = mad(_2653, _1037, (_2649 * _1035));
    _2669 = mad(_2654, _1037, (_2650 * _1035));
    _2673 = mad(_2655, _1037, (_2651 * _1035));
    _2675 = mad(_2659, _2647, _2673) + _2663;
    _2683 = mad(_2659, _114.x, _2673) + _2663;
    _2684 = (mad(_2657, _114.x, _2665) + _2661) / _2683;
    _2685 = (mad(_2658, _114.x, _2669) + _2662) / _2683;
    _2686 = _2684 - _1035;
    _2687 = _2685 - _1037;
    _2688 = ((mad(_2657, _2647, _2665) + _2661) / _2675) - _2684;
    _2689 = ((mad(_2658, _2647, _2669) + _2662) / _2675) - _2685;
    _2696 = _renderParams.y;
    _2698 = _2622 & -2;
    _2701 = (_2622 == 29);
    _2703 = select(or(_2701, or((_2698 == 24), (_2696 > 0.0f))), 1.0f, _2559);
    _2704 = _2703 * ((((_996.x * _933) + (_989.x * _932)) + (_1006.x * _934)) + (_1016.x * _935));
    _2705 = _2703 * ((((_996.y * _933) + (_989.y * _932)) + (_1006.y * _934)) + (_1016.y * _935));
    _2706 = _2703 * ((((_996.z * _933) + (_989.z * _932)) + (_1006.z * _934)) + (_1016.z * _935));
    _2707 = float(_2621);
    _2709 = _cavityParams.y;
    _2712 = min(max((_2709 + -1.0f), 0.0f), 2.0f);
    _2738 = saturate(saturate(1.0f - (((_2707 * _123) / max(0.001f, _1722)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2712 * 0.075f)) + max(0.02f, _2626)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2707) * 0.75f)));
    if (_2622 == 64) {
      _2747 = ((saturate(_123 * 0.25f) * (_2738 + -0.39990234f)) + 0.39990234f);
    } else {
      _2747 = _2738;
    }
    _2749 = (_2712 * 16.0f) + 16.0f;
    _2755 = select((_2712 > 1.0f), 0.0f, saturate((1.0f / _2749) * (_123 - _2749)));
    if (_2622 == 105) {
      _2766 = 1.0f;
      _2770 = select((_2622 == 65), 0.0f, _2766);
    } else {
      if (!((uint)(_2622 & 24) > (uint)23)) {
        _2766 = select((_2622 == 107), 1.0f, ((_2755 + _2747) - (_2755 * _2747)));
        _2770 = select((_2622 == 65), 0.0f, _2766);
      } else {
        _2770 = 0.0f;
      }
    }
    _2772 = _lightingParams.y;
    _2776 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    _2780 = saturate(1.0f - (select((_2772 == 0.0f), 0.0f, _2770) * _2776)) * saturate(sqrt((_2689 * _2689) + (_2688 * _2688)));
    bool __defer_2769_2791 = false;
    if ((uint)_2622 > (uint)50) {
      if ((uint)_2622 < (uint)68) {
        if (or((_2622 == 52), (_2698 == 66))) {
          __defer_2769_2791 = true;
        } else {
          _2794 = _2627;
        }
      } else {
        _2794 = _2627;
      }
    } else {
      if (_2698 == 66) {
        __defer_2769_2791 = true;
      } else {
        _2794 = _2627;
      }
    }
    if (__defer_2769_2791) {
      _2794 = max(0.9f, _2627);
    }
    _2795 = _2794 * _2794;
    _2796 = _2795 * _2795;
    _2809 = (((_2796 * _2222) - _2222) * _2222) + 1.0f;
    _2810 = (((_2796 * _2246) - _2246) * _2246) + 1.0f;
    _2811 = (((_2796 * _2198) - _2198) * _2198) + 1.0f;
    _2812 = (((_2796 * _2174) - _2174) * _2174) + 1.0f;
    _2829 = select(_2701, 1.0f, saturate((_2796 / (_2809 * _2809)) * _2222));
    _2830 = select(_2701, 1.0f, saturate((_2796 / (_2810 * _2810)) * _2246));
    _2831 = select(_2701, 1.0f, saturate((_2796 / (_2811 * _2811)) * _2198));
    _2832 = select(_2701, 1.0f, saturate((_2796 / (_2812 * _2812)) * _2174));
    _2852 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2326, _2319, 0))).x) * saturate(_2276)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1819, _2319, 0))).x) * saturate(_2274))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2326, _1820, 0))).x) * saturate(_2278))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1819, _1820, 0))).x) * saturate(_2280));
    _2868 = exp2(log2(saturate(max(((1.0f - _2627) * 0.75f), (1.0f - _1722)))) * 0.1f);
    _2870 = (_2627 * _2627) + 1.001f;
    _2886 = select(_2701, 1.0f, saturate((_2369 * _2369) * exp2(((((_2780 * 40.0f) * ((_2868 + _2870) / (_2870 - _2868))) + 1.0f) * 0.5f) * log2(saturate(_2627 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2622)) + (uint)(-12))) < (uint)9), or((_2144 != 0), (_2622 == 40)))) {
      _2900 = ((saturate(_123 * 0.005f) * (_2886 + -1.0f)) + 1.0f);
      _2901 = false;
      _2902 = max(0.25f, _2852);
    } else {
      _2900 = _2886;
      _2901 = true;
      _2902 = _2852;
    }
    _2903 = _1794 - _2686;
    _2904 = _1795 - _2687;
    _2906 = ((uint)((int)((uint)((uint)(_2622)) + (uint)(-51))) < (uint)17);
    if (or(_2906, and(_1744, _2901))) {
      _2919 = (31.0f - (saturate(sqrt((_2904 * _2904) + (_2903 * _2903)) * 200.0f) * 24.0f));
    } else {
      _2919 = 63.0f;
    }
    _2924 = (_2627 * 3.0f) * saturate(1.0f - (_2780 * 20.0f));
    if (_2906) {
      _2928 = max(3.0f, _2924);
    } else {
      _2928 = _2924;
    }
    _2938 = _renderParams.z;
    if (_2938 > 0.0f) {
      _2945 = saturate((_2780 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2945 = 0.0f;  // [sem: expr_sat]
    }
    _2946 = max(max(saturate(_2318), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2928, ((_2902 * _2900) * _2919)) + 1.0f)))))), _2945);
    _2947 = _2622 & 24;
    _2948 = (_2947 == 24);
    [branch]
    if (_2948) {
      _2955 = _bufferSizeAndInvSize.x;
      _2956 = _bufferSizeAndInvSize.y;
      _2959 = (_2955 * ((_2686 * 0.5f) + _111)) + -0.5f;
      _2960 = (_2956 * (_112 - (_2687 * 0.5f))) + -0.5f;
      _2963 = (int)(floor(_2959));
      _2964 = (int)(floor(_2960));
      _2965 = (float)((int)(_2963));
      _2966 = (float)((int)(_2964));
      _2967 = _2959 - _2965;
      _2968 = _2960 - _2966;
      _2969 = 1.0f - _2967;
      _2970 = 1.0f - _2968;
      _2971 = _2970 * _2969;
      _2972 = _2970 * _2967;
      _2973 = _2969 * _2968;
      _2974 = _2968 * _2967;
      [branch]
      if (_2701) {
        _2977 = _bufferSizeAndInvSize.w;
        _2980 = _bufferSizeAndInvSize.z;
        _2996 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2965 + 0.5f) * _2980), ((_2966 + 0.5f) * _2977)));
        _3003 = mad(_2996.w, 16777216, mad(_2996.z, 65536, mad(_2996.y, 256, _2996.x)));
        _3032 = saturate(((float)((bool)(and(((uint)(_3003 & 24) > (uint)23), ((_3003 & 127) != 24))))) * saturate((_2829 * _2140) * _2973));
        _3033 = saturate(((float)((bool)(and(((uint)(_3003 & 6144) > (uint)5888), ((_3003 & 32512) != 6144))))) * saturate((_2830 * _2141) * _2974));
        _3034 = saturate(((float)((bool)(and(((uint)(_3003 & 1572864) > (uint)1507328), ((_3003 & 8323072) != 1572864))))) * saturate((_2831 * _2142) * _2972));
        _3035 = saturate(((float)((bool)(and(((uint)(_3003 & 402653184) > (uint)385875968), ((_3003 & 2130706432) != 402653184))))) * saturate((_2832 * _2143) * _2971));
        _3059 = max(saturate(min(max(((_1709 / ((_643 * 0.005f) + 1.0f)) + (_2780 * 500.0f)), 0.03125f), 0.5f) + _2946), saturate(1.0f - dot(float4(_3032, _3033, _3034, _3035), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3060 = _2963;
        _3061 = _2964;
        _3062 = _3032;  // [sem: expr_sat]
        _3063 = _3033;  // [sem: expr_sat]
        _3064 = _3034;  // [sem: expr_sat]
        _3065 = _3035;  // [sem: expr_sat]
      } else {
        _3059 = (saturate((sqrt((_2687 * _2687) + (_2686 * _2686)) * 50.0f) + 0.125f) * 0.875f);
        _3060 = _2963;
        _3061 = _2964;
        _3062 = _2973;  // [sem: expr_sat]
        _3063 = _2974;  // [sem: expr_sat]
        _3064 = _2972;  // [sem: expr_sat]
        _3065 = _2971;  // [sem: expr_sat]
      }
    } else {
      _3059 = _2946;
      _3060 = _1819;
      _3061 = _1820;
      _3062 = saturate(_2829 * _2274);  // [sem: expr_sat]
      _3063 = saturate(_2830 * _2276);  // [sem: expr_sat]
      _3064 = saturate(_2831 * _2278);  // [sem: expr_sat]
      _3065 = saturate(_2832 * _2280);  // [sem: expr_sat]
    }
    _3066 = (uint)((uint)(_3061)) + (uint)(1);
    _3068 = __3__36__0__0__g_specularResultPrev.Load(int3(_3060, _3066, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3081 = ((float)((bool)(!(_2948 ^ ((half)(_3068.w) < 0.0h))))) * _3062;
    _3087 = (uint)((uint)(_3060)) + (uint)(1);
    _3088 = __3__36__0__0__g_specularResultPrev.Load(int3(_3087, _3066, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3101 = ((float)((bool)(!(_2948 ^ ((half)(_3088.w) < 0.0h))))) * _3063;
    _3111 = __3__36__0__0__g_specularResultPrev.Load(int3(_3087, _3061, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3124 = ((float)((bool)(!(_2948 ^ ((half)(_3111.w) < 0.0h))))) * _3064;
    _3134 = __3__36__0__0__g_specularResultPrev.Load(int3(_3060, _3061, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3147 = ((float)((bool)(!(_2948 ^ ((half)(_3134.w) < 0.0h))))) * _3065;
    _3165 = -0.0f - min(0.0f, (-0.0f - ((((_3081 * float(_3068.x)) + (_3101 * float(_3088.x))) + (_3124 * float(_3111.x))) + (_3147 * float(_3134.x)))));
    _3166 = -0.0f - min(0.0f, (-0.0f - ((((_3081 * float(_3068.y)) + (_3101 * float(_3088.y))) + (_3124 * float(_3111.y))) + (_3147 * float(_3134.y)))));
    _3167 = -0.0f - min(0.0f, (-0.0f - ((((_3081 * float(_3068.z)) + (_3101 * float(_3088.z))) + (_3124 * float(_3111.z))) + (_3147 * float(_3134.z)))));
    _3176 = max(_3059, select(_2906, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2559) - _2564) * 2.0f))) * 0.25f)));
    if (_2696 == 0.0f) {
      if (and((_2622 != 52), and((_2947 != 24), (_2698 != 66)))) {
        _3185 = dot(float3(_3165, _3166, _3167), float3(0.212671f, 0.71516f, 0.072169f));
        _3186 = dot(float3(_2704, _2705, _2706), float3(0.212671f, 0.71516f, 0.072169f));
        _3188 = 1.0f / max(1e-06f, _3186);
        _3195 = ((min(_3185, _2382.z) / max(1e-09f, _3185)) * _2387) + saturate(1.0f - _2387);
        _3227 = max(max(max(_3176, ((_2387 * 0.5f) * saturate((((_2626 * 1000.0f) * _2780) * ((float(1.0h / ((half)(8.0h - ((half)(_1704 * 7.0h))))) * _2382.z) - _3185)) / max(1e-06f, _2382.z)))), (saturate(((_3185 - _3186) * _2780) * _3188) * 0.875f)), (saturate((_3185 - (_3186 * 4.0f)) * _3188) * 0.25f));
        _3228 = (_3195 * _3165);
        _3229 = (_3195 * _3166);
        _3230 = (_3195 * _3167);
      } else {
        _3227 = _3176;
        _3228 = _3165;
        _3229 = _3166;
        _3230 = _3167;
      }
    } else {
      _3227 = _3176;
      _3228 = _3165;
      _3229 = _3166;
      _3230 = _3167;
    }
    _3233 = _temporalReprojectionParams.w;
    _3235 = _environmentLightingHistory[1].w;
    _3242 = dot(float4(_3081, _3101, _3124, _3147), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3246 = (1.0f / max(((_2776 * 0.000999f) + 1e-06f), _3242)) * (1.0f - saturate(max(min(0.875f, _3227), (_3235 + _3233))));
    _3247 = _3246 * _2453;
    _3254 = saturate(1.0f - (_3246 * _3242));  // [sem: expr_sat]
    _3262 = (_3254 * max(0.001f, _2564)) - (_3246 * min(0.0f, (-0.0f - ((((_3081 * abs(float(_3068.w))) + (_3101 * abs(float(_3088.w)))) + (_3124 * abs(float(_3111.w)))) + (_3147 * abs(float(_3134.w)))))));
    _3272 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3247 * _3228) + (_3254 * _2704)))));
    _3273 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3247 * _3229) + (_3254 * _2705)))));
    _3274 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3247 * _3230) + (_3254 * _2706)))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_3272)), (half)(half(_3273)), (half)(half(_3274)), (half)(half(select(_2948, (-0.0f - _3262), _3262))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_2902 * 0.984375f) + 0.015625f);
    _3286 = select(_2948, 0.0f, _3262);
    _3291 = float(half(lerp(_3286, 1.0f, _2626)));
    _3292 = (_2698 == 64);
    _3294 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_3292)) & _3294) == 0) {
      _3311 = saturate(exp2((_3291 * _3291) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3301 = _cavityParams.z;
      _3311 = select((_3301 > 0.0f), select(_188, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _3313 = _cavityParams.x;
    _3314 = (_3313 == 0.0f);
    _3315 = select(_3314, 1.0f, _3311);
    _3316 = float(_206);
    _3317 = float(_207);
    _3318 = float(_208);
    if (_3292) {
      _3324 = (_3315 * _2556);
      _3325 = (_3315 * _2557);
      _3326 = (_3315 * _2558);
    } else {
      _3324 = _2556;
      _3325 = _2557;
      _3326 = _2558;
    }
    _3328 = _2530 * 0.875f;
    _3329 = _2531 * 0.875f;
    _3330 = _2532 * 0.875f;
    bool __defer_3323_3444 = false;
    if (!(_2622 == 37)) {
      _3332 = (_2622 == 54);
      _3333 = select(_3332, _3328, _3324);
      _3334 = select(_3332, _3329, _3325);
      _3335 = select(_3332, _3330, _3326);
      if (or((_2622 == 52), (_2698 == 66))) {
        _3350 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1596, _1597, _1598), float3(_1079, _1080, _1081)))))), (1.0f - max(0.75f, (_3291 * 2.0f)))), 0.0f);
        _3356 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1722), (1.0f - _3291)), 0.0f);
        _3363 = ((_3356.x - _3350.x) * _1594) + _3350.x;
        _3364 = ((_3356.y - _3350.y) * _1594) + _3350.y;
        _3366 = (_3363 * 0.01f) + _3364;
        _3533 = _3363;
        _3534 = _3364;
        _3535 = _3366;
        _3536 = _3366;
        _3537 = _3366;
      } else {
        if ((uint)((int)((uint)((uint)(_2622)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3317) > 0.99f)) {
            _3374 = -0.0f - _3318;
            _3376 = rsqrt(dot(float3(_3374, 0.0f, _3316), float3(_3374, 0.0f, _3316)));  // [sem: invLength]
            _3380 = (_3376 * _3374);
            _3381 = (_3376 * _3316);
          } else {
            _3380 = 1.0f;
            _3381 = 0.0f;
          }
          _3383 = -0.0f - (_3317 * _3381);
          _3386 = (_3381 * _3316) - (_3380 * _3318);
          _3387 = _3380 * _3317;
          _3389 = rsqrt(dot(float3(_3383, _3386, _3387), float3(_3383, _3386, _3387)));  // [sem: invLength]
          _3394 = _viewPos.x;
          _3395 = _viewPos.y;
          _3396 = _viewPos.z;
          _3397 = _3394 + _1074;
          _3398 = _3395 + _1075;
          _3399 = _3396 + _1076;
          _3404 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3380, 0.0f, _3381), float3(_3397, _3398, _3399)), dot(float3((_3389 * _3383), (_3386 * _3389), (_3389 * _3387)), float3(_3397, _3398, _3399))), 0.0f);
          _3408 = _3404.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3409 = _3404.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3410 = _3404.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3412 = rsqrt(dot(float3(_3408, _3409, _3410), float3(_3408, _3409, _3410)));  // [sem: invLength]
          _3416 = (_3408 * _3412) + _733;
          _3417 = (_3409 * _3412) + _734;
          _3418 = (_3410 * _3412) + _735;
          _3420 = rsqrt(dot(float3(_3416, _3417, _3418), float3(_3416, _3417, _3418)));  // [sem: invLength]
          _3433 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1722), (1.0f - _3291)), 0.0f);
          _3440 = _3433.y + (exp2(log2(saturate(dot(float3(_1714, _1715, _1716), float3((_3416 * _3420), (_3417 * _3420), (_3418 * _3420))))) * 32.0f) * 2.5f);
          _3533 = _3433.x;
          _3534 = _3433.y;
          _3535 = (_3440 + (_3433.x * _3333));
          _3536 = (_3440 + (_3433.x * _3334));
          _3537 = (_3440 + (_3433.x * _3335));
        } else {
          _3445 = _3333;
          _3446 = _3334;
          _3447 = _3335;
          __defer_3323_3444 = true;
        }
      }
    } else {
      _3445 = _3328;
      _3446 = _3329;
      _3447 = _3330;
      __defer_3323_3444 = true;
    }
    if (__defer_3323_3444) {
      bool __defer_3444_3515 = false;
      if (_3292) {
        if (_2622 == 65) {
          _3516 = _3445;
          _3517 = _3446;
          _3518 = _3447;
          __defer_3444_3515 = true;
        } else {
          _3453 = min(0.99f, _1722);
          _3458 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3453, saturate(1.0f - (_3291 * 1.33f))), 0.0f);
          _3463 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3453, saturate(1.0f - (_3291 * 0.47998047f))), 0.0f);
          _3467 = (_3463.x + _3458.x) * 0.5f;
          _3469 = (_3463.y + _3458.y) * 0.5f;
          _3533 = _3467;
          _3534 = _3469;
          _3535 = ((_3467 * _3445) + _3469);
          _3536 = ((_3467 * _3446) + _3469);
          _3537 = ((_3467 * _3447) + _3469);
        }
      } else {
        if (or((_2622 == 33), (_2622 == 53))) {
          _3486 = max(dot(float3(_2530, _2531, _2532), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3490 = sqrt(_2530) - _3486;
          _3491 = sqrt(_2531) - _3486;
          _3492 = sqrt(_2532) - _3486;
          _3499 = saturate(1.0f - (pow(_1722, 4.0f)));  // [sem: expr_sat]
          _3516 = ((((_3490 * _2623) + _3486) + (_3499 * (_3490 * (_2625 - _2623)))) * _2624);
          _3517 = ((((_3491 * _2623) + _3486) + ((_3491 * (_2625 - _2623)) * _3499)) * _2624);
          _3518 = ((((_3492 * _2623) + _3486) + ((_3492 * (_2625 - _2623)) * _3499)) * _2624);
        } else {
          _3516 = _3445;
          _3517 = _3446;
          _3518 = _3447;
        }
        __defer_3444_3515 = true;
      }
      if (__defer_3444_3515) {
        _3523 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1722), (1.0f - _3291)), 0.0f);
        _3533 = _3523.x;
        _3534 = _3523.y;
        _3535 = ((_3523.x * _3516) + _3523.y);
        _3536 = ((_3523.x * _3517) + _3523.y);
        _3537 = ((_3523.x * _3518) + _3523.y);
      }
    }
    _3540 = select(or(_3292, _2948), 1.0f, _3315) * _2452;
    _3547 = _2520 * _2452;
    _3548 = _2521 * _2452;
    _3549 = _2522 * _2452;
    bool __defer_3532_3807 = false;
    if (or(_1942, _1674)) {
      _3808 = _1703;
      _3809 = _1704;
      _3810 = _1705;
      _3811 = _1706;
      _3812 = _1707;
      _3813 = _3286;
      __defer_3532_3807 = true;
    } else {
      if (!or((_1599 == 6), or((_1710 == 106), or(((uint)((int)(_1599) + (int)(-27)) < (uint)2), or((_1599 == 105), (_1599 == 26)))))) {
        if (!(_1599 == 7)) {
          _3570 = exp2(log2(_3286) * (saturate(_123 * 0.03125f) + 1.0f));
          _3572 = _viewPos.x;
          _3573 = _viewPos.y;
          _3574 = _viewPos.z;
          _3580 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_3564;
          if (or((_1599 == 15), or((_1710 == 12), ((_1599 & -4) == 16)))) {
            _3599 = false;
            _3600 = true;
            __branch_chain_3564 = true;
          } else {
            if (!((uint)_1599 > (uint)10)) {
              _3599 = true;
              _3600 = false;
              __branch_chain_3564 = true;
            } else {
              if ((uint)_1599 < (uint)20) {
                _3599 = false;
                _3600 = false;
                __branch_chain_3564 = true;
              } else {
                if (!(_1599 == 97)) {
                  _3599 = (_1599 != 107);
                  _3600 = false;
                  __branch_chain_3564 = true;
                } else {
                  _3797 = _2540;
                  _3798 = _2626;
                  _3799 = _2530;
                  _3800 = _2531;
                  _3801 = _2532;
                  __branch_chain_3564 = false;
                }
              }
            }
          }
          if (__branch_chain_3564) {
            if (_3580.w < 1.0f) {
              _3604 = _weatherCheckFlag;
              if ((_3604 & 5) == 5) {
                if (_3580.y < 1.0f) {
                  _3610 = (_1599 == 36);
                  if (!_3610) {
                    _3613 = _climateTextureSize.x;
                    _3614 = _climateTextureSize.y;
                    _3620 = _climateTextureOnePixelMeter.x;
                    _3621 = _climateTextureOnePixelMeter.y;
                    _3632 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3613) >> 1))) + ((_3572 + _1074) / _3620)) / ((float)((int)(_3613)))), (1.0f - ((((float)((int)((int)(_3614) >> 1))) + ((_3574 + _1076) / _3621)) / ((float)((int)(_3614)))))), 0.0f);
                    _3638 = _3632.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3639 = _3632.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3640 = _3632.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3641 = _3632.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3638 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3639 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3640 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3641 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3643 = _paramGlobalSand.x;
                  _3645 = _paramGlobalSand.y;
                  _3648 = 1.0f - saturate(((_3573 + _1075) - _3643) / _3645);
                  if (!(_3648 <= 0.0f)) {
                    _3651 = saturate(_3570);  // [sem: _3570_sat]
                    _3664 = ((_3639 * 0.33951f) + (_3638 * 0.61312f)) + (_3640 * 0.04737f);
                    _3665 = ((_3639 * 0.91636f) + (_3638 * 0.0702f)) + (_3640 * 0.01345f);
                    _3666 = ((_3639 * 0.10958f) + (_3638 * 0.02062f)) + (_3640 * 0.8698f);
                    _3671 = select(_3600, 1.0f, ((float)((bool)(saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3673 = _enableSandAO;
                    bool __defer_3650_3706 = false;
                    if (_3673 == 1) {
                      _3676 = 1.0f - _3580.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3610) {
                        _3707 = ((((_3676 * 10.0f) * _3641) * _3648) * _3651);
                        __defer_3650_3706 = true;
                      } else {
                        _3687 = saturate(_3641 + -0.5f);  // [sem: expr_sat]
                        _3710 = _3664;
                        _3711 = _3665;
                        _3712 = _3666;
                        _3713 = ((((_3687 * 2.0f) * max((_3671 * _3580.x), min((_3651 * ((_3580.x * 7.0f) + 3.0f)), (_3687 * 40.0f)))) + (((_3676 * 10.0f) * _3651) * saturate((0.5f - _3641) * 2.0f))) * _3648);
                      }
                    } else {
                      _3705 = ((_3648 * _3641) * _3580.x) * _3671;
                      if (_3610) {
                        _3707 = _3705;
                        __defer_3650_3706 = true;
                      } else {
                        _3710 = _3664;
                        _3711 = _3665;
                        _3712 = _3666;
                        _3713 = _3705;  // [sem: _3707_sat]
                      }
                    }
                    if (__defer_3650_3706) {
                      _3710 = _3664;
                      _3711 = _3665;
                      _3712 = _3666;
                      _3713 = saturate(_3707);  // [sem: _3707_sat]
                    }
                  } else {
                    _3710 = 0.0f;
                    _3711 = 0.0f;
                    _3712 = 0.0f;
                    _3713 = 0.0f;  // [sem: _3707_sat]
                  }
                  _3717 = ((1.0f - _3580.w) * (1.0f - _3580.y)) * _3713;
                  _3718 = (_3717 > 0.0001f);
                  if (_3718) {
                    if (_3600) {
                      _3721 = saturate(_3717);  // [sem: _3717_sat]
                      _3748 = (((sqrt(_3710 * _2530) - _2530) * _3721) + _2530);
                      _3749 = (((sqrt(_3711 * _2531) - _2531) * _3721) + _2531);
                      _3750 = (((sqrt(_3712 * _2532) - _2532) * _3721) + _2532);
                    } else {
                      _3748 = ((_3717 * (_3710 - _2530)) + _2530);
                      _3749 = ((_3717 * (_3711 - _2531)) + _2531);
                      _3750 = ((_3717 * (_3712 - _2532)) + _2532);
                    }
                  } else {
                    _3748 = _2530;
                    _3749 = _2531;
                    _3750 = _2532;
                  }
                  if (and(_3610, _3718)) {
                    if (_3600) {
                      _3765 = (((sqrt(_2626 * 0.25f) - _2626) * saturate(_3717)) + _2626);
                      _3766 = _3748;
                      _3767 = _3749;
                      _3768 = _3750;
                    } else {
                      _3765 = ((_3717 * (0.25f - _2626)) + _2626);
                      _3766 = _3748;
                      _3767 = _3749;
                      _3768 = _3750;
                    }
                  } else {
                    _3765 = _2626;
                    _3766 = _3748;
                    _3767 = _3749;
                    _3768 = _3750;
                  }
                } else {
                  _3765 = _2626;
                  _3766 = _2530;
                  _3767 = _2531;
                  _3768 = _2532;
                }
                _3769 = saturate(_3766);  // [sem: _3766_sat]
                _3770 = saturate(_3767);  // [sem: _3767_sat]
                _3771 = saturate(_3768);  // [sem: _3768_sat]
                _3776 = (_3765 * (1.0f - _3570)) + _3570;
                _3779 = ((_3765 - _3776) * _3580.y) + _3776;
                _3786 = (((_3570 * _3570) * _3580.z) * ((float)((bool)(_3599)))) * saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f)));
                _3787 = _3786 * -0.5f;
                _3797 = (_2540 - (_3570 * _2540));
                _3798 = (_3779 - (_3786 * _3779));
                _3799 = ((_3787 * _3769) + _3769);
                _3800 = ((_3787 * _3770) + _3770);
                _3801 = ((_3787 * _3771) + _3771);
              } else {
                _3797 = _2540;
                _3798 = _2626;
                _3799 = _2530;
                _3800 = _2531;
                _3801 = _2532;
              }
            } else {
              _3797 = _2540;
              _3798 = _2626;
              _3799 = _2530;
              _3800 = _2531;
              _3801 = _2532;
            }
          }
          _3808 = (half)(half(_3797));
          _3809 = (half)(half(_3798));
          _3810 = (half)(half(_3799));
          _3811 = (half)(half(_3800));
          _3812 = (half)(half(_3801));
          _3813 = _3570;
        } else {
          _3808 = _1703;
          _3809 = _1704;
          _3810 = _1705;
          _3811 = _1706;
          _3812 = _1707;
          _3813 = _3286;
        }
        __defer_3532_3807 = true;
      } else {
        _3819 = _3286;
        _3820 = _1705;
        _3821 = _1706;
        _3822 = _1707;
        _3823 = _1704;
        _3824 = _1703;
        _3825 = _3547;
        _3826 = _3548;
        _3827 = _3549;
        _3828 = 0.0f;
        _3829 = 0.0f;
        _3830 = 0.0f;
      }
    }
    if (__defer_3532_3807) {
      if (_1713) {
        _3819 = _3813;
        _3820 = _3810;
        _3821 = _3811;
        _3822 = _3812;
        _3823 = _3809;
        _3824 = _3808;
        _3825 = 0.0f;
        _3826 = 0.0f;
        _3827 = 0.0f;
        _3828 = (_3547 * _1600);
        _3829 = (_3548 * _1601);
        _3830 = (_3549 * _1602);
      } else {
        _3819 = _3813;
        _3820 = _3810;
        _3821 = _3811;
        _3822 = _3812;
        _3823 = _3809;
        _3824 = _3808;
        _3825 = _3547;
        _3826 = _3548;
        _3827 = _3549;
        _3828 = 0.0f;
        _3829 = 0.0f;
        _3830 = 0.0f;
      }
    }
    _3832 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3837 = float(_3832.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3838 = float(_3832.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3839 = float(_3832.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1674) {
      _3843 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3859 = min(1.0f, ((((float)((uint)((uint)(_3843.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3860 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3843.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3861 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3843.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3863 = rsqrt(dot(float3(_3859, _3860, _3861), float3(_3859, _3860, _3861)));  // [sem: invLength]
      _3871 = (half)(half(_3863 * _3859));
      _3872 = (half)(half(_3863 * _3860));
      _3873 = (half)(half(_3863 * _3861));
    } else {
      _3871 = _523;
      _3872 = _524;
      _3873 = _525;
    }
    _3875 = _sunDirection.y;
    _3876 = (_3875 > 0.0f);
    bool __branch_chain_3870;
    if (_3876) {
      __branch_chain_3870 = true;
    } else {
      _3879 = _moonDirection.y;
      if (_3875 > _3879) {
        __branch_chain_3870 = true;
      } else {
        __branch_chain_3870 = false;
      }
    }
    if (__branch_chain_3870) {
      _3882 = _sunDirection.x;
      _3883 = _sunDirection.z;
      _3888 = _3882;
      _3889 = _3875;
      _3890 = _3883;
    } else {
      _3885 = _moonDirection.x;
      _3886 = _moonDirection.z;
      _3888 = _3885;
      _3889 = _3879;
      _3890 = _3886;
    }
    bool __defer_3887_3895 = false;
    if (_3876) {
      __defer_3887_3895 = true;
    } else {
      _3893 = _moonDirection.y;
      if (_3875 > _3893) {
        __defer_3887_3895 = true;
      } else {
        _3931 = _precomputedAmbient7.w;
        _3933 = _underwaterLightExtinction;
        if (!(_3933 == 0.0f)) {
          _3937 = _atmosphereSeaBaseline;
          _3939 = _viewPos.y;
          _3940 = _underwaterExtinctionStartDepth;
          _3943 = _underwaterExtinctionEndDepth;
          _3948 = saturate(((_3937 - _3940) - _3939) / (_3943 - _3940));  // [sem: expr_sat]
        } else {
          _3948 = 0.0f;  // [sem: expr_sat]
        }
        _3950 = _underwatertExtinctionScale.x;
        _3955 = _exposure0.x;
        _3957 = _inverseExposureBoostMax;
        _3963 = _moonDirection.x;
        _3964 = _moonDirection.z;
        _3965 = _sunDirection.x;
        _3966 = _sunDirection.z;
        _3972 = ((exp2(((-0.0f - ((_3933 * _3948) * _3950)) / min(_3957, max(1.0f, _3955))) * 1.442695f) * _3931) * (0.5f - (dot(float3(_3965, _3875, _3966), float3(_3963, _3893, _3964)) * 0.5f)));
      }
    }
    if (__defer_3887_3895) {
      _3897 = _precomputedAmbient7.y;
      _3899 = _underwaterLightExtinction;
      if (!(_3899 == 0.0f)) {
        _3903 = _atmosphereSeaBaseline;
        _3905 = _viewPos.y;
        _3906 = _underwaterExtinctionStartDepth;
        _3909 = _underwaterExtinctionEndDepth;
        _3914 = saturate(((_3903 - _3906) - _3905) / (_3909 - _3906));  // [sem: expr_sat]
      } else {
        _3914 = 0.0f;  // [sem: expr_sat]
      }
      _3916 = _underwatertExtinctionScale.x;
      _3921 = _exposure0.x;
      _3923 = _inverseExposureBoostMax;
      _3972 = (exp2(((-0.0f - ((_3899 * _3914) * _3916)) / min(_3923, max(1.0f, _3921))) * 1.442695f) * _3897);
    }
    _3974 = _earthRadius;
    _3976 = _viewPos.x;
    _3977 = _viewPos.y;
    _3978 = _viewPos.z;
    _3979 = _3976 + _1074;
    _3980 = _3977 + _1075;
    _3981 = _3980 + _3974;
    _3982 = _3978 + _1076;
    _3988 = sqrt(((_3979 * _3979) + (_3981 * _3981)) + (_3982 * _3982));
    _3993 = dot(float3((_3979 / _3988), (_3981 / _3988), (_3982 / _3988)), float3(_3888, _3889, _3890));
    _3995 = _atmosphereThickness;
    _3999 = min(max(((_3988 - _3974) / _3995), 16.0f), (_3995 + -16.0f));
    _4007 = max(_3999, 0.0f);
    _4014 = (-0.0f - sqrt((_4007 + (_3974 * 2.0f)) * _4007)) / (_4007 + _3974);
    if (_3993 > _4014) {
      _4037 = ((exp2(log2(saturate((_3993 - _4014) / (1.0f - _4014))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4037 = ((exp2(log2(saturate((_4014 - _3993) / (_4014 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4042 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3999 + -16.0f) / (_3995 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4037), 0.0f);
    _4046 = _rayleighScatteringColor;
    _4059 = _mieAerosolDensity;
    _4060 = _mieAerosolAbsorption;
    _4064 = ((_4042.y * 2e-05f) * _4059) * (_4060 + 1.0f);
    _4066 = _ozoneRatio;
    _4082 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4046)) >> 16) & 255)))) * 1.9607843e-07f) + (_4066 * 2.0556001e-06f)) * _4042.x) + _4064) * -1.442695f);
    _4083 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4046)) >> 8) & 255)))) * 1.9607843e-07f) + (_4066 * 4.9788005e-06f)) * _4042.x) + _4064) * -1.442695f);
    _4084 = exp2(((((_4066 * 2.1360002e-07f) + (((float)((uint)((uint)(_4046 & 255)))) * 1.9607843e-07f)) * _4042.x) + _4064) * -1.442695f);
    _4100 = sqrt(_2631);
    _4102 = _cloudAltitude;
    _4108 = (_4102 - (max(((_4100 * _4100) + -400000.0f), 0.0f) * 1e-06f)) - _3977;
    _4116 = _cloudThickness;
    _4120 = (_4116 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3889 > 0.0f))) - (int)((int)(uint)((int)(_3889 < 0.0f)))))) * 0.5f))) + _4108;
    if (_1075 < _4108) {
      _4123 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3888, _3889, _3890));
      _4129 = select((abs(_4123) < 1e-08f), 1e+08f, ((_4120 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1074, _1075, _1076))) / _4123));
      _4135 = ((_4129 * _3888) + _1074);
      _4136 = _4120;
      _4137 = ((_4129 * _3890) + _1076);
    } else {
      _4135 = _1074;
      _4136 = _1075;
      _4137 = _1076;
    }
    _4148 = _cloudScatteringCoefficient;
    _4149 = _distanceScale;
    _4157 = saturate(abs(_3889) * 4.0f);  // [sem: expr_sat]
    _4159 = (_4157 * _4157) * exp2(((_4149 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4135 * 5e-05f) + 0.5f), ((_4136 - _4108) / _4116), ((_4137 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4148 / _4149));
    _4166 = ((1.0f - _4159) * saturate(((_1075 - _4116) - _4108) * 0.1f)) + _4159;
    _4167 = _4166 * (((_4083 * 0.33951f) + (_4082 * 0.61312f)) + (_4084 * 0.04737f));
    _4168 = _4166 * (((_4083 * 0.91636f) + (_4082 * 0.0702f)) + (_4084 * 0.01345f));
    _4169 = _4166 * (((_4083 * 0.10958f) + (_4082 * 0.02062f)) + (_4084 * 0.8698f));
    _4186 = _lightingParams.x;
    _4188 = _renderParams2.w;
    _4189 = float(_3820);
    _4190 = float(_3821);
    _4191 = float(_3822);
    if (!_2570) {
      _4197 = and(_187, ((uint)((int)(_1599) + (int)(-105)) < (uint)2));
    } else {
      _4197 = true;
    }
    _4199 = float(max(0.010002136h, _3823));
    _4200 = float(_3824);
    _4203 = (_1599 == 107);
    _4206 = or(_1668, or(((uint)((int)(_1599) + (int)(-11)) < (uint)9), or(_4203, _4197)));
    if (or((_1710 == 26), or((_1599 == 105), (_1599 == 28)))) {
      _4217 = true;
      _4219 = _4217;
      _4220 = _4203;
    } else {
      _4214 = (_1599 == 106);
      if (!(_1599 == 19)) {
        _4217 = _4214;
        _4219 = _4217;
        _4220 = _4203;
      } else {
        _4219 = _4214;
        _4220 = true;
      }
    }
    _4227 = float(_3871);
    _4228 = float(_3872);
    _4229 = float(_3873);
    _4231 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1599 == 97) {
      _4243 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4231.x)) >> 2)))) * 0.015873017f);
      _4244 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4231.x) & 2)))) >> 1) + (int)(97));
      _4245 = 0.0f;
      _4246 = 0.0f;
      _4247 = 0.0f;
      _4248 = 0.0f;
    } else {
      _4243 = select(_4206, _4200, 0.0f);
      _4244 = _1599;
      _4245 = _1149;
      _4246 = _1150;
      _4247 = _1151;
      _4248 = _1152;
    }
    _4251 = (_4244 == 40);
    _4255 = float(saturate(_207));
    _4256 = _4255 * _4255;
    _4257 = _4256 * _4256;
    _4258 = _4257 * _4257;
    _4260 = _bufferSizeAndInvSize.z;
    _4261 = _bufferSizeAndInvSize.w;
    _4269 = ((_4258 * _4258) * select(or(or(_2373, or(_4219, _4220)), _4251), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4260 * _106), (_4261 * _107)), 0.0f))).y);
    _4274 = _4227 - (_4269 * _4227);
    _4275 = (_4269 * (1.0f - _4228)) + _4228;
    _4276 = _4229 - (_4269 * _4229);
    _4278 = rsqrt(dot(float3(_4274, _4275, _4276), float3(_4274, _4275, _4276)));  // [sem: invLength]
    _4279 = _4274 * _4278;
    _4280 = _4275 * _4278;
    _4281 = _4276 * _4278;
    _4282 = (_4244 == 37);
    if (!_4282) {
      _4286 = select(or(_4206, (_4244 == 54)), 0.0f, _4200);
      if ((_4244 & -5) == 51) {
        _4295 = _4286;
        _4296 = saturate(((_4190 + _4189) + _4191) * 1.2f);  // [sem: expr_sat]
      } else {
        _4295 = _4286;
        _4296 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4295 = 0.0f;
      _4296 = 1.0f;  // [sem: expr_sat]
    }
    _4302 = (0.7f / min(max(max(max(_4189, _4190), _4191), 0.01f), 0.7f)) * _4296;
    _4312 = (((_4302 * _4189) + -0.04f) * _4295) + 0.04f;
    _4313 = (((_4302 * _4190) + -0.04f) * _4295) + 0.04f;
    _4314 = (((_4302 * _4191) + -0.04f) * _4295) + 0.04f;
    _4315 = float(_3823);
    _4316 = _4244 & -2;
    _4317 = (_4316 == 64);
    _4320 = ((((int)(uint)(_4317)) & _3294) == 0);
    if (_4320) {
      _4333 = saturate(exp2((_4315 * _4315) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4323 = _cavityParams.z;
      _4333 = select((_4323 > 0.0f), select(_188, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _4334 = select(_3314, 1.0f, _4333);
    if (_4317) {
      _4340 = (_4334 * _4312);
      _4341 = (_4334 * _4313);
      _4342 = (_4334 * _4314);
    } else {
      _4340 = _4312;
      _4341 = _4313;
      _4342 = _4314;
    }
    _4343 = _4199 * _4199;
    _4344 = _4343 * _4343;
    _4346 = ((uint)((int)(_4244) + (int)(-97)) < (uint)2);
    _4348 = select(_4346, 0.5f, (_4199 * 0.60009766f));
    _4349 = _4348 * _4348;
    _4350 = _4349 * _4349;
    _4351 = (_4244 == 108);
    _4354 = (_4244 == 98);
    bool __defer_4339_4367 = false;
    if (!or(_4354, or(_4351, (_4316 == 96)))) {
      if ((uint)((int)(_4244) + (int)(-105)) < (uint)2) {
        _4368 = _187;
        __defer_4339_4367 = true;
      } else {
        if ((uint)_4244 > (uint)11) {
          if (!or(((uint)_4244 < (uint)21), (_4244 == 107))) {
            _4368 = false;
            __defer_4339_4367 = true;
          } else {
            _4371 = false;
            _4372 = true;
          }
        } else {
          if (!(_4244 == 6)) {
            _4368 = false;
            __defer_4339_4367 = true;
          } else {
            _4371 = false;
            _4372 = true;
          }
        }
      }
    } else {
      _4368 = true;
      __defer_4339_4367 = true;
    }
    if (__defer_4339_4367) {
      _4371 = _4368;
      _4372 = (_4244 == 7);
    }
    _4377 = exp2(log2(float(_3832.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4370;
    if (_3876) {
      __branch_chain_4370 = true;
    } else {
      _4380 = _moonDirection.y;
      if (_3875 > _4380) {
        __branch_chain_4370 = true;
      } else {
        __branch_chain_4370 = false;
      }
    }
    if (__branch_chain_4370) {
      _4383 = _sunDirection.x;
      _4384 = _sunDirection.z;
      _4389 = _4383;
      _4390 = _3875;
      _4391 = _4384;
    } else {
      _4386 = _moonDirection.x;
      _4387 = _moonDirection.z;
      _4389 = _4386;
      _4390 = _4380;
      _4391 = _4387;
    }
    _4392 = _4186 * _3972;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4167/_4168/_4169 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4393 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4167 * _4392) : ((((_4167 * 0.61312f) + (_4168 * 0.33951f)) + (_4169 * 0.04737f)) * _4392);
    _4394 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4168 * _4392) : ((((_4167 * 0.0702f) + (_4168 * 0.91636f)) + (_4169 * 0.01345f)) * _4392);
    _4395 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4169 * _4392) : ((((_4167 * 0.02062f) + (_4168 * 0.10958f)) + (_4169 * 0.8698f)) * _4392);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4396 = _4389 - _1079;
    _4397 = _4390 - _1080;
    _4398 = _4391 - _1081;
    _4400 = rsqrt(dot(float3(_4396, _4397, _4398), float3(_4396, _4397, _4398)));  // [sem: invLength]
    _4401 = _4400 * _4396;
    _4402 = _4400 * _4397;
    _4403 = _4400 * _4398;
    _4404 = dot(float3(float(select(_1668, _206, _3871)), float(select(_1668, _207, _3872)), float(select(_1668, _208, _3873))), float3(_4389, _4390, _4391));
    _4405 = dot(float3(_4279, _4280, _4281), float3(_4389, _4390, _4391));
    _4407 = saturate(dot(float3(_4279, _4280, _4281), float3(_1714, _1715, _1716)));  // [sem: expr_sat]
    _4409 = saturate(dot(float3(_4279, _4280, _4281), float3(_4401, _4402, _4403)));  // [sem: expr_sat]
    _4410 = dot(float3(_1714, _1715, _1716), float3(_4401, _4402, _4403));
    _4412 = saturate(dot(float3(_4389, _4390, _4391), float3(_4401, _4402, _4403)));  // [sem: expr_sat]
    _4413 = (_4316 == 66);
    _4414 = (_4244 == 52);
    _4415 = or(_4414, _4413);
    bool __defer_4388_4739 = false;
    if (_4415) {
      _4417 = max(0.05f, _4199);
      _4419 = _bevelParams.y;
      if (_4414) {
        _4423 = _globalLightParams.z;
        _4427 = _globalLightParams.w;
        _4432 = (((asfloat(_4423) * _4199) + _4419) + (asfloat(_4427) * float(_278)));
      } else {
        _4432 = _4419;
      }
      _4446 = _2634 + 1.0f;
      _4450 = (_1594 * 7.0f) + 1.0f;
      _4455 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1074, _1075, _1076), float3(((_1598 * _3317) - (_1597 * _3318)), ((_1596 * _3318) - (_1598 * _3316)), ((_1597 * _3316) - (_1596 * _3317)))) * 2.0f) / _4446) * _4450), (((dot(float3(_1074, _1075, _1076), float3(_1596, _1597, _1598)) * 0.5f) / _4446) * _4450)), 0.0f);
      _4462 = saturate((_4199 * 2.0f) + (_1594 * 0.5f));  // [sem: expr_sat]
      _4463 = _4455.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4464 = _4455.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4465 = _4455.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4476 = dot(float3(_1596, _1597, _1598), float3(_4389, _4390, _4391));
      _4477 = dot(float3(_1596, _1597, _1598), float3(_1714, _1715, _1716));
      _4483 = cos(abs(asin(_4477) - asin(_4476)) * 0.5f);
      _4487 = _4389 - (_4476 * _1596);
      _4488 = _4390 - (_4476 * _1597);
      _4489 = _4391 - (_4476 * _1598);
      _4493 = _1714 - (_4477 * _1596);
      _4494 = _1715 - (_4477 * _1597);
      _4495 = _1716 - (_4477 * _1598);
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
      _4529 = log2(_4189);
      _4530 = log2(_4190);
      _4531 = log2(_4191);
      _4535 = _4477 + _4476;
      _4536 = _4535 - (_4511 * _4432);
      _4537 = _4506 * 1.4142135f;
      _4538 = saturate(asfloat(_4517) * _4515) * _4537;
      _4540 = (_4536 * _4536) * -0.5f;
      _4546 = exp2((_4540 / (_4538 * _4538)) * 1.442695f) / (_4538 * 2.5066283f);
      _4552 = 1.0f - sqrt(saturate((dot(float3(_1714, _1715, _1716), float3(_4389, _4390, _4391)) * 0.5f) + 0.5f));
      _4553 = _4552 * _4552;
      _4559 = (_4506 * 0.25f) * (((_4553 * _4553) * (_4552 * 0.9534794f)) + 0.046520565f);
      if (_4244 == 66) {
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
      _4692 = max(0.001f, dot(float3(_4189, _4190, _4191), float3(0.3f, 0.59f, 0.11f)));
      _4711 = ((((1.0f - abs(_4405)) - _4687) * 0.33f) + _4687) * 0.07957747f;
      _4713 = (exp2(log2(_4189 / _4692) * (1.0f - _3837)) * _4711) * sqrt(_4189);
      _4715 = (exp2(log2(_4190 / _4692) * (1.0f - _3838)) * _4711) * sqrt(_4190);
      _4717 = (exp2(log2(_4191 / _4692) * (1.0f - _3839)) * _4711) * sqrt(_4191);
      _4724 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4659 * exp2(log2(exp2(_4529)) * _4643)) + (_4621 * exp2(_4609 * _4529))) * _4676)))));
      _4725 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4659 * exp2(log2(exp2(_4530)) * _4643)) + (_4621 * exp2(_4609 * _4530))) * _4676)))));
      _4726 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4659 * exp2(log2(exp2(_4531)) * _4643)) + (_4621 * exp2(_4609 * _4531))) * _4676)))));
      _4736 = -0.0f - min(0.0f, ((_3837 * 0.31830987f) * min(0.0f, (-0.0f - ((_4574 * (lerp(_4463, 1.0f, _4462))) * _4666)))));
      _4737 = -0.0f - min(0.0f, ((_3838 * 0.31830987f) * min(0.0f, (-0.0f - ((_4574 * (lerp(_4464, 1.0f, _4462))) * _4666)))));
      _4738 = -0.0f - min(0.0f, ((_3839 * 0.31830987f) * min(0.0f, (-0.0f - ((_4574 * (lerp(_4465, 1.0f, _4462))) * _4666)))));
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
        __defer_4388_4739 = true;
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
      __defer_4388_4739 = true;
    }
    if (__defer_4388_4739) {
      if (!_4414) {
        _4750 = (_4244 == 33);
        _4751 = (_4244 == 53);
        _4752 = or(_4750, _4751);
        bool __defer_4749_4919 = false;
        if (_4752) {
          _4759 = _effectiveMetallicForVelvet;
          _4767 = (saturate(_4404) * 0.31830987f) * (((saturate(1.0f - _4759) + -1.0f) * _4248) + 1.0f);
          _4773 = max(dot(float3(_4189, _4190, _4191), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4774 = sqrt(_4189);
          _4775 = sqrt(_4190);
          _4776 = sqrt(_4191);
          _4777 = _4774 - _4773;
          _4778 = _4775 - _4773;
          _4779 = _4776 - _4773;
          _4786 = saturate(1.0f - (pow(_4407, 4.0f)));  // [sem: expr_sat]
          _4799 = (((_4778 * _4245) + _4773) + ((_4778 * (_4248 - _4245)) * _4786)) * _4246;
          _4802 = saturate(1.0f - saturate(_4410));  // [sem: expr_sat]
          _4803 = _4802 * _4802;
          _4805 = (_4803 * _4803) * _4802;
          _4808 = _4805 * saturate(_4799 * 50.0f);
          _4809 = 1.0f - _4805;
          _4810 = _4809 * _4246;
          _4814 = (_4810 * (((_4777 * _4245) + _4773) + (_4786 * (_4777 * (_4248 - _4245))))) + _4808;
          _4815 = (_4809 * _4799) + _4808;
          _4816 = (_4810 * (((_4779 * _4245) + _4773) + ((_4779 * (_4248 - _4245)) * _4786))) + _4808;
          _4817 = min(_4409, 0.9999f);
          _4818 = _4817 * _4817;
          _4819 = 1.0f - _4818;
          _4831 = (((exp2(((-0.0f - _4818) / (_4819 * _4344)) * 1.442695f) * 4.0f) / (_4819 * _4819)) + 1.0f) / ((_4344 * 12.566371f) + 3.1415927f);
          _4835 = ((_4407 + _4405) - (_4407 * _4405)) * 4.0f;
          _4839 = (_4814 * _4831) / _4835;
          _4840 = (_4815 * _4831) / _4835;
          _4841 = (_4816 * _4831) / _4835;
          _4842 = 1.0f - _4343;
          _4854 = (((_4409 * _4344) - _4409) * _4409) + 1.0f;
          _4858 = (_4344 / ((_4854 * _4854) * 3.1415927f)) * (0.5f / ((((_4407 * _4842) + _4343) * _4404) + (_4407 * ((_4404 * _4842) + _4343))));
          _4874 = saturate(_4405);  // [sem: _4405_sat]
          _4879 = (_4247 * 1.5f) + 2.5f;
          _4880 = _4879 * _4879;
          _4890 = (max(0.0f, (0.3f - _4404)) * 0.25f) * ((exp2(_4880 * -0.48089835f) * 3.0f) + exp2(_4880 * -1.442695f));
          _4915 = (((1.0f - _4248) * 0.4774648f) * saturate(_4247)) * saturate((pow(_4409, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4404))) * 3.0f));
          _4920 = (_4915 * _4774);
          _4921 = (_4915 * _4775);
          _4922 = (_4915 * _4776);
          _4923 = ((((max((_4858 * _4814), 0.0f) - _4839) * _4245) + _4839) * _4874);
          _4924 = ((((max((_4858 * _4815), 0.0f) - _4840) * _4245) + _4840) * _4874);
          _4925 = ((((max((_4858 * _4816), 0.0f) - _4841) * _4245) + _4841) * _4874);
          _4926 = (((_4774 * _3837) * _4890) + _4767);
          _4927 = (((_4775 * _3838) * _4890) + _4767);
          _4928 = (((_4776 * _3839) * _4890) + _4767);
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
              _4932 = 1.0f - _4344;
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
              _4981 = _4978 * saturate(_4341 * 50.0f);
              _4982 = 1.0f - _4978;
              _4986 = (_4982 * _4340) + _4981;
              _4987 = (_4982 * _4341) + _4981;
              _4988 = (_4982 * _4342) + _4981;
              if (!(_4244 == 29)) {
                _4990 = saturate(_4405);  // [sem: _4405_sat]
                _4991 = 1.0f - _4343;
                _5003 = (((_4409 * _4344) - _4409) * _4409) + 1.0f;
                _5007 = (_4344 / ((_5003 * _5003) * 3.1415927f)) * (0.5f / ((((_4407 * _4991) + _4343) * _4405) + (_4407 * ((_4405 * _4991) + _4343))));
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
              if (_4317) {
                if (_4244 == 65) {
                  _5064 = _5018;
                  _5065 = _5019;
                  _5066 = _5020;
                  __defer_5017_5063 = true;
                } else {
                  _5028 = 1.0f - _4349;
                  _5040 = (((_4409 * _4350) - _4409) * _4409) + 1.0f;
                  _5044 = (_4350 / ((_5040 * _5040) * 3.1415927f)) * (0.5f / ((((_4407 * _5028) + _4349) * _4405) + (_4407 * ((_4405 * _5028) + _4349))));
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
                if (_4244 == 65) {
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
                _5165 = ((((_5078 * _4189) - _4972) * _4243) + _4972);
                _5166 = ((((_5078 * _4190) - _4972) * _4243) + _4972);
                _5167 = ((((_5078 * _4191) - _4972) * _4243) + _4972);
                _5168 = _4410;
                _5169 = _4409;
                _5170 = _5064;
                _5171 = _5065;
                _5172 = _5066;
              }
            }
            if (__defer_4929_5091) {
              if (or(_4282, (_4244 == 54))) {
                _5102 = dot(float3(_1714, _1715, _1716), float3(_4279, _4280, _4281)) * 2.0f;
                _5106 = _1714 - (_5102 * _4279);
                _5107 = _1715 - (_5102 * _4280);
                _5108 = _1716 - (_5102 * _4281);
                _5109 = _4389 - _5106;
                _5110 = _4390 - _5107;
                _5111 = _4391 - _5108;
                _5113 = rsqrt(dot(float3(_5109, _5110, _5111), float3(_5109, _5110, _5111)));  // [sem: invLength]
                _5114 = _5109 * _5113;
                _5115 = _5110 * _5113;
                _5116 = _5111 * _5113;
                _5117 = -0.0f - _5106;
                _5118 = -0.0f - _5107;
                _5119 = -0.0f - _5108;
                _5121 = saturate(dot(float3(_4279, _4280, _4281), float3(_5117, _5118, _5119)));  // [sem: expr_sat]
                _5123 = saturate(dot(float3(_4279, _4280, _4281), float3(_5114, _5115, _5116)));  // [sem: expr_sat]
                _5125 = saturate(_4405);  // [sem: _4405_sat]
                _5136 = 1.0f - ((_5123 * _5123) * 0.9f);
                _5139 = (0.03183099f / (_5136 * _5136)) * (0.5f / ((((_5121 * 0.9f) + 0.1f) * _4405) + (_5121 * ((_4405 * 0.9f) + 0.1f))));
                _5165 = _5095;
                _5166 = _5096;
                _5167 = _5097;
                _5168 = dot(float3(_5117, _5118, _5119), float3(_5114, _5115, _5116));
                _5169 = _5123;
                _5170 = (((float(half(max((_5139 * _4189), 0.0f) * _5125)) - _5092) * 0.875f) + _5092);
                _5171 = (((float(half(max((_5139 * _4190), 0.0f) * _5125)) - _5093) * 0.875f) + _5093);
                _5172 = (((float(half(max((_5139 * _4191), 0.0f) * _5125)) - _5094) * 0.875f) + _5094);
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
          _5194 = select(_4752, _4923, _5170) * _3837;
          _5195 = select(_4752, _4924, _5171) * _3838;
          _5196 = select(_4752, _4925, _5172) * _3839;
          _5204 = _5168;
          _5205 = _5169;
          _5206 = select(_4752, 0.0f, _4740);
          _5207 = select(_4752, 0.0f, _4741);
          _5208 = select(_4752, 0.0f, _4742);
          _5209 = select(_4752, (_5194 + _4920), _5194);
          _5210 = select(_4752, (_5195 + _4921), _5195);
          _5211 = select(_4752, (_5196 + _4922), _5196);
          _5212 = (select(_4752, _4926, (-0.0f - min(-0.0f, (-0.0f - _5165)))) * _3837);
          _5213 = (select(_4752, _4927, (-0.0f - min(-0.0f, (-0.0f - _5166)))) * _3838);
          _5214 = (select(_4752, _4928, (-0.0f - min(-0.0f, (-0.0f - _5167)))) * _3839);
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
    if (_4372) {
      _5218 = max(0.0f, (0.3f - _4404)) * 0.23190688f;
      _5226 = ((_5218 * _3837) + _5212);
      _5227 = ((_5218 * _3838) + _5213);
      _5228 = ((_5218 * _3839) + _5214);
    } else {
      _5226 = _5212;
      _5227 = _5213;
      _5228 = _5214;
    }
    if (_4251) {
      _5232 = max(0.0f, (0.3f - _4404)) * 0.23190688f;
      _5240 = ((_5232 * _3837) + _5226);
      _5241 = ((_5232 * _3838) + _5227);
      _5242 = ((_5232 * _3839) + _5228);
    } else {
      _5240 = _5226;
      _5241 = _5227;
      _5242 = _5228;
    }
    _5244 = 1.0f - (_5204 * 0.85f);
    bool __defer_5239_5606 = false;
    bool __defer_5239_5593 = false;
    bool __defer_5239_5579 = false;
    if (_4317) {
      _5248 = max(4.0f, _4377);
      _5249 = _5248 * _5248;
      _5251 = exp2(_5249 * -225.4211f);
      _5256 = exp2(_5249 * -29.807749f);
      _5264 = exp2(_5249 * -7.7149463f);
      _5270 = exp2(_5249 * -2.5444357f);
      _5272 = _5270 * 0.007f;
      _5277 = exp2(_5249 * -0.72497237f);
      _5292 = saturate(dot(float3(_4389, _4390, _4391), float3((-0.0f - _3316), (-0.0f - _3317), (-0.0f - _3318))) + 0.3f) * 0.31830987f;
      _5580 = ((_5292 * ((((((_5256 * 0.1f) + (_5251 * 0.233f)) + (_5264 * 0.118f)) + (_5270 * 0.113f)) + (_5277 * 0.358f)) + (exp2(_5249 * -0.19469568f) * 0.078f))) + _5240);
      _5581 = ((_5292 * (((((_5256 * 0.336f) + (_5251 * 0.455f)) + (_5264 * 0.198f)) + _5272) + (_5277 * 0.004f))) + _5241);
      _5582 = ((_5292 * (((_5256 * 0.344f) + (_5251 * 0.649f)) + _5272)) + _5242);
      __defer_5239_5579 = true;
    } else {
      bool __defer_5299_5560 = false;
      if (_4415) {
        _5302 = dot(float3(_4189, _4190, _4191), float3(0.212671f, 0.71516f, 0.072169f)) * _4188;
        _5305 = _5302 + (_1645 - (_5302 * _1645));
        _5312 = (pow(_3837, 1.2f));
        _5313 = (pow(_3838, 1.2f));
        _5314 = (pow(_3839, 1.2f));
        _5320 = saturate(abs(dot(float3(_4389, _4390, _4391), float3(_1596, _1597, _1598))));  // [sem: expr_sat]
        _5329 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5320, _4199, saturate(sqrt(sqrt(_4189)))), 0.0f);
        _5332 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5320, _4199, saturate(sqrt(sqrt(_4190)))), 0.0f);
        _5335 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5320, _4199, saturate(sqrt(sqrt(_4191)))), 0.0f);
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
        _5384 = min(max(_4199, 0.18f), 0.6f);
        _5385 = _5384 * _5384;
        _5386 = _5385 * 0.25f;
        _5387 = _5385 * 4.0f;
        _5389 = (_5345 + _5344) + _5346;
        _5390 = _5344 / _5389;
        _5391 = _5345 / _5389;
        _5392 = _5346 / _5389;
        _5393 = dot(float3(_5385, _5386, _5387), float3(_5390, _5391, _5392));
        _5394 = _5393 * _5393;
        _5398 = (asin(min(max(dot(float3(_1596, _1597, _1598), float3(_1714, _1715, _1716)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1596, _1597, _1598), float3(_4389, _4390, _4391)), -1.0f), 1.0f))) * 0.5f;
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
        _5493 = (1.0f - _1594) * 2.1f;
        _5514 = (_1594 * 0.31830987f) * saturate(_4404);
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
        if (_4371) {
          if (_4244 == 97) {
            _5607 = ((_5209 * _4393) * _3837);
            _5608 = ((_5210 * _4394) * _3838);
            _5609 = ((_5211 * _4395) * _3839);
            _5610 = (_5240 * _4393);
            _5611 = (_5241 * _4394);
            _5612 = (_5242 * _4395);
            _5613 = _5206;
            _5614 = _5207;
            _5615 = _5208;
            _5616 = _3837;
            _5617 = _3838;
            _5618 = _3839;
            __defer_5239_5606 = true;
          } else {
            if ((uint)((int)(_4244) + (int)(-105)) < (uint)2) {
              _5561 = _3837;
              _5562 = _3838;
              _5563 = _3839;
              _5564 = _5206;
              _5565 = _5207;
              _5566 = _5208;
              _5567 = _5240;
              _5568 = _5241;
              _5569 = _5242;
              __defer_5299_5560 = true;
            } else {
              if (!(_4377 >= 999.9f)) {
                _5545 = ((max(0.002f, _4377) * 0.4f) / ((_4243 * 100.0f) + 0.1f));
              } else {
                _5545 = 1000.0f;
              }
              _5546 = _5545 * _5545;
              _5556 = (((_4243 * 0.25f) * (0.022082746f / (_5244 * _5244))) * max(0.0f, (0.3f - _4404))) * ((exp2(_5546 * -0.48089835f) * 3.0f) + exp2(_5546 * -1.442695f));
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
      _5587 = (_5209 * _4393) * _3837;
      _5589 = (_5210 * _4394) * _3838;
      _5591 = (_5211 * _4395) * _3839;
      bool __branch_chain_5579;
      if (_4244 == 97) {
        _5607 = _5587;
        _5608 = _5589;
        _5609 = _5591;
        _5610 = _5583;
        _5611 = _5584;
        _5612 = _5585;
        _5613 = _5206;
        _5614 = _5207;
        _5615 = _5208;
        _5616 = _3837;
        _5617 = _3838;
        _5618 = _3839;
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
        _5603 = _3837;
        _5604 = _3838;
        _5605 = _3839;
        if (_4354) {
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
      if (_4354) {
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
      if (and((_123 < 1000.0f), (_3824 == 0.0h))) {
        if (!(abs(_3317) > 0.99f)) {
          _5626 = -0.0f - _3318;
          _5628 = rsqrt(dot(float3(_5626, 0.0f, _3316), float3(_5626, 0.0f, _3316)));  // [sem: invLength]
          _5632 = (_5628 * _5626);
          _5633 = (_5628 * _3316);
        } else {
          _5632 = 1.0f;
          _5633 = 0.0f;
        }
        _5635 = -0.0f - (_3317 * _5633);
        _5638 = (_5633 * _3316) - (_5632 * _3318);
        _5639 = _5632 * _3317;
        _5641 = rsqrt(dot(float3(_5635, _5638, _5639), float3(_5635, _5638, _5639)));  // [sem: invLength]
        _5649 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5632, 0.0f, _5633), float3(_3979, _3980, _3982)), dot(float3((_5641 * _5635), (_5638 * _5641), (_5641 * _5639)), float3(_3979, _3980, _3982))), 0.0f);
        _5653 = _5649.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5654 = _5649.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5655 = _5649.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5657 = rsqrt(dot(float3(_5653, _5654, _5655), float3(_5653, _5654, _5655)));  // [sem: invLength]
        _5661 = (_5653 * _5657) + _4279;
        _5662 = (_5654 * _5657) + _4280;
        _5663 = (_5655 * _5657) + _4281;
        _5665 = rsqrt(dot(float3(_5661, _5662, _5663), float3(_5661, _5662, _5663)));  // [sem: invLength]
        _5666 = _5661 * _5665;
        _5667 = _5662 * _5665;
        _5668 = _5663 * _5665;
        _5680 = abs(((_104 * 2.0f) * _4260) + -1.0f);
        _5681 = abs(1.0f - ((_105 * 2.0f) * _4261));
        _5684 = saturate(_5680 * _5680);  // [sem: expr_sat]
        _5685 = saturate(_5681 * _5681);  // [sem: expr_sat]
        _5699 = dot(float3((-0.0f - _5666), (-0.0f - _5667), (-0.0f - _5668)), float3(_4389, _4390, _4391));
        _5701 = saturate(dot(float3(_5666, _5667, _5668), float3(_1714, _1715, _1716)));  // [sem: expr_sat]
        _5703 = saturate(1.0f - _5204);  // [sem: expr_sat]
        _5704 = _5703 * _5703;
        _5706 = (_5704 * _5704) * _5703;
        _5722 = 1.0f - ((_5205 * _5205) * 0.9999f);
        _5729 = (max((((3.1830987e-05f / (_5722 * _5722)) * (0.5f / ((((_5701 * 0.9999f) + 0.0001f) * _5699) + (_5701 * ((_5699 * 0.9999f) + 0.0001f))))) * (lerp(_5706, 1.0f, 0.08f))), 0.0f) * saturate(_5699)) + (exp2(log2(saturate(dot(float3(_1714, _1715, _1716), float3(_5666, _5667, _5668)))) * 1024.0f) * 50.0f);
        _5734 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5685 * _5685) * (3.0f - (_5685 * 2.0f)))) * (1.0f - ((_5684 * _5684) * (3.0f - (_5684 * 2.0f)))));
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
    _5763 = _5748 + _3825;
    _5764 = _5749 + _3826;
    _5765 = _5750 + _3827;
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
          float3(_1714, _1715, _1716),
          float3(_4389, _4390, _4391),
          float3(float(select(_1668, _206, _3871)), float(select(_1668, _207, _3872)), float(select(_1668, _208, _3873))),
          _4404,
          float3(_3837, _3838, _3839),
          float3(_4393, _4394, _4395));
      _5763 += _rndx_ft.x;
      _5764 += _rndx_ft.y;
      _5765 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5767 = _frameNumber.x;
    _5768 = (uint)((uint)(_5767)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5768)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5768)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5763)), (half)(half(_5764)), (half)(half(_5765)), 1.0f);
    }
    _5783 = ((uint)(_4244 & 24) > (uint)23);
    if (_4320) {
      _5800 = saturate(exp2((_4315 * _4315) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5790 = _cavityParams.z;
      _5800 = select((_5790 > 0.0f), select(_188, 0.0f, _1708), 1.0f);  // [sem: expr_sat]
    }
    _5802 = _cavityParams.x;
    _5807 = _underwaterLightExtinction;
    if (!(_5807 == 0.0f)) {
      _5811 = _atmosphereSeaBaseline;
      _5813 = _viewPos.y;
      _5814 = _underwaterExtinctionStartDepth;
      _5817 = _underwaterExtinctionEndDepth;
      _5822 = saturate(((_5811 - _5814) - _5813) / (_5817 - _5814));  // [sem: expr_sat]
    } else {
      _5822 = 0.0f;  // [sem: expr_sat]
    }
    _5824 = _underwatertExtinctionScale.x;
    _5829 = _exposure0.x;
    _5831 = _inverseExposureBoostMax;
    _5835 = exp2(((-0.0f - ((_5807 * _5822) * _5824)) / min(_5831, max(1.0f, _5829))) * 1.442695f);
    _5848 = select(_4317, 1.0f, (select((_5802 == 0.0f), 1.0f, _5800) * select(and(_187, _5783), (1.0f - _1708), 1.0f)));
    _5852 = min(60000.0f, ((((_3535 * _3272) * _3540) - min(0.0f, (-0.0f - (_5754 * _5835)))) * _5848));
    _5853 = min(60000.0f, ((((_3536 * _3273) * _3540) - min(0.0f, (-0.0f - (_5755 * _5835)))) * _5848));
    _5854 = min(60000.0f, ((((_3537 * _3274) * _3540) - min(0.0f, (-0.0f - (_5756 * _5835)))) * _5848));
    _5856 = _renderParams.x;
    _5857 = 1.0f - _5856;
    _5864 = half((_5856 * _4189) + _5857);
    _5865 = half((_5856 * _4190) + _5857);
    _5866 = half((_5856 * _4191) + _5857);
    _5867 = _4244 & -5;
    if (!or(((uint)((int)(_4244) + (int)(-53)) < (uint)2), (_5867 == 33))) {
      if (_5867 == 51) {
        _5883 = _3824;
        _5884 = saturate(((float(_5864) + float(_5865)) + float(_5866)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5883 = _3824;
        _5884 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5883 = 0.0h;
      _5884 = 1.0f;  // [sem: expr_sat]
    }
    _5885 = float(_5883);
    _5886 = float(_5864);
    _5887 = float(_5865);
    _5888 = float(_5866);
    _5894 = (0.7f / min(max(max(max(_5886, _5887), _5888), 0.01f), 0.7f)) * _5884;
    _5901 = ((_5894 * _5886) + -0.04f) * _5885;
    _5902 = ((_5894 * _5887) + -0.04f) * _5885;
    _5903 = ((_5894 * _5888) + -0.04f) * _5885;
    _5904 = _5901 + 0.04f;
    _5905 = _5902 + 0.04f;
    _5906 = _5903 + 0.04f;
    if (or(_4346, or(_4414, or(_4413, or((_4244 == 33), (_4244 == 53)))))) {
      _5918 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1722), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _5922 = _5918.x;
      _5923 = _5918.y;
    } else {
      _5922 = _3533;
      _5923 = _3534;
    }
    _5927 = (_5922 * _5904) + _5923;
    _5928 = (_5922 * _5905) + _5923;
    _5929 = (_5922 * _5906) + _5923;
    _5931 = (1.0f - _5922) - _5923;
    _5938 = ((0.96f - _5901) * 0.04761905f) + _5904;
    _5939 = ((0.96f - _5902) * 0.04761905f) + _5905;
    _5940 = ((0.96f - _5903) * 0.04761905f) + _5906;
    _5957 = saturate(1.0f - _3819);  // [sem: expr_sat]
    _5958 = (((_5927 * _5938) / (1.0f - (_5931 * _5938))) * _5931) * _5957;
    _5959 = (((_5928 * _5939) / (1.0f - (_5931 * _5939))) * _5931) * _5957;
    _5960 = (((_5929 * _5940) / (1.0f - (_5931 * _5940))) * _5931) * _5957;
    _5971 = float(1.0h - _5883);
    _5981 = half(((_5971 * _5886) * saturate((1.0f - _5927) - _5958)) + _5958);
    _5982 = half(((_5971 * _5887) * saturate((1.0f - _5928) - _5959)) + _5959);
    _5983 = half(((_5971 * _5888) * saturate((1.0f - _5929) - _5960)) + _5960);
    _5984 = (_4244 == 65);
    if (_5984) {
      _5992 = _exposure2.x;
      _5993 = max(1e-06f, _5992);
      _6001 = (exp2(log2(saturate(dot(float3(_4227, _4228, _4229), float3(_1714, _1715, _1716)))) * 16.0f) * 50.265484f) / (((_5993 * _5993) * 1e+06f) + 1.0f);
      _6018 = (((((float(_5981) * _5763) * _6001) - _5763) * _1672) + _5763);
      _6019 = (((((float(_5982) * _5764) * _6001) - _5764) * _1672) + _5764);
      _6020 = (((((float(_5983) * _5765) * _6001) - _5765) * _1672) + _5765);
    } else {
      _6018 = _5763;
      _6019 = _5764;
      _6020 = _5765;
    }
    _6022 = _renderParams2.x;
    if (and(_4317, (_6022 == 0.0f))) {
      _6036 = true;
      _6037 = (half)(exp2((half)((half)(log2(_5981)) * 0.5h)));
      _6038 = (half)(exp2((half)((half)(log2(_5982)) * 0.5h)));
      _6039 = (half)(exp2((half)((half)(log2(_5983)) * 0.5h)));
    } else {
      _6036 = false;
      _6037 = _5981;
      _6038 = _5982;
      _6039 = _5983;
    }
    _6040 = float(_6037);
    _6041 = float(_6038);
    _6042 = float(_6039);
    _6046 = (min(65535.0f, _5751) + _3828) + (_6040 * _6018);
    _6047 = (min(65535.0f, _5752) + _3829) + (_6041 * _6019);
    _6048 = (min(65535.0f, _5753) + _3830) + (_6042 * _6020);
    _6077 = exp2((saturate(_1104) * 20.0f) + -8.0f) + -0.00390625f;
    _6078 = _6077 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6079 = _6077 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6080 = _6077 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6093 = ((_6078 * 0.61312f) + (_6079 * 0.33951f)) + (_6080 * 0.04737f);
    _6094 = ((_6078 * 0.0702f) + (_6079 * 0.91636f)) + (_6080 * 0.01345f);
    _6095 = ((_6078 * 0.02062f) + (_6079 * 0.10958f)) + (_6080 * 0.8698f);
    if (_1033) {
      _6101 = (_6093 + _6046);
      _6102 = (_6094 + _6047);
      _6103 = (_6095 + _6048);
    } else {
      _6101 = _6046;
      _6102 = _6047;
      _6103 = _6048;
    }
    _6113 = (_6101 * select(_6036, _6040, 1.0f)) + (_5885 * _5852);
    _6114 = (_6102 * select(_6036, _6041, 1.0f)) + (_5885 * _5853);
    _6115 = (_6103 * select(_6036, _6042, 1.0f)) + (_5885 * _5854);
    if (!_144) {
      _6117 = QuadReadLaneAt(_6113, 0);
      _6118 = QuadReadLaneAt(_6114, 0);
      _6119 = QuadReadLaneAt(_6115, 0);
      _6120 = QuadReadLaneAt(_6113, 1);
      _6121 = QuadReadLaneAt(_6114, 1);
      _6122 = QuadReadLaneAt(_6115, 1);
      _6126 = QuadReadLaneAt(_6113, 2);
      _6127 = QuadReadLaneAt(_6114, 2);
      _6128 = QuadReadLaneAt(_6115, 2);
      _6132 = QuadReadLaneAt(_6113, 3);
      _6133 = QuadReadLaneAt(_6114, 3);
      _6134 = QuadReadLaneAt(_6115, 3);
      _6142 = ((((_6120 + _6117) + _6126) + _6132) * 0.25f);
      _6143 = ((((_6121 + _6118) + _6127) + _6133) * 0.25f);
      _6144 = ((((_6122 + _6119) + _6128) + _6134) * 0.25f);
    } else {
      _6142 = _6113;
      _6143 = _6114;
      _6144 = _6115;
    }
    _6147 = ((((int)(_101) | (int)(_103)) & 1) == 0);
    [branch]
    if (_6147) {
      _6149 = dot(float3(_6142, _6143, _6144), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _6142), min(60000.0f, _6143), min(60000.0f, _6144), min(60000.0f, select((_2308 != 0), (-0.0f - _6149), _6149)));
    }
    if (!_144) {
      _6162 = QuadReadLaneAt(_5852, 0);
      _6163 = QuadReadLaneAt(_5853, 0);
      _6164 = QuadReadLaneAt(_5854, 0);
      _6165 = QuadReadLaneAt(_5852, 1);
      _6166 = QuadReadLaneAt(_5853, 1);
      _6167 = QuadReadLaneAt(_5854, 1);
      _6171 = QuadReadLaneAt(_5852, 2);
      _6172 = QuadReadLaneAt(_5853, 2);
      _6173 = QuadReadLaneAt(_5854, 2);
      _6177 = QuadReadLaneAt(_5852, 3);
      _6178 = QuadReadLaneAt(_5853, 3);
      _6179 = QuadReadLaneAt(_5854, 3);
      _6187 = ((((_6165 + _6162) + _6171) + _6177) * 0.25f);
      _6188 = ((((_6166 + _6163) + _6172) + _6178) * 0.25f);
      _6189 = ((((_6167 + _6164) + _6173) + _6179) * 0.25f);
    } else {
      _6187 = _5852;
      _6188 = _5853;
      _6189 = _5854;
    }
    _6204 = _isPhotosensitiveMode_isAllolwBlood;
    _6209 = _exposure0.y;
    _6212 = (min(_6209, 20.0f) * 0.01f) * select(((_6204 & 2) != 0), 0.02f, 1.0f);
    _6219 = max(min(60000.0f, (_6212 * (pow(_6187, 1.25f)))), 1e-05f);
    _6220 = max(min(60000.0f, (_6212 * (pow(_6188, 1.25f)))), 1e-05f);
    _6221 = max(min(60000.0f, (_6212 * (pow(_6189, 1.25f)))), 1e-05f);
    _6227 = (max(max(_6219, _6220), _6221) + min(min(_6219, _6220), _6221)) * 0.5f;
    _6231 = min(_6227, 100.0f);
    _6232 = _6231 * (_6219 / _6227);
    _6233 = _6231 * (_6220 / _6227);
    _6234 = _6231 * (_6221 / _6227);
    _6235 = (float)((int)(_101));
    _6236 = (float)((int)(_103));
    _6240 = _bufferSizeAndInvSize.z;
    _6241 = _bufferSizeAndInvSize.w;
    _6243 = _glareSourceSpecularSize.x;
    _6244 = _glareSourceSpecularSize.y;
    _6245 = (float)((uint)((uint)(_6243)));
    _6246 = (float)((uint)((uint)(_6244)));
    _6247 = _6245 * _6240;
    _6249 = _6246 * _6241;
    _6253 = (int)(floor(_6247 * (_6235 + 1.0f)));
    _6254 = (int)(floor(_6249 * (_6236 + 1.0f)));
    if (_6147) {
      [branch]
      if (and((_6254 != ((int)(floor(_6249 * (_6236 + -1.0f))))), (_6253 != ((int)(floor(_6247 * (_6235 + -1.0f))))))) {
        _6274 = ((((float)((int)(_6253))) + 0.5f) / _6245) + _1798;
        _6275 = ((((float)((int)(_6254))) + 0.5f) / _6246) - _1799;
        _6277 = _glareSourceSpecularHistoryWeight;
        _6287 = select(or(or((_6274 < 0.0f), (_6274 > 1.0f)), or((_6275 < 0.0f), (_6275 > 1.0f))), 1.0f, saturate(max(_6277, max(_2512, saturate(1.0f - (saturate(_2342) * 2.0f))))));
        [branch]
        if (_6287 < 1.0f) {
          _6292 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6274, _6275), 0.0f);
          _6299 = min(0.0f, (-0.0f - _6292.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6300 = min(0.0f, (-0.0f - _6292.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6301 = min(0.0f, (-0.0f - _6292.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6312 = (((_6299 + _6232) * _6287) - _6299);
          _6313 = (((_6300 + _6233) * _6287) - _6300);
          _6314 = (((_6301 + _6234) * _6287) - _6301);
        } else {
          _6312 = _6232;
          _6313 = _6233;
          _6314 = _6234;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6253, _6254)] = float3(_6312, _6313, _6314);
      }
    }
    if (_5783) {
      _6326 = and((_5883 == 0.0h), and(and((_6037 < 0.010002136h), (_6038 < 0.010002136h)), (_6039 < 0.010002136h)));
    } else {
      _6326 = false;
    }
    _6327 = (_4244 == 96);
    if (or(or(_5783, or(_4351, or(_6327, _4317))), and((_123 <= 10.0f), _4346))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5852)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5853)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5854)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3286)))))));
      _6353 = _enableSpecularBlur;
      bool __defer_6334_6359 = false;
      if (or(_4317, (_6353 != 0))) {
        if (!_5984) {
          __defer_6334_6359 = true;
        } else {
          _6368 = _6101;
          _6369 = _6102;
          _6370 = _6103;
        }
      } else {
        if (or(_6327, _4351)) {
          __defer_6334_6359 = true;
        } else {
          _6368 = _6101;
          _6369 = _6102;
          _6370 = _6103;
        }
      }
      if (__defer_6334_6359) {
        _6368 = (_6101 + _5852);
        _6369 = (_6102 + _5853);
        _6370 = (_6103 + _5854);
      }
    } else {
      _6368 = (_6101 + _5852);
      _6369 = (_6102 + _5853);
      _6370 = (_6103 + _5854);
    }
    if (and(_1033, ((uint)((int)(_4244) + (int)(-51)) > (uint)16))) {
      _6375 = dot(float3(_6093, _6094, _6095), float3(0.212671f, 0.71516f, 0.072169f));
      _6379 = max((max(_6375, 1.0f) / max(_6375, 0.1f)), 0.0f);
      _6390 = ((_6368 - _6093) + (_6379 * _6093));
      _6391 = ((_6369 - _6094) + (_6379 * _6094));
      _6392 = ((_6370 - _6095) + (_6379 * _6095));
    } else {
      _6390 = _6368;
      _6391 = _6369;
      _6392 = _6370;
    }
    _6393 = min(60000.0f, _6390);
    _6394 = min(60000.0f, _6391);
    _6395 = min(60000.0f, _6392);
    if (!_128) {
      [branch]
      if (_6326) {
        _6400 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _6401 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _6402 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _6407 = (_6400 + _6393);
        _6408 = (_6401 + _6394);
        _6409 = (_6402 + _6395);
      } else {
        _6407 = _6393;
        _6408 = _6394;
        _6409 = _6395;
      }
      _6411 = _renderParams.y;
      if (!(_6411 == 0.0f)) {
        _6415 = _exposure3.w;
        _6418 = dot(float3(_6407, _6408, _6409), float3(0.212671f, 0.71516f, 0.072169f));
        _6419 = min((max(0.01f, _6415) * 4096.0f), _6418);
        _6423 = max(1e-09f, _6418);
        _6428 = ((_6419 * _6407) / _6423);
        _6429 = ((_6419 * _6408) / _6423);
        _6430 = ((_6419 * _6409) / _6423);
      } else {
        _6428 = _6407;
        _6429 = _6408;
        _6430 = _6409;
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
        float _rndx_ao = lerp(1.0f, saturate(_1645), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6428 *= _rndx_ao;
        _6429 *= _rndx_ao;
        _6430 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_6428, _6429, _6430, 1.0f);
    }
  }
}
