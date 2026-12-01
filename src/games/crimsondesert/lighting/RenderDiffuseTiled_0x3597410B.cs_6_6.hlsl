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
  bool _1655;
  bool _1658;
  bool _1659;
  float _1677;
  float _1688;
  float _1689;
  half _1699;
  half _1700;
  half _1701;
  half _1702;
  half _1703;
  float _1704;
  float _1705;
  float _1717;
  bool _1740;
  float _1749;
  float _1790;
  float _1791;
  float _1879;
  float _1957;
  float _2136;
  float _2137;
  float _2138;
  float _2139;
  int _2140;
  float _2303;
  int _2304;
  float _2361;
  float _2373;
  float _2406;
  float _2493;
  float _2494;
  float _2495;
  float _2496;
  float _2498;
  float _2499;
  float _2500;
  float _2501;
  float _2505;
  float _2506;
  float _2507;
  float _2508;
  float _2509;
  float _2535;
  float _2560;
  bool _2572;
  half _2615;
  int _2616;
  float _2617;
  float _2618;
  float _2619;
  float _2637;
  float _2741;
  float _2760;
  float _2764;
  float _2788;
  float _2894;
  bool _2895;
  float _2896;
  float _2913;
  float _2922;
  float _2939;
  float _3053;
  int _3054;
  int _3055;
  float _3056;
  float _3057;
  float _3058;
  float _3059;
  float _3224;
  float _3225;
  float _3226;
  float _3227;
  float _3300;
  float _3313;
  float _3314;
  float _3315;
  float _3369;
  float _3370;
  float _3434;
  float _3435;
  float _3436;
  float _3505;
  float _3506;
  float _3507;
  float _3522;
  float _3523;
  float _3524;
  float _3525;
  float _3526;
  bool _3588;
  bool _3589;
  float _3627;
  float _3628;
  float _3629;
  float _3630;
  float _3696;
  float _3699;
  float _3700;
  float _3701;
  float _3702;
  float _3737;
  float _3738;
  float _3739;
  float _3754;
  float _3755;
  float _3756;
  float _3757;
  float _3786;
  float _3787;
  float _3788;
  float _3789;
  float _3790;
  half _3797;
  half _3798;
  half _3799;
  half _3800;
  half _3801;
  float _3802;
  float _3808;
  half _3809;
  half _3810;
  half _3811;
  half _3812;
  half _3813;
  float _3814;
  float _3815;
  float _3816;
  float _3817;
  float _3818;
  float _3819;
  half _3860;
  half _3861;
  half _3862;
  float _3877;
  float _3878;
  float _3879;
  float _3903;
  float _3937;
  float _3961;
  float _4026;
  float _4124;
  float _4125;
  float _4126;
  bool _4186;
  bool _4206;
  bool _4208;
  bool _4209;
  float _4232;
  int _4233;
  float _4234;
  float _4235;
  float _4236;
  float _4237;
  float _4284;
  float _4285;
  float _4322;
  float _4329;
  float _4330;
  float _4331;
  bool _4355;
  bool _4358;
  bool _4359;
  float _4376;
  float _4377;
  float _4378;
  float _4419;
  float _4561;
  float _4727;
  float _4728;
  float _4729;
  float _4730;
  float _4731;
  float _4732;
  float _4733;
  float _4734;
  float _4735;
  float _4907;
  float _4908;
  float _4909;
  float _4910;
  float _4911;
  float _4912;
  float _4913;
  float _4914;
  float _4915;
  float _5005;
  float _5006;
  float _5007;
  float _5046;
  float _5047;
  float _5048;
  float _5051;
  float _5052;
  float _5053;
  float _5079;
  float _5080;
  float _5081;
  float _5082;
  float _5083;
  float _5084;
  float _5152;
  float _5153;
  float _5154;
  float _5155;
  float _5156;
  float _5157;
  float _5158;
  float _5159;
  float _5191;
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
  float _5213;
  float _5214;
  float _5215;
  float _5227;
  float _5228;
  float _5229;
  float _5532;
  float _5548;
  float _5549;
  float _5550;
  float _5551;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5567;
  float _5568;
  float _5569;
  float _5581;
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
  float _5619;
  float _5620;
  float _5735;
  float _5736;
  float _5737;
  float _5738;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  float _5743;
  float _5787;
  float _5809;
  half _5870;
  float _5871;
  float _5909;
  float _5910;
  float _6005;
  float _6006;
  float _6007;
  bool _6023;
  half _6024;
  half _6025;
  half _6026;
  float _6088;
  float _6089;
  float _6090;
  float _6129;
  float _6130;
  float _6131;
  float _6174;
  float _6175;
  float _6176;
  float _6299;
  float _6300;
  float _6301;
  bool _6313;
  float _6353;
  float _6354;
  float _6355;
  float _6375;
  float _6376;
  float _6377;
  float _6392;
  float _6393;
  float _6394;
  float _6413;
  float _6414;
  float _6415;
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
  bool _1652;
  bool _1664;
  bool _1665;
  float _1668;
  bool _1670;
  bool _1672;
  uint _1679;
  half _1690;
  bool _1694;
  int _1706;
  bool _1707;
  bool _1708;
  bool _1709;
  float _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1718;
  int _1719;
  bool _1720;
  float _1751;
  float _1752;
  float _1753;
  float _1755;
  float _1756;
  float _1757;
  float _1759;
  float _1760;
  float _1761;
  float _1763;
  float _1764;
  float _1765;
  float _1777;
  float2 _1784;
  float _1793;
  float _1794;
  float _1795;
  float _1796;
  float _1797;
  float _1805;
  float _1807;
  float _1808;
  float _1811;
  float _1812;
  int _1815;
  int _1816;
  float _1817;
  float _1818;
  float _1821;
  float _1822;
  float _1823;
  float _1824;
  int4 _1826;
  int _1849;
  float _1870;
  float _1871;
  float _1872;
  float _1874;
  float _1875;
  float _1876;
  float _1885;
  float _1886;
  float _1887;
  float _1888;
  float _1889;
  float _1890;
  float _1894;
  float _1911;
  float _1912;
  float _1915;
  bool _1930;
  float _1932;
  float _1934;
  bool _1938;
  float _1941;
  float _1942;
  float _1943;
  float _1963;
  float _1968;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _1977;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
  int _1995;
  int _1996;
  int _1997;
  int _1998;
  bool _2020;
  int _2022;
  bool _2024;
  int _2026;
  bool _2028;
  int _2030;
  bool _2032;
  bool _2045;
  bool _2047;
  bool _2056;
  bool _2078;
  int4 _2142;
  float _2161;
  float _2162;
  float _2163;
  float _2165;
  float _2170;
  float _2185;
  float _2186;
  float _2187;
  float _2189;
  float _2194;
  float _2209;
  float _2210;
  float _2211;
  float _2213;
  float _2218;
  float _2233;
  float _2234;
  float _2235;
  float _2237;
  float _2242;
  float _2245;
  float _2262;
  float _2263;
  float _2264;
  float _2265;
  float _2270;
  float _2272;
  float _2274;
  float _2276;
  float _2278;
  float _2279;
  float _2280;
  float _2281;
  int _2284;
  int _2285;
  int _2293;
  int _2295;
  float _2306;
  float _2308;
  float _2311;
  float _2314;
  uint _2315;
  half4 _2317;
  uint _2322;
  half4 _2323;
  half4 _2328;
  half4 _2333;
  float _2338;
  float _2347;
  float _2352;
  float _2363;
  float _2365;
  float _2368;
  bool _2369;
  bool _2374;
  float _2375;
  float4 _2378;
  float _2383;
  float _2386;
  float _2388;
  float _2389;
  float _2390;
  float _2391;
  float _2401;
  float _2447;
  float _2448;
  float _2449;
  float _2465;
  float _2466;
  float _2467;
  float _2472;
  float _2488;
  float _2516;
  float _2517;
  float _2518;
  float _2526;
  float _2527;
  float _2528;
  float _2536;
  float _2542;
  float _2552;
  float _2553;
  float _2554;
  float _2555;
  bool _2564;
  bool _2574;
  half _2577;
  uint _2600;
  int _2602;
  float4 _2609;
  float _2610;
  float _2611;
  float _2620;
  float _2621;
  float _2625;
  float _2628;
  float _2640;
  float _2641;
  float _2643;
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
  float _2663;
  float _2667;
  float _2669;
  float _2677;
  float _2678;
  float _2679;
  float _2680;
  float _2681;
  float _2682;
  float _2683;
  float _2690;
  int _2692;
  bool _2695;
  float _2697;
  float _2698;
  float _2699;
  float _2700;
  float _2701;
  float _2703;
  float _2706;
  float _2732;
  float _2743;
  float _2749;
  float _2766;
  float _2770;
  float _2774;
  float _2789;
  float _2790;
  float _2803;
  float _2804;
  float _2805;
  float _2806;
  float _2823;
  float _2824;
  float _2825;
  float _2826;
  float _2846;
  float _2862;
  float _2864;
  float _2880;
  float _2897;
  float _2898;
  bool _2900;
  float _2918;
  float _2932;
  float _2940;
  bool _2942;
  float _2949;
  float _2950;
  float _2953;
  float _2954;
  int _2957;
  int _2958;
  float _2959;
  float _2960;
  float _2961;
  float _2962;
  float _2963;
  float _2964;
  float _2965;
  float _2966;
  float _2967;
  float _2968;
  float _2971;
  float _2974;
  int4 _2990;
  int _2997;
  float _3026;
  float _3027;
  float _3028;
  float _3029;
  uint _3060;
  half4 _3062;
  float _3068;
  uint _3069;
  half4 _3070;
  float _3076;
  half4 _3077;
  float _3083;
  half4 _3084;
  float _3090;
  float _3159;
  float _3161;
  float _3163;
  float _3165;
  float _3166;
  float _3175;
  float _3182;
  float _3183;
  float _3185;
  float _3192;
  float _3230;
  float _3232;
  float _3235;
  float _3236;
  float _3237;
  float _3238;
  float _3251;
  float _3261;
  float _3262;
  float _3263;
  float _3275;
  float _3280;
  bool _3281;
  int _3283;
  float _3290;
  float _3302;
  bool _3303;
  float _3304;
  float _3305;
  float _3306;
  float _3307;
  float _3317;
  float _3318;
  float _3319;
  bool _3321;
  float _3322;
  float _3323;
  float _3324;
  float2 _3339;
  float2 _3345;
  float _3352;
  float _3353;
  float _3355;
  float _3363;
  float _3365;
  float _3372;
  float _3375;
  float _3376;
  float _3378;
  float _3383;
  float _3384;
  float _3385;
  float _3386;
  float _3387;
  float _3388;
  float4 _3393;
  float _3397;
  float _3398;
  float _3399;
  float _3401;
  float _3405;
  float _3406;
  float _3407;
  float _3409;
  float2 _3422;
  float _3429;
  float _3442;
  float2 _3447;
  float2 _3452;
  float _3456;
  float _3458;
  float _3475;
  float _3479;
  float _3480;
  float _3481;
  float _3488;
  float2 _3512;
  float _3529;
  float _3536;
  float _3537;
  float _3538;
  float _3559;
  float _3561;
  float _3562;
  float _3563;
  float4 _3569;
  int _3593;
  bool _3599;
  int _3602;
  int _3603;
  float _3609;
  float _3610;
  float4 _3621;
  float _3632;
  float _3634;
  float _3637;
  float _3640;
  float _3653;
  float _3654;
  float _3655;
  float _3660;
  int _3662;
  float _3665;
  float _3676;
  float _3694;
  float _3706;
  bool _3707;
  float _3710;
  float _3758;
  float _3759;
  float _3760;
  float _3765;
  float _3768;
  float _3775;
  float _3776;
  half4 _3821;
  float _3826;
  float _3827;
  float _3828;
  uint _3832;
  float _3848;
  float _3849;
  float _3850;
  float _3852;
  float _3864;
  bool _3865;
  float _3868;
  float _3871;
  float _3872;
  float _3874;
  float _3875;
  float _3882;
  float _3886;
  float _3888;
  float _3892;
  float _3894;
  float _3895;
  float _3898;
  float _3905;
  float _3910;
  float _3912;
  float _3920;
  float _3922;
  float _3926;
  float _3928;
  float _3929;
  float _3932;
  float _3939;
  float _3944;
  float _3946;
  float _3952;
  float _3953;
  float _3954;
  float _3955;
  float _3963;
  float _3965;
  float _3966;
  float _3967;
  float _3968;
  float _3969;
  float _3970;
  float _3971;
  float _3977;
  float _3982;
  float _3984;
  float _3988;
  float _3996;
  float _4003;
  float2 _4031;
  int _4035;
  float _4048;
  float _4049;
  float _4053;
  float _4055;
  float _4071;
  float _4072;
  float _4073;
  float _4089;
  float _4091;
  float _4097;
  float _4105;
  float _4109;
  float _4112;
  float _4118;
  float _4137;
  float _4138;
  float _4146;
  float _4148;
  float _4155;
  float _4156;
  float _4157;
  float _4158;
  float _4175;
  float _4177;
  float _4178;
  float _4179;
  float _4180;
  float _4188;
  float _4189;
  bool _4192;
  bool _4195;
  bool _4203;
  float _4216;
  float _4217;
  float _4218;
  uint16_t _4220;
  bool _4240;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4249;
  float _4250;
  float _4258;
  float _4263;
  float _4264;
  float _4265;
  float _4267;
  float _4268;
  float _4269;
  float _4270;
  bool _4271;
  float _4275;
  float _4291;
  float _4301;
  float _4302;
  float _4303;
  float _4304;
  int _4305;
  bool _4306;
  bool _4309;
  float _4312;
  float _4323;
  float _4332;
  float _4333;
  bool _4335;
  float _4337;
  float _4338;
  float _4339;
  bool _4341;
  float _4364;
  float _4367;
  float _4370;
  float _4371;
  float _4373;
  float _4374;
  float _4379;
  float _4380;
  float _4381;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4387;
  float _4388;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4394;
  float _4396;
  float _4397;
  float _4399;
  bool _4400;
  bool _4401;
  bool _4402;
  float _4404;
  float _4406;
  int _4410;
  int _4414;
  float _4433;
  float _4437;
  float4 _4442;
  float _4449;
  float _4450;
  float _4451;
  float _4452;
  float _4463;
  float _4464;
  float _4470;
  float _4474;
  float _4475;
  float _4476;
  float _4480;
  float _4481;
  float _4482;
  float _4489;
  float _4493;
  float _4498;
  float _4500;
  float _4502;
  int _4504;
  float _4509;
  float _4511;
  float _4512;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4518;
  float _4522;
  float _4523;
  float _4524;
  float _4525;
  float _4527;
  float _4533;
  float _4539;
  float _4540;
  float _4546;
  float _4549;
  float _4565;
  float _4574;
  float _4579;
  float _4585;
  float _4586;
  float _4590;
  float _4591;
  float _4596;
  float _4608;
  float _4612;
  float _4622;
  float _4623;
  float _4627;
  float _4629;
  float _4630;
  float _4646;
  float _4653;
  float _4663;
  float _4674;
  float _4679;
  float _4698;
  float _4700;
  float _4702;
  float _4704;
  float _4711;
  float _4712;
  float _4713;
  float _4723;
  float _4724;
  float _4725;
  bool _4737;
  bool _4738;
  bool _4739;
  float _4746;
  float _4754;
  float _4760;
  float _4761;
  float _4762;
  float _4763;
  float _4764;
  float _4765;
  float _4766;
  float _4773;
  float _4786;
  float _4789;
  float _4790;
  float _4792;
  float _4795;
  float _4796;
  float _4797;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4806;
  float _4818;
  float _4822;
  float _4826;
  float _4827;
  float _4828;
  float _4829;
  float _4841;
  float _4845;
  float _4861;
  float _4866;
  float _4867;
  float _4877;
  float _4902;
  float _4918;
  float _4919;
  float _4920;
  float _4921;
  float _4924;
  float _4925;
  float _4926;
  float _4931;
  float _4932;
  float _4959;
  float _4962;
  float _4963;
  float _4965;
  float _4968;
  float _4969;
  float _4973;
  float _4974;
  float _4975;
  float _4977;
  float _4978;
  float _4990;
  float _4994;
  float _5015;
  float _5027;
  float _5031;
  float _5038;
  float _5055;
  float _5056;
  float _5065;
  float _5089;
  float _5093;
  float _5094;
  float _5095;
  float _5096;
  float _5097;
  float _5098;
  float _5100;
  float _5101;
  float _5102;
  float _5103;
  float _5104;
  float _5105;
  float _5106;
  float _5108;
  float _5110;
  float _5112;
  float _5123;
  float _5126;
  float _5181;
  float _5182;
  float _5183;
  float _5205;
  float _5219;
  float _5231;
  float _5235;
  float _5236;
  float _5238;
  float _5243;
  float _5251;
  float _5257;
  float _5259;
  float _5264;
  float _5279;
  float _5289;
  float _5292;
  float _5299;
  float _5300;
  float _5301;
  float _5307;
  float2 _5316;
  float2 _5319;
  float2 _5322;
  float _5331;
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
  float _5358;
  float _5359;
  float _5360;
  float _5361;
  float _5362;
  float _5363;
  float _5371;
  float _5372;
  float _5373;
  float _5374;
  float _5376;
  float _5377;
  float _5378;
  float _5379;
  float _5380;
  float _5381;
  float _5385;
  float _5386;
  float _5396;
  float _5419;
  float _5423;
  float _5427;
  float _5445;
  float _5452;
  float _5453;
  float _5454;
  float _5458;
  float _5465;
  float _5472;
  float _5480;
  float _5501;
  float _5533;
  float _5543;
  float _5570;
  float _5571;
  float _5572;
  float _5574;
  float _5576;
  float _5578;
  float _5613;
  float _5615;
  float _5622;
  float _5625;
  float _5626;
  float _5628;
  float4 _5636;
  float _5640;
  float _5641;
  float _5642;
  float _5644;
  float _5648;
  float _5649;
  float _5650;
  float _5652;
  float _5653;
  float _5654;
  float _5655;
  float _5667;
  float _5668;
  float _5671;
  float _5672;
  float _5686;
  float _5688;
  float _5690;
  float _5691;
  float _5693;
  float _5709;
  float _5716;
  float _5721;
  float _5750;
  float _5751;
  float _5752;
  int _5754;
  uint _5755;
  bool _5770;
  float _5777;
  float _5789;
  float _5794;
  float _5798;
  float _5800;
  float _5801;
  float _5804;
  float _5811;
  float _5816;
  float _5818;
  float _5822;
  float _5835;
  float _5839;
  float _5840;
  float _5841;
  float _5843;
  float _5844;
  half _5851;
  half _5852;
  half _5853;
  int _5854;
  float _5872;
  float _5873;
  float _5874;
  float _5875;
  float _5881;
  float _5888;
  float _5889;
  float _5890;
  float _5891;
  float _5892;
  float _5893;
  float2 _5905;
  float _5914;
  float _5915;
  float _5916;
  float _5918;
  float _5925;
  float _5926;
  float _5927;
  float _5944;
  float _5945;
  float _5946;
  float _5947;
  float _5958;
  half _5968;
  half _5969;
  half _5970;
  bool _5971;
  float _5979;
  float _5980;
  float _5988;
  float _6009;
  float _6027;
  float _6028;
  float _6029;
  float _6033;
  float _6034;
  float _6035;
  float _6064;
  float _6065;
  float _6066;
  float _6067;
  float _6080;
  float _6081;
  float _6082;
  float _6100;
  float _6101;
  float _6102;
  float _6104;
  float _6105;
  float _6106;
  float _6107;
  float _6108;
  float _6109;
  float _6113;
  float _6114;
  float _6115;
  float _6119;
  float _6120;
  float _6121;
  bool _6134;
  float _6136;
  float _6149;
  float _6150;
  float _6151;
  float _6152;
  float _6153;
  float _6154;
  float _6158;
  float _6159;
  float _6160;
  float _6164;
  float _6165;
  float _6166;
  int _6191;
  float _6196;
  float _6199;
  float _6206;
  float _6207;
  float _6208;
  float _6214;
  float _6218;
  float _6219;
  float _6220;
  float _6221;
  float _6222;
  float _6223;
  float _6227;
  float _6228;
  int _6230;
  int _6231;
  float _6232;
  float _6233;
  float _6234;
  float _6236;
  int _6240;
  int _6241;
  float _6261;
  float _6262;
  float _6264;
  float _6274;
  float3 _6279;
  float _6286;
  float _6287;
  float _6288;
  bool _6314;
  int _6339;
  float _6360;
  float _6364;
  float _6378;
  float _6379;
  float _6380;
  float _6385;
  float _6386;
  float _6387;
  float _6396;
  float _6400;
  float _6403;
  float _6404;
  float _6408;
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
    // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_292 * 0.3395996h)) + ((half)(_291 * 0.61328125h)))) + ((half)(_293 * 0.04736328h))));
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_292 * 0.9165039h)) + ((half)(_291 * 0.07019043h)))) + ((half)(_293 * 0.013450623h))));
    // [sem: expr_sat]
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
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1381, _1240, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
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
    bool __defer_1593_1654 = false;
    if ((uint)_1599 > (uint)11) {
      _1652 = ((uint)_1599 < (uint)19);
      if (!((uint)_1599 < (uint)20)) {
        _1655 = _1652;
        __defer_1593_1654 = true;
      } else {
        _1658 = _1652;
        _1659 = true;
      }
    } else {
      if (!((uint)_1599 > (uint)10)) {
        _1655 = false;
        __defer_1593_1654 = true;
      } else {
        _1658 = false;
        _1659 = true;
      }
    }
    if (__defer_1593_1654) {
      _1658 = _1655;
      _1659 = (_1599 == 107);
    }
    _1664 = (_1599 == 65);
    _1665 = or(_1664, or(_1658, or((_1599 == 96), _1659)));
    _1668 = select(_1665, float(_1595), 0.0f);
    _1670 = ((uint)(_1599 & 24) > (uint)23);
    if (_1670) {
      _1672 = (_1599 == 29);
      if (_1672) {
        _1677 = float(saturate(_279));
      } else {
        _1677 = 0.0f;
      }
      _1679 = (uint)((half)(_278 * 255.0h));
      if (_187) {
        _1688 = select(((_1679 & 128) != 0), 1.0f, 0.0f);
        _1689 = (((float)((uint)((uint)(_1679 & 127)))) * 0.007874016f);
      } else {
        _1688 = 0.0f;
        _1689 = 0.0f;
      }
      _1690 = half(_1689);
      _1694 = (_1690 > 0.99902344h);
      _1699 = _1690;
      _1700 = (half)(select(or((_1599 == 24), _1672), 0.010002136f, _279));
      _1701 = (half)(select(_1694, 1.0f, _309));
      _1702 = (half)(select(_1694, 1.0f, _310));
      _1703 = (half)(select(_1694, 1.0f, _311));
      _1704 = _1688;
      _1705 = _1677;
    } else {
      _1699 = (half)(select(_1665, 0.0f, _1595));
      _1700 = _279;
      _1701 = _309;
      _1702 = _310;
      _1703 = _311;
      _1704 = 0.0f;
      _1705 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1701), float(_1702), float(_1703));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1701 = half(_rndx_fscColor.x);
      _1702 = half(_rndx_fscColor.y);
      _1703 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1706 = _1599 & -2;
    _1707 = (_1706 == 66);
    _1708 = (_1599 == 52);
    _1709 = or(_1708, _1707);
    _1710 = -0.0f - _1079;
    _1711 = -0.0f - _1080;
    _1712 = -0.0f - _1081;
    _1713 = dot(float3(_1710, _1711, _1712), float3(_733, _734, _735));
    if (_1709) {
      _1717 = abs(_1713);
    } else {
      _1717 = _1713;
    }
    _1718 = saturate(_1717);  // [sem: _1717_sat]
    _1719 = _117.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1720 = (_1719 == 0);
    if (_1720) {
      bool __defer_1721_1737 = false;
      if ((uint)_119 > (uint)50) {
        if (!or(((_117.x & 125) == 105), ((uint)_119 < (uint)68))) {
          __defer_1721_1737 = true;
        } else {
          _1740 = true;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              __defer_1721_1737 = true;
            } else {
              _1740 = true;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              __defer_1721_1737 = true;
            } else {
              _1740 = true;
            }
          }
        } else {
          __defer_1721_1737 = true;
        }
      }
      if (__defer_1721_1737) {
        _1740 = (_119 == 98);
      }
    } else {
      _1740 = true;
    }
    [branch]
    if (_1670) {
      _1749 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_101, _103, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1749 = _114.x;
    }
    _1751 = _projToPrevProj[0].x;
    _1752 = _projToPrevProj[1].x;
    _1753 = _projToPrevProj[3].x;
    _1755 = _projToPrevProj[0].y;
    _1756 = _projToPrevProj[1].y;
    _1757 = _projToPrevProj[3].y;
    _1759 = _projToPrevProj[0].z;
    _1760 = _projToPrevProj[1].z;
    _1761 = _projToPrevProj[3].z;
    _1763 = _projToPrevProj[0].w;
    _1764 = _projToPrevProj[1].w;
    _1765 = _projToPrevProj[3].w;
    _1777 = mad(_1761, _1749, mad(_1757, _1037, (_1753 * _1035))) + _1765;
    if (_1740) {
      _1784 = __3__36__0__0__g_velocity.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1790 = (_1784.x * 2.0f);
      _1791 = (_1784.y * 2.0f);
    } else {
      _1790 = (((mad(_1759, _1749, mad(_1755, _1037, (_1751 * _1035))) + _1763) / _1777) - _1035);
      _1791 = (((mad(_1760, _1749, mad(_1756, _1037, (_1752 * _1035))) + _1764) / _1777) - _1037);
    }
    _1793 = _554 / max(1e-07f, _1749);
    _1794 = _1790 * 0.5f;
    _1795 = _1791 * 0.5f;
    _1796 = _1794 + _111;
    _1797 = _112 - _1795;
    _1805 = select(or(or((_1796 < 0.0f), (_1796 > 1.0f)), or((_1797 < 0.0f), (_1797 > 1.0f))), 1.0f, 0.0f);
    _1807 = _bufferSizeAndInvSize.x;
    _1808 = _bufferSizeAndInvSize.y;
    _1811 = (_1807 * _1796) + -0.5f;
    _1812 = (_1808 * _1797) + -0.5f;
    _1815 = (int)(floor(_1811));
    _1816 = (int)(floor(_1812));
    _1817 = (float)((int)(_1815));
    _1818 = (float)((int)(_1816));
    _1821 = _bufferSizeAndInvSize.z;
    _1822 = _bufferSizeAndInvSize.w;
    _1823 = (_1817 + 0.5f) * _1821;
    _1824 = (_1818 + 0.5f) * _1822;
    _1826 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1823, _1824));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1849 = mad(((uint)((uint)(_1826.w)) >> 24), 16777216, mad(((uint)((uint)(_1826.z)) >> 24), 65536, mad(((uint)((uint)(_1826.y)) >> 24), 256, ((uint)((uint)(_1826.x)) >> 24))));
    if (_1720) {
      bool __defer_1850_1868 = false;
      if ((uint)_119 > (uint)50) {
        if (!or((_119 == 98), or(((_117.x & 125) == 105), ((uint)_119 < (uint)68)))) {
          __defer_1850_1868 = true;
        } else {
          _1879 = 0.0f;
        }
      } else {
        if ((uint)_119 > (uint)10) {
          if ((uint)_119 < (uint)20) {
            if (_209 == 14) {
              __defer_1850_1868 = true;
            } else {
              _1879 = 0.0f;
            }
          } else {
            if (!((_117.x & 125) == 105)) {
              __defer_1850_1868 = true;
            } else {
              _1879 = 0.0f;
            }
          }
        } else {
          __defer_1850_1868 = true;
        }
      }
      if (__defer_1850_1868) {
        _1870 = _diffViewPosAccurate.x;
        _1871 = _diffViewPosAccurate.y;
        _1872 = _diffViewPosAccurate.z;
        _1874 = _viewDir.x;
        _1875 = _viewDir.y;
        _1876 = _viewDir.z;
        _1879 = dot(float3(_1874, _1875, _1876), float3(_1870, _1871, _1872));
      }
    } else {
      _1879 = 0.0f;
    }
    _1885 = _screenPercentage.x;
    _1886 = _screenPercentage.y;
    _1887 = _1885 * 2.0f;
    _1888 = _1887 * abs(_111 + -0.5f);
    _1889 = _1886 * 2.0f;
    _1890 = _1889 * abs(_112 + -0.5f);
    _1894 = sqrt(dot(float2(_1888, _1890), float2(_1888, _1890)) + 1.0f) * _1793;
    _1911 = _1887 * abs(_1796 + -0.5f);
    _1912 = _1889 * abs(_1797 + -0.5f);
    _1915 = sqrt(dot(float2(_1911, _1912), float2(_1911, _1912)) + 1.0f);
    _1930 = or(_640, ((uint)((int)(_1599) + (int)(-97)) < (uint)2));
    _1932 = _1793 * _1793;
    _1934 = (_1932 * select(_1930, 0.5f, 0.2f)) + 1.0f;
    _1938 = ((uint)((int)(_1599) + (int)(-51)) < (uint)17);
    if (_1938) {
      _1941 = _diffViewPosAccurate.x;
      _1942 = _diffViewPosAccurate.y;
      _1943 = _diffViewPosAccurate.z;
      _1957 = (1000.0f - (saturate((float)((bool)((sqrt(((_1941 * _1941) + (_1942 * _1942)) + (_1943 * _1943)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1957 = 50.0f;
    }
    _1963 = select(_1938, 0.0f, ((_575 * 0.1f) * max(0.0f, (_1793 + -1.0f))));
    _1968 = max(0.0f, (abs(_1894 - (_1915 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1826.x & 16777215)))) * 5.960465e-08f))) - _1879))) - _1963));
    _1969 = max(0.0f, (abs(_1894 - (_1915 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1826.y & 16777215)))) * 5.960465e-08f))) - _1879))) - _1963));
    _1970 = max(0.0f, (abs(_1894 - (_1915 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1826.z & 16777215)))) * 5.960465e-08f))) - _1879))) - _1963));
    _1971 = max(0.0f, (abs(_1894 - (_1915 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1826.w & 16777215)))) * 5.960465e-08f))) - _1879))) - _1963));
    _1972 = _1968 * _1968;
    _1973 = _1969 * _1969;
    _1974 = _1970 * _1970;
    _1975 = _1971 * _1971;
    _1977 = (-1.442695f / ((_1932 * 0.1f) + 1.0f)) * select(_1930, 0.2f, _1957);
    _1990 = select((_1972 > _1934), 0.0f, exp2(_1977 * _1972));
    _1991 = select((_1973 > _1934), 0.0f, exp2(_1973 * _1977));
    _1992 = select((_1974 > _1934), 0.0f, exp2(_1974 * _1977));
    _1993 = select((_1975 > _1934), 0.0f, exp2(_1975 * _1977));
    if (!_1670) {
      _1995 = _1849 & 127;
      _1996 = _1849 & 32512;
      _1997 = _1849 & 8323072;
      _1998 = _1849 & 2130706432;
      _2020 = ((uint)((int)(_1995) + (int)(-51)) < (uint)17);
      _2022 = ((uint)((uint)(_1849)) >> 8) & 127;
      _2024 = ((uint)((int)(_2022) + (int)(-51)) < (uint)17);
      _2026 = ((uint)((uint)(_1849)) >> 16) & 127;
      _2028 = ((uint)((int)(_2026) + (int)(-51)) < (uint)17);
      _2030 = ((uint)((uint)(_1849)) >> 24) & 127;
      _2032 = ((uint)((int)(_2030) + (int)(-51)) < (uint)17);
      _2045 = ((uint)((int)(_119) + (int)(-51)) < (uint)17);
      _2047 = or((_1719 != 0), _2045);
      _2056 = (_1599 == 6);
      _2078 = ((uint)((int)(_1599) + (int)(-105)) < (uint)3);
      _2136 = (_1990 * ((float)((bool)(and(or(_677, and((_1995 != 52), ((_1849 & 126) != 66))), (!or((_2047 ^ or(((_1849 & 128) != 0), _2020)), or((_2056 ^ (_1995 == 6)), or((_2045 ^ _2020), (_2078 ^ or((_1995 == 107), ((uint)((int)(_1995) + (int)(-105)) < (uint)2))))))))))));
      _2137 = (_1991 * ((float)((bool)(and(or(_677, and((_1996 != 13312), ((_1849 & 32256) != 16896))), (!or((_2047 ^ or(((_1849 & 32768) != 0), _2024)), or((_2056 ^ (_1996 == 1536)), or((_2045 ^ _2024), (_2078 ^ or(((_1849 & 32000) == 26880), (_1996 == 27136))))))))))));
      _2138 = (_1992 * ((float)((bool)(and(or(_677, and((_1997 != 3407872), ((_1849 & 8257536) != 4325376))), (!or((_2047 ^ or(((_1849 & 8388608) != 0), _2028)), or((_2056 ^ (_1997 == 393216)), or((_2045 ^ _2028), (_2078 ^ or(((_1849 & 8192000) == 6881280), (_1997 == 6946816))))))))))));
      _2139 = (_1993 * ((float)((bool)(and(or(_677, and((_1998 != 872415232), ((_1849 & 2113929216) != 1107296256))), (!or((_2047 ^ or(((int)_1849 < (int)0), _2032)), or((_2056 ^ (_1998 == 100663296)), or((_2045 ^ _2032), (_2078 ^ or(((_1849 & 2097152000) == 1761607680), (_1998 == 1778384896))))))))))));
      _2140 = ((int)(uint)((int)(or(or((_1998 == 671088640), ((uint)((int)(_2030) + (int)(-12)) < (uint)9)), or(or((_1997 == 2621440), ((uint)((int)(_2026) + (int)(-12)) < (uint)9)), or(or((_1995 == 40), ((uint)((int)(_1995) + (int)(-12)) < (uint)9)), or((_1996 == 10240), ((uint)((int)(_2022) + (int)(-12)) < (uint)9))))))));
    } else {
      _2136 = _1990;
      _2137 = _1991;
      _2138 = _1992;
      _2139 = _1993;
      _2140 = 0;
    }
    _2142 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1823, _1824));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2161 = min(1.0f, ((((float)((uint)((uint)(_2142.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2165 = rsqrt(dot(float3(_2161, _2162, _2163), float3(_2161, _2162, _2163)));  // [sem: invLength]
    _2170 = saturate(dot(float3(_733, _734, _735), float3((_2165 * _2161), (_2165 * _2162), (_2165 * _2163))));  // [sem: expr_sat]
    _2185 = min(1.0f, ((((float)((uint)((uint)(_2142.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2186 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2187 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2189 = rsqrt(dot(float3(_2185, _2186, _2187), float3(_2185, _2186, _2187)));  // [sem: invLength]
    _2194 = saturate(dot(float3(_733, _734, _735), float3((_2189 * _2185), (_2189 * _2186), (_2189 * _2187))));  // [sem: expr_sat]
    _2209 = min(1.0f, ((((float)((uint)((uint)(_2142.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2210 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2211 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2213 = rsqrt(dot(float3(_2209, _2210, _2211), float3(_2209, _2210, _2211)));  // [sem: invLength]
    _2218 = saturate(dot(float3(_733, _734, _735), float3((_2213 * _2209), (_2213 * _2210), (_2213 * _2211))));  // [sem: expr_sat]
    _2233 = min(1.0f, ((((float)((uint)((uint)(_2142.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2234 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2235 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2142.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2237 = rsqrt(dot(float3(_2233, _2234, _2235), float3(_2233, _2234, _2235)));  // [sem: invLength]
    _2242 = saturate(dot(float3(_733, _734, _735), float3((_2237 * _2233), (_2237 * _2234), (_2237 * _2235))));  // [sem: expr_sat]
    _2245 = select(or(_1708, or(_1707, _1930)), 0.01f, 1.0f);
    _2262 = _1811 - _1817;
    _2263 = _1812 - _1818;
    _2264 = 1.0f - _2262;
    _2265 = 1.0f - _2263;
    _2270 = (_2264 * _2263) * _2136;
    _2272 = (_2263 * _2262) * _2137;
    _2274 = (_2265 * _2262) * _2138;
    _2276 = (_2265 * _2264) * _2139;
    _2278 = saturate(select(_1670, 1.0f, (pow(_2218, _2245))) * _2270);  // [sem: expr_sat]
    _2279 = saturate(select(_1670, 1.0f, (pow(_2242, _2245))) * _2272);  // [sem: expr_sat]
    _2280 = saturate(select(_1670, 1.0f, (pow(_2194, _2245))) * _2274);  // [sem: expr_sat]
    _2281 = saturate(select(_1670, 1.0f, (pow(_2170, _2245))) * _2276);  // [sem: expr_sat]
    _2284 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2285 = WaveReadLaneFirst(_2284);
    [branch]
    if (!(_2285 == 0)) {
      _2293 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_101) >> 5), ((int)(_103) >> 5), 0)))).x) & 4;
      _2295 = (uint)((uint)(_2293)) >> 2;
      if (!(_2293 == 0)) {
        _2303 = max((saturate(dot(float3(_1609, _1610, _1611), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1805);
        _2304 = _2295;
      } else {
        _2303 = _1805;
        _2304 = _2295;
      }
    } else {
      _2303 = _1805;
      _2304 = 0;
    }
    _2306 = _temporalReprojectionParams.w;
    _2308 = _environmentLightingHistory[1].w;
    _2311 = _renderParams.y;
    _2314 = saturate(max(_2303, ((_2308 + _2306) + _2311)));  // [sem: expr_sat]
    _2315 = (uint)((uint)(_1816)) + (uint)(1);
    _2317 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1815, _2315, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2322 = (uint)((uint)(_1815)) + (uint)(1);
    _2323 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2322, _2315, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2328 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2322, _1816, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2333 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1815, _1816, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2338 = dot(float4(_2278, _2279, _2280, _2281), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2347 = saturate(dot(float4(_2278, _2279, _2280, _2281), float4(float(_2317.w), float(_2323.w), float(_2328.w), float(_2333.w))) * (1.0f / max(1.0f, _2338)));
    _2352 = sqrt((_1791 * _1791) + (_1790 * _1790)) * 50.0f;
    if (_1938) {
      _2361 = saturate(1.0f - _2352);  // [sem: expr_sat]
    } else {
      _2361 = (1.0f - (saturate(_2352) * 0.5f));  // [sem: expr_sat]
    }
    _2363 = _bufferSizeAndInvSize.w;
    _2365 = max(1.0f, (_2363 * 2160.0f));
    _2368 = min(31.0f, ((_2361 * 15.0f) * _2365));
    _2369 = (_1599 == 29);
    if (_2369) {
      _2373 = min(2.0f, _2368);
    } else {
      _2373 = _2368;
    }
    _2374 = (_1599 == 24);
    _2375 = select(_2374, 1.0f, _2347);
    _2378 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_111, _112), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2383 = saturate(_2378.w);  // [sem: expr_sat]
    _2386 = 1.0f / max(1e-06f, _2338);
    _2388 = _2386 * _2278;
    _2389 = _2386 * _2279;
    _2390 = _2386 * _2280;
    _2391 = _2386 * _2281;
    if (!((_2386 * _2338) == 0.0f)) {
      _2401 = _renderParams.z;
      _2406 = saturate(saturate(max(_2314, (1.0f / ((saturate((_2375 * _2375) * 4.0f) * _2373) + 1.0f))) + _2401));  // [sem: expr_sat]
    } else {
      _2406 = 1.0f;  // [sem: expr_sat]
    }
    _2447 = _exposure4.x;
    _2448 = 1.0f / _2447;
    _2449 = _exposure4.y;
    _2465 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2391 * float(_2333.x)) + ((_2390 * float(_2328.x)) + ((_2388 * float(_2317.x)) + (_2389 * float(_2323.x))))))) * _2449)))));
    _2466 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2391 * float(_2333.y)) + ((_2390 * float(_2328.y)) + ((_2388 * float(_2317.y)) + (_2389 * float(_2323.y))))))) * _2449)))));
    _2467 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2391 * float(_2333.z)) + ((_2390 * float(_2328.z)) + ((_2388 * float(_2317.z)) + (_2389 * float(_2323.z))))))) * _2449)))));
    bool __defer_2405_2497 = false;
    bool __defer_2405_2492 = false;
    if (_2311 == 0.0f) {
      if (_1707) {
        _2498 = _2465;
        _2499 = _2466;
        _2500 = _2467;
        _2501 = _2406;
        __defer_2405_2497 = true;
      } else {
        if (!_1708) {
          _2472 = dot(float3(_2465, _2466, _2467), float3(0.212671f, 0.71516f, 0.072169f));
          _2488 = ((min(_2472, _2378.y) / max(1e-06f, _2472)) * _2383) + saturate(1.0f - _2383);
          _2493 = saturate(((_2383 * 0.5f) * saturate(((_2378.x - _2472) * 2.0f) / max(1e-06f, _2378.x))) + _2406);  // [sem: expr_sat]
          _2494 = (_2488 * _2465);
          _2495 = (_2488 * _2466);
          _2496 = (_2488 * _2467);
        } else {
          _2493 = _2406;  // [sem: expr_sat]
          _2494 = _2465;
          _2495 = _2466;
          _2496 = _2467;
        }
        __defer_2405_2492 = true;
      }
    } else {
      _2493 = _2406;  // [sem: expr_sat]
      _2494 = _2465;
      _2495 = _2466;
      _2496 = _2467;
      __defer_2405_2492 = true;
    }
    if (__defer_2405_2492) {
      if (!_2374) {
        _2498 = _2494;
        _2499 = _2495;
        _2500 = _2496;
        _2501 = _2493;
        __defer_2405_2497 = true;
      } else {
        _2505 = _2494;
        _2506 = _2495;
        _2507 = _2496;
        _2508 = _2493;
        _2509 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2405_2497) {
      _2505 = _2498;
      _2506 = _2499;
      _2507 = _2500;
      _2508 = _2501;
      _2509 = saturate(_2347 + 0.0625f);  // [sem: expr_sat]
    }
    _2516 = (_2508 * (_1609 - _2505)) + _2505;
    _2517 = (_2508 * (_1610 - _2506)) + _2506;
    _2518 = (_2508 * (_1611 - _2507)) + _2507;
    __3__38__0__1__g_diffuseResultUAV[int2(_101, _103)] = float4((half)(half(_2516)), (half)(half(_2517)), (half)(half(_2518)), (half)(half(_2509)));
    _2526 = float(_1701);
    _2527 = float(_1702);
    _2528 = float(_1703);
    if ((_1599 & -5) == 51) {
      _2535 = saturate(((_2527 + _2526) + _2528) * 1.2f);  // [sem: expr_sat]
    } else {
      _2535 = 1.0f;  // [sem: expr_sat]
    }
    _2536 = float(_1699);
    _2542 = (0.7f / min(max(max(max(_2526, _2527), _2528), 0.01f), 0.7f)) * _2535;
    _2552 = (((_2542 * _2526) + -0.04f) * _2536) + 0.04f;
    _2553 = (((_2542 * _2527) + -0.04f) * _2536) + 0.04f;
    _2554 = (((_2542 * _2528) + -0.04f) * _2536) + 0.04f;
    _2555 = select(_1670, 1.0f, ((((float(_1620.y) * _933) + (float(_1613.y) * _932)) + (float(_1629.y) * _934)) + (float(_1638.y) * _935)));
    if (!_1670) {
      _2560 = saturate(1.0f - _1645);  // [sem: expr_sat]
    } else {
      _2560 = 1.0f;  // [sem: expr_sat]
    }
    _2564 = or((_1599 == 98), (_1706 == 96));
    if (!_2564) {
      bool __branch_chain_2565;
      if ((uint)((int)(_1599) + (int)(-105)) < (uint)2) {
        _2572 = _187;
        __branch_chain_2565 = true;
      } else {
        if (!((uint)((int)(_1599) + (int)(-11)) < (uint)9)) {
          _2572 = false;
          __branch_chain_2565 = true;
        } else {
          _2615 = 0.0h;
          _2616 = _1599;
          _2617 = 0.0f;
          _2618 = 0.0f;
          _2619 = 0.0f;
          __branch_chain_2565 = false;
        }
      }
      if (__branch_chain_2565) {
        _2574 = or((_1599 == 107), _2572);
        _2577 = select(_2574, 0.0f, _1699);
        if (or(_2574, (!_1664))) {
          bool __defer_2578_2597 = false;
          if (!(_1599 == 33)) {
            if (_1599 == 53) {
              if (!((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2578_2597 = true;
              } else {
                _2615 = _2577;
                _2616 = 51;
                _2617 = 0.0f;
                _2618 = 0.0f;
                _2619 = 0.0f;
              }
            } else {
              if (_1599 == 54) {
                _2615 = _2577;
                _2616 = select(((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2617 = 0.0f;
                _2618 = 0.0f;
                _2619 = 0.0f;
              } else {
                _2615 = _2577;
                _2616 = _1599;
                _2617 = 0.0f;
                _2618 = 0.0f;
                _2619 = 0.0f;
              }
            }
          } else {
            __defer_2578_2597 = true;
          }
          if (__defer_2578_2597) {
            _2600 = (uint)((_1103 * 255.0f) + 0.5f);
            _2602 = ((uint)((uint)(_2600)) >> 5) & 7;
            if (!(_2602 == 0)) {
              _2609 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2602) + (int)(1)))];
              _2610 = _2609.x;
              _2611 = _2609.y;
              _2615 = _2577;
              _2616 = _1599;
              _2617 = min((1.0f - _2611), _2610);
              _2618 = (((float)((uint)((uint)(_2600 & 31)))) * 0.032258064f);
              _2619 = _2610;
            } else {
              _2615 = _2577;
              _2616 = _1599;
              _2617 = 0.0f;
              _2618 = 0.0f;
              _2619 = 0.0f;
            }
          }
        } else {
          _2615 = 0.0h;
          _2616 = 65;
          _2617 = 0.0f;
          _2618 = 0.0f;
          _2619 = 0.0f;
        }
      }
    } else {
      _2615 = 0.0h;
      _2616 = _1599;
      _2617 = 0.0f;
      _2618 = 0.0f;
      _2619 = 0.0f;
    }
    _2620 = float(_1700);
    _2621 = max(0.1f, _2620);
    _2625 = (_1076 * _1076) + (_1074 * _1074);
    _2628 = sqrt(_2625 + (_1075 * _1075)) * 2.0f;
    [branch]
    if (_1700 < 0.099975586h) {
      _2637 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f)).x);
    } else {
      _2637 = min(1000.0f, _2628);
    }
    _2640 = _nearFarProj.x;
    _2641 = _2640 / (_2637 + _123);
    _2643 = _projToPrevProj[0].x;
    _2644 = _projToPrevProj[1].x;
    _2645 = _projToPrevProj[3].x;
    _2647 = _projToPrevProj[0].y;
    _2648 = _projToPrevProj[1].y;
    _2649 = _projToPrevProj[3].y;
    _2651 = _projToPrevProj[0].z;
    _2652 = _projToPrevProj[1].z;
    _2653 = _projToPrevProj[3].z;
    _2655 = _projToPrevProj[0].w;
    _2656 = _projToPrevProj[1].w;
    _2657 = _projToPrevProj[3].w;
    _2659 = mad(_2647, _1037, (_2643 * _1035));
    _2663 = mad(_2648, _1037, (_2644 * _1035));
    _2667 = mad(_2649, _1037, (_2645 * _1035));
    _2669 = mad(_2653, _2641, _2667) + _2657;
    _2677 = mad(_2653, _114.x, _2667) + _2657;
    _2678 = (mad(_2651, _114.x, _2659) + _2655) / _2677;
    _2679 = (mad(_2652, _114.x, _2663) + _2656) / _2677;
    _2680 = _2678 - _1035;
    _2681 = _2679 - _1037;
    _2682 = ((mad(_2651, _2641, _2659) + _2655) / _2669) - _2678;
    _2683 = ((mad(_2652, _2641, _2663) + _2656) / _2669) - _2679;
    _2690 = _renderParams.y;
    _2692 = _2616 & -2;
    _2695 = (_2616 == 29);
    _2697 = select(or(_2695, or((_2692 == 24), (_2690 > 0.0f))), 1.0f, _2555);
    _2698 = _2697 * ((((_996.x * _933) + (_989.x * _932)) + (_1006.x * _934)) + (_1016.x * _935));
    _2699 = _2697 * ((((_996.y * _933) + (_989.y * _932)) + (_1006.y * _934)) + (_1016.y * _935));
    _2700 = _2697 * ((((_996.z * _933) + (_989.z * _932)) + (_1006.z * _934)) + (_1016.z * _935));
    _2701 = float(_2615);
    _2703 = _cavityParams.y;
    _2706 = min(max((_2703 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2732 = saturate(saturate(1.0f - (((_2701 * _123) / max(0.001f, _1718)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2706 * 0.075f)) + max(0.02f, _2620)) + (saturate(_123 * 0.025f) * 0.1f)) * min(max((_123 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2701) * 0.75f)));
    if (_2616 == 64) {
      _2741 = ((saturate(_123 * 0.25f) * (_2732 + -0.39990234f)) + 0.39990234f);
    } else {
      _2741 = _2732;
    }
    _2743 = (_2706 * 16.0f) + 16.0f;
    _2749 = select((_2706 > 1.0f), 0.0f, saturate((1.0f / _2743) * (_123 - _2743)));
    if (_2616 == 105) {
      _2760 = 1.0f;
      _2764 = select((_2616 == 65), 0.0f, _2760);
    } else {
      if (!((uint)(_2616 & 24) > (uint)23)) {
        _2760 = select((_2616 == 107), 1.0f, ((_2749 + _2741) - (_2749 * _2741)));
        _2764 = select((_2616 == 65), 0.0f, _2760);
      } else {
        _2764 = 0.0f;
      }
    }
    _2766 = _lightingParams.y;
    _2770 = saturate(_123 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2774 = saturate(1.0f - (select((_2766 == 0.0f), 0.0f, _2764) * _2770)) * saturate(sqrt((_2683 * _2683) + (_2682 * _2682)));
    bool __defer_2763_2785 = false;
    if ((uint)_2616 > (uint)50) {
      if ((uint)_2616 < (uint)68) {
        if (or((_2616 == 52), (_2692 == 66))) {
          __defer_2763_2785 = true;
        } else {
          _2788 = _2621;
        }
      } else {
        _2788 = _2621;
      }
    } else {
      if (_2692 == 66) {
        __defer_2763_2785 = true;
      } else {
        _2788 = _2621;
      }
    }
    if (__defer_2763_2785) {
      _2788 = max(0.9f, _2621);
    }
    _2789 = _2788 * _2788;
    _2790 = _2789 * _2789;
    _2803 = (((_2790 * _2218) - _2218) * _2218) + 1.0f;
    _2804 = (((_2790 * _2242) - _2242) * _2242) + 1.0f;
    _2805 = (((_2790 * _2194) - _2194) * _2194) + 1.0f;
    _2806 = (((_2790 * _2170) - _2170) * _2170) + 1.0f;
    _2823 = select(_2695, 1.0f, saturate((_2790 / (_2803 * _2803)) * _2218));
    _2824 = select(_2695, 1.0f, saturate((_2790 / (_2804 * _2804)) * _2242));
    _2825 = select(_2695, 1.0f, saturate((_2790 / (_2805 * _2805)) * _2194));
    _2826 = select(_2695, 1.0f, saturate((_2790 / (_2806 * _2806)) * _2170));
    _2846 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2322, _2315, 0))).x) * saturate(_2272)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1815, _2315, 0))).x) * saturate(_2270))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2322, _1816, 0))).x) * saturate(_2274))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1815, _1816, 0))).x) * saturate(_2276));
    _2862 = exp2(log2(saturate(max(((1.0f - _2621) * 0.75f), (1.0f - _1718)))) * 0.1f);
    _2864 = (_2621 * _2621) + 1.001f;
    _2880 = select(_2695, 1.0f, saturate((_2365 * _2365) * exp2(((((_2774 * 40.0f) * ((_2862 + _2864) / (_2864 - _2862))) + 1.0f) * 0.5f) * log2(saturate(_2621 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2616)) + (uint)(-12))) < (uint)9), or((_2140 != 0), (_2616 == 40)))) {
      _2894 = ((saturate(_123 * 0.005f) * (_2880 + -1.0f)) + 1.0f);
      _2895 = false;
      _2896 = max(0.25f, _2846);
    } else {
      _2894 = _2880;
      _2895 = true;
      _2896 = _2846;
    }
    _2897 = _1790 - _2680;
    _2898 = _1791 - _2681;
    _2900 = ((uint)((int)((uint)((uint)(_2616)) + (uint)(-51))) < (uint)17);
    if (or(_2900, and(_1740, _2895))) {
      _2913 = (31.0f - (saturate(sqrt((_2898 * _2898) + (_2897 * _2897)) * 200.0f) * 24.0f));
    } else {
      _2913 = 63.0f;
    }
    _2918 = (_2621 * 3.0f) * saturate(1.0f - (_2774 * 20.0f));
    if (_2900) {
      _2922 = max(3.0f, _2918);
    } else {
      _2922 = _2918;
    }
    _2932 = _renderParams.z;
    if (_2932 > 0.0f) {
      _2939 = saturate((_2774 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2939 = 0.0f;  // [sem: expr_sat]
    }
    _2940 = max(max(saturate(_2314), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2922, ((_2896 * _2894) * _2913)) + 1.0f)))))), _2939);
    _2942 = ((uint)(_2616 & 24) > (uint)23);
    [branch]
    if (_2942) {
      _2949 = _bufferSizeAndInvSize.x;
      _2950 = _bufferSizeAndInvSize.y;
      _2953 = (_2949 * ((_2680 * 0.5f) + _111)) + -0.5f;
      _2954 = (_2950 * (_112 - (_2681 * 0.5f))) + -0.5f;
      _2957 = (int)(floor(_2953));
      _2958 = (int)(floor(_2954));
      _2959 = (float)((int)(_2957));
      _2960 = (float)((int)(_2958));
      _2961 = _2953 - _2959;
      _2962 = _2954 - _2960;
      _2963 = 1.0f - _2961;
      _2964 = 1.0f - _2962;
      _2965 = _2964 * _2963;
      _2966 = _2964 * _2961;
      _2967 = _2963 * _2962;
      _2968 = _2962 * _2961;
      [branch]
      if (_2695) {
        _2971 = _bufferSizeAndInvSize.w;
        _2974 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2990 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2959 + 0.5f) * _2974), ((_2960 + 0.5f) * _2971)));
        _2997 = mad(_2990.w, 16777216, mad(_2990.z, 65536, mad(_2990.y, 256, _2990.x)));
        // [sem: expr_sat]
        _3026 = saturate(((float)((bool)(and(((uint)(_2997 & 24) > (uint)23), ((_2997 & 127) != 24))))) * saturate((_2823 * _2136) * _2967));
        // [sem: expr_sat]
        _3027 = saturate(((float)((bool)(and(((uint)(_2997 & 6144) > (uint)5888), ((_2997 & 32512) != 6144))))) * saturate((_2824 * _2137) * _2968));
        // [sem: expr_sat]
        _3028 = saturate(((float)((bool)(and(((uint)(_2997 & 1572864) > (uint)1507328), ((_2997 & 8323072) != 1572864))))) * saturate((_2825 * _2138) * _2966));
        // [sem: expr_sat]
        _3029 = saturate(((float)((bool)(and(((uint)(_2997 & 402653184) > (uint)385875968), ((_2997 & 2130706432) != 402653184))))) * saturate((_2826 * _2139) * _2965));
        _3053 = max(saturate(min(max(((_1705 / ((_643 * 0.005f) + 1.0f)) + (_2774 * 500.0f)), 0.03125f), 0.5f) + _2940), saturate(1.0f - dot(float4(_3026, _3027, _3028, _3029), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3054 = _2957;
        _3055 = _2958;
        _3056 = _3026;  // [sem: expr_sat]
        _3057 = _3027;  // [sem: expr_sat]
        _3058 = _3028;  // [sem: expr_sat]
        _3059 = _3029;  // [sem: expr_sat]
      } else {
        _3053 = (saturate((sqrt((_2681 * _2681) + (_2680 * _2680)) * 50.0f) + 0.125f) * 0.875f);
        _3054 = _2957;
        _3055 = _2958;
        _3056 = _2967;  // [sem: expr_sat]
        _3057 = _2968;  // [sem: expr_sat]
        _3058 = _2966;  // [sem: expr_sat]
        _3059 = _2965;  // [sem: expr_sat]
      }
    } else {
      _3053 = _2940;
      _3054 = _1815;
      _3055 = _1816;
      _3056 = saturate(_2823 * _2270);  // [sem: expr_sat]
      _3057 = saturate(_2824 * _2272);  // [sem: expr_sat]
      _3058 = saturate(_2825 * _2274);  // [sem: expr_sat]
      _3059 = saturate(_2826 * _2276);  // [sem: expr_sat]
    }
    _3060 = (uint)((uint)(_3055)) + (uint)(1);
    _3062 = __3__36__0__0__g_specularResultPrev.Load(int3(_3054, _3060, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3068 = ((float)((bool)(!(_2942 ^ ((half)(_3062.w) < 0.0h))))) * _3056;
    _3069 = (uint)((uint)(_3054)) + (uint)(1);
    _3070 = __3__36__0__0__g_specularResultPrev.Load(int3(_3069, _3060, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3076 = ((float)((bool)(!(_2942 ^ ((half)(_3070.w) < 0.0h))))) * _3057;
    _3077 = __3__36__0__0__g_specularResultPrev.Load(int3(_3069, _3055, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3083 = ((float)((bool)(!(_2942 ^ ((half)(_3077.w) < 0.0h))))) * _3058;
    _3084 = __3__36__0__0__g_specularResultPrev.Load(int3(_3054, _3055, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3090 = ((float)((bool)(!(_2942 ^ ((half)(_3084.w) < 0.0h))))) * _3059;
    _3159 = 1.0f / max(((_2770 * 0.000999f) + 1e-06f), dot(float4(_3068, _3076, _3083, _3090), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3161 = -0.0f - (min(0.0f, (-0.0f - ((((_3068 * float(_3062.x)) + (_3076 * float(_3070.x))) + (_3083 * float(_3077.x))) + (_3090 * float(_3084.x))))) * _3159);
    _3163 = -0.0f - (min(0.0f, (-0.0f - ((((_3068 * float(_3062.y)) + (_3076 * float(_3070.y))) + (_3083 * float(_3077.y))) + (_3090 * float(_3084.y))))) * _3159);
    _3165 = -0.0f - (min(0.0f, (-0.0f - ((((_3068 * float(_3062.z)) + (_3076 * float(_3070.z))) + (_3083 * float(_3077.z))) + (_3090 * float(_3084.z))))) * _3159);
    _3166 = _3159 * min(0.0f, (-0.0f - ((((_3068 * float(_3062.w)) + (_3076 * float(_3070.w))) + (_3083 * float(_3077.w))) + (_3090 * float(_3084.w)))));
    _3175 = max(_3053, select(_2900, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2555) - _2560) * 2.0f))) * 0.25f)));
    if (and((_2616 != 52), and((_2692 != 66), (_2690 == 0.0f)))) {
      _3182 = dot(float3(_3161, _3163, _3165), float3(0.212671f, 0.71516f, 0.072169f));
      _3183 = dot(float3(_2698, _2699, _2700), float3(0.212671f, 0.71516f, 0.072169f));
      _3185 = 1.0f / max(1e-06f, _3183);
      _3192 = ((min(_3182, _2378.z) / max(1e-09f, _3182)) * _2383) + saturate(1.0f - _2383);
      _3224 = max(max(max(_3175, ((_2383 * 0.5f) * saturate((((_2620 * 1000.0f) * _2774) * ((float(1.0h / ((half)(8.0h - ((half)(_1700 * 7.0h))))) * _2378.z) - _3182)) / max(1e-06f, _2378.z)))), (saturate(((_3182 - _3183) * _2774) * _3185) * 0.875f)), (saturate((_3182 - (_3183 * 4.0f)) * _3185) * 0.25f));
      _3225 = (_3192 * _3161);
      _3226 = (_3192 * _3163);
      _3227 = (_3192 * _3165);
    } else {
      _3224 = _3175;
      _3225 = _3161;
      _3226 = _3163;
      _3227 = _3165;
    }
    _3230 = _temporalReprojectionParams.w;
    _3232 = _environmentLightingHistory[1].w;
    _3235 = saturate(max(min(0.875f, _3224), (_3232 + _3230)));  // [sem: expr_sat]
    _3236 = _3225 * _2449;
    _3237 = _3226 * _2449;
    _3238 = _3227 * _2449;
    _3251 = ((max(0.001f, _2560) + _3166) * _3235) - _3166;
    _3261 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3235 * (_2698 - _3236)) + _3236))));
    _3262 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3235 * (_2699 - _3237)) + _3237))));
    _3263 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3235 * (_2700 - _3238)) + _3238))));
    __3__38__0__1__g_specularResultUAV[int2(_101, _103)] = float4((half)(half(_3261)), (half)(half(_3262)), (half)(half(_3263)), (half)(half(select(_2942, (-0.0f - _3251), _3251))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_101, _103)] = saturate((_2896 * 0.984375f) + 0.015625f);
    _3275 = select(_2942, 0.0f, _3251);
    _3280 = float(half(lerp(_3275, 1.0f, _2620)));
    _3281 = (_2692 == 64);
    _3283 = ((int)(uint)(_188)) ^ 1;
    if ((((int)(uint)(_3281)) & _3283) == 0) {
      _3300 = saturate(exp2((_3280 * _3280) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3290 = _cavityParams.z;
      _3300 = select((_3290 > 0.0f), select(_188, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _3302 = _cavityParams.x;
    _3303 = (_3302 == 0.0f);
    _3304 = select(_3303, 1.0f, _3300);
    _3305 = float(_206);
    _3306 = float(_207);
    _3307 = float(_208);
    if (_3281) {
      _3313 = (_3304 * _2552);
      _3314 = (_3304 * _2553);
      _3315 = (_3304 * _2554);
    } else {
      _3313 = _2552;
      _3314 = _2553;
      _3315 = _2554;
    }
    _3317 = _2526 * 0.875f;
    _3318 = _2527 * 0.875f;
    _3319 = _2528 * 0.875f;
    bool __defer_3312_3433 = false;
    if (!(_2616 == 37)) {
      _3321 = (_2616 == 54);
      _3322 = select(_3321, _3317, _3313);
      _3323 = select(_3321, _3318, _3314);
      _3324 = select(_3321, _3319, _3315);
      if (or((_2616 == 52), (_2692 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3339 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1596, _1597, _1598), float3(_1079, _1080, _1081)))))), (1.0f - max(0.75f, (_3280 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3345 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1718), (1.0f - _3280)), 0.0f);
        _3352 = ((_3345.x - _3339.x) * _1594) + _3339.x;
        _3353 = ((_3345.y - _3339.y) * _1594) + _3339.y;
        _3355 = (_3352 * 0.01f) + _3353;
        _3522 = _3352;
        _3523 = _3353;
        _3524 = _3355;
        _3525 = _3355;
        _3526 = _3355;
      } else {
        if ((uint)((int)((uint)((uint)(_2616)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3306) > 0.99f)) {
            _3363 = -0.0f - _3307;
            _3365 = rsqrt(dot(float3(_3363, 0.0f, _3305), float3(_3363, 0.0f, _3305)));  // [sem: invLength]
            _3369 = (_3365 * _3363);
            _3370 = (_3365 * _3305);
          } else {
            _3369 = 1.0f;
            _3370 = 0.0f;
          }
          _3372 = -0.0f - (_3306 * _3370);
          _3375 = (_3370 * _3305) - (_3369 * _3307);
          _3376 = _3369 * _3306;
          _3378 = rsqrt(dot(float3(_3372, _3375, _3376), float3(_3372, _3375, _3376)));  // [sem: invLength]
          _3383 = _viewPos.x;
          _3384 = _viewPos.y;
          _3385 = _viewPos.z;
          _3386 = _3383 + _1074;
          _3387 = _3384 + _1075;
          _3388 = _3385 + _1076;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3393 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3369, 0.0f, _3370), float3(_3386, _3387, _3388)), dot(float3((_3378 * _3372), (_3375 * _3378), (_3378 * _3376)), float3(_3386, _3387, _3388))), 0.0f);
          _3397 = _3393.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3398 = _3393.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3399 = _3393.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3401 = rsqrt(dot(float3(_3397, _3398, _3399), float3(_3397, _3398, _3399)));  // [sem: invLength]
          _3405 = (_3397 * _3401) + _733;
          _3406 = (_3398 * _3401) + _734;
          _3407 = (_3399 * _3401) + _735;
          _3409 = rsqrt(dot(float3(_3405, _3406, _3407), float3(_3405, _3406, _3407)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3422 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1718), (1.0f - _3280)), 0.0f);
          _3429 = _3422.y + (exp2(log2(saturate(dot(float3(_1710, _1711, _1712), float3((_3405 * _3409), (_3406 * _3409), (_3407 * _3409))))) * 32.0f) * 2.5f);
          _3522 = _3422.x;
          _3523 = _3422.y;
          _3524 = (_3429 + (_3422.x * _3322));
          _3525 = (_3429 + (_3422.x * _3323));
          _3526 = (_3429 + (_3422.x * _3324));
        } else {
          _3434 = _3322;
          _3435 = _3323;
          _3436 = _3324;
          __defer_3312_3433 = true;
        }
      }
    } else {
      _3434 = _3317;
      _3435 = _3318;
      _3436 = _3319;
      __defer_3312_3433 = true;
    }
    if (__defer_3312_3433) {
      bool __defer_3433_3504 = false;
      if (_3281) {
        if (_2616 == 65) {
          _3505 = _3434;
          _3506 = _3435;
          _3507 = _3436;
          __defer_3433_3504 = true;
        } else {
          _3442 = min(0.99f, _1718);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3447 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3442, saturate(1.0f - (_3280 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3452 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3442, saturate(1.0f - (_3280 * 0.47998047f))), 0.0f);
          _3456 = (_3452.x + _3447.x) * 0.5f;
          _3458 = (_3452.y + _3447.y) * 0.5f;
          _3522 = _3456;
          _3523 = _3458;
          _3524 = ((_3456 * _3434) + _3458);
          _3525 = ((_3456 * _3435) + _3458);
          _3526 = ((_3456 * _3436) + _3458);
        }
      } else {
        if (or((_2616 == 33), (_2616 == 53))) {
          _3475 = max(dot(float3(_2526, _2527, _2528), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3479 = sqrt(_2526) - _3475;
          _3480 = sqrt(_2527) - _3475;
          _3481 = sqrt(_2528) - _3475;
          _3488 = saturate(1.0f - (pow(_1718, 4.0f)));  // [sem: expr_sat]
          _3505 = ((((_3479 * _2617) + _3475) + (_3488 * (_3479 * (_2619 - _2617)))) * _2618);
          _3506 = ((((_3480 * _2617) + _3475) + ((_3480 * (_2619 - _2617)) * _3488)) * _2618);
          _3507 = ((((_3481 * _2617) + _3475) + ((_3481 * (_2619 - _2617)) * _3488)) * _2618);
        } else {
          _3505 = _3434;
          _3506 = _3435;
          _3507 = _3436;
        }
        __defer_3433_3504 = true;
      }
      if (__defer_3433_3504) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3512 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1718), (1.0f - _3280)), 0.0f);
        _3522 = _3512.x;
        _3523 = _3512.y;
        _3524 = ((_3512.x * _3505) + _3512.y);
        _3525 = ((_3512.x * _3506) + _3512.y);
        _3526 = ((_3512.x * _3507) + _3512.y);
      }
    }
    _3529 = select(or(_3281, _2942), 1.0f, _3304) * _2448;
    _3536 = _2516 * _2448;
    _3537 = _2517 * _2448;
    _3538 = _2518 * _2448;
    bool __defer_3521_3796 = false;
    if (or(_1938, _1670)) {
      _3797 = _1699;
      _3798 = _1700;
      _3799 = _1701;
      _3800 = _1702;
      _3801 = _1703;
      _3802 = _3275;
      __defer_3521_3796 = true;
    } else {
      if (!or((_1599 == 6), or((_1706 == 106), or(((uint)((int)(_1599) + (int)(-27)) < (uint)2), or((_1599 == 105), (_1599 == 26)))))) {
        if (!(_1599 == 7)) {
          _3559 = exp2(log2(_3275) * (saturate(_123 * 0.03125f) + 1.0f));
          _3561 = _viewPos.x;
          _3562 = _viewPos.y;
          _3563 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3569 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_111, _112), 0.0f);
          bool __branch_chain_3553;
          if (or((_1599 == 15), or((_1706 == 12), ((_1599 & -4) == 16)))) {
            _3588 = false;
            _3589 = true;
            __branch_chain_3553 = true;
          } else {
            if (!((uint)_1599 > (uint)10)) {
              _3588 = true;
              _3589 = false;
              __branch_chain_3553 = true;
            } else {
              if ((uint)_1599 < (uint)20) {
                _3588 = false;
                _3589 = false;
                __branch_chain_3553 = true;
              } else {
                if (!(_1599 == 97)) {
                  _3588 = (_1599 != 107);
                  _3589 = false;
                  __branch_chain_3553 = true;
                } else {
                  _3786 = _2536;
                  _3787 = _2620;
                  _3788 = _2526;
                  _3789 = _2527;
                  _3790 = _2528;
                  __branch_chain_3553 = false;
                }
              }
            }
          }
          if (__branch_chain_3553) {
            if (_3569.w < 1.0f) {
              _3593 = _weatherCheckFlag;
              if ((_3593 & 5) == 5) {
                if (_3569.y < 1.0f) {
                  _3599 = (_1599 == 36);
                  if (!_3599) {
                    _3602 = _climateTextureSize.x;
                    _3603 = _climateTextureSize.y;
                    _3609 = _climateTextureOnePixelMeter.x;
                    _3610 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3621 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3602) >> 1))) + ((_3561 + _1074) / _3609)) / ((float)((int)(_3602)))), (1.0f - ((((float)((int)((int)(_3603) >> 1))) + ((_3563 + _1076) / _3610)) / ((float)((int)(_3603)))))), 0.0f);
                    _3627 = _3621.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3628 = _3621.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3629 = _3621.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3630 = _3621.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3627 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3628 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3629 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3630 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3632 = _paramGlobalSand.x;
                  _3634 = _paramGlobalSand.y;
                  _3637 = 1.0f - saturate(((_3562 + _1075) - _3632) / _3634);
                  if (!(_3637 <= 0.0f)) {
                    _3640 = saturate(_3559);  // [sem: _3559_sat]
                    _3653 = ((_3628 * 0.33951f) + (_3627 * 0.61312f)) + (_3629 * 0.04737f);
                    _3654 = ((_3628 * 0.91636f) + (_3627 * 0.0702f)) + (_3629 * 0.01345f);
                    _3655 = ((_3628 * 0.10958f) + (_3627 * 0.02062f)) + (_3629 * 0.8698f);
                    _3660 = select(_3589, 1.0f, ((float)((bool)(saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3662 = _enableSandAO;
                    bool __defer_3639_3695 = false;
                    if (_3662 == 1) {
                      _3665 = 1.0f - _3569.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3599) {
                        _3696 = ((((_3665 * 10.0f) * _3630) * _3637) * _3640);
                        __defer_3639_3695 = true;
                      } else {
                        _3676 = saturate(_3630 + -0.5f);  // [sem: expr_sat]
                        _3699 = _3653;
                        _3700 = _3654;
                        _3701 = _3655;
                        // [sem: _3696_sat]
                        _3702 = ((((_3676 * 2.0f) * max((_3660 * _3569.x), min((_3640 * ((_3569.x * 7.0f) + 3.0f)), (_3676 * 40.0f)))) + (((_3665 * 10.0f) * _3640) * saturate((0.5f - _3630) * 2.0f))) * _3637);
                      }
                    } else {
                      _3694 = ((_3637 * _3630) * _3569.x) * _3660;
                      if (_3599) {
                        _3696 = _3694;
                        __defer_3639_3695 = true;
                      } else {
                        _3699 = _3653;
                        _3700 = _3654;
                        _3701 = _3655;
                        _3702 = _3694;  // [sem: _3696_sat]
                      }
                    }
                    if (__defer_3639_3695) {
                      _3699 = _3653;
                      _3700 = _3654;
                      _3701 = _3655;
                      _3702 = saturate(_3696);  // [sem: _3696_sat]
                    }
                  } else {
                    _3699 = 0.0f;
                    _3700 = 0.0f;
                    _3701 = 0.0f;
                    _3702 = 0.0f;  // [sem: _3696_sat]
                  }
                  _3706 = ((1.0f - _3569.w) * (1.0f - _3569.y)) * _3702;
                  _3707 = (_3706 > 0.0001f);
                  if (_3707) {
                    if (_3589) {
                      _3710 = saturate(_3706);  // [sem: _3706_sat]
                      _3737 = (((sqrt(_3699 * _2526) - _2526) * _3710) + _2526);
                      _3738 = (((sqrt(_3700 * _2527) - _2527) * _3710) + _2527);
                      _3739 = (((sqrt(_3701 * _2528) - _2528) * _3710) + _2528);
                    } else {
                      _3737 = ((_3706 * (_3699 - _2526)) + _2526);
                      _3738 = ((_3706 * (_3700 - _2527)) + _2527);
                      _3739 = ((_3706 * (_3701 - _2528)) + _2528);
                    }
                  } else {
                    _3737 = _2526;
                    _3738 = _2527;
                    _3739 = _2528;
                  }
                  if (and(_3599, _3707)) {
                    if (_3589) {
                      _3754 = (((sqrt(_2620 * 0.25f) - _2620) * saturate(_3706)) + _2620);
                      _3755 = _3737;
                      _3756 = _3738;
                      _3757 = _3739;
                    } else {
                      _3754 = ((_3706 * (0.25f - _2620)) + _2620);
                      _3755 = _3737;
                      _3756 = _3738;
                      _3757 = _3739;
                    }
                  } else {
                    _3754 = _2620;
                    _3755 = _3737;
                    _3756 = _3738;
                    _3757 = _3739;
                  }
                } else {
                  _3754 = _2620;
                  _3755 = _2526;
                  _3756 = _2527;
                  _3757 = _2528;
                }
                _3758 = saturate(_3755);  // [sem: _3755_sat]
                _3759 = saturate(_3756);  // [sem: _3756_sat]
                _3760 = saturate(_3757);  // [sem: _3757_sat]
                _3765 = (_3754 * (1.0f - _3559)) + _3559;
                _3768 = ((_3754 - _3765) * _3569.y) + _3765;
                _3775 = (((_3559 * _3559) * _3569.z) * ((float)((bool)(_3588)))) * saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f)));
                _3776 = _3775 * -0.5f;
                _3786 = (_2536 - (_3559 * _2536));
                _3787 = (_3768 - (_3775 * _3768));
                _3788 = ((_3776 * _3758) + _3758);
                _3789 = ((_3776 * _3759) + _3759);
                _3790 = ((_3776 * _3760) + _3760);
              } else {
                _3786 = _2536;
                _3787 = _2620;
                _3788 = _2526;
                _3789 = _2527;
                _3790 = _2528;
              }
            } else {
              _3786 = _2536;
              _3787 = _2620;
              _3788 = _2526;
              _3789 = _2527;
              _3790 = _2528;
            }
          }
          _3797 = (half)(half(_3786));
          _3798 = (half)(half(_3787));
          _3799 = (half)(half(_3788));
          _3800 = (half)(half(_3789));
          _3801 = (half)(half(_3790));
          _3802 = _3559;
        } else {
          _3797 = _1699;
          _3798 = _1700;
          _3799 = _1701;
          _3800 = _1702;
          _3801 = _1703;
          _3802 = _3275;
        }
        __defer_3521_3796 = true;
      } else {
        _3808 = _3275;
        _3809 = _1701;
        _3810 = _1702;
        _3811 = _1703;
        _3812 = _1700;
        _3813 = _1699;
        _3814 = _3536;
        _3815 = _3537;
        _3816 = _3538;
        _3817 = 0.0f;
        _3818 = 0.0f;
        _3819 = 0.0f;
      }
    }
    if (__defer_3521_3796) {
      if (_1709) {
        _3808 = _3802;
        _3809 = _3799;
        _3810 = _3800;
        _3811 = _3801;
        _3812 = _3798;
        _3813 = _3797;
        _3814 = 0.0f;
        _3815 = 0.0f;
        _3816 = 0.0f;
        _3817 = (_3536 * _1600);
        _3818 = (_3537 * _1601);
        _3819 = (_3538 * _1602);
      } else {
        _3808 = _3802;
        _3809 = _3799;
        _3810 = _3800;
        _3811 = _3801;
        _3812 = _3798;
        _3813 = _3797;
        _3814 = _3536;
        _3815 = _3537;
        _3816 = _3538;
        _3817 = 0.0f;
        _3818 = 0.0f;
        _3819 = 0.0f;
      }
    }
    _3821 = __3__36__0__0__g_sceneShadowColor.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3826 = float(_3821.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3827 = float(_3821.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3828 = float(_3821.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1670) {
      _3832 = __3__36__0__0__g_sceneNormal.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3848 = min(1.0f, ((((float)((uint)((uint)(_3832.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3849 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3832.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3850 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3832.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3852 = rsqrt(dot(float3(_3848, _3849, _3850), float3(_3848, _3849, _3850)));  // [sem: invLength]
      _3860 = (half)(half(_3852 * _3848));
      _3861 = (half)(half(_3852 * _3849));
      _3862 = (half)(half(_3852 * _3850));
    } else {
      _3860 = _523;
      _3861 = _524;
      _3862 = _525;
    }
    _3864 = _sunDirection.y;
    _3865 = (_3864 > 0.0f);
    bool __branch_chain_3859;
    if (_3865) {
      __branch_chain_3859 = true;
    } else {
      _3868 = _moonDirection.y;
      if (_3864 > _3868) {
        __branch_chain_3859 = true;
      } else {
        __branch_chain_3859 = false;
      }
    }
    if (__branch_chain_3859) {
      _3871 = _sunDirection.x;
      _3872 = _sunDirection.z;
      _3877 = _3871;
      _3878 = _3864;
      _3879 = _3872;
    } else {
      _3874 = _moonDirection.x;
      _3875 = _moonDirection.z;
      _3877 = _3874;
      _3878 = _3868;
      _3879 = _3875;
    }
    bool __defer_3876_3884 = false;
    if (_3865) {
      __defer_3876_3884 = true;
    } else {
      _3882 = _moonDirection.y;
      if (_3864 > _3882) {
        __defer_3876_3884 = true;
      } else {
        _3920 = _precomputedAmbient7.w;
        _3922 = _underwaterLightExtinction;
        if (!(_3922 == 0.0f)) {
          _3926 = _atmosphereSeaBaseline;
          _3928 = _viewPos.y;
          _3929 = _underwaterExtinctionStartDepth;
          _3932 = _underwaterExtinctionEndDepth;
          _3937 = saturate(((_3926 - _3929) - _3928) / (_3932 - _3929));  // [sem: expr_sat]
        } else {
          _3937 = 0.0f;  // [sem: expr_sat]
        }
        _3939 = _underwatertExtinctionScale.x;
        _3944 = _exposure0.x;
        _3946 = _inverseExposureBoostMax;
        _3952 = _moonDirection.x;
        _3953 = _moonDirection.z;
        _3954 = _sunDirection.x;
        _3955 = _sunDirection.z;
        _3961 = ((exp2(((-0.0f - ((_3922 * _3937) * _3939)) / min(_3946, max(1.0f, _3944))) * 1.442695f) * _3920) * (0.5f - (dot(float3(_3954, _3864, _3955), float3(_3952, _3882, _3953)) * 0.5f)));
      }
    }
    if (__defer_3876_3884) {
      _3886 = _precomputedAmbient7.y;
      _3888 = _underwaterLightExtinction;
      if (!(_3888 == 0.0f)) {
        _3892 = _atmosphereSeaBaseline;
        _3894 = _viewPos.y;
        _3895 = _underwaterExtinctionStartDepth;
        _3898 = _underwaterExtinctionEndDepth;
        _3903 = saturate(((_3892 - _3895) - _3894) / (_3898 - _3895));  // [sem: expr_sat]
      } else {
        _3903 = 0.0f;  // [sem: expr_sat]
      }
      _3905 = _underwatertExtinctionScale.x;
      _3910 = _exposure0.x;
      _3912 = _inverseExposureBoostMax;
      _3961 = (exp2(((-0.0f - ((_3888 * _3903) * _3905)) / min(_3912, max(1.0f, _3910))) * 1.442695f) * _3886);
    }
    _3963 = _earthRadius;
    _3965 = _viewPos.x;
    _3966 = _viewPos.y;
    _3967 = _viewPos.z;
    _3968 = _3965 + _1074;
    _3969 = _3966 + _1075;
    _3970 = _3969 + _3963;
    _3971 = _3967 + _1076;
    _3977 = sqrt(((_3968 * _3968) + (_3970 * _3970)) + (_3971 * _3971));
    _3982 = dot(float3((_3968 / _3977), (_3970 / _3977), (_3971 / _3977)), float3(_3877, _3878, _3879));
    _3984 = _atmosphereThickness;
    _3988 = min(max(((_3977 - _3963) / _3984), 16.0f), (_3984 + -16.0f));
    _3996 = max(_3988, 0.0f);
    _4003 = (-0.0f - sqrt((_3996 + (_3963 * 2.0f)) * _3996)) / (_3996 + _3963);
    if (_3982 > _4003) {
      _4026 = ((exp2(log2(saturate((_3982 - _4003) / (1.0f - _4003))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4026 = ((exp2(log2(saturate((_4003 - _3982) / (_4003 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4031 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3988 + -16.0f) / (_3984 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4026), 0.0f);
    _4035 = _rayleighScatteringColor;
    _4048 = _mieAerosolDensity;
    _4049 = _mieAerosolAbsorption;
    _4053 = ((_4031.y * 2e-05f) * _4048) * (_4049 + 1.0f);
    _4055 = _ozoneRatio;
    _4071 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4035)) >> 16) & 255)))) * 1.9607843e-07f) + (_4055 * 2.0556001e-06f)) * _4031.x) + _4053) * -1.442695f);
    _4072 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4035)) >> 8) & 255)))) * 1.9607843e-07f) + (_4055 * 4.9788005e-06f)) * _4031.x) + _4053) * -1.442695f);
    _4073 = exp2(((((_4055 * 2.1360002e-07f) + (((float)((uint)((uint)(_4035 & 255)))) * 1.9607843e-07f)) * _4031.x) + _4053) * -1.442695f);
    _4089 = sqrt(_2625);
    _4091 = _cloudAltitude;
    _4097 = (_4091 - (max(((_4089 * _4089) + -400000.0f), 0.0f) * 1e-06f)) - _3966;
    _4105 = _cloudThickness;
    _4109 = (_4105 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3878 > 0.0f))) - (int)((int)(uint)((int)(_3878 < 0.0f)))))) * 0.5f))) + _4097;
    if (_1075 < _4097) {
      _4112 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3877, _3878, _3879));
      _4118 = select((abs(_4112) < 1e-08f), 1e+08f, ((_4109 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1074, _1075, _1076))) / _4112));
      _4124 = ((_4118 * _3877) + _1074);
      _4125 = _4109;
      _4126 = ((_4118 * _3879) + _1076);
    } else {
      _4124 = _1074;
      _4125 = _1075;
      _4126 = _1076;
    }
    _4137 = _cloudScatteringCoefficient;
    _4138 = _distanceScale;
    _4146 = saturate(abs(_3878) * 4.0f);  // [sem: expr_sat]
    _4148 = (_4146 * _4146) * exp2(((_4138 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4124 * 5e-05f) + 0.5f), ((_4125 - _4097) / _4105), ((_4126 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4137 / _4138));
    _4155 = ((1.0f - _4148) * saturate(((_1075 - _4105) - _4097) * 0.1f)) + _4148;
    _4156 = _4155 * (((_4072 * 0.33951f) + (_4071 * 0.61312f)) + (_4073 * 0.04737f));
    _4157 = _4155 * (((_4072 * 0.91636f) + (_4071 * 0.0702f)) + (_4073 * 0.01345f));
    _4158 = _4155 * (((_4072 * 0.10958f) + (_4071 * 0.02062f)) + (_4073 * 0.8698f));
    _4175 = _lightingParams.x;
    _4177 = _renderParams2.w;
    _4178 = float(_3809);
    _4179 = float(_3810);
    _4180 = float(_3811);
    if (!_2564) {
      _4186 = and(_187, ((uint)((int)(_1599) + (int)(-105)) < (uint)2));
    } else {
      _4186 = true;
    }
    _4188 = float(max(0.010002136h, _3812));
    _4189 = float(_3813);
    _4192 = (_1599 == 107);
    _4195 = or(_1664, or(((uint)((int)(_1599) + (int)(-11)) < (uint)9), or(_4192, _4186)));
    if (or((_1706 == 26), or((_1599 == 105), (_1599 == 28)))) {
      _4206 = true;
      _4208 = _4206;
      _4209 = _4192;
    } else {
      _4203 = (_1599 == 106);
      if (!(_1599 == 19)) {
        _4206 = _4203;
        _4208 = _4206;
        _4209 = _4192;
      } else {
        _4208 = _4203;
        _4209 = true;
      }
    }
    _4216 = float(_3860);
    _4217 = float(_3861);
    _4218 = float(_3862);
    _4220 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1599 == 97) {
      _4232 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4220.x)) >> 2)))) * 0.015873017f);
      _4233 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4220.x) & 2)))) >> 1) + (int)(97));
      _4234 = 0.0f;
      _4235 = 0.0f;
      _4236 = 0.0f;
      _4237 = 0.0f;
    } else {
      _4232 = select(_4195, _4189, 0.0f);
      _4233 = _1599;
      _4234 = _1149;
      _4235 = _1150;
      _4236 = _1151;
      _4237 = _1152;
    }
    _4240 = (_4233 == 40);
    _4244 = float(saturate(_207));
    _4245 = _4244 * _4244;
    _4246 = _4245 * _4245;
    _4247 = _4246 * _4246;
    _4249 = _bufferSizeAndInvSize.z;
    _4250 = _bufferSizeAndInvSize.w;
    _4258 = ((_4247 * _4247) * select(or(or(_2369, or(_4208, _4209)), _4240), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4249 * _106), (_4250 * _107)), 0.0f))).y);
    _4263 = _4216 - (_4258 * _4216);
    _4264 = (_4258 * (1.0f - _4217)) + _4217;
    _4265 = _4218 - (_4258 * _4218);
    _4267 = rsqrt(dot(float3(_4263, _4264, _4265), float3(_4263, _4264, _4265)));  // [sem: invLength]
    _4268 = _4263 * _4267;
    _4269 = _4264 * _4267;
    _4270 = _4265 * _4267;
    _4271 = (_4233 == 37);
    if (!_4271) {
      _4275 = select(or(_4195, (_4233 == 54)), 0.0f, _4189);
      if ((_4233 & -5) == 51) {
        _4284 = _4275;
        _4285 = saturate(((_4179 + _4178) + _4180) * 1.2f);  // [sem: expr_sat]
      } else {
        _4284 = _4275;
        _4285 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4284 = 0.0f;
      _4285 = 1.0f;  // [sem: expr_sat]
    }
    _4291 = (0.7f / min(max(max(max(_4178, _4179), _4180), 0.01f), 0.7f)) * _4285;
    _4301 = (((_4291 * _4178) + -0.04f) * _4284) + 0.04f;
    _4302 = (((_4291 * _4179) + -0.04f) * _4284) + 0.04f;
    _4303 = (((_4291 * _4180) + -0.04f) * _4284) + 0.04f;
    _4304 = float(_3812);
    _4305 = _4233 & -2;
    _4306 = (_4305 == 64);
    _4309 = ((((int)(uint)(_4306)) & _3283) == 0);
    if (_4309) {
      _4322 = saturate(exp2((_4304 * _4304) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4312 = _cavityParams.z;
      _4322 = select((_4312 > 0.0f), select(_188, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _4323 = select(_3303, 1.0f, _4322);
    if (_4306) {
      _4329 = (_4323 * _4301);
      _4330 = (_4323 * _4302);
      _4331 = (_4323 * _4303);
    } else {
      _4329 = _4301;
      _4330 = _4302;
      _4331 = _4303;
    }
    _4332 = _4188 * _4188;
    _4333 = _4332 * _4332;
    _4335 = ((uint)((int)(_4233) + (int)(-97)) < (uint)2);
    _4337 = select(_4335, 0.5f, (_4188 * 0.60009766f));
    _4338 = _4337 * _4337;
    _4339 = _4338 * _4338;
    _4341 = (_4233 == 98);
    bool __defer_4328_4354 = false;
    if (!or(_4341, (_4305 == 96))) {
      if ((uint)((int)(_4233) + (int)(-105)) < (uint)2) {
        _4355 = _187;
        __defer_4328_4354 = true;
      } else {
        if ((uint)_4233 > (uint)11) {
          if (!or(((uint)_4233 < (uint)21), (_4233 == 107))) {
            _4355 = false;
            __defer_4328_4354 = true;
          } else {
            _4358 = false;
            _4359 = true;
          }
        } else {
          if (!(_4233 == 6)) {
            _4355 = false;
            __defer_4328_4354 = true;
          } else {
            _4358 = false;
            _4359 = true;
          }
        }
      }
    } else {
      _4355 = true;
      __defer_4328_4354 = true;
    }
    if (__defer_4328_4354) {
      _4358 = _4355;
      _4359 = (_4233 == 7);
    }
    _4364 = exp2(log2(float(_3821.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4357;
    if (_3865) {
      __branch_chain_4357 = true;
    } else {
      _4367 = _moonDirection.y;
      if (_3864 > _4367) {
        __branch_chain_4357 = true;
      } else {
        __branch_chain_4357 = false;
      }
    }
    if (__branch_chain_4357) {
      _4370 = _sunDirection.x;
      _4371 = _sunDirection.z;
      _4376 = _4370;
      _4377 = _3864;
      _4378 = _4371;
    } else {
      _4373 = _moonDirection.x;
      _4374 = _moonDirection.z;
      _4376 = _4373;
      _4377 = _4367;
      _4378 = _4374;
    }
    _4379 = _4175 * _3961;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4156/_4157/_4158 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4380 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4156 * _4379) : ((((_4156 * 0.61312f) + (_4157 * 0.33951f)) + (_4158 * 0.04737f)) * _4379);
    _4381 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4157 * _4379) : ((((_4156 * 0.0702f) + (_4157 * 0.91636f)) + (_4158 * 0.01345f)) * _4379);
    _4382 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4158 * _4379) : ((((_4156 * 0.02062f) + (_4157 * 0.10958f)) + (_4158 * 0.8698f)) * _4379);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4383 = _4376 - _1079;
    _4384 = _4377 - _1080;
    _4385 = _4378 - _1081;
    _4387 = rsqrt(dot(float3(_4383, _4384, _4385), float3(_4383, _4384, _4385)));  // [sem: invLength]
    _4388 = _4387 * _4383;
    _4389 = _4387 * _4384;
    _4390 = _4387 * _4385;
    _4391 = dot(float3(float(select(_1664, _206, _3860)), float(select(_1664, _207, _3861)), float(select(_1664, _208, _3862))), float3(_4376, _4377, _4378));
    _4392 = dot(float3(_4268, _4269, _4270), float3(_4376, _4377, _4378));
    _4394 = saturate(dot(float3(_4268, _4269, _4270), float3(_1710, _1711, _1712)));  // [sem: expr_sat]
    _4396 = saturate(dot(float3(_4268, _4269, _4270), float3(_4388, _4389, _4390)));  // [sem: expr_sat]
    _4397 = dot(float3(_1710, _1711, _1712), float3(_4388, _4389, _4390));
    _4399 = saturate(dot(float3(_4376, _4377, _4378), float3(_4388, _4389, _4390)));  // [sem: expr_sat]
    _4400 = (_4305 == 66);
    _4401 = (_4233 == 52);
    _4402 = or(_4401, _4400);
    bool __defer_4375_4726 = false;
    if (_4402) {
      _4404 = max(0.05f, _4188);
      _4406 = _bevelParams.y;
      if (_4401) {
        _4410 = _globalLightParams.z;
        _4414 = _globalLightParams.w;
        _4419 = (((asfloat(_4410) * _4188) + _4406) + (asfloat(_4414) * float(_278)));
      } else {
        _4419 = _4406;
      }
      _4433 = _2628 + 1.0f;
      _4437 = (_1594 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4442 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1074, _1075, _1076), float3(((_1598 * _3306) - (_1597 * _3307)), ((_1596 * _3307) - (_1598 * _3305)), ((_1597 * _3305) - (_1596 * _3306)))) * 2.0f) / _4433) * _4437), (((dot(float3(_1074, _1075, _1076), float3(_1596, _1597, _1598)) * 0.5f) / _4433) * _4437)), 0.0f);
      _4449 = saturate((_4188 * 2.0f) + (_1594 * 0.5f));  // [sem: expr_sat]
      _4450 = _4442.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4451 = _4442.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4452 = _4442.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4463 = dot(float3(_1596, _1597, _1598), float3(_4376, _4377, _4378));
      _4464 = dot(float3(_1596, _1597, _1598), float3(_1710, _1711, _1712));
      _4470 = cos(abs(asin(_4464) - asin(_4463)) * 0.5f);
      _4474 = _4376 - (_4463 * _1596);
      _4475 = _4377 - (_4463 * _1597);
      _4476 = _4378 - (_4463 * _1598);
      _4480 = _1710 - (_4464 * _1596);
      _4481 = _1711 - (_4464 * _1597);
      _4482 = _1712 - (_4464 * _1598);
      // [sem: invLength]
      _4489 = rsqrt((dot(float3(_4480, _4481, _4482), float3(_4480, _4481, _4482)) * dot(float3(_4474, _4475, _4476), float3(_4474, _4475, _4476))) + 0.0001f) * dot(float3(_4474, _4475, _4476), float3(_4480, _4481, _4482));
      _4493 = sqrt(saturate((_4489 * 0.5f) + 0.5f));
      _4498 = _debugNormal.x;
      _4500 = _debugNormal.y;
      _4502 = _4404 * _4404;
      _4504 = _globalLightParams.y;
      _4509 = _variableRateShadingParams.z;
      _4511 = saturate(_4509 * _4502);  // [sem: expr_sat]
      _4512 = _variableRateShadingParams.w;
      _4514 = saturate(_4512 * _4502);  // [sem: expr_sat]
      _4515 = _4404 * 0.4f;
      _4516 = log2(_4178);
      _4517 = log2(_4179);
      _4518 = log2(_4180);
      _4522 = _4464 + _4463;
      _4523 = _4522 - (_4498 * _4419);
      _4524 = _4493 * 1.4142135f;
      _4525 = saturate(asfloat(_4504) * _4502) * _4524;
      _4527 = (_4523 * _4523) * -0.5f;
      _4533 = exp2((_4527 / (_4525 * _4525)) * 1.442695f) / (_4525 * 2.5066283f);
      _4539 = 1.0f - sqrt(saturate((dot(float3(_1710, _1711, _1712), float3(_4376, _4377, _4378)) * 0.5f) + 0.5f));
      _4540 = _4539 * _4539;
      _4546 = (_4493 * 0.25f) * (((_4540 * _4540) * (_4539 * 0.9534794f)) + 0.046520565f);
      if (_4233 == 66) {
        _4549 = (_4515 * _4515) * _4524;
        _4561 = (((exp2((_4527 / (_4549 * _4549)) * 1.442695f) / (_4549 * 2.5066283f)) + _4533) * _4546);
      } else {
        _4561 = (_4546 * _4533);
      }
      _4565 = _4522 - _4419;
      _4574 = 1.0f / ((1.19f / _4470) + (_4470 * 0.36f));
      _4579 = ((_4574 * (0.6f - (_4489 * 0.8f))) + 1.0f) * _4493;
      _4585 = 1.0f - (sqrt(saturate(1.0f - (_4579 * _4579))) * _4470);
      _4586 = _4585 * _4585;
      _4590 = 0.9534794f - ((_4586 * _4586) * (_4585 * 0.9534794f));
      _4591 = _4574 * _4579;
      _4596 = (sqrt(1.0f - (_4591 * _4591)) * 0.5f) / _4470;
      _4608 = ((_4590 * _4590) * (exp2((((_4565 * _4565) * -0.5f) / (_4511 * _4511)) * 1.442695f) / (_4511 * 2.5066283f))) * exp2(-5.741926f - (_4489 * 5.265837f));
      _4612 = _4522 - (_4500 * _4419);
      _4622 = 1.0f - (_4470 * 0.5f);
      _4623 = _4622 * _4622;
      _4627 = (_4623 * _4623) * (0.9534794f - (_4470 * 0.4767397f));
      _4629 = 0.9534794f - _4627;
      _4630 = 0.8f / _4470;
      _4646 = (((_4629 * _4629) * (_4627 + 0.046520565f)) * (exp2((((_4612 * _4612) * -0.5f) / (_4514 * _4514)) * 1.442695f) / (_4514 * 2.5066283f))) * exp2((_4489 * 24.525816f) + -24.208424f);
      _4653 = saturate(_4392);  // [sem: _4392_sat]
      _4663 = -0.0f - _4653;
      _4674 = saturate((_4392 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4679 = max(0.001f, dot(float3(_4178, _4179, _4180), float3(0.3f, 0.59f, 0.11f)));
      _4698 = ((((1.0f - abs(_4392)) - _4674) * 0.33f) + _4674) * 0.07957747f;
      _4700 = (exp2(log2(_4178 / _4679) * (1.0f - _3826)) * _4698) * sqrt(_4178);
      _4702 = (exp2(log2(_4179 / _4679) * (1.0f - _3827)) * _4698) * sqrt(_4179);
      _4704 = (exp2(log2(_4180 / _4679) * (1.0f - _3828)) * _4698) * sqrt(_4180);
      _4711 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4646 * exp2(log2(exp2(_4516)) * _4630)) + (_4608 * exp2(_4596 * _4516))) * _4663)))));
      _4712 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4646 * exp2(log2(exp2(_4517)) * _4630)) + (_4608 * exp2(_4596 * _4517))) * _4663)))));
      _4713 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4646 * exp2(log2(exp2(_4518)) * _4630)) + (_4608 * exp2(_4596 * _4518))) * _4663)))));
      _4723 = -0.0f - min(0.0f, ((_3826 * 0.31830987f) * min(0.0f, (-0.0f - ((_4561 * (lerp(_4450, 1.0f, _4449))) * _4653)))));
      _4724 = -0.0f - min(0.0f, ((_3827 * 0.31830987f) * min(0.0f, (-0.0f - ((_4561 * (lerp(_4451, 1.0f, _4449))) * _4653)))));
      _4725 = -0.0f - min(0.0f, ((_3828 * 0.31830987f) * min(0.0f, (-0.0f - ((_4561 * (lerp(_4452, 1.0f, _4449))) * _4653)))));
      if (!_4400) {
        _4727 = _4711;
        _4728 = _4712;
        _4729 = _4713;
        _4730 = _4723;
        _4731 = _4724;
        _4732 = _4725;
        _4733 = _4700;
        _4734 = _4702;
        _4735 = _4704;
        __defer_4375_4726 = true;
      } else {
        _5191 = _4397;
        _5192 = _4396;
        _5193 = _4711;
        _5194 = _4712;
        _5195 = _4713;
        _5196 = _4723;
        _5197 = _4724;
        _5198 = _4725;
        _5199 = _4700;
        _5200 = _4702;
        _5201 = _4704;
      }
    } else {
      _4727 = 0.0f;
      _4728 = 0.0f;
      _4729 = 0.0f;
      _4730 = 0.0f;
      _4731 = 0.0f;
      _4732 = 0.0f;
      _4733 = 0.0f;
      _4734 = 0.0f;
      _4735 = 0.0f;
      __defer_4375_4726 = true;
    }
    if (__defer_4375_4726) {
      if (!_4401) {
        _4737 = (_4233 == 33);
        _4738 = (_4233 == 53);
        _4739 = or(_4737, _4738);
        bool __defer_4736_4906 = false;
        if (_4739) {
          _4746 = _effectiveMetallicForVelvet;
          _4754 = (saturate(_4391) * 0.31830987f) * (((saturate(1.0f - _4746) + -1.0f) * _4237) + 1.0f);
          _4760 = max(dot(float3(_4178, _4179, _4180), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4761 = sqrt(_4178);
          _4762 = sqrt(_4179);
          _4763 = sqrt(_4180);
          _4764 = _4761 - _4760;
          _4765 = _4762 - _4760;
          _4766 = _4763 - _4760;
          _4773 = saturate(1.0f - (pow(_4394, 4.0f)));  // [sem: expr_sat]
          _4786 = (((_4765 * _4234) + _4760) + ((_4765 * (_4237 - _4234)) * _4773)) * _4235;
          _4789 = saturate(1.0f - saturate(_4397));  // [sem: expr_sat]
          _4790 = _4789 * _4789;
          _4792 = (_4790 * _4790) * _4789;
          _4795 = _4792 * saturate(_4786 * 50.0f);
          _4796 = 1.0f - _4792;
          _4797 = _4796 * _4235;
          _4801 = (_4797 * (((_4764 * _4234) + _4760) + (_4773 * (_4764 * (_4237 - _4234))))) + _4795;
          _4802 = (_4796 * _4786) + _4795;
          _4803 = (_4797 * (((_4766 * _4234) + _4760) + ((_4766 * (_4237 - _4234)) * _4773))) + _4795;
          _4804 = min(_4396, 0.9999f);
          _4805 = _4804 * _4804;
          _4806 = 1.0f - _4805;
          _4818 = (((exp2(((-0.0f - _4805) / (_4806 * _4333)) * 1.442695f) * 4.0f) / (_4806 * _4806)) + 1.0f) / ((_4333 * 12.566371f) + 3.1415927f);
          _4822 = ((_4394 + _4392) - (_4394 * _4392)) * 4.0f;
          _4826 = (_4801 * _4818) / _4822;
          _4827 = (_4802 * _4818) / _4822;
          _4828 = (_4803 * _4818) / _4822;
          _4829 = 1.0f - _4332;
          _4841 = (((_4396 * _4333) - _4396) * _4396) + 1.0f;
          _4845 = (_4333 / ((_4841 * _4841) * 3.1415927f)) * (0.5f / ((((_4394 * _4829) + _4332) * _4391) + (_4394 * ((_4391 * _4829) + _4332))));
          _4861 = saturate(_4392);  // [sem: _4392_sat]
          _4866 = (_4236 * 1.5f) + 2.5f;
          _4867 = _4866 * _4866;
          _4877 = (max(0.0f, (0.3f - _4391)) * 0.25f) * ((exp2(_4867 * -0.48089835f) * 3.0f) + exp2(_4867 * -1.442695f));
          _4902 = (((1.0f - _4237) * 0.4774648f) * saturate(_4236)) * saturate((pow(_4396, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4391))) * 3.0f));
          _4907 = (_4902 * _4761);
          _4908 = (_4902 * _4762);
          _4909 = (_4902 * _4763);
          _4910 = ((((max((_4845 * _4801), 0.0f) - _4826) * _4234) + _4826) * _4861);
          _4911 = ((((max((_4845 * _4802), 0.0f) - _4827) * _4234) + _4827) * _4861);
          _4912 = ((((max((_4845 * _4803), 0.0f) - _4828) * _4234) + _4828) * _4861);
          _4913 = (((_4761 * _3826) * _4877) + _4754);
          _4914 = (((_4762 * _3827) * _4877) + _4754);
          _4915 = (((_4763 * _3828) * _4877) + _4754);
          __defer_4736_4906 = true;
        } else {
          if (or((_4391 > 0.0f), (_4392 > 0.0f))) {
            _4907 = 0.0f;
            _4908 = 0.0f;
            _4909 = 0.0f;
            _4910 = 0.0f;
            _4911 = 0.0f;
            _4912 = 0.0f;
            _4913 = 0.0f;
            _4914 = 0.0f;
            _4915 = 0.0f;
            __defer_4736_4906 = true;
          } else {
            _5191 = _4397;
            _5192 = _4396;
            _5193 = _4727;
            _5194 = _4728;
            _5195 = _4729;
            _5196 = _4730;
            _5197 = _4731;
            _5198 = _4732;
            _5199 = _4733;
            _5200 = _4734;
            _5201 = _4735;
          }
        }
        if (__defer_4736_4906) {
          if (!_4737) {
            bool __defer_4916_5078 = false;
            if (_4738) {
              _5079 = _4730;
              _5080 = _4731;
              _5081 = _4732;
              _5082 = _4733;
              _5083 = _4734;
              _5084 = _4735;
              __defer_4916_5078 = true;
            } else {
              _4918 = saturate(_4391);  // [sem: _4391_sat]
              _4919 = 1.0f - _4333;
              _4920 = 1.0f - _4399;
              _4921 = _4920 * _4920;
              _4924 = ((_4921 * _4921) * _4920) + _4399;
              _4925 = 1.0f - _4918;
              _4926 = _4925 * _4925;
              _4931 = 1.0f - _4394;
              _4932 = _4931 * _4931;
              _4959 = (_4918 * 0.31830987f) * ((((_4399 * ((((_4919 * 34.5f) + -59.0f) * _4919) + 24.5f)) * exp2(-0.0f - (max(((_4919 * 73.2f) + -21.2f), 8.9f) * sqrt(_4396)))) + _4924) + ((((1.0f - ((_4926 * _4926) * (_4925 * 0.75f))) * (1.0f - ((_4932 * _4932) * (_4931 * 0.75f)))) - _4924) * saturate((_4919 * 2.2f) + -0.5f)));
              _4962 = saturate(1.0f - saturate(_4397));  // [sem: expr_sat]
              _4963 = _4962 * _4962;
              _4965 = (_4963 * _4963) * _4962;
              _4968 = _4965 * saturate(_4330 * 50.0f);
              _4969 = 1.0f - _4965;
              _4973 = (_4969 * _4329) + _4968;
              _4974 = (_4969 * _4330) + _4968;
              _4975 = (_4969 * _4331) + _4968;
              if (!(_4233 == 29)) {
                _4977 = saturate(_4392);  // [sem: _4392_sat]
                _4978 = 1.0f - _4332;
                _4990 = (((_4396 * _4333) - _4396) * _4396) + 1.0f;
                _4994 = (_4333 / ((_4990 * _4990) * 3.1415927f)) * (0.5f / ((((_4394 * _4978) + _4332) * _4392) + (_4394 * ((_4392 * _4978) + _4332))));
                _5005 = (max((_4994 * _4973), 0.0f) * _4977);
                _5006 = (max((_4994 * _4974), 0.0f) * _4977);
                _5007 = (max((_4994 * _4975), 0.0f) * _4977);
              } else {
                _5005 = 0.0f;
                _5006 = 0.0f;
                _5007 = 0.0f;
              }
              bool __defer_5004_5050 = false;
              bool __defer_5004_5045 = false;
              if (_4306) {
                if (_4233 == 65) {
                  _5051 = _5005;
                  _5052 = _5006;
                  _5053 = _5007;
                  __defer_5004_5050 = true;
                } else {
                  _5015 = 1.0f - _4338;
                  _5027 = (((_4396 * _4339) - _4396) * _4396) + 1.0f;
                  _5031 = (_4339 / ((_5027 * _5027) * 3.1415927f)) * (0.5f / ((((_4394 * _5015) + _4338) * _4392) + (_4394 * ((_4392 * _5015) + _4338))));
                  _5038 = saturate(_4392) * 0.39990234f;
                  _5046 = ((max((_5031 * _4973), 0.0f) * _5038) + (_5005 * 0.60009766f));
                  _5047 = ((max((_5031 * _4974), 0.0f) * _5038) + (_5006 * 0.60009766f));
                  _5048 = ((max((_5031 * _4975), 0.0f) * _5038) + (_5007 * 0.60009766f));
                  __defer_5004_5045 = true;
                }
              } else {
                _5046 = _5005;
                _5047 = _5006;
                _5048 = _5007;
                __defer_5004_5045 = true;
              }
              if (__defer_5004_5045) {
                if (_4233 == 65) {
                  _5051 = _5046;
                  _5052 = _5047;
                  _5053 = _5048;
                  __defer_5004_5050 = true;
                } else {
                  _5079 = _5046;
                  _5080 = _5047;
                  _5081 = _5048;
                  _5082 = _4959;
                  _5083 = _4959;
                  _5084 = _4959;
                  __defer_4916_5078 = true;
                }
              }
              if (__defer_5004_5050) {
                _5055 = _exposure2.x;
                _5056 = max(1e-06f, _5055);
                _5065 = ((_4918 * 50.265484f) * (pow(_4394, 16.0f))) / (((_5056 * _5056) * 1e+06f) + 1.0f);
                _5152 = ((((_5065 * _4178) - _4959) * _4232) + _4959);
                _5153 = ((((_5065 * _4179) - _4959) * _4232) + _4959);
                _5154 = ((((_5065 * _4180) - _4959) * _4232) + _4959);
                _5155 = _4397;
                _5156 = _4396;
                _5157 = _5051;
                _5158 = _5052;
                _5159 = _5053;
              }
            }
            if (__defer_4916_5078) {
              if (or(_4271, (_4233 == 54))) {
                _5089 = dot(float3(_1710, _1711, _1712), float3(_4268, _4269, _4270)) * 2.0f;
                _5093 = _1710 - (_5089 * _4268);
                _5094 = _1711 - (_5089 * _4269);
                _5095 = _1712 - (_5089 * _4270);
                _5096 = _4376 - _5093;
                _5097 = _4377 - _5094;
                _5098 = _4378 - _5095;
                _5100 = rsqrt(dot(float3(_5096, _5097, _5098), float3(_5096, _5097, _5098)));  // [sem: invLength]
                _5101 = _5096 * _5100;
                _5102 = _5097 * _5100;
                _5103 = _5098 * _5100;
                _5104 = -0.0f - _5093;
                _5105 = -0.0f - _5094;
                _5106 = -0.0f - _5095;
                _5108 = saturate(dot(float3(_4268, _4269, _4270), float3(_5104, _5105, _5106)));  // [sem: expr_sat]
                _5110 = saturate(dot(float3(_4268, _4269, _4270), float3(_5101, _5102, _5103)));  // [sem: expr_sat]
                _5112 = saturate(_4392);  // [sem: _4392_sat]
                _5123 = 1.0f - ((_5110 * _5110) * 0.9f);
                _5126 = (0.03183099f / (_5123 * _5123)) * (0.5f / ((((_5108 * 0.9f) + 0.1f) * _4392) + (_5108 * ((_4392 * 0.9f) + 0.1f))));
                _5152 = _5082;
                _5153 = _5083;
                _5154 = _5084;
                _5155 = dot(float3(_5104, _5105, _5106), float3(_5101, _5102, _5103));
                _5156 = _5110;
                _5157 = (((float(half(max((_5126 * _4178), 0.0f) * _5112)) - _5079) * 0.875f) + _5079);
                _5158 = (((float(half(max((_5126 * _4179), 0.0f) * _5112)) - _5080) * 0.875f) + _5080);
                _5159 = (((float(half(max((_5126 * _4180), 0.0f) * _5112)) - _5081) * 0.875f) + _5081);
              } else {
                _5152 = _5082;
                _5153 = _5083;
                _5154 = _5084;
                _5155 = _4397;
                _5156 = _4396;
                _5157 = _5079;
                _5158 = _5080;
                _5159 = _5081;
              }
            }
          } else {
            _5152 = _4733;
            _5153 = _4734;
            _5154 = _4735;
            _5155 = _4397;
            _5156 = _4396;
            _5157 = _4730;
            _5158 = _4731;
            _5159 = _4732;
          }
          _5181 = select(_4739, _4910, _5157) * _3826;
          _5182 = select(_4739, _4911, _5158) * _3827;
          _5183 = select(_4739, _4912, _5159) * _3828;
          _5191 = _5155;
          _5192 = _5156;
          _5193 = select(_4739, 0.0f, _4727);
          _5194 = select(_4739, 0.0f, _4728);
          _5195 = select(_4739, 0.0f, _4729);
          _5196 = select(_4739, (_5181 + _4907), _5181);
          _5197 = select(_4739, (_5182 + _4908), _5182);
          _5198 = select(_4739, (_5183 + _4909), _5183);
          _5199 = (select(_4739, _4913, (-0.0f - min(-0.0f, (-0.0f - _5152)))) * _3826);
          _5200 = (select(_4739, _4914, (-0.0f - min(-0.0f, (-0.0f - _5153)))) * _3827);
          _5201 = (select(_4739, _4915, (-0.0f - min(-0.0f, (-0.0f - _5154)))) * _3828);
        }
      } else {
        _5191 = _4397;
        _5192 = _4396;
        _5193 = _4727;
        _5194 = _4728;
        _5195 = _4729;
        _5196 = _4730;
        _5197 = _4731;
        _5198 = _4732;
        _5199 = _4733;
        _5200 = _4734;
        _5201 = _4735;
      }
    }
    if (_4359) {
      _5205 = max(0.0f, (0.3f - _4391)) * 0.23190688f;
      _5213 = ((_5205 * _3826) + _5199);
      _5214 = ((_5205 * _3827) + _5200);
      _5215 = ((_5205 * _3828) + _5201);
    } else {
      _5213 = _5199;
      _5214 = _5200;
      _5215 = _5201;
    }
    if (_4240) {
      _5219 = max(0.0f, (0.3f - _4391)) * 0.23190688f;
      _5227 = ((_5219 * _3826) + _5213);
      _5228 = ((_5219 * _3827) + _5214);
      _5229 = ((_5219 * _3828) + _5215);
    } else {
      _5227 = _5213;
      _5228 = _5214;
      _5229 = _5215;
    }
    _5231 = 1.0f - (_5191 * 0.85f);
    bool __defer_5226_5593 = false;
    bool __defer_5226_5580 = false;
    bool __defer_5226_5566 = false;
    if (_4306) {
      _5235 = max(4.0f, _4364);
      _5236 = _5235 * _5235;
      _5238 = exp2(_5236 * -225.4211f);
      _5243 = exp2(_5236 * -29.807749f);
      _5251 = exp2(_5236 * -7.7149463f);
      _5257 = exp2(_5236 * -2.5444357f);
      _5259 = _5257 * 0.007f;
      _5264 = exp2(_5236 * -0.72497237f);
      _5279 = saturate(dot(float3(_4376, _4377, _4378), float3((-0.0f - _3305), (-0.0f - _3306), (-0.0f - _3307))) + 0.3f) * 0.31830987f;
      _5567 = ((_5279 * ((((((_5243 * 0.1f) + (_5238 * 0.233f)) + (_5251 * 0.118f)) + (_5257 * 0.113f)) + (_5264 * 0.358f)) + (exp2(_5236 * -0.19469568f) * 0.078f))) + _5227);
      _5568 = ((_5279 * (((((_5243 * 0.336f) + (_5238 * 0.455f)) + (_5251 * 0.198f)) + _5259) + (_5264 * 0.004f))) + _5228);
      _5569 = ((_5279 * (((_5243 * 0.344f) + (_5238 * 0.649f)) + _5259)) + _5229);
      __defer_5226_5566 = true;
    } else {
      bool __defer_5286_5547 = false;
      if (_4402) {
        _5289 = dot(float3(_4178, _4179, _4180), float3(0.212671f, 0.71516f, 0.072169f)) * _4177;
        _5292 = _5289 + (_1645 - (_5289 * _1645));
        _5299 = (pow(_3826, 1.2f));
        _5300 = (pow(_3827, 1.2f));
        _5301 = (pow(_3828, 1.2f));
        _5307 = saturate(abs(dot(float3(_4376, _4377, _4378), float3(_1596, _1597, _1598))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5316 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5307, _4188, saturate(sqrt(sqrt(_4178)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5319 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5307, _4188, saturate(sqrt(sqrt(_4179)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5322 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5307, _4188, saturate(sqrt(sqrt(_4180)))), 0.0f);
        _5331 = min(0.99f, _5316.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5332 = min(0.99f, _5319.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5333 = min(0.99f, _5322.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5334 = min(0.99f, _5316.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5335 = min(0.99f, _5319.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5336 = min(0.99f, _5322.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5337 = _5331 * _5331;
        _5338 = _5332 * _5332;
        _5339 = _5333 * _5333;
        _5340 = _5334 * _5334;
        _5341 = _5335 * _5335;
        _5342 = _5336 * _5336;
        _5343 = _5340 * _5334;
        _5344 = _5341 * _5335;
        _5345 = _5342 * _5336;
        _5346 = 1.0f - _5337;
        _5347 = 1.0f - _5338;
        _5348 = 1.0f - _5339;
        _5358 = _5346 * _5346;
        _5359 = _5347 * _5347;
        _5360 = _5348 * _5348;
        _5361 = _5358 * _5346;
        _5362 = _5359 * _5347;
        _5363 = _5360 * _5348;
        _5371 = min(max(_4188, 0.18f), 0.6f);
        _5372 = _5371 * _5371;
        _5373 = _5372 * 0.25f;
        _5374 = _5372 * 4.0f;
        _5376 = (_5332 + _5331) + _5333;
        _5377 = _5331 / _5376;
        _5378 = _5332 / _5376;
        _5379 = _5333 / _5376;
        _5380 = dot(float3(_5372, _5373, _5374), float3(_5377, _5378, _5379));
        _5381 = _5380 * _5380;
        _5385 = (asin(min(max(dot(float3(_1596, _1597, _1598), float3(_1710, _1711, _1712)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1596, _1597, _1598), float3(_4376, _4377, _4378)), -1.0f), 1.0f))) * 0.5f;
        _5386 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5377, _5378, _5379));
        _5396 = _5386 * _5386;
        _5419 = (_5335 + _5334) + _5336;
        _5423 = dot(float3(_5372, _5373, _5374), float3((_5334 / _5419), (_5335 / _5419), (_5336 / _5419)));
        _5427 = sqrt((_5423 * _5423) + (_5381 * 2.0f));
        _5445 = (_5423 * 3.0f) + (_5380 * 2.0f);
        _5452 = (((_5343 + _5334) * ((_5337 * 0.7f) + 1.0f)) * _5427) / ((_5445 * _5343) + _5334);
        _5453 = (((_5344 + _5335) * ((_5338 * 0.7f) + 1.0f)) * _5427) / ((_5445 * _5344) + _5335);
        _5454 = (((_5345 + _5336) * ((_5339 * 0.7f) + 1.0f)) * _5427) / ((_5445 * _5345) + _5336);
        _5458 = _5385 - (((_5396 * (((_5337 * 4.0f) * _5340) + (_5358 * 2.0f))) * (1.0f - ((_5340 * 2.0f) / _5358))) / _5361);
        _5465 = _5385 - (((_5396 * (((_5338 * 4.0f) * _5341) + (_5359 * 2.0f))) * (1.0f - ((_5341 * 2.0f) / _5359))) / _5362);
        _5472 = _5385 - (((_5396 * (((_5339 * 4.0f) * _5342) + (_5360 * 2.0f))) * (1.0f - ((_5342 * 2.0f) / _5360))) / _5363);
        _5480 = (1.0f - _1594) * 2.1f;
        _5501 = (_1594 * 0.31830987f) * saturate(_4391);
        _5548 = _5299;
        _5549 = _5300;
        _5550 = _5301;
        _5551 = (((_5292 * _4380) * _5299) * ((((((_5343 * _5337) / _5361) + ((_5334 * _5337) / _5346)) * _5480) * exp2((((_5458 * _5458) * -0.5f) / ((_5452 * _5452) + _5381)) * 1.442695f)) + _5193));
        _5552 = (((_5292 * _4381) * _5300) * ((((((_5344 * _5338) / _5362) + ((_5335 * _5338) / _5347)) * _5480) * exp2((((_5465 * _5465) * -0.5f) / ((_5453 * _5453) + _5381)) * 1.442695f)) + _5194));
        _5553 = (((_5292 * _4382) * _5301) * ((((((_5345 * _5339) / _5363) + ((_5336 * _5339) / _5348)) * _5480) * exp2((((_5472 * _5472) * -0.5f) / ((_5454 * _5454) + _5381)) * 1.442695f)) + _5195));
        _5554 = (_5501 * _5299);
        _5555 = (_5501 * _5300);
        _5556 = (_5501 * _5301);
        __defer_5286_5547 = true;
      } else {
        if (_4358) {
          if (_4233 == 97) {
            _5594 = ((_5196 * _4380) * _3826);
            _5595 = ((_5197 * _4381) * _3827);
            _5596 = ((_5198 * _4382) * _3828);
            _5597 = (_5227 * _4380);
            _5598 = (_5228 * _4381);
            _5599 = (_5229 * _4382);
            _5600 = _5193;
            _5601 = _5194;
            _5602 = _5195;
            _5603 = _3826;
            _5604 = _3827;
            _5605 = _3828;
            __defer_5226_5593 = true;
          } else {
            if ((uint)((int)(_4233) + (int)(-105)) < (uint)2) {
              _5548 = _3826;
              _5549 = _3827;
              _5550 = _3828;
              _5551 = _5193;
              _5552 = _5194;
              _5553 = _5195;
              _5554 = _5227;
              _5555 = _5228;
              _5556 = _5229;
              __defer_5286_5547 = true;
            } else {
              if (!(_4364 >= 999.9f)) {
                _5532 = ((max(0.002f, _4364) * 0.4f) / ((_4232 * 100.0f) + 0.1f));
              } else {
                _5532 = 1000.0f;
              }
              _5533 = _5532 * _5532;
              _5543 = (((_4232 * 0.25f) * (0.022082746f / (_5231 * _5231))) * max(0.0f, (0.3f - _4391))) * ((exp2(_5533 * -0.48089835f) * 3.0f) + exp2(_5533 * -1.442695f));
              _5567 = (_5543 + _5227);
              _5568 = (_5543 + _5228);
              _5569 = (_5543 + _5229);
              __defer_5226_5566 = true;
            }
          }
        } else {
          _5567 = _5227;
          _5568 = _5228;
          _5569 = _5229;
          __defer_5226_5566 = true;
        }
      }
      if (__defer_5286_5547) {
        _5581 = ((_5196 * _4380) * _5548);
        _5582 = ((_5197 * _4381) * _5549);
        _5583 = ((_5198 * _4382) * _5550);
        _5584 = (_5554 * _4380);
        _5585 = (_5555 * _4381);
        _5586 = (_5556 * _4382);
        _5587 = _5551;
        _5588 = _5552;
        _5589 = _5553;
        _5590 = _5548;
        _5591 = _5549;
        _5592 = _5550;
        __defer_5226_5580 = true;
      }
    }
    if (__defer_5226_5566) {
      _5570 = _5567 * _4380;
      _5571 = _5568 * _4381;
      _5572 = _5569 * _4382;
      _5574 = (_5196 * _4380) * _3826;
      _5576 = (_5197 * _4381) * _3827;
      _5578 = (_5198 * _4382) * _3828;
      bool __branch_chain_5566;
      if (_4233 == 97) {
        _5594 = _5574;
        _5595 = _5576;
        _5596 = _5578;
        _5597 = _5570;
        _5598 = _5571;
        _5599 = _5572;
        _5600 = _5193;
        _5601 = _5194;
        _5602 = _5195;
        _5603 = _3826;
        _5604 = _3827;
        _5605 = _3828;
        __branch_chain_5566 = true;
      } else {
        _5581 = _5574;
        _5582 = _5576;
        _5583 = _5578;
        _5584 = _5570;
        _5585 = _5571;
        _5586 = _5572;
        _5587 = _5193;
        _5588 = _5194;
        _5589 = _5195;
        _5590 = _3826;
        _5591 = _3827;
        _5592 = _3828;
        if (_4341) {
          _5594 = _5581;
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
          __branch_chain_5566 = true;
        } else {
          _5735 = _5584;
          _5736 = _5585;
          _5737 = _5586;
          _5738 = _5587;
          _5739 = _5588;
          _5740 = _5589;
          _5741 = _5581;
          _5742 = _5582;
          _5743 = _5583;
          __branch_chain_5566 = false;
        }
      }
      if (__branch_chain_5566) {
        __defer_5226_5593 = true;
      }
    }
    if (__defer_5226_5580) {
      if (_4341) {
        _5594 = _5581;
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
        __defer_5226_5593 = true;
      } else {
        _5735 = _5584;
        _5736 = _5585;
        _5737 = _5586;
        _5738 = _5587;
        _5739 = _5588;
        _5740 = _5589;
        _5741 = _5581;
        _5742 = _5582;
        _5743 = _5583;
      }
    }
    if (__defer_5226_5593) {
      if (and((_123 < 1000.0f), (_3813 == 0.0h))) {
        if (!(abs(_3306) > 0.99f)) {
          _5613 = -0.0f - _3307;
          _5615 = rsqrt(dot(float3(_5613, 0.0f, _3305), float3(_5613, 0.0f, _3305)));  // [sem: invLength]
          _5619 = (_5615 * _5613);
          _5620 = (_5615 * _3305);
        } else {
          _5619 = 1.0f;
          _5620 = 0.0f;
        }
        _5622 = -0.0f - (_3306 * _5620);
        _5625 = (_5620 * _3305) - (_5619 * _3307);
        _5626 = _5619 * _3306;
        _5628 = rsqrt(dot(float3(_5622, _5625, _5626), float3(_5622, _5625, _5626)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5636 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5619, 0.0f, _5620), float3(_3968, _3969, _3971)), dot(float3((_5628 * _5622), (_5625 * _5628), (_5628 * _5626)), float3(_3968, _3969, _3971))), 0.0f);
        _5640 = _5636.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5641 = _5636.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5642 = _5636.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5644 = rsqrt(dot(float3(_5640, _5641, _5642), float3(_5640, _5641, _5642)));  // [sem: invLength]
        _5648 = (_5640 * _5644) + _4268;
        _5649 = (_5641 * _5644) + _4269;
        _5650 = (_5642 * _5644) + _4270;
        _5652 = rsqrt(dot(float3(_5648, _5649, _5650), float3(_5648, _5649, _5650)));  // [sem: invLength]
        _5653 = _5648 * _5652;
        _5654 = _5649 * _5652;
        _5655 = _5650 * _5652;
        _5667 = abs(((_104 * 2.0f) * _4249) + -1.0f);
        _5668 = abs(1.0f - ((_105 * 2.0f) * _4250));
        _5671 = saturate(_5667 * _5667);  // [sem: expr_sat]
        _5672 = saturate(_5668 * _5668);  // [sem: expr_sat]
        _5686 = dot(float3((-0.0f - _5653), (-0.0f - _5654), (-0.0f - _5655)), float3(_4376, _4377, _4378));
        _5688 = saturate(dot(float3(_5653, _5654, _5655), float3(_1710, _1711, _1712)));  // [sem: expr_sat]
        _5690 = saturate(1.0f - _5191);  // [sem: expr_sat]
        _5691 = _5690 * _5690;
        _5693 = (_5691 * _5691) * _5690;
        _5709 = 1.0f - ((_5192 * _5192) * 0.9999f);
        _5716 = (max((((3.1830987e-05f / (_5709 * _5709)) * (0.5f / ((((_5688 * 0.9999f) + 0.0001f) * _5686) + (_5688 * ((_5686 * 0.9999f) + 0.0001f))))) * (lerp(_5693, 1.0f, 0.08f))), 0.0f) * saturate(_5686)) + (exp2(log2(saturate(dot(float3(_1710, _1711, _1712), float3(_5653, _5654, _5655)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5721 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5672 * _5672) * (3.0f - (_5672 * 2.0f)))) * (1.0f - ((_5671 * _5671) * (3.0f - (_5671 * 2.0f)))));
        _5735 = _5597;
        _5736 = _5598;
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = ((((_5721 * _4380) * _5603) * _5716) + _5594);
        _5742 = ((((_5721 * _4381) * _5604) * _5716) + _5595);
        _5743 = ((((_5721 * _4382) * _5605) * _5716) + _5596);
      } else {
        _5735 = _5597;
        _5736 = _5598;
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = _5594;
        _5742 = _5595;
        _5743 = _5596;
      }
    }
    _5750 = _5735 + _3814;
    _5751 = _5736 + _3815;
    _5752 = _5737 + _3816;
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
          float3(_1710, _1711, _1712),
          float3(_4376, _4377, _4378),
          float3(float(select(_1664, _206, _3860)), float(select(_1664, _207, _3861)), float(select(_1664, _208, _3862))),
          _4391,
          float3(_3826, _3827, _3828),
          float3(_4380, _4381, _4382));
      _5750 += _rndx_ft.x;
      _5751 += _rndx_ft.y;
      _5752 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5754 = _frameNumber.x;
    _5755 = (uint)((uint)(_5754)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5755)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5755)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5750)), (half)(half(_5751)), (half)(half(_5752)), 1.0f);
    }
    _5770 = ((uint)(_4233 & 24) > (uint)23);
    if (_4309) {
      _5787 = saturate(exp2((_4304 * _4304) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5777 = _cavityParams.z;
      _5787 = select((_5777 > 0.0f), select(_188, 0.0f, _1704), 1.0f);  // [sem: expr_sat]
    }
    _5789 = _cavityParams.x;
    _5794 = _underwaterLightExtinction;
    if (!(_5794 == 0.0f)) {
      _5798 = _atmosphereSeaBaseline;
      _5800 = _viewPos.y;
      _5801 = _underwaterExtinctionStartDepth;
      _5804 = _underwaterExtinctionEndDepth;
      _5809 = saturate(((_5798 - _5801) - _5800) / (_5804 - _5801));  // [sem: expr_sat]
    } else {
      _5809 = 0.0f;  // [sem: expr_sat]
    }
    _5811 = _underwatertExtinctionScale.x;
    _5816 = _exposure0.x;
    _5818 = _inverseExposureBoostMax;
    _5822 = exp2(((-0.0f - ((_5794 * _5809) * _5811)) / min(_5818, max(1.0f, _5816))) * 1.442695f);
    _5835 = select(_4306, 1.0f, (select((_5789 == 0.0f), 1.0f, _5787) * select(and(_187, _5770), (1.0f - _1704), 1.0f)));
    _5839 = min(60000.0f, ((((_3524 * _3261) * _3529) - min(0.0f, (-0.0f - (_5741 * _5822)))) * _5835));
    _5840 = min(60000.0f, ((((_3525 * _3262) * _3529) - min(0.0f, (-0.0f - (_5742 * _5822)))) * _5835));
    _5841 = min(60000.0f, ((((_3526 * _3263) * _3529) - min(0.0f, (-0.0f - (_5743 * _5822)))) * _5835));
    _5843 = _renderParams.x;
    _5844 = 1.0f - _5843;
    _5851 = half((_5843 * _4178) + _5844);
    _5852 = half((_5843 * _4179) + _5844);
    _5853 = half((_5843 * _4180) + _5844);
    _5854 = _4233 & -5;
    if (!or(((uint)((int)(_4233) + (int)(-53)) < (uint)2), (_5854 == 33))) {
      if (_5854 == 51) {
        _5870 = _3813;
        _5871 = saturate(((float(_5851) + float(_5852)) + float(_5853)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5870 = _3813;
        _5871 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5870 = 0.0h;
      _5871 = 1.0f;  // [sem: expr_sat]
    }
    _5872 = float(_5870);
    _5873 = float(_5851);
    _5874 = float(_5852);
    _5875 = float(_5853);
    _5881 = (0.7f / min(max(max(max(_5873, _5874), _5875), 0.01f), 0.7f)) * _5871;
    _5888 = ((_5881 * _5873) + -0.04f) * _5872;
    _5889 = ((_5881 * _5874) + -0.04f) * _5872;
    _5890 = ((_5881 * _5875) + -0.04f) * _5872;
    _5891 = _5888 + 0.04f;
    _5892 = _5889 + 0.04f;
    _5893 = _5890 + 0.04f;
    if (or(_4335, or(_4401, or(_4400, or((_4233 == 33), (_4233 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5905 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1718), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _5909 = _5905.x;
      _5910 = _5905.y;
    } else {
      _5909 = _3522;
      _5910 = _3523;
    }
    _5914 = (_5909 * _5891) + _5910;
    _5915 = (_5909 * _5892) + _5910;
    _5916 = (_5909 * _5893) + _5910;
    _5918 = (1.0f - _5909) - _5910;
    _5925 = ((0.96f - _5888) * 0.04761905f) + _5891;
    _5926 = ((0.96f - _5889) * 0.04761905f) + _5892;
    _5927 = ((0.96f - _5890) * 0.04761905f) + _5893;
    _5944 = saturate(1.0f - _3808);  // [sem: expr_sat]
    _5945 = (((_5914 * _5925) / (1.0f - (_5918 * _5925))) * _5918) * _5944;
    _5946 = (((_5915 * _5926) / (1.0f - (_5918 * _5926))) * _5918) * _5944;
    _5947 = (((_5916 * _5927) / (1.0f - (_5918 * _5927))) * _5918) * _5944;
    _5958 = float(1.0h - _5870);
    _5968 = half(((_5958 * _5873) * saturate((1.0f - _5914) - _5945)) + _5945);
    _5969 = half(((_5958 * _5874) * saturate((1.0f - _5915) - _5946)) + _5946);
    _5970 = half(((_5958 * _5875) * saturate((1.0f - _5916) - _5947)) + _5947);
    _5971 = (_4233 == 65);
    if (_5971) {
      _5979 = _exposure2.x;
      _5980 = max(1e-06f, _5979);
      _5988 = (exp2(log2(saturate(dot(float3(_4216, _4217, _4218), float3(_1710, _1711, _1712)))) * 16.0f) * 50.265484f) / (((_5980 * _5980) * 1e+06f) + 1.0f);
      _6005 = (((((float(_5968) * _5750) * _5988) - _5750) * _1668) + _5750);
      _6006 = (((((float(_5969) * _5751) * _5988) - _5751) * _1668) + _5751);
      _6007 = (((((float(_5970) * _5752) * _5988) - _5752) * _1668) + _5752);
    } else {
      _6005 = _5750;
      _6006 = _5751;
      _6007 = _5752;
    }
    _6009 = _renderParams2.x;
    if (and(_4306, (_6009 == 0.0f))) {
      _6023 = true;
      _6024 = (half)(exp2((half)((half)(log2(_5968)) * 0.5h)));
      _6025 = (half)(exp2((half)((half)(log2(_5969)) * 0.5h)));
      _6026 = (half)(exp2((half)((half)(log2(_5970)) * 0.5h)));
    } else {
      _6023 = false;
      _6024 = _5968;
      _6025 = _5969;
      _6026 = _5970;
    }
    _6027 = float(_6024);
    _6028 = float(_6025);
    _6029 = float(_6026);
    _6033 = (min(65535.0f, _5738) + _3817) + (_6027 * _6005);
    _6034 = (min(65535.0f, _5739) + _3818) + (_6028 * _6006);
    _6035 = (min(65535.0f, _5740) + _3819) + (_6029 * _6007);
    _6064 = exp2((saturate(_1104) * 20.0f) + -8.0f) + -0.00390625f;
    _6065 = _6064 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6066 = _6064 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6067 = _6064 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6080 = ((_6065 * 0.61312f) + (_6066 * 0.33951f)) + (_6067 * 0.04737f);
    _6081 = ((_6065 * 0.0702f) + (_6066 * 0.91636f)) + (_6067 * 0.01345f);
    _6082 = ((_6065 * 0.02062f) + (_6066 * 0.10958f)) + (_6067 * 0.8698f);
    if (_1033) {
      _6088 = (_6080 + _6033);
      _6089 = (_6081 + _6034);
      _6090 = (_6082 + _6035);
    } else {
      _6088 = _6033;
      _6089 = _6034;
      _6090 = _6035;
    }
    _6100 = (_6088 * select(_6023, _6027, 1.0f)) + (_5872 * _5839);
    _6101 = (_6089 * select(_6023, _6028, 1.0f)) + (_5872 * _5840);
    _6102 = (_6090 * select(_6023, _6029, 1.0f)) + (_5872 * _5841);
    if (!_144) {
      _6104 = QuadReadLaneAt(_6100, 0);
      _6105 = QuadReadLaneAt(_6101, 0);
      _6106 = QuadReadLaneAt(_6102, 0);
      _6107 = QuadReadLaneAt(_6100, 1);
      _6108 = QuadReadLaneAt(_6101, 1);
      _6109 = QuadReadLaneAt(_6102, 1);
      _6113 = QuadReadLaneAt(_6100, 2);
      _6114 = QuadReadLaneAt(_6101, 2);
      _6115 = QuadReadLaneAt(_6102, 2);
      _6119 = QuadReadLaneAt(_6100, 3);
      _6120 = QuadReadLaneAt(_6101, 3);
      _6121 = QuadReadLaneAt(_6102, 3);
      _6129 = ((((_6107 + _6104) + _6113) + _6119) * 0.25f);
      _6130 = ((((_6108 + _6105) + _6114) + _6120) * 0.25f);
      _6131 = ((((_6109 + _6106) + _6115) + _6121) * 0.25f);
    } else {
      _6129 = _6100;
      _6130 = _6101;
      _6131 = _6102;
    }
    _6134 = ((((int)(_101) | (int)(_103)) & 1) == 0);
    [branch]
    if (_6134) {
      _6136 = dot(float3(_6129, _6130, _6131), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _6129), min(60000.0f, _6130), min(60000.0f, _6131), min(60000.0f, select((_2304 != 0), (-0.0f - _6136), _6136)));
    }
    if (!_144) {
      _6149 = QuadReadLaneAt(_5839, 0);
      _6150 = QuadReadLaneAt(_5840, 0);
      _6151 = QuadReadLaneAt(_5841, 0);
      _6152 = QuadReadLaneAt(_5839, 1);
      _6153 = QuadReadLaneAt(_5840, 1);
      _6154 = QuadReadLaneAt(_5841, 1);
      _6158 = QuadReadLaneAt(_5839, 2);
      _6159 = QuadReadLaneAt(_5840, 2);
      _6160 = QuadReadLaneAt(_5841, 2);
      _6164 = QuadReadLaneAt(_5839, 3);
      _6165 = QuadReadLaneAt(_5840, 3);
      _6166 = QuadReadLaneAt(_5841, 3);
      _6174 = ((((_6152 + _6149) + _6158) + _6164) * 0.25f);
      _6175 = ((((_6153 + _6150) + _6159) + _6165) * 0.25f);
      _6176 = ((((_6154 + _6151) + _6160) + _6166) * 0.25f);
    } else {
      _6174 = _5839;
      _6175 = _5840;
      _6176 = _5841;
    }
    _6191 = _isPhotosensitiveMode_isAllolwBlood;
    _6196 = _exposure0.y;
    _6199 = (min(_6196, 20.0f) * 0.01f) * select(((_6191 & 2) != 0), 0.02f, 1.0f);
    _6206 = max(min(60000.0f, (_6199 * (pow(_6174, 1.25f)))), 1e-05f);
    _6207 = max(min(60000.0f, (_6199 * (pow(_6175, 1.25f)))), 1e-05f);
    _6208 = max(min(60000.0f, (_6199 * (pow(_6176, 1.25f)))), 1e-05f);
    _6214 = (max(max(_6206, _6207), _6208) + min(min(_6206, _6207), _6208)) * 0.5f;
    _6218 = min(_6214, 100.0f);
    _6219 = _6218 * (_6206 / _6214);
    _6220 = _6218 * (_6207 / _6214);
    _6221 = _6218 * (_6208 / _6214);
    _6222 = (float)((int)(_101));
    _6223 = (float)((int)(_103));
    _6227 = _bufferSizeAndInvSize.z;
    _6228 = _bufferSizeAndInvSize.w;
    _6230 = _glareSourceSpecularSize.x;
    _6231 = _glareSourceSpecularSize.y;
    _6232 = (float)((uint)((uint)(_6230)));
    _6233 = (float)((uint)((uint)(_6231)));
    _6234 = _6232 * _6227;
    _6236 = _6233 * _6228;
    _6240 = (int)(floor(_6234 * (_6222 + 1.0f)));
    _6241 = (int)(floor(_6236 * (_6223 + 1.0f)));
    if (_6134) {
      [branch]
      if (and((_6241 != ((int)(floor(_6236 * (_6223 + -1.0f))))), (_6240 != ((int)(floor(_6234 * (_6222 + -1.0f))))))) {
        _6261 = ((((float)((int)(_6240))) + 0.5f) / _6232) + _1794;
        _6262 = ((((float)((int)(_6241))) + 0.5f) / _6233) - _1795;
        _6264 = _glareSourceSpecularHistoryWeight;
        _6274 = select(or(or((_6261 < 0.0f), (_6261 > 1.0f)), or((_6262 < 0.0f), (_6262 > 1.0f))), 1.0f, saturate(max(_6264, max(_2508, saturate(1.0f - (saturate(_2338) * 2.0f))))));
        [branch]
        if (_6274 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6279 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6261, _6262), 0.0f);
          _6286 = min(0.0f, (-0.0f - _6279.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6287 = min(0.0f, (-0.0f - _6279.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6288 = min(0.0f, (-0.0f - _6279.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6299 = (((_6286 + _6219) * _6274) - _6286);
          _6300 = (((_6287 + _6220) * _6274) - _6287);
          _6301 = (((_6288 + _6221) * _6274) - _6288);
        } else {
          _6299 = _6219;
          _6300 = _6220;
          _6301 = _6221;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6240, _6241)] = float3(_6299, _6300, _6301);
      }
    }
    if (_5770) {
      _6313 = and((_5870 == 0.0h), and(and((_6024 < 0.010002136h), (_6025 < 0.010002136h)), (_6026 < 0.010002136h)));
    } else {
      _6313 = false;
    }
    _6314 = (_4233 == 96);
    if (or(or(_5770, or(_6314, _4306)), and((_123 <= 10.0f), _4335))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5839)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5840)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5841)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3275)))))));
      _6339 = _enableSpecularBlur;
      bool __defer_6320_6344 = false;
      if (or(_4306, (_6339 != 0))) {
        if (!_5971) {
          __defer_6320_6344 = true;
        } else {
          _6353 = _6088;
          _6354 = _6089;
          _6355 = _6090;
        }
      } else {
        if (_6314) {
          __defer_6320_6344 = true;
        } else {
          _6353 = _6088;
          _6354 = _6089;
          _6355 = _6090;
        }
      }
      if (__defer_6320_6344) {
        _6353 = (_6088 + _5839);
        _6354 = (_6089 + _5840);
        _6355 = (_6090 + _5841);
      }
    } else {
      _6353 = (_6088 + _5839);
      _6354 = (_6089 + _5840);
      _6355 = (_6090 + _5841);
    }
    if (and(_1033, ((uint)((int)(_4233) + (int)(-51)) > (uint)16))) {
      _6360 = dot(float3(_6080, _6081, _6082), float3(0.212671f, 0.71516f, 0.072169f));
      _6364 = max((max(_6360, 1.0f) / max(_6360, 0.1f)), 0.0f);
      _6375 = ((_6353 - _6080) + (_6364 * _6080));
      _6376 = ((_6354 - _6081) + (_6364 * _6081));
      _6377 = ((_6355 - _6082) + (_6364 * _6082));
    } else {
      _6375 = _6353;
      _6376 = _6354;
      _6377 = _6355;
    }
    _6378 = min(60000.0f, _6375);
    _6379 = min(60000.0f, _6376);
    _6380 = min(60000.0f, _6377);
    if (!_128) {
      [branch]
      if (_6313) {
        _6385 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _6386 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _6387 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _6392 = (_6385 + _6378);
        _6393 = (_6386 + _6379);
        _6394 = (_6387 + _6380);
      } else {
        _6392 = _6378;
        _6393 = _6379;
        _6394 = _6380;
      }
      _6396 = _renderParams.y;
      if (!(_6396 == 0.0f)) {
        _6400 = _exposure3.w;
        _6403 = dot(float3(_6392, _6393, _6394), float3(0.212671f, 0.71516f, 0.072169f));
        _6404 = min((max(0.01f, _6400) * 4096.0f), _6403);
        _6408 = max(1e-09f, _6403);
        _6413 = ((_6404 * _6392) / _6408);
        _6414 = ((_6404 * _6393) / _6408);
        _6415 = ((_6404 * _6394) / _6408);
      } else {
        _6413 = _6392;
        _6414 = _6393;
        _6415 = _6394;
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
        _6413 *= _rndx_ao;
        _6414 *= _rndx_ao;
        _6415 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_6413, _6414, _6415, 1.0f);
    }
  }
}
