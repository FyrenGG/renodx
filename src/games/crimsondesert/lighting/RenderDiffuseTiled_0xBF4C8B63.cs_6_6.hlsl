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

Texture2D<float4> __3__36__0__0__g_specularResult : register(t107, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t151, space36);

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

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t85, space36);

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
  float _1952;
  float _1980;
  bool _1992;
  half _1999;
  float _2017;
  float _2118;
  float _2135;
  float _2139;
  float _2160;
  float _2266;
  bool _2267;
  float _2268;
  float _2283;
  float _2292;
  float _2309;
  float _2421;
  int _2422;
  int _2423;
  float _2424;
  float _2425;
  float _2426;
  float _2427;
  float _2588;
  float _2589;
  float _2590;
  float _2591;
  float _2663;
  float _2673;
  float _2674;
  float _2675;
  bool _2750;
  bool _2751;
  float _2789;
  float _2790;
  float _2791;
  float _2792;
  float _2858;
  float _2861;
  float _2862;
  float _2863;
  float _2864;
  float _2899;
  float _2900;
  float _2901;
  float _2916;
  float _2917;
  float _2918;
  float _2919;
  float _2948;
  float _2949;
  float _2950;
  float _2951;
  float _2952;
  half _2959;
  half _2960;
  half _2961;
  half _2962;
  half _2963;
  float _2964;
  half _3003;
  half _3004;
  half _3005;
  float _3020;
  float _3021;
  float _3022;
  float _3046;
  float _3080;
  float _3104;
  float _3169;
  float _3266;
  float _3267;
  float _3268;
  bool _3325;
  bool _3334;
  bool _3337;
  bool _3338;
  int _3352;
  float _3397;
  float _3398;
  float _3399;
  bool _3479;
  float _3487;
  float _3499;
  float _3534;
  float _3541;
  float _3542;
  float _3543;
  float _3592;
  float _3593;
  float _3594;
  float _3603;
  float _3618;
  float _3619;
  float _3620;
  float _3661;
  float _3684;
  float _3740;
  bool _3835;
  half _3836;
  half _3837;
  half _3838;
  float _3883;
  float _3884;
  float _3885;
  float _3928;
  float _3929;
  float _3930;
  float _4087;
  float _4088;
  float _4089;
  bool _4101;
  float _4142;
  float _4143;
  float _4144;
  float _4159;
  float _4160;
  float _4161;
  float _4180;
  float _4181;
  float _4182;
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
  float _1943;
  float _1944;
  float _1945;
  float _1953;
  float _1959;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _2000;
  float _2001;
  float _2005;
  float _2020;
  float _2021;
  float _2023;
  float _2024;
  float _2025;
  float _2027;
  float _2028;
  float _2029;
  float _2031;
  float _2032;
  float _2033;
  float _2035;
  float _2036;
  float _2037;
  float _2039;
  float _2043;
  float _2047;
  float _2049;
  float _2057;
  float _2058;
  float _2059;
  float _2060;
  float _2061;
  float _2062;
  float _2063;
  float _2070;
  float _2074;
  float _2075;
  float _2076;
  float _2077;
  float _2078;
  float _2080;
  float _2083;
  float _2109;
  float _2120;
  float _2126;
  bool _2127;
  float _2141;
  float _2145;
  float _2149;
  float _2161;
  float _2162;
  float _2175;
  float _2176;
  float _2177;
  float _2178;
  float _2195;
  float _2196;
  float _2197;
  float _2198;
  float _2218;
  float _2234;
  float _2236;
  float _2252;
  float _2269;
  float _2270;
  float _2288;
  float _2302;
  float _2310;
  float _2317;
  float _2318;
  float _2321;
  float _2322;
  int _2325;
  int _2326;
  float _2327;
  float _2328;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2336;
  float _2339;
  float _2342;
  int4 _2358;
  int _2365;
  float _2394;
  float _2395;
  float _2396;
  float _2397;
  uint _2428;
  half4 _2430;
  float _2436;
  uint _2437;
  half4 _2438;
  float _2444;
  half4 _2445;
  float _2451;
  half4 _2452;
  float _2458;
  float _2527;
  float _2529;
  float _2531;
  float _2533;
  float _2534;
  float _2543;
  float _2546;
  float _2547;
  float _2549;
  float _2556;
  float _2594;
  float _2596;
  float _2599;
  float _2600;
  float _2601;
  float _2602;
  float _2615;
  float _2625;
  float _2626;
  float _2627;
  float _2639;
  float _2644;
  bool _2645;
  int _2647;
  float _2653;
  float _2665;
  bool _2666;
  float _2667;
  float2 _2680;
  float _2691;
  float _2722;
  float _2724;
  float _2725;
  float _2726;
  float4 _2731;
  int _2755;
  bool _2761;
  int _2764;
  int _2765;
  float _2771;
  float _2772;
  float4 _2783;
  float _2794;
  float _2796;
  float _2799;
  float _2802;
  float _2815;
  float _2816;
  float _2817;
  float _2822;
  int _2824;
  float _2827;
  float _2838;
  float _2856;
  float _2868;
  bool _2869;
  float _2872;
  float _2920;
  float _2921;
  float _2922;
  float _2927;
  float _2930;
  float _2937;
  float _2938;
  half4 _2966;
  float _2970;
  float _2971;
  float _2972;
  uint _2975;
  float _2991;
  float _2992;
  float _2993;
  float _2995;
  float _3007;
  bool _3008;
  float _3011;
  float _3014;
  float _3015;
  float _3017;
  float _3018;
  float _3025;
  float _3029;
  float _3031;
  float _3035;
  float _3037;
  float _3038;
  float _3041;
  float _3048;
  float _3053;
  float _3055;
  float _3063;
  float _3065;
  float _3069;
  float _3071;
  float _3072;
  float _3075;
  float _3082;
  float _3087;
  float _3089;
  float _3095;
  float _3096;
  float _3097;
  float _3098;
  float _3106;
  float _3108;
  float _3109;
  float _3110;
  float _3111;
  float _3113;
  float _3114;
  float _3120;
  float _3125;
  float _3127;
  float _3131;
  float _3139;
  float _3146;
  float2 _3173;
  int _3177;
  float _3190;
  float _3191;
  float _3195;
  float _3197;
  float _3213;
  float _3214;
  float _3215;
  float _3231;
  float _3233;
  float _3239;
  float _3247;
  float _3251;
  float _3254;
  float _3260;
  float _3279;
  float _3280;
  float _3288;
  float _3290;
  float _3297;
  float _3298;
  float _3299;
  float _3300;
  float _3317;
  bool _3328;
  float _3339;
  float _3340;
  float _3341;
  bool _3355;
  float _3359;
  float _3360;
  float _3361;
  float _3362;
  float _3364;
  float _3365;
  float _3373;
  float _3378;
  float _3379;
  float _3380;
  float _3382;
  float _3383;
  float _3384;
  float _3385;
  float _3388;
  float _3391;
  float _3392;
  float _3394;
  float _3395;
  float _3400;
  float _3401;
  float _3402;
  float _3403;
  float _3404;
  float _3405;
  float _3406;
  float _3408;
  float _3409;
  float _3410;
  float _3411;
  float _3412;
  float _3413;
  float _3415;
  float _3417;
  float _3420;
  float _3422;
  float _3423;
  float _3424;
  float _3425;
  float _3426;
  float _3427;
  float _3428;
  float _3431;
  float _3432;
  float _3433;
  float _3438;
  float _3439;
  float _3467;
  int _3468;
  bool _3489;
  float _3490;
  float _3491;
  float _3492;
  float _3505;
  float _3515;
  float _3516;
  float _3517;
  float _3518;
  bool _3519;
  bool _3522;
  float _3524;
  float _3535;
  float _3546;
  float _3547;
  float _3549;
  float _3552;
  float _3553;
  float _3561;
  float _3562;
  float _3574;
  float _3578;
  float _3610;
  float _3624;
  float _3625;
  float _3626;
  int _3628;
  uint _3629;
  bool _3644;
  float _3651;
  float _3663;
  float _3668;
  float _3672;
  float _3674;
  float _3675;
  float _3678;
  float _3686;
  float _3690;
  float _3692;
  float _3696;
  float _3712;
  float _3716;
  float _3717;
  float _3718;
  float _3720;
  float _3721;
  float _3731;
  float _3732;
  float _3733;
  float _3741;
  float _3747;
  float _3754;
  float _3755;
  float _3756;
  float _3757;
  float _3758;
  float _3759;
  float _3763;
  float _3764;
  float _3765;
  float _3767;
  float _3774;
  float _3775;
  float _3776;
  float _3793;
  float _3794;
  float _3795;
  float _3796;
  float _3807;
  half _3817;
  half _3818;
  half _3819;
  float _3821;
  float _3839;
  float _3840;
  float _3841;
  float _3842;
  float _3843;
  float _3844;
  float _3854;
  float _3855;
  float _3856;
  float _3858;
  float _3859;
  float _3860;
  float _3861;
  float _3862;
  float _3863;
  float _3867;
  float _3868;
  float _3869;
  float _3873;
  float _3874;
  float _3875;
  bool _3888;
  float _3890;
  float _3903;
  float _3904;
  float _3905;
  float _3906;
  float _3907;
  float _3908;
  float _3912;
  float _3913;
  float _3914;
  float _3918;
  float _3919;
  float _3920;
  int _3945;
  float _3950;
  float _3953;
  float _3954;
  float _3961;
  float _3962;
  float _3963;
  float _3969;
  float _3973;
  float _3977;
  float _3978;
  float _3982;
  float _3983;
  int _3985;
  int _3986;
  float _3987;
  float _3988;
  float _3989;
  float _3991;
  int _3995;
  int _3996;
  float _4016;
  float _4017;
  float _4019;
  float _4029;
  float3 _4031;
  float _4041;
  float _4042;
  float _4043;
  float _4049;
  float _4053;
  float _4060;
  float _4061;
  float _4062;
  float3 _4067;
  float _4074;
  float _4075;
  float _4076;
  bool _4102;
  int _4129;
  float _4145;
  float _4146;
  float _4147;
  float _4152;
  float _4153;
  float _4154;
  float _4163;
  float _4167;
  float _4170;
  float _4171;
  float _4175;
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
  _121 = or(or((_107.x < 1e-07f), (_107.x == 1.0f)), (_112 == 10));
  _122 = (float)((bool)(_121));
  _123 = QuadReadLaneAt(_122, 0);
  _124 = !(_123 == 0.0f);
  _125 = QuadReadLaneAt(_122, 1);
  _126 = !(_125 == 0.0f);
  _127 = QuadReadLaneAt(_122, 2);
  _128 = !(_127 == 0.0f);
  _129 = QuadReadLaneAt(_122, 3);
  _130 = !(_129 == 0.0f);
  if (!and(and(and(_124, _126), _128), _130)) {
    _137 = or(or(or(_124, _126), _128), _130);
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
    _307 = or(_305, _306);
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
      if (!or((_112 == 40), or(((uint)_112 < (uint)21), (_112 == 107)))) {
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
    _657 = (_112 == 52);
    _658 = or(_656, _657);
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
    _811 = ((select(or((_541 > 1e+06f), (_567 > _629)), 0.0f, exp2(_631 * _567)) * ((float)((bool)(!(_658 ^ or(((_519 & 126) == 66), (_571 == 52))))))) * _800) * _808;
    _814 = ((select(or((_542 > 1e+06f), (_568 > _629)), 0.0f, exp2(_631 * _568)) * ((float)((bool)(!(_658 ^ or(((_523 & 126) == 66), (_572 == 52))))))) * _801) * _808;
    _817 = ((select(or((_543 > 1e+06f), (_569 > _629)), 0.0f, exp2(_631 * _569)) * ((float)((bool)(!(_658 ^ or(((_527 & 126) == 66), (_573 == 52))))))) * _802) * _808;
    _820 = ((select(or((_544 > 1e+06f), (_570 > _629)), 0.0f, exp2(_631 * _570)) * ((float)((bool)(!(_658 ^ or(((_531 & 126) == 66), (_574 == 52))))))) * _803) * _808;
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
    _869 = and((_112 != 29), and((_820 == 0.0f), and((_817 == 0.0f), and((_811 == 0.0f), (_814 == 0.0f)))));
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
    _903 = (float)((bool)(and(or(or(or((_574 == 40), or((_574 == 6), or((_574 == 107), ((uint)((int)(_574) + (int)(-12)) < (uint)9)))), or(or((_573 == 40), or((_573 == 6), or((_573 == 107), ((uint)((int)(_573) + (int)(-12)) < (uint)9)))), or(or((_571 == 40), or((_571 == 6), or((_571 == 107), ((uint)((int)(_571) + (int)(-12)) < (uint)9)))), or((_572 == 40), or((_572 == 6), or((_572 == 107), ((uint)((int)(_572) + (int)(-12)) < (uint)9))))))), _621), (_890 < 0.0001f))));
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
        if (or((_112 == 65), or(or((_112 == 107), (_112 == 96)), _1054))) {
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
        if (or((_112 == 65), or(or((_112 == 107), (_112 == 96)), _1054))) {
          _1062 = 0.0h;
        } else {
          _1062 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_850_1053) {
      if (or((_112 == 65), or(or((_112 == 107), (_112 == 96)), _1054))) {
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
      if ((uint)_112 > (uint)50) {
        if (!or(((_110.x & 125) == 105), ((uint)_112 < (uint)68))) {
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
    _1236 = select(or(or((_1227 < 0.0f), (_1227 > 1.0f)), or((_1228 < 0.0f), (_1228 > 1.0f))), 1.0f, 0.0f);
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
      if ((uint)_112 > (uint)50) {
        if (!or((_112 == 98), or(((_110.x & 125) == 105), ((uint)_112 < (uint)68)))) {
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
    _1361 = or(((uint)((int)(_112) + (int)(-97)) < (uint)2), _621);
    _1363 = _1224 * _1224;
    _1365 = (_1363 * select(_1361, 0.5f, 0.2f)) + 1.0f;
    _1368 = (int)(_112) + (int)(-51);
    _1369 = ((uint)_1368 < (uint)17);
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
      _1451 = ((uint)((int)(_1426) + (int)(-51)) < (uint)17);
      _1453 = ((uint)((uint)(_1280)) >> 8) & 127;
      _1455 = ((uint)((int)(_1453) + (int)(-51)) < (uint)17);
      _1457 = ((uint)((uint)(_1280)) >> 16) & 127;
      _1459 = ((uint)((int)(_1457) + (int)(-51)) < (uint)17);
      _1461 = ((uint)((uint)(_1280)) >> 24) & 127;
      _1463 = ((uint)((int)(_1461) + (int)(-51)) < (uint)17);
      _1476 = or((_1150 != 0), _1369);
      _1485 = (_112 == 6);
      _1507 = ((uint)((int)(_112) + (int)(-105)) < (uint)3);
      _1565 = (_1421 * ((float)((bool)(and(or(_658, and((_1426 != 52), ((_1280 & 126) != 66))), (!or((_1476 ^ or(((_1280 & 128) != 0), _1451)), or((_1485 ^ (_1426 == 6)), or((_1369 ^ _1451), (_1507 ^ or((_1426 == 107), ((uint)((int)(_1426) + (int)(-105)) < (uint)2))))))))))));
      _1566 = (_1422 * ((float)((bool)(and(or(_658, and((_1427 != 13312), ((_1280 & 32256) != 16896))), (!or((_1476 ^ or(((_1280 & 32768) != 0), _1455)), or((_1485 ^ (_1427 == 1536)), or((_1369 ^ _1455), (_1507 ^ or(((_1280 & 32000) == 26880), (_1427 == 27136))))))))))));
      _1567 = (_1423 * ((float)((bool)(and(or(_658, and((_1428 != 3407872), ((_1280 & 8257536) != 4325376))), (!or((_1476 ^ or(((_1280 & 8388608) != 0), _1459)), or((_1485 ^ (_1428 == 393216)), or((_1369 ^ _1459), (_1507 ^ or(((_1280 & 8192000) == 6881280), (_1428 == 6946816))))))))))));
      _1568 = (_1424 * ((float)((bool)(and(or(_658, and((_1429 != 872415232), ((_1280 & 2113929216) != 1107296256))), (!or((_1476 ^ or(((int)_1280 < (int)0), _1463)), or((_1485 ^ (_1429 == 100663296)), or((_1369 ^ _1463), (_1507 ^ or(((_1280 & 2097152000) == 1761607680), (_1429 == 1778384896))))))))))));
      _1569 = ((int)(uint)((int)(or(or((_1429 == 671088640), ((uint)((int)(_1461) + (int)(-12)) < (uint)9)), or(or((_1428 == 2621440), ((uint)((int)(_1457) + (int)(-12)) < (uint)9)), or(or((_1426 == 40), ((uint)((int)(_1426) + (int)(-12)) < (uint)9)), or((_1427 == 10240), ((uint)((int)(_1453) + (int)(-12)) < (uint)9))))))));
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
    _1674 = select(or(_657, or(_656, _1361)), 0.01f, 1.0f);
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
    _1943 = float(_1139);
    _1944 = float(_1140);
    _1945 = float(_1141);
    if ((_110.x & 123) == 51) {
      _1952 = saturate(((_1944 + _1943) + _1945) * 1.2f);  // [sem: expr_sat]
    } else {
      _1952 = 1.0f;  // [sem: expr_sat]
    }
    _1953 = float(_1136);
    _1959 = (0.7f / min(max(max(max(_1943, _1944), _1945), 0.01f), 0.7f)) * _1952;
    _1969 = (((_1959 * _1943) + -0.04f) * _1953) + 0.04f;
    _1970 = (((_1959 * _1944) + -0.04f) * _1953) + 0.04f;
    _1971 = (((_1959 * _1945) + -0.04f) * _1953) + 0.04f;
    _1972 = select(_1109, 1.0f, ((((float(_1023.y) * _913) + (float(_1016.y) * _912)) + (float(_1031.y) * _914)) + (float(_1039.y) * _915)));
    if (!_1109) {
      // [sem: expr_sat]
      _1980 = saturate((((1.0f - (float(_1016.x) * _912)) - (float(_1023.x) * _913)) - (float(_1031.x) * _914)) - (float(_1039.x) * _915));
    } else {
      _1980 = 1.0f;  // [sem: expr_sat]
    }
    if (!or((_202 == 96), (_112 == 98))) {
      if ((uint)((int)(_112) + (int)(-105)) < (uint)2) {
        _1992 = _180;
        _1999 = (half)(select(or((_112 == 65), or((_112 == 107), _1992)), 0.0f, _1136));
      } else {
        if (!((uint)((int)(_112) + (int)(-11)) < (uint)9)) {
          _1992 = false;
          _1999 = (half)(select(or((_112 == 65), or((_112 == 107), _1992)), 0.0f, _1136));
        } else {
          _1999 = 0.0h;
        }
      }
    } else {
      _1999 = 0.0h;
    }
    _2000 = float(_1137);
    _2001 = max(0.1f, _2000);
    _2005 = (_1105 * _1105) + (_1103 * _1103);
    [branch]
    if (_1137 < 0.099975586h) {
      _2017 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x);
    } else {
      _2017 = min(1000.0f, (sqrt(_2005 + (_1104 * _1104)) * 2.0f));
    }
    _2020 = _nearFarProj.x;
    _2021 = _2020 / (_2017 + _116);
    _2023 = _projToPrevProj[0].x;
    _2024 = _projToPrevProj[1].x;
    _2025 = _projToPrevProj[3].x;
    _2027 = _projToPrevProj[0].y;
    _2028 = _projToPrevProj[1].y;
    _2029 = _projToPrevProj[3].y;
    _2031 = _projToPrevProj[0].z;
    _2032 = _projToPrevProj[1].z;
    _2033 = _projToPrevProj[3].z;
    _2035 = _projToPrevProj[0].w;
    _2036 = _projToPrevProj[1].w;
    _2037 = _projToPrevProj[3].w;
    _2039 = mad(_2027, _1066, (_2023 * _1064));
    _2043 = mad(_2028, _1066, (_2024 * _1064));
    _2047 = mad(_2029, _1066, (_2025 * _1064));
    _2049 = mad(_2033, _2021, _2047) + _2037;
    _2057 = mad(_2033, _107.x, _2047) + _2037;
    _2058 = (mad(_2031, _107.x, _2039) + _2035) / _2057;
    _2059 = (mad(_2032, _107.x, _2043) + _2036) / _2057;
    _2060 = _2058 - _1064;
    _2061 = _2059 - _1066;
    _2062 = ((mad(_2031, _2021, _2039) + _2035) / _2049) - _2058;
    _2063 = ((mad(_2032, _2021, _2043) + _2036) / _2049) - _2059;
    _2070 = _renderParams.y;
    _2074 = select(or(_306, or(_203, (_2070 > 0.0f))), 1.0f, _1972);
    _2075 = _2074 * ((((_976.x * _913) + (_969.x * _912)) + (_986.x * _914)) + (_996.x * _915));
    _2076 = _2074 * ((((_976.y * _913) + (_969.y * _912)) + (_986.y * _914)) + (_996.y * _915));
    _2077 = _2074 * ((((_976.z * _913) + (_969.z * _912)) + (_986.z * _914)) + (_996.z * _915));
    _2078 = float(_1999);
    _2080 = _cavityParams.y;
    _2083 = min(max((_2080 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2109 = saturate(saturate(1.0f - (((_2078 * _116) / max(0.001f, _1149)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2083 * 0.075f)) + max(0.02f, _2000)) + (saturate(_116 * 0.025f) * 0.1f)) * min(max((_116 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2078) * 0.75f)));
    if (_112 == 64) {
      _2118 = ((saturate(_116 * 0.25f) * (_2109 + -0.39990234f)) + 0.39990234f);
    } else {
      _2118 = _2109;
    }
    _2120 = (_2083 * 16.0f) + 16.0f;
    _2126 = select((_2083 > 1.0f), 0.0f, saturate((1.0f / _2120) * (_116 - _2120)));
    _2127 = (_112 == 105);
    if (_2127) {
      _2135 = 1.0f;
      _2139 = select((_112 == 65), 0.0f, _2135);
    } else {
      if (!_1109) {
        _2135 = select((_112 == 107), 1.0f, ((_2126 + _2118) - (_2126 * _2118)));
        _2139 = select((_112 == 65), 0.0f, _2135);
      } else {
        _2139 = 0.0f;
      }
    }
    _2141 = _lightingParams.y;
    _2145 = saturate(_116 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2149 = saturate(1.0f - (select((_2141 == 0.0f), 0.0f, _2139) * _2145)) * saturate(sqrt((_2063 * _2063) + (_2062 * _2062)));
    bool __defer_2138_2157 = false;
    if ((uint)_112 > (uint)50) {
      if (!or(((uint)_112 > (uint)67), (!_658))) {
        __defer_2138_2157 = true;
      } else {
        _2160 = _2001;
      }
    } else {
      if (_656) {
        __defer_2138_2157 = true;
      } else {
        _2160 = _2001;
      }
    }
    if (__defer_2138_2157) {
      _2160 = max(0.9f, _2001);
    }
    _2161 = _2160 * _2160;
    _2162 = _2161 * _2161;
    _2175 = (((_2162 * _1647) - _1647) * _1647) + 1.0f;
    _2176 = (((_2162 * _1671) - _1671) * _1671) + 1.0f;
    _2177 = (((_2162 * _1623) - _1623) * _1623) + 1.0f;
    _2178 = (((_2162 * _1599) - _1599) * _1599) + 1.0f;
    _2195 = select(_306, 1.0f, saturate((_2162 / (_2175 * _2175)) * _1647));
    _2196 = select(_306, 1.0f, saturate((_2162 / (_2176 * _2176)) * _1671));
    _2197 = select(_306, 1.0f, saturate((_2162 / (_2177 * _2177)) * _1623));
    _2198 = select(_306, 1.0f, saturate((_2162 / (_2178 * _2178)) * _1599));
    _2218 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1751, _1744, 0))).x) * saturate(_1701)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1246, _1744, 0))).x) * saturate(_1699))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1751, _1247, 0))).x) * saturate(_1703))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1246, _1247, 0))).x) * saturate(_1705));
    _2234 = exp2(log2(saturate(max(((1.0f - _2001) * 0.75f), (1.0f - _1149)))) * 0.1f);
    _2236 = (_2001 * _2001) + 1.001f;
    _2252 = select(_306, 1.0f, saturate((_1794 * _1794) * exp2(((((_2149 * 40.0f) * ((_2234 + _2236) / (_2236 - _2234))) + 1.0f) * 0.5f) * log2(saturate(_2001 * 1.5f)))));
    if (or(((uint)((int)(_112) + (int)(-12)) < (uint)9), or((_112 == 40), (_1569 != 0)))) {
      _2266 = ((saturate(_116 * 0.005f) * (_2252 + -1.0f)) + 1.0f);
      _2267 = false;
      _2268 = max(0.25f, _2218);
    } else {
      _2266 = _2252;
      _2267 = true;
      _2268 = _2218;
    }
    _2269 = _1221 - _2060;
    _2270 = _1222 - _2061;
    if (or(_1369, and(_1171, _2267))) {
      _2283 = (31.0f - (saturate(sqrt((_2270 * _2270) + (_2269 * _2269)) * 200.0f) * 24.0f));
    } else {
      _2283 = 63.0f;
    }
    _2288 = (_2001 * 3.0f) * saturate(1.0f - (_2149 * 20.0f));
    if (_1369) {
      _2292 = max(3.0f, _2288);
    } else {
      _2292 = _2288;
    }
    _2302 = _renderParams.z;
    if (_2302 > 0.0f) {
      _2309 = saturate((_2149 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2309 = 0.0f;  // [sem: expr_sat]
    }
    _2310 = max(max(saturate(_1743), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2292, ((_2268 * _2266) * _2283)) + 1.0f)))))), _2309);
    [branch]
    if (_1109) {
      _2317 = _bufferSizeAndInvSize.x;
      _2318 = _bufferSizeAndInvSize.y;
      _2321 = (_2317 * ((_2060 * 0.5f) + _104)) + -0.5f;
      _2322 = (_2318 * (_105 - (_2061 * 0.5f))) + -0.5f;
      _2325 = (int)(floor(_2321));
      _2326 = (int)(floor(_2322));
      _2327 = (float)((int)(_2325));
      _2328 = (float)((int)(_2326));
      _2329 = _2321 - _2327;
      _2330 = _2322 - _2328;
      _2331 = 1.0f - _2329;
      _2332 = 1.0f - _2330;
      _2333 = _2332 * _2331;
      _2334 = _2332 * _2329;
      _2335 = _2331 * _2330;
      _2336 = _2330 * _2329;
      [branch]
      if (_306) {
        _2339 = _bufferSizeAndInvSize.w;
        _2342 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2358 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2327 + 0.5f) * _2342), ((_2328 + 0.5f) * _2339)));
        _2365 = mad(_2358.w, 16777216, mad(_2358.z, 65536, mad(_2358.y, 256, _2358.x)));
        // [sem: expr_sat]
        _2394 = saturate(((float)((bool)(and(((uint)(_2365 & 24) > (uint)23), ((_2365 & 127) != 24))))) * saturate((_2195 * _1565) * _2335));
        // [sem: expr_sat]
        _2395 = saturate(((float)((bool)(and(((uint)(_2365 & 6144) > (uint)5888), ((_2365 & 32512) != 6144))))) * saturate((_2196 * _1566) * _2336));
        // [sem: expr_sat]
        _2396 = saturate(((float)((bool)(and(((uint)(_2365 & 1572864) > (uint)1507328), ((_2365 & 8323072) != 1572864))))) * saturate((_2197 * _1567) * _2334));
        // [sem: expr_sat]
        _2397 = saturate(((float)((bool)(and(((uint)(_2365 & 402653184) > (uint)385875968), ((_2365 & 2130706432) != 402653184))))) * saturate((_2198 * _1568) * _2333));
        _2421 = max(saturate(min(max(((_1138 / ((_624 * 0.005f) + 1.0f)) + (_2149 * 500.0f)), 0.03125f), 0.5f) + _2310), saturate(1.0f - dot(float4(_2394, _2395, _2396, _2397), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2422 = _2325;
        _2423 = _2326;
        _2424 = _2394;  // [sem: expr_sat]
        _2425 = _2395;  // [sem: expr_sat]
        _2426 = _2396;  // [sem: expr_sat]
        _2427 = _2397;  // [sem: expr_sat]
      } else {
        _2421 = (saturate((sqrt((_2061 * _2061) + (_2060 * _2060)) * 50.0f) + 0.125f) * 0.875f);
        _2422 = _2325;
        _2423 = _2326;
        _2424 = _2335;  // [sem: expr_sat]
        _2425 = _2336;  // [sem: expr_sat]
        _2426 = _2334;  // [sem: expr_sat]
        _2427 = _2333;  // [sem: expr_sat]
      }
    } else {
      _2421 = _2310;
      _2422 = _1246;
      _2423 = _1247;
      _2424 = saturate(_2195 * _1699);  // [sem: expr_sat]
      _2425 = saturate(_2196 * _1701);  // [sem: expr_sat]
      _2426 = saturate(_2197 * _1703);  // [sem: expr_sat]
      _2427 = saturate(_2198 * _1705);  // [sem: expr_sat]
    }
    _2428 = (uint)((uint)(_2423)) + (uint)(1);
    _2430 = __3__36__0__0__g_specularResultPrev.Load(int3(_2422, _2428, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2436 = ((float)((bool)(!(_1109 ^ ((half)(_2430.w) < 0.0h))))) * _2424;
    _2437 = (uint)((uint)(_2422)) + (uint)(1);
    _2438 = __3__36__0__0__g_specularResultPrev.Load(int3(_2437, _2428, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2444 = ((float)((bool)(!(_1109 ^ ((half)(_2438.w) < 0.0h))))) * _2425;
    _2445 = __3__36__0__0__g_specularResultPrev.Load(int3(_2437, _2423, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2451 = ((float)((bool)(!(_1109 ^ ((half)(_2445.w) < 0.0h))))) * _2426;
    _2452 = __3__36__0__0__g_specularResultPrev.Load(int3(_2422, _2423, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2458 = ((float)((bool)(!(_1109 ^ ((half)(_2452.w) < 0.0h))))) * _2427;
    _2527 = 1.0f / max(((_2145 * 0.000999f) + 1e-06f), dot(float4(_2436, _2444, _2451, _2458), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2529 = -0.0f - (min(0.0f, (-0.0f - ((((_2436 * float(_2430.x)) + (_2444 * float(_2438.x))) + (_2451 * float(_2445.x))) + (_2458 * float(_2452.x))))) * _2527);
    _2531 = -0.0f - (min(0.0f, (-0.0f - ((((_2436 * float(_2430.y)) + (_2444 * float(_2438.y))) + (_2451 * float(_2445.y))) + (_2458 * float(_2452.y))))) * _2527);
    _2533 = -0.0f - (min(0.0f, (-0.0f - ((((_2436 * float(_2430.z)) + (_2444 * float(_2438.z))) + (_2451 * float(_2445.z))) + (_2458 * float(_2452.z))))) * _2527);
    _2534 = _2527 * min(0.0f, (-0.0f - ((((_2436 * float(_2430.w)) + (_2444 * float(_2438.w))) + (_2451 * float(_2445.w))) + (_2458 * float(_2452.w)))));
    _2543 = max(_2421, select(_1369, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1972) - _1980) * 2.0f))) * 0.25f)));
    if (_2070 == 0.0f) {
      _2546 = dot(float3(_2529, _2531, _2533), float3(0.212671f, 0.71516f, 0.072169f));
      _2547 = dot(float3(_2075, _2076, _2077), float3(0.212671f, 0.71516f, 0.072169f));
      _2549 = 1.0f / max(1e-06f, _2547);
      _2556 = ((min(_2546, _1805.z) / max(1e-09f, _2546)) * _1810) + saturate(1.0f - _1810);
      _2588 = max(max(max(_2543, ((_1810 * 0.5f) * saturate((((_2000 * 1000.0f) * _2149) * ((float(1.0h / ((half)(8.0h - ((half)(_1137 * 7.0h))))) * _1805.z) - _2546)) / max(1e-06f, _1805.z)))), (saturate(((_2546 - _2547) * _2149) * _2549) * 0.875f)), (saturate((_2546 - (_2547 * 4.0f)) * _2549) * 0.25f));
      _2589 = (_2556 * _2529);
      _2590 = (_2556 * _2531);
      _2591 = (_2556 * _2533);
    } else {
      _2588 = _2543;
      _2589 = _2529;
      _2590 = _2531;
      _2591 = _2533;
    }
    _2594 = _temporalReprojectionParams.w;
    _2596 = _environmentLightingHistory[1].w;
    _2599 = saturate(max(min(0.875f, _2588), (_2596 + _2594)));  // [sem: expr_sat]
    _2600 = _2589 * _1876;
    _2601 = _2590 * _1876;
    _2602 = _2591 * _1876;
    _2615 = ((max(0.001f, _1980) + _2534) * _2599) - _2534;
    _2625 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2599 * (_2075 - _2600)) + _2600))));
    _2626 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2599 * (_2076 - _2601)) + _2601))));
    _2627 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2599 * (_2077 - _2602)) + _2602))));
    __3__38__0__1__g_specularResultUAV[int2(_94, _96)] = float4((half)(half(_2625)), (half)(half(_2626)), (half)(half(_2627)), (half)(half(select(_1109, (-0.0f - _2615), _2615))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_94, _96)] = saturate((_2268 * 0.984375f) + 0.015625f);
    _2639 = select(_1109, 0.0f, _2615);
    _2644 = float(half(lerp(_2639, 1.0f, _2000)));
    _2645 = (_202 == 64);
    _2647 = ((int)(uint)(_181)) ^ 1;
    if ((_2647 & ((int)(uint)(_2645))) == 0) {
      _2663 = saturate(exp2((_2644 * _2644) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2653 = _cavityParams.z;
      _2663 = select((_2653 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2665 = _cavityParams.x;
    _2666 = (_2665 == 0.0f);
    _2667 = select(_2666, 1.0f, _2663);
    if (_2645) {
      _2673 = (_2667 * _1969);
      _2674 = (_2667 * _1970);
      _2675 = (_2667 * _1971);
    } else {
      _2673 = _1969;
      _2674 = _1970;
      _2675 = _1971;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2680 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1149), (1.0f - _2644)), 0.0f);
    _2691 = select(or(_2645, _1109), 1.0f, _2667) * _1875;
    if ((uint)_1368 > (uint)16) {
      if (and((_112 != 7), (!or((_112 == 6), or((_202 == 106), or(((uint)((int)(_112) + (int)(-27)) < (uint)2), or((_112 == 26), or(_1109, _2127)))))))) {
        _2722 = exp2(log2(_2639) * (saturate(_116 * 0.03125f) + 1.0f));
        _2724 = _viewPos.x;
        _2725 = _viewPos.y;
        _2726 = _viewPos.z;
        _2731 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2716;
        if (or((_112 == 15), or((_202 == 12), ((_110.x & 124) == 16)))) {
          _2750 = false;
          _2751 = true;
          __branch_chain_2716 = true;
        } else {
          if (!((uint)_112 > (uint)10)) {
            _2750 = true;
            _2751 = _2127;
            __branch_chain_2716 = true;
          } else {
            if ((uint)_112 < (uint)20) {
              _2750 = false;
              _2751 = _2127;
              __branch_chain_2716 = true;
            } else {
              if (!(_112 == 97)) {
                _2750 = (_112 != 107);
                _2751 = _2127;
                __branch_chain_2716 = true;
              } else {
                _2948 = _1953;
                _2949 = _2000;
                _2950 = _1943;
                _2951 = _1944;
                _2952 = _1945;
                __branch_chain_2716 = false;
              }
            }
          }
        }
        if (__branch_chain_2716) {
          if (_2731.w < 1.0f) {
            _2755 = _weatherCheckFlag;
            if ((_2755 & 5) == 5) {
              if (_2731.y < 1.0f) {
                _2761 = (_112 == 36);
                if (!_2761) {
                  _2764 = _climateTextureSize.x;
                  _2765 = _climateTextureSize.y;
                  _2771 = _climateTextureOnePixelMeter.x;
                  _2772 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2783 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2764) >> 1))) + ((_2724 + _1103) / _2771)) / ((float)((int)(_2764)))), (1.0f - ((((float)((int)((int)(_2765) >> 1))) + ((_2726 + _1105) / _2772)) / ((float)((int)(_2765)))))), 0.0f);
                  _2789 = _2783.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2790 = _2783.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2791 = _2783.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2792 = _2783.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2789 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2790 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2791 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2792 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2794 = _paramGlobalSand.x;
                _2796 = _paramGlobalSand.y;
                _2799 = 1.0f - saturate(((_2725 + _1104) - _2794) / _2796);
                if (!(_2799 <= 0.0f)) {
                  _2802 = saturate(_2722);  // [sem: _2722_sat]
                  _2815 = ((_2790 * 0.33951f) + (_2789 * 0.61312f)) + (_2791 * 0.04737f);
                  _2816 = ((_2790 * 0.91636f) + (_2789 * 0.0702f)) + (_2791 * 0.01345f);
                  _2817 = ((_2790 * 0.10958f) + (_2789 * 0.02062f)) + (_2791 * 0.8698f);
                  _2822 = select(_2751, 1.0f, ((float)((bool)(saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2824 = _enableSandAO;
                  bool __defer_2801_2857 = false;
                  if (_2824 == 1) {
                    _2827 = 1.0f - _2731.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2761) {
                      _2858 = ((((_2827 * 10.0f) * _2792) * _2799) * _2802);
                      __defer_2801_2857 = true;
                    } else {
                      _2838 = saturate(_2792 + -0.5f);  // [sem: expr_sat]
                      _2861 = _2815;
                      _2862 = _2816;
                      _2863 = _2817;
                      // [sem: _2858_sat]
                      _2864 = ((((_2838 * 2.0f) * max((_2822 * _2731.x), min((_2802 * ((_2731.x * 7.0f) + 3.0f)), (_2838 * 40.0f)))) + (((_2827 * 10.0f) * _2802) * saturate((0.5f - _2792) * 2.0f))) * _2799);
                    }
                  } else {
                    _2856 = ((_2799 * _2792) * _2731.x) * _2822;
                    if (_2761) {
                      _2858 = _2856;
                      __defer_2801_2857 = true;
                    } else {
                      _2861 = _2815;
                      _2862 = _2816;
                      _2863 = _2817;
                      _2864 = _2856;  // [sem: _2858_sat]
                    }
                  }
                  if (__defer_2801_2857) {
                    _2861 = _2815;
                    _2862 = _2816;
                    _2863 = _2817;
                    _2864 = saturate(_2858);  // [sem: _2858_sat]
                  }
                } else {
                  _2861 = 0.0f;
                  _2862 = 0.0f;
                  _2863 = 0.0f;
                  _2864 = 0.0f;  // [sem: _2858_sat]
                }
                _2868 = ((1.0f - _2731.w) * (1.0f - _2731.y)) * _2864;
                _2869 = (_2868 > 0.0001f);
                if (_2869) {
                  if (_2751) {
                    _2872 = saturate(_2868);  // [sem: _2868_sat]
                    _2899 = (((sqrt(_2861 * _1943) - _1943) * _2872) + _1943);
                    _2900 = (((sqrt(_2862 * _1944) - _1944) * _2872) + _1944);
                    _2901 = (((sqrt(_2863 * _1945) - _1945) * _2872) + _1945);
                  } else {
                    _2899 = ((_2868 * (_2861 - _1943)) + _1943);
                    _2900 = ((_2868 * (_2862 - _1944)) + _1944);
                    _2901 = ((_2868 * (_2863 - _1945)) + _1945);
                  }
                } else {
                  _2899 = _1943;
                  _2900 = _1944;
                  _2901 = _1945;
                }
                if (and(_2761, _2869)) {
                  if (_2751) {
                    _2916 = (((sqrt(_2000 * 0.25f) - _2000) * saturate(_2868)) + _2000);
                    _2917 = _2899;
                    _2918 = _2900;
                    _2919 = _2901;
                  } else {
                    _2916 = ((_2868 * (0.25f - _2000)) + _2000);
                    _2917 = _2899;
                    _2918 = _2900;
                    _2919 = _2901;
                  }
                } else {
                  _2916 = _2000;
                  _2917 = _2899;
                  _2918 = _2900;
                  _2919 = _2901;
                }
              } else {
                _2916 = _2000;
                _2917 = _1943;
                _2918 = _1944;
                _2919 = _1945;
              }
              _2920 = saturate(_2917);  // [sem: _2917_sat]
              _2921 = saturate(_2918);  // [sem: _2918_sat]
              _2922 = saturate(_2919);  // [sem: _2919_sat]
              _2927 = (_2916 * (1.0f - _2722)) + _2722;
              _2930 = ((_2916 - _2927) * _2731.y) + _2927;
              _2937 = (((_2722 * _2722) * _2731.z) * ((float)((bool)(_2750)))) * saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f)));
              _2938 = _2937 * -0.5f;
              _2948 = (_1953 - (_2722 * _1953));
              _2949 = (_2930 - (_2937 * _2930));
              _2950 = ((_2938 * _2920) + _2920);
              _2951 = ((_2938 * _2921) + _2921);
              _2952 = ((_2938 * _2922) + _2922);
            } else {
              _2948 = _1953;
              _2949 = _2000;
              _2950 = _1943;
              _2951 = _1944;
              _2952 = _1945;
            }
          } else {
            _2948 = _1953;
            _2949 = _2000;
            _2950 = _1943;
            _2951 = _1944;
            _2952 = _1945;
          }
        }
        _2959 = (half)(half(_2948));
        _2960 = (half)(half(_2949));
        _2961 = (half)(half(_2950));
        _2962 = (half)(half(_2951));
        _2963 = (half)(half(_2952));
        _2964 = _2722;
      } else {
        _2959 = _1136;
        _2960 = _1137;
        _2961 = _1139;
        _2962 = _1140;
        _2963 = _1141;
        _2964 = _2639;
      }
    } else {
      _2959 = _1136;
      _2960 = _1137;
      _2961 = _1139;
      _2962 = _1140;
      _2963 = _1141;
      _2964 = _2639;
    }
    _2966 = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2970 = float(_2966.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2971 = float(_2966.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2972 = float(_2966.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1109) {
      _2975 = __3__36__0__0__g_sceneNormal.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2991 = min(1.0f, ((((float)((uint)((uint)(_2975.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2992 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2975.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2993 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2975.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2995 = rsqrt(dot(float3(_2991, _2992, _2993), float3(_2991, _2992, _2993)));  // [sem: invLength]
      _3003 = (half)(half(_2995 * _2991));
      _3004 = (half)(half(_2995 * _2992));
      _3005 = (half)(half(_2995 * _2993));
    } else {
      _3003 = _278;
      _3004 = _279;
      _3005 = _280;
    }
    _3007 = _sunDirection.y;
    _3008 = (_3007 > 0.0f);
    bool __branch_chain_3002;
    if (_3008) {
      __branch_chain_3002 = true;
    } else {
      _3011 = _moonDirection.y;
      if (_3007 > _3011) {
        __branch_chain_3002 = true;
      } else {
        __branch_chain_3002 = false;
      }
    }
    if (__branch_chain_3002) {
      _3014 = _sunDirection.x;
      _3015 = _sunDirection.z;
      _3020 = _3014;
      _3021 = _3007;
      _3022 = _3015;
    } else {
      _3017 = _moonDirection.x;
      _3018 = _moonDirection.z;
      _3020 = _3017;
      _3021 = _3011;
      _3022 = _3018;
    }
    bool __defer_3019_3027 = false;
    if (_3008) {
      __defer_3019_3027 = true;
    } else {
      _3025 = _moonDirection.y;
      if (_3007 > _3025) {
        __defer_3019_3027 = true;
      } else {
        _3063 = _precomputedAmbient7.w;
        _3065 = _underwaterLightExtinction;
        if (!(_3065 == 0.0f)) {
          _3069 = _atmosphereSeaBaseline;
          _3071 = _viewPos.y;
          _3072 = _underwaterExtinctionStartDepth;
          _3075 = _underwaterExtinctionEndDepth;
          _3080 = saturate(((_3069 - _3072) - _3071) / (_3075 - _3072));  // [sem: expr_sat]
        } else {
          _3080 = 0.0f;  // [sem: expr_sat]
        }
        _3082 = _underwatertExtinctionScale.x;
        _3087 = _exposure0.x;
        _3089 = _inverseExposureBoostMax;
        _3095 = _moonDirection.x;
        _3096 = _moonDirection.z;
        _3097 = _sunDirection.x;
        _3098 = _sunDirection.z;
        _3104 = ((exp2(((-0.0f - ((_3065 * _3080) * _3082)) / min(_3089, max(1.0f, _3087))) * 1.442695f) * _3063) * (0.5f - (dot(float3(_3097, _3007, _3098), float3(_3095, _3025, _3096)) * 0.5f)));
      }
    }
    if (__defer_3019_3027) {
      _3029 = _precomputedAmbient7.y;
      _3031 = _underwaterLightExtinction;
      if (!(_3031 == 0.0f)) {
        _3035 = _atmosphereSeaBaseline;
        _3037 = _viewPos.y;
        _3038 = _underwaterExtinctionStartDepth;
        _3041 = _underwaterExtinctionEndDepth;
        _3046 = saturate(((_3035 - _3038) - _3037) / (_3041 - _3038));  // [sem: expr_sat]
      } else {
        _3046 = 0.0f;  // [sem: expr_sat]
      }
      _3048 = _underwatertExtinctionScale.x;
      _3053 = _exposure0.x;
      _3055 = _inverseExposureBoostMax;
      _3104 = (exp2(((-0.0f - ((_3031 * _3046) * _3048)) / min(_3055, max(1.0f, _3053))) * 1.442695f) * _3029);
    }
    _3106 = _earthRadius;
    _3108 = _viewPos.x;
    _3109 = _viewPos.y;
    _3110 = _viewPos.z;
    _3111 = _3108 + _1103;
    _3113 = (_3106 + _1104) + _3109;
    _3114 = _3110 + _1105;
    _3120 = sqrt(((_3111 * _3111) + (_3113 * _3113)) + (_3114 * _3114));
    _3125 = dot(float3((_3111 / _3120), (_3113 / _3120), (_3114 / _3120)), float3(_3020, _3021, _3022));
    _3127 = _atmosphereThickness;
    _3131 = min(max(((_3120 - _3106) / _3127), 16.0f), (_3127 + -16.0f));
    _3139 = max(_3131, 0.0f);
    _3146 = (-0.0f - sqrt((_3139 + (_3106 * 2.0f)) * _3139)) / (_3139 + _3106);
    if (_3125 > _3146) {
      _3169 = ((exp2(log2(saturate((_3125 - _3146) / (1.0f - _3146))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3169 = ((exp2(log2(saturate((_3146 - _3125) / (_3146 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3173 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3131 + -16.0f) / (_3127 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3169), 0.0f);
    _3177 = _rayleighScatteringColor;
    _3190 = _mieAerosolDensity;
    _3191 = _mieAerosolAbsorption;
    _3195 = ((_3173.y * 2e-05f) * _3190) * (_3191 + 1.0f);
    _3197 = _ozoneRatio;
    _3213 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3177)) >> 16) & 255)))) * 1.9607843e-07f) + (_3197 * 2.0556001e-06f)) * _3173.x) + _3195) * -1.442695f);
    _3214 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3177)) >> 8) & 255)))) * 1.9607843e-07f) + (_3197 * 4.9788005e-06f)) * _3173.x) + _3195) * -1.442695f);
    _3215 = exp2(((((_3197 * 2.1360002e-07f) + (((float)((uint)((uint)(_3177 & 255)))) * 1.9607843e-07f)) * _3173.x) + _3195) * -1.442695f);
    _3231 = sqrt(_2005);
    _3233 = _cloudAltitude;
    _3239 = (_3233 - (max(((_3231 * _3231) + -400000.0f), 0.0f) * 1e-06f)) - _3109;
    _3247 = _cloudThickness;
    _3251 = (_3247 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3021 > 0.0f))) - (int)((int)(uint)((int)(_3021 < 0.0f)))))) * 0.5f))) + _3239;
    if (_1104 < _3239) {
      _3254 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3020, _3021, _3022));
      _3260 = select((abs(_3254) < 1e-08f), 1e+08f, ((_3251 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1103, _1104, _1105))) / _3254));
      _3266 = ((_3260 * _3020) + _1103);
      _3267 = _3251;
      _3268 = ((_3260 * _3022) + _1105);
    } else {
      _3266 = _1103;
      _3267 = _1104;
      _3268 = _1105;
    }
    _3279 = _cloudScatteringCoefficient;
    _3280 = _distanceScale;
    _3288 = saturate(abs(_3021) * 4.0f);  // [sem: expr_sat]
    _3290 = (_3288 * _3288) * exp2(((_3280 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3266 * 5e-05f) + 0.5f), ((_3267 - _3239) / _3247), ((_3268 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3279 / _3280));
    _3297 = ((1.0f - _3290) * saturate(((_1104 - _3247) - _3239) * 0.1f)) + _3290;
    _3298 = _3297 * (((_3214 * 0.33951f) + (_3213 * 0.61312f)) + (_3215 * 0.04737f));
    _3299 = _3297 * (((_3214 * 0.91636f) + (_3213 * 0.0702f)) + (_3215 * 0.01345f));
    _3300 = _3297 * (((_3214 * 0.10958f) + (_3213 * 0.02062f)) + (_3215 * 0.8698f));
    _3317 = _lightingParams.x;
    if (!(_610) || !(or(((uint)_112 < (uint)20), (_112 == 107)))) {
      _3325 = (_112 == 20);
    } else {
      _3325 = true;
    }
    if (_112 == 19) {
      _3334 = true;
      _3337 = _3334;
      _3338 = (_112 == 106);
    } else {
      _3328 = (_112 == 107);
      if (!or((_202 == 26), or(_2127, (_112 == 28)))) {
        _3334 = _3328;
        _3337 = _3334;
        _3338 = (_112 == 106);
      } else {
        _3337 = _3328;
        _3338 = true;
      }
    }
    _3339 = float(_3003);
    _3340 = float(_3004);
    _3341 = float(_3005);
    if (_112 == 97) {
      _3352 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_94, _96, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3352 = _112;
    }
    _3355 = (_3352 == 40);
    _3359 = float(saturate(_200));
    _3360 = _3359 * _3359;
    _3361 = _3360 * _3360;
    _3362 = _3361 * _3361;
    _3364 = _bufferSizeAndInvSize.z;
    _3365 = _bufferSizeAndInvSize.w;
    _3373 = ((_3362 * _3362) * select(or(or(_306, or(_3337, _3338)), _3355), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3364 * _99), (_3365 * _100)), 0.0f))).y);
    _3378 = _3339 - (_3373 * _3339);
    _3379 = (_3373 * (1.0f - _3340)) + _3340;
    _3380 = _3341 - (_3373 * _3341);
    _3382 = rsqrt(dot(float3(_3378, _3379, _3380), float3(_3378, _3379, _3380)));  // [sem: invLength]
    _3383 = _3378 * _3382;
    _3384 = _3379 * _3382;
    _3385 = _3380 * _3382;
    bool __branch_chain_3351;
    if (_3008) {
      __branch_chain_3351 = true;
    } else {
      _3388 = _moonDirection.y;
      if (_3007 > _3388) {
        __branch_chain_3351 = true;
      } else {
        __branch_chain_3351 = false;
      }
    }
    if (__branch_chain_3351) {
      _3391 = _sunDirection.x;
      _3392 = _sunDirection.z;
      _3397 = _3391;
      _3398 = _3007;
      _3399 = _3392;
    } else {
      _3394 = _moonDirection.x;
      _3395 = _moonDirection.z;
      _3397 = _3394;
      _3398 = _3388;
      _3399 = _3395;
    }
    _3400 = _3317 * _3104;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3298/_3299/_3300 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3401 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3298 * _3400) : ((((_3298 * 0.61312f) + (_3299 * 0.33951f)) + (_3300 * 0.04737f)) * _3400);
    _3402 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3299 * _3400) : ((((_3298 * 0.0702f) + (_3299 * 0.91636f)) + (_3300 * 0.01345f)) * _3400);
    _3403 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3300 * _3400) : ((((_3298 * 0.02062f) + (_3299 * 0.10958f)) + (_3300 * 0.8698f)) * _3400);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3404 = _3397 - _1142;
    _3405 = _3398 - _1144;
    _3406 = _3399 - _1146;
    _3408 = rsqrt(dot(float3(_3404, _3405, _3406), float3(_3404, _3405, _3406)));  // [sem: invLength]
    _3409 = _3408 * _3404;
    _3410 = _3408 * _3405;
    _3411 = _3408 * _3406;
    _3412 = dot(float3(_3339, _3340, _3341), float3(_3397, _3398, _3399));
    _3413 = dot(float3(_3383, _3384, _3385), float3(_3397, _3398, _3399));
    _3415 = saturate(dot(float3(_3383, _3384, _3385), float3(_1143, _1145, _1147)));  // [sem: expr_sat]
    _3417 = saturate(dot(float3(_3383, _3384, _3385), float3(_3409, _3410, _3411)));  // [sem: expr_sat]
    _3420 = saturate(dot(float3(_3397, _3398, _3399), float3(_3409, _3410, _3411)));  // [sem: expr_sat]
    _3422 = float(max(0.010002136h, _2960));
    _3423 = saturate(_3412);  // [sem: _3412_sat]
    _3424 = _3422 * _3422;
    _3425 = _3424 * _3424;
    _3426 = 1.0f - _3425;
    _3427 = 1.0f - _3420;
    _3428 = _3427 * _3427;
    _3431 = ((_3428 * _3428) * _3427) + _3420;
    _3432 = 1.0f - _3423;
    _3433 = _3432 * _3432;
    _3438 = 1.0f - _3415;
    _3439 = _3438 * _3438;
    // [sem: expr_sat]
    _3467 = saturate((_3423 * 0.31830987f) * ((((((1.0f - ((_3433 * _3433) * (_3432 * 0.75f))) * (1.0f - ((_3439 * _3439) * (_3438 * 0.75f)))) - _3431) * saturate((_3426 * 2.2f) + -0.5f)) + _3431) + ((exp2(-0.0f - (max(((_3426 * 73.2f) + -21.2f), 8.9f) * sqrt(_3417))) * _3420) * ((((_3426 * 34.5f) + -59.0f) * _3426) + 24.5f))));
    _3468 = _3352 & 126;
    bool __branch_chain_3396;
    if (or((_3352 == 98), (_3468 == 96))) {
      _3479 = true;
      __branch_chain_3396 = true;
    } else {
      if ((uint)((int)(_3352) + (int)(-105)) < (uint)2) {
        _3479 = _180;
        __branch_chain_3396 = true;
      } else {
        if (!((uint)((int)(_3352) + (int)(-11)) < (uint)9)) {
          _3479 = false;
          __branch_chain_3396 = true;
        } else {
          __branch_chain_3396 = false;
        }
      }
    }
    if (__branch_chain_3396) {
      if (or((_3352 == 65), or((_3352 == 107), _3479))) {
        _3487 = 0.0f;
      } else {
        _3487 = float(_2959);
      }
    } else {
      _3487 = 0.0f;
    }
    _3489 = ((_3352 & 123) == 51);
    _3490 = float(_2961);
    _3491 = float(_2962);
    _3492 = float(_2963);
    if (_3489) {
      _3499 = saturate(((_3491 + _3490) + _3492) * 1.2f);  // [sem: expr_sat]
    } else {
      _3499 = 1.0f;  // [sem: expr_sat]
    }
    _3505 = (0.7f / min(max(max(max(_3490, _3491), _3492), 0.01f), 0.7f)) * _3499;
    _3515 = (((_3505 * _3490) + -0.04f) * _3487) + 0.04f;
    _3516 = (((_3505 * _3491) + -0.04f) * _3487) + 0.04f;
    _3517 = (((_3505 * _3492) + -0.04f) * _3487) + 0.04f;
    _3518 = float(_2960);
    _3519 = (_3468 == 64);
    _3522 = ((((int)(uint)(_3519)) & _2647) == 0);
    if (_3522) {
      _3534 = saturate(exp2((_3518 * _3518) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3524 = _cavityParams.z;
      _3534 = select((_3524 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3535 = select(_2666, 1.0f, _3534);
    if (_3519) {
      _3541 = (_3535 * _3515);
      _3542 = (_3535 * _3516);
      _3543 = (_3535 * _3517);
    } else {
      _3541 = _3515;
      _3542 = _3516;
      _3543 = _3517;
    }
    _3546 = saturate(1.0f - saturate(dot(float3(_1143, _1145, _1147), float3(_3409, _3410, _3411))));  // [sem: expr_sat]
    _3547 = _3546 * _3546;
    _3549 = (_3547 * _3547) * _3546;
    _3552 = _3549 * saturate(_3542 * 50.0f);
    _3553 = 1.0f - _3549;
    if (!_306) {
      _3561 = saturate(_3413);  // [sem: _3413_sat]
      _3562 = 1.0f - _3424;
      _3574 = (((_3425 * _3417) - _3417) * _3417) + 1.0f;
      _3578 = (_3425 / ((_3574 * _3574) * 3.1415927f)) * (0.5f / ((((_3562 * _3415) + _3424) * _3413) + (((_3562 * _3413) + _3424) * _3415)));
      _3592 = ((_3561 * _2970) * max((_3578 * ((_3553 * _3541) + _3552)), 0.0f));
      _3593 = ((_3561 * _2971) * max((_3578 * ((_3553 * _3542) + _3552)), 0.0f));
      _3594 = ((_3561 * _2972) * max((_3578 * ((_3553 * _3543) + _3552)), 0.0f));
    } else {
      _3592 = 0.0f;
      _3593 = 0.0f;
      _3594 = 0.0f;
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
          float3(_3397, _3398, _3399),
          float3(_3339, _3340, _3341),
          _3412,
          float3(_3490, _3491, _3492),
          float3(_2970, _2971, _2972),
          float3(_3401, _3402, _3403),
          FOLIAGE_TRANSMISSION_THICKNESS);
      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;
      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _3467 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _3467 = max(0.0f, (_3412 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (or(_3325, (_3468 == 6))) {
      _3603 = ((max(0.0f, (0.3f - _3412)) * 0.23190688f) + _3467);
    } else {
      _3603 = _3467;
    }
    if (_3355) {
      _3610 = max(0.0f, (0.3f - _3412)) * 0.23190688f;
      _3618 = ((_3610 + _3603) * _2970);
      _3619 = ((_3610 + _3603) * _2971);
      _3620 = ((_3610 + _3603) * _2972);
    } else {
      _3618 = (_2970 * _3603);
      _3619 = (_2971 * _3603);
      _3620 = (_2972 * _3603);
    }
    _3624 = (_3618 * _3401) + (_1933 * _1875);
    _3625 = (_3619 * _3402) + (_1934 * _1875);
    _3626 = (_3620 * _3403) + (_1935 * _1875);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _3624 += _rndx_foliageTransR;
    _3625 += _rndx_foliageTransG;
    _3626 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3628 = _frameNumber.x;
    _3629 = (uint)((uint)(_3628)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3629)) + (uint)((uint)(_94)))) | (int)((int)((uint)((uint)(_3629)) + (uint)((uint)(_96))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_94) >> 5), ((int)(_96) >> 5))] = float4((half)(half(_3624)), (half)(half(_3625)), (half)(half(_3626)), 1.0f);
    }
    _3644 = ((uint)(_3352 & 24) > (uint)23);
    if (_3522) {
      _3661 = saturate(exp2((_3518 * _3518) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3651 = _cavityParams.z;
      _3661 = select((_3651 > 0.0f), select(_181, 0.0f, _1135), 1.0f);  // [sem: expr_sat]
    }
    _3663 = _cavityParams.x;
    _3668 = _underwaterLightExtinction;
    if (!(_3668 == 0.0f)) {
      _3672 = _atmosphereSeaBaseline;
      _3674 = _viewPos.y;
      _3675 = _underwaterExtinctionStartDepth;
      _3678 = _underwaterExtinctionEndDepth;
      _3684 = (-0.0f - saturate(((_3672 - _3675) - _3674) / (_3678 - _3675)));
    } else {
      _3684 = -0.0f;
    }
    _3686 = _underwatertExtinctionScale.x;
    _3690 = _exposure0.x;
    _3692 = _inverseExposureBoostMax;
    _3696 = exp2((((_3684 * _3668) * _3686) / min(_3692, max(1.0f, _3690))) * 1.442695f);
    _3712 = select(_3519, 1.0f, (select((_3663 == 0.0f), 1.0f, _3661) * select(and(_180, _3644), (1.0f - _1135), 1.0f)));
    _3716 = min(60000.0f, ((((((_2680.x * _2673) + _2680.y) * _2625) * _2691) - min(0.0f, (-0.0f - ((_3401 * _3592) * _3696)))) * _3712));
    _3717 = min(60000.0f, ((((((_2680.x * _2674) + _2680.y) * _2626) * _2691) - min(0.0f, (-0.0f - ((_3402 * _3593) * _3696)))) * _3712));
    _3718 = min(60000.0f, ((((((_2680.x * _2675) + _2680.y) * _2627) * _2691) - min(0.0f, (-0.0f - ((_3403 * _3594) * _3696)))) * _3712));
    _3720 = _renderParams.x;
    _3721 = 1.0f - _3720;
    _3731 = float(half((_3720 * _3490) + _3721));
    _3732 = float(half((_3720 * _3491) + _3721));
    _3733 = float(half((_3720 * _3492) + _3721));
    if (_3489) {
      _3740 = saturate(((_3731 + _3732) + _3733) * 1.2f);  // [sem: expr_sat]
    } else {
      _3740 = 1.0f;  // [sem: expr_sat]
    }
    _3741 = float(_2959);
    _3747 = (0.7f / min(max(max(max(_3731, _3732), _3733), 0.01f), 0.7f)) * _3740;
    _3754 = ((_3747 * _3731) + -0.04f) * _3741;
    _3755 = ((_3747 * _3732) + -0.04f) * _3741;
    _3756 = ((_3747 * _3733) + -0.04f) * _3741;
    _3757 = _3754 + 0.04f;
    _3758 = _3755 + 0.04f;
    _3759 = _3756 + 0.04f;
    _3763 = (_3757 * _2680.x) + _2680.y;
    _3764 = (_3758 * _2680.x) + _2680.y;
    _3765 = (_3759 * _2680.x) + _2680.y;
    _3767 = (1.0f - _2680.y) - _2680.x;
    _3774 = ((0.96f - _3754) * 0.04761905f) + _3757;
    _3775 = ((0.96f - _3755) * 0.04761905f) + _3758;
    _3776 = ((0.96f - _3756) * 0.04761905f) + _3759;
    _3793 = saturate(1.0f - _2964);  // [sem: expr_sat]
    _3794 = (((_3763 * _3774) / (1.0f - (_3774 * _3767))) * _3767) * _3793;
    _3795 = (((_3764 * _3775) / (1.0f - (_3775 * _3767))) * _3767) * _3793;
    _3796 = (((_3765 * _3776) / (1.0f - (_3776 * _3767))) * _3767) * _3793;
    _3807 = float(1.0h - _2959);
    _3817 = half(((_3731 * _3807) * saturate((1.0f - _3794) - _3763)) + _3794);
    _3818 = half(((_3732 * _3807) * saturate((1.0f - _3795) - _3764)) + _3795);
    _3819 = half(((_3733 * _3807) * saturate((1.0f - _3796) - _3765)) + _3796);
    _3821 = _renderParams2.x;
    if (and(_3519, (_3821 == 0.0f))) {
      _3835 = true;
      _3836 = (half)(exp2((half)((half)(log2(_3817)) * 0.5h)));
      _3837 = (half)(exp2((half)((half)(log2(_3818)) * 0.5h)));
      _3838 = (half)(exp2((half)((half)(log2(_3819)) * 0.5h)));
    } else {
      _3835 = false;
      _3836 = _3817;
      _3837 = _3818;
      _3838 = _3819;
    }
    _3839 = float(_3836);
    _3840 = float(_3837);
    _3841 = float(_3838);
    _3842 = _3839 * _3624;
    _3843 = _3840 * _3625;
    _3844 = _3841 * _3626;
    _3854 = (_3842 * select(_3835, _3839, 1.0f)) + (_3716 * _3741);
    _3855 = (_3843 * select(_3835, _3840, 1.0f)) + (_3717 * _3741);
    _3856 = (_3844 * select(_3835, _3841, 1.0f)) + (_3718 * _3741);
    if (!_137) {
      _3858 = QuadReadLaneAt(_3854, 0);
      _3859 = QuadReadLaneAt(_3855, 0);
      _3860 = QuadReadLaneAt(_3856, 0);
      _3861 = QuadReadLaneAt(_3854, 1);
      _3862 = QuadReadLaneAt(_3855, 1);
      _3863 = QuadReadLaneAt(_3856, 1);
      _3867 = QuadReadLaneAt(_3854, 2);
      _3868 = QuadReadLaneAt(_3855, 2);
      _3869 = QuadReadLaneAt(_3856, 2);
      _3873 = QuadReadLaneAt(_3854, 3);
      _3874 = QuadReadLaneAt(_3855, 3);
      _3875 = QuadReadLaneAt(_3856, 3);
      _3883 = ((((_3861 + _3858) + _3867) + _3873) * 0.25f);
      _3884 = ((((_3862 + _3859) + _3868) + _3874) * 0.25f);
      _3885 = ((((_3863 + _3860) + _3869) + _3875) * 0.25f);
    } else {
      _3883 = _3854;
      _3884 = _3855;
      _3885 = _3856;
    }
    _3888 = ((((int)(_94) | (int)(_96)) & 1) == 0);
    [branch]
    if (_3888) {
      _3890 = dot(float3(_3883, _3884, _3885), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_94) >> 1), ((int)(_96) >> 1))] = float4(min(60000.0f, _3883), min(60000.0f, _3884), min(60000.0f, _3885), min(60000.0f, select((_1733 != 0), (-0.0f - _3890), _3890)));
    }
    if (!_137) {
      _3903 = QuadReadLaneAt(_3716, 0);
      _3904 = QuadReadLaneAt(_3717, 0);
      _3905 = QuadReadLaneAt(_3718, 0);
      _3906 = QuadReadLaneAt(_3716, 1);
      _3907 = QuadReadLaneAt(_3717, 1);
      _3908 = QuadReadLaneAt(_3718, 1);
      _3912 = QuadReadLaneAt(_3716, 2);
      _3913 = QuadReadLaneAt(_3717, 2);
      _3914 = QuadReadLaneAt(_3718, 2);
      _3918 = QuadReadLaneAt(_3716, 3);
      _3919 = QuadReadLaneAt(_3717, 3);
      _3920 = QuadReadLaneAt(_3718, 3);
      _3928 = ((((_3906 + _3903) + _3912) + _3918) * 0.25f);
      _3929 = ((((_3907 + _3904) + _3913) + _3919) * 0.25f);
      _3930 = ((((_3908 + _3905) + _3914) + _3920) * 0.25f);
    } else {
      _3928 = _3716;
      _3929 = _3717;
      _3930 = _3718;
    }
    _3945 = _isPhotosensitiveMode_isAllolwBlood;
    _3950 = _exposure0.y;
    _3953 = (min(_3950, 20.0f) * 0.04f) * select(((_3945 & 2) != 0), 0.02f, 1.0f);
    _3954 = _3953 * 0.25f;
    _3961 = max(min(60000.0f, (_3954 * (pow(_3928, 1.25f)))), 1e-05f);
    _3962 = max(min(60000.0f, (_3954 * (pow(_3929, 1.25f)))), 1e-05f);
    _3963 = max(min(60000.0f, (_3954 * (pow(_3930, 1.25f)))), 1e-05f);
    _3969 = (max(max(_3961, _3962), _3963) + min(min(_3961, _3962), _3963)) * 0.5f;
    _3973 = min(_3969, 100.0f);
    _3977 = (float)((int)(_94));
    _3978 = (float)((int)(_96));
    _3982 = _bufferSizeAndInvSize.z;
    _3983 = _bufferSizeAndInvSize.w;
    _3985 = _glareSourceSpecularSize.x;
    _3986 = _glareSourceSpecularSize.y;
    _3987 = (float)((uint)((uint)(_3985)));
    _3988 = (float)((uint)((uint)(_3986)));
    _3989 = _3987 * _3982;
    _3991 = _3988 * _3983;
    _3995 = (int)(floor(_3989 * (_3977 + 1.0f)));
    _3996 = (int)(floor(_3991 * (_3978 + 1.0f)));
    if (_3888) {
      [branch]
      if (and((_3996 != ((int)(floor(_3991 * (_3978 + -1.0f))))), (_3995 != ((int)(floor(_3989 * (_3977 + -1.0f))))))) {
        _4016 = ((((float)((int)(_3995))) + 0.5f) / _3987) + _1225;
        _4017 = ((((float)((int)(_3996))) + 0.5f) / _3988) - _1226;
        _4019 = _glareSourceSpecularHistoryWeight;
        _4029 = select(or(or((_4016 < 0.0f), (_4016 > 1.0f)), or((_4017 < 0.0f), (_4017 > 1.0f))), 1.0f, saturate(max(_4019, max(_1918, saturate(1.0f - (saturate(_1767) * 2.0f))))));
        _4031 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_3995, _3996, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _4041 = max(min(60000.0f, (_4031.x * _3953)), 1e-05f);
        _4042 = max(min(60000.0f, (_4031.y * _3953)), 1e-05f);
        _4043 = max(min(60000.0f, (_4031.z * _3953)), 1e-05f);
        _4049 = (max(max(_4041, _4042), _4043) + min(min(_4041, _4042), _4043)) * 0.5f;
        _4053 = min(_4049, 100.0f);
        _4060 = min(60000.0f, ((_4053 * (_4041 / _4049)) + (_3973 * (_3961 / _3969))));
        _4061 = min(60000.0f, ((_4053 * (_4042 / _4049)) + (_3973 * (_3962 / _3969))));
        _4062 = min(60000.0f, ((_4053 * (_4043 / _4049)) + (_3973 * (_3963 / _3969))));
        [branch]
        if (_4029 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _4067 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4016, _4017), 0.0f);
          _4074 = min(0.0f, (-0.0f - _4067.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4075 = min(0.0f, (-0.0f - _4067.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4076 = min(0.0f, (-0.0f - _4067.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4087 = (((_4074 + _4060) * _4029) - _4074);
          _4088 = (((_4075 + _4061) * _4029) - _4075);
          _4089 = (((_4076 + _4062) * _4029) - _4076);
        } else {
          _4087 = _4060;
          _4088 = _4061;
          _4089 = _4062;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3995, _3996)] = float3(_4087, _4088, _4089);
      }
    }
    if (_3644) {
      _4101 = and((_2959 == 0.0h), and(and((_3836 < 0.010002136h), (_3837 < 0.010002136h)), (_3838 < 0.010002136h)));
    } else {
      _4101 = false;
    }
    _4102 = (_3352 == 96);
    bool __defer_4100_4110 = false;
    if ((or(_3644, or(_4102, _3519))) || ((!(or(_3644, or(_4102, _3519)))) && (and((_116 <= 10.0f), ((uint)((int)(_3352) + (int)(-97)) < (uint)2))))) {
      __defer_4100_4110 = true;
    } else {
      _4142 = (_3842 + _3716);
      _4143 = (_3843 + _3717);
      _4144 = (_3844 + _3718);
    }
    if (__defer_4100_4110) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_94, _96)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3716)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3717)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3718)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2639)))))));
      _4129 = _enableSpecularBlur;
      if (or(_4102, or(_3519, (_4129 != 0)))) {
        _4142 = (_3842 + _3716);
        _4143 = (_3843 + _3717);
        _4144 = (_3844 + _3718);
      } else {
        _4142 = _3842;
        _4143 = _3843;
        _4144 = _3844;
      }
    }
    _4145 = min(60000.0f, _4142);
    _4146 = min(60000.0f, _4143);
    _4147 = min(60000.0f, _4144);
    if (!_121) {
      [branch]
      if (_4101) {
        _4152 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].x;
        _4153 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].y;
        _4154 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].z;
        _4159 = (_4152 + _4145);
        _4160 = (_4153 + _4146);
        _4161 = (_4154 + _4147);
      } else {
        _4159 = _4145;
        _4160 = _4146;
        _4161 = _4147;
      }
      _4163 = _renderParams.y;
      if (!(_4163 == 0.0f)) {
        _4167 = _exposure3.w;
        _4170 = dot(float3(_4159, _4160, _4161), float3(0.212671f, 0.71516f, 0.072169f));
        _4171 = min((max(0.01f, _4167) * 4096.0f), _4170);
        _4175 = max(1e-09f, _4170);
        _4180 = ((_4171 * _4159) / _4175);
        _4181 = ((_4171 * _4160) / _4175);
        _4182 = ((_4171 * _4161) / _4175);
      } else {
        _4180 = _4159;
        _4181 = _4160;
        _4182 = _4161;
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
        float _rndx_sceneAO = saturate(1.0f - _1980);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _4180 *= _rndx_ao;
        _4181 *= _rndx_ao;
        _4182 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_94, _96)] = float4(_4180, _4181, _4182, 1.0f);
    }
  }
}
