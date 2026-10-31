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

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t91, space36);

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
  bool _1654;
  bool _1657;
  bool _1658;
  float _1676;
  float _1687;
  float _1688;
  half _1698;
  half _1699;
  half _1700;
  half _1701;
  half _1702;
  float _1703;
  float _1704;
  float _1716;
  bool _1739;
  float _1748;
  float _1789;
  float _1790;
  float _1878;
  float _1956;
  float _2135;
  float _2136;
  float _2137;
  float _2138;
  int _2139;
  float _2302;
  int _2303;
  float _2360;
  float _2372;
  float _2405;
  float _2492;
  float _2493;
  float _2494;
  float _2495;
  float _2497;
  float _2498;
  float _2499;
  float _2500;
  float _2504;
  float _2505;
  float _2506;
  float _2507;
  float _2508;
  float _2533;
  float _2558;
  bool _2570;
  half _2613;
  int _2614;
  float _2615;
  float _2616;
  float _2617;
  float _2635;
  float _2739;
  float _2758;
  float _2762;
  float _2786;
  float _2892;
  bool _2893;
  float _2894;
  float _2911;
  float _2920;
  float _2937;
  float _3051;
  int _3052;
  int _3053;
  float _3054;
  float _3055;
  float _3056;
  float _3057;
  float _3202;
  float _3203;
  float _3204;
  float _3205;
  float _3276;
  float _3289;
  float _3290;
  float _3291;
  float _3345;
  float _3346;
  float _3410;
  float _3411;
  float _3412;
  float _3481;
  float _3482;
  float _3483;
  float _3498;
  float _3499;
  float _3500;
  float _3501;
  float _3502;
  bool _3564;
  bool _3565;
  float _3603;
  float _3604;
  float _3605;
  float _3606;
  float _3672;
  float _3675;
  float _3676;
  float _3677;
  float _3678;
  float _3713;
  float _3714;
  float _3715;
  float _3730;
  float _3731;
  float _3732;
  float _3733;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  float _3766;
  half _3773;
  half _3774;
  half _3775;
  half _3776;
  half _3777;
  float _3778;
  float _3784;
  half _3785;
  half _3786;
  half _3787;
  half _3788;
  half _3789;
  float _3790;
  float _3791;
  float _3792;
  float _3793;
  float _3794;
  float _3795;
  half _3836;
  half _3837;
  half _3838;
  float _3853;
  float _3854;
  float _3855;
  float _3879;
  float _3913;
  float _3937;
  float _4002;
  float _4100;
  float _4101;
  float _4102;
  bool _4162;
  bool _4182;
  bool _4184;
  bool _4185;
  float _4208;
  int _4209;
  float _4210;
  float _4211;
  float _4212;
  float _4213;
  float _4259;
  float _4296;
  float _4303;
  float _4304;
  float _4305;
  bool _4329;
  bool _4332;
  bool _4333;
  float _4350;
  float _4351;
  float _4352;
  float _4393;
  float _4535;
  float _4701;
  float _4702;
  float _4703;
  float _4704;
  float _4705;
  float _4706;
  float _4707;
  float _4708;
  float _4709;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4889;
  float _4979;
  float _4980;
  float _4981;
  float _5020;
  float _5021;
  float _5022;
  float _5025;
  float _5026;
  float _5027;
  float _5053;
  float _5054;
  float _5055;
  float _5056;
  float _5057;
  float _5058;
  float _5124;
  float _5125;
  float _5126;
  float _5127;
  float _5128;
  float _5129;
  float _5130;
  float _5131;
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
  float _5173;
  float _5185;
  float _5186;
  float _5187;
  float _5199;
  float _5200;
  float _5201;
  float _5504;
  float _5520;
  float _5521;
  float _5522;
  float _5523;
  float _5524;
  float _5525;
  float _5526;
  float _5527;
  float _5528;
  float _5539;
  float _5540;
  float _5541;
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
  float _5564;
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
  float _5577;
  float _5591;
  float _5592;
  float _5707;
  float _5708;
  float _5709;
  float _5710;
  float _5711;
  float _5712;
  float _5713;
  float _5714;
  float _5715;
  float _5759;
  float _5781;
  float _5840;
  float _5875;
  float _5876;
  float _5971;
  float _5972;
  float _5973;
  bool _5989;
  half _5990;
  half _5991;
  half _5992;
  float _6054;
  float _6055;
  float _6056;
  float _6095;
  float _6096;
  float _6097;
  float _6140;
  float _6141;
  float _6142;
  float _6299;
  float _6300;
  float _6301;
  bool _6313;
  float _6343;
  float _6344;
  float _6345;
  float _6365;
  float _6366;
  float _6367;
  float _6382;
  float _6383;
  float _6384;
  float _6403;
  float _6404;
  float _6405;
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
  float _1608;
  float _1609;
  float _1610;
  half2 _1612;
  half2 _1619;
  half2 _1628;
  half2 _1637;
  float _1644;
  bool _1651;
  bool _1663;
  bool _1664;
  float _1667;
  bool _1669;
  bool _1671;
  uint _1678;
  half _1689;
  bool _1693;
  int _1705;
  bool _1706;
  bool _1707;
  bool _1708;
  float _1709;
  float _1710;
  float _1711;
  float _1712;
  float _1717;
  int _1718;
  bool _1719;
  float _1776;
  float2 _1783;
  float _1792;
  float _1793;
  float _1794;
  float _1795;
  float _1796;
  float _1804;
  float _1810;
  float _1811;
  int _1814;
  int _1815;
  float _1816;
  float _1817;
  float _1822;
  float _1823;
  int4 _1825;
  int _1848;
  float _1886;
  float _1887;
  float _1888;
  float _1889;
  float _1893;
  float _1910;
  float _1911;
  float _1914;
  bool _1929;
  float _1931;
  float _1933;
  bool _1937;
  float _1962;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _1976;
  float _1989;
  float _1990;
  float _1991;
  float _1992;
  int _1994;
  int _1995;
  int _1996;
  int _1997;
  bool _2019;
  int _2021;
  bool _2023;
  int _2025;
  bool _2027;
  int _2029;
  bool _2031;
  bool _2044;
  bool _2046;
  bool _2055;
  bool _2077;
  int4 _2141;
  float _2160;
  float _2161;
  float _2162;
  float _2164;
  float _2169;
  float _2184;
  float _2185;
  float _2186;
  float _2188;
  float _2193;
  float _2208;
  float _2209;
  float _2210;
  float _2212;
  float _2217;
  float _2232;
  float _2233;
  float _2234;
  float _2236;
  float _2241;
  float _2244;
  float _2261;
  float _2262;
  float _2263;
  float _2264;
  float _2269;
  float _2271;
  float _2273;
  float _2275;
  float _2277;
  float _2278;
  float _2279;
  float _2280;
  int _2283;
  int _2284;
  int _2292;
  int _2294;
  float _2313;
  uint _2314;
  half4 _2316;
  uint _2321;
  half4 _2322;
  half4 _2327;
  half4 _2332;
  float _2337;
  float _2346;
  float _2351;
  float _2364;
  float _2367;
  bool _2368;
  bool _2373;
  float _2374;
  float4 _2377;
  float _2382;
  float _2385;
  float _2387;
  float _2388;
  float _2389;
  float _2390;
  float _2447;
  float _2464;
  float _2465;
  float _2466;
  float _2471;
  float _2487;
  float _2515;
  float _2516;
  float _2517;
  float _2524;
  float _2525;
  float _2526;
  float _2534;
  float _2540;
  float _2550;
  float _2551;
  float _2552;
  float _2553;
  bool _2562;
  bool _2572;
  half _2575;
  uint _2598;
  int _2600;
  float4 _2607;
  float _2618;
  float _2619;
  float _2623;
  float _2626;
  float _2639;
  float _2657;
  float _2661;
  float _2665;
  float _2667;
  float _2675;
  float _2676;
  float _2677;
  float _2678;
  float _2679;
  float _2680;
  float _2681;
  int _2690;
  bool _2693;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2699;
  float _2704;
  float _2730;
  float _2741;
  float _2747;
  float _2768;
  float _2772;
  float _2787;
  float _2788;
  float _2801;
  float _2802;
  float _2803;
  float _2804;
  float _2821;
  float _2822;
  float _2823;
  float _2824;
  float _2844;
  float _2860;
  float _2862;
  float _2878;
  float _2895;
  float _2896;
  bool _2898;
  float _2916;
  float _2938;
  bool _2940;
  float _2951;
  float _2952;
  int _2955;
  int _2956;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  float _2961;
  float _2962;
  float _2963;
  float _2964;
  float _2965;
  float _2966;
  int4 _2988;
  int _2995;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  uint _3058;
  half4 _3060;
  uint _3073;
  half4 _3074;
  half4 _3091;
  half4 _3108;
  float _3137;
  float _3139;
  float _3141;
  float _3143;
  float _3144;
  float _3153;
  float _3160;
  float _3161;
  float _3163;
  float _3170;
  float _3213;
  float _3214;
  float _3215;
  float _3216;
  float _3229;
  float _3239;
  float _3240;
  float _3241;
  float _3251;
  float _3256;
  bool _3257;
  int _3259;
  bool _3279;
  float _3280;
  float _3281;
  float _3282;
  float _3283;
  float _3293;
  float _3294;
  float _3295;
  bool _3297;
  float _3298;
  float _3299;
  float _3300;
  float2 _3315;
  float2 _3321;
  float _3328;
  float _3329;
  float _3331;
  float _3339;
  float _3341;
  float _3348;
  float _3351;
  float _3352;
  float _3354;
  float _3362;
  float _3363;
  float _3364;
  float4 _3369;
  float _3373;
  float _3374;
  float _3375;
  float _3377;
  float _3381;
  float _3382;
  float _3383;
  float _3385;
  float2 _3398;
  float _3405;
  float _3418;
  float2 _3423;
  float2 _3428;
  float _3432;
  float _3434;
  float _3451;
  float _3455;
  float _3456;
  float _3457;
  float _3464;
  float2 _3488;
  float _3505;
  float _3512;
  float _3513;
  float _3514;
  float _3535;
  float4 _3545;
  bool _3575;
  float4 _3597;
  float _3613;
  float _3616;
  float _3629;
  float _3630;
  float _3631;
  float _3636;
  float _3641;
  float _3652;
  float _3670;
  float _3682;
  bool _3683;
  float _3686;
  float _3734;
  float _3735;
  float _3736;
  float _3741;
  float _3744;
  float _3751;
  float _3752;
  half4 _3797;
  float _3802;
  float _3803;
  float _3804;
  uint _3808;
  float _3824;
  float _3825;
  float _3826;
  float _3828;
  bool _3841;
  float _3944;
  float _3945;
  float _3946;
  float _3947;
  float _3953;
  float _3958;
  float _3964;
  float _3972;
  float _3979;
  float2 _4007;
  float _4029;
  float _4047;
  float _4048;
  float _4049;
  float _4065;
  float _4073;
  float _4085;
  float _4088;
  float _4094;
  float _4122;
  float _4124;
  float _4131;
  float _4132;
  float _4133;
  float _4134;
  float _4154;
  float _4155;
  float _4156;
  float _4164;
  float _4165;
  bool _4168;
  bool _4171;
  bool _4179;
  float _4192;
  float _4193;
  float _4194;
  uint16_t _4196;
  bool _4216;
  float _4220;
  float _4221;
  float _4222;
  float _4223;
  float _4234;
  float _4239;
  float _4240;
  float _4241;
  float _4243;
  float _4244;
  float _4245;
  float _4246;
  bool _4249;
  float _4251;
  bool _4252;
  float _4265;
  float _4275;
  float _4276;
  float _4277;
  float _4278;
  int _4279;
  bool _4280;
  bool _4283;
  float _4297;
  float _4306;
  float _4307;
  bool _4309;
  float _4311;
  float _4312;
  float _4313;
  bool _4315;
  float _4338;
  float _4353;
  float _4354;
  float _4355;
  float _4356;
  float _4357;
  float _4358;
  float _4359;
  float _4361;
  float _4362;
  float _4363;
  float _4364;
  float _4365;
  float _4366;
  float _4368;
  float _4370;
  float _4371;
  float _4373;
  bool _4374;
  bool _4375;
  bool _4376;
  float _4378;
  float _4407;
  float _4411;
  float4 _4416;
  float _4423;
  float _4424;
  float _4425;
  float _4426;
  float _4437;
  float _4438;
  float _4444;
  float _4448;
  float _4449;
  float _4450;
  float _4454;
  float _4455;
  float _4456;
  float _4463;
  float _4467;
  float _4476;
  float _4485;
  float _4488;
  float _4489;
  float _4490;
  float _4491;
  float _4492;
  float _4496;
  float _4497;
  float _4498;
  float _4499;
  float _4501;
  float _4507;
  float _4513;
  float _4514;
  float _4520;
  float _4523;
  float _4539;
  float _4548;
  float _4553;
  float _4559;
  float _4560;
  float _4564;
  float _4565;
  float _4570;
  float _4582;
  float _4586;
  float _4596;
  float _4597;
  float _4601;
  float _4603;
  float _4604;
  float _4620;
  float _4627;
  float _4637;
  float _4648;
  float _4653;
  float _4672;
  float _4674;
  float _4676;
  float _4678;
  float _4685;
  float _4686;
  float _4687;
  float _4697;
  float _4698;
  float _4699;
  bool _4711;
  bool _4712;
  bool _4713;
  float _4728;
  float _4734;
  float _4735;
  float _4736;
  float _4737;
  float _4738;
  float _4739;
  float _4740;
  float _4747;
  float _4760;
  float _4763;
  float _4764;
  float _4766;
  float _4769;
  float _4770;
  float _4771;
  float _4775;
  float _4776;
  float _4777;
  float _4778;
  float _4779;
  float _4780;
  float _4792;
  float _4796;
  float _4800;
  float _4801;
  float _4802;
  float _4803;
  float _4815;
  float _4819;
  float _4835;
  float _4840;
  float _4841;
  float _4851;
  float _4876;
  float _4892;
  float _4893;
  float _4894;
  float _4895;
  float _4898;
  float _4899;
  float _4900;
  float _4905;
  float _4906;
  float _4933;
  float _4936;
  float _4937;
  float _4939;
  float _4942;
  float _4943;
  float _4947;
  float _4948;
  float _4949;
  float _4951;
  float _4952;
  float _4964;
  float _4968;
  float _4989;
  float _5001;
  float _5005;
  float _5012;
  float _5030;
  float _5039;
  float _5061;
  float _5065;
  float _5066;
  float _5067;
  float _5068;
  float _5069;
  float _5070;
  float _5072;
  float _5073;
  float _5074;
  float _5075;
  float _5076;
  float _5077;
  float _5078;
  float _5080;
  float _5082;
  float _5084;
  float _5095;
  float _5098;
  float _5153;
  float _5154;
  float _5155;
  float _5177;
  float _5191;
  float _5203;
  float _5207;
  float _5208;
  float _5210;
  float _5215;
  float _5223;
  float _5229;
  float _5231;
  float _5236;
  float _5251;
  float _5261;
  float _5264;
  float _5271;
  float _5272;
  float _5273;
  float _5279;
  float2 _5288;
  float2 _5291;
  float2 _5294;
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
  float _5320;
  float _5330;
  float _5331;
  float _5332;
  float _5333;
  float _5334;
  float _5335;
  float _5343;
  float _5344;
  float _5345;
  float _5346;
  float _5348;
  float _5349;
  float _5350;
  float _5351;
  float _5352;
  float _5353;
  float _5357;
  float _5358;
  float _5368;
  float _5391;
  float _5395;
  float _5399;
  float _5417;
  float _5424;
  float _5425;
  float _5426;
  float _5430;
  float _5437;
  float _5444;
  float _5452;
  float _5473;
  float _5505;
  float _5515;
  float _5542;
  float _5543;
  float _5544;
  float _5546;
  float _5548;
  float _5550;
  float _5585;
  float _5587;
  float _5594;
  float _5597;
  float _5598;
  float _5600;
  float4 _5608;
  float _5612;
  float _5613;
  float _5614;
  float _5616;
  float _5620;
  float _5621;
  float _5622;
  float _5624;
  float _5625;
  float _5626;
  float _5627;
  float _5639;
  float _5640;
  float _5643;
  float _5644;
  float _5658;
  float _5660;
  float _5662;
  float _5663;
  float _5665;
  float _5681;
  float _5688;
  float _5693;
  float _5722;
  float _5723;
  float _5724;
  uint _5727;
  bool _5742;
  float _5794;
  float _5807;
  float _5811;
  float _5812;
  float _5813;
  float _5816;
  half _5830;
  float _5831;
  float _5832;
  float _5833;
  float _5841;
  float _5847;
  float _5854;
  float _5855;
  float _5856;
  float _5857;
  float _5858;
  float _5859;
  float2 _5871;
  float _5880;
  float _5881;
  float _5882;
  float _5884;
  float _5891;
  float _5892;
  float _5893;
  float _5910;
  float _5911;
  float _5912;
  float _5913;
  float _5924;
  half _5934;
  half _5935;
  half _5936;
  float _5946;
  float _5954;
  float _5993;
  float _5994;
  float _5995;
  float _5999;
  float _6000;
  float _6001;
  float _6030;
  float _6031;
  float _6032;
  float _6033;
  float _6046;
  float _6047;
  float _6048;
  float _6066;
  float _6067;
  float _6068;
  float _6070;
  float _6071;
  float _6072;
  float _6073;
  float _6074;
  float _6075;
  float _6079;
  float _6080;
  float _6081;
  float _6085;
  float _6086;
  float _6087;
  bool _6100;
  float _6102;
  float _6115;
  float _6116;
  float _6117;
  float _6118;
  float _6119;
  float _6120;
  float _6124;
  float _6125;
  float _6126;
  float _6130;
  float _6131;
  float _6132;
  float _6165;
  float _6166;
  float _6173;
  float _6174;
  float _6175;
  float _6181;
  float _6185;
  float _6189;
  float _6190;
  float _6199;
  float _6200;
  float _6201;
  float _6203;
  int _6207;
  int _6208;
  float _6228;
  float _6229;
  float _6241;
  float3 _6243;
  float _6253;
  float _6254;
  float _6255;
  float _6261;
  float _6265;
  float _6272;
  float _6273;
  float _6274;
  float3 _6279;
  float _6286;
  float _6287;
  float _6288;
  float _6350;
  float _6354;
  float _6368;
  float _6369;
  float _6370;
  float _6375;
  float _6376;
  float _6377;
  float _6393;
  float _6394;
  float _6398;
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
            _1223 = 0.0h;
            _1224 = (_1211 * _1208);
            _1225 = (_1211 * _1209);
            _1226 = (_1211 * _1197);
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
            _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
            _1265 = _1243 - (_1261 * _1224);
            _1266 = _1244 - (_1261 * _1225);
            _1267 = _1245 - (_1261 * _1226);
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
            _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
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
            _1593 = _1222;
            _1594 = _1223;
            _1595 = _1224;
            _1596 = _1225;
            _1597 = _1226;
            _1598 = _1146;
            _1599 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
            _1600 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
            _1601 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
          } else {
            if (_1153) {
              _1216 = _1164;
              _1217 = 0.0h;
              _1218 = ((_1100 * 2.0f) + -1.0f);
              _1219 = ((_1101 * 2.0f) + -1.0f);
              _1220 = ((_1102 * 2.0f) + -1.0f);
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
              _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
              _1265 = _1243 - (_1261 * _1224);
              _1266 = _1244 - (_1261 * _1225);
              _1267 = _1245 - (_1261 * _1226);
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
              _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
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
              _1593 = _1222;
              _1594 = _1223;
              _1595 = _1224;
              _1596 = _1225;
              _1597 = _1226;
              _1598 = _1146;
              _1599 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
              _1600 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
              _1601 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
            } else {
              _1179 = _1164;
              _1180 = 0.0h;
              _1216 = _1179;
              _1217 = _1180;
              _1218 = _734;
              _1219 = _735;
              _1220 = _736;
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
              _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
              _1265 = _1243 - (_1261 * _1224);
              _1266 = _1244 - (_1261 * _1225);
              _1267 = _1245 - (_1261 * _1226);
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
              _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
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
          }
        } else {
          _1593 = _1164;
          _1594 = 0.0h;
          _1595 = _734;
          _1596 = _735;
          _1597 = _736;
          _1598 = 52;
          _1599 = 0.0f;
          _1600 = 0.0f;
          _1601 = 0.0f;
        }
      } else {
        if (_1153) {
          _1216 = _1164;
          _1217 = 0.0h;
          _1218 = ((_1100 * 2.0f) + -1.0f);
          _1219 = ((_1101 * 2.0f) + -1.0f);
          _1220 = ((_1102 * 2.0f) + -1.0f);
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
          _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
          _1265 = _1243 - (_1261 * _1224);
          _1266 = _1244 - (_1261 * _1225);
          _1267 = _1245 - (_1261 * _1226);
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
          _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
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
          _1593 = _1222;
          _1594 = _1223;
          _1595 = _1224;
          _1596 = _1225;
          _1597 = _1226;
          _1598 = _1146;
          _1599 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
          _1600 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
          _1601 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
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
            _1223 = 0.0h;
            _1224 = (_1211 * _1208);
            _1225 = (_1211 * _1209);
            _1226 = (_1211 * _1197);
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
            _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
            _1265 = _1243 - (_1261 * _1224);
            _1266 = _1244 - (_1261 * _1225);
            _1267 = _1245 - (_1261 * _1226);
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
            _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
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
            _1593 = _1222;
            _1594 = _1223;
            _1595 = _1224;
            _1596 = _1225;
            _1597 = _1226;
            _1598 = _1146;
            _1599 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
            _1600 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
            _1601 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
          } else {
            _1216 = _1179;
            _1217 = _1180;
            _1218 = _734;
            _1219 = _735;
            _1220 = _736;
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
            _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
            _1265 = _1243 - (_1261 * _1224);
            _1266 = _1244 - (_1261 * _1225);
            _1267 = _1245 - (_1261 * _1226);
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
            _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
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
        _1223 = 0.0h;
        _1224 = (_1211 * _1208);
        _1225 = (_1211 * _1209);
        _1226 = (_1211 * _1197);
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
        _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
        _1265 = _1243 - (_1261 * _1224);
        _1266 = _1244 - (_1261 * _1225);
        _1267 = _1245 - (_1261 * _1226);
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
        _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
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
        _1593 = _1222;
        _1594 = _1223;
        _1595 = _1224;
        _1596 = _1225;
        _1597 = _1226;
        _1598 = _1146;
        _1599 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
        _1600 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
        _1601 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
      } else {
        _1216 = _1179;
        _1217 = _1180;
        _1218 = _734;
        _1219 = _735;
        _1220 = _736;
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
    _1608 = -0.0f - min(0.0f, (-0.0f - ((((float(_938.x) * _933) + (float(_949.x) * _934)) + (float(_963.x) * _935)) + (float(_976.x) * _936))));
    _1609 = -0.0f - min(0.0f, (-0.0f - ((((float(_938.y) * _933) + (float(_949.y) * _934)) + (float(_963.y) * _935)) + (float(_976.y) * _936))));
    _1610 = -0.0f - min(0.0f, (-0.0f - ((((float(_938.z) * _933) + (float(_949.z) * _934)) + (float(_963.z) * _935)) + (float(_976.z) * _936))));
    half2 _1612 = __3__36__0__0__g_sceneAO.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1619 = __3__36__0__0__g_sceneAO.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1628 = __3__36__0__0__g_sceneAO.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1637 = __3__36__0__0__g_sceneAO.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1644 = (((float(_1619.x) * _934) + (float(_1612.x) * _933)) + (float(_1628.x) * _935)) + (float(_1637.x) * _936);
    if ((uint)_1598 > (uint)11) {
      _1651 = ((uint)_1598 < (uint)19);
      if (!((uint)_1598 < (uint)20)) {
        _1654 = _1651;
        _1657 = _1654;
        _1658 = (_1598 == 107);
      } else {
        _1657 = _1651;
        _1658 = true;
      }
    } else {
      if (!((uint)_1598 > (uint)10)) {
        _1654 = false;
        _1657 = _1654;
        _1658 = (_1598 == 107);
      } else {
        _1657 = false;
        _1658 = true;
      }
    }
    _1663 = (_1598 == 65);
    _1664 = _1663 || (_1657 || ((_1598 == 96) || _1658));
    _1667 = select(_1664, float(_1594), 0.0f);
    _1669 = ((uint)(_1598 & 24) > (uint)23);
    if (_1669) {
      _1671 = (_1598 == 29);
      if (_1671) {
        _1676 = float(saturate(_280));
      } else {
        _1676 = 0.0f;
      }
      _1678 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1687 = select(((_1678 & 128) != 0), 1.0f, 0.0f);
        _1688 = (((float)((uint)((uint)(_1678 & 127)))) * 0.007874016f);
      } else {
        _1687 = 0.0f;
        _1688 = 0.0f;
      }
      _1689 = half(_1688);
      _1693 = (_1689 > 0.99902344h);
      _1698 = _1689;
      _1699 = (half)(select(((_1598 == 24) || _1671), 0.010002136f, _280));
      _1700 = (half)(select(_1693, 1.0f, _310));
      _1701 = (half)(select(_1693, 1.0f, _311));
      _1702 = (half)(select(_1693, 1.0f, _312));
      _1703 = _1687;
      _1704 = _1676;
    } else {
      _1698 = (half)(select(_1664, 0.0f, _1594));
      _1699 = _280;
      _1700 = _310;
      _1701 = _311;
      _1702 = _312;
      _1703 = 0.0f;
      _1704 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1700), float(_1701), float(_1702));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1700 = half(_rndx_fscColor.x);
      _1701 = half(_rndx_fscColor.y);
      _1702 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1705 = _1598 & -2;
    _1706 = (_1705 == 66);
    _1707 = (_1598 == 53);
    _1708 = _1707 || _1706;
    _1709 = -0.0f - _1080;
    _1710 = -0.0f - _1081;
    _1711 = -0.0f - _1082;
    _1712 = dot(float3(_1709, _1710, _1711), float3(_734, _735, _736));
    if (_1708) {
      _1716 = abs(_1712);
    } else {
      _1716 = _1712;
    }
    _1717 = saturate(_1716);  // [sem: _1716_sat]
    _1718 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1719 = (_1718 == 0);
    if (_1719) {
      if ((uint)_120 > (uint)51) {
        if (!(((_118.x & 125) == 105) || ((uint)_120 < (uint)68))) {
          _1739 = (_120 == 98);
        } else {
          _1739 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              _1739 = (_120 == 98);
            } else {
              _1739 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              _1739 = (_120 == 98);
            } else {
              _1739 = true;
            }
          }
        } else {
          _1739 = (_120 == 98);
        }
      }
    } else {
      _1739 = true;
    }
    [branch]
    if (_1669) {
      _1748 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1748 = _115.x;
    }
    _1776 = mad((_projToPrevProj[3].z), _1748, mad((_projToPrevProj[3].y), _1038, ((_projToPrevProj[3].x) * _1036))) + (_projToPrevProj[3].w);
    if (_1739) {
      _1783 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1789 = (_1783.x * 2.0f);
      _1790 = (_1783.y * 2.0f);
    } else {
      _1789 = (((mad((_projToPrevProj[0].z), _1748, mad((_projToPrevProj[0].y), _1038, ((_projToPrevProj[0].x) * _1036))) + (_projToPrevProj[0].w)) / _1776) - _1036);
      _1790 = (((mad((_projToPrevProj[1].z), _1748, mad((_projToPrevProj[1].y), _1038, ((_projToPrevProj[1].x) * _1036))) + (_projToPrevProj[1].w)) / _1776) - _1038);
    }
    _1792 = _nearFarProj.x / max(1e-07f, _1748);
    _1793 = _1789 * 0.5f;
    _1794 = _1790 * 0.5f;
    _1795 = _1793 + _112;
    _1796 = _113 - _1794;
    _1804 = select((((_1795 < 0.0f) || (_1795 > 1.0f)) || ((_1796 < 0.0f) || (_1796 > 1.0f))), 1.0f, 0.0f);
    _1810 = (_bufferSizeAndInvSize.x * _1795) + -0.5f;
    _1811 = (_bufferSizeAndInvSize.y * _1796) + -0.5f;
    _1814 = (int)(floor(_1810));
    _1815 = (int)(floor(_1811));
    _1816 = (float)((int)(_1814));
    _1817 = (float)((int)(_1815));
    _1822 = (_1816 + 0.5f) * _bufferSizeAndInvSize.z;
    _1823 = (_1817 + 0.5f) * _bufferSizeAndInvSize.w;
    _1825 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1822, _1823));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1848 = mad(((uint)((uint)(_1825.w)) >> 24), 16777216, mad(((uint)((uint)(_1825.z)) >> 24), 65536, mad(((uint)((uint)(_1825.y)) >> 24), 256, ((uint)((uint)(_1825.x)) >> 24))));
    if (_1719) {
      if ((uint)_120 > (uint)51) {
        if (!((_120 == 98) || (((_118.x & 125) == 105) || ((uint)_120 < (uint)68)))) {
          _1878 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1878 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              _1878 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1878 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              _1878 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1878 = 0.0f;
            }
          }
        } else {
          _1878 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1878 = 0.0f;
    }
    _1886 = _screenPercentage.x * 2.0f;
    _1887 = _1886 * abs(_112 + -0.5f);
    _1888 = _screenPercentage.y * 2.0f;
    _1889 = _1888 * abs(_113 + -0.5f);
    _1893 = sqrt(dot(float2(_1887, _1889), float2(_1887, _1889)) + 1.0f) * _1792;
    _1910 = _1886 * abs(_1795 + -0.5f);
    _1911 = _1888 * abs(_1796 + -0.5f);
    _1914 = sqrt(dot(float2(_1910, _1911), float2(_1910, _1911)) + 1.0f);
    _1929 = _641 || ((uint)((int)(_1598) + (int)(-97)) < (uint)2);
    _1931 = _1792 * _1792;
    _1933 = (_1931 * select(_1929, 0.5f, 0.2f)) + 1.0f;
    _1937 = ((uint)((int)(_1598) + (int)(-52)) < (uint)16);
    if (_1937) {
      _1956 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1956 = 50.0f;
    }
    _1962 = select(_1937, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1792 + -1.0f))));
    _1967 = max(0.0f, (abs(_1893 - (_1914 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1825.x & 16777215)))) * 5.960465e-08f))) - _1878))) - _1962));
    _1968 = max(0.0f, (abs(_1893 - (_1914 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1825.y & 16777215)))) * 5.960465e-08f))) - _1878))) - _1962));
    _1969 = max(0.0f, (abs(_1893 - (_1914 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1825.z & 16777215)))) * 5.960465e-08f))) - _1878))) - _1962));
    _1970 = max(0.0f, (abs(_1893 - (_1914 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1825.w & 16777215)))) * 5.960465e-08f))) - _1878))) - _1962));
    _1971 = _1967 * _1967;
    _1972 = _1968 * _1968;
    _1973 = _1969 * _1969;
    _1974 = _1970 * _1970;
    _1976 = (-1.442695f / ((_1931 * 0.1f) + 1.0f)) * select(_1929, 0.2f, _1956);
    _1989 = select((_1971 > _1933), 0.0f, exp2(_1976 * _1971));
    _1990 = select((_1972 > _1933), 0.0f, exp2(_1972 * _1976));
    _1991 = select((_1973 > _1933), 0.0f, exp2(_1973 * _1976));
    _1992 = select((_1974 > _1933), 0.0f, exp2(_1974 * _1976));
    if (!_1669) {
      _1994 = _1848 & 127;
      _1995 = _1848 & 32512;
      _1996 = _1848 & 8323072;
      _1997 = _1848 & 2130706432;
      _2019 = ((uint)((int)(_1994) + (int)(-52)) < (uint)16);
      _2021 = ((uint)((uint)(_1848)) >> 8) & 127;
      _2023 = ((uint)((int)(_2021) + (int)(-52)) < (uint)16);
      _2025 = ((uint)((uint)(_1848)) >> 16) & 127;
      _2027 = ((uint)((int)(_2025) + (int)(-52)) < (uint)16);
      _2029 = ((uint)((uint)(_1848)) >> 24) & 127;
      _2031 = ((uint)((int)(_2029) + (int)(-52)) < (uint)16);
      _2044 = ((uint)((int)(_120) + (int)(-52)) < (uint)16);
      _2046 = (_1718 != 0) || _2044;
      _2055 = (_1598 == 6);
      _2077 = ((uint)((int)(_1598) + (int)(-105)) < (uint)3);
      _2135 = (_1989 * ((float)((bool)((_678 || ((_1994 != 53) && ((_1848 & 126) != 66))) && (!((_2046 ^ (((_1848 & 128) != 0) || _2019)) || ((_2055 ^ (_1994 == 6)) || ((_2044 ^ _2019) || (_2077 ^ ((_1994 == 107) || ((uint)((int)(_1994) + (int)(-105)) < (uint)2)))))))))));
      _2136 = (_1990 * ((float)((bool)((_678 || ((_1995 != 13568) && ((_1848 & 32256) != 16896))) && (!((_2046 ^ (((_1848 & 32768) != 0) || _2023)) || ((_2055 ^ (_1995 == 1536)) || ((_2044 ^ _2023) || (_2077 ^ (((_1848 & 32000) == 26880) || (_1995 == 27136)))))))))));
      _2137 = (_1991 * ((float)((bool)((_678 || ((_1996 != 3473408) && ((_1848 & 8257536) != 4325376))) && (!((_2046 ^ (((_1848 & 8388608) != 0) || _2027)) || ((_2055 ^ (_1996 == 393216)) || ((_2044 ^ _2027) || (_2077 ^ (((_1848 & 8192000) == 6881280) || (_1996 == 6946816)))))))))));
      _2138 = (_1992 * ((float)((bool)((_678 || ((_1997 != 889192448) && ((_1848 & 2113929216) != 1107296256))) && (!((_2046 ^ (((int)_1848 < (int)0) || _2031)) || ((_2055 ^ (_1997 == 100663296)) || ((_2044 ^ _2031) || (_2077 ^ (((_1848 & 2097152000) == 1761607680) || (_1997 == 1778384896)))))))))));
      _2139 = ((int)(uint)((int)(((_1997 == 671088640) || ((uint)((int)(_2029) + (int)(-12)) < (uint)9)) || (((_1996 == 2621440) || ((uint)((int)(_2025) + (int)(-12)) < (uint)9)) || (((_1994 == 40) || ((uint)((int)(_1994) + (int)(-12)) < (uint)9)) || ((_1995 == 10240) || ((uint)((int)(_2021) + (int)(-12)) < (uint)9)))))));
    } else {
      _2135 = _1989;
      _2136 = _1990;
      _2137 = _1991;
      _2138 = _1992;
      _2139 = 0;
    }
    _2141 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1822, _1823));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2160 = min(1.0f, ((((float)((uint)((uint)(_2141.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2161 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2164 = rsqrt(dot(float3(_2160, _2161, _2162), float3(_2160, _2161, _2162)));  // [sem: invLength]
    _2169 = saturate(dot(float3(_734, _735, _736), float3((_2164 * _2160), (_2164 * _2161), (_2164 * _2162))));  // [sem: expr_sat]
    _2184 = min(1.0f, ((((float)((uint)((uint)(_2141.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2185 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2186 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2188 = rsqrt(dot(float3(_2184, _2185, _2186), float3(_2184, _2185, _2186)));  // [sem: invLength]
    _2193 = saturate(dot(float3(_734, _735, _736), float3((_2188 * _2184), (_2188 * _2185), (_2188 * _2186))));  // [sem: expr_sat]
    _2208 = min(1.0f, ((((float)((uint)((uint)(_2141.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2209 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2210 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2212 = rsqrt(dot(float3(_2208, _2209, _2210), float3(_2208, _2209, _2210)));  // [sem: invLength]
    _2217 = saturate(dot(float3(_734, _735, _736), float3((_2212 * _2208), (_2212 * _2209), (_2212 * _2210))));  // [sem: expr_sat]
    _2232 = min(1.0f, ((((float)((uint)((uint)(_2141.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2233 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2234 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2141.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2236 = rsqrt(dot(float3(_2232, _2233, _2234), float3(_2232, _2233, _2234)));  // [sem: invLength]
    _2241 = saturate(dot(float3(_734, _735, _736), float3((_2236 * _2232), (_2236 * _2233), (_2236 * _2234))));  // [sem: expr_sat]
    _2244 = select((_1707 || (_1706 || _1929)), 0.01f, 1.0f);
    _2261 = _1810 - _1816;
    _2262 = _1811 - _1817;
    _2263 = 1.0f - _2261;
    _2264 = 1.0f - _2262;
    _2269 = (_2263 * _2262) * _2135;
    _2271 = (_2262 * _2261) * _2136;
    _2273 = (_2264 * _2261) * _2137;
    _2275 = (_2264 * _2263) * _2138;
    _2277 = saturate(select(_1669, 1.0f, (pow(_2217, _2244))) * _2269);  // [sem: expr_sat]
    _2278 = saturate(select(_1669, 1.0f, (pow(_2241, _2244))) * _2271);  // [sem: expr_sat]
    _2279 = saturate(select(_1669, 1.0f, (pow(_2193, _2244))) * _2273);  // [sem: expr_sat]
    _2280 = saturate(select(_1669, 1.0f, (pow(_2169, _2244))) * _2275);  // [sem: expr_sat]
    _2283 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2284 = WaveReadLaneFirst(_2283);
    [branch]
    if (!(_2284 == 0)) {
      _2292 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _2294 = (uint)((uint)(_2292)) >> 2;
      if (!(_2292 == 0)) {
        _2302 = max((saturate(dot(float3(_1608, _1609, _1610), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1804);
        _2303 = _2294;
      } else {
        _2302 = _1804;
        _2303 = _2294;
      }
    } else {
      _2302 = _1804;
      _2303 = 0;
    }
    // [sem: expr_sat]
    _2313 = saturate(max(_2302, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _2314 = (uint)((uint)(_1815)) + (uint)(1);
    half4 _2316 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1814, _2314, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2321 = (uint)((uint)(_1814)) + (uint)(1);
    half4 _2322 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2321, _2314, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2327 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2321, _1815, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2332 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1814, _1815, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2337 = dot(float4(_2277, _2278, _2279, _2280), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2346 = saturate(dot(float4(_2277, _2278, _2279, _2280), float4(float(_2316.w), float(_2322.w), float(_2327.w), float(_2332.w))) * (1.0f / max(1.0f, _2337)));
    _2351 = sqrt((_1790 * _1790) + (_1789 * _1789)) * 50.0f;
    if (_1937) {
      _2360 = saturate(1.0f - _2351);  // [sem: expr_sat]
    } else {
      _2360 = (1.0f - (saturate(_2351) * 0.5f));  // [sem: expr_sat]
    }
    _2364 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _2367 = min(31.0f, ((_2360 * 15.0f) * _2364));
    _2368 = (_1598 == 29);
    if (_2368) {
      _2372 = min(2.0f, _2367);
    } else {
      _2372 = _2367;
    }
    _2373 = (_1598 == 24);
    _2374 = select(_2373, 1.0f, _2346);
    _2377 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2382 = saturate(_2377.w);  // [sem: expr_sat]
    _2385 = 1.0f / max(1e-06f, _2337);
    _2387 = _2385 * _2277;
    _2388 = _2385 * _2278;
    _2389 = _2385 * _2279;
    _2390 = _2385 * _2280;
    if (!((_2385 * _2337) == 0.0f)) {
      // [sem: expr_sat]
      _2405 = saturate(saturate(max(_2313, (1.0f / ((saturate((_2374 * _2374) * 4.0f) * _2372) + 1.0f))) + _renderParams.z));
    } else {
      _2405 = 1.0f;  // [sem: expr_sat]
    }
    _2447 = 1.0f / _exposure4.x;
    _2464 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2390 * float(_2332.x)) + ((_2389 * float(_2327.x)) + ((_2387 * float(_2316.x)) + (_2388 * float(_2322.x))))))) * _exposure4.y)))));
    _2465 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2390 * float(_2332.y)) + ((_2389 * float(_2327.y)) + ((_2387 * float(_2316.y)) + (_2388 * float(_2322.y))))))) * _exposure4.y)))));
    _2466 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2390 * float(_2332.z)) + ((_2389 * float(_2327.z)) + ((_2387 * float(_2316.z)) + (_2388 * float(_2322.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1706) {
        _2497 = _2464;
        _2498 = _2465;
        _2499 = _2466;
        _2500 = _2405;
        _2504 = _2497;
        _2505 = _2498;
        _2506 = _2499;
        _2507 = _2500;
        _2508 = saturate(_2346 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1707) {
          _2471 = dot(float3(_2464, _2465, _2466), float3(0.212671f, 0.71516f, 0.072169f));
          _2487 = ((min(_2471, _2377.y) / max(1e-06f, _2471)) * _2382) + saturate(1.0f - _2382);
          _2492 = saturate(((_2382 * 0.5f) * saturate(((_2377.x - _2471) * 2.0f) / max(1e-06f, _2377.x))) + _2405);  // [sem: expr_sat]
          _2493 = (_2487 * _2464);
          _2494 = (_2487 * _2465);
          _2495 = (_2487 * _2466);
        } else {
          _2492 = _2405;  // [sem: expr_sat]
          _2493 = _2464;
          _2494 = _2465;
          _2495 = _2466;
        }
        if (!_2373) {
          _2497 = _2493;
          _2498 = _2494;
          _2499 = _2495;
          _2500 = _2492;
          _2504 = _2497;
          _2505 = _2498;
          _2506 = _2499;
          _2507 = _2500;
          _2508 = saturate(_2346 + 0.0625f);  // [sem: expr_sat]
        } else {
          _2504 = _2493;
          _2505 = _2494;
          _2506 = _2495;
          _2507 = _2492;
          _2508 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _2492 = _2405;  // [sem: expr_sat]
      _2493 = _2464;
      _2494 = _2465;
      _2495 = _2466;
      if (!_2373) {
        _2497 = _2493;
        _2498 = _2494;
        _2499 = _2495;
        _2500 = _2492;
        _2504 = _2497;
        _2505 = _2498;
        _2506 = _2499;
        _2507 = _2500;
        _2508 = saturate(_2346 + 0.0625f);  // [sem: expr_sat]
      } else {
        _2504 = _2493;
        _2505 = _2494;
        _2506 = _2495;
        _2507 = _2492;
        _2508 = 0.0f;  // [sem: expr_sat]
      }
    }
    _2515 = (_2507 * (_1608 - _2504)) + _2504;
    _2516 = (_2507 * (_1609 - _2505)) + _2505;
    _2517 = (_2507 * (_1610 - _2506)) + _2506;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2515)), (half)(half(_2516)), (half)(half(_2517)), (half)(half(_2508)));
    _2524 = float(_1700);
    _2525 = float(_1701);
    _2526 = float(_1702);
    if (_1598 == 52) {
      _2533 = saturate(((_2525 + _2524) + _2526) * 1.2f);  // [sem: expr_sat]
    } else {
      _2533 = 1.0f;  // [sem: expr_sat]
    }
    _2534 = float(_1698);
    _2540 = (0.7f / min(max(max(max(_2524, _2525), _2526), 0.01f), 0.7f)) * _2533;
    _2550 = (((_2540 * _2524) + -0.04f) * _2534) + 0.04f;
    _2551 = (((_2540 * _2525) + -0.04f) * _2534) + 0.04f;
    _2552 = (((_2540 * _2526) + -0.04f) * _2534) + 0.04f;
    _2553 = select(_1669, 1.0f, ((((float(_1619.y) * _934) + (float(_1612.y) * _933)) + (float(_1628.y) * _935)) + (float(_1637.y) * _936)));
    if (!_1669) {
      _2558 = saturate(1.0f - _1644);  // [sem: expr_sat]
    } else {
      _2558 = 1.0f;  // [sem: expr_sat]
    }
    _2562 = (_1598 == 98) || (_1705 == 96);
    if (!_2562) {
      bool __branch_chain_2563;
      if ((uint)((int)(_1598) + (int)(-105)) < (uint)2) {
        _2570 = _188;
        __branch_chain_2563 = true;
      } else {
        if (!((uint)((int)(_1598) + (int)(-11)) < (uint)9)) {
          _2570 = false;
          __branch_chain_2563 = true;
        } else {
          _2613 = 0.0h;
          _2614 = _1598;
          _2615 = 0.0f;
          _2616 = 0.0f;
          _2617 = 0.0f;
          __branch_chain_2563 = false;
        }
      }
      if (__branch_chain_2563) {
        _2572 = (_1598 == 107) || _2570;
        _2575 = select(_2572, 0.0f, _1698);
        if (_2572 || (!_1663)) {
          if (!(_1598 == 33)) {
            if (_1598 == 54) {
              if (!((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 112) == 0)) {
                _2598 = (uint)((_1102 * 255.0f) + 0.5f);
                _2600 = ((uint)((uint)(_2598)) >> 4) & 7;
                if (!(_2600 == 0)) {
                  _2607 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2600) + (int)(1)))];
                  _2613 = _2575;
                  _2614 = _1598;
                  _2615 = min((1.0f - _2607.y), _2607.x);
                  _2616 = (((float)((uint)((uint)(_2598 & 15)))) * 0.06666667f);
                  _2617 = _2607.x;
                } else {
                  _2613 = _2575;
                  _2614 = _1598;
                  _2615 = 0.0f;
                  _2616 = 0.0f;
                  _2617 = 0.0f;
                }
              } else {
                _2613 = _2575;
                _2614 = 52;
                _2615 = 0.0f;
                _2616 = 0.0f;
                _2617 = 0.0f;
              }
            } else {
              if (_1598 == 55) {
                _2613 = _2575;
                _2614 = select(((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2615 = 0.0f;
                _2616 = 0.0f;
                _2617 = 0.0f;
              } else {
                _2613 = _2575;
                _2614 = _1598;
                _2615 = 0.0f;
                _2616 = 0.0f;
                _2617 = 0.0f;
              }
            }
          } else {
            _2598 = (uint)((_1102 * 255.0f) + 0.5f);
            _2600 = ((uint)((uint)(_2598)) >> 4) & 7;
            if (!(_2600 == 0)) {
              _2607 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2600) + (int)(1)))];
              _2613 = _2575;
              _2614 = _1598;
              _2615 = min((1.0f - _2607.y), _2607.x);
              _2616 = (((float)((uint)((uint)(_2598 & 15)))) * 0.06666667f);
              _2617 = _2607.x;
            } else {
              _2613 = _2575;
              _2614 = _1598;
              _2615 = 0.0f;
              _2616 = 0.0f;
              _2617 = 0.0f;
            }
          }
        } else {
          _2613 = 0.0h;
          _2614 = 65;
          _2615 = 0.0f;
          _2616 = 0.0f;
          _2617 = 0.0f;
        }
      }
    } else {
      _2613 = 0.0h;
      _2614 = _1598;
      _2615 = 0.0f;
      _2616 = 0.0f;
      _2617 = 0.0f;
    }
    _2618 = float(_1699);
    _2619 = max(0.1f, _2618);
    _2623 = (_1077 * _1077) + (_1075 * _1075);
    _2626 = sqrt(_2623 + (_1076 * _1076)) * 2.0f;
    [branch]
    if (_1699 < 0.099975586h) {
      _2635 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2635 = min(1000.0f, _2626);
    }
    _2639 = _nearFarProj.x / (_2635 + _124);
    _2657 = mad((_projToPrevProj[0].y), _1038, ((_projToPrevProj[0].x) * _1036));
    _2661 = mad((_projToPrevProj[1].y), _1038, ((_projToPrevProj[1].x) * _1036));
    _2665 = mad((_projToPrevProj[3].y), _1038, ((_projToPrevProj[3].x) * _1036));
    _2667 = mad((_projToPrevProj[3].z), _2639, _2665) + (_projToPrevProj[3].w);
    _2675 = mad((_projToPrevProj[3].z), _115.x, _2665) + (_projToPrevProj[3].w);
    _2676 = (mad((_projToPrevProj[0].z), _115.x, _2657) + (_projToPrevProj[0].w)) / _2675;
    _2677 = (mad((_projToPrevProj[1].z), _115.x, _2661) + (_projToPrevProj[1].w)) / _2675;
    _2678 = _2676 - _1036;
    _2679 = _2677 - _1038;
    _2680 = ((mad((_projToPrevProj[0].z), _2639, _2657) + (_projToPrevProj[0].w)) / _2667) - _2676;
    _2681 = ((mad((_projToPrevProj[1].z), _2639, _2661) + (_projToPrevProj[1].w)) / _2667) - _2677;
    _2690 = _2614 & -2;
    _2693 = (_2614 == 29);
    _2695 = select((_2693 || ((_2690 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2553);
    _2696 = _2695 * ((((_997.x * _934) + (_990.x * _933)) + (_1007.x * _935)) + (_1017.x * _936));
    _2697 = _2695 * ((((_997.y * _934) + (_990.y * _933)) + (_1007.y * _935)) + (_1017.y * _936));
    _2698 = _2695 * ((((_997.z * _934) + (_990.z * _933)) + (_1007.z * _935)) + (_1017.z * _936));
    _2699 = float(_2613);
    _2704 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2730 = saturate(saturate(1.0f - (((_2699 * _124) / max(0.001f, _1717)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2704 * 0.075f)) + max(0.02f, _2618)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2699) * 0.75f)));
    if (_2614 == 64) {
      _2739 = ((saturate(_124 * 0.25f) * (_2730 + -0.39990234f)) + 0.39990234f);
    } else {
      _2739 = _2730;
    }
    _2741 = (_2704 * 16.0f) + 16.0f;
    _2747 = select((_2704 > 1.0f), 0.0f, saturate((1.0f / _2741) * (_124 - _2741)));
    if (_2614 == 105) {
      _2758 = 1.0f;
      _2762 = select((_2614 == 65), 0.0f, _2758);
    } else {
      if (!((uint)(_2614 & 24) > (uint)23)) {
        _2758 = select((_2614 == 107), 1.0f, ((_2747 + _2739) - (_2747 * _2739)));
        _2762 = select((_2614 == 65), 0.0f, _2758);
      } else {
        _2762 = 0.0f;
      }
    }
    _2768 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2772 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2762) * _2768)) * saturate(sqrt((_2681 * _2681) + (_2680 * _2680)));
    if ((uint)_2614 > (uint)51) {
      if ((uint)_2614 < (uint)68) {
        if ((_2614 == 53) || (_2690 == 66)) {
          _2786 = max(0.9f, _2619);
        } else {
          _2786 = _2619;
        }
      } else {
        _2786 = _2619;
      }
    } else {
      if (_2690 == 66) {
        _2786 = max(0.9f, _2619);
      } else {
        _2786 = _2619;
      }
    }
    _2787 = _2786 * _2786;
    _2788 = _2787 * _2787;
    _2801 = (((_2788 * _2217) - _2217) * _2217) + 1.0f;
    _2802 = (((_2788 * _2241) - _2241) * _2241) + 1.0f;
    _2803 = (((_2788 * _2193) - _2193) * _2193) + 1.0f;
    _2804 = (((_2788 * _2169) - _2169) * _2169) + 1.0f;
    _2821 = select(_2693, 1.0f, saturate((_2788 / (_2801 * _2801)) * _2217));
    _2822 = select(_2693, 1.0f, saturate((_2788 / (_2802 * _2802)) * _2241));
    _2823 = select(_2693, 1.0f, saturate((_2788 / (_2803 * _2803)) * _2193));
    _2824 = select(_2693, 1.0f, saturate((_2788 / (_2804 * _2804)) * _2169));
    _2844 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2321, _2314, 0))).x) * saturate(_2271)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1814, _2314, 0))).x) * saturate(_2269))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2321, _1815, 0))).x) * saturate(_2273))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1814, _1815, 0))).x) * saturate(_2275));
    _2860 = exp2(log2(saturate(max(((1.0f - _2619) * 0.75f), (1.0f - _1717)))) * 0.1f);
    _2862 = (_2619 * _2619) + 1.001f;
    _2878 = select(_2693, 1.0f, saturate((_2364 * _2364) * exp2(((((_2772 * 40.0f) * ((_2860 + _2862) / (_2862 - _2860))) + 1.0f) * 0.5f) * log2(saturate(_2619 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_2614)) + (uint)(-12))) < (uint)9) || ((_2139 != 0) || (_2614 == 40))) {
      _2892 = ((saturate(_124 * 0.005f) * (_2878 + -1.0f)) + 1.0f);
      _2893 = false;
      _2894 = max(0.25f, _2844);
    } else {
      _2892 = _2878;
      _2893 = true;
      _2894 = _2844;
    }
    _2895 = _1789 - _2678;
    _2896 = _1790 - _2679;
    _2898 = ((uint)((int)((uint)((uint)(_2614)) + (uint)(-52))) < (uint)16);
    if (_2898 || (_1739 && _2893)) {
      _2911 = (31.0f - (saturate(sqrt((_2896 * _2896) + (_2895 * _2895)) * 200.0f) * 24.0f));
    } else {
      _2911 = 63.0f;
    }
    _2916 = (_2619 * 3.0f) * saturate(1.0f - (_2772 * 20.0f));
    if (_2898) {
      _2920 = max(3.0f, _2916);
    } else {
      _2920 = _2916;
    }
    if (_renderParams.z > 0.0f) {
      _2937 = saturate((_2772 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2937 = 0.0f;  // [sem: expr_sat]
    }
    _2938 = max(max(saturate(_2313), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2920, ((_2894 * _2892) * _2911)) + 1.0f)))))), _2937);
    _2940 = ((uint)(_2614 & 24) > (uint)23);
    [branch]
    if (_2940) {
      _2951 = (_bufferSizeAndInvSize.x * ((_2678 * 0.5f) + _112)) + -0.5f;
      _2952 = (_bufferSizeAndInvSize.y * (_113 - (_2679 * 0.5f))) + -0.5f;
      _2955 = (int)(floor(_2951));
      _2956 = (int)(floor(_2952));
      _2957 = (float)((int)(_2955));
      _2958 = (float)((int)(_2956));
      _2959 = _2951 - _2957;
      _2960 = _2952 - _2958;
      _2961 = 1.0f - _2959;
      _2962 = 1.0f - _2960;
      _2963 = _2962 * _2961;
      _2964 = _2962 * _2959;
      _2965 = _2961 * _2960;
      _2966 = _2960 * _2959;
      [branch]
      if (_2693) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2988 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2957 + 0.5f) * _bufferSizeAndInvSize.z), ((_2958 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2995 = mad(_2988.w, 16777216, mad(_2988.z, 65536, mad(_2988.y, 256, _2988.x)));
        // [sem: expr_sat]
        _3024 = saturate(((float)((bool)(((uint)(_2995 & 24) > (uint)23) && ((_2995 & 127) != 24)))) * saturate((_2821 * _2135) * _2965));
        // [sem: expr_sat]
        _3025 = saturate(((float)((bool)(((uint)(_2995 & 6144) > (uint)5888) && ((_2995 & 32512) != 6144)))) * saturate((_2822 * _2136) * _2966));
        // [sem: expr_sat]
        _3026 = saturate(((float)((bool)(((uint)(_2995 & 1572864) > (uint)1507328) && ((_2995 & 8323072) != 1572864)))) * saturate((_2823 * _2137) * _2964));
        // [sem: expr_sat]
        _3027 = saturate(((float)((bool)(((uint)(_2995 & 402653184) > (uint)385875968) && ((_2995 & 2130706432) != 402653184)))) * saturate((_2824 * _2138) * _2963));
        _3051 = max(saturate(min(max(((_1704 / ((_644 * 0.005f) + 1.0f)) + (_2772 * 500.0f)), 0.03125f), 0.5f) + _2938), saturate(1.0f - dot(float4(_3024, _3025, _3026, _3027), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3052 = _2955;
        _3053 = _2956;
        _3054 = _3024;  // [sem: expr_sat]
        _3055 = _3025;  // [sem: expr_sat]
        _3056 = _3026;  // [sem: expr_sat]
        _3057 = _3027;  // [sem: expr_sat]
      } else {
        _3051 = (saturate((sqrt((_2679 * _2679) + (_2678 * _2678)) * 50.0f) + 0.125f) * 0.875f);
        _3052 = _2955;
        _3053 = _2956;
        _3054 = _2965;  // [sem: expr_sat]
        _3055 = _2966;  // [sem: expr_sat]
        _3056 = _2964;  // [sem: expr_sat]
        _3057 = _2963;  // [sem: expr_sat]
      }
    } else {
      _3051 = _2938;
      _3052 = _1814;
      _3053 = _1815;
      _3054 = saturate(_2821 * _2269);  // [sem: expr_sat]
      _3055 = saturate(_2822 * _2271);  // [sem: expr_sat]
      _3056 = saturate(_2823 * _2273);  // [sem: expr_sat]
      _3057 = saturate(_2824 * _2275);  // [sem: expr_sat]
    }
    _3058 = (uint)((uint)(_3053)) + (uint)(1);
    half4 _3060 = __3__36__0__0__g_specularResultPrev.Load(int3(_3052, _3058, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3073 = (uint)((uint)(_3052)) + (uint)(1);
    half4 _3074 = __3__36__0__0__g_specularResultPrev.Load(int3(_3073, _3058, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3091 = __3__36__0__0__g_specularResultPrev.Load(int3(_3073, _3053, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3108 = __3__36__0__0__g_specularResultPrev.Load(int3(_3052, _3053, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3137 = 1.0f / max(((_2768 * 0.000999f) + 1e-06f), dot(float4(_3054, _3055, _3056, _3057), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3139 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3060.x) * _3054) + (float(_3074.x) * _3055)) + (float(_3091.x) * _3056)) + (float(_3108.x) * _3057)))) * _3137);
    _3141 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3060.y) * _3054) + (float(_3074.y) * _3055)) + (float(_3091.y) * _3056)) + (float(_3108.y) * _3057)))) * _3137);
    _3143 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3060.z) * _3054) + (float(_3074.z) * _3055)) + (float(_3091.z) * _3056)) + (float(_3108.z) * _3057)))) * _3137);
    _3144 = _3137 * min(0.0f, (-0.0f - ((((float(_3060.w) * _3054) + (float(_3074.w) * _3055)) + (float(_3091.w) * _3056)) + (float(_3108.w) * _3057))));
    _3153 = max(_3051, select(_2898, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2553) - _2558) * 2.0f))) * 0.25f)));
    if ((_2614 != 53) && ((_2690 != 66) && (_renderParams.y == 0.0f))) {
      _3160 = dot(float3(_3139, _3141, _3143), float3(0.212671f, 0.71516f, 0.072169f));
      _3161 = dot(float3(_2696, _2697, _2698), float3(0.212671f, 0.71516f, 0.072169f));
      _3163 = 1.0f / max(1e-06f, _3161);
      _3170 = ((min(_3160, _2377.z) / max(1e-09f, _3160)) * _2382) + saturate(1.0f - _2382);
      _3202 = max(max(max(_3153, ((_2382 * 0.5f) * saturate((((_2618 * 1000.0f) * _2772) * ((float(1.0h / ((half)(8.0h - ((half)(_1699 * 7.0h))))) * _2377.z) - _3160)) / max(1e-06f, _2377.z)))), (saturate(((_3160 - _3161) * _2772) * _3163) * 0.875f)), (saturate((_3160 - (_3161 * 4.0f)) * _3163) * 0.25f));
      _3203 = (_3170 * _3139);
      _3204 = (_3170 * _3141);
      _3205 = (_3170 * _3143);
    } else {
      _3202 = _3153;
      _3203 = _3139;
      _3204 = _3141;
      _3205 = _3143;
    }
    _3213 = saturate(max(min(0.875f, _3202), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _3214 = _3203 * _exposure4.y;
    _3215 = _3204 * _exposure4.y;
    _3216 = _3205 * _exposure4.y;
    _3229 = ((max(0.001f, _2558) + _3144) * _3213) - _3144;
    _3239 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3213 * (_2696 - _3214)) + _3214))));
    _3240 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3213 * (_2697 - _3215)) + _3215))));
    _3241 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3213 * (_2698 - _3216)) + _3216))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3239)), (half)(half(_3240)), (half)(half(_3241)), (half)(half(_3229)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2894 * 0.984375f) + 0.015625f);
    _3251 = select(_2940, 0.0f, _3229);
    _3256 = float(half(lerp(_3251, 1.0f, _2618)));
    _3257 = (_2690 == 64);
    _3259 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3257)) & _3259) == 0) {
      _3276 = saturate(exp2((_3256 * _3256) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3276 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _3279 = (_cavityParams.x == 0.0f);
    _3280 = select(_3279, 1.0f, _3276);
    _3281 = float(_207);
    _3282 = float(_208);
    _3283 = float(_209);
    if (_3257) {
      _3289 = (_3280 * _2550);
      _3290 = (_3280 * _2551);
      _3291 = (_3280 * _2552);
    } else {
      _3289 = _2550;
      _3290 = _2551;
      _3291 = _2552;
    }
    _3293 = _2524 * 0.875f;
    _3294 = _2525 * 0.875f;
    _3295 = _2526 * 0.875f;
    if (!(_2614 == 37)) {
      _3297 = (_2614 == 55);
      _3298 = select(_3297, _3293, _3289);
      _3299 = select(_3297, _3294, _3290);
      _3300 = select(_3297, _3295, _3291);
      if ((_2614 == 53) || (_2690 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3315 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1595, _1596, _1597), float3(_1080, _1081, _1082)))))), (1.0f - max(0.75f, (_3256 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3321 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1717), (1.0f - _3256)), 0.0f);
        _3328 = ((_3321.x - _3315.x) * _1593) + _3315.x;
        _3329 = ((_3321.y - _3315.y) * _1593) + _3315.y;
        _3331 = (_3328 * 0.01f) + _3329;
        _3498 = _3328;
        _3499 = _3329;
        _3500 = _3331;
        _3501 = _3331;
        _3502 = _3331;
      } else {
        if ((uint)((int)((uint)((uint)(_2614)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3282) > 0.99f)) {
            _3339 = -0.0f - _3283;
            _3341 = rsqrt(dot(float3(_3339, 0.0f, _3281), float3(_3339, 0.0f, _3281)));  // [sem: invLength]
            _3345 = (_3341 * _3339);
            _3346 = (_3341 * _3281);
          } else {
            _3345 = 1.0f;
            _3346 = 0.0f;
          }
          _3348 = -0.0f - (_3282 * _3346);
          _3351 = (_3346 * _3281) - (_3345 * _3283);
          _3352 = _3345 * _3282;
          _3354 = rsqrt(dot(float3(_3348, _3351, _3352), float3(_3348, _3351, _3352)));  // [sem: invLength]
          _3362 = _viewPos.x + _1075;
          _3363 = _viewPos.y + _1076;
          _3364 = _viewPos.z + _1077;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3369 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3345, 0.0f, _3346), float3(_3362, _3363, _3364)), dot(float3((_3354 * _3348), (_3351 * _3354), (_3354 * _3352)), float3(_3362, _3363, _3364))), 0.0f);
          _3373 = _3369.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3374 = _3369.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3375 = _3369.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3377 = rsqrt(dot(float3(_3373, _3374, _3375), float3(_3373, _3374, _3375)));  // [sem: invLength]
          _3381 = (_3373 * _3377) + _734;
          _3382 = (_3374 * _3377) + _735;
          _3383 = (_3375 * _3377) + _736;
          _3385 = rsqrt(dot(float3(_3381, _3382, _3383), float3(_3381, _3382, _3383)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3398 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1717), (1.0f - _3256)), 0.0f);
          _3405 = _3398.y + (exp2(log2(saturate(dot(float3(_1709, _1710, _1711), float3((_3381 * _3385), (_3382 * _3385), (_3383 * _3385))))) * 32.0f) * 2.5f);
          _3498 = _3398.x;
          _3499 = _3398.y;
          _3500 = (_3405 + (_3398.x * _3298));
          _3501 = (_3405 + (_3398.x * _3299));
          _3502 = (_3405 + (_3398.x * _3300));
        } else {
          _3410 = _3298;
          _3411 = _3299;
          _3412 = _3300;
          if (_3257) {
            if (_2614 == 65) {
              _3481 = _3410;
              _3482 = _3411;
              _3483 = _3412;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3488 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1717), (1.0f - _3256)), 0.0f);
              _3498 = _3488.x;
              _3499 = _3488.y;
              _3500 = ((_3488.x * _3481) + _3488.y);
              _3501 = ((_3488.x * _3482) + _3488.y);
              _3502 = ((_3488.x * _3483) + _3488.y);
            } else {
              _3418 = min(0.99f, _1717);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3423 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3418, saturate(1.0f - (_3256 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3428 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3418, saturate(1.0f - (_3256 * 0.47998047f))), 0.0f);
              _3432 = (_3428.x + _3423.x) * 0.5f;
              _3434 = (_3428.y + _3423.y) * 0.5f;
              _3498 = _3432;
              _3499 = _3434;
              _3500 = ((_3432 * _3410) + _3434);
              _3501 = ((_3432 * _3411) + _3434);
              _3502 = ((_3432 * _3412) + _3434);
            }
          } else {
            if ((_2614 == 33) || (_2614 == 54)) {
              _3451 = max(dot(float3(_2524, _2525, _2526), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3455 = sqrt(_2524) - _3451;
              _3456 = sqrt(_2525) - _3451;
              _3457 = sqrt(_2526) - _3451;
              _3464 = saturate(1.0f - (pow(_1717, 4.0f)));  // [sem: expr_sat]
              _3481 = ((((_3455 * _2615) + _3451) + (_3464 * (_3455 * (_2617 - _2615)))) * _2616);
              _3482 = ((((_3456 * _2615) + _3451) + ((_3456 * (_2617 - _2615)) * _3464)) * _2616);
              _3483 = ((((_3457 * _2615) + _3451) + ((_3457 * (_2617 - _2615)) * _3464)) * _2616);
            } else {
              _3481 = _3410;
              _3482 = _3411;
              _3483 = _3412;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3488 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1717), (1.0f - _3256)), 0.0f);
            _3498 = _3488.x;
            _3499 = _3488.y;
            _3500 = ((_3488.x * _3481) + _3488.y);
            _3501 = ((_3488.x * _3482) + _3488.y);
            _3502 = ((_3488.x * _3483) + _3488.y);
          }
        }
      }
    } else {
      _3410 = _3293;
      _3411 = _3294;
      _3412 = _3295;
      if (_3257) {
        if (_2614 == 65) {
          _3481 = _3410;
          _3482 = _3411;
          _3483 = _3412;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3488 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1717), (1.0f - _3256)), 0.0f);
          _3498 = _3488.x;
          _3499 = _3488.y;
          _3500 = ((_3488.x * _3481) + _3488.y);
          _3501 = ((_3488.x * _3482) + _3488.y);
          _3502 = ((_3488.x * _3483) + _3488.y);
        } else {
          _3418 = min(0.99f, _1717);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3423 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3418, saturate(1.0f - (_3256 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3428 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3418, saturate(1.0f - (_3256 * 0.47998047f))), 0.0f);
          _3432 = (_3428.x + _3423.x) * 0.5f;
          _3434 = (_3428.y + _3423.y) * 0.5f;
          _3498 = _3432;
          _3499 = _3434;
          _3500 = ((_3432 * _3410) + _3434);
          _3501 = ((_3432 * _3411) + _3434);
          _3502 = ((_3432 * _3412) + _3434);
        }
      } else {
        if ((_2614 == 33) || (_2614 == 54)) {
          _3451 = max(dot(float3(_2524, _2525, _2526), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3455 = sqrt(_2524) - _3451;
          _3456 = sqrt(_2525) - _3451;
          _3457 = sqrt(_2526) - _3451;
          _3464 = saturate(1.0f - (pow(_1717, 4.0f)));  // [sem: expr_sat]
          _3481 = ((((_3455 * _2615) + _3451) + (_3464 * (_3455 * (_2617 - _2615)))) * _2616);
          _3482 = ((((_3456 * _2615) + _3451) + ((_3456 * (_2617 - _2615)) * _3464)) * _2616);
          _3483 = ((((_3457 * _2615) + _3451) + ((_3457 * (_2617 - _2615)) * _3464)) * _2616);
        } else {
          _3481 = _3410;
          _3482 = _3411;
          _3483 = _3412;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3488 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1717), (1.0f - _3256)), 0.0f);
        _3498 = _3488.x;
        _3499 = _3488.y;
        _3500 = ((_3488.x * _3481) + _3488.y);
        _3501 = ((_3488.x * _3482) + _3488.y);
        _3502 = ((_3488.x * _3483) + _3488.y);
      }
    }
    _3505 = select((_3257 || _2940), 1.0f, _3280) * _2447;
    _3512 = _2515 * _2447;
    _3513 = _2516 * _2447;
    _3514 = _2517 * _2447;
    if (_1937 || _1669) {
      _3773 = _1698;
      _3774 = _1699;
      _3775 = _1700;
      _3776 = _1701;
      _3777 = _1702;
      _3778 = _3251;
      if (_1708) {
        _3784 = _3778;
        _3785 = _3775;
        _3786 = _3776;
        _3787 = _3777;
        _3788 = _3774;
        _3789 = _3773;
        _3790 = 0.0f;
        _3791 = 0.0f;
        _3792 = 0.0f;
        _3793 = (_3512 * _1599);
        _3794 = (_3513 * _1600);
        _3795 = (_3514 * _1601);
      } else {
        _3784 = _3778;
        _3785 = _3775;
        _3786 = _3776;
        _3787 = _3777;
        _3788 = _3774;
        _3789 = _3773;
        _3790 = _3512;
        _3791 = _3513;
        _3792 = _3514;
        _3793 = 0.0f;
        _3794 = 0.0f;
        _3795 = 0.0f;
      }
    } else {
      if (!((_1598 == 6) || ((_1705 == 106) || (((uint)((int)(_1598) + (int)(-27)) < (uint)2) || ((_1598 == 105) || (_1598 == 26)))))) {
        if (!(_1598 == 7)) {
          _3535 = exp2(log2(_3251) * (saturate(_124 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3545 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_3529;
          if ((_1598 == 15) || ((_1705 == 12) || ((_1598 & -4) == 16))) {
            _3564 = false;
            _3565 = true;
            __branch_chain_3529 = true;
          } else {
            if (!((uint)_1598 > (uint)10)) {
              _3564 = true;
              _3565 = false;
              __branch_chain_3529 = true;
            } else {
              if ((uint)_1598 < (uint)20) {
                _3564 = false;
                _3565 = false;
                __branch_chain_3529 = true;
              } else {
                if (!(_1598 == 97)) {
                  _3564 = (_1598 != 107);
                  _3565 = false;
                  __branch_chain_3529 = true;
                } else {
                  _3762 = _2534;
                  _3763 = _2618;
                  _3764 = _2524;
                  _3765 = _2525;
                  _3766 = _2526;
                  __branch_chain_3529 = false;
                }
              }
            }
          }
          if (__branch_chain_3529) {
            if (_3545.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3545.y < 1.0f) {
                  _3575 = (_1598 == 36);
                  if (!_3575) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3597 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1075) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1077) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3603 = _3597.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3604 = _3597.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3605 = _3597.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3606 = _3597.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3603 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3604 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3605 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3606 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3613 = 1.0f - saturate(((_viewPos.y + _1076) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3613 <= 0.0f)) {
                    _3616 = saturate(_3535);  // [sem: _3535_sat]
                    _3629 = ((_3604 * 0.33951f) + (_3603 * 0.61312f)) + (_3605 * 0.04737f);
                    _3630 = ((_3604 * 0.91636f) + (_3603 * 0.0702f)) + (_3605 * 0.01345f);
                    _3631 = ((_3604 * 0.10958f) + (_3603 * 0.02062f)) + (_3605 * 0.8698f);
                    _3636 = select(_3565, 1.0f, ((float)((bool)(saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3641 = 1.0f - _3545.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3575) {
                        _3672 = ((((_3641 * 10.0f) * _3606) * _3613) * _3616);
                        _3675 = _3629;
                        _3676 = _3630;
                        _3677 = _3631;
                        _3678 = saturate(_3672);  // [sem: _3672_sat]
                      } else {
                        _3652 = saturate(_3606 + -0.5f);  // [sem: expr_sat]
                        _3675 = _3629;
                        _3676 = _3630;
                        _3677 = _3631;
                        // [sem: _3672_sat]
                        _3678 = ((((_3652 * 2.0f) * max((_3636 * _3545.x), min((_3616 * ((_3545.x * 7.0f) + 3.0f)), (_3652 * 40.0f)))) + (((_3641 * 10.0f) * _3616) * saturate((0.5f - _3606) * 2.0f))) * _3613);
                      }
                    } else {
                      _3670 = ((_3613 * _3606) * _3545.x) * _3636;
                      if (_3575) {
                        _3672 = _3670;
                        _3675 = _3629;
                        _3676 = _3630;
                        _3677 = _3631;
                        _3678 = saturate(_3672);  // [sem: _3672_sat]
                      } else {
                        _3675 = _3629;
                        _3676 = _3630;
                        _3677 = _3631;
                        _3678 = _3670;  // [sem: _3672_sat]
                      }
                    }
                  } else {
                    _3675 = 0.0f;
                    _3676 = 0.0f;
                    _3677 = 0.0f;
                    _3678 = 0.0f;  // [sem: _3672_sat]
                  }
                  _3682 = ((1.0f - _3545.w) * (1.0f - _3545.y)) * _3678;
                  _3683 = (_3682 > 0.0001f);
                  if (_3683) {
                    if (_3565) {
                      _3686 = saturate(_3682);  // [sem: _3682_sat]
                      _3713 = (((sqrt(_3675 * _2524) - _2524) * _3686) + _2524);
                      _3714 = (((sqrt(_3676 * _2525) - _2525) * _3686) + _2525);
                      _3715 = (((sqrt(_3677 * _2526) - _2526) * _3686) + _2526);
                    } else {
                      _3713 = ((_3682 * (_3675 - _2524)) + _2524);
                      _3714 = ((_3682 * (_3676 - _2525)) + _2525);
                      _3715 = ((_3682 * (_3677 - _2526)) + _2526);
                    }
                  } else {
                    _3713 = _2524;
                    _3714 = _2525;
                    _3715 = _2526;
                  }
                  if (_3575 && _3683) {
                    if (_3565) {
                      _3730 = (((sqrt(_2618 * 0.25f) - _2618) * saturate(_3682)) + _2618);
                      _3731 = _3713;
                      _3732 = _3714;
                      _3733 = _3715;
                    } else {
                      _3730 = ((_3682 * (0.25f - _2618)) + _2618);
                      _3731 = _3713;
                      _3732 = _3714;
                      _3733 = _3715;
                    }
                  } else {
                    _3730 = _2618;
                    _3731 = _3713;
                    _3732 = _3714;
                    _3733 = _3715;
                  }
                } else {
                  _3730 = _2618;
                  _3731 = _2524;
                  _3732 = _2525;
                  _3733 = _2526;
                }
                _3734 = saturate(_3731);  // [sem: _3731_sat]
                _3735 = saturate(_3732);  // [sem: _3732_sat]
                _3736 = saturate(_3733);  // [sem: _3733_sat]
                _3741 = (_3730 * (1.0f - _3535)) + _3535;
                _3744 = ((_3730 - _3741) * _3545.y) + _3741;
                _3751 = (((_3535 * _3535) * _3545.z) * ((float)((bool)(_3564)))) * saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f)));
                _3752 = _3751 * -0.5f;
                _3762 = (_2534 - (_3535 * _2534));
                _3763 = (_3744 - (_3751 * _3744));
                _3764 = ((_3752 * _3734) + _3734);
                _3765 = ((_3752 * _3735) + _3735);
                _3766 = ((_3752 * _3736) + _3736);
              } else {
                _3762 = _2534;
                _3763 = _2618;
                _3764 = _2524;
                _3765 = _2525;
                _3766 = _2526;
              }
            } else {
              _3762 = _2534;
              _3763 = _2618;
              _3764 = _2524;
              _3765 = _2525;
              _3766 = _2526;
            }
          }
          _3773 = (half)(half(_3762));
          _3774 = (half)(half(_3763));
          _3775 = (half)(half(_3764));
          _3776 = (half)(half(_3765));
          _3777 = (half)(half(_3766));
          _3778 = _3535;
        } else {
          _3773 = _1698;
          _3774 = _1699;
          _3775 = _1700;
          _3776 = _1701;
          _3777 = _1702;
          _3778 = _3251;
        }
        if (_1708) {
          _3784 = _3778;
          _3785 = _3775;
          _3786 = _3776;
          _3787 = _3777;
          _3788 = _3774;
          _3789 = _3773;
          _3790 = 0.0f;
          _3791 = 0.0f;
          _3792 = 0.0f;
          _3793 = (_3512 * _1599);
          _3794 = (_3513 * _1600);
          _3795 = (_3514 * _1601);
        } else {
          _3784 = _3778;
          _3785 = _3775;
          _3786 = _3776;
          _3787 = _3777;
          _3788 = _3774;
          _3789 = _3773;
          _3790 = _3512;
          _3791 = _3513;
          _3792 = _3514;
          _3793 = 0.0f;
          _3794 = 0.0f;
          _3795 = 0.0f;
        }
      } else {
        _3784 = _3251;
        _3785 = _1700;
        _3786 = _1701;
        _3787 = _1702;
        _3788 = _1699;
        _3789 = _1698;
        _3790 = _3512;
        _3791 = _3513;
        _3792 = _3514;
        _3793 = 0.0f;
        _3794 = 0.0f;
        _3795 = 0.0f;
      }
    }
    half4 _3797 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3802 = float(_3797.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3803 = float(_3797.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3804 = float(_3797.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1669) {
      _3808 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3824 = min(1.0f, ((((float)((uint)((uint)(_3808.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3825 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3808.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3826 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3808.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3828 = rsqrt(dot(float3(_3824, _3825, _3826), float3(_3824, _3825, _3826)));  // [sem: invLength]
      _3836 = (half)(half(_3828 * _3824));
      _3837 = (half)(half(_3828 * _3825));
      _3838 = (half)(half(_3828 * _3826));
    } else {
      _3836 = _524;
      _3837 = _525;
      _3838 = _526;
    }
    _3841 = (_sunDirection.y > 0.0f);
    if ((_3841) || ((!(_3841)) && (_sunDirection.y > _moonDirection.y))) {
      _3853 = _sunDirection.x;
      _3854 = _sunDirection.y;
      _3855 = _sunDirection.z;
    } else {
      _3853 = _moonDirection.x;
      _3854 = _moonDirection.y;
      _3855 = _moonDirection.z;
    }
    if ((_3841) || ((!(_3841)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3879 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3879 = 0.0f;  // [sem: expr_sat]
      }
      _3937 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3879) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3913 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3913 = 0.0f;  // [sem: expr_sat]
      }
      _3937 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3913) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _3944 = _viewPos.x + _1075;
    _3945 = _viewPos.y + _1076;
    _3946 = _3945 + _earthRadius;
    _3947 = _viewPos.z + _1077;
    _3953 = sqrt(((_3944 * _3944) + (_3946 * _3946)) + (_3947 * _3947));
    _3958 = dot(float3((_3944 / _3953), (_3946 / _3953), (_3947 / _3953)), float3(_3853, _3854, _3855));
    _3964 = min(max(((_3953 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3972 = max(_3964, 0.0f);
    _3979 = (-0.0f - sqrt((_3972 + (_earthRadius * 2.0f)) * _3972)) / (_3972 + _earthRadius);
    if (_3958 > _3979) {
      _4002 = ((exp2(log2(saturate((_3958 - _3979) / (1.0f - _3979))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4002 = ((exp2(log2(saturate((_3979 - _3958) / (_3979 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4007 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3964 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4002), 0.0f);
    _4029 = ((_4007.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4047 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4007.x) + _4029) * -1.442695f);
    _4048 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4007.x) + _4029) * -1.442695f);
    _4049 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4007.x) + _4029) * -1.442695f);
    _4065 = sqrt(_2623);
    _4073 = (_cloudAltitude - (max(((_4065 * _4065) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4085 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3854 > 0.0f))) - (int)((int)(uint)((int)(_3854 < 0.0f)))))) * 0.5f))) + _4073;
    if (_1076 < _4073) {
      _4088 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3853, _3854, _3855));
      _4094 = select((abs(_4088) < 1e-08f), 1e+08f, ((_4085 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1075, _1076, _1077))) / _4088));
      _4100 = ((_4094 * _3853) + _1075);
      _4101 = _4085;
      _4102 = ((_4094 * _3855) + _1077);
    } else {
      _4100 = _1075;
      _4101 = _1076;
      _4102 = _1077;
    }
    _4122 = saturate(abs(_3854) * 4.0f);  // [sem: expr_sat]
    _4124 = (_4122 * _4122) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4100 * 5e-05f) + 0.5f), ((_4101 - _4073) / _cloudThickness), ((_4102 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4131 = ((1.0f - _4124) * saturate(((_1076 - _cloudThickness) - _4073) * 0.1f)) + _4124;
    _4132 = _4131 * (((_4048 * 0.33951f) + (_4047 * 0.61312f)) + (_4049 * 0.04737f));
    _4133 = _4131 * (((_4048 * 0.91636f) + (_4047 * 0.0702f)) + (_4049 * 0.01345f));
    _4134 = _4131 * (((_4048 * 0.10958f) + (_4047 * 0.02062f)) + (_4049 * 0.8698f));
    _4154 = float(_3785);
    _4155 = float(_3786);
    _4156 = float(_3787);
    if (!_2562) {
      _4162 = (_188 && ((uint)((int)(_1598) + (int)(-105)) < (uint)2));
    } else {
      _4162 = true;
    }
    _4164 = float(max(0.010002136h, _3788));
    _4165 = float(_3789);
    _4168 = (_1598 == 107);
    _4171 = _1663 || (((uint)((int)(_1598) + (int)(-11)) < (uint)9) || (_4168 || _4162));
    if ((_1705 == 26) || ((_1598 == 105) || (_1598 == 28))) {
      _4182 = true;
      _4184 = _4182;
      _4185 = _4168;
    } else {
      _4179 = (_1598 == 106);
      if (!(_1598 == 19)) {
        _4182 = _4179;
        _4184 = _4182;
        _4185 = _4168;
      } else {
        _4184 = _4179;
        _4185 = true;
      }
    }
    _4192 = float(_3836);
    _4193 = float(_3837);
    _4194 = float(_3838);
    _4196 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1598 == 97) {
      _4208 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4196.x)) >> 2)))) * 0.015873017f);
      _4209 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4196.x) & 2)))) >> 1) + (int)(97));
      _4210 = 0.0f;
      _4211 = 0.0f;
      _4212 = 0.0f;
      _4213 = 0.0f;
    } else {
      _4208 = select(_4171, _4165, 0.0f);
      _4209 = _1598;
      _4210 = _1148;
      _4211 = _1149;
      _4212 = _1150;
      _4213 = _1151;
    }
    _4216 = (_4209 == 40);
    _4220 = float(saturate(_208));
    _4221 = _4220 * _4220;
    _4222 = _4221 * _4221;
    _4223 = _4222 * _4222;
    _4234 = ((_4223 * _4223) * select(((_2368 || (_4184 || _4185)) || _4216), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _107), (_bufferSizeAndInvSize.w * _108)), 0.0f))).y);
    _4239 = _4192 - (_4234 * _4192);
    _4240 = (_4234 * (1.0f - _4193)) + _4193;
    _4241 = _4194 - (_4234 * _4194);
    _4243 = rsqrt(dot(float3(_4239, _4240, _4241), float3(_4239, _4240, _4241)));  // [sem: invLength]
    _4244 = _4239 * _4243;
    _4245 = _4240 * _4243;
    _4246 = _4241 * _4243;
    _4249 = (_4209 == 37) || (_4209 == 55);
    _4251 = select((_4171 || _4249), 0.0f, _4165);
    _4252 = (_4209 == 52);
    if (_4252) {
      _4259 = saturate(((_4155 + _4154) + _4156) * 1.2f);  // [sem: expr_sat]
    } else {
      _4259 = 1.0f;  // [sem: expr_sat]
    }
    _4265 = (0.7f / min(max(max(max(_4154, _4155), _4156), 0.01f), 0.7f)) * _4259;
    _4275 = (((_4265 * _4154) + -0.04f) * _4251) + 0.04f;
    _4276 = (((_4265 * _4155) + -0.04f) * _4251) + 0.04f;
    _4277 = (((_4265 * _4156) + -0.04f) * _4251) + 0.04f;
    _4278 = float(_3788);
    _4279 = _4209 & -2;
    _4280 = (_4279 == 64);
    _4283 = ((((int)(uint)(_4280)) & _3259) == 0);
    if (_4283) {
      _4296 = saturate(exp2((_4278 * _4278) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4296 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _4297 = select(_3279, 1.0f, _4296);
    if (_4280) {
      _4303 = (_4297 * _4275);
      _4304 = (_4297 * _4276);
      _4305 = (_4297 * _4277);
    } else {
      _4303 = _4275;
      _4304 = _4276;
      _4305 = _4277;
    }
    _4306 = _4164 * _4164;
    _4307 = _4306 * _4306;
    _4309 = ((uint)((int)(_4209) + (int)(-97)) < (uint)2);
    _4311 = select(_4309, 0.5f, (_4164 * 0.60009766f));
    _4312 = _4311 * _4311;
    _4313 = _4312 * _4312;
    _4315 = (_4209 == 98);
    if (!(_4315 || (_4279 == 96))) {
      if ((uint)((int)(_4209) + (int)(-105)) < (uint)2) {
        _4329 = _188;
        _4332 = _4329;
        _4333 = (_4209 == 7);
      } else {
        if ((uint)_4209 > (uint)11) {
          if (!(((uint)_4209 < (uint)21) || (_4209 == 107))) {
            _4329 = false;
            _4332 = _4329;
            _4333 = (_4209 == 7);
          } else {
            _4332 = false;
            _4333 = true;
          }
        } else {
          if (!(_4209 == 6)) {
            _4329 = false;
            _4332 = _4329;
            _4333 = (_4209 == 7);
          } else {
            _4332 = false;
            _4333 = true;
          }
        }
      }
    } else {
      _4329 = true;
      _4332 = _4329;
      _4333 = (_4209 == 7);
    }
    _4338 = exp2(log2(float(_3797.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3841) || ((!(_3841)) && (_sunDirection.y > _moonDirection.y))) {
      _4350 = _sunDirection.x;
      _4351 = _sunDirection.y;
      _4352 = _sunDirection.z;
    } else {
      _4350 = _moonDirection.x;
      _4351 = _moonDirection.y;
      _4352 = _moonDirection.z;
    }
    _4353 = _lightingParams.x * _3937;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4132/_4133/_4134 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4354 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4132 * _4353) : ((((_4132 * 0.61312f) + (_4133 * 0.33951f)) + (_4134 * 0.04737f)) * _4353);
    _4355 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4133 * _4353) : ((((_4132 * 0.0702f) + (_4133 * 0.91636f)) + (_4134 * 0.01345f)) * _4353);
    _4356 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4134 * _4353) : ((((_4132 * 0.02062f) + (_4133 * 0.10958f)) + (_4134 * 0.8698f)) * _4353);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4357 = _4350 - _1080;
    _4358 = _4351 - _1081;
    _4359 = _4352 - _1082;
    _4361 = rsqrt(dot(float3(_4357, _4358, _4359), float3(_4357, _4358, _4359)));  // [sem: invLength]
    _4362 = _4361 * _4357;
    _4363 = _4361 * _4358;
    _4364 = _4361 * _4359;
    _4365 = dot(float3(float(select(_1663, _207, _3836)), float(select(_1663, _208, _3837)), float(select(_1663, _209, _3838))), float3(_4350, _4351, _4352));
    _4366 = dot(float3(_4244, _4245, _4246), float3(_4350, _4351, _4352));
    _4368 = saturate(dot(float3(_4244, _4245, _4246), float3(_1709, _1710, _1711)));  // [sem: expr_sat]
    _4370 = saturate(dot(float3(_4244, _4245, _4246), float3(_4362, _4363, _4364)));  // [sem: expr_sat]
    _4371 = dot(float3(_1709, _1710, _1711), float3(_4362, _4363, _4364));
    _4373 = saturate(dot(float3(_4350, _4351, _4352), float3(_4362, _4363, _4364)));  // [sem: expr_sat]
    _4374 = (_4279 == 66);
    _4375 = (_4209 == 53);
    _4376 = _4375 || _4374;
    if (_4376) {
      _4378 = max(0.05f, _4164);
      if (_4375) {
        _4393 = (((asfloat(_globalLightParams.z) * _4164) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_279)));
      } else {
        _4393 = _bevelParams.y;
      }
      _4407 = _2626 + 1.0f;
      _4411 = (_1593 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4416 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1597 * _3282) - (_1596 * _3283)), ((_1595 * _3283) - (_1597 * _3281)), ((_1596 * _3281) - (_1595 * _3282)))) * 2.0f) / _4407) * _4411), (((dot(float3(_1075, _1076, _1077), float3(_1595, _1596, _1597)) * 0.5f) / _4407) * _4411)), 0.0f);
      _4423 = saturate((_4164 * 2.0f) + (_1593 * 0.5f));  // [sem: expr_sat]
      _4424 = _4416.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4425 = _4416.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4426 = _4416.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4437 = dot(float3(_1595, _1596, _1597), float3(_4350, _4351, _4352));
      _4438 = dot(float3(_1595, _1596, _1597), float3(_1709, _1710, _1711));
      _4444 = cos(abs(asin(_4438) - asin(_4437)) * 0.5f);
      _4448 = _4350 - (_4437 * _1595);
      _4449 = _4351 - (_4437 * _1596);
      _4450 = _4352 - (_4437 * _1597);
      _4454 = _1709 - (_4438 * _1595);
      _4455 = _1710 - (_4438 * _1596);
      _4456 = _1711 - (_4438 * _1597);
      // [sem: invLength]
      _4463 = rsqrt((dot(float3(_4454, _4455, _4456), float3(_4454, _4455, _4456)) * dot(float3(_4448, _4449, _4450), float3(_4448, _4449, _4450))) + 0.0001f) * dot(float3(_4448, _4449, _4450), float3(_4454, _4455, _4456));
      _4467 = sqrt(saturate((_4463 * 0.5f) + 0.5f));
      _4476 = _4378 * _4378;
      _4485 = saturate(_variableRateShadingParams.z * _4476);  // [sem: expr_sat]
      _4488 = saturate(_variableRateShadingParams.w * _4476);  // [sem: expr_sat]
      _4489 = _4378 * 0.4f;
      _4490 = log2(_4154);
      _4491 = log2(_4155);
      _4492 = log2(_4156);
      _4496 = _4438 + _4437;
      _4497 = _4496 - (_debugNormal.x * _4393);
      _4498 = _4467 * 1.4142135f;
      _4499 = saturate(asfloat(_globalLightParams.y) * _4476) * _4498;
      _4501 = (_4497 * _4497) * -0.5f;
      _4507 = exp2((_4501 / (_4499 * _4499)) * 1.442695f) / (_4499 * 2.5066283f);
      _4513 = 1.0f - sqrt(saturate((dot(float3(_1709, _1710, _1711), float3(_4350, _4351, _4352)) * 0.5f) + 0.5f));
      _4514 = _4513 * _4513;
      _4520 = (_4467 * 0.25f) * (((_4514 * _4514) * (_4513 * 0.9534794f)) + 0.046520565f);
      if (_4209 == 66) {
        _4523 = (_4489 * _4489) * _4498;
        _4535 = (((exp2((_4501 / (_4523 * _4523)) * 1.442695f) / (_4523 * 2.5066283f)) + _4507) * _4520);
      } else {
        _4535 = (_4520 * _4507);
      }
      _4539 = _4496 - _4393;
      _4548 = 1.0f / ((1.19f / _4444) + (_4444 * 0.36f));
      _4553 = ((_4548 * (0.6f - (_4463 * 0.8f))) + 1.0f) * _4467;
      _4559 = 1.0f - (sqrt(saturate(1.0f - (_4553 * _4553))) * _4444);
      _4560 = _4559 * _4559;
      _4564 = 0.9534794f - ((_4560 * _4560) * (_4559 * 0.9534794f));
      _4565 = _4548 * _4553;
      _4570 = (sqrt(1.0f - (_4565 * _4565)) * 0.5f) / _4444;
      _4582 = ((_4564 * _4564) * (exp2((((_4539 * _4539) * -0.5f) / (_4485 * _4485)) * 1.442695f) / (_4485 * 2.5066283f))) * exp2(-5.741926f - (_4463 * 5.265837f));
      _4586 = _4496 - (_debugNormal.y * _4393);
      _4596 = 1.0f - (_4444 * 0.5f);
      _4597 = _4596 * _4596;
      _4601 = (_4597 * _4597) * (0.9534794f - (_4444 * 0.4767397f));
      _4603 = 0.9534794f - _4601;
      _4604 = 0.8f / _4444;
      _4620 = (((_4603 * _4603) * (_4601 + 0.046520565f)) * (exp2((((_4586 * _4586) * -0.5f) / (_4488 * _4488)) * 1.442695f) / (_4488 * 2.5066283f))) * exp2((_4463 * 24.525816f) + -24.208424f);
      _4627 = saturate(_4366);  // [sem: _4366_sat]
      _4637 = -0.0f - _4627;
      _4648 = saturate((_4366 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4653 = max(0.001f, dot(float3(_4154, _4155, _4156), float3(0.3f, 0.59f, 0.11f)));
      _4672 = ((((1.0f - abs(_4366)) - _4648) * 0.33f) + _4648) * 0.07957747f;
      _4674 = (exp2(log2(_4154 / _4653) * (1.0f - _3802)) * _4672) * sqrt(_4154);
      _4676 = (exp2(log2(_4155 / _4653) * (1.0f - _3803)) * _4672) * sqrt(_4155);
      _4678 = (exp2(log2(_4156 / _4653) * (1.0f - _3804)) * _4672) * sqrt(_4156);
      _4685 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4620 * exp2(log2(exp2(_4490)) * _4604)) + (_4582 * exp2(_4570 * _4490))) * _4637)))));
      _4686 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4620 * exp2(log2(exp2(_4491)) * _4604)) + (_4582 * exp2(_4570 * _4491))) * _4637)))));
      _4687 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4620 * exp2(log2(exp2(_4492)) * _4604)) + (_4582 * exp2(_4570 * _4492))) * _4637)))));
      _4697 = -0.0f - min(0.0f, ((_3802 * 0.31830987f) * min(0.0f, (-0.0f - ((_4535 * (lerp(_4424, 1.0f, _4423))) * _4627)))));
      _4698 = -0.0f - min(0.0f, ((_3803 * 0.31830987f) * min(0.0f, (-0.0f - ((_4535 * (lerp(_4425, 1.0f, _4423))) * _4627)))));
      _4699 = -0.0f - min(0.0f, ((_3804 * 0.31830987f) * min(0.0f, (-0.0f - ((_4535 * (lerp(_4426, 1.0f, _4423))) * _4627)))));
      if (!_4374) {
        _4701 = _4685;
        _4702 = _4686;
        _4703 = _4687;
        _4704 = _4697;
        _4705 = _4698;
        _4706 = _4699;
        _4707 = _4674;
        _4708 = _4676;
        _4709 = _4678;
        if (!_4375) {
          _4711 = (_4209 == 33);
          _4712 = (_4209 == 54);
          _4713 = _4711 || _4712;
          if (_4713) {
            _4728 = (saturate(_4365) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4213) + 1.0f);
            _4734 = max(dot(float3(_4154, _4155, _4156), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4735 = sqrt(_4154);
            _4736 = sqrt(_4155);
            _4737 = sqrt(_4156);
            _4738 = _4735 - _4734;
            _4739 = _4736 - _4734;
            _4740 = _4737 - _4734;
            _4747 = saturate(1.0f - (pow(_4368, 4.0f)));  // [sem: expr_sat]
            _4760 = (((_4739 * _4210) + _4734) + ((_4739 * (_4213 - _4210)) * _4747)) * _4211;
            _4763 = saturate(1.0f - saturate(_4371));  // [sem: expr_sat]
            _4764 = _4763 * _4763;
            _4766 = (_4764 * _4764) * _4763;
            _4769 = _4766 * saturate(_4760 * 50.0f);
            _4770 = 1.0f - _4766;
            _4771 = _4770 * _4211;
            _4775 = (_4771 * (((_4738 * _4210) + _4734) + (_4747 * (_4738 * (_4213 - _4210))))) + _4769;
            _4776 = (_4770 * _4760) + _4769;
            _4777 = (_4771 * (((_4740 * _4210) + _4734) + ((_4740 * (_4213 - _4210)) * _4747))) + _4769;
            _4778 = min(_4370, 0.9999f);
            _4779 = _4778 * _4778;
            _4780 = 1.0f - _4779;
            _4792 = (((exp2(((-0.0f - _4779) / (_4780 * _4307)) * 1.442695f) * 4.0f) / (_4780 * _4780)) + 1.0f) / ((_4307 * 12.566371f) + 3.1415927f);
            _4796 = ((_4368 + _4366) - (_4368 * _4366)) * 4.0f;
            _4800 = (_4775 * _4792) / _4796;
            _4801 = (_4776 * _4792) / _4796;
            _4802 = (_4777 * _4792) / _4796;
            _4803 = 1.0f - _4306;
            _4815 = (((_4370 * _4307) - _4370) * _4370) + 1.0f;
            _4819 = (_4307 / ((_4815 * _4815) * 3.1415927f)) * (0.5f / ((((_4368 * _4803) + _4306) * _4365) + (_4368 * ((_4365 * _4803) + _4306))));
            _4835 = saturate(_4366);  // [sem: _4366_sat]
            _4840 = (_4212 * 1.5f) + 2.5f;
            _4841 = _4840 * _4840;
            _4851 = (max(0.0f, (0.3f - _4365)) * 0.25f) * ((exp2(_4841 * -0.48089835f) * 3.0f) + exp2(_4841 * -1.442695f));
            _4876 = (((1.0f - _4213) * 0.4774648f) * saturate(_4212)) * saturate((pow(_4370, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4365))) * 3.0f));
            _4881 = (_4876 * _4735);
            _4882 = (_4876 * _4736);
            _4883 = (_4876 * _4737);
            _4884 = ((((max((_4819 * _4775), 0.0f) - _4800) * _4210) + _4800) * _4835);
            _4885 = ((((max((_4819 * _4776), 0.0f) - _4801) * _4210) + _4801) * _4835);
            _4886 = ((((max((_4819 * _4777), 0.0f) - _4802) * _4210) + _4802) * _4835);
            _4887 = (((_4735 * _3802) * _4851) + _4728);
            _4888 = (((_4736 * _3803) * _4851) + _4728);
            _4889 = (((_4737 * _3804) * _4851) + _4728);
            if (!_4711) {
              if (_4712) {
                _5053 = _4704;
                _5054 = _4705;
                _5055 = _4706;
                _5056 = _4707;
                _5057 = _4708;
                _5058 = _4709;
                if (_4249) {
                  _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                  _5065 = _1709 - (_5061 * _4244);
                  _5066 = _1710 - (_5061 * _4245);
                  _5067 = _1711 - (_5061 * _4246);
                  _5068 = _4350 - _5065;
                  _5069 = _4351 - _5066;
                  _5070 = _4352 - _5067;
                  _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                  _5073 = _5068 * _5072;
                  _5074 = _5069 * _5072;
                  _5075 = _5070 * _5072;
                  _5076 = -0.0f - _5065;
                  _5077 = -0.0f - _5066;
                  _5078 = -0.0f - _5067;
                  _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                  _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                  _5084 = saturate(_4366);  // [sem: _4366_sat]
                  _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                  _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = _5058;
                  _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                  _5128 = _5082;
                  _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                  _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                  _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                } else {
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = _5058;
                  _5127 = _4371;
                  _5128 = _4370;
                  _5129 = _5053;
                  _5130 = _5054;
                  _5131 = _5055;
                }
              } else {
                _4892 = saturate(_4365);  // [sem: _4365_sat]
                _4893 = 1.0f - _4307;
                _4894 = 1.0f - _4373;
                _4895 = _4894 * _4894;
                _4898 = ((_4895 * _4895) * _4894) + _4373;
                _4899 = 1.0f - _4892;
                _4900 = _4899 * _4899;
                _4905 = 1.0f - _4368;
                _4906 = _4905 * _4905;
                _4933 = (_4892 * 0.31830987f) * ((((_4373 * ((((_4893 * 34.5f) + -59.0f) * _4893) + 24.5f)) * exp2(-0.0f - (max(((_4893 * 73.2f) + -21.2f), 8.9f) * sqrt(_4370)))) + _4898) + ((((1.0f - ((_4900 * _4900) * (_4899 * 0.75f))) * (1.0f - ((_4906 * _4906) * (_4905 * 0.75f)))) - _4898) * saturate((_4893 * 2.2f) + -0.5f)));
                _4936 = saturate(1.0f - saturate(_4371));  // [sem: expr_sat]
                _4937 = _4936 * _4936;
                _4939 = (_4937 * _4937) * _4936;
                _4942 = _4939 * saturate(_4304 * 50.0f);
                _4943 = 1.0f - _4939;
                _4947 = (_4943 * _4303) + _4942;
                _4948 = (_4943 * _4304) + _4942;
                _4949 = (_4943 * _4305) + _4942;
                if (!(_4209 == 29)) {
                  _4951 = saturate(_4366);  // [sem: _4366_sat]
                  _4952 = 1.0f - _4306;
                  _4964 = (((_4370 * _4307) - _4370) * _4370) + 1.0f;
                  _4968 = (_4307 / ((_4964 * _4964) * 3.1415927f)) * (0.5f / ((((_4368 * _4952) + _4306) * _4366) + (_4368 * ((_4366 * _4952) + _4306))));
                  _4979 = (max((_4968 * _4947), 0.0f) * _4951);
                  _4980 = (max((_4968 * _4948), 0.0f) * _4951);
                  _4981 = (max((_4968 * _4949), 0.0f) * _4951);
                } else {
                  _4979 = 0.0f;
                  _4980 = 0.0f;
                  _4981 = 0.0f;
                }
                if (_4280) {
                  if (_4209 == 65) {
                    _5025 = _4979;
                    _5026 = _4980;
                    _5027 = _4981;
                    _5030 = max(1e-06f, _exposure2.x);
                    _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                    _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                    _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                    _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                    _5127 = _4371;
                    _5128 = _4370;
                    _5129 = _5025;
                    _5130 = _5026;
                    _5131 = _5027;
                  } else {
                    _4989 = 1.0f - _4312;
                    _5001 = (((_4370 * _4313) - _4370) * _4370) + 1.0f;
                    _5005 = (_4313 / ((_5001 * _5001) * 3.1415927f)) * (0.5f / ((((_4368 * _4989) + _4312) * _4366) + (_4368 * ((_4366 * _4989) + _4312))));
                    _5012 = saturate(_4366) * 0.39990234f;
                    _5020 = ((max((_5005 * _4947), 0.0f) * _5012) + (_4979 * 0.60009766f));
                    _5021 = ((max((_5005 * _4948), 0.0f) * _5012) + (_4980 * 0.60009766f));
                    _5022 = ((max((_5005 * _4949), 0.0f) * _5012) + (_4981 * 0.60009766f));
                    if (_4209 == 65) {
                      _5025 = _5020;
                      _5026 = _5021;
                      _5027 = _5022;
                      _5030 = max(1e-06f, _exposure2.x);
                      _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                      _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                      _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                      _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                      _5127 = _4371;
                      _5128 = _4370;
                      _5129 = _5025;
                      _5130 = _5026;
                      _5131 = _5027;
                    } else {
                      _5053 = _5020;
                      _5054 = _5021;
                      _5055 = _5022;
                      _5056 = _4933;
                      _5057 = _4933;
                      _5058 = _4933;
                      if (_4249) {
                        _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                        _5065 = _1709 - (_5061 * _4244);
                        _5066 = _1710 - (_5061 * _4245);
                        _5067 = _1711 - (_5061 * _4246);
                        _5068 = _4350 - _5065;
                        _5069 = _4351 - _5066;
                        _5070 = _4352 - _5067;
                        _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                        _5073 = _5068 * _5072;
                        _5074 = _5069 * _5072;
                        _5075 = _5070 * _5072;
                        _5076 = -0.0f - _5065;
                        _5077 = -0.0f - _5066;
                        _5078 = -0.0f - _5067;
                        _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                        _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                        _5084 = saturate(_4366);  // [sem: _4366_sat]
                        _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                        _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _5058;
                        _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                        _5128 = _5082;
                        _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                        _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                        _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                      } else {
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _5058;
                        _5127 = _4371;
                        _5128 = _4370;
                        _5129 = _5053;
                        _5130 = _5054;
                        _5131 = _5055;
                      }
                    }
                  }
                } else {
                  _5020 = _4979;
                  _5021 = _4980;
                  _5022 = _4981;
                  if (_4209 == 65) {
                    _5025 = _5020;
                    _5026 = _5021;
                    _5027 = _5022;
                    _5030 = max(1e-06f, _exposure2.x);
                    _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                    _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                    _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                    _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                    _5127 = _4371;
                    _5128 = _4370;
                    _5129 = _5025;
                    _5130 = _5026;
                    _5131 = _5027;
                  } else {
                    _5053 = _5020;
                    _5054 = _5021;
                    _5055 = _5022;
                    _5056 = _4933;
                    _5057 = _4933;
                    _5058 = _4933;
                    if (_4249) {
                      _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                      _5065 = _1709 - (_5061 * _4244);
                      _5066 = _1710 - (_5061 * _4245);
                      _5067 = _1711 - (_5061 * _4246);
                      _5068 = _4350 - _5065;
                      _5069 = _4351 - _5066;
                      _5070 = _4352 - _5067;
                      _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                      _5073 = _5068 * _5072;
                      _5074 = _5069 * _5072;
                      _5075 = _5070 * _5072;
                      _5076 = -0.0f - _5065;
                      _5077 = -0.0f - _5066;
                      _5078 = -0.0f - _5067;
                      _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                      _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                      _5084 = saturate(_4366);  // [sem: _4366_sat]
                      _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                      _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _5058;
                      _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                      _5128 = _5082;
                      _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                      _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                      _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                    } else {
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _5058;
                      _5127 = _4371;
                      _5128 = _4370;
                      _5129 = _5053;
                      _5130 = _5054;
                      _5131 = _5055;
                    }
                  }
                }
              }
            } else {
              _5124 = _4707;
              _5125 = _4708;
              _5126 = _4709;
              _5127 = _4371;
              _5128 = _4370;
              _5129 = _4704;
              _5130 = _4705;
              _5131 = _4706;
            }
            _5153 = select(_4713, _4884, _5129) * _3802;
            _5154 = select(_4713, _4885, _5130) * _3803;
            _5155 = select(_4713, _4886, _5131) * _3804;
            _5163 = _5127;
            _5164 = _5128;
            _5165 = select(_4713, 0.0f, _4701);
            _5166 = select(_4713, 0.0f, _4702);
            _5167 = select(_4713, 0.0f, _4703);
            _5168 = select(_4713, (_5153 + _4881), _5153);
            _5169 = select(_4713, (_5154 + _4882), _5154);
            _5170 = select(_4713, (_5155 + _4883), _5155);
            _5171 = (select(_4713, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
            _5172 = (select(_4713, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
            _5173 = (select(_4713, _4889, (-0.0f - min(-0.0f, (-0.0f - _5126)))) * _3804);
          } else {
            if ((_4365 > 0.0f) || (_4366 > 0.0f)) {
              _4881 = 0.0f;
              _4882 = 0.0f;
              _4883 = 0.0f;
              _4884 = 0.0f;
              _4885 = 0.0f;
              _4886 = 0.0f;
              _4887 = 0.0f;
              _4888 = 0.0f;
              _4889 = 0.0f;
              if (!_4711) {
                if (_4712) {
                  _5053 = _4704;
                  _5054 = _4705;
                  _5055 = _4706;
                  _5056 = _4707;
                  _5057 = _4708;
                  _5058 = _4709;
                  if (_4249) {
                    _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                    _5065 = _1709 - (_5061 * _4244);
                    _5066 = _1710 - (_5061 * _4245);
                    _5067 = _1711 - (_5061 * _4246);
                    _5068 = _4350 - _5065;
                    _5069 = _4351 - _5066;
                    _5070 = _4352 - _5067;
                    _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                    _5073 = _5068 * _5072;
                    _5074 = _5069 * _5072;
                    _5075 = _5070 * _5072;
                    _5076 = -0.0f - _5065;
                    _5077 = -0.0f - _5066;
                    _5078 = -0.0f - _5067;
                    _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                    _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                    _5084 = saturate(_4366);  // [sem: _4366_sat]
                    _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                    _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = _5058;
                    _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                    _5128 = _5082;
                    _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                    _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                    _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                  } else {
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = _5058;
                    _5127 = _4371;
                    _5128 = _4370;
                    _5129 = _5053;
                    _5130 = _5054;
                    _5131 = _5055;
                  }
                } else {
                  _4892 = saturate(_4365);  // [sem: _4365_sat]
                  _4893 = 1.0f - _4307;
                  _4894 = 1.0f - _4373;
                  _4895 = _4894 * _4894;
                  _4898 = ((_4895 * _4895) * _4894) + _4373;
                  _4899 = 1.0f - _4892;
                  _4900 = _4899 * _4899;
                  _4905 = 1.0f - _4368;
                  _4906 = _4905 * _4905;
                  _4933 = (_4892 * 0.31830987f) * ((((_4373 * ((((_4893 * 34.5f) + -59.0f) * _4893) + 24.5f)) * exp2(-0.0f - (max(((_4893 * 73.2f) + -21.2f), 8.9f) * sqrt(_4370)))) + _4898) + ((((1.0f - ((_4900 * _4900) * (_4899 * 0.75f))) * (1.0f - ((_4906 * _4906) * (_4905 * 0.75f)))) - _4898) * saturate((_4893 * 2.2f) + -0.5f)));
                  _4936 = saturate(1.0f - saturate(_4371));  // [sem: expr_sat]
                  _4937 = _4936 * _4936;
                  _4939 = (_4937 * _4937) * _4936;
                  _4942 = _4939 * saturate(_4304 * 50.0f);
                  _4943 = 1.0f - _4939;
                  _4947 = (_4943 * _4303) + _4942;
                  _4948 = (_4943 * _4304) + _4942;
                  _4949 = (_4943 * _4305) + _4942;
                  if (!(_4209 == 29)) {
                    _4951 = saturate(_4366);  // [sem: _4366_sat]
                    _4952 = 1.0f - _4306;
                    _4964 = (((_4370 * _4307) - _4370) * _4370) + 1.0f;
                    _4968 = (_4307 / ((_4964 * _4964) * 3.1415927f)) * (0.5f / ((((_4368 * _4952) + _4306) * _4366) + (_4368 * ((_4366 * _4952) + _4306))));
                    _4979 = (max((_4968 * _4947), 0.0f) * _4951);
                    _4980 = (max((_4968 * _4948), 0.0f) * _4951);
                    _4981 = (max((_4968 * _4949), 0.0f) * _4951);
                  } else {
                    _4979 = 0.0f;
                    _4980 = 0.0f;
                    _4981 = 0.0f;
                  }
                  if (_4280) {
                    if (_4209 == 65) {
                      _5025 = _4979;
                      _5026 = _4980;
                      _5027 = _4981;
                      _5030 = max(1e-06f, _exposure2.x);
                      _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                      _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                      _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                      _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                      _5127 = _4371;
                      _5128 = _4370;
                      _5129 = _5025;
                      _5130 = _5026;
                      _5131 = _5027;
                    } else {
                      _4989 = 1.0f - _4312;
                      _5001 = (((_4370 * _4313) - _4370) * _4370) + 1.0f;
                      _5005 = (_4313 / ((_5001 * _5001) * 3.1415927f)) * (0.5f / ((((_4368 * _4989) + _4312) * _4366) + (_4368 * ((_4366 * _4989) + _4312))));
                      _5012 = saturate(_4366) * 0.39990234f;
                      _5020 = ((max((_5005 * _4947), 0.0f) * _5012) + (_4979 * 0.60009766f));
                      _5021 = ((max((_5005 * _4948), 0.0f) * _5012) + (_4980 * 0.60009766f));
                      _5022 = ((max((_5005 * _4949), 0.0f) * _5012) + (_4981 * 0.60009766f));
                      if (_4209 == 65) {
                        _5025 = _5020;
                        _5026 = _5021;
                        _5027 = _5022;
                        _5030 = max(1e-06f, _exposure2.x);
                        _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                        _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                        _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                        _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                        _5127 = _4371;
                        _5128 = _4370;
                        _5129 = _5025;
                        _5130 = _5026;
                        _5131 = _5027;
                      } else {
                        _5053 = _5020;
                        _5054 = _5021;
                        _5055 = _5022;
                        _5056 = _4933;
                        _5057 = _4933;
                        _5058 = _4933;
                        if (_4249) {
                          _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                          _5065 = _1709 - (_5061 * _4244);
                          _5066 = _1710 - (_5061 * _4245);
                          _5067 = _1711 - (_5061 * _4246);
                          _5068 = _4350 - _5065;
                          _5069 = _4351 - _5066;
                          _5070 = _4352 - _5067;
                          _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                          _5073 = _5068 * _5072;
                          _5074 = _5069 * _5072;
                          _5075 = _5070 * _5072;
                          _5076 = -0.0f - _5065;
                          _5077 = -0.0f - _5066;
                          _5078 = -0.0f - _5067;
                          _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                          _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                          _5084 = saturate(_4366);  // [sem: _4366_sat]
                          _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                          _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                          _5124 = _5056;
                          _5125 = _5057;
                          _5126 = _5058;
                          _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                          _5128 = _5082;
                          _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                          _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                          _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                        } else {
                          _5124 = _5056;
                          _5125 = _5057;
                          _5126 = _5058;
                          _5127 = _4371;
                          _5128 = _4370;
                          _5129 = _5053;
                          _5130 = _5054;
                          _5131 = _5055;
                        }
                      }
                    }
                  } else {
                    _5020 = _4979;
                    _5021 = _4980;
                    _5022 = _4981;
                    if (_4209 == 65) {
                      _5025 = _5020;
                      _5026 = _5021;
                      _5027 = _5022;
                      _5030 = max(1e-06f, _exposure2.x);
                      _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                      _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                      _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                      _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                      _5127 = _4371;
                      _5128 = _4370;
                      _5129 = _5025;
                      _5130 = _5026;
                      _5131 = _5027;
                    } else {
                      _5053 = _5020;
                      _5054 = _5021;
                      _5055 = _5022;
                      _5056 = _4933;
                      _5057 = _4933;
                      _5058 = _4933;
                      if (_4249) {
                        _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                        _5065 = _1709 - (_5061 * _4244);
                        _5066 = _1710 - (_5061 * _4245);
                        _5067 = _1711 - (_5061 * _4246);
                        _5068 = _4350 - _5065;
                        _5069 = _4351 - _5066;
                        _5070 = _4352 - _5067;
                        _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                        _5073 = _5068 * _5072;
                        _5074 = _5069 * _5072;
                        _5075 = _5070 * _5072;
                        _5076 = -0.0f - _5065;
                        _5077 = -0.0f - _5066;
                        _5078 = -0.0f - _5067;
                        _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                        _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                        _5084 = saturate(_4366);  // [sem: _4366_sat]
                        _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                        _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _5058;
                        _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                        _5128 = _5082;
                        _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                        _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                        _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                      } else {
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _5058;
                        _5127 = _4371;
                        _5128 = _4370;
                        _5129 = _5053;
                        _5130 = _5054;
                        _5131 = _5055;
                      }
                    }
                  }
                }
              } else {
                _5124 = _4707;
                _5125 = _4708;
                _5126 = _4709;
                _5127 = _4371;
                _5128 = _4370;
                _5129 = _4704;
                _5130 = _4705;
                _5131 = _4706;
              }
              _5153 = select(_4713, _4884, _5129) * _3802;
              _5154 = select(_4713, _4885, _5130) * _3803;
              _5155 = select(_4713, _4886, _5131) * _3804;
              _5163 = _5127;
              _5164 = _5128;
              _5165 = select(_4713, 0.0f, _4701);
              _5166 = select(_4713, 0.0f, _4702);
              _5167 = select(_4713, 0.0f, _4703);
              _5168 = select(_4713, (_5153 + _4881), _5153);
              _5169 = select(_4713, (_5154 + _4882), _5154);
              _5170 = select(_4713, (_5155 + _4883), _5155);
              _5171 = (select(_4713, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
              _5172 = (select(_4713, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
              _5173 = (select(_4713, _4889, (-0.0f - min(-0.0f, (-0.0f - _5126)))) * _3804);
            } else {
              _5163 = _4371;
              _5164 = _4370;
              _5165 = _4701;
              _5166 = _4702;
              _5167 = _4703;
              _5168 = _4704;
              _5169 = _4705;
              _5170 = _4706;
              _5171 = _4707;
              _5172 = _4708;
              _5173 = _4709;
            }
          }
        } else {
          _5163 = _4371;
          _5164 = _4370;
          _5165 = _4701;
          _5166 = _4702;
          _5167 = _4703;
          _5168 = _4704;
          _5169 = _4705;
          _5170 = _4706;
          _5171 = _4707;
          _5172 = _4708;
          _5173 = _4709;
        }
      } else {
        _5163 = _4371;
        _5164 = _4370;
        _5165 = _4685;
        _5166 = _4686;
        _5167 = _4687;
        _5168 = _4697;
        _5169 = _4698;
        _5170 = _4699;
        _5171 = _4674;
        _5172 = _4676;
        _5173 = _4678;
      }
    } else {
      _4701 = 0.0f;
      _4702 = 0.0f;
      _4703 = 0.0f;
      _4704 = 0.0f;
      _4705 = 0.0f;
      _4706 = 0.0f;
      _4707 = 0.0f;
      _4708 = 0.0f;
      _4709 = 0.0f;
      if (!_4375) {
        _4711 = (_4209 == 33);
        _4712 = (_4209 == 54);
        _4713 = _4711 || _4712;
        if (_4713) {
          _4728 = (saturate(_4365) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4213) + 1.0f);
          _4734 = max(dot(float3(_4154, _4155, _4156), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4735 = sqrt(_4154);
          _4736 = sqrt(_4155);
          _4737 = sqrt(_4156);
          _4738 = _4735 - _4734;
          _4739 = _4736 - _4734;
          _4740 = _4737 - _4734;
          _4747 = saturate(1.0f - (pow(_4368, 4.0f)));  // [sem: expr_sat]
          _4760 = (((_4739 * _4210) + _4734) + ((_4739 * (_4213 - _4210)) * _4747)) * _4211;
          _4763 = saturate(1.0f - saturate(_4371));  // [sem: expr_sat]
          _4764 = _4763 * _4763;
          _4766 = (_4764 * _4764) * _4763;
          _4769 = _4766 * saturate(_4760 * 50.0f);
          _4770 = 1.0f - _4766;
          _4771 = _4770 * _4211;
          _4775 = (_4771 * (((_4738 * _4210) + _4734) + (_4747 * (_4738 * (_4213 - _4210))))) + _4769;
          _4776 = (_4770 * _4760) + _4769;
          _4777 = (_4771 * (((_4740 * _4210) + _4734) + ((_4740 * (_4213 - _4210)) * _4747))) + _4769;
          _4778 = min(_4370, 0.9999f);
          _4779 = _4778 * _4778;
          _4780 = 1.0f - _4779;
          _4792 = (((exp2(((-0.0f - _4779) / (_4780 * _4307)) * 1.442695f) * 4.0f) / (_4780 * _4780)) + 1.0f) / ((_4307 * 12.566371f) + 3.1415927f);
          _4796 = ((_4368 + _4366) - (_4368 * _4366)) * 4.0f;
          _4800 = (_4775 * _4792) / _4796;
          _4801 = (_4776 * _4792) / _4796;
          _4802 = (_4777 * _4792) / _4796;
          _4803 = 1.0f - _4306;
          _4815 = (((_4370 * _4307) - _4370) * _4370) + 1.0f;
          _4819 = (_4307 / ((_4815 * _4815) * 3.1415927f)) * (0.5f / ((((_4368 * _4803) + _4306) * _4365) + (_4368 * ((_4365 * _4803) + _4306))));
          _4835 = saturate(_4366);  // [sem: _4366_sat]
          _4840 = (_4212 * 1.5f) + 2.5f;
          _4841 = _4840 * _4840;
          _4851 = (max(0.0f, (0.3f - _4365)) * 0.25f) * ((exp2(_4841 * -0.48089835f) * 3.0f) + exp2(_4841 * -1.442695f));
          _4876 = (((1.0f - _4213) * 0.4774648f) * saturate(_4212)) * saturate((pow(_4370, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4365))) * 3.0f));
          _4881 = (_4876 * _4735);
          _4882 = (_4876 * _4736);
          _4883 = (_4876 * _4737);
          _4884 = ((((max((_4819 * _4775), 0.0f) - _4800) * _4210) + _4800) * _4835);
          _4885 = ((((max((_4819 * _4776), 0.0f) - _4801) * _4210) + _4801) * _4835);
          _4886 = ((((max((_4819 * _4777), 0.0f) - _4802) * _4210) + _4802) * _4835);
          _4887 = (((_4735 * _3802) * _4851) + _4728);
          _4888 = (((_4736 * _3803) * _4851) + _4728);
          _4889 = (((_4737 * _3804) * _4851) + _4728);
          if (!_4711) {
            if (_4712) {
              _5053 = _4704;
              _5054 = _4705;
              _5055 = _4706;
              _5056 = _4707;
              _5057 = _4708;
              _5058 = _4709;
              if (_4249) {
                _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                _5065 = _1709 - (_5061 * _4244);
                _5066 = _1710 - (_5061 * _4245);
                _5067 = _1711 - (_5061 * _4246);
                _5068 = _4350 - _5065;
                _5069 = _4351 - _5066;
                _5070 = _4352 - _5067;
                _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                _5073 = _5068 * _5072;
                _5074 = _5069 * _5072;
                _5075 = _5070 * _5072;
                _5076 = -0.0f - _5065;
                _5077 = -0.0f - _5066;
                _5078 = -0.0f - _5067;
                _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                _5084 = saturate(_4366);  // [sem: _4366_sat]
                _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                _5124 = _5056;
                _5125 = _5057;
                _5126 = _5058;
                _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                _5128 = _5082;
                _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
              } else {
                _5124 = _5056;
                _5125 = _5057;
                _5126 = _5058;
                _5127 = _4371;
                _5128 = _4370;
                _5129 = _5053;
                _5130 = _5054;
                _5131 = _5055;
              }
            } else {
              _4892 = saturate(_4365);  // [sem: _4365_sat]
              _4893 = 1.0f - _4307;
              _4894 = 1.0f - _4373;
              _4895 = _4894 * _4894;
              _4898 = ((_4895 * _4895) * _4894) + _4373;
              _4899 = 1.0f - _4892;
              _4900 = _4899 * _4899;
              _4905 = 1.0f - _4368;
              _4906 = _4905 * _4905;
              _4933 = (_4892 * 0.31830987f) * ((((_4373 * ((((_4893 * 34.5f) + -59.0f) * _4893) + 24.5f)) * exp2(-0.0f - (max(((_4893 * 73.2f) + -21.2f), 8.9f) * sqrt(_4370)))) + _4898) + ((((1.0f - ((_4900 * _4900) * (_4899 * 0.75f))) * (1.0f - ((_4906 * _4906) * (_4905 * 0.75f)))) - _4898) * saturate((_4893 * 2.2f) + -0.5f)));
              _4936 = saturate(1.0f - saturate(_4371));  // [sem: expr_sat]
              _4937 = _4936 * _4936;
              _4939 = (_4937 * _4937) * _4936;
              _4942 = _4939 * saturate(_4304 * 50.0f);
              _4943 = 1.0f - _4939;
              _4947 = (_4943 * _4303) + _4942;
              _4948 = (_4943 * _4304) + _4942;
              _4949 = (_4943 * _4305) + _4942;
              if (!(_4209 == 29)) {
                _4951 = saturate(_4366);  // [sem: _4366_sat]
                _4952 = 1.0f - _4306;
                _4964 = (((_4370 * _4307) - _4370) * _4370) + 1.0f;
                _4968 = (_4307 / ((_4964 * _4964) * 3.1415927f)) * (0.5f / ((((_4368 * _4952) + _4306) * _4366) + (_4368 * ((_4366 * _4952) + _4306))));
                _4979 = (max((_4968 * _4947), 0.0f) * _4951);
                _4980 = (max((_4968 * _4948), 0.0f) * _4951);
                _4981 = (max((_4968 * _4949), 0.0f) * _4951);
              } else {
                _4979 = 0.0f;
                _4980 = 0.0f;
                _4981 = 0.0f;
              }
              if (_4280) {
                if (_4209 == 65) {
                  _5025 = _4979;
                  _5026 = _4980;
                  _5027 = _4981;
                  _5030 = max(1e-06f, _exposure2.x);
                  _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                  _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                  _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                  _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                  _5127 = _4371;
                  _5128 = _4370;
                  _5129 = _5025;
                  _5130 = _5026;
                  _5131 = _5027;
                } else {
                  _4989 = 1.0f - _4312;
                  _5001 = (((_4370 * _4313) - _4370) * _4370) + 1.0f;
                  _5005 = (_4313 / ((_5001 * _5001) * 3.1415927f)) * (0.5f / ((((_4368 * _4989) + _4312) * _4366) + (_4368 * ((_4366 * _4989) + _4312))));
                  _5012 = saturate(_4366) * 0.39990234f;
                  _5020 = ((max((_5005 * _4947), 0.0f) * _5012) + (_4979 * 0.60009766f));
                  _5021 = ((max((_5005 * _4948), 0.0f) * _5012) + (_4980 * 0.60009766f));
                  _5022 = ((max((_5005 * _4949), 0.0f) * _5012) + (_4981 * 0.60009766f));
                  if (_4209 == 65) {
                    _5025 = _5020;
                    _5026 = _5021;
                    _5027 = _5022;
                    _5030 = max(1e-06f, _exposure2.x);
                    _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                    _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                    _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                    _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                    _5127 = _4371;
                    _5128 = _4370;
                    _5129 = _5025;
                    _5130 = _5026;
                    _5131 = _5027;
                  } else {
                    _5053 = _5020;
                    _5054 = _5021;
                    _5055 = _5022;
                    _5056 = _4933;
                    _5057 = _4933;
                    _5058 = _4933;
                    if (_4249) {
                      _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                      _5065 = _1709 - (_5061 * _4244);
                      _5066 = _1710 - (_5061 * _4245);
                      _5067 = _1711 - (_5061 * _4246);
                      _5068 = _4350 - _5065;
                      _5069 = _4351 - _5066;
                      _5070 = _4352 - _5067;
                      _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                      _5073 = _5068 * _5072;
                      _5074 = _5069 * _5072;
                      _5075 = _5070 * _5072;
                      _5076 = -0.0f - _5065;
                      _5077 = -0.0f - _5066;
                      _5078 = -0.0f - _5067;
                      _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                      _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                      _5084 = saturate(_4366);  // [sem: _4366_sat]
                      _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                      _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _5058;
                      _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                      _5128 = _5082;
                      _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                      _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                      _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                    } else {
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _5058;
                      _5127 = _4371;
                      _5128 = _4370;
                      _5129 = _5053;
                      _5130 = _5054;
                      _5131 = _5055;
                    }
                  }
                }
              } else {
                _5020 = _4979;
                _5021 = _4980;
                _5022 = _4981;
                if (_4209 == 65) {
                  _5025 = _5020;
                  _5026 = _5021;
                  _5027 = _5022;
                  _5030 = max(1e-06f, _exposure2.x);
                  _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                  _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                  _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                  _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                  _5127 = _4371;
                  _5128 = _4370;
                  _5129 = _5025;
                  _5130 = _5026;
                  _5131 = _5027;
                } else {
                  _5053 = _5020;
                  _5054 = _5021;
                  _5055 = _5022;
                  _5056 = _4933;
                  _5057 = _4933;
                  _5058 = _4933;
                  if (_4249) {
                    _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                    _5065 = _1709 - (_5061 * _4244);
                    _5066 = _1710 - (_5061 * _4245);
                    _5067 = _1711 - (_5061 * _4246);
                    _5068 = _4350 - _5065;
                    _5069 = _4351 - _5066;
                    _5070 = _4352 - _5067;
                    _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                    _5073 = _5068 * _5072;
                    _5074 = _5069 * _5072;
                    _5075 = _5070 * _5072;
                    _5076 = -0.0f - _5065;
                    _5077 = -0.0f - _5066;
                    _5078 = -0.0f - _5067;
                    _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                    _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                    _5084 = saturate(_4366);  // [sem: _4366_sat]
                    _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                    _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = _5058;
                    _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                    _5128 = _5082;
                    _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                    _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                    _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                  } else {
                    _5124 = _5056;
                    _5125 = _5057;
                    _5126 = _5058;
                    _5127 = _4371;
                    _5128 = _4370;
                    _5129 = _5053;
                    _5130 = _5054;
                    _5131 = _5055;
                  }
                }
              }
            }
          } else {
            _5124 = _4707;
            _5125 = _4708;
            _5126 = _4709;
            _5127 = _4371;
            _5128 = _4370;
            _5129 = _4704;
            _5130 = _4705;
            _5131 = _4706;
          }
          _5153 = select(_4713, _4884, _5129) * _3802;
          _5154 = select(_4713, _4885, _5130) * _3803;
          _5155 = select(_4713, _4886, _5131) * _3804;
          _5163 = _5127;
          _5164 = _5128;
          _5165 = select(_4713, 0.0f, _4701);
          _5166 = select(_4713, 0.0f, _4702);
          _5167 = select(_4713, 0.0f, _4703);
          _5168 = select(_4713, (_5153 + _4881), _5153);
          _5169 = select(_4713, (_5154 + _4882), _5154);
          _5170 = select(_4713, (_5155 + _4883), _5155);
          _5171 = (select(_4713, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
          _5172 = (select(_4713, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
          _5173 = (select(_4713, _4889, (-0.0f - min(-0.0f, (-0.0f - _5126)))) * _3804);
        } else {
          if ((_4365 > 0.0f) || (_4366 > 0.0f)) {
            _4881 = 0.0f;
            _4882 = 0.0f;
            _4883 = 0.0f;
            _4884 = 0.0f;
            _4885 = 0.0f;
            _4886 = 0.0f;
            _4887 = 0.0f;
            _4888 = 0.0f;
            _4889 = 0.0f;
            if (!_4711) {
              if (_4712) {
                _5053 = _4704;
                _5054 = _4705;
                _5055 = _4706;
                _5056 = _4707;
                _5057 = _4708;
                _5058 = _4709;
                if (_4249) {
                  _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                  _5065 = _1709 - (_5061 * _4244);
                  _5066 = _1710 - (_5061 * _4245);
                  _5067 = _1711 - (_5061 * _4246);
                  _5068 = _4350 - _5065;
                  _5069 = _4351 - _5066;
                  _5070 = _4352 - _5067;
                  _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                  _5073 = _5068 * _5072;
                  _5074 = _5069 * _5072;
                  _5075 = _5070 * _5072;
                  _5076 = -0.0f - _5065;
                  _5077 = -0.0f - _5066;
                  _5078 = -0.0f - _5067;
                  _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                  _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                  _5084 = saturate(_4366);  // [sem: _4366_sat]
                  _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                  _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = _5058;
                  _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                  _5128 = _5082;
                  _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                  _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                  _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                } else {
                  _5124 = _5056;
                  _5125 = _5057;
                  _5126 = _5058;
                  _5127 = _4371;
                  _5128 = _4370;
                  _5129 = _5053;
                  _5130 = _5054;
                  _5131 = _5055;
                }
              } else {
                _4892 = saturate(_4365);  // [sem: _4365_sat]
                _4893 = 1.0f - _4307;
                _4894 = 1.0f - _4373;
                _4895 = _4894 * _4894;
                _4898 = ((_4895 * _4895) * _4894) + _4373;
                _4899 = 1.0f - _4892;
                _4900 = _4899 * _4899;
                _4905 = 1.0f - _4368;
                _4906 = _4905 * _4905;
                _4933 = (_4892 * 0.31830987f) * ((((_4373 * ((((_4893 * 34.5f) + -59.0f) * _4893) + 24.5f)) * exp2(-0.0f - (max(((_4893 * 73.2f) + -21.2f), 8.9f) * sqrt(_4370)))) + _4898) + ((((1.0f - ((_4900 * _4900) * (_4899 * 0.75f))) * (1.0f - ((_4906 * _4906) * (_4905 * 0.75f)))) - _4898) * saturate((_4893 * 2.2f) + -0.5f)));
                _4936 = saturate(1.0f - saturate(_4371));  // [sem: expr_sat]
                _4937 = _4936 * _4936;
                _4939 = (_4937 * _4937) * _4936;
                _4942 = _4939 * saturate(_4304 * 50.0f);
                _4943 = 1.0f - _4939;
                _4947 = (_4943 * _4303) + _4942;
                _4948 = (_4943 * _4304) + _4942;
                _4949 = (_4943 * _4305) + _4942;
                if (!(_4209 == 29)) {
                  _4951 = saturate(_4366);  // [sem: _4366_sat]
                  _4952 = 1.0f - _4306;
                  _4964 = (((_4370 * _4307) - _4370) * _4370) + 1.0f;
                  _4968 = (_4307 / ((_4964 * _4964) * 3.1415927f)) * (0.5f / ((((_4368 * _4952) + _4306) * _4366) + (_4368 * ((_4366 * _4952) + _4306))));
                  _4979 = (max((_4968 * _4947), 0.0f) * _4951);
                  _4980 = (max((_4968 * _4948), 0.0f) * _4951);
                  _4981 = (max((_4968 * _4949), 0.0f) * _4951);
                } else {
                  _4979 = 0.0f;
                  _4980 = 0.0f;
                  _4981 = 0.0f;
                }
                if (_4280) {
                  if (_4209 == 65) {
                    _5025 = _4979;
                    _5026 = _4980;
                    _5027 = _4981;
                    _5030 = max(1e-06f, _exposure2.x);
                    _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                    _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                    _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                    _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                    _5127 = _4371;
                    _5128 = _4370;
                    _5129 = _5025;
                    _5130 = _5026;
                    _5131 = _5027;
                  } else {
                    _4989 = 1.0f - _4312;
                    _5001 = (((_4370 * _4313) - _4370) * _4370) + 1.0f;
                    _5005 = (_4313 / ((_5001 * _5001) * 3.1415927f)) * (0.5f / ((((_4368 * _4989) + _4312) * _4366) + (_4368 * ((_4366 * _4989) + _4312))));
                    _5012 = saturate(_4366) * 0.39990234f;
                    _5020 = ((max((_5005 * _4947), 0.0f) * _5012) + (_4979 * 0.60009766f));
                    _5021 = ((max((_5005 * _4948), 0.0f) * _5012) + (_4980 * 0.60009766f));
                    _5022 = ((max((_5005 * _4949), 0.0f) * _5012) + (_4981 * 0.60009766f));
                    if (_4209 == 65) {
                      _5025 = _5020;
                      _5026 = _5021;
                      _5027 = _5022;
                      _5030 = max(1e-06f, _exposure2.x);
                      _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                      _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                      _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                      _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                      _5127 = _4371;
                      _5128 = _4370;
                      _5129 = _5025;
                      _5130 = _5026;
                      _5131 = _5027;
                    } else {
                      _5053 = _5020;
                      _5054 = _5021;
                      _5055 = _5022;
                      _5056 = _4933;
                      _5057 = _4933;
                      _5058 = _4933;
                      if (_4249) {
                        _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                        _5065 = _1709 - (_5061 * _4244);
                        _5066 = _1710 - (_5061 * _4245);
                        _5067 = _1711 - (_5061 * _4246);
                        _5068 = _4350 - _5065;
                        _5069 = _4351 - _5066;
                        _5070 = _4352 - _5067;
                        _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                        _5073 = _5068 * _5072;
                        _5074 = _5069 * _5072;
                        _5075 = _5070 * _5072;
                        _5076 = -0.0f - _5065;
                        _5077 = -0.0f - _5066;
                        _5078 = -0.0f - _5067;
                        _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                        _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                        _5084 = saturate(_4366);  // [sem: _4366_sat]
                        _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                        _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _5058;
                        _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                        _5128 = _5082;
                        _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                        _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                        _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                      } else {
                        _5124 = _5056;
                        _5125 = _5057;
                        _5126 = _5058;
                        _5127 = _4371;
                        _5128 = _4370;
                        _5129 = _5053;
                        _5130 = _5054;
                        _5131 = _5055;
                      }
                    }
                  }
                } else {
                  _5020 = _4979;
                  _5021 = _4980;
                  _5022 = _4981;
                  if (_4209 == 65) {
                    _5025 = _5020;
                    _5026 = _5021;
                    _5027 = _5022;
                    _5030 = max(1e-06f, _exposure2.x);
                    _5039 = ((_4892 * 50.265484f) * (pow(_4368, 16.0f))) / (((_5030 * _5030) * 1e+06f) + 1.0f);
                    _5124 = ((((_5039 * _4154) - _4933) * _4208) + _4933);
                    _5125 = ((((_5039 * _4155) - _4933) * _4208) + _4933);
                    _5126 = ((((_5039 * _4156) - _4933) * _4208) + _4933);
                    _5127 = _4371;
                    _5128 = _4370;
                    _5129 = _5025;
                    _5130 = _5026;
                    _5131 = _5027;
                  } else {
                    _5053 = _5020;
                    _5054 = _5021;
                    _5055 = _5022;
                    _5056 = _4933;
                    _5057 = _4933;
                    _5058 = _4933;
                    if (_4249) {
                      _5061 = dot(float3(_1709, _1710, _1711), float3(_4244, _4245, _4246)) * 2.0f;
                      _5065 = _1709 - (_5061 * _4244);
                      _5066 = _1710 - (_5061 * _4245);
                      _5067 = _1711 - (_5061 * _4246);
                      _5068 = _4350 - _5065;
                      _5069 = _4351 - _5066;
                      _5070 = _4352 - _5067;
                      _5072 = rsqrt(dot(float3(_5068, _5069, _5070), float3(_5068, _5069, _5070)));  // [sem: invLength]
                      _5073 = _5068 * _5072;
                      _5074 = _5069 * _5072;
                      _5075 = _5070 * _5072;
                      _5076 = -0.0f - _5065;
                      _5077 = -0.0f - _5066;
                      _5078 = -0.0f - _5067;
                      _5080 = saturate(dot(float3(_4244, _4245, _4246), float3(_5076, _5077, _5078)));  // [sem: expr_sat]
                      _5082 = saturate(dot(float3(_4244, _4245, _4246), float3(_5073, _5074, _5075)));  // [sem: expr_sat]
                      _5084 = saturate(_4366);  // [sem: _4366_sat]
                      _5095 = 1.0f - ((_5082 * _5082) * 0.9f);
                      _5098 = (0.03183099f / (_5095 * _5095)) * (0.5f / ((((_5080 * 0.9f) + 0.1f) * _4366) + (_5080 * ((_4366 * 0.9f) + 0.1f))));
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _5058;
                      _5127 = dot(float3(_5076, _5077, _5078), float3(_5073, _5074, _5075));
                      _5128 = _5082;
                      _5129 = (((float(half(max((_5098 * _4154), 0.0f) * _5084)) - _5053) * 0.875f) + _5053);
                      _5130 = (((float(half(max((_5098 * _4155), 0.0f) * _5084)) - _5054) * 0.875f) + _5054);
                      _5131 = (((float(half(max((_5098 * _4156), 0.0f) * _5084)) - _5055) * 0.875f) + _5055);
                    } else {
                      _5124 = _5056;
                      _5125 = _5057;
                      _5126 = _5058;
                      _5127 = _4371;
                      _5128 = _4370;
                      _5129 = _5053;
                      _5130 = _5054;
                      _5131 = _5055;
                    }
                  }
                }
              }
            } else {
              _5124 = _4707;
              _5125 = _4708;
              _5126 = _4709;
              _5127 = _4371;
              _5128 = _4370;
              _5129 = _4704;
              _5130 = _4705;
              _5131 = _4706;
            }
            _5153 = select(_4713, _4884, _5129) * _3802;
            _5154 = select(_4713, _4885, _5130) * _3803;
            _5155 = select(_4713, _4886, _5131) * _3804;
            _5163 = _5127;
            _5164 = _5128;
            _5165 = select(_4713, 0.0f, _4701);
            _5166 = select(_4713, 0.0f, _4702);
            _5167 = select(_4713, 0.0f, _4703);
            _5168 = select(_4713, (_5153 + _4881), _5153);
            _5169 = select(_4713, (_5154 + _4882), _5154);
            _5170 = select(_4713, (_5155 + _4883), _5155);
            _5171 = (select(_4713, _4887, (-0.0f - min(-0.0f, (-0.0f - _5124)))) * _3802);
            _5172 = (select(_4713, _4888, (-0.0f - min(-0.0f, (-0.0f - _5125)))) * _3803);
            _5173 = (select(_4713, _4889, (-0.0f - min(-0.0f, (-0.0f - _5126)))) * _3804);
          } else {
            _5163 = _4371;
            _5164 = _4370;
            _5165 = _4701;
            _5166 = _4702;
            _5167 = _4703;
            _5168 = _4704;
            _5169 = _4705;
            _5170 = _4706;
            _5171 = _4707;
            _5172 = _4708;
            _5173 = _4709;
          }
        }
      } else {
        _5163 = _4371;
        _5164 = _4370;
        _5165 = _4701;
        _5166 = _4702;
        _5167 = _4703;
        _5168 = _4704;
        _5169 = _4705;
        _5170 = _4706;
        _5171 = _4707;
        _5172 = _4708;
        _5173 = _4709;
      }
    }
    if (_4333) {
      _5177 = max(0.0f, (0.3f - _4365)) * 0.23190688f;
      _5185 = ((_5177 * _3802) + _5171);
      _5186 = ((_5177 * _3803) + _5172);
      _5187 = ((_5177 * _3804) + _5173);
    } else {
      _5185 = _5171;
      _5186 = _5172;
      _5187 = _5173;
    }
    if (_4216) {
      _5191 = max(0.0f, (0.3f - _4365)) * 0.23190688f;
      _5199 = ((_5191 * _3802) + _5185);
      _5200 = ((_5191 * _3803) + _5186);
      _5201 = ((_5191 * _3804) + _5187);
    } else {
      _5199 = _5185;
      _5200 = _5186;
      _5201 = _5187;
    }
    _5203 = 1.0f - (_5163 * 0.85f);
    if (_4280) {
      _5207 = max(4.0f, _4338);
      _5208 = _5207 * _5207;
      _5210 = exp2(_5208 * -225.4211f);
      _5215 = exp2(_5208 * -29.807749f);
      _5223 = exp2(_5208 * -7.7149463f);
      _5229 = exp2(_5208 * -2.5444357f);
      _5231 = _5229 * 0.007f;
      _5236 = exp2(_5208 * -0.72497237f);
      _5251 = saturate(dot(float3(_4350, _4351, _4352), float3((-0.0f - _3281), (-0.0f - _3282), (-0.0f - _3283))) + 0.3f) * 0.31830987f;
      _5539 = ((_5251 * ((((((_5215 * 0.1f) + (_5210 * 0.233f)) + (_5223 * 0.118f)) + (_5229 * 0.113f)) + (_5236 * 0.358f)) + (exp2(_5208 * -0.19469568f) * 0.078f))) + _5199);
      _5540 = ((_5251 * (((((_5215 * 0.336f) + (_5210 * 0.455f)) + (_5223 * 0.198f)) + _5231) + (_5236 * 0.004f))) + _5200);
      _5541 = ((_5251 * (((_5215 * 0.344f) + (_5210 * 0.649f)) + _5231)) + _5201);
      _5542 = _5539 * _4354;
      _5543 = _5540 * _4355;
      _5544 = _5541 * _4356;
      _5546 = (_5168 * _4354) * _3802;
      _5548 = (_5169 * _4355) * _3803;
      _5550 = (_5170 * _4356) * _3804;
      bool __branch_chain_5538;
      if (_4209 == 97) {
        _5566 = _5546;
        _5567 = _5548;
        _5568 = _5550;
        _5569 = _5542;
        _5570 = _5543;
        _5571 = _5544;
        _5572 = _5165;
        _5573 = _5166;
        _5574 = _5167;
        _5575 = _3802;
        _5576 = _3803;
        _5577 = _3804;
        __branch_chain_5538 = true;
      } else {
        _5553 = _5546;
        _5554 = _5548;
        _5555 = _5550;
        _5556 = _5542;
        _5557 = _5543;
        _5558 = _5544;
        _5559 = _5165;
        _5560 = _5166;
        _5561 = _5167;
        _5562 = _3802;
        _5563 = _3803;
        _5564 = _3804;
        if (_4315) {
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
          _5577 = _5564;
          __branch_chain_5538 = true;
        } else {
          _5707 = _5556;
          _5708 = _5557;
          _5709 = _5558;
          _5710 = _5559;
          _5711 = _5560;
          _5712 = _5561;
          _5713 = _5553;
          _5714 = _5554;
          _5715 = _5555;
          __branch_chain_5538 = false;
        }
      }
      if (__branch_chain_5538) {
        if ((_124 < 1000.0f) && (_3789 == 0.0h)) {
          if (!(abs(_3282) > 0.99f)) {
            _5585 = -0.0f - _3283;
            _5587 = rsqrt(dot(float3(_5585, 0.0f, _3281), float3(_5585, 0.0f, _3281)));  // [sem: invLength]
            _5591 = (_5587 * _5585);
            _5592 = (_5587 * _3281);
          } else {
            _5591 = 1.0f;
            _5592 = 0.0f;
          }
          _5594 = -0.0f - (_3282 * _5592);
          _5597 = (_5592 * _3281) - (_5591 * _3283);
          _5598 = _5591 * _3282;
          _5600 = rsqrt(dot(float3(_5594, _5597, _5598), float3(_5594, _5597, _5598)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5608 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5591, 0.0f, _5592), float3(_3944, _3945, _3947)), dot(float3((_5600 * _5594), (_5597 * _5600), (_5600 * _5598)), float3(_3944, _3945, _3947))), 0.0f);
          _5612 = _5608.x + -0.5f;
          _5613 = _5608.y + -0.5f;
          _5614 = _5608.z + -0.5f;
          _5616 = rsqrt(dot(float3(_5612, _5613, _5614), float3(_5612, _5613, _5614)));  // [sem: invLength]
          _5620 = (_5612 * _5616) + _4244;
          _5621 = (_5613 * _5616) + _4245;
          _5622 = (_5614 * _5616) + _4246;
          _5624 = rsqrt(dot(float3(_5620, _5621, _5622), float3(_5620, _5621, _5622)));  // [sem: invLength]
          _5625 = _5620 * _5624;
          _5626 = _5621 * _5624;
          _5627 = _5622 * _5624;
          _5639 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5640 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
          _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
          _5644 = saturate(_5640 * _5640);  // [sem: expr_sat]
          _5658 = dot(float3((-0.0f - _5625), (-0.0f - _5626), (-0.0f - _5627)), float3(_4350, _4351, _4352));
          _5660 = saturate(dot(float3(_5625, _5626, _5627), float3(_1709, _1710, _1711)));  // [sem: expr_sat]
          _5662 = saturate(1.0f - _5163);  // [sem: expr_sat]
          _5663 = _5662 * _5662;
          _5665 = (_5663 * _5663) * _5662;
          _5681 = 1.0f - ((_5164 * _5164) * 0.9999f);
          _5688 = (max((((3.1830987e-05f / (_5681 * _5681)) * (0.5f / ((((_5660 * 0.9999f) + 0.0001f) * _5658) + (_5660 * ((_5658 * 0.9999f) + 0.0001f))))) * (lerp(_5665, 1.0f, 0.08f))), 0.0f) * saturate(_5658)) + (exp2(log2(saturate(dot(float3(_1709, _1710, _1711), float3(_5625, _5626, _5627)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5693 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5644 * _5644) * (3.0f - (_5644 * 2.0f)))) * (1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))));
          _5707 = _5569;
          _5708 = _5570;
          _5709 = _5571;
          _5710 = _5572;
          _5711 = _5573;
          _5712 = _5574;
          _5713 = ((((_5693 * _4354) * _5575) * _5688) + _5566);
          _5714 = ((((_5693 * _4355) * _5576) * _5688) + _5567);
          _5715 = ((((_5693 * _4356) * _5577) * _5688) + _5568);
        } else {
          _5707 = _5569;
          _5708 = _5570;
          _5709 = _5571;
          _5710 = _5572;
          _5711 = _5573;
          _5712 = _5574;
          _5713 = _5566;
          _5714 = _5567;
          _5715 = _5568;
        }
      }
    } else {
      if (_4376) {
        _5261 = dot(float3(_4154, _4155, _4156), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5264 = _5261 + (_1644 - (_5261 * _1644));
        _5271 = (pow(_3802, 1.2f));
        _5272 = (pow(_3803, 1.2f));
        _5273 = (pow(_3804, 1.2f));
        _5279 = saturate(abs(dot(float3(_4350, _4351, _4352), float3(_1595, _1596, _1597))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5288 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5279, _4164, saturate(sqrt(sqrt(_4154)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5291 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5279, _4164, saturate(sqrt(sqrt(_4155)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5294 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5279, _4164, saturate(sqrt(sqrt(_4156)))), 0.0f);
        _5303 = min(0.99f, _5288.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5304 = min(0.99f, _5291.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5305 = min(0.99f, _5294.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5306 = min(0.99f, _5288.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5307 = min(0.99f, _5291.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5308 = min(0.99f, _5294.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5309 = _5303 * _5303;
        _5310 = _5304 * _5304;
        _5311 = _5305 * _5305;
        _5312 = _5306 * _5306;
        _5313 = _5307 * _5307;
        _5314 = _5308 * _5308;
        _5315 = _5312 * _5306;
        _5316 = _5313 * _5307;
        _5317 = _5314 * _5308;
        _5318 = 1.0f - _5309;
        _5319 = 1.0f - _5310;
        _5320 = 1.0f - _5311;
        _5330 = _5318 * _5318;
        _5331 = _5319 * _5319;
        _5332 = _5320 * _5320;
        _5333 = _5330 * _5318;
        _5334 = _5331 * _5319;
        _5335 = _5332 * _5320;
        _5343 = min(max(_4164, 0.18f), 0.6f);
        _5344 = _5343 * _5343;
        _5345 = _5344 * 0.25f;
        _5346 = _5344 * 4.0f;
        _5348 = (_5304 + _5303) + _5305;
        _5349 = _5303 / _5348;
        _5350 = _5304 / _5348;
        _5351 = _5305 / _5348;
        _5352 = dot(float3(_5344, _5345, _5346), float3(_5349, _5350, _5351));
        _5353 = _5352 * _5352;
        _5357 = (asin(min(max(dot(float3(_1595, _1596, _1597), float3(_1709, _1710, _1711)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1595, _1596, _1597), float3(_4350, _4351, _4352)), -1.0f), 1.0f))) * 0.5f;
        _5358 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5349, _5350, _5351));
        _5368 = _5358 * _5358;
        _5391 = (_5307 + _5306) + _5308;
        _5395 = dot(float3(_5344, _5345, _5346), float3((_5306 / _5391), (_5307 / _5391), (_5308 / _5391)));
        _5399 = sqrt((_5395 * _5395) + (_5353 * 2.0f));
        _5417 = (_5395 * 3.0f) + (_5352 * 2.0f);
        _5424 = (((_5315 + _5306) * ((_5309 * 0.7f) + 1.0f)) * _5399) / ((_5417 * _5315) + _5306);
        _5425 = (((_5316 + _5307) * ((_5310 * 0.7f) + 1.0f)) * _5399) / ((_5417 * _5316) + _5307);
        _5426 = (((_5317 + _5308) * ((_5311 * 0.7f) + 1.0f)) * _5399) / ((_5417 * _5317) + _5308);
        _5430 = _5357 - (((_5368 * (((_5309 * 4.0f) * _5312) + (_5330 * 2.0f))) * (1.0f - ((_5312 * 2.0f) / _5330))) / _5333);
        _5437 = _5357 - (((_5368 * (((_5310 * 4.0f) * _5313) + (_5331 * 2.0f))) * (1.0f - ((_5313 * 2.0f) / _5331))) / _5334);
        _5444 = _5357 - (((_5368 * (((_5311 * 4.0f) * _5314) + (_5332 * 2.0f))) * (1.0f - ((_5314 * 2.0f) / _5332))) / _5335);
        _5452 = (1.0f - _1593) * 2.1f;
        _5473 = (_1593 * 0.31830987f) * saturate(_4365);
        _5520 = _5271;
        _5521 = _5272;
        _5522 = _5273;
        _5523 = (((_5264 * _4354) * _5271) * ((((((_5315 * _5309) / _5333) + ((_5306 * _5309) / _5318)) * _5452) * exp2((((_5430 * _5430) * -0.5f) / ((_5424 * _5424) + _5353)) * 1.442695f)) + _5165));
        _5524 = (((_5264 * _4355) * _5272) * ((((((_5316 * _5310) / _5334) + ((_5307 * _5310) / _5319)) * _5452) * exp2((((_5437 * _5437) * -0.5f) / ((_5425 * _5425) + _5353)) * 1.442695f)) + _5166));
        _5525 = (((_5264 * _4356) * _5273) * ((((((_5317 * _5311) / _5335) + ((_5308 * _5311) / _5320)) * _5452) * exp2((((_5444 * _5444) * -0.5f) / ((_5426 * _5426) + _5353)) * 1.442695f)) + _5167));
        _5526 = (_5473 * _5271);
        _5527 = (_5473 * _5272);
        _5528 = (_5473 * _5273);
        _5553 = ((_5168 * _4354) * _5520);
        _5554 = ((_5169 * _4355) * _5521);
        _5555 = ((_5170 * _4356) * _5522);
        _5556 = (_5526 * _4354);
        _5557 = (_5527 * _4355);
        _5558 = (_5528 * _4356);
        _5559 = _5523;
        _5560 = _5524;
        _5561 = _5525;
        _5562 = _5520;
        _5563 = _5521;
        _5564 = _5522;
        if (_4315) {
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
          _5577 = _5564;
          if ((_124 < 1000.0f) && (_3789 == 0.0h)) {
            if (!(abs(_3282) > 0.99f)) {
              _5585 = -0.0f - _3283;
              _5587 = rsqrt(dot(float3(_5585, 0.0f, _3281), float3(_5585, 0.0f, _3281)));  // [sem: invLength]
              _5591 = (_5587 * _5585);
              _5592 = (_5587 * _3281);
            } else {
              _5591 = 1.0f;
              _5592 = 0.0f;
            }
            _5594 = -0.0f - (_3282 * _5592);
            _5597 = (_5592 * _3281) - (_5591 * _3283);
            _5598 = _5591 * _3282;
            _5600 = rsqrt(dot(float3(_5594, _5597, _5598), float3(_5594, _5597, _5598)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5608 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5591, 0.0f, _5592), float3(_3944, _3945, _3947)), dot(float3((_5600 * _5594), (_5597 * _5600), (_5600 * _5598)), float3(_3944, _3945, _3947))), 0.0f);
            _5612 = _5608.x + -0.5f;
            _5613 = _5608.y + -0.5f;
            _5614 = _5608.z + -0.5f;
            _5616 = rsqrt(dot(float3(_5612, _5613, _5614), float3(_5612, _5613, _5614)));  // [sem: invLength]
            _5620 = (_5612 * _5616) + _4244;
            _5621 = (_5613 * _5616) + _4245;
            _5622 = (_5614 * _5616) + _4246;
            _5624 = rsqrt(dot(float3(_5620, _5621, _5622), float3(_5620, _5621, _5622)));  // [sem: invLength]
            _5625 = _5620 * _5624;
            _5626 = _5621 * _5624;
            _5627 = _5622 * _5624;
            _5639 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5640 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
            _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
            _5644 = saturate(_5640 * _5640);  // [sem: expr_sat]
            _5658 = dot(float3((-0.0f - _5625), (-0.0f - _5626), (-0.0f - _5627)), float3(_4350, _4351, _4352));
            _5660 = saturate(dot(float3(_5625, _5626, _5627), float3(_1709, _1710, _1711)));  // [sem: expr_sat]
            _5662 = saturate(1.0f - _5163);  // [sem: expr_sat]
            _5663 = _5662 * _5662;
            _5665 = (_5663 * _5663) * _5662;
            _5681 = 1.0f - ((_5164 * _5164) * 0.9999f);
            _5688 = (max((((3.1830987e-05f / (_5681 * _5681)) * (0.5f / ((((_5660 * 0.9999f) + 0.0001f) * _5658) + (_5660 * ((_5658 * 0.9999f) + 0.0001f))))) * (lerp(_5665, 1.0f, 0.08f))), 0.0f) * saturate(_5658)) + (exp2(log2(saturate(dot(float3(_1709, _1710, _1711), float3(_5625, _5626, _5627)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5693 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5644 * _5644) * (3.0f - (_5644 * 2.0f)))) * (1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))));
            _5707 = _5569;
            _5708 = _5570;
            _5709 = _5571;
            _5710 = _5572;
            _5711 = _5573;
            _5712 = _5574;
            _5713 = ((((_5693 * _4354) * _5575) * _5688) + _5566);
            _5714 = ((((_5693 * _4355) * _5576) * _5688) + _5567);
            _5715 = ((((_5693 * _4356) * _5577) * _5688) + _5568);
          } else {
            _5707 = _5569;
            _5708 = _5570;
            _5709 = _5571;
            _5710 = _5572;
            _5711 = _5573;
            _5712 = _5574;
            _5713 = _5566;
            _5714 = _5567;
            _5715 = _5568;
          }
        } else {
          _5707 = _5556;
          _5708 = _5557;
          _5709 = _5558;
          _5710 = _5559;
          _5711 = _5560;
          _5712 = _5561;
          _5713 = _5553;
          _5714 = _5554;
          _5715 = _5555;
        }
      } else {
        if (_4332) {
          if (_4209 == 97) {
            _5566 = ((_5168 * _4354) * _3802);
            _5567 = ((_5169 * _4355) * _3803);
            _5568 = ((_5170 * _4356) * _3804);
            _5569 = (_5199 * _4354);
            _5570 = (_5200 * _4355);
            _5571 = (_5201 * _4356);
            _5572 = _5165;
            _5573 = _5166;
            _5574 = _5167;
            _5575 = _3802;
            _5576 = _3803;
            _5577 = _3804;
            if ((_124 < 1000.0f) && (_3789 == 0.0h)) {
              if (!(abs(_3282) > 0.99f)) {
                _5585 = -0.0f - _3283;
                _5587 = rsqrt(dot(float3(_5585, 0.0f, _3281), float3(_5585, 0.0f, _3281)));  // [sem: invLength]
                _5591 = (_5587 * _5585);
                _5592 = (_5587 * _3281);
              } else {
                _5591 = 1.0f;
                _5592 = 0.0f;
              }
              _5594 = -0.0f - (_3282 * _5592);
              _5597 = (_5592 * _3281) - (_5591 * _3283);
              _5598 = _5591 * _3282;
              _5600 = rsqrt(dot(float3(_5594, _5597, _5598), float3(_5594, _5597, _5598)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5608 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5591, 0.0f, _5592), float3(_3944, _3945, _3947)), dot(float3((_5600 * _5594), (_5597 * _5600), (_5600 * _5598)), float3(_3944, _3945, _3947))), 0.0f);
              _5612 = _5608.x + -0.5f;
              _5613 = _5608.y + -0.5f;
              _5614 = _5608.z + -0.5f;
              _5616 = rsqrt(dot(float3(_5612, _5613, _5614), float3(_5612, _5613, _5614)));  // [sem: invLength]
              _5620 = (_5612 * _5616) + _4244;
              _5621 = (_5613 * _5616) + _4245;
              _5622 = (_5614 * _5616) + _4246;
              _5624 = rsqrt(dot(float3(_5620, _5621, _5622), float3(_5620, _5621, _5622)));  // [sem: invLength]
              _5625 = _5620 * _5624;
              _5626 = _5621 * _5624;
              _5627 = _5622 * _5624;
              _5639 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5640 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
              _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
              _5644 = saturate(_5640 * _5640);  // [sem: expr_sat]
              _5658 = dot(float3((-0.0f - _5625), (-0.0f - _5626), (-0.0f - _5627)), float3(_4350, _4351, _4352));
              _5660 = saturate(dot(float3(_5625, _5626, _5627), float3(_1709, _1710, _1711)));  // [sem: expr_sat]
              _5662 = saturate(1.0f - _5163);  // [sem: expr_sat]
              _5663 = _5662 * _5662;
              _5665 = (_5663 * _5663) * _5662;
              _5681 = 1.0f - ((_5164 * _5164) * 0.9999f);
              _5688 = (max((((3.1830987e-05f / (_5681 * _5681)) * (0.5f / ((((_5660 * 0.9999f) + 0.0001f) * _5658) + (_5660 * ((_5658 * 0.9999f) + 0.0001f))))) * (lerp(_5665, 1.0f, 0.08f))), 0.0f) * saturate(_5658)) + (exp2(log2(saturate(dot(float3(_1709, _1710, _1711), float3(_5625, _5626, _5627)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5693 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5644 * _5644) * (3.0f - (_5644 * 2.0f)))) * (1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))));
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = _5574;
              _5713 = ((((_5693 * _4354) * _5575) * _5688) + _5566);
              _5714 = ((((_5693 * _4355) * _5576) * _5688) + _5567);
              _5715 = ((((_5693 * _4356) * _5577) * _5688) + _5568);
            } else {
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = _5574;
              _5713 = _5566;
              _5714 = _5567;
              _5715 = _5568;
            }
          } else {
            if ((uint)((int)(_4209) + (int)(-105)) < (uint)2) {
              _5520 = _3802;
              _5521 = _3803;
              _5522 = _3804;
              _5523 = _5165;
              _5524 = _5166;
              _5525 = _5167;
              _5526 = _5199;
              _5527 = _5200;
              _5528 = _5201;
              _5553 = ((_5168 * _4354) * _5520);
              _5554 = ((_5169 * _4355) * _5521);
              _5555 = ((_5170 * _4356) * _5522);
              _5556 = (_5526 * _4354);
              _5557 = (_5527 * _4355);
              _5558 = (_5528 * _4356);
              _5559 = _5523;
              _5560 = _5524;
              _5561 = _5525;
              _5562 = _5520;
              _5563 = _5521;
              _5564 = _5522;
              if (_4315) {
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
                _5577 = _5564;
                if ((_124 < 1000.0f) && (_3789 == 0.0h)) {
                  if (!(abs(_3282) > 0.99f)) {
                    _5585 = -0.0f - _3283;
                    _5587 = rsqrt(dot(float3(_5585, 0.0f, _3281), float3(_5585, 0.0f, _3281)));  // [sem: invLength]
                    _5591 = (_5587 * _5585);
                    _5592 = (_5587 * _3281);
                  } else {
                    _5591 = 1.0f;
                    _5592 = 0.0f;
                  }
                  _5594 = -0.0f - (_3282 * _5592);
                  _5597 = (_5592 * _3281) - (_5591 * _3283);
                  _5598 = _5591 * _3282;
                  _5600 = rsqrt(dot(float3(_5594, _5597, _5598), float3(_5594, _5597, _5598)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5608 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5591, 0.0f, _5592), float3(_3944, _3945, _3947)), dot(float3((_5600 * _5594), (_5597 * _5600), (_5600 * _5598)), float3(_3944, _3945, _3947))), 0.0f);
                  _5612 = _5608.x + -0.5f;
                  _5613 = _5608.y + -0.5f;
                  _5614 = _5608.z + -0.5f;
                  _5616 = rsqrt(dot(float3(_5612, _5613, _5614), float3(_5612, _5613, _5614)));  // [sem: invLength]
                  _5620 = (_5612 * _5616) + _4244;
                  _5621 = (_5613 * _5616) + _4245;
                  _5622 = (_5614 * _5616) + _4246;
                  _5624 = rsqrt(dot(float3(_5620, _5621, _5622), float3(_5620, _5621, _5622)));  // [sem: invLength]
                  _5625 = _5620 * _5624;
                  _5626 = _5621 * _5624;
                  _5627 = _5622 * _5624;
                  _5639 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5640 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
                  _5644 = saturate(_5640 * _5640);  // [sem: expr_sat]
                  _5658 = dot(float3((-0.0f - _5625), (-0.0f - _5626), (-0.0f - _5627)), float3(_4350, _4351, _4352));
                  _5660 = saturate(dot(float3(_5625, _5626, _5627), float3(_1709, _1710, _1711)));  // [sem: expr_sat]
                  _5662 = saturate(1.0f - _5163);  // [sem: expr_sat]
                  _5663 = _5662 * _5662;
                  _5665 = (_5663 * _5663) * _5662;
                  _5681 = 1.0f - ((_5164 * _5164) * 0.9999f);
                  _5688 = (max((((3.1830987e-05f / (_5681 * _5681)) * (0.5f / ((((_5660 * 0.9999f) + 0.0001f) * _5658) + (_5660 * ((_5658 * 0.9999f) + 0.0001f))))) * (lerp(_5665, 1.0f, 0.08f))), 0.0f) * saturate(_5658)) + (exp2(log2(saturate(dot(float3(_1709, _1710, _1711), float3(_5625, _5626, _5627)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5693 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5644 * _5644) * (3.0f - (_5644 * 2.0f)))) * (1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))));
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = _5574;
                  _5713 = ((((_5693 * _4354) * _5575) * _5688) + _5566);
                  _5714 = ((((_5693 * _4355) * _5576) * _5688) + _5567);
                  _5715 = ((((_5693 * _4356) * _5577) * _5688) + _5568);
                } else {
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = _5574;
                  _5713 = _5566;
                  _5714 = _5567;
                  _5715 = _5568;
                }
              } else {
                _5707 = _5556;
                _5708 = _5557;
                _5709 = _5558;
                _5710 = _5559;
                _5711 = _5560;
                _5712 = _5561;
                _5713 = _5553;
                _5714 = _5554;
                _5715 = _5555;
              }
            } else {
              if (!(_4338 >= 999.9f)) {
                _5504 = ((max(0.002f, _4338) * 0.4f) / ((_4208 * 100.0f) + 0.1f));
              } else {
                _5504 = 1000.0f;
              }
              _5505 = _5504 * _5504;
              _5515 = (((_4208 * 0.25f) * (0.022082746f / (_5203 * _5203))) * max(0.0f, (0.3f - _4365))) * ((exp2(_5505 * -0.48089835f) * 3.0f) + exp2(_5505 * -1.442695f));
              _5539 = (_5515 + _5199);
              _5540 = (_5515 + _5200);
              _5541 = (_5515 + _5201);
              _5542 = _5539 * _4354;
              _5543 = _5540 * _4355;
              _5544 = _5541 * _4356;
              _5546 = (_5168 * _4354) * _3802;
              _5548 = (_5169 * _4355) * _3803;
              _5550 = (_5170 * _4356) * _3804;
              bool __branch_chain_5538;
              if (_4209 == 97) {
                _5566 = _5546;
                _5567 = _5548;
                _5568 = _5550;
                _5569 = _5542;
                _5570 = _5543;
                _5571 = _5544;
                _5572 = _5165;
                _5573 = _5166;
                _5574 = _5167;
                _5575 = _3802;
                _5576 = _3803;
                _5577 = _3804;
                __branch_chain_5538 = true;
              } else {
                _5553 = _5546;
                _5554 = _5548;
                _5555 = _5550;
                _5556 = _5542;
                _5557 = _5543;
                _5558 = _5544;
                _5559 = _5165;
                _5560 = _5166;
                _5561 = _5167;
                _5562 = _3802;
                _5563 = _3803;
                _5564 = _3804;
                if (_4315) {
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
                  _5577 = _5564;
                  __branch_chain_5538 = true;
                } else {
                  _5707 = _5556;
                  _5708 = _5557;
                  _5709 = _5558;
                  _5710 = _5559;
                  _5711 = _5560;
                  _5712 = _5561;
                  _5713 = _5553;
                  _5714 = _5554;
                  _5715 = _5555;
                  __branch_chain_5538 = false;
                }
              }
              if (__branch_chain_5538) {
                if ((_124 < 1000.0f) && (_3789 == 0.0h)) {
                  if (!(abs(_3282) > 0.99f)) {
                    _5585 = -0.0f - _3283;
                    _5587 = rsqrt(dot(float3(_5585, 0.0f, _3281), float3(_5585, 0.0f, _3281)));  // [sem: invLength]
                    _5591 = (_5587 * _5585);
                    _5592 = (_5587 * _3281);
                  } else {
                    _5591 = 1.0f;
                    _5592 = 0.0f;
                  }
                  _5594 = -0.0f - (_3282 * _5592);
                  _5597 = (_5592 * _3281) - (_5591 * _3283);
                  _5598 = _5591 * _3282;
                  _5600 = rsqrt(dot(float3(_5594, _5597, _5598), float3(_5594, _5597, _5598)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5608 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5591, 0.0f, _5592), float3(_3944, _3945, _3947)), dot(float3((_5600 * _5594), (_5597 * _5600), (_5600 * _5598)), float3(_3944, _3945, _3947))), 0.0f);
                  _5612 = _5608.x + -0.5f;
                  _5613 = _5608.y + -0.5f;
                  _5614 = _5608.z + -0.5f;
                  _5616 = rsqrt(dot(float3(_5612, _5613, _5614), float3(_5612, _5613, _5614)));  // [sem: invLength]
                  _5620 = (_5612 * _5616) + _4244;
                  _5621 = (_5613 * _5616) + _4245;
                  _5622 = (_5614 * _5616) + _4246;
                  _5624 = rsqrt(dot(float3(_5620, _5621, _5622), float3(_5620, _5621, _5622)));  // [sem: invLength]
                  _5625 = _5620 * _5624;
                  _5626 = _5621 * _5624;
                  _5627 = _5622 * _5624;
                  _5639 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5640 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
                  _5644 = saturate(_5640 * _5640);  // [sem: expr_sat]
                  _5658 = dot(float3((-0.0f - _5625), (-0.0f - _5626), (-0.0f - _5627)), float3(_4350, _4351, _4352));
                  _5660 = saturate(dot(float3(_5625, _5626, _5627), float3(_1709, _1710, _1711)));  // [sem: expr_sat]
                  _5662 = saturate(1.0f - _5163);  // [sem: expr_sat]
                  _5663 = _5662 * _5662;
                  _5665 = (_5663 * _5663) * _5662;
                  _5681 = 1.0f - ((_5164 * _5164) * 0.9999f);
                  _5688 = (max((((3.1830987e-05f / (_5681 * _5681)) * (0.5f / ((((_5660 * 0.9999f) + 0.0001f) * _5658) + (_5660 * ((_5658 * 0.9999f) + 0.0001f))))) * (lerp(_5665, 1.0f, 0.08f))), 0.0f) * saturate(_5658)) + (exp2(log2(saturate(dot(float3(_1709, _1710, _1711), float3(_5625, _5626, _5627)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5693 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5644 * _5644) * (3.0f - (_5644 * 2.0f)))) * (1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))));
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = _5574;
                  _5713 = ((((_5693 * _4354) * _5575) * _5688) + _5566);
                  _5714 = ((((_5693 * _4355) * _5576) * _5688) + _5567);
                  _5715 = ((((_5693 * _4356) * _5577) * _5688) + _5568);
                } else {
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5571;
                  _5710 = _5572;
                  _5711 = _5573;
                  _5712 = _5574;
                  _5713 = _5566;
                  _5714 = _5567;
                  _5715 = _5568;
                }
              }
            }
          }
        } else {
          _5539 = _5199;
          _5540 = _5200;
          _5541 = _5201;
          _5542 = _5539 * _4354;
          _5543 = _5540 * _4355;
          _5544 = _5541 * _4356;
          _5546 = (_5168 * _4354) * _3802;
          _5548 = (_5169 * _4355) * _3803;
          _5550 = (_5170 * _4356) * _3804;
          bool __branch_chain_5538;
          if (_4209 == 97) {
            _5566 = _5546;
            _5567 = _5548;
            _5568 = _5550;
            _5569 = _5542;
            _5570 = _5543;
            _5571 = _5544;
            _5572 = _5165;
            _5573 = _5166;
            _5574 = _5167;
            _5575 = _3802;
            _5576 = _3803;
            _5577 = _3804;
            __branch_chain_5538 = true;
          } else {
            _5553 = _5546;
            _5554 = _5548;
            _5555 = _5550;
            _5556 = _5542;
            _5557 = _5543;
            _5558 = _5544;
            _5559 = _5165;
            _5560 = _5166;
            _5561 = _5167;
            _5562 = _3802;
            _5563 = _3803;
            _5564 = _3804;
            if (_4315) {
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
              _5577 = _5564;
              __branch_chain_5538 = true;
            } else {
              _5707 = _5556;
              _5708 = _5557;
              _5709 = _5558;
              _5710 = _5559;
              _5711 = _5560;
              _5712 = _5561;
              _5713 = _5553;
              _5714 = _5554;
              _5715 = _5555;
              __branch_chain_5538 = false;
            }
          }
          if (__branch_chain_5538) {
            if ((_124 < 1000.0f) && (_3789 == 0.0h)) {
              if (!(abs(_3282) > 0.99f)) {
                _5585 = -0.0f - _3283;
                _5587 = rsqrt(dot(float3(_5585, 0.0f, _3281), float3(_5585, 0.0f, _3281)));  // [sem: invLength]
                _5591 = (_5587 * _5585);
                _5592 = (_5587 * _3281);
              } else {
                _5591 = 1.0f;
                _5592 = 0.0f;
              }
              _5594 = -0.0f - (_3282 * _5592);
              _5597 = (_5592 * _3281) - (_5591 * _3283);
              _5598 = _5591 * _3282;
              _5600 = rsqrt(dot(float3(_5594, _5597, _5598), float3(_5594, _5597, _5598)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5608 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5591, 0.0f, _5592), float3(_3944, _3945, _3947)), dot(float3((_5600 * _5594), (_5597 * _5600), (_5600 * _5598)), float3(_3944, _3945, _3947))), 0.0f);
              _5612 = _5608.x + -0.5f;
              _5613 = _5608.y + -0.5f;
              _5614 = _5608.z + -0.5f;
              _5616 = rsqrt(dot(float3(_5612, _5613, _5614), float3(_5612, _5613, _5614)));  // [sem: invLength]
              _5620 = (_5612 * _5616) + _4244;
              _5621 = (_5613 * _5616) + _4245;
              _5622 = (_5614 * _5616) + _4246;
              _5624 = rsqrt(dot(float3(_5620, _5621, _5622), float3(_5620, _5621, _5622)));  // [sem: invLength]
              _5625 = _5620 * _5624;
              _5626 = _5621 * _5624;
              _5627 = _5622 * _5624;
              _5639 = abs(((_105 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5640 = abs(1.0f - ((_106 * 2.0f) * _bufferSizeAndInvSize.w));
              _5643 = saturate(_5639 * _5639);  // [sem: expr_sat]
              _5644 = saturate(_5640 * _5640);  // [sem: expr_sat]
              _5658 = dot(float3((-0.0f - _5625), (-0.0f - _5626), (-0.0f - _5627)), float3(_4350, _4351, _4352));
              _5660 = saturate(dot(float3(_5625, _5626, _5627), float3(_1709, _1710, _1711)));  // [sem: expr_sat]
              _5662 = saturate(1.0f - _5163);  // [sem: expr_sat]
              _5663 = _5662 * _5662;
              _5665 = (_5663 * _5663) * _5662;
              _5681 = 1.0f - ((_5164 * _5164) * 0.9999f);
              _5688 = (max((((3.1830987e-05f / (_5681 * _5681)) * (0.5f / ((((_5660 * 0.9999f) + 0.0001f) * _5658) + (_5660 * ((_5658 * 0.9999f) + 0.0001f))))) * (lerp(_5665, 1.0f, 0.08f))), 0.0f) * saturate(_5658)) + (exp2(log2(saturate(dot(float3(_1709, _1710, _1711), float3(_5625, _5626, _5627)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5693 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5644 * _5644) * (3.0f - (_5644 * 2.0f)))) * (1.0f - ((_5643 * _5643) * (3.0f - (_5643 * 2.0f)))));
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = _5574;
              _5713 = ((((_5693 * _4354) * _5575) * _5688) + _5566);
              _5714 = ((((_5693 * _4355) * _5576) * _5688) + _5567);
              _5715 = ((((_5693 * _4356) * _5577) * _5688) + _5568);
            } else {
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5571;
              _5710 = _5572;
              _5711 = _5573;
              _5712 = _5574;
              _5713 = _5566;
              _5714 = _5567;
              _5715 = _5568;
            }
          }
        }
      }
    }
    _5722 = _5707 + _3790;
    _5723 = _5708 + _3791;
    _5724 = _5709 + _3792;
    _5727 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5727)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5727)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5722)), (half)(half(_5723)), (half)(half(_5724)), 1.0f);
    }
    _5742 = ((uint)(_4209 & 24) > (uint)23);
    if (_4283) {
      _5759 = saturate(exp2((_4278 * _4278) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5759 = select((_cavityParams.z > 0.0f), select(_189, 0.0f, _1703), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _5781 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _5781 = 0.0f;  // [sem: expr_sat]
    }
    _5794 = exp2(((-0.0f - ((_underwaterLightExtinction * _5781) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5807 = select(_4280, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5759) * select((_188 && _5742), (1.0f - _1703), 1.0f)));
    _5811 = min(60000.0f, ((((_3500 * _3239) * _3505) - min(0.0f, (-0.0f - (_5713 * _5794)))) * _5807));
    _5812 = min(60000.0f, ((((_3501 * _3240) * _3505) - min(0.0f, (-0.0f - (_5714 * _5794)))) * _5807));
    _5813 = min(60000.0f, ((((_3502 * _3241) * _3505) - min(0.0f, (-0.0f - (_5715 * _5794)))) * _5807));
    _5816 = 1.0f - _renderParams.x;
    _5830 = select(((_4279 == 54) || ((_4209 & -5) == 33)), 0.0f, _3789);
    _5831 = float(half((_renderParams.x * _4154) + _5816));
    _5832 = float(half((_renderParams.x * _4155) + _5816));
    _5833 = float(half((_renderParams.x * _4156) + _5816));
    if (_4252) {
      _5840 = saturate(((_5831 + _5832) + _5833) * 1.2f);  // [sem: expr_sat]
    } else {
      _5840 = 1.0f;  // [sem: expr_sat]
    }
    _5841 = float(_5830);
    _5847 = (0.7f / min(max(max(max(_5831, _5832), _5833), 0.01f), 0.7f)) * _5840;
    _5854 = ((_5847 * _5831) + -0.04f) * _5841;
    _5855 = ((_5847 * _5832) + -0.04f) * _5841;
    _5856 = ((_5847 * _5833) + -0.04f) * _5841;
    _5857 = _5854 + 0.04f;
    _5858 = _5855 + 0.04f;
    _5859 = _5856 + 0.04f;
    if (_4309 || (_4375 || (_4374 || ((_4209 == 33) || (_4209 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5871 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1717), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _5875 = _5871.x;
      _5876 = _5871.y;
    } else {
      _5875 = _3498;
      _5876 = _3499;
    }
    _5880 = (_5875 * _5857) + _5876;
    _5881 = (_5875 * _5858) + _5876;
    _5882 = (_5875 * _5859) + _5876;
    _5884 = (1.0f - _5875) - _5876;
    _5891 = ((0.96f - _5854) * 0.04761905f) + _5857;
    _5892 = ((0.96f - _5855) * 0.04761905f) + _5858;
    _5893 = ((0.96f - _5856) * 0.04761905f) + _5859;
    _5910 = saturate(1.0f - _3784);  // [sem: expr_sat]
    _5911 = (((_5880 * _5891) / (1.0f - (_5884 * _5891))) * _5884) * _5910;
    _5912 = (((_5881 * _5892) / (1.0f - (_5884 * _5892))) * _5884) * _5910;
    _5913 = (((_5882 * _5893) / (1.0f - (_5884 * _5893))) * _5884) * _5910;
    _5924 = float(1.0h - _5830);
    _5934 = half(((_5831 * _5924) * saturate((1.0f - _5880) - _5911)) + _5911);
    _5935 = half(((_5832 * _5924) * saturate((1.0f - _5881) - _5912)) + _5912);
    _5936 = half(((_5833 * _5924) * saturate((1.0f - _5882) - _5913)) + _5913);
    if (_4209 == 65) {
      _5946 = max(1e-06f, _exposure2.x);
      _5954 = (exp2(log2(saturate(dot(float3(_4192, _4193, _4194), float3(_1709, _1710, _1711)))) * 16.0f) * 50.265484f) / (((_5946 * _5946) * 1e+06f) + 1.0f);
      _5971 = (((((float(_5934) * _5722) * _5954) - _5722) * _1667) + _5722);
      _5972 = (((((float(_5935) * _5723) * _5954) - _5723) * _1667) + _5723);
      _5973 = (((((float(_5936) * _5724) * _5954) - _5724) * _1667) + _5724);
    } else {
      _5971 = _5722;
      _5972 = _5723;
      _5973 = _5724;
    }
    if (_4280 && (_renderParams2.x == 0.0f)) {
      _5989 = true;
      _5990 = (half)(exp2((half)((half)(log2(_5934)) * 0.5h)));
      _5991 = (half)(exp2((half)((half)(log2(_5935)) * 0.5h)));
      _5992 = (half)(exp2((half)((half)(log2(_5936)) * 0.5h)));
    } else {
      _5989 = false;
      _5990 = _5934;
      _5991 = _5935;
      _5992 = _5936;
    }
    _5993 = float(_5990);
    _5994 = float(_5991);
    _5995 = float(_5992);
    _5999 = (min(65535.0f, _5710) + _3793) + (_5993 * _5971);
    _6000 = (min(65535.0f, _5711) + _3794) + (_5994 * _5972);
    _6001 = (min(65535.0f, _5712) + _3795) + (_5995 * _5973);
    _6030 = exp2((saturate(_1103) * 20.0f) + -8.0f) + -0.00390625f;
    _6031 = _6030 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6032 = _6030 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6033 = _6030 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6046 = ((_6031 * 0.61312f) + (_6032 * 0.33951f)) + (_6033 * 0.04737f);
    _6047 = ((_6031 * 0.0702f) + (_6032 * 0.91636f)) + (_6033 * 0.01345f);
    _6048 = ((_6031 * 0.02062f) + (_6032 * 0.10958f)) + (_6033 * 0.8698f);
    if (_1034) {
      _6054 = (_6046 + _5999);
      _6055 = (_6047 + _6000);
      _6056 = (_6048 + _6001);
    } else {
      _6054 = _5999;
      _6055 = _6000;
      _6056 = _6001;
    }
    _6066 = (_6054 * select(_5989, _5993, 1.0f)) + (_5811 * _5841);
    _6067 = (_6055 * select(_5989, _5994, 1.0f)) + (_5812 * _5841);
    _6068 = (_6056 * select(_5989, _5995, 1.0f)) + (_5813 * _5841);
    if (!_145) {
      _6070 = QuadReadLaneAt(_6066, 0);
      _6071 = QuadReadLaneAt(_6067, 0);
      _6072 = QuadReadLaneAt(_6068, 0);
      _6073 = QuadReadLaneAt(_6066, 1);
      _6074 = QuadReadLaneAt(_6067, 1);
      _6075 = QuadReadLaneAt(_6068, 1);
      _6079 = QuadReadLaneAt(_6066, 2);
      _6080 = QuadReadLaneAt(_6067, 2);
      _6081 = QuadReadLaneAt(_6068, 2);
      _6085 = QuadReadLaneAt(_6066, 3);
      _6086 = QuadReadLaneAt(_6067, 3);
      _6087 = QuadReadLaneAt(_6068, 3);
      _6095 = ((((_6073 + _6070) + _6079) + _6085) * 0.25f);
      _6096 = ((((_6074 + _6071) + _6080) + _6086) * 0.25f);
      _6097 = ((((_6075 + _6072) + _6081) + _6087) * 0.25f);
    } else {
      _6095 = _6066;
      _6096 = _6067;
      _6097 = _6068;
    }
    _6100 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6100) {
      _6102 = dot(float3(_6095, _6096, _6097), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6095), min(60000.0f, _6096), min(60000.0f, _6097), min(60000.0f, select((_2303 != 0), (-0.0f - _6102), _6102)));
    }
    if (!_145) {
      _6115 = QuadReadLaneAt(_5811, 0);
      _6116 = QuadReadLaneAt(_5812, 0);
      _6117 = QuadReadLaneAt(_5813, 0);
      _6118 = QuadReadLaneAt(_5811, 1);
      _6119 = QuadReadLaneAt(_5812, 1);
      _6120 = QuadReadLaneAt(_5813, 1);
      _6124 = QuadReadLaneAt(_5811, 2);
      _6125 = QuadReadLaneAt(_5812, 2);
      _6126 = QuadReadLaneAt(_5813, 2);
      _6130 = QuadReadLaneAt(_5811, 3);
      _6131 = QuadReadLaneAt(_5812, 3);
      _6132 = QuadReadLaneAt(_5813, 3);
      _6140 = ((((_6118 + _6115) + _6124) + _6130) * 0.25f);
      _6141 = ((((_6119 + _6116) + _6125) + _6131) * 0.25f);
      _6142 = ((((_6120 + _6117) + _6126) + _6132) * 0.25f);
    } else {
      _6140 = _5811;
      _6141 = _5812;
      _6142 = _5813;
    }
    _6165 = (min(_exposure0.y, 20.0f) * 0.04f) * select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
    _6166 = _6165 * 0.25f;
    _6173 = max(min(60000.0f, (_6166 * (pow(_6140, 1.25f)))), 1e-05f);
    _6174 = max(min(60000.0f, (_6166 * (pow(_6141, 1.25f)))), 1e-05f);
    _6175 = max(min(60000.0f, (_6166 * (pow(_6142, 1.25f)))), 1e-05f);
    _6181 = (max(max(_6173, _6174), _6175) + min(min(_6173, _6174), _6175)) * 0.5f;
    _6185 = min(_6181, 100.0f);
    _6189 = (float)((int)(_102));
    _6190 = (float)((int)(_104));
    _6199 = (float)((uint)((uint)(_glareSourceSpecularSize.x)));
    _6200 = (float)((uint)((uint)(_glareSourceSpecularSize.y)));
    _6201 = _6199 * _bufferSizeAndInvSize.z;
    _6203 = _6200 * _bufferSizeAndInvSize.w;
    _6207 = (int)(floor(_6201 * (_6189 + 1.0f)));
    _6208 = (int)(floor(_6203 * (_6190 + 1.0f)));
    if (_6100) {
      [branch]
      if ((_6208 != ((int)(floor(_6203 * (_6190 + -1.0f))))) && (_6207 != ((int)(floor(_6201 * (_6189 + -1.0f)))))) {
        _6228 = ((((float)((int)(_6207))) + 0.5f) / _6199) + _1793;
        _6229 = ((((float)((int)(_6208))) + 0.5f) / _6200) - _1794;
        _6241 = select((((_6228 < 0.0f) || (_6228 > 1.0f)) || ((_6229 < 0.0f) || (_6229 > 1.0f))), 1.0f, saturate(max(_glareSourceSpecularHistoryWeight, max(_2507, saturate(1.0f - (saturate(_2337) * 2.0f))))));
        _6243 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_6207, _6208, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _6253 = max(min(60000.0f, (_6243.x * _6165)), 1e-05f);
        _6254 = max(min(60000.0f, (_6243.y * _6165)), 1e-05f);
        _6255 = max(min(60000.0f, (_6243.z * _6165)), 1e-05f);
        _6261 = (max(max(_6253, _6254), _6255) + min(min(_6253, _6254), _6255)) * 0.5f;
        _6265 = min(_6261, 100.0f);
        _6272 = min(60000.0f, ((_6265 * (_6253 / _6261)) + (_6185 * (_6173 / _6181))));
        _6273 = min(60000.0f, ((_6265 * (_6254 / _6261)) + (_6185 * (_6174 / _6181))));
        _6274 = min(60000.0f, ((_6265 * (_6255 / _6261)) + (_6185 * (_6175 / _6181))));
        [branch]
        if (_6241 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6279 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6228, _6229), 0.0f);
          _6286 = min(0.0f, (-0.0f - _6279.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6287 = min(0.0f, (-0.0f - _6279.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6288 = min(0.0f, (-0.0f - _6279.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6299 = (((_6286 + _6272) * _6241) - _6286);
          _6300 = (((_6287 + _6273) * _6241) - _6287);
          _6301 = (((_6288 + _6274) * _6241) - _6288);
        } else {
          _6299 = _6272;
          _6300 = _6273;
          _6301 = _6274;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6207, _6208)] = float3(_6299, _6300, _6301);
      }
    }
    if (_5742) {
      _6313 = ((_5830 == 0.0h) && (((_5990 < 0.010002136h) && (_5991 < 0.010002136h)) && (_5992 < 0.010002136h)));
    } else {
      _6313 = false;
    }
    if ((_5742 || ((_4209 == 96) || _4280)) || ((_124 <= 10.0f) && _4309)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5811)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5812)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5813)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3251)))))));
      _6343 = _6054;
      _6344 = _6055;
      _6345 = _6056;
    } else {
      _6343 = (_6054 + _5811);
      _6344 = (_6055 + _5812);
      _6345 = (_6056 + _5813);
    }
    if (_1034 && ((uint)((int)(_4209) + (int)(-52)) > (uint)15)) {
      _6350 = dot(float3(_6046, _6047, _6048), float3(0.212671f, 0.71516f, 0.072169f));
      _6354 = max((max(_6350, 1.0f) / max(_6350, 0.1f)), 0.0f);
      _6365 = ((_6343 - _6046) + (_6354 * _6046));
      _6366 = ((_6344 - _6047) + (_6354 * _6047));
      _6367 = ((_6345 - _6048) + (_6354 * _6048));
    } else {
      _6365 = _6343;
      _6366 = _6344;
      _6367 = _6345;
    }
    _6368 = min(60000.0f, _6365);
    _6369 = min(60000.0f, _6366);
    _6370 = min(60000.0f, _6367);
    if (!_129) {
      [branch]
      if (_6313) {
        _6375 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6376 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6377 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6382 = (_6375 + _6368);
        _6383 = (_6376 + _6369);
        _6384 = (_6377 + _6370);
      } else {
        _6382 = _6368;
        _6383 = _6369;
        _6384 = _6370;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6393 = dot(float3(_6382, _6383, _6384), float3(0.212671f, 0.71516f, 0.072169f));
        _6394 = min((max(0.01f, _exposure3.w) * 4096.0f), _6393);
        _6398 = max(1e-09f, _6393);
        _6403 = ((_6394 * _6382) / _6398);
        _6404 = ((_6394 * _6383) / _6398);
        _6405 = ((_6394 * _6384) / _6398);
      } else {
        _6403 = _6382;
        _6404 = _6383;
        _6405 = _6384;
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
        float _rndx_ao = lerp(1.0f, saturate(_1644), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6403 *= _rndx_ao;
        _6404 *= _rndx_ao;
        _6405 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6403, _6404, _6405, 1.0f);
    }
  }
}
