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
  half _1218;
  float _1219;
  float _1220;
  float _1221;
  float _1223;
  half _1224;
  float _1225;
  float _1226;
  float _1227;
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
  bool _4189;
  bool _4209;
  bool _4211;
  bool _4212;
  float _4235;
  int _4236;
  float _4237;
  float _4238;
  float _4239;
  float _4240;
  float _4287;
  float _4288;
  float _4325;
  float _4332;
  float _4333;
  float _4334;
  bool _4358;
  bool _4361;
  bool _4362;
  float _4379;
  float _4380;
  float _4381;
  float _4421;
  float _4563;
  float _4729;
  float _4730;
  float _4731;
  float _4732;
  float _4733;
  float _4734;
  float _4735;
  float _4736;
  float _4737;
  float _4909;
  float _4910;
  float _4911;
  float _4912;
  float _4913;
  float _4914;
  float _4915;
  float _4916;
  float _4917;
  float _5007;
  float _5008;
  float _5009;
  float _5048;
  float _5049;
  float _5050;
  float _5053;
  float _5054;
  float _5055;
  float _5081;
  float _5082;
  float _5083;
  float _5084;
  float _5085;
  float _5086;
  float _5154;
  float _5155;
  float _5156;
  float _5157;
  float _5158;
  float _5159;
  float _5160;
  float _5161;
  float _5193;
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
  float _5215;
  float _5216;
  float _5217;
  float _5229;
  float _5230;
  float _5231;
  float _5534;
  float _5550;
  float _5551;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5557;
  float _5558;
  float _5569;
  float _5570;
  float _5571;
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
  float _5593;
  float _5594;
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
  float _5607;
  float _5621;
  float _5622;
  float _5737;
  float _5738;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  float _5743;
  float _5744;
  float _5745;
  float _5789;
  float _5826;
  float _5827;
  float _5828;
  float _5993;
  float _5994;
  float _5995;
  float _5996;
  float _5997;
  float _5998;
  float _6015;
  half _6076;
  float _6077;
  float _6115;
  float _6116;
  float _6211;
  float _6212;
  float _6213;
  bool _6229;
  half _6230;
  half _6231;
  half _6232;
  float _6294;
  float _6295;
  float _6296;
  float _6335;
  float _6336;
  float _6337;
  float _6380;
  float _6381;
  float _6382;
  float _6505;
  float _6506;
  float _6507;
  bool _6519;
  float _6559;
  float _6560;
  float _6561;
  float _6581;
  float _6582;
  float _6583;
  float _6598;
  float _6599;
  float _6600;
  float _6619;
  float _6620;
  float _6621;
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
  float _3531;
  float _3533;
  float _3535;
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
  float _4174;
  float _4175;
  float _4176;
  float _4178;
  float _4180;
  float _4181;
  float _4182;
  float _4183;
  float _4191;
  float _4192;
  bool _4195;
  bool _4198;
  bool _4206;
  float _4219;
  float _4220;
  float _4221;
  uint16_t _4223;
  bool _4243;
  float _4247;
  float _4248;
  float _4249;
  float _4250;
  float _4252;
  float _4253;
  float _4261;
  float _4266;
  float _4267;
  float _4268;
  float _4270;
  float _4271;
  float _4272;
  float _4273;
  bool _4274;
  float _4278;
  float _4294;
  float _4304;
  float _4305;
  float _4306;
  float _4307;
  int _4308;
  bool _4309;
  bool _4312;
  float _4315;
  float _4326;
  float _4335;
  float _4336;
  bool _4338;
  float _4340;
  float _4341;
  float _4342;
  bool _4344;
  float _4367;
  float _4370;
  float _4373;
  float _4374;
  float _4376;
  float _4377;
  float _4382;
  float _4383;
  float _4384;
  float _4385;
  float _4386;
  float _4387;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  float _4394;
  float _4396;
  float _4398;
  float _4399;
  float _4401;
  bool _4402;
  bool _4403;
  bool _4404;
  float _4406;
  float _4408;
  int _4412;
  int _4416;
  float _4435;
  float _4439;
  float4 _4444;
  float _4451;
  float _4452;
  float _4453;
  float _4454;
  float _4465;
  float _4466;
  float _4472;
  float _4476;
  float _4477;
  float _4478;
  float _4482;
  float _4483;
  float _4484;
  float _4491;
  float _4495;
  float _4500;
  float _4502;
  float _4504;
  int _4506;
  float _4511;
  float _4513;
  float _4514;
  float _4516;
  float _4517;
  float _4518;
  float _4519;
  float _4520;
  float _4524;
  float _4525;
  float _4526;
  float _4527;
  float _4529;
  float _4535;
  float _4541;
  float _4542;
  float _4548;
  float _4551;
  float _4567;
  float _4576;
  float _4581;
  float _4587;
  float _4588;
  float _4592;
  float _4593;
  float _4598;
  float _4610;
  float _4614;
  float _4624;
  float _4625;
  float _4629;
  float _4631;
  float _4632;
  float _4648;
  float _4655;
  float _4665;
  float _4676;
  float _4681;
  float _4700;
  float _4702;
  float _4704;
  float _4706;
  float _4713;
  float _4714;
  float _4715;
  float _4725;
  float _4726;
  float _4727;
  bool _4739;
  bool _4740;
  bool _4741;
  float _4748;
  float _4756;
  float _4762;
  float _4763;
  float _4764;
  float _4765;
  float _4766;
  float _4767;
  float _4768;
  float _4775;
  float _4788;
  float _4791;
  float _4792;
  float _4794;
  float _4797;
  float _4798;
  float _4799;
  float _4803;
  float _4804;
  float _4805;
  float _4806;
  float _4807;
  float _4808;
  float _4820;
  float _4824;
  float _4828;
  float _4829;
  float _4830;
  float _4831;
  float _4843;
  float _4847;
  float _4863;
  float _4868;
  float _4869;
  float _4879;
  float _4904;
  float _4920;
  float _4921;
  float _4922;
  float _4923;
  float _4926;
  float _4927;
  float _4928;
  float _4933;
  float _4934;
  float _4961;
  float _4964;
  float _4965;
  float _4967;
  float _4970;
  float _4971;
  float _4975;
  float _4976;
  float _4977;
  float _4979;
  float _4980;
  float _4992;
  float _4996;
  float _5017;
  float _5029;
  float _5033;
  float _5040;
  float _5057;
  float _5058;
  float _5067;
  float _5091;
  float _5095;
  float _5096;
  float _5097;
  float _5098;
  float _5099;
  float _5100;
  float _5102;
  float _5103;
  float _5104;
  float _5105;
  float _5106;
  float _5107;
  float _5108;
  float _5110;
  float _5112;
  float _5114;
  float _5125;
  float _5128;
  float _5183;
  float _5184;
  float _5185;
  float _5207;
  float _5221;
  float _5233;
  float _5237;
  float _5238;
  float _5240;
  float _5245;
  float _5253;
  float _5259;
  float _5261;
  float _5266;
  float _5281;
  float _5291;
  float _5294;
  float _5301;
  float _5302;
  float _5303;
  float _5309;
  float2 _5318;
  float2 _5321;
  float2 _5324;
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
  float _5349;
  float _5350;
  float _5360;
  float _5361;
  float _5362;
  float _5363;
  float _5364;
  float _5365;
  float _5373;
  float _5374;
  float _5375;
  float _5376;
  float _5378;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5383;
  float _5387;
  float _5388;
  float _5398;
  float _5421;
  float _5425;
  float _5429;
  float _5447;
  float _5454;
  float _5455;
  float _5456;
  float _5460;
  float _5467;
  float _5474;
  float _5482;
  float _5503;
  float _5535;
  float _5545;
  float _5572;
  float _5573;
  float _5574;
  float _5576;
  float _5578;
  float _5580;
  float _5615;
  float _5617;
  float _5624;
  float _5627;
  float _5628;
  float _5630;
  float4 _5638;
  float _5642;
  float _5643;
  float _5644;
  float _5646;
  float _5650;
  float _5651;
  float _5652;
  float _5654;
  float _5655;
  float _5656;
  float _5657;
  float _5669;
  float _5670;
  float _5673;
  float _5674;
  float _5688;
  float _5690;
  float _5692;
  float _5693;
  float _5695;
  float _5711;
  float _5718;
  float _5723;
  float _5752;
  float _5753;
  float _5754;
  int _5756;
  uint _5757;
  bool _5772;
  float _5779;
  float _5791;
  float _5811;
  float _5813;
  float _5817;
  float _5820;
  float _5821;
  float _5823;
  float _5824;
  float _5834;
  float _5837;
  float _5838;
  float _5842;
  float _5849;
  float _5850;
  float _5851;
  float _5852;
  float _5853;
  float _5870;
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
  float _5907;
  float _5908;
  float _5909;
  float _5910;
  float _5923;
  float _5924;
  float _5925;
  float _5926;
  float _5927;
  float _5928;
  float _5929;
  float _5931;
  float _5936;
  float _5938;
  float _5941;
  float _5944;
  float _5955;
  float _5956;
  float _5962;
  float _5973;
  float _6000;
  float _6004;
  float _6006;
  float _6007;
  float _6010;
  float _6017;
  float _6022;
  float _6024;
  float _6028;
  float _6041;
  float _6045;
  float _6046;
  float _6047;
  float _6049;
  float _6050;
  half _6057;
  half _6058;
  half _6059;
  int _6060;
  float _6078;
  float _6079;
  float _6080;
  float _6081;
  float _6087;
  float _6094;
  float _6095;
  float _6096;
  float _6097;
  float _6098;
  float _6099;
  float2 _6111;
  float _6120;
  float _6121;
  float _6122;
  float _6124;
  float _6131;
  float _6132;
  float _6133;
  float _6150;
  float _6151;
  float _6152;
  float _6153;
  float _6164;
  half _6174;
  half _6175;
  half _6176;
  bool _6177;
  float _6185;
  float _6186;
  float _6194;
  float _6215;
  float _6233;
  float _6234;
  float _6235;
  float _6239;
  float _6240;
  float _6241;
  float _6270;
  float _6271;
  float _6272;
  float _6273;
  float _6286;
  float _6287;
  float _6288;
  float _6306;
  float _6307;
  float _6308;
  float _6310;
  float _6311;
  float _6312;
  float _6313;
  float _6314;
  float _6315;
  float _6319;
  float _6320;
  float _6321;
  float _6325;
  float _6326;
  float _6327;
  bool _6340;
  float _6342;
  float _6355;
  float _6356;
  float _6357;
  float _6358;
  float _6359;
  float _6360;
  float _6364;
  float _6365;
  float _6366;
  float _6370;
  float _6371;
  float _6372;
  int _6397;
  float _6402;
  float _6405;
  float _6412;
  float _6413;
  float _6414;
  float _6420;
  float _6424;
  float _6425;
  float _6426;
  float _6427;
  float _6428;
  float _6429;
  float _6433;
  float _6434;
  int _6436;
  int _6437;
  float _6438;
  float _6439;
  float _6440;
  float _6442;
  int _6446;
  int _6447;
  float _6467;
  float _6468;
  float _6470;
  float _6480;
  float3 _6485;
  float _6492;
  float _6493;
  float _6494;
  bool _6520;
  int _6545;
  float _6566;
  float _6570;
  float _6584;
  float _6585;
  float _6586;
  float _6591;
  float _6592;
  float _6593;
  float _6602;
  float _6606;
  float _6609;
  float _6610;
  float _6614;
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
          _1218 = 0.0h;
          _1219 = ((_1101 * 2.0f) + -1.0f);
          _1220 = ((_1102 * 2.0f) + -1.0f);
          _1221 = ((_1103 * 2.0f) + -1.0f);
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
        _1218 = _1181;
        _1219 = _733;
        _1220 = _734;
        _1221 = _735;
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
      _1224 = 0.0h;
      _1225 = (_1212 * _1209);
      _1226 = (_1212 * _1210);
      _1227 = (_1212 * _1198);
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
        _1595 = _1218;
        _1596 = _1219;
        _1597 = _1220;
        _1598 = _1221;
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
      _1262 = dot(float3(_1225, _1226, _1227), float3(_1244, _1245, _1246));
      _1266 = _1244 - (_1262 * _1225);
      _1267 = _1245 - (_1262 * _1226);
      _1268 = _1246 - (_1262 * _1227);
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
      _1381 = saturate(abs(dot(float3(_1244, _1245, _1246), float3(_1225, _1226, _1227))));  // [sem: expr_sat]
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
      _1595 = _1224;
      _1596 = _1225;
      _1597 = _1226;
      _1598 = _1227;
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
    _3531 = (_3524 * _3261) * _3529;
    _3533 = (_3525 * _3262) * _3529;
    _3535 = (_3526 * _3263) * _3529;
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
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4156/_4157/_4158 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4174 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4156 * _3961) : ((((_4156 * 0.61312f) + (_4157 * 0.33951f)) + (_4158 * 0.04737f)) * _3961);
    _4175 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4157 * _3961) : ((((_4156 * 0.0702f) + (_4157 * 0.91636f)) + (_4158 * 0.01345f)) * _3961);
    _4176 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4158 * _3961) : ((((_4156 * 0.02062f) + (_4157 * 0.10958f)) + (_4158 * 0.8698f)) * _3961);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4178 = _lightingParams.x;
    _4180 = _renderParams2.w;
    _4181 = float(_3809);
    _4182 = float(_3810);
    _4183 = float(_3811);
    if (!_2564) {
      _4189 = and(_187, ((uint)((int)(_1599) + (int)(-105)) < (uint)2));
    } else {
      _4189 = true;
    }
    _4191 = float(max(0.010002136h, _3812));
    _4192 = float(_3813);
    _4195 = (_1599 == 107);
    _4198 = or(_1664, or(((uint)((int)(_1599) + (int)(-11)) < (uint)9), or(_4195, _4189)));
    if (or((_1706 == 26), or((_1599 == 105), (_1599 == 28)))) {
      _4209 = true;
      _4211 = _4209;
      _4212 = _4195;
    } else {
      _4206 = (_1599 == 106);
      if (!(_1599 == 19)) {
        _4209 = _4206;
        _4211 = _4209;
        _4212 = _4195;
      } else {
        _4211 = _4206;
        _4212 = true;
      }
    }
    _4219 = float(_3860);
    _4220 = float(_3861);
    _4221 = float(_3862);
    _4223 = __3__36__0__0__g_sceneDecalMask.Load(int3(_101, _103, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1599 == 97) {
      _4235 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4223.x)) >> 2)))) * 0.015873017f);
      _4236 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4223.x) & 2)))) >> 1) + (int)(97));
      _4237 = 0.0f;
      _4238 = 0.0f;
      _4239 = 0.0f;
      _4240 = 0.0f;
    } else {
      _4235 = select(_4198, _4192, 0.0f);
      _4236 = _1599;
      _4237 = _1149;
      _4238 = _1150;
      _4239 = _1151;
      _4240 = _1152;
    }
    _4243 = (_4236 == 40);
    _4247 = float(saturate(_207));
    _4248 = _4247 * _4247;
    _4249 = _4248 * _4248;
    _4250 = _4249 * _4249;
    _4252 = _bufferSizeAndInvSize.z;
    _4253 = _bufferSizeAndInvSize.w;
    _4261 = ((_4250 * _4250) * select(or(or(_2369, or(_4211, _4212)), _4243), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4252 * _106), (_4253 * _107)), 0.0f))).y);
    _4266 = _4219 - (_4261 * _4219);
    _4267 = (_4261 * (1.0f - _4220)) + _4220;
    _4268 = _4221 - (_4261 * _4221);
    _4270 = rsqrt(dot(float3(_4266, _4267, _4268), float3(_4266, _4267, _4268)));  // [sem: invLength]
    _4271 = _4266 * _4270;
    _4272 = _4267 * _4270;
    _4273 = _4268 * _4270;
    _4274 = (_4236 == 37);
    if (!_4274) {
      _4278 = select(or(_4198, (_4236 == 54)), 0.0f, _4192);
      if ((_4236 & -5) == 51) {
        _4287 = _4278;
        _4288 = saturate(((_4182 + _4181) + _4183) * 1.2f);  // [sem: expr_sat]
      } else {
        _4287 = _4278;
        _4288 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4287 = 0.0f;
      _4288 = 1.0f;  // [sem: expr_sat]
    }
    _4294 = (0.7f / min(max(max(max(_4181, _4182), _4183), 0.01f), 0.7f)) * _4288;
    _4304 = (((_4294 * _4181) + -0.04f) * _4287) + 0.04f;
    _4305 = (((_4294 * _4182) + -0.04f) * _4287) + 0.04f;
    _4306 = (((_4294 * _4183) + -0.04f) * _4287) + 0.04f;
    _4307 = float(_3812);
    _4308 = _4236 & -2;
    _4309 = (_4308 == 64);
    _4312 = ((((int)(uint)(_4309)) & _3283) == 0);
    if (_4312) {
      _4325 = saturate(exp2((_4307 * _4307) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4315 = _cavityParams.z;
      _4325 = select((_4315 > 0.0f), select(_188, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _4326 = select(_3303, 1.0f, _4325);
    if (_4309) {
      _4332 = (_4326 * _4304);
      _4333 = (_4326 * _4305);
      _4334 = (_4326 * _4306);
    } else {
      _4332 = _4304;
      _4333 = _4305;
      _4334 = _4306;
    }
    _4335 = _4191 * _4191;
    _4336 = _4335 * _4335;
    _4338 = ((uint)((int)(_4236) + (int)(-97)) < (uint)2);
    _4340 = select(_4338, 0.5f, (_4191 * 0.60009766f));
    _4341 = _4340 * _4340;
    _4342 = _4341 * _4341;
    _4344 = (_4236 == 98);
    bool __defer_4331_4357 = false;
    if (!or(_4344, (_4308 == 96))) {
      if ((uint)((int)(_4236) + (int)(-105)) < (uint)2) {
        _4358 = _187;
        __defer_4331_4357 = true;
      } else {
        if ((uint)_4236 > (uint)11) {
          if (!or(((uint)_4236 < (uint)21), (_4236 == 107))) {
            _4358 = false;
            __defer_4331_4357 = true;
          } else {
            _4361 = false;
            _4362 = true;
          }
        } else {
          if (!(_4236 == 6)) {
            _4358 = false;
            __defer_4331_4357 = true;
          } else {
            _4361 = false;
            _4362 = true;
          }
        }
      }
    } else {
      _4358 = true;
      __defer_4331_4357 = true;
    }
    if (__defer_4331_4357) {
      _4361 = _4358;
      _4362 = (_4236 == 7);
    }
    _4367 = exp2(log2(float(_3821.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4360;
    if (_3865) {
      __branch_chain_4360 = true;
    } else {
      _4370 = _moonDirection.y;
      if (_3864 > _4370) {
        __branch_chain_4360 = true;
      } else {
        __branch_chain_4360 = false;
      }
    }
    if (__branch_chain_4360) {
      _4373 = _sunDirection.x;
      _4374 = _sunDirection.z;
      _4379 = _4373;
      _4380 = _3864;
      _4381 = _4374;
    } else {
      _4376 = _moonDirection.x;
      _4377 = _moonDirection.z;
      _4379 = _4376;
      _4380 = _4370;
      _4381 = _4377;
    }
    _4382 = _4174 * _4178;
    _4383 = _4175 * _4178;
    _4384 = _4176 * _4178;
    _4385 = _4379 - _1079;
    _4386 = _4380 - _1080;
    _4387 = _4381 - _1081;
    _4389 = rsqrt(dot(float3(_4385, _4386, _4387), float3(_4385, _4386, _4387)));  // [sem: invLength]
    _4390 = _4389 * _4385;
    _4391 = _4389 * _4386;
    _4392 = _4389 * _4387;
    _4393 = dot(float3(float(select(_1664, _206, _3860)), float(select(_1664, _207, _3861)), float(select(_1664, _208, _3862))), float3(_4379, _4380, _4381));
    _4394 = dot(float3(_4271, _4272, _4273), float3(_4379, _4380, _4381));
    _4396 = saturate(dot(float3(_4271, _4272, _4273), float3(_1710, _1711, _1712)));  // [sem: expr_sat]
    _4398 = saturate(dot(float3(_4271, _4272, _4273), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
    _4399 = dot(float3(_1710, _1711, _1712), float3(_4390, _4391, _4392));
    _4401 = saturate(dot(float3(_4379, _4380, _4381), float3(_4390, _4391, _4392)));  // [sem: expr_sat]
    _4402 = (_4308 == 66);
    _4403 = (_4236 == 52);
    _4404 = or(_4403, _4402);
    bool __defer_4378_4728 = false;
    if (_4404) {
      _4406 = max(0.05f, _4191);
      _4408 = _bevelParams.y;
      if (_4403) {
        _4412 = _globalLightParams.z;
        _4416 = _globalLightParams.w;
        _4421 = (((asfloat(_4412) * _4191) + _4408) + (asfloat(_4416) * float(_278)));
      } else {
        _4421 = _4408;
      }
      _4435 = _2628 + 1.0f;
      _4439 = (_1594 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4444 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1074, _1075, _1076), float3(((_1598 * _3306) - (_1597 * _3307)), ((_1596 * _3307) - (_1598 * _3305)), ((_1597 * _3305) - (_1596 * _3306)))) * 2.0f) / _4435) * _4439), (((dot(float3(_1074, _1075, _1076), float3(_1596, _1597, _1598)) * 0.5f) / _4435) * _4439)), 0.0f);
      _4451 = saturate((_4191 * 2.0f) + (_1594 * 0.5f));  // [sem: expr_sat]
      _4452 = _4444.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4453 = _4444.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4454 = _4444.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4465 = dot(float3(_1596, _1597, _1598), float3(_4379, _4380, _4381));
      _4466 = dot(float3(_1596, _1597, _1598), float3(_1710, _1711, _1712));
      _4472 = cos(abs(asin(_4466) - asin(_4465)) * 0.5f);
      _4476 = _4379 - (_4465 * _1596);
      _4477 = _4380 - (_4465 * _1597);
      _4478 = _4381 - (_4465 * _1598);
      _4482 = _1710 - (_4466 * _1596);
      _4483 = _1711 - (_4466 * _1597);
      _4484 = _1712 - (_4466 * _1598);
      // [sem: invLength]
      _4491 = rsqrt((dot(float3(_4482, _4483, _4484), float3(_4482, _4483, _4484)) * dot(float3(_4476, _4477, _4478), float3(_4476, _4477, _4478))) + 0.0001f) * dot(float3(_4476, _4477, _4478), float3(_4482, _4483, _4484));
      _4495 = sqrt(saturate((_4491 * 0.5f) + 0.5f));
      _4500 = _debugNormal.x;
      _4502 = _debugNormal.y;
      _4504 = _4406 * _4406;
      _4506 = _globalLightParams.y;
      _4511 = _variableRateShadingParams.z;
      _4513 = saturate(_4511 * _4504);  // [sem: expr_sat]
      _4514 = _variableRateShadingParams.w;
      _4516 = saturate(_4514 * _4504);  // [sem: expr_sat]
      _4517 = _4406 * 0.4f;
      _4518 = log2(_4181);
      _4519 = log2(_4182);
      _4520 = log2(_4183);
      _4524 = _4466 + _4465;
      _4525 = _4524 - (_4500 * _4421);
      _4526 = _4495 * 1.4142135f;
      _4527 = saturate(asfloat(_4506) * _4504) * _4526;
      _4529 = (_4525 * _4525) * -0.5f;
      _4535 = exp2((_4529 / (_4527 * _4527)) * 1.442695f) / (_4527 * 2.5066283f);
      _4541 = 1.0f - sqrt(saturate((dot(float3(_1710, _1711, _1712), float3(_4379, _4380, _4381)) * 0.5f) + 0.5f));
      _4542 = _4541 * _4541;
      _4548 = (_4495 * 0.25f) * (((_4542 * _4542) * (_4541 * 0.9534794f)) + 0.046520565f);
      if (_4236 == 66) {
        _4551 = (_4517 * _4517) * _4526;
        _4563 = (((exp2((_4529 / (_4551 * _4551)) * 1.442695f) / (_4551 * 2.5066283f)) + _4535) * _4548);
      } else {
        _4563 = (_4548 * _4535);
      }
      _4567 = _4524 - _4421;
      _4576 = 1.0f / ((1.19f / _4472) + (_4472 * 0.36f));
      _4581 = ((_4576 * (0.6f - (_4491 * 0.8f))) + 1.0f) * _4495;
      _4587 = 1.0f - (sqrt(saturate(1.0f - (_4581 * _4581))) * _4472);
      _4588 = _4587 * _4587;
      _4592 = 0.9534794f - ((_4588 * _4588) * (_4587 * 0.9534794f));
      _4593 = _4576 * _4581;
      _4598 = (sqrt(1.0f - (_4593 * _4593)) * 0.5f) / _4472;
      _4610 = ((_4592 * _4592) * (exp2((((_4567 * _4567) * -0.5f) / (_4513 * _4513)) * 1.442695f) / (_4513 * 2.5066283f))) * exp2(-5.741926f - (_4491 * 5.265837f));
      _4614 = _4524 - (_4502 * _4421);
      _4624 = 1.0f - (_4472 * 0.5f);
      _4625 = _4624 * _4624;
      _4629 = (_4625 * _4625) * (0.9534794f - (_4472 * 0.4767397f));
      _4631 = 0.9534794f - _4629;
      _4632 = 0.8f / _4472;
      _4648 = (((_4631 * _4631) * (_4629 + 0.046520565f)) * (exp2((((_4614 * _4614) * -0.5f) / (_4516 * _4516)) * 1.442695f) / (_4516 * 2.5066283f))) * exp2((_4491 * 24.525816f) + -24.208424f);
      _4655 = saturate(_4394);  // [sem: _4394_sat]
      _4665 = -0.0f - _4655;
      _4676 = saturate((_4394 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4681 = max(0.001f, dot(float3(_4181, _4182, _4183), float3(0.3f, 0.59f, 0.11f)));
      _4700 = ((((1.0f - abs(_4394)) - _4676) * 0.33f) + _4676) * 0.07957747f;
      _4702 = (exp2(log2(_4181 / _4681) * (1.0f - _3826)) * _4700) * sqrt(_4181);
      _4704 = (exp2(log2(_4182 / _4681) * (1.0f - _3827)) * _4700) * sqrt(_4182);
      _4706 = (exp2(log2(_4183 / _4681) * (1.0f - _3828)) * _4700) * sqrt(_4183);
      _4713 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4648 * exp2(log2(exp2(_4518)) * _4632)) + (_4610 * exp2(_4598 * _4518))) * _4665)))));
      _4714 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4648 * exp2(log2(exp2(_4519)) * _4632)) + (_4610 * exp2(_4598 * _4519))) * _4665)))));
      _4715 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4648 * exp2(log2(exp2(_4520)) * _4632)) + (_4610 * exp2(_4598 * _4520))) * _4665)))));
      _4725 = -0.0f - min(0.0f, ((_3826 * 0.31830987f) * min(0.0f, (-0.0f - ((_4563 * (lerp(_4452, 1.0f, _4451))) * _4655)))));
      _4726 = -0.0f - min(0.0f, ((_3827 * 0.31830987f) * min(0.0f, (-0.0f - ((_4563 * (lerp(_4453, 1.0f, _4451))) * _4655)))));
      _4727 = -0.0f - min(0.0f, ((_3828 * 0.31830987f) * min(0.0f, (-0.0f - ((_4563 * (lerp(_4454, 1.0f, _4451))) * _4655)))));
      if (!_4402) {
        _4729 = _4713;
        _4730 = _4714;
        _4731 = _4715;
        _4732 = _4725;
        _4733 = _4726;
        _4734 = _4727;
        _4735 = _4702;
        _4736 = _4704;
        _4737 = _4706;
        __defer_4378_4728 = true;
      } else {
        _5193 = _4399;
        _5194 = _4398;
        _5195 = _4713;
        _5196 = _4714;
        _5197 = _4715;
        _5198 = _4725;
        _5199 = _4726;
        _5200 = _4727;
        _5201 = _4702;
        _5202 = _4704;
        _5203 = _4706;
      }
    } else {
      _4729 = 0.0f;
      _4730 = 0.0f;
      _4731 = 0.0f;
      _4732 = 0.0f;
      _4733 = 0.0f;
      _4734 = 0.0f;
      _4735 = 0.0f;
      _4736 = 0.0f;
      _4737 = 0.0f;
      __defer_4378_4728 = true;
    }
    if (__defer_4378_4728) {
      if (!_4403) {
        _4739 = (_4236 == 33);
        _4740 = (_4236 == 53);
        _4741 = or(_4739, _4740);
        bool __defer_4738_4908 = false;
        if (_4741) {
          _4748 = _effectiveMetallicForVelvet;
          _4756 = (saturate(_4393) * 0.31830987f) * (((saturate(1.0f - _4748) + -1.0f) * _4240) + 1.0f);
          _4762 = max(dot(float3(_4181, _4182, _4183), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4763 = sqrt(_4181);
          _4764 = sqrt(_4182);
          _4765 = sqrt(_4183);
          _4766 = _4763 - _4762;
          _4767 = _4764 - _4762;
          _4768 = _4765 - _4762;
          _4775 = saturate(1.0f - (pow(_4396, 4.0f)));  // [sem: expr_sat]
          _4788 = (((_4767 * _4237) + _4762) + ((_4767 * (_4240 - _4237)) * _4775)) * _4238;
          _4791 = saturate(1.0f - saturate(_4399));  // [sem: expr_sat]
          _4792 = _4791 * _4791;
          _4794 = (_4792 * _4792) * _4791;
          _4797 = _4794 * saturate(_4788 * 50.0f);
          _4798 = 1.0f - _4794;
          _4799 = _4798 * _4238;
          _4803 = (_4799 * (((_4766 * _4237) + _4762) + (_4775 * (_4766 * (_4240 - _4237))))) + _4797;
          _4804 = (_4798 * _4788) + _4797;
          _4805 = (_4799 * (((_4768 * _4237) + _4762) + ((_4768 * (_4240 - _4237)) * _4775))) + _4797;
          _4806 = min(_4398, 0.9999f);
          _4807 = _4806 * _4806;
          _4808 = 1.0f - _4807;
          _4820 = (((exp2(((-0.0f - _4807) / (_4808 * _4336)) * 1.442695f) * 4.0f) / (_4808 * _4808)) + 1.0f) / ((_4336 * 12.566371f) + 3.1415927f);
          _4824 = ((_4396 + _4394) - (_4396 * _4394)) * 4.0f;
          _4828 = (_4803 * _4820) / _4824;
          _4829 = (_4804 * _4820) / _4824;
          _4830 = (_4805 * _4820) / _4824;
          _4831 = 1.0f - _4335;
          _4843 = (((_4398 * _4336) - _4398) * _4398) + 1.0f;
          _4847 = (_4336 / ((_4843 * _4843) * 3.1415927f)) * (0.5f / ((((_4396 * _4831) + _4335) * _4393) + (_4396 * ((_4393 * _4831) + _4335))));
          _4863 = saturate(_4394);  // [sem: _4394_sat]
          _4868 = (_4239 * 1.5f) + 2.5f;
          _4869 = _4868 * _4868;
          _4879 = (max(0.0f, (0.3f - _4393)) * 0.25f) * ((exp2(_4869 * -0.48089835f) * 3.0f) + exp2(_4869 * -1.442695f));
          _4904 = (((1.0f - _4240) * 0.4774648f) * saturate(_4239)) * saturate((pow(_4398, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4393))) * 3.0f));
          _4909 = (_4904 * _4763);
          _4910 = (_4904 * _4764);
          _4911 = (_4904 * _4765);
          _4912 = ((((max((_4847 * _4803), 0.0f) - _4828) * _4237) + _4828) * _4863);
          _4913 = ((((max((_4847 * _4804), 0.0f) - _4829) * _4237) + _4829) * _4863);
          _4914 = ((((max((_4847 * _4805), 0.0f) - _4830) * _4237) + _4830) * _4863);
          _4915 = (((_4763 * _3826) * _4879) + _4756);
          _4916 = (((_4764 * _3827) * _4879) + _4756);
          _4917 = (((_4765 * _3828) * _4879) + _4756);
          __defer_4738_4908 = true;
        } else {
          if (or((_4393 > 0.0f), (_4394 > 0.0f))) {
            _4909 = 0.0f;
            _4910 = 0.0f;
            _4911 = 0.0f;
            _4912 = 0.0f;
            _4913 = 0.0f;
            _4914 = 0.0f;
            _4915 = 0.0f;
            _4916 = 0.0f;
            _4917 = 0.0f;
            __defer_4738_4908 = true;
          } else {
            _5193 = _4399;
            _5194 = _4398;
            _5195 = _4729;
            _5196 = _4730;
            _5197 = _4731;
            _5198 = _4732;
            _5199 = _4733;
            _5200 = _4734;
            _5201 = _4735;
            _5202 = _4736;
            _5203 = _4737;
          }
        }
        if (__defer_4738_4908) {
          if (!_4739) {
            bool __defer_4918_5080 = false;
            if (_4740) {
              _5081 = _4732;
              _5082 = _4733;
              _5083 = _4734;
              _5084 = _4735;
              _5085 = _4736;
              _5086 = _4737;
              __defer_4918_5080 = true;
            } else {
              _4920 = saturate(_4393);  // [sem: _4393_sat]
              _4921 = 1.0f - _4336;
              _4922 = 1.0f - _4401;
              _4923 = _4922 * _4922;
              _4926 = ((_4923 * _4923) * _4922) + _4401;
              _4927 = 1.0f - _4920;
              _4928 = _4927 * _4927;
              _4933 = 1.0f - _4396;
              _4934 = _4933 * _4933;
              _4961 = (_4920 * 0.31830987f) * ((((_4401 * ((((_4921 * 34.5f) + -59.0f) * _4921) + 24.5f)) * exp2(-0.0f - (max(((_4921 * 73.2f) + -21.2f), 8.9f) * sqrt(_4398)))) + _4926) + ((((1.0f - ((_4928 * _4928) * (_4927 * 0.75f))) * (1.0f - ((_4934 * _4934) * (_4933 * 0.75f)))) - _4926) * saturate((_4921 * 2.2f) + -0.5f)));
              _4964 = saturate(1.0f - saturate(_4399));  // [sem: expr_sat]
              _4965 = _4964 * _4964;
              _4967 = (_4965 * _4965) * _4964;
              _4970 = _4967 * saturate(_4333 * 50.0f);
              _4971 = 1.0f - _4967;
              _4975 = (_4971 * _4332) + _4970;
              _4976 = (_4971 * _4333) + _4970;
              _4977 = (_4971 * _4334) + _4970;
              if (!(_4236 == 29)) {
                _4979 = saturate(_4394);  // [sem: _4394_sat]
                _4980 = 1.0f - _4335;
                _4992 = (((_4398 * _4336) - _4398) * _4398) + 1.0f;
                _4996 = (_4336 / ((_4992 * _4992) * 3.1415927f)) * (0.5f / ((((_4396 * _4980) + _4335) * _4394) + (_4396 * ((_4394 * _4980) + _4335))));
                _5007 = (max((_4996 * _4975), 0.0f) * _4979);
                _5008 = (max((_4996 * _4976), 0.0f) * _4979);
                _5009 = (max((_4996 * _4977), 0.0f) * _4979);
              } else {
                _5007 = 0.0f;
                _5008 = 0.0f;
                _5009 = 0.0f;
              }
              bool __defer_5006_5052 = false;
              bool __defer_5006_5047 = false;
              if (_4309) {
                if (_4236 == 65) {
                  _5053 = _5007;
                  _5054 = _5008;
                  _5055 = _5009;
                  __defer_5006_5052 = true;
                } else {
                  _5017 = 1.0f - _4341;
                  _5029 = (((_4398 * _4342) - _4398) * _4398) + 1.0f;
                  _5033 = (_4342 / ((_5029 * _5029) * 3.1415927f)) * (0.5f / ((((_4396 * _5017) + _4341) * _4394) + (_4396 * ((_4394 * _5017) + _4341))));
                  _5040 = saturate(_4394) * 0.39990234f;
                  _5048 = ((max((_5033 * _4975), 0.0f) * _5040) + (_5007 * 0.60009766f));
                  _5049 = ((max((_5033 * _4976), 0.0f) * _5040) + (_5008 * 0.60009766f));
                  _5050 = ((max((_5033 * _4977), 0.0f) * _5040) + (_5009 * 0.60009766f));
                  __defer_5006_5047 = true;
                }
              } else {
                _5048 = _5007;
                _5049 = _5008;
                _5050 = _5009;
                __defer_5006_5047 = true;
              }
              if (__defer_5006_5047) {
                if (_4236 == 65) {
                  _5053 = _5048;
                  _5054 = _5049;
                  _5055 = _5050;
                  __defer_5006_5052 = true;
                } else {
                  _5081 = _5048;
                  _5082 = _5049;
                  _5083 = _5050;
                  _5084 = _4961;
                  _5085 = _4961;
                  _5086 = _4961;
                  __defer_4918_5080 = true;
                }
              }
              if (__defer_5006_5052) {
                _5057 = _exposure2.x;
                _5058 = max(1e-06f, _5057);
                _5067 = ((_4920 * 50.265484f) * (pow(_4396, 16.0f))) / (((_5058 * _5058) * 1e+06f) + 1.0f);
                _5154 = ((((_5067 * _4181) - _4961) * _4235) + _4961);
                _5155 = ((((_5067 * _4182) - _4961) * _4235) + _4961);
                _5156 = ((((_5067 * _4183) - _4961) * _4235) + _4961);
                _5157 = _4399;
                _5158 = _4398;
                _5159 = _5053;
                _5160 = _5054;
                _5161 = _5055;
              }
            }
            if (__defer_4918_5080) {
              if (or(_4274, (_4236 == 54))) {
                _5091 = dot(float3(_1710, _1711, _1712), float3(_4271, _4272, _4273)) * 2.0f;
                _5095 = _1710 - (_5091 * _4271);
                _5096 = _1711 - (_5091 * _4272);
                _5097 = _1712 - (_5091 * _4273);
                _5098 = _4379 - _5095;
                _5099 = _4380 - _5096;
                _5100 = _4381 - _5097;
                _5102 = rsqrt(dot(float3(_5098, _5099, _5100), float3(_5098, _5099, _5100)));  // [sem: invLength]
                _5103 = _5098 * _5102;
                _5104 = _5099 * _5102;
                _5105 = _5100 * _5102;
                _5106 = -0.0f - _5095;
                _5107 = -0.0f - _5096;
                _5108 = -0.0f - _5097;
                _5110 = saturate(dot(float3(_4271, _4272, _4273), float3(_5106, _5107, _5108)));  // [sem: expr_sat]
                _5112 = saturate(dot(float3(_4271, _4272, _4273), float3(_5103, _5104, _5105)));  // [sem: expr_sat]
                _5114 = saturate(_4394);  // [sem: _4394_sat]
                _5125 = 1.0f - ((_5112 * _5112) * 0.9f);
                _5128 = (0.03183099f / (_5125 * _5125)) * (0.5f / ((((_5110 * 0.9f) + 0.1f) * _4394) + (_5110 * ((_4394 * 0.9f) + 0.1f))));
                _5154 = _5084;
                _5155 = _5085;
                _5156 = _5086;
                _5157 = dot(float3(_5106, _5107, _5108), float3(_5103, _5104, _5105));
                _5158 = _5112;
                _5159 = (((float(half(max((_5128 * _4181), 0.0f) * _5114)) - _5081) * 0.875f) + _5081);
                _5160 = (((float(half(max((_5128 * _4182), 0.0f) * _5114)) - _5082) * 0.875f) + _5082);
                _5161 = (((float(half(max((_5128 * _4183), 0.0f) * _5114)) - _5083) * 0.875f) + _5083);
              } else {
                _5154 = _5084;
                _5155 = _5085;
                _5156 = _5086;
                _5157 = _4399;
                _5158 = _4398;
                _5159 = _5081;
                _5160 = _5082;
                _5161 = _5083;
              }
            }
          } else {
            _5154 = _4735;
            _5155 = _4736;
            _5156 = _4737;
            _5157 = _4399;
            _5158 = _4398;
            _5159 = _4732;
            _5160 = _4733;
            _5161 = _4734;
          }
          _5183 = select(_4741, _4912, _5159) * _3826;
          _5184 = select(_4741, _4913, _5160) * _3827;
          _5185 = select(_4741, _4914, _5161) * _3828;
          _5193 = _5157;
          _5194 = _5158;
          _5195 = select(_4741, 0.0f, _4729);
          _5196 = select(_4741, 0.0f, _4730);
          _5197 = select(_4741, 0.0f, _4731);
          _5198 = select(_4741, (_5183 + _4909), _5183);
          _5199 = select(_4741, (_5184 + _4910), _5184);
          _5200 = select(_4741, (_5185 + _4911), _5185);
          _5201 = (select(_4741, _4915, (-0.0f - min(-0.0f, (-0.0f - _5154)))) * _3826);
          _5202 = (select(_4741, _4916, (-0.0f - min(-0.0f, (-0.0f - _5155)))) * _3827);
          _5203 = (select(_4741, _4917, (-0.0f - min(-0.0f, (-0.0f - _5156)))) * _3828);
        }
      } else {
        _5193 = _4399;
        _5194 = _4398;
        _5195 = _4729;
        _5196 = _4730;
        _5197 = _4731;
        _5198 = _4732;
        _5199 = _4733;
        _5200 = _4734;
        _5201 = _4735;
        _5202 = _4736;
        _5203 = _4737;
      }
    }
    if (_4362) {
      _5207 = max(0.0f, (0.3f - _4393)) * 0.23190688f;
      _5215 = ((_5207 * _3826) + _5201);
      _5216 = ((_5207 * _3827) + _5202);
      _5217 = ((_5207 * _3828) + _5203);
    } else {
      _5215 = _5201;
      _5216 = _5202;
      _5217 = _5203;
    }
    if (_4243) {
      _5221 = max(0.0f, (0.3f - _4393)) * 0.23190688f;
      _5229 = ((_5221 * _3826) + _5215);
      _5230 = ((_5221 * _3827) + _5216);
      _5231 = ((_5221 * _3828) + _5217);
    } else {
      _5229 = _5215;
      _5230 = _5216;
      _5231 = _5217;
    }
    _5233 = 1.0f - (_5193 * 0.85f);
    bool __defer_5228_5595 = false;
    bool __defer_5228_5582 = false;
    bool __defer_5228_5568 = false;
    if (_4309) {
      _5237 = max(4.0f, _4367);
      _5238 = _5237 * _5237;
      _5240 = exp2(_5238 * -225.4211f);
      _5245 = exp2(_5238 * -29.807749f);
      _5253 = exp2(_5238 * -7.7149463f);
      _5259 = exp2(_5238 * -2.5444357f);
      _5261 = _5259 * 0.007f;
      _5266 = exp2(_5238 * -0.72497237f);
      _5281 = saturate(dot(float3(_4379, _4380, _4381), float3((-0.0f - _3305), (-0.0f - _3306), (-0.0f - _3307))) + 0.3f) * 0.31830987f;
      _5569 = ((_5281 * ((((((_5245 * 0.1f) + (_5240 * 0.233f)) + (_5253 * 0.118f)) + (_5259 * 0.113f)) + (_5266 * 0.358f)) + (exp2(_5238 * -0.19469568f) * 0.078f))) + _5229);
      _5570 = ((_5281 * (((((_5245 * 0.336f) + (_5240 * 0.455f)) + (_5253 * 0.198f)) + _5261) + (_5266 * 0.004f))) + _5230);
      _5571 = ((_5281 * (((_5245 * 0.344f) + (_5240 * 0.649f)) + _5261)) + _5231);
      __defer_5228_5568 = true;
    } else {
      bool __defer_5288_5549 = false;
      if (_4404) {
        _5291 = dot(float3(_4181, _4182, _4183), float3(0.212671f, 0.71516f, 0.072169f)) * _4180;
        _5294 = _5291 + (_1645 - (_5291 * _1645));
        _5301 = (pow(_3826, 1.2f));
        _5302 = (pow(_3827, 1.2f));
        _5303 = (pow(_3828, 1.2f));
        _5309 = saturate(abs(dot(float3(_4379, _4380, _4381), float3(_1596, _1597, _1598))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5318 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5309, _4191, saturate(sqrt(sqrt(_4181)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5321 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5309, _4191, saturate(sqrt(sqrt(_4182)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5324 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5309, _4191, saturate(sqrt(sqrt(_4183)))), 0.0f);
        _5333 = min(0.99f, _5318.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5334 = min(0.99f, _5321.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5335 = min(0.99f, _5324.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5336 = min(0.99f, _5318.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5337 = min(0.99f, _5321.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5338 = min(0.99f, _5324.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5339 = _5333 * _5333;
        _5340 = _5334 * _5334;
        _5341 = _5335 * _5335;
        _5342 = _5336 * _5336;
        _5343 = _5337 * _5337;
        _5344 = _5338 * _5338;
        _5345 = _5342 * _5336;
        _5346 = _5343 * _5337;
        _5347 = _5344 * _5338;
        _5348 = 1.0f - _5339;
        _5349 = 1.0f - _5340;
        _5350 = 1.0f - _5341;
        _5360 = _5348 * _5348;
        _5361 = _5349 * _5349;
        _5362 = _5350 * _5350;
        _5363 = _5360 * _5348;
        _5364 = _5361 * _5349;
        _5365 = _5362 * _5350;
        _5373 = min(max(_4191, 0.18f), 0.6f);
        _5374 = _5373 * _5373;
        _5375 = _5374 * 0.25f;
        _5376 = _5374 * 4.0f;
        _5378 = (_5334 + _5333) + _5335;
        _5379 = _5333 / _5378;
        _5380 = _5334 / _5378;
        _5381 = _5335 / _5378;
        _5382 = dot(float3(_5374, _5375, _5376), float3(_5379, _5380, _5381));
        _5383 = _5382 * _5382;
        _5387 = (asin(min(max(dot(float3(_1596, _1597, _1598), float3(_1710, _1711, _1712)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1596, _1597, _1598), float3(_4379, _4380, _4381)), -1.0f), 1.0f))) * 0.5f;
        _5388 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5379, _5380, _5381));
        _5398 = _5388 * _5388;
        _5421 = (_5337 + _5336) + _5338;
        _5425 = dot(float3(_5374, _5375, _5376), float3((_5336 / _5421), (_5337 / _5421), (_5338 / _5421)));
        _5429 = sqrt((_5425 * _5425) + (_5383 * 2.0f));
        _5447 = (_5425 * 3.0f) + (_5382 * 2.0f);
        _5454 = (((_5345 + _5336) * ((_5339 * 0.7f) + 1.0f)) * _5429) / ((_5447 * _5345) + _5336);
        _5455 = (((_5346 + _5337) * ((_5340 * 0.7f) + 1.0f)) * _5429) / ((_5447 * _5346) + _5337);
        _5456 = (((_5347 + _5338) * ((_5341 * 0.7f) + 1.0f)) * _5429) / ((_5447 * _5347) + _5338);
        _5460 = _5387 - (((_5398 * (((_5339 * 4.0f) * _5342) + (_5360 * 2.0f))) * (1.0f - ((_5342 * 2.0f) / _5360))) / _5363);
        _5467 = _5387 - (((_5398 * (((_5340 * 4.0f) * _5343) + (_5361 * 2.0f))) * (1.0f - ((_5343 * 2.0f) / _5361))) / _5364);
        _5474 = _5387 - (((_5398 * (((_5341 * 4.0f) * _5344) + (_5362 * 2.0f))) * (1.0f - ((_5344 * 2.0f) / _5362))) / _5365);
        _5482 = (1.0f - _1594) * 2.1f;
        _5503 = (_1594 * 0.31830987f) * saturate(_4393);
        _5550 = _5301;
        _5551 = _5302;
        _5552 = _5303;
        _5553 = (((_5294 * _4382) * _5301) * ((((((_5345 * _5339) / _5363) + ((_5336 * _5339) / _5348)) * _5482) * exp2((((_5460 * _5460) * -0.5f) / ((_5454 * _5454) + _5383)) * 1.442695f)) + _5195));
        _5554 = (((_5294 * _4383) * _5302) * ((((((_5346 * _5340) / _5364) + ((_5337 * _5340) / _5349)) * _5482) * exp2((((_5467 * _5467) * -0.5f) / ((_5455 * _5455) + _5383)) * 1.442695f)) + _5196));
        _5555 = (((_5294 * _4384) * _5303) * ((((((_5347 * _5341) / _5365) + ((_5338 * _5341) / _5350)) * _5482) * exp2((((_5474 * _5474) * -0.5f) / ((_5456 * _5456) + _5383)) * 1.442695f)) + _5197));
        _5556 = (_5503 * _5301);
        _5557 = (_5503 * _5302);
        _5558 = (_5503 * _5303);
        __defer_5288_5549 = true;
      } else {
        if (_4361) {
          if (_4236 == 97) {
            _5596 = ((_5198 * _4382) * _3826);
            _5597 = ((_5199 * _4383) * _3827);
            _5598 = ((_5200 * _4384) * _3828);
            _5599 = (_5229 * _4382);
            _5600 = (_5230 * _4383);
            _5601 = (_5231 * _4384);
            _5602 = _5195;
            _5603 = _5196;
            _5604 = _5197;
            _5605 = _3826;
            _5606 = _3827;
            _5607 = _3828;
            __defer_5228_5595 = true;
          } else {
            if ((uint)((int)(_4236) + (int)(-105)) < (uint)2) {
              _5550 = _3826;
              _5551 = _3827;
              _5552 = _3828;
              _5553 = _5195;
              _5554 = _5196;
              _5555 = _5197;
              _5556 = _5229;
              _5557 = _5230;
              _5558 = _5231;
              __defer_5288_5549 = true;
            } else {
              if (!(_4367 >= 999.9f)) {
                _5534 = ((max(0.002f, _4367) * 0.4f) / ((_4235 * 100.0f) + 0.1f));
              } else {
                _5534 = 1000.0f;
              }
              _5535 = _5534 * _5534;
              _5545 = (((_4235 * 0.25f) * (0.022082746f / (_5233 * _5233))) * max(0.0f, (0.3f - _4393))) * ((exp2(_5535 * -0.48089835f) * 3.0f) + exp2(_5535 * -1.442695f));
              _5569 = (_5545 + _5229);
              _5570 = (_5545 + _5230);
              _5571 = (_5545 + _5231);
              __defer_5228_5568 = true;
            }
          }
        } else {
          _5569 = _5229;
          _5570 = _5230;
          _5571 = _5231;
          __defer_5228_5568 = true;
        }
      }
      if (__defer_5288_5549) {
        _5583 = ((_5198 * _4382) * _5550);
        _5584 = ((_5199 * _4383) * _5551);
        _5585 = ((_5200 * _4384) * _5552);
        _5586 = (_5556 * _4382);
        _5587 = (_5557 * _4383);
        _5588 = (_5558 * _4384);
        _5589 = _5553;
        _5590 = _5554;
        _5591 = _5555;
        _5592 = _5550;
        _5593 = _5551;
        _5594 = _5552;
        __defer_5228_5582 = true;
      }
    }
    if (__defer_5228_5568) {
      _5572 = _5569 * _4382;
      _5573 = _5570 * _4383;
      _5574 = _5571 * _4384;
      _5576 = (_5198 * _4382) * _3826;
      _5578 = (_5199 * _4383) * _3827;
      _5580 = (_5200 * _4384) * _3828;
      bool __branch_chain_5568;
      if (_4236 == 97) {
        _5596 = _5576;
        _5597 = _5578;
        _5598 = _5580;
        _5599 = _5572;
        _5600 = _5573;
        _5601 = _5574;
        _5602 = _5195;
        _5603 = _5196;
        _5604 = _5197;
        _5605 = _3826;
        _5606 = _3827;
        _5607 = _3828;
        __branch_chain_5568 = true;
      } else {
        _5583 = _5576;
        _5584 = _5578;
        _5585 = _5580;
        _5586 = _5572;
        _5587 = _5573;
        _5588 = _5574;
        _5589 = _5195;
        _5590 = _5196;
        _5591 = _5197;
        _5592 = _3826;
        _5593 = _3827;
        _5594 = _3828;
        if (_4344) {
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
          _5606 = _5593;
          _5607 = _5594;
          __branch_chain_5568 = true;
        } else {
          _5737 = _5586;
          _5738 = _5587;
          _5739 = _5588;
          _5740 = _5589;
          _5741 = _5590;
          _5742 = _5591;
          _5743 = _5583;
          _5744 = _5584;
          _5745 = _5585;
          __branch_chain_5568 = false;
        }
      }
      if (__branch_chain_5568) {
        __defer_5228_5595 = true;
      }
    }
    if (__defer_5228_5582) {
      if (_4344) {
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
        _5606 = _5593;
        _5607 = _5594;
        __defer_5228_5595 = true;
      } else {
        _5737 = _5586;
        _5738 = _5587;
        _5739 = _5588;
        _5740 = _5589;
        _5741 = _5590;
        _5742 = _5591;
        _5743 = _5583;
        _5744 = _5584;
        _5745 = _5585;
      }
    }
    if (__defer_5228_5595) {
      if (and((_123 < 1000.0f), (_3813 == 0.0h))) {
        if (!(abs(_3306) > 0.99f)) {
          _5615 = -0.0f - _3307;
          _5617 = rsqrt(dot(float3(_5615, 0.0f, _3305), float3(_5615, 0.0f, _3305)));  // [sem: invLength]
          _5621 = (_5617 * _5615);
          _5622 = (_5617 * _3305);
        } else {
          _5621 = 1.0f;
          _5622 = 0.0f;
        }
        _5624 = -0.0f - (_3306 * _5622);
        _5627 = (_5622 * _3305) - (_5621 * _3307);
        _5628 = _5621 * _3306;
        _5630 = rsqrt(dot(float3(_5624, _5627, _5628), float3(_5624, _5627, _5628)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5638 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5621, 0.0f, _5622), float3(_3968, _3969, _3971)), dot(float3((_5630 * _5624), (_5627 * _5630), (_5630 * _5628)), float3(_3968, _3969, _3971))), 0.0f);
        _5642 = _5638.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5643 = _5638.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5644 = _5638.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5646 = rsqrt(dot(float3(_5642, _5643, _5644), float3(_5642, _5643, _5644)));  // [sem: invLength]
        _5650 = (_5642 * _5646) + _4271;
        _5651 = (_5643 * _5646) + _4272;
        _5652 = (_5644 * _5646) + _4273;
        _5654 = rsqrt(dot(float3(_5650, _5651, _5652), float3(_5650, _5651, _5652)));  // [sem: invLength]
        _5655 = _5650 * _5654;
        _5656 = _5651 * _5654;
        _5657 = _5652 * _5654;
        _5669 = abs(((_104 * 2.0f) * _4252) + -1.0f);
        _5670 = abs(1.0f - ((_105 * 2.0f) * _4253));
        _5673 = saturate(_5669 * _5669);  // [sem: expr_sat]
        _5674 = saturate(_5670 * _5670);  // [sem: expr_sat]
        _5688 = dot(float3((-0.0f - _5655), (-0.0f - _5656), (-0.0f - _5657)), float3(_4379, _4380, _4381));
        _5690 = saturate(dot(float3(_5655, _5656, _5657), float3(_1710, _1711, _1712)));  // [sem: expr_sat]
        _5692 = saturate(1.0f - _5193);  // [sem: expr_sat]
        _5693 = _5692 * _5692;
        _5695 = (_5693 * _5693) * _5692;
        _5711 = 1.0f - ((_5194 * _5194) * 0.9999f);
        _5718 = (max((((3.1830987e-05f / (_5711 * _5711)) * (0.5f / ((((_5690 * 0.9999f) + 0.0001f) * _5688) + (_5690 * ((_5688 * 0.9999f) + 0.0001f))))) * (lerp(_5695, 1.0f, 0.08f))), 0.0f) * saturate(_5688)) + (exp2(log2(saturate(dot(float3(_1710, _1711, _1712), float3(_5655, _5656, _5657)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5723 = saturate(1.0f - (_123 * 0.001f)) * ((1.0f - ((_5674 * _5674) * (3.0f - (_5674 * 2.0f)))) * (1.0f - ((_5673 * _5673) * (3.0f - (_5673 * 2.0f)))));
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = _5603;
        _5742 = _5604;
        _5743 = ((((_5723 * _4382) * _5605) * _5718) + _5596);
        _5744 = ((((_5723 * _4383) * _5606) * _5718) + _5597);
        _5745 = ((((_5723 * _4384) * _5607) * _5718) + _5598);
      } else {
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5602;
        _5741 = _5603;
        _5742 = _5604;
        _5743 = _5596;
        _5744 = _5597;
        _5745 = _5598;
      }
    }
    _5752 = _5737 + _3814;
    _5753 = _5738 + _3815;
    _5754 = _5739 + _3816;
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
          float3(_4379, _4380, _4381),
          float3(float(select(_1664, _206, _3860)), float(select(_1664, _207, _3861)), float(select(_1664, _208, _3862))),
          _4393,
          float3(_3826, _3827, _3828),
          float3(_4382, _4383, _4384));
      _5752 += _rndx_ft.x;
      _5753 += _rndx_ft.y;
      _5754 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5756 = _frameNumber.x;
    _5757 = (uint)((uint)(_5756)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5757)) + (uint)((uint)(_101)))) | (int)((int)((uint)((uint)(_5757)) + (uint)((uint)(_103))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_101) >> 5), ((int)(_103) >> 5))] = float4((half)(half(_5752)), (half)(half(_5753)), (half)(half(_5754)), 1.0f);
    }
    _5772 = ((uint)(_4236 & 24) > (uint)23);
    if (_4312) {
      _5789 = saturate(exp2((_4307 * _4307) * (_123 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5779 = _cavityParams.z;
      _5789 = select((_5779 > 0.0f), select(_188, 0.0f, _1704), 1.0f);  // [sem: expr_sat]
    }
    _5791 = _cavityParams.x;
    _5811 = _lightingParams.x;
    _5813 = _sunDirection.y;
    bool __branch_chain_5788;
    if (_5813 > 0.0f) {
      __branch_chain_5788 = true;
    } else {
      _5817 = _moonDirection.y;
      if (_5813 > _5817) {
        __branch_chain_5788 = true;
      } else {
        __branch_chain_5788 = false;
      }
    }
    if (__branch_chain_5788) {
      _5820 = _sunDirection.x;
      _5821 = _sunDirection.z;
      _5826 = _5820;
      _5827 = _5813;
      _5828 = _5821;
    } else {
      _5823 = _moonDirection.x;
      _5824 = _moonDirection.z;
      _5826 = _5823;
      _5827 = _5817;
      _5828 = _5824;
    }
    if (and((_1102 > 0.0f), (_4236 == 55))) {
      _5834 = saturate(dot(float3(_4219, _4220, _4221), float3(_1710, _1711, _1712)));  // [sem: expr_sat]
      _5837 = 1.0f - saturate(dot(float3(_3305, _3306, _3307), float3(_1710, _1711, _1712)));
      _5838 = _5837 * _5837;
      _5842 = (1.0f - ((_5838 * _5838) * _5837)) * 0.96f;
      _5849 = sqrt(((_5834 * _5834) * 0.354308f) + 0.645692f) * ((_1103 * 0.9071999f) + 0.898f);
      _5850 = _5849 * 2.2256844f;
      _5851 = _5849 * 1.9968051f;
      _5852 = _5849 * 1.805706f;
      _5853 = _5849 * 1.6498927f;
      _5870 = 8.570963f / _5849;
      _5871 = _5870 * 0.4493f;
      _5872 = _5870 * 0.5008f;
      _5873 = _5870 * 0.5538f;
      _5874 = _5870 * 0.6061f;
      _5875 = _5871 * abs(_5850 - floor(_5850 + 0.5f));
      _5876 = _5872 * abs(_5851 - floor(_5851 + 0.5f));
      _5877 = _5873 * abs(_5852 - floor(_5852 + 0.5f));
      _5878 = _5874 * abs(_5853 - floor(_5853 + 0.5f));
      _5879 = _5871 - _5875;
      _5880 = _5872 - _5876;
      _5881 = _5873 - _5877;
      _5882 = _5874 - _5878;
      _5907 = exp2((_5879 * _5879) * -1.442695f) + exp2((_5875 * _5875) * -1.442695f);
      _5908 = exp2((_5880 * _5880) * -1.442695f) + exp2((_5876 * _5876) * -1.442695f);
      _5909 = exp2((_5881 * _5881) * -1.442695f) + exp2((_5877 * _5877) * -1.442695f);
      _5910 = exp2((_5882 * _5882) * -1.442695f) + exp2((_5878 * _5878) * -1.442695f);
      _5923 = _5842 * _1102;
      _5924 = saturate((dot(float4(_5907, _5908, _5909, _5910), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5923;
      _5925 = saturate((dot(float4(_5907, _5908, _5909, _5910), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5923;
      _5926 = saturate((dot(float4(_5907, _5908, _5909, _5910), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5923;
      _5927 = _5826 - _1079;
      _5928 = _5827 - _1080;
      _5929 = _5828 - _1081;
      _5931 = rsqrt(dot(float3(_5927, _5928, _5929), float3(_5927, _5928, _5929)));  // [sem: invLength]
      _5936 = saturate(dot(float3(_4219, _4220, _4221), float3((_5931 * _5927), (_5931 * _5928), (_5931 * _5929))));  // [sem: expr_sat]
      _5938 = saturate(dot(float3(_4219, _4220, _4221), float3(_5826, _5827, _5828)));  // [sem: expr_sat]
      _5941 = 1.0f - ((_5936 * _5936) * 0.9919f);
      _5944 = (_5834 * 2.0f) * _5938;
      _5955 = 1.0f - saturate(dot(float3(_3305, _3306, _3307), float3(_5826, _5827, _5828)));
      _5956 = _5955 * _5955;
      _5962 = ((_5811 * 0.96f) * (((0.0012891551f / max(((((_5938 + _5834) - _5944) * 0.09f) + _5944), 1e-05f)) * _5938) / (_5941 * _5941))) * (1.0f - ((_5956 * _5956) * _5955));
      _5973 = saturate(0.9875406f - ((1.0f - _5834) * 0.00161676f)) * _5842;
      _5993 = ((1.0f - _5924) * _5752);
      _5994 = ((1.0f - _5925) * _5753);
      _5995 = ((1.0f - _5926) * _5754);
      _5996 = (((((_4174 * _3826) * _5962) + (_5973 * (max(_3531, 0.0f) / max(((_3522 * _2552) + _3523), 0.001f)))) * _5924) + _3531);
      _5997 = (((((_4175 * _3827) * _5962) + (_5973 * (max(_3533, 0.0f) / max(((_3522 * _2553) + _3523), 0.001f)))) * _5925) + _3533);
      _5998 = (((((_4176 * _3828) * _5962) + (_5973 * (max(_3535, 0.0f) / max(((_3522 * _2554) + _3523), 0.001f)))) * _5926) + _3535);
    } else {
      _5993 = _5752;
      _5994 = _5753;
      _5995 = _5754;
      _5996 = _3531;
      _5997 = _3533;
      _5998 = _3535;
    }
    _6000 = _underwaterLightExtinction;
    if (!(_6000 == 0.0f)) {
      _6004 = _atmosphereSeaBaseline;
      _6006 = _viewPos.y;
      _6007 = _underwaterExtinctionStartDepth;
      _6010 = _underwaterExtinctionEndDepth;
      _6015 = saturate(((_6004 - _6007) - _6006) / (_6010 - _6007));  // [sem: expr_sat]
    } else {
      _6015 = 0.0f;  // [sem: expr_sat]
    }
    _6017 = _underwatertExtinctionScale.x;
    _6022 = _exposure0.x;
    _6024 = _inverseExposureBoostMax;
    _6028 = exp2(((-0.0f - ((_6000 * _6015) * _6017)) / min(_6024, max(1.0f, _6022))) * 1.442695f);
    _6041 = select(_4309, 1.0f, (select((_5791 == 0.0f), 1.0f, _5789) * select(and(_187, _5772), (1.0f - _1704), 1.0f)));
    _6045 = min(60000.0f, ((_5996 - min(0.0f, (-0.0f - (_5743 * _6028)))) * _6041));
    _6046 = min(60000.0f, ((_5997 - min(0.0f, (-0.0f - (_5744 * _6028)))) * _6041));
    _6047 = min(60000.0f, ((_5998 - min(0.0f, (-0.0f - (_5745 * _6028)))) * _6041));
    _6049 = _renderParams.x;
    _6050 = 1.0f - _6049;
    _6057 = half((_6049 * _4181) + _6050);
    _6058 = half((_6049 * _4182) + _6050);
    _6059 = half((_6049 * _4183) + _6050);
    _6060 = _4236 & -5;
    if (!or(((uint)((int)(_4236) + (int)(-53)) < (uint)2), (_6060 == 33))) {
      if (_6060 == 51) {
        _6076 = _3813;
        _6077 = saturate(((float(_6057) + float(_6058)) + float(_6059)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6076 = _3813;
        _6077 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6076 = 0.0h;
      _6077 = 1.0f;  // [sem: expr_sat]
    }
    _6078 = float(_6076);
    _6079 = float(_6057);
    _6080 = float(_6058);
    _6081 = float(_6059);
    _6087 = (0.7f / min(max(max(max(_6079, _6080), _6081), 0.01f), 0.7f)) * _6077;
    _6094 = ((_6087 * _6079) + -0.04f) * _6078;
    _6095 = ((_6087 * _6080) + -0.04f) * _6078;
    _6096 = ((_6087 * _6081) + -0.04f) * _6078;
    _6097 = _6094 + 0.04f;
    _6098 = _6095 + 0.04f;
    _6099 = _6096 + 0.04f;
    if (or(_4338, or(_4403, or(_4402, or((_4236 == 33), (_4236 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _6111 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1718), (1.0f - max(0.02f, float(_279)))), 0.0f);
      _6115 = _6111.x;
      _6116 = _6111.y;
    } else {
      _6115 = _3522;
      _6116 = _3523;
    }
    _6120 = (_6115 * _6097) + _6116;
    _6121 = (_6115 * _6098) + _6116;
    _6122 = (_6115 * _6099) + _6116;
    _6124 = (1.0f - _6115) - _6116;
    _6131 = ((0.96f - _6094) * 0.04761905f) + _6097;
    _6132 = ((0.96f - _6095) * 0.04761905f) + _6098;
    _6133 = ((0.96f - _6096) * 0.04761905f) + _6099;
    _6150 = saturate(1.0f - _3808);  // [sem: expr_sat]
    _6151 = (((_6120 * _6131) / (1.0f - (_6124 * _6131))) * _6124) * _6150;
    _6152 = (((_6121 * _6132) / (1.0f - (_6124 * _6132))) * _6124) * _6150;
    _6153 = (((_6122 * _6133) / (1.0f - (_6124 * _6133))) * _6124) * _6150;
    _6164 = float(1.0h - _6076);
    _6174 = half(((_6164 * _6079) * saturate((1.0f - _6120) - _6151)) + _6151);
    _6175 = half(((_6164 * _6080) * saturate((1.0f - _6121) - _6152)) + _6152);
    _6176 = half(((_6164 * _6081) * saturate((1.0f - _6122) - _6153)) + _6153);
    _6177 = (_4236 == 65);
    if (_6177) {
      _6185 = _exposure2.x;
      _6186 = max(1e-06f, _6185);
      _6194 = (exp2(log2(saturate(dot(float3(_4219, _4220, _4221), float3(_1710, _1711, _1712)))) * 16.0f) * 50.265484f) / (((_6186 * _6186) * 1e+06f) + 1.0f);
      _6211 = (((((float(_6174) * _5993) * _6194) - _5993) * _1668) + _5993);
      _6212 = (((((float(_6175) * _5994) * _6194) - _5994) * _1668) + _5994);
      _6213 = (((((float(_6176) * _5995) * _6194) - _5995) * _1668) + _5995);
    } else {
      _6211 = _5993;
      _6212 = _5994;
      _6213 = _5995;
    }
    _6215 = _renderParams2.x;
    if (and(_4309, (_6215 == 0.0f))) {
      _6229 = true;
      _6230 = (half)(exp2((half)((half)(log2(_6174)) * 0.5h)));
      _6231 = (half)(exp2((half)((half)(log2(_6175)) * 0.5h)));
      _6232 = (half)(exp2((half)((half)(log2(_6176)) * 0.5h)));
    } else {
      _6229 = false;
      _6230 = _6174;
      _6231 = _6175;
      _6232 = _6176;
    }
    _6233 = float(_6230);
    _6234 = float(_6231);
    _6235 = float(_6232);
    _6239 = (min(65535.0f, _5740) + _3817) + (_6233 * _6211);
    _6240 = (min(65535.0f, _5741) + _3818) + (_6234 * _6212);
    _6241 = (min(65535.0f, _5742) + _3819) + (_6235 * _6213);
    _6270 = exp2((saturate(_1104) * 20.0f) + -8.0f) + -0.00390625f;
    _6271 = _6270 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6272 = _6270 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6273 = _6270 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6286 = ((_6271 * 0.61312f) + (_6272 * 0.33951f)) + (_6273 * 0.04737f);
    _6287 = ((_6271 * 0.0702f) + (_6272 * 0.91636f)) + (_6273 * 0.01345f);
    _6288 = ((_6271 * 0.02062f) + (_6272 * 0.10958f)) + (_6273 * 0.8698f);
    if (_1033) {
      _6294 = (_6286 + _6239);
      _6295 = (_6287 + _6240);
      _6296 = (_6288 + _6241);
    } else {
      _6294 = _6239;
      _6295 = _6240;
      _6296 = _6241;
    }
    _6306 = (_6294 * select(_6229, _6233, 1.0f)) + (_6078 * _6045);
    _6307 = (_6295 * select(_6229, _6234, 1.0f)) + (_6078 * _6046);
    _6308 = (_6296 * select(_6229, _6235, 1.0f)) + (_6078 * _6047);
    if (!_144) {
      _6310 = QuadReadLaneAt(_6306, 0);
      _6311 = QuadReadLaneAt(_6307, 0);
      _6312 = QuadReadLaneAt(_6308, 0);
      _6313 = QuadReadLaneAt(_6306, 1);
      _6314 = QuadReadLaneAt(_6307, 1);
      _6315 = QuadReadLaneAt(_6308, 1);
      _6319 = QuadReadLaneAt(_6306, 2);
      _6320 = QuadReadLaneAt(_6307, 2);
      _6321 = QuadReadLaneAt(_6308, 2);
      _6325 = QuadReadLaneAt(_6306, 3);
      _6326 = QuadReadLaneAt(_6307, 3);
      _6327 = QuadReadLaneAt(_6308, 3);
      _6335 = ((((_6313 + _6310) + _6319) + _6325) * 0.25f);
      _6336 = ((((_6314 + _6311) + _6320) + _6326) * 0.25f);
      _6337 = ((((_6315 + _6312) + _6321) + _6327) * 0.25f);
    } else {
      _6335 = _6306;
      _6336 = _6307;
      _6337 = _6308;
    }
    _6340 = ((((int)(_101) | (int)(_103)) & 1) == 0);
    [branch]
    if (_6340) {
      _6342 = dot(float3(_6335, _6336, _6337), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_101) >> 1), ((int)(_103) >> 1))] = float4(min(60000.0f, _6335), min(60000.0f, _6336), min(60000.0f, _6337), min(60000.0f, select((_2304 != 0), (-0.0f - _6342), _6342)));
    }
    if (!_144) {
      _6355 = QuadReadLaneAt(_6045, 0);
      _6356 = QuadReadLaneAt(_6046, 0);
      _6357 = QuadReadLaneAt(_6047, 0);
      _6358 = QuadReadLaneAt(_6045, 1);
      _6359 = QuadReadLaneAt(_6046, 1);
      _6360 = QuadReadLaneAt(_6047, 1);
      _6364 = QuadReadLaneAt(_6045, 2);
      _6365 = QuadReadLaneAt(_6046, 2);
      _6366 = QuadReadLaneAt(_6047, 2);
      _6370 = QuadReadLaneAt(_6045, 3);
      _6371 = QuadReadLaneAt(_6046, 3);
      _6372 = QuadReadLaneAt(_6047, 3);
      _6380 = ((((_6358 + _6355) + _6364) + _6370) * 0.25f);
      _6381 = ((((_6359 + _6356) + _6365) + _6371) * 0.25f);
      _6382 = ((((_6360 + _6357) + _6366) + _6372) * 0.25f);
    } else {
      _6380 = _6045;
      _6381 = _6046;
      _6382 = _6047;
    }
    _6397 = _isPhotosensitiveMode_isAllolwBlood;
    _6402 = _exposure0.y;
    _6405 = (min(_6402, 20.0f) * 0.01f) * select(((_6397 & 2) != 0), 0.02f, 1.0f);
    _6412 = max(min(60000.0f, (_6405 * (pow(_6380, 1.25f)))), 1e-05f);
    _6413 = max(min(60000.0f, (_6405 * (pow(_6381, 1.25f)))), 1e-05f);
    _6414 = max(min(60000.0f, (_6405 * (pow(_6382, 1.25f)))), 1e-05f);
    _6420 = (max(max(_6412, _6413), _6414) + min(min(_6412, _6413), _6414)) * 0.5f;
    _6424 = min(_6420, 100.0f);
    _6425 = _6424 * (_6412 / _6420);
    _6426 = _6424 * (_6413 / _6420);
    _6427 = _6424 * (_6414 / _6420);
    _6428 = (float)((int)(_101));
    _6429 = (float)((int)(_103));
    _6433 = _bufferSizeAndInvSize.z;
    _6434 = _bufferSizeAndInvSize.w;
    _6436 = _glareSourceSpecularSize.x;
    _6437 = _glareSourceSpecularSize.y;
    _6438 = (float)((uint)((uint)(_6436)));
    _6439 = (float)((uint)((uint)(_6437)));
    _6440 = _6438 * _6433;
    _6442 = _6439 * _6434;
    _6446 = (int)(floor(_6440 * (_6428 + 1.0f)));
    _6447 = (int)(floor(_6442 * (_6429 + 1.0f)));
    if (_6340) {
      [branch]
      if (and((_6447 != ((int)(floor(_6442 * (_6429 + -1.0f))))), (_6446 != ((int)(floor(_6440 * (_6428 + -1.0f))))))) {
        _6467 = ((((float)((int)(_6446))) + 0.5f) / _6438) + _1794;
        _6468 = ((((float)((int)(_6447))) + 0.5f) / _6439) - _1795;
        _6470 = _glareSourceSpecularHistoryWeight;
        _6480 = select(or(or((_6467 < 0.0f), (_6467 > 1.0f)), or((_6468 < 0.0f), (_6468 > 1.0f))), 1.0f, saturate(max(_6470, max(_2508, saturate(1.0f - (saturate(_2338) * 2.0f))))));
        [branch]
        if (_6480 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6485 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6467, _6468), 0.0f);
          _6492 = min(0.0f, (-0.0f - _6485.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6493 = min(0.0f, (-0.0f - _6485.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6494 = min(0.0f, (-0.0f - _6485.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6505 = (((_6492 + _6425) * _6480) - _6492);
          _6506 = (((_6493 + _6426) * _6480) - _6493);
          _6507 = (((_6494 + _6427) * _6480) - _6494);
        } else {
          _6505 = _6425;
          _6506 = _6426;
          _6507 = _6427;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6446, _6447)] = float3(_6505, _6506, _6507);
      }
    }
    if (_5772) {
      _6519 = and((_6076 == 0.0h), and(and((_6230 < 0.010002136h), (_6231 < 0.010002136h)), (_6232 < 0.010002136h)));
    } else {
      _6519 = false;
    }
    _6520 = (_4236 == 96);
    if (or(or(_5772, or(_6520, _4309)), and((_123 <= 10.0f), _4338))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_101, _103)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6045)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6046)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6047)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3275)))))));
      _6545 = _enableSpecularBlur;
      bool __defer_6526_6550 = false;
      if (or(_4309, (_6545 != 0))) {
        if (!_6177) {
          __defer_6526_6550 = true;
        } else {
          _6559 = _6294;
          _6560 = _6295;
          _6561 = _6296;
        }
      } else {
        if (_6520) {
          __defer_6526_6550 = true;
        } else {
          _6559 = _6294;
          _6560 = _6295;
          _6561 = _6296;
        }
      }
      if (__defer_6526_6550) {
        _6559 = (_6294 + _6045);
        _6560 = (_6295 + _6046);
        _6561 = (_6296 + _6047);
      }
    } else {
      _6559 = (_6294 + _6045);
      _6560 = (_6295 + _6046);
      _6561 = (_6296 + _6047);
    }
    if (and(_1033, ((uint)((int)(_4236) + (int)(-51)) > (uint)16))) {
      _6566 = dot(float3(_6286, _6287, _6288), float3(0.212671f, 0.71516f, 0.072169f));
      _6570 = max((max(_6566, 1.0f) / max(_6566, 0.1f)), 0.0f);
      _6581 = ((_6559 - _6286) + (_6570 * _6286));
      _6582 = ((_6560 - _6287) + (_6570 * _6287));
      _6583 = ((_6561 - _6288) + (_6570 * _6288));
    } else {
      _6581 = _6559;
      _6582 = _6560;
      _6583 = _6561;
    }
    _6584 = min(60000.0f, _6581);
    _6585 = min(60000.0f, _6582);
    _6586 = min(60000.0f, _6583);
    if (!_128) {
      [branch]
      if (_6519) {
        _6591 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].x;
        _6592 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].y;
        _6593 = __3__38__0__1__g_sceneColorUAV[int2(_101, _103)].z;
        _6598 = (_6591 + _6584);
        _6599 = (_6592 + _6585);
        _6600 = (_6593 + _6586);
      } else {
        _6598 = _6584;
        _6599 = _6585;
        _6600 = _6586;
      }
      _6602 = _renderParams.y;
      if (!(_6602 == 0.0f)) {
        _6606 = _exposure3.w;
        _6609 = dot(float3(_6598, _6599, _6600), float3(0.212671f, 0.71516f, 0.072169f));
        _6610 = min((max(0.01f, _6606) * 4096.0f), _6609);
        _6614 = max(1e-09f, _6609);
        _6619 = ((_6610 * _6598) / _6614);
        _6620 = ((_6610 * _6599) / _6614);
        _6621 = ((_6610 * _6600) / _6614);
      } else {
        _6619 = _6598;
        _6620 = _6599;
        _6621 = _6600;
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
        _6619 *= _rndx_ao;
        _6620 *= _rndx_ao;
        _6621 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_101, _103)] = float4(_6619, _6620, _6621, 1.0f);
    }
  }
}
