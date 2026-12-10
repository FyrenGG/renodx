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

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t78, space36);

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
  int _71;
  int _72;
  int4 _80;
  int _81;
  int _82;
  int _83;
  int _84;
  int _90;
  int _94;
  uint _100;
  uint _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _108;
  float _109;
  float _110;
  float _111;
  float _113;
  uint2 _116;
  int _118;
  float _120;
  float _121;
  float _122;
  bool _127;
  float _128;
  float _129;
  bool _130;
  float _131;
  bool _132;
  float _133;
  bool _134;
  float _135;
  bool _136;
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
  float _1646;
  half _1647;
  float _1648;
  float _1649;
  float _1650;
  int _1651;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  bool _1712;
  bool _1713;
  bool _1716;
  bool _1717;
  bool _1718;
  float _1736;
  float _1747;
  float _1748;
  half _1758;
  half _1759;
  half _1760;
  half _1761;
  half _1762;
  float _1763;
  float _1764;
  float _1776;
  bool _1799;
  float _1808;
  float _1849;
  float _1850;
  float _1938;
  float _2016;
  float _2195;
  float _2196;
  float _2197;
  float _2198;
  int _2199;
  float _2362;
  int _2363;
  float _2420;
  float _2432;
  float _2464;
  float _2551;
  float _2552;
  float _2553;
  float _2554;
  float _2556;
  float _2557;
  float _2558;
  float _2559;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2567;
  float _2593;
  float _2618;
  bool _2632;
  half _2675;
  int _2676;
  float _2677;
  float _2678;
  float _2679;
  float _2697;
  float _2801;
  float _2820;
  float _2824;
  float _2848;
  float _2954;
  bool _2955;
  float _2956;
  float _2973;
  float _2982;
  float _2999;
  float _3113;
  int _3114;
  int _3115;
  float _3116;
  float _3117;
  float _3118;
  float _3119;
  float _3281;
  float _3282;
  float _3283;
  float _3284;
  float _3365;
  float _3378;
  float _3379;
  float _3380;
  float _3434;
  float _3435;
  float _3499;
  float _3500;
  float _3501;
  float _3570;
  float _3571;
  float _3572;
  float _3587;
  float _3588;
  float _3589;
  float _3590;
  float _3591;
  bool _3653;
  bool _3654;
  float _3692;
  float _3693;
  float _3694;
  float _3695;
  float _3761;
  float _3764;
  float _3765;
  float _3766;
  float _3767;
  float _3802;
  float _3803;
  float _3804;
  float _3819;
  float _3820;
  float _3821;
  float _3822;
  float _3851;
  float _3852;
  float _3853;
  float _3854;
  float _3855;
  half _3862;
  half _3863;
  half _3864;
  half _3865;
  half _3866;
  float _3867;
  float _3873;
  half _3874;
  half _3875;
  half _3876;
  half _3877;
  half _3878;
  float _3879;
  float _3880;
  float _3881;
  float _3882;
  float _3883;
  float _3884;
  half _3925;
  half _3926;
  half _3927;
  float _3942;
  float _3943;
  float _3944;
  float _3968;
  float _4002;
  float _4026;
  float _4091;
  float _4189;
  float _4190;
  float _4191;
  bool _4254;
  bool _4274;
  bool _4276;
  bool _4277;
  float _4300;
  int _4301;
  float _4302;
  float _4303;
  float _4304;
  float _4305;
  float _4352;
  float _4353;
  float _4390;
  float _4397;
  float _4398;
  float _4399;
  bool _4425;
  bool _4428;
  bool _4429;
  float _4446;
  float _4447;
  float _4448;
  float _4488;
  float _4630;
  float _4796;
  float _4797;
  float _4798;
  float _4799;
  float _4800;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4976;
  float _4977;
  float _4978;
  float _4979;
  float _4980;
  float _4981;
  float _4982;
  float _4983;
  float _4984;
  float _5074;
  float _5075;
  float _5076;
  float _5115;
  float _5116;
  float _5117;
  float _5120;
  float _5121;
  float _5122;
  float _5148;
  float _5149;
  float _5150;
  float _5151;
  float _5152;
  float _5153;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float _5225;
  float _5226;
  float _5227;
  float _5228;
  float _5260;
  float _5261;
  float _5262;
  float _5263;
  float _5264;
  float _5265;
  float _5266;
  float _5267;
  float _5268;
  float _5269;
  float _5270;
  float _5282;
  float _5283;
  float _5284;
  float _5296;
  float _5297;
  float _5298;
  float _5612;
  float _5638;
  float _5639;
  float _5640;
  float _5641;
  float _5642;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5657;
  float _5658;
  float _5659;
  float _5660;
  float _5661;
  float _5662;
  float _5663;
  float _5664;
  float _5665;
  float _5666;
  float _5667;
  float _5668;
  float _5682;
  float _5683;
  float _5798;
  float _5799;
  float _5800;
  float _5801;
  float _5802;
  float _5803;
  float _5804;
  float _5805;
  float _5806;
  float _5850;
  float _5887;
  float _5888;
  float _5889;
  float _6054;
  float _6055;
  float _6056;
  float _6057;
  float _6058;
  float _6059;
  float _6076;
  float _6369;
  float _6370;
  float _6371;
  half _6410;
  float _6411;
  float _6449;
  float _6450;
  float _6545;
  float _6546;
  float _6547;
  bool _6563;
  half _6564;
  half _6565;
  half _6566;
  float _6628;
  float _6629;
  float _6630;
  float _6669;
  float _6670;
  float _6671;
  bool _6697;
  float _6739;
  float _6740;
  float _6741;
  float _6761;
  float _6762;
  float _6763;
  float _6778;
  float _6779;
  float _6780;
  float _6799;
  float _6800;
  float _6801;
  uint4 _145;
  float4 _151;
  half _160;
  half _164;
  half _169;
  half _173;
  half _178;
  half _182;
  uint _185;
  bool _186;
  bool _187;
  float _197;
  float _198;
  float _199;
  float _201;
  half _205;
  half _206;
  half _207;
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
  float _985;
  float _986;
  float _987;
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
  float _1590;
  float _1591;
  float _1592;
  float4 _1594;
  float4 _1601;
  float4 _1611;
  float4 _1621;
  float _1635;
  float _1664;
  float _1665;
  float _1666;
  half2 _1668;
  half2 _1675;
  half2 _1684;
  half2 _1693;
  float _1700;
  bool _1704;
  bool _1709;
  float _1721;
  bool _1723;
  bool _1724;
  float _1727;
  bool _1729;
  bool _1731;
  uint _1738;
  half _1749;
  bool _1753;
  int _1765;
  bool _1766;
  bool _1767;
  bool _1768;
  float _1769;
  float _1770;
  float _1771;
  float _1772;
  float _1777;
  int _1778;
  bool _1779;
  float _1810;
  float _1811;
  float _1812;
  float _1814;
  float _1815;
  float _1816;
  float _1818;
  float _1819;
  float _1820;
  float _1822;
  float _1823;
  float _1824;
  float _1836;
  float2 _1843;
  float _1852;
  float _1855;
  float _1856;
  float _1864;
  float _1866;
  float _1867;
  float _1870;
  float _1871;
  int _1874;
  int _1875;
  float _1876;
  float _1877;
  float _1880;
  float _1881;
  float _1882;
  float _1883;
  int4 _1885;
  int _1908;
  float _1929;
  float _1930;
  float _1931;
  float _1933;
  float _1934;
  float _1935;
  float _1944;
  float _1945;
  float _1946;
  float _1947;
  float _1948;
  float _1949;
  float _1953;
  float _1970;
  float _1971;
  float _1974;
  bool _1989;
  float _1991;
  float _1993;
  bool _1997;
  float _2000;
  float _2001;
  float _2002;
  float _2022;
  float _2027;
  float _2028;
  float _2029;
  float _2030;
  float _2031;
  float _2032;
  float _2033;
  float _2034;
  float _2036;
  float _2049;
  float _2050;
  float _2051;
  float _2052;
  int _2054;
  int _2055;
  int _2056;
  int _2057;
  bool _2079;
  int _2081;
  bool _2083;
  int _2085;
  bool _2087;
  int _2089;
  bool _2091;
  bool _2104;
  bool _2106;
  bool _2115;
  bool _2137;
  int4 _2201;
  float _2220;
  float _2221;
  float _2222;
  float _2224;
  float _2229;
  float _2244;
  float _2245;
  float _2246;
  float _2248;
  float _2253;
  float _2268;
  float _2269;
  float _2270;
  float _2272;
  float _2277;
  float _2292;
  float _2293;
  float _2294;
  float _2296;
  float _2301;
  float _2304;
  float _2321;
  float _2322;
  float _2323;
  float _2324;
  float _2329;
  float _2331;
  float _2333;
  float _2335;
  float _2337;
  float _2338;
  float _2339;
  float _2340;
  int _2343;
  int _2344;
  int _2352;
  int _2354;
  float _2365;
  float _2367;
  float _2370;
  float _2373;
  uint _2374;
  half4 _2376;
  uint _2381;
  half4 _2382;
  half4 _2387;
  half4 _2392;
  float _2397;
  float _2406;
  float _2411;
  float _2422;
  float _2424;
  float _2427;
  bool _2428;
  bool _2433;
  float _2434;
  float4 _2437;
  float _2442;
  float _2444;
  float _2446;
  float _2447;
  float _2448;
  float _2449;
  float _2459;
  float _2505;
  float _2506;
  float _2507;
  float _2523;
  float _2524;
  float _2525;
  float _2530;
  float _2546;
  float _2574;
  float _2575;
  float _2576;
  float _2584;
  float _2585;
  float _2586;
  float _2594;
  float _2600;
  float _2610;
  float _2611;
  float _2612;
  float _2613;
  bool _2624;
  bool _2634;
  half _2637;
  uint _2660;
  int _2662;
  float4 _2669;
  float _2670;
  float _2671;
  float _2680;
  float _2681;
  float _2685;
  float _2688;
  float _2700;
  float _2701;
  float _2703;
  float _2704;
  float _2705;
  float _2707;
  float _2708;
  float _2709;
  float _2711;
  float _2712;
  float _2713;
  float _2715;
  float _2716;
  float _2717;
  float _2719;
  float _2723;
  float _2727;
  float _2729;
  float _2737;
  float _2738;
  float _2739;
  float _2740;
  float _2741;
  float _2742;
  float _2743;
  float _2750;
  int _2752;
  bool _2755;
  float _2757;
  float _2758;
  float _2759;
  float _2760;
  float _2761;
  float _2763;
  float _2766;
  float _2792;
  float _2803;
  float _2809;
  float _2826;
  float _2830;
  float _2834;
  float _2849;
  float _2850;
  float _2863;
  float _2864;
  float _2865;
  float _2866;
  float _2883;
  float _2884;
  float _2885;
  float _2886;
  float _2906;
  float _2915;
  float _2922;
  float _2924;
  float _2940;
  float _2957;
  float _2958;
  bool _2960;
  float _2978;
  float _2992;
  float _3000;
  int _3001;
  bool _3002;
  float _3009;
  float _3010;
  float _3013;
  float _3014;
  int _3017;
  int _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3022;
  float _3023;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  float _3028;
  float _3031;
  float _3034;
  int4 _3050;
  int _3057;
  float _3086;
  float _3087;
  float _3088;
  float _3089;
  uint _3120;
  half4 _3122;
  float _3135;
  uint _3141;
  half4 _3142;
  float _3155;
  half4 _3165;
  float _3178;
  half4 _3188;
  float _3201;
  float _3219;
  float _3220;
  float _3221;
  float _3230;
  float _3239;
  float _3240;
  float _3242;
  float _3249;
  float _3287;
  float _3289;
  float _3296;
  float _3300;
  float _3301;
  float _3308;
  float _3316;
  float _3326;
  float _3327;
  float _3328;
  float _3340;
  float _3345;
  bool _3346;
  int _3348;
  float _3355;
  float _3367;
  bool _3368;
  float _3369;
  float _3370;
  float _3371;
  float _3372;
  float _3382;
  float _3383;
  float _3384;
  bool _3386;
  float _3387;
  float _3388;
  float _3389;
  float2 _3404;
  float2 _3410;
  float _3417;
  float _3418;
  float _3420;
  float _3428;
  float _3430;
  float _3437;
  float _3440;
  float _3441;
  float _3443;
  float _3448;
  float _3449;
  float _3450;
  float _3451;
  float _3452;
  float _3453;
  float4 _3458;
  float _3462;
  float _3463;
  float _3464;
  float _3466;
  float _3470;
  float _3471;
  float _3472;
  float _3474;
  float2 _3487;
  float _3494;
  float _3507;
  float2 _3512;
  float2 _3517;
  float _3521;
  float _3523;
  float _3540;
  float _3544;
  float _3545;
  float _3546;
  float _3553;
  float2 _3577;
  float _3594;
  float _3596;
  float _3598;
  float _3600;
  float _3601;
  float _3602;
  float _3603;
  float _3624;
  float _3626;
  float _3627;
  float _3628;
  float4 _3634;
  int _3658;
  bool _3664;
  int _3667;
  int _3668;
  float _3674;
  float _3675;
  float4 _3686;
  float _3697;
  float _3699;
  float _3702;
  float _3705;
  float _3718;
  float _3719;
  float _3720;
  float _3725;
  int _3727;
  float _3730;
  float _3741;
  float _3759;
  float _3771;
  bool _3772;
  float _3775;
  float _3823;
  float _3824;
  float _3825;
  float _3830;
  float _3833;
  float _3840;
  float _3841;
  half4 _3886;
  float _3891;
  float _3892;
  float _3893;
  uint _3897;
  float _3913;
  float _3914;
  float _3915;
  float _3917;
  float _3929;
  bool _3930;
  float _3933;
  float _3936;
  float _3937;
  float _3939;
  float _3940;
  float _3947;
  float _3951;
  float _3953;
  float _3957;
  float _3959;
  float _3960;
  float _3963;
  float _3970;
  float _3975;
  float _3977;
  float _3985;
  float _3987;
  float _3991;
  float _3993;
  float _3994;
  float _3997;
  float _4004;
  float _4009;
  float _4011;
  float _4017;
  float _4018;
  float _4019;
  float _4020;
  float _4028;
  float _4030;
  float _4031;
  float _4032;
  float _4033;
  float _4034;
  float _4035;
  float _4036;
  float _4042;
  float _4047;
  float _4049;
  float _4053;
  float _4061;
  float _4068;
  float2 _4096;
  int _4100;
  float _4113;
  float _4114;
  float _4118;
  float _4120;
  float _4136;
  float _4137;
  float _4138;
  float _4154;
  float _4156;
  float _4162;
  float _4170;
  float _4174;
  float _4177;
  float _4183;
  float _4202;
  float _4203;
  float _4211;
  float _4213;
  float _4220;
  float _4221;
  float _4222;
  float _4223;
  float _4239;
  float _4240;
  float _4241;
  float _4243;
  float _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4256;
  float _4257;
  bool _4260;
  bool _4263;
  bool _4271;
  float _4284;
  float _4285;
  float _4286;
  uint16_t _4288;
  bool _4308;
  float _4312;
  float _4313;
  float _4314;
  float _4315;
  float _4317;
  float _4318;
  float _4326;
  float _4331;
  float _4332;
  float _4333;
  float _4335;
  float _4336;
  float _4337;
  float _4338;
  bool _4339;
  float _4343;
  float _4359;
  float _4369;
  float _4370;
  float _4371;
  float _4372;
  int _4373;
  bool _4374;
  bool _4377;
  float _4380;
  float _4391;
  float _4400;
  float _4401;
  bool _4403;
  float _4405;
  float _4406;
  float _4407;
  bool _4408;
  float _4434;
  float _4437;
  float _4440;
  float _4441;
  float _4443;
  float _4444;
  float _4449;
  float _4450;
  float _4451;
  float _4452;
  float _4453;
  float _4454;
  float _4456;
  float _4457;
  float _4458;
  float _4459;
  float _4460;
  float _4461;
  float _4463;
  float _4465;
  float _4466;
  float _4468;
  bool _4469;
  bool _4470;
  bool _4471;
  float _4473;
  float _4475;
  int _4479;
  int _4483;
  float _4502;
  float _4506;
  float4 _4511;
  float _4518;
  float _4519;
  float _4520;
  float _4521;
  float _4532;
  float _4533;
  float _4539;
  float _4543;
  float _4544;
  float _4545;
  float _4549;
  float _4550;
  float _4551;
  float _4558;
  float _4562;
  float _4567;
  float _4569;
  float _4571;
  int _4573;
  float _4578;
  float _4580;
  float _4581;
  float _4583;
  float _4584;
  float _4585;
  float _4586;
  float _4587;
  float _4591;
  float _4592;
  float _4593;
  float _4594;
  float _4596;
  float _4602;
  float _4608;
  float _4609;
  float _4615;
  float _4618;
  float _4634;
  float _4643;
  float _4648;
  float _4654;
  float _4655;
  float _4659;
  float _4660;
  float _4665;
  float _4677;
  float _4681;
  float _4691;
  float _4692;
  float _4696;
  float _4698;
  float _4699;
  float _4715;
  float _4722;
  float _4732;
  float _4743;
  float _4748;
  float _4767;
  float _4769;
  float _4771;
  float _4773;
  float _4780;
  float _4781;
  float _4782;
  float _4792;
  float _4793;
  float _4794;
  bool _4806;
  bool _4807;
  bool _4808;
  float _4815;
  float _4823;
  float _4829;
  float _4830;
  float _4831;
  float _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4842;
  float _4855;
  float _4858;
  float _4859;
  float _4861;
  float _4864;
  float _4865;
  float _4866;
  float _4870;
  float _4871;
  float _4872;
  float _4873;
  float _4874;
  float _4875;
  float _4887;
  float _4891;
  float _4895;
  float _4896;
  float _4897;
  float _4898;
  float _4910;
  float _4914;
  float _4930;
  float _4935;
  float _4936;
  float _4946;
  float _4971;
  float _4987;
  float _4988;
  float _4989;
  float _4990;
  float _4993;
  float _4994;
  float _4995;
  float _5000;
  float _5001;
  float _5028;
  float _5031;
  float _5032;
  float _5034;
  float _5037;
  float _5038;
  float _5042;
  float _5043;
  float _5044;
  float _5046;
  float _5047;
  float _5059;
  float _5063;
  float _5084;
  float _5096;
  float _5100;
  float _5107;
  float _5124;
  float _5125;
  float _5134;
  float _5158;
  float _5162;
  float _5163;
  float _5164;
  float _5165;
  float _5166;
  float _5167;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5173;
  float _5174;
  float _5175;
  float _5177;
  float _5179;
  float _5181;
  float _5192;
  float _5195;
  float _5250;
  float _5251;
  float _5252;
  float _5274;
  float _5288;
  float _5300;
  float _5304;
  float _5305;
  float _5307;
  float _5312;
  float _5320;
  float _5326;
  float _5328;
  float _5333;
  float _5348;
  float _5358;
  float _5361;
  float _5363;
  float _5379;
  float _5380;
  float _5381;
  float _5387;
  float2 _5396;
  float2 _5399;
  float2 _5402;
  float _5411;
  float _5412;
  float _5413;
  float _5414;
  float _5415;
  float _5416;
  float _5417;
  float _5418;
  float _5419;
  float _5420;
  float _5421;
  float _5422;
  float _5423;
  float _5424;
  float _5425;
  float _5426;
  float _5427;
  float _5428;
  float _5438;
  float _5439;
  float _5440;
  float _5441;
  float _5442;
  float _5443;
  float _5451;
  float _5452;
  float _5453;
  float _5454;
  float _5456;
  float _5457;
  float _5458;
  float _5459;
  float _5460;
  float _5461;
  float _5465;
  float _5466;
  float _5476;
  float _5499;
  float _5503;
  float _5507;
  float _5525;
  float _5532;
  float _5533;
  float _5534;
  float _5538;
  float _5545;
  float _5552;
  float _5560;
  float _5581;
  float _5613;
  float _5623;
  float _5647;
  float _5648;
  float _5649;
  float _5651;
  float _5653;
  float _5655;
  float _5676;
  float _5678;
  float _5685;
  float _5688;
  float _5689;
  float _5691;
  float4 _5699;
  float _5703;
  float _5704;
  float _5705;
  float _5707;
  float _5711;
  float _5712;
  float _5713;
  float _5715;
  float _5716;
  float _5717;
  float _5718;
  float _5730;
  float _5731;
  float _5734;
  float _5735;
  float _5749;
  float _5751;
  float _5753;
  float _5754;
  float _5756;
  float _5772;
  float _5779;
  float _5784;
  float _5813;
  float _5814;
  float _5815;
  int _5817;
  uint _5818;
  bool _5833;
  float _5840;
  float _5852;
  float _5872;
  float _5874;
  float _5878;
  float _5881;
  float _5882;
  float _5884;
  float _5885;
  float _5895;
  float _5898;
  float _5899;
  float _5903;
  float _5910;
  float _5911;
  float _5912;
  float _5913;
  float _5914;
  float _5931;
  float _5932;
  float _5933;
  float _5934;
  float _5935;
  float _5936;
  float _5937;
  float _5938;
  float _5939;
  float _5940;
  float _5941;
  float _5942;
  float _5943;
  float _5968;
  float _5969;
  float _5970;
  float _5971;
  float _5984;
  float _5985;
  float _5986;
  float _5987;
  float _5988;
  float _5989;
  float _5990;
  float _5992;
  float _5997;
  float _5999;
  float _6002;
  float _6005;
  float _6016;
  float _6017;
  float _6023;
  float _6034;
  float _6061;
  float _6065;
  float _6067;
  float _6068;
  float _6071;
  float _6078;
  float _6083;
  float _6085;
  float _6089;
  bool _6106;
  float _6107;
  float _6109;
  float _6110;
  float _6111;
  float _6120;
  float _6121;
  float _6131;
  float _6134;
  float _6140;
  float _6150;
  float _6156;
  float _6157;
  float _6158;
  float _6165;
  float _6167;
  float _6171;
  float _6172;
  float _6173;
  float _6177;
  float _6178;
  float _6179;
  float _6180;
  float _6182;
  float _6183;
  float _6188;
  float _6189;
  float _6190;
  float _6191;
  float _6192;
  float _6193;
  float _6194;
  float _6195;
  float _6196;
  float _6197;
  float _6198;
  float _6230;
  float _6231;
  float _6232;
  float _6233;
  float _6252;
  float _6253;
  float _6254;
  float _6255;
  float _6276;
  float _6277;
  float _6282;
  float _6291;
  float _6293;
  float _6298;
  float _6305;
  float _6306;
  float _6307;
  float _6320;
  float _6321;
  float _6322;
  float _6326;
  float _6330;
  float _6346;
  float _6347;
  float _6348;
  float _6349;
  float _6351;
  float _6356;
  float _6358;
  float _6361;
  float _6372;
  float _6379;
  float _6380;
  float _6381;
  float _6383;
  float _6384;
  half _6391;
  half _6392;
  half _6393;
  int _6394;
  float _6412;
  float _6413;
  float _6414;
  float _6415;
  float _6421;
  float _6428;
  float _6429;
  float _6430;
  float _6431;
  float _6432;
  float _6433;
  float2 _6445;
  float _6454;
  float _6455;
  float _6456;
  float _6458;
  float _6465;
  float _6466;
  float _6467;
  float _6484;
  float _6485;
  float _6486;
  float _6487;
  float _6498;
  half _6508;
  half _6509;
  half _6510;
  bool _6511;
  float _6519;
  float _6520;
  float _6528;
  float _6549;
  float _6567;
  float _6568;
  float _6569;
  float _6573;
  float _6574;
  float _6575;
  float _6604;
  float _6605;
  float _6606;
  float _6607;
  float _6620;
  float _6621;
  float _6622;
  float _6640;
  float _6641;
  float _6642;
  float _6644;
  float _6645;
  float _6646;
  float _6647;
  float _6648;
  float _6649;
  float _6653;
  float _6654;
  float _6655;
  float _6659;
  float _6660;
  float _6661;
  float _6676;
  bool _6698;
  int _6724;
  float _6746;
  float _6750;
  float _6764;
  float _6765;
  float _6766;
  float _6771;
  float _6772;
  float _6773;
  float _6782;
  float _6786;
  float _6789;
  float _6790;
  float _6794;
  int _57[4];
  _71 = (int)(SV_GroupID.x) & 15;
  _72 = (uint)((uint)(_71)) >> 2;
  _80 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _81 = _80.x;
  _82 = _80.y;
  _83 = _80.z;
  _84 = _80.w;
  _57[0] = _81;
  _57[1] = _82;
  _57[2] = _83;
  _57[3] = _84;
  _90 = _57[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _94 = select((((int)(SV_GroupID.x) & 16) == 0), _90, ((uint)((uint)(_90)) >> 16));
  _100 = (uint)((uint)((uint)((int)((int)(_71) - (int)((int)(_72) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_94)) << 5)) & 8160));
  _102 = (uint)((uint)((uint)((int)(_72) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_94)) >> 3) & 8160));
  _103 = (float)((uint)((uint)(_100)));
  _104 = (float)((uint)((uint)(_102)));
  _105 = _103 + 0.5f;
  _106 = _104 + 0.5f;
  _108 = _bufferSizeAndInvSize.z;
  _109 = _bufferSizeAndInvSize.w;
  _110 = _105 * _108;
  _111 = _106 * _109;
  _113 = __3__36__0__0__g_depth.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_depth_load]
  _116 = __3__36__0__0__g_stencil.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _118 = _116.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _120 = _nearFarProj.x;
  _121 = max(1e-07f, _113.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _122 = _120 / _121;
  _127 = or(or((_113.x < 1e-07f), (_113.x == 1.0f)), (_118 == 10));
  _128 = (float)((bool)(_127));
  _129 = QuadReadLaneAt(_128, 0);
  _130 = !(_129 == 0.0f);
  _131 = QuadReadLaneAt(_128, 1);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_128, 2);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_128, 3);
  _136 = !(_135 == 0.0f);
  if (!and(and(and(_130, _132), _134), _136)) {
    _145 = __3__36__0__0__g_baseColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _151 = __3__36__0__0__g_normal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_normal_load]
    _160 = half(((float)((uint)((uint)(((uint)((uint)(_145.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _164 = half(((float)((uint)((uint)(_145.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _169 = half(((float)((uint)((uint)(((uint)((uint)(_145.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _173 = half(((float)((uint)((uint)(_145.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _178 = half(((float)((uint)((uint)(((uint)((uint)(_145.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _182 = half(((float)((uint)((uint)(_145.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _185 = (uint)((_151.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _186 = (_185 == 1);
    _187 = (_185 == 3);
    _197 = (saturate(_151.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _198 = (saturate(_151.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _199 = (saturate(_151.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _201 = rsqrt(dot(float3(_197, _198, _199), float3(_197, _198, _199)));  // [sem: invLength]
    _205 = half(_201 * _197);
    _206 = half(_201 * _198);
    _207 = half(_199 * _201);
    _209 = _116.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_209 == 24)) {
      _223 = ((half)(_178 * 2.0h)) + -1.0h;
      _224 = ((half)(_182 * 2.0h)) + -1.0h;
      _229 = float(_223 + _224) * 0.5f;
      _230 = float(_223 - _224) * 0.5f;
      _234 = (1.0f - abs(_229)) - abs(_230);
      _236 = rsqrt(dot(float3(_229, _230, _234), float3(_229, _230, _234)));  // [sem: invLength]
      _243 = float(_205);
      _244 = float(_206);
      _245 = float(_207);
      _247 = select((_207 >= 0.0h), 1.0f, -1.0f);
      _250 = -0.0f - (1.0f / (_247 + _245));
      _251 = _244 * _250;
      _252 = _251 * _243;
      _253 = _247 * _243;
      _260 = float(half(_236 * _229));
      _261 = float(half(_236 * _230));
      _262 = float(half(_236 * _234));
      _278 = (half)(half(((float)((uint)((uint)(_145.z & 255)))) * 0.003921569f));
      _279 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_145.z)) >> 8) & 255)))) * 0.003921569f));
      _280 = (half)(half(mad(_262, _243, mad(_261, _252, (_260 * (((_253 * _243) * _250) + 1.0f))))));
      _281 = (half)(half(mad(_262, _244, mad(_261, ((_251 * _244) + _247), ((_260 * _247) * _252)))));
      _282 = (half)(half(mad(_262, _245, mad(_261, (-0.0f - _244), (-0.0f - (_253 * _260))))));
    } else {
      _278 = _182;
      _279 = _178;
      _280 = _205;
      _281 = _206;
      _282 = _207;
    }
    _284 = rsqrt((half)(dot(half3(_280, _281, _282), half3(_280, _281, _282))));  // [sem: invLength]
    _285 = _284 * _280;
    _286 = _284 * _281;
    _287 = _284 * _282;
    _291 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    _292 = saturate((half)(_164 * _164));  // [sem: expr_sat]
    _293 = saturate((half)(_169 * _169));  // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_292 * 0.3395996h)) + ((half)(_291 * 0.61328125h)))) + ((half)(_293 * 0.04736328h))));
    _310 = saturate((half)(((half)(((half)(_292 * 0.9165039h)) + ((half)(_291 * 0.07019043h)))) + ((half)(_293 * 0.013450623h))));
    _311 = saturate((half)(((half)(((half)(_292 * 0.109558105h)) + ((half)(_291 * 0.020614624h)))) + ((half)(_293 * 0.8696289h))));
    bool __defer_277_510 = false;
    if ((uint)((int)(_118) + (int)(-65)) < (uint)2) {
      _511 = _173;
      _512 = _205;
      _513 = _206;
      _514 = _207;
      __defer_277_510 = true;
    } else {
      _316 = (_118 == 29);
      _318 = select(or((_118 == 24), _316), 0.0f, _173);
      if (_316) {
        _321 = _frameNumber.x;
        _324 = _bufferSizeAndInvSize.x;
        _336 = (uint)((uint)((_324 * ((float)((int)(_102)))) + ((float)((int)(_100))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_321)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_321)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_321)) >> 5) + (int)(-939442524))));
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
        _498 = (int)(min(max(((((saturate(1.0f - (_122 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_469)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_100)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_324 * 0.5f) + -2.0f)));
        _499 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_480 * 0.5f) + -2.0f)));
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
      _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_100)))) + (uint)(-1))) >> 1);
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
      _528 = _110;
      _529 = _111;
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
    _576 = (max(0.0f, (_122 + -1.0f)) * 0.05f) * _575;
    _581 = max(0.0f, (abs(_122 - _559) - _576));
    _582 = max(0.0f, (abs(_122 - _560) - _576));
    _583 = max(0.0f, (abs(_122 - _561) - _576));
    _584 = max(0.0f, (abs(_122 - _562) - _576));
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _537 & 127;
    _590 = _541 & 127;
    _591 = _545 & 127;
    _592 = _549 & 127;
    bool __defer_521_637 = false;
    if ((uint)_118 > (uint)11) {
      if (!or((_118 == 40), or(((uint)_118 < (uint)21), (_118 == 107)))) {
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
      _641 = (_118 == 29);
    }
    _643 = _122 * _122;
    _648 = (_643 * 0.2f) + 1.0f;
    _650 = select(_641, -7.213475f, -72.13475f) * (1.0f / ((select(_641, 0.05f, 0.01f) * _643) + 1.0f));
    _677 = or((_209 == 66), (_118 == 52));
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
    _806 = (_118 == 29);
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
      _871 = abs(((((float)((int)(_100))) * 0.5f) + -0.25f) - ((float)((int)(_526))));
      _872 = abs(((((float)((int)(_102))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
    } else {
      _860 = _frameNumber.x;
      _871 = (((float)((uint)((uint)((uint)((uint)(_100)) - (uint)((uint)((uint)(_526)) << 1)) - (uint)((uint)(_860 & 1))))) * 0.5f);
      _872 = (((float)((uint)((uint)((uint)((uint)(_102)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(((uint)((uint)(_860)) >> 1) & 1))))) * 0.5f);
    }
    _873 = saturate(_871);  // [sem: _871_sat]
    _874 = saturate(_872);  // [sem: _872_sat]
    _875 = 1.0f - _873;
    _876 = 1.0f - _874;
    _877 = _876 * _875;
    _878 = _876 * _873;
    _879 = _875 * _874;
    _880 = _874 * _873;
    _889 = and((_118 != 29), and((_840 == 0.0f), and((_837 == 0.0f), and((_831 == 0.0f), (_834 == 0.0f)))));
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
    _985 = (((float(_948.x) * _933) + (float(_937.x) * _932)) + (float(_962.x) * _934)) + (float(_975.x) * _935);
    _986 = (((float(_948.y) * _933) + (float(_937.y) * _932)) + (float(_962.y) * _934)) + (float(_975.y) * _935);
    _987 = (((float(_948.z) * _933) + (float(_937.z) * _932)) + (float(_962.z) * _934)) + (float(_975.z) * _935);
    _989 = __3__36__0__0__g_specularResult.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _996 = __3__36__0__0__g_specularResult.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1006 = __3__36__0__0__g_specularResult.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1016 = __3__36__0__0__g_specularResult.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1033 = or(((uint)((int)(_118) + (int)(-27)) < (uint)2), or((_118 == 26), or(((uint)((int)(_118) + (int)(-105)) < (uint)2), _187)));
    _1035 = (_110 * 2.0f) + -1.0f;
    _1037 = 1.0f - (_111 * 2.0f);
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
    _1073 = mad(_1052, _121, mad(_1047, _1037, (_1042 * _1035))) + _1057;
    _1074 = (mad(_1049, _121, mad(_1044, _1037, (_1039 * _1035))) + _1054) / _1073;
    _1075 = (mad(_1050, _121, mad(_1045, _1037, (_1040 * _1035))) + _1055) / _1073;
    _1076 = (mad(_1051, _121, mad(_1046, _1037, (_1041 * _1035))) + _1056) / _1073;
    _1078 = rsqrt(dot(float3(_1074, _1075, _1076), float3(_1074, _1075, _1076)));  // [sem: invLength]
    _1079 = _1078 * _1074;
    _1080 = _1078 * _1075;
    _1081 = _1078 * _1076;
    _1082 = (_118 == 33);
    _1084 = (_118 == 53);
    _1088 = (_118 == 54);
    if (or(or(_1088, or((_209 == 64), or(_1084, or(_1082, _677)))), or((_118 == 55), _1033))) {
      _1095 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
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
          _1147 = _118;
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
      _1147 = _118;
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
        if (!(_1165 > (frac(frac(dot(float2(((_1162 * 32.665f) + _103), ((_1162 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1155) {
            _1190 = 1.0f;
            __defer_1146_1189 = true;
          } else {
            __defer_1157_1178 = true;
          }
        } else {
          _1646 = _1165;
          _1647 = 0.0h;
          _1648 = _733;
          _1649 = _734;
          _1650 = _735;
          _1651 = 51;
          _1652 = _985;
          _1653 = _986;
          _1654 = _987;
          _1655 = 0.0f;
          _1656 = 0.0f;
          _1657 = 0.0f;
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
        _1646 = _1217;
        _1647 = _1218;
        _1648 = _1219;
        _1649 = _1220;
        _1650 = _1221;
        _1651 = _1147;
        _1652 = _985;
        _1653 = _986;
        _1654 = _987;
        _1655 = 0.0f;
        _1656 = 0.0f;
        _1657 = 0.0f;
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
      _1590 = max(0.01f, ((_1580 * (_1241 - _1573)) + _1573));
      _1591 = max(0.01f, ((_1580 * (_1242 - _1574)) + _1574));
      _1592 = max(0.01f, ((_1580 * (_1243 - _1575)) + _1575));
      _1594 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1601 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1611 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1621 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1635 = _exposure4.x;
      _1646 = _1223;
      _1647 = _1224;
      _1648 = _1225;
      _1649 = _1226;
      _1650 = _1227;
      _1651 = _1147;
      _1652 = (min(30000.0f, (_1635 * (((((_1601.x * _933) + (_1594.x * _932)) + (_1611.x * _934)) + (_1621.x * _935)) / _1590))) + _985);
      _1653 = (min(30000.0f, (_1635 * (((((_1601.y * _933) + (_1594.y * _932)) + (_1611.y * _934)) + (_1621.y * _935)) / _1591))) + _986);
      _1654 = (min(30000.0f, (_1635 * (((((_1601.z * _933) + (_1594.z * _932)) + (_1611.z * _934)) + (_1621.z * _935)) / _1592))) + _987);
      _1655 = _1590;
      _1656 = _1591;
      _1657 = _1592;
    }
    _1664 = -0.0f - min(0.0f, (-0.0f - _1652));
    _1665 = -0.0f - min(0.0f, (-0.0f - _1653));
    _1666 = -0.0f - min(0.0f, (-0.0f - _1654));
    _1668 = __3__36__0__0__g_sceneAO.Load(int3(_526, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1675 = __3__36__0__0__g_sceneAO.Load(int3(_947, _527, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1684 = __3__36__0__0__g_sceneAO.Load(int3(_526, _961, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1693 = __3__36__0__0__g_sceneAO.Load(int3(_947, _961, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1700 = (((float(_1675.x) * _933) + (float(_1668.x) * _932)) + (float(_1684.x) * _934)) + (float(_1693.x) * _935);
    bool __defer_1645_1711 = false;
    if (!(_1651 == 96)) {
      _1704 = (_1651 == 108);
      if ((uint)_1651 > (uint)11) {
        _1709 = ((uint)_1651 < (uint)19);
        if (!((uint)_1651 < (uint)20)) {
          _1712 = _1709;
          _1713 = _1704;
          __defer_1645_1711 = true;
        } else {
          _1716 = _1709;
          _1717 = _1704;
          _1718 = true;
        }
      } else {
        if (!((uint)_1651 > (uint)10)) {
          _1712 = false;
          _1713 = _1704;
          __defer_1645_1711 = true;
        } else {
          _1716 = false;
          _1717 = _1704;
          _1718 = true;
        }
      }
    } else {
      _1712 = false;
      _1713 = true;
      __defer_1645_1711 = true;
    }
    if (__defer_1645_1711) {
      _1716 = _1712;
      _1717 = _1713;
      _1718 = (_1651 == 107);
    }
    _1721 = max(0.02f, float(_279));
    _1723 = (_1651 == 65);
    _1724 = or(_1723, or(_1716, or(_1717, _1718)));
    _1727 = select(_1724, float(_1647), 0.0f);
    _1729 = ((uint)(_1651 & 24) > (uint)23);
    if (_1729) {
      _1731 = (_1651 == 29);
      if (_1731) {
        _1736 = float(saturate(_279));
      } else {
        _1736 = 0.0f;
      }
      _1738 = (uint)((half)(_278 * 255.0h));
      if (_186) {
        _1747 = select(((_1738 & 128) != 0), 1.0f, 0.0f);
        _1748 = (((float)((uint)((uint)(_1738 & 127)))) * 0.007874016f);
      } else {
        _1747 = 0.0f;
        _1748 = 0.0f;
      }
      _1749 = half(_1748);
      _1753 = (_1749 > 0.99902344h);
      _1758 = _1749;
      _1759 = (half)(select(or((_1651 == 24), _1731), 0.010002136f, _279));
      _1760 = (half)(select(_1753, 1.0f, _309));
      _1761 = (half)(select(_1753, 1.0f, _310));
      _1762 = (half)(select(_1753, 1.0f, _311));
      _1763 = _1747;
      _1764 = _1736;
    } else {
      _1758 = (half)(select(_1724, 0.0f, _1647));
      _1759 = _279;
      _1760 = _309;
      _1761 = _310;
      _1762 = _311;
      _1763 = 0.0f;
      _1764 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_118 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1760), float(_1761), float(_1762));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1760 = half(_rndx_fscColor.x);
      _1761 = half(_rndx_fscColor.y);
      _1762 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1765 = _1651 & -2;
    _1766 = (_1765 == 66);
    _1767 = (_1651 == 52);
    _1768 = or(_1767, _1766);
    _1769 = -0.0f - _1079;
    _1770 = -0.0f - _1080;
    _1771 = -0.0f - _1081;
    _1772 = dot(float3(_1769, _1770, _1771), float3(_733, _734, _735));
    if (_1768) {
      _1776 = abs(_1772);
    } else {
      _1776 = _1772;
    }
    _1777 = saturate(_1776);  // [sem: _1776_sat]
    _1778 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1779 = (_1778 == 0);
    if (_1779) {
      bool __defer_1780_1796 = false;
      if ((uint)_118 > (uint)50) {
        if (!or(((_116.x & 125) == 105), ((uint)_118 < (uint)68))) {
          __defer_1780_1796 = true;
        } else {
          _1799 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_209 == 14) {
              __defer_1780_1796 = true;
            } else {
              _1799 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1780_1796 = true;
            } else {
              _1799 = true;
            }
          }
        } else {
          __defer_1780_1796 = true;
        }
      }
      if (__defer_1780_1796) {
        _1799 = (_118 == 98);
      }
    } else {
      _1799 = true;
    }
    [branch]
    if (_1729) {
      _1808 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1808 = _113.x;
    }
    _1810 = _projToPrevProj[0].x;
    _1811 = _projToPrevProj[1].x;
    _1812 = _projToPrevProj[3].x;
    _1814 = _projToPrevProj[0].y;
    _1815 = _projToPrevProj[1].y;
    _1816 = _projToPrevProj[3].y;
    _1818 = _projToPrevProj[0].z;
    _1819 = _projToPrevProj[1].z;
    _1820 = _projToPrevProj[3].z;
    _1822 = _projToPrevProj[0].w;
    _1823 = _projToPrevProj[1].w;
    _1824 = _projToPrevProj[3].w;
    _1836 = mad(_1820, _1808, mad(_1816, _1037, (_1812 * _1035))) + _1824;
    if (_1799) {
      _1843 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1849 = (_1843.x * 2.0f);
      _1850 = (_1843.y * 2.0f);
    } else {
      _1849 = (((mad(_1818, _1808, mad(_1814, _1037, (_1810 * _1035))) + _1822) / _1836) - _1035);
      _1850 = (((mad(_1819, _1808, mad(_1815, _1037, (_1811 * _1035))) + _1823) / _1836) - _1037);
    }
    _1852 = _554 / max(1e-07f, _1808);
    _1855 = (_1849 * 0.5f) + _110;
    _1856 = _111 - (_1850 * 0.5f);
    _1864 = select(or(or((_1855 < 0.0f), (_1855 > 1.0f)), or((_1856 < 0.0f), (_1856 > 1.0f))), 1.0f, 0.0f);
    _1866 = _bufferSizeAndInvSize.x;
    _1867 = _bufferSizeAndInvSize.y;
    _1870 = (_1866 * _1855) + -0.5f;
    _1871 = (_1867 * _1856) + -0.5f;
    _1874 = (int)(floor(_1870));
    _1875 = (int)(floor(_1871));
    _1876 = (float)((int)(_1874));
    _1877 = (float)((int)(_1875));
    _1880 = _bufferSizeAndInvSize.z;
    _1881 = _bufferSizeAndInvSize.w;
    _1882 = (_1876 + 0.5f) * _1880;
    _1883 = (_1877 + 0.5f) * _1881;
    _1885 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1882, _1883));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1908 = mad(((uint)((uint)(_1885.w)) >> 24), 16777216, mad(((uint)((uint)(_1885.z)) >> 24), 65536, mad(((uint)((uint)(_1885.y)) >> 24), 256, ((uint)((uint)(_1885.x)) >> 24))));
    if (_1779) {
      bool __defer_1909_1927 = false;
      if ((uint)_118 > (uint)50) {
        if (!or((_118 == 98), or(((_116.x & 125) == 105), ((uint)_118 < (uint)68)))) {
          __defer_1909_1927 = true;
        } else {
          _1938 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_209 == 14) {
              __defer_1909_1927 = true;
            } else {
              _1938 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1909_1927 = true;
            } else {
              _1938 = 0.0f;
            }
          }
        } else {
          __defer_1909_1927 = true;
        }
      }
      if (__defer_1909_1927) {
        _1929 = _diffViewPosAccurate.x;
        _1930 = _diffViewPosAccurate.y;
        _1931 = _diffViewPosAccurate.z;
        _1933 = _viewDir.x;
        _1934 = _viewDir.y;
        _1935 = _viewDir.z;
        _1938 = dot(float3(_1933, _1934, _1935), float3(_1929, _1930, _1931));
      }
    } else {
      _1938 = 0.0f;
    }
    _1944 = _screenPercentage.x;
    _1945 = _screenPercentage.y;
    _1946 = _1944 * 2.0f;
    _1947 = _1946 * abs(_110 + -0.5f);
    _1948 = _1945 * 2.0f;
    _1949 = _1948 * abs(_111 + -0.5f);
    _1953 = sqrt(dot(float2(_1947, _1949), float2(_1947, _1949)) + 1.0f) * _1852;
    _1970 = _1946 * abs(_1855 + -0.5f);
    _1971 = _1948 * abs(_1856 + -0.5f);
    _1974 = sqrt(dot(float2(_1970, _1971), float2(_1970, _1971)) + 1.0f);
    _1989 = or(_640, ((uint)((int)(_1651) + (int)(-97)) < (uint)2));
    _1991 = _1852 * _1852;
    _1993 = (_1991 * select(_1989, 0.5f, 0.2f)) + 1.0f;
    _1997 = ((uint)((int)(_1651) + (int)(-51)) < (uint)17);
    if (_1997) {
      _2000 = _diffViewPosAccurate.x;
      _2001 = _diffViewPosAccurate.y;
      _2002 = _diffViewPosAccurate.z;
      _2016 = (1000.0f - (saturate((float)((bool)((sqrt(((_2000 * _2000) + (_2001 * _2001)) + (_2002 * _2002)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2016 = 50.0f;
    }
    _2022 = select(_1997, 0.0f, ((_575 * 0.1f) * max(0.0f, (_1852 + -1.0f))));
    _2027 = max(0.0f, (abs(_1953 - (_1974 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1885.x & 16777215)))) * 5.960465e-08f))) - _1938))) - _2022));
    _2028 = max(0.0f, (abs(_1953 - (_1974 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1885.y & 16777215)))) * 5.960465e-08f))) - _1938))) - _2022));
    _2029 = max(0.0f, (abs(_1953 - (_1974 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1885.z & 16777215)))) * 5.960465e-08f))) - _1938))) - _2022));
    _2030 = max(0.0f, (abs(_1953 - (_1974 * ((_554 / max(1e-07f, (((float)((uint)((uint)(_1885.w & 16777215)))) * 5.960465e-08f))) - _1938))) - _2022));
    _2031 = _2027 * _2027;
    _2032 = _2028 * _2028;
    _2033 = _2029 * _2029;
    _2034 = _2030 * _2030;
    _2036 = (-1.442695f / ((_1991 * 0.1f) + 1.0f)) * select(_1989, 0.2f, _2016);
    _2049 = select((_2031 > _1993), 0.0f, exp2(_2036 * _2031));
    _2050 = select((_2032 > _1993), 0.0f, exp2(_2032 * _2036));
    _2051 = select((_2033 > _1993), 0.0f, exp2(_2033 * _2036));
    _2052 = select((_2034 > _1993), 0.0f, exp2(_2034 * _2036));
    if (!_1729) {
      _2054 = _1908 & 127;
      _2055 = _1908 & 32512;
      _2056 = _1908 & 8323072;
      _2057 = _1908 & 2130706432;
      _2079 = ((uint)((int)(_2054) + (int)(-51)) < (uint)17);
      _2081 = ((uint)((uint)(_1908)) >> 8) & 127;
      _2083 = ((uint)((int)(_2081) + (int)(-51)) < (uint)17);
      _2085 = ((uint)((uint)(_1908)) >> 16) & 127;
      _2087 = ((uint)((int)(_2085) + (int)(-51)) < (uint)17);
      _2089 = ((uint)((uint)(_1908)) >> 24) & 127;
      _2091 = ((uint)((int)(_2089) + (int)(-51)) < (uint)17);
      _2104 = ((uint)((int)(_118) + (int)(-51)) < (uint)17);
      _2106 = or((_1778 != 0), _2104);
      _2115 = (_1651 == 6);
      _2137 = ((uint)((int)(_1651) + (int)(-105)) < (uint)3);
      _2195 = (_2049 * ((float)((bool)(and(or(_677, and((_2054 != 52), ((_1908 & 126) != 66))), (!or((_2106 ^ or(((_1908 & 128) != 0), _2079)), or((_2115 ^ (_2054 == 6)), or((_2104 ^ _2079), (_2137 ^ or((_2054 == 107), ((uint)((int)(_2054) + (int)(-105)) < (uint)2))))))))))));
      _2196 = (_2050 * ((float)((bool)(and(or(_677, and((_2055 != 13312), ((_1908 & 32256) != 16896))), (!or((_2106 ^ or(((_1908 & 32768) != 0), _2083)), or((_2115 ^ (_2055 == 1536)), or((_2104 ^ _2083), (_2137 ^ or(((_1908 & 32000) == 26880), (_2055 == 27136))))))))))));
      _2197 = (_2051 * ((float)((bool)(and(or(_677, and((_2056 != 3407872), ((_1908 & 8257536) != 4325376))), (!or((_2106 ^ or(((_1908 & 8388608) != 0), _2087)), or((_2115 ^ (_2056 == 393216)), or((_2104 ^ _2087), (_2137 ^ or(((_1908 & 8192000) == 6881280), (_2056 == 6946816))))))))))));
      _2198 = (_2052 * ((float)((bool)(and(or(_677, and((_2057 != 872415232), ((_1908 & 2113929216) != 1107296256))), (!or((_2106 ^ or(((int)_1908 < (int)0), _2091)), or((_2115 ^ (_2057 == 100663296)), or((_2104 ^ _2091), (_2137 ^ or(((_1908 & 2097152000) == 1761607680), (_2057 == 1778384896))))))))))));
      _2199 = ((int)(uint)((int)(or(or((_2057 == 671088640), ((uint)((int)(_2089) + (int)(-12)) < (uint)9)), or(or((_2056 == 2621440), ((uint)((int)(_2085) + (int)(-12)) < (uint)9)), or(or((_2054 == 40), ((uint)((int)(_2054) + (int)(-12)) < (uint)9)), or((_2055 == 10240), ((uint)((int)(_2081) + (int)(-12)) < (uint)9))))))));
    } else {
      _2195 = _2049;
      _2196 = _2050;
      _2197 = _2051;
      _2198 = _2052;
      _2199 = 0;
    }
    _2201 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1882, _1883));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2220 = min(1.0f, ((((float)((uint)((uint)(_2201.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2221 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2222 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2224 = rsqrt(dot(float3(_2220, _2221, _2222), float3(_2220, _2221, _2222)));  // [sem: invLength]
    _2229 = saturate(dot(float3(_733, _734, _735), float3((_2224 * _2220), (_2224 * _2221), (_2224 * _2222))));  // [sem: expr_sat]
    _2244 = min(1.0f, ((((float)((uint)((uint)(_2201.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2245 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2246 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2248 = rsqrt(dot(float3(_2244, _2245, _2246), float3(_2244, _2245, _2246)));  // [sem: invLength]
    _2253 = saturate(dot(float3(_733, _734, _735), float3((_2248 * _2244), (_2248 * _2245), (_2248 * _2246))));  // [sem: expr_sat]
    _2268 = min(1.0f, ((((float)((uint)((uint)(_2201.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2269 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2270 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2272 = rsqrt(dot(float3(_2268, _2269, _2270), float3(_2268, _2269, _2270)));  // [sem: invLength]
    _2277 = saturate(dot(float3(_733, _734, _735), float3((_2272 * _2268), (_2272 * _2269), (_2272 * _2270))));  // [sem: expr_sat]
    _2292 = min(1.0f, ((((float)((uint)((uint)(_2201.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2293 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2294 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2201.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2296 = rsqrt(dot(float3(_2292, _2293, _2294), float3(_2292, _2293, _2294)));  // [sem: invLength]
    _2301 = saturate(dot(float3(_733, _734, _735), float3((_2296 * _2292), (_2296 * _2293), (_2296 * _2294))));  // [sem: expr_sat]
    _2304 = select(or(_1767, or(_1766, _1989)), 0.01f, 1.0f);
    _2321 = _1870 - _1876;
    _2322 = _1871 - _1877;
    _2323 = 1.0f - _2321;
    _2324 = 1.0f - _2322;
    _2329 = (_2323 * _2322) * _2195;
    _2331 = (_2322 * _2321) * _2196;
    _2333 = (_2324 * _2321) * _2197;
    _2335 = (_2324 * _2323) * _2198;
    _2337 = saturate(select(_1729, 1.0f, (pow(_2277, _2304))) * _2329);  // [sem: expr_sat]
    _2338 = saturate(select(_1729, 1.0f, (pow(_2301, _2304))) * _2331);  // [sem: expr_sat]
    _2339 = saturate(select(_1729, 1.0f, (pow(_2253, _2304))) * _2333);  // [sem: expr_sat]
    _2340 = saturate(select(_1729, 1.0f, (pow(_2229, _2304))) * _2335);  // [sem: expr_sat]
    _2343 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2344 = WaveReadLaneFirst(_2343);
    [branch]
    if (!(_2344 == 0)) {
      _2352 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _2354 = (uint)((uint)(_2352)) >> 2;
      if (!(_2352 == 0)) {
        _2362 = max((saturate(dot(float3(_1664, _1665, _1666), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1864);
        _2363 = _2354;
      } else {
        _2362 = _1864;
        _2363 = _2354;
      }
    } else {
      _2362 = _1864;
      _2363 = 0;
    }
    _2365 = _temporalReprojectionParams.w;
    _2367 = _environmentLightingHistory[1].w;
    _2370 = _renderParams.y;
    _2373 = saturate(max(_2362, ((_2367 + _2365) + _2370)));  // [sem: expr_sat]
    _2374 = (uint)((uint)(_1875)) + (uint)(1);
    _2376 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1874, _2374, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2381 = (uint)((uint)(_1874)) + (uint)(1);
    _2382 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2381, _2374, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2387 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2381, _1875, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2392 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1874, _1875, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2397 = dot(float4(_2337, _2338, _2339, _2340), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2406 = saturate(dot(float4(_2337, _2338, _2339, _2340), float4(float(_2376.w), float(_2382.w), float(_2387.w), float(_2392.w))) * (1.0f / max(1.0f, _2397)));
    _2411 = sqrt((_1850 * _1850) + (_1849 * _1849)) * 50.0f;
    if (_1997) {
      _2420 = saturate(1.0f - _2411);  // [sem: expr_sat]
    } else {
      _2420 = (1.0f - (saturate(_2411) * 0.5f));  // [sem: expr_sat]
    }
    _2422 = _bufferSizeAndInvSize.w;
    _2424 = max(1.0f, (_2422 * 2160.0f));
    _2427 = min(31.0f, ((_2420 * 15.0f) * _2424));
    _2428 = (_1651 == 29);
    if (_2428) {
      _2432 = min(2.0f, _2427);
    } else {
      _2432 = _2427;
    }
    _2433 = (_1651 == 24);
    _2434 = select(_2433, 1.0f, _2406);
    _2437 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2442 = saturate(_2437.w);  // [sem: expr_sat]
    _2444 = 1.0f / max(1e-06f, _2397);
    _2446 = _2444 * _2337;
    _2447 = _2444 * _2338;
    _2448 = _2444 * _2339;
    _2449 = _2444 * _2340;
    if (!((_2444 * _2397) == 0.0f)) {
      _2459 = _renderParams.z;
      _2464 = saturate(saturate(max(_2373, (1.0f / ((saturate((_2434 * _2434) * 4.0f) * _2432) + 1.0f))) + _2459));  // [sem: expr_sat]
    } else {
      _2464 = 1.0f;  // [sem: expr_sat]
    }
    _2505 = _exposure4.x;
    _2506 = 1.0f / _2505;
    _2507 = _exposure4.y;
    _2523 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2449 * float(_2392.x)) + ((_2448 * float(_2387.x)) + ((_2446 * float(_2376.x)) + (_2447 * float(_2382.x))))))) * _2507)))));
    _2524 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2449 * float(_2392.y)) + ((_2448 * float(_2387.y)) + ((_2446 * float(_2376.y)) + (_2447 * float(_2382.y))))))) * _2507)))));
    _2525 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2449 * float(_2392.z)) + ((_2448 * float(_2387.z)) + ((_2446 * float(_2376.z)) + (_2447 * float(_2382.z))))))) * _2507)))));
    bool __defer_2463_2555 = false;
    bool __defer_2463_2550 = false;
    if (_2370 == 0.0f) {
      if (_1766) {
        _2556 = _2523;
        _2557 = _2524;
        _2558 = _2525;
        _2559 = _2464;
        __defer_2463_2555 = true;
      } else {
        if (!_1767) {
          _2530 = dot(float3(_2523, _2524, _2525), float3(0.212671f, 0.71516f, 0.072169f));
          _2546 = ((min(_2530, _2437.y) / max(1e-06f, _2530)) * _2442) + saturate(1.0f - _2442);
          _2551 = saturate(((_2442 * 0.5f) * saturate(((_2437.x - _2530) * 2.0f) / max(1e-06f, _2437.x))) + _2464);  // [sem: expr_sat]
          _2552 = (_2546 * _2523);
          _2553 = (_2546 * _2524);
          _2554 = (_2546 * _2525);
        } else {
          _2551 = _2464;  // [sem: expr_sat]
          _2552 = _2523;
          _2553 = _2524;
          _2554 = _2525;
        }
        __defer_2463_2550 = true;
      }
    } else {
      _2551 = _2464;  // [sem: expr_sat]
      _2552 = _2523;
      _2553 = _2524;
      _2554 = _2525;
      __defer_2463_2550 = true;
    }
    if (__defer_2463_2550) {
      if (!_2433) {
        _2556 = _2552;
        _2557 = _2553;
        _2558 = _2554;
        _2559 = _2551;
        __defer_2463_2555 = true;
      } else {
        _2563 = _2552;
        _2564 = _2553;
        _2565 = _2554;
        _2566 = _2551;
        _2567 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2463_2555) {
      _2563 = _2556;
      _2564 = _2557;
      _2565 = _2558;
      _2566 = _2559;
      _2567 = saturate(_2406 + 0.0625f);  // [sem: expr_sat]
    }
    _2574 = (_2566 * (_1664 - _2563)) + _2563;
    _2575 = (_2566 * (_1665 - _2564)) + _2564;
    _2576 = (_2566 * (_1666 - _2565)) + _2565;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_2574)), (half)(half(_2575)), (half)(half(_2576)), (half)(half(_2567)));
    _2584 = float(_1760);
    _2585 = float(_1761);
    _2586 = float(_1762);
    if ((_1651 & -5) == 51) {
      _2593 = saturate(((_2585 + _2584) + _2586) * 1.2f);  // [sem: expr_sat]
    } else {
      _2593 = 1.0f;  // [sem: expr_sat]
    }
    _2594 = float(_1758);
    _2600 = (0.7f / min(max(max(max(_2584, _2585), _2586), 0.01f), 0.7f)) * _2593;
    _2610 = (((_2600 * _2584) + -0.04f) * _2594) + 0.04f;
    _2611 = (((_2600 * _2585) + -0.04f) * _2594) + 0.04f;
    _2612 = (((_2600 * _2586) + -0.04f) * _2594) + 0.04f;
    _2613 = select(_1729, 1.0f, ((((float(_1675.y) * _933) + (float(_1668.y) * _932)) + (float(_1684.y) * _934)) + (float(_1693.y) * _935)));
    if (!_1729) {
      _2618 = saturate(1.0f - _1700);  // [sem: expr_sat]
    } else {
      _2618 = 1.0f;  // [sem: expr_sat]
    }
    _2624 = or((_1651 == 98), or((_1651 == 108), (_1765 == 96)));
    if (!_2624) {
      bool __branch_chain_2625;
      if ((uint)((int)(_1651) + (int)(-105)) < (uint)2) {
        _2632 = _186;
        __branch_chain_2625 = true;
      } else {
        if (!((uint)((int)(_1651) + (int)(-11)) < (uint)9)) {
          _2632 = false;
          __branch_chain_2625 = true;
        } else {
          _2675 = 0.0h;
          _2676 = _1651;
          _2677 = 0.0f;
          _2678 = 0.0f;
          _2679 = 0.0f;
          __branch_chain_2625 = false;
        }
      }
      if (__branch_chain_2625) {
        _2634 = or((_1651 == 107), _2632);
        _2637 = select(_2634, 0.0f, _1758);
        if (or(_2634, (!_1723))) {
          bool __defer_2638_2657 = false;
          if (!(_1651 == 33)) {
            if (_1651 == 53) {
              if (!((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2638_2657 = true;
              } else {
                _2675 = _2637;
                _2676 = 51;
                _2677 = 0.0f;
                _2678 = 0.0f;
                _2679 = 0.0f;
              }
            } else {
              if (_1651 == 54) {
                _2675 = _2637;
                _2676 = select(((((int)((uint)((_1103 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2677 = 0.0f;
                _2678 = 0.0f;
                _2679 = 0.0f;
              } else {
                _2675 = _2637;
                _2676 = _1651;
                _2677 = 0.0f;
                _2678 = 0.0f;
                _2679 = 0.0f;
              }
            }
          } else {
            __defer_2638_2657 = true;
          }
          if (__defer_2638_2657) {
            _2660 = (uint)((_1103 * 255.0f) + 0.5f);
            _2662 = ((uint)((uint)(_2660)) >> 5) & 7;
            if (!(_2662 == 0)) {
              _2669 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2662) + (int)(1)))];
              _2670 = _2669.x;
              _2671 = _2669.y;
              _2675 = _2637;
              _2676 = _1651;
              _2677 = min((1.0f - _2671), _2670);
              _2678 = (((float)((uint)((uint)(_2660 & 31)))) * 0.032258064f);
              _2679 = _2670;
            } else {
              _2675 = _2637;
              _2676 = _1651;
              _2677 = 0.0f;
              _2678 = 0.0f;
              _2679 = 0.0f;
            }
          }
        } else {
          _2675 = 0.0h;
          _2676 = 65;
          _2677 = 0.0f;
          _2678 = 0.0f;
          _2679 = 0.0f;
        }
      }
    } else {
      _2675 = 0.0h;
      _2676 = _1651;
      _2677 = 0.0f;
      _2678 = 0.0f;
      _2679 = 0.0f;
    }
    _2680 = float(_1759);
    _2681 = max(0.1f, _2680);
    _2685 = (_1076 * _1076) + (_1074 * _1074);
    _2688 = sqrt(_2685 + (_1075 * _1075)) * 2.0f;
    [branch]
    if (_1759 < 0.099975586h) {
      _2697 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _2697 = min(1000.0f, _2688);
    }
    _2700 = _nearFarProj.x;
    _2701 = _2700 / (_2697 + _122);
    _2703 = _projToPrevProj[0].x;
    _2704 = _projToPrevProj[1].x;
    _2705 = _projToPrevProj[3].x;
    _2707 = _projToPrevProj[0].y;
    _2708 = _projToPrevProj[1].y;
    _2709 = _projToPrevProj[3].y;
    _2711 = _projToPrevProj[0].z;
    _2712 = _projToPrevProj[1].z;
    _2713 = _projToPrevProj[3].z;
    _2715 = _projToPrevProj[0].w;
    _2716 = _projToPrevProj[1].w;
    _2717 = _projToPrevProj[3].w;
    _2719 = mad(_2707, _1037, (_2703 * _1035));
    _2723 = mad(_2708, _1037, (_2704 * _1035));
    _2727 = mad(_2709, _1037, (_2705 * _1035));
    _2729 = mad(_2713, _2701, _2727) + _2717;
    _2737 = mad(_2713, _113.x, _2727) + _2717;
    _2738 = (mad(_2711, _113.x, _2719) + _2715) / _2737;
    _2739 = (mad(_2712, _113.x, _2723) + _2716) / _2737;
    _2740 = _2738 - _1035;
    _2741 = _2739 - _1037;
    _2742 = ((mad(_2711, _2701, _2719) + _2715) / _2729) - _2738;
    _2743 = ((mad(_2712, _2701, _2723) + _2716) / _2729) - _2739;
    _2750 = _renderParams.y;
    _2752 = _2676 & -2;
    _2755 = (_2676 == 29);
    _2757 = select(or(_2755, or((_2752 == 24), (_2750 > 0.0f))), 1.0f, _2613);
    _2758 = _2757 * ((((_996.x * _933) + (_989.x * _932)) + (_1006.x * _934)) + (_1016.x * _935));
    _2759 = _2757 * ((((_996.y * _933) + (_989.y * _932)) + (_1006.y * _934)) + (_1016.y * _935));
    _2760 = _2757 * ((((_996.z * _933) + (_989.z * _932)) + (_1006.z * _934)) + (_1016.z * _935));
    _2761 = float(_2675);
    _2763 = _cavityParams.y;
    _2766 = min(max((_2763 + -1.0f), 0.0f), 2.0f);
    _2792 = saturate(saturate(1.0f - (((_2761 * _122) / max(0.001f, _1777)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2766 * 0.075f)) + max(0.02f, _2680)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2761) * 0.75f)));
    if (_2676 == 64) {
      _2801 = ((saturate(_122 * 0.25f) * (_2792 + -0.39990234f)) + 0.39990234f);
    } else {
      _2801 = _2792;
    }
    _2803 = (_2766 * 16.0f) + 16.0f;
    _2809 = select((_2766 > 1.0f), 0.0f, saturate((1.0f / _2803) * (_122 - _2803)));
    if (_2676 == 105) {
      _2820 = 1.0f;
      _2824 = select((_2676 == 65), 0.0f, _2820);
    } else {
      if (!((uint)(_2676 & 24) > (uint)23)) {
        _2820 = select((_2676 == 107), 1.0f, ((_2809 + _2801) - (_2809 * _2801)));
        _2824 = select((_2676 == 65), 0.0f, _2820);
      } else {
        _2824 = 0.0f;
      }
    }
    _2826 = _lightingParams.y;
    _2830 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    _2834 = saturate(1.0f - (select((_2826 == 0.0f), 0.0f, _2824) * _2830)) * saturate(sqrt((_2743 * _2743) + (_2742 * _2742)));
    bool __defer_2823_2845 = false;
    if ((uint)_2676 > (uint)50) {
      if ((uint)_2676 < (uint)68) {
        if (or((_2676 == 52), (_2752 == 66))) {
          __defer_2823_2845 = true;
        } else {
          _2848 = _2681;
        }
      } else {
        _2848 = _2681;
      }
    } else {
      if (_2752 == 66) {
        __defer_2823_2845 = true;
      } else {
        _2848 = _2681;
      }
    }
    if (__defer_2823_2845) {
      _2848 = max(0.9f, _2681);
    }
    _2849 = _2848 * _2848;
    _2850 = _2849 * _2849;
    _2863 = (((_2850 * _2277) - _2277) * _2277) + 1.0f;
    _2864 = (((_2850 * _2301) - _2301) * _2301) + 1.0f;
    _2865 = (((_2850 * _2253) - _2253) * _2253) + 1.0f;
    _2866 = (((_2850 * _2229) - _2229) * _2229) + 1.0f;
    _2883 = select(_2755, 1.0f, saturate((_2850 / (_2863 * _2863)) * _2277));
    _2884 = select(_2755, 1.0f, saturate((_2850 / (_2864 * _2864)) * _2301));
    _2885 = select(_2755, 1.0f, saturate((_2850 / (_2865 * _2865)) * _2253));
    _2886 = select(_2755, 1.0f, saturate((_2850 / (_2866 * _2866)) * _2229));
    _2906 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2381, _2374, 0))).x) * saturate(_2331)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1874, _2374, 0))).x) * saturate(_2329))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2381, _1875, 0))).x) * saturate(_2333))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1874, _1875, 0))).x) * saturate(_2335));
    _2915 = 1.0f - _1777;
    _2922 = exp2(log2(saturate(max(((1.0f - _2681) * 0.75f), _2915))) * 0.1f);
    _2924 = (_2681 * _2681) + 1.001f;
    _2940 = select(_2755, 1.0f, saturate((_2424 * _2424) * exp2(((((_2834 * 40.0f) * ((_2922 + _2924) / (_2924 - _2922))) + 1.0f) * 0.5f) * log2(saturate(_2681 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2676)) + (uint)(-12))) < (uint)9), or((_2199 != 0), (_2676 == 40)))) {
      _2954 = ((saturate(_122 * 0.005f) * (_2940 + -1.0f)) + 1.0f);
      _2955 = false;
      _2956 = max(0.25f, _2906);
    } else {
      _2954 = _2940;
      _2955 = true;
      _2956 = _2906;
    }
    _2957 = _1849 - _2740;
    _2958 = _1850 - _2741;
    _2960 = ((uint)((int)((uint)((uint)(_2676)) + (uint)(-51))) < (uint)17);
    if (or(_2960, and(_1799, _2955))) {
      _2973 = (31.0f - (saturate(sqrt((_2958 * _2958) + (_2957 * _2957)) * 200.0f) * 24.0f));
    } else {
      _2973 = 63.0f;
    }
    _2978 = (_2681 * 3.0f) * saturate(1.0f - (_2834 * 20.0f));
    if (_2960) {
      _2982 = max(3.0f, _2978);
    } else {
      _2982 = _2978;
    }
    _2992 = _renderParams.z;
    if (_2992 > 0.0f) {
      _2999 = saturate((_2834 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2999 = 0.0f;  // [sem: expr_sat]
    }
    _3000 = max(max(saturate(_2373), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2982, ((_2956 * _2954) * _2973)) + 1.0f)))))), _2999);
    _3001 = _2676 & 24;
    _3002 = (_3001 == 24);
    [branch]
    if (_3002) {
      _3009 = _bufferSizeAndInvSize.x;
      _3010 = _bufferSizeAndInvSize.y;
      _3013 = (_3009 * ((_2740 * 0.5f) + _110)) + -0.5f;
      _3014 = (_3010 * (_111 - (_2741 * 0.5f))) + -0.5f;
      _3017 = (int)(floor(_3013));
      _3018 = (int)(floor(_3014));
      _3019 = (float)((int)(_3017));
      _3020 = (float)((int)(_3018));
      _3021 = _3013 - _3019;
      _3022 = _3014 - _3020;
      _3023 = 1.0f - _3021;
      _3024 = 1.0f - _3022;
      _3025 = _3024 * _3023;
      _3026 = _3024 * _3021;
      _3027 = _3023 * _3022;
      _3028 = _3022 * _3021;
      [branch]
      if (_2755) {
        _3031 = _bufferSizeAndInvSize.w;
        _3034 = _bufferSizeAndInvSize.z;
        _3050 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3019 + 0.5f) * _3034), ((_3020 + 0.5f) * _3031)));
        _3057 = mad(_3050.w, 16777216, mad(_3050.z, 65536, mad(_3050.y, 256, _3050.x)));
        _3086 = saturate(((float)((bool)(and(((uint)(_3057 & 24) > (uint)23), ((_3057 & 127) != 24))))) * saturate((_2883 * _2195) * _3027));
        _3087 = saturate(((float)((bool)(and(((uint)(_3057 & 6144) > (uint)5888), ((_3057 & 32512) != 6144))))) * saturate((_2884 * _2196) * _3028));
        _3088 = saturate(((float)((bool)(and(((uint)(_3057 & 1572864) > (uint)1507328), ((_3057 & 8323072) != 1572864))))) * saturate((_2885 * _2197) * _3026));
        _3089 = saturate(((float)((bool)(and(((uint)(_3057 & 402653184) > (uint)385875968), ((_3057 & 2130706432) != 402653184))))) * saturate((_2886 * _2198) * _3025));
        _3113 = max(saturate(min(max(((_1764 / ((_643 * 0.005f) + 1.0f)) + (_2834 * 500.0f)), 0.03125f), 0.5f) + _3000), saturate(1.0f - dot(float4(_3086, _3087, _3088, _3089), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3114 = _3017;
        _3115 = _3018;
        _3116 = _3086;  // [sem: expr_sat]
        _3117 = _3087;  // [sem: expr_sat]
        _3118 = _3088;  // [sem: expr_sat]
        _3119 = _3089;  // [sem: expr_sat]
      } else {
        _3113 = (saturate((sqrt((_2741 * _2741) + (_2740 * _2740)) * 50.0f) + 0.125f) * 0.875f);
        _3114 = _3017;
        _3115 = _3018;
        _3116 = _3027;  // [sem: expr_sat]
        _3117 = _3028;  // [sem: expr_sat]
        _3118 = _3026;  // [sem: expr_sat]
        _3119 = _3025;  // [sem: expr_sat]
      }
    } else {
      _3113 = _3000;
      _3114 = _1874;
      _3115 = _1875;
      _3116 = saturate(_2883 * _2329);  // [sem: expr_sat]
      _3117 = saturate(_2884 * _2331);  // [sem: expr_sat]
      _3118 = saturate(_2885 * _2333);  // [sem: expr_sat]
      _3119 = saturate(_2886 * _2335);  // [sem: expr_sat]
    }
    _3120 = (uint)((uint)(_3115)) + (uint)(1);
    _3122 = __3__36__0__0__g_specularResultPrev.Load(int3(_3114, _3120, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3135 = ((float)((bool)(!(_3002 ^ ((half)(_3122.w) < 0.0h))))) * _3116;
    _3141 = (uint)((uint)(_3114)) + (uint)(1);
    _3142 = __3__36__0__0__g_specularResultPrev.Load(int3(_3141, _3120, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3155 = ((float)((bool)(!(_3002 ^ ((half)(_3142.w) < 0.0h))))) * _3117;
    _3165 = __3__36__0__0__g_specularResultPrev.Load(int3(_3141, _3115, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3178 = ((float)((bool)(!(_3002 ^ ((half)(_3165.w) < 0.0h))))) * _3118;
    _3188 = __3__36__0__0__g_specularResultPrev.Load(int3(_3114, _3115, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3201 = ((float)((bool)(!(_3002 ^ ((half)(_3188.w) < 0.0h))))) * _3119;
    _3219 = -0.0f - min(0.0f, (-0.0f - ((((_3135 * float(_3122.x)) + (_3155 * float(_3142.x))) + (_3178 * float(_3165.x))) + (_3201 * float(_3188.x)))));
    _3220 = -0.0f - min(0.0f, (-0.0f - ((((_3135 * float(_3122.y)) + (_3155 * float(_3142.y))) + (_3178 * float(_3165.y))) + (_3201 * float(_3188.y)))));
    _3221 = -0.0f - min(0.0f, (-0.0f - ((((_3135 * float(_3122.z)) + (_3155 * float(_3142.z))) + (_3178 * float(_3165.z))) + (_3201 * float(_3188.z)))));
    _3230 = max(_3113, select(_2960, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2613) - _2618) * 2.0f))) * 0.25f)));
    if (_2750 == 0.0f) {
      if (and((_2676 != 52), and((_3001 != 24), (_2752 != 66)))) {
        _3239 = dot(float3(_3219, _3220, _3221), float3(0.212671f, 0.71516f, 0.072169f));
        _3240 = dot(float3(_2758, _2759, _2760), float3(0.212671f, 0.71516f, 0.072169f));
        _3242 = 1.0f / max(1e-06f, _3240);
        _3249 = ((min(_3239, _2437.z) / max(1e-09f, _3239)) * _2442) + saturate(1.0f - _2442);
        _3281 = max(max(max(_3230, ((_2442 * 0.5f) * saturate((((_2680 * 1000.0f) * _2834) * ((float(1.0h / ((half)(8.0h - ((half)(_1759 * 7.0h))))) * _2437.z) - _3239)) / max(1e-06f, _2437.z)))), (saturate(((_3239 - _3240) * _2834) * _3242) * 0.875f)), (saturate((_3239 - (_3240 * 4.0f)) * _3242) * 0.25f));
        _3282 = (_3249 * _3219);
        _3283 = (_3249 * _3220);
        _3284 = (_3249 * _3221);
      } else {
        _3281 = _3230;
        _3282 = _3219;
        _3283 = _3220;
        _3284 = _3221;
      }
    } else {
      _3281 = _3230;
      _3282 = _3219;
      _3283 = _3220;
      _3284 = _3221;
    }
    _3287 = _temporalReprojectionParams.w;
    _3289 = _environmentLightingHistory[1].w;
    _3296 = dot(float4(_3135, _3155, _3178, _3201), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3300 = (1.0f / max(((_2830 * 0.000999f) + 1e-06f), _3296)) * (1.0f - saturate(max(min(0.875f, _3281), (_3289 + _3287))));
    _3301 = _3300 * _2507;
    _3308 = saturate(1.0f - (_3300 * _3296));  // [sem: expr_sat]
    _3316 = (_3308 * max(0.001f, _2618)) - (_3300 * min(0.0f, (-0.0f - ((((_3135 * abs(float(_3122.w))) + (_3155 * abs(float(_3142.w)))) + (_3178 * abs(float(_3165.w)))) + (_3201 * abs(float(_3188.w)))))));
    _3326 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3301 * _3282) + (_3308 * _2758)))));
    _3327 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3301 * _3283) + (_3308 * _2759)))));
    _3328 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3301 * _3284) + (_3308 * _2760)))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_3326)), (half)(half(_3327)), (half)(half(_3328)), (half)(half(select(_3002, (-0.0f - _3316), _3316))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2956 * 0.984375f) + 0.015625f);
    _3340 = select(_3002, 0.0f, _3316);
    _3345 = float(half(lerp(_3340, 1.0f, _2680)));
    _3346 = (_2752 == 64);
    _3348 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_3346)) & _3348) == 0) {
      _3365 = saturate(exp2((_3345 * _3345) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3355 = _cavityParams.z;
      _3365 = select((_3355 > 0.0f), select(_187, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _3367 = _cavityParams.x;
    _3368 = (_3367 == 0.0f);
    _3369 = select(_3368, 1.0f, _3365);
    _3370 = float(_205);
    _3371 = float(_206);
    _3372 = float(_207);
    if (_3346) {
      _3378 = (_3369 * _2610);
      _3379 = (_3369 * _2611);
      _3380 = (_3369 * _2612);
    } else {
      _3378 = _2610;
      _3379 = _2611;
      _3380 = _2612;
    }
    _3382 = _2584 * 0.875f;
    _3383 = _2585 * 0.875f;
    _3384 = _2586 * 0.875f;
    bool __defer_3377_3498 = false;
    if (!(_2676 == 37)) {
      _3386 = (_2676 == 54);
      _3387 = select(_3386, _3382, _3378);
      _3388 = select(_3386, _3383, _3379);
      _3389 = select(_3386, _3384, _3380);
      if (or((_2676 == 52), (_2752 == 66))) {
        _3404 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1648, _1649, _1650), float3(_1079, _1080, _1081)))))), (1.0f - max(0.75f, (_3345 * 2.0f)))), 0.0f);
        _3410 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1777), (1.0f - _3345)), 0.0f);
        _3417 = ((_3410.x - _3404.x) * _1646) + _3404.x;
        _3418 = ((_3410.y - _3404.y) * _1646) + _3404.y;
        _3420 = (_3417 * 0.01f) + _3418;
        _3587 = _3417;
        _3588 = _3418;
        _3589 = _3420;
        _3590 = _3420;
        _3591 = _3420;
      } else {
        if ((uint)((int)((uint)((uint)(_2676)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3371) > 0.99f)) {
            _3428 = -0.0f - _3372;
            _3430 = rsqrt(dot(float3(_3428, 0.0f, _3370), float3(_3428, 0.0f, _3370)));  // [sem: invLength]
            _3434 = (_3430 * _3428);
            _3435 = (_3430 * _3370);
          } else {
            _3434 = 1.0f;
            _3435 = 0.0f;
          }
          _3437 = -0.0f - (_3371 * _3435);
          _3440 = (_3435 * _3370) - (_3434 * _3372);
          _3441 = _3434 * _3371;
          _3443 = rsqrt(dot(float3(_3437, _3440, _3441), float3(_3437, _3440, _3441)));  // [sem: invLength]
          _3448 = _viewPos.x;
          _3449 = _viewPos.y;
          _3450 = _viewPos.z;
          _3451 = _3448 + _1074;
          _3452 = _3449 + _1075;
          _3453 = _3450 + _1076;
          _3458 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3434, 0.0f, _3435), float3(_3451, _3452, _3453)), dot(float3((_3443 * _3437), (_3440 * _3443), (_3443 * _3441)), float3(_3451, _3452, _3453))), 0.0f);
          _3462 = _3458.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3463 = _3458.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3464 = _3458.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3466 = rsqrt(dot(float3(_3462, _3463, _3464), float3(_3462, _3463, _3464)));  // [sem: invLength]
          _3470 = (_3462 * _3466) + _733;
          _3471 = (_3463 * _3466) + _734;
          _3472 = (_3464 * _3466) + _735;
          _3474 = rsqrt(dot(float3(_3470, _3471, _3472), float3(_3470, _3471, _3472)));  // [sem: invLength]
          _3487 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1777), (1.0f - _3345)), 0.0f);
          _3494 = _3487.y + (exp2(log2(saturate(dot(float3(_1769, _1770, _1771), float3((_3470 * _3474), (_3471 * _3474), (_3472 * _3474))))) * 32.0f) * 2.5f);
          _3587 = _3487.x;
          _3588 = _3487.y;
          _3589 = (_3494 + (_3487.x * _3387));
          _3590 = (_3494 + (_3487.x * _3388));
          _3591 = (_3494 + (_3487.x * _3389));
        } else {
          _3499 = _3387;
          _3500 = _3388;
          _3501 = _3389;
          __defer_3377_3498 = true;
        }
      }
    } else {
      _3499 = _3382;
      _3500 = _3383;
      _3501 = _3384;
      __defer_3377_3498 = true;
    }
    if (__defer_3377_3498) {
      bool __defer_3498_3569 = false;
      if (_3346) {
        if (_2676 == 65) {
          _3570 = _3499;
          _3571 = _3500;
          _3572 = _3501;
          __defer_3498_3569 = true;
        } else {
          _3507 = min(0.99f, _1777);
          _3512 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3507, saturate(1.0f - (_3345 * 1.33f))), 0.0f);
          _3517 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3507, saturate(1.0f - (_3345 * 0.47998047f))), 0.0f);
          _3521 = (_3517.x + _3512.x) * 0.5f;
          _3523 = (_3517.y + _3512.y) * 0.5f;
          _3587 = _3521;
          _3588 = _3523;
          _3589 = ((_3521 * _3499) + _3523);
          _3590 = ((_3521 * _3500) + _3523);
          _3591 = ((_3521 * _3501) + _3523);
        }
      } else {
        if (or((_2676 == 33), (_2676 == 53))) {
          _3540 = max(dot(float3(_2584, _2585, _2586), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3544 = sqrt(_2584) - _3540;
          _3545 = sqrt(_2585) - _3540;
          _3546 = sqrt(_2586) - _3540;
          _3553 = saturate(1.0f - (pow(_1777, 4.0f)));  // [sem: expr_sat]
          _3570 = ((((_3544 * _2677) + _3540) + (_3553 * (_3544 * (_2679 - _2677)))) * _2678);
          _3571 = ((((_3545 * _2677) + _3540) + ((_3545 * (_2679 - _2677)) * _3553)) * _2678);
          _3572 = ((((_3546 * _2677) + _3540) + ((_3546 * (_2679 - _2677)) * _3553)) * _2678);
        } else {
          _3570 = _3499;
          _3571 = _3500;
          _3572 = _3501;
        }
        __defer_3498_3569 = true;
      }
      if (__defer_3498_3569) {
        _3577 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1777), (1.0f - _3345)), 0.0f);
        _3587 = _3577.x;
        _3588 = _3577.y;
        _3589 = ((_3577.x * _3570) + _3577.y);
        _3590 = ((_3577.x * _3571) + _3577.y);
        _3591 = ((_3577.x * _3572) + _3577.y);
      }
    }
    _3594 = select(or(_3346, _3002), 1.0f, _3369) * _2506;
    _3596 = (_3589 * _3326) * _3594;
    _3598 = (_3590 * _3327) * _3594;
    _3600 = (_3591 * _3328) * _3594;
    _3601 = _2574 * _2506;
    _3602 = _2575 * _2506;
    _3603 = _2576 * _2506;
    bool __defer_3586_3861 = false;
    if (or(_1997, _1729)) {
      _3862 = _1758;
      _3863 = _1759;
      _3864 = _1760;
      _3865 = _1761;
      _3866 = _1762;
      _3867 = _3340;
      __defer_3586_3861 = true;
    } else {
      if (!or((_1651 == 6), or((_1765 == 106), or(((uint)((int)(_1651) + (int)(-27)) < (uint)2), or((_1651 == 105), (_1651 == 26)))))) {
        if (!(_1651 == 7)) {
          _3624 = exp2(log2(_3340) * (saturate(_122 * 0.03125f) + 1.0f));
          _3626 = _viewPos.x;
          _3627 = _viewPos.y;
          _3628 = _viewPos.z;
          _3634 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_3618;
          if (or((_1651 == 15), or((_1765 == 12), ((_1651 & -4) == 16)))) {
            _3653 = false;
            _3654 = true;
            __branch_chain_3618 = true;
          } else {
            if (!((uint)_1651 > (uint)10)) {
              _3653 = true;
              _3654 = false;
              __branch_chain_3618 = true;
            } else {
              if ((uint)_1651 < (uint)20) {
                _3653 = false;
                _3654 = false;
                __branch_chain_3618 = true;
              } else {
                if (!(_1651 == 97)) {
                  _3653 = (_1651 != 107);
                  _3654 = false;
                  __branch_chain_3618 = true;
                } else {
                  _3851 = _2594;
                  _3852 = _2680;
                  _3853 = _2584;
                  _3854 = _2585;
                  _3855 = _2586;
                  __branch_chain_3618 = false;
                }
              }
            }
          }
          if (__branch_chain_3618) {
            if (_3634.w < 1.0f) {
              _3658 = _weatherCheckFlag;
              if ((_3658 & 5) == 5) {
                if (_3634.y < 1.0f) {
                  _3664 = (_1651 == 36);
                  if (!_3664) {
                    _3667 = _climateTextureSize.x;
                    _3668 = _climateTextureSize.y;
                    _3674 = _climateTextureOnePixelMeter.x;
                    _3675 = _climateTextureOnePixelMeter.y;
                    _3686 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3667) >> 1))) + ((_3626 + _1074) / _3674)) / ((float)((int)(_3667)))), (1.0f - ((((float)((int)((int)(_3668) >> 1))) + ((_3628 + _1076) / _3675)) / ((float)((int)(_3668)))))), 0.0f);
                    _3692 = _3686.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3693 = _3686.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3694 = _3686.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3695 = _3686.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3692 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3693 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3694 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3695 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3697 = _paramGlobalSand.x;
                  _3699 = _paramGlobalSand.y;
                  _3702 = 1.0f - saturate(((_3627 + _1075) - _3697) / _3699);
                  if (!(_3702 <= 0.0f)) {
                    _3705 = saturate(_3624);  // [sem: _3624_sat]
                    _3718 = ((_3693 * 0.33951f) + (_3692 * 0.61312f)) + (_3694 * 0.04737f);
                    _3719 = ((_3693 * 0.91636f) + (_3692 * 0.0702f)) + (_3694 * 0.01345f);
                    _3720 = ((_3693 * 0.10958f) + (_3692 * 0.02062f)) + (_3694 * 0.8698f);
                    _3725 = select(_3654, 1.0f, ((float)((bool)(saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3727 = _enableSandAO;
                    bool __defer_3704_3760 = false;
                    if (_3727 == 1) {
                      _3730 = 1.0f - _3634.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3664) {
                        _3761 = ((((_3730 * 10.0f) * _3695) * _3702) * _3705);
                        __defer_3704_3760 = true;
                      } else {
                        _3741 = saturate(_3695 + -0.5f);  // [sem: expr_sat]
                        _3764 = _3718;
                        _3765 = _3719;
                        _3766 = _3720;
                        _3767 = ((((_3741 * 2.0f) * max((_3725 * _3634.x), min((_3705 * ((_3634.x * 7.0f) + 3.0f)), (_3741 * 40.0f)))) + (((_3730 * 10.0f) * _3705) * saturate((0.5f - _3695) * 2.0f))) * _3702);
                      }
                    } else {
                      _3759 = ((_3702 * _3695) * _3634.x) * _3725;
                      if (_3664) {
                        _3761 = _3759;
                        __defer_3704_3760 = true;
                      } else {
                        _3764 = _3718;
                        _3765 = _3719;
                        _3766 = _3720;
                        _3767 = _3759;  // [sem: _3761_sat]
                      }
                    }
                    if (__defer_3704_3760) {
                      _3764 = _3718;
                      _3765 = _3719;
                      _3766 = _3720;
                      _3767 = saturate(_3761);  // [sem: _3761_sat]
                    }
                  } else {
                    _3764 = 0.0f;
                    _3765 = 0.0f;
                    _3766 = 0.0f;
                    _3767 = 0.0f;  // [sem: _3761_sat]
                  }
                  _3771 = ((1.0f - _3634.w) * (1.0f - _3634.y)) * _3767;
                  _3772 = (_3771 > 0.0001f);
                  if (_3772) {
                    if (_3654) {
                      _3775 = saturate(_3771);  // [sem: _3771_sat]
                      _3802 = (((sqrt(_3764 * _2584) - _2584) * _3775) + _2584);
                      _3803 = (((sqrt(_3765 * _2585) - _2585) * _3775) + _2585);
                      _3804 = (((sqrt(_3766 * _2586) - _2586) * _3775) + _2586);
                    } else {
                      _3802 = ((_3771 * (_3764 - _2584)) + _2584);
                      _3803 = ((_3771 * (_3765 - _2585)) + _2585);
                      _3804 = ((_3771 * (_3766 - _2586)) + _2586);
                    }
                  } else {
                    _3802 = _2584;
                    _3803 = _2585;
                    _3804 = _2586;
                  }
                  if (and(_3664, _3772)) {
                    if (_3654) {
                      _3819 = (((sqrt(_2680 * 0.25f) - _2680) * saturate(_3771)) + _2680);
                      _3820 = _3802;
                      _3821 = _3803;
                      _3822 = _3804;
                    } else {
                      _3819 = ((_3771 * (0.25f - _2680)) + _2680);
                      _3820 = _3802;
                      _3821 = _3803;
                      _3822 = _3804;
                    }
                  } else {
                    _3819 = _2680;
                    _3820 = _3802;
                    _3821 = _3803;
                    _3822 = _3804;
                  }
                } else {
                  _3819 = _2680;
                  _3820 = _2584;
                  _3821 = _2585;
                  _3822 = _2586;
                }
                _3823 = saturate(_3820);  // [sem: _3820_sat]
                _3824 = saturate(_3821);  // [sem: _3821_sat]
                _3825 = saturate(_3822);  // [sem: _3822_sat]
                _3830 = (_3819 * (1.0f - _3624)) + _3624;
                _3833 = ((_3819 - _3830) * _3634.y) + _3830;
                _3840 = (((_3624 * _3624) * _3634.z) * ((float)((bool)(_3653)))) * saturate(dot(float3(_733, _734, _735), float3(0.0f, 1.0f, 0.0f)));
                _3841 = _3840 * -0.5f;
                _3851 = (_2594 - (_3624 * _2594));
                _3852 = (_3833 - (_3840 * _3833));
                _3853 = ((_3841 * _3823) + _3823);
                _3854 = ((_3841 * _3824) + _3824);
                _3855 = ((_3841 * _3825) + _3825);
              } else {
                _3851 = _2594;
                _3852 = _2680;
                _3853 = _2584;
                _3854 = _2585;
                _3855 = _2586;
              }
            } else {
              _3851 = _2594;
              _3852 = _2680;
              _3853 = _2584;
              _3854 = _2585;
              _3855 = _2586;
            }
          }
          _3862 = (half)(half(_3851));
          _3863 = (half)(half(_3852));
          _3864 = (half)(half(_3853));
          _3865 = (half)(half(_3854));
          _3866 = (half)(half(_3855));
          _3867 = _3624;
        } else {
          _3862 = _1758;
          _3863 = _1759;
          _3864 = _1760;
          _3865 = _1761;
          _3866 = _1762;
          _3867 = _3340;
        }
        __defer_3586_3861 = true;
      } else {
        _3873 = _3340;
        _3874 = _1760;
        _3875 = _1761;
        _3876 = _1762;
        _3877 = _1759;
        _3878 = _1758;
        _3879 = _3601;
        _3880 = _3602;
        _3881 = _3603;
        _3882 = 0.0f;
        _3883 = 0.0f;
        _3884 = 0.0f;
      }
    }
    if (__defer_3586_3861) {
      if (_1768) {
        _3873 = _3867;
        _3874 = _3864;
        _3875 = _3865;
        _3876 = _3866;
        _3877 = _3863;
        _3878 = _3862;
        _3879 = 0.0f;
        _3880 = 0.0f;
        _3881 = 0.0f;
        _3882 = (_3601 * _1655);
        _3883 = (_3602 * _1656);
        _3884 = (_3603 * _1657);
      } else {
        _3873 = _3867;
        _3874 = _3864;
        _3875 = _3865;
        _3876 = _3866;
        _3877 = _3863;
        _3878 = _3862;
        _3879 = _3601;
        _3880 = _3602;
        _3881 = _3603;
        _3882 = 0.0f;
        _3883 = 0.0f;
        _3884 = 0.0f;
      }
    }
    _3886 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3891 = float(_3886.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3892 = float(_3886.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3893 = float(_3886.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1729) {
      _3897 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3913 = min(1.0f, ((((float)((uint)((uint)(_3897.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3914 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3897.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3915 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3897.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3917 = rsqrt(dot(float3(_3913, _3914, _3915), float3(_3913, _3914, _3915)));  // [sem: invLength]
      _3925 = (half)(half(_3917 * _3913));
      _3926 = (half)(half(_3917 * _3914));
      _3927 = (half)(half(_3917 * _3915));
    } else {
      _3925 = _523;
      _3926 = _524;
      _3927 = _525;
    }
    _3929 = _sunDirection.y;
    _3930 = (_3929 > 0.0f);
    bool __branch_chain_3924;
    if (_3930) {
      __branch_chain_3924 = true;
    } else {
      _3933 = _moonDirection.y;
      if (_3929 > _3933) {
        __branch_chain_3924 = true;
      } else {
        __branch_chain_3924 = false;
      }
    }
    if (__branch_chain_3924) {
      _3936 = _sunDirection.x;
      _3937 = _sunDirection.z;
      _3942 = _3936;
      _3943 = _3929;
      _3944 = _3937;
    } else {
      _3939 = _moonDirection.x;
      _3940 = _moonDirection.z;
      _3942 = _3939;
      _3943 = _3933;
      _3944 = _3940;
    }
    bool __defer_3941_3949 = false;
    if (_3930) {
      __defer_3941_3949 = true;
    } else {
      _3947 = _moonDirection.y;
      if (_3929 > _3947) {
        __defer_3941_3949 = true;
      } else {
        _3985 = _precomputedAmbient7.w;
        _3987 = _underwaterLightExtinction;
        if (!(_3987 == 0.0f)) {
          _3991 = _atmosphereSeaBaseline;
          _3993 = _viewPos.y;
          _3994 = _underwaterExtinctionStartDepth;
          _3997 = _underwaterExtinctionEndDepth;
          _4002 = saturate(((_3991 - _3994) - _3993) / (_3997 - _3994));  // [sem: expr_sat]
        } else {
          _4002 = 0.0f;  // [sem: expr_sat]
        }
        _4004 = _underwatertExtinctionScale.x;
        _4009 = _exposure0.x;
        _4011 = _inverseExposureBoostMax;
        _4017 = _moonDirection.x;
        _4018 = _moonDirection.z;
        _4019 = _sunDirection.x;
        _4020 = _sunDirection.z;
        _4026 = ((exp2(((-0.0f - ((_3987 * _4002) * _4004)) / min(_4011, max(1.0f, _4009))) * 1.442695f) * _3985) * (0.5f - (dot(float3(_4019, _3929, _4020), float3(_4017, _3947, _4018)) * 0.5f)));
      }
    }
    if (__defer_3941_3949) {
      _3951 = _precomputedAmbient7.y;
      _3953 = _underwaterLightExtinction;
      if (!(_3953 == 0.0f)) {
        _3957 = _atmosphereSeaBaseline;
        _3959 = _viewPos.y;
        _3960 = _underwaterExtinctionStartDepth;
        _3963 = _underwaterExtinctionEndDepth;
        _3968 = saturate(((_3957 - _3960) - _3959) / (_3963 - _3960));  // [sem: expr_sat]
      } else {
        _3968 = 0.0f;  // [sem: expr_sat]
      }
      _3970 = _underwatertExtinctionScale.x;
      _3975 = _exposure0.x;
      _3977 = _inverseExposureBoostMax;
      _4026 = (exp2(((-0.0f - ((_3953 * _3968) * _3970)) / min(_3977, max(1.0f, _3975))) * 1.442695f) * _3951);
    }
    _4028 = _earthRadius;
    _4030 = _viewPos.x;
    _4031 = _viewPos.y;
    _4032 = _viewPos.z;
    _4033 = _4030 + _1074;
    _4034 = _4031 + _1075;
    _4035 = _4034 + _4028;
    _4036 = _4032 + _1076;
    _4042 = sqrt(((_4033 * _4033) + (_4035 * _4035)) + (_4036 * _4036));
    _4047 = dot(float3((_4033 / _4042), (_4035 / _4042), (_4036 / _4042)), float3(_3942, _3943, _3944));
    _4049 = _atmosphereThickness;
    _4053 = min(max(((_4042 - _4028) / _4049), 16.0f), (_4049 + -16.0f));
    _4061 = max(_4053, 0.0f);
    _4068 = (-0.0f - sqrt((_4061 + (_4028 * 2.0f)) * _4061)) / (_4061 + _4028);
    if (_4047 > _4068) {
      _4091 = ((exp2(log2(saturate((_4047 - _4068) / (1.0f - _4068))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4091 = ((exp2(log2(saturate((_4068 - _4047) / (_4068 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4096 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4053 + -16.0f) / (_4049 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4091), 0.0f);
    _4100 = _rayleighScatteringColor;
    _4113 = _mieAerosolDensity;
    _4114 = _mieAerosolAbsorption;
    _4118 = ((_4096.y * 2e-05f) * _4113) * (_4114 + 1.0f);
    _4120 = _ozoneRatio;
    _4136 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4100)) >> 16) & 255)))) * 1.9607843e-07f) + (_4120 * 2.0556001e-06f)) * _4096.x) + _4118) * -1.442695f);
    _4137 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4100)) >> 8) & 255)))) * 1.9607843e-07f) + (_4120 * 4.9788005e-06f)) * _4096.x) + _4118) * -1.442695f);
    _4138 = exp2(((((_4120 * 2.1360002e-07f) + (((float)((uint)((uint)(_4100 & 255)))) * 1.9607843e-07f)) * _4096.x) + _4118) * -1.442695f);
    _4154 = sqrt(_2685);
    _4156 = _cloudAltitude;
    _4162 = (_4156 - (max(((_4154 * _4154) + -400000.0f), 0.0f) * 1e-06f)) - _4031;
    _4170 = _cloudThickness;
    _4174 = (_4170 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3943 > 0.0f))) - (int)((int)(uint)((int)(_3943 < 0.0f)))))) * 0.5f))) + _4162;
    if (_1075 < _4162) {
      _4177 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3942, _3943, _3944));
      _4183 = select((abs(_4177) < 1e-08f), 1e+08f, ((_4174 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1074, _1075, _1076))) / _4177));
      _4189 = ((_4183 * _3942) + _1074);
      _4190 = _4174;
      _4191 = ((_4183 * _3944) + _1076);
    } else {
      _4189 = _1074;
      _4190 = _1075;
      _4191 = _1076;
    }
    _4202 = _cloudScatteringCoefficient;
    _4203 = _distanceScale;
    _4211 = saturate(abs(_3943) * 4.0f);  // [sem: expr_sat]
    _4213 = (_4211 * _4211) * exp2(((_4203 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4189 * 5e-05f) + 0.5f), ((_4190 - _4162) / _4170), ((_4191 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4202 / _4203));
    _4220 = ((1.0f - _4213) * saturate(((_1075 - _4170) - _4162) * 0.1f)) + _4213;
    _4221 = _4220 * (((_4137 * 0.33951f) + (_4136 * 0.61312f)) + (_4138 * 0.04737f));
    _4222 = _4220 * (((_4137 * 0.91636f) + (_4136 * 0.0702f)) + (_4138 * 0.01345f));
    _4223 = _4220 * (((_4137 * 0.10958f) + (_4136 * 0.02062f)) + (_4138 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4221/_4222/_4223 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4239 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4221 * _4026) : ((((_4221 * 0.61312f) + (_4222 * 0.33951f)) + (_4223 * 0.04737f)) * _4026);
    _4240 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4222 * _4026) : ((((_4221 * 0.0702f) + (_4222 * 0.91636f)) + (_4223 * 0.01345f)) * _4026);
    _4241 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4223 * _4026) : ((((_4221 * 0.02062f) + (_4222 * 0.10958f)) + (_4223 * 0.8698f)) * _4026);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4243 = _lightingParams.x;
    _4245 = _renderParams2.w;
    _4246 = float(_3874);
    _4247 = float(_3875);
    _4248 = float(_3876);
    if (!_2624) {
      _4254 = and(_186, ((uint)((int)(_1651) + (int)(-105)) < (uint)2));
    } else {
      _4254 = true;
    }
    _4256 = float(max(0.010002136h, _3877));
    _4257 = float(_3878);
    _4260 = (_1651 == 107);
    _4263 = or(_1723, or(((uint)((int)(_1651) + (int)(-11)) < (uint)9), or(_4260, _4254)));
    if (or((_1765 == 26), or((_1651 == 105), (_1651 == 28)))) {
      _4274 = true;
      _4276 = _4274;
      _4277 = _4260;
    } else {
      _4271 = (_1651 == 106);
      if (!(_1651 == 19)) {
        _4274 = _4271;
        _4276 = _4274;
        _4277 = _4260;
      } else {
        _4276 = _4271;
        _4277 = true;
      }
    }
    _4284 = float(_3925);
    _4285 = float(_3926);
    _4286 = float(_3927);
    _4288 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1651 == 97) {
      _4300 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4288.x)) >> 2)))) * 0.015873017f);
      _4301 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4288.x) & 2)))) >> 1) + (int)(97));
      _4302 = 0.0f;
      _4303 = 0.0f;
      _4304 = 0.0f;
      _4305 = 0.0f;
    } else {
      _4300 = select(_4263, _4257, 0.0f);
      _4301 = _1651;
      _4302 = _1149;
      _4303 = _1150;
      _4304 = _1151;
      _4305 = _1152;
    }
    _4308 = (_4301 == 40);
    _4312 = float(saturate(_206));
    _4313 = _4312 * _4312;
    _4314 = _4313 * _4313;
    _4315 = _4314 * _4314;
    _4317 = _bufferSizeAndInvSize.z;
    _4318 = _bufferSizeAndInvSize.w;
    _4326 = ((_4315 * _4315) * select(or(or(_2428, or(_4276, _4277)), _4308), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4317 * _105), (_4318 * _106)), 0.0f))).y);
    _4331 = _4284 - (_4326 * _4284);
    _4332 = (_4326 * (1.0f - _4285)) + _4285;
    _4333 = _4286 - (_4326 * _4286);
    _4335 = rsqrt(dot(float3(_4331, _4332, _4333), float3(_4331, _4332, _4333)));  // [sem: invLength]
    _4336 = _4331 * _4335;
    _4337 = _4332 * _4335;
    _4338 = _4333 * _4335;
    _4339 = (_4301 == 37);
    if (!_4339) {
      _4343 = select(or(_4263, (_4301 == 54)), 0.0f, _4257);
      if ((_4301 & -5) == 51) {
        _4352 = _4343;
        _4353 = saturate(((_4247 + _4246) + _4248) * 1.2f);  // [sem: expr_sat]
      } else {
        _4352 = _4343;
        _4353 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4352 = 0.0f;
      _4353 = 1.0f;  // [sem: expr_sat]
    }
    _4359 = (0.7f / min(max(max(max(_4246, _4247), _4248), 0.01f), 0.7f)) * _4353;
    _4369 = (((_4359 * _4246) + -0.04f) * _4352) + 0.04f;
    _4370 = (((_4359 * _4247) + -0.04f) * _4352) + 0.04f;
    _4371 = (((_4359 * _4248) + -0.04f) * _4352) + 0.04f;
    _4372 = float(_3877);
    _4373 = _4301 & -2;
    _4374 = (_4373 == 64);
    _4377 = ((((int)(uint)(_4374)) & _3348) == 0);
    if (_4377) {
      _4390 = saturate(exp2((_4372 * _4372) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4380 = _cavityParams.z;
      _4390 = select((_4380 > 0.0f), select(_187, 0.0f, _1102), 1.0f);  // [sem: expr_sat]
    }
    _4391 = select(_3368, 1.0f, _4390);
    if (_4374) {
      _4397 = (_4391 * _4369);
      _4398 = (_4391 * _4370);
      _4399 = (_4391 * _4371);
    } else {
      _4397 = _4369;
      _4398 = _4370;
      _4399 = _4371;
    }
    _4400 = _4256 * _4256;
    _4401 = _4400 * _4400;
    _4403 = ((uint)((int)(_4301) + (int)(-97)) < (uint)2);
    _4405 = select(_4403, 0.5f, (_4256 * 0.60009766f));
    _4406 = _4405 * _4405;
    _4407 = _4406 * _4406;
    _4408 = (_4301 == 108);
    bool __defer_4396_4424 = false;
    if (!or((_4301 == 98), or(_4408, (_4373 == 96)))) {
      if ((uint)((int)(_4301) + (int)(-105)) < (uint)2) {
        _4425 = _186;
        __defer_4396_4424 = true;
      } else {
        if ((uint)_4301 > (uint)11) {
          if (!or(((uint)_4301 < (uint)21), (_4301 == 107))) {
            _4425 = false;
            __defer_4396_4424 = true;
          } else {
            _4428 = false;
            _4429 = true;
          }
        } else {
          if (!(_4301 == 6)) {
            _4425 = false;
            __defer_4396_4424 = true;
          } else {
            _4428 = false;
            _4429 = true;
          }
        }
      }
    } else {
      _4425 = true;
      __defer_4396_4424 = true;
    }
    if (__defer_4396_4424) {
      _4428 = _4425;
      _4429 = (_4301 == 7);
    }
    _4434 = exp2(log2(float(_3886.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4427;
    if (_3930) {
      __branch_chain_4427 = true;
    } else {
      _4437 = _moonDirection.y;
      if (_3929 > _4437) {
        __branch_chain_4427 = true;
      } else {
        __branch_chain_4427 = false;
      }
    }
    if (__branch_chain_4427) {
      _4440 = _sunDirection.x;
      _4441 = _sunDirection.z;
      _4446 = _4440;
      _4447 = _3929;
      _4448 = _4441;
    } else {
      _4443 = _moonDirection.x;
      _4444 = _moonDirection.z;
      _4446 = _4443;
      _4447 = _4437;
      _4448 = _4444;
    }
    _4449 = _4239 * _4243;
    _4450 = _4240 * _4243;
    _4451 = _4241 * _4243;
    _4452 = _4446 - _1079;
    _4453 = _4447 - _1080;
    _4454 = _4448 - _1081;
    _4456 = rsqrt(dot(float3(_4452, _4453, _4454), float3(_4452, _4453, _4454)));  // [sem: invLength]
    _4457 = _4456 * _4452;
    _4458 = _4456 * _4453;
    _4459 = _4456 * _4454;
    _4460 = dot(float3(float(select(_1723, _205, _3925)), float(select(_1723, _206, _3926)), float(select(_1723, _207, _3927))), float3(_4446, _4447, _4448));
    _4461 = dot(float3(_4336, _4337, _4338), float3(_4446, _4447, _4448));
    _4463 = saturate(dot(float3(_4336, _4337, _4338), float3(_1769, _1770, _1771)));  // [sem: expr_sat]
    _4465 = saturate(dot(float3(_4336, _4337, _4338), float3(_4457, _4458, _4459)));  // [sem: expr_sat]
    _4466 = dot(float3(_1769, _1770, _1771), float3(_4457, _4458, _4459));
    _4468 = saturate(dot(float3(_4446, _4447, _4448), float3(_4457, _4458, _4459)));  // [sem: expr_sat]
    _4469 = (_4373 == 66);
    _4470 = (_4301 == 52);
    _4471 = or(_4470, _4469);
    bool __defer_4445_4795 = false;
    if (_4471) {
      _4473 = max(0.05f, _4256);
      _4475 = _bevelParams.y;
      if (_4470) {
        _4479 = _globalLightParams.z;
        _4483 = _globalLightParams.w;
        _4488 = (((asfloat(_4479) * _4256) + _4475) + (asfloat(_4483) * float(_278)));
      } else {
        _4488 = _4475;
      }
      _4502 = _2688 + 1.0f;
      _4506 = (_1646 * 7.0f) + 1.0f;
      _4511 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1074, _1075, _1076), float3(((_1650 * _3371) - (_1649 * _3372)), ((_1648 * _3372) - (_1650 * _3370)), ((_1649 * _3370) - (_1648 * _3371)))) * 2.0f) / _4502) * _4506), (((dot(float3(_1074, _1075, _1076), float3(_1648, _1649, _1650)) * 0.5f) / _4502) * _4506)), 0.0f);
      _4518 = saturate((_4256 * 2.0f) + (_1646 * 0.5f));  // [sem: expr_sat]
      _4519 = _4511.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4520 = _4511.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4521 = _4511.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4532 = dot(float3(_1648, _1649, _1650), float3(_4446, _4447, _4448));
      _4533 = dot(float3(_1648, _1649, _1650), float3(_1769, _1770, _1771));
      _4539 = cos(abs(asin(_4533) - asin(_4532)) * 0.5f);
      _4543 = _4446 - (_4532 * _1648);
      _4544 = _4447 - (_4532 * _1649);
      _4545 = _4448 - (_4532 * _1650);
      _4549 = _1769 - (_4533 * _1648);
      _4550 = _1770 - (_4533 * _1649);
      _4551 = _1771 - (_4533 * _1650);
      _4558 = rsqrt((dot(float3(_4549, _4550, _4551), float3(_4549, _4550, _4551)) * dot(float3(_4543, _4544, _4545), float3(_4543, _4544, _4545))) + 0.0001f) * dot(float3(_4543, _4544, _4545), float3(_4549, _4550, _4551));
      _4562 = sqrt(saturate((_4558 * 0.5f) + 0.5f));
      _4567 = _debugNormal.x;
      _4569 = _debugNormal.y;
      _4571 = _4473 * _4473;
      _4573 = _globalLightParams.y;
      _4578 = _variableRateShadingParams.z;
      _4580 = saturate(_4578 * _4571);  // [sem: expr_sat]
      _4581 = _variableRateShadingParams.w;
      _4583 = saturate(_4581 * _4571);  // [sem: expr_sat]
      _4584 = _4473 * 0.4f;
      _4585 = log2(_4246);
      _4586 = log2(_4247);
      _4587 = log2(_4248);
      _4591 = _4533 + _4532;
      _4592 = _4591 - (_4567 * _4488);
      _4593 = _4562 * 1.4142135f;
      _4594 = saturate(asfloat(_4573) * _4571) * _4593;
      _4596 = (_4592 * _4592) * -0.5f;
      _4602 = exp2((_4596 / (_4594 * _4594)) * 1.442695f) / (_4594 * 2.5066283f);
      _4608 = 1.0f - sqrt(saturate((dot(float3(_1769, _1770, _1771), float3(_4446, _4447, _4448)) * 0.5f) + 0.5f));
      _4609 = _4608 * _4608;
      _4615 = (_4562 * 0.25f) * (((_4609 * _4609) * (_4608 * 0.9534794f)) + 0.046520565f);
      if (_4301 == 66) {
        _4618 = (_4584 * _4584) * _4593;
        _4630 = (((exp2((_4596 / (_4618 * _4618)) * 1.442695f) / (_4618 * 2.5066283f)) + _4602) * _4615);
      } else {
        _4630 = (_4615 * _4602);
      }
      _4634 = _4591 - _4488;
      _4643 = 1.0f / ((1.19f / _4539) + (_4539 * 0.36f));
      _4648 = ((_4643 * (0.6f - (_4558 * 0.8f))) + 1.0f) * _4562;
      _4654 = 1.0f - (sqrt(saturate(1.0f - (_4648 * _4648))) * _4539);
      _4655 = _4654 * _4654;
      _4659 = 0.9534794f - ((_4655 * _4655) * (_4654 * 0.9534794f));
      _4660 = _4643 * _4648;
      _4665 = (sqrt(1.0f - (_4660 * _4660)) * 0.5f) / _4539;
      _4677 = ((_4659 * _4659) * (exp2((((_4634 * _4634) * -0.5f) / (_4580 * _4580)) * 1.442695f) / (_4580 * 2.5066283f))) * exp2(-5.741926f - (_4558 * 5.265837f));
      _4681 = _4591 - (_4569 * _4488);
      _4691 = 1.0f - (_4539 * 0.5f);
      _4692 = _4691 * _4691;
      _4696 = (_4692 * _4692) * (0.9534794f - (_4539 * 0.4767397f));
      _4698 = 0.9534794f - _4696;
      _4699 = 0.8f / _4539;
      _4715 = (((_4698 * _4698) * (_4696 + 0.046520565f)) * (exp2((((_4681 * _4681) * -0.5f) / (_4583 * _4583)) * 1.442695f) / (_4583 * 2.5066283f))) * exp2((_4558 * 24.525816f) + -24.208424f);
      _4722 = saturate(_4461);  // [sem: _4461_sat]
      _4732 = -0.0f - _4722;
      _4743 = saturate((_4461 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4748 = max(0.001f, dot(float3(_4246, _4247, _4248), float3(0.3f, 0.59f, 0.11f)));
      _4767 = ((((1.0f - abs(_4461)) - _4743) * 0.33f) + _4743) * 0.07957747f;
      _4769 = (exp2(log2(_4246 / _4748) * (1.0f - _3891)) * _4767) * sqrt(_4246);
      _4771 = (exp2(log2(_4247 / _4748) * (1.0f - _3892)) * _4767) * sqrt(_4247);
      _4773 = (exp2(log2(_4248 / _4748) * (1.0f - _3893)) * _4767) * sqrt(_4248);
      _4780 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4715 * exp2(log2(exp2(_4585)) * _4699)) + (_4677 * exp2(_4665 * _4585))) * _4732)))));
      _4781 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4715 * exp2(log2(exp2(_4586)) * _4699)) + (_4677 * exp2(_4665 * _4586))) * _4732)))));
      _4782 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4715 * exp2(log2(exp2(_4587)) * _4699)) + (_4677 * exp2(_4665 * _4587))) * _4732)))));
      _4792 = -0.0f - min(0.0f, ((_3891 * 0.31830987f) * min(0.0f, (-0.0f - ((_4630 * (lerp(_4519, 1.0f, _4518))) * _4722)))));
      _4793 = -0.0f - min(0.0f, ((_3892 * 0.31830987f) * min(0.0f, (-0.0f - ((_4630 * (lerp(_4520, 1.0f, _4518))) * _4722)))));
      _4794 = -0.0f - min(0.0f, ((_3893 * 0.31830987f) * min(0.0f, (-0.0f - ((_4630 * (lerp(_4521, 1.0f, _4518))) * _4722)))));
      if (!_4469) {
        _4796 = _4780;
        _4797 = _4781;
        _4798 = _4782;
        _4799 = _4792;
        _4800 = _4793;
        _4801 = _4794;
        _4802 = _4769;
        _4803 = _4771;
        _4804 = _4773;
        __defer_4445_4795 = true;
      } else {
        _5260 = _4466;
        _5261 = _4465;
        _5262 = _4780;
        _5263 = _4781;
        _5264 = _4782;
        _5265 = _4792;
        _5266 = _4793;
        _5267 = _4794;
        _5268 = _4769;
        _5269 = _4771;
        _5270 = _4773;
      }
    } else {
      _4796 = 0.0f;
      _4797 = 0.0f;
      _4798 = 0.0f;
      _4799 = 0.0f;
      _4800 = 0.0f;
      _4801 = 0.0f;
      _4802 = 0.0f;
      _4803 = 0.0f;
      _4804 = 0.0f;
      __defer_4445_4795 = true;
    }
    if (__defer_4445_4795) {
      if (!_4470) {
        _4806 = (_4301 == 33);
        _4807 = (_4301 == 53);
        _4808 = or(_4806, _4807);
        bool __defer_4805_4975 = false;
        if (_4808) {
          _4815 = _effectiveMetallicForVelvet;
          _4823 = (saturate(_4460) * 0.31830987f) * (((saturate(1.0f - _4815) + -1.0f) * _4305) + 1.0f);
          _4829 = max(dot(float3(_4246, _4247, _4248), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4830 = sqrt(_4246);
          _4831 = sqrt(_4247);
          _4832 = sqrt(_4248);
          _4833 = _4830 - _4829;
          _4834 = _4831 - _4829;
          _4835 = _4832 - _4829;
          _4842 = saturate(1.0f - (pow(_4463, 4.0f)));  // [sem: expr_sat]
          _4855 = (((_4834 * _4302) + _4829) + ((_4834 * (_4305 - _4302)) * _4842)) * _4303;
          _4858 = saturate(1.0f - saturate(_4466));  // [sem: expr_sat]
          _4859 = _4858 * _4858;
          _4861 = (_4859 * _4859) * _4858;
          _4864 = _4861 * saturate(_4855 * 50.0f);
          _4865 = 1.0f - _4861;
          _4866 = _4865 * _4303;
          _4870 = (_4866 * (((_4833 * _4302) + _4829) + (_4842 * (_4833 * (_4305 - _4302))))) + _4864;
          _4871 = (_4865 * _4855) + _4864;
          _4872 = (_4866 * (((_4835 * _4302) + _4829) + ((_4835 * (_4305 - _4302)) * _4842))) + _4864;
          _4873 = min(_4465, 0.9999f);
          _4874 = _4873 * _4873;
          _4875 = 1.0f - _4874;
          _4887 = (((exp2(((-0.0f - _4874) / (_4875 * _4401)) * 1.442695f) * 4.0f) / (_4875 * _4875)) + 1.0f) / ((_4401 * 12.566371f) + 3.1415927f);
          _4891 = ((_4463 + _4461) - (_4463 * _4461)) * 4.0f;
          _4895 = (_4870 * _4887) / _4891;
          _4896 = (_4871 * _4887) / _4891;
          _4897 = (_4872 * _4887) / _4891;
          _4898 = 1.0f - _4400;
          _4910 = (((_4465 * _4401) - _4465) * _4465) + 1.0f;
          _4914 = (_4401 / ((_4910 * _4910) * 3.1415927f)) * (0.5f / ((((_4463 * _4898) + _4400) * _4460) + (_4463 * ((_4460 * _4898) + _4400))));
          _4930 = saturate(_4461);  // [sem: _4461_sat]
          _4935 = (_4304 * 1.5f) + 2.5f;
          _4936 = _4935 * _4935;
          _4946 = (max(0.0f, (0.3f - _4460)) * 0.25f) * ((exp2(_4936 * -0.48089835f) * 3.0f) + exp2(_4936 * -1.442695f));
          _4971 = (((1.0f - _4305) * 0.4774648f) * saturate(_4304)) * saturate((pow(_4465, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4460))) * 3.0f));
          _4976 = (_4971 * _4830);
          _4977 = (_4971 * _4831);
          _4978 = (_4971 * _4832);
          _4979 = ((((max((_4914 * _4870), 0.0f) - _4895) * _4302) + _4895) * _4930);
          _4980 = ((((max((_4914 * _4871), 0.0f) - _4896) * _4302) + _4896) * _4930);
          _4981 = ((((max((_4914 * _4872), 0.0f) - _4897) * _4302) + _4897) * _4930);
          _4982 = (((_4830 * _3891) * _4946) + _4823);
          _4983 = (((_4831 * _3892) * _4946) + _4823);
          _4984 = (((_4832 * _3893) * _4946) + _4823);
          __defer_4805_4975 = true;
        } else {
          if (or((_4460 > 0.0f), (_4461 > 0.0f))) {
            _4976 = 0.0f;
            _4977 = 0.0f;
            _4978 = 0.0f;
            _4979 = 0.0f;
            _4980 = 0.0f;
            _4981 = 0.0f;
            _4982 = 0.0f;
            _4983 = 0.0f;
            _4984 = 0.0f;
            __defer_4805_4975 = true;
          } else {
            _5260 = _4466;
            _5261 = _4465;
            _5262 = _4796;
            _5263 = _4797;
            _5264 = _4798;
            _5265 = _4799;
            _5266 = _4800;
            _5267 = _4801;
            _5268 = _4802;
            _5269 = _4803;
            _5270 = _4804;
          }
        }
        if (__defer_4805_4975) {
          if (!_4806) {
            bool __defer_4985_5147 = false;
            if (_4807) {
              _5148 = _4799;
              _5149 = _4800;
              _5150 = _4801;
              _5151 = _4802;
              _5152 = _4803;
              _5153 = _4804;
              __defer_4985_5147 = true;
            } else {
              _4987 = saturate(_4460);  // [sem: _4460_sat]
              _4988 = 1.0f - _4401;
              _4989 = 1.0f - _4468;
              _4990 = _4989 * _4989;
              _4993 = ((_4990 * _4990) * _4989) + _4468;
              _4994 = 1.0f - _4987;
              _4995 = _4994 * _4994;
              _5000 = 1.0f - _4463;
              _5001 = _5000 * _5000;
              _5028 = (_4987 * 0.31830987f) * ((((_4468 * ((((_4988 * 34.5f) + -59.0f) * _4988) + 24.5f)) * exp2(-0.0f - (max(((_4988 * 73.2f) + -21.2f), 8.9f) * sqrt(_4465)))) + _4993) + ((((1.0f - ((_4995 * _4995) * (_4994 * 0.75f))) * (1.0f - ((_5001 * _5001) * (_5000 * 0.75f)))) - _4993) * saturate((_4988 * 2.2f) + -0.5f)));
              _5031 = saturate(1.0f - saturate(_4466));  // [sem: expr_sat]
              _5032 = _5031 * _5031;
              _5034 = (_5032 * _5032) * _5031;
              _5037 = _5034 * saturate(_4398 * 50.0f);
              _5038 = 1.0f - _5034;
              _5042 = (_5038 * _4397) + _5037;
              _5043 = (_5038 * _4398) + _5037;
              _5044 = (_5038 * _4399) + _5037;
              if (!(_4301 == 29)) {
                _5046 = saturate(_4461);  // [sem: _4461_sat]
                _5047 = 1.0f - _4400;
                _5059 = (((_4465 * _4401) - _4465) * _4465) + 1.0f;
                _5063 = (_4401 / ((_5059 * _5059) * 3.1415927f)) * (0.5f / ((((_4463 * _5047) + _4400) * _4461) + (_4463 * ((_4461 * _5047) + _4400))));
                _5074 = (max((_5063 * _5042), 0.0f) * _5046);
                _5075 = (max((_5063 * _5043), 0.0f) * _5046);
                _5076 = (max((_5063 * _5044), 0.0f) * _5046);
              } else {
                _5074 = 0.0f;
                _5075 = 0.0f;
                _5076 = 0.0f;
              }
              bool __defer_5073_5119 = false;
              bool __defer_5073_5114 = false;
              if (_4374) {
                if (_4301 == 65) {
                  _5120 = _5074;
                  _5121 = _5075;
                  _5122 = _5076;
                  __defer_5073_5119 = true;
                } else {
                  _5084 = 1.0f - _4406;
                  _5096 = (((_4465 * _4407) - _4465) * _4465) + 1.0f;
                  _5100 = (_4407 / ((_5096 * _5096) * 3.1415927f)) * (0.5f / ((((_4463 * _5084) + _4406) * _4461) + (_4463 * ((_4461 * _5084) + _4406))));
                  _5107 = saturate(_4461) * 0.39990234f;
                  _5115 = ((max((_5100 * _5042), 0.0f) * _5107) + (_5074 * 0.60009766f));
                  _5116 = ((max((_5100 * _5043), 0.0f) * _5107) + (_5075 * 0.60009766f));
                  _5117 = ((max((_5100 * _5044), 0.0f) * _5107) + (_5076 * 0.60009766f));
                  __defer_5073_5114 = true;
                }
              } else {
                _5115 = _5074;
                _5116 = _5075;
                _5117 = _5076;
                __defer_5073_5114 = true;
              }
              if (__defer_5073_5114) {
                if (_4301 == 65) {
                  _5120 = _5115;
                  _5121 = _5116;
                  _5122 = _5117;
                  __defer_5073_5119 = true;
                } else {
                  _5148 = _5115;
                  _5149 = _5116;
                  _5150 = _5117;
                  _5151 = _5028;
                  _5152 = _5028;
                  _5153 = _5028;
                  __defer_4985_5147 = true;
                }
              }
              if (__defer_5073_5119) {
                _5124 = _exposure2.x;
                _5125 = max(1e-06f, _5124);
                _5134 = ((_4987 * 50.265484f) * (pow(_4463, 16.0f))) / (((_5125 * _5125) * 1e+06f) + 1.0f);
                _5221 = ((((_5134 * _4246) - _5028) * _4300) + _5028);
                _5222 = ((((_5134 * _4247) - _5028) * _4300) + _5028);
                _5223 = ((((_5134 * _4248) - _5028) * _4300) + _5028);
                _5224 = _4466;
                _5225 = _4465;
                _5226 = _5120;
                _5227 = _5121;
                _5228 = _5122;
              }
            }
            if (__defer_4985_5147) {
              if (or(_4339, (_4301 == 54))) {
                _5158 = dot(float3(_1769, _1770, _1771), float3(_4336, _4337, _4338)) * 2.0f;
                _5162 = _1769 - (_5158 * _4336);
                _5163 = _1770 - (_5158 * _4337);
                _5164 = _1771 - (_5158 * _4338);
                _5165 = _4446 - _5162;
                _5166 = _4447 - _5163;
                _5167 = _4448 - _5164;
                _5169 = rsqrt(dot(float3(_5165, _5166, _5167), float3(_5165, _5166, _5167)));  // [sem: invLength]
                _5170 = _5165 * _5169;
                _5171 = _5166 * _5169;
                _5172 = _5167 * _5169;
                _5173 = -0.0f - _5162;
                _5174 = -0.0f - _5163;
                _5175 = -0.0f - _5164;
                _5177 = saturate(dot(float3(_4336, _4337, _4338), float3(_5173, _5174, _5175)));  // [sem: expr_sat]
                _5179 = saturate(dot(float3(_4336, _4337, _4338), float3(_5170, _5171, _5172)));  // [sem: expr_sat]
                _5181 = saturate(_4461);  // [sem: _4461_sat]
                _5192 = 1.0f - ((_5179 * _5179) * 0.9f);
                _5195 = (0.03183099f / (_5192 * _5192)) * (0.5f / ((((_5177 * 0.9f) + 0.1f) * _4461) + (_5177 * ((_4461 * 0.9f) + 0.1f))));
                _5221 = _5151;
                _5222 = _5152;
                _5223 = _5153;
                _5224 = dot(float3(_5173, _5174, _5175), float3(_5170, _5171, _5172));
                _5225 = _5179;
                _5226 = (((float(half(max((_5195 * _4246), 0.0f) * _5181)) - _5148) * 0.875f) + _5148);
                _5227 = (((float(half(max((_5195 * _4247), 0.0f) * _5181)) - _5149) * 0.875f) + _5149);
                _5228 = (((float(half(max((_5195 * _4248), 0.0f) * _5181)) - _5150) * 0.875f) + _5150);
              } else {
                _5221 = _5151;
                _5222 = _5152;
                _5223 = _5153;
                _5224 = _4466;
                _5225 = _4465;
                _5226 = _5148;
                _5227 = _5149;
                _5228 = _5150;
              }
            }
          } else {
            _5221 = _4802;
            _5222 = _4803;
            _5223 = _4804;
            _5224 = _4466;
            _5225 = _4465;
            _5226 = _4799;
            _5227 = _4800;
            _5228 = _4801;
          }
          _5250 = select(_4808, _4979, _5226) * _3891;
          _5251 = select(_4808, _4980, _5227) * _3892;
          _5252 = select(_4808, _4981, _5228) * _3893;
          _5260 = _5224;
          _5261 = _5225;
          _5262 = select(_4808, 0.0f, _4796);
          _5263 = select(_4808, 0.0f, _4797);
          _5264 = select(_4808, 0.0f, _4798);
          _5265 = select(_4808, (_5250 + _4976), _5250);
          _5266 = select(_4808, (_5251 + _4977), _5251);
          _5267 = select(_4808, (_5252 + _4978), _5252);
          _5268 = (select(_4808, _4982, (-0.0f - min(-0.0f, (-0.0f - _5221)))) * _3891);
          _5269 = (select(_4808, _4983, (-0.0f - min(-0.0f, (-0.0f - _5222)))) * _3892);
          _5270 = (select(_4808, _4984, (-0.0f - min(-0.0f, (-0.0f - _5223)))) * _3893);
        }
      } else {
        _5260 = _4466;
        _5261 = _4465;
        _5262 = _4796;
        _5263 = _4797;
        _5264 = _4798;
        _5265 = _4799;
        _5266 = _4800;
        _5267 = _4801;
        _5268 = _4802;
        _5269 = _4803;
        _5270 = _4804;
      }
    }
    if (_4429) {
      _5274 = max(0.0f, (0.3f - _4460)) * 0.23190688f;
      _5282 = ((_5274 * _3891) + _5268);
      _5283 = ((_5274 * _3892) + _5269);
      _5284 = ((_5274 * _3893) + _5270);
    } else {
      _5282 = _5268;
      _5283 = _5269;
      _5284 = _5270;
    }
    if (_4308) {
      _5288 = max(0.0f, (0.3f - _4460)) * 0.23190688f;
      _5296 = ((_5288 * _3891) + _5282);
      _5297 = ((_5288 * _3892) + _5283);
      _5298 = ((_5288 * _3893) + _5284);
    } else {
      _5296 = _5282;
      _5297 = _5283;
      _5298 = _5284;
    }
    _5300 = 1.0f - (_5260 * 0.85f);
    bool __defer_5295_5656 = false;
    bool __defer_5295_5637 = false;
    if (_4374) {
      _5304 = max(4.0f, _4434);
      _5305 = _5304 * _5304;
      _5307 = exp2(_5305 * -225.4211f);
      _5312 = exp2(_5305 * -29.807749f);
      _5320 = exp2(_5305 * -7.7149463f);
      _5326 = exp2(_5305 * -2.5444357f);
      _5328 = _5326 * 0.007f;
      _5333 = exp2(_5305 * -0.72497237f);
      _5348 = saturate(dot(float3(_4446, _4447, _4448), float3((-0.0f - _3370), (-0.0f - _3371), (-0.0f - _3372))) + 0.3f) * 0.31830987f;
      _5638 = _3891;
      _5639 = _3892;
      _5640 = _3893;
      _5641 = _5262;
      _5642 = _5263;
      _5643 = _5264;
      _5644 = ((_5348 * ((((((_5312 * 0.1f) + (_5307 * 0.233f)) + (_5320 * 0.118f)) + (_5326 * 0.113f)) + (_5333 * 0.358f)) + (exp2(_5305 * -0.19469568f) * 0.078f))) + _5296);
      _5645 = ((_5348 * (((((_5312 * 0.336f) + (_5307 * 0.455f)) + (_5320 * 0.198f)) + _5328) + (_5333 * 0.004f))) + _5297);
      _5646 = ((_5348 * (((_5312 * 0.344f) + (_5307 * 0.649f)) + _5328)) + _5298);
      __defer_5295_5637 = true;
    } else {
      if (_4471) {
        _5358 = dot(float3(_4246, _4247, _4248), float3(0.212671f, 0.71516f, 0.072169f)) * _4245;
        _5361 = _5358 + (_1700 - (_5358 * _1700));
        _5363 = saturate(_122 + -7.0f);  // [sem: expr_sat]
        _5379 = (((pow(_3891, 1.2f)) - _3891) * _5363) + _3891;
        _5380 = (((pow(_3892, 1.2f)) - _3892) * _5363) + _3892;
        _5381 = (((pow(_3893, 1.2f)) - _3893) * _5363) + _3893;
        _5387 = saturate(abs(dot(float3(_4446, _4447, _4448), float3(_1648, _1649, _1650))));  // [sem: expr_sat]
        _5396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5387, _4256, saturate(sqrt(sqrt(_4246)))), 0.0f);
        _5399 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5387, _4256, saturate(sqrt(sqrt(_4247)))), 0.0f);
        _5402 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5387, _4256, saturate(sqrt(sqrt(_4248)))), 0.0f);
        _5411 = min(0.99f, _5396.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5412 = min(0.99f, _5399.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5413 = min(0.99f, _5402.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5414 = min(0.99f, _5396.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5415 = min(0.99f, _5399.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5416 = min(0.99f, _5402.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5417 = _5411 * _5411;
        _5418 = _5412 * _5412;
        _5419 = _5413 * _5413;
        _5420 = _5414 * _5414;
        _5421 = _5415 * _5415;
        _5422 = _5416 * _5416;
        _5423 = _5420 * _5414;
        _5424 = _5421 * _5415;
        _5425 = _5422 * _5416;
        _5426 = 1.0f - _5417;
        _5427 = 1.0f - _5418;
        _5428 = 1.0f - _5419;
        _5438 = _5426 * _5426;
        _5439 = _5427 * _5427;
        _5440 = _5428 * _5428;
        _5441 = _5438 * _5426;
        _5442 = _5439 * _5427;
        _5443 = _5440 * _5428;
        _5451 = min(max(_4256, 0.18f), 0.6f);
        _5452 = _5451 * _5451;
        _5453 = _5452 * 0.25f;
        _5454 = _5452 * 4.0f;
        _5456 = (_5412 + _5411) + _5413;
        _5457 = _5411 / _5456;
        _5458 = _5412 / _5456;
        _5459 = _5413 / _5456;
        _5460 = dot(float3(_5452, _5453, _5454), float3(_5457, _5458, _5459));
        _5461 = _5460 * _5460;
        _5465 = (asin(min(max(dot(float3(_1648, _1649, _1650), float3(_1769, _1770, _1771)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1648, _1649, _1650), float3(_4446, _4447, _4448)), -1.0f), 1.0f))) * 0.5f;
        _5466 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5457, _5458, _5459));
        _5476 = _5466 * _5466;
        _5499 = (_5415 + _5414) + _5416;
        _5503 = dot(float3(_5452, _5453, _5454), float3((_5414 / _5499), (_5415 / _5499), (_5416 / _5499)));
        _5507 = sqrt((_5503 * _5503) + (_5461 * 2.0f));
        _5525 = (_5503 * 3.0f) + (_5460 * 2.0f);
        _5532 = (((_5423 + _5414) * ((_5417 * 0.7f) + 1.0f)) * _5507) / ((_5525 * _5423) + _5414);
        _5533 = (((_5424 + _5415) * ((_5418 * 0.7f) + 1.0f)) * _5507) / ((_5525 * _5424) + _5415);
        _5534 = (((_5425 + _5416) * ((_5419 * 0.7f) + 1.0f)) * _5507) / ((_5525 * _5425) + _5416);
        _5538 = _5465 - (((_5476 * (((_5417 * 4.0f) * _5420) + (_5438 * 2.0f))) * (1.0f - ((_5420 * 2.0f) / _5438))) / _5441);
        _5545 = _5465 - (((_5476 * (((_5418 * 4.0f) * _5421) + (_5439 * 2.0f))) * (1.0f - ((_5421 * 2.0f) / _5439))) / _5442);
        _5552 = _5465 - (((_5476 * (((_5419 * 4.0f) * _5422) + (_5440 * 2.0f))) * (1.0f - ((_5422 * 2.0f) / _5440))) / _5443);
        _5560 = (1.0f - _1646) * 2.1f;
        _5581 = (_1646 * 0.31830987f) * saturate(_4460);
        _5638 = _5379;
        _5639 = _5380;
        _5640 = _5381;
        _5641 = (((_5361 * _4449) * _5379) * ((((((_5423 * _5417) / _5441) + ((_5414 * _5417) / _5426)) * _5560) * exp2((((_5538 * _5538) * -0.5f) / ((_5532 * _5532) + _5461)) * 1.442695f)) + _5262));
        _5642 = (((_5361 * _4450) * _5380) * ((((((_5424 * _5418) / _5442) + ((_5415 * _5418) / _5427)) * _5560) * exp2((((_5545 * _5545) * -0.5f) / ((_5533 * _5533) + _5461)) * 1.442695f)) + _5263));
        _5643 = (((_5361 * _4451) * _5381) * ((((((_5425 * _5419) / _5443) + ((_5416 * _5419) / _5428)) * _5560) * exp2((((_5552 * _5552) * -0.5f) / ((_5534 * _5534) + _5461)) * 1.442695f)) + _5264));
        _5644 = (_5581 * _5379);
        _5645 = (_5581 * _5380);
        _5646 = (_5581 * _5381);
        __defer_5295_5637 = true;
      } else {
        if (_4428) {
          if (_4301 == 97) {
            _5657 = ((_5265 * _4449) * _3891);
            _5658 = ((_5266 * _4450) * _3892);
            _5659 = ((_5267 * _4451) * _3893);
            _5660 = (_5296 * _4449);
            _5661 = (_5297 * _4450);
            _5662 = (_5298 * _4451);
            _5663 = _5262;
            _5664 = _5263;
            _5665 = _5264;
            _5666 = _3891;
            _5667 = _3892;
            _5668 = _3893;
            __defer_5295_5656 = true;
          } else {
            if ((uint)((int)(_4301) + (int)(-105)) < (uint)2) {
              _5798 = (_5296 * _4449);
              _5799 = (_5297 * _4450);
              _5800 = (_5298 * _4451);
              _5801 = _5262;
              _5802 = _5263;
              _5803 = _5264;
              _5804 = ((_5265 * _4449) * _3891);
              _5805 = ((_5266 * _4450) * _3892);
              _5806 = ((_5267 * _4451) * _3893);
            } else {
              if (!(_4434 >= 999.9f)) {
                _5612 = ((max(0.002f, _4434) * 0.4f) / ((_4300 * 100.0f) + 0.1f));
              } else {
                _5612 = 1000.0f;
              }
              _5613 = _5612 * _5612;
              _5623 = (((_4300 * 0.25f) * (0.022082746f / (_5300 * _5300))) * max(0.0f, (0.3f - _4460))) * ((exp2(_5613 * -0.48089835f) * 3.0f) + exp2(_5613 * -1.442695f));
              _5638 = _3891;
              _5639 = _3892;
              _5640 = _3893;
              _5641 = _5262;
              _5642 = _5263;
              _5643 = _5264;
              _5644 = (_5623 + _5296);
              _5645 = (_5623 + _5297);
              _5646 = (_5623 + _5298);
              __defer_5295_5637 = true;
            }
          }
        } else {
          _5638 = _3891;
          _5639 = _3892;
          _5640 = _3893;
          _5641 = _5262;
          _5642 = _5263;
          _5643 = _5264;
          _5644 = _5296;
          _5645 = _5297;
          _5646 = _5298;
          __defer_5295_5637 = true;
        }
      }
    }
    if (__defer_5295_5637) {
      _5647 = _5644 * _4449;
      _5648 = _5645 * _4450;
      _5649 = _5646 * _4451;
      _5651 = (_5265 * _4449) * _5638;
      _5653 = (_5266 * _4450) * _5639;
      _5655 = (_5267 * _4451) * _5640;
      if (_4403) {
        _5657 = _5651;
        _5658 = _5653;
        _5659 = _5655;
        _5660 = _5647;
        _5661 = _5648;
        _5662 = _5649;
        _5663 = _5641;
        _5664 = _5642;
        _5665 = _5643;
        _5666 = _5638;
        _5667 = _5639;
        _5668 = _5640;
        __defer_5295_5656 = true;
      } else {
        _5798 = _5647;
        _5799 = _5648;
        _5800 = _5649;
        _5801 = _5641;
        _5802 = _5642;
        _5803 = _5643;
        _5804 = _5651;
        _5805 = _5653;
        _5806 = _5655;
      }
    }
    if (__defer_5295_5656) {
      if (and((_122 < 1000.0f), (_3878 == 0.0h))) {
        if (!(abs(_3371) > 0.99f)) {
          _5676 = -0.0f - _3372;
          _5678 = rsqrt(dot(float3(_5676, 0.0f, _3370), float3(_5676, 0.0f, _3370)));  // [sem: invLength]
          _5682 = (_5678 * _5676);
          _5683 = (_5678 * _3370);
        } else {
          _5682 = 1.0f;
          _5683 = 0.0f;
        }
        _5685 = -0.0f - (_3371 * _5683);
        _5688 = (_5683 * _3370) - (_5682 * _3372);
        _5689 = _5682 * _3371;
        _5691 = rsqrt(dot(float3(_5685, _5688, _5689), float3(_5685, _5688, _5689)));  // [sem: invLength]
        _5699 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5682, 0.0f, _5683), float3(_4033, _4034, _4036)), dot(float3((_5691 * _5685), (_5688 * _5691), (_5691 * _5689)), float3(_4033, _4034, _4036))), 0.0f);
        _5703 = _5699.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5704 = _5699.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5705 = _5699.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5707 = rsqrt(dot(float3(_5703, _5704, _5705), float3(_5703, _5704, _5705)));  // [sem: invLength]
        _5711 = (_5703 * _5707) + _4336;
        _5712 = (_5704 * _5707) + _4337;
        _5713 = (_5705 * _5707) + _4338;
        _5715 = rsqrt(dot(float3(_5711, _5712, _5713), float3(_5711, _5712, _5713)));  // [sem: invLength]
        _5716 = _5711 * _5715;
        _5717 = _5712 * _5715;
        _5718 = _5713 * _5715;
        _5730 = abs(((_103 * 2.0f) * _4317) + -1.0f);
        _5731 = abs(1.0f - ((_104 * 2.0f) * _4318));
        _5734 = saturate(_5730 * _5730);  // [sem: expr_sat]
        _5735 = saturate(_5731 * _5731);  // [sem: expr_sat]
        _5749 = dot(float3((-0.0f - _5716), (-0.0f - _5717), (-0.0f - _5718)), float3(_4446, _4447, _4448));
        _5751 = saturate(dot(float3(_5716, _5717, _5718), float3(_1769, _1770, _1771)));  // [sem: expr_sat]
        _5753 = saturate(1.0f - _5260);  // [sem: expr_sat]
        _5754 = _5753 * _5753;
        _5756 = (_5754 * _5754) * _5753;
        _5772 = 1.0f - ((_5261 * _5261) * 0.9999f);
        _5779 = (max((((3.1830987e-05f / (_5772 * _5772)) * (0.5f / ((((_5751 * 0.9999f) + 0.0001f) * _5749) + (_5751 * ((_5749 * 0.9999f) + 0.0001f))))) * (lerp(_5756, 1.0f, 0.08f))), 0.0f) * saturate(_5749)) + (exp2(log2(saturate(dot(float3(_1769, _1770, _1771), float3(_5716, _5717, _5718)))) * 1024.0f) * 50.0f);
        _5784 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5735 * _5735) * (3.0f - (_5735 * 2.0f)))) * (1.0f - ((_5734 * _5734) * (3.0f - (_5734 * 2.0f)))));
        _5798 = _5660;
        _5799 = _5661;
        _5800 = _5662;
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = ((((_5784 * _4449) * _5666) * _5779) + _5657);
        _5805 = ((((_5784 * _4450) * _5667) * _5779) + _5658);
        _5806 = ((((_5784 * _4451) * _5668) * _5779) + _5659);
      } else {
        _5798 = _5660;
        _5799 = _5661;
        _5800 = _5662;
        _5801 = _5663;
        _5802 = _5664;
        _5803 = _5665;
        _5804 = _5657;
        _5805 = _5658;
        _5806 = _5659;
      }
    }
    _5813 = _5798 + _3879;
    _5814 = _5799 + _3880;
    _5815 = _5800 + _3881;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_118 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1769, _1770, _1771),
          float3(_4446, _4447, _4448),
          float3(float(select(_1723, _205, _3925)), float(select(_1723, _206, _3926)), float(select(_1723, _207, _3927))),
          _4460,
          float3(_3891, _3892, _3893),
          float3(_4449, _4450, _4451));
      _5813 += _rndx_ft.x;
      _5814 += _rndx_ft.y;
      _5815 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5817 = _frameNumber.x;
    _5818 = (uint)((uint)(_5817)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5818)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5818)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5813)), (half)(half(_5814)), (half)(half(_5815)), 1.0f);
    }
    _5833 = ((uint)(_4301 & 24) > (uint)23);
    if (_4377) {
      _5850 = saturate(exp2((_4372 * _4372) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5840 = _cavityParams.z;
      _5850 = select((_5840 > 0.0f), select(_187, 0.0f, _1763), 1.0f);  // [sem: expr_sat]
    }
    _5852 = _cavityParams.x;
    _5872 = _lightingParams.x;
    _5874 = _sunDirection.y;
    bool __branch_chain_5849;
    if (_5874 > 0.0f) {
      __branch_chain_5849 = true;
    } else {
      _5878 = _moonDirection.y;
      if (_5874 > _5878) {
        __branch_chain_5849 = true;
      } else {
        __branch_chain_5849 = false;
      }
    }
    if (__branch_chain_5849) {
      _5881 = _sunDirection.x;
      _5882 = _sunDirection.z;
      _5887 = _5881;
      _5888 = _5874;
      _5889 = _5882;
    } else {
      _5884 = _moonDirection.x;
      _5885 = _moonDirection.z;
      _5887 = _5884;
      _5888 = _5878;
      _5889 = _5885;
    }
    if (and((_1102 > 0.0f), (_4301 == 55))) {
      _5895 = saturate(dot(float3(_4284, _4285, _4286), float3(_1769, _1770, _1771)));  // [sem: expr_sat]
      _5898 = 1.0f - saturate(dot(float3(_3370, _3371, _3372), float3(_1769, _1770, _1771)));
      _5899 = _5898 * _5898;
      _5903 = (1.0f - ((_5899 * _5899) * _5898)) * 0.96f;
      _5910 = sqrt(((_5895 * _5895) * 0.354308f) + 0.645692f) * ((_1103 * 0.9071999f) + 0.898f);
      _5911 = _5910 * 2.2256844f;
      _5912 = _5910 * 1.9968051f;
      _5913 = _5910 * 1.805706f;
      _5914 = _5910 * 1.6498927f;
      _5931 = 8.570963f / _5910;
      _5932 = _5931 * 0.4493f;
      _5933 = _5931 * 0.5008f;
      _5934 = _5931 * 0.5538f;
      _5935 = _5931 * 0.6061f;
      _5936 = _5932 * abs(_5911 - floor(_5911 + 0.5f));
      _5937 = _5933 * abs(_5912 - floor(_5912 + 0.5f));
      _5938 = _5934 * abs(_5913 - floor(_5913 + 0.5f));
      _5939 = _5935 * abs(_5914 - floor(_5914 + 0.5f));
      _5940 = _5932 - _5936;
      _5941 = _5933 - _5937;
      _5942 = _5934 - _5938;
      _5943 = _5935 - _5939;
      _5968 = exp2((_5940 * _5940) * -1.442695f) + exp2((_5936 * _5936) * -1.442695f);
      _5969 = exp2((_5941 * _5941) * -1.442695f) + exp2((_5937 * _5937) * -1.442695f);
      _5970 = exp2((_5942 * _5942) * -1.442695f) + exp2((_5938 * _5938) * -1.442695f);
      _5971 = exp2((_5943 * _5943) * -1.442695f) + exp2((_5939 * _5939) * -1.442695f);
      _5984 = _5903 * _1102;
      _5985 = saturate((dot(float4(_5968, _5969, _5970, _5971), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5984;
      _5986 = saturate((dot(float4(_5968, _5969, _5970, _5971), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5984;
      _5987 = saturate((dot(float4(_5968, _5969, _5970, _5971), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5984;
      _5988 = _5887 - _1079;
      _5989 = _5888 - _1080;
      _5990 = _5889 - _1081;
      _5992 = rsqrt(dot(float3(_5988, _5989, _5990), float3(_5988, _5989, _5990)));  // [sem: invLength]
      _5997 = saturate(dot(float3(_4284, _4285, _4286), float3((_5992 * _5988), (_5992 * _5989), (_5992 * _5990))));  // [sem: expr_sat]
      _5999 = saturate(dot(float3(_4284, _4285, _4286), float3(_5887, _5888, _5889)));  // [sem: expr_sat]
      _6002 = 1.0f - ((_5997 * _5997) * 0.9919f);
      _6005 = (_5895 * 2.0f) * _5999;
      _6016 = 1.0f - saturate(dot(float3(_3370, _3371, _3372), float3(_5887, _5888, _5889)));
      _6017 = _6016 * _6016;
      _6023 = ((_5872 * 0.96f) * (((0.0012891551f / max(((((_5999 + _5895) - _6005) * 0.09f) + _6005), 1e-05f)) * _5999) / (_6002 * _6002))) * (1.0f - ((_6017 * _6017) * _6016));
      _6034 = saturate(0.9875406f - ((1.0f - _5895) * 0.00161676f)) * _5903;
      _6054 = ((1.0f - _5985) * _5813);
      _6055 = ((1.0f - _5986) * _5814);
      _6056 = ((1.0f - _5987) * _5815);
      _6057 = (((((_4239 * _3891) * _6023) + (_6034 * (max(_3596, 0.0f) / max(((_3587 * _2610) + _3588), 0.001f)))) * _5985) + _3596);
      _6058 = (((((_4240 * _3892) * _6023) + (_6034 * (max(_3598, 0.0f) / max(((_3587 * _2611) + _3588), 0.001f)))) * _5986) + _3598);
      _6059 = (((((_4241 * _3893) * _6023) + (_6034 * (max(_3600, 0.0f) / max(((_3587 * _2612) + _3588), 0.001f)))) * _5987) + _3600);
    } else {
      _6054 = _5813;
      _6055 = _5814;
      _6056 = _5815;
      _6057 = _3596;
      _6058 = _3598;
      _6059 = _3600;
    }
    _6061 = _underwaterLightExtinction;
    if (!(_6061 == 0.0f)) {
      _6065 = _atmosphereSeaBaseline;
      _6067 = _viewPos.y;
      _6068 = _underwaterExtinctionStartDepth;
      _6071 = _underwaterExtinctionEndDepth;
      _6076 = saturate(((_6065 - _6068) - _6067) / (_6071 - _6068));  // [sem: expr_sat]
    } else {
      _6076 = 0.0f;  // [sem: expr_sat]
    }
    _6078 = _underwatertExtinctionScale.x;
    _6083 = _exposure0.x;
    _6085 = _inverseExposureBoostMax;
    _6089 = exp2(((-0.0f - ((_6061 * _6076) * _6078)) / min(_6085, max(1.0f, _6083))) * 1.442695f);
    if (and((_185 == 2), (_4301 != 55))) {
      _6106 = (_4301 == 64);
      _6107 = select(_6106, 0.15f, 0.07f);
      _6109 = _4284 - _3370;
      _6110 = _4285 - _3371;
      _6111 = _4286 - _3372;
      _6120 = _1721 + -0.5f;
      _6121 = _6120 * 0.4f;
      _6131 = ((_6121 + 0.2f) + (saturate(float(_278) * 10.0f) * 0.8f)) * select(_6106, 0.51f, 0.34f);
      _6134 = (((((_6121 + 0.1f) + (saturate(sqrt(((_6110 * _6110) + (_6109 * _6109)) + (_6111 * _6111)) * 3.3333333f) * 0.9f)) * 0.2f) - _6131) * _4257) + _6131;
      _6140 = saturate(_6120 * 2.5000002f);  // [sem: expr_sat]
      _6150 = (saturate(_6134 * 33.333336f) * (lerp(_6107, 0.7f, _4257))) * (1.0f - (((_6140 * _6140) * (1.0f - _4257)) * (3.0f - (_6140 * 2.0f))));
      if (!(_6150 <= 0.0f)) {
        _6156 = _4257 * (_4246 + -0.04f);
        _6157 = _4257 * (_4247 + -0.04f);
        _6158 = _4257 * (_4248 + -0.04f);
        _6165 = _2915 * _2915;
        _6167 = (_6165 * _6165) * _2915;
        _6171 = (_6156 + 0.04f) + ((0.96f - _6156) * _6167);
        _6172 = (_6157 + 0.04f) + ((0.96f - _6157) * _6167);
        _6173 = (_6158 + 0.04f) + ((0.96f - _6158) * _6167);
        _6177 = 1.0f / max(_6171, 0.0001f);
        _6178 = 1.0f / max(_6172, 0.0001f);
        _6179 = 1.0f / max(_6173, 0.0001f);
        _6180 = _6167 * 1.0054687f;
        _6182 = 1.0054687f - _6180;
        _6183 = _6182 * _6182;
        _6188 = 0.17f - (_4257 * 0.17f);
        _6189 = _6188 + (_4257 * _4246);
        _6190 = _6188 + (_4257 * _4247);
        _6191 = _6188 + (_4257 * _4248);
        _6192 = sqrt(_6189);
        _6193 = sqrt(_6190);
        _6194 = sqrt(_6191);
        _6195 = dot(float3(1.0f, _2915, _4257), float3(-0.049421135f, -0.08028436f, 0.059874818f));
        _6196 = dot(float3(1.0f, _2915, _4257), float3(0.37219238f, 0.90744525f, -0.42277426f));
        _6197 = dot(float3(1.0f, _2915, _4257), float3(-0.8155702f, -2.8174212f, 0.77878714f));
        _6198 = dot(float3(1.0f, _2915, _4257), float3(0.52318805f, 1.8353912f, -0.37058762f));
        _6230 = (dot(float3(1.0f, _2915, _4257), float3(-0.8598121f, -0.109500974f, 0.53342104f)) * _6183) - (_6196 * 0.5f);
        _6231 = (dot(float3(1.0f, _2915, _4257), float3(2.6028554f, -0.008527041f, -1.7986425f)) * _6183) - (_6197 * 0.5f);
        _6232 = (dot(float3(1.0f, _2915, _4257), float3(-1.8303108f, 0.14076743f, 2.2341313f)) * _6183) - (_6198 * 0.5f);
        _6233 = (_6180 + -0.0054686805f) + ((dot(float3(1.0f, _2915, _4257), float3(0.121565476f, 0.06476616f, -0.051664725f)) * _6183) - (_6195 * 0.5f));
        _6252 = dot(float3(1.0f, _2915, _4257), float3(-0.36691245f, 0.064254396f, 0.432221f));
        _6253 = dot(float3(1.0f, _2915, _4257), float3(2.4464242f, -0.20368493f, -3.0949135f));
        _6254 = dot(float3(1.0f, _2915, _4257), float3(-4.546882f, 0.117584586f, 7.106242f));
        _6255 = dot(float3(1.0f, _2915, _4257), float3(2.9558823f, -0.09304164f, -5.0188913f));
        _6276 = 1.0f / ((_4257 * 0.026411017f) + 0.001f);
        _6277 = _6276 * -0.5f;
        _6282 = (_6276 * 0.01772913f) + 0.5f;
        _6291 = dot(float3(_4257, _2915, (_4257 * _2915)), float3(0.79597586f, 0.02075115f, -0.27121377f)) + 0.021375261f;
        _6293 = -0.13003345f - (_4257 * 0.6489883f);
        _6298 = sqrt(((_1777 * _1777) * 0.46277f) + 0.53723f) * _6134;
        _6305 = cos(dot(float3(_6298, _6189, saturate((_6277 * _6189) + _6282)), float3(30.282892f, _6293, 2.3884685f)) + _6291);
        _6306 = cos(dot(float3(_6298, _6190, saturate((_6277 * _6190) + _6282)), float3(34.52816f, _6293, 2.3884685f)) + _6291);
        _6307 = cos(dot(float3(_6298, _6191, saturate((_6277 * _6191) + _6282)), float3(41.511383f, _6293, 2.3884685f)) + _6291);
        _6320 = max((((((((_6232 * _6192) + _6231) * _6192) + _6230) * _6192) + _6233) + ((((((((_6255 * _6192) + _6254) * _6192) + _6253) * _6192) + _6252) + (_6305 * ((((((_6198 * _6192) + _6197) * _6192) + _6196) * _6192) + _6195))) * _6305)), 0.0f);
        _6321 = max((((((((_6232 * _6193) + _6231) * _6193) + _6230) * _6193) + _6233) + ((((((((_6255 * _6193) + _6254) * _6193) + _6253) * _6193) + _6252) + (_6306 * ((((((_6198 * _6193) + _6197) * _6193) + _6196) * _6193) + _6195))) * _6306)), 0.0f);
        _6322 = max((((((((_6232 * _6194) + _6231) * _6194) + _6230) * _6194) + _6233) + ((((((((_6255 * _6194) + _6254) * _6194) + _6253) * _6194) + _6252) + (_6307 * ((((((_6198 * _6194) + _6197) * _6194) + _6196) * _6194) + _6195))) * _6307)), 0.0f);
        _6326 = dot(float3(_6171, _6172, _6173), float3(0.2126f, 0.7152f, 0.0722f)) / max(dot(float3(_6320, _6321, _6322), float3(0.2126f, 0.7152f, 0.0722f)), 0.0001f);
        _6330 = ((min(_6326, 1.0f) - _6326) * _4257) + _6326;
        _6346 = max((((((_6320 * _6177) * _6330) + -1.0f) * _6150) + 1.0f), 0.0f);
        _6347 = max((((((_6321 * _6178) * _6330) + -1.0f) * _6150) + 1.0f), 0.0f);
        _6348 = max((((((_6322 * _6179) * _6330) + -1.0f) * _6150) + 1.0f), 0.0f);
        _6349 = _6346 * _6171;
        _6351 = _6348 * _6173;
        _6356 = max((min(_6346, _6348) - _6347), 0.0f) + _6347;
        _6358 = dot(float3(_6349, (_6356 * _6172), _6351), float3(0.2126f, 0.7152f, 0.0722f));
        _6361 = select((_6358 > 0.0001f), (dot(float3(_6349, (_6347 * _6172), _6351), float3(0.2126f, 0.7152f, 0.0722f)) / _6358), 1.0f);
        _6369 = min((_6361 * _6346), _6177);
        _6370 = min((_6361 * _6356), _6178);
        _6371 = min((_6361 * _6348), _6179);
      } else {
        _6369 = 1.0f;
        _6370 = 1.0f;
        _6371 = 1.0f;
      }
    } else {
      _6369 = 1.0f;
      _6370 = 1.0f;
      _6371 = 1.0f;
    }
    _6372 = select(_4374, 1.0f, (select((_5852 == 0.0f), 1.0f, _5850) * select(and(_186, _5833), (1.0f - _1763), 1.0f)));
    _6379 = min(60000.0f, (((_6057 - min(0.0f, (-0.0f - (_5804 * _6089)))) * _6372) * _6369));
    _6380 = min(60000.0f, (((_6058 - min(0.0f, (-0.0f - (_5805 * _6089)))) * _6372) * _6370));
    _6381 = min(60000.0f, (((_6059 - min(0.0f, (-0.0f - (_5806 * _6089)))) * _6372) * _6371));
    _6383 = _renderParams.x;
    _6384 = 1.0f - _6383;
    _6391 = half((_6383 * _4246) + _6384);
    _6392 = half((_6383 * _4247) + _6384);
    _6393 = half((_6383 * _4248) + _6384);
    _6394 = _4301 & -5;
    if (!or(((uint)((int)(_4301) + (int)(-53)) < (uint)2), (_6394 == 33))) {
      if (_6394 == 51) {
        _6410 = _3878;
        _6411 = saturate(((float(_6391) + float(_6392)) + float(_6393)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6410 = _3878;
        _6411 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6410 = 0.0h;
      _6411 = 1.0f;  // [sem: expr_sat]
    }
    _6412 = float(_6410);
    _6413 = float(_6391);
    _6414 = float(_6392);
    _6415 = float(_6393);
    _6421 = (0.7f / min(max(max(max(_6413, _6414), _6415), 0.01f), 0.7f)) * _6411;
    _6428 = ((_6421 * _6413) + -0.04f) * _6412;
    _6429 = ((_6421 * _6414) + -0.04f) * _6412;
    _6430 = ((_6421 * _6415) + -0.04f) * _6412;
    _6431 = _6428 + 0.04f;
    _6432 = _6429 + 0.04f;
    _6433 = _6430 + 0.04f;
    if (or(_4403, or(_4470, or(_4469, or((_4301 == 33), (_4301 == 53)))))) {
      _6445 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1777), (1.0f - _1721)), 0.0f);
      _6449 = _6445.x;
      _6450 = _6445.y;
    } else {
      _6449 = _3587;
      _6450 = _3588;
    }
    _6454 = (_6449 * _6431) + _6450;
    _6455 = (_6449 * _6432) + _6450;
    _6456 = (_6449 * _6433) + _6450;
    _6458 = (1.0f - _6449) - _6450;
    _6465 = ((0.96f - _6428) * 0.04761905f) + _6431;
    _6466 = ((0.96f - _6429) * 0.04761905f) + _6432;
    _6467 = ((0.96f - _6430) * 0.04761905f) + _6433;
    _6484 = saturate(1.0f - _3873);  // [sem: expr_sat]
    _6485 = (((_6454 * _6465) / (1.0f - (_6458 * _6465))) * _6458) * _6484;
    _6486 = (((_6455 * _6466) / (1.0f - (_6458 * _6466))) * _6458) * _6484;
    _6487 = (((_6456 * _6467) / (1.0f - (_6458 * _6467))) * _6458) * _6484;
    _6498 = float(1.0h - _6410);
    _6508 = half(((_6498 * _6413) * saturate((1.0f - _6454) - _6485)) + _6485);
    _6509 = half(((_6498 * _6414) * saturate((1.0f - _6455) - _6486)) + _6486);
    _6510 = half(((_6498 * _6415) * saturate((1.0f - _6456) - _6487)) + _6487);
    _6511 = (_4301 == 65);
    if (_6511) {
      _6519 = _exposure2.x;
      _6520 = max(1e-06f, _6519);
      _6528 = (exp2(log2(saturate(dot(float3(_4284, _4285, _4286), float3(_1769, _1770, _1771)))) * 16.0f) * 50.265484f) / (((_6520 * _6520) * 1e+06f) + 1.0f);
      _6545 = (((((float(_6508) * _6054) * _6528) - _6054) * _1727) + _6054);
      _6546 = (((((float(_6509) * _6055) * _6528) - _6055) * _1727) + _6055);
      _6547 = (((((float(_6510) * _6056) * _6528) - _6056) * _1727) + _6056);
    } else {
      _6545 = _6054;
      _6546 = _6055;
      _6547 = _6056;
    }
    _6549 = _renderParams2.x;
    if (and(_4374, (_6549 == 0.0f))) {
      _6563 = true;
      _6564 = (half)(exp2((half)((half)(log2(_6508)) * 0.5h)));
      _6565 = (half)(exp2((half)((half)(log2(_6509)) * 0.5h)));
      _6566 = (half)(exp2((half)((half)(log2(_6510)) * 0.5h)));
    } else {
      _6563 = false;
      _6564 = _6508;
      _6565 = _6509;
      _6566 = _6510;
    }
    _6567 = float(_6564);
    _6568 = float(_6565);
    _6569 = float(_6566);
    _6573 = (min(65535.0f, _5801) + _3882) + (_6567 * _6545);
    _6574 = (min(65535.0f, _5802) + _3883) + (_6568 * _6546);
    _6575 = (min(65535.0f, _5803) + _3884) + (_6569 * _6547);
    _6604 = exp2((saturate(_1104) * 20.0f) + -8.0f) + -0.00390625f;
    _6605 = _6604 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6606 = _6604 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6607 = _6604 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6620 = ((_6605 * 0.61312f) + (_6606 * 0.33951f)) + (_6607 * 0.04737f);
    _6621 = ((_6605 * 0.0702f) + (_6606 * 0.91636f)) + (_6607 * 0.01345f);
    _6622 = ((_6605 * 0.02062f) + (_6606 * 0.10958f)) + (_6607 * 0.8698f);
    if (_1033) {
      _6628 = (_6620 + _6573);
      _6629 = (_6621 + _6574);
      _6630 = (_6622 + _6575);
    } else {
      _6628 = _6573;
      _6629 = _6574;
      _6630 = _6575;
    }
    _6640 = (_6628 * select(_6563, _6567, 1.0f)) + (_6412 * _6379);
    _6641 = (_6629 * select(_6563, _6568, 1.0f)) + (_6412 * _6380);
    _6642 = (_6630 * select(_6563, _6569, 1.0f)) + (_6412 * _6381);
    if (!or(or(or(_130, _132), _134), _136)) {
      _6644 = QuadReadLaneAt(_6640, 0);
      _6645 = QuadReadLaneAt(_6641, 0);
      _6646 = QuadReadLaneAt(_6642, 0);
      _6647 = QuadReadLaneAt(_6640, 1);
      _6648 = QuadReadLaneAt(_6641, 1);
      _6649 = QuadReadLaneAt(_6642, 1);
      _6653 = QuadReadLaneAt(_6640, 2);
      _6654 = QuadReadLaneAt(_6641, 2);
      _6655 = QuadReadLaneAt(_6642, 2);
      _6659 = QuadReadLaneAt(_6640, 3);
      _6660 = QuadReadLaneAt(_6641, 3);
      _6661 = QuadReadLaneAt(_6642, 3);
      _6669 = ((((_6647 + _6644) + _6653) + _6659) * 0.25f);
      _6670 = ((((_6648 + _6645) + _6654) + _6660) * 0.25f);
      _6671 = ((((_6649 + _6646) + _6655) + _6661) * 0.25f);
    } else {
      _6669 = _6640;
      _6670 = _6641;
      _6671 = _6642;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _6676 = dot(float3(_6669, _6670, _6671), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _6669), min(60000.0f, _6670), min(60000.0f, _6671), min(60000.0f, select((_2363 != 0), (-0.0f - _6676), _6676)));
    }
    if (_5833) {
      _6697 = and((_6410 == 0.0h), and(and((_6564 < 0.010002136h), (_6565 < 0.010002136h)), (_6566 < 0.010002136h)));
    } else {
      _6697 = false;
    }
    _6698 = (_4301 == 96);
    if (or(or(_5833, or(_4408, or(_6698, _4374))), and((_122 <= 10.0f), _4403))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6379)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6380)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6381)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3340)))))));
      _6724 = _enableSpecularBlur;
      bool __defer_6705_6730 = false;
      if (or(_4374, (_6724 != 0))) {
        if (!_6511) {
          __defer_6705_6730 = true;
        } else {
          _6739 = _6628;
          _6740 = _6629;
          _6741 = _6630;
        }
      } else {
        if (or(_6698, _4408)) {
          __defer_6705_6730 = true;
        } else {
          _6739 = _6628;
          _6740 = _6629;
          _6741 = _6630;
        }
      }
      if (__defer_6705_6730) {
        _6739 = (_6628 + _6379);
        _6740 = (_6629 + _6380);
        _6741 = (_6630 + _6381);
      }
    } else {
      _6739 = (_6628 + _6379);
      _6740 = (_6629 + _6380);
      _6741 = (_6630 + _6381);
    }
    if (and(_1033, ((uint)((int)(_4301) + (int)(-51)) > (uint)16))) {
      _6746 = dot(float3(_6620, _6621, _6622), float3(0.212671f, 0.71516f, 0.072169f));
      _6750 = max((max(_6746, 1.0f) / max(_6746, 0.1f)), 0.0f);
      _6761 = ((_6739 - _6620) + (_6750 * _6620));
      _6762 = ((_6740 - _6621) + (_6750 * _6621));
      _6763 = ((_6741 - _6622) + (_6750 * _6622));
    } else {
      _6761 = _6739;
      _6762 = _6740;
      _6763 = _6741;
    }
    _6764 = min(60000.0f, _6761);
    _6765 = min(60000.0f, _6762);
    _6766 = min(60000.0f, _6763);
    if (!_127) {
      [branch]
      if (_6697) {
        _6771 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _6772 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _6773 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _6778 = (_6771 + _6764);
        _6779 = (_6772 + _6765);
        _6780 = (_6773 + _6766);
      } else {
        _6778 = _6764;
        _6779 = _6765;
        _6780 = _6766;
      }
      _6782 = _renderParams.y;
      if (!(_6782 == 0.0f)) {
        _6786 = _exposure3.w;
        _6789 = dot(float3(_6778, _6779, _6780), float3(0.212671f, 0.71516f, 0.072169f));
        _6790 = min((max(0.01f, _6786) * 4096.0f), _6789);
        _6794 = max(1e-09f, _6789);
        _6799 = ((_6790 * _6778) / _6794);
        _6800 = ((_6790 * _6779) / _6794);
        _6801 = ((_6790 * _6780) / _6794);
      } else {
        _6799 = _6778;
        _6800 = _6779;
        _6801 = _6780;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_118 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1700), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6799 *= _rndx_ao;
        _6800 *= _rndx_ao;
        _6801 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_6799, _6800, _6801, 1.0f);
    }
  }
}
