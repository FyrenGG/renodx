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
  int _64;
  int _65;
  int4 _73;
  int _74;
  int _75;
  int _76;
  int _77;
  int _83;
  int _87;
  uint _93;
  uint _95;
  float _98;
  float _99;
  float _101;
  float _102;
  float _103;
  float _104;
  float _106;
  uint2 _109;
  int _111;
  float _113;
  float _114;
  float _115;
  bool _120;
  float _121;
  float _122;
  bool _123;
  float _124;
  bool _125;
  float _126;
  bool _127;
  float _128;
  bool _129;
  half _270;
  half _271;
  half _272;
  half _273;
  half _274;
  int _458;
  int _507;
  int _508;
  float _509;
  float _510;
  bool _620;
  bool _621;
  float _850;
  float _851;
  bool _1053;
  half _1061;
  float _1114;
  float _1125;
  float _1126;
  float _1134;
  float _1135;
  half _1136;
  half _1137;
  half _1138;
  half _1139;
  half _1140;
  bool _1170;
  float _1179;
  float _1220;
  float _1221;
  float _1309;
  float _1387;
  float _1564;
  float _1565;
  float _1566;
  float _1567;
  int _1568;
  float _1731;
  int _1732;
  float _1789;
  float _1800;
  float _1832;
  float _1917;
  float _1918;
  float _1919;
  float _1920;
  float _1925;
  float _1950;
  float _1978;
  bool _1990;
  half _1997;
  float _2015;
  float _2116;
  float _2133;
  float _2137;
  float _2158;
  float _2264;
  bool _2265;
  float _2266;
  float _2281;
  float _2290;
  float _2307;
  float _2419;
  int _2420;
  int _2421;
  float _2422;
  float _2423;
  float _2424;
  float _2425;
  float _2566;
  float _2567;
  float _2568;
  float _2569;
  float _2639;
  float _2649;
  float _2650;
  float _2651;
  bool _2726;
  bool _2727;
  float _2765;
  float _2766;
  float _2767;
  float _2768;
  float _2834;
  float _2837;
  float _2838;
  float _2839;
  float _2840;
  float _2875;
  float _2876;
  float _2877;
  float _2892;
  float _2893;
  float _2894;
  float _2895;
  float _2924;
  float _2925;
  float _2926;
  float _2927;
  float _2928;
  half _2935;
  half _2936;
  half _2937;
  half _2938;
  half _2939;
  float _2940;
  half _2979;
  half _2980;
  half _2981;
  float _2996;
  float _2997;
  float _2998;
  float _3022;
  float _3056;
  float _3080;
  float _3145;
  float _3242;
  float _3243;
  float _3244;
  bool _3301;
  bool _3310;
  bool _3313;
  bool _3314;
  int _3328;
  float _3373;
  float _3374;
  float _3375;
  bool _3455;
  float _3463;
  float _3474;
  float _3509;
  float _3516;
  float _3517;
  float _3518;
  float _3567;
  float _3568;
  float _3569;
  float _3578;
  float _3593;
  float _3594;
  float _3595;
  float _3636;
  float _3659;
  float _3715;
  bool _3810;
  half _3811;
  half _3812;
  half _3813;
  float _3858;
  float _3859;
  float _3860;
  float _3903;
  float _3904;
  float _3905;
  float _4028;
  float _4029;
  float _4030;
  bool _4042;
  float _4083;
  float _4084;
  float _4085;
  float _4100;
  float _4101;
  float _4102;
  float _4121;
  float _4122;
  float _4123;
  bool _136;
  uint4 _138;
  float4 _144;
  half _153;
  half _157;
  half _162;
  half _171;
  half _175;
  uint _178;
  bool _179;
  bool _180;
  float _190;
  float _191;
  float _192;
  float _194;
  half _198;
  half _199;
  half _200;
  int _201;
  bool _202;
  half _215;
  half _216;
  float _221;
  float _222;
  float _226;
  float _228;
  float _235;
  float _236;
  float _237;
  float _239;
  float _242;
  float _243;
  float _244;
  float _245;
  float _252;
  float _253;
  float _254;
  half _276;
  half _277;
  half _278;
  half _279;
  half _283;
  half _284;
  half _285;
  half _301;
  half _302;
  half _303;
  bool _304;
  bool _305;
  bool _306;
  int _310;
  float _313;
  uint _325;
  uint _333;
  uint _341;
  uint _349;
  uint _357;
  uint _365;
  uint _373;
  uint _381;
  uint _389;
  uint _397;
  uint _405;
  uint _413;
  uint _421;
  uint _429;
  uint _437;
  uint _445;
  float _469;
  int _487;
  int _488;
  float _493;
  float _494;
  int4 _513;
  int _518;
  int _522;
  int _526;
  int _530;
  float _535;
  float _540;
  float _541;
  float _542;
  float _543;
  float _556;
  float _557;
  float _562;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  float _568;
  float _569;
  int _570;
  int _571;
  int _572;
  int _573;
  bool _609;
  float _623;
  float _628;
  float _630;
  bool _655;
  bool _656;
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
  float _786;
  float _799;
  float _800;
  float _801;
  float _802;
  float _807;
  float _810;
  float _813;
  float _816;
  float _819;
  int _839;
  float _852;
  float _853;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  bool _868;
  float _885;
  float _886;
  float _887;
  float _888;
  float _889;
  float _890;
  float _895;
  float _896;
  float _897;
  float _898;
  float _902;
  float _911;
  float _912;
  float _913;
  float _914;
  half4 _916;
  uint _926;
  half4 _927;
  uint _940;
  half4 _941;
  half4 _954;
  float4 _968;
  float4 _975;
  float4 _985;
  float4 _995;
  float _1011;
  float _1012;
  float _1013;
  half2 _1015;
  half2 _1022;
  half2 _1030;
  half2 _1038;
  float _1063;
  float _1065;
  float _1067;
  float _1068;
  float _1069;
  float _1070;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  float _1082;
  float _1083;
  float _1084;
  float _1085;
  float _1101;
  float _1102;
  float _1103;
  float _1104;
  float _1106;
  bool _1108;
  uint _1116;
  half _1127;
  bool _1129;
  float _1141;
  float _1142;
  float _1143;
  float _1144;
  float _1145;
  float _1146;
  float _1148;
  int _1149;
  bool _1150;
  float _1181;
  float _1182;
  float _1183;
  float _1185;
  float _1186;
  float _1187;
  float _1189;
  float _1190;
  float _1191;
  float _1193;
  float _1194;
  float _1195;
  float _1207;
  float2 _1214;
  float _1223;
  float _1224;
  float _1225;
  float _1226;
  float _1227;
  float _1235;
  float _1237;
  float _1238;
  float _1241;
  float _1242;
  int _1245;
  int _1246;
  float _1247;
  float _1248;
  float _1251;
  float _1252;
  float _1253;
  float _1254;
  int4 _1256;
  int _1279;
  float _1300;
  float _1301;
  float _1302;
  float _1304;
  float _1305;
  float _1306;
  float _1315;
  float _1316;
  float _1317;
  float _1318;
  float _1319;
  float _1320;
  float _1324;
  float _1341;
  float _1342;
  float _1345;
  bool _1360;
  float _1362;
  float _1364;
  int _1367;
  bool _1368;
  float _1371;
  float _1372;
  float _1373;
  float _1393;
  float _1398;
  float _1399;
  float _1400;
  float _1401;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1407;
  float _1420;
  float _1421;
  float _1422;
  float _1423;
  int _1425;
  int _1426;
  int _1427;
  int _1428;
  bool _1450;
  int _1452;
  bool _1454;
  int _1456;
  bool _1458;
  int _1460;
  bool _1462;
  bool _1475;
  bool _1484;
  bool _1506;
  int4 _1570;
  float _1589;
  float _1590;
  float _1591;
  float _1593;
  float _1598;
  float _1613;
  float _1614;
  float _1615;
  float _1617;
  float _1622;
  float _1637;
  float _1638;
  float _1639;
  float _1641;
  float _1646;
  float _1661;
  float _1662;
  float _1663;
  float _1665;
  float _1670;
  float _1673;
  float _1690;
  float _1691;
  float _1692;
  float _1693;
  float _1698;
  float _1700;
  float _1702;
  float _1704;
  float _1706;
  float _1707;
  float _1708;
  float _1709;
  int _1712;
  int _1713;
  int _1721;
  int _1723;
  float _1734;
  float _1736;
  float _1739;
  float _1742;
  uint _1743;
  half4 _1745;
  uint _1750;
  half4 _1751;
  half4 _1756;
  half4 _1761;
  float _1766;
  float _1775;
  float _1780;
  float _1791;
  float _1793;
  float _1796;
  float _1801;
  float4 _1804;
  float _1809;
  float _1812;
  float _1814;
  float _1815;
  float _1816;
  float _1817;
  float _1827;
  float _1873;
  float _1874;
  float _1875;
  float _1891;
  float _1892;
  float _1893;
  float _1896;
  float _1912;
  float _1932;
  float _1933;
  float _1934;
  float _1941;
  float _1942;
  float _1943;
  float _1951;
  float _1957;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _1998;
  float _1999;
  float _2003;
  float _2018;
  float _2019;
  float _2021;
  float _2022;
  float _2023;
  float _2025;
  float _2026;
  float _2027;
  float _2029;
  float _2030;
  float _2031;
  float _2033;
  float _2034;
  float _2035;
  float _2037;
  float _2041;
  float _2045;
  float _2047;
  float _2055;
  float _2056;
  float _2057;
  float _2058;
  float _2059;
  float _2060;
  float _2061;
  float _2068;
  float _2072;
  float _2073;
  float _2074;
  float _2075;
  float _2076;
  float _2078;
  float _2081;
  float _2107;
  float _2118;
  float _2124;
  bool _2125;
  float _2139;
  float _2143;
  float _2147;
  float _2159;
  float _2160;
  float _2173;
  float _2174;
  float _2175;
  float _2176;
  float _2193;
  float _2194;
  float _2195;
  float _2196;
  float _2216;
  float _2232;
  float _2234;
  float _2250;
  float _2267;
  float _2268;
  float _2286;
  float _2300;
  float _2308;
  float _2315;
  float _2316;
  float _2319;
  float _2320;
  int _2323;
  int _2324;
  float _2325;
  float _2326;
  float _2327;
  float _2328;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2337;
  float _2340;
  int4 _2356;
  int _2363;
  float _2392;
  float _2393;
  float _2394;
  float _2395;
  uint _2426;
  half4 _2428;
  uint _2441;
  half4 _2442;
  half4 _2459;
  half4 _2476;
  float _2505;
  float _2507;
  float _2509;
  float _2511;
  float _2512;
  float _2521;
  float _2524;
  float _2525;
  float _2527;
  float _2534;
  float _2572;
  float _2574;
  float _2577;
  float _2578;
  float _2579;
  float _2580;
  float _2593;
  float _2603;
  float _2604;
  float _2605;
  float _2615;
  float _2620;
  bool _2621;
  int _2623;
  float _2629;
  float _2641;
  bool _2642;
  float _2643;
  float2 _2656;
  float _2667;
  float _2698;
  float _2700;
  float _2701;
  float _2702;
  float4 _2707;
  int _2731;
  bool _2737;
  int _2740;
  int _2741;
  float _2747;
  float _2748;
  float4 _2759;
  float _2770;
  float _2772;
  float _2775;
  float _2778;
  float _2791;
  float _2792;
  float _2793;
  float _2798;
  int _2800;
  float _2803;
  float _2814;
  float _2832;
  float _2844;
  bool _2845;
  float _2848;
  float _2896;
  float _2897;
  float _2898;
  float _2903;
  float _2906;
  float _2913;
  float _2914;
  half4 _2942;
  float _2946;
  float _2947;
  float _2948;
  uint _2951;
  float _2967;
  float _2968;
  float _2969;
  float _2971;
  float _2983;
  bool _2984;
  float _2987;
  float _2990;
  float _2991;
  float _2993;
  float _2994;
  float _3001;
  float _3005;
  float _3007;
  float _3011;
  float _3013;
  float _3014;
  float _3017;
  float _3024;
  float _3029;
  float _3031;
  float _3039;
  float _3041;
  float _3045;
  float _3047;
  float _3048;
  float _3051;
  float _3058;
  float _3063;
  float _3065;
  float _3071;
  float _3072;
  float _3073;
  float _3074;
  float _3082;
  float _3084;
  float _3085;
  float _3086;
  float _3087;
  float _3089;
  float _3090;
  float _3096;
  float _3101;
  float _3103;
  float _3107;
  float _3115;
  float _3122;
  float2 _3149;
  int _3153;
  float _3166;
  float _3167;
  float _3171;
  float _3173;
  float _3189;
  float _3190;
  float _3191;
  float _3207;
  float _3209;
  float _3215;
  float _3223;
  float _3227;
  float _3230;
  float _3236;
  float _3255;
  float _3256;
  float _3264;
  float _3266;
  float _3273;
  float _3274;
  float _3275;
  float _3276;
  float _3293;
  bool _3304;
  float _3315;
  float _3316;
  float _3317;
  bool _3331;
  float _3335;
  float _3336;
  float _3337;
  float _3338;
  float _3340;
  float _3341;
  float _3349;
  float _3354;
  float _3355;
  float _3356;
  float _3358;
  float _3359;
  float _3360;
  float _3361;
  float _3364;
  float _3367;
  float _3368;
  float _3370;
  float _3371;
  float _3376;
  float _3377;
  float _3378;
  float _3379;
  float _3380;
  float _3381;
  float _3382;
  float _3384;
  float _3385;
  float _3386;
  float _3387;
  float _3388;
  float _3389;
  float _3391;
  float _3393;
  float _3396;
  float _3398;
  float _3399;
  float _3400;
  float _3401;
  float _3402;
  float _3403;
  float _3404;
  float _3407;
  float _3408;
  float _3409;
  float _3414;
  float _3415;
  float _3443;
  int _3444;
  bool _3464;
  float _3465;
  float _3466;
  float _3467;
  float _3480;
  float _3490;
  float _3491;
  float _3492;
  float _3493;
  bool _3494;
  bool _3497;
  float _3499;
  float _3510;
  float _3521;
  float _3522;
  float _3524;
  float _3527;
  float _3528;
  float _3536;
  float _3537;
  float _3549;
  float _3553;
  float _3585;
  float _3599;
  float _3600;
  float _3601;
  int _3603;
  uint _3604;
  bool _3619;
  float _3626;
  float _3638;
  float _3643;
  float _3647;
  float _3649;
  float _3650;
  float _3653;
  float _3661;
  float _3665;
  float _3667;
  float _3671;
  float _3687;
  float _3691;
  float _3692;
  float _3693;
  float _3695;
  float _3696;
  float _3706;
  float _3707;
  float _3708;
  float _3716;
  float _3722;
  float _3729;
  float _3730;
  float _3731;
  float _3732;
  float _3733;
  float _3734;
  float _3738;
  float _3739;
  float _3740;
  float _3742;
  float _3749;
  float _3750;
  float _3751;
  float _3768;
  float _3769;
  float _3770;
  float _3771;
  float _3782;
  half _3792;
  half _3793;
  half _3794;
  float _3796;
  float _3814;
  float _3815;
  float _3816;
  float _3817;
  float _3818;
  float _3819;
  float _3829;
  float _3830;
  float _3831;
  float _3833;
  float _3834;
  float _3835;
  float _3836;
  float _3837;
  float _3838;
  float _3842;
  float _3843;
  float _3844;
  float _3848;
  float _3849;
  float _3850;
  bool _3863;
  float _3865;
  float _3878;
  float _3879;
  float _3880;
  float _3881;
  float _3882;
  float _3883;
  float _3887;
  float _3888;
  float _3889;
  float _3893;
  float _3894;
  float _3895;
  int _3920;
  float _3925;
  float _3928;
  float _3935;
  float _3936;
  float _3937;
  float _3943;
  float _3947;
  float _3948;
  float _3949;
  float _3950;
  float _3951;
  float _3952;
  float _3956;
  float _3957;
  int _3959;
  int _3960;
  float _3961;
  float _3962;
  float _3963;
  float _3965;
  int _3969;
  int _3970;
  float _3990;
  float _3991;
  float _3993;
  float _4003;
  float3 _4008;
  float _4015;
  float _4016;
  float _4017;
  bool _4043;
  int _4070;
  float _4086;
  float _4087;
  float _4088;
  float _4093;
  float _4094;
  float _4095;
  float _4104;
  float _4108;
  float _4111;
  float _4112;
  float _4116;
  int _51[4];
  _64 = (int)(SV_GroupID.x) & 15;
  _65 = (uint)((uint)(_64)) >> 2;
  _73 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _74 = _73.x;
  _75 = _73.y;
  _76 = _73.z;
  _77 = _73.w;
  _51[0] = _74;
  _51[1] = _75;
  _51[2] = _76;
  _51[3] = _77;
  _83 = _51[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _87 = select((((int)(SV_GroupID.x) & 16) == 0), _83, ((uint)((uint)(_83)) >> 16));
  _93 = (uint)((uint)((uint)((int)((int)(_64) - (int)((int)(_65) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_87)) << 5)) & 8160));
  _95 = (uint)((uint)((uint)((int)(_65) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_87)) >> 3) & 8160));
  _98 = ((float)((uint)((uint)(_93)))) + 0.5f;
  _99 = ((float)((uint)((uint)(_95)))) + 0.5f;
  _101 = _bufferSizeAndInvSize.z;
  _102 = _bufferSizeAndInvSize.w;
  _103 = _98 * _101;
  _104 = _99 * _102;
  _106 = __3__36__0__0__g_depth.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_depth_load]
  _109 = __3__36__0__0__g_stencil.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _111 = _109.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _113 = _nearFarProj.x;
  _114 = max(1e-07f, _106.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _115 = _113 / _114;
  _120 = ((_106.x < 1e-07f) || (_106.x == 1.0f)) || (_111 == 10);
  _121 = (float)((bool)(_120));
  _122 = QuadReadLaneAt(_121, 0);
  _123 = !(_122 == 0.0f);
  _124 = QuadReadLaneAt(_121, 1);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_121, 2);
  _127 = !(_126 == 0.0f);
  _128 = QuadReadLaneAt(_121, 3);
  _129 = !(_128 == 0.0f);
  if (!(((_123 && _125) && _127) && _129)) {
    _136 = ((_123 || _125) || _127) || _129;
    _138 = __3__36__0__0__g_baseColor.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _144 = __3__36__0__0__g_normal.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_normal_load]
    _153 = half(((float)((uint)((uint)(((uint)((uint)(_138.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _157 = half(((float)((uint)((uint)(_138.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _162 = half(((float)((uint)((uint)(((uint)((uint)(_138.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _171 = half(((float)((uint)((uint)(((uint)((uint)(_138.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _175 = half(((float)((uint)((uint)(_138.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _178 = (uint)((_144.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _179 = (_178 == 1);
    _180 = (_178 == 3);
    _190 = (saturate(_144.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _191 = (saturate(_144.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _192 = (saturate(_144.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _194 = rsqrt(dot(float3(_190, _191, _192), float3(_190, _191, _192)));  // [sem: invLength]
    _198 = half(_194 * _190);
    _199 = half(_194 * _191);
    _200 = half(_192 * _194);
    _201 = _109.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _202 = (_201 == 24);
    if (!_202) {
      _215 = ((half)(_171 * 2.0h)) + -1.0h;
      _216 = ((half)(_175 * 2.0h)) + -1.0h;
      _221 = float(_215 + _216) * 0.5f;
      _222 = float(_215 - _216) * 0.5f;
      _226 = (1.0f - abs(_221)) - abs(_222);
      _228 = rsqrt(dot(float3(_221, _222, _226), float3(_221, _222, _226)));  // [sem: invLength]
      _235 = float(_198);
      _236 = float(_199);
      _237 = float(_200);
      _239 = select((_200 >= 0.0h), 1.0f, -1.0f);
      _242 = -0.0f - (1.0f / (_239 + _237));
      _243 = _236 * _242;
      _244 = _243 * _235;
      _245 = _239 * _235;
      _252 = float(half(_228 * _221));
      _253 = float(half(_228 * _222));
      _254 = float(half(_228 * _226));
      _270 = (half)(half(((float)((uint)((uint)(_138.z & 255)))) * 0.003921569f));
      _271 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_138.z)) >> 8) & 255)))) * 0.003921569f));
      _272 = (half)(half(mad(_254, _235, mad(_253, _244, (_252 * (((_245 * _235) * _242) + 1.0f))))));
      _273 = (half)(half(mad(_254, _236, mad(_253, ((_243 * _236) + _239), ((_252 * _239) * _244)))));
      _274 = (half)(half(mad(_254, _237, mad(_253, (-0.0f - _236), (-0.0f - (_245 * _252))))));
    } else {
      _270 = _175;
      _271 = _171;
      _272 = _198;
      _273 = _199;
      _274 = _200;
    }
    _276 = rsqrt((half)(dot(half3(_272, _273, _274), half3(_272, _273, _274))));  // [sem: invLength]
    _277 = _276 * _272;
    _278 = _276 * _273;
    _279 = _276 * _274;
    _283 = saturate((half)(_153 * _153));  // [sem: expr_sat]
    _284 = saturate((half)(_157 * _157));  // [sem: expr_sat]
    _285 = saturate((half)(_162 * _162));  // [sem: expr_sat]
    // [sem: expr_sat]
    _301 = saturate((half)(((half)(((half)(_284 * 0.3395996h)) + ((half)(_283 * 0.61328125h)))) + ((half)(_285 * 0.04736328h))));
    // [sem: expr_sat]
    _302 = saturate((half)(((half)(((half)(_284 * 0.9165039h)) + ((half)(_283 * 0.07019043h)))) + ((half)(_285 * 0.013450623h))));
    // [sem: expr_sat]
    _303 = saturate((half)(((half)(((half)(_284 * 0.109558105h)) + ((half)(_283 * 0.020614624h)))) + ((half)(_285 * 0.8696289h))));
    _304 = (_111 == 24);
    _305 = (_111 == 29);
    _306 = _304 || _305;
    if (_305) {
      _310 = _frameNumber.x;
      _313 = _bufferSizeAndInvSize.x;
      _325 = (uint)((uint)((_313 * ((float)((int)(_95)))) + ((float)((int)(_93))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_310)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_310)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_310)) >> 5) + (int)(-939442524))));
      _333 = (uint)((uint)((((int)((uint)((uint)((uint)(_325)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_325)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_325)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_310));
      _341 = (uint)((uint)((((int)((uint)((uint)((uint)(_333)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_333)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_333)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_325));
      _349 = (uint)((uint)((((int)((uint)((uint)((uint)(_341)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_341)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_341)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_333));
      _357 = (uint)((uint)((((int)((uint)((uint)((uint)(_349)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_349)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_349)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_341));
      _365 = (uint)((uint)((((int)((uint)((uint)((uint)(_357)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_357)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_357)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_349));
      _373 = (uint)((uint)((((int)((uint)((uint)((uint)(_365)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_365)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_365)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_357));
      _381 = (uint)((uint)((((int)((uint)((uint)((uint)(_373)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_373)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_373)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_365));
      _389 = (uint)((uint)((((int)((uint)((uint)((uint)(_381)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_381)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_381)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_373));
      _397 = (uint)((uint)((((int)((uint)((uint)((uint)(_389)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_389)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_389)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_381));
      _405 = (uint)((uint)((((int)((uint)((uint)((uint)(_397)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_397)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_397)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_389));
      _413 = (uint)((uint)((((int)((uint)((uint)((uint)(_405)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_405)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_405)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_397));
      _421 = (uint)((uint)((((int)((uint)((uint)((uint)(_413)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_413)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_413)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_405));
      _429 = (uint)((uint)((((int)((uint)((uint)((uint)(_421)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_421)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_421)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_413));
      _437 = (uint)((uint)((((int)((uint)((uint)((uint)(_429)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_429)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_429)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_421));
      _445 = (uint)((uint)((((int)((uint)((uint)((uint)(_437)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_437)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_437)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_429));
      if ((_437 & 16777215) == 0) {
        _458 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_445)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_445)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_445)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_437))));
      } else {
        _458 = _437;
      }
      _469 = _bufferSizeAndInvSize.y;
      _487 = (int)(min(max(((((saturate(1.0f - (_115 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_458)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_313 * 0.5f) + -2.0f)));
      _488 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_95)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_469 * 0.5f) + -2.0f)));
      _493 = _bufferSizeAndInvSize.z;
      _494 = _bufferSizeAndInvSize.w;
      _507 = _487;
      _508 = _488;
      _509 = ((_493 * 2.0f) * (((float)((int)(_487))) + 0.5f));
      _510 = ((_494 * 2.0f) * (((float)((int)(_488))) + 0.5f));
    } else {
      _507 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1))) >> 1);
      _508 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_95)))) + (uint)(-1))) >> 1);
      _509 = _103;
      _510 = _104;
    }
    _513 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_509, _510));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _518 = (uint)((uint)(_513.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _522 = (uint)((uint)(_513.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _526 = (uint)((uint)(_513.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _530 = (uint)((uint)(_513.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _535 = _nearFarProj.x;
    _540 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.w & 16777215)))) * 5.960465e-08f));
    _541 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.z & 16777215)))) * 5.960465e-08f));
    _542 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.x & 16777215)))) * 5.960465e-08f));
    _543 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.y & 16777215)))) * 5.960465e-08f));
    _556 = _temporalReprojectionParams.y;
    _557 = (max(0.0f, (_115 + -1.0f)) * 0.05f) * _556;
    _562 = max(0.0f, (abs(_115 - _540) - _557));
    _563 = max(0.0f, (abs(_115 - _541) - _557));
    _564 = max(0.0f, (abs(_115 - _542) - _557));
    _565 = max(0.0f, (abs(_115 - _543) - _557));
    _566 = _562 * _562;
    _567 = _563 * _563;
    _568 = _564 * _564;
    _569 = _565 * _565;
    _570 = _518 & 127;
    _571 = _522 & 127;
    _572 = _526 & 127;
    _573 = _530 & 127;
    _609 = ((uint)_111 > (uint)11);
    if (_609) {
      if (!((_111 == 40) || (((uint)_111 < (uint)21) || (_111 == 107)))) {
        _620 = false;
        _621 = _305;
      } else {
        _620 = true;
        _621 = true;
      }
    } else {
      if (!(_201 == 6)) {
        _620 = false;
        _621 = _305;
      } else {
        _620 = true;
        _621 = true;
      }
    }
    _623 = _115 * _115;
    _628 = (_623 * 0.2f) + 1.0f;
    _630 = select(_621, -7.213475f, -72.13475f) * (1.0f / ((select(_621, 0.05f, 0.01f) * _623) + 1.0f));
    _655 = (_201 == 66);
    _656 = (_111 == 53);
    _657 = _655 || _656;
    _686 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_509, _510));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _705 = min(1.0f, ((((float)((uint)((uint)(_686.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _706 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _707 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _709 = rsqrt(dot(float3(_705, _706, _707), float3(_705, _706, _707)));  // [sem: invLength]
    _713 = float(_277);
    _714 = float(_278);
    _715 = float(_279);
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
    _786 = select(_305, 8192.0f, 256.0f);
    _799 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_709 * _705), (_709 * _706), (_709 * _707))))) * _786);
    _800 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_735 * _731), (_735 * _732), (_735 * _733))))) * _786);
    _801 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_758 * _754), (_758 * _755), (_758 * _756))))) * _786);
    _802 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_781 * _777), (_781 * _778), (_781 * _779))))) * _786);
    _807 = 1.0f / max(1e-06f, (((_800 + _799) + _801) + _802));
    _810 = ((select(((_540 > 1e+06f) || (_566 > _628)), 0.0f, exp2(_630 * _566)) * ((float)((bool)(!(_657 ^ (((_518 & 126) == 66) || (_570 == 53))))))) * _799) * _807;
    _813 = ((select(((_541 > 1e+06f) || (_567 > _628)), 0.0f, exp2(_630 * _567)) * ((float)((bool)(!(_657 ^ (((_522 & 126) == 66) || (_571 == 53))))))) * _800) * _807;
    _816 = ((select(((_542 > 1e+06f) || (_568 > _628)), 0.0f, exp2(_630 * _568)) * ((float)((bool)(!(_657 ^ (((_526 & 126) == 66) || (_572 == 53))))))) * _801) * _807;
    _819 = ((select(((_543 > 1e+06f) || (_569 > _628)), 0.0f, exp2(_630 * _569)) * ((float)((bool)(!(_657 ^ (((_530 & 126) == 66) || (_573 == 53))))))) * _802) * _807;
    if (_305) {
      _850 = abs(((((float)((int)(_93))) * 0.5f) + -0.25f) - ((float)((int)(_507))));
      _851 = abs(((((float)((int)(_95))) * 0.5f) + -0.25f) - ((float)((int)(_508))));
    } else {
      _839 = _frameNumber.x;
      _850 = (((float)((uint)((uint)((uint)((uint)(_93)) - (uint)((uint)((uint)(_507)) << 1)) - (uint)((uint)(_839 & 1))))) * 0.5f);
      _851 = (((float)((uint)((uint)((uint)((uint)(_95)) - (uint)((uint)((uint)(_508)) << 1)) - (uint)((uint)(((uint)((uint)(_839)) >> 1) & 1))))) * 0.5f);
    }
    _852 = saturate(_850);  // [sem: _850_sat]
    _853 = saturate(_851);  // [sem: _851_sat]
    _854 = 1.0f - _852;
    _855 = 1.0f - _853;
    _856 = _855 * _854;
    _857 = _855 * _852;
    _858 = _854 * _853;
    _859 = _853 * _852;
    _868 = (_111 != 29) && ((_819 == 0.0f) && ((_816 == 0.0f) && ((_810 == 0.0f) && (_813 == 0.0f))));
    _885 = saturate(_856 * select(_868, ((float)((bool)(_540 < 1e+06f))), _810));  // [sem: expr_sat]
    _886 = saturate(_857 * select(_868, ((float)((bool)(_541 < 1e+06f))), _813));  // [sem: expr_sat]
    _887 = saturate(_858 * select(_868, ((float)((bool)(_542 < 1e+06f))), _816));  // [sem: expr_sat]
    _888 = saturate(_859 * select(_868, ((float)((bool)(_543 < 1e+06f))), _819));  // [sem: expr_sat]
    _889 = dot(float4(_885, _886, _887, _888), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _890 = max(0.0f, _889);
    _895 = saturate(_885 / _890);  // [sem: expr_sat]
    _896 = saturate(_886 / _890);  // [sem: expr_sat]
    _897 = saturate(_887 / _890);  // [sem: expr_sat]
    _898 = saturate(_888 / _890);  // [sem: expr_sat]
    _902 = (float)((bool)(((((_573 == 40) || ((_573 == 6) || ((_573 == 107) || ((uint)((int)(_573) + (int)(-12)) < (uint)9)))) || (((_572 == 40) || ((_572 == 6) || ((_572 == 107) || ((uint)((int)(_572) + (int)(-12)) < (uint)9)))) || (((_570 == 40) || ((_570 == 6) || ((_570 == 107) || ((uint)((int)(_570) + (int)(-12)) < (uint)9)))) || ((_571 == 40) || ((_571 == 6) || ((_571 == 107) || ((uint)((int)(_571) + (int)(-12)) < (uint)9))))))) || _620) && (_889 < 0.0001f)));
    _911 = ((_856 - _895) * _902) + _895;
    _912 = ((_857 - _896) * _902) + _896;
    _913 = ((_858 - _897) * _902) + _897;
    _914 = ((_859 - _898) * _902) + _898;
    _916 = __3__36__0__0__g_diffuseResult.Load(int3(_507, _508, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _926 = (uint)((uint)(_507)) + (uint)(1);
    _927 = __3__36__0__0__g_diffuseResult.Load(int3(_926, _508, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _940 = (uint)((uint)(_508)) + (uint)(1);
    _941 = __3__36__0__0__g_diffuseResult.Load(int3(_507, _940, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _954 = __3__36__0__0__g_diffuseResult.Load(int3(_926, _940, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _968 = __3__36__0__0__g_specularResult.Load(int3(_507, _508, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _975 = __3__36__0__0__g_specularResult.Load(int3(_926, _508, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _985 = __3__36__0__0__g_specularResult.Load(int3(_507, _940, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _995 = __3__36__0__0__g_specularResult.Load(int3(_926, _940, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1011 = -0.0f - min(0.0f, (-0.0f - ((((float(_916.x) * _911) + (float(_927.x) * _912)) + (float(_941.x) * _913)) + (float(_954.x) * _914))));
    _1012 = -0.0f - min(0.0f, (-0.0f - ((((float(_916.y) * _911) + (float(_927.y) * _912)) + (float(_941.y) * _913)) + (float(_954.y) * _914))));
    _1013 = -0.0f - min(0.0f, (-0.0f - ((((float(_916.z) * _911) + (float(_927.z) * _912)) + (float(_941.z) * _913)) + (float(_954.z) * _914))));
    _1015 = __3__36__0__0__g_sceneAO.Load(int3(_507, _508, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1022 = __3__36__0__0__g_sceneAO.Load(int3(_926, _508, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1030 = __3__36__0__0__g_sceneAO.Load(int3(_507, _940, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1038 = __3__36__0__0__g_sceneAO.Load(int3(_926, _940, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_849_1052 = false;
    if (_609) {
      if ((uint)_111 < (uint)20) {
        _1061 = 0.0h;
      } else {
        _1053 = ((uint)_111 < (uint)19);
        if ((_111 == 65) || (((_111 == 107) || (_111 == 96)) || _1053)) {
          _1061 = 0.0h;
        } else {
          _1061 = (half)(select(_306, 0.0f, (half)(half(((float)((uint)((uint)(_138.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_111 > (uint)10) {
        _1061 = 0.0h;
      } else {
        _1053 = false;
        if ((_111 == 65) || (((_111 == 107) || (_111 == 96)) || _1053)) {
          _1061 = 0.0h;
        } else {
          _1061 = (half)(select(_306, 0.0f, (half)(half(((float)((uint)((uint)(_138.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_849_1052) {
      if ((_111 == 65) || (((_111 == 107) || (_111 == 96)) || _1053)) {
        _1061 = 0.0h;
      } else {
        _1061 = (half)(select(_306, 0.0f, (half)(half(((float)((uint)((uint)(_138.y & 255)))) * 0.003921569f))));
      }
    }
    _1063 = (_103 * 2.0f) + -1.0f;
    _1065 = 1.0f - (_104 * 2.0f);
    _1067 = _invViewProjRelative[0].x;
    _1068 = _invViewProjRelative[1].x;
    _1069 = _invViewProjRelative[2].x;
    _1070 = _invViewProjRelative[3].x;
    _1072 = _invViewProjRelative[0].y;
    _1073 = _invViewProjRelative[1].y;
    _1074 = _invViewProjRelative[2].y;
    _1075 = _invViewProjRelative[3].y;
    _1077 = _invViewProjRelative[0].z;
    _1078 = _invViewProjRelative[1].z;
    _1079 = _invViewProjRelative[2].z;
    _1080 = _invViewProjRelative[3].z;
    _1082 = _invViewProjRelative[0].w;
    _1083 = _invViewProjRelative[1].w;
    _1084 = _invViewProjRelative[2].w;
    _1085 = _invViewProjRelative[3].w;
    _1101 = mad(_1080, _114, mad(_1075, _1065, (_1070 * _1063))) + _1085;
    _1102 = (mad(_1077, _114, mad(_1072, _1065, (_1067 * _1063))) + _1082) / _1101;
    _1103 = (mad(_1078, _114, mad(_1073, _1065, (_1068 * _1063))) + _1083) / _1101;
    _1104 = (mad(_1079, _114, mad(_1074, _1065, (_1069 * _1063))) + _1084) / _1101;
    _1106 = rsqrt(dot(float3(_1102, _1103, _1104), float3(_1102, _1103, _1104)));  // [sem: invLength]
    _1108 = ((uint)(_109.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_1108) {
      if (_305) {
        _1114 = float(saturate(_271));
      } else {
        _1114 = 0.0f;
      }
      _1116 = (uint)((half)(_270 * 255.0h));
      if (_179) {
        _1125 = select(((_1116 & 128) != 0), 1.0f, 0.0f);
        _1126 = (((float)((uint)((uint)(_1116 & 127)))) * 0.007874016f);
      } else {
        _1125 = 0.0f;
        _1126 = 0.0f;
      }
      _1127 = half(_1126);
      _1129 = (_1127 > 0.99902344h);
      _1134 = _1125;
      _1135 = _1114;
      _1136 = _1127;
      _1137 = (half)(select(_306, 0.010002136f, _271));
      _1138 = (half)(select(_1129, 1.0f, _301));
      _1139 = (half)(select(_1129, 1.0f, _302));
      _1140 = (half)(select(_1129, 1.0f, _303));
    } else {
      _1134 = 0.0f;
      _1135 = 0.0f;
      _1136 = _1061;
      _1137 = _271;
      _1138 = _301;
      _1139 = _302;
      _1140 = _303;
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_111 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1138), float(_1139), float(_1140));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_93, _95, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1138 = half(_rndx_fscColor.x);
      _1139 = half(_rndx_fscColor.y);
      _1140 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1141 = _1106 * _1102;
    _1142 = -0.0f - _1141;
    _1143 = _1106 * _1103;
    _1144 = -0.0f - _1143;
    _1145 = _1106 * _1104;
    _1146 = -0.0f - _1145;
    _1148 = saturate(dot(float3(_1142, _1144, _1146), float3(_713, _714, _715)));  // [sem: expr_sat]
    _1149 = _109.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1150 = (_1149 == 0);
    if (_1150) {
      bool __defer_1151_1167 = false;
      if ((uint)_111 > (uint)51) {
        if (!(((_109.x & 125) == 105) || ((uint)_111 < (uint)68))) {
          __defer_1151_1167 = true;
        } else {
          _1170 = true;
        }
      } else {
        if ((uint)_111 > (uint)10) {
          if ((uint)_111 < (uint)20) {
            if (_201 == 14) {
              __defer_1151_1167 = true;
            } else {
              _1170 = true;
            }
          } else {
            if (!((_109.x & 125) == 105)) {
              __defer_1151_1167 = true;
            } else {
              _1170 = true;
            }
          }
        } else {
          __defer_1151_1167 = true;
        }
      }
      if (__defer_1151_1167) {
        _1170 = (_111 == 98);
      }
    } else {
      _1170 = true;
    }
    [branch]
    if (_1108) {
      _1179 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_93, _95, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1179 = _106.x;
    }
    _1181 = _projToPrevProj[0].x;
    _1182 = _projToPrevProj[1].x;
    _1183 = _projToPrevProj[3].x;
    _1185 = _projToPrevProj[0].y;
    _1186 = _projToPrevProj[1].y;
    _1187 = _projToPrevProj[3].y;
    _1189 = _projToPrevProj[0].z;
    _1190 = _projToPrevProj[1].z;
    _1191 = _projToPrevProj[3].z;
    _1193 = _projToPrevProj[0].w;
    _1194 = _projToPrevProj[1].w;
    _1195 = _projToPrevProj[3].w;
    _1207 = mad(_1191, _1179, mad(_1187, _1065, (_1183 * _1063))) + _1195;
    if (_1170) {
      _1214 = __3__36__0__0__g_velocity.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1220 = (_1214.x * 2.0f);
      _1221 = (_1214.y * 2.0f);
    } else {
      _1220 = (((mad(_1189, _1179, mad(_1185, _1065, (_1181 * _1063))) + _1193) / _1207) - _1063);
      _1221 = (((mad(_1190, _1179, mad(_1186, _1065, (_1182 * _1063))) + _1194) / _1207) - _1065);
    }
    _1223 = _535 / max(1e-07f, _1179);
    _1224 = _1220 * 0.5f;
    _1225 = _1221 * 0.5f;
    _1226 = _1224 + _103;
    _1227 = _104 - _1225;
    _1235 = select((((_1226 < 0.0f) || (_1226 > 1.0f)) || ((_1227 < 0.0f) || (_1227 > 1.0f))), 1.0f, 0.0f);
    _1237 = _bufferSizeAndInvSize.x;
    _1238 = _bufferSizeAndInvSize.y;
    _1241 = (_1237 * _1226) + -0.5f;
    _1242 = (_1238 * _1227) + -0.5f;
    _1245 = (int)(floor(_1241));
    _1246 = (int)(floor(_1242));
    _1247 = (float)((int)(_1245));
    _1248 = (float)((int)(_1246));
    _1251 = _bufferSizeAndInvSize.z;
    _1252 = _bufferSizeAndInvSize.w;
    _1253 = (_1247 + 0.5f) * _1251;
    _1254 = (_1248 + 0.5f) * _1252;
    _1256 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1253, _1254));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1279 = mad(((uint)((uint)(_1256.w)) >> 24), 16777216, mad(((uint)((uint)(_1256.z)) >> 24), 65536, mad(((uint)((uint)(_1256.y)) >> 24), 256, ((uint)((uint)(_1256.x)) >> 24))));
    if (_1150) {
      bool __defer_1280_1298 = false;
      if ((uint)_111 > (uint)51) {
        if (!((_111 == 98) || (((_109.x & 125) == 105) || ((uint)_111 < (uint)68)))) {
          __defer_1280_1298 = true;
        } else {
          _1309 = 0.0f;
        }
      } else {
        if ((uint)_111 > (uint)10) {
          if ((uint)_111 < (uint)20) {
            if (_201 == 14) {
              __defer_1280_1298 = true;
            } else {
              _1309 = 0.0f;
            }
          } else {
            if (!((_109.x & 125) == 105)) {
              __defer_1280_1298 = true;
            } else {
              _1309 = 0.0f;
            }
          }
        } else {
          __defer_1280_1298 = true;
        }
      }
      if (__defer_1280_1298) {
        _1300 = _diffViewPosAccurate.x;
        _1301 = _diffViewPosAccurate.y;
        _1302 = _diffViewPosAccurate.z;
        _1304 = _viewDir.x;
        _1305 = _viewDir.y;
        _1306 = _viewDir.z;
        _1309 = dot(float3(_1304, _1305, _1306), float3(_1300, _1301, _1302));
      }
    } else {
      _1309 = 0.0f;
    }
    _1315 = _screenPercentage.x;
    _1316 = _screenPercentage.y;
    _1317 = _1315 * 2.0f;
    _1318 = _1317 * abs(_103 + -0.5f);
    _1319 = _1316 * 2.0f;
    _1320 = _1319 * abs(_104 + -0.5f);
    _1324 = sqrt(dot(float2(_1318, _1320), float2(_1318, _1320)) + 1.0f) * _1223;
    _1341 = _1317 * abs(_1226 + -0.5f);
    _1342 = _1319 * abs(_1227 + -0.5f);
    _1345 = sqrt(dot(float2(_1341, _1342), float2(_1341, _1342)) + 1.0f);
    _1360 = ((uint)((int)(_111) + (int)(-97)) < (uint)2) || _620;
    _1362 = _1223 * _1223;
    _1364 = (_1362 * select(_1360, 0.5f, 0.2f)) + 1.0f;
    _1367 = (int)(_111) + (int)(-52);
    _1368 = ((uint)_1367 < (uint)16);
    if (_1368) {
      _1371 = _diffViewPosAccurate.x;
      _1372 = _diffViewPosAccurate.y;
      _1373 = _diffViewPosAccurate.z;
      _1387 = (1000.0f - (saturate((float)((bool)((sqrt(((_1371 * _1371) + (_1372 * _1372)) + (_1373 * _1373)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1387 = 50.0f;
    }
    _1393 = select(_1368, 0.0f, ((_556 * 0.1f) * max(0.0f, (_1223 + -1.0f))));
    _1398 = max(0.0f, (abs(_1324 - (_1345 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1256.x & 16777215)))) * 5.960465e-08f))) - _1309))) - _1393));
    _1399 = max(0.0f, (abs(_1324 - (_1345 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1256.y & 16777215)))) * 5.960465e-08f))) - _1309))) - _1393));
    _1400 = max(0.0f, (abs(_1324 - (_1345 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1256.z & 16777215)))) * 5.960465e-08f))) - _1309))) - _1393));
    _1401 = max(0.0f, (abs(_1324 - (_1345 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1256.w & 16777215)))) * 5.960465e-08f))) - _1309))) - _1393));
    _1402 = _1398 * _1398;
    _1403 = _1399 * _1399;
    _1404 = _1400 * _1400;
    _1405 = _1401 * _1401;
    _1407 = (-1.442695f / ((_1362 * 0.1f) + 1.0f)) * select(_1360, 0.2f, _1387);
    _1420 = select((_1402 > _1364), 0.0f, exp2(_1407 * _1402));
    _1421 = select((_1403 > _1364), 0.0f, exp2(_1403 * _1407));
    _1422 = select((_1404 > _1364), 0.0f, exp2(_1404 * _1407));
    _1423 = select((_1405 > _1364), 0.0f, exp2(_1405 * _1407));
    if (!_1108) {
      _1425 = _1279 & 127;
      _1426 = _1279 & 32512;
      _1427 = _1279 & 8323072;
      _1428 = _1279 & 2130706432;
      _1450 = ((uint)((int)(_1425) + (int)(-52)) < (uint)16);
      _1452 = ((uint)((uint)(_1279)) >> 8) & 127;
      _1454 = ((uint)((int)(_1452) + (int)(-52)) < (uint)16);
      _1456 = ((uint)((uint)(_1279)) >> 16) & 127;
      _1458 = ((uint)((int)(_1456) + (int)(-52)) < (uint)16);
      _1460 = ((uint)((uint)(_1279)) >> 24) & 127;
      _1462 = ((uint)((int)(_1460) + (int)(-52)) < (uint)16);
      _1475 = (_1149 != 0) || _1368;
      _1484 = (_111 == 6);
      _1506 = ((uint)((int)(_111) + (int)(-105)) < (uint)3);
      _1564 = (_1420 * ((float)((bool)((_657 || ((_1425 != 53) && ((_1279 & 126) != 66))) && (!((_1475 ^ (((_1279 & 128) != 0) || _1450)) || ((_1484 ^ (_1425 == 6)) || ((_1368 ^ _1450) || (_1506 ^ ((_1425 == 107) || ((uint)((int)(_1425) + (int)(-105)) < (uint)2)))))))))));
      _1565 = (_1421 * ((float)((bool)((_657 || ((_1426 != 13568) && ((_1279 & 32256) != 16896))) && (!((_1475 ^ (((_1279 & 32768) != 0) || _1454)) || ((_1484 ^ (_1426 == 1536)) || ((_1368 ^ _1454) || (_1506 ^ (((_1279 & 32000) == 26880) || (_1426 == 27136)))))))))));
      _1566 = (_1422 * ((float)((bool)((_657 || ((_1427 != 3473408) && ((_1279 & 8257536) != 4325376))) && (!((_1475 ^ (((_1279 & 8388608) != 0) || _1458)) || ((_1484 ^ (_1427 == 393216)) || ((_1368 ^ _1458) || (_1506 ^ (((_1279 & 8192000) == 6881280) || (_1427 == 6946816)))))))))));
      _1567 = (_1423 * ((float)((bool)((_657 || ((_1428 != 889192448) && ((_1279 & 2113929216) != 1107296256))) && (!((_1475 ^ (((int)_1279 < (int)0) || _1462)) || ((_1484 ^ (_1428 == 100663296)) || ((_1368 ^ _1462) || (_1506 ^ (((_1279 & 2097152000) == 1761607680) || (_1428 == 1778384896)))))))))));
      _1568 = ((int)(uint)((int)(((_1428 == 671088640) || ((uint)((int)(_1460) + (int)(-12)) < (uint)9)) || (((_1427 == 2621440) || ((uint)((int)(_1456) + (int)(-12)) < (uint)9)) || (((_1425 == 40) || ((uint)((int)(_1425) + (int)(-12)) < (uint)9)) || ((_1426 == 10240) || ((uint)((int)(_1452) + (int)(-12)) < (uint)9)))))));
    } else {
      _1564 = _1420;
      _1565 = _1421;
      _1566 = _1422;
      _1567 = _1423;
      _1568 = 0;
    }
    _1570 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1253, _1254));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1589 = min(1.0f, ((((float)((uint)((uint)(_1570.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1590 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1591 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1593 = rsqrt(dot(float3(_1589, _1590, _1591), float3(_1589, _1590, _1591)));  // [sem: invLength]
    _1598 = saturate(dot(float3(_713, _714, _715), float3((_1593 * _1589), (_1593 * _1590), (_1593 * _1591))));  // [sem: expr_sat]
    _1613 = min(1.0f, ((((float)((uint)((uint)(_1570.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1614 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1615 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1617 = rsqrt(dot(float3(_1613, _1614, _1615), float3(_1613, _1614, _1615)));  // [sem: invLength]
    _1622 = saturate(dot(float3(_713, _714, _715), float3((_1617 * _1613), (_1617 * _1614), (_1617 * _1615))));  // [sem: expr_sat]
    _1637 = min(1.0f, ((((float)((uint)((uint)(_1570.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1638 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1639 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1641 = rsqrt(dot(float3(_1637, _1638, _1639), float3(_1637, _1638, _1639)));  // [sem: invLength]
    _1646 = saturate(dot(float3(_713, _714, _715), float3((_1641 * _1637), (_1641 * _1638), (_1641 * _1639))));  // [sem: expr_sat]
    _1661 = min(1.0f, ((((float)((uint)((uint)(_1570.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1662 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1663 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1570.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1665 = rsqrt(dot(float3(_1661, _1662, _1663), float3(_1661, _1662, _1663)));  // [sem: invLength]
    _1670 = saturate(dot(float3(_713, _714, _715), float3((_1665 * _1661), (_1665 * _1662), (_1665 * _1663))));  // [sem: expr_sat]
    _1673 = select((_656 || (_655 || _1360)), 0.01f, 1.0f);
    _1690 = _1241 - _1247;
    _1691 = _1242 - _1248;
    _1692 = 1.0f - _1690;
    _1693 = 1.0f - _1691;
    _1698 = (_1692 * _1691) * _1564;
    _1700 = (_1691 * _1690) * _1565;
    _1702 = (_1693 * _1690) * _1566;
    _1704 = (_1693 * _1692) * _1567;
    _1706 = saturate(select(_1108, 1.0f, (pow(_1646, _1673))) * _1698);  // [sem: expr_sat]
    _1707 = saturate(select(_1108, 1.0f, (pow(_1670, _1673))) * _1700);  // [sem: expr_sat]
    _1708 = saturate(select(_1108, 1.0f, (pow(_1622, _1673))) * _1702);  // [sem: expr_sat]
    _1709 = saturate(select(_1108, 1.0f, (pow(_1598, _1673))) * _1704);  // [sem: expr_sat]
    _1712 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1713 = WaveReadLaneFirst(_1712);
    [branch]
    if (!(_1713 == 0)) {
      _1721 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_93) >> 5), ((int)(_95) >> 5), 0)))).x) & 4;
      _1723 = (uint)((uint)(_1721)) >> 2;
      if (!(_1721 == 0)) {
        _1731 = max((saturate(dot(float3(_1011, _1012, _1013), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1235);
        _1732 = _1723;
      } else {
        _1731 = _1235;
        _1732 = _1723;
      }
    } else {
      _1731 = _1235;
      _1732 = 0;
    }
    _1734 = _temporalReprojectionParams.w;
    _1736 = _environmentLightingHistory[1].w;
    _1739 = _renderParams.y;
    _1742 = saturate(max(_1731, ((_1736 + _1734) + _1739)));  // [sem: expr_sat]
    _1743 = (uint)((uint)(_1246)) + (uint)(1);
    _1745 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1245, _1743, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1750 = (uint)((uint)(_1245)) + (uint)(1);
    _1751 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1750, _1743, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1756 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1750, _1246, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1761 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1245, _1246, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1766 = dot(float4(_1706, _1707, _1708, _1709), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1775 = saturate(dot(float4(_1706, _1707, _1708, _1709), float4(float(_1745.w), float(_1751.w), float(_1756.w), float(_1761.w))) * (1.0f / max(1.0f, _1766)));
    _1780 = sqrt((_1221 * _1221) + (_1220 * _1220)) * 50.0f;
    if (_1368) {
      _1789 = saturate(1.0f - _1780);  // [sem: expr_sat]
    } else {
      _1789 = (1.0f - (saturate(_1780) * 0.5f));  // [sem: expr_sat]
    }
    _1791 = _bufferSizeAndInvSize.w;
    _1793 = max(1.0f, (_1791 * 2160.0f));
    _1796 = min(31.0f, ((_1789 * 15.0f) * _1793));
    if (_305) {
      _1800 = min(2.0f, _1796);
    } else {
      _1800 = _1796;
    }
    _1801 = select(_304, 1.0f, _1775);
    _1804 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_103, _104), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1809 = saturate(_1804.w);  // [sem: expr_sat]
    _1812 = 1.0f / max(1e-06f, _1766);
    _1814 = _1812 * _1706;
    _1815 = _1812 * _1707;
    _1816 = _1812 * _1708;
    _1817 = _1812 * _1709;
    if (!((_1812 * _1766) == 0.0f)) {
      _1827 = _renderParams.z;
      _1832 = saturate(saturate(max(_1742, (1.0f / ((saturate((_1801 * _1801) * 4.0f) * _1800) + 1.0f))) + _1827));  // [sem: expr_sat]
    } else {
      _1832 = 1.0f;  // [sem: expr_sat]
    }
    _1873 = _exposure4.x;
    _1874 = 1.0f / _1873;
    _1875 = _exposure4.y;
    _1891 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1817 * float(_1761.x)) + ((_1816 * float(_1756.x)) + ((_1814 * float(_1745.x)) + (_1815 * float(_1751.x))))))) * _1875)))));
    _1892 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1817 * float(_1761.y)) + ((_1816 * float(_1756.y)) + ((_1814 * float(_1745.y)) + (_1815 * float(_1751.y))))))) * _1875)))));
    _1893 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1817 * float(_1761.z)) + ((_1816 * float(_1756.z)) + ((_1814 * float(_1745.z)) + (_1815 * float(_1751.z))))))) * _1875)))));
    if (_1739 == 0.0f) {
      _1896 = dot(float3(_1891, _1892, _1893), float3(0.212671f, 0.71516f, 0.072169f));
      _1912 = ((min(_1896, _1804.y) / max(1e-06f, _1896)) * _1809) + saturate(1.0f - _1809);
      _1917 = saturate(((_1809 * 0.5f) * saturate(((_1804.x - _1896) * 2.0f) / max(1e-06f, _1804.x))) + _1832);  // [sem: expr_sat]
      _1918 = (_1912 * _1891);
      _1919 = (_1912 * _1892);
      _1920 = (_1912 * _1893);
    } else {
      _1917 = _1832;  // [sem: expr_sat]
      _1918 = _1891;
      _1919 = _1892;
      _1920 = _1893;
    }
    if (!_304) {
      _1925 = saturate(_1775 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1925 = 0.0f;  // [sem: expr_sat]
    }
    _1932 = ((_1011 - _1918) * _1917) + _1918;
    _1933 = ((_1012 - _1919) * _1917) + _1919;
    _1934 = ((_1013 - _1920) * _1917) + _1920;
    __3__38__0__1__g_diffuseResultUAV[int2(_93, _95)] = float4((half)(half(_1932)), (half)(half(_1933)), (half)(half(_1934)), (half)(half(_1925)));
    _1941 = float(_1138);
    _1942 = float(_1139);
    _1943 = float(_1140);
    if (_111 == 52) {
      _1950 = saturate(((_1942 + _1941) + _1943) * 1.2f);  // [sem: expr_sat]
    } else {
      _1950 = 1.0f;  // [sem: expr_sat]
    }
    _1951 = float(_1136);
    _1957 = (0.7f / min(max(max(max(_1941, _1942), _1943), 0.01f), 0.7f)) * _1950;
    _1967 = (((_1957 * _1941) + -0.04f) * _1951) + 0.04f;
    _1968 = (((_1957 * _1942) + -0.04f) * _1951) + 0.04f;
    _1969 = (((_1957 * _1943) + -0.04f) * _1951) + 0.04f;
    _1970 = select(_1108, 1.0f, ((((float(_1022.y) * _912) + (float(_1015.y) * _911)) + (float(_1030.y) * _913)) + (float(_1038.y) * _914)));
    if (!_1108) {
      // [sem: expr_sat]
      _1978 = saturate((((1.0f - (float(_1015.x) * _911)) - (float(_1022.x) * _912)) - (float(_1030.x) * _913)) - (float(_1038.x) * _914));
    } else {
      _1978 = 1.0f;  // [sem: expr_sat]
    }
    if (!((_201 == 96) || (_111 == 98))) {
      if ((uint)((int)(_111) + (int)(-105)) < (uint)2) {
        _1990 = _179;
        _1997 = (half)(select(((_111 == 65) || ((_111 == 107) || _1990)), 0.0f, _1136));
      } else {
        if (!((uint)((int)(_111) + (int)(-11)) < (uint)9)) {
          _1990 = false;
          _1997 = (half)(select(((_111 == 65) || ((_111 == 107) || _1990)), 0.0f, _1136));
        } else {
          _1997 = 0.0h;
        }
      }
    } else {
      _1997 = 0.0h;
    }
    _1998 = float(_1137);
    _1999 = max(0.1f, _1998);
    _2003 = (_1104 * _1104) + (_1102 * _1102);
    [branch]
    if (_1137 < 0.099975586h) {
      _2015 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_103, _104), 0.0f)).x);
    } else {
      _2015 = min(1000.0f, (sqrt(_2003 + (_1103 * _1103)) * 2.0f));
    }
    _2018 = _nearFarProj.x;
    _2019 = _2018 / (_2015 + _115);
    _2021 = _projToPrevProj[0].x;
    _2022 = _projToPrevProj[1].x;
    _2023 = _projToPrevProj[3].x;
    _2025 = _projToPrevProj[0].y;
    _2026 = _projToPrevProj[1].y;
    _2027 = _projToPrevProj[3].y;
    _2029 = _projToPrevProj[0].z;
    _2030 = _projToPrevProj[1].z;
    _2031 = _projToPrevProj[3].z;
    _2033 = _projToPrevProj[0].w;
    _2034 = _projToPrevProj[1].w;
    _2035 = _projToPrevProj[3].w;
    _2037 = mad(_2025, _1065, (_2021 * _1063));
    _2041 = mad(_2026, _1065, (_2022 * _1063));
    _2045 = mad(_2027, _1065, (_2023 * _1063));
    _2047 = mad(_2031, _2019, _2045) + _2035;
    _2055 = mad(_2031, _106.x, _2045) + _2035;
    _2056 = (mad(_2029, _106.x, _2037) + _2033) / _2055;
    _2057 = (mad(_2030, _106.x, _2041) + _2034) / _2055;
    _2058 = _2056 - _1063;
    _2059 = _2057 - _1065;
    _2060 = ((mad(_2029, _2019, _2037) + _2033) / _2047) - _2056;
    _2061 = ((mad(_2030, _2019, _2041) + _2034) / _2047) - _2057;
    _2068 = _renderParams.y;
    _2072 = select((_305 || (_202 || (_2068 > 0.0f))), 1.0f, _1970);
    _2073 = _2072 * ((((_975.x * _912) + (_968.x * _911)) + (_985.x * _913)) + (_995.x * _914));
    _2074 = _2072 * ((((_975.y * _912) + (_968.y * _911)) + (_985.y * _913)) + (_995.y * _914));
    _2075 = _2072 * ((((_975.z * _912) + (_968.z * _911)) + (_985.z * _913)) + (_995.z * _914));
    _2076 = float(_1997);
    _2078 = _cavityParams.y;
    _2081 = min(max((_2078 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2107 = saturate(saturate(1.0f - (((_2076 * _115) / max(0.001f, _1148)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2081 * 0.075f)) + max(0.02f, _1998)) + (saturate(_115 * 0.025f) * 0.1f)) * min(max((_115 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2076) * 0.75f)));
    if (_111 == 64) {
      _2116 = ((saturate(_115 * 0.25f) * (_2107 + -0.39990234f)) + 0.39990234f);
    } else {
      _2116 = _2107;
    }
    _2118 = (_2081 * 16.0f) + 16.0f;
    _2124 = select((_2081 > 1.0f), 0.0f, saturate((1.0f / _2118) * (_115 - _2118)));
    _2125 = (_111 == 105);
    if (_2125) {
      _2133 = 1.0f;
      _2137 = select((_111 == 65), 0.0f, _2133);
    } else {
      if (!_1108) {
        _2133 = select((_111 == 107), 1.0f, ((_2124 + _2116) - (_2124 * _2116)));
        _2137 = select((_111 == 65), 0.0f, _2133);
      } else {
        _2137 = 0.0f;
      }
    }
    _2139 = _lightingParams.y;
    _2143 = saturate(_115 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2147 = saturate(1.0f - (select((_2139 == 0.0f), 0.0f, _2137) * _2143)) * saturate(sqrt((_2061 * _2061) + (_2060 * _2060)));
    bool __defer_2136_2155 = false;
    if ((uint)_111 > (uint)51) {
      if (!(((uint)_111 > (uint)67) || (!_657))) {
        __defer_2136_2155 = true;
      } else {
        _2158 = _1999;
      }
    } else {
      if (_655) {
        __defer_2136_2155 = true;
      } else {
        _2158 = _1999;
      }
    }
    if (__defer_2136_2155) {
      _2158 = max(0.9f, _1999);
    }
    _2159 = _2158 * _2158;
    _2160 = _2159 * _2159;
    _2173 = (((_2160 * _1646) - _1646) * _1646) + 1.0f;
    _2174 = (((_2160 * _1670) - _1670) * _1670) + 1.0f;
    _2175 = (((_2160 * _1622) - _1622) * _1622) + 1.0f;
    _2176 = (((_2160 * _1598) - _1598) * _1598) + 1.0f;
    _2193 = select(_305, 1.0f, saturate((_2160 / (_2173 * _2173)) * _1646));
    _2194 = select(_305, 1.0f, saturate((_2160 / (_2174 * _2174)) * _1670));
    _2195 = select(_305, 1.0f, saturate((_2160 / (_2175 * _2175)) * _1622));
    _2196 = select(_305, 1.0f, saturate((_2160 / (_2176 * _2176)) * _1598));
    _2216 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1750, _1743, 0))).x) * saturate(_1700)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1245, _1743, 0))).x) * saturate(_1698))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1750, _1246, 0))).x) * saturate(_1702))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1245, _1246, 0))).x) * saturate(_1704));
    _2232 = exp2(log2(saturate(max(((1.0f - _1999) * 0.75f), (1.0f - _1148)))) * 0.1f);
    _2234 = (_1999 * _1999) + 1.001f;
    _2250 = select(_305, 1.0f, saturate((_1793 * _1793) * exp2(((((_2147 * 40.0f) * ((_2232 + _2234) / (_2234 - _2232))) + 1.0f) * 0.5f) * log2(saturate(_1999 * 1.5f)))));
    if (((uint)((int)(_111) + (int)(-12)) < (uint)9) || ((_111 == 40) || (_1568 != 0))) {
      _2264 = ((saturate(_115 * 0.005f) * (_2250 + -1.0f)) + 1.0f);
      _2265 = false;
      _2266 = max(0.25f, _2216);
    } else {
      _2264 = _2250;
      _2265 = true;
      _2266 = _2216;
    }
    _2267 = _1220 - _2058;
    _2268 = _1221 - _2059;
    if (_1368 || (_1170 && _2265)) {
      _2281 = (31.0f - (saturate(sqrt((_2268 * _2268) + (_2267 * _2267)) * 200.0f) * 24.0f));
    } else {
      _2281 = 63.0f;
    }
    _2286 = (_1999 * 3.0f) * saturate(1.0f - (_2147 * 20.0f));
    if (_1368) {
      _2290 = max(3.0f, _2286);
    } else {
      _2290 = _2286;
    }
    _2300 = _renderParams.z;
    if (_2300 > 0.0f) {
      _2307 = saturate((_2147 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2307 = 0.0f;  // [sem: expr_sat]
    }
    _2308 = max(max(saturate(_1742), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2290, ((_2266 * _2264) * _2281)) + 1.0f)))))), _2307);
    [branch]
    if (_1108) {
      _2315 = _bufferSizeAndInvSize.x;
      _2316 = _bufferSizeAndInvSize.y;
      _2319 = (_2315 * ((_2058 * 0.5f) + _103)) + -0.5f;
      _2320 = (_2316 * (_104 - (_2059 * 0.5f))) + -0.5f;
      _2323 = (int)(floor(_2319));
      _2324 = (int)(floor(_2320));
      _2325 = (float)((int)(_2323));
      _2326 = (float)((int)(_2324));
      _2327 = _2319 - _2325;
      _2328 = _2320 - _2326;
      _2329 = 1.0f - _2327;
      _2330 = 1.0f - _2328;
      _2331 = _2330 * _2329;
      _2332 = _2330 * _2327;
      _2333 = _2329 * _2328;
      _2334 = _2328 * _2327;
      [branch]
      if (_305) {
        _2337 = _bufferSizeAndInvSize.w;
        _2340 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2356 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2325 + 0.5f) * _2340), ((_2326 + 0.5f) * _2337)));
        _2363 = mad(_2356.w, 16777216, mad(_2356.z, 65536, mad(_2356.y, 256, _2356.x)));
        // [sem: expr_sat]
        _2392 = saturate(((float)((bool)(((uint)(_2363 & 24) > (uint)23) && ((_2363 & 127) != 24)))) * saturate((_2193 * _1564) * _2333));
        // [sem: expr_sat]
        _2393 = saturate(((float)((bool)(((uint)(_2363 & 6144) > (uint)5888) && ((_2363 & 32512) != 6144)))) * saturate((_2194 * _1565) * _2334));
        // [sem: expr_sat]
        _2394 = saturate(((float)((bool)(((uint)(_2363 & 1572864) > (uint)1507328) && ((_2363 & 8323072) != 1572864)))) * saturate((_2195 * _1566) * _2332));
        // [sem: expr_sat]
        _2395 = saturate(((float)((bool)(((uint)(_2363 & 402653184) > (uint)385875968) && ((_2363 & 2130706432) != 402653184)))) * saturate((_2196 * _1567) * _2331));
        _2419 = max(saturate(min(max(((_1135 / ((_623 * 0.005f) + 1.0f)) + (_2147 * 500.0f)), 0.03125f), 0.5f) + _2308), saturate(1.0f - dot(float4(_2392, _2393, _2394, _2395), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2420 = _2323;
        _2421 = _2324;
        _2422 = _2392;  // [sem: expr_sat]
        _2423 = _2393;  // [sem: expr_sat]
        _2424 = _2394;  // [sem: expr_sat]
        _2425 = _2395;  // [sem: expr_sat]
      } else {
        _2419 = (saturate((sqrt((_2059 * _2059) + (_2058 * _2058)) * 50.0f) + 0.125f) * 0.875f);
        _2420 = _2323;
        _2421 = _2324;
        _2422 = _2333;  // [sem: expr_sat]
        _2423 = _2334;  // [sem: expr_sat]
        _2424 = _2332;  // [sem: expr_sat]
        _2425 = _2331;  // [sem: expr_sat]
      }
    } else {
      _2419 = _2308;
      _2420 = _1245;
      _2421 = _1246;
      _2422 = saturate(_2193 * _1698);  // [sem: expr_sat]
      _2423 = saturate(_2194 * _1700);  // [sem: expr_sat]
      _2424 = saturate(_2195 * _1702);  // [sem: expr_sat]
      _2425 = saturate(_2196 * _1704);  // [sem: expr_sat]
    }
    _2426 = (uint)((uint)(_2421)) + (uint)(1);
    _2428 = __3__36__0__0__g_specularResultPrev.Load(int3(_2420, _2426, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2441 = (uint)((uint)(_2420)) + (uint)(1);
    _2442 = __3__36__0__0__g_specularResultPrev.Load(int3(_2441, _2426, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2459 = __3__36__0__0__g_specularResultPrev.Load(int3(_2441, _2421, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2476 = __3__36__0__0__g_specularResultPrev.Load(int3(_2420, _2421, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2505 = 1.0f / max(((_2143 * 0.000999f) + 1e-06f), dot(float4(_2422, _2423, _2424, _2425), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2507 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2428.x) * _2422) + (float(_2442.x) * _2423)) + (float(_2459.x) * _2424)) + (float(_2476.x) * _2425)))) * _2505);
    _2509 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2428.y) * _2422) + (float(_2442.y) * _2423)) + (float(_2459.y) * _2424)) + (float(_2476.y) * _2425)))) * _2505);
    _2511 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2428.z) * _2422) + (float(_2442.z) * _2423)) + (float(_2459.z) * _2424)) + (float(_2476.z) * _2425)))) * _2505);
    _2512 = _2505 * min(0.0f, (-0.0f - ((((float(_2428.w) * _2422) + (float(_2442.w) * _2423)) + (float(_2459.w) * _2424)) + (float(_2476.w) * _2425))));
    _2521 = max(_2419, select(_1368, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1970) - _1978) * 2.0f))) * 0.25f)));
    if (_2068 == 0.0f) {
      _2524 = dot(float3(_2507, _2509, _2511), float3(0.212671f, 0.71516f, 0.072169f));
      _2525 = dot(float3(_2073, _2074, _2075), float3(0.212671f, 0.71516f, 0.072169f));
      _2527 = 1.0f / max(1e-06f, _2525);
      _2534 = ((min(_2524, _1804.z) / max(1e-09f, _2524)) * _1809) + saturate(1.0f - _1809);
      _2566 = max(max(max(_2521, ((_1809 * 0.5f) * saturate((((_1998 * 1000.0f) * _2147) * ((float(1.0h / ((half)(8.0h - ((half)(_1137 * 7.0h))))) * _1804.z) - _2524)) / max(1e-06f, _1804.z)))), (saturate(((_2524 - _2525) * _2147) * _2527) * 0.875f)), (saturate((_2524 - (_2525 * 4.0f)) * _2527) * 0.25f));
      _2567 = (_2534 * _2507);
      _2568 = (_2534 * _2509);
      _2569 = (_2534 * _2511);
    } else {
      _2566 = _2521;
      _2567 = _2507;
      _2568 = _2509;
      _2569 = _2511;
    }
    _2572 = _temporalReprojectionParams.w;
    _2574 = _environmentLightingHistory[1].w;
    _2577 = saturate(max(min(0.875f, _2566), (_2574 + _2572)));  // [sem: expr_sat]
    _2578 = _2567 * _1875;
    _2579 = _2568 * _1875;
    _2580 = _2569 * _1875;
    _2593 = ((max(0.001f, _1978) + _2512) * _2577) - _2512;
    _2603 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2577 * (_2073 - _2578)) + _2578))));
    _2604 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2577 * (_2074 - _2579)) + _2579))));
    _2605 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2577 * (_2075 - _2580)) + _2580))));
    __3__38__0__1__g_specularResultUAV[int2(_93, _95)] = float4((half)(half(_2603)), (half)(half(_2604)), (half)(half(_2605)), (half)(half(_2593)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_93, _95)] = saturate((_2266 * 0.984375f) + 0.015625f);
    _2615 = select(_1108, 0.0f, _2593);
    _2620 = float(half(lerp(_2615, 1.0f, _1998)));
    _2621 = (_201 == 64);
    _2623 = ((int)(uint)(_180)) ^ 1;
    if ((_2623 & ((int)(uint)(_2621))) == 0) {
      _2639 = saturate(exp2((_2620 * _2620) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2629 = _cavityParams.z;
      _2639 = select((_2629 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2641 = _cavityParams.x;
    _2642 = (_2641 == 0.0f);
    _2643 = select(_2642, 1.0f, _2639);
    if (_2621) {
      _2649 = (_2643 * _1967);
      _2650 = (_2643 * _1968);
      _2651 = (_2643 * _1969);
    } else {
      _2649 = _1967;
      _2650 = _1968;
      _2651 = _1969;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2656 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1148), (1.0f - _2620)), 0.0f);
    _2667 = select((_2621 || _1108), 1.0f, _2643) * _1874;
    if ((uint)_1367 > (uint)15) {
      if ((_111 != 7) && (!((_111 == 6) || ((_201 == 106) || (((uint)((int)(_111) + (int)(-27)) < (uint)2) || ((_111 == 26) || (_1108 || _2125))))))) {
        _2698 = exp2(log2(_2615) * (saturate(_115 * 0.03125f) + 1.0f));
        _2700 = _viewPos.x;
        _2701 = _viewPos.y;
        _2702 = _viewPos.z;
        _2707 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_103, _104), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2692;
        if ((_111 == 15) || ((_201 == 12) || ((_109.x & 124) == 16))) {
          _2726 = false;
          _2727 = true;
          __branch_chain_2692 = true;
        } else {
          if (!((uint)_111 > (uint)10)) {
            _2726 = true;
            _2727 = _2125;
            __branch_chain_2692 = true;
          } else {
            if ((uint)_111 < (uint)20) {
              _2726 = false;
              _2727 = _2125;
              __branch_chain_2692 = true;
            } else {
              if (!(_111 == 97)) {
                _2726 = (_111 != 107);
                _2727 = _2125;
                __branch_chain_2692 = true;
              } else {
                _2924 = _1951;
                _2925 = _1998;
                _2926 = _1941;
                _2927 = _1942;
                _2928 = _1943;
                __branch_chain_2692 = false;
              }
            }
          }
        }
        if (__branch_chain_2692) {
          if (_2707.w < 1.0f) {
            _2731 = _weatherCheckFlag;
            if ((_2731 & 5) == 5) {
              if (_2707.y < 1.0f) {
                _2737 = (_111 == 36);
                if (!_2737) {
                  _2740 = _climateTextureSize.x;
                  _2741 = _climateTextureSize.y;
                  _2747 = _climateTextureOnePixelMeter.x;
                  _2748 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2759 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2740) >> 1))) + ((_2700 + _1102) / _2747)) / ((float)((int)(_2740)))), (1.0f - ((((float)((int)((int)(_2741) >> 1))) + ((_2702 + _1104) / _2748)) / ((float)((int)(_2741)))))), 0.0f);
                  _2765 = _2759.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2766 = _2759.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2767 = _2759.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2768 = _2759.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2765 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2766 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2767 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2768 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2770 = _paramGlobalSand.x;
                _2772 = _paramGlobalSand.y;
                _2775 = 1.0f - saturate(((_2701 + _1103) - _2770) / _2772);
                if (!(_2775 <= 0.0f)) {
                  _2778 = saturate(_2698);  // [sem: _2698_sat]
                  _2791 = ((_2766 * 0.33951f) + (_2765 * 0.61312f)) + (_2767 * 0.04737f);
                  _2792 = ((_2766 * 0.91636f) + (_2765 * 0.0702f)) + (_2767 * 0.01345f);
                  _2793 = ((_2766 * 0.10958f) + (_2765 * 0.02062f)) + (_2767 * 0.8698f);
                  _2798 = select(_2727, 1.0f, ((float)((bool)(saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2800 = _enableSandAO;
                  bool __defer_2777_2833 = false;
                  if (_2800 == 1) {
                    _2803 = 1.0f - _2707.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2737) {
                      _2834 = ((((_2803 * 10.0f) * _2768) * _2775) * _2778);
                      __defer_2777_2833 = true;
                    } else {
                      _2814 = saturate(_2768 + -0.5f);  // [sem: expr_sat]
                      _2837 = _2791;
                      _2838 = _2792;
                      _2839 = _2793;
                      // [sem: _2834_sat]
                      _2840 = ((((_2814 * 2.0f) * max((_2798 * _2707.x), min((_2778 * ((_2707.x * 7.0f) + 3.0f)), (_2814 * 40.0f)))) + (((_2803 * 10.0f) * _2778) * saturate((0.5f - _2768) * 2.0f))) * _2775);
                    }
                  } else {
                    _2832 = ((_2775 * _2768) * _2707.x) * _2798;
                    if (_2737) {
                      _2834 = _2832;
                      __defer_2777_2833 = true;
                    } else {
                      _2837 = _2791;
                      _2838 = _2792;
                      _2839 = _2793;
                      _2840 = _2832;  // [sem: _2834_sat]
                    }
                  }
                  if (__defer_2777_2833) {
                    _2837 = _2791;
                    _2838 = _2792;
                    _2839 = _2793;
                    _2840 = saturate(_2834);  // [sem: _2834_sat]
                  }
                } else {
                  _2837 = 0.0f;
                  _2838 = 0.0f;
                  _2839 = 0.0f;
                  _2840 = 0.0f;  // [sem: _2834_sat]
                }
                _2844 = ((1.0f - _2707.w) * (1.0f - _2707.y)) * _2840;
                _2845 = (_2844 > 0.0001f);
                if (_2845) {
                  if (_2727) {
                    _2848 = saturate(_2844);  // [sem: _2844_sat]
                    _2875 = (((sqrt(_2837 * _1941) - _1941) * _2848) + _1941);
                    _2876 = (((sqrt(_2838 * _1942) - _1942) * _2848) + _1942);
                    _2877 = (((sqrt(_2839 * _1943) - _1943) * _2848) + _1943);
                  } else {
                    _2875 = ((_2844 * (_2837 - _1941)) + _1941);
                    _2876 = ((_2844 * (_2838 - _1942)) + _1942);
                    _2877 = ((_2844 * (_2839 - _1943)) + _1943);
                  }
                } else {
                  _2875 = _1941;
                  _2876 = _1942;
                  _2877 = _1943;
                }
                if (_2737 && _2845) {
                  if (_2727) {
                    _2892 = (((sqrt(_1998 * 0.25f) - _1998) * saturate(_2844)) + _1998);
                    _2893 = _2875;
                    _2894 = _2876;
                    _2895 = _2877;
                  } else {
                    _2892 = ((_2844 * (0.25f - _1998)) + _1998);
                    _2893 = _2875;
                    _2894 = _2876;
                    _2895 = _2877;
                  }
                } else {
                  _2892 = _1998;
                  _2893 = _2875;
                  _2894 = _2876;
                  _2895 = _2877;
                }
              } else {
                _2892 = _1998;
                _2893 = _1941;
                _2894 = _1942;
                _2895 = _1943;
              }
              _2896 = saturate(_2893);  // [sem: _2893_sat]
              _2897 = saturate(_2894);  // [sem: _2894_sat]
              _2898 = saturate(_2895);  // [sem: _2895_sat]
              _2903 = (_2892 * (1.0f - _2698)) + _2698;
              _2906 = ((_2892 - _2903) * _2707.y) + _2903;
              _2913 = (((_2698 * _2698) * _2707.z) * ((float)((bool)(_2726)))) * saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f)));
              _2914 = _2913 * -0.5f;
              _2924 = (_1951 - (_2698 * _1951));
              _2925 = (_2906 - (_2913 * _2906));
              _2926 = ((_2914 * _2896) + _2896);
              _2927 = ((_2914 * _2897) + _2897);
              _2928 = ((_2914 * _2898) + _2898);
            } else {
              _2924 = _1951;
              _2925 = _1998;
              _2926 = _1941;
              _2927 = _1942;
              _2928 = _1943;
            }
          } else {
            _2924 = _1951;
            _2925 = _1998;
            _2926 = _1941;
            _2927 = _1942;
            _2928 = _1943;
          }
        }
        _2935 = (half)(half(_2924));
        _2936 = (half)(half(_2925));
        _2937 = (half)(half(_2926));
        _2938 = (half)(half(_2927));
        _2939 = (half)(half(_2928));
        _2940 = _2698;
      } else {
        _2935 = _1136;
        _2936 = _1137;
        _2937 = _1138;
        _2938 = _1139;
        _2939 = _1140;
        _2940 = _2615;
      }
    } else {
      _2935 = _1136;
      _2936 = _1137;
      _2937 = _1138;
      _2938 = _1139;
      _2939 = _1140;
      _2940 = _2615;
    }
    _2942 = __3__36__0__0__g_sceneShadowColor.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2946 = float(_2942.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2947 = float(_2942.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2948 = float(_2942.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1108) {
      _2951 = __3__36__0__0__g_sceneNormal.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2967 = min(1.0f, ((((float)((uint)((uint)(_2951.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2968 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2951.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2969 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2951.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2971 = rsqrt(dot(float3(_2967, _2968, _2969), float3(_2967, _2968, _2969)));  // [sem: invLength]
      _2979 = (half)(half(_2971 * _2967));
      _2980 = (half)(half(_2971 * _2968));
      _2981 = (half)(half(_2971 * _2969));
    } else {
      _2979 = _277;
      _2980 = _278;
      _2981 = _279;
    }
    _2983 = _sunDirection.y;
    _2984 = (_2983 > 0.0f);
    bool __branch_chain_2978;
    if (_2984) {
      __branch_chain_2978 = true;
    } else {
      _2987 = _moonDirection.y;
      if (_2983 > _2987) {
        __branch_chain_2978 = true;
      } else {
        __branch_chain_2978 = false;
      }
    }
    if (__branch_chain_2978) {
      _2990 = _sunDirection.x;
      _2991 = _sunDirection.z;
      _2996 = _2990;
      _2997 = _2983;
      _2998 = _2991;
    } else {
      _2993 = _moonDirection.x;
      _2994 = _moonDirection.z;
      _2996 = _2993;
      _2997 = _2987;
      _2998 = _2994;
    }
    bool __defer_2995_3003 = false;
    if (_2984) {
      __defer_2995_3003 = true;
    } else {
      _3001 = _moonDirection.y;
      if (_2983 > _3001) {
        __defer_2995_3003 = true;
      } else {
        _3039 = _precomputedAmbient7.w;
        _3041 = _underwaterLightExtinction;
        if (!(_3041 == 0.0f)) {
          _3045 = _atmosphereSeaBaseline;
          _3047 = _viewPos.y;
          _3048 = _underwaterExtinctionStartDepth;
          _3051 = _underwaterExtinctionEndDepth;
          _3056 = saturate(((_3045 - _3048) - _3047) / (_3051 - _3048));  // [sem: expr_sat]
        } else {
          _3056 = 0.0f;  // [sem: expr_sat]
        }
        _3058 = _underwatertExtinctionScale.x;
        _3063 = _exposure0.x;
        _3065 = _inverseExposureBoostMax;
        _3071 = _moonDirection.x;
        _3072 = _moonDirection.z;
        _3073 = _sunDirection.x;
        _3074 = _sunDirection.z;
        _3080 = ((exp2(((-0.0f - ((_3041 * _3056) * _3058)) / min(_3065, max(1.0f, _3063))) * 1.442695f) * _3039) * (0.5f - (dot(float3(_3073, _2983, _3074), float3(_3071, _3001, _3072)) * 0.5f)));
      }
    }
    if (__defer_2995_3003) {
      _3005 = _precomputedAmbient7.y;
      _3007 = _underwaterLightExtinction;
      if (!(_3007 == 0.0f)) {
        _3011 = _atmosphereSeaBaseline;
        _3013 = _viewPos.y;
        _3014 = _underwaterExtinctionStartDepth;
        _3017 = _underwaterExtinctionEndDepth;
        _3022 = saturate(((_3011 - _3014) - _3013) / (_3017 - _3014));  // [sem: expr_sat]
      } else {
        _3022 = 0.0f;  // [sem: expr_sat]
      }
      _3024 = _underwatertExtinctionScale.x;
      _3029 = _exposure0.x;
      _3031 = _inverseExposureBoostMax;
      _3080 = (exp2(((-0.0f - ((_3007 * _3022) * _3024)) / min(_3031, max(1.0f, _3029))) * 1.442695f) * _3005);
    }
    _3082 = _earthRadius;
    _3084 = _viewPos.x;
    _3085 = _viewPos.y;
    _3086 = _viewPos.z;
    _3087 = _3084 + _1102;
    _3089 = (_3082 + _1103) + _3085;
    _3090 = _3086 + _1104;
    _3096 = sqrt(((_3087 * _3087) + (_3089 * _3089)) + (_3090 * _3090));
    _3101 = dot(float3((_3087 / _3096), (_3089 / _3096), (_3090 / _3096)), float3(_2996, _2997, _2998));
    _3103 = _atmosphereThickness;
    _3107 = min(max(((_3096 - _3082) / _3103), 16.0f), (_3103 + -16.0f));
    _3115 = max(_3107, 0.0f);
    _3122 = (-0.0f - sqrt((_3115 + (_3082 * 2.0f)) * _3115)) / (_3115 + _3082);
    if (_3101 > _3122) {
      _3145 = ((exp2(log2(saturate((_3101 - _3122) / (1.0f - _3122))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3145 = ((exp2(log2(saturate((_3122 - _3101) / (_3122 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3149 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3107 + -16.0f) / (_3103 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3145), 0.0f);
    _3153 = _rayleighScatteringColor;
    _3166 = _mieAerosolDensity;
    _3167 = _mieAerosolAbsorption;
    _3171 = ((_3149.y * 2e-05f) * _3166) * (_3167 + 1.0f);
    _3173 = _ozoneRatio;
    _3189 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3153)) >> 16) & 255)))) * 1.9607843e-07f) + (_3173 * 2.0556001e-06f)) * _3149.x) + _3171) * -1.442695f);
    _3190 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3153)) >> 8) & 255)))) * 1.9607843e-07f) + (_3173 * 4.9788005e-06f)) * _3149.x) + _3171) * -1.442695f);
    _3191 = exp2(((((_3173 * 2.1360002e-07f) + (((float)((uint)((uint)(_3153 & 255)))) * 1.9607843e-07f)) * _3149.x) + _3171) * -1.442695f);
    _3207 = sqrt(_2003);
    _3209 = _cloudAltitude;
    _3215 = (_3209 - (max(((_3207 * _3207) + -400000.0f), 0.0f) * 1e-06f)) - _3085;
    _3223 = _cloudThickness;
    _3227 = (_3223 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2997 > 0.0f))) - (int)((int)(uint)((int)(_2997 < 0.0f)))))) * 0.5f))) + _3215;
    if (_1103 < _3215) {
      _3230 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2996, _2997, _2998));
      _3236 = select((abs(_3230) < 1e-08f), 1e+08f, ((_3227 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1102, _1103, _1104))) / _3230));
      _3242 = ((_3236 * _2996) + _1102);
      _3243 = _3227;
      _3244 = ((_3236 * _2998) + _1104);
    } else {
      _3242 = _1102;
      _3243 = _1103;
      _3244 = _1104;
    }
    _3255 = _cloudScatteringCoefficient;
    _3256 = _distanceScale;
    _3264 = saturate(abs(_2997) * 4.0f);  // [sem: expr_sat]
    _3266 = (_3264 * _3264) * exp2(((_3256 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3242 * 5e-05f) + 0.5f), ((_3243 - _3215) / _3223), ((_3244 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3255 / _3256));
    _3273 = ((1.0f - _3266) * saturate(((_1103 - _3223) - _3215) * 0.1f)) + _3266;
    _3274 = _3273 * (((_3190 * 0.33951f) + (_3189 * 0.61312f)) + (_3191 * 0.04737f));
    _3275 = _3273 * (((_3190 * 0.91636f) + (_3189 * 0.0702f)) + (_3191 * 0.01345f));
    _3276 = _3273 * (((_3190 * 0.10958f) + (_3189 * 0.02062f)) + (_3191 * 0.8698f));
    _3293 = _lightingParams.x;
    if (!(_609) || !(((uint)_111 < (uint)20) || (_111 == 107))) {
      _3301 = (_111 == 20);
    } else {
      _3301 = true;
    }
    if (_111 == 19) {
      _3310 = true;
      _3313 = _3310;
      _3314 = (_111 == 106);
    } else {
      _3304 = (_111 == 107);
      if (!((_201 == 26) || (_2125 || (_111 == 28)))) {
        _3310 = _3304;
        _3313 = _3310;
        _3314 = (_111 == 106);
      } else {
        _3313 = _3304;
        _3314 = true;
      }
    }
    _3315 = float(_2979);
    _3316 = float(_2980);
    _3317 = float(_2981);
    if (_111 == 97) {
      _3328 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_93, _95, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3328 = _111;
    }
    _3331 = (_3328 == 40);
    _3335 = float(saturate(_199));
    _3336 = _3335 * _3335;
    _3337 = _3336 * _3336;
    _3338 = _3337 * _3337;
    _3340 = _bufferSizeAndInvSize.z;
    _3341 = _bufferSizeAndInvSize.w;
    _3349 = ((_3338 * _3338) * select(((_305 || (_3313 || _3314)) || _3331), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3340 * _98), (_3341 * _99)), 0.0f))).y);
    _3354 = _3315 - (_3349 * _3315);
    _3355 = (_3349 * (1.0f - _3316)) + _3316;
    _3356 = _3317 - (_3349 * _3317);
    _3358 = rsqrt(dot(float3(_3354, _3355, _3356), float3(_3354, _3355, _3356)));  // [sem: invLength]
    _3359 = _3354 * _3358;
    _3360 = _3355 * _3358;
    _3361 = _3356 * _3358;
    bool __branch_chain_3327;
    if (_2984) {
      __branch_chain_3327 = true;
    } else {
      _3364 = _moonDirection.y;
      if (_2983 > _3364) {
        __branch_chain_3327 = true;
      } else {
        __branch_chain_3327 = false;
      }
    }
    if (__branch_chain_3327) {
      _3367 = _sunDirection.x;
      _3368 = _sunDirection.z;
      _3373 = _3367;
      _3374 = _2983;
      _3375 = _3368;
    } else {
      _3370 = _moonDirection.x;
      _3371 = _moonDirection.z;
      _3373 = _3370;
      _3374 = _3364;
      _3375 = _3371;
    }
    _3376 = _3293 * _3080;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3274/_3275/_3276 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3377 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3274 * _3376) : ((((_3274 * 0.61312f) + (_3275 * 0.33951f)) + (_3276 * 0.04737f)) * _3376);
    _3378 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3275 * _3376) : ((((_3274 * 0.0702f) + (_3275 * 0.91636f)) + (_3276 * 0.01345f)) * _3376);
    _3379 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3276 * _3376) : ((((_3274 * 0.02062f) + (_3275 * 0.10958f)) + (_3276 * 0.8698f)) * _3376);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3380 = _3373 - _1141;
    _3381 = _3374 - _1143;
    _3382 = _3375 - _1145;
    _3384 = rsqrt(dot(float3(_3380, _3381, _3382), float3(_3380, _3381, _3382)));  // [sem: invLength]
    _3385 = _3384 * _3380;
    _3386 = _3384 * _3381;
    _3387 = _3384 * _3382;
    _3388 = dot(float3(_3315, _3316, _3317), float3(_3373, _3374, _3375));
    _3389 = dot(float3(_3359, _3360, _3361), float3(_3373, _3374, _3375));
    _3391 = saturate(dot(float3(_3359, _3360, _3361), float3(_1142, _1144, _1146)));  // [sem: expr_sat]
    _3393 = saturate(dot(float3(_3359, _3360, _3361), float3(_3385, _3386, _3387)));  // [sem: expr_sat]
    _3396 = saturate(dot(float3(_3373, _3374, _3375), float3(_3385, _3386, _3387)));  // [sem: expr_sat]
    _3398 = float(max(0.010002136h, _2936));
    _3399 = saturate(_3388);  // [sem: _3388_sat]
    _3400 = _3398 * _3398;
    _3401 = _3400 * _3400;
    _3402 = 1.0f - _3401;
    _3403 = 1.0f - _3396;
    _3404 = _3403 * _3403;
    _3407 = ((_3404 * _3404) * _3403) + _3396;
    _3408 = 1.0f - _3399;
    _3409 = _3408 * _3408;
    _3414 = 1.0f - _3391;
    _3415 = _3414 * _3414;
    // [sem: expr_sat]
    _3443 = saturate((_3399 * 0.31830987f) * ((((((1.0f - ((_3409 * _3409) * (_3408 * 0.75f))) * (1.0f - ((_3415 * _3415) * (_3414 * 0.75f)))) - _3407) * saturate((_3402 * 2.2f) + -0.5f)) + _3407) + ((exp2(-0.0f - (max(((_3402 * 73.2f) + -21.2f), 8.9f) * sqrt(_3393))) * _3396) * ((((_3402 * 34.5f) + -59.0f) * _3402) + 24.5f))));
    _3444 = _3328 & 126;
    bool __branch_chain_3372;
    if ((_3328 == 98) || (_3444 == 96)) {
      _3455 = true;
      __branch_chain_3372 = true;
    } else {
      if ((uint)((int)(_3328) + (int)(-105)) < (uint)2) {
        _3455 = _179;
        __branch_chain_3372 = true;
      } else {
        if (!((uint)((int)(_3328) + (int)(-11)) < (uint)9)) {
          _3455 = false;
          __branch_chain_3372 = true;
        } else {
          __branch_chain_3372 = false;
        }
      }
    }
    if (__branch_chain_3372) {
      if ((_3328 == 65) || ((_3328 == 107) || _3455)) {
        _3463 = 0.0f;
      } else {
        _3463 = float(_2935);
      }
    } else {
      _3463 = 0.0f;
    }
    _3464 = (_3328 == 52);
    _3465 = float(_2937);
    _3466 = float(_2938);
    _3467 = float(_2939);
    if (_3464) {
      _3474 = saturate(((_3466 + _3465) + _3467) * 1.2f);  // [sem: expr_sat]
    } else {
      _3474 = 1.0f;  // [sem: expr_sat]
    }
    _3480 = (0.7f / min(max(max(max(_3465, _3466), _3467), 0.01f), 0.7f)) * _3474;
    _3490 = (((_3480 * _3465) + -0.04f) * _3463) + 0.04f;
    _3491 = (((_3480 * _3466) + -0.04f) * _3463) + 0.04f;
    _3492 = (((_3480 * _3467) + -0.04f) * _3463) + 0.04f;
    _3493 = float(_2936);
    _3494 = (_3444 == 64);
    _3497 = ((((int)(uint)(_3494)) & _2623) == 0);
    if (_3497) {
      _3509 = saturate(exp2((_3493 * _3493) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3499 = _cavityParams.z;
      _3509 = select((_3499 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3510 = select(_2642, 1.0f, _3509);
    if (_3494) {
      _3516 = (_3510 * _3490);
      _3517 = (_3510 * _3491);
      _3518 = (_3510 * _3492);
    } else {
      _3516 = _3490;
      _3517 = _3491;
      _3518 = _3492;
    }
    _3521 = saturate(1.0f - saturate(dot(float3(_1142, _1144, _1146), float3(_3385, _3386, _3387))));  // [sem: expr_sat]
    _3522 = _3521 * _3521;
    _3524 = (_3522 * _3522) * _3521;
    _3527 = _3524 * saturate(_3517 * 50.0f);
    _3528 = 1.0f - _3524;
    if (!_305) {
      _3536 = saturate(_3389);  // [sem: _3389_sat]
      _3537 = 1.0f - _3400;
      _3549 = (((_3401 * _3393) - _3393) * _3393) + 1.0f;
      _3553 = (_3401 / ((_3549 * _3549) * 3.1415927f)) * (0.5f / ((((_3537 * _3391) + _3400) * _3389) + (((_3537 * _3389) + _3400) * _3391)));
      _3567 = ((_3536 * _2946) * max((_3553 * ((_3528 * _3516) + _3527)), 0.0f));
      _3568 = ((_3536 * _2947) * max((_3553 * ((_3528 * _3517) + _3527)), 0.0f));
      _3569 = ((_3536 * _2948) * max((_3553 * ((_3528 * _3518) + _3527)), 0.0f));
    } else {
      _3567 = 0.0f;
      _3568 = 0.0f;
      _3569 = 0.0f;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_111 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_1142, _1144, _1146),
          float3(_3373, _3374, _3375),
          float3(_3315, _3316, _3317),
          _3388,
          float3(_3465, _3466, _3467),
          float3(_2946, _2947, _2948),
          float3(_3377, _3378, _3379),
          FOLIAGE_TRANSMISSION_THICKNESS);
      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;
      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _3443 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _3443 = max(0.0f, (_3388 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_3301 || (_3444 == 6)) {
      _3578 = ((max(0.0f, (0.3f - _3388)) * 0.23190688f) + _3443);
    } else {
      _3578 = _3443;
    }
    if (_3331) {
      _3585 = max(0.0f, (0.3f - _3388)) * 0.23190688f;
      _3593 = ((_3585 + _3578) * _2946);
      _3594 = ((_3585 + _3578) * _2947);
      _3595 = ((_3585 + _3578) * _2948);
    } else {
      _3593 = (_2946 * _3578);
      _3594 = (_2947 * _3578);
      _3595 = (_2948 * _3578);
    }
    _3599 = (_3593 * _3377) + (_1932 * _1874);
    _3600 = (_3594 * _3378) + (_1933 * _1874);
    _3601 = (_3595 * _3379) + (_1934 * _1874);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _3599 += _rndx_foliageTransR;
    _3600 += _rndx_foliageTransG;
    _3601 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3603 = _frameNumber.x;
    _3604 = (uint)((uint)(_3603)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3604)) + (uint)((uint)(_93)))) | (int)((int)((uint)((uint)(_3604)) + (uint)((uint)(_95))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_93) >> 5), ((int)(_95) >> 5))] = float4((half)(half(_3599)), (half)(half(_3600)), (half)(half(_3601)), 1.0f);
    }
    _3619 = ((uint)(_3328 & 24) > (uint)23);
    if (_3497) {
      _3636 = saturate(exp2((_3493 * _3493) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3626 = _cavityParams.z;
      _3636 = select((_3626 > 0.0f), select(_180, 0.0f, _1134), 1.0f);  // [sem: expr_sat]
    }
    _3638 = _cavityParams.x;
    _3643 = _underwaterLightExtinction;
    if (!(_3643 == 0.0f)) {
      _3647 = _atmosphereSeaBaseline;
      _3649 = _viewPos.y;
      _3650 = _underwaterExtinctionStartDepth;
      _3653 = _underwaterExtinctionEndDepth;
      _3659 = (-0.0f - saturate(((_3647 - _3650) - _3649) / (_3653 - _3650)));
    } else {
      _3659 = -0.0f;
    }
    _3661 = _underwatertExtinctionScale.x;
    _3665 = _exposure0.x;
    _3667 = _inverseExposureBoostMax;
    _3671 = exp2((((_3659 * _3643) * _3661) / min(_3667, max(1.0f, _3665))) * 1.442695f);
    _3687 = select(_3494, 1.0f, (select((_3638 == 0.0f), 1.0f, _3636) * select((_179 && _3619), (1.0f - _1134), 1.0f)));
    _3691 = min(60000.0f, ((((((_2656.x * _2649) + _2656.y) * _2603) * _2667) - min(0.0f, (-0.0f - ((_3377 * _3567) * _3671)))) * _3687));
    _3692 = min(60000.0f, ((((((_2656.x * _2650) + _2656.y) * _2604) * _2667) - min(0.0f, (-0.0f - ((_3378 * _3568) * _3671)))) * _3687));
    _3693 = min(60000.0f, ((((((_2656.x * _2651) + _2656.y) * _2605) * _2667) - min(0.0f, (-0.0f - ((_3379 * _3569) * _3671)))) * _3687));
    _3695 = _renderParams.x;
    _3696 = 1.0f - _3695;
    _3706 = float(half((_3695 * _3465) + _3696));
    _3707 = float(half((_3695 * _3466) + _3696));
    _3708 = float(half((_3695 * _3467) + _3696));
    if (_3464) {
      _3715 = saturate(((_3706 + _3707) + _3708) * 1.2f);  // [sem: expr_sat]
    } else {
      _3715 = 1.0f;  // [sem: expr_sat]
    }
    _3716 = float(_2935);
    _3722 = (0.7f / min(max(max(max(_3706, _3707), _3708), 0.01f), 0.7f)) * _3715;
    _3729 = ((_3722 * _3706) + -0.04f) * _3716;
    _3730 = ((_3722 * _3707) + -0.04f) * _3716;
    _3731 = ((_3722 * _3708) + -0.04f) * _3716;
    _3732 = _3729 + 0.04f;
    _3733 = _3730 + 0.04f;
    _3734 = _3731 + 0.04f;
    _3738 = (_3732 * _2656.x) + _2656.y;
    _3739 = (_3733 * _2656.x) + _2656.y;
    _3740 = (_3734 * _2656.x) + _2656.y;
    _3742 = (1.0f - _2656.y) - _2656.x;
    _3749 = ((0.96f - _3729) * 0.04761905f) + _3732;
    _3750 = ((0.96f - _3730) * 0.04761905f) + _3733;
    _3751 = ((0.96f - _3731) * 0.04761905f) + _3734;
    _3768 = saturate(1.0f - _2940);  // [sem: expr_sat]
    _3769 = (((_3738 * _3749) / (1.0f - (_3749 * _3742))) * _3742) * _3768;
    _3770 = (((_3739 * _3750) / (1.0f - (_3750 * _3742))) * _3742) * _3768;
    _3771 = (((_3740 * _3751) / (1.0f - (_3751 * _3742))) * _3742) * _3768;
    _3782 = float(1.0h - _2935);
    _3792 = half(((_3706 * _3782) * saturate((1.0f - _3769) - _3738)) + _3769);
    _3793 = half(((_3707 * _3782) * saturate((1.0f - _3770) - _3739)) + _3770);
    _3794 = half(((_3708 * _3782) * saturate((1.0f - _3771) - _3740)) + _3771);
    _3796 = _renderParams2.x;
    if (_3494 && (_3796 == 0.0f)) {
      _3810 = true;
      _3811 = (half)(exp2((half)((half)(log2(_3792)) * 0.5h)));
      _3812 = (half)(exp2((half)((half)(log2(_3793)) * 0.5h)));
      _3813 = (half)(exp2((half)((half)(log2(_3794)) * 0.5h)));
    } else {
      _3810 = false;
      _3811 = _3792;
      _3812 = _3793;
      _3813 = _3794;
    }
    _3814 = float(_3811);
    _3815 = float(_3812);
    _3816 = float(_3813);
    _3817 = _3814 * _3599;
    _3818 = _3815 * _3600;
    _3819 = _3816 * _3601;
    _3829 = (_3817 * select(_3810, _3814, 1.0f)) + (_3691 * _3716);
    _3830 = (_3818 * select(_3810, _3815, 1.0f)) + (_3692 * _3716);
    _3831 = (_3819 * select(_3810, _3816, 1.0f)) + (_3693 * _3716);
    if (!_136) {
      _3833 = QuadReadLaneAt(_3829, 0);
      _3834 = QuadReadLaneAt(_3830, 0);
      _3835 = QuadReadLaneAt(_3831, 0);
      _3836 = QuadReadLaneAt(_3829, 1);
      _3837 = QuadReadLaneAt(_3830, 1);
      _3838 = QuadReadLaneAt(_3831, 1);
      _3842 = QuadReadLaneAt(_3829, 2);
      _3843 = QuadReadLaneAt(_3830, 2);
      _3844 = QuadReadLaneAt(_3831, 2);
      _3848 = QuadReadLaneAt(_3829, 3);
      _3849 = QuadReadLaneAt(_3830, 3);
      _3850 = QuadReadLaneAt(_3831, 3);
      _3858 = ((((_3836 + _3833) + _3842) + _3848) * 0.25f);
      _3859 = ((((_3837 + _3834) + _3843) + _3849) * 0.25f);
      _3860 = ((((_3838 + _3835) + _3844) + _3850) * 0.25f);
    } else {
      _3858 = _3829;
      _3859 = _3830;
      _3860 = _3831;
    }
    _3863 = ((((int)(_93) | (int)(_95)) & 1) == 0);
    [branch]
    if (_3863) {
      _3865 = dot(float3(_3858, _3859, _3860), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_93) >> 1), ((int)(_95) >> 1))] = float4(min(60000.0f, _3858), min(60000.0f, _3859), min(60000.0f, _3860), min(60000.0f, select((_1732 != 0), (-0.0f - _3865), _3865)));
    }
    if (!_136) {
      _3878 = QuadReadLaneAt(_3691, 0);
      _3879 = QuadReadLaneAt(_3692, 0);
      _3880 = QuadReadLaneAt(_3693, 0);
      _3881 = QuadReadLaneAt(_3691, 1);
      _3882 = QuadReadLaneAt(_3692, 1);
      _3883 = QuadReadLaneAt(_3693, 1);
      _3887 = QuadReadLaneAt(_3691, 2);
      _3888 = QuadReadLaneAt(_3692, 2);
      _3889 = QuadReadLaneAt(_3693, 2);
      _3893 = QuadReadLaneAt(_3691, 3);
      _3894 = QuadReadLaneAt(_3692, 3);
      _3895 = QuadReadLaneAt(_3693, 3);
      _3903 = ((((_3881 + _3878) + _3887) + _3893) * 0.25f);
      _3904 = ((((_3882 + _3879) + _3888) + _3894) * 0.25f);
      _3905 = ((((_3883 + _3880) + _3889) + _3895) * 0.25f);
    } else {
      _3903 = _3691;
      _3904 = _3692;
      _3905 = _3693;
    }
    _3920 = _isPhotosensitiveMode_isAllolwBlood;
    _3925 = _exposure0.y;
    _3928 = (min(_3925, 20.0f) * 0.01f) * select(((_3920 & 2) != 0), 0.02f, 1.0f);
    _3935 = max(min(60000.0f, (_3928 * (pow(_3903, 1.25f)))), 1e-05f);
    _3936 = max(min(60000.0f, (_3928 * (pow(_3904, 1.25f)))), 1e-05f);
    _3937 = max(min(60000.0f, (_3928 * (pow(_3905, 1.25f)))), 1e-05f);
    _3943 = (max(max(_3935, _3936), _3937) + min(min(_3935, _3936), _3937)) * 0.5f;
    _3947 = min(_3943, 100.0f);
    _3948 = _3947 * (_3935 / _3943);
    _3949 = _3947 * (_3936 / _3943);
    _3950 = _3947 * (_3937 / _3943);
    _3951 = (float)((int)(_93));
    _3952 = (float)((int)(_95));
    _3956 = _bufferSizeAndInvSize.z;
    _3957 = _bufferSizeAndInvSize.w;
    _3959 = _glareSourceSpecularSize.x;
    _3960 = _glareSourceSpecularSize.y;
    _3961 = (float)((uint)((uint)(_3959)));
    _3962 = (float)((uint)((uint)(_3960)));
    _3963 = _3961 * _3956;
    _3965 = _3962 * _3957;
    _3969 = (int)(floor(_3963 * (_3951 + 1.0f)));
    _3970 = (int)(floor(_3965 * (_3952 + 1.0f)));
    if (_3863) {
      [branch]
      if ((_3970 != ((int)(floor(_3965 * (_3952 + -1.0f))))) && (_3969 != ((int)(floor(_3963 * (_3951 + -1.0f)))))) {
        _3990 = ((((float)((int)(_3969))) + 0.5f) / _3961) + _1224;
        _3991 = ((((float)((int)(_3970))) + 0.5f) / _3962) - _1225;
        _3993 = _glareSourceSpecularHistoryWeight;
        _4003 = select((((_3990 < 0.0f) || (_3990 > 1.0f)) || ((_3991 < 0.0f) || (_3991 > 1.0f))), 1.0f, saturate(max(_3993, max(_1917, saturate(1.0f - (saturate(_1766) * 2.0f))))));
        [branch]
        if (_4003 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _4008 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3990, _3991), 0.0f);
          _4015 = min(0.0f, (-0.0f - _4008.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4016 = min(0.0f, (-0.0f - _4008.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4017 = min(0.0f, (-0.0f - _4008.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4028 = (((_4015 + _3948) * _4003) - _4015);
          _4029 = (((_4016 + _3949) * _4003) - _4016);
          _4030 = (((_4017 + _3950) * _4003) - _4017);
        } else {
          _4028 = _3948;
          _4029 = _3949;
          _4030 = _3950;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3969, _3970)] = float3(_4028, _4029, _4030);
      }
    }
    if (_3619) {
      _4042 = ((_2935 == 0.0h) && (((_3811 < 0.010002136h) && (_3812 < 0.010002136h)) && (_3813 < 0.010002136h)));
    } else {
      _4042 = false;
    }
    _4043 = (_3328 == 96);
    bool __defer_4041_4051 = false;
    if ((_3619 || (_4043 || _3494)) || ((!(_3619 || (_4043 || _3494))) && ((_115 <= 10.0f) && ((uint)((int)(_3328) + (int)(-97)) < (uint)2)))) {
      __defer_4041_4051 = true;
    } else {
      _4083 = (_3817 + _3691);
      _4084 = (_3818 + _3692);
      _4085 = (_3819 + _3693);
    }
    if (__defer_4041_4051) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_93, _95)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3691)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3692)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3693)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2615)))))));
      _4070 = _enableSpecularBlur;
      if (_4043 || (_3494 || (_4070 != 0))) {
        _4083 = (_3817 + _3691);
        _4084 = (_3818 + _3692);
        _4085 = (_3819 + _3693);
      } else {
        _4083 = _3817;
        _4084 = _3818;
        _4085 = _3819;
      }
    }
    _4086 = min(60000.0f, _4083);
    _4087 = min(60000.0f, _4084);
    _4088 = min(60000.0f, _4085);
    if (!_120) {
      [branch]
      if (_4042) {
        _4093 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].x;
        _4094 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].y;
        _4095 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].z;
        _4100 = (_4093 + _4086);
        _4101 = (_4094 + _4087);
        _4102 = (_4095 + _4088);
      } else {
        _4100 = _4086;
        _4101 = _4087;
        _4102 = _4088;
      }
      _4104 = _renderParams.y;
      if (!(_4104 == 0.0f)) {
        _4108 = _exposure3.w;
        _4111 = dot(float3(_4100, _4101, _4102), float3(0.212671f, 0.71516f, 0.072169f));
        _4112 = min((max(0.01f, _4108) * 4096.0f), _4111);
        _4116 = max(1e-09f, _4111);
        _4121 = ((_4112 * _4100) / _4116);
        _4122 = ((_4112 * _4101) / _4116);
        _4123 = ((_4112 * _4102) / _4116);
      } else {
        _4121 = _4100;
        _4122 = _4101;
        _4123 = _4102;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_111 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_93, _95, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_sceneAO = saturate(1.0f - _1978);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _4121 *= _rndx_ao;
        _4122 *= _rndx_ao;
        _4123 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_93, _95)] = float4(_4121, _4122, _4123, 1.0f);
    }
  }
}
