// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t130, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t131, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t132, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t183, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t201, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t220, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t139, space36);

Texture2D<float4> __3__36__0__0__g_bentCone : register(t148, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t48, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t149, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t162, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t186, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t134, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t189, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t185, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t58, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t69, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t70, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t72, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t51, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t49, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t75, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t76, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t52, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t60, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t16, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t26, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t54, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u41, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u9, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u10, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u11, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u12, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u13, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u18, space38);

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
  float2 _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b35, space35) {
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
  float3 _weatherPadding : packoffset(c007.y);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b31, space35) {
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
};

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b32, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b34, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b27, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
};

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b42, space35) {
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
  int _90;
  int _94;
  uint _100;
  uint _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _110;
  float _111;
  float _113;
  uint2 _116;
  int _118;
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
  bool _629;
  float _851;
  float _852;
  float _1071;
  float _1072;
  float _1073;
  float _1074;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  int _1117;
  half _1118;
  float _1119;
  float _1120;
  float _1121;
  float _1122;
  float _1151;
  half _1152;
  float _1154;
  float _1180;
  float _1181;
  float _1188;
  half _1189;
  float _1190;
  float _1191;
  float _1192;
  float _1198;
  half _1199;
  float _1200;
  float _1201;
  float _1202;
  half _1263;
  float _1280;
  float _1644;
  half _1645;
  float _1646;
  float _1647;
  float _1648;
  int _1649;
  float _1650;
  float _1651;
  float _1652;
  bool _1705;
  bool _1708;
  bool _1709;
  float _1727;
  float _1738;
  float _1739;
  half _1749;
  half _1750;
  half _1751;
  half _1752;
  half _1753;
  float _1754;
  float _1755;
  float _1767;
  bool _1790;
  float _1799;
  float _1840;
  float _1841;
  float _1929;
  float _2007;
  float _2178;
  float _2179;
  float _2180;
  float _2181;
  int _2182;
  float _2345;
  int _2346;
  float _2403;
  float _2415;
  float _2447;
  float _2534;
  float _2535;
  float _2536;
  float _2537;
  float _2539;
  float _2540;
  float _2541;
  float _2542;
  float _2546;
  float _2547;
  float _2548;
  float _2549;
  float _2550;
  float _2575;
  float _2600;
  bool _2612;
  half _2655;
  int _2656;
  float _2657;
  float _2658;
  float _2659;
  float _2685;
  float _2852;
  float _2871;
  float _2875;
  half _2902;
  half _2905;
  half _2906;
  float _3011;
  float _3012;
  float _3031;
  float _3049;
  float _3151;
  int _3152;
  int _3153;
  float _3154;
  float _3155;
  float _3156;
  float _3157;
  float _3312;
  float _3313;
  float _3314;
  float _3315;
  float _3380;
  float _3393;
  float _3394;
  float _3395;
  float _3449;
  float _3450;
  float _3514;
  float _3515;
  float _3516;
  float _3585;
  float _3586;
  float _3587;
  float _3602;
  float _3603;
  float _3604;
  float _3605;
  float _3606;
  bool _3668;
  bool _3669;
  float _3707;
  float _3708;
  float _3709;
  float _3710;
  float _3776;
  float _3779;
  float _3780;
  float _3781;
  float _3782;
  float _3817;
  float _3818;
  float _3819;
  float _3834;
  float _3835;
  float _3836;
  float _3837;
  float _3866;
  float _3867;
  float _3868;
  float _3869;
  float _3870;
  half _3877;
  half _3878;
  half _3879;
  half _3880;
  half _3881;
  float _3882;
  float _3888;
  half _3889;
  half _3890;
  half _3891;
  half _3892;
  half _3893;
  float _3894;
  float _3895;
  float _3896;
  float _3897;
  float _3898;
  float _3899;
  half _3940;
  half _3941;
  half _3942;
  float _3957;
  float _3958;
  float _3959;
  float _3979;
  float _4044;
  float _4142;
  float _4143;
  float _4144;
  bool _4204;
  bool _4224;
  bool _4226;
  bool _4227;
  float _4244;
  int _4245;
  float _4246;
  float _4247;
  float _4248;
  float _4249;
  float _4293;
  float _4330;
  float _4337;
  float _4338;
  float _4339;
  bool _4363;
  bool _4366;
  bool _4367;
  float _4384;
  float _4385;
  float _4386;
  float _4427;
  float _4694;
  float _4695;
  float _4696;
  float _4697;
  float _4698;
  float _4699;
  float _4700;
  float _4701;
  float _4702;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4878;
  float _4879;
  float _4880;
  float _4881;
  float _4882;
  float _4972;
  float _4973;
  float _4974;
  float _5013;
  float _5014;
  float _5015;
  float _5018;
  float _5019;
  float _5020;
  float _5048;
  float _5049;
  float _5050;
  float _5051;
  float _5052;
  float _5053;
  float _5119;
  float _5120;
  float _5121;
  float _5122;
  float _5123;
  float _5124;
  float _5125;
  float _5126;
  float _5158;
  float _5159;
  float _5160;
  float _5161;
  float _5162;
  float _5163;
  float _5164;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5180;
  float _5181;
  float _5182;
  float _5485;
  float _5501;
  float _5502;
  float _5503;
  float _5504;
  float _5505;
  float _5506;
  float _5507;
  float _5508;
  float _5509;
  float _5520;
  float _5521;
  float _5522;
  float _5534;
  float _5535;
  float _5536;
  float _5537;
  float _5538;
  float _5539;
  float _5540;
  float _5541;
  float _5542;
  float _5543;
  float _5544;
  float _5545;
  float _5547;
  float _5548;
  float _5549;
  float _5550;
  float _5551;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5557;
  float _5558;
  float _5572;
  float _5573;
  float _5688;
  float _5689;
  float _5690;
  float _5691;
  float _5692;
  float _5693;
  float _5694;
  float _5695;
  float _5696;
  float _5740;
  half _5789;
  half _5790;
  half _5791;
  float _5806;
  float _5841;
  float _5842;
  float _5935;
  float _5936;
  float _5937;
  float _5996;
  float _5997;
  float _5998;
  float _6031;
  float _6032;
  float _6033;
  bool _6059;
  float _6092;
  float _6093;
  float _6094;
  float _6114;
  float _6115;
  float _6116;
  float _6131;
  float _6132;
  float _6133;
  float _6152;
  float _6153;
  float _6154;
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
  int _497;
  int _498;
  int4 _531;
  int _536;
  int _540;
  int _544;
  int _548;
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
  float _631;
  float _636;
  float _638;
  bool _657;
  int4 _686;
  float _705;
  float _706;
  float _707;
  float _709;
  float _713;
  float _714;
  float _715;
  float _731;
  float _732;
  float _733;
  float _735;
  float _754;
  float _755;
  float _756;
  float _758;
  float _777;
  float _778;
  float _779;
  float _781;
  bool _786;
  float _787;
  float _800;
  float _801;
  float _802;
  float _803;
  float _808;
  float _811;
  float _814;
  float _817;
  float _820;
  float _853;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  bool _869;
  float _878;
  float _879;
  float _880;
  float _881;
  float _882;
  float _883;
  float _888;
  float _889;
  float _890;
  float _891;
  float _895;
  float _904;
  float _905;
  float _906;
  float _907;
  half4 _909;
  uint _919;
  half4 _920;
  uint _933;
  half4 _934;
  half4 _947;
  float4 _961;
  float4 _968;
  float4 _978;
  float4 _988;
  bool _1005;
  float _1007;
  float _1009;
  float _1045;
  float _1046;
  float _1047;
  float _1048;
  float _1050;
  float _1051;
  float _1052;
  float _1053;
  bool _1054;
  bool _1056;
  bool _1060;
  float4 _1065;
  uint _1093;
  int _1095;
  float4 _1102;
  bool _1126;
  float _1133;
  float _1164;
  float _1165;
  float _1167;
  float _1168;
  float _1169;
  float _1183;
  float4 _1204;
  float4 _1211;
  float4 _1221;
  float4 _1231;
  float _1244;
  float _1245;
  float _1246;
  float _1248;
  float _1249;
  float _1250;
  float _1251;
  float _1264;
  float _1281;
  float _1282;
  float _1283;
  float _1284;
  float _1285;
  float _1286;
  float _1287;
  float _1288;
  float _1294;
  float _1298;
  float _1299;
  float _1300;
  float _1304;
  float _1305;
  float _1306;
  float _1313;
  float _1323;
  float _1324;
  float _1325;
  float _1326;
  float _1327;
  float _1328;
  float _1337;
  float _1342;
  float _1348;
  float _1349;
  float _1353;
  float _1354;
  float _1359;
  float _1360;
  float _1361;
  float _1362;
  float _1374;
  float _1378;
  float _1388;
  float _1389;
  float _1393;
  float _1395;
  float _1396;
  float _1409;
  float _1419;
  float _1420;
  float _1421;
  float _1430;
  float2 _1439;
  float2 _1442;
  float2 _1445;
  float _1452;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  float _1457;
  float _1458;
  float _1459;
  float _1460;
  float _1461;
  float _1462;
  float _1463;
  float _1464;
  float _1465;
  float _1466;
  float _1467;
  float _1468;
  float _1469;
  float _1479;
  float _1480;
  float _1481;
  float _1482;
  float _1483;
  float _1484;
  float _1492;
  float _1493;
  float _1494;
  float _1495;
  float _1497;
  float _1498;
  float _1499;
  float _1500;
  float _1501;
  float _1502;
  float _1505;
  float _1506;
  float _1507;
  float _1517;
  float _1540;
  float _1544;
  float _1548;
  float _1566;
  float _1573;
  float _1574;
  float _1575;
  float _1584;
  float _1591;
  float _1598;
  float _1626;
  float _1627;
  float _1628;
  float _1629;
  float _1630;
  float _1659;
  float _1660;
  float _1661;
  half2 _1663;
  half2 _1670;
  half2 _1679;
  half2 _1688;
  float _1695;
  bool _1702;
  bool _1714;
  bool _1715;
  float _1718;
  bool _1720;
  bool _1722;
  uint _1729;
  half _1740;
  bool _1744;
  int _1756;
  bool _1757;
  bool _1758;
  bool _1759;
  float _1760;
  float _1761;
  float _1762;
  float _1763;
  float _1768;
  int _1769;
  bool _1770;
  float _1827;
  float2 _1834;
  float _1843;
  float _1846;
  float _1847;
  float _1855;
  float _1861;
  float _1862;
  int _1865;
  int _1866;
  float _1867;
  float _1868;
  float _1873;
  float _1874;
  int4 _1876;
  int _1899;
  float _1937;
  float _1938;
  float _1939;
  float _1940;
  float _1944;
  float _1961;
  float _1962;
  float _1965;
  bool _1980;
  float _1982;
  float _1984;
  bool _1988;
  float _2013;
  float _2018;
  float _2019;
  float _2020;
  float _2021;
  float _2022;
  float _2023;
  float _2024;
  float _2025;
  float _2027;
  float _2040;
  float _2041;
  float _2042;
  float _2043;
  int _2045;
  int _2046;
  int _2047;
  int _2048;
  bool _2070;
  int _2072;
  bool _2074;
  int _2076;
  bool _2078;
  int _2080;
  bool _2082;
  bool _2095;
  bool _2097;
  bool _2106;
  bool _2128;
  int4 _2184;
  float _2203;
  float _2204;
  float _2205;
  float _2207;
  float _2212;
  float _2227;
  float _2228;
  float _2229;
  float _2231;
  float _2236;
  float _2251;
  float _2252;
  float _2253;
  float _2255;
  float _2260;
  float _2275;
  float _2276;
  float _2277;
  float _2279;
  float _2284;
  float _2287;
  float _2304;
  float _2305;
  float _2306;
  float _2307;
  float _2312;
  float _2314;
  float _2316;
  float _2318;
  float _2320;
  float _2321;
  float _2322;
  float _2323;
  int _2326;
  int _2327;
  int _2335;
  int _2337;
  float _2356;
  uint _2357;
  half4 _2359;
  uint _2364;
  half4 _2365;
  half4 _2370;
  half4 _2375;
  float _2380;
  float _2389;
  float _2394;
  float _2407;
  float _2410;
  bool _2411;
  bool _2416;
  float _2417;
  float _2419;
  float4 _2422;
  float _2427;
  float _2429;
  float _2431;
  float _2432;
  float _2433;
  float _2434;
  float _2489;
  float _2506;
  float _2507;
  float _2508;
  float _2513;
  float _2529;
  float _2557;
  float _2558;
  float _2559;
  float _2566;
  float _2567;
  float _2568;
  float _2576;
  float _2582;
  float _2592;
  float _2593;
  float _2594;
  float _2595;
  bool _2601;
  bool _2604;
  bool _2614;
  half _2617;
  uint _2640;
  int _2642;
  float4 _2649;
  float _2661;
  float _2665;
  float _2666;
  float _2667;
  float _2673;
  float _2676;
  float _2686;
  float _2689;
  float _2690;
  float _2691;
  float _2692;
  float _2697;
  float _2702;
  float _2704;
  float _2706;
  float _2730;
  float _2734;
  float _2738;
  float _2742;
  float _2772;
  float _2788;
  float _2791;
  float _2792;
  float _2793;
  float _2794;
  int _2803;
  bool _2806;
  float _2808;
  float _2812;
  float _2817;
  float _2843;
  float _2854;
  float _2860;
  float _2881;
  float _2885;
  half _2891;
  half _2897;
  float _2907;
  float _2908;
  float _2909;
  float _2922;
  float _2923;
  float _2924;
  float _2925;
  float _2965;
  float _2970;
  float _2971;
  float _2972;
  float _2973;
  float _2974;
  float _2982;
  float _2984;
  float _2999;
  bool _3001;
  float _3013;
  float _3014;
  bool _3016;
  float _3050;
  bool _3052;
  float _3063;
  float _3064;
  int _3067;
  int _3068;
  float _3069;
  float _3070;
  int4 _3080;
  int _3087;
  float _3116;
  float _3117;
  float _3118;
  float _3119;
  float _3134;
  float _3135;
  float _3136;
  float _3137;
  bool _3158;
  uint _3159;
  half4 _3161;
  float _3174;
  uint _3180;
  half4 _3181;
  float _3194;
  half4 _3204;
  float _3217;
  half4 _3227;
  float _3240;
  float _3262;
  float _3264;
  float _3266;
  float _3268;
  float _3269;
  float _3277;
  float _3284;
  float _3291;
  float _3316;
  float _3317;
  float _3318;
  float _3331;
  float _3341;
  float _3342;
  float _3343;
  float _3355;
  float _3360;
  bool _3361;
  int _3363;
  bool _3383;
  float _3384;
  float _3385;
  float _3386;
  float _3387;
  float _3397;
  float _3398;
  float _3399;
  bool _3401;
  float _3402;
  float _3403;
  float _3404;
  float2 _3419;
  float2 _3425;
  float _3432;
  float _3433;
  float _3435;
  float _3443;
  float _3445;
  float _3452;
  float _3455;
  float _3456;
  float _3458;
  float _3466;
  float _3467;
  float _3468;
  float4 _3473;
  float _3477;
  float _3478;
  float _3479;
  float _3481;
  float _3485;
  float _3486;
  float _3487;
  float _3489;
  float2 _3502;
  float _3509;
  float _3522;
  float2 _3527;
  float2 _3532;
  float _3536;
  float _3538;
  float _3555;
  float _3559;
  float _3560;
  float _3561;
  float _3568;
  float2 _3592;
  float _3609;
  float _3616;
  float _3617;
  float _3618;
  float _3639;
  float4 _3649;
  bool _3679;
  float4 _3701;
  float _3717;
  float _3720;
  float _3733;
  float _3734;
  float _3735;
  float _3740;
  float _3745;
  float _3756;
  float _3774;
  float _3786;
  bool _3787;
  float _3790;
  float _3838;
  float _3839;
  float _3840;
  float _3845;
  float _3848;
  float _3855;
  float _3856;
  half4 _3901;
  float _3906;
  float _3907;
  float _3908;
  uint _3912;
  float _3928;
  float _3929;
  float _3930;
  float _3932;
  bool _3945;
  float _3986;
  float _3987;
  float _3988;
  float _3989;
  float _3995;
  float _4000;
  float _4006;
  float _4014;
  float _4021;
  float2 _4049;
  float _4071;
  float _4089;
  float _4090;
  float _4091;
  float _4107;
  float _4115;
  float _4127;
  float _4130;
  float _4136;
  float _4164;
  float _4166;
  float _4173;
  float _4174;
  float _4175;
  float _4176;
  float _4196;
  float _4197;
  float _4198;
  float _4206;
  float _4207;
  bool _4210;
  bool _4213;
  bool _4221;
  float _4228;
  float _4229;
  float _4230;
  uint16_t _4232;
  float _4254;
  float _4255;
  float _4256;
  float _4257;
  float _4268;
  float _4273;
  float _4274;
  float _4275;
  float _4277;
  float _4278;
  float _4279;
  float _4280;
  bool _4283;
  float _4285;
  bool _4286;
  float _4299;
  float _4309;
  float _4310;
  float _4311;
  float _4312;
  int _4313;
  bool _4314;
  bool _4317;
  float _4331;
  float _4340;
  float _4341;
  bool _4343;
  float _4345;
  float _4346;
  float _4347;
  bool _4349;
  float _4372;
  float _4387;
  float _4388;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  float _4395;
  float _4396;
  float _4397;
  float _4398;
  float _4399;
  float _4400;
  float _4402;
  float _4404;
  float _4405;
  float _4407;
  bool _4408;
  bool _4409;
  bool _4410;
  float _4441;
  float _4445;
  float4 _4450;
  float _4454;
  float _4455;
  float _4456;
  float _4457;
  float _4468;
  float _4469;
  float _4475;
  float _4479;
  float _4480;
  float _4481;
  float _4485;
  float _4486;
  float _4487;
  float _4494;
  float _4498;
  float _4505;
  float _4506;
  float _4507;
  float _4508;
  float _4509;
  float _4510;
  float _4512;
  float _4526;
  float _4527;
  float _4534;
  float _4543;
  float _4548;
  float _4554;
  float _4555;
  float _4559;
  float _4560;
  float _4565;
  float _4566;
  float _4567;
  float _4568;
  float _4580;
  float _4584;
  float _4594;
  float _4595;
  float _4599;
  float _4601;
  float _4602;
  float _4615;
  float _4622;
  float _4623;
  float _4633;
  float _4644;
  float _4649;
  float _4668;
  float _4670;
  float _4672;
  float _4674;
  float _4681;
  float _4682;
  float _4683;
  float _4690;
  float _4691;
  float _4692;
  bool _4704;
  bool _4705;
  bool _4706;
  float _4721;
  float _4727;
  float _4728;
  float _4729;
  float _4730;
  float _4731;
  float _4732;
  float _4733;
  float _4740;
  float _4753;
  float _4756;
  float _4757;
  float _4759;
  float _4762;
  float _4763;
  float _4764;
  float _4768;
  float _4769;
  float _4770;
  float _4771;
  float _4772;
  float _4773;
  float _4785;
  float _4789;
  float _4793;
  float _4794;
  float _4795;
  float _4796;
  float _4808;
  float _4812;
  float _4828;
  float _4833;
  float _4834;
  float _4844;
  float _4869;
  float _4885;
  float _4886;
  float _4887;
  float _4888;
  float _4891;
  float _4892;
  float _4893;
  float _4898;
  float _4899;
  float _4926;
  float _4929;
  float _4930;
  float _4932;
  float _4935;
  float _4936;
  float _4940;
  float _4941;
  float _4942;
  float _4944;
  float _4945;
  float _4957;
  float _4961;
  float _4982;
  float _4994;
  float _4998;
  float _5005;
  float _5025;
  float _5034;
  float _5056;
  float _5060;
  float _5061;
  float _5062;
  float _5063;
  float _5064;
  float _5065;
  float _5067;
  float _5068;
  float _5069;
  float _5070;
  float _5071;
  float _5072;
  float _5073;
  float _5075;
  float _5077;
  float _5079;
  float _5090;
  float _5093;
  float _5148;
  float _5149;
  float _5150;
  float _5172;
  float _5184;
  float _5188;
  float _5189;
  float _5191;
  float _5196;
  float _5204;
  float _5210;
  float _5212;
  float _5217;
  float _5232;
  float _5242;
  float _5245;
  float _5252;
  float _5253;
  float _5254;
  float _5260;
  float2 _5269;
  float2 _5272;
  float2 _5275;
  float _5284;
  float _5285;
  float _5286;
  float _5287;
  float _5288;
  float _5289;
  float _5290;
  float _5291;
  float _5292;
  float _5293;
  float _5294;
  float _5295;
  float _5296;
  float _5297;
  float _5298;
  float _5299;
  float _5300;
  float _5301;
  float _5311;
  float _5312;
  float _5313;
  float _5314;
  float _5315;
  float _5316;
  float _5324;
  float _5325;
  float _5326;
  float _5327;
  float _5329;
  float _5330;
  float _5331;
  float _5332;
  float _5333;
  float _5334;
  float _5338;
  float _5339;
  float _5349;
  float _5372;
  float _5376;
  float _5380;
  float _5398;
  float _5405;
  float _5406;
  float _5407;
  float _5411;
  float _5418;
  float _5425;
  float _5433;
  float _5454;
  float _5486;
  float _5496;
  float _5523;
  float _5524;
  float _5525;
  float _5527;
  float _5529;
  float _5531;
  float _5566;
  float _5568;
  float _5575;
  float _5578;
  float _5579;
  float _5581;
  float4 _5589;
  float _5593;
  float _5594;
  float _5595;
  float _5597;
  float _5601;
  float _5602;
  float _5603;
  float _5605;
  float _5606;
  float _5607;
  float _5608;
  float _5620;
  float _5621;
  float _5624;
  float _5625;
  float _5639;
  float _5641;
  float _5643;
  float _5644;
  float _5646;
  float _5662;
  float _5669;
  float _5674;
  float _5703;
  float _5704;
  float _5705;
  uint _5708;
  bool _5723;
  float _5755;
  float _5759;
  float _5760;
  float _5761;
  float _5764;
  half _5771;
  half _5772;
  half _5773;
  half _5796;
  float _5797;
  float _5798;
  float _5799;
  float _5807;
  float _5813;
  float _5820;
  float _5821;
  float _5822;
  float _5823;
  float _5824;
  float _5825;
  float2 _5837;
  float _5846;
  float _5847;
  float _5848;
  float _5850;
  float _5857;
  float _5858;
  float _5859;
  float _5876;
  float _5877;
  float _5878;
  float _5879;
  float _5890;
  half _5900;
  half _5901;
  half _5902;
  float _5904;
  float _5905;
  float _5906;
  float _5910;
  float _5918;
  float _5941;
  float _5942;
  float _5943;
  float _5972;
  float _5973;
  float _5974;
  float _5975;
  float _5988;
  float _5989;
  float _5990;
  float _6002;
  float _6003;
  float _6004;
  float _6006;
  float _6007;
  float _6008;
  float _6009;
  float _6010;
  float _6011;
  float _6015;
  float _6016;
  float _6017;
  float _6021;
  float _6022;
  float _6023;
  float _6038;
  float _6099;
  float _6103;
  float _6117;
  float _6118;
  float _6119;
  float _6124;
  float _6125;
  float _6126;
  float _6142;
  float _6143;
  float _6147;
  int _57[4];
  _71 = (int)(SV_GroupID.x) & 15;
  _72 = (uint)((uint)(_71)) >> 2;
  _80 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _57[0] = _80.x;
  _57[1] = _80.y;
  _57[2] = _80.z;
  _57[3] = _80.w;
  _90 = _57[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _94 = select((((int)(SV_GroupID.x) & 16) == 0), _90, ((uint)((uint)(_90)) >> 16));
  _100 = (uint)((uint)((uint)((int)((int)(_71) - (int)((int)(_72) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_94)) << 5)) & 8160));
  _102 = (uint)((uint)((uint)((int)(_72) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_94)) >> 3) & 8160));
  _103 = (float)((uint)((uint)(_100)));
  _104 = (float)((uint)((uint)(_102)));
  _105 = _103 + 0.5f;
  _106 = _104 + 0.5f;
  _110 = _bufferSizeAndInvSize.z * _105;
  _111 = _106 * _bufferSizeAndInvSize.w;
  _113 = __3__36__0__0__g_depth.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_depth_load]
  _116 = __3__36__0__0__g_stencil.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _118 = _116.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _121 = max(1e-07f, _113.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _122 = _nearFarProj.x / _121;
  _127 = ((_113.x < 1e-07f) || (_113.x == 1.0f)) || (_118 == 10);
  _128 = (float)((bool)(_127));
  _129 = QuadReadLaneAt(_128, 0);
  _130 = !(_129 == 0.0f);
  _131 = QuadReadLaneAt(_128, 1);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_128, 2);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_128, 3);
  _136 = !(_135 == 0.0f);
  if (!(((_130 && _132) && _134) && _136)) {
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
    _208 = _116.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_208 == 24)) {
      _222 = ((half)(_178 * 2.0h)) + -1.0h;
      _223 = ((half)(_182 * 2.0h)) + -1.0h;
      _228 = float(_222 + _223) * 0.5f;
      _229 = float(_222 - _223) * 0.5f;
      _233 = (1.0f - abs(_228)) - abs(_229);
      _235 = rsqrt(dot(float3(_228, _229, _233), float3(_228, _229, _233)));  // [sem: invLength]
      _242 = float(_205);
      _243 = float(_206);
      _244 = float(_207);
      _246 = select((_207 >= 0.0h), 1.0f, -1.0f);
      _249 = -0.0f - (1.0f / (_246 + _244));
      _250 = _243 * _249;
      _251 = _250 * _242;
      _252 = _246 * _242;
      _259 = float(half(_235 * _228));
      _260 = float(half(_235 * _229));
      _261 = float(half(_235 * _233));
      _277 = (half)(half(((float)((uint)((uint)(_145.z & 255)))) * 0.003921569f));
      _278 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_145.z)) >> 8) & 255)))) * 0.003921569f));
      _279 = (half)(half(mad(_261, _242, mad(_260, _251, (_259 * (((_252 * _242) * _249) + 1.0f))))));
      _280 = (half)(half(mad(_261, _243, mad(_260, ((_250 * _243) + _246), ((_259 * _246) * _251)))));
      _281 = (half)(half(mad(_261, _244, mad(_260, (-0.0f - _243), (-0.0f - (_252 * _259))))));
    } else {
      _277 = _182;
      _278 = _178;
      _279 = _205;
      _280 = _206;
      _281 = _207;
    }
    _283 = rsqrt((half)(dot(half3(_279, _280, _281), half3(_279, _280, _281))));  // [sem: invLength]
    _284 = _283 * _279;
    _285 = _283 * _280;
    _286 = _283 * _281;
    _290 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    _291 = saturate((half)(_164 * _164));  // [sem: expr_sat]
    _292 = saturate((half)(_169 * _169));  // [sem: expr_sat]
    // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_291 * 0.3395996h)) + ((half)(_290 * 0.61328125h)))) + ((half)(_292 * 0.04736328h))));
    // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_291 * 0.9165039h)) + ((half)(_290 * 0.07019043h)))) + ((half)(_292 * 0.013450623h))));
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_291 * 0.109558105h)) + ((half)(_290 * 0.020614624h)))) + ((half)(_292 * 0.8696289h))));
    if ((uint)((int)(_118) + (int)(-65)) < (uint)2) {
      _510 = _173;
      _511 = _205;
      _512 = _206;
      _513 = _207;
      _521 = _510;
      _522 = _511;
      _523 = _512;
      _524 = _513;
      _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_100)))) + (uint)(-1))) >> 1);
      _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
      _527 = _110;
      _528 = _111;
    } else {
      _315 = (_118 == 29);
      _317 = select(((_118 == 24) || _315), 0.0f, _173);
      if (_315) {
        _335 = (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((int)(_102)))) + ((float)((int)(_100))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _343 = (uint)((uint)((((int)((uint)((uint)((uint)(_335)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_335)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_335)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
        _497 = (int)(min(max(((((saturate(1.0f - (_122 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_468)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_100)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.x * 0.5f) + -2.0f)));
        _498 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.y * 0.5f) + -2.0f)));
        _521 = _317;
        _522 = _284;
        _523 = _285;
        _524 = _286;
        _525 = _497;
        _526 = _498;
        _527 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((int)(_497))) + 0.5f));
        _528 = ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((int)(_498))) + 0.5f));
      } else {
        _510 = _317;
        _511 = _284;
        _512 = _285;
        _513 = _286;
        _521 = _510;
        _522 = _511;
        _523 = _512;
        _524 = _513;
        _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_100)))) + (uint)(-1))) >> 1);
        _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
        _527 = _110;
        _528 = _111;
      }
    }
    _531 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_527, _528));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _536 = (uint)((uint)(_531.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _540 = (uint)((uint)(_531.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _544 = (uint)((uint)(_531.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _548 = (uint)((uint)(_531.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _575 = (max(0.0f, (_122 + -1.0f)) * 0.05f) * _temporalReprojectionParams.y;
    _580 = max(0.0f, (abs(_122 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_531.w & 16777215)))) * 5.960465e-08f)))) - _575));
    _581 = max(0.0f, (abs(_122 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_531.z & 16777215)))) * 5.960465e-08f)))) - _575));
    _582 = max(0.0f, (abs(_122 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_531.x & 16777215)))) * 5.960465e-08f)))) - _575));
    _583 = max(0.0f, (abs(_122 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_531.y & 16777215)))) * 5.960465e-08f)))) - _575));
    _584 = _580 * _580;
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _536 & 127;
    _589 = _540 & 127;
    _590 = _544 & 127;
    _591 = _548 & 127;
    if ((uint)_118 > (uint)11) {
      if (!(((uint)_118 < (uint)21) || (_118 == 107))) {
        _629 = (_118 == 7);
      } else {
        _629 = true;
      }
    } else {
      if (!(_118 == 6)) {
        _629 = (_118 == 7);
      } else {
        _629 = true;
      }
    }
    _631 = _122 * _122;
    _636 = (_631 * 0.2f) + 1.0f;
    _638 = select(_629, -7.213475f, -72.13475f) * (1.0f / ((select(_629, 0.05f, 0.01f) * _631) + 1.0f));
    _657 = (_208 == 66) || (_118 == 53);
    _686 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_527, _528));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _705 = min(1.0f, ((((float)((uint)((uint)(_686.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _706 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _707 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _709 = rsqrt(dot(float3(_705, _706, _707), float3(_705, _706, _707)));  // [sem: invLength]
    _713 = float(_522);
    _714 = float(_523);
    _715 = float(_524);
    _731 = min(1.0f, ((((float)((uint)((uint)(_686.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _732 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _733 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _735 = rsqrt(dot(float3(_731, _732, _733), float3(_731, _732, _733)));  // [sem: invLength]
    _754 = min(1.0f, ((((float)((uint)((uint)(_686.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _755 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _758 = rsqrt(dot(float3(_754, _755, _756), float3(_754, _755, _756)));  // [sem: invLength]
    _777 = min(1.0f, ((((float)((uint)((uint)(_686.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _778 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _781 = rsqrt(dot(float3(_777, _778, _779), float3(_777, _778, _779)));  // [sem: invLength]
    _786 = (_118 == 29);
    _787 = select(_786, 8192.0f, 256.0f);
    _800 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_709 * _705), (_709 * _706), (_709 * _707))))) * _787);
    _801 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_735 * _731), (_735 * _732), (_735 * _733))))) * _787);
    _802 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_758 * _754), (_758 * _755), (_758 * _756))))) * _787);
    _803 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_781 * _777), (_781 * _778), (_781 * _779))))) * _787);
    _808 = 1.0f / max(1e-06f, (((_801 + _800) + _802) + _803));
    _811 = ((select((_584 > _636), 0.0f, exp2(_638 * _584)) * ((float)((bool)(!(_657 ^ (((_536 & 126) == 66) || (_588 == 53))))))) * _800) * _808;
    _814 = ((select((_585 > _636), 0.0f, exp2(_638 * _585)) * ((float)((bool)(!(_657 ^ (((_540 & 126) == 66) || (_589 == 53))))))) * _801) * _808;
    _817 = ((select((_586 > _636), 0.0f, exp2(_638 * _586)) * ((float)((bool)(!(_657 ^ (((_544 & 126) == 66) || (_590 == 53))))))) * _802) * _808;
    _820 = ((select((_587 > _636), 0.0f, exp2(_638 * _587)) * ((float)((bool)(!(_657 ^ (((_548 & 126) == 66) || (_591 == 53))))))) * _803) * _808;
    if (_786) {
      _851 = abs(((((float)((int)(_100))) * 0.5f) + -0.25f) - ((float)((int)(_525))));
      _852 = abs(((((float)((int)(_102))) * 0.5f) + -0.25f) - ((float)((int)(_526))));
    } else {
      _851 = (((float)((uint)((uint)((uint)((uint)(_100)) - (uint)((uint)((uint)(_525)) << 1)) - (uint)((uint)(_frameNumber.x & 1))))) * 0.5f);
      _852 = (((float)((uint)((uint)((uint)((uint)(_102)) - (uint)((uint)((uint)(_526)) << 1)) - (uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) * 0.5f);
    }
    _853 = saturate(_851);  // [sem: _851_sat]
    _854 = saturate(_852);  // [sem: _852_sat]
    _855 = 1.0f - _853;
    _856 = 1.0f - _854;
    _857 = _856 * _855;
    _858 = _856 * _853;
    _859 = _855 * _854;
    _860 = _854 * _853;
    _869 = (_118 != 29) && ((_820 == 0.0f) && ((_817 == 0.0f) && ((_811 == 0.0f) && (_814 == 0.0f))));
    _878 = saturate(_857 * select(_869, 1.0f, _811));  // [sem: expr_sat]
    _879 = saturate(_858 * select(_869, 1.0f, _814));  // [sem: expr_sat]
    _880 = saturate(_859 * select(_869, 1.0f, _817));  // [sem: expr_sat]
    _881 = saturate(_860 * select(_869, 1.0f, _820));  // [sem: expr_sat]
    _882 = dot(float4(_878, _879, _880, _881), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _883 = max(0.0f, _882);
    _888 = saturate(_878 / _883);  // [sem: expr_sat]
    _889 = saturate(_879 / _883);  // [sem: expr_sat]
    _890 = saturate(_880 / _883);  // [sem: expr_sat]
    _891 = saturate(_881 / _883);  // [sem: expr_sat]
    _895 = (float)((bool)(((((_591 == 6) || ((_591 == 107) || ((uint)((int)(_591) + (int)(-12)) < (uint)9))) || (((_590 == 6) || ((_590 == 107) || ((uint)((int)(_590) + (int)(-12)) < (uint)9))) || (((_588 == 6) || ((_588 == 107) || ((uint)((int)(_588) + (int)(-12)) < (uint)9))) || ((_589 == 6) || ((_589 == 107) || ((uint)((int)(_589) + (int)(-12)) < (uint)9)))))) || _629) && (_882 < 0.0001f)));
    _904 = ((_857 - _888) * _895) + _888;
    _905 = ((_858 - _889) * _895) + _889;
    _906 = ((_859 - _890) * _895) + _890;
    _907 = ((_860 - _891) * _895) + _891;
    half4 _909 = __3__36__0__0__g_diffuseResult.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _919 = (uint)((uint)(_525)) + (uint)(1);
    half4 _920 = __3__36__0__0__g_diffuseResult.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _933 = (uint)((uint)(_526)) + (uint)(1);
    half4 _934 = __3__36__0__0__g_diffuseResult.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    half4 _947 = __3__36__0__0__g_diffuseResult.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _961 = __3__36__0__0__g_specularResult.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _968 = __3__36__0__0__g_specularResult.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _978 = __3__36__0__0__g_specularResult.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _988 = __3__36__0__0__g_specularResult.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1005 = ((uint)((int)(_118) + (int)(-27)) < (uint)2) || ((_118 == 26) || (((uint)((int)(_118) + (int)(-105)) < (uint)2) || _187));
    _1007 = (_110 * 2.0f) + -1.0f;
    _1009 = 1.0f - (_111 * 2.0f);
    _1045 = mad((_invViewProjRelative[3].z), _121, mad((_invViewProjRelative[3].y), _1009, ((_invViewProjRelative[3].x) * _1007))) + (_invViewProjRelative[3].w);
    _1046 = (mad((_invViewProjRelative[0].z), _121, mad((_invViewProjRelative[0].y), _1009, ((_invViewProjRelative[0].x) * _1007))) + (_invViewProjRelative[0].w)) / _1045;
    _1047 = (mad((_invViewProjRelative[1].z), _121, mad((_invViewProjRelative[1].y), _1009, ((_invViewProjRelative[1].x) * _1007))) + (_invViewProjRelative[1].w)) / _1045;
    _1048 = (mad((_invViewProjRelative[2].z), _121, mad((_invViewProjRelative[2].y), _1009, ((_invViewProjRelative[2].x) * _1007))) + (_invViewProjRelative[2].w)) / _1045;
    _1050 = rsqrt(dot(float3(_1046, _1047, _1048), float3(_1046, _1047, _1048)));  // [sem: invLength]
    _1051 = _1050 * _1046;
    _1052 = _1050 * _1047;
    _1053 = _1050 * _1048;
    _1054 = (_118 == 33);
    _1056 = (_118 == 54);
    _1060 = (_118 == 55);
    if (((_208 == 64) || (_1056 || (_1054 || _657))) || (_1060 || _1005)) {
      _1065 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
      _1071 = _1065.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1072 = _1065.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1073 = _1065.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1074 = _1065.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1071 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1072 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1073 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1074 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_1054) {
      if (_1056) {
        if ((((int)((uint)((_1073 * 255.0f) + 0.5f))) & 112) == 0) {
          _1117 = 52;
          _1118 = _521;
          _1119 = 0.0f;
          _1120 = 0.0f;
          _1121 = 0.0f;
          _1122 = 0.0f;
        } else {
          _1093 = (uint)((_1073 * 255.0f) + 0.5f);
          _1095 = ((uint)((uint)(_1093)) >> 4) & 7;
          if (!(_1095 == 0)) {
            _1102 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1095) + (int)(1)))];
            _1108 = min((1.0f - _1102.y), _1102.x);
            _1109 = (((float)((uint)((uint)(_1093 & 15)))) * 0.06666667f);
            _1110 = _1102.y;
            _1111 = _1102.x;
          } else {
            _1108 = 0.0f;
            _1109 = 0.0f;
            _1110 = 0.0f;
            _1111 = 0.0f;
          }
          _1117 = _118;
          _1118 = (half)(half(_effectiveMetallicForVelvet * _1111));
          _1119 = _1108;
          _1120 = _1109;
          _1121 = _1110;
          _1122 = _1111;
        }
      } else {
        if (_1060) {
          if ((((int)((uint)((_1073 * 255.0f) + 0.5f))) & 127) == 0) {
            _1117 = 52;
            _1118 = _521;
            _1119 = 0.0f;
            _1120 = 0.0f;
            _1121 = 0.0f;
            _1122 = 0.0f;
          } else {
            _1117 = 55;
            _1118 = _521;
            _1119 = 0.0f;
            _1120 = 0.0f;
            _1121 = 0.0f;
            _1122 = 0.0f;
          }
        } else {
          _1117 = _118;
          _1118 = _521;
          _1119 = 0.0f;
          _1120 = 0.0f;
          _1121 = 0.0f;
          _1122 = 0.0f;
        }
      }
    } else {
      _1093 = (uint)((_1073 * 255.0f) + 0.5f);
      _1095 = ((uint)((uint)(_1093)) >> 4) & 7;
      if (!(_1095 == 0)) {
        _1102 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1095) + (int)(1)))];
        _1108 = min((1.0f - _1102.y), _1102.x);
        _1109 = (((float)((uint)((uint)(_1093 & 15)))) * 0.06666667f);
        _1110 = _1102.y;
        _1111 = _1102.x;
      } else {
        _1108 = 0.0f;
        _1109 = 0.0f;
        _1110 = 0.0f;
        _1111 = 0.0f;
      }
      _1117 = _118;
      _1118 = (half)(half(_effectiveMetallicForVelvet * _1111));
      _1119 = _1108;
      _1120 = _1109;
      _1121 = _1110;
      _1122 = _1111;
    }
    if (_1117 == 66) {
      _1154 = float(_1118);
      _1188 = _1154;
      _1189 = 0.0h;
      _1190 = ((_1071 * 2.0f) + -1.0f);
      _1191 = ((_1072 * 2.0f) + -1.0f);
      _1192 = ((_1073 * 2.0f) + -1.0f);
      if ((_1117 == 53) || ((_1117 & 126) == 66)) {
        _1198 = _1188;
        _1199 = _1189;
        _1200 = _1190;
        _1201 = _1191;
        _1202 = _1192;
        _1204 = __3__36__0__0__g_bentCone.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1211 = __3__36__0__0__g_bentCone.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1221 = __3__36__0__0__g_bentCone.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1231 = __3__36__0__0__g_bentCone.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
        _1244 = (((((_1211.x * _905) + (_1204.x * _904)) + (_1221.x * _906)) + (_1231.x * _907)) * 2.0f) + -1.0f;
        _1245 = (((((_1211.y * _905) + (_1204.y * _904)) + (_1221.y * _906)) + (_1231.y * _907)) * 2.0f) + -1.0f;
        _1246 = (((((_1211.z * _905) + (_1204.z * _904)) + (_1221.z * _906)) + (_1231.z * _907)) * 2.0f) + -1.0f;
        _1248 = rsqrt(dot(float3(_1244, _1245, _1246), float3(_1244, _1245, _1246)));  // [sem: invLength]
        _1249 = _1244 * _1248;
        _1250 = _1245 * _1248;
        _1251 = _1246 * _1248;
        if (!(_renderParams.z > 0.0f)) {
          if (!(_renderParams2.y > 0.0f)) {
            _1263 = (half)(saturate((half)(_278 + 0.15002441h)));
          } else {
            _1263 = _278;
          }
        } else {
          _1263 = _278;
        }
        _1264 = float(_1263);
        if (_1117 == 53) {
          _1280 = (((asfloat(_globalLightParams.z) * _1264) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
        } else {
          _1280 = _bevelParams.y;
        }
        _1281 = float(_308);
        _1282 = float(_309);
        _1283 = float(_310);
        _1284 = dot(float3(_1200, _1201, _1202), float3(_1249, _1250, _1251));
        _1285 = -0.0f - _1051;
        _1286 = -0.0f - _1052;
        _1287 = -0.0f - _1053;
        _1288 = dot(float3(_1200, _1201, _1202), float3(_1285, _1286, _1287));
        _1294 = cos(abs(asin(_1288) - asin(_1284)) * 0.5f);
        _1298 = _1249 - (_1284 * _1200);
        _1299 = _1250 - (_1284 * _1201);
        _1300 = _1251 - (_1284 * _1202);
        _1304 = _1285 - (_1288 * _1200);
        _1305 = _1286 - (_1288 * _1201);
        _1306 = _1287 - (_1288 * _1202);
        // [sem: invLength]
        _1313 = rsqrt((dot(float3(_1304, _1305, _1306), float3(_1304, _1305, _1306)) * dot(float3(_1298, _1299, _1300), float3(_1298, _1299, _1300))) + 0.0001f) * dot(float3(_1298, _1299, _1300), float3(_1304, _1305, _1306));
        _1323 = min(max(_1264, 0.09803922f), 1.0f);
        _1324 = _1323 * _1323;
        _1325 = _1324 * 0.5f;
        _1326 = _1324 * 2.0f;
        _1327 = _1288 + _1284;
        _1328 = _1327 - _1280;
        _1337 = 1.0f / ((1.19f / _1294) + (_1294 * 0.36f));
        _1342 = ((_1337 * (0.6f - (_1313 * 0.8f))) + 1.0f) * sqrt(saturate((_1313 * 0.5f) + 0.5f));
        _1348 = 1.0f - (sqrt(saturate(1.0f - (_1342 * _1342))) * _1294);
        _1349 = _1348 * _1348;
        _1353 = 0.9534794f - ((_1349 * _1349) * (_1348 * 0.9534794f));
        _1354 = _1337 * _1342;
        _1359 = (sqrt(1.0f - (_1354 * _1354)) * 0.5f) / _1294;
        _1360 = log2(_1281);
        _1361 = log2(_1282);
        _1362 = log2(_1283);
        _1374 = ((_1353 * _1353) * (exp2((((_1328 * _1328) * -0.5f) / (_1325 * _1325)) * 1.442695f) / (_1324 * 1.2533141f))) * exp2(-5.741926f - (_1313 * 5.265837f));
        _1378 = _1327 - (_1280 * 4.0f);
        _1388 = 1.0f - (_1294 * 0.5f);
        _1389 = _1388 * _1388;
        _1393 = (_1389 * _1389) * (0.9534794f - (_1294 * 0.4767397f));
        _1395 = 0.9534794f - _1393;
        _1396 = 0.8f / _1294;
        _1409 = (((_1395 * _1395) * (_1393 + 0.046520565f)) * (exp2((((_1378 * _1378) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1324 * 5.0132565f))) * exp2((_1313 * 24.525816f) + -24.208424f);
        _1419 = min(0.0f, (-0.0f - ((_1374 * exp2(_1360 * _1359)) + (_1409 * exp2(_1396 * _1360)))));
        _1420 = min(0.0f, (-0.0f - ((_1374 * exp2(_1361 * _1359)) + (_1409 * exp2(_1396 * _1361)))));
        _1421 = min(0.0f, (-0.0f - ((_1374 * exp2(_1362 * _1359)) + (_1409 * exp2(_1396 * _1362)))));
        _1430 = saturate(abs(dot(float3(_1249, _1250, _1251), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1439 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1360 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1442 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1445 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
        _1452 = min(0.99f, _1439.x);
        _1453 = min(0.99f, _1442.x);
        _1454 = min(0.99f, _1445.x);
        _1455 = min(0.99f, _1439.y);
        _1456 = min(0.99f, _1442.y);
        _1457 = min(0.99f, _1445.y);
        _1458 = _1452 * _1452;
        _1459 = _1453 * _1453;
        _1460 = _1454 * _1454;
        _1461 = _1455 * _1455;
        _1462 = _1456 * _1456;
        _1463 = _1457 * _1457;
        _1464 = _1461 * _1455;
        _1465 = _1462 * _1456;
        _1466 = _1463 * _1457;
        _1467 = 1.0f - _1458;
        _1468 = 1.0f - _1459;
        _1469 = 1.0f - _1460;
        _1479 = _1467 * _1467;
        _1480 = _1468 * _1468;
        _1481 = _1469 * _1469;
        _1482 = _1479 * _1467;
        _1483 = _1480 * _1468;
        _1484 = _1481 * _1469;
        _1492 = min(max(_1264, 0.18f), 0.6f);
        _1493 = _1492 * _1492;
        _1494 = _1493 * 0.25f;
        _1495 = _1493 * 4.0f;
        _1497 = (_1453 + _1452) + _1454;
        _1498 = _1452 / _1497;
        _1499 = _1453 / _1497;
        _1500 = _1454 / _1497;
        _1501 = dot(float3(_1493, _1494, _1495), float3(_1498, _1499, _1500));
        _1502 = _1501 * _1501;
        _1505 = asin(min(max(_1288, -1.0f), 1.0f)) + asin(min(max(_1284, -1.0f), 1.0f));
        _1506 = _1505 * 0.5f;
        _1507 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1498, _1499, _1500));
        _1517 = _1507 * _1507;
        _1540 = (_1456 + _1455) + _1457;
        _1544 = dot(float3(_1493, _1494, _1495), float3((_1455 / _1540), (_1456 / _1540), (_1457 / _1540)));
        _1548 = sqrt((_1544 * _1544) + (_1502 * 2.0f));
        _1566 = (_1544 * 3.0f) + (_1501 * 2.0f);
        _1573 = (((_1464 + _1455) * ((_1458 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1464) + _1455);
        _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1465) + _1456);
        _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1466) + _1457);
        _1584 = _1506 - (((_1517 * (((_1458 * 4.0f) * _1461) + (_1479 * 2.0f))) * (1.0f - ((_1461 * 2.0f) / _1479))) / _1482);
        _1591 = _1506 - (((_1517 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
        _1598 = _1506 - (((_1517 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
        _1626 = exp2((((_1505 * -0.25f) * _1506) / _1502) * 1.442695f) * 1.4f;
        _1627 = ((((((_1464 * _1458) / _1482) + ((_1455 * _1458) / _1467)) * 4.3982296f) * exp2((((_1584 * _1584) * -0.5f) / ((_1573 * _1573) + _1502)) * 1.442695f)) + ((((_1439.x + _1419) * 0.25f) - _1419) * 6.2831855f)) * _1626;
        _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1591 * _1591) * -0.5f) / ((_1574 * _1574) + _1502)) * 1.442695f)) + ((((_1442.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1626;
        _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1598 * _1598) * -0.5f) / ((_1575 * _1575) + _1502)) * 1.442695f)) + ((((_1445.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1626;
        _1630 = max(0.125f, _1198);
        _1644 = _1198;
        _1645 = _1199;
        _1646 = _1200;
        _1647 = _1201;
        _1648 = _1202;
        _1649 = _1117;
        _1650 = max(0.01f, ((_1630 * (_1281 - _1627)) + _1627));
        _1651 = max(0.01f, (lerp(_1628, _1282, _1630)));
        _1652 = max(0.01f, (lerp(_1629, _1283, _1630)));
      } else {
        _1644 = _1188;
        _1645 = _1189;
        _1646 = _1190;
        _1647 = _1191;
        _1648 = _1192;
        _1649 = _1117;
        _1650 = 0.0f;
        _1651 = 0.0f;
        _1652 = 0.0f;
      }
    } else {
      _1126 = (_1117 == 53);
      if ((_1117 == 67) || _1126) {
        _1133 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
        if (!(float(_1118) > (frac(frac(dot(float2(((_1133 * 32.665f) + _103), ((_1133 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if ((_1117 & 126) == 66) {
            _1154 = 1.0f;
            _1188 = _1154;
            _1189 = 0.0h;
            _1190 = ((_1071 * 2.0f) + -1.0f);
            _1191 = ((_1072 * 2.0f) + -1.0f);
            _1192 = ((_1073 * 2.0f) + -1.0f);
            if ((_1117 == 53) || ((_1117 & 126) == 66)) {
              _1198 = _1188;
              _1199 = _1189;
              _1200 = _1190;
              _1201 = _1191;
              _1202 = _1192;
              _1204 = __3__36__0__0__g_bentCone.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1211 = __3__36__0__0__g_bentCone.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1221 = __3__36__0__0__g_bentCone.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1231 = __3__36__0__0__g_bentCone.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1244 = (((((_1211.x * _905) + (_1204.x * _904)) + (_1221.x * _906)) + (_1231.x * _907)) * 2.0f) + -1.0f;
              _1245 = (((((_1211.y * _905) + (_1204.y * _904)) + (_1221.y * _906)) + (_1231.y * _907)) * 2.0f) + -1.0f;
              _1246 = (((((_1211.z * _905) + (_1204.z * _904)) + (_1221.z * _906)) + (_1231.z * _907)) * 2.0f) + -1.0f;
              _1248 = rsqrt(dot(float3(_1244, _1245, _1246), float3(_1244, _1245, _1246)));  // [sem: invLength]
              _1249 = _1244 * _1248;
              _1250 = _1245 * _1248;
              _1251 = _1246 * _1248;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1263 = (half)(saturate((half)(_278 + 0.15002441h)));
                } else {
                  _1263 = _278;
                }
              } else {
                _1263 = _278;
              }
              _1264 = float(_1263);
              if (_1117 == 53) {
                _1280 = (((asfloat(_globalLightParams.z) * _1264) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
              } else {
                _1280 = _bevelParams.y;
              }
              _1281 = float(_308);
              _1282 = float(_309);
              _1283 = float(_310);
              _1284 = dot(float3(_1200, _1201, _1202), float3(_1249, _1250, _1251));
              _1285 = -0.0f - _1051;
              _1286 = -0.0f - _1052;
              _1287 = -0.0f - _1053;
              _1288 = dot(float3(_1200, _1201, _1202), float3(_1285, _1286, _1287));
              _1294 = cos(abs(asin(_1288) - asin(_1284)) * 0.5f);
              _1298 = _1249 - (_1284 * _1200);
              _1299 = _1250 - (_1284 * _1201);
              _1300 = _1251 - (_1284 * _1202);
              _1304 = _1285 - (_1288 * _1200);
              _1305 = _1286 - (_1288 * _1201);
              _1306 = _1287 - (_1288 * _1202);
              // [sem: invLength]
              _1313 = rsqrt((dot(float3(_1304, _1305, _1306), float3(_1304, _1305, _1306)) * dot(float3(_1298, _1299, _1300), float3(_1298, _1299, _1300))) + 0.0001f) * dot(float3(_1298, _1299, _1300), float3(_1304, _1305, _1306));
              _1323 = min(max(_1264, 0.09803922f), 1.0f);
              _1324 = _1323 * _1323;
              _1325 = _1324 * 0.5f;
              _1326 = _1324 * 2.0f;
              _1327 = _1288 + _1284;
              _1328 = _1327 - _1280;
              _1337 = 1.0f / ((1.19f / _1294) + (_1294 * 0.36f));
              _1342 = ((_1337 * (0.6f - (_1313 * 0.8f))) + 1.0f) * sqrt(saturate((_1313 * 0.5f) + 0.5f));
              _1348 = 1.0f - (sqrt(saturate(1.0f - (_1342 * _1342))) * _1294);
              _1349 = _1348 * _1348;
              _1353 = 0.9534794f - ((_1349 * _1349) * (_1348 * 0.9534794f));
              _1354 = _1337 * _1342;
              _1359 = (sqrt(1.0f - (_1354 * _1354)) * 0.5f) / _1294;
              _1360 = log2(_1281);
              _1361 = log2(_1282);
              _1362 = log2(_1283);
              _1374 = ((_1353 * _1353) * (exp2((((_1328 * _1328) * -0.5f) / (_1325 * _1325)) * 1.442695f) / (_1324 * 1.2533141f))) * exp2(-5.741926f - (_1313 * 5.265837f));
              _1378 = _1327 - (_1280 * 4.0f);
              _1388 = 1.0f - (_1294 * 0.5f);
              _1389 = _1388 * _1388;
              _1393 = (_1389 * _1389) * (0.9534794f - (_1294 * 0.4767397f));
              _1395 = 0.9534794f - _1393;
              _1396 = 0.8f / _1294;
              _1409 = (((_1395 * _1395) * (_1393 + 0.046520565f)) * (exp2((((_1378 * _1378) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1324 * 5.0132565f))) * exp2((_1313 * 24.525816f) + -24.208424f);
              _1419 = min(0.0f, (-0.0f - ((_1374 * exp2(_1360 * _1359)) + (_1409 * exp2(_1396 * _1360)))));
              _1420 = min(0.0f, (-0.0f - ((_1374 * exp2(_1361 * _1359)) + (_1409 * exp2(_1396 * _1361)))));
              _1421 = min(0.0f, (-0.0f - ((_1374 * exp2(_1362 * _1359)) + (_1409 * exp2(_1396 * _1362)))));
              _1430 = saturate(abs(dot(float3(_1249, _1250, _1251), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1439 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1360 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1442 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1445 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
              _1452 = min(0.99f, _1439.x);
              _1453 = min(0.99f, _1442.x);
              _1454 = min(0.99f, _1445.x);
              _1455 = min(0.99f, _1439.y);
              _1456 = min(0.99f, _1442.y);
              _1457 = min(0.99f, _1445.y);
              _1458 = _1452 * _1452;
              _1459 = _1453 * _1453;
              _1460 = _1454 * _1454;
              _1461 = _1455 * _1455;
              _1462 = _1456 * _1456;
              _1463 = _1457 * _1457;
              _1464 = _1461 * _1455;
              _1465 = _1462 * _1456;
              _1466 = _1463 * _1457;
              _1467 = 1.0f - _1458;
              _1468 = 1.0f - _1459;
              _1469 = 1.0f - _1460;
              _1479 = _1467 * _1467;
              _1480 = _1468 * _1468;
              _1481 = _1469 * _1469;
              _1482 = _1479 * _1467;
              _1483 = _1480 * _1468;
              _1484 = _1481 * _1469;
              _1492 = min(max(_1264, 0.18f), 0.6f);
              _1493 = _1492 * _1492;
              _1494 = _1493 * 0.25f;
              _1495 = _1493 * 4.0f;
              _1497 = (_1453 + _1452) + _1454;
              _1498 = _1452 / _1497;
              _1499 = _1453 / _1497;
              _1500 = _1454 / _1497;
              _1501 = dot(float3(_1493, _1494, _1495), float3(_1498, _1499, _1500));
              _1502 = _1501 * _1501;
              _1505 = asin(min(max(_1288, -1.0f), 1.0f)) + asin(min(max(_1284, -1.0f), 1.0f));
              _1506 = _1505 * 0.5f;
              _1507 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1498, _1499, _1500));
              _1517 = _1507 * _1507;
              _1540 = (_1456 + _1455) + _1457;
              _1544 = dot(float3(_1493, _1494, _1495), float3((_1455 / _1540), (_1456 / _1540), (_1457 / _1540)));
              _1548 = sqrt((_1544 * _1544) + (_1502 * 2.0f));
              _1566 = (_1544 * 3.0f) + (_1501 * 2.0f);
              _1573 = (((_1464 + _1455) * ((_1458 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1464) + _1455);
              _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1465) + _1456);
              _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1466) + _1457);
              _1584 = _1506 - (((_1517 * (((_1458 * 4.0f) * _1461) + (_1479 * 2.0f))) * (1.0f - ((_1461 * 2.0f) / _1479))) / _1482);
              _1591 = _1506 - (((_1517 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
              _1598 = _1506 - (((_1517 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
              _1626 = exp2((((_1505 * -0.25f) * _1506) / _1502) * 1.442695f) * 1.4f;
              _1627 = ((((((_1464 * _1458) / _1482) + ((_1455 * _1458) / _1467)) * 4.3982296f) * exp2((((_1584 * _1584) * -0.5f) / ((_1573 * _1573) + _1502)) * 1.442695f)) + ((((_1439.x + _1419) * 0.25f) - _1419) * 6.2831855f)) * _1626;
              _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1591 * _1591) * -0.5f) / ((_1574 * _1574) + _1502)) * 1.442695f)) + ((((_1442.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1626;
              _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1598 * _1598) * -0.5f) / ((_1575 * _1575) + _1502)) * 1.442695f)) + ((((_1445.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1626;
              _1630 = max(0.125f, _1198);
              _1644 = _1198;
              _1645 = _1199;
              _1646 = _1200;
              _1647 = _1201;
              _1648 = _1202;
              _1649 = _1117;
              _1650 = max(0.01f, ((_1630 * (_1281 - _1627)) + _1627));
              _1651 = max(0.01f, (lerp(_1628, _1282, _1630)));
              _1652 = max(0.01f, (lerp(_1629, _1283, _1630)));
            } else {
              _1644 = _1188;
              _1645 = _1189;
              _1646 = _1190;
              _1647 = _1191;
              _1648 = _1192;
              _1649 = _1117;
              _1650 = 0.0f;
              _1651 = 0.0f;
              _1652 = 0.0f;
            }
          } else {
            _1151 = 1.0f;
            _1152 = 0.0h;
            if (_1126) {
              _1164 = (_1071 * 2.0f) + -1.0f;
              _1165 = (_1072 * 2.0f) + -1.0f;
              _1167 = 1.0f - abs(_1164);
              _1168 = abs(_1165);
              _1169 = _1167 - _1168;
              if (!(_1169 >= 0.0f)) {
                _1180 = ((1.0f - _1168) * select((_1164 >= 0.0f), 1.0f, -1.0f));
                _1181 = (_1167 * select((_1165 >= 0.0f), 1.0f, -1.0f));
              } else {
                _1180 = _1164;
                _1181 = _1165;
              }
              _1183 = rsqrt(dot(float3(_1180, _1181, _1169), float3(_1180, _1181, _1169)));  // [sem: invLength]
              _1198 = _1151;
              _1199 = 0.0h;
              _1200 = (_1183 * _1180);
              _1201 = (_1183 * _1181);
              _1202 = (_1183 * _1169);
              _1204 = __3__36__0__0__g_bentCone.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1211 = __3__36__0__0__g_bentCone.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1221 = __3__36__0__0__g_bentCone.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1231 = __3__36__0__0__g_bentCone.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
              _1244 = (((((_1211.x * _905) + (_1204.x * _904)) + (_1221.x * _906)) + (_1231.x * _907)) * 2.0f) + -1.0f;
              _1245 = (((((_1211.y * _905) + (_1204.y * _904)) + (_1221.y * _906)) + (_1231.y * _907)) * 2.0f) + -1.0f;
              _1246 = (((((_1211.z * _905) + (_1204.z * _904)) + (_1221.z * _906)) + (_1231.z * _907)) * 2.0f) + -1.0f;
              _1248 = rsqrt(dot(float3(_1244, _1245, _1246), float3(_1244, _1245, _1246)));  // [sem: invLength]
              _1249 = _1244 * _1248;
              _1250 = _1245 * _1248;
              _1251 = _1246 * _1248;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1263 = (half)(saturate((half)(_278 + 0.15002441h)));
                } else {
                  _1263 = _278;
                }
              } else {
                _1263 = _278;
              }
              _1264 = float(_1263);
              if (_1117 == 53) {
                _1280 = (((asfloat(_globalLightParams.z) * _1264) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
              } else {
                _1280 = _bevelParams.y;
              }
              _1281 = float(_308);
              _1282 = float(_309);
              _1283 = float(_310);
              _1284 = dot(float3(_1200, _1201, _1202), float3(_1249, _1250, _1251));
              _1285 = -0.0f - _1051;
              _1286 = -0.0f - _1052;
              _1287 = -0.0f - _1053;
              _1288 = dot(float3(_1200, _1201, _1202), float3(_1285, _1286, _1287));
              _1294 = cos(abs(asin(_1288) - asin(_1284)) * 0.5f);
              _1298 = _1249 - (_1284 * _1200);
              _1299 = _1250 - (_1284 * _1201);
              _1300 = _1251 - (_1284 * _1202);
              _1304 = _1285 - (_1288 * _1200);
              _1305 = _1286 - (_1288 * _1201);
              _1306 = _1287 - (_1288 * _1202);
              // [sem: invLength]
              _1313 = rsqrt((dot(float3(_1304, _1305, _1306), float3(_1304, _1305, _1306)) * dot(float3(_1298, _1299, _1300), float3(_1298, _1299, _1300))) + 0.0001f) * dot(float3(_1298, _1299, _1300), float3(_1304, _1305, _1306));
              _1323 = min(max(_1264, 0.09803922f), 1.0f);
              _1324 = _1323 * _1323;
              _1325 = _1324 * 0.5f;
              _1326 = _1324 * 2.0f;
              _1327 = _1288 + _1284;
              _1328 = _1327 - _1280;
              _1337 = 1.0f / ((1.19f / _1294) + (_1294 * 0.36f));
              _1342 = ((_1337 * (0.6f - (_1313 * 0.8f))) + 1.0f) * sqrt(saturate((_1313 * 0.5f) + 0.5f));
              _1348 = 1.0f - (sqrt(saturate(1.0f - (_1342 * _1342))) * _1294);
              _1349 = _1348 * _1348;
              _1353 = 0.9534794f - ((_1349 * _1349) * (_1348 * 0.9534794f));
              _1354 = _1337 * _1342;
              _1359 = (sqrt(1.0f - (_1354 * _1354)) * 0.5f) / _1294;
              _1360 = log2(_1281);
              _1361 = log2(_1282);
              _1362 = log2(_1283);
              _1374 = ((_1353 * _1353) * (exp2((((_1328 * _1328) * -0.5f) / (_1325 * _1325)) * 1.442695f) / (_1324 * 1.2533141f))) * exp2(-5.741926f - (_1313 * 5.265837f));
              _1378 = _1327 - (_1280 * 4.0f);
              _1388 = 1.0f - (_1294 * 0.5f);
              _1389 = _1388 * _1388;
              _1393 = (_1389 * _1389) * (0.9534794f - (_1294 * 0.4767397f));
              _1395 = 0.9534794f - _1393;
              _1396 = 0.8f / _1294;
              _1409 = (((_1395 * _1395) * (_1393 + 0.046520565f)) * (exp2((((_1378 * _1378) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1324 * 5.0132565f))) * exp2((_1313 * 24.525816f) + -24.208424f);
              _1419 = min(0.0f, (-0.0f - ((_1374 * exp2(_1360 * _1359)) + (_1409 * exp2(_1396 * _1360)))));
              _1420 = min(0.0f, (-0.0f - ((_1374 * exp2(_1361 * _1359)) + (_1409 * exp2(_1396 * _1361)))));
              _1421 = min(0.0f, (-0.0f - ((_1374 * exp2(_1362 * _1359)) + (_1409 * exp2(_1396 * _1362)))));
              _1430 = saturate(abs(dot(float3(_1249, _1250, _1251), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1439 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1360 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1442 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1445 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
              _1452 = min(0.99f, _1439.x);
              _1453 = min(0.99f, _1442.x);
              _1454 = min(0.99f, _1445.x);
              _1455 = min(0.99f, _1439.y);
              _1456 = min(0.99f, _1442.y);
              _1457 = min(0.99f, _1445.y);
              _1458 = _1452 * _1452;
              _1459 = _1453 * _1453;
              _1460 = _1454 * _1454;
              _1461 = _1455 * _1455;
              _1462 = _1456 * _1456;
              _1463 = _1457 * _1457;
              _1464 = _1461 * _1455;
              _1465 = _1462 * _1456;
              _1466 = _1463 * _1457;
              _1467 = 1.0f - _1458;
              _1468 = 1.0f - _1459;
              _1469 = 1.0f - _1460;
              _1479 = _1467 * _1467;
              _1480 = _1468 * _1468;
              _1481 = _1469 * _1469;
              _1482 = _1479 * _1467;
              _1483 = _1480 * _1468;
              _1484 = _1481 * _1469;
              _1492 = min(max(_1264, 0.18f), 0.6f);
              _1493 = _1492 * _1492;
              _1494 = _1493 * 0.25f;
              _1495 = _1493 * 4.0f;
              _1497 = (_1453 + _1452) + _1454;
              _1498 = _1452 / _1497;
              _1499 = _1453 / _1497;
              _1500 = _1454 / _1497;
              _1501 = dot(float3(_1493, _1494, _1495), float3(_1498, _1499, _1500));
              _1502 = _1501 * _1501;
              _1505 = asin(min(max(_1288, -1.0f), 1.0f)) + asin(min(max(_1284, -1.0f), 1.0f));
              _1506 = _1505 * 0.5f;
              _1507 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1498, _1499, _1500));
              _1517 = _1507 * _1507;
              _1540 = (_1456 + _1455) + _1457;
              _1544 = dot(float3(_1493, _1494, _1495), float3((_1455 / _1540), (_1456 / _1540), (_1457 / _1540)));
              _1548 = sqrt((_1544 * _1544) + (_1502 * 2.0f));
              _1566 = (_1544 * 3.0f) + (_1501 * 2.0f);
              _1573 = (((_1464 + _1455) * ((_1458 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1464) + _1455);
              _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1465) + _1456);
              _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1466) + _1457);
              _1584 = _1506 - (((_1517 * (((_1458 * 4.0f) * _1461) + (_1479 * 2.0f))) * (1.0f - ((_1461 * 2.0f) / _1479))) / _1482);
              _1591 = _1506 - (((_1517 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
              _1598 = _1506 - (((_1517 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
              _1626 = exp2((((_1505 * -0.25f) * _1506) / _1502) * 1.442695f) * 1.4f;
              _1627 = ((((((_1464 * _1458) / _1482) + ((_1455 * _1458) / _1467)) * 4.3982296f) * exp2((((_1584 * _1584) * -0.5f) / ((_1573 * _1573) + _1502)) * 1.442695f)) + ((((_1439.x + _1419) * 0.25f) - _1419) * 6.2831855f)) * _1626;
              _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1591 * _1591) * -0.5f) / ((_1574 * _1574) + _1502)) * 1.442695f)) + ((((_1442.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1626;
              _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1598 * _1598) * -0.5f) / ((_1575 * _1575) + _1502)) * 1.442695f)) + ((((_1445.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1626;
              _1630 = max(0.125f, _1198);
              _1644 = _1198;
              _1645 = _1199;
              _1646 = _1200;
              _1647 = _1201;
              _1648 = _1202;
              _1649 = _1117;
              _1650 = max(0.01f, ((_1630 * (_1281 - _1627)) + _1627));
              _1651 = max(0.01f, (lerp(_1628, _1282, _1630)));
              _1652 = max(0.01f, (lerp(_1629, _1283, _1630)));
            } else {
              _1188 = _1151;
              _1189 = _1152;
              _1190 = _713;
              _1191 = _714;
              _1192 = _715;
              if ((_1117 == 53) || ((_1117 & 126) == 66)) {
                _1198 = _1188;
                _1199 = _1189;
                _1200 = _1190;
                _1201 = _1191;
                _1202 = _1192;
                _1204 = __3__36__0__0__g_bentCone.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1211 = __3__36__0__0__g_bentCone.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1221 = __3__36__0__0__g_bentCone.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1231 = __3__36__0__0__g_bentCone.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
                _1244 = (((((_1211.x * _905) + (_1204.x * _904)) + (_1221.x * _906)) + (_1231.x * _907)) * 2.0f) + -1.0f;
                _1245 = (((((_1211.y * _905) + (_1204.y * _904)) + (_1221.y * _906)) + (_1231.y * _907)) * 2.0f) + -1.0f;
                _1246 = (((((_1211.z * _905) + (_1204.z * _904)) + (_1221.z * _906)) + (_1231.z * _907)) * 2.0f) + -1.0f;
                _1248 = rsqrt(dot(float3(_1244, _1245, _1246), float3(_1244, _1245, _1246)));  // [sem: invLength]
                _1249 = _1244 * _1248;
                _1250 = _1245 * _1248;
                _1251 = _1246 * _1248;
                if (!(_renderParams.z > 0.0f)) {
                  if (!(_renderParams2.y > 0.0f)) {
                    _1263 = (half)(saturate((half)(_278 + 0.15002441h)));
                  } else {
                    _1263 = _278;
                  }
                } else {
                  _1263 = _278;
                }
                _1264 = float(_1263);
                if (_1117 == 53) {
                  _1280 = (((asfloat(_globalLightParams.z) * _1264) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
                } else {
                  _1280 = _bevelParams.y;
                }
                _1281 = float(_308);
                _1282 = float(_309);
                _1283 = float(_310);
                _1284 = dot(float3(_1200, _1201, _1202), float3(_1249, _1250, _1251));
                _1285 = -0.0f - _1051;
                _1286 = -0.0f - _1052;
                _1287 = -0.0f - _1053;
                _1288 = dot(float3(_1200, _1201, _1202), float3(_1285, _1286, _1287));
                _1294 = cos(abs(asin(_1288) - asin(_1284)) * 0.5f);
                _1298 = _1249 - (_1284 * _1200);
                _1299 = _1250 - (_1284 * _1201);
                _1300 = _1251 - (_1284 * _1202);
                _1304 = _1285 - (_1288 * _1200);
                _1305 = _1286 - (_1288 * _1201);
                _1306 = _1287 - (_1288 * _1202);
                // [sem: invLength]
                _1313 = rsqrt((dot(float3(_1304, _1305, _1306), float3(_1304, _1305, _1306)) * dot(float3(_1298, _1299, _1300), float3(_1298, _1299, _1300))) + 0.0001f) * dot(float3(_1298, _1299, _1300), float3(_1304, _1305, _1306));
                _1323 = min(max(_1264, 0.09803922f), 1.0f);
                _1324 = _1323 * _1323;
                _1325 = _1324 * 0.5f;
                _1326 = _1324 * 2.0f;
                _1327 = _1288 + _1284;
                _1328 = _1327 - _1280;
                _1337 = 1.0f / ((1.19f / _1294) + (_1294 * 0.36f));
                _1342 = ((_1337 * (0.6f - (_1313 * 0.8f))) + 1.0f) * sqrt(saturate((_1313 * 0.5f) + 0.5f));
                _1348 = 1.0f - (sqrt(saturate(1.0f - (_1342 * _1342))) * _1294);
                _1349 = _1348 * _1348;
                _1353 = 0.9534794f - ((_1349 * _1349) * (_1348 * 0.9534794f));
                _1354 = _1337 * _1342;
                _1359 = (sqrt(1.0f - (_1354 * _1354)) * 0.5f) / _1294;
                _1360 = log2(_1281);
                _1361 = log2(_1282);
                _1362 = log2(_1283);
                _1374 = ((_1353 * _1353) * (exp2((((_1328 * _1328) * -0.5f) / (_1325 * _1325)) * 1.442695f) / (_1324 * 1.2533141f))) * exp2(-5.741926f - (_1313 * 5.265837f));
                _1378 = _1327 - (_1280 * 4.0f);
                _1388 = 1.0f - (_1294 * 0.5f);
                _1389 = _1388 * _1388;
                _1393 = (_1389 * _1389) * (0.9534794f - (_1294 * 0.4767397f));
                _1395 = 0.9534794f - _1393;
                _1396 = 0.8f / _1294;
                _1409 = (((_1395 * _1395) * (_1393 + 0.046520565f)) * (exp2((((_1378 * _1378) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1324 * 5.0132565f))) * exp2((_1313 * 24.525816f) + -24.208424f);
                _1419 = min(0.0f, (-0.0f - ((_1374 * exp2(_1360 * _1359)) + (_1409 * exp2(_1396 * _1360)))));
                _1420 = min(0.0f, (-0.0f - ((_1374 * exp2(_1361 * _1359)) + (_1409 * exp2(_1396 * _1361)))));
                _1421 = min(0.0f, (-0.0f - ((_1374 * exp2(_1362 * _1359)) + (_1409 * exp2(_1396 * _1362)))));
                _1430 = saturate(abs(dot(float3(_1249, _1250, _1251), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _1439 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1360 * 1.5f)))), 0.0f);
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _1442 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
                // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
                _1445 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
                _1452 = min(0.99f, _1439.x);
                _1453 = min(0.99f, _1442.x);
                _1454 = min(0.99f, _1445.x);
                _1455 = min(0.99f, _1439.y);
                _1456 = min(0.99f, _1442.y);
                _1457 = min(0.99f, _1445.y);
                _1458 = _1452 * _1452;
                _1459 = _1453 * _1453;
                _1460 = _1454 * _1454;
                _1461 = _1455 * _1455;
                _1462 = _1456 * _1456;
                _1463 = _1457 * _1457;
                _1464 = _1461 * _1455;
                _1465 = _1462 * _1456;
                _1466 = _1463 * _1457;
                _1467 = 1.0f - _1458;
                _1468 = 1.0f - _1459;
                _1469 = 1.0f - _1460;
                _1479 = _1467 * _1467;
                _1480 = _1468 * _1468;
                _1481 = _1469 * _1469;
                _1482 = _1479 * _1467;
                _1483 = _1480 * _1468;
                _1484 = _1481 * _1469;
                _1492 = min(max(_1264, 0.18f), 0.6f);
                _1493 = _1492 * _1492;
                _1494 = _1493 * 0.25f;
                _1495 = _1493 * 4.0f;
                _1497 = (_1453 + _1452) + _1454;
                _1498 = _1452 / _1497;
                _1499 = _1453 / _1497;
                _1500 = _1454 / _1497;
                _1501 = dot(float3(_1493, _1494, _1495), float3(_1498, _1499, _1500));
                _1502 = _1501 * _1501;
                _1505 = asin(min(max(_1288, -1.0f), 1.0f)) + asin(min(max(_1284, -1.0f), 1.0f));
                _1506 = _1505 * 0.5f;
                _1507 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1498, _1499, _1500));
                _1517 = _1507 * _1507;
                _1540 = (_1456 + _1455) + _1457;
                _1544 = dot(float3(_1493, _1494, _1495), float3((_1455 / _1540), (_1456 / _1540), (_1457 / _1540)));
                _1548 = sqrt((_1544 * _1544) + (_1502 * 2.0f));
                _1566 = (_1544 * 3.0f) + (_1501 * 2.0f);
                _1573 = (((_1464 + _1455) * ((_1458 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1464) + _1455);
                _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1465) + _1456);
                _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1466) + _1457);
                _1584 = _1506 - (((_1517 * (((_1458 * 4.0f) * _1461) + (_1479 * 2.0f))) * (1.0f - ((_1461 * 2.0f) / _1479))) / _1482);
                _1591 = _1506 - (((_1517 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
                _1598 = _1506 - (((_1517 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
                _1626 = exp2((((_1505 * -0.25f) * _1506) / _1502) * 1.442695f) * 1.4f;
                _1627 = ((((((_1464 * _1458) / _1482) + ((_1455 * _1458) / _1467)) * 4.3982296f) * exp2((((_1584 * _1584) * -0.5f) / ((_1573 * _1573) + _1502)) * 1.442695f)) + ((((_1439.x + _1419) * 0.25f) - _1419) * 6.2831855f)) * _1626;
                _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1591 * _1591) * -0.5f) / ((_1574 * _1574) + _1502)) * 1.442695f)) + ((((_1442.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1626;
                _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1598 * _1598) * -0.5f) / ((_1575 * _1575) + _1502)) * 1.442695f)) + ((((_1445.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1626;
                _1630 = max(0.125f, _1198);
                _1644 = _1198;
                _1645 = _1199;
                _1646 = _1200;
                _1647 = _1201;
                _1648 = _1202;
                _1649 = _1117;
                _1650 = max(0.01f, ((_1630 * (_1281 - _1627)) + _1627));
                _1651 = max(0.01f, (lerp(_1628, _1282, _1630)));
                _1652 = max(0.01f, (lerp(_1629, _1283, _1630)));
              } else {
                _1644 = _1188;
                _1645 = _1189;
                _1646 = _1190;
                _1647 = _1191;
                _1648 = _1192;
                _1649 = _1117;
                _1650 = 0.0f;
                _1651 = 0.0f;
                _1652 = 0.0f;
              }
            }
          }
        } else {
          _1644 = 1.0f;
          _1645 = 0.0h;
          _1646 = _713;
          _1647 = _714;
          _1648 = _715;
          _1649 = 52;
          _1650 = 0.0f;
          _1651 = 0.0f;
          _1652 = 0.0f;
        }
      } else {
        _1151 = 0.0f;
        _1152 = _1118;
        if (_1126) {
          _1164 = (_1071 * 2.0f) + -1.0f;
          _1165 = (_1072 * 2.0f) + -1.0f;
          _1167 = 1.0f - abs(_1164);
          _1168 = abs(_1165);
          _1169 = _1167 - _1168;
          if (!(_1169 >= 0.0f)) {
            _1180 = ((1.0f - _1168) * select((_1164 >= 0.0f), 1.0f, -1.0f));
            _1181 = (_1167 * select((_1165 >= 0.0f), 1.0f, -1.0f));
          } else {
            _1180 = _1164;
            _1181 = _1165;
          }
          _1183 = rsqrt(dot(float3(_1180, _1181, _1169), float3(_1180, _1181, _1169)));  // [sem: invLength]
          _1198 = _1151;
          _1199 = 0.0h;
          _1200 = (_1183 * _1180);
          _1201 = (_1183 * _1181);
          _1202 = (_1183 * _1169);
          _1204 = __3__36__0__0__g_bentCone.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1211 = __3__36__0__0__g_bentCone.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1221 = __3__36__0__0__g_bentCone.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1231 = __3__36__0__0__g_bentCone.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
          _1244 = (((((_1211.x * _905) + (_1204.x * _904)) + (_1221.x * _906)) + (_1231.x * _907)) * 2.0f) + -1.0f;
          _1245 = (((((_1211.y * _905) + (_1204.y * _904)) + (_1221.y * _906)) + (_1231.y * _907)) * 2.0f) + -1.0f;
          _1246 = (((((_1211.z * _905) + (_1204.z * _904)) + (_1221.z * _906)) + (_1231.z * _907)) * 2.0f) + -1.0f;
          _1248 = rsqrt(dot(float3(_1244, _1245, _1246), float3(_1244, _1245, _1246)));  // [sem: invLength]
          _1249 = _1244 * _1248;
          _1250 = _1245 * _1248;
          _1251 = _1246 * _1248;
          if (!(_renderParams.z > 0.0f)) {
            if (!(_renderParams2.y > 0.0f)) {
              _1263 = (half)(saturate((half)(_278 + 0.15002441h)));
            } else {
              _1263 = _278;
            }
          } else {
            _1263 = _278;
          }
          _1264 = float(_1263);
          if (_1117 == 53) {
            _1280 = (((asfloat(_globalLightParams.z) * _1264) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
          } else {
            _1280 = _bevelParams.y;
          }
          _1281 = float(_308);
          _1282 = float(_309);
          _1283 = float(_310);
          _1284 = dot(float3(_1200, _1201, _1202), float3(_1249, _1250, _1251));
          _1285 = -0.0f - _1051;
          _1286 = -0.0f - _1052;
          _1287 = -0.0f - _1053;
          _1288 = dot(float3(_1200, _1201, _1202), float3(_1285, _1286, _1287));
          _1294 = cos(abs(asin(_1288) - asin(_1284)) * 0.5f);
          _1298 = _1249 - (_1284 * _1200);
          _1299 = _1250 - (_1284 * _1201);
          _1300 = _1251 - (_1284 * _1202);
          _1304 = _1285 - (_1288 * _1200);
          _1305 = _1286 - (_1288 * _1201);
          _1306 = _1287 - (_1288 * _1202);
          // [sem: invLength]
          _1313 = rsqrt((dot(float3(_1304, _1305, _1306), float3(_1304, _1305, _1306)) * dot(float3(_1298, _1299, _1300), float3(_1298, _1299, _1300))) + 0.0001f) * dot(float3(_1298, _1299, _1300), float3(_1304, _1305, _1306));
          _1323 = min(max(_1264, 0.09803922f), 1.0f);
          _1324 = _1323 * _1323;
          _1325 = _1324 * 0.5f;
          _1326 = _1324 * 2.0f;
          _1327 = _1288 + _1284;
          _1328 = _1327 - _1280;
          _1337 = 1.0f / ((1.19f / _1294) + (_1294 * 0.36f));
          _1342 = ((_1337 * (0.6f - (_1313 * 0.8f))) + 1.0f) * sqrt(saturate((_1313 * 0.5f) + 0.5f));
          _1348 = 1.0f - (sqrt(saturate(1.0f - (_1342 * _1342))) * _1294);
          _1349 = _1348 * _1348;
          _1353 = 0.9534794f - ((_1349 * _1349) * (_1348 * 0.9534794f));
          _1354 = _1337 * _1342;
          _1359 = (sqrt(1.0f - (_1354 * _1354)) * 0.5f) / _1294;
          _1360 = log2(_1281);
          _1361 = log2(_1282);
          _1362 = log2(_1283);
          _1374 = ((_1353 * _1353) * (exp2((((_1328 * _1328) * -0.5f) / (_1325 * _1325)) * 1.442695f) / (_1324 * 1.2533141f))) * exp2(-5.741926f - (_1313 * 5.265837f));
          _1378 = _1327 - (_1280 * 4.0f);
          _1388 = 1.0f - (_1294 * 0.5f);
          _1389 = _1388 * _1388;
          _1393 = (_1389 * _1389) * (0.9534794f - (_1294 * 0.4767397f));
          _1395 = 0.9534794f - _1393;
          _1396 = 0.8f / _1294;
          _1409 = (((_1395 * _1395) * (_1393 + 0.046520565f)) * (exp2((((_1378 * _1378) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1324 * 5.0132565f))) * exp2((_1313 * 24.525816f) + -24.208424f);
          _1419 = min(0.0f, (-0.0f - ((_1374 * exp2(_1360 * _1359)) + (_1409 * exp2(_1396 * _1360)))));
          _1420 = min(0.0f, (-0.0f - ((_1374 * exp2(_1361 * _1359)) + (_1409 * exp2(_1396 * _1361)))));
          _1421 = min(0.0f, (-0.0f - ((_1374 * exp2(_1362 * _1359)) + (_1409 * exp2(_1396 * _1362)))));
          _1430 = saturate(abs(dot(float3(_1249, _1250, _1251), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1439 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1360 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1442 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1445 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
          _1452 = min(0.99f, _1439.x);
          _1453 = min(0.99f, _1442.x);
          _1454 = min(0.99f, _1445.x);
          _1455 = min(0.99f, _1439.y);
          _1456 = min(0.99f, _1442.y);
          _1457 = min(0.99f, _1445.y);
          _1458 = _1452 * _1452;
          _1459 = _1453 * _1453;
          _1460 = _1454 * _1454;
          _1461 = _1455 * _1455;
          _1462 = _1456 * _1456;
          _1463 = _1457 * _1457;
          _1464 = _1461 * _1455;
          _1465 = _1462 * _1456;
          _1466 = _1463 * _1457;
          _1467 = 1.0f - _1458;
          _1468 = 1.0f - _1459;
          _1469 = 1.0f - _1460;
          _1479 = _1467 * _1467;
          _1480 = _1468 * _1468;
          _1481 = _1469 * _1469;
          _1482 = _1479 * _1467;
          _1483 = _1480 * _1468;
          _1484 = _1481 * _1469;
          _1492 = min(max(_1264, 0.18f), 0.6f);
          _1493 = _1492 * _1492;
          _1494 = _1493 * 0.25f;
          _1495 = _1493 * 4.0f;
          _1497 = (_1453 + _1452) + _1454;
          _1498 = _1452 / _1497;
          _1499 = _1453 / _1497;
          _1500 = _1454 / _1497;
          _1501 = dot(float3(_1493, _1494, _1495), float3(_1498, _1499, _1500));
          _1502 = _1501 * _1501;
          _1505 = asin(min(max(_1288, -1.0f), 1.0f)) + asin(min(max(_1284, -1.0f), 1.0f));
          _1506 = _1505 * 0.5f;
          _1507 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1498, _1499, _1500));
          _1517 = _1507 * _1507;
          _1540 = (_1456 + _1455) + _1457;
          _1544 = dot(float3(_1493, _1494, _1495), float3((_1455 / _1540), (_1456 / _1540), (_1457 / _1540)));
          _1548 = sqrt((_1544 * _1544) + (_1502 * 2.0f));
          _1566 = (_1544 * 3.0f) + (_1501 * 2.0f);
          _1573 = (((_1464 + _1455) * ((_1458 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1464) + _1455);
          _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1465) + _1456);
          _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1466) + _1457);
          _1584 = _1506 - (((_1517 * (((_1458 * 4.0f) * _1461) + (_1479 * 2.0f))) * (1.0f - ((_1461 * 2.0f) / _1479))) / _1482);
          _1591 = _1506 - (((_1517 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
          _1598 = _1506 - (((_1517 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
          _1626 = exp2((((_1505 * -0.25f) * _1506) / _1502) * 1.442695f) * 1.4f;
          _1627 = ((((((_1464 * _1458) / _1482) + ((_1455 * _1458) / _1467)) * 4.3982296f) * exp2((((_1584 * _1584) * -0.5f) / ((_1573 * _1573) + _1502)) * 1.442695f)) + ((((_1439.x + _1419) * 0.25f) - _1419) * 6.2831855f)) * _1626;
          _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1591 * _1591) * -0.5f) / ((_1574 * _1574) + _1502)) * 1.442695f)) + ((((_1442.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1626;
          _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1598 * _1598) * -0.5f) / ((_1575 * _1575) + _1502)) * 1.442695f)) + ((((_1445.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1626;
          _1630 = max(0.125f, _1198);
          _1644 = _1198;
          _1645 = _1199;
          _1646 = _1200;
          _1647 = _1201;
          _1648 = _1202;
          _1649 = _1117;
          _1650 = max(0.01f, ((_1630 * (_1281 - _1627)) + _1627));
          _1651 = max(0.01f, (lerp(_1628, _1282, _1630)));
          _1652 = max(0.01f, (lerp(_1629, _1283, _1630)));
        } else {
          _1188 = _1151;
          _1189 = _1152;
          _1190 = _713;
          _1191 = _714;
          _1192 = _715;
          if ((_1117 == 53) || ((_1117 & 126) == 66)) {
            _1198 = _1188;
            _1199 = _1189;
            _1200 = _1190;
            _1201 = _1191;
            _1202 = _1192;
            _1204 = __3__36__0__0__g_bentCone.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1211 = __3__36__0__0__g_bentCone.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1221 = __3__36__0__0__g_bentCone.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1231 = __3__36__0__0__g_bentCone.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_bentCone_load]
            _1244 = (((((_1211.x * _905) + (_1204.x * _904)) + (_1221.x * _906)) + (_1231.x * _907)) * 2.0f) + -1.0f;
            _1245 = (((((_1211.y * _905) + (_1204.y * _904)) + (_1221.y * _906)) + (_1231.y * _907)) * 2.0f) + -1.0f;
            _1246 = (((((_1211.z * _905) + (_1204.z * _904)) + (_1221.z * _906)) + (_1231.z * _907)) * 2.0f) + -1.0f;
            _1248 = rsqrt(dot(float3(_1244, _1245, _1246), float3(_1244, _1245, _1246)));  // [sem: invLength]
            _1249 = _1244 * _1248;
            _1250 = _1245 * _1248;
            _1251 = _1246 * _1248;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1263 = (half)(saturate((half)(_278 + 0.15002441h)));
              } else {
                _1263 = _278;
              }
            } else {
              _1263 = _278;
            }
            _1264 = float(_1263);
            if (_1117 == 53) {
              _1280 = (((asfloat(_globalLightParams.z) * _1264) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
            } else {
              _1280 = _bevelParams.y;
            }
            _1281 = float(_308);
            _1282 = float(_309);
            _1283 = float(_310);
            _1284 = dot(float3(_1200, _1201, _1202), float3(_1249, _1250, _1251));
            _1285 = -0.0f - _1051;
            _1286 = -0.0f - _1052;
            _1287 = -0.0f - _1053;
            _1288 = dot(float3(_1200, _1201, _1202), float3(_1285, _1286, _1287));
            _1294 = cos(abs(asin(_1288) - asin(_1284)) * 0.5f);
            _1298 = _1249 - (_1284 * _1200);
            _1299 = _1250 - (_1284 * _1201);
            _1300 = _1251 - (_1284 * _1202);
            _1304 = _1285 - (_1288 * _1200);
            _1305 = _1286 - (_1288 * _1201);
            _1306 = _1287 - (_1288 * _1202);
            // [sem: invLength]
            _1313 = rsqrt((dot(float3(_1304, _1305, _1306), float3(_1304, _1305, _1306)) * dot(float3(_1298, _1299, _1300), float3(_1298, _1299, _1300))) + 0.0001f) * dot(float3(_1298, _1299, _1300), float3(_1304, _1305, _1306));
            _1323 = min(max(_1264, 0.09803922f), 1.0f);
            _1324 = _1323 * _1323;
            _1325 = _1324 * 0.5f;
            _1326 = _1324 * 2.0f;
            _1327 = _1288 + _1284;
            _1328 = _1327 - _1280;
            _1337 = 1.0f / ((1.19f / _1294) + (_1294 * 0.36f));
            _1342 = ((_1337 * (0.6f - (_1313 * 0.8f))) + 1.0f) * sqrt(saturate((_1313 * 0.5f) + 0.5f));
            _1348 = 1.0f - (sqrt(saturate(1.0f - (_1342 * _1342))) * _1294);
            _1349 = _1348 * _1348;
            _1353 = 0.9534794f - ((_1349 * _1349) * (_1348 * 0.9534794f));
            _1354 = _1337 * _1342;
            _1359 = (sqrt(1.0f - (_1354 * _1354)) * 0.5f) / _1294;
            _1360 = log2(_1281);
            _1361 = log2(_1282);
            _1362 = log2(_1283);
            _1374 = ((_1353 * _1353) * (exp2((((_1328 * _1328) * -0.5f) / (_1325 * _1325)) * 1.442695f) / (_1324 * 1.2533141f))) * exp2(-5.741926f - (_1313 * 5.265837f));
            _1378 = _1327 - (_1280 * 4.0f);
            _1388 = 1.0f - (_1294 * 0.5f);
            _1389 = _1388 * _1388;
            _1393 = (_1389 * _1389) * (0.9534794f - (_1294 * 0.4767397f));
            _1395 = 0.9534794f - _1393;
            _1396 = 0.8f / _1294;
            _1409 = (((_1395 * _1395) * (_1393 + 0.046520565f)) * (exp2((((_1378 * _1378) * -0.5f) / (_1326 * _1326)) * 1.442695f) / (_1324 * 5.0132565f))) * exp2((_1313 * 24.525816f) + -24.208424f);
            _1419 = min(0.0f, (-0.0f - ((_1374 * exp2(_1360 * _1359)) + (_1409 * exp2(_1396 * _1360)))));
            _1420 = min(0.0f, (-0.0f - ((_1374 * exp2(_1361 * _1359)) + (_1409 * exp2(_1396 * _1361)))));
            _1421 = min(0.0f, (-0.0f - ((_1374 * exp2(_1362 * _1359)) + (_1409 * exp2(_1396 * _1362)))));
            _1430 = saturate(abs(dot(float3(_1249, _1250, _1251), float3(_1200, _1201, _1202))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1439 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1360 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1442 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1361 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1445 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1430, _1264, saturate(sqrt(exp2(_1362 * 1.5f)))), 0.0f);
            _1452 = min(0.99f, _1439.x);
            _1453 = min(0.99f, _1442.x);
            _1454 = min(0.99f, _1445.x);
            _1455 = min(0.99f, _1439.y);
            _1456 = min(0.99f, _1442.y);
            _1457 = min(0.99f, _1445.y);
            _1458 = _1452 * _1452;
            _1459 = _1453 * _1453;
            _1460 = _1454 * _1454;
            _1461 = _1455 * _1455;
            _1462 = _1456 * _1456;
            _1463 = _1457 * _1457;
            _1464 = _1461 * _1455;
            _1465 = _1462 * _1456;
            _1466 = _1463 * _1457;
            _1467 = 1.0f - _1458;
            _1468 = 1.0f - _1459;
            _1469 = 1.0f - _1460;
            _1479 = _1467 * _1467;
            _1480 = _1468 * _1468;
            _1481 = _1469 * _1469;
            _1482 = _1479 * _1467;
            _1483 = _1480 * _1468;
            _1484 = _1481 * _1469;
            _1492 = min(max(_1264, 0.18f), 0.6f);
            _1493 = _1492 * _1492;
            _1494 = _1493 * 0.25f;
            _1495 = _1493 * 4.0f;
            _1497 = (_1453 + _1452) + _1454;
            _1498 = _1452 / _1497;
            _1499 = _1453 / _1497;
            _1500 = _1454 / _1497;
            _1501 = dot(float3(_1493, _1494, _1495), float3(_1498, _1499, _1500));
            _1502 = _1501 * _1501;
            _1505 = asin(min(max(_1288, -1.0f), 1.0f)) + asin(min(max(_1284, -1.0f), 1.0f));
            _1506 = _1505 * 0.5f;
            _1507 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1498, _1499, _1500));
            _1517 = _1507 * _1507;
            _1540 = (_1456 + _1455) + _1457;
            _1544 = dot(float3(_1493, _1494, _1495), float3((_1455 / _1540), (_1456 / _1540), (_1457 / _1540)));
            _1548 = sqrt((_1544 * _1544) + (_1502 * 2.0f));
            _1566 = (_1544 * 3.0f) + (_1501 * 2.0f);
            _1573 = (((_1464 + _1455) * ((_1458 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1464) + _1455);
            _1574 = (((_1465 + _1456) * ((_1459 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1465) + _1456);
            _1575 = (((_1466 + _1457) * ((_1460 * 0.7f) + 1.0f)) * _1548) / ((_1566 * _1466) + _1457);
            _1584 = _1506 - (((_1517 * (((_1458 * 4.0f) * _1461) + (_1479 * 2.0f))) * (1.0f - ((_1461 * 2.0f) / _1479))) / _1482);
            _1591 = _1506 - (((_1517 * (((_1459 * 4.0f) * _1462) + (_1480 * 2.0f))) * (1.0f - ((_1462 * 2.0f) / _1480))) / _1483);
            _1598 = _1506 - (((_1517 * (((_1460 * 4.0f) * _1463) + (_1481 * 2.0f))) * (1.0f - ((_1463 * 2.0f) / _1481))) / _1484);
            _1626 = exp2((((_1505 * -0.25f) * _1506) / _1502) * 1.442695f) * 1.4f;
            _1627 = ((((((_1464 * _1458) / _1482) + ((_1455 * _1458) / _1467)) * 4.3982296f) * exp2((((_1584 * _1584) * -0.5f) / ((_1573 * _1573) + _1502)) * 1.442695f)) + ((((_1439.x + _1419) * 0.25f) - _1419) * 6.2831855f)) * _1626;
            _1628 = ((((((_1465 * _1459) / _1483) + ((_1456 * _1459) / _1468)) * 4.3982296f) * exp2((((_1591 * _1591) * -0.5f) / ((_1574 * _1574) + _1502)) * 1.442695f)) + ((((_1442.x + _1420) * 0.25f) - _1420) * 6.2831855f)) * _1626;
            _1629 = ((((((_1466 * _1460) / _1484) + ((_1457 * _1460) / _1469)) * 4.3982296f) * exp2((((_1598 * _1598) * -0.5f) / ((_1575 * _1575) + _1502)) * 1.442695f)) + ((((_1445.x + _1421) * 0.25f) - _1421) * 6.2831855f)) * _1626;
            _1630 = max(0.125f, _1198);
            _1644 = _1198;
            _1645 = _1199;
            _1646 = _1200;
            _1647 = _1201;
            _1648 = _1202;
            _1649 = _1117;
            _1650 = max(0.01f, ((_1630 * (_1281 - _1627)) + _1627));
            _1651 = max(0.01f, (lerp(_1628, _1282, _1630)));
            _1652 = max(0.01f, (lerp(_1629, _1283, _1630)));
          } else {
            _1644 = _1188;
            _1645 = _1189;
            _1646 = _1190;
            _1647 = _1191;
            _1648 = _1192;
            _1649 = _1117;
            _1650 = 0.0f;
            _1651 = 0.0f;
            _1652 = 0.0f;
          }
        }
      }
    }
    _1659 = -0.0f - min(0.0f, (-0.0f - ((((float(_909.x) * _904) + (float(_920.x) * _905)) + (float(_934.x) * _906)) + (float(_947.x) * _907))));
    _1660 = -0.0f - min(0.0f, (-0.0f - ((((float(_909.y) * _904) + (float(_920.y) * _905)) + (float(_934.y) * _906)) + (float(_947.y) * _907))));
    _1661 = -0.0f - min(0.0f, (-0.0f - ((((float(_909.z) * _904) + (float(_920.z) * _905)) + (float(_934.z) * _906)) + (float(_947.z) * _907))));
    half2 _1663 = __3__36__0__0__g_sceneAO.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1670 = __3__36__0__0__g_sceneAO.Load(int3(_919, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1679 = __3__36__0__0__g_sceneAO.Load(int3(_525, _933, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1688 = __3__36__0__0__g_sceneAO.Load(int3(_919, _933, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1695 = (((float(_1670.x) * _905) + (float(_1663.x) * _904)) + (float(_1679.x) * _906)) + (float(_1688.x) * _907);
    if ((uint)_1649 > (uint)11) {
      _1702 = ((uint)_1649 < (uint)19);
      if (!((uint)_1649 < (uint)20)) {
        _1705 = _1702;
        _1708 = _1705;
        _1709 = (_1649 == 107);
      } else {
        _1708 = _1702;
        _1709 = true;
      }
    } else {
      if (!((uint)_1649 > (uint)10)) {
        _1705 = false;
        _1708 = _1705;
        _1709 = (_1649 == 107);
      } else {
        _1708 = false;
        _1709 = true;
      }
    }
    _1714 = (_1649 == 65);
    _1715 = _1714 || (_1708 || ((_1649 == 96) || _1709));
    _1718 = select(_1715, float(_1645), 0.0f);
    _1720 = ((uint)(_1649 & 24) > (uint)23);
    if (_1720) {
      _1722 = (_1649 == 29);
      if (_1722) {
        _1727 = float(saturate(_278));
      } else {
        _1727 = 0.0f;
      }
      _1729 = (uint)((half)(_277 * 255.0h));
      if (_186) {
        _1738 = select(((_1729 & 128) != 0), 1.0f, 0.0f);
        _1739 = (((float)((uint)((uint)(_1729 & 127)))) * 0.007874016f);
      } else {
        _1738 = 0.0f;
        _1739 = 0.0f;
      }
      _1740 = half(_1739);
      _1744 = (_1740 > 0.99902344h);
      _1749 = _1740;
      _1750 = (half)(select(((_1649 == 24) || _1722), 0.010002136f, _278));
      _1751 = (half)(select(_1744, 1.0f, _308));
      _1752 = (half)(select(_1744, 1.0f, _309));
      _1753 = (half)(select(_1744, 1.0f, _310));
      _1754 = _1738;
      _1755 = _1727;
    } else {
      _1749 = (half)(select(_1715, 0.0f, _1645));
      _1750 = _278;
      _1751 = _308;
      _1752 = _309;
      _1753 = _310;
      _1754 = 0.0f;
      _1755 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1751), float(_1752), float(_1753));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1751 = half(_rndx_fscColor.x);
      _1752 = half(_rndx_fscColor.y);
      _1753 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1756 = _1649 & -2;
    _1757 = (_1756 == 66);
    _1758 = (_1649 == 53);
    _1759 = _1758 || _1757;
    _1760 = -0.0f - _1051;
    _1761 = -0.0f - _1052;
    _1762 = -0.0f - _1053;
    _1763 = dot(float3(_1760, _1761, _1762), float3(_713, _714, _715));
    if (_1759) {
      _1767 = abs(_1763);
    } else {
      _1767 = _1763;
    }
    _1768 = saturate(_1767);  // [sem: _1767_sat]
    _1769 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1770 = (_1769 == 0);
    if (_1770) {
      if ((uint)_118 > (uint)51) {
        if (!(((_116.x & 125) == 105) || ((uint)_118 < (uint)68))) {
          _1790 = (_118 == 98);
        } else {
          _1790 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              _1790 = (_118 == 98);
            } else {
              _1790 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              _1790 = (_118 == 98);
            } else {
              _1790 = true;
            }
          }
        } else {
          _1790 = (_118 == 98);
        }
      }
    } else {
      _1790 = true;
    }
    [branch]
    if (_1720) {
      _1799 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1799 = _113.x;
    }
    _1827 = mad((_projToPrevProj[3].z), _1799, mad((_projToPrevProj[3].y), _1009, ((_projToPrevProj[3].x) * _1007))) + (_projToPrevProj[3].w);
    if (_1790) {
      _1834 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1840 = (_1834.x * 2.0f);
      _1841 = (_1834.y * 2.0f);
    } else {
      _1840 = (((mad((_projToPrevProj[0].z), _1799, mad((_projToPrevProj[0].y), _1009, ((_projToPrevProj[0].x) * _1007))) + (_projToPrevProj[0].w)) / _1827) - _1007);
      _1841 = (((mad((_projToPrevProj[1].z), _1799, mad((_projToPrevProj[1].y), _1009, ((_projToPrevProj[1].x) * _1007))) + (_projToPrevProj[1].w)) / _1827) - _1009);
    }
    _1843 = _nearFarProj.x / max(1e-07f, _1799);
    _1846 = (_1840 * 0.5f) + _110;
    _1847 = _111 - (_1841 * 0.5f);
    _1855 = select((((_1846 < 0.0f) || (_1846 > 1.0f)) || ((_1847 < 0.0f) || (_1847 > 1.0f))), 1.0f, 0.0f);
    _1861 = (_bufferSizeAndInvSize.x * _1846) + -0.5f;
    _1862 = (_bufferSizeAndInvSize.y * _1847) + -0.5f;
    _1865 = (int)(floor(_1861));
    _1866 = (int)(floor(_1862));
    _1867 = (float)((int)(_1865));
    _1868 = (float)((int)(_1866));
    _1873 = (_1867 + 0.5f) * _bufferSizeAndInvSize.z;
    _1874 = (_1868 + 0.5f) * _bufferSizeAndInvSize.w;
    _1876 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1873, _1874));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1899 = mad(((uint)((uint)(_1876.w)) >> 24), 16777216, mad(((uint)((uint)(_1876.z)) >> 24), 65536, mad(((uint)((uint)(_1876.y)) >> 24), 256, ((uint)((uint)(_1876.x)) >> 24))));
    if (_1770) {
      if ((uint)_118 > (uint)51) {
        if (!((_118 == 98) || (((_116.x & 125) == 105) || ((uint)_118 < (uint)68)))) {
          _1929 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1929 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              _1929 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1929 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              _1929 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1929 = 0.0f;
            }
          }
        } else {
          _1929 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1929 = 0.0f;
    }
    _1937 = _screenPercentage.x * 2.0f;
    _1938 = _1937 * abs(_110 + -0.5f);
    _1939 = _screenPercentage.y * 2.0f;
    _1940 = _1939 * abs(_111 + -0.5f);
    _1944 = sqrt(dot(float2(_1938, _1940), float2(_1938, _1940)) + 1.0f) * _1843;
    _1961 = _1937 * abs(_1846 + -0.5f);
    _1962 = _1939 * abs(_1847 + -0.5f);
    _1965 = sqrt(dot(float2(_1961, _1962), float2(_1961, _1962)) + 1.0f);
    _1980 = _629 || ((uint)((int)(_1649) + (int)(-97)) < (uint)2);
    _1982 = _1843 * _1843;
    _1984 = (_1982 * select(_1980, 0.5f, 0.2f)) + 1.0f;
    _1988 = ((uint)((int)(_1649) + (int)(-52)) < (uint)16);
    if (_1988) {
      _2007 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2007 = 50.0f;
    }
    _2013 = select(_1988, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1843 + -1.0f))));
    _2018 = max(0.0f, (abs(_1944 - (_1965 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1876.x & 16777215)))) * 5.960465e-08f))) - _1929))) - _2013));
    _2019 = max(0.0f, (abs(_1944 - (_1965 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1876.y & 16777215)))) * 5.960465e-08f))) - _1929))) - _2013));
    _2020 = max(0.0f, (abs(_1944 - (_1965 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1876.z & 16777215)))) * 5.960465e-08f))) - _1929))) - _2013));
    _2021 = max(0.0f, (abs(_1944 - (_1965 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1876.w & 16777215)))) * 5.960465e-08f))) - _1929))) - _2013));
    _2022 = _2018 * _2018;
    _2023 = _2019 * _2019;
    _2024 = _2020 * _2020;
    _2025 = _2021 * _2021;
    _2027 = (-1.442695f / ((_1982 * 0.1f) + 1.0f)) * select(_1980, 0.2f, _2007);
    _2040 = select((_2022 > _1984), 0.0f, exp2(_2027 * _2022));
    _2041 = select((_2023 > _1984), 0.0f, exp2(_2023 * _2027));
    _2042 = select((_2024 > _1984), 0.0f, exp2(_2024 * _2027));
    _2043 = select((_2025 > _1984), 0.0f, exp2(_2025 * _2027));
    if (!_1720) {
      _2045 = _1899 & 127;
      _2046 = _1899 & 32512;
      _2047 = _1899 & 8323072;
      _2048 = _1899 & 2130706432;
      _2070 = ((uint)((int)(_2045) + (int)(-52)) < (uint)16);
      _2072 = ((uint)((uint)(_1899)) >> 8) & 127;
      _2074 = ((uint)((int)(_2072) + (int)(-52)) < (uint)16);
      _2076 = ((uint)((uint)(_1899)) >> 16) & 127;
      _2078 = ((uint)((int)(_2076) + (int)(-52)) < (uint)16);
      _2080 = ((uint)((uint)(_1899)) >> 24) & 127;
      _2082 = ((uint)((int)(_2080) + (int)(-52)) < (uint)16);
      _2095 = ((uint)((int)(_118) + (int)(-52)) < (uint)16);
      _2097 = (_1769 != 0) || _2095;
      _2106 = (_1649 == 6);
      _2128 = ((uint)((int)(_1649) + (int)(-105)) < (uint)3);
      _2178 = (_2040 * ((float)((bool)((_657 || ((_2045 != 53) && ((_1899 & 126) != 66))) && (!((_2097 ^ (((_1899 & 128) != 0) || _2070)) || ((_2106 ^ (_2045 == 6)) || ((_2095 ^ _2070) || (_2128 ^ ((_2045 == 107) || ((uint)((int)(_2045) + (int)(-105)) < (uint)2)))))))))));
      _2179 = (_2041 * ((float)((bool)((_657 || ((_2046 != 13568) && ((_1899 & 32256) != 16896))) && (!((_2097 ^ (((_1899 & 32768) != 0) || _2074)) || ((_2106 ^ (_2046 == 1536)) || ((_2095 ^ _2074) || (_2128 ^ (((_1899 & 32000) == 26880) || (_2046 == 27136)))))))))));
      _2180 = (_2042 * ((float)((bool)((_657 || ((_2047 != 3473408) && ((_1899 & 8257536) != 4325376))) && (!((_2097 ^ (((_1899 & 8388608) != 0) || _2078)) || ((_2106 ^ (_2047 == 393216)) || ((_2095 ^ _2078) || (_2128 ^ (((_1899 & 8192000) == 6881280) || (_2047 == 6946816)))))))))));
      _2181 = (_2043 * ((float)((bool)((_657 || ((_2048 != 889192448) && ((_1899 & 2113929216) != 1107296256))) && (!((_2097 ^ (((int)_1899 < (int)0) || _2082)) || ((_2106 ^ (_2048 == 100663296)) || ((_2095 ^ _2082) || (_2128 ^ (((_1899 & 2097152000) == 1761607680) || (_2048 == 1778384896)))))))))));
      _2182 = ((int)(uint)((int)(((uint)((int)(_2080) + (int)(-12)) < (uint)9) || (((uint)((int)(_2076) + (int)(-12)) < (uint)9) || (((uint)((int)(_2045) + (int)(-12)) < (uint)9) || ((uint)((int)(_2072) + (int)(-12)) < (uint)9))))));
    } else {
      _2178 = _2040;
      _2179 = _2041;
      _2180 = _2042;
      _2181 = _2043;
      _2182 = 0;
    }
    _2184 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1873, _1874));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2203 = min(1.0f, ((((float)((uint)((uint)(_2184.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2204 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2205 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2207 = rsqrt(dot(float3(_2203, _2204, _2205), float3(_2203, _2204, _2205)));  // [sem: invLength]
    _2212 = saturate(dot(float3(_713, _714, _715), float3((_2207 * _2203), (_2207 * _2204), (_2207 * _2205))));  // [sem: expr_sat]
    _2227 = min(1.0f, ((((float)((uint)((uint)(_2184.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2228 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2229 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2231 = rsqrt(dot(float3(_2227, _2228, _2229), float3(_2227, _2228, _2229)));  // [sem: invLength]
    _2236 = saturate(dot(float3(_713, _714, _715), float3((_2231 * _2227), (_2231 * _2228), (_2231 * _2229))));  // [sem: expr_sat]
    _2251 = min(1.0f, ((((float)((uint)((uint)(_2184.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2252 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2253 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2255 = rsqrt(dot(float3(_2251, _2252, _2253), float3(_2251, _2252, _2253)));  // [sem: invLength]
    _2260 = saturate(dot(float3(_713, _714, _715), float3((_2255 * _2251), (_2255 * _2252), (_2255 * _2253))));  // [sem: expr_sat]
    _2275 = min(1.0f, ((((float)((uint)((uint)(_2184.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2276 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2277 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2184.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2279 = rsqrt(dot(float3(_2275, _2276, _2277), float3(_2275, _2276, _2277)));  // [sem: invLength]
    _2284 = saturate(dot(float3(_713, _714, _715), float3((_2279 * _2275), (_2279 * _2276), (_2279 * _2277))));  // [sem: expr_sat]
    _2287 = select((_1758 || (_1757 || _1980)), 0.01f, 1.0f);
    _2304 = _1861 - _1867;
    _2305 = _1862 - _1868;
    _2306 = 1.0f - _2304;
    _2307 = 1.0f - _2305;
    _2312 = (_2306 * _2305) * _2178;
    _2314 = (_2305 * _2304) * _2179;
    _2316 = (_2307 * _2304) * _2180;
    _2318 = (_2307 * _2306) * _2181;
    _2320 = saturate(select(_1720, 1.0f, (pow(_2260, _2287))) * _2312);  // [sem: expr_sat]
    _2321 = saturate(select(_1720, 1.0f, (pow(_2284, _2287))) * _2314);  // [sem: expr_sat]
    _2322 = saturate(select(_1720, 1.0f, (pow(_2236, _2287))) * _2316);  // [sem: expr_sat]
    _2323 = saturate(select(_1720, 1.0f, (pow(_2212, _2287))) * _2318);  // [sem: expr_sat]
    _2326 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2327 = WaveReadLaneFirst(_2326);
    [branch]
    if (!(_2327 == 0)) {
      _2335 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _2337 = (uint)((uint)(_2335)) >> 2;
      if (!(_2335 == 0)) {
        _2345 = max((saturate(dot(float3(_1659, _1660, _1661), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1855);
        _2346 = _2337;
      } else {
        _2345 = _1855;
        _2346 = _2337;
      }
    } else {
      _2345 = _1855;
      _2346 = 0;
    }
    // [sem: expr_sat]
    _2356 = saturate(max(_2345, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _2357 = (uint)((uint)(_1866)) + (uint)(1);
    half4 _2359 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1865, _2357, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2364 = (uint)((uint)(_1865)) + (uint)(1);
    half4 _2365 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2364, _2357, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2370 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2364, _1866, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2375 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1865, _1866, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2380 = dot(float4(_2320, _2321, _2322, _2323), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2389 = saturate(dot(float4(_2320, _2321, _2322, _2323), float4(float(_2359.w), float(_2365.w), float(_2370.w), float(_2375.w))) * (1.0f / max(1.0f, _2380)));
    _2394 = sqrt((_1841 * _1841) + (_1840 * _1840)) * 50.0f;
    if (_1988) {
      _2403 = saturate(1.0f - _2394);  // [sem: expr_sat]
    } else {
      _2403 = (1.0f - (saturate(_2394) * 0.5f));  // [sem: expr_sat]
    }
    _2407 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _2410 = min(31.0f, ((_2403 * 15.0f) * _2407));
    _2411 = (_1649 == 29);
    if (_2411) {
      _2415 = min(2.0f, _2410);
    } else {
      _2415 = _2410;
    }
    _2416 = (_1649 == 24);
    _2417 = select(_2416, 1.0f, _2389);
    _2419 = (_2417 * _2417) * 4.0f;
    _2422 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2427 = saturate(_2422.w);  // [sem: expr_sat]
    _2429 = 1.0f / max(1e-06f, _2380);
    _2431 = _2429 * _2320;
    _2432 = _2429 * _2321;
    _2433 = _2429 * _2322;
    _2434 = _2429 * _2323;
    if (!((_2429 * _2380) == 0.0f)) {
      _2447 = saturate(saturate(max(_2356, (1.0f / ((saturate(_2419) * _2415) + 1.0f))) + _renderParams.z));  // [sem: expr_sat]
    } else {
      _2447 = 1.0f;  // [sem: expr_sat]
    }
    _2489 = 1.0f / _exposure4.x;
    _2506 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2434 * float(_2375.x)) + ((_2433 * float(_2370.x)) + ((_2431 * float(_2359.x)) + (_2432 * float(_2365.x))))))) * _exposure4.y)))));
    _2507 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2434 * float(_2375.y)) + ((_2433 * float(_2370.y)) + ((_2431 * float(_2359.y)) + (_2432 * float(_2365.y))))))) * _exposure4.y)))));
    _2508 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2434 * float(_2375.z)) + ((_2433 * float(_2370.z)) + ((_2431 * float(_2359.z)) + (_2432 * float(_2365.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1757) {
        _2539 = _2506;
        _2540 = _2507;
        _2541 = _2508;
        _2542 = _2447;
        _2546 = _2539;
        _2547 = _2540;
        _2548 = _2541;
        _2549 = _2542;
        _2550 = saturate(_2389 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1758) {
          _2513 = dot(float3(_2506, _2507, _2508), float3(0.212671f, 0.71516f, 0.072169f));
          _2529 = ((min(_2513, _2422.y) / max(1e-06f, _2513)) * _2427) + saturate(1.0f - _2427);
          _2534 = saturate(((_2427 * 0.5f) * saturate(((_2422.x - _2513) * 2.0f) / max(1e-06f, _2422.x))) + _2447);  // [sem: expr_sat]
          _2535 = (_2529 * _2506);
          _2536 = (_2529 * _2507);
          _2537 = (_2529 * _2508);
        } else {
          _2534 = _2447;  // [sem: expr_sat]
          _2535 = _2506;
          _2536 = _2507;
          _2537 = _2508;
        }
        if (!_2416) {
          _2539 = _2535;
          _2540 = _2536;
          _2541 = _2537;
          _2542 = _2534;
          _2546 = _2539;
          _2547 = _2540;
          _2548 = _2541;
          _2549 = _2542;
          _2550 = saturate(_2389 + 0.0625f);  // [sem: expr_sat]
        } else {
          _2546 = _2535;
          _2547 = _2536;
          _2548 = _2537;
          _2549 = _2534;
          _2550 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _2534 = _2447;  // [sem: expr_sat]
      _2535 = _2506;
      _2536 = _2507;
      _2537 = _2508;
      if (!_2416) {
        _2539 = _2535;
        _2540 = _2536;
        _2541 = _2537;
        _2542 = _2534;
        _2546 = _2539;
        _2547 = _2540;
        _2548 = _2541;
        _2549 = _2542;
        _2550 = saturate(_2389 + 0.0625f);  // [sem: expr_sat]
      } else {
        _2546 = _2535;
        _2547 = _2536;
        _2548 = _2537;
        _2549 = _2534;
        _2550 = 0.0f;  // [sem: expr_sat]
      }
    }
    _2557 = (_2549 * (_1659 - _2546)) + _2546;
    _2558 = (_2549 * (_1660 - _2547)) + _2547;
    _2559 = (_2549 * (_1661 - _2548)) + _2548;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_2557)), (half)(half(_2558)), (half)(half(_2559)), (half)(half(_2550)));
    _2566 = float(_1751);
    _2567 = float(_1752);
    _2568 = float(_1753);
    if (_1649 == 52) {
      _2575 = saturate(((_2567 + _2566) + _2568) * 1.2f);  // [sem: expr_sat]
    } else {
      _2575 = 1.0f;  // [sem: expr_sat]
    }
    _2576 = float(_1749);
    _2582 = (0.7f / min(max(max(max(_2566, _2567), _2568), 0.01f), 0.7f)) * _2575;
    _2592 = (((_2582 * _2566) + -0.04f) * _2576) + 0.04f;
    _2593 = (((_2582 * _2567) + -0.04f) * _2576) + 0.04f;
    _2594 = (((_2582 * _2568) + -0.04f) * _2576) + 0.04f;
    _2595 = select(_1720, 1.0f, ((((float(_1670.y) * _905) + (float(_1663.y) * _904)) + (float(_1679.y) * _906)) + (float(_1688.y) * _907)));
    if (!_1720) {
      _2600 = saturate(1.0f - _1695);  // [sem: expr_sat]
    } else {
      _2600 = 1.0f;  // [sem: expr_sat]
    }
    _2601 = (_2182 != 0);
    _2604 = (_1649 == 98) || (_1756 == 96);
    if (!_2604) {
      bool __branch_chain_2605;
      if ((uint)((int)(_1649) + (int)(-105)) < (uint)2) {
        _2612 = _186;
        __branch_chain_2605 = true;
      } else {
        if (!((uint)((int)(_1649) + (int)(-11)) < (uint)9)) {
          _2612 = false;
          __branch_chain_2605 = true;
        } else {
          _2655 = 0.0h;
          _2656 = _1649;
          _2657 = 0.0f;
          _2658 = 0.0f;
          _2659 = 0.0f;
          __branch_chain_2605 = false;
        }
      }
      if (__branch_chain_2605) {
        _2614 = (_1649 == 107) || _2612;
        _2617 = select(_2614, 0.0f, _1749);
        if (_2614 || (!_1714)) {
          if (!(_1649 == 33)) {
            if (_1649 == 54) {
              if (!((((int)((uint)((_1073 * 255.0f) + 0.5f))) & 112) == 0)) {
                _2640 = (uint)((_1073 * 255.0f) + 0.5f);
                _2642 = ((uint)((uint)(_2640)) >> 4) & 7;
                if (!(_2642 == 0)) {
                  _2649 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2642) + (int)(1)))];
                  _2655 = _2617;
                  _2656 = _1649;
                  _2657 = min((1.0f - _2649.y), _2649.x);
                  _2658 = (((float)((uint)((uint)(_2640 & 15)))) * 0.06666667f);
                  _2659 = _2649.x;
                } else {
                  _2655 = _2617;
                  _2656 = _1649;
                  _2657 = 0.0f;
                  _2658 = 0.0f;
                  _2659 = 0.0f;
                }
              } else {
                _2655 = _2617;
                _2656 = 52;
                _2657 = 0.0f;
                _2658 = 0.0f;
                _2659 = 0.0f;
              }
            } else {
              if (_1649 == 55) {
                _2655 = _2617;
                _2656 = select(((((int)((uint)((_1073 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2657 = 0.0f;
                _2658 = 0.0f;
                _2659 = 0.0f;
              } else {
                _2655 = _2617;
                _2656 = _1649;
                _2657 = 0.0f;
                _2658 = 0.0f;
                _2659 = 0.0f;
              }
            }
          } else {
            _2640 = (uint)((_1073 * 255.0f) + 0.5f);
            _2642 = ((uint)((uint)(_2640)) >> 4) & 7;
            if (!(_2642 == 0)) {
              _2649 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2642) + (int)(1)))];
              _2655 = _2617;
              _2656 = _1649;
              _2657 = min((1.0f - _2649.y), _2649.x);
              _2658 = (((float)((uint)((uint)(_2640 & 15)))) * 0.06666667f);
              _2659 = _2649.x;
            } else {
              _2655 = _2617;
              _2656 = _1649;
              _2657 = 0.0f;
              _2658 = 0.0f;
              _2659 = 0.0f;
            }
          }
        } else {
          _2655 = 0.0h;
          _2656 = 65;
          _2657 = 0.0f;
          _2658 = 0.0f;
          _2659 = 0.0f;
        }
      }
    } else {
      _2655 = 0.0h;
      _2656 = _1649;
      _2657 = 0.0f;
      _2658 = 0.0f;
      _2659 = 0.0f;
    }
    _2661 = dot(float3(_1051, _1052, _1053), float3(_713, _714, _715)) * 2.0f;
    _2665 = _1051 - (_2661 * _713);
    _2666 = _1052 - (_2661 * _714);
    _2667 = _1053 - (_2661 * _715);
    _2673 = (_1048 * _1048) + (_1046 * _1046);
    _2676 = sqrt(_2673 + (_1047 * _1047)) * 2.0f;
    [branch]
    if (_1750 < 0.099975586h) {
      _2685 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _2685 = min(1000.0f, _2676);
    }
    _2686 = float(_1750);
    _2689 = select((_2686 < 0.8f), _2685, 0.0f) * rsqrt(dot(float3(_2665, _2666, _2667), float3(_2665, _2666, _2667)));
    _2690 = _2689 * _2665;
    _2691 = _2689 * _2666;
    _2692 = _2689 * _2667;
    _2697 = dot(float3(_2690, _2691, _2692), float3((-0.0f - _713), (-0.0f - _714), (-0.0f - _715))) * 2.0f;
    _2702 = (_2690 + _1046) + (_2697 * _713);
    _2704 = (_2691 + _1047) + (_2697 * _714);
    _2706 = (_2692 + _1048) + (_2697 * _715);
    _2730 = mad((_viewProjRelative[0].z), _2706, mad((_viewProjRelative[0].y), _2704, (_2702 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w);
    _2734 = mad((_viewProjRelative[1].z), _2706, mad((_viewProjRelative[1].y), _2704, (_2702 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w);
    _2738 = mad((_viewProjRelative[2].z), _2706, mad((_viewProjRelative[2].y), _2704, (_2702 * (_viewProjRelative[2].x)))) + (_viewProjRelative[2].w);
    _2742 = mad((_viewProjRelative[3].z), _2706, mad((_viewProjRelative[3].y), _2704, (_2702 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
    _2772 = mad((_projToPrevProj[3].w), _2742, mad((_projToPrevProj[3].z), _2738, mad((_projToPrevProj[3].y), _2734, ((_projToPrevProj[3].x) * _2730))));
    _2788 = mad((_projToPrevProj[3].z), _113.x, mad((_projToPrevProj[3].y), _1009, ((_projToPrevProj[3].x) * _1007))) + (_projToPrevProj[3].w);
    _2791 = ((mad((_projToPrevProj[0].z), _113.x, mad((_projToPrevProj[0].y), _1009, ((_projToPrevProj[0].x) * _1007))) + (_projToPrevProj[0].w)) / _2788) - _1007;
    _2792 = ((mad((_projToPrevProj[1].z), _113.x, mad((_projToPrevProj[1].y), _1009, ((_projToPrevProj[1].x) * _1007))) + (_projToPrevProj[1].w)) / _2788) - _1009;
    _2793 = ((mad((_projToPrevProj[0].w), _2742, mad((_projToPrevProj[0].z), _2738, mad((_projToPrevProj[0].y), _2734, ((_projToPrevProj[0].x) * _2730)))) / _2772) - (_2730 / _2742)) - _2791;
    _2794 = ((mad((_projToPrevProj[1].w), _2742, mad((_projToPrevProj[1].z), _2738, mad((_projToPrevProj[1].y), _2734, ((_projToPrevProj[1].x) * _2730)))) / _2772) - (_2734 / _2742)) - _2792;
    _2803 = _2656 & -2;
    _2806 = (_2656 == 29);
    _2808 = select((_2806 || ((_2803 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2595);
    _2812 = float(_2655);
    _2817 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2843 = saturate(saturate(1.0f - (((_2812 * _122) / max(0.001f, _1768)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2817 * 0.075f)) + max(0.02f, _2686)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2812) * 0.75f)));
    if (_2656 == 64) {
      _2852 = ((saturate(_122 * 0.25f) * (_2843 + -0.39990234f)) + 0.39990234f);
    } else {
      _2852 = _2843;
    }
    _2854 = (_2817 * 16.0f) + 16.0f;
    _2860 = select((_2817 > 1.0f), 0.0f, saturate((1.0f / _2854) * (_122 - _2854)));
    if (_2656 == 105) {
      _2871 = 1.0f;
      _2875 = select((_2656 == 65), 0.0f, _2871);
    } else {
      if (!((uint)(_2656 & 24) > (uint)23)) {
        _2871 = select((_2656 == 107), 1.0f, ((_2860 + _2852) - (_2860 * _2852)));
        _2875 = select((_2656 == 65), 0.0f, _2871);
      } else {
        _2875 = 0.0f;
      }
    }
    _2881 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2885 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2875) * _2881)) * saturate(sqrt((_2794 * _2794) + (_2793 * _2793)));
    if ((uint)_2656 > (uint)51) {
      if ((uint)_2656 < (uint)68) {
        if (_2656 == 66) {
          _2902 = (half)(max(0.099975586h, _1750));
          _2905 = _2902;
          _2906 = (half)(max(0.89990234h, _1750));
        } else {
          _2897 = max(0.099975586h, _1750);
          if ((_2656 == 53) || (_2803 == 66)) {
            _2902 = _2897;
            _2905 = _2902;
            _2906 = (half)(max(0.89990234h, _1750));
          } else {
            _2905 = _2897;
            _2906 = _2897;
          }
        }
      } else {
        _2891 = max(0.099975586h, _1750);
        _2905 = _2891;
        _2906 = _2891;
      }
    } else {
      _2897 = max(0.099975586h, _1750);
      if ((_2656 == 53) || (_2803 == 66)) {
        _2902 = _2897;
        _2905 = _2902;
        _2906 = (half)(max(0.89990234h, _1750));
      } else {
        _2905 = _2897;
        _2906 = _2897;
      }
    }
    _2907 = float(_2906);
    _2908 = _2907 * _2907;
    _2909 = _2908 * _2908;
    _2922 = (((_2909 * _2260) - _2260) * _2260) + 1.0f;
    _2923 = (((_2909 * _2284) - _2284) * _2284) + 1.0f;
    _2924 = (((_2909 * _2236) - _2236) * _2236) + 1.0f;
    _2925 = (((_2909 * _2212) - _2212) * _2212) + 1.0f;
    _2965 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2364, _2357, 0))).x) * saturate(_2314)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1865, _2357, 0))).x) * saturate(_2312))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2364, _1866, 0))).x) * saturate(_2316))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1865, _1866, 0))).x) * saturate(_2318));
    _2970 = saturate(select(_2806, 1.0f, saturate((_2909 / (_2922 * _2922)) * _2260)) * _2312);  // [sem: expr_sat]
    _2971 = saturate(select(_2806, 1.0f, saturate((_2909 / (_2923 * _2923)) * _2284)) * _2314);  // [sem: expr_sat]
    _2972 = saturate(select(_2806, 1.0f, saturate((_2909 / (_2924 * _2924)) * _2236)) * _2316);  // [sem: expr_sat]
    _2973 = saturate(select(_2806, 1.0f, saturate((_2909 / (_2925 * _2925)) * _2212)) * _2318);  // [sem: expr_sat]
    _2974 = float(_2905);
    _2982 = exp2(log2(saturate(max(((1.0f - _2974) * 0.75f), (1.0f - _1768)))) * 0.1f);
    _2984 = (_2974 * _2974) + 1.001f;
    _2999 = select(_2806, 1.0f, saturate(((_2407 * _2407) * _2419) * exp2((log2(_2974) * 0.5f) * (((_2885 * 25.0f) * ((_2982 + _2984) / (_2984 - _2982))) + 1.0f))));
    _3001 = ((uint)((int)((uint)((uint)(_2656)) + (uint)(-12))) < (uint)9);
    if (_2601 || _3001) {
      _3011 = ((saturate(_122 * 0.005f) * (_2999 + -1.0f)) + 1.0f);
      _3012 = max(0.25f, _2965);
    } else {
      _3011 = _2999;
      _3012 = _2965;
    }
    _3013 = _1840 - _2791;
    _3014 = _1841 - _2792;
    _3016 = ((uint)((int)((uint)((uint)(_2656)) + (uint)(-52))) < (uint)16);
    if (_3016 || (_1790 && (!(_2601 || _3001)))) {
      _3031 = (31.0f - (saturate(sqrt((_3014 * _3014) + (_3013 * _3013)) * 200.0f) * 24.0f));
    } else {
      _3031 = 63.0f;
    }
    if (_renderParams.z > 0.0f) {
      _3049 = saturate((_2885 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _3049 = 0.0f;  // [sem: expr_sat]
    }
    _3050 = max(max(saturate(_2356), min(0.75f, saturate(max(0.0f, (1.0f / (max(select(_3016, 3.0f, 0.0f), ((_3012 * _3011) * _3031)) + 1.0f)))))), _3049);
    _3052 = ((uint)(_2656 & 24) > (uint)23);
    [branch]
    if (_3052) {
      _3063 = (_bufferSizeAndInvSize.x * ((_2791 * 0.5f) + _110)) + -0.5f;
      _3064 = (_bufferSizeAndInvSize.y * (_111 - (_2792 * 0.5f))) + -0.5f;
      _3067 = (int)(floor(_3063));
      _3068 = (int)(floor(_3064));
      _3069 = (float)((int)(_3067));
      _3070 = (float)((int)(_3068));
      [branch]
      if (_2806) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3080 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3069 + 0.5f) * _bufferSizeAndInvSize.z), ((_3070 + 0.5f) * _bufferSizeAndInvSize.w)));
        _3087 = mad(_3080.w, 16777216, mad(_3080.z, 65536, mad(_3080.y, 256, _3080.x)));
        _3116 = saturate(((float)((bool)(((uint)(_3087 & 24) > (uint)23) && ((_3087 & 127) != 24)))) * _2970);  // [sem: expr_sat]
        _3117 = saturate(((float)((bool)(((uint)(_3087 & 6144) > (uint)5888) && ((_3087 & 32512) != 6144)))) * _2971);  // [sem: expr_sat]
        // [sem: expr_sat]
        _3118 = saturate(((float)((bool)(((uint)(_3087 & 1572864) > (uint)1507328) && ((_3087 & 8323072) != 1572864)))) * _2972);
        // [sem: expr_sat]
        _3119 = saturate(((float)((bool)(((uint)(_3087 & 402653184) > (uint)385875968) && ((_3087 & 2130706432) != 402653184)))) * _2973);
        _3151 = max(saturate(min(max(((_1755 / ((_631 * 0.005f) + 1.0f)) + (_2885 * 500.0f)), 0.03125f), 0.5f) + _3050), saturate(1.0f - dot(float4(_3116, _3117, _3118, _3119), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3152 = _3067;
        _3153 = _3068;
        _3154 = _3116;
        _3155 = _3117;
        _3156 = _3118;
        _3157 = _3119;
      } else {
        _3134 = _3063 - _3069;
        _3135 = _3064 - _3070;
        _3136 = 1.0f - _3134;
        _3137 = 1.0f - _3135;
        _3151 = (saturate((sqrt((_2792 * _2792) + (_2791 * _2791)) * 50.0f) + 0.125f) * 0.875f);
        _3152 = _3067;
        _3153 = _3068;
        _3154 = (_3136 * _3135);
        _3155 = (_3135 * _3134);
        _3156 = (_3137 * _3134);
        _3157 = (_3137 * _3136);
      }
    } else {
      _3151 = _3050;
      _3152 = _1865;
      _3153 = _1866;
      _3154 = _2970;
      _3155 = _2971;
      _3156 = _2972;
      _3157 = _2973;
    }
    _3158 = (_2812 > 0.2f);
    _3159 = (uint)((uint)(_3153)) + (uint)(1);
    half4 _3161 = __3__36__0__0__g_specularResultPrev.Load(int3(_3152, _3159, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3174 = ((float)((bool)(!(_3158 ^ ((half)(_3161.w) < 0.0h))))) * _3154;
    _3180 = (uint)((uint)(_3152)) + (uint)(1);
    half4 _3181 = __3__36__0__0__g_specularResultPrev.Load(int3(_3180, _3159, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3194 = ((float)((bool)(!(_3158 ^ ((half)(_3181.w) < 0.0h))))) * _3155;
    half4 _3204 = __3__36__0__0__g_specularResultPrev.Load(int3(_3180, _3153, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3217 = ((float)((bool)(!(_3158 ^ ((half)(_3204.w) < 0.0h))))) * _3156;
    half4 _3227 = __3__36__0__0__g_specularResultPrev.Load(int3(_3152, _3153, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3240 = ((float)((bool)(!(_3158 ^ ((half)(_3227.w) < 0.0h))))) * _3157;
    _3262 = 1.0f / max(((_2881 * 0.000999f) + 1e-06f), dot(float4(_3174, _3194, _3217, _3240), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3264 = -0.0f - (min(0.0f, (-0.0f - ((((_3174 * float(_3161.x)) + (_3194 * float(_3181.x))) + (_3217 * float(_3204.x))) + (_3240 * float(_3227.x))))) * _3262);
    _3266 = -0.0f - (min(0.0f, (-0.0f - ((((_3174 * float(_3161.y)) + (_3194 * float(_3181.y))) + (_3217 * float(_3204.y))) + (_3240 * float(_3227.y))))) * _3262);
    _3268 = -0.0f - (min(0.0f, (-0.0f - ((((_3174 * float(_3161.z)) + (_3194 * float(_3181.z))) + (_3217 * float(_3204.z))) + (_3240 * float(_3227.z))))) * _3262);
    _3269 = _3262 * min(0.0f, (-0.0f - ((((_3174 * abs(float(_3161.w))) + (_3194 * abs(float(_3181.w)))) + (_3217 * abs(float(_3204.w)))) + (_3240 * abs(float(_3227.w))))));
    _3277 = max(_3151, select(_3016, 0.0f, saturate(max(0.0f, saturate(((1.0f - _2595) - _2600) * 2.0f)))));
    if ((_2656 != 53) && ((_2803 != 66) && (_renderParams.y == 0.0f))) {
      _3284 = dot(float3(_3264, _3266, _3268), float3(0.212671f, 0.71516f, 0.072169f));
      _3291 = ((min(_3284, _2422.z) / max(1e-09f, _3284)) * _2427) + saturate(1.0f - _2427);
      // [sem: expr_sat]
      _3312 = saturate(((_2427 * 0.5f) * saturate((((_2686 * 1000.0f) * _2885) * ((float(1.0h / ((half)(8.0h - ((half)(_1750 * 7.0h))))) * _2422.z) - _3284)) / max(1e-06f, _2422.z))) + _3277);
      _3313 = (_3291 * _3264);
      _3314 = (_3291 * _3266);
      _3315 = (_3291 * _3268);
    } else {
      _3312 = _3277;  // [sem: expr_sat]
      _3313 = _3264;
      _3314 = _3266;
      _3315 = _3268;
    }
    _3316 = _3313 * _exposure4.y;
    _3317 = _3314 * _exposure4.y;
    _3318 = _3315 * _exposure4.y;
    _3331 = ((max(0.001f, _2600) + _3269) * _3312) - _3269;
    _3341 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2808 * ((((_968.x * _905) + (_961.x * _904)) + (_978.x * _906)) + (_988.x * _907))) - _3316) * _3312) + _3316))));
    _3342 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2808 * ((((_968.y * _905) + (_961.y * _904)) + (_978.y * _906)) + (_988.y * _907))) - _3317) * _3312) + _3317))));
    _3343 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2808 * ((((_968.z * _905) + (_961.z * _904)) + (_978.z * _906)) + (_988.z * _907))) - _3318) * _3312) + _3318))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_3341)), (half)(half(_3342)), (half)(half(_3343)), (half)(half(select(_3158, (-0.0f - _3331), _3331))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_3012 * 0.984375f) + 0.015625f);
    _3355 = select(_3052, 0.0f, _3331);
    _3360 = float(half(lerp(_3355, 1.0f, _2686)));
    _3361 = (_2803 == 64);
    _3363 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_3361)) & _3363) == 0) {
      _3380 = saturate(exp2((_3360 * _3360) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3380 = select((_cavityParams.z > 0.0f), select(_187, 0.0f, _1072), 1.0f);  // [sem: expr_sat]
    }
    _3383 = (_cavityParams.x == 0.0f);
    _3384 = select(_3383, 1.0f, _3380);
    _3385 = float(_205);
    _3386 = float(_206);
    _3387 = float(_207);
    if (_3361) {
      _3393 = (_3384 * _2592);
      _3394 = (_3384 * _2593);
      _3395 = (_3384 * _2594);
    } else {
      _3393 = _2592;
      _3394 = _2593;
      _3395 = _2594;
    }
    _3397 = _2566 * 0.875f;
    _3398 = _2567 * 0.875f;
    _3399 = _2568 * 0.875f;
    if (!(_2656 == 37)) {
      _3401 = (_2656 == 55);
      _3402 = select(_3401, _3397, _3393);
      _3403 = select(_3401, _3398, _3394);
      _3404 = select(_3401, _3399, _3395);
      if ((_2656 == 53) || (_2803 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3419 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1646, _1647, _1648), float3(_1051, _1052, _1053)))))), (1.0f - max(0.75f, (_3360 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3425 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1768), (1.0f - _3360)), 0.0f);
        _3432 = ((_3425.x - _3419.x) * _1644) + _3419.x;
        _3433 = ((_3425.y - _3419.y) * _1644) + _3419.y;
        _3435 = (_3432 * 0.01f) + _3433;
        _3602 = _3432;
        _3603 = _3433;
        _3604 = _3435;
        _3605 = _3435;
        _3606 = _3435;
      } else {
        if ((uint)((int)((uint)((uint)(_2656)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3386) > 0.99f)) {
            _3443 = -0.0f - _3387;
            _3445 = rsqrt(dot(float3(_3443, 0.0f, _3385), float3(_3443, 0.0f, _3385)));  // [sem: invLength]
            _3449 = (_3445 * _3443);
            _3450 = (_3445 * _3385);
          } else {
            _3449 = 1.0f;
            _3450 = 0.0f;
          }
          _3452 = -0.0f - (_3386 * _3450);
          _3455 = (_3450 * _3385) - (_3449 * _3387);
          _3456 = _3449 * _3386;
          _3458 = rsqrt(dot(float3(_3452, _3455, _3456), float3(_3452, _3455, _3456)));  // [sem: invLength]
          _3466 = _viewPos.x + _1046;
          _3467 = _viewPos.y + _1047;
          _3468 = _viewPos.z + _1048;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3473 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3449, 0.0f, _3450), float3(_3466, _3467, _3468)), dot(float3((_3458 * _3452), (_3455 * _3458), (_3458 * _3456)), float3(_3466, _3467, _3468))), 0.0f);
          _3477 = _3473.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3478 = _3473.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3479 = _3473.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3481 = rsqrt(dot(float3(_3477, _3478, _3479), float3(_3477, _3478, _3479)));  // [sem: invLength]
          _3485 = (_3477 * _3481) + _713;
          _3486 = (_3478 * _3481) + _714;
          _3487 = (_3479 * _3481) + _715;
          _3489 = rsqrt(dot(float3(_3485, _3486, _3487), float3(_3485, _3486, _3487)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3502 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1768), (1.0f - _3360)), 0.0f);
          _3509 = _3502.y + (exp2(log2(saturate(dot(float3(_1760, _1761, _1762), float3((_3485 * _3489), (_3486 * _3489), (_3487 * _3489))))) * 32.0f) * 2.5f);
          _3602 = _3502.x;
          _3603 = _3502.y;
          _3604 = (_3509 + (_3502.x * _3402));
          _3605 = (_3509 + (_3502.x * _3403));
          _3606 = (_3509 + (_3502.x * _3404));
        } else {
          _3514 = _3402;
          _3515 = _3403;
          _3516 = _3404;
          if (_3361) {
            if (_2656 == 65) {
              _3585 = _3514;
              _3586 = _3515;
              _3587 = _3516;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3592 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1768), (1.0f - _3360)), 0.0f);
              _3602 = _3592.x;
              _3603 = _3592.y;
              _3604 = ((_3592.x * _3585) + _3592.y);
              _3605 = ((_3592.x * _3586) + _3592.y);
              _3606 = ((_3592.x * _3587) + _3592.y);
            } else {
              _3522 = min(0.99f, _1768);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3527 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3522, saturate(1.0f - (_3360 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3532 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3522, saturate(1.0f - (_3360 * 0.47998047f))), 0.0f);
              _3536 = (_3532.x + _3527.x) * 0.5f;
              _3538 = (_3532.y + _3527.y) * 0.5f;
              _3602 = _3536;
              _3603 = _3538;
              _3604 = ((_3536 * _3514) + _3538);
              _3605 = ((_3536 * _3515) + _3538);
              _3606 = ((_3536 * _3516) + _3538);
            }
          } else {
            if ((_2656 == 33) || (_2656 == 54)) {
              _3555 = max(dot(float3(_2566, _2567, _2568), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3559 = sqrt(_2566) - _3555;
              _3560 = sqrt(_2567) - _3555;
              _3561 = sqrt(_2568) - _3555;
              _3568 = saturate(1.0f - (pow(_1768, 4.0f)));  // [sem: expr_sat]
              _3585 = ((((_3559 * _2657) + _3555) + (_3568 * (_3559 * (_2659 - _2657)))) * _2658);
              _3586 = ((((_3560 * _2657) + _3555) + ((_3560 * (_2659 - _2657)) * _3568)) * _2658);
              _3587 = ((((_3561 * _2657) + _3555) + ((_3561 * (_2659 - _2657)) * _3568)) * _2658);
            } else {
              _3585 = _3514;
              _3586 = _3515;
              _3587 = _3516;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3592 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1768), (1.0f - _3360)), 0.0f);
            _3602 = _3592.x;
            _3603 = _3592.y;
            _3604 = ((_3592.x * _3585) + _3592.y);
            _3605 = ((_3592.x * _3586) + _3592.y);
            _3606 = ((_3592.x * _3587) + _3592.y);
          }
        }
      }
    } else {
      _3514 = _3397;
      _3515 = _3398;
      _3516 = _3399;
      if (_3361) {
        if (_2656 == 65) {
          _3585 = _3514;
          _3586 = _3515;
          _3587 = _3516;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3592 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1768), (1.0f - _3360)), 0.0f);
          _3602 = _3592.x;
          _3603 = _3592.y;
          _3604 = ((_3592.x * _3585) + _3592.y);
          _3605 = ((_3592.x * _3586) + _3592.y);
          _3606 = ((_3592.x * _3587) + _3592.y);
        } else {
          _3522 = min(0.99f, _1768);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3527 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3522, saturate(1.0f - (_3360 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3532 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3522, saturate(1.0f - (_3360 * 0.47998047f))), 0.0f);
          _3536 = (_3532.x + _3527.x) * 0.5f;
          _3538 = (_3532.y + _3527.y) * 0.5f;
          _3602 = _3536;
          _3603 = _3538;
          _3604 = ((_3536 * _3514) + _3538);
          _3605 = ((_3536 * _3515) + _3538);
          _3606 = ((_3536 * _3516) + _3538);
        }
      } else {
        if ((_2656 == 33) || (_2656 == 54)) {
          _3555 = max(dot(float3(_2566, _2567, _2568), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3559 = sqrt(_2566) - _3555;
          _3560 = sqrt(_2567) - _3555;
          _3561 = sqrt(_2568) - _3555;
          _3568 = saturate(1.0f - (pow(_1768, 4.0f)));  // [sem: expr_sat]
          _3585 = ((((_3559 * _2657) + _3555) + (_3568 * (_3559 * (_2659 - _2657)))) * _2658);
          _3586 = ((((_3560 * _2657) + _3555) + ((_3560 * (_2659 - _2657)) * _3568)) * _2658);
          _3587 = ((((_3561 * _2657) + _3555) + ((_3561 * (_2659 - _2657)) * _3568)) * _2658);
        } else {
          _3585 = _3514;
          _3586 = _3515;
          _3587 = _3516;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3592 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1768), (1.0f - _3360)), 0.0f);
        _3602 = _3592.x;
        _3603 = _3592.y;
        _3604 = ((_3592.x * _3585) + _3592.y);
        _3605 = ((_3592.x * _3586) + _3592.y);
        _3606 = ((_3592.x * _3587) + _3592.y);
      }
    }
    _3609 = select((_3361 || _3052), 1.0f, _3384) * _2489;
    _3616 = _2557 * _2489;
    _3617 = _2558 * _2489;
    _3618 = _2559 * _2489;
    if (_1988 || _1720) {
      _3877 = _1749;
      _3878 = _1750;
      _3879 = _1751;
      _3880 = _1752;
      _3881 = _1753;
      _3882 = _3355;
      if (_1759) {
        _3888 = _3882;
        _3889 = _3879;
        _3890 = _3880;
        _3891 = _3881;
        _3892 = _3878;
        _3893 = _3877;
        _3894 = 0.0f;
        _3895 = 0.0f;
        _3896 = 0.0f;
        _3897 = (_3616 * _1650);
        _3898 = (_3617 * _1651);
        _3899 = (_3618 * _1652);
      } else {
        _3888 = _3882;
        _3889 = _3879;
        _3890 = _3880;
        _3891 = _3881;
        _3892 = _3878;
        _3893 = _3877;
        _3894 = _3616;
        _3895 = _3617;
        _3896 = _3618;
        _3897 = 0.0f;
        _3898 = 0.0f;
        _3899 = 0.0f;
      }
    } else {
      if (!((_1649 == 6) || ((_1756 == 106) || (((uint)((int)(_1649) + (int)(-27)) < (uint)2) || ((_1649 == 105) || (_1649 == 26)))))) {
        if (!(_1649 == 7)) {
          _3639 = exp2(log2(_3355) * (saturate(_122 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3649 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_3633;
          if ((_1649 == 15) || ((_1756 == 12) || ((_1649 & -4) == 16))) {
            _3668 = false;
            _3669 = true;
            __branch_chain_3633 = true;
          } else {
            if (!((uint)_1649 > (uint)10)) {
              _3668 = true;
              _3669 = false;
              __branch_chain_3633 = true;
            } else {
              if ((uint)_1649 < (uint)20) {
                _3668 = false;
                _3669 = false;
                __branch_chain_3633 = true;
              } else {
                if (!(_1649 == 97)) {
                  _3668 = (_1649 != 107);
                  _3669 = false;
                  __branch_chain_3633 = true;
                } else {
                  _3866 = _2576;
                  _3867 = _2686;
                  _3868 = _2566;
                  _3869 = _2567;
                  _3870 = _2568;
                  __branch_chain_3633 = false;
                }
              }
            }
          }
          if (__branch_chain_3633) {
            if (_3649.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3649.y < 1.0f) {
                  _3679 = (_1649 == 36);
                  if (!_3679) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3701 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1046) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1048) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3707 = _3701.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3708 = _3701.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3709 = _3701.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3710 = _3701.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3707 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3708 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3709 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3710 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3717 = 1.0f - saturate(((_viewPos.y + _1047) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3717 <= 0.0f)) {
                    _3720 = saturate(_3639);  // [sem: _3639_sat]
                    _3733 = ((_3708 * 0.33951f) + (_3707 * 0.61312f)) + (_3709 * 0.04737f);
                    _3734 = ((_3708 * 0.91636f) + (_3707 * 0.0702f)) + (_3709 * 0.01345f);
                    _3735 = ((_3708 * 0.10958f) + (_3707 * 0.02062f)) + (_3709 * 0.8698f);
                    _3740 = select(_3669, 1.0f, ((float)((bool)(saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3745 = 1.0f - _3649.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3679) {
                        _3776 = ((((_3745 * 10.0f) * _3710) * _3717) * _3720);
                        _3779 = _3733;
                        _3780 = _3734;
                        _3781 = _3735;
                        _3782 = saturate(_3776);  // [sem: _3776_sat]
                      } else {
                        _3756 = saturate(_3710 + -0.5f);  // [sem: expr_sat]
                        _3779 = _3733;
                        _3780 = _3734;
                        _3781 = _3735;
                        // [sem: _3776_sat]
                        _3782 = ((((_3756 * 2.0f) * max((_3740 * _3649.x), min((_3720 * ((_3649.x * 7.0f) + 3.0f)), (_3756 * 40.0f)))) + (((_3745 * 10.0f) * _3720) * saturate((0.5f - _3710) * 2.0f))) * _3717);
                      }
                    } else {
                      _3774 = ((_3717 * _3710) * _3649.x) * _3740;
                      if (_3679) {
                        _3776 = _3774;
                        _3779 = _3733;
                        _3780 = _3734;
                        _3781 = _3735;
                        _3782 = saturate(_3776);  // [sem: _3776_sat]
                      } else {
                        _3779 = _3733;
                        _3780 = _3734;
                        _3781 = _3735;
                        _3782 = _3774;  // [sem: _3776_sat]
                      }
                    }
                  } else {
                    _3779 = 0.0f;
                    _3780 = 0.0f;
                    _3781 = 0.0f;
                    _3782 = 0.0f;  // [sem: _3776_sat]
                  }
                  _3786 = ((1.0f - _3649.w) * (1.0f - _3649.y)) * _3782;
                  _3787 = (_3786 > 0.0001f);
                  if (_3787) {
                    if (_3669) {
                      _3790 = saturate(_3786);  // [sem: _3786_sat]
                      _3817 = (((sqrt(_3779 * _2566) - _2566) * _3790) + _2566);
                      _3818 = (((sqrt(_3780 * _2567) - _2567) * _3790) + _2567);
                      _3819 = (((sqrt(_3781 * _2568) - _2568) * _3790) + _2568);
                    } else {
                      _3817 = ((_3786 * (_3779 - _2566)) + _2566);
                      _3818 = ((_3786 * (_3780 - _2567)) + _2567);
                      _3819 = ((_3786 * (_3781 - _2568)) + _2568);
                    }
                  } else {
                    _3817 = _2566;
                    _3818 = _2567;
                    _3819 = _2568;
                  }
                  if (_3679 && _3787) {
                    if (_3669) {
                      _3834 = (((sqrt(_2686 * 0.25f) - _2686) * saturate(_3786)) + _2686);
                      _3835 = _3817;
                      _3836 = _3818;
                      _3837 = _3819;
                    } else {
                      _3834 = ((_3786 * (0.25f - _2686)) + _2686);
                      _3835 = _3817;
                      _3836 = _3818;
                      _3837 = _3819;
                    }
                  } else {
                    _3834 = _2686;
                    _3835 = _3817;
                    _3836 = _3818;
                    _3837 = _3819;
                  }
                } else {
                  _3834 = _2686;
                  _3835 = _2566;
                  _3836 = _2567;
                  _3837 = _2568;
                }
                _3838 = saturate(_3835);  // [sem: _3835_sat]
                _3839 = saturate(_3836);  // [sem: _3836_sat]
                _3840 = saturate(_3837);  // [sem: _3837_sat]
                _3845 = (_3834 * (1.0f - _3639)) + _3639;
                _3848 = ((_3834 - _3845) * _3649.y) + _3845;
                _3855 = (((_3639 * _3639) * _3649.z) * ((float)((bool)(_3668)))) * saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f)));
                _3856 = _3855 * -0.5f;
                _3866 = (_2576 - (_3639 * _2576));
                _3867 = (_3848 - (_3855 * _3848));
                _3868 = ((_3856 * _3838) + _3838);
                _3869 = ((_3856 * _3839) + _3839);
                _3870 = ((_3856 * _3840) + _3840);
              } else {
                _3866 = _2576;
                _3867 = _2686;
                _3868 = _2566;
                _3869 = _2567;
                _3870 = _2568;
              }
            } else {
              _3866 = _2576;
              _3867 = _2686;
              _3868 = _2566;
              _3869 = _2567;
              _3870 = _2568;
            }
          }
          _3877 = (half)(half(_3866));
          _3878 = (half)(half(_3867));
          _3879 = (half)(half(_3868));
          _3880 = (half)(half(_3869));
          _3881 = (half)(half(_3870));
          _3882 = _3639;
        } else {
          _3877 = _1749;
          _3878 = _1750;
          _3879 = _1751;
          _3880 = _1752;
          _3881 = _1753;
          _3882 = _3355;
        }
        if (_1759) {
          _3888 = _3882;
          _3889 = _3879;
          _3890 = _3880;
          _3891 = _3881;
          _3892 = _3878;
          _3893 = _3877;
          _3894 = 0.0f;
          _3895 = 0.0f;
          _3896 = 0.0f;
          _3897 = (_3616 * _1650);
          _3898 = (_3617 * _1651);
          _3899 = (_3618 * _1652);
        } else {
          _3888 = _3882;
          _3889 = _3879;
          _3890 = _3880;
          _3891 = _3881;
          _3892 = _3878;
          _3893 = _3877;
          _3894 = _3616;
          _3895 = _3617;
          _3896 = _3618;
          _3897 = 0.0f;
          _3898 = 0.0f;
          _3899 = 0.0f;
        }
      } else {
        _3888 = _3355;
        _3889 = _1751;
        _3890 = _1752;
        _3891 = _1753;
        _3892 = _1750;
        _3893 = _1749;
        _3894 = _3616;
        _3895 = _3617;
        _3896 = _3618;
        _3897 = 0.0f;
        _3898 = 0.0f;
        _3899 = 0.0f;
      }
    }
    half4 _3901 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3906 = float(_3901.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3907 = float(_3901.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3908 = float(_3901.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1720) {
      _3912 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3928 = min(1.0f, ((((float)((uint)((uint)(_3912.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3929 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3912.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3930 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3912.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3932 = rsqrt(dot(float3(_3928, _3929, _3930), float3(_3928, _3929, _3930)));  // [sem: invLength]
      _3940 = (half)(half(_3932 * _3928));
      _3941 = (half)(half(_3932 * _3929));
      _3942 = (half)(half(_3932 * _3930));
    } else {
      _3940 = _522;
      _3941 = _523;
      _3942 = _524;
    }
    _3945 = (_sunDirection.y > 0.0f);
    if ((_3945) || ((!(_3945)) && (_sunDirection.y > _moonDirection.y))) {
      _3957 = _sunDirection.x;
      _3958 = _sunDirection.y;
      _3959 = _sunDirection.z;
    } else {
      _3957 = _moonDirection.x;
      _3958 = _moonDirection.y;
      _3959 = _moonDirection.z;
    }
    if ((_3945) || ((!(_3945)) && (_sunDirection.y > _moonDirection.y))) {
      _3979 = _precomputedAmbient7.y;
    } else {
      _3979 = ((0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)) * _precomputedAmbient7.w);
    }
    _3986 = _viewPos.x + _1046;
    _3987 = _viewPos.y + _1047;
    _3988 = _3987 + _earthRadius;
    _3989 = _viewPos.z + _1048;
    _3995 = sqrt(((_3986 * _3986) + (_3988 * _3988)) + (_3989 * _3989));
    _4000 = dot(float3((_3986 / _3995), (_3988 / _3995), (_3989 / _3995)), float3(_3957, _3958, _3959));
    _4006 = min(max(((_3995 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _4014 = max(_4006, 0.0f);
    _4021 = (-0.0f - sqrt((_4014 + (_earthRadius * 2.0f)) * _4014)) / (_4014 + _earthRadius);
    if (_4000 > _4021) {
      _4044 = ((exp2(log2(saturate((_4000 - _4021) / (1.0f - _4021))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4044 = ((exp2(log2(saturate((_4021 - _4000) / (_4021 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4049 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4006 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4044), 0.0f);
    _4071 = ((_4049.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4089 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4049.x) + _4071) * -1.442695f);
    _4090 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4049.x) + _4071) * -1.442695f);
    _4091 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4049.x) + _4071) * -1.442695f);
    _4107 = sqrt(_2673);
    _4115 = (_cloudAltitude - (max(((_4107 * _4107) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4127 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3958 > 0.0f))) - (int)((int)(uint)((int)(_3958 < 0.0f)))))) * 0.5f))) + _4115;
    if (_1047 < _4115) {
      _4130 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3957, _3958, _3959));
      _4136 = select((abs(_4130) < 1e-08f), 1e+08f, ((_4127 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1046, _1047, _1048))) / _4130));
      _4142 = ((_4136 * _3957) + _1046);
      _4143 = _4127;
      _4144 = ((_4136 * _3959) + _1048);
    } else {
      _4142 = _1046;
      _4143 = _1047;
      _4144 = _1048;
    }
    _4164 = saturate(abs(_3958) * 4.0f);  // [sem: expr_sat]
    _4166 = (_4164 * _4164) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4142 * 5e-05f) + 0.5f), ((_4143 - _4115) / _cloudThickness), ((_4144 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4173 = ((1.0f - _4166) * saturate(((_1047 - _cloudThickness) - _4115) * 0.1f)) + _4166;
    _4174 = _4173 * (((_4090 * 0.33951f) + (_4089 * 0.61312f)) + (_4091 * 0.04737f));
    _4175 = _4173 * (((_4090 * 0.91636f) + (_4089 * 0.0702f)) + (_4091 * 0.01345f));
    _4176 = _4173 * (((_4090 * 0.10958f) + (_4089 * 0.02062f)) + (_4091 * 0.8698f));
    _4196 = float(_3889);
    _4197 = float(_3890);
    _4198 = float(_3891);
    if (!_2604) {
      _4204 = (_186 && ((uint)((int)(_1649) + (int)(-105)) < (uint)2));
    } else {
      _4204 = true;
    }
    _4206 = float(max(0.010002136h, _3892));
    _4207 = float(_3893);
    _4210 = (_1649 == 107);
    _4213 = _1714 || (((uint)((int)(_1649) + (int)(-11)) < (uint)9) || (_4210 || _4204));
    if ((_1756 == 26) || ((_1649 == 105) || (_1649 == 28))) {
      _4224 = true;
      _4226 = _4224;
      _4227 = _4210;
    } else {
      _4221 = (_1649 == 106);
      if (!(_1649 == 19)) {
        _4224 = _4221;
        _4226 = _4224;
        _4227 = _4210;
      } else {
        _4226 = _4221;
        _4227 = true;
      }
    }
    _4228 = float(_3940);
    _4229 = float(_3941);
    _4230 = float(_3942);
    _4232 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1649 == 97) {
      _4244 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4232.x)) >> 2)))) * 0.015873017f);
      _4245 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4232.x) & 2)))) >> 1) + (int)(97));
      _4246 = 0.0f;
      _4247 = 0.0f;
      _4248 = 0.0f;
      _4249 = 0.0f;
    } else {
      _4244 = select(_4213, _4207, 0.0f);
      _4245 = _1649;
      _4246 = _1119;
      _4247 = _1120;
      _4248 = _1121;
      _4249 = _1122;
    }
    _4254 = float(saturate(_206));
    _4255 = _4254 * _4254;
    _4256 = _4255 * _4255;
    _4257 = _4256 * _4256;
    _4268 = ((_4257 * _4257) * select((_2411 || (_4226 || _4227)), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _105), (_bufferSizeAndInvSize.w * _106)), 0.0f))).y);
    _4273 = _4228 - (_4268 * _4228);
    _4274 = (_4268 * (1.0f - _4229)) + _4229;
    _4275 = _4230 - (_4268 * _4230);
    _4277 = rsqrt(dot(float3(_4273, _4274, _4275), float3(_4273, _4274, _4275)));  // [sem: invLength]
    _4278 = _4273 * _4277;
    _4279 = _4274 * _4277;
    _4280 = _4275 * _4277;
    _4283 = (_4245 == 37) || (_4245 == 55);
    _4285 = select((_4213 || _4283), 0.0f, _4207);
    _4286 = (_4245 == 52);
    if (_4286) {
      _4293 = saturate(((_4197 + _4196) + _4198) * 1.2f);  // [sem: expr_sat]
    } else {
      _4293 = 1.0f;  // [sem: expr_sat]
    }
    _4299 = (0.7f / min(max(max(max(_4196, _4197), _4198), 0.01f), 0.7f)) * _4293;
    _4309 = (((_4299 * _4196) + -0.04f) * _4285) + 0.04f;
    _4310 = (((_4299 * _4197) + -0.04f) * _4285) + 0.04f;
    _4311 = (((_4299 * _4198) + -0.04f) * _4285) + 0.04f;
    _4312 = float(_3892);
    _4313 = _4245 & -2;
    _4314 = (_4313 == 64);
    _4317 = ((((int)(uint)(_4314)) & _3363) == 0);
    if (_4317) {
      _4330 = saturate(exp2((_4312 * _4312) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4330 = select((_cavityParams.z > 0.0f), select(_187, 0.0f, _1072), 1.0f);  // [sem: expr_sat]
    }
    _4331 = select(_3383, 1.0f, _4330);
    if (_4314) {
      _4337 = (_4331 * _4309);
      _4338 = (_4331 * _4310);
      _4339 = (_4331 * _4311);
    } else {
      _4337 = _4309;
      _4338 = _4310;
      _4339 = _4311;
    }
    _4340 = _4206 * _4206;
    _4341 = _4340 * _4340;
    _4343 = ((uint)((int)(_4245) + (int)(-97)) < (uint)2);
    _4345 = select(_4343, 0.5f, (_4206 * 0.60009766f));
    _4346 = _4345 * _4345;
    _4347 = _4346 * _4346;
    _4349 = (_4245 == 98);
    if (!(_4349 || (_4313 == 96))) {
      if ((uint)((int)(_4245) + (int)(-105)) < (uint)2) {
        _4363 = _186;
        _4366 = _4363;
        _4367 = (_4245 == 7);
      } else {
        if ((uint)_4245 > (uint)11) {
          if (!(((uint)_4245 < (uint)21) || (_4245 == 107))) {
            _4363 = false;
            _4366 = _4363;
            _4367 = (_4245 == 7);
          } else {
            _4366 = false;
            _4367 = true;
          }
        } else {
          if (!(_4245 == 6)) {
            _4363 = false;
            _4366 = _4363;
            _4367 = (_4245 == 7);
          } else {
            _4366 = false;
            _4367 = true;
          }
        }
      }
    } else {
      _4363 = true;
      _4366 = _4363;
      _4367 = (_4245 == 7);
    }
    _4372 = exp2(log2(float(_3901.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3945) || ((!(_3945)) && (_sunDirection.y > _moonDirection.y))) {
      _4384 = _sunDirection.x;
      _4385 = _sunDirection.y;
      _4386 = _sunDirection.z;
    } else {
      _4384 = _moonDirection.x;
      _4385 = _moonDirection.y;
      _4386 = _moonDirection.z;
    }
    _4387 = _lightingParams.x * _3979;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4174/_4175/_4176 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4388 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4174 * _4387) : ((((_4174 * 0.61312f) + (_4175 * 0.33951f)) + (_4176 * 0.04737f)) * _4387);
    _4389 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4175 * _4387) : ((((_4174 * 0.0702f) + (_4175 * 0.91636f)) + (_4176 * 0.01345f)) * _4387);
    _4390 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4176 * _4387) : ((((_4174 * 0.02062f) + (_4175 * 0.10958f)) + (_4176 * 0.8698f)) * _4387);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4391 = _4384 - _1051;
    _4392 = _4385 - _1052;
    _4393 = _4386 - _1053;
    _4395 = rsqrt(dot(float3(_4391, _4392, _4393), float3(_4391, _4392, _4393)));  // [sem: invLength]
    _4396 = _4395 * _4391;
    _4397 = _4395 * _4392;
    _4398 = _4395 * _4393;
    _4399 = dot(float3(_4228, _4229, _4230), float3(_4384, _4385, _4386));
    _4400 = dot(float3(_4278, _4279, _4280), float3(_4384, _4385, _4386));
    _4402 = saturate(dot(float3(_4228, _4229, _4230), float3(_1760, _1761, _1762)));  // [sem: expr_sat]
    _4404 = saturate(dot(float3(_4278, _4279, _4280), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
    _4405 = dot(float3(_1760, _1761, _1762), float3(_4396, _4397, _4398));
    _4407 = saturate(dot(float3(_4384, _4385, _4386), float3(_4396, _4397, _4398)));  // [sem: expr_sat]
    _4408 = (_4313 == 66);
    _4409 = (_4245 == 53);
    _4410 = _4409 || _4408;
    if (_4410) {
      if (_4409) {
        _4427 = (((asfloat(_globalLightParams.z) * _4206) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_277)));
      } else {
        _4427 = _bevelParams.y;
      }
      _4441 = _2676 + 1.0f;
      _4445 = (_1644 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4450 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1046, _1047, _1048), float3(((_1648 * _3386) - (_1647 * _3387)), ((_1646 * _3387) - (_1648 * _3385)), ((_1647 * _3385) - (_1646 * _3386)))) * 2.0f) / _4441) * _4445), (((dot(float3(_1046, _1047, _1048), float3(_1646, _1647, _1648)) * 0.5f) / _4441) * _4445)), 0.0f);
      _4454 = _1644 * 0.5f;
      _4455 = _4450.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4456 = _4450.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4457 = _4450.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4468 = dot(float3(_1646, _1647, _1648), float3(_4384, _4385, _4386));
      _4469 = dot(float3(_1646, _1647, _1648), float3(_1760, _1761, _1762));
      _4475 = cos(abs(asin(_4469) - asin(_4468)) * 0.5f);
      _4479 = _4384 - (_4468 * _1646);
      _4480 = _4385 - (_4468 * _1647);
      _4481 = _4386 - (_4468 * _1648);
      _4485 = _1760 - (_4469 * _1646);
      _4486 = _1761 - (_4469 * _1647);
      _4487 = _1762 - (_4469 * _1648);
      // [sem: invLength]
      _4494 = rsqrt((dot(float3(_4485, _4486, _4487), float3(_4485, _4486, _4487)) * dot(float3(_4479, _4480, _4481), float3(_4479, _4480, _4481))) + 0.0001f) * dot(float3(_4479, _4480, _4481), float3(_4485, _4486, _4487));
      _4498 = sqrt(saturate((_4494 * 0.5f) + 0.5f));
      _4505 = min(max(max(0.05f, _4206), 0.09803922f), 1.0f);
      _4506 = _4505 * _4505;
      _4507 = _4506 * 0.5f;
      _4508 = _4506 * 2.0f;
      _4509 = _4469 + _4468;
      _4510 = _4509 + (_4427 * 2.0f);
      _4512 = (_4498 * 1.4142135f) * _4506;
      _4526 = 1.0f - sqrt(saturate((dot(float3(_1760, _1761, _1762), float3(_4384, _4385, _4386)) * 0.5f) + 0.5f));
      _4527 = _4526 * _4526;
      _4534 = _4509 - _4427;
      _4543 = 1.0f / ((1.19f / _4475) + (_4475 * 0.36f));
      _4548 = ((_4543 * (0.6f - (_4494 * 0.8f))) + 1.0f) * _4498;
      _4554 = 1.0f - (sqrt(saturate(1.0f - (_4548 * _4548))) * _4475);
      _4555 = _4554 * _4554;
      _4559 = 0.9534794f - ((_4555 * _4555) * (_4554 * 0.9534794f));
      _4560 = _4543 * _4548;
      _4565 = (sqrt(1.0f - (_4560 * _4560)) * 0.5f) / _4475;
      _4566 = log2(_4196);
      _4567 = log2(_4197);
      _4568 = log2(_4198);
      _4580 = ((_4559 * _4559) * (exp2((((_4534 * _4534) * -0.5f) / (_4507 * _4507)) * 1.442695f) / (_4506 * 1.2533141f))) * exp2(-5.741926f - (_4494 * 5.265837f));
      _4584 = _4509 - (_4427 * 4.0f);
      _4594 = 1.0f - (_4475 * 0.5f);
      _4595 = _4594 * _4594;
      _4599 = (_4595 * _4595) * (0.9534794f - (_4475 * 0.4767397f));
      _4601 = 0.9534794f - _4599;
      _4602 = 0.8f / _4475;
      _4615 = (((_4601 * _4601) * (_4599 + 0.046520565f)) * (exp2((((_4584 * _4584) * -0.5f) / (_4508 * _4508)) * 1.442695f) / (_4506 * 5.0132565f))) * exp2((_4494 * 24.525816f) + -24.208424f);
      _4622 = saturate(_4400);  // [sem: _4400_sat]
      _4623 = (((_4498 * 0.25f) * (exp2((((_4510 * _4510) * -0.5f) / (_4512 * _4512)) * 1.442695f) / (_4512 * 2.5066283f))) * (((_4527 * _4527) * (_4526 * 0.9534794f)) + 0.046520565f)) * _4622;
      _4633 = -0.0f - _4622;
      _4644 = saturate((_4400 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4649 = max(0.001f, dot(float3(_4196, _4197, _4198), float3(0.3f, 0.59f, 0.11f)));
      _4668 = ((((1.0f - abs(_4400)) - _4644) * 0.33f) + _4644) * 0.07957747f;
      _4670 = (exp2(log2(_4196 / _4649) * (1.0f - _3906)) * _4668) * sqrt(_4196);
      _4672 = (exp2(log2(_4197 / _4649) * (1.0f - _3907)) * _4668) * sqrt(_4197);
      _4674 = (exp2(log2(_4198 / _4649) * (1.0f - _3908)) * _4668) * sqrt(_4198);
      _4681 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4615 * exp2(_4602 * _4566)) + (_4580 * exp2(_4566 * _4565))) * _4633)))));
      _4682 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4615 * exp2(_4602 * _4567)) + (_4580 * exp2(_4567 * _4565))) * _4633)))));
      _4683 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4615 * exp2(_4602 * _4568)) + (_4580 * exp2(_4568 * _4565))) * _4633)))));
      _4690 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4455, 1.0f, _4454)) * _4623))) * _3906));
      _4691 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4456, 1.0f, _4454)) * _4623))) * _3907));
      _4692 = -0.0f - min(0.0f, (min(0.0f, (-0.0f - ((lerp(_4457, 1.0f, _4454)) * _4623))) * _3908));
      if (!_4408) {
        _4694 = _4681;
        _4695 = _4682;
        _4696 = _4683;
        _4697 = _4690;
        _4698 = _4691;
        _4699 = _4692;
        _4700 = _4670;
        _4701 = _4672;
        _4702 = _4674;
        if (!_4409) {
          _4704 = (_4245 == 33);
          _4705 = (_4245 == 54);
          _4706 = _4704 || _4705;
          if (_4706) {
            _4721 = (saturate(_4399) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4249) + 1.0f);
            _4727 = max(dot(float3(_4196, _4197, _4198), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4728 = sqrt(_4196);
            _4729 = sqrt(_4197);
            _4730 = sqrt(_4198);
            _4731 = _4728 - _4727;
            _4732 = _4729 - _4727;
            _4733 = _4730 - _4727;
            _4740 = saturate(1.0f - (pow(_4402, 4.0f)));  // [sem: expr_sat]
            _4753 = (((_4732 * _4246) + _4727) + ((_4732 * (_4249 - _4246)) * _4740)) * _4247;
            _4756 = saturate(1.0f - saturate(_4405));  // [sem: expr_sat]
            _4757 = _4756 * _4756;
            _4759 = (_4757 * _4757) * _4756;
            _4762 = _4759 * saturate(_4753 * 50.0f);
            _4763 = 1.0f - _4759;
            _4764 = _4763 * _4247;
            _4768 = (_4764 * (((_4731 * _4246) + _4727) + (_4740 * (_4731 * (_4249 - _4246))))) + _4762;
            _4769 = (_4763 * _4753) + _4762;
            _4770 = (_4764 * (((_4733 * _4246) + _4727) + ((_4733 * (_4249 - _4246)) * _4740))) + _4762;
            _4771 = min(_4404, 0.9999f);
            _4772 = _4771 * _4771;
            _4773 = 1.0f - _4772;
            _4785 = (((exp2(((-0.0f - _4772) / (_4773 * _4341)) * 1.442695f) * 4.0f) / (_4773 * _4773)) + 1.0f) / ((_4341 * 12.566371f) + 3.1415927f);
            _4789 = ((_4402 + _4400) - (_4402 * _4400)) * 4.0f;
            _4793 = (_4768 * _4785) / _4789;
            _4794 = (_4769 * _4785) / _4789;
            _4795 = (_4770 * _4785) / _4789;
            _4796 = 1.0f - _4340;
            _4808 = (((_4404 * _4341) - _4404) * _4404) + 1.0f;
            _4812 = (_4341 / ((_4808 * _4808) * 3.1415927f)) * (0.5f / ((((_4402 * _4796) + _4340) * _4399) + (_4402 * ((_4399 * _4796) + _4340))));
            _4828 = saturate(_4400);  // [sem: _4400_sat]
            _4833 = (_4248 * 1.5f) + 2.5f;
            _4834 = _4833 * _4833;
            _4844 = (max(0.0f, (0.3f - _4399)) * 0.25f) * ((exp2(_4834 * -0.48089835f) * 3.0f) + exp2(_4834 * -1.442695f));
            _4869 = (((1.0f - _4249) * 0.4774648f) * saturate(_4248)) * saturate((pow(_4404, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4399))) * 3.0f));
            _4874 = (_4869 * _4728);
            _4875 = (_4869 * _4729);
            _4876 = (_4869 * _4730);
            _4877 = ((((max((_4812 * _4768), 0.0f) - _4793) * _4246) + _4793) * _4828);
            _4878 = ((((max((_4812 * _4769), 0.0f) - _4794) * _4246) + _4794) * _4828);
            _4879 = ((((max((_4812 * _4770), 0.0f) - _4795) * _4246) + _4795) * _4828);
            _4880 = (((_4728 * _3906) * _4844) + _4721);
            _4881 = (((_4729 * _3907) * _4844) + _4721);
            _4882 = (((_4730 * _3908) * _4844) + _4721);
            if (!_4704) {
              if (_4705) {
                _5048 = _4697;
                _5049 = _4698;
                _5050 = _4699;
                _5051 = _4700;
                _5052 = _4701;
                _5053 = _4702;
                if (_4283) {
                  _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                  _5060 = _1760 - (_5056 * _4278);
                  _5061 = _1761 - (_5056 * _4279);
                  _5062 = _1762 - (_5056 * _4280);
                  _5063 = _4384 - _5060;
                  _5064 = _4385 - _5061;
                  _5065 = _4386 - _5062;
                  _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                  _5068 = _5063 * _5067;
                  _5069 = _5064 * _5067;
                  _5070 = _5065 * _5067;
                  _5071 = -0.0f - _5060;
                  _5072 = -0.0f - _5061;
                  _5073 = -0.0f - _5062;
                  _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                  _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                  _5079 = saturate(_4400);  // [sem: _4400_sat]
                  _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                  _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                  _5119 = _5051;
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                  _5123 = _5077;
                  _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                  _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                  _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                } else {
                  _5119 = _5051;
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = _4405;
                  _5123 = _4404;
                  _5124 = _5048;
                  _5125 = _5049;
                  _5126 = _5050;
                }
              } else {
                _4885 = saturate(_4399);  // [sem: _4399_sat]
                _4886 = 1.0f - _4341;
                _4887 = 1.0f - _4407;
                _4888 = _4887 * _4887;
                _4891 = ((_4888 * _4888) * _4887) + _4407;
                _4892 = 1.0f - _4885;
                _4893 = _4892 * _4892;
                _4898 = 1.0f - _4402;
                _4899 = _4898 * _4898;
                _4926 = (_4885 * 0.31830987f) * ((((_4407 * ((((_4886 * 34.5f) + -59.0f) * _4886) + 24.5f)) * exp2(-0.0f - (max(((_4886 * 73.2f) + -21.2f), 8.9f) * sqrt(_4404)))) + _4891) + ((((1.0f - ((_4893 * _4893) * (_4892 * 0.75f))) * (1.0f - ((_4899 * _4899) * (_4898 * 0.75f)))) - _4891) * saturate((_4886 * 2.2f) + -0.5f)));
                _4929 = saturate(1.0f - saturate(_4405));  // [sem: expr_sat]
                _4930 = _4929 * _4929;
                _4932 = (_4930 * _4930) * _4929;
                _4935 = _4932 * saturate(_4338 * 50.0f);
                _4936 = 1.0f - _4932;
                _4940 = (_4936 * _4337) + _4935;
                _4941 = (_4936 * _4338) + _4935;
                _4942 = (_4936 * _4339) + _4935;
                if (!(_4245 == 29)) {
                  _4944 = saturate(_4400);  // [sem: _4400_sat]
                  _4945 = 1.0f - _4340;
                  _4957 = (((_4404 * _4341) - _4404) * _4404) + 1.0f;
                  _4961 = (_4341 / ((_4957 * _4957) * 3.1415927f)) * (0.5f / ((((_4402 * _4945) + _4340) * _4400) + (_4402 * ((_4400 * _4945) + _4340))));
                  _4972 = (max((_4961 * _4940), 0.0f) * _4944);
                  _4973 = (max((_4961 * _4941), 0.0f) * _4944);
                  _4974 = (max((_4961 * _4942), 0.0f) * _4944);
                } else {
                  _4972 = 0.0f;
                  _4973 = 0.0f;
                  _4974 = 0.0f;
                }
                if (_4314) {
                  if (_4245 == 65) {
                    _5018 = _4972;
                    _5019 = _4973;
                    _5020 = _4974;
                    _5025 = max(1e-06f, _exposure2.x);
                    _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                    _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                    _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                    _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                    _5122 = _4405;
                    _5123 = _4404;
                    _5124 = _5018;
                    _5125 = _5019;
                    _5126 = _5020;
                  } else {
                    _4982 = 1.0f - _4346;
                    _4994 = (((_4404 * _4347) - _4404) * _4404) + 1.0f;
                    _4998 = (_4347 / ((_4994 * _4994) * 3.1415927f)) * (0.5f / ((((_4402 * _4982) + _4346) * _4400) + (_4402 * ((_4400 * _4982) + _4346))));
                    _5005 = saturate(_4400) * 0.39990234f;
                    _5013 = ((max((_4998 * _4940), 0.0f) * _5005) + (_4972 * 0.60009766f));
                    _5014 = ((max((_4998 * _4941), 0.0f) * _5005) + (_4973 * 0.60009766f));
                    _5015 = ((max((_4998 * _4942), 0.0f) * _5005) + (_4974 * 0.60009766f));
                    if (_4245 == 65) {
                      _5018 = _5013;
                      _5019 = _5014;
                      _5020 = _5015;
                      _5025 = max(1e-06f, _exposure2.x);
                      _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                      _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                      _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                      _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                      _5122 = _4405;
                      _5123 = _4404;
                      _5124 = _5018;
                      _5125 = _5019;
                      _5126 = _5020;
                    } else {
                      _5048 = _5013;
                      _5049 = _5014;
                      _5050 = _5015;
                      _5051 = _4926;
                      _5052 = _4926;
                      _5053 = _4926;
                      if (_4283) {
                        _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                        _5060 = _1760 - (_5056 * _4278);
                        _5061 = _1761 - (_5056 * _4279);
                        _5062 = _1762 - (_5056 * _4280);
                        _5063 = _4384 - _5060;
                        _5064 = _4385 - _5061;
                        _5065 = _4386 - _5062;
                        _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                        _5068 = _5063 * _5067;
                        _5069 = _5064 * _5067;
                        _5070 = _5065 * _5067;
                        _5071 = -0.0f - _5060;
                        _5072 = -0.0f - _5061;
                        _5073 = -0.0f - _5062;
                        _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                        _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                        _5079 = saturate(_4400);  // [sem: _4400_sat]
                        _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                        _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                        _5119 = _5051;
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                        _5123 = _5077;
                        _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                        _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                        _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                      } else {
                        _5119 = _5051;
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _4405;
                        _5123 = _4404;
                        _5124 = _5048;
                        _5125 = _5049;
                        _5126 = _5050;
                      }
                    }
                  }
                } else {
                  _5013 = _4972;
                  _5014 = _4973;
                  _5015 = _4974;
                  if (_4245 == 65) {
                    _5018 = _5013;
                    _5019 = _5014;
                    _5020 = _5015;
                    _5025 = max(1e-06f, _exposure2.x);
                    _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                    _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                    _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                    _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                    _5122 = _4405;
                    _5123 = _4404;
                    _5124 = _5018;
                    _5125 = _5019;
                    _5126 = _5020;
                  } else {
                    _5048 = _5013;
                    _5049 = _5014;
                    _5050 = _5015;
                    _5051 = _4926;
                    _5052 = _4926;
                    _5053 = _4926;
                    if (_4283) {
                      _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                      _5060 = _1760 - (_5056 * _4278);
                      _5061 = _1761 - (_5056 * _4279);
                      _5062 = _1762 - (_5056 * _4280);
                      _5063 = _4384 - _5060;
                      _5064 = _4385 - _5061;
                      _5065 = _4386 - _5062;
                      _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                      _5068 = _5063 * _5067;
                      _5069 = _5064 * _5067;
                      _5070 = _5065 * _5067;
                      _5071 = -0.0f - _5060;
                      _5072 = -0.0f - _5061;
                      _5073 = -0.0f - _5062;
                      _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                      _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                      _5079 = saturate(_4400);  // [sem: _4400_sat]
                      _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                      _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                      _5119 = _5051;
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                      _5123 = _5077;
                      _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                      _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                      _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                    } else {
                      _5119 = _5051;
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _4405;
                      _5123 = _4404;
                      _5124 = _5048;
                      _5125 = _5049;
                      _5126 = _5050;
                    }
                  }
                }
              }
            } else {
              _5119 = _4700;
              _5120 = _4701;
              _5121 = _4702;
              _5122 = _4405;
              _5123 = _4404;
              _5124 = _4697;
              _5125 = _4698;
              _5126 = _4699;
            }
            _5148 = select(_4706, _4877, _5124) * _3906;
            _5149 = select(_4706, _4878, _5125) * _3907;
            _5150 = select(_4706, _4879, _5126) * _3908;
            _5158 = _5122;
            _5159 = _5123;
            _5160 = select(_4706, 0.0f, _4694);
            _5161 = select(_4706, 0.0f, _4695);
            _5162 = select(_4706, 0.0f, _4696);
            _5163 = select(_4706, (_5148 + _4874), _5148);
            _5164 = select(_4706, (_5149 + _4875), _5149);
            _5165 = select(_4706, (_5150 + _4876), _5150);
            _5166 = (select(_4706, _4880, (-0.0f - min(-0.0f, (-0.0f - _5119)))) * _3906);
            _5167 = (select(_4706, _4881, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3907);
            _5168 = (select(_4706, _4882, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3908);
          } else {
            if ((_4399 > 0.0f) || (_4400 > 0.0f)) {
              _4874 = 0.0f;
              _4875 = 0.0f;
              _4876 = 0.0f;
              _4877 = 0.0f;
              _4878 = 0.0f;
              _4879 = 0.0f;
              _4880 = 0.0f;
              _4881 = 0.0f;
              _4882 = 0.0f;
              if (!_4704) {
                if (_4705) {
                  _5048 = _4697;
                  _5049 = _4698;
                  _5050 = _4699;
                  _5051 = _4700;
                  _5052 = _4701;
                  _5053 = _4702;
                  if (_4283) {
                    _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                    _5060 = _1760 - (_5056 * _4278);
                    _5061 = _1761 - (_5056 * _4279);
                    _5062 = _1762 - (_5056 * _4280);
                    _5063 = _4384 - _5060;
                    _5064 = _4385 - _5061;
                    _5065 = _4386 - _5062;
                    _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                    _5068 = _5063 * _5067;
                    _5069 = _5064 * _5067;
                    _5070 = _5065 * _5067;
                    _5071 = -0.0f - _5060;
                    _5072 = -0.0f - _5061;
                    _5073 = -0.0f - _5062;
                    _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                    _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                    _5079 = saturate(_4400);  // [sem: _4400_sat]
                    _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                    _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                    _5119 = _5051;
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                    _5123 = _5077;
                    _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                    _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                    _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                  } else {
                    _5119 = _5051;
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = _4405;
                    _5123 = _4404;
                    _5124 = _5048;
                    _5125 = _5049;
                    _5126 = _5050;
                  }
                } else {
                  _4885 = saturate(_4399);  // [sem: _4399_sat]
                  _4886 = 1.0f - _4341;
                  _4887 = 1.0f - _4407;
                  _4888 = _4887 * _4887;
                  _4891 = ((_4888 * _4888) * _4887) + _4407;
                  _4892 = 1.0f - _4885;
                  _4893 = _4892 * _4892;
                  _4898 = 1.0f - _4402;
                  _4899 = _4898 * _4898;
                  _4926 = (_4885 * 0.31830987f) * ((((_4407 * ((((_4886 * 34.5f) + -59.0f) * _4886) + 24.5f)) * exp2(-0.0f - (max(((_4886 * 73.2f) + -21.2f), 8.9f) * sqrt(_4404)))) + _4891) + ((((1.0f - ((_4893 * _4893) * (_4892 * 0.75f))) * (1.0f - ((_4899 * _4899) * (_4898 * 0.75f)))) - _4891) * saturate((_4886 * 2.2f) + -0.5f)));
                  _4929 = saturate(1.0f - saturate(_4405));  // [sem: expr_sat]
                  _4930 = _4929 * _4929;
                  _4932 = (_4930 * _4930) * _4929;
                  _4935 = _4932 * saturate(_4338 * 50.0f);
                  _4936 = 1.0f - _4932;
                  _4940 = (_4936 * _4337) + _4935;
                  _4941 = (_4936 * _4338) + _4935;
                  _4942 = (_4936 * _4339) + _4935;
                  if (!(_4245 == 29)) {
                    _4944 = saturate(_4400);  // [sem: _4400_sat]
                    _4945 = 1.0f - _4340;
                    _4957 = (((_4404 * _4341) - _4404) * _4404) + 1.0f;
                    _4961 = (_4341 / ((_4957 * _4957) * 3.1415927f)) * (0.5f / ((((_4402 * _4945) + _4340) * _4400) + (_4402 * ((_4400 * _4945) + _4340))));
                    _4972 = (max((_4961 * _4940), 0.0f) * _4944);
                    _4973 = (max((_4961 * _4941), 0.0f) * _4944);
                    _4974 = (max((_4961 * _4942), 0.0f) * _4944);
                  } else {
                    _4972 = 0.0f;
                    _4973 = 0.0f;
                    _4974 = 0.0f;
                  }
                  if (_4314) {
                    if (_4245 == 65) {
                      _5018 = _4972;
                      _5019 = _4973;
                      _5020 = _4974;
                      _5025 = max(1e-06f, _exposure2.x);
                      _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                      _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                      _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                      _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                      _5122 = _4405;
                      _5123 = _4404;
                      _5124 = _5018;
                      _5125 = _5019;
                      _5126 = _5020;
                    } else {
                      _4982 = 1.0f - _4346;
                      _4994 = (((_4404 * _4347) - _4404) * _4404) + 1.0f;
                      _4998 = (_4347 / ((_4994 * _4994) * 3.1415927f)) * (0.5f / ((((_4402 * _4982) + _4346) * _4400) + (_4402 * ((_4400 * _4982) + _4346))));
                      _5005 = saturate(_4400) * 0.39990234f;
                      _5013 = ((max((_4998 * _4940), 0.0f) * _5005) + (_4972 * 0.60009766f));
                      _5014 = ((max((_4998 * _4941), 0.0f) * _5005) + (_4973 * 0.60009766f));
                      _5015 = ((max((_4998 * _4942), 0.0f) * _5005) + (_4974 * 0.60009766f));
                      if (_4245 == 65) {
                        _5018 = _5013;
                        _5019 = _5014;
                        _5020 = _5015;
                        _5025 = max(1e-06f, _exposure2.x);
                        _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                        _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                        _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                        _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                        _5122 = _4405;
                        _5123 = _4404;
                        _5124 = _5018;
                        _5125 = _5019;
                        _5126 = _5020;
                      } else {
                        _5048 = _5013;
                        _5049 = _5014;
                        _5050 = _5015;
                        _5051 = _4926;
                        _5052 = _4926;
                        _5053 = _4926;
                        if (_4283) {
                          _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                          _5060 = _1760 - (_5056 * _4278);
                          _5061 = _1761 - (_5056 * _4279);
                          _5062 = _1762 - (_5056 * _4280);
                          _5063 = _4384 - _5060;
                          _5064 = _4385 - _5061;
                          _5065 = _4386 - _5062;
                          _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                          _5068 = _5063 * _5067;
                          _5069 = _5064 * _5067;
                          _5070 = _5065 * _5067;
                          _5071 = -0.0f - _5060;
                          _5072 = -0.0f - _5061;
                          _5073 = -0.0f - _5062;
                          _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                          _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                          _5079 = saturate(_4400);  // [sem: _4400_sat]
                          _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                          _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                          _5119 = _5051;
                          _5120 = _5052;
                          _5121 = _5053;
                          _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                          _5123 = _5077;
                          _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                          _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                          _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                        } else {
                          _5119 = _5051;
                          _5120 = _5052;
                          _5121 = _5053;
                          _5122 = _4405;
                          _5123 = _4404;
                          _5124 = _5048;
                          _5125 = _5049;
                          _5126 = _5050;
                        }
                      }
                    }
                  } else {
                    _5013 = _4972;
                    _5014 = _4973;
                    _5015 = _4974;
                    if (_4245 == 65) {
                      _5018 = _5013;
                      _5019 = _5014;
                      _5020 = _5015;
                      _5025 = max(1e-06f, _exposure2.x);
                      _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                      _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                      _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                      _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                      _5122 = _4405;
                      _5123 = _4404;
                      _5124 = _5018;
                      _5125 = _5019;
                      _5126 = _5020;
                    } else {
                      _5048 = _5013;
                      _5049 = _5014;
                      _5050 = _5015;
                      _5051 = _4926;
                      _5052 = _4926;
                      _5053 = _4926;
                      if (_4283) {
                        _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                        _5060 = _1760 - (_5056 * _4278);
                        _5061 = _1761 - (_5056 * _4279);
                        _5062 = _1762 - (_5056 * _4280);
                        _5063 = _4384 - _5060;
                        _5064 = _4385 - _5061;
                        _5065 = _4386 - _5062;
                        _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                        _5068 = _5063 * _5067;
                        _5069 = _5064 * _5067;
                        _5070 = _5065 * _5067;
                        _5071 = -0.0f - _5060;
                        _5072 = -0.0f - _5061;
                        _5073 = -0.0f - _5062;
                        _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                        _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                        _5079 = saturate(_4400);  // [sem: _4400_sat]
                        _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                        _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                        _5119 = _5051;
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                        _5123 = _5077;
                        _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                        _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                        _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                      } else {
                        _5119 = _5051;
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _4405;
                        _5123 = _4404;
                        _5124 = _5048;
                        _5125 = _5049;
                        _5126 = _5050;
                      }
                    }
                  }
                }
              } else {
                _5119 = _4700;
                _5120 = _4701;
                _5121 = _4702;
                _5122 = _4405;
                _5123 = _4404;
                _5124 = _4697;
                _5125 = _4698;
                _5126 = _4699;
              }
              _5148 = select(_4706, _4877, _5124) * _3906;
              _5149 = select(_4706, _4878, _5125) * _3907;
              _5150 = select(_4706, _4879, _5126) * _3908;
              _5158 = _5122;
              _5159 = _5123;
              _5160 = select(_4706, 0.0f, _4694);
              _5161 = select(_4706, 0.0f, _4695);
              _5162 = select(_4706, 0.0f, _4696);
              _5163 = select(_4706, (_5148 + _4874), _5148);
              _5164 = select(_4706, (_5149 + _4875), _5149);
              _5165 = select(_4706, (_5150 + _4876), _5150);
              _5166 = (select(_4706, _4880, (-0.0f - min(-0.0f, (-0.0f - _5119)))) * _3906);
              _5167 = (select(_4706, _4881, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3907);
              _5168 = (select(_4706, _4882, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3908);
            } else {
              _5158 = _4405;
              _5159 = _4404;
              _5160 = _4694;
              _5161 = _4695;
              _5162 = _4696;
              _5163 = _4697;
              _5164 = _4698;
              _5165 = _4699;
              _5166 = _4700;
              _5167 = _4701;
              _5168 = _4702;
            }
          }
        } else {
          _5158 = _4405;
          _5159 = _4404;
          _5160 = _4694;
          _5161 = _4695;
          _5162 = _4696;
          _5163 = _4697;
          _5164 = _4698;
          _5165 = _4699;
          _5166 = _4700;
          _5167 = _4701;
          _5168 = _4702;
        }
      } else {
        _5158 = _4405;
        _5159 = _4404;
        _5160 = _4681;
        _5161 = _4682;
        _5162 = _4683;
        _5163 = _4690;
        _5164 = _4691;
        _5165 = _4692;
        _5166 = _4670;
        _5167 = _4672;
        _5168 = _4674;
      }
    } else {
      _4694 = 0.0f;
      _4695 = 0.0f;
      _4696 = 0.0f;
      _4697 = 0.0f;
      _4698 = 0.0f;
      _4699 = 0.0f;
      _4700 = 0.0f;
      _4701 = 0.0f;
      _4702 = 0.0f;
      if (!_4409) {
        _4704 = (_4245 == 33);
        _4705 = (_4245 == 54);
        _4706 = _4704 || _4705;
        if (_4706) {
          _4721 = (saturate(_4399) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4249) + 1.0f);
          _4727 = max(dot(float3(_4196, _4197, _4198), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4728 = sqrt(_4196);
          _4729 = sqrt(_4197);
          _4730 = sqrt(_4198);
          _4731 = _4728 - _4727;
          _4732 = _4729 - _4727;
          _4733 = _4730 - _4727;
          _4740 = saturate(1.0f - (pow(_4402, 4.0f)));  // [sem: expr_sat]
          _4753 = (((_4732 * _4246) + _4727) + ((_4732 * (_4249 - _4246)) * _4740)) * _4247;
          _4756 = saturate(1.0f - saturate(_4405));  // [sem: expr_sat]
          _4757 = _4756 * _4756;
          _4759 = (_4757 * _4757) * _4756;
          _4762 = _4759 * saturate(_4753 * 50.0f);
          _4763 = 1.0f - _4759;
          _4764 = _4763 * _4247;
          _4768 = (_4764 * (((_4731 * _4246) + _4727) + (_4740 * (_4731 * (_4249 - _4246))))) + _4762;
          _4769 = (_4763 * _4753) + _4762;
          _4770 = (_4764 * (((_4733 * _4246) + _4727) + ((_4733 * (_4249 - _4246)) * _4740))) + _4762;
          _4771 = min(_4404, 0.9999f);
          _4772 = _4771 * _4771;
          _4773 = 1.0f - _4772;
          _4785 = (((exp2(((-0.0f - _4772) / (_4773 * _4341)) * 1.442695f) * 4.0f) / (_4773 * _4773)) + 1.0f) / ((_4341 * 12.566371f) + 3.1415927f);
          _4789 = ((_4402 + _4400) - (_4402 * _4400)) * 4.0f;
          _4793 = (_4768 * _4785) / _4789;
          _4794 = (_4769 * _4785) / _4789;
          _4795 = (_4770 * _4785) / _4789;
          _4796 = 1.0f - _4340;
          _4808 = (((_4404 * _4341) - _4404) * _4404) + 1.0f;
          _4812 = (_4341 / ((_4808 * _4808) * 3.1415927f)) * (0.5f / ((((_4402 * _4796) + _4340) * _4399) + (_4402 * ((_4399 * _4796) + _4340))));
          _4828 = saturate(_4400);  // [sem: _4400_sat]
          _4833 = (_4248 * 1.5f) + 2.5f;
          _4834 = _4833 * _4833;
          _4844 = (max(0.0f, (0.3f - _4399)) * 0.25f) * ((exp2(_4834 * -0.48089835f) * 3.0f) + exp2(_4834 * -1.442695f));
          _4869 = (((1.0f - _4249) * 0.4774648f) * saturate(_4248)) * saturate((pow(_4404, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4399))) * 3.0f));
          _4874 = (_4869 * _4728);
          _4875 = (_4869 * _4729);
          _4876 = (_4869 * _4730);
          _4877 = ((((max((_4812 * _4768), 0.0f) - _4793) * _4246) + _4793) * _4828);
          _4878 = ((((max((_4812 * _4769), 0.0f) - _4794) * _4246) + _4794) * _4828);
          _4879 = ((((max((_4812 * _4770), 0.0f) - _4795) * _4246) + _4795) * _4828);
          _4880 = (((_4728 * _3906) * _4844) + _4721);
          _4881 = (((_4729 * _3907) * _4844) + _4721);
          _4882 = (((_4730 * _3908) * _4844) + _4721);
          if (!_4704) {
            if (_4705) {
              _5048 = _4697;
              _5049 = _4698;
              _5050 = _4699;
              _5051 = _4700;
              _5052 = _4701;
              _5053 = _4702;
              if (_4283) {
                _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                _5060 = _1760 - (_5056 * _4278);
                _5061 = _1761 - (_5056 * _4279);
                _5062 = _1762 - (_5056 * _4280);
                _5063 = _4384 - _5060;
                _5064 = _4385 - _5061;
                _5065 = _4386 - _5062;
                _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                _5068 = _5063 * _5067;
                _5069 = _5064 * _5067;
                _5070 = _5065 * _5067;
                _5071 = -0.0f - _5060;
                _5072 = -0.0f - _5061;
                _5073 = -0.0f - _5062;
                _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                _5079 = saturate(_4400);  // [sem: _4400_sat]
                _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                _5119 = _5051;
                _5120 = _5052;
                _5121 = _5053;
                _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                _5123 = _5077;
                _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
              } else {
                _5119 = _5051;
                _5120 = _5052;
                _5121 = _5053;
                _5122 = _4405;
                _5123 = _4404;
                _5124 = _5048;
                _5125 = _5049;
                _5126 = _5050;
              }
            } else {
              _4885 = saturate(_4399);  // [sem: _4399_sat]
              _4886 = 1.0f - _4341;
              _4887 = 1.0f - _4407;
              _4888 = _4887 * _4887;
              _4891 = ((_4888 * _4888) * _4887) + _4407;
              _4892 = 1.0f - _4885;
              _4893 = _4892 * _4892;
              _4898 = 1.0f - _4402;
              _4899 = _4898 * _4898;
              _4926 = (_4885 * 0.31830987f) * ((((_4407 * ((((_4886 * 34.5f) + -59.0f) * _4886) + 24.5f)) * exp2(-0.0f - (max(((_4886 * 73.2f) + -21.2f), 8.9f) * sqrt(_4404)))) + _4891) + ((((1.0f - ((_4893 * _4893) * (_4892 * 0.75f))) * (1.0f - ((_4899 * _4899) * (_4898 * 0.75f)))) - _4891) * saturate((_4886 * 2.2f) + -0.5f)));
              _4929 = saturate(1.0f - saturate(_4405));  // [sem: expr_sat]
              _4930 = _4929 * _4929;
              _4932 = (_4930 * _4930) * _4929;
              _4935 = _4932 * saturate(_4338 * 50.0f);
              _4936 = 1.0f - _4932;
              _4940 = (_4936 * _4337) + _4935;
              _4941 = (_4936 * _4338) + _4935;
              _4942 = (_4936 * _4339) + _4935;
              if (!(_4245 == 29)) {
                _4944 = saturate(_4400);  // [sem: _4400_sat]
                _4945 = 1.0f - _4340;
                _4957 = (((_4404 * _4341) - _4404) * _4404) + 1.0f;
                _4961 = (_4341 / ((_4957 * _4957) * 3.1415927f)) * (0.5f / ((((_4402 * _4945) + _4340) * _4400) + (_4402 * ((_4400 * _4945) + _4340))));
                _4972 = (max((_4961 * _4940), 0.0f) * _4944);
                _4973 = (max((_4961 * _4941), 0.0f) * _4944);
                _4974 = (max((_4961 * _4942), 0.0f) * _4944);
              } else {
                _4972 = 0.0f;
                _4973 = 0.0f;
                _4974 = 0.0f;
              }
              if (_4314) {
                if (_4245 == 65) {
                  _5018 = _4972;
                  _5019 = _4973;
                  _5020 = _4974;
                  _5025 = max(1e-06f, _exposure2.x);
                  _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                  _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                  _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                  _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                  _5122 = _4405;
                  _5123 = _4404;
                  _5124 = _5018;
                  _5125 = _5019;
                  _5126 = _5020;
                } else {
                  _4982 = 1.0f - _4346;
                  _4994 = (((_4404 * _4347) - _4404) * _4404) + 1.0f;
                  _4998 = (_4347 / ((_4994 * _4994) * 3.1415927f)) * (0.5f / ((((_4402 * _4982) + _4346) * _4400) + (_4402 * ((_4400 * _4982) + _4346))));
                  _5005 = saturate(_4400) * 0.39990234f;
                  _5013 = ((max((_4998 * _4940), 0.0f) * _5005) + (_4972 * 0.60009766f));
                  _5014 = ((max((_4998 * _4941), 0.0f) * _5005) + (_4973 * 0.60009766f));
                  _5015 = ((max((_4998 * _4942), 0.0f) * _5005) + (_4974 * 0.60009766f));
                  if (_4245 == 65) {
                    _5018 = _5013;
                    _5019 = _5014;
                    _5020 = _5015;
                    _5025 = max(1e-06f, _exposure2.x);
                    _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                    _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                    _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                    _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                    _5122 = _4405;
                    _5123 = _4404;
                    _5124 = _5018;
                    _5125 = _5019;
                    _5126 = _5020;
                  } else {
                    _5048 = _5013;
                    _5049 = _5014;
                    _5050 = _5015;
                    _5051 = _4926;
                    _5052 = _4926;
                    _5053 = _4926;
                    if (_4283) {
                      _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                      _5060 = _1760 - (_5056 * _4278);
                      _5061 = _1761 - (_5056 * _4279);
                      _5062 = _1762 - (_5056 * _4280);
                      _5063 = _4384 - _5060;
                      _5064 = _4385 - _5061;
                      _5065 = _4386 - _5062;
                      _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                      _5068 = _5063 * _5067;
                      _5069 = _5064 * _5067;
                      _5070 = _5065 * _5067;
                      _5071 = -0.0f - _5060;
                      _5072 = -0.0f - _5061;
                      _5073 = -0.0f - _5062;
                      _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                      _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                      _5079 = saturate(_4400);  // [sem: _4400_sat]
                      _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                      _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                      _5119 = _5051;
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                      _5123 = _5077;
                      _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                      _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                      _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                    } else {
                      _5119 = _5051;
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _4405;
                      _5123 = _4404;
                      _5124 = _5048;
                      _5125 = _5049;
                      _5126 = _5050;
                    }
                  }
                }
              } else {
                _5013 = _4972;
                _5014 = _4973;
                _5015 = _4974;
                if (_4245 == 65) {
                  _5018 = _5013;
                  _5019 = _5014;
                  _5020 = _5015;
                  _5025 = max(1e-06f, _exposure2.x);
                  _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                  _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                  _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                  _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                  _5122 = _4405;
                  _5123 = _4404;
                  _5124 = _5018;
                  _5125 = _5019;
                  _5126 = _5020;
                } else {
                  _5048 = _5013;
                  _5049 = _5014;
                  _5050 = _5015;
                  _5051 = _4926;
                  _5052 = _4926;
                  _5053 = _4926;
                  if (_4283) {
                    _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                    _5060 = _1760 - (_5056 * _4278);
                    _5061 = _1761 - (_5056 * _4279);
                    _5062 = _1762 - (_5056 * _4280);
                    _5063 = _4384 - _5060;
                    _5064 = _4385 - _5061;
                    _5065 = _4386 - _5062;
                    _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                    _5068 = _5063 * _5067;
                    _5069 = _5064 * _5067;
                    _5070 = _5065 * _5067;
                    _5071 = -0.0f - _5060;
                    _5072 = -0.0f - _5061;
                    _5073 = -0.0f - _5062;
                    _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                    _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                    _5079 = saturate(_4400);  // [sem: _4400_sat]
                    _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                    _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                    _5119 = _5051;
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                    _5123 = _5077;
                    _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                    _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                    _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                  } else {
                    _5119 = _5051;
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = _4405;
                    _5123 = _4404;
                    _5124 = _5048;
                    _5125 = _5049;
                    _5126 = _5050;
                  }
                }
              }
            }
          } else {
            _5119 = _4700;
            _5120 = _4701;
            _5121 = _4702;
            _5122 = _4405;
            _5123 = _4404;
            _5124 = _4697;
            _5125 = _4698;
            _5126 = _4699;
          }
          _5148 = select(_4706, _4877, _5124) * _3906;
          _5149 = select(_4706, _4878, _5125) * _3907;
          _5150 = select(_4706, _4879, _5126) * _3908;
          _5158 = _5122;
          _5159 = _5123;
          _5160 = select(_4706, 0.0f, _4694);
          _5161 = select(_4706, 0.0f, _4695);
          _5162 = select(_4706, 0.0f, _4696);
          _5163 = select(_4706, (_5148 + _4874), _5148);
          _5164 = select(_4706, (_5149 + _4875), _5149);
          _5165 = select(_4706, (_5150 + _4876), _5150);
          _5166 = (select(_4706, _4880, (-0.0f - min(-0.0f, (-0.0f - _5119)))) * _3906);
          _5167 = (select(_4706, _4881, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3907);
          _5168 = (select(_4706, _4882, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3908);
        } else {
          if ((_4399 > 0.0f) || (_4400 > 0.0f)) {
            _4874 = 0.0f;
            _4875 = 0.0f;
            _4876 = 0.0f;
            _4877 = 0.0f;
            _4878 = 0.0f;
            _4879 = 0.0f;
            _4880 = 0.0f;
            _4881 = 0.0f;
            _4882 = 0.0f;
            if (!_4704) {
              if (_4705) {
                _5048 = _4697;
                _5049 = _4698;
                _5050 = _4699;
                _5051 = _4700;
                _5052 = _4701;
                _5053 = _4702;
                if (_4283) {
                  _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                  _5060 = _1760 - (_5056 * _4278);
                  _5061 = _1761 - (_5056 * _4279);
                  _5062 = _1762 - (_5056 * _4280);
                  _5063 = _4384 - _5060;
                  _5064 = _4385 - _5061;
                  _5065 = _4386 - _5062;
                  _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                  _5068 = _5063 * _5067;
                  _5069 = _5064 * _5067;
                  _5070 = _5065 * _5067;
                  _5071 = -0.0f - _5060;
                  _5072 = -0.0f - _5061;
                  _5073 = -0.0f - _5062;
                  _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                  _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                  _5079 = saturate(_4400);  // [sem: _4400_sat]
                  _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                  _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                  _5119 = _5051;
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                  _5123 = _5077;
                  _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                  _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                  _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                } else {
                  _5119 = _5051;
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = _4405;
                  _5123 = _4404;
                  _5124 = _5048;
                  _5125 = _5049;
                  _5126 = _5050;
                }
              } else {
                _4885 = saturate(_4399);  // [sem: _4399_sat]
                _4886 = 1.0f - _4341;
                _4887 = 1.0f - _4407;
                _4888 = _4887 * _4887;
                _4891 = ((_4888 * _4888) * _4887) + _4407;
                _4892 = 1.0f - _4885;
                _4893 = _4892 * _4892;
                _4898 = 1.0f - _4402;
                _4899 = _4898 * _4898;
                _4926 = (_4885 * 0.31830987f) * ((((_4407 * ((((_4886 * 34.5f) + -59.0f) * _4886) + 24.5f)) * exp2(-0.0f - (max(((_4886 * 73.2f) + -21.2f), 8.9f) * sqrt(_4404)))) + _4891) + ((((1.0f - ((_4893 * _4893) * (_4892 * 0.75f))) * (1.0f - ((_4899 * _4899) * (_4898 * 0.75f)))) - _4891) * saturate((_4886 * 2.2f) + -0.5f)));
                _4929 = saturate(1.0f - saturate(_4405));  // [sem: expr_sat]
                _4930 = _4929 * _4929;
                _4932 = (_4930 * _4930) * _4929;
                _4935 = _4932 * saturate(_4338 * 50.0f);
                _4936 = 1.0f - _4932;
                _4940 = (_4936 * _4337) + _4935;
                _4941 = (_4936 * _4338) + _4935;
                _4942 = (_4936 * _4339) + _4935;
                if (!(_4245 == 29)) {
                  _4944 = saturate(_4400);  // [sem: _4400_sat]
                  _4945 = 1.0f - _4340;
                  _4957 = (((_4404 * _4341) - _4404) * _4404) + 1.0f;
                  _4961 = (_4341 / ((_4957 * _4957) * 3.1415927f)) * (0.5f / ((((_4402 * _4945) + _4340) * _4400) + (_4402 * ((_4400 * _4945) + _4340))));
                  _4972 = (max((_4961 * _4940), 0.0f) * _4944);
                  _4973 = (max((_4961 * _4941), 0.0f) * _4944);
                  _4974 = (max((_4961 * _4942), 0.0f) * _4944);
                } else {
                  _4972 = 0.0f;
                  _4973 = 0.0f;
                  _4974 = 0.0f;
                }
                if (_4314) {
                  if (_4245 == 65) {
                    _5018 = _4972;
                    _5019 = _4973;
                    _5020 = _4974;
                    _5025 = max(1e-06f, _exposure2.x);
                    _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                    _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                    _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                    _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                    _5122 = _4405;
                    _5123 = _4404;
                    _5124 = _5018;
                    _5125 = _5019;
                    _5126 = _5020;
                  } else {
                    _4982 = 1.0f - _4346;
                    _4994 = (((_4404 * _4347) - _4404) * _4404) + 1.0f;
                    _4998 = (_4347 / ((_4994 * _4994) * 3.1415927f)) * (0.5f / ((((_4402 * _4982) + _4346) * _4400) + (_4402 * ((_4400 * _4982) + _4346))));
                    _5005 = saturate(_4400) * 0.39990234f;
                    _5013 = ((max((_4998 * _4940), 0.0f) * _5005) + (_4972 * 0.60009766f));
                    _5014 = ((max((_4998 * _4941), 0.0f) * _5005) + (_4973 * 0.60009766f));
                    _5015 = ((max((_4998 * _4942), 0.0f) * _5005) + (_4974 * 0.60009766f));
                    if (_4245 == 65) {
                      _5018 = _5013;
                      _5019 = _5014;
                      _5020 = _5015;
                      _5025 = max(1e-06f, _exposure2.x);
                      _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                      _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                      _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                      _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                      _5122 = _4405;
                      _5123 = _4404;
                      _5124 = _5018;
                      _5125 = _5019;
                      _5126 = _5020;
                    } else {
                      _5048 = _5013;
                      _5049 = _5014;
                      _5050 = _5015;
                      _5051 = _4926;
                      _5052 = _4926;
                      _5053 = _4926;
                      if (_4283) {
                        _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                        _5060 = _1760 - (_5056 * _4278);
                        _5061 = _1761 - (_5056 * _4279);
                        _5062 = _1762 - (_5056 * _4280);
                        _5063 = _4384 - _5060;
                        _5064 = _4385 - _5061;
                        _5065 = _4386 - _5062;
                        _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                        _5068 = _5063 * _5067;
                        _5069 = _5064 * _5067;
                        _5070 = _5065 * _5067;
                        _5071 = -0.0f - _5060;
                        _5072 = -0.0f - _5061;
                        _5073 = -0.0f - _5062;
                        _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                        _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                        _5079 = saturate(_4400);  // [sem: _4400_sat]
                        _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                        _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                        _5119 = _5051;
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                        _5123 = _5077;
                        _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                        _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                        _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                      } else {
                        _5119 = _5051;
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _4405;
                        _5123 = _4404;
                        _5124 = _5048;
                        _5125 = _5049;
                        _5126 = _5050;
                      }
                    }
                  }
                } else {
                  _5013 = _4972;
                  _5014 = _4973;
                  _5015 = _4974;
                  if (_4245 == 65) {
                    _5018 = _5013;
                    _5019 = _5014;
                    _5020 = _5015;
                    _5025 = max(1e-06f, _exposure2.x);
                    _5034 = ((_4885 * 50.265484f) * exp2(log2(saturate(dot(float3(_4278, _4279, _4280), float3(_1760, _1761, _1762)))) * 16.0f)) / (((_5025 * _5025) * 1e+06f) + 1.0f);
                    _5119 = ((((_5034 * _4196) - _4926) * _4244) + _4926);
                    _5120 = ((((_5034 * _4197) - _4926) * _4244) + _4926);
                    _5121 = ((((_5034 * _4198) - _4926) * _4244) + _4926);
                    _5122 = _4405;
                    _5123 = _4404;
                    _5124 = _5018;
                    _5125 = _5019;
                    _5126 = _5020;
                  } else {
                    _5048 = _5013;
                    _5049 = _5014;
                    _5050 = _5015;
                    _5051 = _4926;
                    _5052 = _4926;
                    _5053 = _4926;
                    if (_4283) {
                      _5056 = dot(float3(_1760, _1761, _1762), float3(_4278, _4279, _4280)) * 2.0f;
                      _5060 = _1760 - (_5056 * _4278);
                      _5061 = _1761 - (_5056 * _4279);
                      _5062 = _1762 - (_5056 * _4280);
                      _5063 = _4384 - _5060;
                      _5064 = _4385 - _5061;
                      _5065 = _4386 - _5062;
                      _5067 = rsqrt(dot(float3(_5063, _5064, _5065), float3(_5063, _5064, _5065)));  // [sem: invLength]
                      _5068 = _5063 * _5067;
                      _5069 = _5064 * _5067;
                      _5070 = _5065 * _5067;
                      _5071 = -0.0f - _5060;
                      _5072 = -0.0f - _5061;
                      _5073 = -0.0f - _5062;
                      _5075 = saturate(dot(float3(_4228, _4229, _4230), float3(_5071, _5072, _5073)));  // [sem: expr_sat]
                      _5077 = saturate(dot(float3(_4278, _4279, _4280), float3(_5068, _5069, _5070)));  // [sem: expr_sat]
                      _5079 = saturate(_4400);  // [sem: _4400_sat]
                      _5090 = 1.0f - ((_5077 * _5077) * 0.9f);
                      _5093 = (0.03183099f / (_5090 * _5090)) * (0.5f / ((((_5075 * 0.9f) + 0.1f) * _4400) + (_5075 * ((_4400 * 0.9f) + 0.1f))));
                      _5119 = _5051;
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = dot(float3(_5071, _5072, _5073), float3(_5068, _5069, _5070));
                      _5123 = _5077;
                      _5124 = (((float(half(max((_5093 * _4196), 0.0f) * _5079)) - _5048) * 0.875f) + _5048);
                      _5125 = (((float(half(max((_5093 * _4197), 0.0f) * _5079)) - _5049) * 0.875f) + _5049);
                      _5126 = (((float(half(max((_5093 * _4198), 0.0f) * _5079)) - _5050) * 0.875f) + _5050);
                    } else {
                      _5119 = _5051;
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _4405;
                      _5123 = _4404;
                      _5124 = _5048;
                      _5125 = _5049;
                      _5126 = _5050;
                    }
                  }
                }
              }
            } else {
              _5119 = _4700;
              _5120 = _4701;
              _5121 = _4702;
              _5122 = _4405;
              _5123 = _4404;
              _5124 = _4697;
              _5125 = _4698;
              _5126 = _4699;
            }
            _5148 = select(_4706, _4877, _5124) * _3906;
            _5149 = select(_4706, _4878, _5125) * _3907;
            _5150 = select(_4706, _4879, _5126) * _3908;
            _5158 = _5122;
            _5159 = _5123;
            _5160 = select(_4706, 0.0f, _4694);
            _5161 = select(_4706, 0.0f, _4695);
            _5162 = select(_4706, 0.0f, _4696);
            _5163 = select(_4706, (_5148 + _4874), _5148);
            _5164 = select(_4706, (_5149 + _4875), _5149);
            _5165 = select(_4706, (_5150 + _4876), _5150);
            _5166 = (select(_4706, _4880, (-0.0f - min(-0.0f, (-0.0f - _5119)))) * _3906);
            _5167 = (select(_4706, _4881, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3907);
            _5168 = (select(_4706, _4882, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3908);
          } else {
            _5158 = _4405;
            _5159 = _4404;
            _5160 = _4694;
            _5161 = _4695;
            _5162 = _4696;
            _5163 = _4697;
            _5164 = _4698;
            _5165 = _4699;
            _5166 = _4700;
            _5167 = _4701;
            _5168 = _4702;
          }
        }
      } else {
        _5158 = _4405;
        _5159 = _4404;
        _5160 = _4694;
        _5161 = _4695;
        _5162 = _4696;
        _5163 = _4697;
        _5164 = _4698;
        _5165 = _4699;
        _5166 = _4700;
        _5167 = _4701;
        _5168 = _4702;
      }
    }
    if (_4367) {
      _5172 = max(0.0f, (0.3f - _4399)) * 0.23190688f;
      _5180 = ((_5172 * _3906) + _5166);
      _5181 = ((_5172 * _3907) + _5167);
      _5182 = ((_5172 * _3908) + _5168);
    } else {
      _5180 = _5166;
      _5181 = _5167;
      _5182 = _5168;
    }
    _5184 = 1.0f - (_5158 * 0.85f);
    if (_4314) {
      _5188 = max(4.0f, _4372);
      _5189 = _5188 * _5188;
      _5191 = exp2(_5189 * -225.4211f);
      _5196 = exp2(_5189 * -29.807749f);
      _5204 = exp2(_5189 * -7.7149463f);
      _5210 = exp2(_5189 * -2.5444357f);
      _5212 = _5210 * 0.007f;
      _5217 = exp2(_5189 * -0.72497237f);
      _5232 = saturate(dot(float3(_4384, _4385, _4386), float3((-0.0f - _3385), (-0.0f - _3386), (-0.0f - _3387))) + 0.3f) * 0.31830987f;
      _5520 = ((_5232 * ((((((_5196 * 0.1f) + (_5191 * 0.233f)) + (_5204 * 0.118f)) + (_5210 * 0.113f)) + (_5217 * 0.358f)) + (exp2(_5189 * -0.19469568f) * 0.078f))) + _5180);
      _5521 = ((_5232 * (((((_5196 * 0.336f) + (_5191 * 0.455f)) + (_5204 * 0.198f)) + _5212) + (_5217 * 0.004f))) + _5181);
      _5522 = ((_5232 * (((_5196 * 0.344f) + (_5191 * 0.649f)) + _5212)) + _5182);
      _5523 = _5520 * _4388;
      _5524 = _5521 * _4389;
      _5525 = _5522 * _4390;
      _5527 = (_5163 * _4388) * _3906;
      _5529 = (_5164 * _4389) * _3907;
      _5531 = (_5165 * _4390) * _3908;
      bool __branch_chain_5519;
      if (_4245 == 97) {
        _5547 = _5527;
        _5548 = _5529;
        _5549 = _5531;
        _5550 = _5523;
        _5551 = _5524;
        _5552 = _5525;
        _5553 = _5160;
        _5554 = _5161;
        _5555 = _5162;
        _5556 = _3906;
        _5557 = _3907;
        _5558 = _3908;
        __branch_chain_5519 = true;
      } else {
        _5534 = _5527;
        _5535 = _5529;
        _5536 = _5531;
        _5537 = _5523;
        _5538 = _5524;
        _5539 = _5525;
        _5540 = _5160;
        _5541 = _5161;
        _5542 = _5162;
        _5543 = _3906;
        _5544 = _3907;
        _5545 = _3908;
        if (_4349) {
          _5547 = _5534;
          _5548 = _5535;
          _5549 = _5536;
          _5550 = _5537;
          _5551 = _5538;
          _5552 = _5539;
          _5553 = _5540;
          _5554 = _5541;
          _5555 = _5542;
          _5556 = _5543;
          _5557 = _5544;
          _5558 = _5545;
          __branch_chain_5519 = true;
        } else {
          _5688 = _5537;
          _5689 = _5538;
          _5690 = _5539;
          _5691 = _5540;
          _5692 = _5541;
          _5693 = _5542;
          _5694 = _5534;
          _5695 = _5535;
          _5696 = _5536;
          __branch_chain_5519 = false;
        }
      }
      if (__branch_chain_5519) {
        if ((_122 < 1000.0f) && (_3893 == 0.0h)) {
          if (!(abs(_3386) > 0.99f)) {
            _5566 = -0.0f - _3387;
            _5568 = rsqrt(dot(float3(_5566, 0.0f, _3385), float3(_5566, 0.0f, _3385)));  // [sem: invLength]
            _5572 = (_5568 * _5566);
            _5573 = (_5568 * _3385);
          } else {
            _5572 = 1.0f;
            _5573 = 0.0f;
          }
          _5575 = -0.0f - (_3386 * _5573);
          _5578 = (_5573 * _3385) - (_5572 * _3387);
          _5579 = _5572 * _3386;
          _5581 = rsqrt(dot(float3(_5575, _5578, _5579), float3(_5575, _5578, _5579)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5589 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5572, 0.0f, _5573), float3(_3986, _3987, _3989)), dot(float3((_5581 * _5575), (_5578 * _5581), (_5581 * _5579)), float3(_3986, _3987, _3989))), 0.0f);
          _5593 = _5589.x + -0.5f;
          _5594 = _5589.y + -0.5f;
          _5595 = _5589.z + -0.5f;
          _5597 = rsqrt(dot(float3(_5593, _5594, _5595), float3(_5593, _5594, _5595)));  // [sem: invLength]
          _5601 = (_5593 * _5597) + _4278;
          _5602 = (_5594 * _5597) + _4279;
          _5603 = (_5595 * _5597) + _4280;
          _5605 = rsqrt(dot(float3(_5601, _5602, _5603), float3(_5601, _5602, _5603)));  // [sem: invLength]
          _5606 = _5601 * _5605;
          _5607 = _5602 * _5605;
          _5608 = _5603 * _5605;
          _5620 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5621 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
          _5624 = saturate(_5620 * _5620);  // [sem: expr_sat]
          _5625 = saturate(_5621 * _5621);  // [sem: expr_sat]
          _5639 = dot(float3((-0.0f - _5606), (-0.0f - _5607), (-0.0f - _5608)), float3(_4384, _4385, _4386));
          _5641 = saturate(dot(float3(_5606, _5607, _5608), float3(_1760, _1761, _1762)));  // [sem: expr_sat]
          _5643 = saturate(1.0f - _5158);  // [sem: expr_sat]
          _5644 = _5643 * _5643;
          _5646 = (_5644 * _5644) * _5643;
          _5662 = 1.0f - ((_5159 * _5159) * 0.9999f);
          _5669 = (max((((3.1830987e-05f / (_5662 * _5662)) * (0.5f / ((((_5641 * 0.9999f) + 0.0001f) * _5639) + (_5641 * ((_5639 * 0.9999f) + 0.0001f))))) * (lerp(_5646, 1.0f, 0.08f))), 0.0f) * saturate(_5639)) + (exp2(log2(saturate(dot(float3(_1760, _1761, _1762), float3(_5606, _5607, _5608)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5674 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5625 * _5625) * (3.0f - (_5625 * 2.0f)))) * (1.0f - ((_5624 * _5624) * (3.0f - (_5624 * 2.0f)))));
          _5688 = _5550;
          _5689 = _5551;
          _5690 = _5552;
          _5691 = _5553;
          _5692 = _5554;
          _5693 = _5555;
          _5694 = ((((_5674 * _4388) * _5556) * _5669) + _5547);
          _5695 = ((((_5674 * _4389) * _5557) * _5669) + _5548);
          _5696 = ((((_5674 * _4390) * _5558) * _5669) + _5549);
        } else {
          _5688 = _5550;
          _5689 = _5551;
          _5690 = _5552;
          _5691 = _5553;
          _5692 = _5554;
          _5693 = _5555;
          _5694 = _5547;
          _5695 = _5548;
          _5696 = _5549;
        }
      }
    } else {
      if (_4410) {
        _5242 = dot(float3(_4196, _4197, _4198), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5245 = _5242 + (_1695 - (_5242 * _1695));
        _5252 = (pow(_3906, 1.2f));
        _5253 = (pow(_3907, 1.2f));
        _5254 = (pow(_3908, 1.2f));
        _5260 = saturate(abs(dot(float3(_4384, _4385, _4386), float3(_1646, _1647, _1648))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5269 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5260, _4206, saturate(sqrt(sqrt(_4196)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5272 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5260, _4206, saturate(sqrt(sqrt(_4197)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5275 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5260, _4206, saturate(sqrt(sqrt(_4198)))), 0.0f);
        _5284 = min(0.99f, _5269.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5285 = min(0.99f, _5272.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5286 = min(0.99f, _5275.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5287 = min(0.99f, _5269.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5288 = min(0.99f, _5272.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5289 = min(0.99f, _5275.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5290 = _5284 * _5284;
        _5291 = _5285 * _5285;
        _5292 = _5286 * _5286;
        _5293 = _5287 * _5287;
        _5294 = _5288 * _5288;
        _5295 = _5289 * _5289;
        _5296 = _5293 * _5287;
        _5297 = _5294 * _5288;
        _5298 = _5295 * _5289;
        _5299 = 1.0f - _5290;
        _5300 = 1.0f - _5291;
        _5301 = 1.0f - _5292;
        _5311 = _5299 * _5299;
        _5312 = _5300 * _5300;
        _5313 = _5301 * _5301;
        _5314 = _5311 * _5299;
        _5315 = _5312 * _5300;
        _5316 = _5313 * _5301;
        _5324 = min(max(_4206, 0.18f), 0.6f);
        _5325 = _5324 * _5324;
        _5326 = _5325 * 0.25f;
        _5327 = _5325 * 4.0f;
        _5329 = (_5285 + _5284) + _5286;
        _5330 = _5284 / _5329;
        _5331 = _5285 / _5329;
        _5332 = _5286 / _5329;
        _5333 = dot(float3(_5325, _5326, _5327), float3(_5330, _5331, _5332));
        _5334 = _5333 * _5333;
        _5338 = (asin(min(max(dot(float3(_1646, _1647, _1648), float3(_1760, _1761, _1762)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1646, _1647, _1648), float3(_4384, _4385, _4386)), -1.0f), 1.0f))) * 0.5f;
        _5339 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5330, _5331, _5332));
        _5349 = _5339 * _5339;
        _5372 = (_5288 + _5287) + _5289;
        _5376 = dot(float3(_5325, _5326, _5327), float3((_5287 / _5372), (_5288 / _5372), (_5289 / _5372)));
        _5380 = sqrt((_5376 * _5376) + (_5334 * 2.0f));
        _5398 = (_5376 * 3.0f) + (_5333 * 2.0f);
        _5405 = (((_5296 + _5287) * ((_5290 * 0.7f) + 1.0f)) * _5380) / ((_5398 * _5296) + _5287);
        _5406 = (((_5297 + _5288) * ((_5291 * 0.7f) + 1.0f)) * _5380) / ((_5398 * _5297) + _5288);
        _5407 = (((_5298 + _5289) * ((_5292 * 0.7f) + 1.0f)) * _5380) / ((_5398 * _5298) + _5289);
        _5411 = _5338 - (((_5349 * (((_5290 * 4.0f) * _5293) + (_5311 * 2.0f))) * (1.0f - ((_5293 * 2.0f) / _5311))) / _5314);
        _5418 = _5338 - (((_5349 * (((_5291 * 4.0f) * _5294) + (_5312 * 2.0f))) * (1.0f - ((_5294 * 2.0f) / _5312))) / _5315);
        _5425 = _5338 - (((_5349 * (((_5292 * 4.0f) * _5295) + (_5313 * 2.0f))) * (1.0f - ((_5295 * 2.0f) / _5313))) / _5316);
        _5433 = (1.0f - _1644) * 2.1f;
        _5454 = (_1644 * 0.31830987f) * saturate(_4399);
        _5501 = _5252;
        _5502 = _5253;
        _5503 = _5254;
        _5504 = (((_5245 * _4388) * _5252) * ((((((_5296 * _5290) / _5314) + ((_5287 * _5290) / _5299)) * _5433) * exp2((((_5411 * _5411) * -0.5f) / ((_5405 * _5405) + _5334)) * 1.442695f)) + _5160));
        _5505 = (((_5245 * _4389) * _5253) * ((((((_5297 * _5291) / _5315) + ((_5288 * _5291) / _5300)) * _5433) * exp2((((_5418 * _5418) * -0.5f) / ((_5406 * _5406) + _5334)) * 1.442695f)) + _5161));
        _5506 = (((_5245 * _4390) * _5254) * ((((((_5298 * _5292) / _5316) + ((_5289 * _5292) / _5301)) * _5433) * exp2((((_5425 * _5425) * -0.5f) / ((_5407 * _5407) + _5334)) * 1.442695f)) + _5162));
        _5507 = (_5454 * _5252);
        _5508 = (_5454 * _5253);
        _5509 = (_5454 * _5254);
        _5534 = ((_5163 * _4388) * _5501);
        _5535 = ((_5164 * _4389) * _5502);
        _5536 = ((_5165 * _4390) * _5503);
        _5537 = (_5507 * _4388);
        _5538 = (_5508 * _4389);
        _5539 = (_5509 * _4390);
        _5540 = _5504;
        _5541 = _5505;
        _5542 = _5506;
        _5543 = _5501;
        _5544 = _5502;
        _5545 = _5503;
        if (_4349) {
          _5547 = _5534;
          _5548 = _5535;
          _5549 = _5536;
          _5550 = _5537;
          _5551 = _5538;
          _5552 = _5539;
          _5553 = _5540;
          _5554 = _5541;
          _5555 = _5542;
          _5556 = _5543;
          _5557 = _5544;
          _5558 = _5545;
          if ((_122 < 1000.0f) && (_3893 == 0.0h)) {
            if (!(abs(_3386) > 0.99f)) {
              _5566 = -0.0f - _3387;
              _5568 = rsqrt(dot(float3(_5566, 0.0f, _3385), float3(_5566, 0.0f, _3385)));  // [sem: invLength]
              _5572 = (_5568 * _5566);
              _5573 = (_5568 * _3385);
            } else {
              _5572 = 1.0f;
              _5573 = 0.0f;
            }
            _5575 = -0.0f - (_3386 * _5573);
            _5578 = (_5573 * _3385) - (_5572 * _3387);
            _5579 = _5572 * _3386;
            _5581 = rsqrt(dot(float3(_5575, _5578, _5579), float3(_5575, _5578, _5579)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5589 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5572, 0.0f, _5573), float3(_3986, _3987, _3989)), dot(float3((_5581 * _5575), (_5578 * _5581), (_5581 * _5579)), float3(_3986, _3987, _3989))), 0.0f);
            _5593 = _5589.x + -0.5f;
            _5594 = _5589.y + -0.5f;
            _5595 = _5589.z + -0.5f;
            _5597 = rsqrt(dot(float3(_5593, _5594, _5595), float3(_5593, _5594, _5595)));  // [sem: invLength]
            _5601 = (_5593 * _5597) + _4278;
            _5602 = (_5594 * _5597) + _4279;
            _5603 = (_5595 * _5597) + _4280;
            _5605 = rsqrt(dot(float3(_5601, _5602, _5603), float3(_5601, _5602, _5603)));  // [sem: invLength]
            _5606 = _5601 * _5605;
            _5607 = _5602 * _5605;
            _5608 = _5603 * _5605;
            _5620 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5621 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
            _5624 = saturate(_5620 * _5620);  // [sem: expr_sat]
            _5625 = saturate(_5621 * _5621);  // [sem: expr_sat]
            _5639 = dot(float3((-0.0f - _5606), (-0.0f - _5607), (-0.0f - _5608)), float3(_4384, _4385, _4386));
            _5641 = saturate(dot(float3(_5606, _5607, _5608), float3(_1760, _1761, _1762)));  // [sem: expr_sat]
            _5643 = saturate(1.0f - _5158);  // [sem: expr_sat]
            _5644 = _5643 * _5643;
            _5646 = (_5644 * _5644) * _5643;
            _5662 = 1.0f - ((_5159 * _5159) * 0.9999f);
            _5669 = (max((((3.1830987e-05f / (_5662 * _5662)) * (0.5f / ((((_5641 * 0.9999f) + 0.0001f) * _5639) + (_5641 * ((_5639 * 0.9999f) + 0.0001f))))) * (lerp(_5646, 1.0f, 0.08f))), 0.0f) * saturate(_5639)) + (exp2(log2(saturate(dot(float3(_1760, _1761, _1762), float3(_5606, _5607, _5608)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5674 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5625 * _5625) * (3.0f - (_5625 * 2.0f)))) * (1.0f - ((_5624 * _5624) * (3.0f - (_5624 * 2.0f)))));
            _5688 = _5550;
            _5689 = _5551;
            _5690 = _5552;
            _5691 = _5553;
            _5692 = _5554;
            _5693 = _5555;
            _5694 = ((((_5674 * _4388) * _5556) * _5669) + _5547);
            _5695 = ((((_5674 * _4389) * _5557) * _5669) + _5548);
            _5696 = ((((_5674 * _4390) * _5558) * _5669) + _5549);
          } else {
            _5688 = _5550;
            _5689 = _5551;
            _5690 = _5552;
            _5691 = _5553;
            _5692 = _5554;
            _5693 = _5555;
            _5694 = _5547;
            _5695 = _5548;
            _5696 = _5549;
          }
        } else {
          _5688 = _5537;
          _5689 = _5538;
          _5690 = _5539;
          _5691 = _5540;
          _5692 = _5541;
          _5693 = _5542;
          _5694 = _5534;
          _5695 = _5535;
          _5696 = _5536;
        }
      } else {
        if (_4366) {
          if (_4245 == 97) {
            _5547 = ((_5163 * _4388) * _3906);
            _5548 = ((_5164 * _4389) * _3907);
            _5549 = ((_5165 * _4390) * _3908);
            _5550 = (_5180 * _4388);
            _5551 = (_5181 * _4389);
            _5552 = (_5182 * _4390);
            _5553 = _5160;
            _5554 = _5161;
            _5555 = _5162;
            _5556 = _3906;
            _5557 = _3907;
            _5558 = _3908;
            if ((_122 < 1000.0f) && (_3893 == 0.0h)) {
              if (!(abs(_3386) > 0.99f)) {
                _5566 = -0.0f - _3387;
                _5568 = rsqrt(dot(float3(_5566, 0.0f, _3385), float3(_5566, 0.0f, _3385)));  // [sem: invLength]
                _5572 = (_5568 * _5566);
                _5573 = (_5568 * _3385);
              } else {
                _5572 = 1.0f;
                _5573 = 0.0f;
              }
              _5575 = -0.0f - (_3386 * _5573);
              _5578 = (_5573 * _3385) - (_5572 * _3387);
              _5579 = _5572 * _3386;
              _5581 = rsqrt(dot(float3(_5575, _5578, _5579), float3(_5575, _5578, _5579)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5589 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5572, 0.0f, _5573), float3(_3986, _3987, _3989)), dot(float3((_5581 * _5575), (_5578 * _5581), (_5581 * _5579)), float3(_3986, _3987, _3989))), 0.0f);
              _5593 = _5589.x + -0.5f;
              _5594 = _5589.y + -0.5f;
              _5595 = _5589.z + -0.5f;
              _5597 = rsqrt(dot(float3(_5593, _5594, _5595), float3(_5593, _5594, _5595)));  // [sem: invLength]
              _5601 = (_5593 * _5597) + _4278;
              _5602 = (_5594 * _5597) + _4279;
              _5603 = (_5595 * _5597) + _4280;
              _5605 = rsqrt(dot(float3(_5601, _5602, _5603), float3(_5601, _5602, _5603)));  // [sem: invLength]
              _5606 = _5601 * _5605;
              _5607 = _5602 * _5605;
              _5608 = _5603 * _5605;
              _5620 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5621 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
              _5624 = saturate(_5620 * _5620);  // [sem: expr_sat]
              _5625 = saturate(_5621 * _5621);  // [sem: expr_sat]
              _5639 = dot(float3((-0.0f - _5606), (-0.0f - _5607), (-0.0f - _5608)), float3(_4384, _4385, _4386));
              _5641 = saturate(dot(float3(_5606, _5607, _5608), float3(_1760, _1761, _1762)));  // [sem: expr_sat]
              _5643 = saturate(1.0f - _5158);  // [sem: expr_sat]
              _5644 = _5643 * _5643;
              _5646 = (_5644 * _5644) * _5643;
              _5662 = 1.0f - ((_5159 * _5159) * 0.9999f);
              _5669 = (max((((3.1830987e-05f / (_5662 * _5662)) * (0.5f / ((((_5641 * 0.9999f) + 0.0001f) * _5639) + (_5641 * ((_5639 * 0.9999f) + 0.0001f))))) * (lerp(_5646, 1.0f, 0.08f))), 0.0f) * saturate(_5639)) + (exp2(log2(saturate(dot(float3(_1760, _1761, _1762), float3(_5606, _5607, _5608)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5674 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5625 * _5625) * (3.0f - (_5625 * 2.0f)))) * (1.0f - ((_5624 * _5624) * (3.0f - (_5624 * 2.0f)))));
              _5688 = _5550;
              _5689 = _5551;
              _5690 = _5552;
              _5691 = _5553;
              _5692 = _5554;
              _5693 = _5555;
              _5694 = ((((_5674 * _4388) * _5556) * _5669) + _5547);
              _5695 = ((((_5674 * _4389) * _5557) * _5669) + _5548);
              _5696 = ((((_5674 * _4390) * _5558) * _5669) + _5549);
            } else {
              _5688 = _5550;
              _5689 = _5551;
              _5690 = _5552;
              _5691 = _5553;
              _5692 = _5554;
              _5693 = _5555;
              _5694 = _5547;
              _5695 = _5548;
              _5696 = _5549;
            }
          } else {
            if ((uint)((int)(_4245) + (int)(-105)) < (uint)2) {
              _5501 = _3906;
              _5502 = _3907;
              _5503 = _3908;
              _5504 = _5160;
              _5505 = _5161;
              _5506 = _5162;
              _5507 = _5180;
              _5508 = _5181;
              _5509 = _5182;
              _5534 = ((_5163 * _4388) * _5501);
              _5535 = ((_5164 * _4389) * _5502);
              _5536 = ((_5165 * _4390) * _5503);
              _5537 = (_5507 * _4388);
              _5538 = (_5508 * _4389);
              _5539 = (_5509 * _4390);
              _5540 = _5504;
              _5541 = _5505;
              _5542 = _5506;
              _5543 = _5501;
              _5544 = _5502;
              _5545 = _5503;
              if (_4349) {
                _5547 = _5534;
                _5548 = _5535;
                _5549 = _5536;
                _5550 = _5537;
                _5551 = _5538;
                _5552 = _5539;
                _5553 = _5540;
                _5554 = _5541;
                _5555 = _5542;
                _5556 = _5543;
                _5557 = _5544;
                _5558 = _5545;
                if ((_122 < 1000.0f) && (_3893 == 0.0h)) {
                  if (!(abs(_3386) > 0.99f)) {
                    _5566 = -0.0f - _3387;
                    _5568 = rsqrt(dot(float3(_5566, 0.0f, _3385), float3(_5566, 0.0f, _3385)));  // [sem: invLength]
                    _5572 = (_5568 * _5566);
                    _5573 = (_5568 * _3385);
                  } else {
                    _5572 = 1.0f;
                    _5573 = 0.0f;
                  }
                  _5575 = -0.0f - (_3386 * _5573);
                  _5578 = (_5573 * _3385) - (_5572 * _3387);
                  _5579 = _5572 * _3386;
                  _5581 = rsqrt(dot(float3(_5575, _5578, _5579), float3(_5575, _5578, _5579)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5589 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5572, 0.0f, _5573), float3(_3986, _3987, _3989)), dot(float3((_5581 * _5575), (_5578 * _5581), (_5581 * _5579)), float3(_3986, _3987, _3989))), 0.0f);
                  _5593 = _5589.x + -0.5f;
                  _5594 = _5589.y + -0.5f;
                  _5595 = _5589.z + -0.5f;
                  _5597 = rsqrt(dot(float3(_5593, _5594, _5595), float3(_5593, _5594, _5595)));  // [sem: invLength]
                  _5601 = (_5593 * _5597) + _4278;
                  _5602 = (_5594 * _5597) + _4279;
                  _5603 = (_5595 * _5597) + _4280;
                  _5605 = rsqrt(dot(float3(_5601, _5602, _5603), float3(_5601, _5602, _5603)));  // [sem: invLength]
                  _5606 = _5601 * _5605;
                  _5607 = _5602 * _5605;
                  _5608 = _5603 * _5605;
                  _5620 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5621 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5624 = saturate(_5620 * _5620);  // [sem: expr_sat]
                  _5625 = saturate(_5621 * _5621);  // [sem: expr_sat]
                  _5639 = dot(float3((-0.0f - _5606), (-0.0f - _5607), (-0.0f - _5608)), float3(_4384, _4385, _4386));
                  _5641 = saturate(dot(float3(_5606, _5607, _5608), float3(_1760, _1761, _1762)));  // [sem: expr_sat]
                  _5643 = saturate(1.0f - _5158);  // [sem: expr_sat]
                  _5644 = _5643 * _5643;
                  _5646 = (_5644 * _5644) * _5643;
                  _5662 = 1.0f - ((_5159 * _5159) * 0.9999f);
                  _5669 = (max((((3.1830987e-05f / (_5662 * _5662)) * (0.5f / ((((_5641 * 0.9999f) + 0.0001f) * _5639) + (_5641 * ((_5639 * 0.9999f) + 0.0001f))))) * (lerp(_5646, 1.0f, 0.08f))), 0.0f) * saturate(_5639)) + (exp2(log2(saturate(dot(float3(_1760, _1761, _1762), float3(_5606, _5607, _5608)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5674 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5625 * _5625) * (3.0f - (_5625 * 2.0f)))) * (1.0f - ((_5624 * _5624) * (3.0f - (_5624 * 2.0f)))));
                  _5688 = _5550;
                  _5689 = _5551;
                  _5690 = _5552;
                  _5691 = _5553;
                  _5692 = _5554;
                  _5693 = _5555;
                  _5694 = ((((_5674 * _4388) * _5556) * _5669) + _5547);
                  _5695 = ((((_5674 * _4389) * _5557) * _5669) + _5548);
                  _5696 = ((((_5674 * _4390) * _5558) * _5669) + _5549);
                } else {
                  _5688 = _5550;
                  _5689 = _5551;
                  _5690 = _5552;
                  _5691 = _5553;
                  _5692 = _5554;
                  _5693 = _5555;
                  _5694 = _5547;
                  _5695 = _5548;
                  _5696 = _5549;
                }
              } else {
                _5688 = _5537;
                _5689 = _5538;
                _5690 = _5539;
                _5691 = _5540;
                _5692 = _5541;
                _5693 = _5542;
                _5694 = _5534;
                _5695 = _5535;
                _5696 = _5536;
              }
            } else {
              if (!(_4372 >= 999.9f)) {
                _5485 = ((max(0.002f, _4372) * 0.4f) / ((_4244 * 100.0f) + 0.1f));
              } else {
                _5485 = 1000.0f;
              }
              _5486 = _5485 * _5485;
              _5496 = (((_4244 * 0.25f) * (0.022082746f / (_5184 * _5184))) * max(0.0f, (0.3f - _4399))) * ((exp2(_5486 * -0.48089835f) * 3.0f) + exp2(_5486 * -1.442695f));
              _5520 = (_5496 + _5180);
              _5521 = (_5496 + _5181);
              _5522 = (_5496 + _5182);
              _5523 = _5520 * _4388;
              _5524 = _5521 * _4389;
              _5525 = _5522 * _4390;
              _5527 = (_5163 * _4388) * _3906;
              _5529 = (_5164 * _4389) * _3907;
              _5531 = (_5165 * _4390) * _3908;
              bool __branch_chain_5519;
              if (_4245 == 97) {
                _5547 = _5527;
                _5548 = _5529;
                _5549 = _5531;
                _5550 = _5523;
                _5551 = _5524;
                _5552 = _5525;
                _5553 = _5160;
                _5554 = _5161;
                _5555 = _5162;
                _5556 = _3906;
                _5557 = _3907;
                _5558 = _3908;
                __branch_chain_5519 = true;
              } else {
                _5534 = _5527;
                _5535 = _5529;
                _5536 = _5531;
                _5537 = _5523;
                _5538 = _5524;
                _5539 = _5525;
                _5540 = _5160;
                _5541 = _5161;
                _5542 = _5162;
                _5543 = _3906;
                _5544 = _3907;
                _5545 = _3908;
                if (_4349) {
                  _5547 = _5534;
                  _5548 = _5535;
                  _5549 = _5536;
                  _5550 = _5537;
                  _5551 = _5538;
                  _5552 = _5539;
                  _5553 = _5540;
                  _5554 = _5541;
                  _5555 = _5542;
                  _5556 = _5543;
                  _5557 = _5544;
                  _5558 = _5545;
                  __branch_chain_5519 = true;
                } else {
                  _5688 = _5537;
                  _5689 = _5538;
                  _5690 = _5539;
                  _5691 = _5540;
                  _5692 = _5541;
                  _5693 = _5542;
                  _5694 = _5534;
                  _5695 = _5535;
                  _5696 = _5536;
                  __branch_chain_5519 = false;
                }
              }
              if (__branch_chain_5519) {
                if ((_122 < 1000.0f) && (_3893 == 0.0h)) {
                  if (!(abs(_3386) > 0.99f)) {
                    _5566 = -0.0f - _3387;
                    _5568 = rsqrt(dot(float3(_5566, 0.0f, _3385), float3(_5566, 0.0f, _3385)));  // [sem: invLength]
                    _5572 = (_5568 * _5566);
                    _5573 = (_5568 * _3385);
                  } else {
                    _5572 = 1.0f;
                    _5573 = 0.0f;
                  }
                  _5575 = -0.0f - (_3386 * _5573);
                  _5578 = (_5573 * _3385) - (_5572 * _3387);
                  _5579 = _5572 * _3386;
                  _5581 = rsqrt(dot(float3(_5575, _5578, _5579), float3(_5575, _5578, _5579)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5589 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5572, 0.0f, _5573), float3(_3986, _3987, _3989)), dot(float3((_5581 * _5575), (_5578 * _5581), (_5581 * _5579)), float3(_3986, _3987, _3989))), 0.0f);
                  _5593 = _5589.x + -0.5f;
                  _5594 = _5589.y + -0.5f;
                  _5595 = _5589.z + -0.5f;
                  _5597 = rsqrt(dot(float3(_5593, _5594, _5595), float3(_5593, _5594, _5595)));  // [sem: invLength]
                  _5601 = (_5593 * _5597) + _4278;
                  _5602 = (_5594 * _5597) + _4279;
                  _5603 = (_5595 * _5597) + _4280;
                  _5605 = rsqrt(dot(float3(_5601, _5602, _5603), float3(_5601, _5602, _5603)));  // [sem: invLength]
                  _5606 = _5601 * _5605;
                  _5607 = _5602 * _5605;
                  _5608 = _5603 * _5605;
                  _5620 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5621 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5624 = saturate(_5620 * _5620);  // [sem: expr_sat]
                  _5625 = saturate(_5621 * _5621);  // [sem: expr_sat]
                  _5639 = dot(float3((-0.0f - _5606), (-0.0f - _5607), (-0.0f - _5608)), float3(_4384, _4385, _4386));
                  _5641 = saturate(dot(float3(_5606, _5607, _5608), float3(_1760, _1761, _1762)));  // [sem: expr_sat]
                  _5643 = saturate(1.0f - _5158);  // [sem: expr_sat]
                  _5644 = _5643 * _5643;
                  _5646 = (_5644 * _5644) * _5643;
                  _5662 = 1.0f - ((_5159 * _5159) * 0.9999f);
                  _5669 = (max((((3.1830987e-05f / (_5662 * _5662)) * (0.5f / ((((_5641 * 0.9999f) + 0.0001f) * _5639) + (_5641 * ((_5639 * 0.9999f) + 0.0001f))))) * (lerp(_5646, 1.0f, 0.08f))), 0.0f) * saturate(_5639)) + (exp2(log2(saturate(dot(float3(_1760, _1761, _1762), float3(_5606, _5607, _5608)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5674 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5625 * _5625) * (3.0f - (_5625 * 2.0f)))) * (1.0f - ((_5624 * _5624) * (3.0f - (_5624 * 2.0f)))));
                  _5688 = _5550;
                  _5689 = _5551;
                  _5690 = _5552;
                  _5691 = _5553;
                  _5692 = _5554;
                  _5693 = _5555;
                  _5694 = ((((_5674 * _4388) * _5556) * _5669) + _5547);
                  _5695 = ((((_5674 * _4389) * _5557) * _5669) + _5548);
                  _5696 = ((((_5674 * _4390) * _5558) * _5669) + _5549);
                } else {
                  _5688 = _5550;
                  _5689 = _5551;
                  _5690 = _5552;
                  _5691 = _5553;
                  _5692 = _5554;
                  _5693 = _5555;
                  _5694 = _5547;
                  _5695 = _5548;
                  _5696 = _5549;
                }
              }
            }
          }
        } else {
          _5520 = _5180;
          _5521 = _5181;
          _5522 = _5182;
          _5523 = _5520 * _4388;
          _5524 = _5521 * _4389;
          _5525 = _5522 * _4390;
          _5527 = (_5163 * _4388) * _3906;
          _5529 = (_5164 * _4389) * _3907;
          _5531 = (_5165 * _4390) * _3908;
          bool __branch_chain_5519;
          if (_4245 == 97) {
            _5547 = _5527;
            _5548 = _5529;
            _5549 = _5531;
            _5550 = _5523;
            _5551 = _5524;
            _5552 = _5525;
            _5553 = _5160;
            _5554 = _5161;
            _5555 = _5162;
            _5556 = _3906;
            _5557 = _3907;
            _5558 = _3908;
            __branch_chain_5519 = true;
          } else {
            _5534 = _5527;
            _5535 = _5529;
            _5536 = _5531;
            _5537 = _5523;
            _5538 = _5524;
            _5539 = _5525;
            _5540 = _5160;
            _5541 = _5161;
            _5542 = _5162;
            _5543 = _3906;
            _5544 = _3907;
            _5545 = _3908;
            if (_4349) {
              _5547 = _5534;
              _5548 = _5535;
              _5549 = _5536;
              _5550 = _5537;
              _5551 = _5538;
              _5552 = _5539;
              _5553 = _5540;
              _5554 = _5541;
              _5555 = _5542;
              _5556 = _5543;
              _5557 = _5544;
              _5558 = _5545;
              __branch_chain_5519 = true;
            } else {
              _5688 = _5537;
              _5689 = _5538;
              _5690 = _5539;
              _5691 = _5540;
              _5692 = _5541;
              _5693 = _5542;
              _5694 = _5534;
              _5695 = _5535;
              _5696 = _5536;
              __branch_chain_5519 = false;
            }
          }
          if (__branch_chain_5519) {
            if ((_122 < 1000.0f) && (_3893 == 0.0h)) {
              if (!(abs(_3386) > 0.99f)) {
                _5566 = -0.0f - _3387;
                _5568 = rsqrt(dot(float3(_5566, 0.0f, _3385), float3(_5566, 0.0f, _3385)));  // [sem: invLength]
                _5572 = (_5568 * _5566);
                _5573 = (_5568 * _3385);
              } else {
                _5572 = 1.0f;
                _5573 = 0.0f;
              }
              _5575 = -0.0f - (_3386 * _5573);
              _5578 = (_5573 * _3385) - (_5572 * _3387);
              _5579 = _5572 * _3386;
              _5581 = rsqrt(dot(float3(_5575, _5578, _5579), float3(_5575, _5578, _5579)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5589 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5572, 0.0f, _5573), float3(_3986, _3987, _3989)), dot(float3((_5581 * _5575), (_5578 * _5581), (_5581 * _5579)), float3(_3986, _3987, _3989))), 0.0f);
              _5593 = _5589.x + -0.5f;
              _5594 = _5589.y + -0.5f;
              _5595 = _5589.z + -0.5f;
              _5597 = rsqrt(dot(float3(_5593, _5594, _5595), float3(_5593, _5594, _5595)));  // [sem: invLength]
              _5601 = (_5593 * _5597) + _4278;
              _5602 = (_5594 * _5597) + _4279;
              _5603 = (_5595 * _5597) + _4280;
              _5605 = rsqrt(dot(float3(_5601, _5602, _5603), float3(_5601, _5602, _5603)));  // [sem: invLength]
              _5606 = _5601 * _5605;
              _5607 = _5602 * _5605;
              _5608 = _5603 * _5605;
              _5620 = abs(((_103 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5621 = abs(1.0f - ((_104 * 2.0f) * _bufferSizeAndInvSize.w));
              _5624 = saturate(_5620 * _5620);  // [sem: expr_sat]
              _5625 = saturate(_5621 * _5621);  // [sem: expr_sat]
              _5639 = dot(float3((-0.0f - _5606), (-0.0f - _5607), (-0.0f - _5608)), float3(_4384, _4385, _4386));
              _5641 = saturate(dot(float3(_5606, _5607, _5608), float3(_1760, _1761, _1762)));  // [sem: expr_sat]
              _5643 = saturate(1.0f - _5158);  // [sem: expr_sat]
              _5644 = _5643 * _5643;
              _5646 = (_5644 * _5644) * _5643;
              _5662 = 1.0f - ((_5159 * _5159) * 0.9999f);
              _5669 = (max((((3.1830987e-05f / (_5662 * _5662)) * (0.5f / ((((_5641 * 0.9999f) + 0.0001f) * _5639) + (_5641 * ((_5639 * 0.9999f) + 0.0001f))))) * (lerp(_5646, 1.0f, 0.08f))), 0.0f) * saturate(_5639)) + (exp2(log2(saturate(dot(float3(_1760, _1761, _1762), float3(_5606, _5607, _5608)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5674 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5625 * _5625) * (3.0f - (_5625 * 2.0f)))) * (1.0f - ((_5624 * _5624) * (3.0f - (_5624 * 2.0f)))));
              _5688 = _5550;
              _5689 = _5551;
              _5690 = _5552;
              _5691 = _5553;
              _5692 = _5554;
              _5693 = _5555;
              _5694 = ((((_5674 * _4388) * _5556) * _5669) + _5547);
              _5695 = ((((_5674 * _4389) * _5557) * _5669) + _5548);
              _5696 = ((((_5674 * _4390) * _5558) * _5669) + _5549);
            } else {
              _5688 = _5550;
              _5689 = _5551;
              _5690 = _5552;
              _5691 = _5553;
              _5692 = _5554;
              _5693 = _5555;
              _5694 = _5547;
              _5695 = _5548;
              _5696 = _5549;
            }
          }
        }
      }
    }
    _5703 = _5688 + _3894;
    _5704 = _5689 + _3895;
    _5705 = _5690 + _3896;
    _5708 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5708)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5708)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5703)), (half)(half(_5704)), (half)(half(_5705)), 1.0f);
    }
    _5723 = ((uint)(_4245 & 24) > (uint)23);
    if (_4317) {
      _5740 = saturate(exp2((_4312 * _4312) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5740 = select((_cavityParams.z > 0.0f), select(_187, 0.0f, _1754), 1.0f);  // [sem: expr_sat]
    }
    _5755 = select(_4314, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5740) * select((_186 && _5723), (1.0f - _1754), 1.0f)));
    _5759 = min(60000.0f, (_5755 * (((_3604 * _3341) * _3609) - min(0.0f, (-0.0f - _5694)))));
    _5760 = min(60000.0f, (_5755 * (((_3605 * _3342) * _3609) - min(0.0f, (-0.0f - _5695)))));
    _5761 = min(60000.0f, (_5755 * (((_3606 * _3343) * _3609) - min(0.0f, (-0.0f - _5696)))));
    _5764 = 1.0f - _renderParams.x;
    _5771 = half((_renderParams.x * _4196) + _5764);
    _5772 = half((_renderParams.x * _4197) + _5764);
    _5773 = half((_renderParams.x * _4198) + _5764);
    if (_4314 && (_renderParams2.x == 0.0f)) {
      _5789 = (half)(exp2((half)((half)(log2(_5771)) * 0.5h)));
      _5790 = (half)(exp2((half)((half)(log2(_5772)) * 0.5h)));
      _5791 = (half)(exp2((half)((half)(log2(_5773)) * 0.5h)));
    } else {
      _5789 = _5771;
      _5790 = _5772;
      _5791 = _5773;
    }
    _5796 = select(((_4313 == 54) || ((_4245 & -5) == 33)), 0.0f, _3893);
    _5797 = float(_5789);
    _5798 = float(_5790);
    _5799 = float(_5791);
    if (_4286) {
      _5806 = saturate(((_5798 + _5797) + _5799) * 1.2f);  // [sem: expr_sat]
    } else {
      _5806 = 1.0f;  // [sem: expr_sat]
    }
    _5807 = float(_5796);
    _5813 = (0.7f / min(max(max(max(_5797, _5798), _5799), 0.01f), 0.7f)) * _5806;
    _5820 = ((_5813 * _5797) + -0.04f) * _5807;
    _5821 = ((_5813 * _5798) + -0.04f) * _5807;
    _5822 = ((_5813 * _5799) + -0.04f) * _5807;
    _5823 = _5820 + 0.04f;
    _5824 = _5821 + 0.04f;
    _5825 = _5822 + 0.04f;
    if (_4343 || (_4409 || (_4408 || ((_4245 == 33) || (_4245 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5837 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1768), (1.0f - max(0.02f, float(_278)))), 0.0f);
      _5841 = _5837.x;
      _5842 = _5837.y;
    } else {
      _5841 = _3602;
      _5842 = _3603;
    }
    _5846 = (_5841 * _5823) + _5842;
    _5847 = (_5841 * _5824) + _5842;
    _5848 = (_5841 * _5825) + _5842;
    _5850 = (1.0f - _5841) - _5842;
    _5857 = ((0.96f - _5820) * 0.04761905f) + _5823;
    _5858 = ((0.96f - _5821) * 0.04761905f) + _5824;
    _5859 = ((0.96f - _5822) * 0.04761905f) + _5825;
    _5876 = saturate(1.0f - _3888);  // [sem: expr_sat]
    _5877 = (((_5846 * _5857) / (1.0f - (_5850 * _5857))) * _5850) * _5876;
    _5878 = (((_5847 * _5858) / (1.0f - (_5850 * _5858))) * _5850) * _5876;
    _5879 = (((_5848 * _5859) / (1.0f - (_5850 * _5859))) * _5850) * _5876;
    _5890 = float(1.0h - _5796);
    _5900 = half(((_5797 * _5890) * saturate((1.0f - _5846) - _5877)) + _5877);
    _5901 = half(((_5798 * _5890) * saturate((1.0f - _5847) - _5878)) + _5878);
    _5902 = half(((_5799 * _5890) * saturate((1.0f - _5848) - _5879)) + _5879);
    _5904 = float(_5900);
    _5905 = float(_5901);
    _5906 = float(_5902);
    if (_4245 == 65) {
      _5910 = max(1e-06f, _exposure2.x);
      _5918 = ((pow(_4402, 16.0f)) * 50.265484f) / (((_5910 * _5910) * 1e+06f) + 1.0f);
      _5935 = (((((_5904 * _5703) * _5918) - _5703) * _1718) + _5703);
      _5936 = (((((_5905 * _5704) * _5918) - _5704) * _1718) + _5704);
      _5937 = (((((_5906 * _5705) * _5918) - _5705) * _1718) + _5705);
    } else {
      _5935 = _5703;
      _5936 = _5704;
      _5937 = _5705;
    }
    _5941 = (min(65535.0f, _5691) + _3897) + (_5935 * _5904);
    _5942 = (min(65535.0f, _5692) + _3898) + (_5936 * _5905);
    _5943 = (min(65535.0f, _5693) + _3899) + (_5937 * _5906);
    _5972 = exp2((saturate(_1074) * 20.0f) + -8.0f) + -0.00390625f;
    _5973 = _5972 * select((_1071 < 0.04045f), (_1071 * 0.07739938f), exp2(log2((_1071 + 0.055f) * 0.94786733f) * 2.4f));
    _5974 = _5972 * select((_1072 < 0.04045f), (_1072 * 0.07739938f), exp2(log2((_1072 + 0.055f) * 0.94786733f) * 2.4f));
    _5975 = _5972 * select((_1073 < 0.04045f), (_1073 * 0.07739938f), exp2(log2((_1073 + 0.055f) * 0.94786733f) * 2.4f));
    _5988 = ((_5973 * 0.61312f) + (_5974 * 0.33951f)) + (_5975 * 0.04737f);
    _5989 = ((_5973 * 0.0702f) + (_5974 * 0.91636f)) + (_5975 * 0.01345f);
    _5990 = ((_5973 * 0.02062f) + (_5974 * 0.10958f)) + (_5975 * 0.8698f);
    if (_1005) {
      _5996 = (_5988 + _5941);
      _5997 = (_5989 + _5942);
      _5998 = (_5990 + _5943);
    } else {
      _5996 = _5941;
      _5997 = _5942;
      _5998 = _5943;
    }
    _6002 = _5996 + (_5759 * _5807);
    _6003 = _5997 + (_5760 * _5807);
    _6004 = _5998 + (_5761 * _5807);
    if (!(((_130 || _132) || _134) || _136)) {
      _6006 = QuadReadLaneAt(_6002, 0);
      _6007 = QuadReadLaneAt(_6003, 0);
      _6008 = QuadReadLaneAt(_6004, 0);
      _6009 = QuadReadLaneAt(_6002, 1);
      _6010 = QuadReadLaneAt(_6003, 1);
      _6011 = QuadReadLaneAt(_6004, 1);
      _6015 = QuadReadLaneAt(_6002, 2);
      _6016 = QuadReadLaneAt(_6003, 2);
      _6017 = QuadReadLaneAt(_6004, 2);
      _6021 = QuadReadLaneAt(_6002, 3);
      _6022 = QuadReadLaneAt(_6003, 3);
      _6023 = QuadReadLaneAt(_6004, 3);
      _6031 = ((((_6009 + _6006) + _6015) + _6021) * 0.25f);
      _6032 = ((((_6010 + _6007) + _6016) + _6022) * 0.25f);
      _6033 = ((((_6011 + _6008) + _6017) + _6023) * 0.25f);
    } else {
      _6031 = _6002;
      _6032 = _6003;
      _6033 = _6004;
    }
    [branch]
    if ((((int)(_102) | (int)(_100)) & 1) == 0) {
      _6038 = dot(float3(_6031, _6032, _6033), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _6031), min(60000.0f, _6032), min(60000.0f, _6033), min(60000.0f, select((_2346 != 0), (-0.0f - _6038), _6038)));
    }
    if (_5723) {
      _6059 = ((_5796 == 0.0h) && (((_5900 < 0.010002136h) && (_5901 < 0.010002136h)) && (_5902 < 0.010002136h)));
    } else {
      _6059 = false;
    }
    if ((_5723 || ((_4245 == 96) || (_4409 || ((_4245 & -4) == 64)))) || ((_122 <= 10.0f) && _4343)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5759)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5760)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5761)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3355)))))));
      _6092 = _5996;
      _6093 = _5997;
      _6094 = _5998;
    } else {
      _6092 = (_5996 + _5759);
      _6093 = (_5997 + _5760);
      _6094 = (_5998 + _5761);
    }
    if (_1005 && ((uint)((int)(_4245) + (int)(-52)) > (uint)15)) {
      _6099 = dot(float3(_5988, _5989, _5990), float3(0.212671f, 0.71516f, 0.072169f));
      _6103 = max((max(_6099, 1.0f) / max(_6099, 0.1f)), 0.0f);
      _6114 = ((_6092 - _5988) + (_6103 * _5988));
      _6115 = ((_6093 - _5989) + (_6103 * _5989));
      _6116 = ((_6094 - _5990) + (_6103 * _5990));
    } else {
      _6114 = _6092;
      _6115 = _6093;
      _6116 = _6094;
    }
    _6117 = min(60000.0f, _6114);
    _6118 = min(60000.0f, _6115);
    _6119 = min(60000.0f, _6116);
    if (!_127) {
      [branch]
      if (_6059) {
        _6124 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _6125 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _6126 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _6131 = (_6124 + _6117);
        _6132 = (_6125 + _6118);
        _6133 = (_6126 + _6119);
      } else {
        _6131 = _6117;
        _6132 = _6118;
        _6133 = _6119;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6142 = dot(float3(_6131, _6132, _6133), float3(0.212671f, 0.71516f, 0.072169f));
        _6143 = min((max(0.01f, _exposure3.w) * 4096.0f), _6142);
        _6147 = max(1e-09f, _6142);
        _6152 = ((_6143 * _6131) / _6147);
        _6153 = ((_6143 * _6132) / _6147);
        _6154 = ((_6143 * _6133) / _6147);
      } else {
        _6152 = _6131;
        _6153 = _6132;
        _6154 = _6133;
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
        float _rndx_ao = lerp(1.0f, saturate(_1695), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6152 *= _rndx_ao;
        _6153 *= _rndx_ao;
        _6154 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_6152, _6153, _6154, 1.0f);
    }
  }
}
