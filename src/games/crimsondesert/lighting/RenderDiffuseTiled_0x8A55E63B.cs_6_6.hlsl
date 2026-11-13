// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t144, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t153, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t154, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t43, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t212, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t193, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t175, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t76, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t78, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t79, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t8, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t69, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t70, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t27, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t62, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t80, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t28, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t81, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t66, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t65, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t85, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t86, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t67, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t23, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t87, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t25, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t27, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t74, space36);

Texture2D<float3> __3__36__0__0__g_glareSourceSpecularPrev : register(t119, space36);

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t95, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u42, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u11, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u12, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u9, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u13, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u14, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u15, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u20, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b22, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b36, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b50, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b32, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b33, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b35, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b1, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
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

SamplerState __3__40__0__0__g_samplerPoint : register(s4, space40);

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
  // RenoDX: >>> [Patch: FoliageTransmissionState] [Version: 1.16.00]
  // Description: Declares per-invocation foliage transmission accumulators at main-function scope so the structurally consolidated lighting branch can write them and the later clean-decompile output join can consume them. They remain zero when the gated hook does not run.
  float _rndx_foliageTransR = 0.0f;
  float _rndx_foliageTransG = 0.0f;
  float _rndx_foliageTransB = 0.0f;
  // RenoDX: <<< [Patch: FoliageTransmissionState]
  int _65;
  int _66;
  int4 _74;
  int _75;
  int _76;
  int _77;
  int _78;
  int _84;
  int _88;
  uint _94;
  uint _96;
  float _99;
  float _100;
  float _102;
  float _103;
  float _104;
  float _105;
  float _107;
  uint2 _110;
  int _112;
  float _114;
  float _115;
  float _116;
  bool _121;
  float _122;
  float _123;
  bool _124;
  float _125;
  bool _126;
  float _127;
  bool _128;
  float _129;
  bool _130;
  half _271;
  half _272;
  half _273;
  half _274;
  half _275;
  int _459;
  int _508;
  int _509;
  float _510;
  float _511;
  bool _621;
  bool _622;
  float _851;
  float _852;
  bool _1054;
  half _1062;
  float _1115;
  float _1126;
  float _1127;
  float _1135;
  half _1136;
  half _1137;
  float _1138;
  half _1139;
  half _1140;
  half _1141;
  bool _1171;
  float _1180;
  float _1221;
  float _1222;
  float _1310;
  float _1388;
  float _1565;
  float _1566;
  float _1567;
  float _1568;
  int _1569;
  float _1732;
  int _1733;
  float _1790;
  float _1801;
  float _1833;
  float _1918;
  float _1919;
  float _1920;
  float _1921;
  float _1926;
  float _1951;
  float _1979;
  bool _1991;
  half _1998;
  float _2016;
  float _2117;
  float _2134;
  float _2138;
  float _2159;
  float _2265;
  bool _2266;
  float _2267;
  float _2282;
  float _2291;
  float _2308;
  float _2420;
  int _2421;
  int _2422;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  float _2567;
  float _2568;
  float _2569;
  float _2570;
  float _2640;
  float _2650;
  float _2651;
  float _2652;
  bool _2727;
  bool _2728;
  float _2766;
  float _2767;
  float _2768;
  float _2769;
  float _2835;
  float _2838;
  float _2839;
  float _2840;
  float _2841;
  float _2876;
  float _2877;
  float _2878;
  float _2893;
  float _2894;
  float _2895;
  float _2896;
  float _2925;
  float _2926;
  float _2927;
  float _2928;
  float _2929;
  half _2936;
  half _2937;
  half _2938;
  half _2939;
  half _2940;
  float _2941;
  half _2980;
  half _2981;
  half _2982;
  float _2997;
  float _2998;
  float _2999;
  float _3023;
  float _3057;
  float _3081;
  float _3146;
  float _3243;
  float _3244;
  float _3245;
  bool _3302;
  bool _3311;
  bool _3314;
  bool _3315;
  int _3329;
  float _3374;
  float _3375;
  float _3376;
  bool _3456;
  float _3464;
  float _3475;
  float _3510;
  float _3517;
  float _3518;
  float _3519;
  float _3568;
  float _3569;
  float _3570;
  float _3579;
  float _3594;
  float _3595;
  float _3596;
  float _3637;
  float _3660;
  float _3716;
  bool _3811;
  half _3812;
  half _3813;
  half _3814;
  float _3859;
  float _3860;
  float _3861;
  float _3904;
  float _3905;
  float _3906;
  float _4063;
  float _4064;
  float _4065;
  bool _4077;
  float _4118;
  float _4119;
  float _4120;
  float _4135;
  float _4136;
  float _4137;
  float _4156;
  float _4157;
  float _4158;
  bool _137;
  uint4 _139;
  float4 _145;
  half _154;
  half _158;
  half _163;
  half _172;
  half _176;
  uint _179;
  bool _180;
  bool _181;
  float _191;
  float _192;
  float _193;
  float _195;
  half _199;
  half _200;
  half _201;
  int _202;
  bool _203;
  half _216;
  half _217;
  float _222;
  float _223;
  float _227;
  float _229;
  float _236;
  float _237;
  float _238;
  float _240;
  float _243;
  float _244;
  float _245;
  float _246;
  float _253;
  float _254;
  float _255;
  half _277;
  half _278;
  half _279;
  half _280;
  half _284;
  half _285;
  half _286;
  half _302;
  half _303;
  half _304;
  bool _305;
  bool _306;
  bool _307;
  int _311;
  float _314;
  uint _326;
  uint _334;
  uint _342;
  uint _350;
  uint _358;
  uint _366;
  uint _374;
  uint _382;
  uint _390;
  uint _398;
  uint _406;
  uint _414;
  uint _422;
  uint _430;
  uint _438;
  uint _446;
  float _470;
  int _488;
  int _489;
  float _494;
  float _495;
  int4 _514;
  int _519;
  int _523;
  int _527;
  int _531;
  float _536;
  float _541;
  float _542;
  float _543;
  float _544;
  float _557;
  float _558;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  float _568;
  float _569;
  float _570;
  int _571;
  int _572;
  int _573;
  int _574;
  bool _610;
  float _624;
  float _629;
  float _631;
  bool _656;
  bool _657;
  bool _658;
  int4 _687;
  float _706;
  float _707;
  float _708;
  float _710;
  float _714;
  float _715;
  float _716;
  float _732;
  float _733;
  float _734;
  float _736;
  float _755;
  float _756;
  float _757;
  float _759;
  float _778;
  float _779;
  float _780;
  float _782;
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
  int _840;
  float _853;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  bool _869;
  float _886;
  float _887;
  float _888;
  float _889;
  float _890;
  float _891;
  float _896;
  float _897;
  float _898;
  float _899;
  float _903;
  float _912;
  float _913;
  float _914;
  float _915;
  half4 _917;
  uint _927;
  half4 _928;
  uint _941;
  half4 _942;
  half4 _955;
  float4 _969;
  float4 _976;
  float4 _986;
  float4 _996;
  float _1012;
  float _1013;
  float _1014;
  half2 _1016;
  half2 _1023;
  half2 _1031;
  half2 _1039;
  float _1064;
  float _1066;
  float _1068;
  float _1069;
  float _1070;
  float _1071;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  float _1078;
  float _1079;
  float _1080;
  float _1081;
  float _1083;
  float _1084;
  float _1085;
  float _1086;
  float _1102;
  float _1103;
  float _1104;
  float _1105;
  float _1107;
  bool _1109;
  uint _1117;
  half _1128;
  bool _1130;
  float _1142;
  float _1143;
  float _1144;
  float _1145;
  float _1146;
  float _1147;
  float _1149;
  int _1150;
  bool _1151;
  float _1182;
  float _1183;
  float _1184;
  float _1186;
  float _1187;
  float _1188;
  float _1190;
  float _1191;
  float _1192;
  float _1194;
  float _1195;
  float _1196;
  float _1208;
  float2 _1215;
  float _1224;
  float _1225;
  float _1226;
  float _1227;
  float _1228;
  float _1236;
  float _1238;
  float _1239;
  float _1242;
  float _1243;
  int _1246;
  int _1247;
  float _1248;
  float _1249;
  float _1252;
  float _1253;
  float _1254;
  float _1255;
  int4 _1257;
  int _1280;
  float _1301;
  float _1302;
  float _1303;
  float _1305;
  float _1306;
  float _1307;
  float _1316;
  float _1317;
  float _1318;
  float _1319;
  float _1320;
  float _1321;
  float _1325;
  float _1342;
  float _1343;
  float _1346;
  bool _1361;
  float _1363;
  float _1365;
  int _1368;
  bool _1369;
  float _1372;
  float _1373;
  float _1374;
  float _1394;
  float _1399;
  float _1400;
  float _1401;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1406;
  float _1408;
  float _1421;
  float _1422;
  float _1423;
  float _1424;
  int _1426;
  int _1427;
  int _1428;
  int _1429;
  bool _1451;
  int _1453;
  bool _1455;
  int _1457;
  bool _1459;
  int _1461;
  bool _1463;
  bool _1476;
  bool _1485;
  bool _1507;
  int4 _1571;
  float _1590;
  float _1591;
  float _1592;
  float _1594;
  float _1599;
  float _1614;
  float _1615;
  float _1616;
  float _1618;
  float _1623;
  float _1638;
  float _1639;
  float _1640;
  float _1642;
  float _1647;
  float _1662;
  float _1663;
  float _1664;
  float _1666;
  float _1671;
  float _1674;
  float _1691;
  float _1692;
  float _1693;
  float _1694;
  float _1699;
  float _1701;
  float _1703;
  float _1705;
  float _1707;
  float _1708;
  float _1709;
  float _1710;
  int _1713;
  int _1714;
  int _1722;
  int _1724;
  float _1735;
  float _1737;
  float _1740;
  float _1743;
  uint _1744;
  half4 _1746;
  uint _1751;
  half4 _1752;
  half4 _1757;
  half4 _1762;
  float _1767;
  float _1776;
  float _1781;
  float _1792;
  float _1794;
  float _1797;
  float _1802;
  float4 _1805;
  float _1810;
  float _1813;
  float _1815;
  float _1816;
  float _1817;
  float _1818;
  float _1828;
  float _1874;
  float _1875;
  float _1876;
  float _1892;
  float _1893;
  float _1894;
  float _1897;
  float _1913;
  float _1933;
  float _1934;
  float _1935;
  float _1942;
  float _1943;
  float _1944;
  float _1952;
  float _1958;
  float _1968;
  float _1969;
  float _1970;
  float _1971;
  float _1999;
  float _2000;
  float _2004;
  float _2019;
  float _2020;
  float _2022;
  float _2023;
  float _2024;
  float _2026;
  float _2027;
  float _2028;
  float _2030;
  float _2031;
  float _2032;
  float _2034;
  float _2035;
  float _2036;
  float _2038;
  float _2042;
  float _2046;
  float _2048;
  float _2056;
  float _2057;
  float _2058;
  float _2059;
  float _2060;
  float _2061;
  float _2062;
  float _2069;
  float _2073;
  float _2074;
  float _2075;
  float _2076;
  float _2077;
  float _2079;
  float _2082;
  float _2108;
  float _2119;
  float _2125;
  bool _2126;
  float _2140;
  float _2144;
  float _2148;
  float _2160;
  float _2161;
  float _2174;
  float _2175;
  float _2176;
  float _2177;
  float _2194;
  float _2195;
  float _2196;
  float _2197;
  float _2217;
  float _2233;
  float _2235;
  float _2251;
  float _2268;
  float _2269;
  float _2287;
  float _2301;
  float _2309;
  float _2316;
  float _2317;
  float _2320;
  float _2321;
  int _2324;
  int _2325;
  float _2326;
  float _2327;
  float _2328;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2338;
  float _2341;
  int4 _2357;
  int _2364;
  float _2393;
  float _2394;
  float _2395;
  float _2396;
  uint _2427;
  half4 _2429;
  uint _2442;
  half4 _2443;
  half4 _2460;
  half4 _2477;
  float _2506;
  float _2508;
  float _2510;
  float _2512;
  float _2513;
  float _2522;
  float _2525;
  float _2526;
  float _2528;
  float _2535;
  float _2573;
  float _2575;
  float _2578;
  float _2579;
  float _2580;
  float _2581;
  float _2594;
  float _2604;
  float _2605;
  float _2606;
  float _2616;
  float _2621;
  bool _2622;
  int _2624;
  float _2630;
  float _2642;
  bool _2643;
  float _2644;
  float2 _2657;
  float _2668;
  float _2699;
  float _2701;
  float _2702;
  float _2703;
  float4 _2708;
  int _2732;
  bool _2738;
  int _2741;
  int _2742;
  float _2748;
  float _2749;
  float4 _2760;
  float _2771;
  float _2773;
  float _2776;
  float _2779;
  float _2792;
  float _2793;
  float _2794;
  float _2799;
  int _2801;
  float _2804;
  float _2815;
  float _2833;
  float _2845;
  bool _2846;
  float _2849;
  float _2897;
  float _2898;
  float _2899;
  float _2904;
  float _2907;
  float _2914;
  float _2915;
  half4 _2943;
  float _2947;
  float _2948;
  float _2949;
  uint _2952;
  float _2968;
  float _2969;
  float _2970;
  float _2972;
  float _2984;
  bool _2985;
  float _2988;
  float _2991;
  float _2992;
  float _2994;
  float _2995;
  float _3002;
  float _3006;
  float _3008;
  float _3012;
  float _3014;
  float _3015;
  float _3018;
  float _3025;
  float _3030;
  float _3032;
  float _3040;
  float _3042;
  float _3046;
  float _3048;
  float _3049;
  float _3052;
  float _3059;
  float _3064;
  float _3066;
  float _3072;
  float _3073;
  float _3074;
  float _3075;
  float _3083;
  float _3085;
  float _3086;
  float _3087;
  float _3088;
  float _3090;
  float _3091;
  float _3097;
  float _3102;
  float _3104;
  float _3108;
  float _3116;
  float _3123;
  float2 _3150;
  int _3154;
  float _3167;
  float _3168;
  float _3172;
  float _3174;
  float _3190;
  float _3191;
  float _3192;
  float _3208;
  float _3210;
  float _3216;
  float _3224;
  float _3228;
  float _3231;
  float _3237;
  float _3256;
  float _3257;
  float _3265;
  float _3267;
  float _3274;
  float _3275;
  float _3276;
  float _3277;
  float _3294;
  bool _3305;
  float _3316;
  float _3317;
  float _3318;
  bool _3332;
  float _3336;
  float _3337;
  float _3338;
  float _3339;
  float _3341;
  float _3342;
  float _3350;
  float _3355;
  float _3356;
  float _3357;
  float _3359;
  float _3360;
  float _3361;
  float _3362;
  float _3365;
  float _3368;
  float _3369;
  float _3371;
  float _3372;
  float _3377;
  float _3378;
  float _3379;
  float _3380;
  float _3381;
  float _3382;
  float _3383;
  float _3385;
  float _3386;
  float _3387;
  float _3388;
  float _3389;
  float _3390;
  float _3392;
  float _3394;
  float _3397;
  float _3399;
  float _3400;
  float _3401;
  float _3402;
  float _3403;
  float _3404;
  float _3405;
  float _3408;
  float _3409;
  float _3410;
  float _3415;
  float _3416;
  float _3444;
  int _3445;
  bool _3465;
  float _3466;
  float _3467;
  float _3468;
  float _3481;
  float _3491;
  float _3492;
  float _3493;
  float _3494;
  bool _3495;
  bool _3498;
  float _3500;
  float _3511;
  float _3522;
  float _3523;
  float _3525;
  float _3528;
  float _3529;
  float _3537;
  float _3538;
  float _3550;
  float _3554;
  float _3586;
  float _3600;
  float _3601;
  float _3602;
  int _3604;
  uint _3605;
  bool _3620;
  float _3627;
  float _3639;
  float _3644;
  float _3648;
  float _3650;
  float _3651;
  float _3654;
  float _3662;
  float _3666;
  float _3668;
  float _3672;
  float _3688;
  float _3692;
  float _3693;
  float _3694;
  float _3696;
  float _3697;
  float _3707;
  float _3708;
  float _3709;
  float _3717;
  float _3723;
  float _3730;
  float _3731;
  float _3732;
  float _3733;
  float _3734;
  float _3735;
  float _3739;
  float _3740;
  float _3741;
  float _3743;
  float _3750;
  float _3751;
  float _3752;
  float _3769;
  float _3770;
  float _3771;
  float _3772;
  float _3783;
  half _3793;
  half _3794;
  half _3795;
  float _3797;
  float _3815;
  float _3816;
  float _3817;
  float _3818;
  float _3819;
  float _3820;
  float _3830;
  float _3831;
  float _3832;
  float _3834;
  float _3835;
  float _3836;
  float _3837;
  float _3838;
  float _3839;
  float _3843;
  float _3844;
  float _3845;
  float _3849;
  float _3850;
  float _3851;
  bool _3864;
  float _3866;
  float _3879;
  float _3880;
  float _3881;
  float _3882;
  float _3883;
  float _3884;
  float _3888;
  float _3889;
  float _3890;
  float _3894;
  float _3895;
  float _3896;
  int _3921;
  float _3926;
  float _3929;
  float _3930;
  float _3937;
  float _3938;
  float _3939;
  float _3945;
  float _3949;
  float _3953;
  float _3954;
  float _3958;
  float _3959;
  int _3961;
  int _3962;
  float _3963;
  float _3964;
  float _3965;
  float _3967;
  int _3971;
  int _3972;
  float _3992;
  float _3993;
  float _3995;
  float _4005;
  float3 _4007;
  float _4017;
  float _4018;
  float _4019;
  float _4025;
  float _4029;
  float _4036;
  float _4037;
  float _4038;
  float3 _4043;
  float _4050;
  float _4051;
  float _4052;
  bool _4078;
  int _4105;
  float _4121;
  float _4122;
  float _4123;
  float _4128;
  float _4129;
  float _4130;
  float _4139;
  float _4143;
  float _4146;
  float _4147;
  float _4151;
  int _52[4];
  _65 = (int)(SV_GroupID.x) & 15;
  _66 = (uint)((uint)(_65)) >> 2;
  _74 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _75 = _74.x;
  _76 = _74.y;
  _77 = _74.z;
  _78 = _74.w;
  _52[0] = _75;
  _52[1] = _76;
  _52[2] = _77;
  _52[3] = _78;
  _84 = _52[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _88 = select((((int)(SV_GroupID.x) & 16) == 0), _84, ((uint)((uint)(_84)) >> 16));
  _94 = (uint)((uint)((uint)((int)((int)(_65) - (int)((int)(_66) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_88)) << 5)) & 8160));
  _96 = (uint)((uint)((uint)((int)(_66) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_88)) >> 3) & 8160));
  _99 = ((float)((uint)((uint)(_94)))) + 0.5f;
  _100 = ((float)((uint)((uint)(_96)))) + 0.5f;
  _102 = _bufferSizeAndInvSize.z;
  _103 = _bufferSizeAndInvSize.w;
  _104 = _99 * _102;
  _105 = _100 * _103;
  _107 = __3__36__0__0__g_depth.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_depth_load]
  _110 = __3__36__0__0__g_stencil.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _112 = _110.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _114 = _nearFarProj.x;
  _115 = max(1e-07f, _107.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _116 = _114 / _115;
  _121 = ((_107.x < 1e-07f) || (_107.x == 1.0f)) || (_112 == 10);
  _122 = (float)((bool)(_121));
  _123 = QuadReadLaneAt(_122, 0);
  _124 = !(_123 == 0.0f);
  _125 = QuadReadLaneAt(_122, 1);
  _126 = !(_125 == 0.0f);
  _127 = QuadReadLaneAt(_122, 2);
  _128 = !(_127 == 0.0f);
  _129 = QuadReadLaneAt(_122, 3);
  _130 = !(_129 == 0.0f);
  if (!(((_124 && _126) && _128) && _130)) {
    _137 = ((_124 || _126) || _128) || _130;
    _139 = __3__36__0__0__g_baseColor.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _145 = __3__36__0__0__g_normal.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_normal_load]
    _154 = half(((float)((uint)((uint)(((uint)((uint)(_139.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _158 = half(((float)((uint)((uint)(_139.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _163 = half(((float)((uint)((uint)(((uint)((uint)(_139.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _172 = half(((float)((uint)((uint)(((uint)((uint)(_139.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _176 = half(((float)((uint)((uint)(_139.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _179 = (uint)((_145.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _180 = (_179 == 1);
    _181 = (_179 == 3);
    _191 = (saturate(_145.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _192 = (saturate(_145.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _193 = (saturate(_145.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _195 = rsqrt(dot(float3(_191, _192, _193), float3(_191, _192, _193)));  // [sem: invLength]
    _199 = half(_195 * _191);
    _200 = half(_195 * _192);
    _201 = half(_193 * _195);
    _202 = _110.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _203 = (_202 == 24);
    if (!_203) {
      _216 = ((half)(_172 * 2.0h)) + -1.0h;
      _217 = ((half)(_176 * 2.0h)) + -1.0h;
      _222 = float(_216 + _217) * 0.5f;
      _223 = float(_216 - _217) * 0.5f;
      _227 = (1.0f - abs(_222)) - abs(_223);
      _229 = rsqrt(dot(float3(_222, _223, _227), float3(_222, _223, _227)));  // [sem: invLength]
      _236 = float(_199);
      _237 = float(_200);
      _238 = float(_201);
      _240 = select((_201 >= 0.0h), 1.0f, -1.0f);
      _243 = -0.0f - (1.0f / (_240 + _238));
      _244 = _237 * _243;
      _245 = _244 * _236;
      _246 = _240 * _236;
      _253 = float(half(_229 * _222));
      _254 = float(half(_229 * _223));
      _255 = float(half(_229 * _227));
      _271 = (half)(half(((float)((uint)((uint)(_139.z & 255)))) * 0.003921569f));
      _272 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_139.z)) >> 8) & 255)))) * 0.003921569f));
      _273 = (half)(half(mad(_255, _236, mad(_254, _245, (_253 * (((_246 * _236) * _243) + 1.0f))))));
      _274 = (half)(half(mad(_255, _237, mad(_254, ((_244 * _237) + _240), ((_253 * _240) * _245)))));
      _275 = (half)(half(mad(_255, _238, mad(_254, (-0.0f - _237), (-0.0f - (_246 * _253))))));
    } else {
      _271 = _176;
      _272 = _172;
      _273 = _199;
      _274 = _200;
      _275 = _201;
    }
    _277 = rsqrt((half)(dot(half3(_273, _274, _275), half3(_273, _274, _275))));  // [sem: invLength]
    _278 = _277 * _273;
    _279 = _277 * _274;
    _280 = _277 * _275;
    _284 = saturate((half)(_154 * _154));  // [sem: expr_sat]
    _285 = saturate((half)(_158 * _158));  // [sem: expr_sat]
    _286 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    // [sem: expr_sat]
    _302 = saturate((half)(((half)(((half)(_285 * 0.3395996h)) + ((half)(_284 * 0.61328125h)))) + ((half)(_286 * 0.04736328h))));
    // [sem: expr_sat]
    _303 = saturate((half)(((half)(((half)(_285 * 0.9165039h)) + ((half)(_284 * 0.07019043h)))) + ((half)(_286 * 0.013450623h))));
    // [sem: expr_sat]
    _304 = saturate((half)(((half)(((half)(_285 * 0.109558105h)) + ((half)(_284 * 0.020614624h)))) + ((half)(_286 * 0.8696289h))));
    _305 = (_112 == 24);
    _306 = (_112 == 29);
    _307 = _305 || _306;
    if (_306) {
      _311 = _frameNumber.x;
      _314 = _bufferSizeAndInvSize.x;
      _326 = (uint)((uint)((_314 * ((float)((int)(_96)))) + ((float)((int)(_94))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_311)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_311)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_311)) >> 5) + (int)(-939442524))));
      _334 = (uint)((uint)((((int)((uint)((uint)((uint)(_326)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_326)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_326)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_311));
      _342 = (uint)((uint)((((int)((uint)((uint)((uint)(_334)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_334)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_334)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_326));
      _350 = (uint)((uint)((((int)((uint)((uint)((uint)(_342)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_342)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_342)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_334));
      _358 = (uint)((uint)((((int)((uint)((uint)((uint)(_350)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_350)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_350)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_342));
      _366 = (uint)((uint)((((int)((uint)((uint)((uint)(_358)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_358)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_358)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_350));
      _374 = (uint)((uint)((((int)((uint)((uint)((uint)(_366)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_366)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_366)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_358));
      _382 = (uint)((uint)((((int)((uint)((uint)((uint)(_374)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_374)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_374)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_366));
      _390 = (uint)((uint)((((int)((uint)((uint)((uint)(_382)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_382)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_382)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_374));
      _398 = (uint)((uint)((((int)((uint)((uint)((uint)(_390)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_390)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_390)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_382));
      _406 = (uint)((uint)((((int)((uint)((uint)((uint)(_398)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_398)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_398)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_390));
      _414 = (uint)((uint)((((int)((uint)((uint)((uint)(_406)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_406)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_406)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_398));
      _422 = (uint)((uint)((((int)((uint)((uint)((uint)(_414)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_414)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_414)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_406));
      _430 = (uint)((uint)((((int)((uint)((uint)((uint)(_422)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_422)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_422)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_414));
      _438 = (uint)((uint)((((int)((uint)((uint)((uint)(_430)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_430)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_430)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_422));
      _446 = (uint)((uint)((((int)((uint)((uint)((uint)(_438)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_438)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_438)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_430));
      if ((_438 & 16777215) == 0) {
        _459 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_446)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_446)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_446)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_438))));
      } else {
        _459 = _438;
      }
      _470 = _bufferSizeAndInvSize.y;
      _488 = (int)(min(max(((((saturate(1.0f - (_116 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_459)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_94)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_314 * 0.5f) + -2.0f)));
      _489 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_96)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_470 * 0.5f) + -2.0f)));
      _494 = _bufferSizeAndInvSize.z;
      _495 = _bufferSizeAndInvSize.w;
      _508 = _488;
      _509 = _489;
      _510 = ((_494 * 2.0f) * (((float)((int)(_488))) + 0.5f));
      _511 = ((_495 * 2.0f) * (((float)((int)(_489))) + 0.5f));
    } else {
      _508 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_94)))) + (uint)(-1))) >> 1);
      _509 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_96)))) + (uint)(-1))) >> 1);
      _510 = _104;
      _511 = _105;
    }
    _514 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_510, _511));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _519 = (uint)((uint)(_514.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _523 = (uint)((uint)(_514.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _527 = (uint)((uint)(_514.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _531 = (uint)((uint)(_514.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _536 = _nearFarProj.x;
    _541 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.w & 16777215)))) * 5.960465e-08f));
    _542 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.z & 16777215)))) * 5.960465e-08f));
    _543 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.x & 16777215)))) * 5.960465e-08f));
    _544 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.y & 16777215)))) * 5.960465e-08f));
    _557 = _temporalReprojectionParams.y;
    _558 = (max(0.0f, (_116 + -1.0f)) * 0.05f) * _557;
    _563 = max(0.0f, (abs(_116 - _541) - _558));
    _564 = max(0.0f, (abs(_116 - _542) - _558));
    _565 = max(0.0f, (abs(_116 - _543) - _558));
    _566 = max(0.0f, (abs(_116 - _544) - _558));
    _567 = _563 * _563;
    _568 = _564 * _564;
    _569 = _565 * _565;
    _570 = _566 * _566;
    _571 = _519 & 127;
    _572 = _523 & 127;
    _573 = _527 & 127;
    _574 = _531 & 127;
    _610 = ((uint)_112 > (uint)11);
    if (_610) {
      if (!((_112 == 40) || (((uint)_112 < (uint)21) || (_112 == 107)))) {
        _621 = false;
        _622 = _306;
      } else {
        _621 = true;
        _622 = true;
      }
    } else {
      if (!(_202 == 6)) {
        _621 = false;
        _622 = _306;
      } else {
        _621 = true;
        _622 = true;
      }
    }
    _624 = _116 * _116;
    _629 = (_624 * 0.2f) + 1.0f;
    _631 = select(_622, -7.213475f, -72.13475f) * (1.0f / ((select(_622, 0.05f, 0.01f) * _624) + 1.0f));
    _656 = (_202 == 66);
    _657 = (_112 == 53);
    _658 = _656 || _657;
    _687 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_510, _511));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _706 = min(1.0f, ((((float)((uint)((uint)(_687.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _707 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _708 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _710 = rsqrt(dot(float3(_706, _707, _708), float3(_706, _707, _708)));  // [sem: invLength]
    _714 = float(_278);
    _715 = float(_279);
    _716 = float(_280);
    _732 = min(1.0f, ((((float)((uint)((uint)(_687.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _733 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _734 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _736 = rsqrt(dot(float3(_732, _733, _734), float3(_732, _733, _734)));  // [sem: invLength]
    _755 = min(1.0f, ((((float)((uint)((uint)(_687.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _757 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _759 = rsqrt(dot(float3(_755, _756, _757), float3(_755, _756, _757)));  // [sem: invLength]
    _778 = min(1.0f, ((((float)((uint)((uint)(_687.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _780 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _782 = rsqrt(dot(float3(_778, _779, _780), float3(_778, _779, _780)));  // [sem: invLength]
    _787 = select(_306, 8192.0f, 256.0f);
    _800 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_710 * _706), (_710 * _707), (_710 * _708))))) * _787);
    _801 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_736 * _732), (_736 * _733), (_736 * _734))))) * _787);
    _802 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_759 * _755), (_759 * _756), (_759 * _757))))) * _787);
    _803 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_782 * _778), (_782 * _779), (_782 * _780))))) * _787);
    _808 = 1.0f / max(1e-06f, (((_801 + _800) + _802) + _803));
    _811 = ((select(((_541 > 1e+06f) || (_567 > _629)), 0.0f, exp2(_631 * _567)) * ((float)((bool)(!(_658 ^ (((_519 & 126) == 66) || (_571 == 53))))))) * _800) * _808;
    _814 = ((select(((_542 > 1e+06f) || (_568 > _629)), 0.0f, exp2(_631 * _568)) * ((float)((bool)(!(_658 ^ (((_523 & 126) == 66) || (_572 == 53))))))) * _801) * _808;
    _817 = ((select(((_543 > 1e+06f) || (_569 > _629)), 0.0f, exp2(_631 * _569)) * ((float)((bool)(!(_658 ^ (((_527 & 126) == 66) || (_573 == 53))))))) * _802) * _808;
    _820 = ((select(((_544 > 1e+06f) || (_570 > _629)), 0.0f, exp2(_631 * _570)) * ((float)((bool)(!(_658 ^ (((_531 & 126) == 66) || (_574 == 53))))))) * _803) * _808;
    if (_306) {
      _851 = abs(((((float)((int)(_94))) * 0.5f) + -0.25f) - ((float)((int)(_508))));
      _852 = abs(((((float)((int)(_96))) * 0.5f) + -0.25f) - ((float)((int)(_509))));
    } else {
      _840 = _frameNumber.x;
      _851 = (((float)((uint)((uint)((uint)((uint)(_94)) - (uint)((uint)((uint)(_508)) << 1)) - (uint)((uint)(_840 & 1))))) * 0.5f);
      _852 = (((float)((uint)((uint)((uint)((uint)(_96)) - (uint)((uint)((uint)(_509)) << 1)) - (uint)((uint)(((uint)((uint)(_840)) >> 1) & 1))))) * 0.5f);
    }
    _853 = saturate(_851);  // [sem: _851_sat]
    _854 = saturate(_852);  // [sem: _852_sat]
    _855 = 1.0f - _853;
    _856 = 1.0f - _854;
    _857 = _856 * _855;
    _858 = _856 * _853;
    _859 = _855 * _854;
    _860 = _854 * _853;
    _869 = (_112 != 29) && ((_820 == 0.0f) && ((_817 == 0.0f) && ((_811 == 0.0f) && (_814 == 0.0f))));
    _886 = saturate(_857 * select(_869, ((float)((bool)(_541 < 1e+06f))), _811));  // [sem: expr_sat]
    _887 = saturate(_858 * select(_869, ((float)((bool)(_542 < 1e+06f))), _814));  // [sem: expr_sat]
    _888 = saturate(_859 * select(_869, ((float)((bool)(_543 < 1e+06f))), _817));  // [sem: expr_sat]
    _889 = saturate(_860 * select(_869, ((float)((bool)(_544 < 1e+06f))), _820));  // [sem: expr_sat]
    _890 = dot(float4(_886, _887, _888, _889), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _891 = max(0.0f, _890);
    _896 = saturate(_886 / _891);  // [sem: expr_sat]
    _897 = saturate(_887 / _891);  // [sem: expr_sat]
    _898 = saturate(_888 / _891);  // [sem: expr_sat]
    _899 = saturate(_889 / _891);  // [sem: expr_sat]
    _903 = (float)((bool)(((((_574 == 40) || ((_574 == 6) || ((_574 == 107) || ((uint)((int)(_574) + (int)(-12)) < (uint)9)))) || (((_573 == 40) || ((_573 == 6) || ((_573 == 107) || ((uint)((int)(_573) + (int)(-12)) < (uint)9)))) || (((_571 == 40) || ((_571 == 6) || ((_571 == 107) || ((uint)((int)(_571) + (int)(-12)) < (uint)9)))) || ((_572 == 40) || ((_572 == 6) || ((_572 == 107) || ((uint)((int)(_572) + (int)(-12)) < (uint)9))))))) || _621) && (_890 < 0.0001f)));
    _912 = ((_857 - _896) * _903) + _896;
    _913 = ((_858 - _897) * _903) + _897;
    _914 = ((_859 - _898) * _903) + _898;
    _915 = ((_860 - _899) * _903) + _899;
    _917 = __3__36__0__0__g_diffuseResult.Load(int3(_508, _509, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _927 = (uint)((uint)(_508)) + (uint)(1);
    _928 = __3__36__0__0__g_diffuseResult.Load(int3(_927, _509, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _941 = (uint)((uint)(_509)) + (uint)(1);
    _942 = __3__36__0__0__g_diffuseResult.Load(int3(_508, _941, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _955 = __3__36__0__0__g_diffuseResult.Load(int3(_927, _941, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _969 = __3__36__0__0__g_specularResult.Load(int3(_508, _509, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _976 = __3__36__0__0__g_specularResult.Load(int3(_927, _509, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _986 = __3__36__0__0__g_specularResult.Load(int3(_508, _941, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _996 = __3__36__0__0__g_specularResult.Load(int3(_927, _941, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1012 = -0.0f - min(0.0f, (-0.0f - ((((float(_917.x) * _912) + (float(_928.x) * _913)) + (float(_942.x) * _914)) + (float(_955.x) * _915))));
    _1013 = -0.0f - min(0.0f, (-0.0f - ((((float(_917.y) * _912) + (float(_928.y) * _913)) + (float(_942.y) * _914)) + (float(_955.y) * _915))));
    _1014 = -0.0f - min(0.0f, (-0.0f - ((((float(_917.z) * _912) + (float(_928.z) * _913)) + (float(_942.z) * _914)) + (float(_955.z) * _915))));
    _1016 = __3__36__0__0__g_sceneAO.Load(int3(_508, _509, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1023 = __3__36__0__0__g_sceneAO.Load(int3(_927, _509, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1031 = __3__36__0__0__g_sceneAO.Load(int3(_508, _941, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1039 = __3__36__0__0__g_sceneAO.Load(int3(_927, _941, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_850_1053 = false;
    if (_610) {
      if ((uint)_112 < (uint)20) {
        _1062 = 0.0h;
      } else {
        _1054 = ((uint)_112 < (uint)19);
        if ((_112 == 65) || (((_112 == 107) || (_112 == 96)) || _1054)) {
          _1062 = 0.0h;
        } else {
          _1062 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_112 > (uint)10) {
        _1062 = 0.0h;
      } else {
        _1054 = false;
        if ((_112 == 65) || (((_112 == 107) || (_112 == 96)) || _1054)) {
          _1062 = 0.0h;
        } else {
          _1062 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_850_1053) {
      if ((_112 == 65) || (((_112 == 107) || (_112 == 96)) || _1054)) {
        _1062 = 0.0h;
      } else {
        _1062 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
      }
    }
    _1064 = (_104 * 2.0f) + -1.0f;
    _1066 = 1.0f - (_105 * 2.0f);
    _1068 = _invViewProjRelative[0].x;
    _1069 = _invViewProjRelative[1].x;
    _1070 = _invViewProjRelative[2].x;
    _1071 = _invViewProjRelative[3].x;
    _1073 = _invViewProjRelative[0].y;
    _1074 = _invViewProjRelative[1].y;
    _1075 = _invViewProjRelative[2].y;
    _1076 = _invViewProjRelative[3].y;
    _1078 = _invViewProjRelative[0].z;
    _1079 = _invViewProjRelative[1].z;
    _1080 = _invViewProjRelative[2].z;
    _1081 = _invViewProjRelative[3].z;
    _1083 = _invViewProjRelative[0].w;
    _1084 = _invViewProjRelative[1].w;
    _1085 = _invViewProjRelative[2].w;
    _1086 = _invViewProjRelative[3].w;
    _1102 = mad(_1081, _115, mad(_1076, _1066, (_1071 * _1064))) + _1086;
    _1103 = (mad(_1078, _115, mad(_1073, _1066, (_1068 * _1064))) + _1083) / _1102;
    _1104 = (mad(_1079, _115, mad(_1074, _1066, (_1069 * _1064))) + _1084) / _1102;
    _1105 = (mad(_1080, _115, mad(_1075, _1066, (_1070 * _1064))) + _1085) / _1102;
    _1107 = rsqrt(dot(float3(_1103, _1104, _1105), float3(_1103, _1104, _1105)));  // [sem: invLength]
    _1109 = ((uint)(_110.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_1109) {
      if (_306) {
        _1115 = float(saturate(_272));
      } else {
        _1115 = 0.0f;
      }
      _1117 = (uint)((half)(_271 * 255.0h));
      if (_180) {
        _1126 = select(((_1117 & 128) != 0), 1.0f, 0.0f);
        _1127 = (((float)((uint)((uint)(_1117 & 127)))) * 0.007874016f);
      } else {
        _1126 = 0.0f;
        _1127 = 0.0f;
      }
      _1128 = half(_1127);
      _1130 = (_1128 > 0.99902344h);
      _1135 = _1126;
      _1136 = _1128;
      _1137 = (half)(select(_307, 0.010002136f, _272));
      _1138 = _1115;
      _1139 = (half)(select(_1130, 1.0f, _302));
      _1140 = (half)(select(_1130, 1.0f, _303));
      _1141 = (half)(select(_1130, 1.0f, _304));
    } else {
      _1135 = 0.0f;
      _1136 = _1062;
      _1137 = _272;
      _1138 = 0.0f;
      _1139 = _302;
      _1140 = _303;
      _1141 = _304;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) at the material base-color stage, where the shader has just resolved the
    //              albedo it will light. Vanilla foliage albedo reads flat and yellow-green, so the
    //              helper re-balances hue and saturation; the shadow-map visibility term from
    //              g_sceneShadowColor keeps shadowed foliage off the fully sunlit shaping curve. This
    //              lower-lighting variant of the shader also rebuilds a temporally blended
    //              diffuse-cache color further down; that cache is deliberately left native, because
    //              correcting it as well makes the correction accumulate across frames and produces
    //              blocky patches. Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_112 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1139), float(_1140), float(_1141));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1139 = half(_rndx_fscColor.x);
      _1140 = half(_rndx_fscColor.y);
      _1141 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1142 = _1107 * _1103;
    _1143 = -0.0f - _1142;
    _1144 = _1107 * _1104;
    _1145 = -0.0f - _1144;
    _1146 = _1107 * _1105;
    _1147 = -0.0f - _1146;
    _1149 = saturate(dot(float3(_1143, _1145, _1147), float3(_714, _715, _716)));  // [sem: expr_sat]
    _1150 = _110.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1151 = (_1150 == 0);
    if (_1151) {
      bool __defer_1152_1168 = false;
      if ((uint)_112 > (uint)51) {
        if (!(((_110.x & 125) == 105) || ((uint)_112 < (uint)68))) {
          __defer_1152_1168 = true;
        } else {
          _1171 = true;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_1152_1168 = true;
            } else {
              _1171 = true;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_1152_1168 = true;
            } else {
              _1171 = true;
            }
          }
        } else {
          __defer_1152_1168 = true;
        }
      }
      if (__defer_1152_1168) {
        _1171 = (_112 == 98);
      }
    } else {
      _1171 = true;
    }
    [branch]
    if (_1109) {
      _1180 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_94, _96, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1180 = _107.x;
    }
    _1182 = _projToPrevProj[0].x;
    _1183 = _projToPrevProj[1].x;
    _1184 = _projToPrevProj[3].x;
    _1186 = _projToPrevProj[0].y;
    _1187 = _projToPrevProj[1].y;
    _1188 = _projToPrevProj[3].y;
    _1190 = _projToPrevProj[0].z;
    _1191 = _projToPrevProj[1].z;
    _1192 = _projToPrevProj[3].z;
    _1194 = _projToPrevProj[0].w;
    _1195 = _projToPrevProj[1].w;
    _1196 = _projToPrevProj[3].w;
    _1208 = mad(_1192, _1180, mad(_1188, _1066, (_1184 * _1064))) + _1196;
    if (_1171) {
      _1215 = __3__36__0__0__g_velocity.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1221 = (_1215.x * 2.0f);
      _1222 = (_1215.y * 2.0f);
    } else {
      _1221 = (((mad(_1190, _1180, mad(_1186, _1066, (_1182 * _1064))) + _1194) / _1208) - _1064);
      _1222 = (((mad(_1191, _1180, mad(_1187, _1066, (_1183 * _1064))) + _1195) / _1208) - _1066);
    }
    _1224 = _536 / max(1e-07f, _1180);
    _1225 = _1221 * 0.5f;
    _1226 = _1222 * 0.5f;
    _1227 = _1225 + _104;
    _1228 = _105 - _1226;
    _1236 = select((((_1227 < 0.0f) || (_1227 > 1.0f)) || ((_1228 < 0.0f) || (_1228 > 1.0f))), 1.0f, 0.0f);
    _1238 = _bufferSizeAndInvSize.x;
    _1239 = _bufferSizeAndInvSize.y;
    _1242 = (_1238 * _1227) + -0.5f;
    _1243 = (_1239 * _1228) + -0.5f;
    _1246 = (int)(floor(_1242));
    _1247 = (int)(floor(_1243));
    _1248 = (float)((int)(_1246));
    _1249 = (float)((int)(_1247));
    _1252 = _bufferSizeAndInvSize.z;
    _1253 = _bufferSizeAndInvSize.w;
    _1254 = (_1248 + 0.5f) * _1252;
    _1255 = (_1249 + 0.5f) * _1253;
    _1257 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1254, _1255));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1280 = mad(((uint)((uint)(_1257.w)) >> 24), 16777216, mad(((uint)((uint)(_1257.z)) >> 24), 65536, mad(((uint)((uint)(_1257.y)) >> 24), 256, ((uint)((uint)(_1257.x)) >> 24))));
    if (_1151) {
      bool __defer_1281_1299 = false;
      if ((uint)_112 > (uint)51) {
        if (!((_112 == 98) || (((_110.x & 125) == 105) || ((uint)_112 < (uint)68)))) {
          __defer_1281_1299 = true;
        } else {
          _1310 = 0.0f;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_1281_1299 = true;
            } else {
              _1310 = 0.0f;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_1281_1299 = true;
            } else {
              _1310 = 0.0f;
            }
          }
        } else {
          __defer_1281_1299 = true;
        }
      }
      if (__defer_1281_1299) {
        _1301 = _diffViewPosAccurate.x;
        _1302 = _diffViewPosAccurate.y;
        _1303 = _diffViewPosAccurate.z;
        _1305 = _viewDir.x;
        _1306 = _viewDir.y;
        _1307 = _viewDir.z;
        _1310 = dot(float3(_1305, _1306, _1307), float3(_1301, _1302, _1303));
      }
    } else {
      _1310 = 0.0f;
    }
    _1316 = _screenPercentage.x;
    _1317 = _screenPercentage.y;
    _1318 = _1316 * 2.0f;
    _1319 = _1318 * abs(_104 + -0.5f);
    _1320 = _1317 * 2.0f;
    _1321 = _1320 * abs(_105 + -0.5f);
    _1325 = sqrt(dot(float2(_1319, _1321), float2(_1319, _1321)) + 1.0f) * _1224;
    _1342 = _1318 * abs(_1227 + -0.5f);
    _1343 = _1320 * abs(_1228 + -0.5f);
    _1346 = sqrt(dot(float2(_1342, _1343), float2(_1342, _1343)) + 1.0f);
    _1361 = ((uint)((int)(_112) + (int)(-97)) < (uint)2) || _621;
    _1363 = _1224 * _1224;
    _1365 = (_1363 * select(_1361, 0.5f, 0.2f)) + 1.0f;
    _1368 = (int)(_112) + (int)(-52);
    _1369 = ((uint)_1368 < (uint)16);
    if (_1369) {
      _1372 = _diffViewPosAccurate.x;
      _1373 = _diffViewPosAccurate.y;
      _1374 = _diffViewPosAccurate.z;
      _1388 = (1000.0f - (saturate((float)((bool)((sqrt(((_1372 * _1372) + (_1373 * _1373)) + (_1374 * _1374)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1388 = 50.0f;
    }
    _1394 = select(_1369, 0.0f, ((_557 * 0.1f) * max(0.0f, (_1224 + -1.0f))));
    _1399 = max(0.0f, (abs(_1325 - (_1346 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1257.x & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
    _1400 = max(0.0f, (abs(_1325 - (_1346 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1257.y & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
    _1401 = max(0.0f, (abs(_1325 - (_1346 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1257.z & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
    _1402 = max(0.0f, (abs(_1325 - (_1346 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1257.w & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
    _1403 = _1399 * _1399;
    _1404 = _1400 * _1400;
    _1405 = _1401 * _1401;
    _1406 = _1402 * _1402;
    _1408 = (-1.442695f / ((_1363 * 0.1f) + 1.0f)) * select(_1361, 0.2f, _1388);
    _1421 = select((_1403 > _1365), 0.0f, exp2(_1408 * _1403));
    _1422 = select((_1404 > _1365), 0.0f, exp2(_1404 * _1408));
    _1423 = select((_1405 > _1365), 0.0f, exp2(_1405 * _1408));
    _1424 = select((_1406 > _1365), 0.0f, exp2(_1406 * _1408));
    if (!_1109) {
      _1426 = _1280 & 127;
      _1427 = _1280 & 32512;
      _1428 = _1280 & 8323072;
      _1429 = _1280 & 2130706432;
      _1451 = ((uint)((int)(_1426) + (int)(-52)) < (uint)16);
      _1453 = ((uint)((uint)(_1280)) >> 8) & 127;
      _1455 = ((uint)((int)(_1453) + (int)(-52)) < (uint)16);
      _1457 = ((uint)((uint)(_1280)) >> 16) & 127;
      _1459 = ((uint)((int)(_1457) + (int)(-52)) < (uint)16);
      _1461 = ((uint)((uint)(_1280)) >> 24) & 127;
      _1463 = ((uint)((int)(_1461) + (int)(-52)) < (uint)16);
      _1476 = (_1150 != 0) || _1369;
      _1485 = (_112 == 6);
      _1507 = ((uint)((int)(_112) + (int)(-105)) < (uint)3);
      _1565 = (_1421 * ((float)((bool)((_658 || ((_1426 != 53) && ((_1280 & 126) != 66))) && (!((_1476 ^ (((_1280 & 128) != 0) || _1451)) || ((_1485 ^ (_1426 == 6)) || ((_1369 ^ _1451) || (_1507 ^ ((_1426 == 107) || ((uint)((int)(_1426) + (int)(-105)) < (uint)2)))))))))));
      _1566 = (_1422 * ((float)((bool)((_658 || ((_1427 != 13568) && ((_1280 & 32256) != 16896))) && (!((_1476 ^ (((_1280 & 32768) != 0) || _1455)) || ((_1485 ^ (_1427 == 1536)) || ((_1369 ^ _1455) || (_1507 ^ (((_1280 & 32000) == 26880) || (_1427 == 27136)))))))))));
      _1567 = (_1423 * ((float)((bool)((_658 || ((_1428 != 3473408) && ((_1280 & 8257536) != 4325376))) && (!((_1476 ^ (((_1280 & 8388608) != 0) || _1459)) || ((_1485 ^ (_1428 == 393216)) || ((_1369 ^ _1459) || (_1507 ^ (((_1280 & 8192000) == 6881280) || (_1428 == 6946816)))))))))));
      _1568 = (_1424 * ((float)((bool)((_658 || ((_1429 != 889192448) && ((_1280 & 2113929216) != 1107296256))) && (!((_1476 ^ (((int)_1280 < (int)0) || _1463)) || ((_1485 ^ (_1429 == 100663296)) || ((_1369 ^ _1463) || (_1507 ^ (((_1280 & 2097152000) == 1761607680) || (_1429 == 1778384896)))))))))));
      _1569 = ((int)(uint)((int)(((_1429 == 671088640) || ((uint)((int)(_1461) + (int)(-12)) < (uint)9)) || (((_1428 == 2621440) || ((uint)((int)(_1457) + (int)(-12)) < (uint)9)) || (((_1426 == 40) || ((uint)((int)(_1426) + (int)(-12)) < (uint)9)) || ((_1427 == 10240) || ((uint)((int)(_1453) + (int)(-12)) < (uint)9)))))));
    } else {
      _1565 = _1421;
      _1566 = _1422;
      _1567 = _1423;
      _1568 = _1424;
      _1569 = 0;
    }
    _1571 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1254, _1255));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1590 = min(1.0f, ((((float)((uint)((uint)(_1571.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1591 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1592 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1594 = rsqrt(dot(float3(_1590, _1591, _1592), float3(_1590, _1591, _1592)));  // [sem: invLength]
    _1599 = saturate(dot(float3(_714, _715, _716), float3((_1594 * _1590), (_1594 * _1591), (_1594 * _1592))));  // [sem: expr_sat]
    _1614 = min(1.0f, ((((float)((uint)((uint)(_1571.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1615 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1616 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1618 = rsqrt(dot(float3(_1614, _1615, _1616), float3(_1614, _1615, _1616)));  // [sem: invLength]
    _1623 = saturate(dot(float3(_714, _715, _716), float3((_1618 * _1614), (_1618 * _1615), (_1618 * _1616))));  // [sem: expr_sat]
    _1638 = min(1.0f, ((((float)((uint)((uint)(_1571.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1639 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1640 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1642 = rsqrt(dot(float3(_1638, _1639, _1640), float3(_1638, _1639, _1640)));  // [sem: invLength]
    _1647 = saturate(dot(float3(_714, _715, _716), float3((_1642 * _1638), (_1642 * _1639), (_1642 * _1640))));  // [sem: expr_sat]
    _1662 = min(1.0f, ((((float)((uint)((uint)(_1571.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1663 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1664 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1666 = rsqrt(dot(float3(_1662, _1663, _1664), float3(_1662, _1663, _1664)));  // [sem: invLength]
    _1671 = saturate(dot(float3(_714, _715, _716), float3((_1666 * _1662), (_1666 * _1663), (_1666 * _1664))));  // [sem: expr_sat]
    _1674 = select((_657 || (_656 || _1361)), 0.01f, 1.0f);
    _1691 = _1242 - _1248;
    _1692 = _1243 - _1249;
    _1693 = 1.0f - _1691;
    _1694 = 1.0f - _1692;
    _1699 = (_1693 * _1692) * _1565;
    _1701 = (_1692 * _1691) * _1566;
    _1703 = (_1694 * _1691) * _1567;
    _1705 = (_1694 * _1693) * _1568;
    _1707 = saturate(select(_1109, 1.0f, (pow(_1647, _1674))) * _1699);  // [sem: expr_sat]
    _1708 = saturate(select(_1109, 1.0f, (pow(_1671, _1674))) * _1701);  // [sem: expr_sat]
    _1709 = saturate(select(_1109, 1.0f, (pow(_1623, _1674))) * _1703);  // [sem: expr_sat]
    _1710 = saturate(select(_1109, 1.0f, (pow(_1599, _1674))) * _1705);  // [sem: expr_sat]
    _1713 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1714 = WaveReadLaneFirst(_1713);
    [branch]
    if (!(_1714 == 0)) {
      _1722 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_94) >> 5), ((int)(_96) >> 5), 0)))).x) & 4;
      _1724 = (uint)((uint)(_1722)) >> 2;
      if (!(_1722 == 0)) {
        _1732 = max((saturate(dot(float3(_1012, _1013, _1014), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1236);
        _1733 = _1724;
      } else {
        _1732 = _1236;
        _1733 = _1724;
      }
    } else {
      _1732 = _1236;
      _1733 = 0;
    }
    _1735 = _temporalReprojectionParams.w;
    _1737 = _environmentLightingHistory[1].w;
    _1740 = _renderParams.y;
    _1743 = saturate(max(_1732, ((_1737 + _1735) + _1740)));  // [sem: expr_sat]
    _1744 = (uint)((uint)(_1247)) + (uint)(1);
    _1746 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1246, _1744, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1751 = (uint)((uint)(_1246)) + (uint)(1);
    _1752 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1751, _1744, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1757 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1751, _1247, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1762 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1246, _1247, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1767 = dot(float4(_1707, _1708, _1709, _1710), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1776 = saturate(dot(float4(_1707, _1708, _1709, _1710), float4(float(_1746.w), float(_1752.w), float(_1757.w), float(_1762.w))) * (1.0f / max(1.0f, _1767)));
    _1781 = sqrt((_1222 * _1222) + (_1221 * _1221)) * 50.0f;
    if (_1369) {
      _1790 = saturate(1.0f - _1781);  // [sem: expr_sat]
    } else {
      _1790 = (1.0f - (saturate(_1781) * 0.5f));  // [sem: expr_sat]
    }
    _1792 = _bufferSizeAndInvSize.w;
    _1794 = max(1.0f, (_1792 * 2160.0f));
    _1797 = min(31.0f, ((_1790 * 15.0f) * _1794));
    if (_306) {
      _1801 = min(2.0f, _1797);
    } else {
      _1801 = _1797;
    }
    _1802 = select(_305, 1.0f, _1776);
    _1805 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1810 = saturate(_1805.w);  // [sem: expr_sat]
    _1813 = 1.0f / max(1e-06f, _1767);
    _1815 = _1813 * _1707;
    _1816 = _1813 * _1708;
    _1817 = _1813 * _1709;
    _1818 = _1813 * _1710;
    if (!((_1813 * _1767) == 0.0f)) {
      _1828 = _renderParams.z;
      _1833 = saturate(saturate(max(_1743, (1.0f / ((saturate((_1802 * _1802) * 4.0f) * _1801) + 1.0f))) + _1828));  // [sem: expr_sat]
    } else {
      _1833 = 1.0f;  // [sem: expr_sat]
    }
    _1874 = _exposure4.x;
    _1875 = 1.0f / _1874;
    _1876 = _exposure4.y;
    _1892 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1818 * float(_1762.x)) + ((_1817 * float(_1757.x)) + ((_1815 * float(_1746.x)) + (_1816 * float(_1752.x))))))) * _1876)))));
    _1893 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1818 * float(_1762.y)) + ((_1817 * float(_1757.y)) + ((_1815 * float(_1746.y)) + (_1816 * float(_1752.y))))))) * _1876)))));
    _1894 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1818 * float(_1762.z)) + ((_1817 * float(_1757.z)) + ((_1815 * float(_1746.z)) + (_1816 * float(_1752.z))))))) * _1876)))));
    if (_1740 == 0.0f) {
      _1897 = dot(float3(_1892, _1893, _1894), float3(0.212671f, 0.71516f, 0.072169f));
      _1913 = ((min(_1897, _1805.y) / max(1e-06f, _1897)) * _1810) + saturate(1.0f - _1810);
      _1918 = saturate(((_1810 * 0.5f) * saturate(((_1805.x - _1897) * 2.0f) / max(1e-06f, _1805.x))) + _1833);  // [sem: expr_sat]
      _1919 = (_1913 * _1892);
      _1920 = (_1913 * _1893);
      _1921 = (_1913 * _1894);
    } else {
      _1918 = _1833;  // [sem: expr_sat]
      _1919 = _1892;
      _1920 = _1893;
      _1921 = _1894;
    }
    if (!_305) {
      _1926 = saturate(_1776 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1926 = 0.0f;  // [sem: expr_sat]
    }
    _1933 = ((_1012 - _1919) * _1918) + _1919;
    _1934 = ((_1013 - _1920) * _1918) + _1920;
    _1935 = ((_1014 - _1921) * _1918) + _1921;
    __3__38__0__1__g_diffuseResultUAV[int2(_94, _96)] = float4((half)(half(_1933)), (half)(half(_1934)), (half)(half(_1935)), (half)(half(_1926)));
    _1942 = float(_1139);
    _1943 = float(_1140);
    _1944 = float(_1141);
    if (_112 == 52) {
      _1951 = saturate(((_1943 + _1942) + _1944) * 1.2f);  // [sem: expr_sat]
    } else {
      _1951 = 1.0f;  // [sem: expr_sat]
    }
    _1952 = float(_1136);
    _1958 = (0.7f / min(max(max(max(_1942, _1943), _1944), 0.01f), 0.7f)) * _1951;
    _1968 = (((_1958 * _1942) + -0.04f) * _1952) + 0.04f;
    _1969 = (((_1958 * _1943) + -0.04f) * _1952) + 0.04f;
    _1970 = (((_1958 * _1944) + -0.04f) * _1952) + 0.04f;
    _1971 = select(_1109, 1.0f, ((((float(_1023.y) * _913) + (float(_1016.y) * _912)) + (float(_1031.y) * _914)) + (float(_1039.y) * _915)));
    if (!_1109) {
      // [sem: expr_sat]
      _1979 = saturate((((1.0f - (float(_1016.x) * _912)) - (float(_1023.x) * _913)) - (float(_1031.x) * _914)) - (float(_1039.x) * _915));
    } else {
      _1979 = 1.0f;  // [sem: expr_sat]
    }
    if (!((_202 == 96) || (_112 == 98))) {
      if ((uint)((int)(_112) + (int)(-105)) < (uint)2) {
        _1991 = _180;
        _1998 = (half)(select(((_112 == 65) || ((_112 == 107) || _1991)), 0.0f, _1136));
      } else {
        if (!((uint)((int)(_112) + (int)(-11)) < (uint)9)) {
          _1991 = false;
          _1998 = (half)(select(((_112 == 65) || ((_112 == 107) || _1991)), 0.0f, _1136));
        } else {
          _1998 = 0.0h;
        }
      }
    } else {
      _1998 = 0.0h;
    }
    _1999 = float(_1137);
    _2000 = max(0.1f, _1999);
    _2004 = (_1105 * _1105) + (_1103 * _1103);
    [branch]
    if (_1137 < 0.099975586h) {
      _2016 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x);
    } else {
      _2016 = min(1000.0f, (sqrt(_2004 + (_1104 * _1104)) * 2.0f));
    }
    _2019 = _nearFarProj.x;
    _2020 = _2019 / (_2016 + _116);
    _2022 = _projToPrevProj[0].x;
    _2023 = _projToPrevProj[1].x;
    _2024 = _projToPrevProj[3].x;
    _2026 = _projToPrevProj[0].y;
    _2027 = _projToPrevProj[1].y;
    _2028 = _projToPrevProj[3].y;
    _2030 = _projToPrevProj[0].z;
    _2031 = _projToPrevProj[1].z;
    _2032 = _projToPrevProj[3].z;
    _2034 = _projToPrevProj[0].w;
    _2035 = _projToPrevProj[1].w;
    _2036 = _projToPrevProj[3].w;
    _2038 = mad(_2026, _1066, (_2022 * _1064));
    _2042 = mad(_2027, _1066, (_2023 * _1064));
    _2046 = mad(_2028, _1066, (_2024 * _1064));
    _2048 = mad(_2032, _2020, _2046) + _2036;
    _2056 = mad(_2032, _107.x, _2046) + _2036;
    _2057 = (mad(_2030, _107.x, _2038) + _2034) / _2056;
    _2058 = (mad(_2031, _107.x, _2042) + _2035) / _2056;
    _2059 = _2057 - _1064;
    _2060 = _2058 - _1066;
    _2061 = ((mad(_2030, _2020, _2038) + _2034) / _2048) - _2057;
    _2062 = ((mad(_2031, _2020, _2042) + _2035) / _2048) - _2058;
    _2069 = _renderParams.y;
    _2073 = select((_306 || (_203 || (_2069 > 0.0f))), 1.0f, _1971);
    _2074 = _2073 * ((((_976.x * _913) + (_969.x * _912)) + (_986.x * _914)) + (_996.x * _915));
    _2075 = _2073 * ((((_976.y * _913) + (_969.y * _912)) + (_986.y * _914)) + (_996.y * _915));
    _2076 = _2073 * ((((_976.z * _913) + (_969.z * _912)) + (_986.z * _914)) + (_996.z * _915));
    _2077 = float(_1998);
    _2079 = _cavityParams.y;
    _2082 = min(max((_2079 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2108 = saturate(saturate(1.0f - (((_2077 * _116) / max(0.001f, _1149)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2082 * 0.075f)) + max(0.02f, _1999)) + (saturate(_116 * 0.025f) * 0.1f)) * min(max((_116 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2077) * 0.75f)));
    if (_112 == 64) {
      _2117 = ((saturate(_116 * 0.25f) * (_2108 + -0.39990234f)) + 0.39990234f);
    } else {
      _2117 = _2108;
    }
    _2119 = (_2082 * 16.0f) + 16.0f;
    _2125 = select((_2082 > 1.0f), 0.0f, saturate((1.0f / _2119) * (_116 - _2119)));
    _2126 = (_112 == 105);
    if (_2126) {
      _2134 = 1.0f;
      _2138 = select((_112 == 65), 0.0f, _2134);
    } else {
      if (!_1109) {
        _2134 = select((_112 == 107), 1.0f, ((_2125 + _2117) - (_2125 * _2117)));
        _2138 = select((_112 == 65), 0.0f, _2134);
      } else {
        _2138 = 0.0f;
      }
    }
    _2140 = _lightingParams.y;
    _2144 = saturate(_116 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2148 = saturate(1.0f - (select((_2140 == 0.0f), 0.0f, _2138) * _2144)) * saturate(sqrt((_2062 * _2062) + (_2061 * _2061)));
    bool __defer_2137_2156 = false;
    if ((uint)_112 > (uint)51) {
      if (!(((uint)_112 > (uint)67) || (!_658))) {
        __defer_2137_2156 = true;
      } else {
        _2159 = _2000;
      }
    } else {
      if (_656) {
        __defer_2137_2156 = true;
      } else {
        _2159 = _2000;
      }
    }
    if (__defer_2137_2156) {
      _2159 = max(0.9f, _2000);
    }
    _2160 = _2159 * _2159;
    _2161 = _2160 * _2160;
    _2174 = (((_2161 * _1647) - _1647) * _1647) + 1.0f;
    _2175 = (((_2161 * _1671) - _1671) * _1671) + 1.0f;
    _2176 = (((_2161 * _1623) - _1623) * _1623) + 1.0f;
    _2177 = (((_2161 * _1599) - _1599) * _1599) + 1.0f;
    _2194 = select(_306, 1.0f, saturate((_2161 / (_2174 * _2174)) * _1647));
    _2195 = select(_306, 1.0f, saturate((_2161 / (_2175 * _2175)) * _1671));
    _2196 = select(_306, 1.0f, saturate((_2161 / (_2176 * _2176)) * _1623));
    _2197 = select(_306, 1.0f, saturate((_2161 / (_2177 * _2177)) * _1599));
    _2217 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1751, _1744, 0))).x) * saturate(_1701)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1246, _1744, 0))).x) * saturate(_1699))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1751, _1247, 0))).x) * saturate(_1703))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1246, _1247, 0))).x) * saturate(_1705));
    _2233 = exp2(log2(saturate(max(((1.0f - _2000) * 0.75f), (1.0f - _1149)))) * 0.1f);
    _2235 = (_2000 * _2000) + 1.001f;
    _2251 = select(_306, 1.0f, saturate((_1794 * _1794) * exp2(((((_2148 * 40.0f) * ((_2233 + _2235) / (_2235 - _2233))) + 1.0f) * 0.5f) * log2(saturate(_2000 * 1.5f)))));
    if (((uint)((int)(_112) + (int)(-12)) < (uint)9) || ((_112 == 40) || (_1569 != 0))) {
      _2265 = ((saturate(_116 * 0.005f) * (_2251 + -1.0f)) + 1.0f);
      _2266 = false;
      _2267 = max(0.25f, _2217);
    } else {
      _2265 = _2251;
      _2266 = true;
      _2267 = _2217;
    }
    _2268 = _1221 - _2059;
    _2269 = _1222 - _2060;
    if (_1369 || (_1171 && _2266)) {
      _2282 = (31.0f - (saturate(sqrt((_2269 * _2269) + (_2268 * _2268)) * 200.0f) * 24.0f));
    } else {
      _2282 = 63.0f;
    }
    _2287 = (_2000 * 3.0f) * saturate(1.0f - (_2148 * 20.0f));
    if (_1369) {
      _2291 = max(3.0f, _2287);
    } else {
      _2291 = _2287;
    }
    _2301 = _renderParams.z;
    if (_2301 > 0.0f) {
      _2308 = saturate((_2148 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2308 = 0.0f;  // [sem: expr_sat]
    }
    _2309 = max(max(saturate(_1743), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2291, ((_2267 * _2265) * _2282)) + 1.0f)))))), _2308);
    [branch]
    if (_1109) {
      _2316 = _bufferSizeAndInvSize.x;
      _2317 = _bufferSizeAndInvSize.y;
      _2320 = (_2316 * ((_2059 * 0.5f) + _104)) + -0.5f;
      _2321 = (_2317 * (_105 - (_2060 * 0.5f))) + -0.5f;
      _2324 = (int)(floor(_2320));
      _2325 = (int)(floor(_2321));
      _2326 = (float)((int)(_2324));
      _2327 = (float)((int)(_2325));
      _2328 = _2320 - _2326;
      _2329 = _2321 - _2327;
      _2330 = 1.0f - _2328;
      _2331 = 1.0f - _2329;
      _2332 = _2331 * _2330;
      _2333 = _2331 * _2328;
      _2334 = _2330 * _2329;
      _2335 = _2329 * _2328;
      [branch]
      if (_306) {
        _2338 = _bufferSizeAndInvSize.w;
        _2341 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2357 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2326 + 0.5f) * _2341), ((_2327 + 0.5f) * _2338)));
        _2364 = mad(_2357.w, 16777216, mad(_2357.z, 65536, mad(_2357.y, 256, _2357.x)));
        // [sem: expr_sat]
        _2393 = saturate(((float)((bool)(((uint)(_2364 & 24) > (uint)23) && ((_2364 & 127) != 24)))) * saturate((_2194 * _1565) * _2334));
        // [sem: expr_sat]
        _2394 = saturate(((float)((bool)(((uint)(_2364 & 6144) > (uint)5888) && ((_2364 & 32512) != 6144)))) * saturate((_2195 * _1566) * _2335));
        // [sem: expr_sat]
        _2395 = saturate(((float)((bool)(((uint)(_2364 & 1572864) > (uint)1507328) && ((_2364 & 8323072) != 1572864)))) * saturate((_2196 * _1567) * _2333));
        // [sem: expr_sat]
        _2396 = saturate(((float)((bool)(((uint)(_2364 & 402653184) > (uint)385875968) && ((_2364 & 2130706432) != 402653184)))) * saturate((_2197 * _1568) * _2332));
        _2420 = max(saturate(min(max(((_1138 / ((_624 * 0.005f) + 1.0f)) + (_2148 * 500.0f)), 0.03125f), 0.5f) + _2309), saturate(1.0f - dot(float4(_2393, _2394, _2395, _2396), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2421 = _2324;
        _2422 = _2325;
        _2423 = _2393;  // [sem: expr_sat]
        _2424 = _2394;  // [sem: expr_sat]
        _2425 = _2395;  // [sem: expr_sat]
        _2426 = _2396;  // [sem: expr_sat]
      } else {
        _2420 = (saturate((sqrt((_2060 * _2060) + (_2059 * _2059)) * 50.0f) + 0.125f) * 0.875f);
        _2421 = _2324;
        _2422 = _2325;
        _2423 = _2334;  // [sem: expr_sat]
        _2424 = _2335;  // [sem: expr_sat]
        _2425 = _2333;  // [sem: expr_sat]
        _2426 = _2332;  // [sem: expr_sat]
      }
    } else {
      _2420 = _2309;
      _2421 = _1246;
      _2422 = _1247;
      _2423 = saturate(_2194 * _1699);  // [sem: expr_sat]
      _2424 = saturate(_2195 * _1701);  // [sem: expr_sat]
      _2425 = saturate(_2196 * _1703);  // [sem: expr_sat]
      _2426 = saturate(_2197 * _1705);  // [sem: expr_sat]
    }
    _2427 = (uint)((uint)(_2422)) + (uint)(1);
    _2429 = __3__36__0__0__g_specularResultPrev.Load(int3(_2421, _2427, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2442 = (uint)((uint)(_2421)) + (uint)(1);
    _2443 = __3__36__0__0__g_specularResultPrev.Load(int3(_2442, _2427, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2460 = __3__36__0__0__g_specularResultPrev.Load(int3(_2442, _2422, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2477 = __3__36__0__0__g_specularResultPrev.Load(int3(_2421, _2422, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2506 = 1.0f / max(((_2144 * 0.000999f) + 1e-06f), dot(float4(_2423, _2424, _2425, _2426), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2508 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2429.x) * _2423) + (float(_2443.x) * _2424)) + (float(_2460.x) * _2425)) + (float(_2477.x) * _2426)))) * _2506);
    _2510 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2429.y) * _2423) + (float(_2443.y) * _2424)) + (float(_2460.y) * _2425)) + (float(_2477.y) * _2426)))) * _2506);
    _2512 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2429.z) * _2423) + (float(_2443.z) * _2424)) + (float(_2460.z) * _2425)) + (float(_2477.z) * _2426)))) * _2506);
    _2513 = _2506 * min(0.0f, (-0.0f - ((((float(_2429.w) * _2423) + (float(_2443.w) * _2424)) + (float(_2460.w) * _2425)) + (float(_2477.w) * _2426))));
    _2522 = max(_2420, select(_1369, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1971) - _1979) * 2.0f))) * 0.25f)));
    if (_2069 == 0.0f) {
      _2525 = dot(float3(_2508, _2510, _2512), float3(0.212671f, 0.71516f, 0.072169f));
      _2526 = dot(float3(_2074, _2075, _2076), float3(0.212671f, 0.71516f, 0.072169f));
      _2528 = 1.0f / max(1e-06f, _2526);
      _2535 = ((min(_2525, _1805.z) / max(1e-09f, _2525)) * _1810) + saturate(1.0f - _1810);
      _2567 = max(max(max(_2522, ((_1810 * 0.5f) * saturate((((_1999 * 1000.0f) * _2148) * ((float(1.0h / ((half)(8.0h - ((half)(_1137 * 7.0h))))) * _1805.z) - _2525)) / max(1e-06f, _1805.z)))), (saturate(((_2525 - _2526) * _2148) * _2528) * 0.875f)), (saturate((_2525 - (_2526 * 4.0f)) * _2528) * 0.25f));
      _2568 = (_2535 * _2508);
      _2569 = (_2535 * _2510);
      _2570 = (_2535 * _2512);
    } else {
      _2567 = _2522;
      _2568 = _2508;
      _2569 = _2510;
      _2570 = _2512;
    }
    _2573 = _temporalReprojectionParams.w;
    _2575 = _environmentLightingHistory[1].w;
    _2578 = saturate(max(min(0.875f, _2567), (_2575 + _2573)));  // [sem: expr_sat]
    _2579 = _2568 * _1876;
    _2580 = _2569 * _1876;
    _2581 = _2570 * _1876;
    _2594 = ((max(0.001f, _1979) + _2513) * _2578) - _2513;
    _2604 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2578 * (_2074 - _2579)) + _2579))));
    _2605 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2578 * (_2075 - _2580)) + _2580))));
    _2606 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2578 * (_2076 - _2581)) + _2581))));
    __3__38__0__1__g_specularResultUAV[int2(_94, _96)] = float4((half)(half(_2604)), (half)(half(_2605)), (half)(half(_2606)), (half)(half(_2594)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_94, _96)] = saturate((_2267 * 0.984375f) + 0.015625f);
    _2616 = select(_1109, 0.0f, _2594);
    _2621 = float(half(lerp(_2616, 1.0f, _1999)));
    _2622 = (_202 == 64);
    _2624 = ((int)(uint)(_181)) ^ 1;
    if ((_2624 & ((int)(uint)(_2622))) == 0) {
      _2640 = saturate(exp2((_2621 * _2621) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2630 = _cavityParams.z;
      _2640 = select((_2630 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2642 = _cavityParams.x;
    _2643 = (_2642 == 0.0f);
    _2644 = select(_2643, 1.0f, _2640);
    if (_2622) {
      _2650 = (_2644 * _1968);
      _2651 = (_2644 * _1969);
      _2652 = (_2644 * _1970);
    } else {
      _2650 = _1968;
      _2651 = _1969;
      _2652 = _1970;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2657 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1149), (1.0f - _2621)), 0.0f);
    _2668 = select((_2622 || _1109), 1.0f, _2644) * _1875;
    if ((uint)_1368 > (uint)15) {
      if ((_112 != 7) && (!((_112 == 6) || ((_202 == 106) || (((uint)((int)(_112) + (int)(-27)) < (uint)2) || ((_112 == 26) || (_1109 || _2126))))))) {
        _2699 = exp2(log2(_2616) * (saturate(_116 * 0.03125f) + 1.0f));
        _2701 = _viewPos.x;
        _2702 = _viewPos.y;
        _2703 = _viewPos.z;
        _2708 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2693;
        if ((_112 == 15) || ((_202 == 12) || ((_110.x & 124) == 16))) {
          _2727 = false;
          _2728 = true;
          __branch_chain_2693 = true;
        } else {
          if (!((uint)_112 > (uint)10)) {
            _2727 = true;
            _2728 = _2126;
            __branch_chain_2693 = true;
          } else {
            if ((uint)_112 < (uint)20) {
              _2727 = false;
              _2728 = _2126;
              __branch_chain_2693 = true;
            } else {
              if (!(_112 == 97)) {
                _2727 = (_112 != 107);
                _2728 = _2126;
                __branch_chain_2693 = true;
              } else {
                _2925 = _1952;
                _2926 = _1999;
                _2927 = _1942;
                _2928 = _1943;
                _2929 = _1944;
                __branch_chain_2693 = false;
              }
            }
          }
        }
        if (__branch_chain_2693) {
          if (_2708.w < 1.0f) {
            _2732 = _weatherCheckFlag;
            if ((_2732 & 5) == 5) {
              if (_2708.y < 1.0f) {
                _2738 = (_112 == 36);
                if (!_2738) {
                  _2741 = _climateTextureSize.x;
                  _2742 = _climateTextureSize.y;
                  _2748 = _climateTextureOnePixelMeter.x;
                  _2749 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2760 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2741) >> 1))) + ((_2701 + _1103) / _2748)) / ((float)((int)(_2741)))), (1.0f - ((((float)((int)((int)(_2742) >> 1))) + ((_2703 + _1105) / _2749)) / ((float)((int)(_2742)))))), 0.0f);
                  _2766 = _2760.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2767 = _2760.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2768 = _2760.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2769 = _2760.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2766 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2767 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2768 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2769 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2771 = _paramGlobalSand.x;
                _2773 = _paramGlobalSand.y;
                _2776 = 1.0f - saturate(((_2702 + _1104) - _2771) / _2773);
                if (!(_2776 <= 0.0f)) {
                  _2779 = saturate(_2699);  // [sem: _2699_sat]
                  _2792 = ((_2767 * 0.33951f) + (_2766 * 0.61312f)) + (_2768 * 0.04737f);
                  _2793 = ((_2767 * 0.91636f) + (_2766 * 0.0702f)) + (_2768 * 0.01345f);
                  _2794 = ((_2767 * 0.10958f) + (_2766 * 0.02062f)) + (_2768 * 0.8698f);
                  _2799 = select(_2728, 1.0f, ((float)((bool)(saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2801 = _enableSandAO;
                  bool __defer_2778_2834 = false;
                  if (_2801 == 1) {
                    _2804 = 1.0f - _2708.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2738) {
                      _2835 = ((((_2804 * 10.0f) * _2769) * _2776) * _2779);
                      __defer_2778_2834 = true;
                    } else {
                      _2815 = saturate(_2769 + -0.5f);  // [sem: expr_sat]
                      _2838 = _2792;
                      _2839 = _2793;
                      _2840 = _2794;
                      // [sem: _2835_sat]
                      _2841 = ((((_2815 * 2.0f) * max((_2799 * _2708.x), min((_2779 * ((_2708.x * 7.0f) + 3.0f)), (_2815 * 40.0f)))) + (((_2804 * 10.0f) * _2779) * saturate((0.5f - _2769) * 2.0f))) * _2776);
                    }
                  } else {
                    _2833 = ((_2776 * _2769) * _2708.x) * _2799;
                    if (_2738) {
                      _2835 = _2833;
                      __defer_2778_2834 = true;
                    } else {
                      _2838 = _2792;
                      _2839 = _2793;
                      _2840 = _2794;
                      _2841 = _2833;  // [sem: _2835_sat]
                    }
                  }
                  if (__defer_2778_2834) {
                    _2838 = _2792;
                    _2839 = _2793;
                    _2840 = _2794;
                    _2841 = saturate(_2835);  // [sem: _2835_sat]
                  }
                } else {
                  _2838 = 0.0f;
                  _2839 = 0.0f;
                  _2840 = 0.0f;
                  _2841 = 0.0f;  // [sem: _2835_sat]
                }
                _2845 = ((1.0f - _2708.w) * (1.0f - _2708.y)) * _2841;
                _2846 = (_2845 > 0.0001f);
                if (_2846) {
                  if (_2728) {
                    _2849 = saturate(_2845);  // [sem: _2845_sat]
                    _2876 = (((sqrt(_2838 * _1942) - _1942) * _2849) + _1942);
                    _2877 = (((sqrt(_2839 * _1943) - _1943) * _2849) + _1943);
                    _2878 = (((sqrt(_2840 * _1944) - _1944) * _2849) + _1944);
                  } else {
                    _2876 = ((_2845 * (_2838 - _1942)) + _1942);
                    _2877 = ((_2845 * (_2839 - _1943)) + _1943);
                    _2878 = ((_2845 * (_2840 - _1944)) + _1944);
                  }
                } else {
                  _2876 = _1942;
                  _2877 = _1943;
                  _2878 = _1944;
                }
                if (_2738 && _2846) {
                  if (_2728) {
                    _2893 = (((sqrt(_1999 * 0.25f) - _1999) * saturate(_2845)) + _1999);
                    _2894 = _2876;
                    _2895 = _2877;
                    _2896 = _2878;
                  } else {
                    _2893 = ((_2845 * (0.25f - _1999)) + _1999);
                    _2894 = _2876;
                    _2895 = _2877;
                    _2896 = _2878;
                  }
                } else {
                  _2893 = _1999;
                  _2894 = _2876;
                  _2895 = _2877;
                  _2896 = _2878;
                }
              } else {
                _2893 = _1999;
                _2894 = _1942;
                _2895 = _1943;
                _2896 = _1944;
              }
              _2897 = saturate(_2894);  // [sem: _2894_sat]
              _2898 = saturate(_2895);  // [sem: _2895_sat]
              _2899 = saturate(_2896);  // [sem: _2896_sat]
              _2904 = (_2893 * (1.0f - _2699)) + _2699;
              _2907 = ((_2893 - _2904) * _2708.y) + _2904;
              _2914 = (((_2699 * _2699) * _2708.z) * ((float)((bool)(_2727)))) * saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f)));
              _2915 = _2914 * -0.5f;
              _2925 = (_1952 - (_2699 * _1952));
              _2926 = (_2907 - (_2914 * _2907));
              _2927 = ((_2915 * _2897) + _2897);
              _2928 = ((_2915 * _2898) + _2898);
              _2929 = ((_2915 * _2899) + _2899);
            } else {
              _2925 = _1952;
              _2926 = _1999;
              _2927 = _1942;
              _2928 = _1943;
              _2929 = _1944;
            }
          } else {
            _2925 = _1952;
            _2926 = _1999;
            _2927 = _1942;
            _2928 = _1943;
            _2929 = _1944;
          }
        }
        _2936 = (half)(half(_2925));
        _2937 = (half)(half(_2926));
        _2938 = (half)(half(_2927));
        _2939 = (half)(half(_2928));
        _2940 = (half)(half(_2929));
        _2941 = _2699;
      } else {
        _2936 = _1136;
        _2937 = _1137;
        _2938 = _1139;
        _2939 = _1140;
        _2940 = _1141;
        _2941 = _2616;
      }
    } else {
      _2936 = _1136;
      _2937 = _1137;
      _2938 = _1139;
      _2939 = _1140;
      _2940 = _1141;
      _2941 = _2616;
    }
    _2943 = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2947 = float(_2943.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2948 = float(_2943.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2949 = float(_2943.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1109) {
      _2952 = __3__36__0__0__g_sceneNormal.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2968 = min(1.0f, ((((float)((uint)((uint)(_2952.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2969 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2952.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2970 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2952.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2972 = rsqrt(dot(float3(_2968, _2969, _2970), float3(_2968, _2969, _2970)));  // [sem: invLength]
      _2980 = (half)(half(_2972 * _2968));
      _2981 = (half)(half(_2972 * _2969));
      _2982 = (half)(half(_2972 * _2970));
    } else {
      _2980 = _278;
      _2981 = _279;
      _2982 = _280;
    }
    _2984 = _sunDirection.y;
    _2985 = (_2984 > 0.0f);
    bool __branch_chain_2979;
    if (_2985) {
      __branch_chain_2979 = true;
    } else {
      _2988 = _moonDirection.y;
      if (_2984 > _2988) {
        __branch_chain_2979 = true;
      } else {
        __branch_chain_2979 = false;
      }
    }
    if (__branch_chain_2979) {
      _2991 = _sunDirection.x;
      _2992 = _sunDirection.z;
      _2997 = _2991;
      _2998 = _2984;
      _2999 = _2992;
    } else {
      _2994 = _moonDirection.x;
      _2995 = _moonDirection.z;
      _2997 = _2994;
      _2998 = _2988;
      _2999 = _2995;
    }
    bool __defer_2996_3004 = false;
    if (_2985) {
      __defer_2996_3004 = true;
    } else {
      _3002 = _moonDirection.y;
      if (_2984 > _3002) {
        __defer_2996_3004 = true;
      } else {
        _3040 = _precomputedAmbient7.w;
        _3042 = _underwaterLightExtinction;
        if (!(_3042 == 0.0f)) {
          _3046 = _atmosphereSeaBaseline;
          _3048 = _viewPos.y;
          _3049 = _underwaterExtinctionStartDepth;
          _3052 = _underwaterExtinctionEndDepth;
          _3057 = saturate(((_3046 - _3049) - _3048) / (_3052 - _3049));  // [sem: expr_sat]
        } else {
          _3057 = 0.0f;  // [sem: expr_sat]
        }
        _3059 = _underwatertExtinctionScale.x;
        _3064 = _exposure0.x;
        _3066 = _inverseExposureBoostMax;
        _3072 = _moonDirection.x;
        _3073 = _moonDirection.z;
        _3074 = _sunDirection.x;
        _3075 = _sunDirection.z;
        _3081 = ((exp2(((-0.0f - ((_3042 * _3057) * _3059)) / min(_3066, max(1.0f, _3064))) * 1.442695f) * _3040) * (0.5f - (dot(float3(_3074, _2984, _3075), float3(_3072, _3002, _3073)) * 0.5f)));
      }
    }
    if (__defer_2996_3004) {
      _3006 = _precomputedAmbient7.y;
      _3008 = _underwaterLightExtinction;
      if (!(_3008 == 0.0f)) {
        _3012 = _atmosphereSeaBaseline;
        _3014 = _viewPos.y;
        _3015 = _underwaterExtinctionStartDepth;
        _3018 = _underwaterExtinctionEndDepth;
        _3023 = saturate(((_3012 - _3015) - _3014) / (_3018 - _3015));  // [sem: expr_sat]
      } else {
        _3023 = 0.0f;  // [sem: expr_sat]
      }
      _3025 = _underwatertExtinctionScale.x;
      _3030 = _exposure0.x;
      _3032 = _inverseExposureBoostMax;
      _3081 = (exp2(((-0.0f - ((_3008 * _3023) * _3025)) / min(_3032, max(1.0f, _3030))) * 1.442695f) * _3006);
    }
    _3083 = _earthRadius;
    _3085 = _viewPos.x;
    _3086 = _viewPos.y;
    _3087 = _viewPos.z;
    _3088 = _3085 + _1103;
    _3090 = (_3083 + _1104) + _3086;
    _3091 = _3087 + _1105;
    _3097 = sqrt(((_3088 * _3088) + (_3090 * _3090)) + (_3091 * _3091));
    _3102 = dot(float3((_3088 / _3097), (_3090 / _3097), (_3091 / _3097)), float3(_2997, _2998, _2999));
    _3104 = _atmosphereThickness;
    _3108 = min(max(((_3097 - _3083) / _3104), 16.0f), (_3104 + -16.0f));
    _3116 = max(_3108, 0.0f);
    _3123 = (-0.0f - sqrt((_3116 + (_3083 * 2.0f)) * _3116)) / (_3116 + _3083);
    if (_3102 > _3123) {
      _3146 = ((exp2(log2(saturate((_3102 - _3123) / (1.0f - _3123))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3146 = ((exp2(log2(saturate((_3123 - _3102) / (_3123 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3150 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3108 + -16.0f) / (_3104 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3146), 0.0f);
    _3154 = _rayleighScatteringColor;
    _3167 = _mieAerosolDensity;
    _3168 = _mieAerosolAbsorption;
    _3172 = ((_3150.y * 2e-05f) * _3167) * (_3168 + 1.0f);
    _3174 = _ozoneRatio;
    _3190 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3154)) >> 16) & 255)))) * 1.9607843e-07f) + (_3174 * 2.0556001e-06f)) * _3150.x) + _3172) * -1.442695f);
    _3191 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3154)) >> 8) & 255)))) * 1.9607843e-07f) + (_3174 * 4.9788005e-06f)) * _3150.x) + _3172) * -1.442695f);
    _3192 = exp2(((((_3174 * 2.1360002e-07f) + (((float)((uint)((uint)(_3154 & 255)))) * 1.9607843e-07f)) * _3150.x) + _3172) * -1.442695f);
    _3208 = sqrt(_2004);
    _3210 = _cloudAltitude;
    _3216 = (_3210 - (max(((_3208 * _3208) + -400000.0f), 0.0f) * 1e-06f)) - _3086;
    _3224 = _cloudThickness;
    _3228 = (_3224 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2998 > 0.0f))) - (int)((int)(uint)((int)(_2998 < 0.0f)))))) * 0.5f))) + _3216;
    if (_1104 < _3216) {
      _3231 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2997, _2998, _2999));
      _3237 = select((abs(_3231) < 1e-08f), 1e+08f, ((_3228 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1103, _1104, _1105))) / _3231));
      _3243 = ((_3237 * _2997) + _1103);
      _3244 = _3228;
      _3245 = ((_3237 * _2999) + _1105);
    } else {
      _3243 = _1103;
      _3244 = _1104;
      _3245 = _1105;
    }
    _3256 = _cloudScatteringCoefficient;
    _3257 = _distanceScale;
    _3265 = saturate(abs(_2998) * 4.0f);  // [sem: expr_sat]
    _3267 = (_3265 * _3265) * exp2(((_3257 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3243 * 5e-05f) + 0.5f), ((_3244 - _3216) / _3224), ((_3245 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3256 / _3257));
    _3274 = ((1.0f - _3267) * saturate(((_1104 - _3224) - _3216) * 0.1f)) + _3267;
    _3275 = _3274 * (((_3191 * 0.33951f) + (_3190 * 0.61312f)) + (_3192 * 0.04737f));
    _3276 = _3274 * (((_3191 * 0.91636f) + (_3190 * 0.0702f)) + (_3192 * 0.01345f));
    _3277 = _3274 * (((_3191 * 0.10958f) + (_3190 * 0.02062f)) + (_3192 * 0.8698f));
    _3294 = _lightingParams.x;
    if (!(_610) || !(((uint)_112 < (uint)20) || (_112 == 107))) {
      _3302 = (_112 == 20);
    } else {
      _3302 = true;
    }
    if (_112 == 19) {
      _3311 = true;
      _3314 = _3311;
      _3315 = (_112 == 106);
    } else {
      _3305 = (_112 == 107);
      if (!((_202 == 26) || (_2126 || (_112 == 28)))) {
        _3311 = _3305;
        _3314 = _3311;
        _3315 = (_112 == 106);
      } else {
        _3314 = _3305;
        _3315 = true;
      }
    }
    _3316 = float(_2980);
    _3317 = float(_2981);
    _3318 = float(_2982);
    if (_112 == 97) {
      _3329 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_94, _96, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3329 = _112;
    }
    _3332 = (_3329 == 40);
    _3336 = float(saturate(_200));
    _3337 = _3336 * _3336;
    _3338 = _3337 * _3337;
    _3339 = _3338 * _3338;
    _3341 = _bufferSizeAndInvSize.z;
    _3342 = _bufferSizeAndInvSize.w;
    _3350 = ((_3339 * _3339) * select(((_306 || (_3314 || _3315)) || _3332), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3341 * _99), (_3342 * _100)), 0.0f))).y);
    _3355 = _3316 - (_3350 * _3316);
    _3356 = (_3350 * (1.0f - _3317)) + _3317;
    _3357 = _3318 - (_3350 * _3318);
    _3359 = rsqrt(dot(float3(_3355, _3356, _3357), float3(_3355, _3356, _3357)));  // [sem: invLength]
    _3360 = _3355 * _3359;
    _3361 = _3356 * _3359;
    _3362 = _3357 * _3359;
    bool __branch_chain_3328;
    if (_2985) {
      __branch_chain_3328 = true;
    } else {
      _3365 = _moonDirection.y;
      if (_2984 > _3365) {
        __branch_chain_3328 = true;
      } else {
        __branch_chain_3328 = false;
      }
    }
    if (__branch_chain_3328) {
      _3368 = _sunDirection.x;
      _3369 = _sunDirection.z;
      _3374 = _3368;
      _3375 = _2984;
      _3376 = _3369;
    } else {
      _3371 = _moonDirection.x;
      _3372 = _moonDirection.z;
      _3374 = _3371;
      _3375 = _3365;
      _3376 = _3372;
    }
    _3377 = _3294 * _3081;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3275/_3276/_3277 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3378 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3275 * _3377) : ((((_3275 * 0.61312f) + (_3276 * 0.33951f)) + (_3277 * 0.04737f)) * _3377);
    _3379 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3276 * _3377) : ((((_3275 * 0.0702f) + (_3276 * 0.91636f)) + (_3277 * 0.01345f)) * _3377);
    _3380 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3277 * _3377) : ((((_3275 * 0.02062f) + (_3276 * 0.10958f)) + (_3277 * 0.8698f)) * _3377);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3381 = _3374 - _1142;
    _3382 = _3375 - _1144;
    _3383 = _3376 - _1146;
    _3385 = rsqrt(dot(float3(_3381, _3382, _3383), float3(_3381, _3382, _3383)));  // [sem: invLength]
    _3386 = _3385 * _3381;
    _3387 = _3385 * _3382;
    _3388 = _3385 * _3383;
    _3389 = dot(float3(_3316, _3317, _3318), float3(_3374, _3375, _3376));
    _3390 = dot(float3(_3360, _3361, _3362), float3(_3374, _3375, _3376));
    _3392 = saturate(dot(float3(_3360, _3361, _3362), float3(_1143, _1145, _1147)));  // [sem: expr_sat]
    _3394 = saturate(dot(float3(_3360, _3361, _3362), float3(_3386, _3387, _3388)));  // [sem: expr_sat]
    _3397 = saturate(dot(float3(_3374, _3375, _3376), float3(_3386, _3387, _3388)));  // [sem: expr_sat]
    _3399 = float(max(0.010002136h, _2937));
    _3400 = saturate(_3389);  // [sem: _3389_sat]
    _3401 = _3399 * _3399;
    _3402 = _3401 * _3401;
    _3403 = 1.0f - _3402;
    _3404 = 1.0f - _3397;
    _3405 = _3404 * _3404;
    _3408 = ((_3405 * _3405) * _3404) + _3397;
    _3409 = 1.0f - _3400;
    _3410 = _3409 * _3409;
    _3415 = 1.0f - _3392;
    _3416 = _3415 * _3415;
    // [sem: expr_sat]
    _3444 = saturate((_3400 * 0.31830987f) * ((((((1.0f - ((_3410 * _3410) * (_3409 * 0.75f))) * (1.0f - ((_3416 * _3416) * (_3415 * 0.75f)))) - _3408) * saturate((_3403 * 2.2f) + -0.5f)) + _3408) + ((exp2(-0.0f - (max(((_3403 * 73.2f) + -21.2f), 8.9f) * sqrt(_3394))) * _3397) * ((((_3403 * 34.5f) + -59.0f) * _3403) + 24.5f))));
    _3445 = _3329 & 126;
    bool __branch_chain_3373;
    if ((_3329 == 98) || (_3445 == 96)) {
      _3456 = true;
      __branch_chain_3373 = true;
    } else {
      if ((uint)((int)(_3329) + (int)(-105)) < (uint)2) {
        _3456 = _180;
        __branch_chain_3373 = true;
      } else {
        if (!((uint)((int)(_3329) + (int)(-11)) < (uint)9)) {
          _3456 = false;
          __branch_chain_3373 = true;
        } else {
          __branch_chain_3373 = false;
        }
      }
    }
    if (__branch_chain_3373) {
      if ((_3329 == 65) || ((_3329 == 107) || _3456)) {
        _3464 = 0.0f;
      } else {
        _3464 = float(_2936);
      }
    } else {
      _3464 = 0.0f;
    }
    _3465 = (_3329 == 52);
    _3466 = float(_2938);
    _3467 = float(_2939);
    _3468 = float(_2940);
    if (_3465) {
      _3475 = saturate(((_3467 + _3466) + _3468) * 1.2f);  // [sem: expr_sat]
    } else {
      _3475 = 1.0f;  // [sem: expr_sat]
    }
    _3481 = (0.7f / min(max(max(max(_3466, _3467), _3468), 0.01f), 0.7f)) * _3475;
    _3491 = (((_3481 * _3466) + -0.04f) * _3464) + 0.04f;
    _3492 = (((_3481 * _3467) + -0.04f) * _3464) + 0.04f;
    _3493 = (((_3481 * _3468) + -0.04f) * _3464) + 0.04f;
    _3494 = float(_2937);
    _3495 = (_3445 == 64);
    _3498 = ((((int)(uint)(_3495)) & _2624) == 0);
    if (_3498) {
      _3510 = saturate(exp2((_3494 * _3494) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3500 = _cavityParams.z;
      _3510 = select((_3500 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3511 = select(_2643, 1.0f, _3510);
    if (_3495) {
      _3517 = (_3511 * _3491);
      _3518 = (_3511 * _3492);
      _3519 = (_3511 * _3493);
    } else {
      _3517 = _3491;
      _3518 = _3492;
      _3519 = _3493;
    }
    _3522 = saturate(1.0f - saturate(dot(float3(_1143, _1145, _1147), float3(_3386, _3387, _3388))));  // [sem: expr_sat]
    _3523 = _3522 * _3522;
    _3525 = (_3523 * _3523) * _3522;
    _3528 = _3525 * saturate(_3518 * 50.0f);
    _3529 = 1.0f - _3525;
    if (!_306) {
      _3537 = saturate(_3390);  // [sem: _3390_sat]
      _3538 = 1.0f - _3401;
      _3550 = (((_3402 * _3394) - _3394) * _3394) + 1.0f;
      _3554 = (_3402 / ((_3550 * _3550) * 3.1415927f)) * (0.5f / ((((_3538 * _3392) + _3401) * _3390) + (((_3538 * _3390) + _3401) * _3392)));
      _3568 = ((_3537 * _2947) * max((_3554 * ((_3529 * _3517) + _3528)), 0.0f));
      _3569 = ((_3537 * _2948) * max((_3554 * ((_3529 * _3518) + _3528)), 0.0f));
      _3570 = ((_3537 * _2949) * max((_3554 * ((_3529 * _3519) + _3528)), 0.0f));
    } else {
      _3568 = 0.0f;
      _3569 = 0.0f;
      _3570 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Vanilla shades foliage stencil materials (stencil ids 12..18) with an opaque
    //              diffuse lobe, so leaves lit from behind go black instead of glowing. This block
    //              adds a back-lit transmission term for those materials on the direct-light path
    //              this shader takes when the material table is not consulted: the helper returns the
    //              light that passes through the leaf, which is accumulated into the resolved direct
    //              diffuse further down, plus a replacement scale for the front-facing diffuse lobe so
    //              total energy stays bounded. When the helper reports no scale, a wrapped-diffuse
    //              fallback derived from the raw N.L is used instead. Gated by FOLIAGE_TRANSMISSION;
    //              at 0 the transmission accumulators stay zero and the vanilla diffuse term is
    //              untouched.
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_112 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_1143, _1145, _1147),
          float3(_3374, _3375, _3376),
          float3(_3316, _3317, _3318),
          _3389,
          float3(_3466, _3467, _3468),
          float3(_2947, _2948, _2949),
          float3(_3378, _3379, _3380),
          FOLIAGE_TRANSMISSION_THICKNESS);
      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;
      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _3444 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _3444 = max(0.0f, (_3389 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_3302 || (_3445 == 6)) {
      _3579 = ((max(0.0f, (0.3f - _3389)) * 0.23190688f) + _3444);
    } else {
      _3579 = _3444;
    }
    if (_3332) {
      _3586 = max(0.0f, (0.3f - _3389)) * 0.23190688f;
      _3594 = ((_3586 + _3579) * _2947);
      _3595 = ((_3586 + _3579) * _2948);
      _3596 = ((_3586 + _3579) * _2949);
    } else {
      _3594 = (_2947 * _3579);
      _3595 = (_2948 * _3579);
      _3596 = (_2949 * _3579);
    }
    _3600 = (_3594 * _3378) + (_1933 * _1875);
    _3601 = (_3595 * _3379) + (_1934 * _1875);
    _3602 = (_3596 * _3380) + (_1935 * _1875);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _3600 += _rndx_foliageTransR;
    _3601 += _rndx_foliageTransG;
    _3602 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3604 = _frameNumber.x;
    _3605 = (uint)((uint)(_3604)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3605)) + (uint)((uint)(_94)))) | (int)((int)((uint)((uint)(_3605)) + (uint)((uint)(_96))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_94) >> 5), ((int)(_96) >> 5))] = float4((half)(half(_3600)), (half)(half(_3601)), (half)(half(_3602)), 1.0f);
    }
    _3620 = ((uint)(_3329 & 24) > (uint)23);
    if (_3498) {
      _3637 = saturate(exp2((_3494 * _3494) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3627 = _cavityParams.z;
      _3637 = select((_3627 > 0.0f), select(_181, 0.0f, _1135), 1.0f);  // [sem: expr_sat]
    }
    _3639 = _cavityParams.x;
    _3644 = _underwaterLightExtinction;
    if (!(_3644 == 0.0f)) {
      _3648 = _atmosphereSeaBaseline;
      _3650 = _viewPos.y;
      _3651 = _underwaterExtinctionStartDepth;
      _3654 = _underwaterExtinctionEndDepth;
      _3660 = (-0.0f - saturate(((_3648 - _3651) - _3650) / (_3654 - _3651)));
    } else {
      _3660 = -0.0f;
    }
    _3662 = _underwatertExtinctionScale.x;
    _3666 = _exposure0.x;
    _3668 = _inverseExposureBoostMax;
    _3672 = exp2((((_3660 * _3644) * _3662) / min(_3668, max(1.0f, _3666))) * 1.442695f);
    _3688 = select(_3495, 1.0f, (select((_3639 == 0.0f), 1.0f, _3637) * select((_180 && _3620), (1.0f - _1135), 1.0f)));
    _3692 = min(60000.0f, ((((((_2657.x * _2650) + _2657.y) * _2604) * _2668) - min(0.0f, (-0.0f - ((_3378 * _3568) * _3672)))) * _3688));
    _3693 = min(60000.0f, ((((((_2657.x * _2651) + _2657.y) * _2605) * _2668) - min(0.0f, (-0.0f - ((_3379 * _3569) * _3672)))) * _3688));
    _3694 = min(60000.0f, ((((((_2657.x * _2652) + _2657.y) * _2606) * _2668) - min(0.0f, (-0.0f - ((_3380 * _3570) * _3672)))) * _3688));
    _3696 = _renderParams.x;
    _3697 = 1.0f - _3696;
    _3707 = float(half((_3696 * _3466) + _3697));
    _3708 = float(half((_3696 * _3467) + _3697));
    _3709 = float(half((_3696 * _3468) + _3697));
    if (_3465) {
      _3716 = saturate(((_3707 + _3708) + _3709) * 1.2f);  // [sem: expr_sat]
    } else {
      _3716 = 1.0f;  // [sem: expr_sat]
    }
    _3717 = float(_2936);
    _3723 = (0.7f / min(max(max(max(_3707, _3708), _3709), 0.01f), 0.7f)) * _3716;
    _3730 = ((_3723 * _3707) + -0.04f) * _3717;
    _3731 = ((_3723 * _3708) + -0.04f) * _3717;
    _3732 = ((_3723 * _3709) + -0.04f) * _3717;
    _3733 = _3730 + 0.04f;
    _3734 = _3731 + 0.04f;
    _3735 = _3732 + 0.04f;
    _3739 = (_3733 * _2657.x) + _2657.y;
    _3740 = (_3734 * _2657.x) + _2657.y;
    _3741 = (_3735 * _2657.x) + _2657.y;
    _3743 = (1.0f - _2657.y) - _2657.x;
    _3750 = ((0.96f - _3730) * 0.04761905f) + _3733;
    _3751 = ((0.96f - _3731) * 0.04761905f) + _3734;
    _3752 = ((0.96f - _3732) * 0.04761905f) + _3735;
    _3769 = saturate(1.0f - _2941);  // [sem: expr_sat]
    _3770 = (((_3739 * _3750) / (1.0f - (_3750 * _3743))) * _3743) * _3769;
    _3771 = (((_3740 * _3751) / (1.0f - (_3751 * _3743))) * _3743) * _3769;
    _3772 = (((_3741 * _3752) / (1.0f - (_3752 * _3743))) * _3743) * _3769;
    _3783 = float(1.0h - _2936);
    _3793 = half(((_3707 * _3783) * saturate((1.0f - _3770) - _3739)) + _3770);
    _3794 = half(((_3708 * _3783) * saturate((1.0f - _3771) - _3740)) + _3771);
    _3795 = half(((_3709 * _3783) * saturate((1.0f - _3772) - _3741)) + _3772);
    _3797 = _renderParams2.x;
    if (_3495 && (_3797 == 0.0f)) {
      _3811 = true;
      _3812 = (half)(exp2((half)((half)(log2(_3793)) * 0.5h)));
      _3813 = (half)(exp2((half)((half)(log2(_3794)) * 0.5h)));
      _3814 = (half)(exp2((half)((half)(log2(_3795)) * 0.5h)));
    } else {
      _3811 = false;
      _3812 = _3793;
      _3813 = _3794;
      _3814 = _3795;
    }
    _3815 = float(_3812);
    _3816 = float(_3813);
    _3817 = float(_3814);
    _3818 = _3815 * _3600;
    _3819 = _3816 * _3601;
    _3820 = _3817 * _3602;
    _3830 = (_3818 * select(_3811, _3815, 1.0f)) + (_3692 * _3717);
    _3831 = (_3819 * select(_3811, _3816, 1.0f)) + (_3693 * _3717);
    _3832 = (_3820 * select(_3811, _3817, 1.0f)) + (_3694 * _3717);
    if (!_137) {
      _3834 = QuadReadLaneAt(_3830, 0);
      _3835 = QuadReadLaneAt(_3831, 0);
      _3836 = QuadReadLaneAt(_3832, 0);
      _3837 = QuadReadLaneAt(_3830, 1);
      _3838 = QuadReadLaneAt(_3831, 1);
      _3839 = QuadReadLaneAt(_3832, 1);
      _3843 = QuadReadLaneAt(_3830, 2);
      _3844 = QuadReadLaneAt(_3831, 2);
      _3845 = QuadReadLaneAt(_3832, 2);
      _3849 = QuadReadLaneAt(_3830, 3);
      _3850 = QuadReadLaneAt(_3831, 3);
      _3851 = QuadReadLaneAt(_3832, 3);
      _3859 = ((((_3837 + _3834) + _3843) + _3849) * 0.25f);
      _3860 = ((((_3838 + _3835) + _3844) + _3850) * 0.25f);
      _3861 = ((((_3839 + _3836) + _3845) + _3851) * 0.25f);
    } else {
      _3859 = _3830;
      _3860 = _3831;
      _3861 = _3832;
    }
    _3864 = ((((int)(_94) | (int)(_96)) & 1) == 0);
    [branch]
    if (_3864) {
      _3866 = dot(float3(_3859, _3860, _3861), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_94) >> 1), ((int)(_96) >> 1))] = float4(min(60000.0f, _3859), min(60000.0f, _3860), min(60000.0f, _3861), min(60000.0f, select((_1733 != 0), (-0.0f - _3866), _3866)));
    }
    if (!_137) {
      _3879 = QuadReadLaneAt(_3692, 0);
      _3880 = QuadReadLaneAt(_3693, 0);
      _3881 = QuadReadLaneAt(_3694, 0);
      _3882 = QuadReadLaneAt(_3692, 1);
      _3883 = QuadReadLaneAt(_3693, 1);
      _3884 = QuadReadLaneAt(_3694, 1);
      _3888 = QuadReadLaneAt(_3692, 2);
      _3889 = QuadReadLaneAt(_3693, 2);
      _3890 = QuadReadLaneAt(_3694, 2);
      _3894 = QuadReadLaneAt(_3692, 3);
      _3895 = QuadReadLaneAt(_3693, 3);
      _3896 = QuadReadLaneAt(_3694, 3);
      _3904 = ((((_3882 + _3879) + _3888) + _3894) * 0.25f);
      _3905 = ((((_3883 + _3880) + _3889) + _3895) * 0.25f);
      _3906 = ((((_3884 + _3881) + _3890) + _3896) * 0.25f);
    } else {
      _3904 = _3692;
      _3905 = _3693;
      _3906 = _3694;
    }
    _3921 = _isPhotosensitiveMode_isAllolwBlood;
    _3926 = _exposure0.y;
    _3929 = (min(_3926, 20.0f) * 0.04f) * select(((_3921 & 2) != 0), 0.02f, 1.0f);
    _3930 = _3929 * 0.25f;
    _3937 = max(min(60000.0f, (_3930 * (pow(_3904, 1.25f)))), 1e-05f);
    _3938 = max(min(60000.0f, (_3930 * (pow(_3905, 1.25f)))), 1e-05f);
    _3939 = max(min(60000.0f, (_3930 * (pow(_3906, 1.25f)))), 1e-05f);
    _3945 = (max(max(_3937, _3938), _3939) + min(min(_3937, _3938), _3939)) * 0.5f;
    _3949 = min(_3945, 100.0f);
    _3953 = (float)((int)(_94));
    _3954 = (float)((int)(_96));
    _3958 = _bufferSizeAndInvSize.z;
    _3959 = _bufferSizeAndInvSize.w;
    _3961 = _glareSourceSpecularSize.x;
    _3962 = _glareSourceSpecularSize.y;
    _3963 = (float)((uint)((uint)(_3961)));
    _3964 = (float)((uint)((uint)(_3962)));
    _3965 = _3963 * _3958;
    _3967 = _3964 * _3959;
    _3971 = (int)(floor(_3965 * (_3953 + 1.0f)));
    _3972 = (int)(floor(_3967 * (_3954 + 1.0f)));
    if (_3864) {
      [branch]
      if ((_3972 != ((int)(floor(_3967 * (_3954 + -1.0f))))) && (_3971 != ((int)(floor(_3965 * (_3953 + -1.0f)))))) {
        _3992 = ((((float)((int)(_3971))) + 0.5f) / _3963) + _1225;
        _3993 = ((((float)((int)(_3972))) + 0.5f) / _3964) - _1226;
        _3995 = _glareSourceSpecularHistoryWeight;
        _4005 = select((((_3992 < 0.0f) || (_3992 > 1.0f)) || ((_3993 < 0.0f) || (_3993 > 1.0f))), 1.0f, saturate(max(_3995, max(_1918, saturate(1.0f - (saturate(_1767) * 2.0f))))));
        _4007 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_3971, _3972, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _4017 = max(min(60000.0f, (_4007.x * _3929)), 1e-05f);
        _4018 = max(min(60000.0f, (_4007.y * _3929)), 1e-05f);
        _4019 = max(min(60000.0f, (_4007.z * _3929)), 1e-05f);
        _4025 = (max(max(_4017, _4018), _4019) + min(min(_4017, _4018), _4019)) * 0.5f;
        _4029 = min(_4025, 100.0f);
        _4036 = min(60000.0f, ((_4029 * (_4017 / _4025)) + (_3949 * (_3937 / _3945))));
        _4037 = min(60000.0f, ((_4029 * (_4018 / _4025)) + (_3949 * (_3938 / _3945))));
        _4038 = min(60000.0f, ((_4029 * (_4019 / _4025)) + (_3949 * (_3939 / _3945))));
        [branch]
        if (_4005 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _4043 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3992, _3993), 0.0f);
          _4050 = min(0.0f, (-0.0f - _4043.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4051 = min(0.0f, (-0.0f - _4043.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4052 = min(0.0f, (-0.0f - _4043.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4063 = (((_4050 + _4036) * _4005) - _4050);
          _4064 = (((_4051 + _4037) * _4005) - _4051);
          _4065 = (((_4052 + _4038) * _4005) - _4052);
        } else {
          _4063 = _4036;
          _4064 = _4037;
          _4065 = _4038;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3971, _3972)] = float3(_4063, _4064, _4065);
      }
    }
    if (_3620) {
      _4077 = ((_2936 == 0.0h) && (((_3812 < 0.010002136h) && (_3813 < 0.010002136h)) && (_3814 < 0.010002136h)));
    } else {
      _4077 = false;
    }
    _4078 = (_3329 == 96);
    bool __defer_4076_4086 = false;
    if ((_3620 || (_4078 || _3495)) || ((!(_3620 || (_4078 || _3495))) && ((_116 <= 10.0f) && ((uint)((int)(_3329) + (int)(-97)) < (uint)2)))) {
      __defer_4076_4086 = true;
    } else {
      _4118 = (_3818 + _3692);
      _4119 = (_3819 + _3693);
      _4120 = (_3820 + _3694);
    }
    if (__defer_4076_4086) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_94, _96)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3692)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3693)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3694)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2616)))))));
      _4105 = _enableSpecularBlur;
      if (_4078 || (_3495 || (_4105 != 0))) {
        _4118 = (_3818 + _3692);
        _4119 = (_3819 + _3693);
        _4120 = (_3820 + _3694);
      } else {
        _4118 = _3818;
        _4119 = _3819;
        _4120 = _3820;
      }
    }
    _4121 = min(60000.0f, _4118);
    _4122 = min(60000.0f, _4119);
    _4123 = min(60000.0f, _4120);
    if (!_121) {
      [branch]
      if (_4077) {
        _4128 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].x;
        _4129 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].y;
        _4130 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].z;
        _4135 = (_4128 + _4121);
        _4136 = (_4129 + _4122);
        _4137 = (_4130 + _4123);
      } else {
        _4135 = _4121;
        _4136 = _4122;
        _4137 = _4123;
      }
      _4139 = _renderParams.y;
      if (!(_4139 == 0.0f)) {
        _4143 = _exposure3.w;
        _4146 = dot(float3(_4135, _4136, _4137), float3(0.212671f, 0.71516f, 0.072169f));
        _4147 = min((max(0.01f, _4143) * 4096.0f), _4146);
        _4151 = max(1e-09f, _4146);
        _4156 = ((_4147 * _4135) / _4151);
        _4157 = ((_4147 * _4136) / _4151);
        _4158 = ((_4147 * _4137) / _4151);
      } else {
        _4156 = _4135;
        _4157 = _4136;
        _4158 = _4137;
      }
      // RenoDX: >>> [Patch: FoliageFinalAO] [Version: 1.16.00]
      // Description: Applies RenoDX foliage ambient-occlusion darkening to the final direct-lit scene
      //              color for foliage stencil materials (stencil ids 12..18). Vanilla leaves the
      //              direct sun contribution on foliage almost entirely unoccluded, so dense canopies
      //              read flat and over-bright. The occlusion factor is rebuilt from the shader's own
      //              blended multi-tap AO accumulator (which stores occlusion, hence the 1 - x), and
      //              is blended in proportionally to how directly lit the pixel is, taken from the
      //              shadow-map colour, so already shadowed foliage is not darkened twice. Gated by
      //              FOLIAGE_AO_STRENGTH; at 0 the block does not execute, and the lerp keeps the
      //              multiplier at exactly 1.0 for fully shadowed pixels.
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_112 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_sceneAO = saturate(1.0f - _1979);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _4156 *= _rndx_ao;
        _4157 *= _rndx_ao;
        _4158 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_94, _96)] = float4(_4156, _4157, _4158, 1.0f);
    }
  }
}
