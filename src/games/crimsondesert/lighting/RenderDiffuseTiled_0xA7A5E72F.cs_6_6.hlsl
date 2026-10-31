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
  int _72;
  int _73;
  int4 _81;
  int _91;
  int _95;
  uint _101;
  uint _103;
  float _104;
  float _105;
  float _106;
  float _107;
  float _111;
  float _112;
  float _114;
  uint2 _117;
  int _119;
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
  float _1216;
  float _1217;
  float _1218;
  half _1219;
  float _1221;
  float _1222;
  float _1223;
  float _1224;
  half _1225;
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
  bool _1653;
  bool _1656;
  bool _1657;
  float _1675;
  float _1686;
  float _1687;
  half _1697;
  half _1698;
  half _1699;
  half _1700;
  half _1701;
  float _1702;
  float _1703;
  float _1715;
  bool _1738;
  float _1747;
  float _1788;
  float _1789;
  float _1877;
  float _1955;
  float _2134;
  float _2135;
  float _2136;
  float _2137;
  int _2138;
  float _2301;
  int _2302;
  float _2359;
  float _2371;
  float _2404;
  float _2491;
  float _2492;
  float _2493;
  float _2494;
  float _2496;
  float _2497;
  float _2498;
  float _2499;
  float _2503;
  float _2504;
  float _2505;
  float _2506;
  float _2507;
  float _2532;
  float _2557;
  bool _2569;
  half _2612;
  int _2613;
  float _2614;
  float _2615;
  float _2616;
  float _2634;
  float _2738;
  float _2757;
  float _2761;
  float _2785;
  float _2891;
  bool _2892;
  float _2893;
  float _2910;
  float _2919;
  float _2936;
  float _3050;
  int _3051;
  int _3052;
  float _3053;
  float _3054;
  float _3055;
  float _3056;
  float _3201;
  float _3202;
  float _3203;
  float _3204;
  float _3275;
  float _3288;
  float _3289;
  float _3290;
  float _3344;
  float _3345;
  float _3409;
  float _3410;
  float _3411;
  float _3480;
  float _3481;
  float _3482;
  float _3497;
  float _3498;
  float _3499;
  float _3500;
  float _3501;
  bool _3563;
  bool _3564;
  float _3602;
  float _3603;
  float _3604;
  float _3605;
  float _3671;
  float _3674;
  float _3675;
  float _3676;
  float _3677;
  float _3712;
  float _3713;
  float _3714;
  float _3729;
  float _3730;
  float _3731;
  float _3732;
  float _3761;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  half _3772;
  half _3773;
  half _3774;
  half _3775;
  half _3776;
  float _3777;
  float _3783;
  half _3784;
  half _3785;
  half _3786;
  half _3787;
  half _3788;
  float _3789;
  float _3790;
  float _3791;
  float _3792;
  float _3793;
  float _3794;
  half _3835;
  half _3836;
  half _3837;
  float _3852;
  float _3853;
  float _3854;
  float _3878;
  float _3912;
  float _3936;
  float _4001;
  float _4099;
  float _4100;
  float _4101;
  bool _4161;
  bool _4181;
  bool _4183;
  bool _4184;
  float _4207;
  int _4208;
  float _4209;
  float _4210;
  float _4211;
  float _4212;
  float _4258;
  float _4295;
  float _4302;
  float _4303;
  float _4304;
  bool _4328;
  bool _4331;
  bool _4332;
  float _4349;
  float _4350;
  float _4351;
  float _4392;
  float _4534;
  float _4700;
  float _4701;
  float _4702;
  float _4703;
  float _4704;
  float _4705;
  float _4706;
  float _4707;
  float _4708;
  float _4880;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4978;
  float _4979;
  float _4980;
  float _5019;
  float _5020;
  float _5021;
  float _5024;
  float _5025;
  float _5026;
  float _5052;
  float _5053;
  float _5054;
  float _5055;
  float _5056;
  float _5057;
  float _5123;
  float _5124;
  float _5125;
  float _5126;
  float _5127;
  float _5128;
  float _5129;
  float _5130;
  float _5162;
  float _5163;
  float _5164;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5184;
  float _5185;
  float _5186;
  float _5198;
  float _5199;
  float _5200;
  float _5503;
  float _5519;
  float _5520;
  float _5521;
  float _5522;
  float _5523;
  float _5524;
  float _5525;
  float _5526;
  float _5527;
  float _5538;
  float _5539;
  float _5540;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5557;
  float _5558;
  float _5559;
  float _5560;
  float _5561;
  float _5562;
  float _5563;
  float _5565;
  float _5566;
  float _5567;
  float _5568;
  float _5569;
  float _5570;
  float _5571;
  float _5572;
  float _5573;
  float _5574;
  float _5575;
  float _5576;
  float _5590;
  float _5591;
  float _5706;
  float _5707;
  float _5708;
  float _5709;
  float _5710;
  float _5711;
  float _5712;
  float _5713;
  float _5714;
  float _5758;
  float _5780;
  float _5839;
  float _5874;
  float _5875;
  float _5970;
  float _5971;
  float _5972;
  bool _5988;
  half _5989;
  half _5990;
  half _5991;
  float _6053;
  float _6054;
  float _6055;
  float _6094;
  float _6095;
  float _6096;
  float _6139;
  float _6140;
  float _6141;
  float _6264;
  float _6265;
  float _6266;
  bool _6278;
  float _6308;
  float _6309;
  float _6310;
  float _6330;
  float _6331;
  float _6332;
  float _6347;
  float _6348;
  float _6349;
  float _6368;
  float _6369;
  float _6370;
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
  int _498;
  int _499;
  int4 _532;
  int _537;
  int _541;
  int _545;
  int _549;
  float _559;
  float _560;
  float _561;
  float _562;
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
  float4 _1093;
  uint _1121;
  int _1123;
  float4 _1130;
  bool _1152;
  bool _1153;
  bool _1154;
  float _1160;
  float _1163;
  float _1191;
  float _1192;
  float _1194;
  float _1195;
  float _1196;
  float _1210;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1260;
  float _1264;
  float _1265;
  float _1266;
  float _1267;
  float _1271;
  float _1279;
  float _1283;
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
  bool _1650;
  bool _1662;
  bool _1663;
  float _1666;
  bool _1668;
  bool _1670;
  uint _1677;
  half _1688;
  bool _1692;
  int _1704;
  bool _1705;
  bool _1706;
  bool _1707;
  float _1708;
  float _1709;
  float _1710;
  float _1711;
  float _1716;
  int _1717;
  bool _1718;
  float _1775;
  float2 _1782;
  float _1791;
  float _1792;
  float _1793;
  float _1794;
  float _1795;
  float _1803;
  float _1809;
  float _1810;
  int _1813;
  int _1814;
  float _1815;
  float _1816;
  float _1821;
  float _1822;
  int4 _1824;
  int _1847;
  float _1885;
  float _1886;
  float _1887;
  float _1888;
  float _1892;
  float _1909;
  float _1910;
  float _1913;
  bool _1928;
  float _1930;
  float _1932;
  bool _1936;
  float _1961;
  float _1966;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1975;
  float _1988;
  float _1989;
  float _1990;
  float _1991;
  int _1993;
  int _1994;
  int _1995;
  int _1996;
  bool _2018;
  int _2020;
  bool _2022;
  int _2024;
  bool _2026;
  int _2028;
  bool _2030;
  bool _2043;
  bool _2045;
  bool _2054;
  bool _2076;
  int4 _2140;
  float _2159;
  float _2160;
  float _2161;
  float _2163;
  float _2168;
  float _2183;
  float _2184;
  float _2185;
  float _2187;
  float _2192;
  float _2207;
  float _2208;
  float _2209;
  float _2211;
  float _2216;
  float _2231;
  float _2232;
  float _2233;
  float _2235;
  float _2240;
  float _2243;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2268;
  float _2270;
  float _2272;
  float _2274;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  int _2282;
  int _2283;
  int _2291;
  int _2293;
  float _2312;
  uint _2313;
  half4 _2315;
  uint _2320;
  half4 _2321;
  half4 _2326;
  half4 _2331;
  float _2336;
  float _2345;
  float _2350;
  float _2363;
  float _2366;
  bool _2367;
  bool _2372;
  float _2373;
  float4 _2376;
  float _2381;
  float _2384;
  float _2386;
  float _2387;
  float _2388;
  float _2389;
  float _2446;
  float _2463;
  float _2464;
  float _2465;
  float _2470;
  float _2486;
  float _2514;
  float _2515;
  float _2516;
  float _2523;
  float _2524;
  float _2525;
  float _2533;
  float _2539;
  float _2549;
  float _2550;
  float _2551;
  float _2552;
  bool _2561;
  bool _2571;
  half _2574;
  uint _2597;
  int _2599;
  float4 _2606;
  float _2617;
  float _2618;
  float _2622;
  float _2625;
  float _2638;
  float _2656;
  float _2660;
  float _2664;
  float _2666;
  float _2674;
  float _2675;
  float _2676;
  float _2677;
  float _2678;
  float _2679;
  float _2680;
  int _2689;
  bool _2692;
  float _2694;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2703;
  float _2729;
  float _2740;
  float _2746;
  float _2767;
  float _2771;
  float _2786;
  float _2787;
  float _2800;
  float _2801;
  float _2802;
  float _2803;
  float _2820;
  float _2821;
  float _2822;
  float _2823;
  float _2843;
  float _2859;
  float _2861;
  float _2877;
  float _2894;
  float _2895;
  bool _2897;
  float _2915;
  float _2937;
  bool _2939;
  float _2950;
  float _2951;
  int _2954;
  int _2955;
  float _2956;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  float _2961;
  float _2962;
  float _2963;
  float _2964;
  float _2965;
  int4 _2987;
  int _2994;
  float _3023;
  float _3024;
  float _3025;
  float _3026;
  uint _3057;
  half4 _3059;
  uint _3072;
  half4 _3073;
  half4 _3090;
  half4 _3107;
  float _3136;
  float _3138;
  float _3140;
  float _3142;
  float _3143;
  float _3152;
  float _3159;
  float _3160;
  float _3162;
  float _3169;
  float _3212;
  float _3213;
  float _3214;
  float _3215;
  float _3228;
  float _3238;
  float _3239;
  float _3240;
  float _3250;
  float _3255;
  bool _3256;
  int _3258;
  bool _3278;
  float _3279;
  float _3280;
  float _3281;
  float _3282;
  float _3292;
  float _3293;
  float _3294;
  bool _3296;
  float _3297;
  float _3298;
  float _3299;
  float2 _3314;
  float2 _3320;
  float _3327;
  float _3328;
  float _3330;
  float _3338;
  float _3340;
  float _3347;
  float _3350;
  float _3351;
  float _3353;
  float _3361;
  float _3362;
  float _3363;
  float4 _3368;
  float _3372;
  float _3373;
  float _3374;
  float _3376;
  float _3380;
  float _3381;
  float _3382;
  float _3384;
  float2 _3397;
  float _3404;
  float _3417;
  float2 _3422;
  float2 _3427;
  float _3431;
  float _3433;
  float _3450;
  float _3454;
  float _3455;
  float _3456;
  float _3463;
  float2 _3487;
  float _3504;
  float _3511;
  float _3512;
  float _3513;
  float _3534;
  float4 _3544;
  bool _3574;
  float4 _3596;
  float _3612;
  float _3615;
  float _3628;
  float _3629;
  float _3630;
  float _3635;
  float _3640;
  float _3651;
  float _3669;
  float _3681;
  bool _3682;
  float _3685;
  float _3733;
  float _3734;
  float _3735;
  float _3740;
  float _3743;
  float _3750;
  float _3751;
  half4 _3796;
  float _3801;
  float _3802;
  float _3803;
  uint _3807;
  float _3823;
  float _3824;
  float _3825;
  float _3827;
  bool _3840;
  float _3943;
  float _3944;
  float _3945;
  float _3946;
  float _3952;
  float _3957;
  float _3963;
  float _3971;
  float _3978;
  float2 _4006;
  float _4028;
  float _4046;
  float _4047;
  float _4048;
  float _4064;
  float _4072;
  float _4084;
  float _4087;
  float _4093;
  float _4121;
  float _4123;
  float _4130;
  float _4131;
  float _4132;
  float _4133;
  float _4153;
  float _4154;
  float _4155;
  float _4163;
  float _4164;
  bool _4167;
  bool _4170;
  bool _4178;
  float _4191;
  float _4192;
  float _4193;
  uint16_t _4195;
  bool _4215;
  float _4219;
  float _4220;
  float _4221;
  float _4222;
  float _4233;
  float _4238;
  float _4239;
  float _4240;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  bool _4248;
  float _4250;
  bool _4251;
  float _4264;
  float _4274;
  float _4275;
  float _4276;
  float _4277;
  int _4278;
  bool _4279;
  bool _4282;
  float _4296;
  float _4305;
  float _4306;
  bool _4308;
  float _4310;
  float _4311;
  float _4312;
  bool _4314;
  float _4337;
  float _4352;
  float _4353;
  float _4354;
  float _4355;
  float _4356;
  float _4357;
  float _4358;
  float _4360;
  float _4361;
  float _4362;
  float _4363;
  float _4364;
  float _4365;
  float _4367;
  float _4369;
  float _4370;
  float _4372;
  bool _4373;
  bool _4374;
  bool _4375;
  float _4377;
  float _4406;
  float _4410;
  float4 _4415;
  float _4422;
  float _4423;
  float _4424;
  float _4425;
  float _4436;
  float _4437;
  float _4443;
  float _4447;
  float _4448;
  float _4449;
  float _4453;
  float _4454;
  float _4455;
  float _4462;
  float _4466;
  float _4475;
  float _4484;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4491;
  float _4495;
  float _4496;
  float _4497;
  float _4498;
  float _4500;
  float _4506;
  float _4512;
  float _4513;
  float _4519;
  float _4522;
  float _4538;
  float _4547;
  float _4552;
  float _4558;
  float _4559;
  float _4563;
  float _4564;
  float _4569;
  float _4581;
  float _4585;
  float _4595;
  float _4596;
  float _4600;
  float _4602;
  float _4603;
  float _4619;
  float _4626;
  float _4636;
  float _4647;
  float _4652;
  float _4671;
  float _4673;
  float _4675;
  float _4677;
  float _4684;
  float _4685;
  float _4686;
  float _4696;
  float _4697;
  float _4698;
  bool _4710;
  bool _4711;
  bool _4712;
  float _4727;
  float _4733;
  float _4734;
  float _4735;
  float _4736;
  float _4737;
  float _4738;
  float _4739;
  float _4746;
  float _4759;
  float _4762;
  float _4763;
  float _4765;
  float _4768;
  float _4769;
  float _4770;
  float _4774;
  float _4775;
  float _4776;
  float _4777;
  float _4778;
  float _4779;
  float _4791;
  float _4795;
  float _4799;
  float _4800;
  float _4801;
  float _4802;
  float _4814;
  float _4818;
  float _4834;
  float _4839;
  float _4840;
  float _4850;
  float _4875;
  float _4891;
  float _4892;
  float _4893;
  float _4894;
  float _4897;
  float _4898;
  float _4899;
  float _4904;
  float _4905;
  float _4932;
  float _4935;
  float _4936;
  float _4938;
  float _4941;
  float _4942;
  float _4946;
  float _4947;
  float _4948;
  float _4950;
  float _4951;
  float _4963;
  float _4967;
  float _4988;
  float _5000;
  float _5004;
  float _5011;
  float _5029;
  float _5038;
  float _5060;
  float _5064;
  float _5065;
  float _5066;
  float _5067;
  float _5068;
  float _5069;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5075;
  float _5076;
  float _5077;
  float _5079;
  float _5081;
  float _5083;
  float _5094;
  float _5097;
  float _5152;
  float _5153;
  float _5154;
  float _5176;
  float _5190;
  float _5202;
  float _5206;
  float _5207;
  float _5209;
  float _5214;
  float _5222;
  float _5228;
  float _5230;
  float _5235;
  float _5250;
  float _5260;
  float _5263;
  float _5270;
  float _5271;
  float _5272;
  float _5278;
  float2 _5287;
  float2 _5290;
  float2 _5293;
  float _5302;
  float _5303;
  float _5304;
  float _5305;
  float _5306;
  float _5307;
  float _5308;
  float _5309;
  float _5310;
  float _5311;
  float _5312;
  float _5313;
  float _5314;
  float _5315;
  float _5316;
  float _5317;
  float _5318;
  float _5319;
  float _5329;
  float _5330;
  float _5331;
  float _5332;
  float _5333;
  float _5334;
  float _5342;
  float _5343;
  float _5344;
  float _5345;
  float _5347;
  float _5348;
  float _5349;
  float _5350;
  float _5351;
  float _5352;
  float _5356;
  float _5357;
  float _5367;
  float _5390;
  float _5394;
  float _5398;
  float _5416;
  float _5423;
  float _5424;
  float _5425;
  float _5429;
  float _5436;
  float _5443;
  float _5451;
  float _5472;
  float _5504;
  float _5514;
  float _5541;
  float _5542;
  float _5543;
  float _5545;
  float _5547;
  float _5549;
  float _5584;
  float _5586;
  float _5593;
  float _5596;
  float _5597;
  float _5599;
  float4 _5607;
  float _5611;
  float _5612;
  float _5613;
  float _5615;
  float _5619;
  float _5620;
  float _5621;
  float _5623;
  float _5624;
  float _5625;
  float _5626;
  float _5638;
  float _5639;
  float _5642;
  float _5643;
  float _5657;
  float _5659;
  float _5661;
  float _5662;
  float _5664;
  float _5680;
  float _5687;
  float _5692;
  float _5721;
  float _5722;
  float _5723;
  uint _5726;
  bool _5741;
  float _5793;
  float _5806;
  float _5810;
  float _5811;
  float _5812;
  float _5815;
  half _5829;
  float _5830;
  float _5831;
  float _5832;
  float _5840;
  float _5846;
  float _5853;
  float _5854;
  float _5855;
  float _5856;
  float _5857;
  float _5858;
  float2 _5870;
  float _5879;
  float _5880;
  float _5881;
  float _5883;
  float _5890;
  float _5891;
  float _5892;
  float _5909;
  float _5910;
  float _5911;
  float _5912;
  float _5923;
  half _5933;
  half _5934;
  half _5935;
  float _5945;
  float _5953;
  float _5992;
  float _5993;
  float _5994;
  float _5998;
  float _5999;
  float _6000;
  float _6029;
  float _6030;
  float _6031;
  float _6032;
  float _6045;
  float _6046;
  float _6047;
  float _6065;
  float _6066;
  float _6067;
  float _6069;
  float _6070;
  float _6071;
  float _6072;
  float _6073;
  float _6074;
  float _6078;
  float _6079;
  float _6080;
  float _6084;
  float _6085;
  float _6086;
  bool _6099;
  float _6101;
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
  float _6164;
  float _6171;
  float _6172;
  float _6173;
  float _6179;
  float _6183;
  float _6184;
  float _6185;
  float _6186;
  float _6187;
  float _6188;
  float _6197;
  float _6198;
  float _6199;
  float _6201;
  int _6205;
  int _6206;
  float _6226;
  float _6227;
  float _6239;
  float3 _6244;
  float _6251;
  float _6252;
  float _6253;
  float _6315;
  float _6319;
  float _6333;
  float _6334;
  float _6335;
  float _6340;
  float _6341;
  float _6342;
  float _6358;
  float _6359;
  float _6363;
  int _58[4];
  _72 = (int)(SV_GroupID.x) & 15;
  _73 = (uint)((uint)(_72)) >> 2;
  _81 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _58[0] = _81.x;
  _58[1] = _81.y;
  _58[2] = _81.z;
  _58[3] = _81.w;
  _91 = _58[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _95 = select((((int)(SV_GroupID.x) & 16) == 0), _91, ((uint)((uint)(_91)) >> 16));
  _101 = (uint)((uint)((uint)((int)((int)(_72) - (int)((int)(_73) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_95)) << 5)) & 8160));
  _103 = (uint)((uint)((uint)((int)(_73) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_95)) >> 3) & 8160));
  _104 = (float)((uint)((uint)(_101)));
  _105 = (float)((uint)((uint)(_103)));
  _106 = _104 + 0.5f;
  _107 = _105 + 0.5f;
  _111 = _106 * _bufferSizeAndInvSize.z;
  _112 = _107 * _bufferSizeAndInvSize.w;
  _114 = __3__36__0__0__g_depth.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_depth_load]
  _117 = __3__36__0__0__g_stencil.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _119 = _117.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _122 = max(1e-07f, _114.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _123 = _nearFarProj.x / _122;
  _128 = ((_114.x < 1e-07f) || (_114.x == 1.0f)) || (_119 == 10);
  _129 = (float)((bool)(_128));
  _130 = QuadReadLaneAt(_129, 0);
  _131 = !(_130 == 0.0f);
  _132 = QuadReadLaneAt(_129, 1);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_129, 2);
  _135 = !(_134 == 0.0f);
  _136 = QuadReadLaneAt(_129, 3);
  _137 = !(_136 == 0.0f);
  if (!(((_131 && _133) && _135) && _137)) {
    _144 = ((_131 || _133) || _135) || _137;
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
    // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_292 * 0.3395996h)) + ((half)(_291 * 0.61328125h)))) + ((half)(_293 * 0.04736328h))));
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_292 * 0.9165039h)) + ((half)(_291 * 0.07019043h)))) + ((half)(_293 * 0.013450623h))));
    // [sem: expr_sat]
    _311 = saturate((half)(((half)(((half)(_292 * 0.109558105h)) + ((half)(_291 * 0.020614624h)))) + ((half)(_293 * 0.8696289h))));
    if ((uint)((int)(_119) + (int)(-65)) < (uint)2) {
      _511 = _174;
      _512 = _206;
      _513 = _207;
      _514 = _208;
      _522 = _511;
      _523 = _512;
      _524 = _513;
      _525 = _514;
      _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
      _528 = _111;
      _529 = _112;
    } else {
      _316 = (_119 == 29);
      _318 = select(((_119 == 24) || _316), 0.0f, _174);
      if (_316) {
        _336 = (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((int)(_103)))) + ((float)((int)(_101))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _344 = (uint)((uint)((((int)((uint)((uint)((uint)(_336)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_336)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_336)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
        _498 = (int)(min(max(((((saturate(1.0f - (_123 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_469)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.x * 0.5f) + -2.0f)));
        _499 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.y * 0.5f) + -2.0f)));
        _522 = _318;
        _523 = _285;
        _524 = _286;
        _525 = _287;
        _526 = _498;
        _527 = _499;
        _528 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((int)(_498))) + 0.5f));
        _529 = ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((int)(_499))) + 0.5f));
      } else {
        _511 = _318;
        _512 = _285;
        _513 = _286;
        _514 = _287;
        _522 = _511;
        _523 = _512;
        _524 = _513;
        _525 = _514;
        _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
        _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_103)))) + (uint)(-1))) >> 1);
        _528 = _111;
        _529 = _112;
      }
    }
    _532 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_528, _529));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _537 = (uint)((uint)(_532.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _541 = (uint)((uint)(_532.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _545 = (uint)((uint)(_532.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _549 = (uint)((uint)(_532.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _559 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.w & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _560 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.z & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _561 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.x & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _562 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_532.y & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _576 = (max(0.0f, (_123 + -1.0f)) * 0.05f) * _temporalReprojectionParams.y;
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
    if ((uint)_119 > (uint)11) {
      if (!((_119 == 40) || (((uint)_119 < (uint)21) || (_119 == 107)))) {
        _640 = false;
        _641 = (_119 == 29);
      } else {
        _640 = true;
        _641 = true;
      }
    } else {
      if (!(_209 == 6)) {
        _640 = false;
        _641 = (_119 == 29);
      } else {
        _640 = true;
        _641 = true;
      }
    }
    _643 = _123 * _123;
    _648 = (_643 * 0.2f) + 1.0f;
    _650 = select(_641, -7.213475f, -72.13475f) * (1.0f / ((select(_641, 0.05f, 0.01f) * _643) + 1.0f));
    _677 = (_209 == 66) || (_119 == 53);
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
    _831 = ((select(((_559 > 1e+06f) || (_585 > _648)), 0.0f, exp2(_650 * _585)) * ((float)((bool)(!(_677 ^ (((_537 & 126) == 66) || (_589 == 53))))))) * _820) * _828;
    _834 = ((select(((_560 > 1e+06f) || (_586 > _648)), 0.0f, exp2(_650 * _586)) * ((float)((bool)(!(_677 ^ (((_541 & 126) == 66) || (_590 == 53))))))) * _821) * _828;
    _837 = ((select(((_561 > 1e+06f) || (_587 > _648)), 0.0f, exp2(_650 * _587)) * ((float)((bool)(!(_677 ^ (((_545 & 126) == 66) || (_591 == 53))))))) * _822) * _828;
    _840 = ((select(((_562 > 1e+06f) || (_588 > _648)), 0.0f, exp2(_650 * _588)) * ((float)((bool)(!(_677 ^ (((_549 & 126) == 66) || (_592 == 53))))))) * _823) * _828;
    if (_806) {
      _871 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_526))));
      _872 = abs(((((float)((int)(_103))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
    } else {
      _871 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_526)) << 1)) - (uint)((uint)(_frameNumber.x & 1))))) * 0.5f);
      _872 = (((float)((uint)((uint)((uint)((uint)(_103)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) * 0.5f);
    }
    _873 = saturate(_871);  // [sem: _871_sat]
    _874 = saturate(_872);  // [sem: _872_sat]
    _875 = 1.0f - _873;
    _876 = 1.0f - _874;
    _877 = _876 * _875;
    _878 = _876 * _873;
    _879 = _875 * _874;
    _880 = _874 * _873;
    _889 = (_119 != 29) && ((_840 == 0.0f) && ((_837 == 0.0f) && ((_831 == 0.0f) && (_834 == 0.0f))));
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
    _923 = (float)((bool)(((((_592 == 40) || ((_592 == 6) || ((_592 == 107) || ((uint)((int)(_592) + (int)(-12)) < (uint)9)))) || (((_591 == 40) || ((_591 == 6) || ((_591 == 107) || ((uint)((int)(_591) + (int)(-12)) < (uint)9)))) || (((_589 == 40) || ((_589 == 6) || ((_589 == 107) || ((uint)((int)(_589) + (int)(-12)) < (uint)9)))) || ((_590 == 40) || ((_590 == 6) || ((_590 == 107) || ((uint)((int)(_590) + (int)(-12)) < (uint)9))))))) || _640) && (_910 < 0.0001f)));
    _932 = ((_877 - _916) * _923) + _916;
    _933 = ((_878 - _917) * _923) + _917;
    _934 = ((_879 - _918) * _923) + _918;
    _935 = ((_880 - _919) * _923) + _919;
    half4 _937 = __3__36__0__0__g_diffuseResult.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _947 = (uint)((uint)(_526)) + (uint)(1);
    half4 _948 = __3__36__0__0__g_diffuseResult.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _961 = (uint)((uint)(_527)) + (uint)(1);
    half4 _962 = __3__36__0__0__g_diffuseResult.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    half4 _975 = __3__36__0__0__g_diffuseResult.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _989 = __3__36__0__0__g_specularResult.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _996 = __3__36__0__0__g_specularResult.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1006 = __3__36__0__0__g_specularResult.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1016 = __3__36__0__0__g_specularResult.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1033 = ((uint)((int)(_119) + (int)(-27)) < (uint)2) || ((_119 == 26) || (((uint)((int)(_119) + (int)(-105)) < (uint)2) || _188));
    _1035 = (_111 * 2.0f) + -1.0f;
    _1037 = 1.0f - (_112 * 2.0f);
    _1073 = mad((_invViewProjRelative[3].z), _122, mad((_invViewProjRelative[3].y), _1037, ((_invViewProjRelative[3].x) * _1035))) + (_invViewProjRelative[3].w);
    _1074 = (mad((_invViewProjRelative[0].z), _122, mad((_invViewProjRelative[0].y), _1037, ((_invViewProjRelative[0].x) * _1035))) + (_invViewProjRelative[0].w)) / _1073;
    _1075 = (mad((_invViewProjRelative[1].z), _122, mad((_invViewProjRelative[1].y), _1037, ((_invViewProjRelative[1].x) * _1035))) + (_invViewProjRelative[1].w)) / _1073;
    _1076 = (mad((_invViewProjRelative[2].z), _122, mad((_invViewProjRelative[2].y), _1037, ((_invViewProjRelative[2].x) * _1035))) + (_invViewProjRelative[2].w)) / _1073;
    _1078 = rsqrt(dot(float3(_1074, _1075, _1076), float3(_1074, _1075, _1076)));  // [sem: invLength]
    _1079 = _1078 * _1074;
    _1080 = _1078 * _1075;
    _1081 = _1078 * _1076;
    _1082 = (_119 == 33);
    _1084 = (_119 == 54);
    _1088 = (_119 == 55);
    if (((_209 == 64) || (_1084 || (_1082 || _677))) || (_1088 || _1033)) {
      _1093 = __3__36__0__0__g_character.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_character_load]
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
    if (!_1082) {
      if (_1084) {
        if ((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 112) == 0) {
          _1145 = 52;
          _1146 = _522;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
        } else {
          _1121 = (uint)((_1101 * 255.0f) + 0.5f);
          _1123 = ((uint)((uint)(_1121)) >> 4) & 7;
          if (!(_1123 == 0)) {
            _1130 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1123) + (int)(1)))];
            _1136 = min((1.0f - _1130.y), _1130.x);
            _1137 = (((float)((uint)((uint)(_1121 & 15)))) * 0.06666667f);
            _1138 = _1130.y;
            _1139 = _1130.x;
          } else {
            _1136 = 0.0f;
            _1137 = 0.0f;
            _1138 = 0.0f;
            _1139 = 0.0f;
          }
          _1145 = _119;
          _1146 = (half)(half(_effectiveMetallicForVelvet * _1139));
          _1147 = _1136;
          _1148 = _1137;
          _1149 = _1138;
          _1150 = _1139;
        }
      } else {
        if (_1088) {
          if ((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 127) == 0) {
            _1145 = 52;
            _1146 = _522;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
          } else {
            _1145 = 55;
            _1146 = _522;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
          }
        } else {
          _1145 = _119;
          _1146 = _522;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
        }
      }
    } else {
      _1121 = (uint)((_1101 * 255.0f) + 0.5f);
      _1123 = ((uint)((uint)(_1121)) >> 4) & 7;
      if (!(_1123 == 0)) {
        _1130 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1123) + (int)(1)))];
        _1136 = min((1.0f - _1130.y), _1130.x);
        _1137 = (((float)((uint)((uint)(_1121 & 15)))) * 0.06666667f);
        _1138 = _1130.y;
        _1139 = _1130.x;
      } else {
        _1136 = 0.0f;
        _1137 = 0.0f;
        _1138 = 0.0f;
        _1139 = 0.0f;
      }
      _1145 = _119;
      _1146 = (half)(half(_effectiveMetallicForVelvet * _1139));
      _1147 = _1136;
      _1148 = _1137;
      _1149 = _1138;
      _1150 = _1139;
    }
    _1152 = ((_1145 & 126) == 66);
    _1153 = (_1145 == 53);
    _1154 = _1153 || _1152;
    if (_1154) {
      _1160 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
      _1163 = float(_1146);
      if (_1153 || (_1145 == 67)) {
        if (!(_1163 > (frac(frac(dot(float2(((_1160 * 32.665f) + _104), ((_1160 * 11.815f) + _105)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1153) {
            _1188 = 1.0f;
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
            _1222 = (_1210 * _1207);
            _1223 = (_1210 * _1208);
            _1224 = (_1210 * _1196);
            _1225 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1237 = (half)(saturate((half)(_279 + 0.15002441h)));
              } else {
                _1237 = _279;
              }
            } else {
              _1237 = _279;
            }
            _1238 = float(_1237);
            _1239 = float(_309);
            _1240 = float(_310);
            _1241 = float(_311);
            _1242 = -0.0f - _1079;
            _1243 = -0.0f - _1080;
            _1244 = -0.0f - _1081;
            _1259 = (((asfloat(_globalLightParams.z) * _1238) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
            _1260 = dot(float3(_1222, _1223, _1224), float3(_1242, _1243, _1244));
            _1264 = _1242 - (_1260 * _1222);
            _1265 = _1243 - (_1260 * _1223);
            _1266 = _1244 - (_1260 * _1224);
            _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
            _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
            _1279 = _1238 * _1238;
            _1283 = saturate(_variableRateShadingParams.z * _1279);  // [sem: expr_sat]
            _1286 = saturate(_variableRateShadingParams.w * _1279);  // [sem: expr_sat]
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
            _1336 = _1293 - (_debugNormal.y * _1259);
            _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
            _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
            _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
            _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1222, _1223, _1224))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            _1399 = min(0.99f, _1388.x);
            _1400 = min(0.99f, _1391.x);
            _1401 = min(0.99f, _1394.x);
            _1402 = min(0.99f, _1388.y);
            _1403 = min(0.99f, _1391.y);
            _1404 = min(0.99f, _1394.y);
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
            _1593 = _1225;
            _1594 = _1222;
            _1595 = _1223;
            _1596 = _1224;
            _1597 = _1145;
            _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
            _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
            _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
          } else {
            if (_1152) {
              _1215 = _1163;
              _1216 = ((_1099 * 2.0f) + -1.0f);
              _1217 = ((_1100 * 2.0f) + -1.0f);
              _1218 = ((_1101 * 2.0f) + -1.0f);
              _1219 = 0.0h;
              _1221 = _1215;
              _1222 = _1216;
              _1223 = _1217;
              _1224 = _1218;
              _1225 = _1219;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1237 = (half)(saturate((half)(_279 + 0.15002441h)));
                } else {
                  _1237 = _279;
                }
              } else {
                _1237 = _279;
              }
              _1238 = float(_1237);
              _1239 = float(_309);
              _1240 = float(_310);
              _1241 = float(_311);
              _1242 = -0.0f - _1079;
              _1243 = -0.0f - _1080;
              _1244 = -0.0f - _1081;
              _1259 = _bevelParams.y;
              _1260 = dot(float3(_1222, _1223, _1224), float3(_1242, _1243, _1244));
              _1264 = _1242 - (_1260 * _1222);
              _1265 = _1243 - (_1260 * _1223);
              _1266 = _1244 - (_1260 * _1224);
              _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
              _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
              _1279 = _1238 * _1238;
              _1283 = saturate(_variableRateShadingParams.z * _1279);  // [sem: expr_sat]
              _1286 = saturate(_variableRateShadingParams.w * _1279);  // [sem: expr_sat]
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
              _1336 = _1293 - (_debugNormal.y * _1259);
              _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
              _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
              _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
              _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
              _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1222, _1223, _1224))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
              _1399 = min(0.99f, _1388.x);
              _1400 = min(0.99f, _1391.x);
              _1401 = min(0.99f, _1394.x);
              _1402 = min(0.99f, _1388.y);
              _1403 = min(0.99f, _1391.y);
              _1404 = min(0.99f, _1394.y);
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
              _1593 = _1225;
              _1594 = _1222;
              _1595 = _1223;
              _1596 = _1224;
              _1597 = _1145;
              _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
              _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
              _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
            } else {
              _1178 = _1163;
              _1179 = 0.0h;
              _1215 = _1178;
              _1216 = _733;
              _1217 = _734;
              _1218 = _735;
              _1219 = _1179;
              _1221 = _1215;
              _1222 = _1216;
              _1223 = _1217;
              _1224 = _1218;
              _1225 = _1219;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1237 = (half)(saturate((half)(_279 + 0.15002441h)));
                } else {
                  _1237 = _279;
                }
              } else {
                _1237 = _279;
              }
              _1238 = float(_1237);
              _1239 = float(_309);
              _1240 = float(_310);
              _1241 = float(_311);
              _1242 = -0.0f - _1079;
              _1243 = -0.0f - _1080;
              _1244 = -0.0f - _1081;
              _1259 = _bevelParams.y;
              _1260 = dot(float3(_1222, _1223, _1224), float3(_1242, _1243, _1244));
              _1264 = _1242 - (_1260 * _1222);
              _1265 = _1243 - (_1260 * _1223);
              _1266 = _1244 - (_1260 * _1224);
              _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
              _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
              _1279 = _1238 * _1238;
              _1283 = saturate(_variableRateShadingParams.z * _1279);  // [sem: expr_sat]
              _1286 = saturate(_variableRateShadingParams.w * _1279);  // [sem: expr_sat]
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
              _1336 = _1293 - (_debugNormal.y * _1259);
              _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
              _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
              _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
              _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
              _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1222, _1223, _1224))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
              _1399 = min(0.99f, _1388.x);
              _1400 = min(0.99f, _1391.x);
              _1401 = min(0.99f, _1394.x);
              _1402 = min(0.99f, _1388.y);
              _1403 = min(0.99f, _1391.y);
              _1404 = min(0.99f, _1394.y);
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
              _1593 = _1225;
              _1594 = _1222;
              _1595 = _1223;
              _1596 = _1224;
              _1597 = _1145;
              _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
              _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
              _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
            }
          }
        } else {
          _1592 = _1163;
          _1593 = 0.0h;
          _1594 = _733;
          _1595 = _734;
          _1596 = _735;
          _1597 = 52;
          _1598 = 0.0f;
          _1599 = 0.0f;
          _1600 = 0.0f;
        }
      } else {
        if (_1152) {
          _1215 = _1163;
          _1216 = ((_1099 * 2.0f) + -1.0f);
          _1217 = ((_1100 * 2.0f) + -1.0f);
          _1218 = ((_1101 * 2.0f) + -1.0f);
          _1219 = 0.0h;
          _1221 = _1215;
          _1222 = _1216;
          _1223 = _1217;
          _1224 = _1218;
          _1225 = _1219;
          if (!(_renderParams.z > 0.0f)) {
            if (!(_renderParams2.y > 0.0f)) {
              _1237 = (half)(saturate((half)(_279 + 0.15002441h)));
            } else {
              _1237 = _279;
            }
          } else {
            _1237 = _279;
          }
          _1238 = float(_1237);
          _1239 = float(_309);
          _1240 = float(_310);
          _1241 = float(_311);
          _1242 = -0.0f - _1079;
          _1243 = -0.0f - _1080;
          _1244 = -0.0f - _1081;
          if (_1153) {
            _1259 = (((asfloat(_globalLightParams.z) * _1238) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
          } else {
            _1259 = _bevelParams.y;
          }
          _1260 = dot(float3(_1222, _1223, _1224), float3(_1242, _1243, _1244));
          _1264 = _1242 - (_1260 * _1222);
          _1265 = _1243 - (_1260 * _1223);
          _1266 = _1244 - (_1260 * _1224);
          _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
          _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
          _1279 = _1238 * _1238;
          _1283 = saturate(_variableRateShadingParams.z * _1279);  // [sem: expr_sat]
          _1286 = saturate(_variableRateShadingParams.w * _1279);  // [sem: expr_sat]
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
          _1336 = _1293 - (_debugNormal.y * _1259);
          _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
          _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
          _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
          _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
          _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1222, _1223, _1224))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
          _1399 = min(0.99f, _1388.x);
          _1400 = min(0.99f, _1391.x);
          _1401 = min(0.99f, _1394.x);
          _1402 = min(0.99f, _1388.y);
          _1403 = min(0.99f, _1391.y);
          _1404 = min(0.99f, _1394.y);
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
          _1593 = _1225;
          _1594 = _1222;
          _1595 = _1223;
          _1596 = _1224;
          _1597 = _1145;
          _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
          _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
          _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
        } else {
          _1178 = _1163;
          _1179 = 0.0h;
          if (_1153) {
            _1188 = _1178;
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
            _1222 = (_1210 * _1207);
            _1223 = (_1210 * _1208);
            _1224 = (_1210 * _1196);
            _1225 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1237 = (half)(saturate((half)(_279 + 0.15002441h)));
              } else {
                _1237 = _279;
              }
            } else {
              _1237 = _279;
            }
            _1238 = float(_1237);
            _1239 = float(_309);
            _1240 = float(_310);
            _1241 = float(_311);
            _1242 = -0.0f - _1079;
            _1243 = -0.0f - _1080;
            _1244 = -0.0f - _1081;
            _1259 = (((asfloat(_globalLightParams.z) * _1238) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
            _1260 = dot(float3(_1222, _1223, _1224), float3(_1242, _1243, _1244));
            _1264 = _1242 - (_1260 * _1222);
            _1265 = _1243 - (_1260 * _1223);
            _1266 = _1244 - (_1260 * _1224);
            _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
            _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
            _1279 = _1238 * _1238;
            _1283 = saturate(_variableRateShadingParams.z * _1279);  // [sem: expr_sat]
            _1286 = saturate(_variableRateShadingParams.w * _1279);  // [sem: expr_sat]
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
            _1336 = _1293 - (_debugNormal.y * _1259);
            _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
            _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
            _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
            _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1222, _1223, _1224))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            _1399 = min(0.99f, _1388.x);
            _1400 = min(0.99f, _1391.x);
            _1401 = min(0.99f, _1394.x);
            _1402 = min(0.99f, _1388.y);
            _1403 = min(0.99f, _1391.y);
            _1404 = min(0.99f, _1394.y);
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
            _1593 = _1225;
            _1594 = _1222;
            _1595 = _1223;
            _1596 = _1224;
            _1597 = _1145;
            _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
            _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
            _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
          } else {
            _1215 = _1178;
            _1216 = _733;
            _1217 = _734;
            _1218 = _735;
            _1219 = _1179;
            _1221 = _1215;
            _1222 = _1216;
            _1223 = _1217;
            _1224 = _1218;
            _1225 = _1219;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1237 = (half)(saturate((half)(_279 + 0.15002441h)));
              } else {
                _1237 = _279;
              }
            } else {
              _1237 = _279;
            }
            _1238 = float(_1237);
            _1239 = float(_309);
            _1240 = float(_310);
            _1241 = float(_311);
            _1242 = -0.0f - _1079;
            _1243 = -0.0f - _1080;
            _1244 = -0.0f - _1081;
            _1259 = _bevelParams.y;
            _1260 = dot(float3(_1222, _1223, _1224), float3(_1242, _1243, _1244));
            _1264 = _1242 - (_1260 * _1222);
            _1265 = _1243 - (_1260 * _1223);
            _1266 = _1244 - (_1260 * _1224);
            _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
            _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
            _1279 = _1238 * _1238;
            _1283 = saturate(_variableRateShadingParams.z * _1279);  // [sem: expr_sat]
            _1286 = saturate(_variableRateShadingParams.w * _1279);  // [sem: expr_sat]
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
            _1336 = _1293 - (_debugNormal.y * _1259);
            _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
            _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
            _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
            _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
            _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1222, _1223, _1224))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
            _1399 = min(0.99f, _1388.x);
            _1400 = min(0.99f, _1391.x);
            _1401 = min(0.99f, _1394.x);
            _1402 = min(0.99f, _1388.y);
            _1403 = min(0.99f, _1391.y);
            _1404 = min(0.99f, _1394.y);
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
            _1593 = _1225;
            _1594 = _1222;
            _1595 = _1223;
            _1596 = _1224;
            _1597 = _1145;
            _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
            _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
            _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
          }
        }
      }
    } else {
      _1178 = 0.0f;
      _1179 = _1146;
      if (_1153) {
        _1188 = _1178;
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
        _1222 = (_1210 * _1207);
        _1223 = (_1210 * _1208);
        _1224 = (_1210 * _1196);
        _1225 = 0.0h;
        if (!(_renderParams.z > 0.0f)) {
          if (!(_renderParams2.y > 0.0f)) {
            _1237 = (half)(saturate((half)(_279 + 0.15002441h)));
          } else {
            _1237 = _279;
          }
        } else {
          _1237 = _279;
        }
        _1238 = float(_1237);
        _1239 = float(_309);
        _1240 = float(_310);
        _1241 = float(_311);
        _1242 = -0.0f - _1079;
        _1243 = -0.0f - _1080;
        _1244 = -0.0f - _1081;
        _1259 = (((asfloat(_globalLightParams.z) * _1238) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
        _1260 = dot(float3(_1222, _1223, _1224), float3(_1242, _1243, _1244));
        _1264 = _1242 - (_1260 * _1222);
        _1265 = _1243 - (_1260 * _1223);
        _1266 = _1244 - (_1260 * _1224);
        _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
        _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
        _1279 = _1238 * _1238;
        _1283 = saturate(_variableRateShadingParams.z * _1279);  // [sem: expr_sat]
        _1286 = saturate(_variableRateShadingParams.w * _1279);  // [sem: expr_sat]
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
        _1336 = _1293 - (_debugNormal.y * _1259);
        _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
        _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
        _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
        _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
        _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1222, _1223, _1224))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
        _1399 = min(0.99f, _1388.x);
        _1400 = min(0.99f, _1391.x);
        _1401 = min(0.99f, _1394.x);
        _1402 = min(0.99f, _1388.y);
        _1403 = min(0.99f, _1391.y);
        _1404 = min(0.99f, _1394.y);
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
        _1593 = _1225;
        _1594 = _1222;
        _1595 = _1223;
        _1596 = _1224;
        _1597 = _1145;
        _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
        _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
        _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
      } else {
        _1215 = _1178;
        _1216 = _733;
        _1217 = _734;
        _1218 = _735;
        _1219 = _1179;
        _1592 = _1215;
        _1593 = _1219;
        _1594 = _1216;
        _1595 = _1217;
        _1596 = _1218;
        _1597 = _1145;
        _1598 = 0.0f;
        _1599 = 0.0f;
        _1600 = 0.0f;
      }
    }
    _1607 = -0.0f - min(0.0f, (-0.0f - ((((float(_937.x) * _932) + (float(_948.x) * _933)) + (float(_962.x) * _934)) + (float(_975.x) * _935))));
    _1608 = -0.0f - min(0.0f, (-0.0f - ((((float(_937.y) * _932) + (float(_948.y) * _933)) + (float(_962.y) * _934)) + (float(_975.y) * _935))));
    _1609 = -0.0f - min(0.0f, (-0.0f - ((((float(_937.z) * _932) + (float(_948.z) * _933)) + (float(_962.z) * _934)) + (float(_975.z) * _935))));
    half2 _1611 = __3__36__0__0__g_sceneAO.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1618 = __3__36__0__0__g_sceneAO.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1627 = __3__36__0__0__g_sceneAO.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1636 = __3__36__0__0__g_sceneAO.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1643 = (((float(_1618.x) * _933) + (float(_1611.x) * _932)) + (float(_1627.x) * _934)) + (float(_1636.x) * _935);
    if ((uint)_1597 > (uint)11) {
      _1650 = ((uint)_1597 < (uint)19);
      if (!((uint)_1597 < (uint)20)) {
        _1653 = _1650;
        _1656 = _1653;
        _1657 = (_1597 == 107);
      } else {
        _1656 = _1650;
        _1657 = true;
      }
    } else {
      if (!((uint)_1597 > (uint)10)) {
        _1653 = false;
        _1656 = _1653;
        _1657 = (_1597 == 107);
      } else {
        _1656 = false;
        _1657 = true;
      }
    }
    _1662 = (_1597 == 65);
    _1663 = _1662 || (_1656 || ((_1597 == 96) || _1657));
    _1666 = select(_1663, float(_1593), 0.0f);
    _1668 = ((uint)(_1597 & 24) > (uint)23);
    if (_1668) {
      _1670 = (_1597 == 29);
      if (_1670) {
        _1675 = float(saturate(_279));
      } else {
        _1675 = 0.0f;
      }
      _1677 = (uint)((half)(_278 * 255.0h));
      if (_187) {
        _1686 = select(((_1677 & 128) != 0), 1.0f, 0.0f);
        _1687 = (((float)((uint)((uint)(_1677 & 127)))) * 0.007874016f);
      } else {
        _1686 = 0.0f;
        _1687 = 0.0f;
      }
      _1688 = half(_1687);
      _1692 = (_1688 > 0.99902344h);
      _1697 = _1688;
      _1698 = (half)(select(((_1597 == 24) || _1670), 0.010002136f, _279));
      _1699 = (half)(select(_1692, 1.0f, _309));
      _1700 = (half)(select(_1692, 1.0f, _310));
      _1701 = (half)(select(_1692, 1.0f, _311));
      _1702 = _1686;
      _1703 = _1675;
    } else {
      _1697 = (half)(select(_1663, 0.0f, _1593));
      _1698 = _279;
      _1699 = _309;
      _1700 = _310;
      _1701 = _311;
      _1702 = 0.0f;
      _1703 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1699), float(_1700), float(_1701));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1699 = half(_rndx_fscColor.x);
      _1700 = half(_rndx_fscColor.y);
      _1701 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1704 = _1597 & -2;
    _1705 = (_1704 == 66);
    _1706 = (_1597 == 53);
    _1707 = _1706 || _1705;
    _1708 = -0.0f - _1079;
    _1709 = -0.0f - _1080;
    _1710 = -0.0f - _1081;
    _1711 = dot(float3(_1708, _1709, _1710), float3(_733, _734, _735));
    if (_1707) {
      _1715 = abs(_1711);
    } else {
      _1715 = _1711;
    }
    _1716 = saturate(_1715);  // [sem: _1715_sat]
    _1717 = _117.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1718 = (_1717 == 0);
    if (_1718) {
      if ((uint)_119 > (uint)51) {
        if (!(((_117.x & 125) == 105) || ((uint)_119 < (uint)68))) {
          _1738 = (_119 == 98);
        } else {
          _1738 = true;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              _1738 = (_119 == 98);
            } else {
              _1738 = true;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              _1738 = (_119 == 98);
            } else {
              _1738 = true;
            }
          }
        } else {
          _1738 = (_119 == 98);
        }
      }
    } else {
      _1738 = true;
    }
    [branch]
    if (_1668) {
      _1747 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_101, _103, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1747 = _114.x;
    }
    _1775 = mad((_projToPrevProj[3].z), _1747, mad((_projToPrevProj[3].y), _1037, ((_projToPrevProj[3].x) * _1035))) + (_projToPrevProj[3].w);
    if (_1738) {
      _1782 = __3__36__0__0__g_velocity.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1788 = (_1782.x * 2.0f);
      _1789 = (_1782.y * 2.0f);
    } else {
      _1788 = (((mad((_projToPrevProj[0].z), _1747, mad((_projToPrevProj[0].y), _1037, ((_projToPrevProj[0].x) * _1035))) + (_projToPrevProj[0].w)) / _1775) - _1035);
      _1789 = (((mad((_projToPrevProj[1].z), _1747, mad((_projToPrevProj[1].y), _1037, ((_projToPrevProj[1].x) * _1035))) + (_projToPrevProj[1].w)) / _1775) - _1037);
    }
    _1791 = _nearFarProj.x / max(1e-07f, _1747);
    _1792 = _1788 * 0.5f;
    _1793 = _1789 * 0.5f;
    _1794 = _1792 + _111;
    _1795 = _112 - _1793;
    _1803 = select((((_1794 < 0.0f) || (_1794 > 1.0f)) || ((_1795 < 0.0f) || (_1795 > 1.0f))), 1.0f, 0.0f);
    _1809 = (_bufferSizeAndInvSize.x * _1794) + -0.5f;
    _1810 = (_bufferSizeAndInvSize.y * _1795) + -0.5f;
    _1813 = (int)(floor(_1809));
    _1814 = (int)(floor(_1810));
    _1815 = (float)((int)(_1813));
    _1816 = (float)((int)(_1814));
    _1821 = (_1815 + 0.5f) * _bufferSizeAndInvSize.z;
    _1822 = (_1816 + 0.5f) * _bufferSizeAndInvSize.w;
    _1824 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1821, _1822));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1847 = mad(((uint)((uint)(_1824.w)) >> 24), 16777216, mad(((uint)((uint)(_1824.z)) >> 24), 65536, mad(((uint)((uint)(_1824.y)) >> 24), 256, ((uint)((uint)(_1824.x)) >> 24))));
    if (_1718) {
      if ((uint)_119 > (uint)51) {
        if (!((_119 == 98) || (((_117.x & 125) == 105) || ((uint)_119 < (uint)68)))) {
          _1877 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1877 = 0.0f;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              _1877 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1877 = 0.0f;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              _1877 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1877 = 0.0f;
            }
          }
        } else {
          _1877 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1877 = 0.0f;
    }
    _1885 = _screenPercentage.x * 2.0f;
    _1886 = _1885 * abs(_111 + -0.5f);
    _1887 = _screenPercentage.y * 2.0f;
    _1888 = _1887 * abs(_112 + -0.5f);
    _1892 = sqrt(dot(float2(_1886, _1888), float2(_1886, _1888)) + 1.0f) * _1791;
    _1909 = _1885 * abs(_1794 + -0.5f);
    _1910 = _1887 * abs(_1795 + -0.5f);
    _1913 = sqrt(dot(float2(_1909, _1910), float2(_1909, _1910)) + 1.0f);
    _1928 = _640 || ((uint)((int)(_1597) + (int)(-97)) < (uint)2);
    _1930 = _1791 * _1791;
    _1932 = (_1930 * select(_1928, 0.5f, 0.2f)) + 1.0f;
    _1936 = ((uint)((int)(_1597) + (int)(-52)) < (uint)16);
    if (_1936) {
      _1955 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1955 = 50.0f;
    }
    _1961 = select(_1936, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1791 + -1.0f))));
    _1966 = max(0.0f, (abs(_1892 - (_1913 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1824.x & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1967 = max(0.0f, (abs(_1892 - (_1913 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1824.y & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1968 = max(0.0f, (abs(_1892 - (_1913 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1824.z & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1969 = max(0.0f, (abs(_1892 - (_1913 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1824.w & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1970 = _1966 * _1966;
    _1971 = _1967 * _1967;
    _1972 = _1968 * _1968;
    _1973 = _1969 * _1969;
    _1975 = (-1.442695f / ((_1930 * 0.1f) + 1.0f)) * select(_1928, 0.2f, _1955);
    _1988 = select((_1970 > _1932), 0.0f, exp2(_1975 * _1970));
    _1989 = select((_1971 > _1932), 0.0f, exp2(_1971 * _1975));
    _1990 = select((_1972 > _1932), 0.0f, exp2(_1972 * _1975));
    _1991 = select((_1973 > _1932), 0.0f, exp2(_1973 * _1975));
    if (!_1668) {
      _1993 = _1847 & 127;
      _1994 = _1847 & 32512;
      _1995 = _1847 & 8323072;
      _1996 = _1847 & 2130706432;
      _2018 = ((uint)((int)(_1993) + (int)(-52)) < (uint)16);
      _2020 = ((uint)((uint)(_1847)) >> 8) & 127;
      _2022 = ((uint)((int)(_2020) + (int)(-52)) < (uint)16);
      _2024 = ((uint)((uint)(_1847)) >> 16) & 127;
      _2026 = ((uint)((int)(_2024) + (int)(-52)) < (uint)16);
      _2028 = ((uint)((uint)(_1847)) >> 24) & 127;
      _2030 = ((uint)((int)(_2028) + (int)(-52)) < (uint)16);
      _2043 = ((uint)((int)(_119) + (int)(-52)) < (uint)16);
      _2045 = (_1717 != 0) || _2043;
      _2054 = (_1597 == 6);
      _2076 = ((uint)((int)(_1597) + (int)(-105)) < (uint)3);
      _2134 = (_1988 * ((float)((bool)((_677 || ((_1993 != 53) && ((_1847 & 126) != 66))) && (!((_2045 ^ (((_1847 & 128) != 0) || _2018)) || ((_2054 ^ (_1993 == 6)) || ((_2043 ^ _2018) || (_2076 ^ ((_1993 == 107) || ((uint)((int)(_1993) + (int)(-105)) < (uint)2)))))))))));
      _2135 = (_1989 * ((float)((bool)((_677 || ((_1994 != 13568) && ((_1847 & 32256) != 16896))) && (!((_2045 ^ (((_1847 & 32768) != 0) || _2022)) || ((_2054 ^ (_1994 == 1536)) || ((_2043 ^ _2022) || (_2076 ^ (((_1847 & 32000) == 26880) || (_1994 == 27136)))))))))));
      _2136 = (_1990 * ((float)((bool)((_677 || ((_1995 != 3473408) && ((_1847 & 8257536) != 4325376))) && (!((_2045 ^ (((_1847 & 8388608) != 0) || _2026)) || ((_2054 ^ (_1995 == 393216)) || ((_2043 ^ _2026) || (_2076 ^ (((_1847 & 8192000) == 6881280) || (_1995 == 6946816)))))))))));
      _2137 = (_1991 * ((float)((bool)((_677 || ((_1996 != 889192448) && ((_1847 & 2113929216) != 1107296256))) && (!((_2045 ^ (((int)_1847 < (int)0) || _2030)) || ((_2054 ^ (_1996 == 100663296)) || ((_2043 ^ _2030) || (_2076 ^ (((_1847 & 2097152000) == 1761607680) || (_1996 == 1778384896)))))))))));
      _2138 = ((int)(uint)((int)(((_1996 == 671088640) || ((uint)((int)(_2028) + (int)(-12)) < (uint)9)) || (((_1995 == 2621440) || ((uint)((int)(_2024) + (int)(-12)) < (uint)9)) || (((_1993 == 40) || ((uint)((int)(_1993) + (int)(-12)) < (uint)9)) || ((_1994 == 10240) || ((uint)((int)(_2020) + (int)(-12)) < (uint)9)))))));
    } else {
      _2134 = _1988;
      _2135 = _1989;
      _2136 = _1990;
      _2137 = _1991;
      _2138 = 0;
    }
    _2140 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1821, _1822));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2159 = min(1.0f, ((((float)((uint)((uint)(_2140.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2160 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2161 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2163 = rsqrt(dot(float3(_2159, _2160, _2161), float3(_2159, _2160, _2161)));  // [sem: invLength]
    _2168 = saturate(dot(float3(_733, _734, _735), float3((_2163 * _2159), (_2163 * _2160), (_2163 * _2161))));  // [sem: expr_sat]
    _2183 = min(1.0f, ((((float)((uint)((uint)(_2140.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2184 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2185 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2187 = rsqrt(dot(float3(_2183, _2184, _2185), float3(_2183, _2184, _2185)));  // [sem: invLength]
    _2192 = saturate(dot(float3(_733, _734, _735), float3((_2187 * _2183), (_2187 * _2184), (_2187 * _2185))));  // [sem: expr_sat]
    _2207 = min(1.0f, ((((float)((uint)((uint)(_2140.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2208 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2209 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2211 = rsqrt(dot(float3(_2207, _2208, _2209), float3(_2207, _2208, _2209)));  // [sem: invLength]
    _2216 = saturate(dot(float3(_733, _734, _735), float3((_2211 * _2207), (_2211 * _2208), (_2211 * _2209))));  // [sem: expr_sat]
    _2231 = min(1.0f, ((((float)((uint)((uint)(_2140.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2232 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2233 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2235 = rsqrt(dot(float3(_2231, _2232, _2233), float3(_2231, _2232, _2233)));  // [sem: invLength]
    _2240 = saturate(dot(float3(_733, _734, _735), float3((_2235 * _2231), (_2235 * _2232), (_2235 * _2233))));  // [sem: expr_sat]
    _2243 = select((_1706 || (_1705 || _1928)), 0.01f, 1.0f);
    _2260 = _1809 - _1815;
    _2261 = _1810 - _1816;
    _2262 = 1.0f - _2260;
    _2263 = 1.0f - _2261;
    _2268 = (_2262 * _2261) * _2134;
    _2270 = (_2261 * _2260) * _2135;
    _2272 = (_2263 * _2260) * _2136;
    _2274 = (_2263 * _2262) * _2137;
    _2276 = saturate(select(_1668, 1.0f, (pow(_2216, _2243))) * _2268);  // [sem: expr_sat]
    _2277 = saturate(select(_1668, 1.0f, (pow(_2240, _2243))) * _2270);  // [sem: expr_sat]
    _2278 = saturate(select(_1668, 1.0f, (pow(_2192, _2243))) * _2272);  // [sem: expr_sat]
    _2279 = saturate(select(_1668, 1.0f, (pow(_2168, _2243))) * _2274);  // [sem: expr_sat]
    _2282 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2283 = WaveReadLaneFirst(_2282);
    [branch]
    if (!(_2283 == 0)) {
      _2291 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_101) >> 5), ((int)(_103) >> 5), 0)))).x) & 4;
      _2293 = (uint)((uint)(_2291)) >> 2;
      if (!(_2291 == 0)) {
        _2301 = max((saturate(dot(float3(_1607, _1608, _1609), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1803);
        _2302 = _2293;
      } else {
        _2301 = _1803;
        _2302 = _2293;
      }
    } else {
      _2301 = _1803;
      _2302 = 0;
    }
    // [sem: expr_sat]
    _2312 = saturate(max(_2301, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _2313 = (uint)((uint)(_1814)) + (uint)(1);
    half4 _2315 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1813, _2313, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2320 = (uint)((uint)(_1813)) + (uint)(1);
    half4 _2321 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2320, _2313, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2326 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2320, _1814, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2331 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1813, _1814, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2336 = dot(float4(_2276, _2277, _2278, _2279), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2345 = saturate(dot(float4(_2276, _2277, _2278, _2279), float4(float(_2315.w), float(_2321.w), float(_2326.w), float(_2331.w))) * (1.0f / max(1.0f, _2336)));
    _2350 = sqrt((_1789 * _1789) + (_1788 * _1788)) * 50.0f;
    if (_1936) {
      _2359 = saturate(1.0f - _2350);  // [sem: expr_sat]
    } else {
      _2359 = (1.0f - (saturate(_2350) * 0.5f));  // [sem: expr_sat]
    }
    _2363 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _2366 = min(31.0f, ((_2359 * 15.0f) * _2363));
    _2367 = (_1597 == 29);
    if (_2367) {
      _2371 = min(2.0f, _2366);
    } else {
      _2371 = _2366;
    }
    _2372 = (_1597 == 24);
    _2373 = select(_2372, 1.0f, _2345);
    _2376 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_111, _112), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2381 = saturate(_2376.w);  // [sem: expr_sat]
    _2384 = 1.0f / max(1e-06f, _2336);
    _2386 = _2384 * _2276;
    _2387 = _2384 * _2277;
    _2388 = _2384 * _2278;
    _2389 = _2384 * _2279;
    if (!((_2384 * _2336) == 0.0f)) {
      // [sem: expr_sat]
      _2404 = saturate(saturate(max(_2312, (1.0f / ((saturate((_2373 * _2373) * 4.0f) * _2371) + 1.0f))) + _renderParams.z));
    } else {
      _2404 = 1.0f;  // [sem: expr_sat]
    }
    _2446 = 1.0f / _exposure4.x;
    _2463 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2389 * float(_2331.x)) + ((_2388 * float(_2326.x)) + ((_2386 * float(_2315.x)) + (_2387 * float(_2321.x))))))) * _exposure4.y)))));
    _2464 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2389 * float(_2331.y)) + ((_2388 * float(_2326.y)) + ((_2386 * float(_2315.y)) + (_2387 * float(_2321.y))))))) * _exposure4.y)))));
    _2465 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2389 * float(_2331.z)) + ((_2388 * float(_2326.z)) + ((_2386 * float(_2315.z)) + (_2387 * float(_2321.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1705) {
        _2496 = _2463;
        _2497 = _2464;
        _2498 = _2465;
        _2499 = _2404;
        _2503 = _2496;
        _2504 = _2497;
        _2505 = _2498;
        _2506 = _2499;
        _2507 = saturate(_2345 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1706) {
          _2470 = dot(float3(_2463, _2464, _2465), float3(0.212671f, 0.71516f, 0.072169f));
          _2486 = ((min(_2470, _2376.y) / max(1e-06f, _2470)) * _2381) + saturate(1.0f - _2381);
          _2491 = saturate(((_2381 * 0.5f) * saturate(((_2376.x - _2470) * 2.0f) / max(1e-06f, _2376.x))) + _2404);  // [sem: expr_sat]
          _2492 = (_2486 * _2463);
          _2493 = (_2486 * _2464);
          _2494 = (_2486 * _2465);
        } else {
          _2491 = _2404;  // [sem: expr_sat]
          _2492 = _2463;
          _2493 = _2464;
          _2494 = _2465;
        }
        if (!_2372) {
          _2496 = _2492;
          _2497 = _2493;
          _2498 = _2494;
          _2499 = _2491;
          _2503 = _2496;
          _2504 = _2497;
          _2505 = _2498;
          _2506 = _2499;
          _2507 = saturate(_2345 + 0.0625f);  // [sem: expr_sat]
        } else {
          _2503 = _2492;
          _2504 = _2493;
          _2505 = _2494;
          _2506 = _2491;
          _2507 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _2491 = _2404;  // [sem: expr_sat]
      _2492 = _2463;
      _2493 = _2464;
      _2494 = _2465;
      if (!_2372) {
        _2496 = _2492;
        _2497 = _2493;
        _2498 = _2494;
        _2499 = _2491;
        _2503 = _2496;
        _2504 = _2497;
        _2505 = _2498;
        _2506 = _2499;
        _2507 = saturate(_2345 + 0.0625f);  // [sem: expr_sat]
      } else {
        _2503 = _2492;
        _2504 = _2493;
        _2505 = _2494;
        _2506 = _2491;
        _2507 = 0.0f;  // [sem: expr_sat]
      }
    }
    _2514 = (_2506 * (_1607 - _2503)) + _2503;
    _2515 = (_2506 * (_1608 - _2504)) + _2504;
    _2516 = (_2506 * (_1609 - _2505)) + _2505;
    __3__38__0__1__g_diffuseResultUAV[int2(_101, _103)] = float4((half)(half(_2514)), (half)(half(_2515)), (half)(half(_2516)), (half)(half(_2507)));
    _2523 = float(_1699);
    _2524 = float(_1700);
    _2525 = float(_1701);
    if (_1597 == 52) {
      _2532 = saturate(((_2524 + _2523) + _2525) * 1.2f);  // [sem: expr_sat]
    } else {
      _2532 = 1.0f;  // [sem: expr_sat]
    }
    _2533 = float(_1697);
    _2539 = (0.7f / min(max(max(max(_2523, _2524), _2525), 0.01f), 0.7f)) * _2532;
    _2549 = (((_2539 * _2523) + -0.04f) * _2533) + 0.04f;
    _2550 = (((_2539 * _2524) + -0.04f) * _2533) + 0.04f;
    _2551 = (((_2539 * _2525) + -0.04f) * _2533) + 0.04f;
    _2552 = select(_1668, 1.0f, ((((float(_1618.y) * _933) + (float(_1611.y) * _932)) + (float(_1627.y) * _934)) + (float(_1636.y) * _935)));
    if (!_1668) {
      _2557 = saturate(1.0f - _1643);  // [sem: expr_sat]
    } else {
      _2557 = 1.0f;  // [sem: expr_sat]
    }
    _2561 = (_1597 == 98) || (_1704 == 96);
    if (!_2561) {
      bool __branch_chain_2562;
      if ((uint)((int)(_1597) + (int)(-105)) < (uint)2) {
        _2569 = _187;
        __branch_chain_2562 = true;
      } else {
        if (!((uint)((int)(_1597) + (int)(-11)) < (uint)9)) {
          _2569 = false;
          __branch_chain_2562 = true;
        } else {
          _2612 = 0.0h;
          _2613 = _1597;
          _2614 = 0.0f;
          _2615 = 0.0f;
          _2616 = 0.0f;
          __branch_chain_2562 = false;
        }
      }
      if (__branch_chain_2562) {
        _2571 = (_1597 == 107) || _2569;
        _2574 = select(_2571, 0.0f, _1697);
        if (_2571 || (!_1662)) {
          if (!(_1597 == 33)) {
            if (_1597 == 54) {
              if (!((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 112) == 0)) {
                _2597 = (uint)((_1101 * 255.0f) + 0.5f);
                _2599 = ((uint)((uint)(_2597)) >> 4) & 7;
                if (!(_2599 == 0)) {
                  _2606 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2599) + (int)(1)))];
                  _2612 = _2574;
                  _2613 = _1597;
                  _2614 = min((1.0f - _2606.y), _2606.x);
                  _2615 = (((float)((uint)((uint)(_2597 & 15)))) * 0.06666667f);
                  _2616 = _2606.x;
                } else {
                  _2612 = _2574;
                  _2613 = _1597;
                  _2614 = 0.0f;
                  _2615 = 0.0f;
                  _2616 = 0.0f;
                }
              } else {
                _2612 = _2574;
                _2613 = 52;
                _2614 = 0.0f;
                _2615 = 0.0f;
                _2616 = 0.0f;
              }
            } else {
              if (_1597 == 55) {
                _2612 = _2574;
                _2613 = select(((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2614 = 0.0f;
                _2615 = 0.0f;
                _2616 = 0.0f;
              } else {
                _2612 = _2574;
                _2613 = _1597;
                _2614 = 0.0f;
                _2615 = 0.0f;
                _2616 = 0.0f;
              }
            }
          } else {
            _2597 = (uint)((_1101 * 255.0f) + 0.5f);
            _2599 = ((uint)((uint)(_2597)) >> 4) & 7;
            if (!(_2599 == 0)) {
              _2606 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2599) + (int)(1)))];
              _2612 = _2574;
              _2613 = _1597;
              _2614 = min((1.0f - _2606.y), _2606.x);
              _2615 = (((float)((uint)((uint)(_2597 & 15)))) * 0.06666667f);
              _2616 = _2606.x;
            } else {
              _2612 = _2574;
              _2613 = _1597;
              _2614 = 0.0f;
              _2615 = 0.0f;
              _2616 = 0.0f;
            }
          }
        } else {
          _2612 = 0.0h;
          _2613 = 65;
          _2614 = 0.0f;
          _2615 = 0.0f;
          _2616 = 0.0f;
        }
      }
    } else {
      _2612 = 0.0h;
      _2613 = _1597;
      _2614 = 0.0f;
      _2615 = 0.0f;
      _2616 = 0.0f;
    }
    _2617 = float(_1698);
    _2618 = max(0.1f, _2617);
    _2622 = (_1076 * _1076) + (_1074 * _1074);
    _2625 = sqrt(_2622 + (_1075 * _1075)) * 2.0f;
    [branch]
    if (_1698 < 0.099975586h) {
      _2634 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x);
    } else {
      _2634 = min(1000.0f, _2625);
    }
    _2638 = _nearFarProj.x / (_2634 + _123);
    _2656 = mad((_projToPrevProj[0].y), _1037, ((_projToPrevProj[0].x) * _1035));
    _2660 = mad((_projToPrevProj[1].y), _1037, ((_projToPrevProj[1].x) * _1035));
    _2664 = mad((_projToPrevProj[3].y), _1037, ((_projToPrevProj[3].x) * _1035));
    _2666 = mad((_projToPrevProj[3].z), _2638, _2664) + (_projToPrevProj[3].w);
    _2674 = mad((_projToPrevProj[3].z), _114.x, _2664) + (_projToPrevProj[3].w);
    _2675 = (mad((_projToPrevProj[0].z), _114.x, _2656) + (_projToPrevProj[0].w)) / _2674;
    _2676 = (mad((_projToPrevProj[1].z), _114.x, _2660) + (_projToPrevProj[1].w)) / _2674;
    _2677 = _2675 - _1035;
    _2678 = _2676 - _1037;
    _2679 = ((mad((_projToPrevProj[0].z), _2638, _2656) + (_projToPrevProj[0].w)) / _2666) - _2675;
    _2680 = ((mad((_projToPrevProj[1].z), _2638, _2660) + (_projToPrevProj[1].w)) / _2666) - _2676;
    _2689 = _2613 & -2;
    _2692 = (_2613 == 29);
    _2694 = select((_2692 || ((_2689 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2552);
    _2695 = _2694 * ((((_996.x * _933) + (_989.x * _932)) + (_1006.x * _934)) + (_1016.x * _935));
    _2696 = _2694 * ((((_996.y * _933) + (_989.y * _932)) + (_1006.y * _934)) + (_1016.y * _935));
    _2697 = _2694 * ((((_996.z * _933) + (_989.z * _932)) + (_1006.z * _934)) + (_1016.z * _935));
    _2698 = float(_2612);
    _2703 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2729 = saturate(saturate(1.0f - (((_2698 * _123) / max(0.001f, _1716)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2703 * 0.075f)) + max(0.02f, _2617)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2698) * 0.75f)));
    if (_2613 == 64) {
      _2738 = ((saturate(_123 * 0.25f) * (_2729 + -0.39990234f)) + 0.39990234f);
    } else {
      _2738 = _2729;
    }
    _2740 = (_2703 * 16.0f) + 16.0f;
    _2746 = select((_2703 > 1.0f), 0.0f, saturate((1.0f / _2740) * (_123 - _2740)));
    if (_2613 == 105) {
      _2757 = 1.0f;
      _2761 = select((_2613 == 65), 0.0f, _2757);
    } else {
      if (!((uint)(_2613 & 24) > (uint)23)) {
        _2757 = select((_2613 == 107), 1.0f, ((_2746 + _2738) - (_2746 * _2738)));
        _2761 = select((_2613 == 65), 0.0f, _2757);
      } else {
        _2761 = 0.0f;
      }
    }
    _2767 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2771 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2761) * _2767)) * saturate(sqrt((_2680 * _2680) + (_2679 * _2679)));
    if ((uint)_2613 > (uint)51) {
      if ((uint)_2613 < (uint)68) {
        if ((_2613 == 53) || (_2689 == 66)) {
          _2785 = max(0.9f, _2618);
        } else {
          _2785 = _2618;
        }
      } else {
        _2785 = _2618;
      }
    } else {
      if (_2689 == 66) {
        _2785 = max(0.9f, _2618);
      } else {
        _2785 = _2618;
      }
    }
    _2786 = _2785 * _2785;
    _2787 = _2786 * _2786;
    _2800 = (((_2787 * _2216) - _2216) * _2216) + 1.0f;
    _2801 = (((_2787 * _2240) - _2240) * _2240) + 1.0f;
    _2802 = (((_2787 * _2192) - _2192) * _2192) + 1.0f;
    _2803 = (((_2787 * _2168) - _2168) * _2168) + 1.0f;
    _2820 = select(_2692, 1.0f, saturate((_2787 / (_2800 * _2800)) * _2216));
    _2821 = select(_2692, 1.0f, saturate((_2787 / (_2801 * _2801)) * _2240));
    _2822 = select(_2692, 1.0f, saturate((_2787 / (_2802 * _2802)) * _2192));
    _2823 = select(_2692, 1.0f, saturate((_2787 / (_2803 * _2803)) * _2168));
    _2843 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2320, _2313, 0))).x) * saturate(_2270)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1813, _2313, 0))).x) * saturate(_2268))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2320, _1814, 0))).x) * saturate(_2272))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1813, _1814, 0))).x) * saturate(_2274));
    _2859 = exp2(log2(saturate(max(((1.0f - _2618) * 0.75f), (1.0f - _1716)))) * 0.1f);
    _2861 = (_2618 * _2618) + 1.001f;
    _2877 = select(_2692, 1.0f, saturate((_2363 * _2363) * exp2(((((_2771 * 40.0f) * ((_2859 + _2861) / (_2861 - _2859))) + 1.0f) * 0.5f) * log2(saturate(_2618 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_2613)) + (uint)(-12))) < (uint)9) || ((_2138 != 0) || (_2613 == 40))) {
      _2891 = ((saturate(_123 * 0.005f) * (_2877 + -1.0f)) + 1.0f);
      _2892 = false;
      _2893 = max(0.25f, _2843);
    } else {
      _2891 = _2877;
      _2892 = true;
      _2893 = _2843;
    }
    _2894 = _1788 - _2677;
    _2895 = _1789 - _2678;
    _2897 = ((uint)((int)((uint)((uint)(_2613)) + (uint)(-52))) < (uint)16);
    if (_2897 || (_1738 && _2892)) {
      _2910 = (31.0f - (saturate(sqrt((_2895 * _2895) + (_2894 * _2894)) * 200.0f) * 24.0f));
    } else {
      _2910 = 63.0f;
    }
    _2915 = (_2618 * 3.0f) * saturate(1.0f - (_2771 * 20.0f));
    if (_2897) {
      _2919 = max(3.0f, _2915);
    } else {
      _2919 = _2915;
    }
    if (_renderParams.z > 0.0f) {
      _2936 = saturate((_2771 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2936 = 0.0f;  // [sem: expr_sat]
    }
    _2937 = max(max(saturate(_2312), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2919, ((_2893 * _2891) * _2910)) + 1.0f)))))), _2936);
    _2939 = ((uint)(_2613 & 24) > (uint)23);
    [branch]
    if (_2939) {
      _2950 = (_bufferSizeAndInvSize.x * ((_2677 * 0.5f) + _111)) + -0.5f;
      _2951 = (_bufferSizeAndInvSize.y * (_112 - (_2678 * 0.5f))) + -0.5f;
      _2954 = (int)(floor(_2950));
      _2955 = (int)(floor(_2951));
      _2956 = (float)((int)(_2954));
      _2957 = (float)((int)(_2955));
      _2958 = _2950 - _2956;
      _2959 = _2951 - _2957;
      _2960 = 1.0f - _2958;
      _2961 = 1.0f - _2959;
      _2962 = _2961 * _2960;
      _2963 = _2961 * _2958;
      _2964 = _2960 * _2959;
      _2965 = _2959 * _2958;
      [branch]
      if (_2692) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2987 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2956 + 0.5f) * _bufferSizeAndInvSize.z), ((_2957 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2994 = mad(_2987.w, 16777216, mad(_2987.z, 65536, mad(_2987.y, 256, _2987.x)));
        // [sem: expr_sat]
        _3023 = saturate(((float)((bool)(((uint)(_2994 & 24) > (uint)23) && ((_2994 & 127) != 24)))) * saturate((_2820 * _2134) * _2964));
        // [sem: expr_sat]
        _3024 = saturate(((float)((bool)(((uint)(_2994 & 6144) > (uint)5888) && ((_2994 & 32512) != 6144)))) * saturate((_2821 * _2135) * _2965));
        // [sem: expr_sat]
        _3025 = saturate(((float)((bool)(((uint)(_2994 & 1572864) > (uint)1507328) && ((_2994 & 8323072) != 1572864)))) * saturate((_2822 * _2136) * _2963));
        // [sem: expr_sat]
        _3026 = saturate(((float)((bool)(((uint)(_2994 & 402653184) > (uint)385875968) && ((_2994 & 2130706432) != 402653184)))) * saturate((_2823 * _2137) * _2962));
        _3050 = max(saturate(min(max(((_1703 / ((_643 * 0.005f) + 1.0f)) + (_2771 * 500.0f)), 0.03125f), 0.5f) + _2937), saturate(1.0f - dot(float4(_3023, _3024, _3025, _3026), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3051 = _2954;
        _3052 = _2955;
        _3053 = _3023;  // [sem: expr_sat]
        _3054 = _3024;  // [sem: expr_sat]
        _3055 = _3025;  // [sem: expr_sat]
        _3056 = _3026;  // [sem: expr_sat]
      } else {
        _3050 = (saturate((sqrt((_2678 * _2678) + (_2677 * _2677)) * 50.0f) + 0.125f) * 0.875f);
        _3051 = _2954;
        _3052 = _2955;
        _3053 = _2964;  // [sem: expr_sat]
        _3054 = _2965;  // [sem: expr_sat]
        _3055 = _2963;  // [sem: expr_sat]
        _3056 = _2962;  // [sem: expr_sat]
      }
    } else {
      _3050 = _2937;
      _3051 = _1813;
      _3052 = _1814;
      _3053 = saturate(_2820 * _2268);  // [sem: expr_sat]
      _3054 = saturate(_2821 * _2270);  // [sem: expr_sat]
      _3055 = saturate(_2822 * _2272);  // [sem: expr_sat]
      _3056 = saturate(_2823 * _2274);  // [sem: expr_sat]
    }
    _3057 = (uint)((uint)(_3052)) + (uint)(1);
    half4 _3059 = __3__36__0__0__g_specularResultPrev.Load(int3(_3051, _3057, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3072 = (uint)((uint)(_3051)) + (uint)(1);
    half4 _3073 = __3__36__0__0__g_specularResultPrev.Load(int3(_3072, _3057, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3090 = __3__36__0__0__g_specularResultPrev.Load(int3(_3072, _3052, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3107 = __3__36__0__0__g_specularResultPrev.Load(int3(_3051, _3052, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3136 = 1.0f / max(((_2767 * 0.000999f) + 1e-06f), dot(float4(_3053, _3054, _3055, _3056), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3138 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3059.x) * _3053) + (float(_3073.x) * _3054)) + (float(_3090.x) * _3055)) + (float(_3107.x) * _3056)))) * _3136);
    _3140 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3059.y) * _3053) + (float(_3073.y) * _3054)) + (float(_3090.y) * _3055)) + (float(_3107.y) * _3056)))) * _3136);
    _3142 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3059.z) * _3053) + (float(_3073.z) * _3054)) + (float(_3090.z) * _3055)) + (float(_3107.z) * _3056)))) * _3136);
    _3143 = _3136 * min(0.0f, (-0.0f - ((((float(_3059.w) * _3053) + (float(_3073.w) * _3054)) + (float(_3090.w) * _3055)) + (float(_3107.w) * _3056))));
    _3152 = max(_3050, select(_2897, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2552) - _2557) * 2.0f))) * 0.25f)));
    if ((_2613 != 53) && ((_2689 != 66) && (_renderParams.y == 0.0f))) {
      _3159 = dot(float3(_3138, _3140, _3142), float3(0.212671f, 0.71516f, 0.072169f));
      _3160 = dot(float3(_2695, _2696, _2697), float3(0.212671f, 0.71516f, 0.072169f));
      _3162 = 1.0f / max(1e-06f, _3160);
      _3169 = ((min(_3159, _2376.z) / max(1e-09f, _3159)) * _2381) + saturate(1.0f - _2381);
      _3201 = max(max(max(_3152, ((_2381 * 0.5f) * saturate((((_2617 * 1000.0f) * _2771) * ((float(1.0h / ((half)(8.0h - ((half)(_1698 * 7.0h))))) * _2376.z) - _3159)) / max(1e-06f, _2376.z)))), (saturate(((_3159 - _3160) * _2771) * _3162) * 0.875f)), (saturate((_3159 - (_3160 * 4.0f)) * _3162) * 0.25f));
      _3202 = (_3169 * _3138);
      _3203 = (_3169 * _3140);
      _3204 = (_3169 * _3142);
    } else {
      _3201 = _3152;
      _3202 = _3138;
      _3203 = _3140;
      _3204 = _3142;
    }
    _3212 = saturate(max(min(0.875f, _3201), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _3213 = _3202 * _exposure4.y;
    _3214 = _3203 * _exposure4.y;
    _3215 = _3204 * _exposure4.y;
    _3228 = ((max(0.001f, _2557) + _3143) * _3212) - _3143;
    _3238 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3212 * (_2695 - _3213)) + _3213))));
    _3239 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3212 * (_2696 - _3214)) + _3214))));
    _3240 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3212 * (_2697 - _3215)) + _3215))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_3238)), (half)(half(_3239)), (half)(half(_3240)), (half)(half(_3228)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_2893 * 0.984375f) + 0.015625f);
    _3250 = select(_2939, 0.0f, _3228);
    _3255 = float(half(lerp(_3250, 1.0f, _2617)));
    _3256 = (_2689 == 64);
    _3258 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_3256)) & _3258) == 0) {
      _3275 = saturate(exp2((_3255 * _3255) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3275 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1100), 1.0f);  // [sem: expr_sat]
    }
    _3278 = (_cavityParams.x == 0.0f);
    _3279 = select(_3278, 1.0f, _3275);
    _3280 = float(_206);
    _3281 = float(_207);
    _3282 = float(_208);
    if (_3256) {
      _3288 = (_3279 * _2549);
      _3289 = (_3279 * _2550);
      _3290 = (_3279 * _2551);
    } else {
      _3288 = _2549;
      _3289 = _2550;
      _3290 = _2551;
    }
    _3292 = _2523 * 0.875f;
    _3293 = _2524 * 0.875f;
    _3294 = _2525 * 0.875f;
    if (!(_2613 == 37)) {
      _3296 = (_2613 == 55);
      _3297 = select(_3296, _3292, _3288);
      _3298 = select(_3296, _3293, _3289);
      _3299 = select(_3296, _3294, _3290);
      if ((_2613 == 53) || (_2689 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3314 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1594, _1595, _1596), float3(_1079, _1080, _1081)))))), (1.0f - max(0.75f, (_3255 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3320 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3255)), 0.0f);
        _3327 = ((_3320.x - _3314.x) * _1592) + _3314.x;
        _3328 = ((_3320.y - _3314.y) * _1592) + _3314.y;
        _3330 = (_3327 * 0.01f) + _3328;
        _3497 = _3327;
        _3498 = _3328;
        _3499 = _3330;
        _3500 = _3330;
        _3501 = _3330;
      } else {
        if ((uint)((int)((uint)((uint)(_2613)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3281) > 0.99f)) {
            _3338 = -0.0f - _3282;
            _3340 = rsqrt(dot(float3(_3338, 0.0f, _3280), float3(_3338, 0.0f, _3280)));  // [sem: invLength]
            _3344 = (_3340 * _3338);
            _3345 = (_3340 * _3280);
          } else {
            _3344 = 1.0f;
            _3345 = 0.0f;
          }
          _3347 = -0.0f - (_3281 * _3345);
          _3350 = (_3345 * _3280) - (_3344 * _3282);
          _3351 = _3344 * _3281;
          _3353 = rsqrt(dot(float3(_3347, _3350, _3351), float3(_3347, _3350, _3351)));  // [sem: invLength]
          _3361 = _viewPos.x + _1074;
          _3362 = _viewPos.y + _1075;
          _3363 = _viewPos.z + _1076;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3368 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3344, 0.0f, _3345), float3(_3361, _3362, _3363)), dot(float3((_3353 * _3347), (_3350 * _3353), (_3353 * _3351)), float3(_3361, _3362, _3363))), 0.0f);
          _3372 = _3368.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3373 = _3368.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3374 = _3368.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3376 = rsqrt(dot(float3(_3372, _3373, _3374), float3(_3372, _3373, _3374)));  // [sem: invLength]
          _3380 = (_3372 * _3376) + _733;
          _3381 = (_3373 * _3376) + _734;
          _3382 = (_3374 * _3376) + _735;
          _3384 = rsqrt(dot(float3(_3380, _3381, _3382), float3(_3380, _3381, _3382)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3397 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3255)), 0.0f);
          _3404 = _3397.y + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3((_3380 * _3384), (_3381 * _3384), (_3382 * _3384))))) * 32.0f) * 2.5f);
          _3497 = _3397.x;
          _3498 = _3397.y;
          _3499 = (_3404 + (_3397.x * _3297));
          _3500 = (_3404 + (_3397.x * _3298));
          _3501 = (_3404 + (_3397.x * _3299));
        } else {
          _3409 = _3297;
          _3410 = _3298;
          _3411 = _3299;
          if (_3256) {
            if (_2613 == 65) {
              _3480 = _3409;
              _3481 = _3410;
              _3482 = _3411;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3487 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3255)), 0.0f);
              _3497 = _3487.x;
              _3498 = _3487.y;
              _3499 = ((_3487.x * _3480) + _3487.y);
              _3500 = ((_3487.x * _3481) + _3487.y);
              _3501 = ((_3487.x * _3482) + _3487.y);
            } else {
              _3417 = min(0.99f, _1716);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3422 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3417, saturate(1.0f - (_3255 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3427 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3417, saturate(1.0f - (_3255 * 0.47998047f))), 0.0f);
              _3431 = (_3427.x + _3422.x) * 0.5f;
              _3433 = (_3427.y + _3422.y) * 0.5f;
              _3497 = _3431;
              _3498 = _3433;
              _3499 = ((_3431 * _3409) + _3433);
              _3500 = ((_3431 * _3410) + _3433);
              _3501 = ((_3431 * _3411) + _3433);
            }
          } else {
            if ((_2613 == 33) || (_2613 == 54)) {
              _3450 = max(dot(float3(_2523, _2524, _2525), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3454 = sqrt(_2523) - _3450;
              _3455 = sqrt(_2524) - _3450;
              _3456 = sqrt(_2525) - _3450;
              _3463 = saturate(1.0f - (pow(_1716, 4.0f)));  // [sem: expr_sat]
              _3480 = ((((_3454 * _2614) + _3450) + (_3463 * (_3454 * (_2616 - _2614)))) * _2615);
              _3481 = ((((_3455 * _2614) + _3450) + ((_3455 * (_2616 - _2614)) * _3463)) * _2615);
              _3482 = ((((_3456 * _2614) + _3450) + ((_3456 * (_2616 - _2614)) * _3463)) * _2615);
            } else {
              _3480 = _3409;
              _3481 = _3410;
              _3482 = _3411;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3487 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3255)), 0.0f);
            _3497 = _3487.x;
            _3498 = _3487.y;
            _3499 = ((_3487.x * _3480) + _3487.y);
            _3500 = ((_3487.x * _3481) + _3487.y);
            _3501 = ((_3487.x * _3482) + _3487.y);
          }
        }
      }
    } else {
      _3409 = _3292;
      _3410 = _3293;
      _3411 = _3294;
      if (_3256) {
        if (_2613 == 65) {
          _3480 = _3409;
          _3481 = _3410;
          _3482 = _3411;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3487 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3255)), 0.0f);
          _3497 = _3487.x;
          _3498 = _3487.y;
          _3499 = ((_3487.x * _3480) + _3487.y);
          _3500 = ((_3487.x * _3481) + _3487.y);
          _3501 = ((_3487.x * _3482) + _3487.y);
        } else {
          _3417 = min(0.99f, _1716);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3422 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3417, saturate(1.0f - (_3255 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3427 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3417, saturate(1.0f - (_3255 * 0.47998047f))), 0.0f);
          _3431 = (_3427.x + _3422.x) * 0.5f;
          _3433 = (_3427.y + _3422.y) * 0.5f;
          _3497 = _3431;
          _3498 = _3433;
          _3499 = ((_3431 * _3409) + _3433);
          _3500 = ((_3431 * _3410) + _3433);
          _3501 = ((_3431 * _3411) + _3433);
        }
      } else {
        if ((_2613 == 33) || (_2613 == 54)) {
          _3450 = max(dot(float3(_2523, _2524, _2525), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3454 = sqrt(_2523) - _3450;
          _3455 = sqrt(_2524) - _3450;
          _3456 = sqrt(_2525) - _3450;
          _3463 = saturate(1.0f - (pow(_1716, 4.0f)));  // [sem: expr_sat]
          _3480 = ((((_3454 * _2614) + _3450) + (_3463 * (_3454 * (_2616 - _2614)))) * _2615);
          _3481 = ((((_3455 * _2614) + _3450) + ((_3455 * (_2616 - _2614)) * _3463)) * _2615);
          _3482 = ((((_3456 * _2614) + _3450) + ((_3456 * (_2616 - _2614)) * _3463)) * _2615);
        } else {
          _3480 = _3409;
          _3481 = _3410;
          _3482 = _3411;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3487 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3255)), 0.0f);
        _3497 = _3487.x;
        _3498 = _3487.y;
        _3499 = ((_3487.x * _3480) + _3487.y);
        _3500 = ((_3487.x * _3481) + _3487.y);
        _3501 = ((_3487.x * _3482) + _3487.y);
      }
    }
    _3504 = select((_3256 || _2939), 1.0f, _3279) * _2446;
    _3511 = _2514 * _2446;
    _3512 = _2515 * _2446;
    _3513 = _2516 * _2446;
    if (_1936 || _1668) {
      _3772 = _1697;
      _3773 = _1698;
      _3774 = _1699;
      _3775 = _1700;
      _3776 = _1701;
      _3777 = _3250;
      if (_1707) {
        _3783 = _3777;
        _3784 = _3774;
        _3785 = _3775;
        _3786 = _3776;
        _3787 = _3773;
        _3788 = _3772;
        _3789 = 0.0f;
        _3790 = 0.0f;
        _3791 = 0.0f;
        _3792 = (_3511 * _1598);
        _3793 = (_3512 * _1599);
        _3794 = (_3513 * _1600);
      } else {
        _3783 = _3777;
        _3784 = _3774;
        _3785 = _3775;
        _3786 = _3776;
        _3787 = _3773;
        _3788 = _3772;
        _3789 = _3511;
        _3790 = _3512;
        _3791 = _3513;
        _3792 = 0.0f;
        _3793 = 0.0f;
        _3794 = 0.0f;
      }
    } else {
      if (!((_1597 == 6) || ((_1704 == 106) || (((uint)((int)(_1597) + (int)(-27)) < (uint)2) || ((_1597 == 105) || (_1597 == 26)))))) {
        if (!(_1597 == 7)) {
          _3534 = exp2(log2(_3250) * (saturate(_123 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3544 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_3528;
          if ((_1597 == 15) || ((_1704 == 12) || ((_1597 & -4) == 16))) {
            _3563 = false;
            _3564 = true;
            __branch_chain_3528 = true;
          } else {
            if (!((uint)_1597 > (uint)10)) {
              _3563 = true;
              _3564 = false;
              __branch_chain_3528 = true;
            } else {
              if ((uint)_1597 < (uint)20) {
                _3563 = false;
                _3564 = false;
                __branch_chain_3528 = true;
              } else {
                if (!(_1597 == 97)) {
                  _3563 = (_1597 != 107);
                  _3564 = false;
                  __branch_chain_3528 = true;
                } else {
                  _3761 = _2533;
                  _3762 = _2617;
                  _3763 = _2523;
                  _3764 = _2524;
                  _3765 = _2525;
                  __branch_chain_3528 = false;
                }
              }
            }
          }
          if (__branch_chain_3528) {
            if (_3544.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3544.y < 1.0f) {
                  _3574 = (_1597 == 36);
                  if (!_3574) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3596 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1074) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1076) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3602 = _3596.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3603 = _3596.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3604 = _3596.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3605 = _3596.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3602 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3603 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3604 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3605 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3612 = 1.0f - saturate(((_viewPos.y + _1075) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3612 <= 0.0f)) {
                    _3615 = saturate(_3534);  // [sem: _3534_sat]
                    _3628 = ((_3603 * 0.33951f) + (_3602 * 0.61312f)) + (_3604 * 0.04737f);
                    _3629 = ((_3603 * 0.91636f) + (_3602 * 0.0702f)) + (_3604 * 0.01345f);
                    _3630 = ((_3603 * 0.10958f) + (_3602 * 0.02062f)) + (_3604 * 0.8698f);
                    _3635 = select(_3564, 1.0f, ((float)((bool)(saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3640 = 1.0f - _3544.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3574) {
                        _3671 = ((((_3640 * 10.0f) * _3605) * _3612) * _3615);
                        _3674 = _3628;
                        _3675 = _3629;
                        _3676 = _3630;
                        _3677 = saturate(_3671);  // [sem: _3671_sat]
                      } else {
                        _3651 = saturate(_3605 + -0.5f);  // [sem: expr_sat]
                        _3674 = _3628;
                        _3675 = _3629;
                        _3676 = _3630;
                        // [sem: _3671_sat]
                        _3677 = ((((_3651 * 2.0f) * max((_3635 * _3544.x), min((_3615 * ((_3544.x * 7.0f) + 3.0f)), (_3651 * 40.0f)))) + (((_3640 * 10.0f) * _3615) * saturate((0.5f - _3605) * 2.0f))) * _3612);
                      }
                    } else {
                      _3669 = ((_3612 * _3605) * _3544.x) * _3635;
                      if (_3574) {
                        _3671 = _3669;
                        _3674 = _3628;
                        _3675 = _3629;
                        _3676 = _3630;
                        _3677 = saturate(_3671);  // [sem: _3671_sat]
                      } else {
                        _3674 = _3628;
                        _3675 = _3629;
                        _3676 = _3630;
                        _3677 = _3669;  // [sem: _3671_sat]
                      }
                    }
                  } else {
                    _3674 = 0.0f;
                    _3675 = 0.0f;
                    _3676 = 0.0f;
                    _3677 = 0.0f;  // [sem: _3671_sat]
                  }
                  _3681 = ((1.0f - _3544.w) * (1.0f - _3544.y)) * _3677;
                  _3682 = (_3681 > 0.0001f);
                  if (_3682) {
                    if (_3564) {
                      _3685 = saturate(_3681);  // [sem: _3681_sat]
                      _3712 = (((sqrt(_3674 * _2523) - _2523) * _3685) + _2523);
                      _3713 = (((sqrt(_3675 * _2524) - _2524) * _3685) + _2524);
                      _3714 = (((sqrt(_3676 * _2525) - _2525) * _3685) + _2525);
                    } else {
                      _3712 = ((_3681 * (_3674 - _2523)) + _2523);
                      _3713 = ((_3681 * (_3675 - _2524)) + _2524);
                      _3714 = ((_3681 * (_3676 - _2525)) + _2525);
                    }
                  } else {
                    _3712 = _2523;
                    _3713 = _2524;
                    _3714 = _2525;
                  }
                  if (_3574 && _3682) {
                    if (_3564) {
                      _3729 = (((sqrt(_2617 * 0.25f) - _2617) * saturate(_3681)) + _2617);
                      _3730 = _3712;
                      _3731 = _3713;
                      _3732 = _3714;
                    } else {
                      _3729 = ((_3681 * (0.25f - _2617)) + _2617);
                      _3730 = _3712;
                      _3731 = _3713;
                      _3732 = _3714;
                    }
                  } else {
                    _3729 = _2617;
                    _3730 = _3712;
                    _3731 = _3713;
                    _3732 = _3714;
                  }
                } else {
                  _3729 = _2617;
                  _3730 = _2523;
                  _3731 = _2524;
                  _3732 = _2525;
                }
                _3733 = saturate(_3730);  // [sem: _3730_sat]
                _3734 = saturate(_3731);  // [sem: _3731_sat]
                _3735 = saturate(_3732);  // [sem: _3732_sat]
                _3740 = (_3729 * (1.0f - _3534)) + _3534;
                _3743 = ((_3729 - _3740) * _3544.y) + _3740;
                _3750 = (((_3534 * _3534) * _3544.z) * ((float)((bool)(_3563)))) * saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f)));
                _3751 = _3750 * -0.5f;
                _3761 = (_2533 - (_3534 * _2533));
                _3762 = (_3743 - (_3750 * _3743));
                _3763 = ((_3751 * _3733) + _3733);
                _3764 = ((_3751 * _3734) + _3734);
                _3765 = ((_3751 * _3735) + _3735);
              } else {
                _3761 = _2533;
                _3762 = _2617;
                _3763 = _2523;
                _3764 = _2524;
                _3765 = _2525;
              }
            } else {
              _3761 = _2533;
              _3762 = _2617;
              _3763 = _2523;
              _3764 = _2524;
              _3765 = _2525;
            }
          }
          _3772 = (half)(half(_3761));
          _3773 = (half)(half(_3762));
          _3774 = (half)(half(_3763));
          _3775 = (half)(half(_3764));
          _3776 = (half)(half(_3765));
          _3777 = _3534;
        } else {
          _3772 = _1697;
          _3773 = _1698;
          _3774 = _1699;
          _3775 = _1700;
          _3776 = _1701;
          _3777 = _3250;
        }
        if (_1707) {
          _3783 = _3777;
          _3784 = _3774;
          _3785 = _3775;
          _3786 = _3776;
          _3787 = _3773;
          _3788 = _3772;
          _3789 = 0.0f;
          _3790 = 0.0f;
          _3791 = 0.0f;
          _3792 = (_3511 * _1598);
          _3793 = (_3512 * _1599);
          _3794 = (_3513 * _1600);
        } else {
          _3783 = _3777;
          _3784 = _3774;
          _3785 = _3775;
          _3786 = _3776;
          _3787 = _3773;
          _3788 = _3772;
          _3789 = _3511;
          _3790 = _3512;
          _3791 = _3513;
          _3792 = 0.0f;
          _3793 = 0.0f;
          _3794 = 0.0f;
        }
      } else {
        _3783 = _3250;
        _3784 = _1699;
        _3785 = _1700;
        _3786 = _1701;
        _3787 = _1698;
        _3788 = _1697;
        _3789 = _3511;
        _3790 = _3512;
        _3791 = _3513;
        _3792 = 0.0f;
        _3793 = 0.0f;
        _3794 = 0.0f;
      }
    }
    half4 _3796 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3801 = float(_3796.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3802 = float(_3796.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3803 = float(_3796.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1668) {
      _3807 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3823 = min(1.0f, ((((float)((uint)((uint)(_3807.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3824 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3807.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3825 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3807.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3827 = rsqrt(dot(float3(_3823, _3824, _3825), float3(_3823, _3824, _3825)));  // [sem: invLength]
      _3835 = (half)(half(_3827 * _3823));
      _3836 = (half)(half(_3827 * _3824));
      _3837 = (half)(half(_3827 * _3825));
    } else {
      _3835 = _523;
      _3836 = _524;
      _3837 = _525;
    }
    _3840 = (_sunDirection.y > 0.0f);
    if ((_3840) || ((!(_3840)) && (_sunDirection.y > _moonDirection.y))) {
      _3852 = _sunDirection.x;
      _3853 = _sunDirection.y;
      _3854 = _sunDirection.z;
    } else {
      _3852 = _moonDirection.x;
      _3853 = _moonDirection.y;
      _3854 = _moonDirection.z;
    }
    if ((_3840) || ((!(_3840)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3878 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3878 = 0.0f;  // [sem: expr_sat]
      }
      _3936 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3878) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3912 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3912 = 0.0f;  // [sem: expr_sat]
      }
      _3936 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3912) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _3943 = _viewPos.x + _1074;
    _3944 = _viewPos.y + _1075;
    _3945 = _3944 + _earthRadius;
    _3946 = _viewPos.z + _1076;
    _3952 = sqrt(((_3943 * _3943) + (_3945 * _3945)) + (_3946 * _3946));
    _3957 = dot(float3((_3943 / _3952), (_3945 / _3952), (_3946 / _3952)), float3(_3852, _3853, _3854));
    _3963 = min(max(((_3952 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3971 = max(_3963, 0.0f);
    _3978 = (-0.0f - sqrt((_3971 + (_earthRadius * 2.0f)) * _3971)) / (_3971 + _earthRadius);
    if (_3957 > _3978) {
      _4001 = ((exp2(log2(saturate((_3957 - _3978) / (1.0f - _3978))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4001 = ((exp2(log2(saturate((_3978 - _3957) / (_3978 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4006 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3963 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4001), 0.0f);
    _4028 = ((_4006.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4046 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4006.x) + _4028) * -1.442695f);
    _4047 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4006.x) + _4028) * -1.442695f);
    _4048 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4006.x) + _4028) * -1.442695f);
    _4064 = sqrt(_2622);
    _4072 = (_cloudAltitude - (max(((_4064 * _4064) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4084 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3853 > 0.0f))) - (int)((int)(uint)((int)(_3853 < 0.0f)))))) * 0.5f))) + _4072;
    if (_1075 < _4072) {
      _4087 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3852, _3853, _3854));
      _4093 = select((abs(_4087) < 1e-08f), 1e+08f, ((_4084 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1074, _1075, _1076))) / _4087));
      _4099 = ((_4093 * _3852) + _1074);
      _4100 = _4084;
      _4101 = ((_4093 * _3854) + _1076);
    } else {
      _4099 = _1074;
      _4100 = _1075;
      _4101 = _1076;
    }
    _4121 = saturate(abs(_3853) * 4.0f);  // [sem: expr_sat]
    _4123 = (_4121 * _4121) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4099 * 5e-05f) + 0.5f), ((_4100 - _4072) / _cloudThickness), ((_4101 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4130 = ((1.0f - _4123) * saturate(((_1075 - _cloudThickness) - _4072) * 0.1f)) + _4123;
    _4131 = _4130 * (((_4047 * 0.33951f) + (_4046 * 0.61312f)) + (_4048 * 0.04737f));
    _4132 = _4130 * (((_4047 * 0.91636f) + (_4046 * 0.0702f)) + (_4048 * 0.01345f));
    _4133 = _4130 * (((_4047 * 0.10958f) + (_4046 * 0.02062f)) + (_4048 * 0.8698f));
    _4153 = float(_3784);
    _4154 = float(_3785);
    _4155 = float(_3786);
    if (!_2561) {
      _4161 = (_187 && ((uint)((int)(_1597) + (int)(-105)) < (uint)2));
    } else {
      _4161 = true;
    }
    _4163 = float(max(0.010002136h, _3787));
    _4164 = float(_3788);
    _4167 = (_1597 == 107);
    _4170 = _1662 || (((uint)((int)(_1597) + (int)(-11)) < (uint)9) || (_4167 || _4161));
    if ((_1704 == 26) || ((_1597 == 105) || (_1597 == 28))) {
      _4181 = true;
      _4183 = _4181;
      _4184 = _4167;
    } else {
      _4178 = (_1597 == 106);
      if (!(_1597 == 19)) {
        _4181 = _4178;
        _4183 = _4181;
        _4184 = _4167;
      } else {
        _4183 = _4178;
        _4184 = true;
      }
    }
    _4191 = float(_3835);
    _4192 = float(_3836);
    _4193 = float(_3837);
    _4195 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1597 == 97) {
      _4207 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4195.x)) >> 2)))) * 0.015873017f);
      _4208 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4195.x) & 2)))) >> 1) + (int)(97));
      _4209 = 0.0f;
      _4210 = 0.0f;
      _4211 = 0.0f;
      _4212 = 0.0f;
    } else {
      _4207 = select(_4170, _4164, 0.0f);
      _4208 = _1597;
      _4209 = _1147;
      _4210 = _1148;
      _4211 = _1149;
      _4212 = _1150;
    }
    _4215 = (_4208 == 40);
    _4219 = float(saturate(_207));
    _4220 = _4219 * _4219;
    _4221 = _4220 * _4220;
    _4222 = _4221 * _4221;
    _4233 = ((_4222 * _4222) * select(((_2367 || (_4183 || _4184)) || _4215), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _106), (_bufferSizeAndInvSize.w * _107)), 0.0f))).y);
    _4238 = _4191 - (_4233 * _4191);
    _4239 = (_4233 * (1.0f - _4192)) + _4192;
    _4240 = _4193 - (_4233 * _4193);
    _4242 = rsqrt(dot(float3(_4238, _4239, _4240), float3(_4238, _4239, _4240)));  // [sem: invLength]
    _4243 = _4238 * _4242;
    _4244 = _4239 * _4242;
    _4245 = _4240 * _4242;
    _4248 = (_4208 == 37) || (_4208 == 55);
    _4250 = select((_4170 || _4248), 0.0f, _4164);
    _4251 = (_4208 == 52);
    if (_4251) {
      _4258 = saturate(((_4154 + _4153) + _4155) * 1.2f);  // [sem: expr_sat]
    } else {
      _4258 = 1.0f;  // [sem: expr_sat]
    }
    _4264 = (0.7f / min(max(max(max(_4153, _4154), _4155), 0.01f), 0.7f)) * _4258;
    _4274 = (((_4264 * _4153) + -0.04f) * _4250) + 0.04f;
    _4275 = (((_4264 * _4154) + -0.04f) * _4250) + 0.04f;
    _4276 = (((_4264 * _4155) + -0.04f) * _4250) + 0.04f;
    _4277 = float(_3787);
    _4278 = _4208 & -2;
    _4279 = (_4278 == 64);
    _4282 = ((((int)(uint)(_4279)) & _3258) == 0);
    if (_4282) {
      _4295 = saturate(exp2((_4277 * _4277) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4295 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1100), 1.0f);  // [sem: expr_sat]
    }
    _4296 = select(_3278, 1.0f, _4295);
    if (_4279) {
      _4302 = (_4296 * _4274);
      _4303 = (_4296 * _4275);
      _4304 = (_4296 * _4276);
    } else {
      _4302 = _4274;
      _4303 = _4275;
      _4304 = _4276;
    }
    _4305 = _4163 * _4163;
    _4306 = _4305 * _4305;
    _4308 = ((uint)((int)(_4208) + (int)(-97)) < (uint)2);
    _4310 = select(_4308, 0.5f, (_4163 * 0.60009766f));
    _4311 = _4310 * _4310;
    _4312 = _4311 * _4311;
    _4314 = (_4208 == 98);
    if (!(_4314 || (_4278 == 96))) {
      if ((uint)((int)(_4208) + (int)(-105)) < (uint)2) {
        _4328 = _187;
        _4331 = _4328;
        _4332 = (_4208 == 7);
      } else {
        if ((uint)_4208 > (uint)11) {
          if (!(((uint)_4208 < (uint)21) || (_4208 == 107))) {
            _4328 = false;
            _4331 = _4328;
            _4332 = (_4208 == 7);
          } else {
            _4331 = false;
            _4332 = true;
          }
        } else {
          if (!(_4208 == 6)) {
            _4328 = false;
            _4331 = _4328;
            _4332 = (_4208 == 7);
          } else {
            _4331 = false;
            _4332 = true;
          }
        }
      }
    } else {
      _4328 = true;
      _4331 = _4328;
      _4332 = (_4208 == 7);
    }
    _4337 = exp2(log2(float(_3796.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3840) || ((!(_3840)) && (_sunDirection.y > _moonDirection.y))) {
      _4349 = _sunDirection.x;
      _4350 = _sunDirection.y;
      _4351 = _sunDirection.z;
    } else {
      _4349 = _moonDirection.x;
      _4350 = _moonDirection.y;
      _4351 = _moonDirection.z;
    }
    _4352 = _lightingParams.x * _3936;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4131/_4132/_4133 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4353 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4131 * _4352) : ((((_4131 * 0.61312f) + (_4132 * 0.33951f)) + (_4133 * 0.04737f)) * _4352);
    _4354 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4132 * _4352) : ((((_4131 * 0.0702f) + (_4132 * 0.91636f)) + (_4133 * 0.01345f)) * _4352);
    _4355 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4133 * _4352) : ((((_4131 * 0.02062f) + (_4132 * 0.10958f)) + (_4133 * 0.8698f)) * _4352);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4356 = _4349 - _1079;
    _4357 = _4350 - _1080;
    _4358 = _4351 - _1081;
    _4360 = rsqrt(dot(float3(_4356, _4357, _4358), float3(_4356, _4357, _4358)));  // [sem: invLength]
    _4361 = _4360 * _4356;
    _4362 = _4360 * _4357;
    _4363 = _4360 * _4358;
    _4364 = dot(float3(float(select(_1662, _206, _3835)), float(select(_1662, _207, _3836)), float(select(_1662, _208, _3837))), float3(_4349, _4350, _4351));
    _4365 = dot(float3(_4243, _4244, _4245), float3(_4349, _4350, _4351));
    _4367 = saturate(dot(float3(_4243, _4244, _4245), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
    _4369 = saturate(dot(float3(_4243, _4244, _4245), float3(_4361, _4362, _4363)));  // [sem: expr_sat]
    _4370 = dot(float3(_1708, _1709, _1710), float3(_4361, _4362, _4363));
    _4372 = saturate(dot(float3(_4349, _4350, _4351), float3(_4361, _4362, _4363)));  // [sem: expr_sat]
    _4373 = (_4278 == 66);
    _4374 = (_4208 == 53);
    _4375 = _4374 || _4373;
    if (_4375) {
      _4377 = max(0.05f, _4163);
      if (_4374) {
        _4392 = (((asfloat(_globalLightParams.z) * _4163) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_278)));
      } else {
        _4392 = _bevelParams.y;
      }
      _4406 = _2625 + 1.0f;
      _4410 = (_1592 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4415 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1074, _1075, _1076), float3(((_1596 * _3281) - (_1595 * _3282)), ((_1594 * _3282) - (_1596 * _3280)), ((_1595 * _3280) - (_1594 * _3281)))) * 2.0f) / _4406) * _4410), (((dot(float3(_1074, _1075, _1076), float3(_1594, _1595, _1596)) * 0.5f) / _4406) * _4410)), 0.0f);
      _4422 = saturate((_4163 * 2.0f) + (_1592 * 0.5f));  // [sem: expr_sat]
      _4423 = _4415.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4424 = _4415.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4425 = _4415.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4436 = dot(float3(_1594, _1595, _1596), float3(_4349, _4350, _4351));
      _4437 = dot(float3(_1594, _1595, _1596), float3(_1708, _1709, _1710));
      _4443 = cos(abs(asin(_4437) - asin(_4436)) * 0.5f);
      _4447 = _4349 - (_4436 * _1594);
      _4448 = _4350 - (_4436 * _1595);
      _4449 = _4351 - (_4436 * _1596);
      _4453 = _1708 - (_4437 * _1594);
      _4454 = _1709 - (_4437 * _1595);
      _4455 = _1710 - (_4437 * _1596);
      // [sem: invLength]
      _4462 = rsqrt((dot(float3(_4453, _4454, _4455), float3(_4453, _4454, _4455)) * dot(float3(_4447, _4448, _4449), float3(_4447, _4448, _4449))) + 0.0001f) * dot(float3(_4447, _4448, _4449), float3(_4453, _4454, _4455));
      _4466 = sqrt(saturate((_4462 * 0.5f) + 0.5f));
      _4475 = _4377 * _4377;
      _4484 = saturate(_variableRateShadingParams.z * _4475);  // [sem: expr_sat]
      _4487 = saturate(_variableRateShadingParams.w * _4475);  // [sem: expr_sat]
      _4488 = _4377 * 0.4f;
      _4489 = log2(_4153);
      _4490 = log2(_4154);
      _4491 = log2(_4155);
      _4495 = _4437 + _4436;
      _4496 = _4495 - (_debugNormal.x * _4392);
      _4497 = _4466 * 1.4142135f;
      _4498 = saturate(asfloat(_globalLightParams.y) * _4475) * _4497;
      _4500 = (_4496 * _4496) * -0.5f;
      _4506 = exp2((_4500 / (_4498 * _4498)) * 1.442695f) / (_4498 * 2.5066283f);
      _4512 = 1.0f - sqrt(saturate((dot(float3(_1708, _1709, _1710), float3(_4349, _4350, _4351)) * 0.5f) + 0.5f));
      _4513 = _4512 * _4512;
      _4519 = (_4466 * 0.25f) * (((_4513 * _4513) * (_4512 * 0.9534794f)) + 0.046520565f);
      if (_4208 == 66) {
        _4522 = (_4488 * _4488) * _4497;
        _4534 = (((exp2((_4500 / (_4522 * _4522)) * 1.442695f) / (_4522 * 2.5066283f)) + _4506) * _4519);
      } else {
        _4534 = (_4519 * _4506);
      }
      _4538 = _4495 - _4392;
      _4547 = 1.0f / ((1.19f / _4443) + (_4443 * 0.36f));
      _4552 = ((_4547 * (0.6f - (_4462 * 0.8f))) + 1.0f) * _4466;
      _4558 = 1.0f - (sqrt(saturate(1.0f - (_4552 * _4552))) * _4443);
      _4559 = _4558 * _4558;
      _4563 = 0.9534794f - ((_4559 * _4559) * (_4558 * 0.9534794f));
      _4564 = _4547 * _4552;
      _4569 = (sqrt(1.0f - (_4564 * _4564)) * 0.5f) / _4443;
      _4581 = ((_4563 * _4563) * (exp2((((_4538 * _4538) * -0.5f) / (_4484 * _4484)) * 1.442695f) / (_4484 * 2.5066283f))) * exp2(-5.741926f - (_4462 * 5.265837f));
      _4585 = _4495 - (_debugNormal.y * _4392);
      _4595 = 1.0f - (_4443 * 0.5f);
      _4596 = _4595 * _4595;
      _4600 = (_4596 * _4596) * (0.9534794f - (_4443 * 0.4767397f));
      _4602 = 0.9534794f - _4600;
      _4603 = 0.8f / _4443;
      _4619 = (((_4602 * _4602) * (_4600 + 0.046520565f)) * (exp2((((_4585 * _4585) * -0.5f) / (_4487 * _4487)) * 1.442695f) / (_4487 * 2.5066283f))) * exp2((_4462 * 24.525816f) + -24.208424f);
      _4626 = saturate(_4365);  // [sem: _4365_sat]
      _4636 = -0.0f - _4626;
      _4647 = saturate((_4365 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4652 = max(0.001f, dot(float3(_4153, _4154, _4155), float3(0.3f, 0.59f, 0.11f)));
      _4671 = ((((1.0f - abs(_4365)) - _4647) * 0.33f) + _4647) * 0.07957747f;
      _4673 = (exp2(log2(_4153 / _4652) * (1.0f - _3801)) * _4671) * sqrt(_4153);
      _4675 = (exp2(log2(_4154 / _4652) * (1.0f - _3802)) * _4671) * sqrt(_4154);
      _4677 = (exp2(log2(_4155 / _4652) * (1.0f - _3803)) * _4671) * sqrt(_4155);
      _4684 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4619 * exp2(log2(exp2(_4489)) * _4603)) + (_4581 * exp2(_4569 * _4489))) * _4636)))));
      _4685 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4619 * exp2(log2(exp2(_4490)) * _4603)) + (_4581 * exp2(_4569 * _4490))) * _4636)))));
      _4686 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4619 * exp2(log2(exp2(_4491)) * _4603)) + (_4581 * exp2(_4569 * _4491))) * _4636)))));
      _4696 = -0.0f - min(0.0f, ((_3801 * 0.31830987f) * min(0.0f, (-0.0f - ((_4534 * (lerp(_4423, 1.0f, _4422))) * _4626)))));
      _4697 = -0.0f - min(0.0f, ((_3802 * 0.31830987f) * min(0.0f, (-0.0f - ((_4534 * (lerp(_4424, 1.0f, _4422))) * _4626)))));
      _4698 = -0.0f - min(0.0f, ((_3803 * 0.31830987f) * min(0.0f, (-0.0f - ((_4534 * (lerp(_4425, 1.0f, _4422))) * _4626)))));
      if (!_4373) {
        _4700 = _4684;
        _4701 = _4685;
        _4702 = _4686;
        _4703 = _4696;
        _4704 = _4697;
        _4705 = _4698;
        _4706 = _4673;
        _4707 = _4675;
        _4708 = _4677;
        if (!_4374) {
          _4710 = (_4208 == 33);
          _4711 = (_4208 == 54);
          _4712 = _4710 || _4711;
          if (_4712) {
            _4727 = (saturate(_4364) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4212) + 1.0f);
            _4733 = max(dot(float3(_4153, _4154, _4155), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4734 = sqrt(_4153);
            _4735 = sqrt(_4154);
            _4736 = sqrt(_4155);
            _4737 = _4734 - _4733;
            _4738 = _4735 - _4733;
            _4739 = _4736 - _4733;
            _4746 = saturate(1.0f - (pow(_4367, 4.0f)));  // [sem: expr_sat]
            _4759 = (((_4738 * _4209) + _4733) + ((_4738 * (_4212 - _4209)) * _4746)) * _4210;
            _4762 = saturate(1.0f - saturate(_4370));  // [sem: expr_sat]
            _4763 = _4762 * _4762;
            _4765 = (_4763 * _4763) * _4762;
            _4768 = _4765 * saturate(_4759 * 50.0f);
            _4769 = 1.0f - _4765;
            _4770 = _4769 * _4210;
            _4774 = (_4770 * (((_4737 * _4209) + _4733) + (_4746 * (_4737 * (_4212 - _4209))))) + _4768;
            _4775 = (_4769 * _4759) + _4768;
            _4776 = (_4770 * (((_4739 * _4209) + _4733) + ((_4739 * (_4212 - _4209)) * _4746))) + _4768;
            _4777 = min(_4369, 0.9999f);
            _4778 = _4777 * _4777;
            _4779 = 1.0f - _4778;
            _4791 = (((exp2(((-0.0f - _4778) / (_4779 * _4306)) * 1.442695f) * 4.0f) / (_4779 * _4779)) + 1.0f) / ((_4306 * 12.566371f) + 3.1415927f);
            _4795 = ((_4367 + _4365) - (_4367 * _4365)) * 4.0f;
            _4799 = (_4774 * _4791) / _4795;
            _4800 = (_4775 * _4791) / _4795;
            _4801 = (_4776 * _4791) / _4795;
            _4802 = 1.0f - _4305;
            _4814 = (((_4369 * _4306) - _4369) * _4369) + 1.0f;
            _4818 = (_4306 / ((_4814 * _4814) * 3.1415927f)) * (0.5f / ((((_4367 * _4802) + _4305) * _4364) + (_4367 * ((_4364 * _4802) + _4305))));
            _4834 = saturate(_4365);  // [sem: _4365_sat]
            _4839 = (_4211 * 1.5f) + 2.5f;
            _4840 = _4839 * _4839;
            _4850 = (max(0.0f, (0.3f - _4364)) * 0.25f) * ((exp2(_4840 * -0.48089835f) * 3.0f) + exp2(_4840 * -1.442695f));
            _4875 = (((1.0f - _4212) * 0.4774648f) * saturate(_4211)) * saturate((pow(_4369, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4364))) * 3.0f));
            _4880 = (_4875 * _4734);
            _4881 = (_4875 * _4735);
            _4882 = (_4875 * _4736);
            _4883 = ((((max((_4818 * _4774), 0.0f) - _4799) * _4209) + _4799) * _4834);
            _4884 = ((((max((_4818 * _4775), 0.0f) - _4800) * _4209) + _4800) * _4834);
            _4885 = ((((max((_4818 * _4776), 0.0f) - _4801) * _4209) + _4801) * _4834);
            _4886 = (((_4734 * _3801) * _4850) + _4727);
            _4887 = (((_4735 * _3802) * _4850) + _4727);
            _4888 = (((_4736 * _3803) * _4850) + _4727);
            if (!_4710) {
              if (_4711) {
                _5052 = _4703;
                _5053 = _4704;
                _5054 = _4705;
                _5055 = _4706;
                _5056 = _4707;
                _5057 = _4708;
                if (_4248) {
                  _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                  _5064 = _1708 - (_5060 * _4243);
                  _5065 = _1709 - (_5060 * _4244);
                  _5066 = _1710 - (_5060 * _4245);
                  _5067 = _4349 - _5064;
                  _5068 = _4350 - _5065;
                  _5069 = _4351 - _5066;
                  _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                  _5072 = _5067 * _5071;
                  _5073 = _5068 * _5071;
                  _5074 = _5069 * _5071;
                  _5075 = -0.0f - _5064;
                  _5076 = -0.0f - _5065;
                  _5077 = -0.0f - _5066;
                  _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                  _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                  _5083 = saturate(_4365);  // [sem: _4365_sat]
                  _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                  _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                  _5123 = _5055;
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                  _5127 = _5081;
                  _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                  _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                  _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                } else {
                  _5123 = _5055;
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = _4370;
                  _5127 = _4369;
                  _5128 = _5052;
                  _5129 = _5053;
                  _5130 = _5054;
                }
              } else {
                _4891 = saturate(_4364);  // [sem: _4364_sat]
                _4892 = 1.0f - _4306;
                _4893 = 1.0f - _4372;
                _4894 = _4893 * _4893;
                _4897 = ((_4894 * _4894) * _4893) + _4372;
                _4898 = 1.0f - _4891;
                _4899 = _4898 * _4898;
                _4904 = 1.0f - _4367;
                _4905 = _4904 * _4904;
                _4932 = (_4891 * 0.31830987f) * ((((_4372 * ((((_4892 * 34.5f) + -59.0f) * _4892) + 24.5f)) * exp2(-0.0f - (max(((_4892 * 73.2f) + -21.2f), 8.9f) * sqrt(_4369)))) + _4897) + ((((1.0f - ((_4899 * _4899) * (_4898 * 0.75f))) * (1.0f - ((_4905 * _4905) * (_4904 * 0.75f)))) - _4897) * saturate((_4892 * 2.2f) + -0.5f)));
                _4935 = saturate(1.0f - saturate(_4370));  // [sem: expr_sat]
                _4936 = _4935 * _4935;
                _4938 = (_4936 * _4936) * _4935;
                _4941 = _4938 * saturate(_4303 * 50.0f);
                _4942 = 1.0f - _4938;
                _4946 = (_4942 * _4302) + _4941;
                _4947 = (_4942 * _4303) + _4941;
                _4948 = (_4942 * _4304) + _4941;
                if (!(_4208 == 29)) {
                  _4950 = saturate(_4365);  // [sem: _4365_sat]
                  _4951 = 1.0f - _4305;
                  _4963 = (((_4369 * _4306) - _4369) * _4369) + 1.0f;
                  _4967 = (_4306 / ((_4963 * _4963) * 3.1415927f)) * (0.5f / ((((_4367 * _4951) + _4305) * _4365) + (_4367 * ((_4365 * _4951) + _4305))));
                  _4978 = (max((_4967 * _4946), 0.0f) * _4950);
                  _4979 = (max((_4967 * _4947), 0.0f) * _4950);
                  _4980 = (max((_4967 * _4948), 0.0f) * _4950);
                } else {
                  _4978 = 0.0f;
                  _4979 = 0.0f;
                  _4980 = 0.0f;
                }
                if (_4279) {
                  if (_4208 == 65) {
                    _5024 = _4978;
                    _5025 = _4979;
                    _5026 = _4980;
                    _5029 = max(1e-06f, _exposure2.x);
                    _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                    _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                    _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                    _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                    _5126 = _4370;
                    _5127 = _4369;
                    _5128 = _5024;
                    _5129 = _5025;
                    _5130 = _5026;
                  } else {
                    _4988 = 1.0f - _4311;
                    _5000 = (((_4369 * _4312) - _4369) * _4369) + 1.0f;
                    _5004 = (_4312 / ((_5000 * _5000) * 3.1415927f)) * (0.5f / ((((_4367 * _4988) + _4311) * _4365) + (_4367 * ((_4365 * _4988) + _4311))));
                    _5011 = saturate(_4365) * 0.39990234f;
                    _5019 = ((max((_5004 * _4946), 0.0f) * _5011) + (_4978 * 0.60009766f));
                    _5020 = ((max((_5004 * _4947), 0.0f) * _5011) + (_4979 * 0.60009766f));
                    _5021 = ((max((_5004 * _4948), 0.0f) * _5011) + (_4980 * 0.60009766f));
                    if (_4208 == 65) {
                      _5024 = _5019;
                      _5025 = _5020;
                      _5026 = _5021;
                      _5029 = max(1e-06f, _exposure2.x);
                      _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                      _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                      _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                      _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                      _5126 = _4370;
                      _5127 = _4369;
                      _5128 = _5024;
                      _5129 = _5025;
                      _5130 = _5026;
                    } else {
                      _5052 = _5019;
                      _5053 = _5020;
                      _5054 = _5021;
                      _5055 = _4932;
                      _5056 = _4932;
                      _5057 = _4932;
                      if (_4248) {
                        _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                        _5064 = _1708 - (_5060 * _4243);
                        _5065 = _1709 - (_5060 * _4244);
                        _5066 = _1710 - (_5060 * _4245);
                        _5067 = _4349 - _5064;
                        _5068 = _4350 - _5065;
                        _5069 = _4351 - _5066;
                        _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                        _5072 = _5067 * _5071;
                        _5073 = _5068 * _5071;
                        _5074 = _5069 * _5071;
                        _5075 = -0.0f - _5064;
                        _5076 = -0.0f - _5065;
                        _5077 = -0.0f - _5066;
                        _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                        _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                        _5083 = saturate(_4365);  // [sem: _4365_sat]
                        _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                        _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                        _5123 = _5055;
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                        _5127 = _5081;
                        _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                        _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                        _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                      } else {
                        _5123 = _5055;
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _4370;
                        _5127 = _4369;
                        _5128 = _5052;
                        _5129 = _5053;
                        _5130 = _5054;
                      }
                    }
                  }
                } else {
                  _5019 = _4978;
                  _5020 = _4979;
                  _5021 = _4980;
                  if (_4208 == 65) {
                    _5024 = _5019;
                    _5025 = _5020;
                    _5026 = _5021;
                    _5029 = max(1e-06f, _exposure2.x);
                    _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                    _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                    _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                    _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                    _5126 = _4370;
                    _5127 = _4369;
                    _5128 = _5024;
                    _5129 = _5025;
                    _5130 = _5026;
                  } else {
                    _5052 = _5019;
                    _5053 = _5020;
                    _5054 = _5021;
                    _5055 = _4932;
                    _5056 = _4932;
                    _5057 = _4932;
                    if (_4248) {
                      _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                      _5064 = _1708 - (_5060 * _4243);
                      _5065 = _1709 - (_5060 * _4244);
                      _5066 = _1710 - (_5060 * _4245);
                      _5067 = _4349 - _5064;
                      _5068 = _4350 - _5065;
                      _5069 = _4351 - _5066;
                      _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                      _5072 = _5067 * _5071;
                      _5073 = _5068 * _5071;
                      _5074 = _5069 * _5071;
                      _5075 = -0.0f - _5064;
                      _5076 = -0.0f - _5065;
                      _5077 = -0.0f - _5066;
                      _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                      _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                      _5083 = saturate(_4365);  // [sem: _4365_sat]
                      _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                      _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                      _5123 = _5055;
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                      _5127 = _5081;
                      _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                      _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                      _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                    } else {
                      _5123 = _5055;
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _4370;
                      _5127 = _4369;
                      _5128 = _5052;
                      _5129 = _5053;
                      _5130 = _5054;
                    }
                  }
                }
              }
            } else {
              _5123 = _4706;
              _5124 = _4707;
              _5125 = _4708;
              _5126 = _4370;
              _5127 = _4369;
              _5128 = _4703;
              _5129 = _4704;
              _5130 = _4705;
            }
            _5152 = select(_4712, _4883, _5128) * _3801;
            _5153 = select(_4712, _4884, _5129) * _3802;
            _5154 = select(_4712, _4885, _5130) * _3803;
            _5162 = _5126;
            _5163 = _5127;
            _5164 = select(_4712, 0.0f, _4700);
            _5165 = select(_4712, 0.0f, _4701);
            _5166 = select(_4712, 0.0f, _4702);
            _5167 = select(_4712, (_5152 + _4880), _5152);
            _5168 = select(_4712, (_5153 + _4881), _5153);
            _5169 = select(_4712, (_5154 + _4882), _5154);
            _5170 = (select(_4712, _4886, (-0.0f - min(-0.0f, (-0.0f - _5123)))) * _3801);
            _5171 = (select(_4712, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
            _5172 = (select(_4712, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
          } else {
            if ((_4364 > 0.0f) || (_4365 > 0.0f)) {
              _4880 = 0.0f;
              _4881 = 0.0f;
              _4882 = 0.0f;
              _4883 = 0.0f;
              _4884 = 0.0f;
              _4885 = 0.0f;
              _4886 = 0.0f;
              _4887 = 0.0f;
              _4888 = 0.0f;
              if (!_4710) {
                if (_4711) {
                  _5052 = _4703;
                  _5053 = _4704;
                  _5054 = _4705;
                  _5055 = _4706;
                  _5056 = _4707;
                  _5057 = _4708;
                  if (_4248) {
                    _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                    _5064 = _1708 - (_5060 * _4243);
                    _5065 = _1709 - (_5060 * _4244);
                    _5066 = _1710 - (_5060 * _4245);
                    _5067 = _4349 - _5064;
                    _5068 = _4350 - _5065;
                    _5069 = _4351 - _5066;
                    _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                    _5072 = _5067 * _5071;
                    _5073 = _5068 * _5071;
                    _5074 = _5069 * _5071;
                    _5075 = -0.0f - _5064;
                    _5076 = -0.0f - _5065;
                    _5077 = -0.0f - _5066;
                    _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                    _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                    _5083 = saturate(_4365);  // [sem: _4365_sat]
                    _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                    _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                    _5123 = _5055;
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                    _5127 = _5081;
                    _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                    _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                    _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                  } else {
                    _5123 = _5055;
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = _4370;
                    _5127 = _4369;
                    _5128 = _5052;
                    _5129 = _5053;
                    _5130 = _5054;
                  }
                } else {
                  _4891 = saturate(_4364);  // [sem: _4364_sat]
                  _4892 = 1.0f - _4306;
                  _4893 = 1.0f - _4372;
                  _4894 = _4893 * _4893;
                  _4897 = ((_4894 * _4894) * _4893) + _4372;
                  _4898 = 1.0f - _4891;
                  _4899 = _4898 * _4898;
                  _4904 = 1.0f - _4367;
                  _4905 = _4904 * _4904;
                  _4932 = (_4891 * 0.31830987f) * ((((_4372 * ((((_4892 * 34.5f) + -59.0f) * _4892) + 24.5f)) * exp2(-0.0f - (max(((_4892 * 73.2f) + -21.2f), 8.9f) * sqrt(_4369)))) + _4897) + ((((1.0f - ((_4899 * _4899) * (_4898 * 0.75f))) * (1.0f - ((_4905 * _4905) * (_4904 * 0.75f)))) - _4897) * saturate((_4892 * 2.2f) + -0.5f)));
                  _4935 = saturate(1.0f - saturate(_4370));  // [sem: expr_sat]
                  _4936 = _4935 * _4935;
                  _4938 = (_4936 * _4936) * _4935;
                  _4941 = _4938 * saturate(_4303 * 50.0f);
                  _4942 = 1.0f - _4938;
                  _4946 = (_4942 * _4302) + _4941;
                  _4947 = (_4942 * _4303) + _4941;
                  _4948 = (_4942 * _4304) + _4941;
                  if (!(_4208 == 29)) {
                    _4950 = saturate(_4365);  // [sem: _4365_sat]
                    _4951 = 1.0f - _4305;
                    _4963 = (((_4369 * _4306) - _4369) * _4369) + 1.0f;
                    _4967 = (_4306 / ((_4963 * _4963) * 3.1415927f)) * (0.5f / ((((_4367 * _4951) + _4305) * _4365) + (_4367 * ((_4365 * _4951) + _4305))));
                    _4978 = (max((_4967 * _4946), 0.0f) * _4950);
                    _4979 = (max((_4967 * _4947), 0.0f) * _4950);
                    _4980 = (max((_4967 * _4948), 0.0f) * _4950);
                  } else {
                    _4978 = 0.0f;
                    _4979 = 0.0f;
                    _4980 = 0.0f;
                  }
                  if (_4279) {
                    if (_4208 == 65) {
                      _5024 = _4978;
                      _5025 = _4979;
                      _5026 = _4980;
                      _5029 = max(1e-06f, _exposure2.x);
                      _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                      _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                      _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                      _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                      _5126 = _4370;
                      _5127 = _4369;
                      _5128 = _5024;
                      _5129 = _5025;
                      _5130 = _5026;
                    } else {
                      _4988 = 1.0f - _4311;
                      _5000 = (((_4369 * _4312) - _4369) * _4369) + 1.0f;
                      _5004 = (_4312 / ((_5000 * _5000) * 3.1415927f)) * (0.5f / ((((_4367 * _4988) + _4311) * _4365) + (_4367 * ((_4365 * _4988) + _4311))));
                      _5011 = saturate(_4365) * 0.39990234f;
                      _5019 = ((max((_5004 * _4946), 0.0f) * _5011) + (_4978 * 0.60009766f));
                      _5020 = ((max((_5004 * _4947), 0.0f) * _5011) + (_4979 * 0.60009766f));
                      _5021 = ((max((_5004 * _4948), 0.0f) * _5011) + (_4980 * 0.60009766f));
                      if (_4208 == 65) {
                        _5024 = _5019;
                        _5025 = _5020;
                        _5026 = _5021;
                        _5029 = max(1e-06f, _exposure2.x);
                        _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                        _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                        _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                        _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                        _5126 = _4370;
                        _5127 = _4369;
                        _5128 = _5024;
                        _5129 = _5025;
                        _5130 = _5026;
                      } else {
                        _5052 = _5019;
                        _5053 = _5020;
                        _5054 = _5021;
                        _5055 = _4932;
                        _5056 = _4932;
                        _5057 = _4932;
                        if (_4248) {
                          _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                          _5064 = _1708 - (_5060 * _4243);
                          _5065 = _1709 - (_5060 * _4244);
                          _5066 = _1710 - (_5060 * _4245);
                          _5067 = _4349 - _5064;
                          _5068 = _4350 - _5065;
                          _5069 = _4351 - _5066;
                          _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                          _5072 = _5067 * _5071;
                          _5073 = _5068 * _5071;
                          _5074 = _5069 * _5071;
                          _5075 = -0.0f - _5064;
                          _5076 = -0.0f - _5065;
                          _5077 = -0.0f - _5066;
                          _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                          _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                          _5083 = saturate(_4365);  // [sem: _4365_sat]
                          _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                          _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                          _5123 = _5055;
                          _5124 = _5056;
                          _5125 = _5057;
                          _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                          _5127 = _5081;
                          _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                          _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                          _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                        } else {
                          _5123 = _5055;
                          _5124 = _5056;
                          _5125 = _5057;
                          _5126 = _4370;
                          _5127 = _4369;
                          _5128 = _5052;
                          _5129 = _5053;
                          _5130 = _5054;
                        }
                      }
                    }
                  } else {
                    _5019 = _4978;
                    _5020 = _4979;
                    _5021 = _4980;
                    if (_4208 == 65) {
                      _5024 = _5019;
                      _5025 = _5020;
                      _5026 = _5021;
                      _5029 = max(1e-06f, _exposure2.x);
                      _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                      _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                      _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                      _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                      _5126 = _4370;
                      _5127 = _4369;
                      _5128 = _5024;
                      _5129 = _5025;
                      _5130 = _5026;
                    } else {
                      _5052 = _5019;
                      _5053 = _5020;
                      _5054 = _5021;
                      _5055 = _4932;
                      _5056 = _4932;
                      _5057 = _4932;
                      if (_4248) {
                        _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                        _5064 = _1708 - (_5060 * _4243);
                        _5065 = _1709 - (_5060 * _4244);
                        _5066 = _1710 - (_5060 * _4245);
                        _5067 = _4349 - _5064;
                        _5068 = _4350 - _5065;
                        _5069 = _4351 - _5066;
                        _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                        _5072 = _5067 * _5071;
                        _5073 = _5068 * _5071;
                        _5074 = _5069 * _5071;
                        _5075 = -0.0f - _5064;
                        _5076 = -0.0f - _5065;
                        _5077 = -0.0f - _5066;
                        _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                        _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                        _5083 = saturate(_4365);  // [sem: _4365_sat]
                        _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                        _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                        _5123 = _5055;
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                        _5127 = _5081;
                        _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                        _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                        _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                      } else {
                        _5123 = _5055;
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _4370;
                        _5127 = _4369;
                        _5128 = _5052;
                        _5129 = _5053;
                        _5130 = _5054;
                      }
                    }
                  }
                }
              } else {
                _5123 = _4706;
                _5124 = _4707;
                _5125 = _4708;
                _5126 = _4370;
                _5127 = _4369;
                _5128 = _4703;
                _5129 = _4704;
                _5130 = _4705;
              }
              _5152 = select(_4712, _4883, _5128) * _3801;
              _5153 = select(_4712, _4884, _5129) * _3802;
              _5154 = select(_4712, _4885, _5130) * _3803;
              _5162 = _5126;
              _5163 = _5127;
              _5164 = select(_4712, 0.0f, _4700);
              _5165 = select(_4712, 0.0f, _4701);
              _5166 = select(_4712, 0.0f, _4702);
              _5167 = select(_4712, (_5152 + _4880), _5152);
              _5168 = select(_4712, (_5153 + _4881), _5153);
              _5169 = select(_4712, (_5154 + _4882), _5154);
              _5170 = (select(_4712, _4886, (-0.0f - min(-0.0f, (-0.0f - _5123)))) * _3801);
              _5171 = (select(_4712, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
              _5172 = (select(_4712, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
            } else {
              _5162 = _4370;
              _5163 = _4369;
              _5164 = _4700;
              _5165 = _4701;
              _5166 = _4702;
              _5167 = _4703;
              _5168 = _4704;
              _5169 = _4705;
              _5170 = _4706;
              _5171 = _4707;
              _5172 = _4708;
            }
          }
        } else {
          _5162 = _4370;
          _5163 = _4369;
          _5164 = _4700;
          _5165 = _4701;
          _5166 = _4702;
          _5167 = _4703;
          _5168 = _4704;
          _5169 = _4705;
          _5170 = _4706;
          _5171 = _4707;
          _5172 = _4708;
        }
      } else {
        _5162 = _4370;
        _5163 = _4369;
        _5164 = _4684;
        _5165 = _4685;
        _5166 = _4686;
        _5167 = _4696;
        _5168 = _4697;
        _5169 = _4698;
        _5170 = _4673;
        _5171 = _4675;
        _5172 = _4677;
      }
    } else {
      _4700 = 0.0f;
      _4701 = 0.0f;
      _4702 = 0.0f;
      _4703 = 0.0f;
      _4704 = 0.0f;
      _4705 = 0.0f;
      _4706 = 0.0f;
      _4707 = 0.0f;
      _4708 = 0.0f;
      if (!_4374) {
        _4710 = (_4208 == 33);
        _4711 = (_4208 == 54);
        _4712 = _4710 || _4711;
        if (_4712) {
          _4727 = (saturate(_4364) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4212) + 1.0f);
          _4733 = max(dot(float3(_4153, _4154, _4155), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4734 = sqrt(_4153);
          _4735 = sqrt(_4154);
          _4736 = sqrt(_4155);
          _4737 = _4734 - _4733;
          _4738 = _4735 - _4733;
          _4739 = _4736 - _4733;
          _4746 = saturate(1.0f - (pow(_4367, 4.0f)));  // [sem: expr_sat]
          _4759 = (((_4738 * _4209) + _4733) + ((_4738 * (_4212 - _4209)) * _4746)) * _4210;
          _4762 = saturate(1.0f - saturate(_4370));  // [sem: expr_sat]
          _4763 = _4762 * _4762;
          _4765 = (_4763 * _4763) * _4762;
          _4768 = _4765 * saturate(_4759 * 50.0f);
          _4769 = 1.0f - _4765;
          _4770 = _4769 * _4210;
          _4774 = (_4770 * (((_4737 * _4209) + _4733) + (_4746 * (_4737 * (_4212 - _4209))))) + _4768;
          _4775 = (_4769 * _4759) + _4768;
          _4776 = (_4770 * (((_4739 * _4209) + _4733) + ((_4739 * (_4212 - _4209)) * _4746))) + _4768;
          _4777 = min(_4369, 0.9999f);
          _4778 = _4777 * _4777;
          _4779 = 1.0f - _4778;
          _4791 = (((exp2(((-0.0f - _4778) / (_4779 * _4306)) * 1.442695f) * 4.0f) / (_4779 * _4779)) + 1.0f) / ((_4306 * 12.566371f) + 3.1415927f);
          _4795 = ((_4367 + _4365) - (_4367 * _4365)) * 4.0f;
          _4799 = (_4774 * _4791) / _4795;
          _4800 = (_4775 * _4791) / _4795;
          _4801 = (_4776 * _4791) / _4795;
          _4802 = 1.0f - _4305;
          _4814 = (((_4369 * _4306) - _4369) * _4369) + 1.0f;
          _4818 = (_4306 / ((_4814 * _4814) * 3.1415927f)) * (0.5f / ((((_4367 * _4802) + _4305) * _4364) + (_4367 * ((_4364 * _4802) + _4305))));
          _4834 = saturate(_4365);  // [sem: _4365_sat]
          _4839 = (_4211 * 1.5f) + 2.5f;
          _4840 = _4839 * _4839;
          _4850 = (max(0.0f, (0.3f - _4364)) * 0.25f) * ((exp2(_4840 * -0.48089835f) * 3.0f) + exp2(_4840 * -1.442695f));
          _4875 = (((1.0f - _4212) * 0.4774648f) * saturate(_4211)) * saturate((pow(_4369, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4364))) * 3.0f));
          _4880 = (_4875 * _4734);
          _4881 = (_4875 * _4735);
          _4882 = (_4875 * _4736);
          _4883 = ((((max((_4818 * _4774), 0.0f) - _4799) * _4209) + _4799) * _4834);
          _4884 = ((((max((_4818 * _4775), 0.0f) - _4800) * _4209) + _4800) * _4834);
          _4885 = ((((max((_4818 * _4776), 0.0f) - _4801) * _4209) + _4801) * _4834);
          _4886 = (((_4734 * _3801) * _4850) + _4727);
          _4887 = (((_4735 * _3802) * _4850) + _4727);
          _4888 = (((_4736 * _3803) * _4850) + _4727);
          if (!_4710) {
            if (_4711) {
              _5052 = _4703;
              _5053 = _4704;
              _5054 = _4705;
              _5055 = _4706;
              _5056 = _4707;
              _5057 = _4708;
              if (_4248) {
                _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                _5064 = _1708 - (_5060 * _4243);
                _5065 = _1709 - (_5060 * _4244);
                _5066 = _1710 - (_5060 * _4245);
                _5067 = _4349 - _5064;
                _5068 = _4350 - _5065;
                _5069 = _4351 - _5066;
                _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                _5072 = _5067 * _5071;
                _5073 = _5068 * _5071;
                _5074 = _5069 * _5071;
                _5075 = -0.0f - _5064;
                _5076 = -0.0f - _5065;
                _5077 = -0.0f - _5066;
                _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                _5083 = saturate(_4365);  // [sem: _4365_sat]
                _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                _5123 = _5055;
                _5124 = _5056;
                _5125 = _5057;
                _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                _5127 = _5081;
                _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
              } else {
                _5123 = _5055;
                _5124 = _5056;
                _5125 = _5057;
                _5126 = _4370;
                _5127 = _4369;
                _5128 = _5052;
                _5129 = _5053;
                _5130 = _5054;
              }
            } else {
              _4891 = saturate(_4364);  // [sem: _4364_sat]
              _4892 = 1.0f - _4306;
              _4893 = 1.0f - _4372;
              _4894 = _4893 * _4893;
              _4897 = ((_4894 * _4894) * _4893) + _4372;
              _4898 = 1.0f - _4891;
              _4899 = _4898 * _4898;
              _4904 = 1.0f - _4367;
              _4905 = _4904 * _4904;
              _4932 = (_4891 * 0.31830987f) * ((((_4372 * ((((_4892 * 34.5f) + -59.0f) * _4892) + 24.5f)) * exp2(-0.0f - (max(((_4892 * 73.2f) + -21.2f), 8.9f) * sqrt(_4369)))) + _4897) + ((((1.0f - ((_4899 * _4899) * (_4898 * 0.75f))) * (1.0f - ((_4905 * _4905) * (_4904 * 0.75f)))) - _4897) * saturate((_4892 * 2.2f) + -0.5f)));
              _4935 = saturate(1.0f - saturate(_4370));  // [sem: expr_sat]
              _4936 = _4935 * _4935;
              _4938 = (_4936 * _4936) * _4935;
              _4941 = _4938 * saturate(_4303 * 50.0f);
              _4942 = 1.0f - _4938;
              _4946 = (_4942 * _4302) + _4941;
              _4947 = (_4942 * _4303) + _4941;
              _4948 = (_4942 * _4304) + _4941;
              if (!(_4208 == 29)) {
                _4950 = saturate(_4365);  // [sem: _4365_sat]
                _4951 = 1.0f - _4305;
                _4963 = (((_4369 * _4306) - _4369) * _4369) + 1.0f;
                _4967 = (_4306 / ((_4963 * _4963) * 3.1415927f)) * (0.5f / ((((_4367 * _4951) + _4305) * _4365) + (_4367 * ((_4365 * _4951) + _4305))));
                _4978 = (max((_4967 * _4946), 0.0f) * _4950);
                _4979 = (max((_4967 * _4947), 0.0f) * _4950);
                _4980 = (max((_4967 * _4948), 0.0f) * _4950);
              } else {
                _4978 = 0.0f;
                _4979 = 0.0f;
                _4980 = 0.0f;
              }
              if (_4279) {
                if (_4208 == 65) {
                  _5024 = _4978;
                  _5025 = _4979;
                  _5026 = _4980;
                  _5029 = max(1e-06f, _exposure2.x);
                  _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                  _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                  _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                  _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                  _5126 = _4370;
                  _5127 = _4369;
                  _5128 = _5024;
                  _5129 = _5025;
                  _5130 = _5026;
                } else {
                  _4988 = 1.0f - _4311;
                  _5000 = (((_4369 * _4312) - _4369) * _4369) + 1.0f;
                  _5004 = (_4312 / ((_5000 * _5000) * 3.1415927f)) * (0.5f / ((((_4367 * _4988) + _4311) * _4365) + (_4367 * ((_4365 * _4988) + _4311))));
                  _5011 = saturate(_4365) * 0.39990234f;
                  _5019 = ((max((_5004 * _4946), 0.0f) * _5011) + (_4978 * 0.60009766f));
                  _5020 = ((max((_5004 * _4947), 0.0f) * _5011) + (_4979 * 0.60009766f));
                  _5021 = ((max((_5004 * _4948), 0.0f) * _5011) + (_4980 * 0.60009766f));
                  if (_4208 == 65) {
                    _5024 = _5019;
                    _5025 = _5020;
                    _5026 = _5021;
                    _5029 = max(1e-06f, _exposure2.x);
                    _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                    _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                    _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                    _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                    _5126 = _4370;
                    _5127 = _4369;
                    _5128 = _5024;
                    _5129 = _5025;
                    _5130 = _5026;
                  } else {
                    _5052 = _5019;
                    _5053 = _5020;
                    _5054 = _5021;
                    _5055 = _4932;
                    _5056 = _4932;
                    _5057 = _4932;
                    if (_4248) {
                      _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                      _5064 = _1708 - (_5060 * _4243);
                      _5065 = _1709 - (_5060 * _4244);
                      _5066 = _1710 - (_5060 * _4245);
                      _5067 = _4349 - _5064;
                      _5068 = _4350 - _5065;
                      _5069 = _4351 - _5066;
                      _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                      _5072 = _5067 * _5071;
                      _5073 = _5068 * _5071;
                      _5074 = _5069 * _5071;
                      _5075 = -0.0f - _5064;
                      _5076 = -0.0f - _5065;
                      _5077 = -0.0f - _5066;
                      _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                      _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                      _5083 = saturate(_4365);  // [sem: _4365_sat]
                      _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                      _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                      _5123 = _5055;
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                      _5127 = _5081;
                      _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                      _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                      _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                    } else {
                      _5123 = _5055;
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _4370;
                      _5127 = _4369;
                      _5128 = _5052;
                      _5129 = _5053;
                      _5130 = _5054;
                    }
                  }
                }
              } else {
                _5019 = _4978;
                _5020 = _4979;
                _5021 = _4980;
                if (_4208 == 65) {
                  _5024 = _5019;
                  _5025 = _5020;
                  _5026 = _5021;
                  _5029 = max(1e-06f, _exposure2.x);
                  _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                  _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                  _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                  _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                  _5126 = _4370;
                  _5127 = _4369;
                  _5128 = _5024;
                  _5129 = _5025;
                  _5130 = _5026;
                } else {
                  _5052 = _5019;
                  _5053 = _5020;
                  _5054 = _5021;
                  _5055 = _4932;
                  _5056 = _4932;
                  _5057 = _4932;
                  if (_4248) {
                    _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                    _5064 = _1708 - (_5060 * _4243);
                    _5065 = _1709 - (_5060 * _4244);
                    _5066 = _1710 - (_5060 * _4245);
                    _5067 = _4349 - _5064;
                    _5068 = _4350 - _5065;
                    _5069 = _4351 - _5066;
                    _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                    _5072 = _5067 * _5071;
                    _5073 = _5068 * _5071;
                    _5074 = _5069 * _5071;
                    _5075 = -0.0f - _5064;
                    _5076 = -0.0f - _5065;
                    _5077 = -0.0f - _5066;
                    _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                    _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                    _5083 = saturate(_4365);  // [sem: _4365_sat]
                    _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                    _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                    _5123 = _5055;
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                    _5127 = _5081;
                    _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                    _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                    _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                  } else {
                    _5123 = _5055;
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = _4370;
                    _5127 = _4369;
                    _5128 = _5052;
                    _5129 = _5053;
                    _5130 = _5054;
                  }
                }
              }
            }
          } else {
            _5123 = _4706;
            _5124 = _4707;
            _5125 = _4708;
            _5126 = _4370;
            _5127 = _4369;
            _5128 = _4703;
            _5129 = _4704;
            _5130 = _4705;
          }
          _5152 = select(_4712, _4883, _5128) * _3801;
          _5153 = select(_4712, _4884, _5129) * _3802;
          _5154 = select(_4712, _4885, _5130) * _3803;
          _5162 = _5126;
          _5163 = _5127;
          _5164 = select(_4712, 0.0f, _4700);
          _5165 = select(_4712, 0.0f, _4701);
          _5166 = select(_4712, 0.0f, _4702);
          _5167 = select(_4712, (_5152 + _4880), _5152);
          _5168 = select(_4712, (_5153 + _4881), _5153);
          _5169 = select(_4712, (_5154 + _4882), _5154);
          _5170 = (select(_4712, _4886, (-0.0f - min(-0.0f, (-0.0f - _5123)))) * _3801);
          _5171 = (select(_4712, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
          _5172 = (select(_4712, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
        } else {
          if ((_4364 > 0.0f) || (_4365 > 0.0f)) {
            _4880 = 0.0f;
            _4881 = 0.0f;
            _4882 = 0.0f;
            _4883 = 0.0f;
            _4884 = 0.0f;
            _4885 = 0.0f;
            _4886 = 0.0f;
            _4887 = 0.0f;
            _4888 = 0.0f;
            if (!_4710) {
              if (_4711) {
                _5052 = _4703;
                _5053 = _4704;
                _5054 = _4705;
                _5055 = _4706;
                _5056 = _4707;
                _5057 = _4708;
                if (_4248) {
                  _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                  _5064 = _1708 - (_5060 * _4243);
                  _5065 = _1709 - (_5060 * _4244);
                  _5066 = _1710 - (_5060 * _4245);
                  _5067 = _4349 - _5064;
                  _5068 = _4350 - _5065;
                  _5069 = _4351 - _5066;
                  _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                  _5072 = _5067 * _5071;
                  _5073 = _5068 * _5071;
                  _5074 = _5069 * _5071;
                  _5075 = -0.0f - _5064;
                  _5076 = -0.0f - _5065;
                  _5077 = -0.0f - _5066;
                  _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                  _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                  _5083 = saturate(_4365);  // [sem: _4365_sat]
                  _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                  _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                  _5123 = _5055;
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                  _5127 = _5081;
                  _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                  _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                  _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                } else {
                  _5123 = _5055;
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = _4370;
                  _5127 = _4369;
                  _5128 = _5052;
                  _5129 = _5053;
                  _5130 = _5054;
                }
              } else {
                _4891 = saturate(_4364);  // [sem: _4364_sat]
                _4892 = 1.0f - _4306;
                _4893 = 1.0f - _4372;
                _4894 = _4893 * _4893;
                _4897 = ((_4894 * _4894) * _4893) + _4372;
                _4898 = 1.0f - _4891;
                _4899 = _4898 * _4898;
                _4904 = 1.0f - _4367;
                _4905 = _4904 * _4904;
                _4932 = (_4891 * 0.31830987f) * ((((_4372 * ((((_4892 * 34.5f) + -59.0f) * _4892) + 24.5f)) * exp2(-0.0f - (max(((_4892 * 73.2f) + -21.2f), 8.9f) * sqrt(_4369)))) + _4897) + ((((1.0f - ((_4899 * _4899) * (_4898 * 0.75f))) * (1.0f - ((_4905 * _4905) * (_4904 * 0.75f)))) - _4897) * saturate((_4892 * 2.2f) + -0.5f)));
                _4935 = saturate(1.0f - saturate(_4370));  // [sem: expr_sat]
                _4936 = _4935 * _4935;
                _4938 = (_4936 * _4936) * _4935;
                _4941 = _4938 * saturate(_4303 * 50.0f);
                _4942 = 1.0f - _4938;
                _4946 = (_4942 * _4302) + _4941;
                _4947 = (_4942 * _4303) + _4941;
                _4948 = (_4942 * _4304) + _4941;
                if (!(_4208 == 29)) {
                  _4950 = saturate(_4365);  // [sem: _4365_sat]
                  _4951 = 1.0f - _4305;
                  _4963 = (((_4369 * _4306) - _4369) * _4369) + 1.0f;
                  _4967 = (_4306 / ((_4963 * _4963) * 3.1415927f)) * (0.5f / ((((_4367 * _4951) + _4305) * _4365) + (_4367 * ((_4365 * _4951) + _4305))));
                  _4978 = (max((_4967 * _4946), 0.0f) * _4950);
                  _4979 = (max((_4967 * _4947), 0.0f) * _4950);
                  _4980 = (max((_4967 * _4948), 0.0f) * _4950);
                } else {
                  _4978 = 0.0f;
                  _4979 = 0.0f;
                  _4980 = 0.0f;
                }
                if (_4279) {
                  if (_4208 == 65) {
                    _5024 = _4978;
                    _5025 = _4979;
                    _5026 = _4980;
                    _5029 = max(1e-06f, _exposure2.x);
                    _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                    _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                    _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                    _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                    _5126 = _4370;
                    _5127 = _4369;
                    _5128 = _5024;
                    _5129 = _5025;
                    _5130 = _5026;
                  } else {
                    _4988 = 1.0f - _4311;
                    _5000 = (((_4369 * _4312) - _4369) * _4369) + 1.0f;
                    _5004 = (_4312 / ((_5000 * _5000) * 3.1415927f)) * (0.5f / ((((_4367 * _4988) + _4311) * _4365) + (_4367 * ((_4365 * _4988) + _4311))));
                    _5011 = saturate(_4365) * 0.39990234f;
                    _5019 = ((max((_5004 * _4946), 0.0f) * _5011) + (_4978 * 0.60009766f));
                    _5020 = ((max((_5004 * _4947), 0.0f) * _5011) + (_4979 * 0.60009766f));
                    _5021 = ((max((_5004 * _4948), 0.0f) * _5011) + (_4980 * 0.60009766f));
                    if (_4208 == 65) {
                      _5024 = _5019;
                      _5025 = _5020;
                      _5026 = _5021;
                      _5029 = max(1e-06f, _exposure2.x);
                      _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                      _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                      _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                      _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                      _5126 = _4370;
                      _5127 = _4369;
                      _5128 = _5024;
                      _5129 = _5025;
                      _5130 = _5026;
                    } else {
                      _5052 = _5019;
                      _5053 = _5020;
                      _5054 = _5021;
                      _5055 = _4932;
                      _5056 = _4932;
                      _5057 = _4932;
                      if (_4248) {
                        _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                        _5064 = _1708 - (_5060 * _4243);
                        _5065 = _1709 - (_5060 * _4244);
                        _5066 = _1710 - (_5060 * _4245);
                        _5067 = _4349 - _5064;
                        _5068 = _4350 - _5065;
                        _5069 = _4351 - _5066;
                        _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                        _5072 = _5067 * _5071;
                        _5073 = _5068 * _5071;
                        _5074 = _5069 * _5071;
                        _5075 = -0.0f - _5064;
                        _5076 = -0.0f - _5065;
                        _5077 = -0.0f - _5066;
                        _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                        _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                        _5083 = saturate(_4365);  // [sem: _4365_sat]
                        _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                        _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                        _5123 = _5055;
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                        _5127 = _5081;
                        _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                        _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                        _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                      } else {
                        _5123 = _5055;
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _4370;
                        _5127 = _4369;
                        _5128 = _5052;
                        _5129 = _5053;
                        _5130 = _5054;
                      }
                    }
                  }
                } else {
                  _5019 = _4978;
                  _5020 = _4979;
                  _5021 = _4980;
                  if (_4208 == 65) {
                    _5024 = _5019;
                    _5025 = _5020;
                    _5026 = _5021;
                    _5029 = max(1e-06f, _exposure2.x);
                    _5038 = ((_4891 * 50.265484f) * (pow(_4367, 16.0f))) / (((_5029 * _5029) * 1e+06f) + 1.0f);
                    _5123 = ((((_5038 * _4153) - _4932) * _4207) + _4932);
                    _5124 = ((((_5038 * _4154) - _4932) * _4207) + _4932);
                    _5125 = ((((_5038 * _4155) - _4932) * _4207) + _4932);
                    _5126 = _4370;
                    _5127 = _4369;
                    _5128 = _5024;
                    _5129 = _5025;
                    _5130 = _5026;
                  } else {
                    _5052 = _5019;
                    _5053 = _5020;
                    _5054 = _5021;
                    _5055 = _4932;
                    _5056 = _4932;
                    _5057 = _4932;
                    if (_4248) {
                      _5060 = dot(float3(_1708, _1709, _1710), float3(_4243, _4244, _4245)) * 2.0f;
                      _5064 = _1708 - (_5060 * _4243);
                      _5065 = _1709 - (_5060 * _4244);
                      _5066 = _1710 - (_5060 * _4245);
                      _5067 = _4349 - _5064;
                      _5068 = _4350 - _5065;
                      _5069 = _4351 - _5066;
                      _5071 = rsqrt(dot(float3(_5067, _5068, _5069), float3(_5067, _5068, _5069)));  // [sem: invLength]
                      _5072 = _5067 * _5071;
                      _5073 = _5068 * _5071;
                      _5074 = _5069 * _5071;
                      _5075 = -0.0f - _5064;
                      _5076 = -0.0f - _5065;
                      _5077 = -0.0f - _5066;
                      _5079 = saturate(dot(float3(_4243, _4244, _4245), float3(_5075, _5076, _5077)));  // [sem: expr_sat]
                      _5081 = saturate(dot(float3(_4243, _4244, _4245), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                      _5083 = saturate(_4365);  // [sem: _4365_sat]
                      _5094 = 1.0f - ((_5081 * _5081) * 0.9f);
                      _5097 = (0.03183099f / (_5094 * _5094)) * (0.5f / ((((_5079 * 0.9f) + 0.1f) * _4365) + (_5079 * ((_4365 * 0.9f) + 0.1f))));
                      _5123 = _5055;
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = dot(float3(_5075, _5076, _5077), float3(_5072, _5073, _5074));
                      _5127 = _5081;
                      _5128 = (((float(half(max((_5097 * _4153), 0.0f) * _5083)) - _5052) * 0.875f) + _5052);
                      _5129 = (((float(half(max((_5097 * _4154), 0.0f) * _5083)) - _5053) * 0.875f) + _5053);
                      _5130 = (((float(half(max((_5097 * _4155), 0.0f) * _5083)) - _5054) * 0.875f) + _5054);
                    } else {
                      _5123 = _5055;
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _4370;
                      _5127 = _4369;
                      _5128 = _5052;
                      _5129 = _5053;
                      _5130 = _5054;
                    }
                  }
                }
              }
            } else {
              _5123 = _4706;
              _5124 = _4707;
              _5125 = _4708;
              _5126 = _4370;
              _5127 = _4369;
              _5128 = _4703;
              _5129 = _4704;
              _5130 = _4705;
            }
            _5152 = select(_4712, _4883, _5128) * _3801;
            _5153 = select(_4712, _4884, _5129) * _3802;
            _5154 = select(_4712, _4885, _5130) * _3803;
            _5162 = _5126;
            _5163 = _5127;
            _5164 = select(_4712, 0.0f, _4700);
            _5165 = select(_4712, 0.0f, _4701);
            _5166 = select(_4712, 0.0f, _4702);
            _5167 = select(_4712, (_5152 + _4880), _5152);
            _5168 = select(_4712, (_5153 + _4881), _5153);
            _5169 = select(_4712, (_5154 + _4882), _5154);
            _5170 = (select(_4712, _4886, (-0.0f - min(-0.0f, (-0.0f - _5123)))) * _3801);
            _5171 = (select(_4712, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
            _5172 = (select(_4712, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
          } else {
            _5162 = _4370;
            _5163 = _4369;
            _5164 = _4700;
            _5165 = _4701;
            _5166 = _4702;
            _5167 = _4703;
            _5168 = _4704;
            _5169 = _4705;
            _5170 = _4706;
            _5171 = _4707;
            _5172 = _4708;
          }
        }
      } else {
        _5162 = _4370;
        _5163 = _4369;
        _5164 = _4700;
        _5165 = _4701;
        _5166 = _4702;
        _5167 = _4703;
        _5168 = _4704;
        _5169 = _4705;
        _5170 = _4706;
        _5171 = _4707;
        _5172 = _4708;
      }
    }
    if (_4332) {
      _5176 = max(0.0f, (0.3f - _4364)) * 0.23190688f;
      _5184 = ((_5176 * _3801) + _5170);
      _5185 = ((_5176 * _3802) + _5171);
      _5186 = ((_5176 * _3803) + _5172);
    } else {
      _5184 = _5170;
      _5185 = _5171;
      _5186 = _5172;
    }
    if (_4215) {
      _5190 = max(0.0f, (0.3f - _4364)) * 0.23190688f;
      _5198 = ((_5190 * _3801) + _5184);
      _5199 = ((_5190 * _3802) + _5185);
      _5200 = ((_5190 * _3803) + _5186);
    } else {
      _5198 = _5184;
      _5199 = _5185;
      _5200 = _5186;
    }
    _5202 = 1.0f - (_5162 * 0.85f);
    if (_4279) {
      _5206 = max(4.0f, _4337);
      _5207 = _5206 * _5206;
      _5209 = exp2(_5207 * -225.4211f);
      _5214 = exp2(_5207 * -29.807749f);
      _5222 = exp2(_5207 * -7.7149463f);
      _5228 = exp2(_5207 * -2.5444357f);
      _5230 = _5228 * 0.007f;
      _5235 = exp2(_5207 * -0.72497237f);
      _5250 = saturate(dot(float3(_4349, _4350, _4351), float3((-0.0f - _3280), (-0.0f - _3281), (-0.0f - _3282))) + 0.3f) * 0.31830987f;
      _5538 = ((_5250 * ((((((_5214 * 0.1f) + (_5209 * 0.233f)) + (_5222 * 0.118f)) + (_5228 * 0.113f)) + (_5235 * 0.358f)) + (exp2(_5207 * -0.19469568f) * 0.078f))) + _5198);
      _5539 = ((_5250 * (((((_5214 * 0.336f) + (_5209 * 0.455f)) + (_5222 * 0.198f)) + _5230) + (_5235 * 0.004f))) + _5199);
      _5540 = ((_5250 * (((_5214 * 0.344f) + (_5209 * 0.649f)) + _5230)) + _5200);
      _5541 = _5538 * _4353;
      _5542 = _5539 * _4354;
      _5543 = _5540 * _4355;
      _5545 = (_5167 * _4353) * _3801;
      _5547 = (_5168 * _4354) * _3802;
      _5549 = (_5169 * _4355) * _3803;
      bool __branch_chain_5537;
      if (_4208 == 97) {
        _5565 = _5545;
        _5566 = _5547;
        _5567 = _5549;
        _5568 = _5541;
        _5569 = _5542;
        _5570 = _5543;
        _5571 = _5164;
        _5572 = _5165;
        _5573 = _5166;
        _5574 = _3801;
        _5575 = _3802;
        _5576 = _3803;
        __branch_chain_5537 = true;
      } else {
        _5552 = _5545;
        _5553 = _5547;
        _5554 = _5549;
        _5555 = _5541;
        _5556 = _5542;
        _5557 = _5543;
        _5558 = _5164;
        _5559 = _5165;
        _5560 = _5166;
        _5561 = _3801;
        _5562 = _3802;
        _5563 = _3803;
        if (_4314) {
          _5565 = _5552;
          _5566 = _5553;
          _5567 = _5554;
          _5568 = _5555;
          _5569 = _5556;
          _5570 = _5557;
          _5571 = _5558;
          _5572 = _5559;
          _5573 = _5560;
          _5574 = _5561;
          _5575 = _5562;
          _5576 = _5563;
          __branch_chain_5537 = true;
        } else {
          _5706 = _5555;
          _5707 = _5556;
          _5708 = _5557;
          _5709 = _5558;
          _5710 = _5559;
          _5711 = _5560;
          _5712 = _5552;
          _5713 = _5553;
          _5714 = _5554;
          __branch_chain_5537 = false;
        }
      }
      if (__branch_chain_5537) {
        if ((_123 < 1000.0f) && (_3788 == 0.0h)) {
          if (!(abs(_3281) > 0.99f)) {
            _5584 = -0.0f - _3282;
            _5586 = rsqrt(dot(float3(_5584, 0.0f, _3280), float3(_5584, 0.0f, _3280)));  // [sem: invLength]
            _5590 = (_5586 * _5584);
            _5591 = (_5586 * _3280);
          } else {
            _5590 = 1.0f;
            _5591 = 0.0f;
          }
          _5593 = -0.0f - (_3281 * _5591);
          _5596 = (_5591 * _3280) - (_5590 * _3282);
          _5597 = _5590 * _3281;
          _5599 = rsqrt(dot(float3(_5593, _5596, _5597), float3(_5593, _5596, _5597)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5607 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5590, 0.0f, _5591), float3(_3943, _3944, _3946)), dot(float3((_5599 * _5593), (_5596 * _5599), (_5599 * _5597)), float3(_3943, _3944, _3946))), 0.0f);
          _5611 = _5607.x + -0.5f;
          _5612 = _5607.y + -0.5f;
          _5613 = _5607.z + -0.5f;
          _5615 = rsqrt(dot(float3(_5611, _5612, _5613), float3(_5611, _5612, _5613)));  // [sem: invLength]
          _5619 = (_5611 * _5615) + _4243;
          _5620 = (_5612 * _5615) + _4244;
          _5621 = (_5613 * _5615) + _4245;
          _5623 = rsqrt(dot(float3(_5619, _5620, _5621), float3(_5619, _5620, _5621)));  // [sem: invLength]
          _5624 = _5619 * _5623;
          _5625 = _5620 * _5623;
          _5626 = _5621 * _5623;
          _5638 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5639 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
          _5642 = saturate(_5638 * _5638);  // [sem: expr_sat]
          _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
          _5657 = dot(float3((-0.0f - _5624), (-0.0f - _5625), (-0.0f - _5626)), float3(_4349, _4350, _4351));
          _5659 = saturate(dot(float3(_5624, _5625, _5626), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
          _5661 = saturate(1.0f - _5162);  // [sem: expr_sat]
          _5662 = _5661 * _5661;
          _5664 = (_5662 * _5662) * _5661;
          _5680 = 1.0f - ((_5163 * _5163) * 0.9999f);
          _5687 = (max((((3.1830987e-05f / (_5680 * _5680)) * (0.5f / ((((_5659 * 0.9999f) + 0.0001f) * _5657) + (_5659 * ((_5657 * 0.9999f) + 0.0001f))))) * (lerp(_5664, 1.0f, 0.08f))), 0.0f) * saturate(_5657)) + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3(_5624, _5625, _5626)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5692 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))) * (1.0f - ((_5642 * _5642) * (3.0f - (_5642 * 2.0f)))));
          _5706 = _5568;
          _5707 = _5569;
          _5708 = _5570;
          _5709 = _5571;
          _5710 = _5572;
          _5711 = _5573;
          _5712 = ((((_5692 * _4353) * _5574) * _5687) + _5565);
          _5713 = ((((_5692 * _4354) * _5575) * _5687) + _5566);
          _5714 = ((((_5692 * _4355) * _5576) * _5687) + _5567);
        } else {
          _5706 = _5568;
          _5707 = _5569;
          _5708 = _5570;
          _5709 = _5571;
          _5710 = _5572;
          _5711 = _5573;
          _5712 = _5565;
          _5713 = _5566;
          _5714 = _5567;
        }
      }
    } else {
      if (_4375) {
        _5260 = dot(float3(_4153, _4154, _4155), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5263 = _5260 + (_1643 - (_5260 * _1643));
        _5270 = (pow(_3801, 1.2f));
        _5271 = (pow(_3802, 1.2f));
        _5272 = (pow(_3803, 1.2f));
        _5278 = saturate(abs(dot(float3(_4349, _4350, _4351), float3(_1594, _1595, _1596))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5287 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5278, _4163, saturate(sqrt(sqrt(_4153)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5290 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5278, _4163, saturate(sqrt(sqrt(_4154)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5293 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5278, _4163, saturate(sqrt(sqrt(_4155)))), 0.0f);
        _5302 = min(0.99f, _5287.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5303 = min(0.99f, _5290.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5304 = min(0.99f, _5293.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5305 = min(0.99f, _5287.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5306 = min(0.99f, _5290.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5307 = min(0.99f, _5293.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5308 = _5302 * _5302;
        _5309 = _5303 * _5303;
        _5310 = _5304 * _5304;
        _5311 = _5305 * _5305;
        _5312 = _5306 * _5306;
        _5313 = _5307 * _5307;
        _5314 = _5311 * _5305;
        _5315 = _5312 * _5306;
        _5316 = _5313 * _5307;
        _5317 = 1.0f - _5308;
        _5318 = 1.0f - _5309;
        _5319 = 1.0f - _5310;
        _5329 = _5317 * _5317;
        _5330 = _5318 * _5318;
        _5331 = _5319 * _5319;
        _5332 = _5329 * _5317;
        _5333 = _5330 * _5318;
        _5334 = _5331 * _5319;
        _5342 = min(max(_4163, 0.18f), 0.6f);
        _5343 = _5342 * _5342;
        _5344 = _5343 * 0.25f;
        _5345 = _5343 * 4.0f;
        _5347 = (_5303 + _5302) + _5304;
        _5348 = _5302 / _5347;
        _5349 = _5303 / _5347;
        _5350 = _5304 / _5347;
        _5351 = dot(float3(_5343, _5344, _5345), float3(_5348, _5349, _5350));
        _5352 = _5351 * _5351;
        _5356 = (asin(min(max(dot(float3(_1594, _1595, _1596), float3(_1708, _1709, _1710)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1594, _1595, _1596), float3(_4349, _4350, _4351)), -1.0f), 1.0f))) * 0.5f;
        _5357 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5348, _5349, _5350));
        _5367 = _5357 * _5357;
        _5390 = (_5306 + _5305) + _5307;
        _5394 = dot(float3(_5343, _5344, _5345), float3((_5305 / _5390), (_5306 / _5390), (_5307 / _5390)));
        _5398 = sqrt((_5394 * _5394) + (_5352 * 2.0f));
        _5416 = (_5394 * 3.0f) + (_5351 * 2.0f);
        _5423 = (((_5314 + _5305) * ((_5308 * 0.7f) + 1.0f)) * _5398) / ((_5416 * _5314) + _5305);
        _5424 = (((_5315 + _5306) * ((_5309 * 0.7f) + 1.0f)) * _5398) / ((_5416 * _5315) + _5306);
        _5425 = (((_5316 + _5307) * ((_5310 * 0.7f) + 1.0f)) * _5398) / ((_5416 * _5316) + _5307);
        _5429 = _5356 - (((_5367 * (((_5308 * 4.0f) * _5311) + (_5329 * 2.0f))) * (1.0f - ((_5311 * 2.0f) / _5329))) / _5332);
        _5436 = _5356 - (((_5367 * (((_5309 * 4.0f) * _5312) + (_5330 * 2.0f))) * (1.0f - ((_5312 * 2.0f) / _5330))) / _5333);
        _5443 = _5356 - (((_5367 * (((_5310 * 4.0f) * _5313) + (_5331 * 2.0f))) * (1.0f - ((_5313 * 2.0f) / _5331))) / _5334);
        _5451 = (1.0f - _1592) * 2.1f;
        _5472 = (_1592 * 0.31830987f) * saturate(_4364);
        _5519 = _5270;
        _5520 = _5271;
        _5521 = _5272;
        _5522 = (((_5263 * _4353) * _5270) * ((((((_5314 * _5308) / _5332) + ((_5305 * _5308) / _5317)) * _5451) * exp2((((_5429 * _5429) * -0.5f) / ((_5423 * _5423) + _5352)) * 1.442695f)) + _5164));
        _5523 = (((_5263 * _4354) * _5271) * ((((((_5315 * _5309) / _5333) + ((_5306 * _5309) / _5318)) * _5451) * exp2((((_5436 * _5436) * -0.5f) / ((_5424 * _5424) + _5352)) * 1.442695f)) + _5165));
        _5524 = (((_5263 * _4355) * _5272) * ((((((_5316 * _5310) / _5334) + ((_5307 * _5310) / _5319)) * _5451) * exp2((((_5443 * _5443) * -0.5f) / ((_5425 * _5425) + _5352)) * 1.442695f)) + _5166));
        _5525 = (_5472 * _5270);
        _5526 = (_5472 * _5271);
        _5527 = (_5472 * _5272);
        _5552 = ((_5167 * _4353) * _5519);
        _5553 = ((_5168 * _4354) * _5520);
        _5554 = ((_5169 * _4355) * _5521);
        _5555 = (_5525 * _4353);
        _5556 = (_5526 * _4354);
        _5557 = (_5527 * _4355);
        _5558 = _5522;
        _5559 = _5523;
        _5560 = _5524;
        _5561 = _5519;
        _5562 = _5520;
        _5563 = _5521;
        if (_4314) {
          _5565 = _5552;
          _5566 = _5553;
          _5567 = _5554;
          _5568 = _5555;
          _5569 = _5556;
          _5570 = _5557;
          _5571 = _5558;
          _5572 = _5559;
          _5573 = _5560;
          _5574 = _5561;
          _5575 = _5562;
          _5576 = _5563;
          if ((_123 < 1000.0f) && (_3788 == 0.0h)) {
            if (!(abs(_3281) > 0.99f)) {
              _5584 = -0.0f - _3282;
              _5586 = rsqrt(dot(float3(_5584, 0.0f, _3280), float3(_5584, 0.0f, _3280)));  // [sem: invLength]
              _5590 = (_5586 * _5584);
              _5591 = (_5586 * _3280);
            } else {
              _5590 = 1.0f;
              _5591 = 0.0f;
            }
            _5593 = -0.0f - (_3281 * _5591);
            _5596 = (_5591 * _3280) - (_5590 * _3282);
            _5597 = _5590 * _3281;
            _5599 = rsqrt(dot(float3(_5593, _5596, _5597), float3(_5593, _5596, _5597)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5607 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5590, 0.0f, _5591), float3(_3943, _3944, _3946)), dot(float3((_5599 * _5593), (_5596 * _5599), (_5599 * _5597)), float3(_3943, _3944, _3946))), 0.0f);
            _5611 = _5607.x + -0.5f;
            _5612 = _5607.y + -0.5f;
            _5613 = _5607.z + -0.5f;
            _5615 = rsqrt(dot(float3(_5611, _5612, _5613), float3(_5611, _5612, _5613)));  // [sem: invLength]
            _5619 = (_5611 * _5615) + _4243;
            _5620 = (_5612 * _5615) + _4244;
            _5621 = (_5613 * _5615) + _4245;
            _5623 = rsqrt(dot(float3(_5619, _5620, _5621), float3(_5619, _5620, _5621)));  // [sem: invLength]
            _5624 = _5619 * _5623;
            _5625 = _5620 * _5623;
            _5626 = _5621 * _5623;
            _5638 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5639 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
            _5642 = saturate(_5638 * _5638);  // [sem: expr_sat]
            _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
            _5657 = dot(float3((-0.0f - _5624), (-0.0f - _5625), (-0.0f - _5626)), float3(_4349, _4350, _4351));
            _5659 = saturate(dot(float3(_5624, _5625, _5626), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
            _5661 = saturate(1.0f - _5162);  // [sem: expr_sat]
            _5662 = _5661 * _5661;
            _5664 = (_5662 * _5662) * _5661;
            _5680 = 1.0f - ((_5163 * _5163) * 0.9999f);
            _5687 = (max((((3.1830987e-05f / (_5680 * _5680)) * (0.5f / ((((_5659 * 0.9999f) + 0.0001f) * _5657) + (_5659 * ((_5657 * 0.9999f) + 0.0001f))))) * (lerp(_5664, 1.0f, 0.08f))), 0.0f) * saturate(_5657)) + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3(_5624, _5625, _5626)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5692 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))) * (1.0f - ((_5642 * _5642) * (3.0f - (_5642 * 2.0f)))));
            _5706 = _5568;
            _5707 = _5569;
            _5708 = _5570;
            _5709 = _5571;
            _5710 = _5572;
            _5711 = _5573;
            _5712 = ((((_5692 * _4353) * _5574) * _5687) + _5565);
            _5713 = ((((_5692 * _4354) * _5575) * _5687) + _5566);
            _5714 = ((((_5692 * _4355) * _5576) * _5687) + _5567);
          } else {
            _5706 = _5568;
            _5707 = _5569;
            _5708 = _5570;
            _5709 = _5571;
            _5710 = _5572;
            _5711 = _5573;
            _5712 = _5565;
            _5713 = _5566;
            _5714 = _5567;
          }
        } else {
          _5706 = _5555;
          _5707 = _5556;
          _5708 = _5557;
          _5709 = _5558;
          _5710 = _5559;
          _5711 = _5560;
          _5712 = _5552;
          _5713 = _5553;
          _5714 = _5554;
        }
      } else {
        if (_4331) {
          if (_4208 == 97) {
            _5565 = ((_5167 * _4353) * _3801);
            _5566 = ((_5168 * _4354) * _3802);
            _5567 = ((_5169 * _4355) * _3803);
            _5568 = (_5198 * _4353);
            _5569 = (_5199 * _4354);
            _5570 = (_5200 * _4355);
            _5571 = _5164;
            _5572 = _5165;
            _5573 = _5166;
            _5574 = _3801;
            _5575 = _3802;
            _5576 = _3803;
            if ((_123 < 1000.0f) && (_3788 == 0.0h)) {
              if (!(abs(_3281) > 0.99f)) {
                _5584 = -0.0f - _3282;
                _5586 = rsqrt(dot(float3(_5584, 0.0f, _3280), float3(_5584, 0.0f, _3280)));  // [sem: invLength]
                _5590 = (_5586 * _5584);
                _5591 = (_5586 * _3280);
              } else {
                _5590 = 1.0f;
                _5591 = 0.0f;
              }
              _5593 = -0.0f - (_3281 * _5591);
              _5596 = (_5591 * _3280) - (_5590 * _3282);
              _5597 = _5590 * _3281;
              _5599 = rsqrt(dot(float3(_5593, _5596, _5597), float3(_5593, _5596, _5597)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5607 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5590, 0.0f, _5591), float3(_3943, _3944, _3946)), dot(float3((_5599 * _5593), (_5596 * _5599), (_5599 * _5597)), float3(_3943, _3944, _3946))), 0.0f);
              _5611 = _5607.x + -0.5f;
              _5612 = _5607.y + -0.5f;
              _5613 = _5607.z + -0.5f;
              _5615 = rsqrt(dot(float3(_5611, _5612, _5613), float3(_5611, _5612, _5613)));  // [sem: invLength]
              _5619 = (_5611 * _5615) + _4243;
              _5620 = (_5612 * _5615) + _4244;
              _5621 = (_5613 * _5615) + _4245;
              _5623 = rsqrt(dot(float3(_5619, _5620, _5621), float3(_5619, _5620, _5621)));  // [sem: invLength]
              _5624 = _5619 * _5623;
              _5625 = _5620 * _5623;
              _5626 = _5621 * _5623;
              _5638 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5639 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _5642 = saturate(_5638 * _5638);  // [sem: expr_sat]
              _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
              _5657 = dot(float3((-0.0f - _5624), (-0.0f - _5625), (-0.0f - _5626)), float3(_4349, _4350, _4351));
              _5659 = saturate(dot(float3(_5624, _5625, _5626), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
              _5661 = saturate(1.0f - _5162);  // [sem: expr_sat]
              _5662 = _5661 * _5661;
              _5664 = (_5662 * _5662) * _5661;
              _5680 = 1.0f - ((_5163 * _5163) * 0.9999f);
              _5687 = (max((((3.1830987e-05f / (_5680 * _5680)) * (0.5f / ((((_5659 * 0.9999f) + 0.0001f) * _5657) + (_5659 * ((_5657 * 0.9999f) + 0.0001f))))) * (lerp(_5664, 1.0f, 0.08f))), 0.0f) * saturate(_5657)) + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3(_5624, _5625, _5626)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5692 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))) * (1.0f - ((_5642 * _5642) * (3.0f - (_5642 * 2.0f)))));
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = ((((_5692 * _4353) * _5574) * _5687) + _5565);
              _5713 = ((((_5692 * _4354) * _5575) * _5687) + _5566);
              _5714 = ((((_5692 * _4355) * _5576) * _5687) + _5567);
            } else {
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = _5565;
              _5713 = _5566;
              _5714 = _5567;
            }
          } else {
            if ((uint)((int)(_4208) + (int)(-105)) < (uint)2) {
              _5519 = _3801;
              _5520 = _3802;
              _5521 = _3803;
              _5522 = _5164;
              _5523 = _5165;
              _5524 = _5166;
              _5525 = _5198;
              _5526 = _5199;
              _5527 = _5200;
              _5552 = ((_5167 * _4353) * _5519);
              _5553 = ((_5168 * _4354) * _5520);
              _5554 = ((_5169 * _4355) * _5521);
              _5555 = (_5525 * _4353);
              _5556 = (_5526 * _4354);
              _5557 = (_5527 * _4355);
              _5558 = _5522;
              _5559 = _5523;
              _5560 = _5524;
              _5561 = _5519;
              _5562 = _5520;
              _5563 = _5521;
              if (_4314) {
                _5565 = _5552;
                _5566 = _5553;
                _5567 = _5554;
                _5568 = _5555;
                _5569 = _5556;
                _5570 = _5557;
                _5571 = _5558;
                _5572 = _5559;
                _5573 = _5560;
                _5574 = _5561;
                _5575 = _5562;
                _5576 = _5563;
                if ((_123 < 1000.0f) && (_3788 == 0.0h)) {
                  if (!(abs(_3281) > 0.99f)) {
                    _5584 = -0.0f - _3282;
                    _5586 = rsqrt(dot(float3(_5584, 0.0f, _3280), float3(_5584, 0.0f, _3280)));  // [sem: invLength]
                    _5590 = (_5586 * _5584);
                    _5591 = (_5586 * _3280);
                  } else {
                    _5590 = 1.0f;
                    _5591 = 0.0f;
                  }
                  _5593 = -0.0f - (_3281 * _5591);
                  _5596 = (_5591 * _3280) - (_5590 * _3282);
                  _5597 = _5590 * _3281;
                  _5599 = rsqrt(dot(float3(_5593, _5596, _5597), float3(_5593, _5596, _5597)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5607 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5590, 0.0f, _5591), float3(_3943, _3944, _3946)), dot(float3((_5599 * _5593), (_5596 * _5599), (_5599 * _5597)), float3(_3943, _3944, _3946))), 0.0f);
                  _5611 = _5607.x + -0.5f;
                  _5612 = _5607.y + -0.5f;
                  _5613 = _5607.z + -0.5f;
                  _5615 = rsqrt(dot(float3(_5611, _5612, _5613), float3(_5611, _5612, _5613)));  // [sem: invLength]
                  _5619 = (_5611 * _5615) + _4243;
                  _5620 = (_5612 * _5615) + _4244;
                  _5621 = (_5613 * _5615) + _4245;
                  _5623 = rsqrt(dot(float3(_5619, _5620, _5621), float3(_5619, _5620, _5621)));  // [sem: invLength]
                  _5624 = _5619 * _5623;
                  _5625 = _5620 * _5623;
                  _5626 = _5621 * _5623;
                  _5638 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5639 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5642 = saturate(_5638 * _5638);  // [sem: expr_sat]
                  _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
                  _5657 = dot(float3((-0.0f - _5624), (-0.0f - _5625), (-0.0f - _5626)), float3(_4349, _4350, _4351));
                  _5659 = saturate(dot(float3(_5624, _5625, _5626), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
                  _5661 = saturate(1.0f - _5162);  // [sem: expr_sat]
                  _5662 = _5661 * _5661;
                  _5664 = (_5662 * _5662) * _5661;
                  _5680 = 1.0f - ((_5163 * _5163) * 0.9999f);
                  _5687 = (max((((3.1830987e-05f / (_5680 * _5680)) * (0.5f / ((((_5659 * 0.9999f) + 0.0001f) * _5657) + (_5659 * ((_5657 * 0.9999f) + 0.0001f))))) * (lerp(_5664, 1.0f, 0.08f))), 0.0f) * saturate(_5657)) + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3(_5624, _5625, _5626)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5692 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))) * (1.0f - ((_5642 * _5642) * (3.0f - (_5642 * 2.0f)))));
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = ((((_5692 * _4353) * _5574) * _5687) + _5565);
                  _5713 = ((((_5692 * _4354) * _5575) * _5687) + _5566);
                  _5714 = ((((_5692 * _4355) * _5576) * _5687) + _5567);
                } else {
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = _5565;
                  _5713 = _5566;
                  _5714 = _5567;
                }
              } else {
                _5706 = _5555;
                _5707 = _5556;
                _5708 = _5557;
                _5709 = _5558;
                _5710 = _5559;
                _5711 = _5560;
                _5712 = _5552;
                _5713 = _5553;
                _5714 = _5554;
              }
            } else {
              if (!(_4337 >= 999.9f)) {
                _5503 = ((max(0.002f, _4337) * 0.4f) / ((_4207 * 100.0f) + 0.1f));
              } else {
                _5503 = 1000.0f;
              }
              _5504 = _5503 * _5503;
              _5514 = (((_4207 * 0.25f) * (0.022082746f / (_5202 * _5202))) * max(0.0f, (0.3f - _4364))) * ((exp2(_5504 * -0.48089835f) * 3.0f) + exp2(_5504 * -1.442695f));
              _5538 = (_5514 + _5198);
              _5539 = (_5514 + _5199);
              _5540 = (_5514 + _5200);
              _5541 = _5538 * _4353;
              _5542 = _5539 * _4354;
              _5543 = _5540 * _4355;
              _5545 = (_5167 * _4353) * _3801;
              _5547 = (_5168 * _4354) * _3802;
              _5549 = (_5169 * _4355) * _3803;
              bool __branch_chain_5537;
              if (_4208 == 97) {
                _5565 = _5545;
                _5566 = _5547;
                _5567 = _5549;
                _5568 = _5541;
                _5569 = _5542;
                _5570 = _5543;
                _5571 = _5164;
                _5572 = _5165;
                _5573 = _5166;
                _5574 = _3801;
                _5575 = _3802;
                _5576 = _3803;
                __branch_chain_5537 = true;
              } else {
                _5552 = _5545;
                _5553 = _5547;
                _5554 = _5549;
                _5555 = _5541;
                _5556 = _5542;
                _5557 = _5543;
                _5558 = _5164;
                _5559 = _5165;
                _5560 = _5166;
                _5561 = _3801;
                _5562 = _3802;
                _5563 = _3803;
                if (_4314) {
                  _5565 = _5552;
                  _5566 = _5553;
                  _5567 = _5554;
                  _5568 = _5555;
                  _5569 = _5556;
                  _5570 = _5557;
                  _5571 = _5558;
                  _5572 = _5559;
                  _5573 = _5560;
                  _5574 = _5561;
                  _5575 = _5562;
                  _5576 = _5563;
                  __branch_chain_5537 = true;
                } else {
                  _5706 = _5555;
                  _5707 = _5556;
                  _5708 = _5557;
                  _5709 = _5558;
                  _5710 = _5559;
                  _5711 = _5560;
                  _5712 = _5552;
                  _5713 = _5553;
                  _5714 = _5554;
                  __branch_chain_5537 = false;
                }
              }
              if (__branch_chain_5537) {
                if ((_123 < 1000.0f) && (_3788 == 0.0h)) {
                  if (!(abs(_3281) > 0.99f)) {
                    _5584 = -0.0f - _3282;
                    _5586 = rsqrt(dot(float3(_5584, 0.0f, _3280), float3(_5584, 0.0f, _3280)));  // [sem: invLength]
                    _5590 = (_5586 * _5584);
                    _5591 = (_5586 * _3280);
                  } else {
                    _5590 = 1.0f;
                    _5591 = 0.0f;
                  }
                  _5593 = -0.0f - (_3281 * _5591);
                  _5596 = (_5591 * _3280) - (_5590 * _3282);
                  _5597 = _5590 * _3281;
                  _5599 = rsqrt(dot(float3(_5593, _5596, _5597), float3(_5593, _5596, _5597)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5607 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5590, 0.0f, _5591), float3(_3943, _3944, _3946)), dot(float3((_5599 * _5593), (_5596 * _5599), (_5599 * _5597)), float3(_3943, _3944, _3946))), 0.0f);
                  _5611 = _5607.x + -0.5f;
                  _5612 = _5607.y + -0.5f;
                  _5613 = _5607.z + -0.5f;
                  _5615 = rsqrt(dot(float3(_5611, _5612, _5613), float3(_5611, _5612, _5613)));  // [sem: invLength]
                  _5619 = (_5611 * _5615) + _4243;
                  _5620 = (_5612 * _5615) + _4244;
                  _5621 = (_5613 * _5615) + _4245;
                  _5623 = rsqrt(dot(float3(_5619, _5620, _5621), float3(_5619, _5620, _5621)));  // [sem: invLength]
                  _5624 = _5619 * _5623;
                  _5625 = _5620 * _5623;
                  _5626 = _5621 * _5623;
                  _5638 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5639 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5642 = saturate(_5638 * _5638);  // [sem: expr_sat]
                  _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
                  _5657 = dot(float3((-0.0f - _5624), (-0.0f - _5625), (-0.0f - _5626)), float3(_4349, _4350, _4351));
                  _5659 = saturate(dot(float3(_5624, _5625, _5626), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
                  _5661 = saturate(1.0f - _5162);  // [sem: expr_sat]
                  _5662 = _5661 * _5661;
                  _5664 = (_5662 * _5662) * _5661;
                  _5680 = 1.0f - ((_5163 * _5163) * 0.9999f);
                  _5687 = (max((((3.1830987e-05f / (_5680 * _5680)) * (0.5f / ((((_5659 * 0.9999f) + 0.0001f) * _5657) + (_5659 * ((_5657 * 0.9999f) + 0.0001f))))) * (lerp(_5664, 1.0f, 0.08f))), 0.0f) * saturate(_5657)) + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3(_5624, _5625, _5626)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5692 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))) * (1.0f - ((_5642 * _5642) * (3.0f - (_5642 * 2.0f)))));
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = ((((_5692 * _4353) * _5574) * _5687) + _5565);
                  _5713 = ((((_5692 * _4354) * _5575) * _5687) + _5566);
                  _5714 = ((((_5692 * _4355) * _5576) * _5687) + _5567);
                } else {
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = _5565;
                  _5713 = _5566;
                  _5714 = _5567;
                }
              }
            }
          }
        } else {
          _5538 = _5198;
          _5539 = _5199;
          _5540 = _5200;
          _5541 = _5538 * _4353;
          _5542 = _5539 * _4354;
          _5543 = _5540 * _4355;
          _5545 = (_5167 * _4353) * _3801;
          _5547 = (_5168 * _4354) * _3802;
          _5549 = (_5169 * _4355) * _3803;
          bool __branch_chain_5537;
          if (_4208 == 97) {
            _5565 = _5545;
            _5566 = _5547;
            _5567 = _5549;
            _5568 = _5541;
            _5569 = _5542;
            _5570 = _5543;
            _5571 = _5164;
            _5572 = _5165;
            _5573 = _5166;
            _5574 = _3801;
            _5575 = _3802;
            _5576 = _3803;
            __branch_chain_5537 = true;
          } else {
            _5552 = _5545;
            _5553 = _5547;
            _5554 = _5549;
            _5555 = _5541;
            _5556 = _5542;
            _5557 = _5543;
            _5558 = _5164;
            _5559 = _5165;
            _5560 = _5166;
            _5561 = _3801;
            _5562 = _3802;
            _5563 = _3803;
            if (_4314) {
              _5565 = _5552;
              _5566 = _5553;
              _5567 = _5554;
              _5568 = _5555;
              _5569 = _5556;
              _5570 = _5557;
              _5571 = _5558;
              _5572 = _5559;
              _5573 = _5560;
              _5574 = _5561;
              _5575 = _5562;
              _5576 = _5563;
              __branch_chain_5537 = true;
            } else {
              _5706 = _5555;
              _5707 = _5556;
              _5708 = _5557;
              _5709 = _5558;
              _5710 = _5559;
              _5711 = _5560;
              _5712 = _5552;
              _5713 = _5553;
              _5714 = _5554;
              __branch_chain_5537 = false;
            }
          }
          if (__branch_chain_5537) {
            if ((_123 < 1000.0f) && (_3788 == 0.0h)) {
              if (!(abs(_3281) > 0.99f)) {
                _5584 = -0.0f - _3282;
                _5586 = rsqrt(dot(float3(_5584, 0.0f, _3280), float3(_5584, 0.0f, _3280)));  // [sem: invLength]
                _5590 = (_5586 * _5584);
                _5591 = (_5586 * _3280);
              } else {
                _5590 = 1.0f;
                _5591 = 0.0f;
              }
              _5593 = -0.0f - (_3281 * _5591);
              _5596 = (_5591 * _3280) - (_5590 * _3282);
              _5597 = _5590 * _3281;
              _5599 = rsqrt(dot(float3(_5593, _5596, _5597), float3(_5593, _5596, _5597)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5607 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5590, 0.0f, _5591), float3(_3943, _3944, _3946)), dot(float3((_5599 * _5593), (_5596 * _5599), (_5599 * _5597)), float3(_3943, _3944, _3946))), 0.0f);
              _5611 = _5607.x + -0.5f;
              _5612 = _5607.y + -0.5f;
              _5613 = _5607.z + -0.5f;
              _5615 = rsqrt(dot(float3(_5611, _5612, _5613), float3(_5611, _5612, _5613)));  // [sem: invLength]
              _5619 = (_5611 * _5615) + _4243;
              _5620 = (_5612 * _5615) + _4244;
              _5621 = (_5613 * _5615) + _4245;
              _5623 = rsqrt(dot(float3(_5619, _5620, _5621), float3(_5619, _5620, _5621)));  // [sem: invLength]
              _5624 = _5619 * _5623;
              _5625 = _5620 * _5623;
              _5626 = _5621 * _5623;
              _5638 = abs(((_104 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5639 = abs(1.0f - ((_105 * 2.0f) * _bufferSizeAndInvSize.w));
              _5642 = saturate(_5638 * _5638);  // [sem: expr_sat]
              _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
              _5657 = dot(float3((-0.0f - _5624), (-0.0f - _5625), (-0.0f - _5626)), float3(_4349, _4350, _4351));
              _5659 = saturate(dot(float3(_5624, _5625, _5626), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
              _5661 = saturate(1.0f - _5162);  // [sem: expr_sat]
              _5662 = _5661 * _5661;
              _5664 = (_5662 * _5662) * _5661;
              _5680 = 1.0f - ((_5163 * _5163) * 0.9999f);
              _5687 = (max((((3.1830987e-05f / (_5680 * _5680)) * (0.5f / ((((_5659 * 0.9999f) + 0.0001f) * _5657) + (_5659 * ((_5657 * 0.9999f) + 0.0001f))))) * (lerp(_5664, 1.0f, 0.08f))), 0.0f) * saturate(_5657)) + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3(_5624, _5625, _5626)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5692 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))) * (1.0f - ((_5642 * _5642) * (3.0f - (_5642 * 2.0f)))));
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = ((((_5692 * _4353) * _5574) * _5687) + _5565);
              _5713 = ((((_5692 * _4354) * _5575) * _5687) + _5566);
              _5714 = ((((_5692 * _4355) * _5576) * _5687) + _5567);
            } else {
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = _5565;
              _5713 = _5566;
              _5714 = _5567;
            }
          }
        }
      }
    }
    _5721 = _5706 + _3789;
    _5722 = _5707 + _3790;
    _5723 = _5708 + _3791;
    _5726 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5726)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5726)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5721)), (half)(half(_5722)), (half)(half(_5723)), 1.0f);
    }
    _5741 = ((uint)(_4208 & 24) > (uint)23);
    if (_4282) {
      _5758 = saturate(exp2((_4277 * _4277) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5758 = select((_cavityParams.z > 0.0f), select(_188, 0.0f, _1702), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _5780 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _5780 = 0.0f;  // [sem: expr_sat]
    }
    _5793 = exp2(((-0.0f - ((_underwaterLightExtinction * _5780) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5806 = select(_4279, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5758) * select((_187 && _5741), (1.0f - _1702), 1.0f)));
    _5810 = min(60000.0f, ((((_3499 * _3238) * _3504) - min(0.0f, (-0.0f - (_5712 * _5793)))) * _5806));
    _5811 = min(60000.0f, ((((_3500 * _3239) * _3504) - min(0.0f, (-0.0f - (_5713 * _5793)))) * _5806));
    _5812 = min(60000.0f, ((((_3501 * _3240) * _3504) - min(0.0f, (-0.0f - (_5714 * _5793)))) * _5806));
    _5815 = 1.0f - _renderParams.x;
    _5829 = select(((_4278 == 54) || ((_4208 & -5) == 33)), 0.0f, _3788);
    _5830 = float(half((_renderParams.x * _4153) + _5815));
    _5831 = float(half((_renderParams.x * _4154) + _5815));
    _5832 = float(half((_renderParams.x * _4155) + _5815));
    if (_4251) {
      _5839 = saturate(((_5830 + _5831) + _5832) * 1.2f);  // [sem: expr_sat]
    } else {
      _5839 = 1.0f;  // [sem: expr_sat]
    }
    _5840 = float(_5829);
    _5846 = (0.7f / min(max(max(max(_5830, _5831), _5832), 0.01f), 0.7f)) * _5839;
    _5853 = ((_5846 * _5830) + -0.04f) * _5840;
    _5854 = ((_5846 * _5831) + -0.04f) * _5840;
    _5855 = ((_5846 * _5832) + -0.04f) * _5840;
    _5856 = _5853 + 0.04f;
    _5857 = _5854 + 0.04f;
    _5858 = _5855 + 0.04f;
    if (_4308 || (_4374 || (_4373 || ((_4208 == 33) || (_4208 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5870 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1716), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _5874 = _5870.x;
      _5875 = _5870.y;
    } else {
      _5874 = _3497;
      _5875 = _3498;
    }
    _5879 = (_5874 * _5856) + _5875;
    _5880 = (_5874 * _5857) + _5875;
    _5881 = (_5874 * _5858) + _5875;
    _5883 = (1.0f - _5874) - _5875;
    _5890 = ((0.96f - _5853) * 0.04761905f) + _5856;
    _5891 = ((0.96f - _5854) * 0.04761905f) + _5857;
    _5892 = ((0.96f - _5855) * 0.04761905f) + _5858;
    _5909 = saturate(1.0f - _3783);  // [sem: expr_sat]
    _5910 = (((_5879 * _5890) / (1.0f - (_5883 * _5890))) * _5883) * _5909;
    _5911 = (((_5880 * _5891) / (1.0f - (_5883 * _5891))) * _5883) * _5909;
    _5912 = (((_5881 * _5892) / (1.0f - (_5883 * _5892))) * _5883) * _5909;
    _5923 = float(1.0h - _5829);
    _5933 = half(((_5830 * _5923) * saturate((1.0f - _5879) - _5910)) + _5910);
    _5934 = half(((_5831 * _5923) * saturate((1.0f - _5880) - _5911)) + _5911);
    _5935 = half(((_5832 * _5923) * saturate((1.0f - _5881) - _5912)) + _5912);
    if (_4208 == 65) {
      _5945 = max(1e-06f, _exposure2.x);
      _5953 = (exp2(log2(saturate(dot(float3(_4191, _4192, _4193), float3(_1708, _1709, _1710)))) * 16.0f) * 50.265484f) / (((_5945 * _5945) * 1e+06f) + 1.0f);
      _5970 = (((((float(_5933) * _5721) * _5953) - _5721) * _1666) + _5721);
      _5971 = (((((float(_5934) * _5722) * _5953) - _5722) * _1666) + _5722);
      _5972 = (((((float(_5935) * _5723) * _5953) - _5723) * _1666) + _5723);
    } else {
      _5970 = _5721;
      _5971 = _5722;
      _5972 = _5723;
    }
    if (_4279 && (_renderParams2.x == 0.0f)) {
      _5988 = true;
      _5989 = (half)(exp2((half)((half)(log2(_5933)) * 0.5h)));
      _5990 = (half)(exp2((half)((half)(log2(_5934)) * 0.5h)));
      _5991 = (half)(exp2((half)((half)(log2(_5935)) * 0.5h)));
    } else {
      _5988 = false;
      _5989 = _5933;
      _5990 = _5934;
      _5991 = _5935;
    }
    _5992 = float(_5989);
    _5993 = float(_5990);
    _5994 = float(_5991);
    _5998 = (min(65535.0f, _5709) + _3792) + (_5992 * _5970);
    _5999 = (min(65535.0f, _5710) + _3793) + (_5993 * _5971);
    _6000 = (min(65535.0f, _5711) + _3794) + (_5994 * _5972);
    _6029 = exp2((saturate(_1102) * 20.0f) + -8.0f) + -0.00390625f;
    _6030 = _6029 * select((_1099 < 0.04045f), (_1099 * 0.07739938f), exp2(log2((_1099 + 0.055f) * 0.94786733f) * 2.4f));
    _6031 = _6029 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6032 = _6029 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6045 = ((_6030 * 0.61312f) + (_6031 * 0.33951f)) + (_6032 * 0.04737f);
    _6046 = ((_6030 * 0.0702f) + (_6031 * 0.91636f)) + (_6032 * 0.01345f);
    _6047 = ((_6030 * 0.02062f) + (_6031 * 0.10958f)) + (_6032 * 0.8698f);
    if (_1033) {
      _6053 = (_6045 + _5998);
      _6054 = (_6046 + _5999);
      _6055 = (_6047 + _6000);
    } else {
      _6053 = _5998;
      _6054 = _5999;
      _6055 = _6000;
    }
    _6065 = (_6053 * select(_5988, _5992, 1.0f)) + (_5810 * _5840);
    _6066 = (_6054 * select(_5988, _5993, 1.0f)) + (_5811 * _5840);
    _6067 = (_6055 * select(_5988, _5994, 1.0f)) + (_5812 * _5840);
    if (!_144) {
      _6069 = QuadReadLaneAt(_6065, 0);
      _6070 = QuadReadLaneAt(_6066, 0);
      _6071 = QuadReadLaneAt(_6067, 0);
      _6072 = QuadReadLaneAt(_6065, 1);
      _6073 = QuadReadLaneAt(_6066, 1);
      _6074 = QuadReadLaneAt(_6067, 1);
      _6078 = QuadReadLaneAt(_6065, 2);
      _6079 = QuadReadLaneAt(_6066, 2);
      _6080 = QuadReadLaneAt(_6067, 2);
      _6084 = QuadReadLaneAt(_6065, 3);
      _6085 = QuadReadLaneAt(_6066, 3);
      _6086 = QuadReadLaneAt(_6067, 3);
      _6094 = ((((_6072 + _6069) + _6078) + _6084) * 0.25f);
      _6095 = ((((_6073 + _6070) + _6079) + _6085) * 0.25f);
      _6096 = ((((_6074 + _6071) + _6080) + _6086) * 0.25f);
    } else {
      _6094 = _6065;
      _6095 = _6066;
      _6096 = _6067;
    }
    _6099 = ((((int)(_101) | (int)(_103)) & 1) == 0);
    [branch]
    if (_6099) {
      _6101 = dot(float3(_6094, _6095, _6096), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _6094), min(60000.0f, _6095), min(60000.0f, _6096), min(60000.0f, select((_2302 != 0), (-0.0f - _6101), _6101)));
    }
    if (!_144) {
      _6114 = QuadReadLaneAt(_5810, 0);
      _6115 = QuadReadLaneAt(_5811, 0);
      _6116 = QuadReadLaneAt(_5812, 0);
      _6117 = QuadReadLaneAt(_5810, 1);
      _6118 = QuadReadLaneAt(_5811, 1);
      _6119 = QuadReadLaneAt(_5812, 1);
      _6123 = QuadReadLaneAt(_5810, 2);
      _6124 = QuadReadLaneAt(_5811, 2);
      _6125 = QuadReadLaneAt(_5812, 2);
      _6129 = QuadReadLaneAt(_5810, 3);
      _6130 = QuadReadLaneAt(_5811, 3);
      _6131 = QuadReadLaneAt(_5812, 3);
      _6139 = ((((_6117 + _6114) + _6123) + _6129) * 0.25f);
      _6140 = ((((_6118 + _6115) + _6124) + _6130) * 0.25f);
      _6141 = ((((_6119 + _6116) + _6125) + _6131) * 0.25f);
    } else {
      _6139 = _5810;
      _6140 = _5811;
      _6141 = _5812;
    }
    _6164 = (min(_exposure0.y, 20.0f) * 0.01f) * select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
    _6171 = max(min(60000.0f, (_6164 * (pow(_6139, 1.25f)))), 1e-05f);
    _6172 = max(min(60000.0f, (_6164 * (pow(_6140, 1.25f)))), 1e-05f);
    _6173 = max(min(60000.0f, (_6164 * (pow(_6141, 1.25f)))), 1e-05f);
    _6179 = (max(max(_6171, _6172), _6173) + min(min(_6171, _6172), _6173)) * 0.5f;
    _6183 = min(_6179, 100.0f);
    _6184 = _6183 * (_6171 / _6179);
    _6185 = _6183 * (_6172 / _6179);
    _6186 = _6183 * (_6173 / _6179);
    _6187 = (float)((int)(_101));
    _6188 = (float)((int)(_103));
    _6197 = (float)((uint)((uint)(_glareSourceSpecularSize.x)));
    _6198 = (float)((uint)((uint)(_glareSourceSpecularSize.y)));
    _6199 = _6197 * _bufferSizeAndInvSize.z;
    _6201 = _6198 * _bufferSizeAndInvSize.w;
    _6205 = (int)(floor(_6199 * (_6187 + 1.0f)));
    _6206 = (int)(floor(_6201 * (_6188 + 1.0f)));
    if (_6099) {
      [branch]
      if ((_6206 != ((int)(floor(_6201 * (_6188 + -1.0f))))) && (_6205 != ((int)(floor(_6199 * (_6187 + -1.0f)))))) {
        _6226 = ((((float)((int)(_6205))) + 0.5f) / _6197) + _1792;
        _6227 = ((((float)((int)(_6206))) + 0.5f) / _6198) - _1793;
        _6239 = select((((_6226 < 0.0f) || (_6226 > 1.0f)) || ((_6227 < 0.0f) || (_6227 > 1.0f))), 1.0f, saturate(max(_glareSourceSpecularHistoryWeight, max(_2506, saturate(1.0f - (saturate(_2336) * 2.0f))))));
        [branch]
        if (_6239 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6244 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6226, _6227), 0.0f);
          _6251 = min(0.0f, (-0.0f - _6244.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6252 = min(0.0f, (-0.0f - _6244.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6253 = min(0.0f, (-0.0f - _6244.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6264 = (((_6251 + _6184) * _6239) - _6251);
          _6265 = (((_6252 + _6185) * _6239) - _6252);
          _6266 = (((_6253 + _6186) * _6239) - _6253);
        } else {
          _6264 = _6184;
          _6265 = _6185;
          _6266 = _6186;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6205, _6206)] = float3(_6264, _6265, _6266);
      }
    }
    if (_5741) {
      _6278 = ((_5829 == 0.0h) && (((_5989 < 0.010002136h) && (_5990 < 0.010002136h)) && (_5991 < 0.010002136h)));
    } else {
      _6278 = false;
    }
    if ((_5741 || ((_4208 == 96) || _4279)) || ((_123 <= 10.0f) && _4308)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5810)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5811)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5812)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3250)))))));
      _6308 = _6053;
      _6309 = _6054;
      _6310 = _6055;
    } else {
      _6308 = (_6053 + _5810);
      _6309 = (_6054 + _5811);
      _6310 = (_6055 + _5812);
    }
    if (_1033 && ((uint)((int)(_4208) + (int)(-52)) > (uint)15)) {
      _6315 = dot(float3(_6045, _6046, _6047), float3(0.212671f, 0.71516f, 0.072169f));
      _6319 = max((max(_6315, 1.0f) / max(_6315, 0.1f)), 0.0f);
      _6330 = ((_6308 - _6045) + (_6319 * _6045));
      _6331 = ((_6309 - _6046) + (_6319 * _6046));
      _6332 = ((_6310 - _6047) + (_6319 * _6047));
    } else {
      _6330 = _6308;
      _6331 = _6309;
      _6332 = _6310;
    }
    _6333 = min(60000.0f, _6330);
    _6334 = min(60000.0f, _6331);
    _6335 = min(60000.0f, _6332);
    if (!_128) {
      [branch]
      if (_6278) {
        _6340 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _6341 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _6342 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _6347 = (_6340 + _6333);
        _6348 = (_6341 + _6334);
        _6349 = (_6342 + _6335);
      } else {
        _6347 = _6333;
        _6348 = _6334;
        _6349 = _6335;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6358 = dot(float3(_6347, _6348, _6349), float3(0.212671f, 0.71516f, 0.072169f));
        _6359 = min((max(0.01f, _exposure3.w) * 4096.0f), _6358);
        _6363 = max(1e-09f, _6358);
        _6368 = ((_6359 * _6347) / _6363);
        _6369 = ((_6359 * _6348) / _6363);
        _6370 = ((_6359 * _6349) / _6363);
      } else {
        _6368 = _6347;
        _6369 = _6348;
        _6370 = _6349;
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
        float _rndx_ao = lerp(1.0f, saturate(_1643), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6368 *= _rndx_ao;
        _6369 *= _rndx_ao;
        _6370 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_6368, _6369, _6370, 1.0f);
    }
  }
}
